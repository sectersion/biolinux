package main

import (
	"crypto/sha256"
	"encoding/hex"
	"fmt"
	"math"
	"os"
	"path/filepath"
	"strconv"
	"strings"
)

func usage() {
	fmt.Print(`biolinux -- Linux on a single cell

Compiles LLVM IR produced from real Linux kernel C source into the codon
bio ISA, packages it as a synthesis-constrained DNA strand, and runs it
inside a simulated cell.

usage:
  biolinux build   <module.ll>... [-o genome.dna] [--fasta]
  biolinux run     <module.ll>... | <genome.dna> [--trace] [--slice N] [--max-cells N] [--max-steps N]
  biolinux inspect <genome.dna> [--no-disasm]
  biolinux embed   <file> [-o genome.dna] [--fasta]
  biolinux extract <genome.dna> [-o file]
`)
}

func main() {
	args := os.Args[1:]
	if len(args) == 0 {
		usage()
		os.Exit(2)
	}
	cmd, rest := args[0], args[1:]
	var err error
	switch cmd {
	case "build":
		err = cmdBuild(rest)
	case "run":
		err = cmdRun(rest)
	case "inspect":
		err = cmdInspect(rest)
	case "embed":
		err = cmdEmbed(rest)
	case "extract":
		err = cmdExtract(rest)
	case "help", "-h", "--help":
		usage()
		return
	default:
		usage()
		err = fmt.Errorf("unknown command %q", cmd)
	}
	if err != nil {
		fmt.Fprintln(os.Stderr, "biolinux: "+err.Error())
		os.Exit(1)
	}
}

func splitArgs(args []string, valueFlags map[string]bool) (positional []string, flags map[string]string, err error) {
	flags = map[string]string{}
	for i := 0; i < len(args); i++ {
		a := args[i]
		if a == "--" {
			positional = append(positional, args[i+1:]...)
			break
		}
		if strings.HasPrefix(a, "-") && a != "-" {
			name := strings.TrimLeft(a, "-")
			if eq := strings.Index(name, "="); eq >= 0 {
				flags[name[:eq]] = name[eq+1:]
				continue
			}
			if valueFlags[name] {
				if i+1 >= len(args) {
					return nil, nil, fmt.Errorf("flag -%s needs a value", name)
				}
				flags[name] = args[i+1]
				i++
			} else {
				flags[name] = "true"
			}
			continue
		}
		positional = append(positional, a)
	}
	return positional, flags, nil
}

func intFlag(flags map[string]string, name string, def int) (int, error) {
	s, ok := flags[name]
	if !ok {
		return def, nil
	}
	n, err := strconv.Atoi(s)
	if err != nil || n <= 0 {
		return 0, fmt.Errorf("flag -%s expects a positive integer, got %q", name, s)
	}
	return n, nil
}

func hasFlag(flags map[string]string, name string) bool {
	v, ok := flags[name]
	return ok && v != "false" && v != "0"
}

func stripExt(path string) string {
	return strings.TrimSuffix(path, filepath.Ext(path))
}

func formatDNA(dna string, fasta bool, name string) string {
	if !fasta {
		return dna + "\n"
	}
	var sb strings.Builder
	sb.WriteString(">" + name + "\n")
	for i := 0; i < len(dna); i += 70 {
		end := i + 70
		if end > len(dna) {
			end = len(dna)
		}
		sb.WriteString(dna[i:end])
		sb.WriteByte('\n')
	}
	return sb.String()
}

func writeDNA(path, dna string, fasta bool, name string) error {
	content := formatDNA(dna, fasta, name)
	if path == "-" {
		fmt.Print(content)
		return nil
	}
	if dir := filepath.Dir(path); dir != "." && dir != "" {
		if err := os.MkdirAll(dir, 0o755); err != nil {
			return err
		}
	}
	return os.WriteFile(path, []byte(content), 0o644)
}

func dnaStats(dna string) string {
	motifs := motifsFound(dna)
	motifText := "none"
	if len(motifs) > 0 {
		motifText = strings.Join(motifs, ",")
	}
	return fmt.Sprintf("GC %.1f%%, max homopolymer %d, forbidden motifs %s", gcContent(dna)*100, maxHomopolymer(dna), motifText)
}

