# Practice LLVM pass

From `practice-llvm-pass`, build and run:

```sh
make
opt -load-pass-plugin ./MyPass.so -passes=my-pass -disable-output tests/main.ll
```

Or use `make check` to build and run in one command. Expected output:

```text
Function: foo
Function: bar
Function: main
```

From the `build` subdirectory, the equivalent command is:

```sh
opt -load-pass-plugin ./MyPass.so -passes=my-pass -disable-output ../tests/main.ll
```

The pass reports function names and does not modify or execute the program.
It is marked required so LLVM runs it on functions with `optnone`, including
the supplied unoptimized test IR. `-disable-output` suppresses IR output;
the function names are printed to standard error.

Use `opt` from the same LLVM installation as `llvm-config`. To select a
different installation, run `make LLVM_CONFIG=/actual/path/to/llvm-config`
and use that installation's `opt`. `make check` selects the matching `opt`
automatically.
