package main

import (
	"encoding/binary"
	"fmt"
	"sort"
	"strings"
)

// The bio backend: lowers LLVM IR (compiled from real Linux kernel C by clang)
// to the codon ISA and lays out code + data into one executable genome.

const (
	dataBase  = 0x1000
	memSize   = 4 << 20
	stackBase = 1 << 20
	maxImm24  = 0xFFFFFF
)

type bioImage struct {
	entry int
	code  []int // codon symbols (0..63)
	data  []byte
}

type linkStats struct {
	functions  int
	codeCodons int
	dataBytes  int
	globals    int
}

type codeFixup struct {
	pos    int
	label  string
	isData bool
	offset int64
}

type dataReloc struct {
	offset int64
	symbol string
	addend int64
}

type linker struct {
	mods       []*irModule
	funcs      map[string]*irFunction
	funcOrder  []string
	globals    map[string]*irGlobal
	globalOrd  []string
	globalOff  map[string]int64
	globalSz   map[string]int64
	data       []byte
	dataRelocs []dataReloc
	code       []int
	fixups     []codeFixup
	labels     map[string]int
	labelSeq   int
	hostCalls  map[string]bool
}

func linkIRFiles(paths []string) (*bioImage, *linkStats, error) {
	l := &linker{
		funcs:     map[string]*irFunction{},
		globals:   map[string]*irGlobal{},
		globalOff: map[string]int64{},
		globalSz:  map[string]int64{},
		labels:    map[string]int{},
		hostCalls: map[string]bool{
			"bio_write": true, "bio_exit": true, "bio_fork": true, "bio_getpid": true,
			"bio_getppid": true, "bio_yield": true, "bio_wait": true, "bio_kill": true,
		},
	}
	for idx, path := range paths {
		mod, err := parseIRFile(path)
		if err != nil {
			return nil, nil, err
		}
		renameLocalGlobals(mod, idx)
		l.mods = append(l.mods, mod)
		for _, name := range mod.funcOrd {
			fn := mod.funcs[name]
			if _, dup := l.funcs[name]; dup {
				return nil, nil, fmt.Errorf("duplicate function definition %q", name)
			}
			l.funcs[name] = fn
			l.funcOrder = append(l.funcOrder, name)
		}
		for _, name := range mod.globalOrd {
			g := mod.globals[name]
			if g.external {
				continue
			}
			if isSpecialGlobal(g) {
				continue
			}
			if _, dup := l.globals[name]; dup {
				return nil, nil, fmt.Errorf("duplicate global definition %q", name)
			}
			l.globals[name] = g
			l.globalOrd = append(l.globalOrd, name)
		}
	}
	if _, ok := l.funcs["main"]; !ok {
		return nil, nil, fmt.Errorf("no main function in input modules")
	}
	if err := l.layoutData(); err != nil {
		return nil, nil, err
	}
	if err := l.emitRuntime(); err != nil {
		return nil, nil, err
	}
	for _, name := range l.funcOrder {
		if err := l.emitFunction(l.funcs[name]); err != nil {
			return nil, nil, fmt.Errorf("lowering %s: %v", name, err)
		}
	}
	if err := l.resolveFixups(); err != nil {
		return nil, nil, err
	}
	entry, ok := l.labels["fn:main"]
	if !ok {
		return nil, nil, fmt.Errorf("main was not emitted")
	}
	img := &bioImage{entry: entry, code: l.code, data: l.data}
	stats := &linkStats{
		functions:  len(l.funcs),
		codeCodons: len(l.code),
		dataBytes:  len(l.data),
		globals:    len(l.globals),
	}
	return img, stats, nil
}

// renameLocalGlobals gives private/internal globals a module-unique name and
// rewrites references so that link-once constants like @.str don't collide.
func renameLocalGlobals(mod *irModule, idx int) {
	rename := map[string]string{}
	for _, name := range mod.globalOrd {
		g := mod.globals[name]
		if g.external || !g.local {
			continue
		}
		newName := fmt.Sprintf("%s#m%d", name, idx)
		rename[name] = newName
		g.name = newName
		mod.globals[newName] = g
		delete(mod.globals, name)
		for i, n := range mod.globalOrd {
			if n == name {
				mod.globalOrd[i] = newName
				break
			}
		}
	}
	if len(rename) == 0 {
		return
	}
	fixOps := func(ops []operand) {
		for i := range ops {
			if ops[i].kind == opGlobal {
				if nn, ok := rename[ops[i].global]; ok {
					ops[i].global = nn
				}
			}
		}
	}
	for _, fn := range mod.funcs {
		for _, b := range fn.blocks {
			for _, in := range b.insts {
				fixOps(in.operands)
				fixOps(in.args)
				fixOps(in.indices)
				for i := range in.phiIn {
					if in.phiIn[i].val.kind == opGlobal {
						if nn, ok := rename[in.phiIn[i].val.global]; ok {
							in.phiIn[i].val.global = nn
						}
					}
				}
				if in.hasCallee && in.callee.kind == opGlobal {
					if nn, ok := rename[in.callee.global]; ok {
						in.callee.global = nn
					}
				}
			}
		}
	}
	for _, g := range mod.globals {
		if g.val != nil {
			g.val = renameConst(g.val, rename)
		}
	}
}

func renameConst(v constVal, rename map[string]string) constVal {
	switch x := v.(type) {
	case constGlobal:
		if nn, ok := rename[x.name]; ok {
			x.name = nn
		}
		return x
	case constAggregate:
		for i := range x.elems {
			x.elems[i] = renameConst(x.elems[i], rename)
		}
		return x
	}
	return v
}

