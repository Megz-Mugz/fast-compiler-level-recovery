# Selective instruction duplication runtime

The LLVM pass inserts calls to `void check_flag(void)`. Link `external.c`
into the **instrumented application** to resolve those calls. Building it into
the pass plugin alone does not provide the function to the application.

For a runnable linkage demo, execute these commands while already in
`ex-selective-inst-dup`:

```sh
make
./build/runtime-demo
echo $?
```

This directly calls `check_flag()`, prints the detection message, and exits
with status 99. It tests the runtime linkage; it does not run the LLVM pass.

To link your own instrumented program, replace `/path/to/instrumented.bc`
below with an existing file's actual path. This folder does not include an
instrumented application:

```sh
make -f Makefile.runtime link INPUT=/path/to/instrumented.bc OUTPUT=./program
./program
```

`INPUT` can also be an object file. For a C++ application, add `LINKER=clang++`.
Pass additional libraries using `LDLIBS`, for example `LDLIBS=-lm`.
The equivalent direct command is:

```sh
clang /path/to/instrumented.bc external.c -o program
```

To produce combined bitcode instead (for further LLVM processing or `lli`):

```sh
make -f Makefile.runtime link-bitcode INPUT=/path/to/instrumented.bc OUTPUT=./program
lli program.bc
```

Use `CLANG=/path/to/clang LLVM_LINK=/path/to/llvm-link LINKER=/path/to/clang`
to select tools matching the LLVM version that produced your bitcode. Use a
separate `BUILD_DIR` when switching compiler versions to avoid stale objects.
Link the runtime after instrumentation so the runtime itself is not duplicated.

For C or C++ source that calls the handler directly, include `external.h`.
The handler prints `SDC DETECTED!` and terminates with status 99 when called;
it takes no arguments and does not test a flag itself.

Plain `make` builds `build/runtime-demo`. The original pass Makefile is preserved
as `Makefile.llvm` (invoke with `make -f Makefile.llvm` inside a legacy LLVM
source tree). `CMakeLists.txt` also targets that legacy build environment.
`Hello.cpp` uses LLVM 3.4-era APIs; building the pass with modern
LLVM requires a separate API migration. `Makefile.runtime` builds independently
of that legacy pass build.