func cmdBuild(args []string) error {
	positional, flags, err := splitArgs(args, map[string]bool{"o": true})
	if err != nil {
		return err
	}
	if len(positional) == 0 {
		return fmt.Errorf("build expects one or more LLVM IR (.ll) modules")
	}
	img, stats, err := linkIRFiles(positional)
	if err != nil {
		return err
	}
	payload, err := serializeBioImage(img)
	if err != nil {
		return err
	}
	dna, err := encodeSymbols(payload, 0)
	if err != nil {
		return err
	}
	if err := validateStrand(dna); err != nil {
		return fmt.Errorf("internal error: invalid strand: %v", err)
	}
	outPath := flags["o"]
	if outPath == "" {
		outPath = stripExt(positional[0]) + ".dna"
	}
	name := filepath.Base(positional[0])
	if err := writeDNA(outPath, dna, hasFlag(flags, "fasta"), name); err != nil {
		return err
	}
	summaryOut := os.Stdout
	if outPath == "-" {
		summaryOut = os.Stderr
	}
	blocks := int(math.Ceil(float64(len(payload)) / blockPayload))
	fmt.Fprintf(summaryOut, "linked %d LLVM IR module(s) into a bio genome\n", len(positional))
	fmt.Fprintf(summaryOut, "  functions: %d\n", stats.functions)
	fmt.Fprintf(summaryOut, "  code:      %d codons (%d bio instructions), entry @ codon %d\n", len(img.code), countInstructions(img.code), img.entry)
	fmt.Fprintf(summaryOut, "  data:      %d bytes (%d globals)\n", len(img.data), stats.globals)
	fmt.Fprintf(summaryOut, "  genome:    %d bases (%d codons, %d blocks)\n", len(dna), len(dna)/3, blocks)
	fmt.Fprintf(summaryOut, "  synthesis: %s\n", dnaStats(dna))
	if outPath != "-" {
		fmt.Fprintf(summaryOut, "  wrote:     %s\n", outPath)
	}
	return nil
}

func loadImage(path string) (*bioImage, error) {
	data, err := os.ReadFile(path)
	if err != nil {
		return nil, err
	}
	payload, _, err := decodeDNA(string(data))
	if err != nil {
		return nil, err
	}
	return deserializeBioImage(payload)
}

func isGenomePath(path string) bool {
	switch strings.ToLower(filepath.Ext(path)) {
	case ".dna", ".fa", ".fasta":
		return true
	}
	return false
}

func cmdRun(args []string) error {
	positional, flags, err := splitArgs(args, map[string]bool{
		"slice": true, "max-cells": true, "max-steps": true, "trace-limit": true,
	})
	if err != nil {
		return err
	}
	if len(positional) == 0 {
		return fmt.Errorf("run expects a genome (.dna) or LLVM IR (.ll) modules")
	}
	sliceSize, err := intFlag(flags, "slice", 4096)
	if err != nil {
		return err
	}
	maxCells, err := intFlag(flags, "max-cells", 32)
	if err != nil {
		return err
	}
	maxSteps, err := intFlag(flags, "max-steps", 5_000_000)
	if err != nil {
		return err
	}
	traceLimit, err := intFlag(flags, "trace-limit", 200)
	if err != nil {
		return err
	}
	var img *bioImage
	label := strings.Join(positional, " ")
	if len(positional) == 1 && isGenomePath(positional[0]) {
		img, err = loadImage(positional[0])
	} else {
		img, _, err = linkIRFiles(positional)
	}
	if err != nil {
		return err
	}
	opts := kernelOptions{
		sliceSize:  sliceSize,
		maxCells:   maxCells,
		maxSteps:   maxSteps,
		trace:      hasFlag(flags, "trace"),
		traceLimit: traceLimit,
	}
	k := newKernel(img, opts)
	res := k.run()

	fmt.Printf("=== biolinux run: %s ===\n", label)
	fmt.Printf("genome: %d code codons, %d data bytes, entry @ codon %d\n", len(img.code), len(img.data), img.entry)
	fmt.Println("--- cell events ---")
	const maxEvents = 60
	for i, ev := range res.events {
		if i >= maxEvents {
			fmt.Printf("... (%d more events)\n", len(res.events)-maxEvents)
			break
		}
		fmt.Printf("[%s] %s\n", ev.kind, ev.text)
	}
	fmt.Println("--- console ---")
	if res.console == "" {
		fmt.Println("(no output)")
	} else {
		fmt.Print(res.console)
		if !strings.HasSuffix(res.console, "\n") {
			fmt.Println()
		}
	}
	fmt.Println("--- petri dish ---")
	fmt.Printf("%5s %5s  %-7s %5s %7s %9s\n", "PID", "PPID", "STATE", "EXIT", "STEPS", "SYSCALLS")
	for _, p := range res.processes {
		fmt.Printf("%5d %5d  %-7s %5d %7d %9d\n", p.pid, p.ppid, p.state, p.exitCode, p.steps, p.syscalls)
	}
	fmt.Println("--- stats ---")
	fmt.Printf("instructions: %d, forks: %d, max live cells: %d, status: %s\n", res.totalSteps, res.forks, res.maxLive, res.status)
	if opts.trace {
		fmt.Printf("--- translation trace (first %d of %d codons) ---\n", len(res.trace), res.totalSteps)
		for _, t := range res.trace {
			fmt.Printf("cell %d  @%06d  %s\n", t.pid, t.pc, t.text)
		}
	}
	if res.status != "ok" {
		return fmt.Errorf("simulation stopped: %s", res.status)
	}
	return nil
}

