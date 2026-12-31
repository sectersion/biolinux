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

BUSYBOX_VERSION ?= 1.37.0
BUSYBOX_DIR ?= busybox-$(BUSYBOX_VERSION)
BUSYBOX_URL ?= https://busybox.net/downloads/busybox-$(BUSYBOX_VERSION).tar.bz2

# Optional libc header root for compiling BusyBox's libbb files (they include
# <stdio.h>, <sys/stat.h>, ...). Point this at zig's lib/libc/include (musl)
# or a musl/glibc sysroot; leave empty to use the host's system headers.
MUSL_INC ?=

BIN     := bin/biolinux$(EXE)
BUILD   := build
IR_DIR  := $(BUILD)/ir
SHIM    := $(BUILD)/kconfig
TARBALL := $(BUILD)/linux-$(LINUX_VERSION).tar.xz
BB_TARBALL := $(BUILD)/busybox-$(BUSYBOX_VERSION).tar.bz2
BB_SHIM := $(BUILD)/busybox/autoconf.h
BB_IR_DIR := $(BUILD)/busybox/ir
SOURCES := $(wildcard *.go) go.mod

KERNEL_IR := $(addprefix $(IR_DIR)/,string.ll ctype.ll sort.ll list_sort.ll rbtree.ll \
               math/gcd.ll math/lcm.ll math/int_sqrt.ll)
DRIVER_IR := $(IR_DIR)/driver.ll
SOURCE_IR := $(DRIVER_IR) $(KERNEL_IR)

BB_LIBBB := skip_whitespace str_tolower trim compare_string_array strrstr safe_strncpy endofname nuke_str
BB_SOURCE_IR := $(BB_IR_DIR)/driver.ll $(addprefix $(BB_IR_DIR)/,$(addsuffix .ll,$(BB_LIBBB))) \
                $(IR_DIR)/string.ll $(IR_DIR)/ctype.ll

# Checked-in LLVM IR generated from real Linux v6.12 source by clang.
# This lets `make` work on a fresh clone with only Go + GNU Make (no clang,
# no network). Use `make from-source` to recompile the IR from Linux source.
TEST_IR := $(addprefix testdata/ir/,driver.ll string.ll ctype.ll sort.ll \
             list_sort.ll rbtree.ll gcd.ll lcm.ll int_sqrt.ll)
BB_TEST_IR := testdata/ir/busybox/driver.ll \
              $(addprefix testdata/ir/busybox/,$(addsuffix .ll,$(BB_LIBBB))) \
              testdata/ir/string.ll testdata/ir/ctype.ll
GENOME := $(BUILD)/kernel.dna
SOURCE_GENOME := $(BUILD)/kernel-source.dna
BUSYBOX_GENOME := $(BUILD)/busybox.dna
BUSYBOX_SOURCE_GENOME := $(BUILD)/busybox-source.dna

KERNEL_CFLAGS := -target x86_64-unknown-linux-gnu -O0 -S -emit-llvm -ffreestanding -w \
  -fno-builtin -fno-stack-protector -D__KERNEL__ -nostdinc \
  -I$(SHIM)/include -I$(SHIM)/arch/x86/include -I$(SHIM)/arch/x86/include/generated \
  -I$(SHIM)/arch/x86/include/generated/uapi \
  -I$(LINUX_DIR)/arch/x86/include -I$(LINUX_DIR)/include \
  -I$(LINUX_DIR)/arch/x86/include/uapi -I$(LINUX_DIR)/include/uapi \
  -include $(LINUX_DIR)/include/linux/kconfig.h -include $(LINUX_DIR)/include/linux/compiler_types.h

DRIVER_CFLAGS := -target x86_64-unknown-linux-gnu -O0 -S -emit-llvm -ffreestanding \
  -fno-builtin -fno-stack-protector

ifeq ($(strip $(MUSL_INC)),)
BB_LIBC_CFLAGS :=
else
BB_LIBC_CFLAGS := -nostdinc -I$(MUSL_INC)/x86_64-linux-musl -I$(MUSL_INC)/generic-musl \
  -I$(MUSL_INC)/x86-linux-any -I$(MUSL_INC)/any-linux-any
endif

BUSYBOX_CFLAGS := -target x86_64-unknown-linux-gnu -O0 -S -emit-llvm -ffreestanding -w \
  -fno-builtin -fno-stack-protector -I$(BUSYBOX_DIR)/include $(BB_LIBC_CFLAGS) \
  -include $(BB_SHIM)

.PHONY: all build from-source busybox busybox-from-source linux-src busybox-src shims \
  run run-busybox test selfdna clean distclean

all: $(GENOME) $(BUSYBOX_GENOME)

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

busybox: $(BUSYBOX_GENOME)

$(BUSYBOX_GENOME): $(BB_TEST_IR) $(BIN)
	@mkdir -p $(dir $@)
	$(BIN) build -o $@ $(BB_TEST_IR)

busybox-src: $(BUSYBOX_DIR)/.stamp

$(BUSYBOX_DIR)/.stamp:
	@mkdir -p $(BUILD)
	@if [ ! -f $(BB_TARBALL) ]; then echo "downloading $(BUSYBOX_URL)"; curl -fsSL -o $(BB_TARBALL) $(BUSYBOX_URL); fi
	@rm -rf $(BUSYBOX_DIR)
	@tar -xjf $(BB_TARBALL) busybox-$(BUSYBOX_VERSION) || true
	@test -f $(BUSYBOX_DIR)/include/libbb.h && test -f $(BUSYBOX_DIR)/libbb/trim.c
	@touch $@

$(BB_SHIM): $(BUSYBOX_DIR)/.stamp
	@mkdir -p $(dir $@)
	@{ grep -rh '^[[:space:]]*config ' --include='Config*' $(BUSYBOX_DIR) || true; \
	   grep -rh '^//config:config ' $(BUSYBOX_DIR) || true; } \
	  | awk '{print $$NF}' | sort -u \
	  | awk '{print "#define CONFIG_"$$1" 0"; print "#define ENABLE_"$$1" 0"; print "#define IF_"$$1"(...)"; print "#define IF_NOT_"$$1"(...) __VA_ARGS__"}' > $@

$(BB_IR_DIR)/driver.ll: examples/busybox_driver.c
	@mkdir -p $(dir $@)
	$(CLANG) $(DRIVER_CFLAGS) -o $@ $<

$(BB_IR_DIR)/%.ll: $(BB_SHIM) $(BUSYBOX_DIR)/.stamp
	@mkdir -p $(dir $@)
	$(CLANG) $(BUSYBOX_CFLAGS) -o $@ $(BUSYBOX_DIR)/libbb/$*.c

busybox-from-source: $(BUSYBOX_SOURCE_GENOME)

$(BUSYBOX_SOURCE_GENOME): $(BB_SOURCE_IR) $(BIN)
	@mkdir -p $(dir $@)
	$(BIN) build -o $@ $(BB_SOURCE_IR)

from-source: $(SOURCE_GENOME)

$(SOURCE_GENOME): $(SOURCE_IR) $(BIN)
	@mkdir -p $(dir $@)
	$(BIN) build -o $@ $(SOURCE_IR)

run: $(GENOME)
	$(BIN) run $<

run-busybox: $(BUSYBOX_GENOME)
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
	rm -rf $(LINUX_DIR) $(BUSYBOX_DIR)
