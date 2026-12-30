package main

import (
	"crypto/sha256"
	"fmt"
	"hash/crc32"
	"strings"
)

// DNA synthesis layer.
//
// A genome is a stream of 6-bit codon symbols rendered as DNA. To make the
// strand manufacturable it must satisfy:
//   - GC content between 40% and 60%
//   - no homopolymer run longer than 3 bases
//   - no common restriction sites (EcoRI, BsaI, BsmBI, NotI)
//
// Each block is self-describing: one raw 6-bit seed followed by up to 31
// payload symbols XOR-masked with a keystream derived from that seed. While
// writing a block the encoder tries seeds 0..63 and keeps the first one whose
// rendered DNA passes the synthesis checks, including the junction with the
// previous block. The seed travels in the strand, so decoding is lossless.
// A CRC32 in the header catches synthesis damage.

const (
	blockPayload   = 31
	headerFields   = 19
	strandVersion  = 1
	maxRun         = 3
	gcMin          = 0.40
	gcMax          = 0.60
	junctionWindow = 7 // longest forbidden motif is 8 bases
)

var (
	magic           = []int{1, 11, 23, 53} // "BLX1" in the 6-bit symbol alphabet
	forbiddenMotifs = []string{"GAATTC", "GGTCTC", "GAGACC", "CGTCTC", "GAGACG", "GCGGCCGC"}
	dnaAlphabet     = map[byte]bool{'A': true, 'C': true, 'G': true, 'T': true}
)

func keystream(seed int, tag string, count int) []int {
	out := make([]int, 0, count)
	for counter := 0; len(out) < count; counter++ {
		sum := sha256.Sum256([]byte(fmt.Sprintf("biolinux:%d:%s:%d", seed, tag, counter)))
		for _, b := range sum {
			out = append(out, int(b&63))
			if len(out) == count {
				break
			}
		}
	}
	return out
}

func xorSymbols(symbols, key []int) []int {
	out := make([]int, len(symbols))
	for i := range symbols {
		out[i] = (symbols[i] ^ key[i]) & 63
	}
	return out
}

func base64Digits(value, count int) []int {
	out := make([]int, count)
	for i := 0; i < count; i++ {
		out[i] = (value >> (6 * (count - 1 - i))) & 63
	}
	return out
}

func undigits(digits []int) int {
	v := 0
	for _, d := range digits {
		v = (v << 6) | (d & 63)
	}
	return v
}

func renderSymbols(symbols []int) string {
	var b strings.Builder
	b.Grow(len(symbols) * 3)
	for _, s := range symbols {
		b.WriteString(toDNA(codonOfValue(s)))
	}
	return b.String()
}

func gcOK(bases string) bool {
	if len(bases) == 0 {
		return true
	}
	gc := 0
	for i := 0; i < len(bases); i++ {
		if bases[i] == 'G' || bases[i] == 'C' {
			gc++
		}
	}
	ratio := float64(gc) / float64(len(bases))
	return ratio >= gcMin && ratio <= gcMax
}

func noHomopolymer(bases string) bool {
	run := 1
	for i := 1; i < len(bases); i++ {
		if bases[i] == bases[i-1] {
			run++
			if run > maxRun {
				return false
			}
		} else {
			run = 1
		}
	}
	return true
}

func noMotifs(bases string) bool {
	for _, m := range forbiddenMotifs {
		if strings.Contains(bases, m) {
			return false
		}
	}
	return true
}

func blockOK(bases, prevTail string) bool {
	junction := prevTail + bases
	return gcOK(bases) && noHomopolymer(junction) && noMotifs(junction)
}

func tailOf(s string, n int) string {
	if len(s) <= n {
		return s
	}
	return s[len(s)-n:]
}

func gcContent(dna string) float64 {
	if len(dna) == 0 {
		return 0
	}
	gc := 0
	for i := 0; i < len(dna); i++ {
		if dna[i] == 'G' || dna[i] == 'C' {
			gc++
		}
	}
	return float64(gc) / float64(len(dna))
}

func maxHomopolymer(dna string) int {
	best, run := 1, 1
	for i := 1; i < len(dna); i++ {
		if dna[i] == dna[i-1] {
			run++
			if run > best {
				best = run
			}
		} else {
			run = 1
		}
	}
	if len(dna) == 0 {
		return 0
	}
	return best
}