func cmdInspect(args []string) error {
	positional, flags, err := splitArgs(args, map[string]bool{})
	if err != nil {
		return err
	}
	if len(positional) != 1 {
		return fmt.Errorf("inspect expects one genome file")
	}
	path := positional[0]
	raw, err := os.ReadFile(path)
	if err != nil {
		return err
	}
	dna := normalizeDNA(string(raw))
	payload, meta, err := decodeDNA(dna)
	if err != nil {
		return err
	}
	img, err := deserializeBioImage(payload)
	if err != nil {
		return err
	}
	blocks := int(math.Ceil(float64(len(payload)) / blockPayload))
	fmt.Printf("strand: %s\n", path)
	fmt.Printf("  bases:    %d\n", len(dna))
	fmt.Printf("  codons:   %d (%d payload codons in %d blocks)\n", len(dna)/3, len(payload), blocks)
	fmt.Printf("  synthesis: %s\n", dnaStats(dna))
	if meta != 0 {
		fmt.Printf("  embedded: %d bytes\n", meta)
	} else {
		fmt.Printf("  embedded: none (executable genome)\n")
	}
	fmt.Println("image:")
	fmt.Printf("  entry:    codon %d\n", img.entry)
	fmt.Printf("  code:     %d codons (%d instructions)\n", len(img.code), countInstructions(img.code))
	fmt.Printf("  data:     %d bytes\n", len(img.data))
	if !hasFlag(flags, "no-disasm") {
		fmt.Println("disassembly:")
		for _, line := range disassemble(img.code) {
			fmt.Printf("  %s\n", line)
		}
	}
	return nil
}

func cmdEmbed(args []string) error {
	positional, flags, err := splitArgs(args, map[string]bool{"o": true})
	if err != nil {
		return err
	}
	if len(positional) != 1 {
		return fmt.Errorf("embed expects one file")
	}
	path := positional[0]
	data, err := os.ReadFile(path)
	if err != nil {
		return err
	}
	dna, err := encodeFile(data)
	if err != nil {
		return err
	}
	outPath := flags["o"]
	if outPath == "" {
		outPath = path + ".dna"
	}
	if err := writeDNA(outPath, dna, hasFlag(flags, "fasta"), filepath.Base(path)); err != nil {
		return err
	}
	summaryOut := os.Stdout
	if outPath == "-" {
		summaryOut = os.Stderr
	}
	ratio := 0.0
	if len(data) > 0 {
		ratio = float64(len(dna)) / float64(len(data))
	}
	fmt.Fprintf(summaryOut, "embedded %s\n", path)
	fmt.Fprintf(summaryOut, "  input:     %d bytes (sha256 %s)\n", len(data), sha256Hex(data))
	fmt.Fprintf(summaryOut, "  genome:    %d bases (%.2f bases/byte)\n", len(dna), ratio)
	fmt.Fprintf(summaryOut, "  synthesis: %s\n", dnaStats(dna))
	if outPath != "-" {
		fmt.Fprintf(summaryOut, "  wrote:     %s\n", outPath)
	}
	return nil
}

func cmdExtract(args []string) error {
	positional, flags, err := splitArgs(args, map[string]bool{"o": true})
	if err != nil {
		return err
	}
	if len(positional) != 1 {
		return fmt.Errorf("extract expects one genome file")
	}
	path := positional[0]
	raw, err := os.ReadFile(path)
	if err != nil {
		return err
	}
	data, err := decodeFile(string(raw))
	if err != nil {
		return err
	}
	outPath := flags["o"]
	if outPath == "" {
		outPath = stripExt(path)
		if outPath == path {
			outPath = path + ".out"
		}
	}
	if outPath == "-" {
		if _, err := os.Stdout.Write(data); err != nil {
			return err
		}
		return nil
	}
	if dir := filepath.Dir(outPath); dir != "." && dir != "" {
		if err := os.MkdirAll(dir, 0o755); err != nil {
			return err
		}
	}
	if err := os.WriteFile(outPath, data, 0o644); err != nil {
		return err
	}
	fmt.Printf("extracted %s\n", outPath)
	fmt.Printf("  output:    %d bytes (sha256 %s)\n", len(data), sha256Hex(data))
	return nil
}

func sha256Hex(data []byte) string {
	sum := sha256.Sum256(data)
	return hex.EncodeToString(sum[:])
}