func isSpecialGlobal(g *irGlobal) bool {
	if strings.HasPrefix(g.name, "llvm.") || strings.HasPrefix(g.name, "__UNIQUE_ID") {
		return true
	}
	if strings.Contains(g.section, "llvm.metadata") || strings.HasPrefix(g.section, ".discard") {
		return true
	}
	return false
}

func (l *linker) layoutData() error {
	// deterministic order: module order already in globalOrd
	for _, name := range l.globalOrd {
		g := l.globals[name]
		align := g.align
		if align <= 0 {
			align = typeAlign(g.typ, g.mod)
		}
		if align < 1 {
			align = 1
		}
		sz := typeSize(g.typ, g.mod)
		if sz < 0 {
			return fmt.Errorf("global %s has negative size", name)
		}
		off := alignUp(int64(len(l.data)), align)
		for int64(len(l.data)) < off {
			l.data = append(l.data, 0)
		}
		l.globalOff[name] = off
		l.globalSz[name] = sz
		for i := int64(0); i < sz; i++ {
			l.data = append(l.data, 0)
		}
	}
	for _, name := range l.globalOrd {
		g := l.globals[name]
		off := l.globalOff[name]
		if err := l.writeConst(g.typ, g.val, off, g.mod, int64(len(l.data))); err != nil {
			return fmt.Errorf("global %s initializer: %v", name, err)
		}
	}
	return nil
}

func (l *linker) writeConst(typ irType, val constVal, off int64, mod *irModule, limit int64) error {
	rt := resolveType(typ, mod)
	switch v := val.(type) {
	case constZero, constNull, constUndef:
		return nil
	case constInt:
		sz := typeSize(rt, mod)
		if sz > 8 {
			sz = 8
		}
		if off < 0 || off+sz > limit {
			return fmt.Errorf("constant write out of bounds")
		}
		u := uint64(v.v)
		for i := int64(0); i < sz; i++ {
			l.data[off+i] = byte(u >> (8 * i))
		}
		return nil
	case constInttoptr:
		if off < 0 || off+8 > limit {
			return fmt.Errorf("constant write out of bounds")
		}
		binary.LittleEndian.PutUint64(l.data[off:off+8], uint64(v.v))
		return nil
	case constString:
		if off < 0 || off+int64(len(v.data)) > limit {
			return fmt.Errorf("string initializer out of bounds")
		}
		copy(l.data[off:], v.data)
		return nil
	case constGlobal:
		l.dataRelocs = append(l.dataRelocs, dataReloc{offset: off, symbol: v.name, addend: v.offset})
		return nil
	case constAggregate:
		switch x := rt.(type) {
		case *structType:
			for i, elem := range v.elems {
				if i >= len(x.fields) {
					break
				}
				fo, ft, err := structFieldInfo(x, i, mod)
				if err != nil {
					return err
				}
				if err := l.writeConst(ft, elem, off+fo, mod, limit); err != nil {
					return err
				}
			}
			return nil
		case *arrayType:
			esz := typeSize(x.elem, mod)
			for i, elem := range v.elems {
				if i >= x.n {
					break
				}
				if err := l.writeConst(x.elem, elem, off+int64(i)*esz, mod, limit); err != nil {
					return err
				}
			}
			return nil
		default:
			// aggregate constant for a scalar type: treat as bytes if possible
			if len(v.elems) == 1 {
				return l.writeConst(rt, v.elems[0], off, mod, limit)
			}
			return fmt.Errorf("aggregate constant for non-aggregate type %v", rt)
		}
	}
	return fmt.Errorf("unsupported constant %T", val)
}

// ---------------------------------------------------------------------------
// Emitter primitives
// ---------------------------------------------------------------------------

func (l *linker) emitOp(op string) {
	l.code = append(l.code, opSymbol(op))
}

func (l *linker) emitImm(v int64) {
	if v < 0 || v > maxImm24 {
		panic(fmt.Sprintf("immediate %d out of 24-bit range", v))
	}
	l.code = append(l.code,
		int((v>>18)&63), int((v>>12)&63), int((v>>6)&63), int(v&63))
}

func (l *linker) emitOpImm(op string, v int64) {
	l.emitOp(op)
	l.emitImm(v)
}

func (l *linker) pushConst(v int64) {
	if v >= 0 && v <= maxImm24 {
		l.emitOpImm("PUSH", v)
		return
	}
	if v < 0 && v >= -maxImm24 {
		l.emitOpImm("PUSH", -v)
		l.emitOp("NEG")
		return
	}
	u := uint64(v)
	lo := int64(u & 0xFFFFFF)
	mid := int64((u >> 24) & 0xFFFFFF)
	hi := int64((u >> 48) & 0xFFFF)
	l.emitOpImm("PUSH", hi)
	l.emitOpImm("PUSH", 24)
	l.emitOp("SHL")
	l.emitOpImm("PUSH", mid)
	l.emitOp("OR")
	l.emitOpImm("PUSH", 24)
	l.emitOp("SHL")
	l.emitOpImm("PUSH", lo)
	l.emitOp("OR")
}

func (l *linker) emitLabelRef(label string) {
	pos := len(l.code)
	l.code = append(l.code, 0, 0, 0, 0)
	l.fixups = append(l.fixups, codeFixup{pos: pos, label: label})
}

func (l *linker) emitJump(op, label string) {
	l.emitOp(op)
	l.emitLabelRef(label)
}

func (l *linker) newLabel(prefix string) string {
	l.labelSeq++
	return fmt.Sprintf("%s_%d", prefix, l.labelSeq)
}

func (l *linker) mark(label string) {
	l.labels[label] = len(l.code)
}

