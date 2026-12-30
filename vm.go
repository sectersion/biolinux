package main

import (
	"encoding/binary"
	"fmt"
	"math"
	"math/bits"
)

// The ribosome: executes bio ISA codons against a byte-addressed 64-bit cell.

type vmFault struct {
	signal int
	msg    string
}

func (f *vmFault) Error() string { return f.msg }

type vm struct {
	code     []int
	mem      []byte
	pc       int
	stack    []int64
	calls    []int
	fpStack  []int64
	fp       int64
	sp       int64
	halted   bool
	exitCode int64
	steps    int
	syscalls map[int]int
}

func newVM(code []int, data []byte, entry int) *vm {
	mem := make([]byte, memSize)
	copy(mem[dataBase:], data)
	return &vm{
		code:     code,
		mem:      mem,
		pc:       entry,
		sp:       stackBase,
		syscalls: map[int]int{},
	}
}

func (v *vm) clone() *vm {
	mem := make([]byte, len(v.mem))
	copy(mem, v.mem)
	c := &vm{
		code:     v.code,
		mem:      mem,
		pc:       v.pc,
		stack:    append([]int64(nil), v.stack...),
		calls:    append([]int(nil), v.calls...),
		fpStack:  append([]int64(nil), v.fpStack...),
		fp:       v.fp,
		sp:       v.sp,
		steps:    v.steps,
		syscalls: map[int]int{},
	}
	for k, n := range v.syscalls {
		c.syscalls[k] = n
	}
	return c
}

func (v *vm) push(x int64) { v.stack = append(v.stack, x) }

func (v *vm) pop() (int64, error) {
	if len(v.stack) == 0 {
		return 0, &vmFault{signal: sigSEGV, msg: "stack underflow"}
	}
	x := v.stack[len(v.stack)-1]
	v.stack = v.stack[:len(v.stack)-1]
	return x, nil
}

func (v *vm) pop2() (int64, int64, error) {
	b, err := v.pop()
	if err != nil {
		return 0, 0, err
	}
	a, err := v.pop()
	if err != nil {
		return 0, 0, err
	}
	return a, b, nil
}

func (v *vm) imm24() (int64, error) {
	if v.pc+4 > len(v.code) {
		return 0, &vmFault{signal: sigSEGV, msg: "truncated immediate"}
	}
	val := int64(v.code[v.pc])<<18 | int64(v.code[v.pc+1])<<12 | int64(v.code[v.pc+2])<<6 | int64(v.code[v.pc+3])
	v.pc += 4
	return val, nil
}

func (v *vm) checkAddr(addr int64, size int64) (int, error) {
	if addr < dataBase || addr+size > int64(len(v.mem)) {
		return 0, &vmFault{signal: sigSEGV, msg: fmt.Sprintf("memory access at 0x%x out of range", addr)}
	}
	return int(addr), nil
}

func (v *vm) loadBytes(addr int64, size int) (int64, error) {
	off, err := v.checkAddr(addr, int64(size))
	if err != nil {
		return 0, err
	}
	var val uint64
	switch size {
	case 1:
		val = uint64(v.mem[off])
	case 2:
		val = uint64(binary.LittleEndian.Uint16(v.mem[off : off+2]))
	case 4:
		val = uint64(binary.LittleEndian.Uint32(v.mem[off : off+4]))
	case 8:
		val = binary.LittleEndian.Uint64(v.mem[off : off+8])
	}
	return int64(val), nil
}

func (v *vm) storeBytes(addr int64, val int64, size int) error {
	off, err := v.checkAddr(addr, int64(size))
	if err != nil {
		return err
	}
	switch size {
	case 1:
		v.mem[off] = byte(val)
	case 2:
		binary.LittleEndian.PutUint16(v.mem[off:off+2], uint16(val))
	case 4:
		binary.LittleEndian.PutUint32(v.mem[off:off+4], uint32(val))
	case 8:
		binary.LittleEndian.PutUint64(v.mem[off:off+8], uint64(val))
	}
	return nil
}

