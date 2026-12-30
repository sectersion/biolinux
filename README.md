# biolinux

**Linux on a single cell!**

`biolinux` compiles real Linux kernel C code into a codon-based bio ISA, packages the resulting genome as a synthesis-constrained DNA strand, and runs it inside a simulated cell. There is no invented source language here: the input is actual Linux v6.12 source from `lib/` (string, ctype, sort, list_sort, rbtree, gcd, lcm, int_sqrt), compiled by clang to LLVM IR, then lowered by a Go backend to the bio ISA.

```text
linux-6.12/lib/string.c …            real Linux kernel C source
        │  clang -S -emit-llvm        real C frontend, kernel headers
        ▼
   LLVM IR (.ll)
        │  biolinux backend           LLVM IR → bio ISA, linker, runtime helpers
        ▼
   codon genome                       real genetic-code codons as 64-bit stack ISA
        │  DNA synthesis codec        GC / homopolymer / restriction-site screening
        ▼
   DNA strand (.dna)
        │  cell simulator             ribosome, byte-addressed cell, syscalls
        ▼
   real kernel functions execute     strlen, strstr, sort, list_sort, rbtree, …
```

## Quick start

For `make` you only need **Go 1.22+ and GNU Make** — no clang and no network. A fresh clone builds offline from the checked-in LLVM IR that clang produced from real Linux v6.12 source (`testdata/ir/`).

```sh
git clone https://github.com/sectersion/biolinux.git
cd biolinux
make            # build compiler + link real Linux v6.12 IR → build/kernel.dna
make run        # boot the kernel-lib genome in a cell
make test       # go test ./...
```

To recompile the IR from the actual Linux kernel C source (needs clang/LLVM, `curl`, `tar` with xz):

```sh
make from-source   # fetch Linux 6.12, clang → LLVM IR, link → build/kernel-source.dna
make selfdna       # embed the biolinux binary into DNA and extract it back
make clean
make distclean     # also removes the downloaded linux-6.12/ tree
```

On Windows run from Git Bash, MSYS2, or WSL and install the tools if needed:

```sh
winget install ezwinports.make
winget install LLVM.LLVM        # only needed for `make from-source`, or pass CLANG=/path/to/clang
```

`make run` output:

```text
=== biolinux run: build/kernel.dna ===
genome: 87052 code codons, 728 data bytes, entry @ codon 535
--- cell events ---
[boot] cell 1 (zygote) transcribed the genome into mRNA and began translation
[apoptosis] cell 1 exited (code 0, exit)
--- console ---
strlen(linux)=5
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
--- petri dish ---
  PID  PPID  STATE    EXIT   STEPS  SYSCALLS
    1     0  zombie      0  149606       107
--- stats ---
instructions: 149606, forks: 0, max live cells: 0, status: ok
```

## What real Linux code is running

The Makefile compiles these Linux v6.12 files with clang (target `x86_64-unknown-linux-gnu`, `-O0`, `-ffreestanding`, kernel include paths) and links them into one genome:

| Linux source | Kernel functions exercised by the demo |
| --- | --- |
| `lib/string.c` | `strlen`, `strcmp`, `strncmp`, `strnlen`, `strcasecmp`, `strcpy`, `strchr`, `strrchr`, `strstr`, `memcmp`, `strsep` |
| `lib/ctype.c` | `_ctype` table backing the case-conversion paths |
| `lib/sort.c` | `sort` — heapsort with an indirect comparator callback |
| `lib/list_sort.c` | `list_sort` — linked-list merge sort with a comparator callback |
| `lib/rbtree.c` | `rb_insert_color`, `rb_first`, `rb_next` — red-black tree rotations and traversal |
| `lib/math/gcd.c`, `lcm.c`, `int_sqrt.c` | `gcd`, `lcm`, `int_sqrt` |

`examples/kernel_driver.c` is the test driver (also compiled by clang to LLVM IR). It declares the kernel functions as externs and uses two host hooks, `bio_write` and `bio_exit`, which lower to cell syscalls. `bio_fork`, `bio_wait`, `bio_kill`, `bio_getpid`, `bio_getppid`, and `bio_yield` are also available.

`kconfig/` holds three tiny generated-config shims (`autoconf.h`, `bounds.h`, `timeconst.h`) plus Makefile-generated `asm-generic` wrappers so these self-contained `lib/` files compile against the real kernel headers without a full kernel `make prepare`. `testdata/ir/` contains the resulting LLVM IR from Linux v6.12 (clang 23.1.7), checked in so `make` and `go test` run offline on a fresh clone; `make from-source` regenerates it from the real kernel source tree.

## The bio ISA

Every instruction is a real RNA codon from the standard genetic code table:

* `AUG` (methionine) = `NOP` / start codon; `UAA`, `UAG`, `UGA` = `HALT`; leftover codons are junk-DNA `NOP`s.
* 61 opcodes: 64-bit stack machine with byte-addressed memory (`LOAD8/16/32/64`, `LOAD8U/16U/32U`, `STORE8/16/32/64`), arithmetic (`ADD`, `SUB`, `MUL`, `DIV_S/U`, `MOD_S/U`, `NEG`), bitwise (`AND`, `OR`, `XOR`, `NOT`, `SHL`, `SHR_U/S`), comparisons (signed and unsigned), extensions/truncations (`SEXT8/16/32/1`, `TRUNC8/16/32`), `CTZ`, `CLZ`, and control flow (`JMP`, `JZ`, `JNZ`, `CALL`, `CALL_INDIRECT`, `RET`, `ENTER`, `LEAVE`, `FPUSH`, `SYSCALL`).
* Immediates and code/data addresses are 24-bit, encoded as four codons (base-64 digits). Function pointers are just code addresses.
* Memory: 4 MB per cell, byte-addressed; data segment at `0x1000`, stack frames from `0x100000`. Null-ish addresses below `0x1000` fault.
* The backend emits compiler-runtime helpers (`__bio_memcpy`, `__bio_memset`, `__bio_memmove`) directly in the bio ISA for LLVM's memory intrinsics.