func (l *linker) resolveFixups() error {
	for _, f := range l.fixups {
		var target int64
		if f.isData {
			off, ok := l.globalOff[f.label]
			if !ok {
				return fmt.Errorf("undefined data symbol @%s", f.label)
			}
			target = dataBase + off + f.offset
		} else {
			addr, ok := l.labels[f.label]
			if !ok {
				return fmt.Errorf("undefined code label %q", f.label)
			}
			target = int64(addr)
		}
		if target < 0 || target > maxImm24 {
			return fmt.Errorf("address %d for %s does not fit in 24 bits", target, f.label)
		}
		if f.pos+4 > len(l.code) {
			return fmt.Errorf("fixup out of range")
		}
		l.code[f.pos] = int((target >> 18) & 63)
		l.code[f.pos+1] = int((target >> 12) & 63)
		l.code[f.pos+2] = int((target >> 6) & 63)
		l.code[f.pos+3] = int(target & 63)
	}
	for _, r := range l.dataRelocs {
		if r.offset < 0 || r.offset+8 > int64(len(l.data)) {
			return fmt.Errorf("data relocation out of range")
		}
		var target int64
		if _, ok := l.funcs[r.symbol]; ok {
			addr, ok := l.labels["fn:"+r.symbol]
			if !ok {
				return fmt.Errorf("undefined function symbol @%s", r.symbol)
			}
			target = int64(addr)
		} else if off, ok := l.globalOff[r.symbol]; ok {
			target = dataBase + off + r.addend
		} else {
			return fmt.Errorf("unresolved external symbol @%s", r.symbol)
		}
		binary.LittleEndian.PutUint64(l.data[r.offset:r.offset+8], uint64(target))
	}
	return nil
}

// ---------------------------------------------------------------------------
// Runtime helpers (compiler-rt in bio assembly)
// ---------------------------------------------------------------------------

func (l *linker) emitSlotAddr(off int64) {
	l.emitOp("FPUSH")
	if off != 0 {
		l.emitOpImm("PUSH", off)
		l.emitOp("ADD")
	}
}

func (l *linker) emitStoreSlot(off int64) {
	l.emitSlotAddr(off)
	l.emitOp("STORE64")
}

func (l *linker) emitLoadSlot(off int64) {
	l.emitSlotAddr(off)
	l.emitOp("LOAD64")
}

func (l *linker) emitRuntime() error {
	l.emitMemcpyHelper()
	l.emitMemsetHelper()
	l.emitMemmoveHelper()
	return nil
}

// __bio_memcpy(dst, src, n): byte copy, returns dst.
func (l *linker) emitMemcpyHelper() {
	l.mark("fn:__bio_memcpy")
	l.emitOpImm("ENTER", 32)
	l.emitStoreSlot(16) // n
	l.emitStoreSlot(8)  // src
	l.emitStoreSlot(0)  // dst
	l.emitLoadSlot(0)
	l.emitStoreSlot(24) // saved original dst
	loop := l.newLabel("memcpy_loop")
	done := l.newLabel("memcpy_done")
	l.mark(loop)
	l.emitLoadSlot(16)
	l.emitJump("JZ", done)
	l.emitLoadSlot(8)
	l.emitOp("LOAD8U")
	l.emitLoadSlot(0)
	l.emitOp("STORE8")
	l.emitLoadSlot(0)
	l.emitOpImm("PUSH", 1)
	l.emitOp("ADD")
	l.emitStoreSlot(0)
	l.emitLoadSlot(8)
	l.emitOpImm("PUSH", 1)
	l.emitOp("ADD")
	l.emitStoreSlot(8)
	l.emitLoadSlot(16)
	l.emitOpImm("PUSH", 1)
	l.emitOp("SUB")
	l.emitStoreSlot(16)
	l.emitJump("JMP", loop)
	l.mark(done)
	l.emitLoadSlot(24)
	l.emitOp("LEAVE")
	l.emitOp("RET")
}

// __bio_memset(dst, val, n): byte fill, returns dst.
func (l *linker) emitMemsetHelper() {
	l.mark("fn:__bio_memset")
	l.emitOpImm("ENTER", 32)
	l.emitStoreSlot(16)
	l.emitStoreSlot(8)
	l.emitStoreSlot(0)
	l.emitLoadSlot(0)
	l.emitStoreSlot(24)
	loop := l.newLabel("memset_loop")
	done := l.newLabel("memset_done")
	l.mark(loop)
	l.emitLoadSlot(16)
	l.emitJump("JZ", done)
	l.emitLoadSlot(8)
	l.emitOp("TRUNC8")
	l.emitLoadSlot(0)
	l.emitOp("STORE8")
	l.emitLoadSlot(0)
	l.emitOpImm("PUSH", 1)
	l.emitOp("ADD")
	l.emitStoreSlot(0)
	l.emitLoadSlot(16)
	l.emitOpImm("PUSH", 1)
	l.emitOp("SUB")
	l.emitStoreSlot(16)
	l.emitJump("JMP", loop)
	l.mark(done)
	l.emitLoadSlot(24)
	l.emitOp("LEAVE")
	l.emitOp("RET")
}

