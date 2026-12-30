package main

import (
	"bytes"
	"math/rand"
	"strings"
	"testing"
)

func TestGeneticCode(t *testing.T) {
	if len(codonOrder) != 64 {
		t.Fatalf("expected 64 codons, got %d", len(codonOrder))
	}
	seen := map[string]bool{}
	for _, c := range codonOrder {
		if seen[c] {
			t.Fatalf("duplicate codon %s", c)
		}
		seen[c] = true
		if aminoAcid[c] == 0 {
			t.Fatalf("missing amino acid for %s", c)
		}
	}
	for _, c := range stopCodons {
		if codonToOp[c] != "HALT" {
			t.Fatalf("stop codon %s should map to HALT, got %s", c, codonToOp[c])
		}
	}
	if codonToOp["AUG"] != "NOP" {
		t.Fatalf("AUG should be NOP, got %s", codonToOp["AUG"])
	}
	assigned := map[string]string{}
	for _, op := range opcodes {
		codon, ok := opToCodon[op]
		if !ok {
			t.Fatalf("opcode %s has no codon", op)
		}
		if prev, dup := assigned[codon]; dup {
			t.Fatalf("codon %s assigned to both %s and %s", codon, prev, op)
		}
		assigned[codon] = op
		if codonToOp[codon] != op {
			t.Fatalf("opcode %s mapped to %s but decodes as %s", op, codon, codonToOp[codon])
		}
	}
	if len(opcodes) != 61 {
		t.Fatalf("expected 61 opcodes (including NOP and HALT), got %d", len(opcodes))
	}
}

func randomSymbols(rng *rand.Rand, n int) []int {
	out := make([]int, n)
	for i := range out {
		out[i] = rng.Intn(64)
	}
	return out
}

func TestStrandRoundTrip(t *testing.T) {
	rng := rand.New(rand.NewSource(42))
	sizes := []int{0, 1, 2, 15, 30, 31, 32, 33, 62, 63, 100, 500, 2000}
	for _, n := range sizes {
		payload := randomSymbols(rng, n)
		meta := 0
		if n%2 == 1 {
			meta = n * 17
		}
		dna, err := encodeSymbols(payload, meta)
		if err != nil {
			t.Fatalf("size %d: encode: %v", n, err)
		}
		if err := validateStrand(dna); err != nil {
			t.Fatalf("size %d: invalid strand: %v", n, err)
		}
		got, gotMeta, err := decodeDNA(dna)
		if err != nil {
			t.Fatalf("size %d: decode: %v", n, err)
		}
		if gotMeta != meta {
			t.Fatalf("size %d: meta %d != %d", n, gotMeta, meta)
		}
		if len(got) != len(payload) {
			t.Fatalf("size %d: payload length %d != %d", n, len(got), len(payload))
		}
		for i := range payload {
			if got[i] != payload[i] {
				t.Fatalf("size %d: symbol %d: got %d want %d", n, i, got[i], payload[i])
			}
		}
	}
}

func TestStrandSynthesisConstraints(t *testing.T) {
	rng := rand.New(rand.NewSource(7))
	payload := randomSymbols(rng, 10000)
	dna, err := encodeSymbols(payload, 0)
	if err != nil {
		t.Fatalf("encode: %v", err)
	}
	if len(dna)%3 != 0 {
		t.Fatalf("length %d is not a multiple of 3", len(dna))
	}
	gc := gcContent(dna)
	if gc < 0.40 || gc > 0.60 {
		t.Fatalf("GC content %.3f out of range", gc)
	}
	if run := maxHomopolymer(dna); run > 3 {
		t.Fatalf("homopolymer run of %d bases", run)
	}
	if motifs := motifsFound(dna); len(motifs) != 0 {
		t.Fatalf("forbidden motifs present: %v", motifs)
	}
	for i := 0; i < len(dna); i++ {
		if !strings.ContainsRune("ACGT", rune(dna[i])) {
			t.Fatalf("invalid base %q", dna[i])
		}
	}
}

func TestCorruptedStrandRejected(t *testing.T) {
	rng := rand.New(rand.NewSource(9))
	payload := randomSymbols(rng, 400)
	dna, err := encodeSymbols(payload, 0)
	if err != nil {
		t.Fatalf("encode: %v", err)
	}
	damaged := []byte(dna)
	mid := len(damaged) / 2
	if damaged[mid] == 'A' {
		damaged[mid] = 'C'
	} else {
		damaged[mid] = 'A'
	}
	if _, _, err := decodeDNA(string(damaged)); err == nil {
		t.Fatal("expected a damaged strand to be rejected")
	}
}

func TestDecodeRejectsBadInput(t *testing.T) {
	cases := []string{"", "ACGTN", "ACGT", "hello world", "AAAA"}
	for _, input := range cases {
		if _, _, err := decodeDNA(input); err == nil {
			t.Fatalf("expected error for input %q", input)
		}
	}
}

func TestFileEmbedRoundTrip(t *testing.T) {
	rng := rand.New(rand.NewSource(123))
	for _, n := range []int{0, 1, 2, 3, 4, 255, 4096, 70000} {
		data := make([]byte, n)
		rng.Read(data)
		dna, err := encodeFile(data)
		if err != nil {
			t.Fatalf("size %d: encode: %v", n, err)
		}
		if err := validateStrand(dna); err != nil {
			t.Fatalf("size %d: invalid strand: %v", n, err)
		}
		got, err := decodeFile(dna)
		if err != nil {
			t.Fatalf("size %d: decode: %v", n, err)
		}
		if !bytes.Equal(got, data) {
			t.Fatalf("size %d: round-trip mismatch", n)
		}
	}
}

func TestDNAAcceptsFASTAAndRNA(t *testing.T) {
	rng := rand.New(rand.NewSource(11))
	payload := randomSymbols(rng, 120)
	dna, err := encodeSymbols(payload, 0)
	if err != nil {
		t.Fatalf("encode: %v", err)
	}
	var fasta strings.Builder
	fasta.WriteString(">test\n")
	for i := 0; i < len(dna); i += 70 {
		end := i + 70
		if end > len(dna) {
			end = len(dna)
		}
		fasta.WriteString(dna[i:end] + "\n")
	}
	got, _, err := decodeDNA(fasta.String())
	if err != nil {
		t.Fatalf("decode FASTA: %v", err)
	}
	if len(got) != len(payload) {
		t.Fatalf("FASTA payload length %d != %d", len(got), len(payload))
	}
	rna := strings.ReplaceAll(dna, "T", "U")
	if _, _, err := decodeDNA(rna); err != nil {
		t.Fatalf("decode RNA: %v", err)
	}
}
