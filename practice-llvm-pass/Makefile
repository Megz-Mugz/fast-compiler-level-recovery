LLVM_CONFIG ?= llvm-config
CMAKE ?= cmake
BUILD_DIR ?= build
LLVM_DIR := $(shell $(LLVM_CONFIG) --cmakedir)
LLVM_BINDIR := $(shell $(LLVM_CONFIG) --bindir)
OPT ?= $(LLVM_BINDIR)/opt

.PHONY: all check run
all:
	$(CMAKE) -S . -B "$(BUILD_DIR)" -DLLVM_DIR="$(LLVM_DIR)"
	$(CMAKE) --build "$(BUILD_DIR)" --target MyPass
	cp "$(BUILD_DIR)/MyPass.so" ./MyPass.so

run: check

check: all
	"$(OPT)" -load-pass-plugin ./MyPass.so -passes=my-pass -disable-output programs/main.ll