// __bio_memmove(dst, src, n): overlap-safe copy, returns dst.
func (l *linker) emitMemmoveHelper() {
	l.mark("fn:__bio_memmove")
	l.emitOpImm("ENTER", 32)
	l.emitStoreSlot(24) // n
	l.emitStoreSlot(16) // src
	l.emitStoreSlot(8)  // dst
	l.emitLoadSlot(8)
	l.emitStoreSlot(0) // saved original dst
	backward := l.newLabel("memmove_back")
	loop := l.newLabel("memmove_loop")
	done := l.newLabel("memmove_done")
	// if n == 0 -> done; if dst >= src -> forward else backward
	l.emitLoadSlot(24)
	l.emitJump("JZ", done)
	l.emitLoadSlot(8)
	l.emitLoadSlot(16)
	l.emitOp("GT_U")
	l.emitJump("JNZ", backward)
	// forward copy
	l.mark(loop)
	l.emitLoadSlot(24)
	l.emitJump("JZ", done)
	l.emitLoadSlot(16)
	l.emitOp("LOAD8U")
	l.emitLoadSlot(8)
	l.emitOp("STORE8")
	l.emitLoadSlot(8)
	l.emitOpImm("PUSH", 1)
	l.emitOp("ADD")
	l.emitStoreSlot(8)
	l.emitLoadSlot(16)
	l.emitOpImm("PUSH", 1)
	l.emitOp("ADD")
	l.emitStoreSlot(16)
	l.emitLoadSlot(24)
	l.emitOpImm("PUSH", 1)
	l.emitOp("SUB")
	l.emitStoreSlot(24)
	l.emitJump("JMP", loop)
	// backward copy: dst += n, src += n; loop while n > 0: dst--, src--, n--; *dst = *src
	l.mark(backward)
	l.emitLoadSlot(8)
	l.emitLoadSlot(24)
	l.emitOp("ADD")
	l.emitStoreSlot(8)
	l.emitLoadSlot(16)
	l.emitLoadSlot(24)
	l.emitOp("ADD")
	l.emitStoreSlot(16)
	bloop := l.newLabel("memmove_bloop")
	l.mark(bloop)
	l.emitLoadSlot(24)
	l.emitJump("JZ", done)
	l.emitLoadSlot(8)
	l.emitOpImm("PUSH", 1)
	l.emitOp("SUB")
	l.emitStoreSlot(8)
	l.emitLoadSlot(16)
	l.emitOpImm("PUSH", 1)
	l.emitOp("SUB")
	l.emitStoreSlot(16)
	l.emitLoadSlot(16)
	l.emitOp("LOAD8U")
	l.emitLoadSlot(8)
	l.emitOp("STORE8")
	l.emitLoadSlot(24)
	l.emitOpImm("PUSH", 1)
	l.emitOp("SUB")
	l.emitStoreSlot(24)
	l.emitJump("JMP", bloop)
	l.mark(done)
	l.emitLoadSlot(0)
	l.emitOp("LEAVE")
	l.emitOp("RET")
}

// ---------------------------------------------------------------------------
// Function lowering
// ---------------------------------------------------------------------------

type funcGen struct {
	l          *linker
	fn         *irFunction
	mod        *irModule
	slots      map[string]int64
	allocaOff  map[string]int64 // alloca result name -> storage offset
	allocaSize map[string]int64
	frameSize  int64
	blockKey   map[string]string
	phis       map[string][]*inst
	curBlock   string
}

func (l *linker) emitFunction(fn *irFunction) error {
	g := &funcGen{
		l:          l,
		fn:         fn,
		mod:        fn.mod,
		slots:      map[string]int64{},
		allocaOff:  map[string]int64{},
		allocaSize: map[string]int64{},
		blockKey:   map[string]string{},
		phis:       map[string][]*inst{},
	}
	// assign block label keys and collect phis
	for _, b := range fn.blocks {
		g.blockKey[b.label] = l.newLabel("blk")
		for _, in := range b.insts {
			if in.op == "phi" {
				g.phis[b.label] = append(g.phis[b.label], in)
			}
		}
	}
	// frame layout: param slots, SSA slots, alloca storage
	var off int64
	for _, p := range fn.params {
		if _, dup := g.slots[p.name]; dup {
			return fmt.Errorf("duplicate parameter name %%%s", p.name)
		}
		g.slots[p.name] = off
		off += 8
	}
	// SSA result slots
	for _, b := range fn.blocks {
		for _, in := range b.insts {
			if in.result == "" {
				continue
			}
			if _, dup := g.slots[in.result]; dup {
				return fmt.Errorf("duplicate SSA name %%%s", in.result)
			}
			g.slots[in.result] = off
			off += 8
		}
	}
	// alloca storage
	for _, b := range fn.blocks {
		for _, in := range b.insts {
			if in.op != "alloca" {
				continue
			}
			align := typeAlign(in.typ, g.mod)
			if align < 8 {
				align = 8
			}
			off = alignUp(off, align)
			sz := typeSize(in.typ, g.mod)
			if in.allocaCount != nil {
				if in.allocaCount.kind != opInt {
					return fmt.Errorf("dynamic alloca is not supported")
				}
				sz *= in.allocaCount.imm
			}
			if sz < 1 {
				sz = 1
			}
			g.allocaOff[in.result] = off
			g.allocaSize[in.result] = sz
			off += sz
		}
	}
	g.frameSize = alignUp(off, 16)

	// prologue
	l.mark("fn:" + fn.name)
	l.emitOpImm("ENTER", g.frameSize)
	// store params from operand stack (arg0 pushed first, argN-1 on top)
	for i := len(fn.params) - 1; i >= 0; i-- {
		g.emitStoreSlot(g.slots[fn.params[i].name])
	}
	// materialise alloca addresses into their SSA slots
	for _, b := range fn.blocks {
		for _, in := range b.insts {
			if in.op != "alloca" {
				continue
			}
			g.emitSlotAddr(g.allocaOff[in.result])
			g.emitStoreSlot(g.slots[in.result])
		}
	}

	// blocks
	for bi, b := range fn.blocks {
		g.curBlock = b.label
		l.mark(g.blockKey[b.label])
		for _, in := range b.insts {
			if isTerminator(in.op) {
				if err := g.emitTerminator(in, b); err != nil {
					return err
				}
				continue
			}
			if err := g.emitInst(in); err != nil {
				return err
			}
		}
		_ = bi
	}
	return nil
}

