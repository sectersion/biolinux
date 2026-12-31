package main

import (
	"os"
	"path/filepath"
	"strings"
	"testing"
)

var kernelIRFiles = []string{
	"driver.ll", "string.ll", "ctype.ll", "sort.ll", "list_sort.ll",
	"rbtree.ll", "gcd.ll", "lcm.ll", "int_sqrt.ll",
}

func kernelIRPaths() []string {
	paths := make([]string, len(kernelIRFiles))
	for i, f := range kernelIRFiles {
		paths[i] = filepath.Join("testdata", "ir", f)
	}
	return paths
}

const expectedKernelConsole = `strlen(linux)=5
strcmp(abc,abd)=-1
strncmp(kernel,kerning,4)=0
strnlen(abcdef,3)=3
strcasecmp(Linux,LINUX)=0
strcpy len=7
strchr(boot,o)=1
strrchr(boot,o)=2
strstr=command line
memcmp(ab,ac,2)=-1
memcmp(same,4)=0
strsep=foo=bar|baz=qux|
sort=1,3,7,8,19,42,55,99
list_sort=1,2,3,5,7,9
rbtree=3,5,7,10,12,15,20
gcd(48,18)=6
lcm(4,6)=12
int_sqrt(144)=12
kernel-lib: done
`

func TestRealKernelLibGenome(t *testing.T) {
	img, stats, err := linkIRFiles(kernelIRPaths())
	if err != nil {
		t.Fatalf("link: %v", err)
	}
	if stats.functions < 80 {
		t.Fatalf("expected 80+ functions from the kernel modules, got %d", stats.functions)
	}
	res := newKernel(img, kernelOptions{}).run()
	if res.status != "ok" {
		t.Fatalf("status = %s", res.status)
	}
	if res.console != expectedKernelConsole {
		t.Fatalf("console mismatch:\n--- got ---\n%s\n--- want ---\n%s", res.console, expectedKernelConsole)
	}
	if len(res.processes) != 1 || res.processes[0].exitCode != 0 {
		t.Fatalf("unexpected processes: %+v", res.processes)
	}
	if res.totalSteps < 1000 {
		t.Fatalf("suspiciously few instructions executed: %d", res.totalSteps)
	}
}

func TestGenomeDNAConstraintsAndRoundTrip(t *testing.T) {
	img, _, err := linkIRFiles(kernelIRPaths())
	if err != nil {
		t.Fatalf("link: %v", err)
	}
	payload, err := serializeBioImage(img)
	if err != nil {
		t.Fatalf("serialize image: %v", err)
	}
	dna, err := encodeSymbols(payload, 0)
	if err != nil {
		t.Fatalf("encode DNA: %v", err)
	}
	if err := validateStrand(dna); err != nil {
		t.Fatalf("invalid strand: %v", err)
	}
	if gc := gcContent(dna); gc < 0.40 || gc > 0.60 {
		t.Fatalf("GC %.3f out of range", gc)
	}
	if run := maxHomopolymer(dna); run > 3 {
		t.Fatalf("homopolymer run %d", run)
	}
	if motifs := motifsFound(dna); len(motifs) != 0 {
		t.Fatalf("forbidden motifs: %v", motifs)
	}
	gotPayload, meta, err := decodeDNA(dna)
	if err != nil {
		t.Fatalf("decode DNA: %v", err)
	}
	if meta != 0 {
		t.Fatalf("meta = %d, want 0", meta)
	}
	gotImg, err := deserializeBioImage(gotPayload)
	if err != nil {
		t.Fatalf("deserialize image: %v", err)
	}
	if gotImg.entry != img.entry || len(gotImg.code) != len(img.code) {
		t.Fatalf("image header mismatch after DNA round trip")
	}
	for i := range img.code {
		if gotImg.code[i] != img.code[i] {
			t.Fatalf("code symbol %d mismatch after DNA round trip", i)
		}
	}
	if string(gotImg.data) != string(img.data) {
		t.Fatalf("data segment mismatch after DNA round trip")
	}
	res := newKernel(gotImg, kernelOptions{}).run()
	if res.console != expectedKernelConsole {
		t.Fatalf("console mismatch after DNA round trip:\n%s", res.console)
	}
}