func (v *vm) step(k *kernel, c *cell) error {
	if v.pc < 0 || v.pc >= len(v.code) {
		return &vmFault{signal: sigSEGV, msg: "program counter out of range"}
	}
	startPC := v.pc
	sym := v.code[v.pc]
	v.pc++
	op := opOfSymbol(sym)
	if k.traceEnabled && len(k.trace) < k.traceLimit {
		k.trace = append(k.trace, traceEntry{pid: c.pid, pc: startPC, text: disasmAt(v.code, startPC)})
	}
	v.steps++

	switch op {
	case "NOP":
	case "HALT":
		code := int64(0)
		if len(v.stack) > 0 {
			code = v.stack[len(v.stack)-1]
			v.stack = v.stack[:len(v.stack)-1]
		}
		v.halted = true
		v.exitCode = code
	case "PUSH":
		val, err := v.imm24()
		if err != nil {
			return err
		}
		v.push(val)
	case "POP":
		if _, err := v.pop(); err != nil {
			return err
		}
	case "DUP":
		if len(v.stack) == 0 {
			return &vmFault{signal: sigSEGV, msg: "stack underflow"}
		}
		v.push(v.stack[len(v.stack)-1])
	case "SWAP":
		if len(v.stack) < 2 {
			return &vmFault{signal: sigSEGV, msg: "stack underflow"}
		}
		n := len(v.stack)
		v.stack[n-1], v.stack[n-2] = v.stack[n-2], v.stack[n-1]
	case "ADD":
		a, b, err := v.pop2()
		if err != nil {
			return err
		}
		v.push(a + b)
	case "SUB":
		a, b, err := v.pop2()
		if err != nil {
			return err
		}
		v.push(a - b)
	case "MUL":
		a, b, err := v.pop2()
		if err != nil {
			return err
		}
		v.push(a * b)
	case "DIV_S", "MOD_S":
		a, b, err := v.pop2()
		if err != nil {
			return err
		}
		if b == 0 {
			return &vmFault{signal: sigFPE, msg: "division by zero"}
		}
		var q, r int64
		if a == math.MinInt64 && b == -1 {
			q, r = math.MinInt64, 0
		} else {
			q = a / b
			r = a % b
		}
		if op == "DIV_S" {
			v.push(q)
		} else {
			v.push(r)
		}
	case "DIV_U", "MOD_U":
		a, b, err := v.pop2()
		if err != nil {
			return err
		}
		ua, ub := uint64(a), uint64(b)
		if ub == 0 {
			return &vmFault{signal: sigFPE, msg: "division by zero"}
		}
		if op == "DIV_U" {
			v.push(int64(ua / ub))
		} else {
			v.push(int64(ua % ub))
		}
	case "NEG":
		a, err := v.pop()
		if err != nil {
			return err
		}
		v.push(-a)
	case "AND":
		a, b, err := v.pop2()
		if err != nil {
			return err
		}
		v.push(a & b)
	case "OR":
		a, b, err := v.pop2()
		if err != nil {
			return err
		}
		v.push(a | b)
	case "XOR":
		a, b, err := v.pop2()
		if err != nil {
			return err
		}
		v.push(a ^ b)
	case "SHL":
		a, b, err := v.pop2()
		if err != nil {
			return err
		}
		v.push(a << (uint64(b) & 63))
	case "SHR_U":
		a, b, err := v.pop2()
		if err != nil {
			return err
		}
		v.push(int64(uint64(a) >> (uint64(b) & 63)))
	case "SHR_S":
		a, b, err := v.pop2()
		if err != nil {
			return err
		}
		v.push(a >> (uint64(b) & 63))
	case "NOT":
		a, err := v.pop()
		if err != nil {
			return err
		}
		v.push(^a)
	case "EQ", "NE", "LT_S", "LT_U", "LE_S", "LE_U", "GT_S", "GT_U", "GE_S", "GE_U":
		a, b, err := v.pop2()
		if err != nil {
			return err
		}
		var res bool
		switch op {
		case "EQ":
			res = a == b
		case "NE":
			res = a != b
		case "LT_S":
			res = a < b
		case "LE_S":
			res = a <= b
		case "GT_S":
			res = a > b
		case "GE_S":
			res = a >= b
		case "LT_U":
			res = uint64(a) < uint64(b)
		case "LE_U":
			res = uint64(a) <= uint64(b)
		case "GT_U":
			res = uint64(a) > uint64(b)
		case "GE_U":
			res = uint64(a) >= uint64(b)
		}
		if res {
			v.push(1)
		} else {
			v.push(0)
		}
	case "SEXT8":
		a, err := v.pop()
		if err != nil {
			return err
		}
		v.push(int64(int8(a)))
	case "SEXT16":
		a, err := v.pop()
		if err != nil {
			return err
		}
		v.push(int64(int16(a)))
	case "SEXT32":
		a, err := v.pop()
		if err != nil {
			return err
		}
		v.push(int64(int32(a)))
	case "SEXT1":
		a, err := v.pop()
		if err != nil {
			return err
		}
		if a&1 != 0 {
			v.push(-1)
		} else {
			v.push(0)
		}
	case "TRUNC8":
		a, err := v.pop()
		if err != nil {
			return err
		}
		v.push(a & 0xFF)
	case "TRUNC16":
		a, err := v.pop()
		if err != nil {
			return err
		}
		v.push(a & 0xFFFF)
	case "TRUNC32":
		a, err := v.pop()
		if err != nil {
			return err
		}
		v.push(a & 0xFFFFFFFF)
	case "CTZ":
		a, err := v.pop()
		if err != nil {
			return err
		}
		if a == 0 {
			v.push(64)
		} else {
			v.push(int64(bits.TrailingZeros64(uint64(a))))
		}
	case "CLZ":
		a, err := v.pop()
		if err != nil {
			return err
		}
		if a == 0 {
			v.push(64)
		} else {
			v.push(int64(bits.LeadingZeros64(uint64(a))))
		}
	case "LOAD8", "LOAD8U":
		addr, err := v.pop()
		if err != nil {
			return err
		}
		val, err := v.loadBytes(addr, 1)
		if err != nil {
			return err
		}
		if op == "LOAD8" {
			val = int64(int8(val))
		}
		v.push(val)
	case "LOAD16", "LOAD16U":
		addr, err := v.pop()
		if err != nil {
			return err
		}
		val, err := v.loadBytes(addr, 2)
		if err != nil {
			return err
		}
		if op == "LOAD16" {
			val = int64(int16(val))
		}
		v.push(val)
	case "LOAD32", "LOAD32U":
		addr, err := v.pop()
		if err != nil {
			return err
		}
		val, err := v.loadBytes(addr, 4)
		if err != nil {
			return err
		}
		if op == "LOAD32" {
			val = int64(int32(val))
		}
		v.push(val)
	case "LOAD64":
		addr, err := v.pop()
		if err != nil {
			return err
		}
		val, err := v.loadBytes(addr, 8)
		if err != nil {
			return err
		}
		v.push(val)
	case "STORE8", "STORE16", "STORE32", "STORE64":
		addr, err := v.pop()
		if err != nil {
			return err
		}
		val, err := v.pop()
		if err != nil {
			return err
		}
		size := 1
		switch op {
		case "STORE16":
			size = 2
		case "STORE32":
			size = 4
		case "STORE64":
			size = 8
		}
		if err := v.storeBytes(addr, val, size); err != nil {
			return err
		}
	case "JMP":
		target, err := v.imm24()
		if err != nil {
			return err
		}
		v.pc = int(target)
	case "JZ", "JNZ":
		target, err := v.imm24()
		if err != nil {
			return err
		}
		cond, err := v.pop()
		if err != nil {
			return err
		}
		if (op == "JZ" && cond == 0) || (op == "JNZ" && cond != 0) {
			v.pc = int(target)
		}
	case "CALL":
		target, err := v.imm24()
		if err != nil {
			return err
		}
		if target < 0 || int(target) >= len(v.code) {
			return &vmFault{signal: sigSEGV, msg: "call target out of range"}
		}
		v.calls = append(v.calls, v.pc)
		v.pc = int(target)
	case "CALL_INDIRECT":
		target, err := v.pop()
		if err != nil {
			return err
		}
		if target < 0 || target >= int64(len(v.code)) {
			return &vmFault{signal: sigSEGV, msg: fmt.Sprintf("indirect call target 0x%x out of range", target)}
		}
		v.calls = append(v.calls, v.pc)
		v.pc = int(target)
	case "RET":
		if len(v.calls) == 0 {
			code := int64(0)
			if len(v.stack) > 0 {
				code = v.stack[len(v.stack)-1]
				v.stack = v.stack[:len(v.stack)-1]
			}
			v.halted = true
			v.exitCode = code
			return nil
		}
		v.pc = v.calls[len(v.calls)-1]
		v.calls = v.calls[:len(v.calls)-1]
	case "ENTER":
		size, err := v.imm24()
		if err != nil {
			return err
		}
		v.fpStack = append(v.fpStack, v.fp)
		v.fp = v.sp
		v.sp += size
		if v.sp > int64(len(v.mem)) {
			return &vmFault{signal: sigSEGV, msg: "stack overflow"}
		}
	case "LEAVE":
		if len(v.fpStack) == 0 {
			return &vmFault{signal: sigSEGV, msg: "leave with empty frame stack"}
		}
		v.sp = v.fp
		v.fp = v.fpStack[len(v.fpStack)-1]
		v.fpStack = v.fpStack[:len(v.fpStack)-1]
	case "FPUSH":
		v.push(v.fp)
	case "SYSCALL":
		num, err := v.imm24()
		if err != nil {
			return err
		}
		v.syscalls[int(num)]++
		return k.syscall(c, int(num))
	default:
		return &vmFault{signal: sigSEGV, msg: "unknown instruction " + op}
	}
	return nil
}