func motifsFound(dna string) []string {
	var found []string
	for _, m := range forbiddenMotifs {
		if strings.Contains(dna, m) {
			found = append(found, m)
		}
	}
	return found
}

func validateStrand(dna string) error {
	if len(dna) == 0 {
		return fmt.Errorf("empty strand")
	}
	for i := 0; i < len(dna); i++ {
		if !dnaAlphabet[dna[i]] {
			return fmt.Errorf("invalid base %q at position %d", dna[i], i)
		}
	}
	if len(dna)%3 != 0 {
		return fmt.Errorf("strand length is not a multiple of 3")
	}
	if !gcOK(dna) {
		return fmt.Errorf("global GC content out of range")
	}
	if !noHomopolymer(dna) {
		return fmt.Errorf("homopolymer run longer than %d", maxRun)
	}
	if !noMotifs(dna) {
		return fmt.Errorf("forbidden restriction site present")
	}
	return nil
}

func blockCount(payloadLen int) int {
	if payloadLen == 0 {
		return 0
	}
	return (payloadLen + blockPayload - 1) / blockPayload
}

// encodeSymbols renders a codon-symbol payload as a constrained DNA strand.
func encodeSymbols(payload []int, meta int) (string, error) {
	for _, s := range payload {
		if s < 0 || s >= 64 {
			return "", fmt.Errorf("payload symbols must be 6-bit values")
		}
	}
	if len(payload) >= 1<<24 {
		return "", fmt.Errorf("payload too large for a single strand (max 16777215 codons)")
	}
	if meta < 0 || meta >= 1<<24 {
		return "", fmt.Errorf("meta value out of range")
	}
	crc := crc32.ChecksumIEEE(symbolBytes(payload))

	fields := make([]int, 0, headerFields)
	fields = append(fields, magic...)
	fields = append(fields, strandVersion)
	fields = append(fields, base64Digits(len(payload), 4)...)
	fields = append(fields, base64Digits(meta, 4)...)
	fields = append(fields, base64Digits(int(crc), 6)...)
	if len(fields) != headerFields {
		return "", fmt.Errorf("internal error: header size %d", len(fields))
	}

	var sb strings.Builder
	prevTail := ""

	headerBases := ""
	for seed := 0; seed < 64; seed++ {
		masked := xorSymbols(fields, keystream(seed, "header", headerFields))
		bases := renderSymbols(append([]int{seed}, masked...))
		if blockOK(bases, prevTail) {
			headerBases = bases
			break
		}
	}
	if headerBases == "" {
		return "", fmt.Errorf("could not satisfy synthesis constraints (header)")
	}
	sb.WriteString(headerBases)
	prevTail = tailOf(prevTail+headerBases, junctionWindow)

	nBlocks := blockCount(len(payload))
	for i := 0; i < nBlocks; i++ {
		start := i * blockPayload
		end := start + blockPayload
		if end > len(payload) {
			end = len(payload)
		}
		chunk := payload[start:end]
		tag := fmt.Sprintf("block%d", i)
		chosen := ""
		for seed := 0; seed < 64; seed++ {
			masked := xorSymbols(chunk, keystream(seed, tag, len(chunk)))
			bases := renderSymbols(append([]int{seed}, masked...))
			if blockOK(bases, prevTail) {
				chosen = bases
				break
			}
		}
		if chosen == "" {
			return "", fmt.Errorf("could not satisfy synthesis constraints (block %d)", i)
		}
		sb.WriteString(chosen)
		prevTail = tailOf(prevTail+chosen, junctionWindow)
	}
	return sb.String(), nil
}

func symbolBytes(symbols []int) []byte {
	b := make([]byte, len(symbols))
	for i, s := range symbols {
		b[i] = byte(s)
	}
	return b
}

func normalizeDNA(dna string) string {
	var b strings.Builder
	atLineStart := true
	skippingHeader := false
	for i := 0; i < len(dna); i++ {
		c := dna[i]
		if c == '\n' || c == '\r' {
			atLineStart = true
			skippingHeader = false
			continue
		}
		if skippingHeader || c == ' ' || c == '\t' {
			continue
		}
		if atLineStart && c == '>' {
			skippingHeader = true
			continue
		}
		atLineStart = false
		if c == 'u' {
			c = 'U'
		}
		if c >= 'a' && c <= 'z' {
			c -= 'a' - 'A'
		}
		if c == 'U' {
			c = 'T'
		}
		b.WriteByte(c)
	}
	return b.String()
}

