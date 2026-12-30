package main

import "fmt"

func disasmAt(code []int, pc int) string {
	if pc < 0 || pc >= len(code) {
		return "<out of range>"
	}
	sym := code[pc]
	codon := codonOrder[sym]
	op := opOfSymbol(sym)
	head := fmt.Sprintf("%s(%c) %-8s", codon, aminoAcid[codon], op)
	if opHasImm(op) {
		if pc+4 < len(code) {
			v := int64(code[pc+1])<<18 | int64(code[pc+2])<<12 | int64(code[pc+3])<<6 | int64(code[pc+4])
			if op == "SYSCALL" {
				name := syscallNames[int(v)]
				if name == "" {
					name = "unknown"
				}
				return fmt.Sprintf("%s %s (%d)", head, name, v)
			}
			return fmt.Sprintf("%s %d", head, v)
		}
		return head + " <truncated>"
	}
	return head
}

func instructionSize(code []int, pc int) int {
	if pc < 0 || pc >= len(code) {
		return 1
	}
	if opHasImm(opOfSymbol(code[pc])) {
		return 5
	}
	return 1
}

func countInstructions(code []int) int {
	n := 0
	for pc := 0; pc < len(code); pc += instructionSize(code, pc) {
		n++
	}
	return n
}

func disassemble(code []int) []string {
	var lines []string
	for pc := 0; pc < len(code); {
		lines = append(lines, fmt.Sprintf("@%06d  %s", pc, disasmAt(code, pc)))
		pc += instructionSize(code, pc)
	}
	return lines
}
