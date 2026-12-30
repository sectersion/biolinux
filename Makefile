# biolinux -- Linux on a single cell
#
# Real Linux kernel C source --clang--> LLVM IR --biolinux--> codon genome --> DNA
#
# Prerequisites: Go 1.22+, GNU Make, clang (LLVM), curl, tar/xz.
# On Windows run from Git Bash/WSL; `winget install ezwinports.make` provides make,
# `winget install LLVM.LLVM` provides clang (or pass CLANG=/path/to/clang).

ifeq ($(OS),Windows_NT)
EXE := .exe
else
EXE :=
endif

GO      ?= go
CLANG   ?= clang
LINUX_VERSION ?= 6.12
LINUX_DIR ?= linux-$(LINUX_VERSION)
LINUX_URL ?= https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-$(LINUX_VERSION).tar.xz

BIN     := bin/biolinux$(EXE)
BUILD   := build
IR_DIR  := $(BUILD)/ir
SHIM    := $(BUILD)/kconfig
TARBALL := $(BUILD)/linux-$(LINUX_VERSION).tar.xz
SOURCES := $(wildcard *.go) go.mod

KERNEL_IR := $(addprefix $(IR_DIR)/,string.ll ctype.ll sort.ll list_sort.ll rbtree.ll \
               math/gcd.ll math/lcm.ll math/int_sqrt.ll)
DRIVER_IR := $(IR_DIR)/driver.ll
SOURCE_IR := $(DRIVER_IR) $(KERNEL_IR)

# Checked-in LLVM IR generated from real Linux v6.12 source by clang.
# This lets `make` work on a fresh clone with only Go + GNU Make (no clang,
# no network). Use `make from-source` to recompile the IR from Linux source.
TEST_IR := $(addprefix testdata/ir/,driver.ll string.ll ctype.ll sort.ll \
             list_sort.ll rbtree.ll gcd.ll lcm.ll int_sqrt.ll)
GENOME := $(BUILD)/kernel.dna
SOURCE_GENOME := $(BUILD)/kernel-source.dna

KERNEL_CFLAGS := -target x86_64-unknown-linux-gnu -O0 -S -emit-llvm -ffreestanding -w \
  -fno-builtin -fno-stack-protector -D__KERNEL__ -nostdinc \
  -I$(SHIM)/include -I$(SHIM)/arch/x86/include -I$(SHIM)/arch/x86/include/generated \
  -I$(SHIM)/arch/x86/include/generated/uapi \
  -I$(LINUX_DIR)/arch/x86/include -I$(LINUX_DIR)/include \
  -I$(LINUX_DIR)/arch/x86/include/uapi -I$(LINUX_DIR)/include/uapi \
  -include $(LINUX_DIR)/include/linux/kconfig.h -include $(LINUX_DIR)/include/linux/compiler_types.h

DRIVER_CFLAGS := -target x86_64-unknown-linux-gnu -O0 -S -emit-llvm -ffreestanding \
  -fno-builtin -fno-stack-protector

.PHONY: all build from-source linux-src shims run test selfdna clean distclean

all: $(GENOME)

build: $(BIN)

$(BIN): $(SOURCES)
	@mkdir -p $(dir $@)
	$(GO) build -o $@ .

linux-src: $(LINUX_DIR)/.stamp

$(LINUX_DIR)/.stamp:
	@mkdir -p $(BUILD)
	@if [ ! -f $(TARBALL) ]; then echo "downloading $(LINUX_URL)"; curl -fsSL -o $(TARBALL) $(LINUX_URL); fi
	@rm -rf $(LINUX_DIR)
	@tar -xJf $(TARBALL) linux-$(LINUX_VERSION)/include linux-$(LINUX_VERSION)/lib linux-$(LINUX_VERSION)/arch/x86/include || true
	@test -f $(LINUX_DIR)/include/linux/kconfig.h && test -f $(LINUX_DIR)/lib/string.c && test -f $(LINUX_DIR)/arch/x86/include/asm/processor.h
	@touch $@

shims: $(SHIM)/.stamp

$(SHIM)/.stamp: $(LINUX_DIR)/.stamp
	@mkdir -p $(SHIM)/include/generated $(SHIM)/arch/x86/include/generated/asm $(SHIM)/arch/x86/include/generated/uapi/asm
	@cp kconfig/autoconf.h $(SHIM)/include/generated/autoconf.h
	@cp kconfig/bounds.h $(SHIM)/include/generated/bounds.h
	@cp kconfig/timeconst.h $(SHIM)/include/generated/timeconst.h
	@for f in $(LINUX_DIR)/include/asm-generic/*.h; do b=$$(basename $$f); if [ ! -e $(LINUX_DIR)/arch/x86/include/asm/$$b ]; then printf '#include <asm-generic/%s>\n' $$b > $(SHIM)/arch/x86/include/generated/asm/$$b; fi; done
	@for f in $(LINUX_DIR)/include/uapi/asm-generic/*.h; do b=$$(basename $$f); if [ ! -e $(LINUX_DIR)/arch/x86/include/uapi/asm/$$b ]; then printf '#include <asm-generic/%s>\n' $$b > $(SHIM)/arch/x86/include/generated/uapi/asm/$$b; fi; done
	@touch $@

$(IR_DIR)/%.ll: $(SHIM)/.stamp
	@mkdir -p $(dir $@)
	$(CLANG) $(KERNEL_CFLAGS) -o $@ $(LINUX_DIR)/lib/$*.c

$(DRIVER_IR): examples/kernel_driver.c
	@mkdir -p $(dir $@)
	$(CLANG) $(DRIVER_CFLAGS) -o $@ $<

$(GENOME): $(TEST_IR) $(BIN)
	@mkdir -p $(dir $@)
	$(BIN) build -o $@ $(TEST_IR)

from-source: $(SOURCE_GENOME)

$(SOURCE_GENOME): $(SOURCE_IR) $(BIN)
	@mkdir -p $(dir $@)
	$(BIN) build -o $@ $(SOURCE_IR)

run: $(GENOME)
	$(BIN) run $<

selfdna: $(BIN)
	@mkdir -p $(BUILD)
	$(BIN) embed $(BIN) -o $(BUILD)/biolinux.dna
	$(BIN) extract $(BUILD)/biolinux.dna -o $(BUILD)/biolinux.extracted$(EXE)
	cmp $(BIN) $(BUILD)/biolinux.extracted$(EXE)
	@echo "self-embedding round trip verified"

test:
	$(GO) test ./...

clean:
	rm -rf bin build

distclean: clean
	rm -rf $(LINUX_DIR)