func TestDamagedGenomeRejected(t *testing.T) {
	img, _, err := linkIRFiles(kernelIRPaths())
	if err != nil {
		t.Fatalf("link: %v", err)
	}
	payload, err := serializeBioImage(img)
	if err != nil {
		t.Fatalf("serialize image: %v", err)
	}
	dna, err := encodeSymbols(payload, 0)
	if err != nil {
		t.Fatalf("encode DNA: %v", err)
	}
	damaged := []byte(dna)
	mid := len(damaged) / 2
	if damaged[mid] == 'A' {
		damaged[mid] = 'C'
	} else {
		damaged[mid] = 'A'
	}
	if _, _, err := decodeDNA(string(damaged)); err == nil {
		t.Fatal("expected a damaged kernel genome to be rejected")
	}
}

func TestRealKernelIRProvenance(t *testing.T) {
	wantFuncs := map[string][]string{
		"string.ll":    {"strlen", "strcmp", "strncmp", "strcpy", "strncpy", "strstr", "strsep", "memcmp", "strcasecmp", "__tolower"},
		"sort.ll":      {"sort", "sort_r"},
		"list_sort.ll": {"list_sort"},
		"rbtree.ll":    {"rb_insert_color", "rb_erase", "rb_first", "rb_next", "rb_next_postorder"},
		"gcd.ll":       {"gcd"},
		"lcm.ll":       {"lcm"},
		"int_sqrt.ll":  {"int_sqrt"},
	}
	for file, names := range wantFuncs {
		mod, err := parseIRFile(filepath.Join("testdata", "ir", file))
		if err != nil {
			t.Fatalf("parse %s: %v", file, err)
		}
		for _, fn := range names {
			if _, ok := mod.funcs[fn]; !ok {
				t.Fatalf("%s is missing expected kernel function %s", file, fn)
			}
		}
	}
	ctypeMod, err := parseIRFile(filepath.Join("testdata", "ir", "ctype.ll"))
	if err != nil {
		t.Fatal(err)
	}
	if g, ok := ctypeMod.globals["_ctype"]; !ok || g.external {
		t.Fatalf("ctype.ll should define the _ctype table")
	}
}

var busyboxIRFiles = []string{
	"busybox/driver.ll", "busybox/skip_whitespace.ll", "busybox/str_tolower.ll",
	"busybox/trim.ll", "busybox/compare_string_array.ll", "busybox/strrstr.ll",
	"busybox/safe_strncpy.ll", "busybox/endofname.ll", "busybox/nuke_str.ll",
	"string.ll", "ctype.ll",
}

func busyboxIRPaths() []string {
	paths := make([]string, len(busyboxIRFiles))
	for i, f := range busyboxIRFiles {
		paths[i] = filepath.Join("testdata", "ir", f)
	}
	return paths
}

const expectedBusyBoxConsole = `skip_whitespace=linux
skip_non_whitespace= command line
str_tolower=linux-1.37
trim=[busybox]
is_prefixed_with=6.12
is_prefixed_miss=0
is_suffixed_with=.tar
strrstr_offset=18
safe_strncpy=[a very ]
overlapping_strcpy=overlap-ok
endofname==/bin
nuke_str_len=0
busybox-libbb: done
`