// decodeDNA recovers the codon-symbol payload and meta value from a strand.
func decodeDNA(dna string) ([]int, int, error) {
	dna = normalizeDNA(dna)
	if len(dna) == 0 {
		return nil, 0, fmt.Errorf("empty strand")
	}
	for i := 0; i < len(dna); i++ {
		if !dnaAlphabet[dna[i]] {
			return nil, 0, fmt.Errorf("invalid base %q at position %d", dna[i], i)
		}
	}
	if len(dna)%3 != 0 {
		return nil, 0, fmt.Errorf("strand length is not a multiple of 3")
	}
	symbols := make([]int, 0, len(dna)/3)
	for i := 0; i < len(dna); i += 3 {
		symbols = append(symbols, valueOfCodon(dna[i:i+3]))
	}
	if len(symbols) < 1+headerFields {
		return nil, 0, fmt.Errorf("strand too short")
	}
	hseed := symbols[0]
	fields := xorSymbols(symbols[1:1+headerFields], keystream(hseed, "header", headerFields))
	for i, m := range magic {
		if fields[i] != m {
			return nil, 0, fmt.Errorf("not a biolinux strand (bad magic)")
		}
	}
	version := fields[4]
	if version != strandVersion {
		return nil, 0, fmt.Errorf("unsupported strand version %d", version)
	}
	payloadLen := undigits(fields[5:9])
	meta := undigits(fields[9:13])
	crc := undigits(fields[13:19])
	nBlocks := blockCount(payloadLen)
	expected := 1 + headerFields + payloadLen + nBlocks
	if len(symbols) != expected {
		return nil, 0, fmt.Errorf("strand length mismatch: expected %d codons, got %d", expected, len(symbols))
	}
	payload := make([]int, 0, payloadLen)
	pos := 1 + headerFields
	remaining := payloadLen
	for i := 0; i < nBlocks; i++ {
		chunkLen := blockPayload
		if remaining < chunkLen {
			chunkLen = remaining
		}
		bseed := symbols[pos]
		masked := symbols[pos+1 : pos+1+chunkLen]
		tag := fmt.Sprintf("block%d", i)
		payload = append(payload, xorSymbols(masked, keystream(bseed, tag, chunkLen))...)
		pos += 1 + chunkLen
		remaining -= chunkLen
	}
	if int(crc32.ChecksumIEEE(symbolBytes(payload))) != crc {
		return nil, 0, fmt.Errorf("CRC mismatch: strand was damaged during synthesis")
	}
	return payload, meta, nil
}

func encodeBytes(data []byte) []int {
	symbols := make([]int, 0, (len(data)+2)/3*4)
	for i := 0; i < len(data); i += 3 {
		var b0, b1, b2 byte
		b0 = data[i]
		if i+1 < len(data) {
			b1 = data[i+1]
		}
		if i+2 < len(data) {
			b2 = data[i+2]
		}
		symbols = append(symbols,
			int(b0>>2),
			int((b0&3)<<4|(b1>>4)),
			int((b1&15)<<2|(b2>>6)),
			int(b2&63),
		)
	}
	return symbols
}

func decodeBytes(symbols []int, length int) ([]byte, error) {
	if len(symbols)%4 != 0 {
		return nil, fmt.Errorf("packed payload length %d is not a multiple of 4 symbols", len(symbols))
	}
	out := make([]byte, 0, len(symbols)/4*3)
	for i := 0; i < len(symbols); i += 4 {
		s0, s1, s2, s3 := symbols[i], symbols[i+1], symbols[i+2], symbols[i+3]
		out = append(out,
			byte((s0&63)<<2|(s1>>4)),
			byte((s1&15)<<4|(s2>>2)),
			byte((s2&3)<<6|(s3&63)),
		)
	}
	if len(out) < length {
		return nil, fmt.Errorf("packed payload shorter than declared length")
	}
	return out[:length], nil
}

func encodeFile(data []byte) (string, error) {
	return encodeSymbols(encodeBytes(data), len(data))
}

func decodeFile(dna string) ([]byte, error) {
	symbols, meta, err := decodeDNA(dna)
	if err != nil {
		return nil, err
	}
	return decodeBytes(symbols, meta)
}