func isTerminator(op string) bool {
	switch op {
	case "br", "ret", "switch", "unreachable":
		return true
	}
	return false
}

func (g *funcGen) emitSlotAddr(off int64)  { g.l.emitSlotAddr(off) }
func (g *funcGen) emitStoreSlot(off int64) { g.l.emitStoreSlot(off) }
func (g *funcGen) emitLoadSlot(off int64)  { g.l.emitLoadSlot(off) }

func (g *funcGen) storeResult(name string) {
	off, ok := g.slots[name]
	if !ok {
		panic("unknown SSA result " + name)
	}
	g.emitStoreSlot(off)
}

func intBitsOf(t irType, mod *irModule) int {
	if it, ok := isIntegerType(t, mod); ok {
		return it.bits
	}
	return 64
}

func (g *funcGen) emitMask(bits int) {
	switch {
	case bits <= 1:
		g.l.emitOpImm("PUSH", 1)
		g.l.emitOp("AND")
	case bits <= 8:
		g.l.emitOp("TRUNC8")
	case bits <= 16:
		g.l.emitOp("TRUNC16")
	case bits <= 32:
		g.l.emitOp("TRUNC32")
	}
}

func (g *funcGen) emitSignExtend(bits int) {
	switch {
	case bits <= 1:
		g.l.emitOp("SEXT1")
	case bits <= 8:
		g.l.emitOp("SEXT8")
	case bits <= 16:
		g.l.emitOp("SEXT16")
	case bits <= 32:
		g.l.emitOp("SEXT32")
	}
}

// loadTyped pushes operand value and canonicalises it: integers narrower than
// 64 bits are kept zero-extended.
func (g *funcGen) loadTyped(op operand) error {
	if err := g.loadRaw(op); err != nil {
		return err
	}
	if it, ok := isIntegerType(op.typ, g.mod); ok && it.bits < 64 {
		g.emitMask(it.bits)
	}
	return nil
}

func (g *funcGen) loadRaw(op operand) error {
	switch op.kind {
	case opReg:
		off, ok := g.slots[op.reg]
		if !ok {
			return fmt.Errorf("undefined SSA value %%%s", op.reg)
		}
		g.emitLoadSlot(off)
		return nil
	case opInt:
		g.l.pushConst(op.imm)
		return nil
	case opNull, opUndef:
		g.l.pushConst(0)
		return nil
	case opGlobal:
		name := op.global
		if _, ok := g.l.globals[name]; ok {
			g.l.emitOp("PUSH")
			pos := len(g.l.code)
			g.l.code = append(g.l.code, 0, 0, 0, 0)
			g.l.fixups = append(g.l.fixups, codeFixup{pos: pos, label: name, isData: true, offset: op.offset})
			return nil
		}
		if _, ok := g.l.funcs[name]; ok {
			g.l.emitOp("PUSH")
			pos := len(g.l.code)
			g.l.code = append(g.l.code, 0, 0, 0, 0)
			g.l.fixups = append(g.l.fixups, codeFixup{pos: pos, label: "fn:" + name})
			return nil
		}
		if strings.HasPrefix(name, "__bio_") {
			g.l.emitOp("PUSH")
			pos := len(g.l.code)
			g.l.code = append(g.l.code, 0, 0, 0, 0)
			g.l.fixups = append(g.l.fixups, codeFixup{pos: pos, label: "fn:" + name})
			return nil
		}
		if g.l.hostCalls[name] {
			return fmt.Errorf("cannot take address of host hook %s", name)
		}
		return fmt.Errorf("reference to undefined external @%s", name)
	}
	return fmt.Errorf("unsupported operand kind %d", op.kind)
}

func (g *funcGen) emitInst(in *inst) error {
	switch in.op {
	case "alloca", "phi":
		return nil
	case "load":
		if err := g.loadTyped(in.operands[0]); err != nil {
			return err
		}
		rt := resolveType(in.typ, g.mod)
		switch x := rt.(type) {
		case *ptrType:
			g.l.emitOp("LOAD64")
		case *intType:
			switch {
			case x.bits <= 8:
				g.l.emitOp("LOAD8U")
			case x.bits <= 16:
				g.l.emitOp("LOAD16U")
			case x.bits <= 32:
				g.l.emitOp("LOAD32U")
			default:
				g.l.emitOp("LOAD64")
			}
		default:
			return fmt.Errorf("load of aggregate type %v not supported", in.typ)
		}
		g.storeResult(in.result)
		return nil
	case "store":
		val := in.operands[0]
		ptr := in.operands[1]
		if err := g.loadTyped(val); err != nil {
			return err
		}
		if err := g.loadTyped(ptr); err != nil {
			return err
		}
		rt := resolveType(in.typ, g.mod)
		switch x := rt.(type) {
		case *ptrType:
			g.l.emitOp("STORE64")
		case *intType:
			switch {
			case x.bits <= 8:
				g.l.emitOp("STORE8")
			case x.bits <= 16:
				g.l.emitOp("STORE16")
			case x.bits <= 32:
				g.l.emitOp("STORE32")
			default:
				g.l.emitOp("STORE64")
			}
		default:
			return fmt.Errorf("store of aggregate type %v not supported", in.typ)
		}
		return nil
	case "getelementptr":
		constOff, dyn, err := gepOffset(in.sourceType, in.indices, g.mod)
		if err != nil {
			return err
		}
		if err := g.loadTyped(in.operands[0]); err != nil {
			return err
		}
		for _, term := range dyn {
			if err := g.loadTyped(term.op); err != nil {
				return err
			}
			bits := intBitsOf(term.op.typ, g.mod)
			if bits < 64 {
				g.emitSignExtend(bits)
			}
			if term.scale != 1 {
				g.l.pushConst(term.scale)
				g.l.emitOp("MUL")
			}
			g.l.emitOp("ADD")
		}
		if constOff != 0 {
			g.l.pushConst(constOff)
			g.l.emitOp("ADD")
		}
		g.storeResult(in.result)
		return nil
	case "icmp":
		return g.emitICmp(in)
	case "add", "sub", "mul", "udiv", "sdiv", "urem", "srem", "shl", "lshr", "ashr", "and", "or", "xor":
		return g.emitBinary(in)
	case "zext", "sext", "trunc", "ptrtoint", "inttoptr", "bitcast":
		return g.emitCast(in)
	case "select":
		return g.emitSelect(in)
	case "call":
		return g.emitCall(in)
	}
	return fmt.Errorf("unsupported instruction %q", in.op)
}

