package main

import (
	"fmt"
	"strings"
)

// The bio ISA: a 64-bit, byte-addressed stack machine whose instructions are
// real RNA codons from the standard genetic code table.
//
// Every instruction is one opcode codon, optionally followed by a 24-bit
// immediate encoded as four codons (base-64 digits). Code addresses are codon
// indices into the genome, so function pointers are just code addresses.

var codonOrder = []string{
	"UUU", "UUC", "UUA", "UUG", "UCU", "UCC", "UCA", "UCG",
	"UAU", "UAC", "UAA", "UAG", "UGU", "UGC", "UGA", "UGG",
	"CUU", "CUC", "CUA", "CUG", "CCU", "CCC", "CCA", "CCG",
	"CAU", "CAC", "CAA", "CAG", "CGU", "CGC", "CGA", "CGG",
	"AUU", "AUC", "AUA", "AUG", "ACU", "ACC", "ACA", "ACG",
	"AAU", "AAC", "AAA", "AAG", "AGU", "AGC", "AGA", "AGG",
	"GUU", "GUC", "GUA", "GUG", "GCU", "GCC", "GCA", "GCG",
	"GAU", "GAC", "GAA", "GAG", "GGU", "GGC", "GGA", "GGG",
}

const aminoAcidTable = "FFLLSSSSYY**CC*WLLLLPPPPHHQQRRRRIIIMTTTTNNKKSSRRVVVVAAAADDEEGGGG"

var (
	aminoAcid    map[string]byte
	codonValue   map[string]int
	opToCodon    map[string]string
	codonToOp    map[string]string
	syscallNames map[int]string
	signalNames  map[int]string
)

var stopCodons = []string{"UAA", "UAG", "UGA"}

const startCodon = "AUG"

var opcodes = []string{
	"NOP", "HALT", "PUSH", "POP", "DUP", "SWAP",
	"ADD", "SUB", "MUL", "DIV_S", "DIV_U", "MOD_S", "MOD_U", "NEG",
	"AND", "OR", "XOR", "SHL", "SHR_U", "SHR_S", "NOT",
	"EQ", "NE", "LT_S", "LT_U", "LE_S", "LE_U", "GT_S", "GT_U", "GE_S", "GE_U",
	"SEXT8", "SEXT16", "SEXT32", "SEXT1", "TRUNC8", "TRUNC16", "TRUNC32", "CTZ", "CLZ",
	"LOAD8", "LOAD8U", "LOAD16", "LOAD16U", "LOAD32", "LOAD32U", "LOAD64",
	"STORE8", "STORE16", "STORE32", "STORE64",
	"JMP", "JZ", "JNZ", "CALL", "CALL_INDIRECT", "RET", "ENTER", "LEAVE", "FPUSH", "SYSCALL",
}

// opHasImm reports whether an opcode is followed by a 24-bit immediate.
func opHasImm(op string) bool {
	switch op {
	case "PUSH", "JMP", "JZ", "JNZ", "CALL", "ENTER", "SYSCALL":
		return true
	}
	return false
}

const (
	sysWrite   = 1
	sysMmap    = 9
	sysYield   = 24
	sysGetPID  = 39
	sysFork    = 57
	sysExit    = 60
	sysWait4   = 61
	sysKill    = 62
	sysGetPPID = 110

	sigFPE  = 8
	sigKILL = 9
	sigUSR1 = 10
	sigSEGV = 11
	sigTERM = 15
)

func init() {
	aminoAcid = make(map[string]byte, len(codonOrder))
	codonValue = make(map[string]int, len(codonOrder))
	for i, c := range codonOrder {
		aminoAcid[c] = aminoAcidTable[i]
		codonValue[c] = i
	}

	opToCodon = map[string]string{"NOP": startCodon, "HALT": "UAA"}
	var remaining []string
	for _, c := range codonOrder {
		if c != "UAA" && c != "UAG" && c != "UGA" && c != startCodon {
			remaining = append(remaining, c)
		}
	}
	idx := 0
	for _, op := range opcodes {
		if op == "NOP" || op == "HALT" {
			continue
		}
		opToCodon[op] = remaining[idx]
		idx++
	}

	codonToOp = make(map[string]string, len(codonOrder))
	for _, c := range stopCodons {
		codonToOp[c] = "HALT"
	}
	codonToOp[startCodon] = "NOP"
	for op, c := range opToCodon {
		if op != "NOP" && op != "HALT" {
			codonToOp[c] = op
		}
	}
	for _, c := range codonOrder {
		if _, ok := codonToOp[c]; !ok {
			codonToOp[c] = "NOP"
		}
	}

	syscallNames = map[int]string{
		sysWrite:   "write",
		sysMmap:    "mmap",
		sysYield:   "sched_yield",
		sysGetPID:  "getpid",
		sysFork:    "fork",
		sysExit:    "exit",
		sysWait4:   "wait4",
		sysKill:    "kill",
		sysGetPPID: "getppid",
	}
	signalNames = map[int]string{
		sigFPE:  "SIGFPE",
		sigKILL: "SIGKILL",
		sigUSR1: "SIGUSR1",
		sigSEGV: "SIGSEGV",
		sigTERM: "SIGTERM",
	}
}

func codonOfValue(v int) string { return codonOrder[v&63] }

func valueOfCodon(codon string) int {
	return codonValue[strings.ToUpper(strings.ReplaceAll(codon, "T", "U"))]
}

func toDNA(codon string) string { return strings.ReplaceAll(codon, "U", "T") }

func opSymbol(op string) int { return codonValue[opToCodon[op]] }

func opOfSymbol(sym int) string { return codonToOp[codonOrder[sym&63]] }

func signalName(sig int) string {
	if name, ok := signalNames[sig]; ok {
		return name
	}
	return fmt.Sprintf("SIG%d", sig)
}
