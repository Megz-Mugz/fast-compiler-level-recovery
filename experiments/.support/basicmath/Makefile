CC=clang
LINKER=/home/rmengle/opt/llvm-3.4-build/bin/llvm-link
OUTPUT=basicmath.ll
CFLAGS=-w -emit-llvm -fno-use-cxa-atexit -S
LINKER_FLAGS=-o $(OUTPUT) -S
SRCDIR_OBJS=basicmath_small.ll rad2deg.ll cubic.ll isqrt.ll 

build:$(SRCDIR_OBJS)
	$(LINKER) $(LINKER_FLAGS) $(SRCDIR_OBJS)

basicmath_small.ll: basicmath_small.c
	$(CC) $(CFLAGS) basicmath_small.c

rad2deg.ll: rad2deg.c
	$(CC) $(CFLAGS) rad2deg.c

cubic.ll: cubic.c
	$(CC) $(CFLAGS) cubic.c

isqrt.ll: isqrt.c
	$(CC) $(CFLAGS) isqrt.c

clean:
	rm -rf *.ll *.bc llfi* basicmath.ll