func (g *funcGen) emitICmp(in *inst) error {
	lhs, rhs := in.operands[0], in.operands[1]
	bits := intBitsOf(lhs.typ, g.mod)
	signed := strings.HasPrefix(in.pred, "s")
	if err := g.loadTyped(lhs); err != nil {
		return err
	}
	if signed && bits < 64 {
		g.emitSignExtend(bits)
	}
	if err := g.loadTyped(rhs); err != nil {
		return err
	}
	if signed && bits < 64 {
		g.emitSignExtend(bits)
	}
	var op string
	switch in.pred {
	case "eq":
		op = "EQ"
	case "ne":
		op = "NE"
	case "slt":
		op = "LT_S"
	case "sle":
		op = "LE_S"
	case "sgt":
		op = "GT_S"
	case "sge":
		op = "GE_S"
	case "ult":
		op = "LT_U"
	case "ule":
		op = "LE_U"
	case "ugt":
		op = "GT_U"
	case "uge":
		op = "GE_U"
	default:
		return fmt.Errorf("unsupported icmp predicate %q", in.pred)
	}
	g.l.emitOp(op)
	g.storeResult(in.result)
	return nil
}

func (g *funcGen) emitBinary(in *inst) error {
	lhs, rhs := in.operands[0], in.operands[1]
	bits := intBitsOf(lhs.typ, g.mod)
	signedInputs := in.op == "sdiv" || in.op == "srem" || in.op == "ashr"
	if err := g.loadTyped(lhs); err != nil {
		return err
	}
	if signedInputs && bits < 64 {
		g.emitSignExtend(bits)
	}
	if err := g.loadTyped(rhs); err != nil {
		return err
	}
	if signedInputs && bits < 64 {
		g.emitSignExtend(bits)
	}
	var op string
	switch in.op {
	case "add":
		op = "ADD"
	case "sub":
		op = "SUB"
	case "mul":
		op = "MUL"
	case "udiv":
		op = "DIV_U"
	case "sdiv":
		op = "DIV_S"
	case "urem":
		op = "MOD_U"
	case "srem":
		op = "MOD_S"
	case "shl":
		op = "SHL"
	case "lshr":
		op = "SHR_U"
	case "ashr":
		op = "SHR_S"
	case "and":
		op = "AND"
	case "or":
		op = "OR"
	case "xor":
		op = "XOR"
	}
	g.l.emitOp(op)
	if bits < 64 {
		g.emitMask(bits)
	}
	g.storeResult(in.result)
	return nil
}

func (g *funcGen) emitCast(in *inst) error {
	src := in.operands[0]
	srcBits := intBitsOf(src.typ, g.mod)
	dstBits := intBitsOf(in.dstType, g.mod)
	_, srcIsInt := isIntegerType(src.typ, g.mod)
	_, dstIsInt := isIntegerType(in.dstType, g.mod)
	if err := g.loadTyped(src); err != nil {
		return err
	}
	switch in.op {
	case "zext":
		// already zero-extended; mask to destination width
		if dstIsInt && dstBits < 64 {
			g.emitMask(dstBits)
		}
	case "sext":
		if srcIsInt && srcBits < 64 {
			g.emitSignExtend(srcBits)
		}
		if dstIsInt && dstBits < 64 {
			g.emitMask(dstBits)
		}
	case "trunc":
		if dstIsInt {
			g.emitMask(dstBits)
		}
	case "ptrtoint":
		if dstIsInt && dstBits < 64 {
			g.emitMask(dstBits)
		}
	case "inttoptr":
		if srcIsInt && srcBits < 64 {
			g.emitMask(srcBits)
		}
	case "bitcast":
		if dstIsInt && dstBits < 64 {
			g.emitMask(dstBits)
		}
	}
	g.storeResult(in.result)
	return nil
}

func (g *funcGen) emitSelect(in *inst) error {
	cond := in.operands[0]
	tval := in.operands[1]
	fval := in.operands[2]
	lFalse := g.l.newLabel("sel_false")
	lEnd := g.l.newLabel("sel_end")
	if err := g.loadTyped(cond); err != nil {
		return err
	}
	g.l.emitJump("JZ", lFalse)
	if err := g.loadTyped(tval); err != nil {
		return err
	}
	g.storeResult(in.result)
	g.l.emitJump("JMP", lEnd)
	g.l.mark(lFalse)
	if err := g.loadTyped(fval); err != nil {
		return err
	}
	g.storeResult(in.result)
	g.l.mark(lEnd)
	return nil
}