func TestRealBusyBoxLibbbGenome(t *testing.T) {
	img, stats, err := linkIRFiles(busyboxIRPaths())
	if err != nil {
		t.Fatalf("link: %v", err)
	}
	if stats.functions < 50 {
		t.Fatalf("expected 50+ functions from BusyBox libbb + kernel string, got %d", stats.functions)
	}
	res := newKernel(img, kernelOptions{}).run()
	if res.status != "ok" {
		t.Fatalf("status = %s", res.status)
	}
	if res.console != expectedBusyBoxConsole {
		t.Fatalf("console mismatch:\n--- got ---\n%s\n--- want ---\n%s", res.console, expectedBusyBoxConsole)
	}
	if len(res.processes) != 1 || res.processes[0].exitCode != 0 {
		t.Fatalf("unexpected processes: %+v", res.processes)
	}
	if res.totalSteps < 1000 {
		t.Fatalf("suspiciously few instructions executed: %d", res.totalSteps)
	}
}

func TestRealBusyBoxIRProvenance(t *testing.T) {
	wantFuncs := map[string][]string{
		"busybox/skip_whitespace.ll":      {"skip_whitespace", "skip_non_whitespace"},
		"busybox/str_tolower.ll":          {"str_tolower"},
		"busybox/trim.ll":                 {"trim"},
		"busybox/compare_string_array.ll": {"is_prefixed_with", "is_suffixed_with"},
		"busybox/strrstr.ll":              {"strrstr"},
		"busybox/safe_strncpy.ll":         {"safe_strncpy", "overlapping_strcpy"},
		"busybox/endofname.ll":            {"endofname"},
		"busybox/nuke_str.ll":             {"nuke_str"},
	}
	for file, names := range wantFuncs {
		mod, err := parseIRFile(filepath.Join("testdata", "ir", file))
		if err != nil {
			t.Fatalf("parse %s: %v", file, err)
		}
		for _, fn := range names {
			if _, ok := mod.funcs[fn]; !ok {
				t.Fatalf("%s is missing expected BusyBox function %s", file, fn)
			}
		}
	}
}

func TestForkWaitWithHandwrittenIR(t *testing.T) {
	ir := `@msg = private unnamed_addr constant [6 x i8] c"hello\00"
declare i64 @bio_write(ptr, i64)
declare i64 @bio_fork()
declare i64 @bio_wait(i64)
declare void @bio_exit(i64)

define i32 @main() {
entry:
  %p = call i64 @bio_fork()
  %is0 = icmp eq i64 %p, 0
  br i1 %is0, label %child, label %parent
child:
  call i64 @bio_write(ptr @msg, i64 5)
  call void @bio_exit(i64 7)
  unreachable
parent:
  %code = call i64 @bio_wait(i64 %p)
  call void @bio_exit(i64 %code)
  unreachable
}
`
	dir := t.TempDir()
	path := filepath.Join(dir, "fork.ll")
	if err := os.WriteFile(path, []byte(ir), 0o644); err != nil {
		t.Fatal(err)
	}
	img, _, err := linkIRFiles([]string{path})
	if err != nil {
		t.Fatalf("link: %v", err)
	}
	res := newKernel(img, kernelOptions{}).run()
	if res.console != "hello" {
		t.Fatalf("console = %q, want hello", res.console)
	}
	if res.forks != 1 || len(res.processes) != 2 {
		t.Fatalf("forks=%d processes=%d", res.forks, len(res.processes))
	}
	child := res.processes[1]
	if child.pid != 2 || child.ppid != 1 || child.exitCode != 7 || child.state != "dead" {
		t.Fatalf("unexpected child: %+v", child)
	}
	if res.processes[0].exitCode != 7 {
		t.Fatalf("parent exit code = %d, want 7", res.processes[0].exitCode)
	}
}

func TestStripTrailingMetadata(t *testing.T) {
	in := "i1 %49, label %14, label %50, !llvm.loop !4"
	got := stripTrailingMetadata(in)
	want := "i1 %49, label %14, label %50"
	if got != want {
		t.Fatalf("got %q want %q", got, want)
	}
	if !strings.Contains(stripTrailingMetadata("i32 %a, i32 %b"), "i32 %b") {
		t.Fatal("metadata stripper ate normal operands")
	}
}
