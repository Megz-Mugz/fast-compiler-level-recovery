main.__part.13:                         # %for.body.i
                                        #   Parent Loop BB0_12 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	.cfi_startproc
	.cfi_def_cfa %rsp, 128
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	#DEBUG_VALUE: main:x <- [DW_OP_LLVM_fragment 0 64] 1.381108e+01
	#DEBUG_VALUE: main:x <- [DW_OP_plus_uconst 48, DW_OP_plus_uconst 8, DW_OP_deref, DW_OP_LLVM_fragment 64 128] $rsp
	#DEBUG_VALUE: main:solutions <- 1
	#DEBUG_VALUE: main:a2 <- 1.000000e+00
	#DEBUG_VALUE: main:b2 <- -4.500000e+00
	#DEBUG_VALUE: main:c2 <- 1.700000e+01
	#DEBUG_VALUE: main:d2 <- -3.000000e+01
	#DEBUG_VALUE: main:a3 <- 1.000000e+00
	#DEBUG_VALUE: main:b3 <- -3.500000e+00
	#DEBUG_VALUE: main:c3 <- 2.200000e+01
	#DEBUG_VALUE: main:d3 <- -3.100000e+01
	#DEBUG_VALUE: main:a4 <- 1.000000e+00
	#DEBUG_VALUE: main:b4 <- -1.370000e+01
	#DEBUG_VALUE: main:c4 <- 1.000000e+00
	#DEBUG_VALUE: main:d4 <- -3.500000e+01
	#DEBUG_VALUE: main:l <- 1072497001
	#DEBUG_VALUE: main:n <- 0
	#DEBUG_VALUE: main:i <- $rbx
	#DEBUG_VALUE: usqrt:x <- $rcx
	#DEBUG_VALUE: usqrt:i <- [DW_OP_consts 32, DW_OP_minus, DW_OP_consts 18446744073709551615, DW_OP_div, DW_OP_stack_value] $eax
	#DEBUG_VALUE: usqrt:r <- $rsi
	#DEBUG_VALUE: usqrt:a <- $rdx
	#DEBUG_VALUE: usqrt:x <- $rcx
	.file	3 "/projects/lyang28/rmengle/fast-compiler-level-recovery" "Benchmarks/basicmath/isqrt.c"
	.loc	3 55 28 is_stmt 1               # Benchmarks/basicmath/isqrt.c:55:28 @[ Benchmarks/basicmath/basicmath_small.c:63:7 ]
	movl	%ecx, %edi
	shrl	$30, %edi
	.loc	3 55 26 is_stmt 0               # Benchmarks/basicmath/isqrt.c:55:26 @[ Benchmarks/basicmath/basicmath_small.c:63:7 ]
	leaq	(%rdi,%rsi,4), %rdi
.Ltmp48:
	#DEBUG_VALUE: usqrt:r <- $rdi
	.loc	3 55 43 is_stmt 1               # Benchmarks/basicmath/isqrt.c:55:43 @[ Benchmarks/basicmath/basicmath_small.c:63:7 ]
	shlq	$2, %rcx
.Ltmp49:
	#DEBUG_VALUE: usqrt:x <- $rcx
	#DEBUG_VALUE: usqrt:a <- undef
	.loc	3 57 20 is_stmt 0               # Benchmarks/basicmath/isqrt.c:57:20 @[ Benchmarks/basicmath/basicmath_small.c:63:7 ]
	leaq	(,%rdx,4), %rsi
.Ltmp50:
	#DEBUG_VALUE: usqrt:e <- [DW_OP_constu 1, DW_OP_or, DW_OP_stack_value] $rsi
	.loc	3 58 19 is_stmt 1               # Benchmarks/basicmath/isqrt.c:58:19 @[ Benchmarks/basicmath/basicmath_small.c:63:7 ]
	xorl	%r8d, %r8d
	cmpq	%rsi, %rdi
	seta	%r8b
	notq	%rsi
.Ltmp51:
	cmovbeq	%r14, %rsi
	leaq	(%r8,%rdx,2), %rdx
	addq	%rdi, %rsi
.Ltmp52:
	#DEBUG_VALUE: usqrt:r <- $rsi
	#DEBUG_VALUE: usqrt:a <- $rdx
	#DEBUG_VALUE: usqrt:i <- [DW_OP_consts 32, DW_OP_minus, DW_OP_consts 18446744073709551615, DW_OP_div, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $eax
	.loc	3 53 21                         # Benchmarks/basicmath/isqrt.c:53:21 @[ Benchmarks/basicmath/basicmath_small.c:63:7 ]
	decl	%eax
.Ltmp53:
	.loc	3 53 7                          # Benchmarks/basicmath/isqrt.c:53:7 @[ Benchmarks/basicmath/basicmath_small.c:63:7 ]
	jne	main.__part.13
	jmp	main.__part.14
.LBB_END0_13:
	.size	main.__part.13, .LBB_END0_13-main.__part.13
	.cfi_endproc
	.section	.text.main,"ax",@progbits,unique,14