func (g *funcGen) emitCall(in *inst) error {
	if in.isAsm {
		if strings.TrimSpace(in.asmText) == "" {
			return nil
		}
		if strings.Contains(in.asmText, "bsf") {
			if len(in.args) != 1 {
				return fmt.Errorf("bsf asm call expects 1 argument")
			}
			if err := g.loadTyped(in.args[0]); err != nil {
				return err
			}
			g.l.emitOp("CTZ")
			if in.result != "" {
				g.storeResult(in.result)
			}
			return nil
		}
		if strings.Contains(in.asmText, "bsr") {
			if len(in.args) != 1 {
				return fmt.Errorf("bsr asm call expects 1 argument")
			}
			if err := g.loadTyped(in.args[0]); err != nil {
				return err
			}
			g.l.emitOp("CLZ")
			g.l.emitOpImm("PUSH", 63)
			g.l.emitOp("SUB")
			if in.result != "" {
				g.storeResult(in.result)
			}
			return nil
		}
		if strings.Contains(in.asmText, "ud2") || strings.Contains(in.asmText, "0x0f, 0x0b") {
			g.l.pushConst(132)
			g.l.emitOp("HALT")
			return nil
		}
		return fmt.Errorf("unsupported inline asm %q", in.asmText)
	}
	if in.calleeName != "" {
		name := in.calleeName
		switch {
		case strings.HasPrefix(name, "llvm.memcpy"), strings.HasPrefix(name, "llvm.memmove"):
			if len(in.args) < 3 {
				return fmt.Errorf("%s expects 3 args", name)
			}
			for i := 0; i < 3; i++ {
				if err := g.loadTyped(in.args[i]); err != nil {
					return err
				}
			}
			helper := "__bio_memcpy"
			if strings.HasPrefix(name, "llvm.memmove") {
				helper = "__bio_memmove"
			}
			g.l.emitJump("CALL", "fn:"+helper)
			g.l.emitOp("POP")
			return nil
		case strings.HasPrefix(name, "llvm.memset"):
			if len(in.args) < 3 {
				return fmt.Errorf("llvm.memset expects 3 args")
			}
			for i := 0; i < 3; i++ {
				if err := g.loadTyped(in.args[i]); err != nil {
					return err
				}
			}
			g.l.emitJump("CALL", "fn:__bio_memset")
			g.l.emitOp("POP")
			return nil
		case strings.HasPrefix(name, "llvm.cttz"):
			if len(in.args) < 1 {
				return fmt.Errorf("llvm.cttz expects an argument")
			}
			if err := g.loadTyped(in.args[0]); err != nil {
				return err
			}
			g.l.emitOp("CTZ")
			if in.result != "" {
				g.storeResult(in.result)
			}
			return nil
		case strings.HasPrefix(name, "llvm.ctlz"):
			if len(in.args) < 1 {
				return fmt.Errorf("llvm.ctlz expects an argument")
			}
			if err := g.loadTyped(in.args[0]); err != nil {
				return err
			}
			g.l.emitOp("CLZ")
			if in.result != "" {
				g.storeResult(in.result)
			}
			return nil
		case strings.HasPrefix(name, "llvm.is.constant"):
			val := int64(0)
			if len(in.args) > 0 && (in.args[0].kind == opInt || in.args[0].kind == opGlobal) {
				val = 1
			}
			g.l.pushConst(val)
			if in.result != "" {
				g.storeResult(in.result)
			}
			return nil
		case strings.HasPrefix(name, "llvm."):
			return fmt.Errorf("unsupported LLVM intrinsic %s", name)
		}
		if name == "bio_write" {
			if len(in.args) != 2 {
				return fmt.Errorf("bio_write expects 2 args")
			}
			g.l.pushConst(1) // fd 1
			if err := g.loadTyped(in.args[0]); err != nil {
				return err
			}
			if err := g.loadTyped(in.args[1]); err != nil {
				return err
			}
			g.l.emitOpImm("SYSCALL", sysWrite)
			if in.result != "" {
				g.storeResult(in.result)
			}
			return nil
		}
		switch name {
		case "bio_exit", "bio_wait", "bio_kill", "bio_fork", "bio_getpid", "bio_getppid", "bio_yield":
			wantArgs := map[string]int{"bio_exit": 1, "bio_wait": 1, "bio_kill": 2, "bio_fork": 0, "bio_getpid": 0, "bio_getppid": 0, "bio_yield": 0}[name]
			if len(in.args) != wantArgs {
				return fmt.Errorf("%s expects %d arg(s), got %d", name, wantArgs, len(in.args))
			}
			for _, arg := range in.args {
				if err := g.loadTyped(arg); err != nil {
					return err
				}
			}
			num := map[string]int{"bio_exit": sysExit, "bio_wait": sysWait4, "bio_kill": sysKill, "bio_fork": sysFork, "bio_getpid": sysGetPID, "bio_getppid": sysGetPPID, "bio_yield": sysYield}[name]
			g.l.emitOpImm("SYSCALL", int64(num))
			if in.result != "" {
				g.storeResult(in.result)
			}
			return nil
		}
		if name == "memcpy" || name == "memmove" || name == "memset" {
			if len(in.args) < 3 {
				return fmt.Errorf("%s expects 3 args", name)
			}
			for i := 0; i < 3; i++ {
				if err := g.loadTyped(in.args[i]); err != nil {
					return err
				}
			}
			g.l.emitJump("CALL", "fn:__bio_"+name)
			if in.result != "" {
				g.storeResult(in.result)
			} else {
				g.l.emitOp("POP")
			}
			return nil
		}
		if _, ok := g.l.funcs[name]; !ok {
			if strings.HasPrefix(name, "__bio_") {
				// runtime helper
			} else {
				return fmt.Errorf("call to undefined external function @%s", name)
			}
		}
		for _, arg := range in.args {
			if err := g.loadTyped(arg); err != nil {
				return err
			}
		}
		g.l.emitJump("CALL", "fn:"+name)
		if in.result != "" {
			g.storeResult(in.result)
		}
		return nil
	}
	// indirect call: args first, then target on top; CALL_INDIRECT pops target
	for _, arg := range in.args {
		if err := g.loadTyped(arg); err != nil {
			return err
		}
	}
	if err := g.loadTyped(in.callee); err != nil {
		return err
	}
	g.l.emitOp("CALL_INDIRECT")
	if in.result != "" {
		g.storeResult(in.result)
	}
	return nil
}