Supported LLVM IR subset (what clang emits at `-O0` for this code): integer/pointer types, structs/arrays, globals and constant initializers with pointer relocations, `alloca` (static), `load`/`store`, `getelementptr` (constant and dynamic indices), arithmetic/bitwise/`icmp`/casts, `select`, `phi`, `switch`, `br`/`ret`/`unreachable`, direct and indirect calls, and the intrinsics `llvm.memcpy`, `llvm.memmove`, `llvm.memset`, `llvm.cttz`, `llvm.ctlz`, `llvm.is.constant`. Inline asm from the kernel headers is lowered for `bsf` → `CTZ`, `bsr` → `CLZ`, `ud2` → trap, and empty compiler barriers → nop.

## DNA synthesis layer

The genome is rendered as a manufacturable strand:

* GC content 40–60% per block and overall
* no homopolymer run longer than 3 bases
* no common restriction sites: EcoRI (`GAATTC`), BsaI (`GGTCTC`/`GAGACC`), BsmBI (`CGTCTC`/`GAGACG`), NotI (`GCGGCCGC`)
* CRC32 in the header catches synthesis damage

Each block is self-describing: one raw 6-bit seed codon followed by up to 31 payload codons XOR-masked with a keystream derived from that seed. The encoder tries seeds `0..63` and keeps the first one whose rendered DNA passes the checks, including the junction with the previous block. The seed travels in the strand, so decoding is lossless. Input can be plain, FASTA, or RNA (`U`).

The current kernel-lib genome is 87,052 code codons + 728 data bytes → 272,688 bases in 2,840 blocks, GC 49.3%, max homopolymer 3, zero forbidden motifs.

## Cell / kernel

| Linux | biolinux |
| --- | --- |
| process | cell |
| PID / PPID | cell id / parent cell id |
| `fork(2)` | mitosis: clone the VM (code, data, stack, frame), daughter gets `0` |
| `exit(2)` | apoptosis |
| `wait4(2)` | parent quiesces until the daughter dies, then reaps its exit code |
| `kill(2)`, `SIGTERM`, `SIGKILL` | signal molecule; terminates target with status `128 + sig` |
| `write(1)` | secretion to the console |
| scheduler | ribosome time slices |
| ELF image | genome: code codons + data segment |
| function | code address; `main` is the entry point |
| orphan process | reparented to PID 1 |
| fork bomb / OOM | petri dish capacity (`--max-cells`) |
| `SIGSEGV` / `SIGFPE` | fault, exit status 139 / 136 |

## CLI

```text
biolinux build   <module.ll>... [-o genome.dna] [--fasta]
biolinux run     <module.ll>... | <genome.dna> [--trace] [--slice N] [--max-cells N] [--max-steps N]
biolinux inspect <genome.dna> [--no-disasm]
biolinux embed   <file> [-o genome.dna] [--fasta]
biolinux extract <genome.dna> [-o file]
```

* `run --trace` prints the first N executed bio instructions with codon/amino-acid/opcode disassembly.
* `inspect` decodes the strand, verifies the CRC, and disassembles the genome.
* `embed`/`extract` are a lossless DNA-storage codec for arbitrary files; `make selfdna` round-trips the 3.5 MB compiled binary through 14.4 M constrained bases (`cmp` verified).

## Repository layout

```text
Makefile              offline build from checked-in IR; from-source: linux-src → clang → IR → DNA
main.go               CLI (build / run / inspect / embed / extract)
isa.go                codon ISA, opcodes, Linux syscall numbers
ir.go                 LLVM IR parser (types, globals, functions, instructions)
lower.go              LLVM IR → bio ISA backend, linker, runtime helpers
vm.go                 64-bit byte-addressed ribosome / VM
cell.go               cell kernel: scheduler, mitosis, signals, petri dish
dna.go                synthesis-constrained DNA codec, CRC32, file embedding
disasm.go             codon disassembler
kconfig/              minimal generated kernel config shims
examples/kernel_driver.c  C driver calling real kernel functions
testdata/ir/          Linux v6.12 LLVM IR + driver IR (for offline tests)
*_test.go             codec, IR parser, backend, kernel-lib, DNA round-trip tests
```

## Limits and next steps

* This is a real slice of the kernel, not a full kernel boot: self-contained `lib/` files are linked with a C driver. Booting `init/main.c` would need far more of the kernel runtime and headers.
* The LLVM IR backend covers the integer/pointer subset clang emits at `-O0`; no floating point, varargs, or dynamic `alloca`, and addresses are 24-bit (16 M codons / bytes).
* `lib/cmdline.c` (the kernel boot command-line parser) already compiles to IR with the same flags; linking it needs `simple_strtoull`/`simple_strtol` from `vsprintf.c` and `skip_spaces` from `string_helpers.c`, which pull deeper kernel internals.
* DNA CRC32 detects damage but does not correct it; Reed-Solomon or DNA-Fountain redundancy would be the next step.
* Ideas: multi-strand chromosomes/plasmids, promoter-gated genes, and compiling `lib/kstrtox.c` + `lib/parser.c` + `lib/cmdline.c` to run the actual kernel command-line parser on DNA.