func (g *funcGen) emitEdgeCopies(fromLabel, toLabel string) error {
	phis := g.phis[toLabel]
	for _, phi := range phis {
		var incoming *operand
		for i := range phi.phiIn {
			if phi.phiIn[i].label == fromLabel {
				incoming = &phi.phiIn[i].val
				break
			}
		}
		if incoming == nil {
			continue
		}
		if err := g.loadTyped(*incoming); err != nil {
			return err
		}
		g.storeResult(phi.result)
	}
	return nil
}

func (g *funcGen) emitTerminator(in *inst, b *irBlock) error {
	cur := b.label
	switch in.op {
	case "br":
		if len(in.targets) == 1 {
			if err := g.emitEdgeCopies(cur, in.targets[0]); err != nil {
				return err
			}
			g.l.emitJump("JMP", g.blockKey[in.targets[0]])
			return nil
		}
		lFalse := g.l.newLabel("br_false")
		if err := g.loadTyped(in.operands[0]); err != nil {
			return err
		}
		g.l.emitJump("JZ", lFalse)
		if err := g.emitEdgeCopies(cur, in.targets[0]); err != nil {
			return err
		}
		g.l.emitJump("JMP", g.blockKey[in.targets[0]])
		g.l.mark(lFalse)
		if err := g.emitEdgeCopies(cur, in.targets[1]); err != nil {
			return err
		}
		g.l.emitJump("JMP", g.blockKey[in.targets[1]])
		return nil
	case "ret":
		if len(in.operands) > 0 {
			if err := g.loadTyped(in.operands[0]); err != nil {
				return err
			}
		}
		g.l.emitOp("LEAVE")
		g.l.emitOp("RET")
		return nil
	case "unreachable":
		g.l.emitOp("HALT")
		return nil
	case "switch":
		cond := in.operands[0]
		var trampolines []string
		for _, c := range in.switchCases {
			if err := g.loadTyped(cond); err != nil {
				return err
			}
			g.l.pushConst(c.val)
			g.l.emitOp("EQ")
			tramp := g.l.newLabel("sw_case")
			trampolines = append(trampolines, tramp)
			g.l.emitJump("JNZ", tramp)
		}
		if err := g.emitEdgeCopies(cur, in.switchDefault); err != nil {
			return err
		}
		g.l.emitJump("JMP", g.blockKey[in.switchDefault])
		for i, c := range in.switchCases {
			g.l.mark(trampolines[i])
			if err := g.emitEdgeCopies(cur, c.label); err != nil {
				return err
			}
			g.l.emitJump("JMP", g.blockKey[c.label])
		}
		return nil
	}
	return fmt.Errorf("unknown terminator %s", in.op)
}

// ---------------------------------------------------------------------------
// Image serialization
// ---------------------------------------------------------------------------

func serializeBioImage(img *bioImage) ([]int, error) {
	if img.entry < 0 || img.entry > maxImm24 {
		return nil, fmt.Errorf("entry point out of range")
	}
	if len(img.code) > maxImm24 {
		return nil, fmt.Errorf("genome too large: %d code codons (max %d)", len(img.code), maxImm24)
	}
	if len(img.data) > maxImm24 {
		return nil, fmt.Errorf("data segment too large: %d bytes", len(img.data))
	}
	payload := make([]int, 0, 12+len(img.code)+len(img.data)*4/3+4)
	payload = append(payload, base64Digits(img.entry, 4)...)
	payload = append(payload, base64Digits(len(img.code), 4)...)
	payload = append(payload, base64Digits(len(img.data), 4)...)
	payload = append(payload, img.code...)
	payload = append(payload, encodeBytes(img.data)...)
	return payload, nil
}

func deserializeBioImage(payload []int) (*bioImage, error) {
	if len(payload) < 12 {
		return nil, fmt.Errorf("image payload too short")
	}
	entry := undigits(payload[0:4])
	codeLen := undigits(payload[4:8])
	dataLen := undigits(payload[8:12])
	if 12+codeLen > len(payload) {
		return nil, fmt.Errorf("image code section out of range")
	}
	code := append([]int(nil), payload[12:12+codeLen]...)
	dataSymbols := payload[12+codeLen:]
	data, err := decodeBytes(dataSymbols, dataLen)
	if err != nil {
		return nil, err
	}
	if len(dataSymbols) != (dataLen+2)/3*4 {
		return nil, fmt.Errorf("image data section has unexpected length")
	}
	if entry < 0 || entry >= len(code) {
		return nil, fmt.Errorf("image entry point %d outside code", entry)
	}
	return &bioImage{entry: entry, code: code, data: data}, nil
}

func sortedKeys(m map[string]int) []string {
	out := make([]string, 0, len(m))
	for k := range m {
		out = append(out, k)
	}
	sort.Strings(out)
	return out
}
