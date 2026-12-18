	.file	"-"
	.file	1 "/projects/lyang28/rmengle/fast-compiler-level-recovery" "Benchmarks/basicmath/basicmath_small.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function main
.LCPI0_0:
	.quad	0x4000000000000000              # double 2
	.quad	0x4018000000000000              # double 6
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_1:
	.quad	0x4000000000000000              # double 2
.LCPI0_2:
	.quad	0x4018000000000000              # double 6
.LCPI0_3:
	.quad	0x4004000000000001              # double 2.5000000000000004
.LCPI0_4:
	.quad	0x4004000000000000              # double 2.5
.LCPI0_5:
	.quad	0x3ffa2c645b70e3c9              # double 1.6358378955758204
.LCPI0_6:
	.quad	0x402b9f46752d72a6              # double 13.811084424779732
.LCPI0_7:
	.quad	0x3ff0000000000000              # double 1
.LCPI0_8:
	.quad	0x4014000000000000              # double 5
.LCPI0_9:
	.quad	0x3fe0000000000000              # double 0.5
.LCPI0_10:
	.quad	0x402e000000000000              # double 15
.LCPI0_11:
	.quad	0x400921fb54442d18              # double 3.1415926535897931
.LCPI0_12:
	.quad	0x4066800000000000              # double 180
.LCPI0_13:
	.quad	0x3f91df46a2529d39              # double 0.017453292519943295
.LCPI0_14:
	.quad	0x401921fb97600b9b              # double 6.2831863071795864
	.section	.text.main,"ax",@progbits
	.globl	main
	.p2align	4
	.type	main,@function
main:                                   # @main
.Lfunc_begin0:
	.loc	1 7 0                           # Benchmarks/basicmath/basicmath_small.c:7:0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	subq	$72, %rsp
	.cfi_def_cfa_offset 128
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
.Ltmp0:
	#DEBUG_VALUE: main:x <- [DW_OP_plus_uconst 48, DW_OP_deref] $rsp
	#DEBUG_VALUE: main:solutions <- [DW_OP_plus_uconst 20, DW_OP_deref] $rsp
	#DEBUG_VALUE: main:a1 <- 1.000000e+00
	#DEBUG_VALUE: main:b1 <- -1.050000e+01
	#DEBUG_VALUE: main:c1 <- 3.200000e+01
	#DEBUG_VALUE: main:d1 <- -3.000000e+01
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
	.loc	1 21 3 prologue_end             # Benchmarks/basicmath/basicmath_small.c:21:3
	movl	$.Lstr, %edi
	callq	puts@PLT
.Ltmp1:
	.loc	1 0 3 is_stmt 0                 # Benchmarks/basicmath/basicmath_small.c:0:3
	movabsq	$4612811918334230529, %rax      # imm = 0x4004000000000001
.Ltmp2:
	#DEBUG_VALUE: SolveCubic:a <- 1.000000e+00
	#DEBUG_VALUE: SolveCubic:b <- -1.050000e+01
	#DEBUG_VALUE: SolveCubic:c <- 3.200000e+01
	#DEBUG_VALUE: SolveCubic:d <- -3.000000e+01
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_plus_uconst 20, DW_OP_stack_value] $rsp
	#DEBUG_VALUE: SolveCubic:x <- [DW_OP_plus_uconst 48, DW_OP_stack_value] $rsp
	#DEBUG_VALUE: SolveCubic:a1 <- [DW_OP_LLVM_fragment 0 80] (long double) -1.050000e+01
	#DEBUG_VALUE: SolveCubic:a2 <- [DW_OP_LLVM_fragment 0 80] (long double) 3.200000e+01
	#DEBUG_VALUE: SolveCubic:a3 <- [DW_OP_LLVM_fragment 0 80] (long double) -3.000000e+01
	#DEBUG_VALUE: SolveCubic:Q <- [DW_OP_LLVM_fragment 0 80] (long double) 1.583333e+00
	#DEBUG_VALUE: SolveCubic:R <- [DW_OP_LLVM_fragment 0 80] (long double) -1.875000e+00
	#DEBUG_VALUE: main:solutions <- 3
	#DEBUG_VALUE: SolveCubic:theta <- 2.796710e+00
	#DEBUG_VALUE: main:x <- [DW_OP_LLVM_fragment 64 64] 6.000000e+00
	#DEBUG_VALUE: main:x <- [DW_OP_plus_uconst 48, DW_OP_deref, DW_OP_LLVM_fragment 0 64] $rsp
	#DEBUG_VALUE: main:x <- [DW_OP_plus_uconst 48, DW_OP_plus_uconst 16, DW_OP_deref, DW_OP_LLVM_fragment 128 64] $rsp
	.file	2 "/projects/lyang28/rmengle/fast-compiler-level-recovery" "Benchmarks/basicmath/cubic.c"
	.loc	2 32 18 is_stmt 1               # Benchmarks/basicmath/cubic.c:32:18 @[ Benchmarks/basicmath/basicmath_small.c:23:3 ]
	movq	%rax, 64(%rsp)
.Ltmp3:
	.loc	2 0 0 is_stmt 0                 # Benchmarks/basicmath/cubic.c:0 @[ Benchmarks/basicmath/basicmath_small.c:23:3 ]
	movaps	.LCPI0_0(%rip), %xmm0           # xmm0 = [2.0E+0,6.0E+0]
	movaps	%xmm0, 48(%rsp)
.Ltmp4:
	#DEBUG_VALUE: main:x <- [DW_OP_plus_uconst 48, DW_OP_deref] $rsp
	.loc	1 24 3 is_stmt 1                # Benchmarks/basicmath/basicmath_small.c:24:3
	movl	$.L.str.1, %edi
	xorl	%eax, %eax
	callq	printf@PLT
.Ltmp5:
	#DEBUG_VALUE: main:i <- 0
	.loc	1 0 3 is_stmt 0                 # Benchmarks/basicmath/basicmath_small.c:0:3
	movsd	.LCPI0_1(%rip), %xmm0           # xmm0 = [2.0E+0,0.0E+0]
.Ltmp6:
	.loc	1 26 5 is_stmt 1                # Benchmarks/basicmath/basicmath_small.c:26:5
	movl	$.L.str.2, %edi
	movb	$1, %al
	callq	printf@PLT
.Ltmp7:
	#DEBUG_VALUE: main:i <- 1
	.loc	1 0 5 is_stmt 0                 # Benchmarks/basicmath/basicmath_small.c:0:5
	movsd	.LCPI0_2(%rip), %xmm0           # xmm0 = [6.0E+0,0.0E+0]
	.loc	1 26 5 is_stmt 1                # Benchmarks/basicmath/basicmath_small.c:26:5
	movl	$.L.str.2, %edi
	movb	$1, %al
	callq	printf@PLT
.Ltmp8:
	#DEBUG_VALUE: main:i <- 2
	.loc	1 0 5 is_stmt 0                 # Benchmarks/basicmath/basicmath_small.c:0:5
	movsd	.LCPI0_3(%rip), %xmm0           # xmm0 = [2.5000000000000004E+0,0.0E+0]
	.loc	1 26 5 is_stmt 1                # Benchmarks/basicmath/basicmath_small.c:26:5
	movl	$.L.str.2, %edi
	movb	$1, %al
	callq	printf@PLT
.Ltmp9:
	#DEBUG_VALUE: main:i <- 3
	.loc	1 27 3                          # Benchmarks/basicmath/basicmath_small.c:27:3
	movl	$10, %edi
	callq	putchar@PLT
.Ltmp10:
	#DEBUG_VALUE: SolveCubic:a <- 1.000000e+00
	#DEBUG_VALUE: SolveCubic:b <- -4.500000e+00
	#DEBUG_VALUE: SolveCubic:c <- 1.700000e+01
	#DEBUG_VALUE: SolveCubic:d <- -3.000000e+01
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_plus_uconst 20, DW_OP_stack_value] $rsp
	#DEBUG_VALUE: SolveCubic:x <- [DW_OP_plus_uconst 48, DW_OP_stack_value] $rsp
	#DEBUG_VALUE: SolveCubic:a1 <- [DW_OP_LLVM_fragment 0 80] (long double) -4.500000e+00
	#DEBUG_VALUE: SolveCubic:a2 <- [DW_OP_LLVM_fragment 0 80] (long double) 1.700000e+01
	#DEBUG_VALUE: SolveCubic:a3 <- [DW_OP_LLVM_fragment 0 80] (long double) -3.000000e+01
	#DEBUG_VALUE: SolveCubic:Q <- [DW_OP_LLVM_fragment 0 80] (long double) -3.416667e+00
	#DEBUG_VALUE: SolveCubic:R <- [DW_OP_LLVM_fragment 0 80] (long double) -5.625000e+00
	#DEBUG_VALUE: SolveCubic:R2_Q3 <- 7.152546e+01
	.loc	2 36 24                         # Benchmarks/basicmath/cubic.c:36:24 @[ Benchmarks/basicmath/basicmath_small.c:29:3 ]
	movl	$1, 20(%rsp)
.Ltmp11:
	#DEBUG_VALUE: main:solutions <- [DW_OP_plus_uconst 20, DW_OP_deref] $rsp
	#DEBUG_VALUE: main:x <- [DW_OP_LLVM_fragment 0 64] 2.500000e+00
	#DEBUG_VALUE: main:x <- [DW_OP_plus_uconst 48, DW_OP_plus_uconst 8, DW_OP_deref, DW_OP_LLVM_fragment 64 128] $rsp
	.loc	1 30 3                          # Benchmarks/basicmath/basicmath_small.c:30:3
	movl	$.L.str.1, %edi
	xorl	%eax, %eax
	callq	printf@PLT
.Ltmp12:
	#DEBUG_VALUE: main:i <- undef
	.loc	1 0 3 is_stmt 0                 # Benchmarks/basicmath/basicmath_small.c:0:3
	movsd	.LCPI0_4(%rip), %xmm0           # xmm0 = [2.5E+0,0.0E+0]
.Ltmp13:
	.loc	1 32 5 is_stmt 1                # Benchmarks/basicmath/basicmath_small.c:32:5
	movl	$.L.str.2, %edi
	movb	$1, %al
	callq	printf@PLT
.Ltmp14:
	.loc	1 33 3                          # Benchmarks/basicmath/basicmath_small.c:33:3
	movl	$10, %edi
	callq	putchar@PLT
.Ltmp15:
	#DEBUG_VALUE: SolveCubic:a <- 1.000000e+00
	#DEBUG_VALUE: SolveCubic:b <- -3.500000e+00
	#DEBUG_VALUE: SolveCubic:c <- 2.200000e+01
	#DEBUG_VALUE: SolveCubic:d <- -3.100000e+01
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_plus_uconst 20, DW_OP_stack_value] $rsp
	#DEBUG_VALUE: SolveCubic:x <- [DW_OP_plus_uconst 48, DW_OP_stack_value] $rsp
	#DEBUG_VALUE: SolveCubic:a1 <- [DW_OP_LLVM_fragment 0 80] (long double) -3.500000e+00
	#DEBUG_VALUE: SolveCubic:a2 <- [DW_OP_LLVM_fragment 0 80] (long double) 2.200000e+01
	#DEBUG_VALUE: SolveCubic:a3 <- [DW_OP_LLVM_fragment 0 80] (long double) -3.100000e+01
	#DEBUG_VALUE: SolveCubic:Q <- [DW_OP_LLVM_fragment 0 80] (long double) -5.972222e+00
	#DEBUG_VALUE: SolveCubic:R <- [DW_OP_LLVM_fragment 0 80] (long double) -4.254630e+00
	#DEBUG_VALUE: SolveCubic:R2_Q3 <- 2.311157e+02
	#DEBUG_VALUE: main:solutions <- 1
	#DEBUG_VALUE: main:x <- [DW_OP_LLVM_fragment 0 64] 1.635838e+00
	.loc	1 35 3                          # Benchmarks/basicmath/basicmath_small.c:35:3
	movl	$.L.str.1, %edi
	xorl	%eax, %eax
	callq	printf@PLT
.Ltmp16:
	.loc	1 0 3 is_stmt 0                 # Benchmarks/basicmath/basicmath_small.c:0:3
	movsd	.LCPI0_5(%rip), %xmm0           # xmm0 = [1.6358378955758204E+0,0.0E+0]
.Ltmp17:
	.loc	1 37 5 is_stmt 1                # Benchmarks/basicmath/basicmath_small.c:37:5
	movl	$.L.str.2, %edi
	movb	$1, %al
	callq	printf@PLT
.Ltmp18:
	.loc	1 38 3                          # Benchmarks/basicmath/basicmath_small.c:38:3
	movl	$10, %edi
	callq	putchar@PLT
.Ltmp19:
	#DEBUG_VALUE: SolveCubic:a <- 1.000000e+00
	#DEBUG_VALUE: SolveCubic:b <- -1.370000e+01
	#DEBUG_VALUE: SolveCubic:c <- 1.000000e+00
	#DEBUG_VALUE: SolveCubic:d <- -3.500000e+01
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_plus_uconst 20, DW_OP_stack_value] $rsp
	#DEBUG_VALUE: SolveCubic:x <- [DW_OP_plus_uconst 48, DW_OP_stack_value] $rsp
	#DEBUG_VALUE: SolveCubic:a1 <- [DW_OP_LLVM_fragment 0 80] (long double) -1.370000e+01
	#DEBUG_VALUE: SolveCubic:a2 <- [DW_OP_LLVM_fragment 0 80] (long double) 1.000000e+00
	#DEBUG_VALUE: SolveCubic:a3 <- [DW_OP_LLVM_fragment 0 80] (long double) -3.500000e+01
	#DEBUG_VALUE: SolveCubic:Q <- [DW_OP_LLVM_fragment 0 80] (long double) 2.052111e+01
	#DEBUG_VALUE: SolveCubic:R <- [DW_OP_LLVM_fragment 0 80] (long double) -1.104520e+02
	#DEBUG_VALUE: SolveCubic:R2_Q3 <- 3.557868e+03
	#DEBUG_VALUE: main:x <- [DW_OP_LLVM_fragment 0 64] 1.381108e+01
	.loc	1 40 3                          # Benchmarks/basicmath/basicmath_small.c:40:3
	movl	$.L.str.1, %edi
	xorl	%eax, %eax
	callq	printf@PLT
.Ltmp20:
	.loc	1 0 3 is_stmt 0                 # Benchmarks/basicmath/basicmath_small.c:0:3
	movsd	.LCPI0_6(%rip), %xmm0           # xmm0 = [1.3811084424779732E+1,0.0E+0]
.Ltmp21:
	.loc	1 42 5 is_stmt 1                # Benchmarks/basicmath/basicmath_small.c:42:5
	movl	$.L.str.2, %edi
	movb	$1, %al
	callq	printf@PLT
.Ltmp22:
	.loc	1 43 3                          # Benchmarks/basicmath/basicmath_small.c:43:3
	movl	$10, %edi
	callq	putchar@PLT
.Ltmp23:
	.loc	1 0 3 is_stmt 0                 # Benchmarks/basicmath/basicmath_small.c:0:3
	movl	$1, %eax
	movsd	.LCPI0_7(%rip), %xmm0           # xmm0 = [1.0E+0,0.0E+0]
	leaq	20(%rsp), %rbx
	leaq	48(%rsp), %r14
	movsd	%xmm0, 24(%rsp)                 # 8-byte Spill
	jmp	main.__part.2
.LBB_END0_0:
	.cfi_endproc
	.section	.text.main,"ax",@progbits,unique,1
	.p2align	4
main.__part.1:                          # %for.inc71
                                        #   in Loop: Header=BB0_2 Depth=1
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
	#DEBUG_VALUE: main:a1 <- [DW_OP_plus_uconst 24, DW_OP_deref] $rsp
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
	movsd	24(%rsp), %xmm0                 # 8-byte Reload
                                        # xmm0 = mem[0],zero
.Ltmp24:
	.loc	1 45 20 is_stmt 1               # Benchmarks/basicmath/basicmath_small.c:45:20
	addsd	.LCPI0_7(%rip), %xmm0
	movsd	%xmm0, 24(%rsp)                 # 8-byte Spill
.Ltmp25:
	#DEBUG_VALUE: main:a1 <- undef
	.loc	1 0 20 is_stmt 0                # Benchmarks/basicmath/basicmath_small.c:0:20
	movl	36(%rsp), %eax                  # 4-byte Reload
	.loc	1 45 20                         # Benchmarks/basicmath/basicmath_small.c:45:20
	incl	%eax
	#DEBUG_VALUE: main:a1 <- undef
	.loc	1 45 14 is_stmt 1               # Benchmarks/basicmath/basicmath_small.c:45:14
	cmpl	$10, %eax
.Ltmp26:
	.loc	1 45 3                          # Benchmarks/basicmath/basicmath_small.c:45:3
	je	main.__part.11
	jmp	main.__part.2
.LBB_END0_1:
	.size	main.__part.1, .LBB_END0_1-main.__part.1
	.cfi_endproc
	.section	.text.main,"ax",@progbits,unique,2
main.__part.2:                          # %for.cond43.preheader
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_4 Depth 2
                                        #       Child Loop BB0_6 Depth 3
                                        #         Child Loop BB0_8 Depth 4
                                        #           Child Loop BB0_10 Depth 5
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
	#DEBUG_VALUE: SolveCubic:a <- 1.000000e+00
	#DEBUG_VALUE: SolveCubic:b <- -1.050000e+01
	#DEBUG_VALUE: SolveCubic:c <- 3.200000e+01
	#DEBUG_VALUE: SolveCubic:d <- -3.000000e+01
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_plus_uconst 20, DW_OP_stack_value] $rsp
	#DEBUG_VALUE: SolveCubic:x <- [DW_OP_plus_uconst 48, DW_OP_stack_value] $rsp
	#DEBUG_VALUE: SolveCubic:a1 <- [DW_OP_LLVM_fragment 0 80] (long double) -1.050000e+01
	#DEBUG_VALUE: SolveCubic:a2 <- [DW_OP_LLVM_fragment 0 80] (long double) 3.200000e+01
	#DEBUG_VALUE: SolveCubic:a3 <- [DW_OP_LLVM_fragment 0 80] (long double) -3.000000e+01
	#DEBUG_VALUE: SolveCubic:Q <- [DW_OP_LLVM_fragment 0 80] (long double) 1.583333e+00
	#DEBUG_VALUE: SolveCubic:R <- [DW_OP_LLVM_fragment 0 80] (long double) -1.875000e+00
	#DEBUG_VALUE: SolveCubic:theta <- 2.796710e+00
	#DEBUG_VALUE: SolveCubic:a <- 1.000000e+00
	#DEBUG_VALUE: SolveCubic:b <- -4.500000e+00
	#DEBUG_VALUE: SolveCubic:c <- 1.700000e+01
	#DEBUG_VALUE: SolveCubic:d <- -3.000000e+01
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_plus_uconst 20, DW_OP_stack_value] $rsp
	#DEBUG_VALUE: SolveCubic:x <- [DW_OP_plus_uconst 48, DW_OP_stack_value] $rsp
	#DEBUG_VALUE: SolveCubic:a1 <- [DW_OP_LLVM_fragment 0 80] (long double) -4.500000e+00
	#DEBUG_VALUE: SolveCubic:a2 <- [DW_OP_LLVM_fragment 0 80] (long double) 1.700000e+01
	#DEBUG_VALUE: SolveCubic:a3 <- [DW_OP_LLVM_fragment 0 80] (long double) -3.000000e+01
	#DEBUG_VALUE: SolveCubic:Q <- [DW_OP_LLVM_fragment 0 80] (long double) -3.416667e+00
	#DEBUG_VALUE: SolveCubic:R <- [DW_OP_LLVM_fragment 0 80] (long double) -5.625000e+00
	#DEBUG_VALUE: SolveCubic:R2_Q3 <- 7.152546e+01
	#DEBUG_VALUE: main:a1 <- [DW_OP_plus_uconst 24, DW_OP_deref] $rsp
	#DEBUG_VALUE: main:b1 <- 1.000000e+01
	.loc	1 0 3 is_stmt 0                 # Benchmarks/basicmath/basicmath_small.c:0:3
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	movl	$10, %r15d
	jmp	main.__part.4
.LBB_END0_2:
	.size	main.__part.2, .LBB_END0_2-main.__part.2
	.cfi_endproc
	.section	.text.main,"ax",@progbits,unique,3
	.p2align	4
main.__part.3:                          # %for.inc68
                                        #   in Loop: Header=BB0_4 Depth=2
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
	#DEBUG_VALUE: main:a1 <- [DW_OP_plus_uconst 24, DW_OP_deref] $rsp
	#DEBUG_VALUE: main:b1 <- [DW_OP_plus_uconst 40, DW_OP_deref] $rsp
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
	#DEBUG_VALUE: main:b1 <- undef
	.loc	1 46 17 is_stmt 1               # Benchmarks/basicmath/basicmath_small.c:46:17
	decl	%r15d
.Ltmp27:
	.loc	1 46 5                          # Benchmarks/basicmath/basicmath_small.c:46:5
	je	main.__part.1
	jmp	main.__part.4
.LBB_END0_3:
	.size	main.__part.3, .LBB_END0_3-main.__part.3
	.cfi_endproc
	.section	.text.main,"ax",@progbits,unique,4
main.__part.4:                          # %for.cond46.preheader
                                        #   Parent Loop BB0_2 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_6 Depth 3
                                        #         Child Loop BB0_8 Depth 4
                                        #           Child Loop BB0_10 Depth 5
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
	#DEBUG_VALUE: main:a1 <- [DW_OP_plus_uconst 24, DW_OP_deref] $rsp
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
	#DEBUG_VALUE: SolveCubic:a <- 1.000000e+00
	#DEBUG_VALUE: SolveCubic:b <- -1.050000e+01
	#DEBUG_VALUE: SolveCubic:c <- 3.200000e+01
	#DEBUG_VALUE: SolveCubic:d <- -3.000000e+01
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_plus_uconst 20, DW_OP_stack_value] $rsp
	#DEBUG_VALUE: SolveCubic:x <- [DW_OP_plus_uconst 48, DW_OP_stack_value] $rsp
	#DEBUG_VALUE: SolveCubic:a1 <- [DW_OP_LLVM_fragment 0 80] (long double) -1.050000e+01
	#DEBUG_VALUE: SolveCubic:a2 <- [DW_OP_LLVM_fragment 0 80] (long double) 3.200000e+01
	#DEBUG_VALUE: SolveCubic:a3 <- [DW_OP_LLVM_fragment 0 80] (long double) -3.000000e+01
	#DEBUG_VALUE: SolveCubic:Q <- [DW_OP_LLVM_fragment 0 80] (long double) 1.583333e+00
	#DEBUG_VALUE: SolveCubic:R <- [DW_OP_LLVM_fragment 0 80] (long double) -1.875000e+00
	#DEBUG_VALUE: SolveCubic:theta <- 2.796710e+00
	#DEBUG_VALUE: SolveCubic:a <- 1.000000e+00
	#DEBUG_VALUE: SolveCubic:b <- -4.500000e+00
	#DEBUG_VALUE: SolveCubic:c <- 1.700000e+01
	#DEBUG_VALUE: SolveCubic:d <- -3.000000e+01
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_plus_uconst 20, DW_OP_stack_value] $rsp
	#DEBUG_VALUE: SolveCubic:x <- [DW_OP_plus_uconst 48, DW_OP_stack_value] $rsp
	#DEBUG_VALUE: SolveCubic:a1 <- [DW_OP_LLVM_fragment 0 80] (long double) -4.500000e+00
	#DEBUG_VALUE: SolveCubic:a2 <- [DW_OP_LLVM_fragment 0 80] (long double) 1.700000e+01
	#DEBUG_VALUE: SolveCubic:a3 <- [DW_OP_LLVM_fragment 0 80] (long double) -3.000000e+01
	#DEBUG_VALUE: SolveCubic:Q <- [DW_OP_LLVM_fragment 0 80] (long double) -3.416667e+00
	#DEBUG_VALUE: SolveCubic:R <- [DW_OP_LLVM_fragment 0 80] (long double) -5.625000e+00
	#DEBUG_VALUE: SolveCubic:R2_Q3 <- 7.152546e+01
	.loc	1 0 5 is_stmt 0                 # Benchmarks/basicmath/basicmath_small.c:0:5
	xorps	%xmm0, %xmm0
	cvtsi2sd	%r15d, %xmm0
.Ltmp28:
	#DEBUG_VALUE: main:b1 <- $xmm0
	#DEBUG_VALUE: main:c1 <- 5.000000e+00
	movsd	%xmm0, 40(%rsp)                 # 8-byte Spill
.Ltmp29:
	#DEBUG_VALUE: main:b1 <- [DW_OP_plus_uconst 40, DW_OP_deref] $rsp
	movsd	.LCPI0_8(%rip), %xmm0           # xmm0 = [5.0E+0,0.0E+0]
	movsd	%xmm0, 8(%rsp)                  # 8-byte Spill
	jmp	main.__part.6
.LBB_END0_4:
	.size	main.__part.4, .LBB_END0_4-main.__part.4
	.cfi_endproc
	.section	.text.main,"ax",@progbits,unique,5
	.p2align	4
main.__part.5:                          # %for.inc66
                                        #   in Loop: Header=BB0_6 Depth=3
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
	#DEBUG_VALUE: main:a1 <- [DW_OP_plus_uconst 24, DW_OP_deref] $rsp
	#DEBUG_VALUE: main:b1 <- [DW_OP_plus_uconst 40, DW_OP_deref] $rsp
	#DEBUG_VALUE: main:c1 <- [DW_OP_plus_uconst 8, DW_OP_deref] $rsp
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
	movsd	8(%rsp), %xmm1                  # 8-byte Reload
                                        # xmm1 = mem[0],zero
.Ltmp30:
	.loc	1 47 24 is_stmt 1               # Benchmarks/basicmath/basicmath_small.c:47:24
	addsd	.LCPI0_9(%rip), %xmm1
.Ltmp31:
	#DEBUG_VALUE: main:c1 <- undef
	.loc	1 47 18                         # Benchmarks/basicmath/basicmath_small.c:47:18
	movsd	.LCPI0_10(%rip), %xmm0          # xmm0 = [1.5E+1,0.0E+0]
	movsd	%xmm1, 8(%rsp)                  # 8-byte Spill
	ucomisd	%xmm1, %xmm0
.Ltmp32:
	.loc	1 47 7                          # Benchmarks/basicmath/basicmath_small.c:47:7
	jbe	main.__part.3
	jmp	main.__part.6
.LBB_END0_5:
	.size	main.__part.5, .LBB_END0_5-main.__part.5
	.cfi_endproc
	.section	.text.main,"ax",@progbits,unique,6
main.__part.6:                          # %for.cond49.preheader
                                        #   Parent Loop BB0_2 Depth=1
                                        #     Parent Loop BB0_4 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_8 Depth 4
                                        #           Child Loop BB0_10 Depth 5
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
	#DEBUG_VALUE: main:a1 <- [DW_OP_plus_uconst 24, DW_OP_deref] $rsp
	#DEBUG_VALUE: main:b1 <- [DW_OP_plus_uconst 40, DW_OP_deref] $rsp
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
	#DEBUG_VALUE: SolveCubic:a <- 1.000000e+00
	#DEBUG_VALUE: SolveCubic:b <- -1.050000e+01
	#DEBUG_VALUE: SolveCubic:c <- 3.200000e+01
	#DEBUG_VALUE: SolveCubic:d <- -3.000000e+01
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_plus_uconst 20, DW_OP_stack_value] $rsp
	#DEBUG_VALUE: SolveCubic:x <- [DW_OP_plus_uconst 48, DW_OP_stack_value] $rsp
	#DEBUG_VALUE: SolveCubic:a1 <- [DW_OP_LLVM_fragment 0 80] (long double) -1.050000e+01
	#DEBUG_VALUE: SolveCubic:a2 <- [DW_OP_LLVM_fragment 0 80] (long double) 3.200000e+01
	#DEBUG_VALUE: SolveCubic:a3 <- [DW_OP_LLVM_fragment 0 80] (long double) -3.000000e+01
	#DEBUG_VALUE: SolveCubic:Q <- [DW_OP_LLVM_fragment 0 80] (long double) 1.583333e+00
	#DEBUG_VALUE: SolveCubic:R <- [DW_OP_LLVM_fragment 0 80] (long double) -1.875000e+00
	#DEBUG_VALUE: SolveCubic:theta <- 2.796710e+00
	#DEBUG_VALUE: SolveCubic:a <- 1.000000e+00
	#DEBUG_VALUE: SolveCubic:b <- -4.500000e+00
	#DEBUG_VALUE: SolveCubic:c <- 1.700000e+01
	#DEBUG_VALUE: SolveCubic:d <- -3.000000e+01
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_plus_uconst 20, DW_OP_stack_value] $rsp
	#DEBUG_VALUE: SolveCubic:x <- [DW_OP_plus_uconst 48, DW_OP_stack_value] $rsp
	#DEBUG_VALUE: SolveCubic:a1 <- [DW_OP_LLVM_fragment 0 80] (long double) -4.500000e+00
	#DEBUG_VALUE: SolveCubic:a2 <- [DW_OP_LLVM_fragment 0 80] (long double) 1.700000e+01
	#DEBUG_VALUE: SolveCubic:a3 <- [DW_OP_LLVM_fragment 0 80] (long double) -3.000000e+01
	#DEBUG_VALUE: SolveCubic:Q <- [DW_OP_LLVM_fragment 0 80] (long double) -3.416667e+00
	#DEBUG_VALUE: SolveCubic:R <- [DW_OP_LLVM_fragment 0 80] (long double) -5.625000e+00
	#DEBUG_VALUE: SolveCubic:R2_Q3 <- 7.152546e+01
	.loc	1 0 7 is_stmt 0                 # Benchmarks/basicmath/basicmath_small.c:0:7
	movl	$-1, %r12d
.Ltmp33:
	#DEBUG_VALUE: main:c1 <- [DW_OP_plus_uconst 8, DW_OP_deref] $rsp
	#DEBUG_VALUE: main:d1 <- -1.000000e+00
	jmp	main.__part.8
.LBB_END0_6:
	.size	main.__part.6, .LBB_END0_6-main.__part.6
	.cfi_endproc
	.section	.text.main,"ax",@progbits,unique,7
	.p2align	4
main.__part.7:                          # %for.end62
                                        #   in Loop: Header=BB0_8 Depth=4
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
	#DEBUG_VALUE: main:a1 <- [DW_OP_plus_uconst 24, DW_OP_deref] $rsp
	#DEBUG_VALUE: main:b1 <- [DW_OP_plus_uconst 40, DW_OP_deref] $rsp
	#DEBUG_VALUE: main:c1 <- [DW_OP_plus_uconst 8, DW_OP_deref] $rsp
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
	.loc	1 53 4 is_stmt 1                # Benchmarks/basicmath/basicmath_small.c:53:4
	movl	$10, %edi
	callq	putchar@PLT
.Ltmp34:
	.loc	1 48 21                         # Benchmarks/basicmath/basicmath_small.c:48:21
	decl	%r12d
.Ltmp35:
	#DEBUG_VALUE: main:d1 <- undef
	.loc	1 48 14                         # Benchmarks/basicmath/basicmath_small.c:48:14
	cmpl	$-11, %r12d
.Ltmp36:
	.loc	1 48 2                          # Benchmarks/basicmath/basicmath_small.c:48:2
	jbe	main.__part.5
	jmp	main.__part.8
.LBB_END0_7:
	.size	main.__part.7, .LBB_END0_7-main.__part.7
	.cfi_endproc
	.section	.text.main,"ax",@progbits,unique,8
main.__part.8:                          # %for.body51
                                        #   Parent Loop BB0_2 Depth=1
                                        #     Parent Loop BB0_4 Depth=2
                                        #       Parent Loop BB0_6 Depth=3
                                        # =>      This Loop Header: Depth=4
                                        #           Child Loop BB0_10 Depth 5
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
	#DEBUG_VALUE: main:a1 <- [DW_OP_plus_uconst 24, DW_OP_deref] $rsp
	#DEBUG_VALUE: main:b1 <- [DW_OP_plus_uconst 40, DW_OP_deref] $rsp
	#DEBUG_VALUE: main:c1 <- [DW_OP_plus_uconst 8, DW_OP_deref] $rsp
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
	.loc	1 0 2 is_stmt 0                 # Benchmarks/basicmath/basicmath_small.c:0:2
	xorps	%xmm3, %xmm3
	cvtsi2sd	%r12d, %xmm3
.Ltmp37:
	#DEBUG_VALUE: main:d1 <- $xmm3
	movsd	24(%rsp), %xmm0                 # 8-byte Reload
                                        # xmm0 = mem[0],zero
	movsd	40(%rsp), %xmm1                 # 8-byte Reload
                                        # xmm1 = mem[0],zero
	movsd	8(%rsp), %xmm2                  # 8-byte Reload
                                        # xmm2 = mem[0],zero
.Ltmp38:
	.loc	1 49 4 is_stmt 1                # Benchmarks/basicmath/basicmath_small.c:49:4
	movq	%rbx, %rdi
	movq	%r14, %rsi
	callq	SolveCubic
.Ltmp39:
	.loc	1 50 4                          # Benchmarks/basicmath/basicmath_small.c:50:4
	movl	$.L.str.1, %edi
	xorl	%eax, %eax
	callq	printf@PLT
.Ltmp40:
	#DEBUG_VALUE: main:i <- 0
	.loc	1 0 4 is_stmt 0                 # Benchmarks/basicmath/basicmath_small.c:0:4
	movslq	20(%rsp), %r13
	testq	%r13, %r13
.Ltmp41:
	.loc	1 51 4 is_stmt 1                # Benchmarks/basicmath/basicmath_small.c:51:4
	jle	main.__part.7
	jmp	main.__part.9
.LBB_END0_8:
	.size	main.__part.8, .LBB_END0_8-main.__part.8
	.cfi_endproc
	.section	.text.main,"ax",@progbits,unique,9
main.__part.9:                          # %for.body56.preheader
                                        #   in Loop: Header=BB0_8 Depth=4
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
	#DEBUG_VALUE: main:a1 <- [DW_OP_plus_uconst 24, DW_OP_deref] $rsp
	#DEBUG_VALUE: main:b1 <- [DW_OP_plus_uconst 40, DW_OP_deref] $rsp
	#DEBUG_VALUE: main:c1 <- [DW_OP_plus_uconst 8, DW_OP_deref] $rsp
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
	#DEBUG_VALUE: main:i <- 0
	.loc	1 0 4 is_stmt 0                 # Benchmarks/basicmath/basicmath_small.c:0:4
	xorl	%ebp, %ebp
	jmp	main.__part.10
.LBB_END0_9:
	.size	main.__part.9, .LBB_END0_9-main.__part.9
	.cfi_endproc
	.section	.text.main,"ax",@progbits,unique,10
	.p2align	4
main.__part.10:                         # %for.body56
                                        #   Parent Loop BB0_2 Depth=1
                                        #     Parent Loop BB0_4 Depth=2
                                        #       Parent Loop BB0_6 Depth=3
                                        #         Parent Loop BB0_8 Depth=4
                                        # =>        This Inner Loop Header: Depth=5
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
	#DEBUG_VALUE: main:a1 <- [DW_OP_plus_uconst 24, DW_OP_deref] $rsp
	#DEBUG_VALUE: main:b1 <- [DW_OP_plus_uconst 40, DW_OP_deref] $rsp
	#DEBUG_VALUE: main:c1 <- [DW_OP_plus_uconst 8, DW_OP_deref] $rsp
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
	#DEBUG_VALUE: main:i <- $rbp
	.loc	1 52 19 is_stmt 1               # Benchmarks/basicmath/basicmath_small.c:52:19
	movsd	48(%rsp,%rbp,8), %xmm0          # xmm0 = mem[0],zero
	.loc	1 52 6 is_stmt 0                # Benchmarks/basicmath/basicmath_small.c:52:6
	movl	$.L.str.2, %edi
	movb	$1, %al
	callq	printf@PLT
.Ltmp42:
	.loc	1 51 25 is_stmt 1               # Benchmarks/basicmath/basicmath_small.c:51:25
	incq	%rbp
.Ltmp43:
	#DEBUG_VALUE: main:i <- $rbp
	.loc	1 51 13                         # Benchmarks/basicmath/basicmath_small.c:51:13
	cmpq	%rbp, %r13
.Ltmp44:
	.loc	1 51 4                          # Benchmarks/basicmath/basicmath_small.c:51:4
	jne	main.__part.10
	jmp	main.__part.7
.LBB_END0_10:
	.size	main.__part.10, .LBB_END0_10-main.__part.10
	.cfi_endproc
	.section	.text.main,"ax",@progbits,unique,11
main.__part.11:                         # %for.end73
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
	.loc	1 59 3                          # Benchmarks/basicmath/basicmath_small.c:59:3
	movl	$.Lstr.11, %edi
	callq	puts@PLT
.Ltmp45:
	.loc	1 0 3 is_stmt 0                 # Benchmarks/basicmath/basicmath_small.c:0:3
	xorl	%r14d, %r14d
.Ltmp46:
	#DEBUG_VALUE: main:i <- 0
	xorl	%ebx, %ebx
	jmp	main.__part.12
.LBB_END0_11:
	.size	main.__part.11, .LBB_END0_11-main.__part.11
	.cfi_endproc
	.section	.text.main,"ax",@progbits,unique,12
	.p2align	4
main.__part.12:                         # %for.body77
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_13 Depth 2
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
	movl	$32, %eax
.Ltmp47:
	#DEBUG_VALUE: main:i <- $rbx
	#DEBUG_VALUE: usqrt:x <- $rbx
	#DEBUG_VALUE: usqrt:q <- undef
	#DEBUG_VALUE: usqrt:a <- 0
	#DEBUG_VALUE: usqrt:r <- 0
	#DEBUG_VALUE: usqrt:e <- 0
	#DEBUG_VALUE: usqrt:i <- 0
	xorl	%esi, %esi
	xorl	%edx, %edx
	movq	%rbx, %rcx
	jmp	main.__part.13
.LBB_END0_12:
	.size	main.__part.12, .LBB_END0_12-main.__part.12
	.cfi_endproc
	.section	.text.main,"ax",@progbits,unique,13
	.p2align	4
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
main.__part.14:                         # %usqrt.exit
                                        #   in Loop: Header=BB0_12 Depth=1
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
	#DEBUG_VALUE: main:q <- [DW_OP_LLVM_fragment 0 32] $edx
	#DEBUG_VALUE: main:q <- [DW_OP_constu 32, DW_OP_shr, DW_OP_LLVM_convert 64 7, DW_OP_LLVM_convert 32 7, DW_OP_stack_value, DW_OP_LLVM_fragment 32 32] $rdx
	.loc	1 66 6                          # Benchmarks/basicmath/basicmath_small.c:66:6
	movl	$.L.str.5, %edi
	movl	%ebx, %esi
                                        # kill: def $edx killed $edx killed $rdx
	xorl	%eax, %eax
	callq	printf@PLT
.Ltmp54:
	.loc	1 61 25                         # Benchmarks/basicmath/basicmath_small.c:61:25
	incq	%rbx
.Ltmp55:
	#DEBUG_VALUE: main:i <- $rbx
	.loc	1 61 17                         # Benchmarks/basicmath/basicmath_small.c:61:17
	cmpq	$1001, %rbx                     # imm = 0x3E9
.Ltmp56:
	.loc	1 61 3                          # Benchmarks/basicmath/basicmath_small.c:61:3
	jne	main.__part.12
	jmp	main.__part.15
.LBB_END0_14:
	.size	main.__part.14, .LBB_END0_14-main.__part.14
	.cfi_endproc
	.section	.text.main,"ax",@progbits,unique,15
main.__part.15:                         # %for.body.i183.preheader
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
	#DEBUG_VALUE: usqrt:i <- undef
	#DEBUG_VALUE: usqrt:r <- undef
	#DEBUG_VALUE: usqrt:a <- undef
	#DEBUG_VALUE: usqrt:x <- undef
	#DEBUG_VALUE: usqrt:e <- undef
	#DEBUG_VALUE: main:q <- [DW_OP_LLVM_fragment 0 32] 2146238464
	#DEBUG_VALUE: main:q <- [DW_OP_constu 32, DW_OP_shr, DW_OP_LLVM_convert 64 7, DW_OP_LLVM_convert 32 7, DW_OP_stack_value, DW_OP_LLVM_fragment 32 32] 2146238464
	.loc	1 71 3                          # Benchmarks/basicmath/basicmath_small.c:71:3
	movl	$.L.str.6, %edi
	movl	$1072497001, %esi               # imm = 0x3FED0169
	movl	$2146238464, %edx               # imm = 0x7FED0000
	xorl	%eax, %eax
	callq	printf@PLT
.Ltmp57:
	.loc	1 74 3                          # Benchmarks/basicmath/basicmath_small.c:74:3
	movl	$.Lstr.12, %edi
	callq	puts@PLT
.Ltmp58:
	.loc	1 0 3 is_stmt 0                 # Benchmarks/basicmath/basicmath_small.c:0:3
	xorpd	%xmm1, %xmm1
	movl	$361, %ebx                      # imm = 0x169
.Ltmp59:
	#DEBUG_VALUE: main:X <- 0.000000e+00
	jmp	main.__part.16
.LBB_END0_15:
	.size	main.__part.15, .LBB_END0_15-main.__part.15
	.cfi_endproc
	.section	.text.main,"ax",@progbits,unique,16
	.p2align	4
main.__part.16:                         # %for.body88
                                        # =>This Inner Loop Header: Depth=1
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
	#DEBUG_VALUE: main:q <- [DW_OP_LLVM_fragment 0 32] 2146238464
	#DEBUG_VALUE: main:q <- [DW_OP_constu 32, DW_OP_shr, DW_OP_LLVM_convert 64 7, DW_OP_LLVM_convert 32 7, DW_OP_stack_value, DW_OP_LLVM_fragment 32 32] 2146238464
	#DEBUG_VALUE: main:X <- $xmm1
	movsd	%xmm1, 8(%rsp)                  # 8-byte Spill
.Ltmp60:
	#DEBUG_VALUE: main:X <- [DW_OP_plus_uconst 8, DW_OP_deref] $rsp
	.loc	1 77 50 is_stmt 1               # Benchmarks/basicmath/basicmath_small.c:77:50
	mulsd	.LCPI0_11(%rip), %xmm1
	divsd	.LCPI0_12(%rip), %xmm1
	.loc	1 77 5 is_stmt 0                # Benchmarks/basicmath/basicmath_small.c:77:5
	movl	$.L.str.8, %edi
	movsd	8(%rsp), %xmm0                  # 8-byte Reload
                                        # xmm0 = mem[0],zero
	movb	$2, %al
	callq	printf@PLT
.Ltmp61:
	.loc	1 0 5                           # Benchmarks/basicmath/basicmath_small.c:0:5
	movsd	8(%rsp), %xmm1                  # 8-byte Reload
                                        # xmm1 = mem[0],zero
	.loc	1 76 31 is_stmt 1               # Benchmarks/basicmath/basicmath_small.c:76:31
	addsd	.LCPI0_7(%rip), %xmm1
.Ltmp62:
	#DEBUG_VALUE: main:X <- undef
	.loc	1 76 19                         # Benchmarks/basicmath/basicmath_small.c:76:19
	decl	%ebx
.Ltmp63:
	.loc	1 76 3                          # Benchmarks/basicmath/basicmath_small.c:76:3
	jne	main.__part.16
	jmp	main.__part.17
.LBB_END0_16:
	.size	main.__part.16, .LBB_END0_16-main.__part.16
	.cfi_endproc
	.section	.text.main,"ax",@progbits,unique,17
main.__part.17:                         # %for.end94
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
	#DEBUG_VALUE: main:q <- [DW_OP_LLVM_fragment 0 32] 2146238464
	#DEBUG_VALUE: main:q <- [DW_OP_constu 32, DW_OP_shr, DW_OP_LLVM_convert 64 7, DW_OP_LLVM_convert 32 7, DW_OP_stack_value, DW_OP_LLVM_fragment 32 32] 2146238464
	.loc	1 78 3                          # Benchmarks/basicmath/basicmath_small.c:78:3
	movl	$10, %edi
	callq	putchar@PLT
.Ltmp64:
	.loc	1 0 3 is_stmt 0                 # Benchmarks/basicmath/basicmath_small.c:0:3
	xorpd	%xmm1, %xmm1
.Ltmp65:
	#DEBUG_VALUE: main:X <- 0.000000e+00
	jmp	main.__part.18
.LBB_END0_17:
	.size	main.__part.17, .LBB_END0_17-main.__part.17
	.cfi_endproc
	.section	.text.main,"ax",@progbits,unique,18
	.p2align	4
main.__part.18:                         # %for.body102
                                        # =>This Inner Loop Header: Depth=1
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
	#DEBUG_VALUE: main:q <- [DW_OP_LLVM_fragment 0 32] 2146238464
	#DEBUG_VALUE: main:q <- [DW_OP_constu 32, DW_OP_shr, DW_OP_LLVM_convert 64 7, DW_OP_LLVM_convert 32 7, DW_OP_stack_value, DW_OP_LLVM_fragment 32 32] 2146238464
	#DEBUG_VALUE: main:X <- $xmm1
	movsd	%xmm1, 8(%rsp)                  # 8-byte Spill
.Ltmp66:
	#DEBUG_VALUE: main:X <- [DW_OP_plus_uconst 8, DW_OP_deref] $rsp
	.loc	1 80 50 is_stmt 1               # Benchmarks/basicmath/basicmath_small.c:80:50
	mulsd	.LCPI0_12(%rip), %xmm1
	divsd	.LCPI0_11(%rip), %xmm1
	.loc	1 80 5 is_stmt 0                # Benchmarks/basicmath/basicmath_small.c:80:5
	movl	$.L.str.10, %edi
	movsd	8(%rsp), %xmm0                  # 8-byte Reload
                                        # xmm0 = mem[0],zero
	movb	$2, %al
	callq	printf@PLT
.Ltmp67:
	.loc	1 0 5                           # Benchmarks/basicmath/basicmath_small.c:0:5
	movsd	8(%rsp), %xmm1                  # 8-byte Reload
                                        # xmm1 = mem[0],zero
	.loc	1 79 41 is_stmt 1               # Benchmarks/basicmath/basicmath_small.c:79:41
	addsd	.LCPI0_13(%rip), %xmm1
.Ltmp68:
	#DEBUG_VALUE: main:X <- undef
	.loc	1 79 19                         # Benchmarks/basicmath/basicmath_small.c:79:19
	movsd	.LCPI0_14(%rip), %xmm0          # xmm0 = [6.2831863071795864E+0,0.0E+0]
	ucomisd	%xmm1, %xmm0
.Ltmp69:
	.loc	1 79 3                          # Benchmarks/basicmath/basicmath_small.c:79:3
	jae	main.__part.18
	jmp	main.__part.19
.LBB_END0_18:
	.size	main.__part.18, .LBB_END0_18-main.__part.18
	.cfi_endproc
	.section	.text.main,"ax",@progbits,unique,19
main.__part.19:                         # %for.end113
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
	#DEBUG_VALUE: main:q <- [DW_OP_LLVM_fragment 0 32] 2146238464
	#DEBUG_VALUE: main:q <- [DW_OP_constu 32, DW_OP_shr, DW_OP_LLVM_convert 64 7, DW_OP_LLVM_convert 32 7, DW_OP_stack_value, DW_OP_LLVM_fragment 32 32] 2146238464
	.loc	1 83 3                          # Benchmarks/basicmath/basicmath_small.c:83:3
	xorl	%eax, %eax
	.loc	1 83 3 epilogue_begin is_stmt 0 # Benchmarks/basicmath/basicmath_small.c:83:3
	addq	$72, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.LBB_END0_19:
	.size	main.__part.19, .LBB_END0_19-main.__part.19
	.cfi_endproc
	.section	.text.main,"ax",@progbits
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.file	4 "/projects/lyang28/rmengle/fast-compiler-level-recovery" "Benchmarks/basicmath/snipmath.h"
	.file	5 "/usr/include" "stdio.h"
                                        # -- End function
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0                          # -- Begin function SolveCubic
.LCPI1_0:
	.long	0xc0400000                      # float -3
.LCPI1_1:
	.long	0x41100000                      # float 9
.LCPI1_2:
	.long	0x41d80000                      # float 27
.LCPI1_3:
	.long	0x42580000                      # float 54
.LCPI1_5:
	.long	0x40400000                      # float 3
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI1_4:
	.quad	0x8000000000000000              # x86_fp80 2.47032822920623272088E-324
	.short	0x3bcc
	.zero	6
.LCPI1_10:
	.quad	0x7fffffffffffffff              # double NaN
	.quad	0x7fffffffffffffff              # double NaN
.LCPI1_12:
	.quad	0x8000000000000000              # double -0
	.quad	0x8000000000000000              # double -0
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI1_6:
	.quad	0xc000000000000000              # double -2
.LCPI1_7:
	.quad	0x4008000000000000              # double 3
.LCPI1_8:
	.quad	0x401921fb54442d18              # double 6.2831853071795862
.LCPI1_9:
	.quad	0x402921fb54442d18              # double 12.566370614359172
.LCPI1_11:
	.quad	0x3fd5555555555555              # double 0.33333333333333331
	.section	.text.SolveCubic,"ax",@progbits
	.globl	SolveCubic
	.p2align	4
	.type	SolveCubic,@function
SolveCubic:                             # @SolveCubic
.Lfunc_begin1:
	.loc	2 18 0 is_stmt 1                # Benchmarks/basicmath/cubic.c:18:0
	.cfi_startproc
# %bb.0:                                # %entry
	#DEBUG_VALUE: SolveCubic:a <- $xmm0
	#DEBUG_VALUE: SolveCubic:b <- $xmm1
	#DEBUG_VALUE: SolveCubic:c <- $xmm2
	#DEBUG_VALUE: SolveCubic:d <- $xmm3
	#DEBUG_VALUE: SolveCubic:solutions <- $rdi
	#DEBUG_VALUE: SolveCubic:x <- $rsi
	pushq	%rbx
	.cfi_def_cfa_offset 16
	subq	$208, %rsp
	.cfi_def_cfa_offset 224
	.cfi_offset %rbx, -16
	movq	%rsi, %rbx
.Ltmp70:
	.loc	2 19 28 prologue_end            # Benchmarks/basicmath/cubic.c:19:28
	divsd	%xmm0, %xmm1
.Ltmp71:
	#DEBUG_VALUE: SolveCubic:b <- [DW_OP_LLVM_entry_value 1] $xmm1
	.loc	2 19 27 is_stmt 0               # Benchmarks/basicmath/cubic.c:19:27
	movsd	%xmm1, 200(%rsp)
	fldl	200(%rsp)
.Ltmp72:
	#DEBUG_VALUE: SolveCubic:a1 <- [DW_OP_LLVM_fragment 0 80] undef
	.loc	2 19 38 is_stmt 1               # Benchmarks/basicmath/cubic.c:19:38
	divsd	%xmm0, %xmm2
.Ltmp73:
	#DEBUG_VALUE: SolveCubic:c <- [DW_OP_LLVM_entry_value 1] $xmm2
	.loc	2 19 37 is_stmt 0               # Benchmarks/basicmath/cubic.c:19:37
	movsd	%xmm2, 192(%rsp)
	fldl	192(%rsp)
.Ltmp74:
	#DEBUG_VALUE: SolveCubic:a2 <- [DW_OP_LLVM_fragment 0 80] undef
	.loc	2 19 48 is_stmt 1               # Benchmarks/basicmath/cubic.c:19:48
	divsd	%xmm0, %xmm3
.Ltmp75:
	#DEBUG_VALUE: SolveCubic:d <- [DW_OP_LLVM_entry_value 1] $xmm3
	.loc	2 19 47 is_stmt 0               # Benchmarks/basicmath/cubic.c:19:47
	movsd	%xmm3, 184(%rsp)
.Ltmp76:
	#DEBUG_VALUE: SolveCubic:a3 <- [DW_OP_LLVM_fragment 0 80] undef
	.loc	2 20 33                         # Benchmarks/basicmath/cubic.c:20:33
	fld	%st(0)
	fmuls	.LCPI1_0(%rip)
	.loc	2 19 47 is_stmt 1               # Benchmarks/basicmath/cubic.c:19:47
	fldl	184(%rsp)
	.loc	2 20 33                         # Benchmarks/basicmath/cubic.c:20:33
	fld	%st(3)
	fmul	%st(4), %st
	faddp	%st, %st(2)
	flds	.LCPI1_1(%rip)
	.loc	2 20 42 is_stmt 0               # Benchmarks/basicmath/cubic.c:20:42
	fdivr	%st, %st(2)
.Ltmp77:
	#DEBUG_VALUE: SolveCubic:Q <- [DW_OP_LLVM_fragment 0 80] undef
	.loc	2 21 27 is_stmt 1               # Benchmarks/basicmath/cubic.c:21:27
	fld	%st(4)
	fadd	%st(5), %st
	.loc	2 21 30 is_stmt 0               # Benchmarks/basicmath/cubic.c:21:30
	fmul	%st(5), %st
	.loc	2 21 42                         # Benchmarks/basicmath/cubic.c:21:42
	fxch	%st(1)
	fmul	%st(5), %st
	.loc	2 21 37                         # Benchmarks/basicmath/cubic.c:21:37
	fmulp	%st, %st(4)
	fmul	%st(4), %st
	.loc	2 21 49                         # Benchmarks/basicmath/cubic.c:21:49
	fxch	%st(1)
	fmuls	.LCPI1_2(%rip)
	.loc	2 21 37                         # Benchmarks/basicmath/cubic.c:21:37
	fxch	%st(1)
	fsubp	%st, %st(3)
	.loc	2 21 49                         # Benchmarks/basicmath/cubic.c:21:49
	faddp	%st, %st(2)
	.loc	2 21 59                         # Benchmarks/basicmath/cubic.c:21:59
	fxch	%st(1)
	fdivs	.LCPI1_3(%rip)
.Ltmp78:
	#DEBUG_VALUE: SolveCubic:R <- [DW_OP_LLVM_fragment 0 80] undef
	.loc	2 22 32                         # Benchmarks/basicmath/cubic.c:22:32
	fld	%st(1)
	fmul	%st(2), %st
	fld	%st(2)
	fstpt	32(%rsp)                        # 10-byte Folded Spill
	.loc	2 22 34                         # Benchmarks/basicmath/cubic.c:22:34
	fmulp	%st, %st(2)
	.loc	2 22 29                         # Benchmarks/basicmath/cubic.c:22:29
	fld	%st(0)
	fmul	%st(1), %st
	fsub	%st(2), %st
	fldt	.LCPI1_4(%rip)
.Ltmp79:
	.loc	2 26 17 is_stmt 1               # Benchmarks/basicmath/cubic.c:26:17
	fucompi	%st(1), %st
	.loc	2 0 0 is_stmt 0                 # Benchmarks/basicmath/cubic.c:0
	fxch	%st(3)
	fdivs	.LCPI1_5(%rip)
	fstpt	68(%rsp)                        # 10-byte Folded Spill
	.loc	2 26 17                         # Benchmarks/basicmath/cubic.c:26:17
	jae	SolveCubic.__part.3
	jmp	SolveCubic.__part.1
.LBB_END1_0:
	.cfi_endproc
	.section	.text.SolveCubic,"ax",@progbits,unique,20
SolveCubic.__part.1:                    # %if.else
	.cfi_startproc
	.cfi_def_cfa %rsp, 224
	.cfi_offset %rbx, -16
	#DEBUG_VALUE: SolveCubic:a <- $xmm0
	#DEBUG_VALUE: SolveCubic:b <- [DW_OP_LLVM_entry_value 1] $xmm1
	#DEBUG_VALUE: SolveCubic:c <- [DW_OP_LLVM_entry_value 1] $xmm2
	#DEBUG_VALUE: SolveCubic:d <- [DW_OP_LLVM_entry_value 1] $xmm3
	#DEBUG_VALUE: SolveCubic:solutions <- $rdi
	#DEBUG_VALUE: SolveCubic:x <- $rbx
	.loc	2 0 17                          # Benchmarks/basicmath/cubic.c:0:17
	fstp	%st(1)
	.loc	2 22 25 is_stmt 1               # Benchmarks/basicmath/cubic.c:22:25
	fxch	%st(1)
	fstpl	128(%rsp)
	movsd	128(%rsp), %xmm0                # xmm0 = mem[0],zero
.Ltmp80:
	#DEBUG_VALUE: SolveCubic:a <- [DW_OP_LLVM_entry_value 1] $xmm0
	#DEBUG_VALUE: SolveCubic:R2_Q3 <- $xmm0
	.loc	2 36 24                         # Benchmarks/basicmath/cubic.c:36:24
	movl	$1, (%rdi)
	xorpd	%xmm1, %xmm1
	.loc	2 37 41 is_stmt 0               # Benchmarks/basicmath/cubic.c:37:41
	ucomisd	%xmm1, %xmm0
	fld	%st(0)
	fstpt	8(%rsp)                         # 10-byte Folded Spill
	jb	SolveCubic.__part.5
	jmp	SolveCubic.__part.2
.LBB_END1_1:
	.size	SolveCubic.__part.1, .LBB_END1_1-SolveCubic.__part.1
	.cfi_endproc
	.section	.text.SolveCubic,"ax",@progbits,unique,21
SolveCubic.__part.2:
	.cfi_startproc
	.cfi_def_cfa %rsp, 224
	.cfi_offset %rbx, -16
	#DEBUG_VALUE: SolveCubic:a <- [DW_OP_LLVM_entry_value 1] $xmm0
	#DEBUG_VALUE: SolveCubic:b <- [DW_OP_LLVM_entry_value 1] $xmm1
	#DEBUG_VALUE: SolveCubic:c <- [DW_OP_LLVM_entry_value 1] $xmm2
	#DEBUG_VALUE: SolveCubic:d <- [DW_OP_LLVM_entry_value 1] $xmm3
	#DEBUG_VALUE: SolveCubic:solutions <- $rdi
	#DEBUG_VALUE: SolveCubic:x <- $rbx
	#DEBUG_VALUE: SolveCubic:R2_Q3 <- $xmm0
	.loc	2 37 0                          # Benchmarks/basicmath/cubic.c:37
	sqrtsd	%xmm0, %xmm0
.Ltmp81:
	.loc	2 37 41                         # Benchmarks/basicmath/cubic.c:37:41
	jmp	SolveCubic.__part.6
.LBB_END1_2:
	.size	SolveCubic.__part.2, .LBB_END1_2-SolveCubic.__part.2
	.cfi_endproc
	.section	.text.SolveCubic,"ax",@progbits,unique,22
SolveCubic.__part.3:                    # %if.then
	.cfi_startproc
	.cfi_def_cfa %rsp, 224
	.cfi_offset %rbx, -16
	#DEBUG_VALUE: SolveCubic:a <- $xmm0
	#DEBUG_VALUE: SolveCubic:b <- [DW_OP_LLVM_entry_value 1] $xmm1
	#DEBUG_VALUE: SolveCubic:c <- [DW_OP_LLVM_entry_value 1] $xmm2
	#DEBUG_VALUE: SolveCubic:d <- [DW_OP_LLVM_entry_value 1] $xmm3
	#DEBUG_VALUE: SolveCubic:solutions <- $rdi
	#DEBUG_VALUE: SolveCubic:x <- $rbx
	.loc	2 0 41                          # Benchmarks/basicmath/cubic.c:0:41
	fstp	%st(2)
.Ltmp82:
	.loc	2 28 24 is_stmt 1               # Benchmarks/basicmath/cubic.c:28:24
	movl	$3, (%rdi)
	.loc	2 29 33 is_stmt 0               # Benchmarks/basicmath/cubic.c:29:33
	fstpl	176(%rsp)
	movsd	176(%rsp), %xmm0                # xmm0 = mem[0],zero
.Ltmp83:
	#DEBUG_VALUE: SolveCubic:a <- [DW_OP_LLVM_entry_value 1] $xmm0
	.loc	2 0 33                          # Benchmarks/basicmath/cubic.c:0:33
	xorpd	%xmm1, %xmm1
	.loc	2 29 28                         # Benchmarks/basicmath/cubic.c:29:28
	ucomisd	%xmm1, %xmm0
	jb	SolveCubic.__part.9
	jmp	SolveCubic.__part.4
.LBB_END1_3:
	.size	SolveCubic.__part.3, .LBB_END1_3-SolveCubic.__part.3
	.cfi_endproc
	.section	.text.SolveCubic,"ax",@progbits,unique,23
SolveCubic.__part.4:
	.cfi_startproc
	.cfi_def_cfa %rsp, 224
	.cfi_offset %rbx, -16
	#DEBUG_VALUE: SolveCubic:a <- [DW_OP_LLVM_entry_value 1] $xmm0
	#DEBUG_VALUE: SolveCubic:b <- [DW_OP_LLVM_entry_value 1] $xmm1
	#DEBUG_VALUE: SolveCubic:c <- [DW_OP_LLVM_entry_value 1] $xmm2
	#DEBUG_VALUE: SolveCubic:d <- [DW_OP_LLVM_entry_value 1] $xmm3
	#DEBUG_VALUE: SolveCubic:solutions <- $rdi
	#DEBUG_VALUE: SolveCubic:x <- $rbx
	.loc	2 29 28                         # Benchmarks/basicmath/cubic.c:29:28
	sqrtsd	%xmm0, %xmm0
	jmp	SolveCubic.__part.10
.LBB_END1_4:
	.size	SolveCubic.__part.4, .LBB_END1_4-SolveCubic.__part.4
	.cfi_endproc
	.section	.text.SolveCubic,"ax",@progbits,unique,24
SolveCubic.__part.5:                    # %call.sqrt4
	.cfi_startproc
	.cfi_def_cfa %rsp, 224
	.cfi_offset %rbx, -16
	#DEBUG_VALUE: SolveCubic:a <- [DW_OP_LLVM_entry_value 1] $xmm0
	#DEBUG_VALUE: SolveCubic:b <- [DW_OP_LLVM_entry_value 1] $xmm1
	#DEBUG_VALUE: SolveCubic:c <- [DW_OP_LLVM_entry_value 1] $xmm2
	#DEBUG_VALUE: SolveCubic:d <- [DW_OP_LLVM_entry_value 1] $xmm3
	#DEBUG_VALUE: SolveCubic:solutions <- $rdi
	#DEBUG_VALUE: SolveCubic:x <- $rbx
	#DEBUG_VALUE: SolveCubic:R2_Q3 <- $xmm0
	.loc	2 0 28                          # Benchmarks/basicmath/cubic.c:0:28
	fstp	%st(0)
.Ltmp84:
	.loc	2 37 41 is_stmt 1               # Benchmarks/basicmath/cubic.c:37:41
	callq	sqrt@PLT
.Ltmp85:
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_LLVM_entry_value 1] $rdi
	.loc	2 0 41 is_stmt 0                # Benchmarks/basicmath/cubic.c:0:41
	fldt	8(%rsp)                         # 10-byte Folded Reload
	jmp	SolveCubic.__part.6
.LBB_END1_5:
	.size	SolveCubic.__part.5, .LBB_END1_5-SolveCubic.__part.5
	.cfi_endproc
	.section	.text.SolveCubic,"ax",@progbits,unique,25
SolveCubic.__part.6:                    # %if.else.split
	.cfi_startproc
	.cfi_def_cfa %rsp, 224
	.cfi_offset %rbx, -16
	#DEBUG_VALUE: SolveCubic:a <- [DW_OP_LLVM_entry_value 1] $xmm0
	#DEBUG_VALUE: SolveCubic:b <- [DW_OP_LLVM_entry_value 1] $xmm1
	#DEBUG_VALUE: SolveCubic:c <- [DW_OP_LLVM_entry_value 1] $xmm2
	#DEBUG_VALUE: SolveCubic:d <- [DW_OP_LLVM_entry_value 1] $xmm3
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_LLVM_entry_value 1] $rdi
	#DEBUG_VALUE: SolveCubic:x <- $rbx
	.loc	2 37 41 is_stmt 1               # Benchmarks/basicmath/cubic.c:37:41
	fstpl	120(%rsp)
	.loc	2 37 36 is_stmt 0               # Benchmarks/basicmath/cubic.c:37:36
	movsd	120(%rsp), %xmm2                # xmm2 = mem[0],zero
	andpd	.LCPI1_10(%rip), %xmm2
	.loc	2 37 35                         # Benchmarks/basicmath/cubic.c:37:35
	addsd	%xmm0, %xmm2
	movsd	.LCPI1_11(%rip), %xmm1          # xmm1 = [3.3333333333333331E-1,0.0E+0]
	.loc	2 37 20                         # Benchmarks/basicmath/cubic.c:37:20
	movapd	%xmm2, %xmm0
	callq	pow@PLT
.Ltmp86:
	.loc	2 38 23 is_stmt 1               # Benchmarks/basicmath/cubic.c:38:23
	movsd	%xmm0, 112(%rsp)
	fldl	112(%rsp)
	fldt	32(%rsp)                        # 10-byte Folded Reload
	.loc	2 38 22 is_stmt 0               # Benchmarks/basicmath/cubic.c:38:22
	fdiv	%st(1), %st
	.loc	2 38 18                         # Benchmarks/basicmath/cubic.c:38:18
	faddp	%st, %st(1)
	fstpl	104(%rsp)
	movsd	104(%rsp), %xmm0                # xmm0 = mem[0],zero
	fldz
	fldt	8(%rsp)                         # 10-byte Folded Reload
	.loc	2 39 24 is_stmt 1               # Benchmarks/basicmath/cubic.c:39:24
	fxch	%st(1)
	fucompi	%st(1), %st
	fstp	%st(0)
	.loc	2 39 18 is_stmt 0               # Benchmarks/basicmath/cubic.c:39:18
	ja	SolveCubic.__part.8
	jmp	SolveCubic.__part.7
.LBB_END1_6:
	.size	SolveCubic.__part.6, .LBB_END1_6-SolveCubic.__part.6
	.cfi_endproc
	.section	.text.SolveCubic,"ax",@progbits,unique,26
SolveCubic.__part.7:                    # %if.else.split
	.cfi_startproc
	.cfi_def_cfa %rsp, 224
	.cfi_offset %rbx, -16
	#DEBUG_VALUE: SolveCubic:a <- [DW_OP_LLVM_entry_value 1] $xmm0
	#DEBUG_VALUE: SolveCubic:b <- [DW_OP_LLVM_entry_value 1] $xmm1
	#DEBUG_VALUE: SolveCubic:c <- [DW_OP_LLVM_entry_value 1] $xmm2
	#DEBUG_VALUE: SolveCubic:d <- [DW_OP_LLVM_entry_value 1] $xmm3
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_LLVM_entry_value 1] $rdi
	#DEBUG_VALUE: SolveCubic:x <- $rbx
	.loc	2 0 18                          # Benchmarks/basicmath/cubic.c:0:18
	xorps	.LCPI1_12(%rip), %xmm0
	jmp	SolveCubic.__part.8
.LBB_END1_7:
	.size	SolveCubic.__part.7, .LBB_END1_7-SolveCubic.__part.7
	.cfi_endproc
	.section	.text.SolveCubic,"ax",@progbits,unique,27
SolveCubic.__part.8:                    # %if.else.split
	.cfi_startproc
	.cfi_def_cfa %rsp, 224
	.cfi_offset %rbx, -16
	#DEBUG_VALUE: SolveCubic:a <- [DW_OP_LLVM_entry_value 1] $xmm0
	#DEBUG_VALUE: SolveCubic:b <- [DW_OP_LLVM_entry_value 1] $xmm1
	#DEBUG_VALUE: SolveCubic:c <- [DW_OP_LLVM_entry_value 1] $xmm2
	#DEBUG_VALUE: SolveCubic:d <- [DW_OP_LLVM_entry_value 1] $xmm3
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_LLVM_entry_value 1] $rdi
	#DEBUG_VALUE: SolveCubic:x <- $rbx
	fldt	68(%rsp)                        # 10-byte Folded Reload
	jmp	SolveCubic.__part.17
.LBB_END1_8:
	.size	SolveCubic.__part.8, .LBB_END1_8-SolveCubic.__part.8
	.cfi_endproc
	.section	.text.SolveCubic,"ax",@progbits,unique,28
SolveCubic.__part.9:                    # %call.sqrt
	.cfi_startproc
	.cfi_def_cfa %rsp, 224
	.cfi_offset %rbx, -16
	#DEBUG_VALUE: SolveCubic:a <- [DW_OP_LLVM_entry_value 1] $xmm0
	#DEBUG_VALUE: SolveCubic:b <- [DW_OP_LLVM_entry_value 1] $xmm1
	#DEBUG_VALUE: SolveCubic:c <- [DW_OP_LLVM_entry_value 1] $xmm2
	#DEBUG_VALUE: SolveCubic:d <- [DW_OP_LLVM_entry_value 1] $xmm3
	#DEBUG_VALUE: SolveCubic:solutions <- $rdi
	#DEBUG_VALUE: SolveCubic:x <- $rbx
	fstpt	8(%rsp)                         # 10-byte Folded Spill
.Ltmp87:
	.loc	2 29 28 is_stmt 1               # Benchmarks/basicmath/cubic.c:29:28
	callq	sqrt@PLT
.Ltmp88:
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_LLVM_entry_value 1] $rdi
	.loc	2 0 28 is_stmt 0                # Benchmarks/basicmath/cubic.c:0:28
	fldt	8(%rsp)                         # 10-byte Folded Reload
	jmp	SolveCubic.__part.10
.LBB_END1_9:
	.size	SolveCubic.__part.9, .LBB_END1_9-SolveCubic.__part.9
	.cfi_endproc
	.section	.text.SolveCubic,"ax",@progbits,unique,29
SolveCubic.__part.10:                   # %if.then.split
	.cfi_startproc
	.cfi_def_cfa %rsp, 224
	.cfi_offset %rbx, -16
	#DEBUG_VALUE: SolveCubic:a <- [DW_OP_LLVM_entry_value 1] $xmm0
	#DEBUG_VALUE: SolveCubic:b <- [DW_OP_LLVM_entry_value 1] $xmm1
	#DEBUG_VALUE: SolveCubic:c <- [DW_OP_LLVM_entry_value 1] $xmm2
	#DEBUG_VALUE: SolveCubic:d <- [DW_OP_LLVM_entry_value 1] $xmm3
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_LLVM_entry_value 1] $rdi
	#DEBUG_VALUE: SolveCubic:x <- $rbx
	.loc	2 29 28 is_stmt 1               # Benchmarks/basicmath/cubic.c:29:28
	movsd	%xmm0, 168(%rsp)
	.loc	2 29 27 is_stmt 0               # Benchmarks/basicmath/cubic.c:29:27
	fdivl	168(%rsp)
	.loc	2 29 26                         # Benchmarks/basicmath/cubic.c:29:26
	fstpl	152(%rsp)
	movsd	152(%rsp), %xmm0                # xmm0 = mem[0],zero
	.loc	2 29 21                         # Benchmarks/basicmath/cubic.c:29:21
	callq	acos@PLT
.Ltmp89:
	.loc	2 0 21                          # Benchmarks/basicmath/cubic.c:0:21
	movsd	%xmm0, 56(%rsp)                 # 8-byte Spill
.Ltmp90:
	#DEBUG_VALUE: SolveCubic:theta <- [DW_OP_plus_uconst 56, DW_OP_deref] $rsp
	fldt	32(%rsp)                        # 10-byte Folded Reload
	.loc	2 30 30                         # Benchmarks/basicmath/cubic.c:30:30
	fstpl	160(%rsp)
	movsd	160(%rsp), %xmm1                # xmm1 = mem[0],zero
	.loc	2 30 25                         # Benchmarks/basicmath/cubic.c:30:25
	xorps	%xmm0, %xmm0
	sqrtsd	%xmm1, %xmm0
	movsd	%xmm1, 24(%rsp)                 # 8-byte Spill
	.loc	2 30 24                         # Benchmarks/basicmath/cubic.c:30:24
	xorpd	%xmm2, %xmm2
	ucomisd	%xmm2, %xmm1
	movsd	%xmm0, 8(%rsp)                  # 8-byte Spill
	jae	SolveCubic.__part.12
	jmp	SolveCubic.__part.11
.LBB_END1_10:
	.size	SolveCubic.__part.10, .LBB_END1_10-SolveCubic.__part.10
	.cfi_endproc
	.section	.text.SolveCubic,"ax",@progbits,unique,30
SolveCubic.__part.11:                   # %call.sqrt1
	.cfi_startproc
	.cfi_def_cfa %rsp, 224
	.cfi_offset %rbx, -16
	#DEBUG_VALUE: SolveCubic:a <- [DW_OP_LLVM_entry_value 1] $xmm0
	#DEBUG_VALUE: SolveCubic:b <- [DW_OP_LLVM_entry_value 1] $xmm1
	#DEBUG_VALUE: SolveCubic:c <- [DW_OP_LLVM_entry_value 1] $xmm2
	#DEBUG_VALUE: SolveCubic:d <- [DW_OP_LLVM_entry_value 1] $xmm3
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_LLVM_entry_value 1] $rdi
	#DEBUG_VALUE: SolveCubic:x <- $rbx
	#DEBUG_VALUE: SolveCubic:theta <- [DW_OP_plus_uconst 56, DW_OP_deref] $rsp
	.loc	2 0 24                          # Benchmarks/basicmath/cubic.c:0:24
	movsd	24(%rsp), %xmm0                 # 8-byte Reload
                                        # xmm0 = mem[0],zero
	.loc	2 30 24 is_stmt 1               # Benchmarks/basicmath/cubic.c:30:24
	callq	sqrt@PLT
.Ltmp91:
	.loc	2 0 24 is_stmt 0                # Benchmarks/basicmath/cubic.c:0:24
	jmp	SolveCubic.__part.12
.LBB_END1_11:
	.size	SolveCubic.__part.11, .LBB_END1_11-SolveCubic.__part.11
	.cfi_endproc
	.section	.text.SolveCubic,"ax",@progbits,unique,31
SolveCubic.__part.12:                   # %if.then.split.split
	.cfi_startproc
	.cfi_def_cfa %rsp, 224
	.cfi_offset %rbx, -16
	#DEBUG_VALUE: SolveCubic:a <- [DW_OP_LLVM_entry_value 1] $xmm0
	#DEBUG_VALUE: SolveCubic:b <- [DW_OP_LLVM_entry_value 1] $xmm1
	#DEBUG_VALUE: SolveCubic:c <- [DW_OP_LLVM_entry_value 1] $xmm2
	#DEBUG_VALUE: SolveCubic:d <- [DW_OP_LLVM_entry_value 1] $xmm3
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_LLVM_entry_value 1] $rdi
	#DEBUG_VALUE: SolveCubic:x <- $rbx
	#DEBUG_VALUE: SolveCubic:theta <- [DW_OP_plus_uconst 56, DW_OP_deref] $rsp
	movapd	%xmm0, 32(%rsp)                 # 16-byte Spill
	movsd	56(%rsp), %xmm0                 # 8-byte Reload
                                        # xmm0 = mem[0],zero
	.loc	2 30 42 is_stmt 1               # Benchmarks/basicmath/cubic.c:30:42
	divsd	.LCPI1_7(%rip), %xmm0
	.loc	2 30 33 is_stmt 0               # Benchmarks/basicmath/cubic.c:30:33
	callq	cos@PLT
.Ltmp92:
	.loc	2 0 33                          # Benchmarks/basicmath/cubic.c:0:33
	movsd	%xmm0, 88(%rsp)                 # 8-byte Spill
	xorpd	%xmm1, %xmm1
	movsd	24(%rsp), %xmm0                 # 8-byte Reload
                                        # xmm0 = mem[0],zero
	.loc	2 31 24                         # Benchmarks/basicmath/cubic.c:31:24
	ucomisd	%xmm1, %xmm0
	movsd	8(%rsp), %xmm1                  # 8-byte Reload
                                        # xmm1 = mem[0],zero
	jae	SolveCubic.__part.14
	jmp	SolveCubic.__part.13
.LBB_END1_12:
	.size	SolveCubic.__part.12, .LBB_END1_12-SolveCubic.__part.12
	.cfi_endproc
	.section	.text.SolveCubic,"ax",@progbits,unique,32
SolveCubic.__part.13:                   # %call.sqrt2
	.cfi_startproc
	.cfi_def_cfa %rsp, 224
	.cfi_offset %rbx, -16
	#DEBUG_VALUE: SolveCubic:a <- [DW_OP_LLVM_entry_value 1] $xmm0
	#DEBUG_VALUE: SolveCubic:b <- [DW_OP_LLVM_entry_value 1] $xmm1
	#DEBUG_VALUE: SolveCubic:c <- [DW_OP_LLVM_entry_value 1] $xmm2
	#DEBUG_VALUE: SolveCubic:d <- [DW_OP_LLVM_entry_value 1] $xmm3
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_LLVM_entry_value 1] $rdi
	#DEBUG_VALUE: SolveCubic:x <- $rbx
	#DEBUG_VALUE: SolveCubic:theta <- [DW_OP_plus_uconst 56, DW_OP_deref] $rsp
	.loc	2 0 24                          # Benchmarks/basicmath/cubic.c:0:24
	movsd	24(%rsp), %xmm0                 # 8-byte Reload
                                        # xmm0 = mem[0],zero
	.loc	2 31 24 is_stmt 1               # Benchmarks/basicmath/cubic.c:31:24
	callq	sqrt@PLT
.Ltmp93:
	movapd	%xmm0, %xmm1
	jmp	SolveCubic.__part.14
.LBB_END1_13:
	.size	SolveCubic.__part.13, .LBB_END1_13-SolveCubic.__part.13
	.cfi_endproc
	.section	.text.SolveCubic,"ax",@progbits,unique,33
SolveCubic.__part.14:                   # %if.then.split.split.split
	.cfi_startproc
	.cfi_def_cfa %rsp, 224
	.cfi_offset %rbx, -16
	#DEBUG_VALUE: SolveCubic:a <- [DW_OP_LLVM_entry_value 1] $xmm0
	#DEBUG_VALUE: SolveCubic:b <- [DW_OP_LLVM_entry_value 1] $xmm1
	#DEBUG_VALUE: SolveCubic:c <- [DW_OP_LLVM_entry_value 1] $xmm2
	#DEBUG_VALUE: SolveCubic:d <- [DW_OP_LLVM_entry_value 1] $xmm3
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_LLVM_entry_value 1] $rdi
	#DEBUG_VALUE: SolveCubic:x <- $rbx
	#DEBUG_VALUE: SolveCubic:theta <- [DW_OP_plus_uconst 56, DW_OP_deref] $rsp
	.loc	2 0 24 is_stmt 0                # Benchmarks/basicmath/cubic.c:0:24
	movapd	32(%rsp), %xmm0                 # 16-byte Reload
	mulsd	.LCPI1_6(%rip), %xmm0
	movapd	%xmm0, 32(%rsp)                 # 16-byte Spill
	.loc	2 31 24 is_stmt 1               # Benchmarks/basicmath/cubic.c:31:24
	mulsd	.LCPI1_6(%rip), %xmm1
	movsd	%xmm1, 80(%rsp)                 # 8-byte Spill
	movsd	.LCPI1_8(%rip), %xmm0           # xmm0 = [6.2831853071795862E+0,0.0E+0]
	.loc	2 31 43 is_stmt 0               # Benchmarks/basicmath/cubic.c:31:43
	addsd	56(%rsp), %xmm0                 # 8-byte Folded Reload
	.loc	2 31 51                         # Benchmarks/basicmath/cubic.c:31:51
	divsd	.LCPI1_7(%rip), %xmm0
	.loc	2 31 33                         # Benchmarks/basicmath/cubic.c:31:33
	callq	cos@PLT
.Ltmp94:
	.loc	2 31 32 is_stmt 1               # Benchmarks/basicmath/cubic.c:31:32
	mulsd	80(%rsp), %xmm0                 # 8-byte Folded Reload
	.loc	2 31 20 is_stmt 0               # Benchmarks/basicmath/cubic.c:31:20
	movsd	%xmm0, 144(%rsp)
	fldt	68(%rsp)                        # 10-byte Folded Reload
	.loc	2 31 57                         # Benchmarks/basicmath/cubic.c:31:57
	fsubrl	144(%rsp)
	.loc	2 31 18                         # Benchmarks/basicmath/cubic.c:31:18
	fstpl	8(%rbx)
	movsd	24(%rsp), %xmm0                 # 8-byte Reload
                                        # xmm0 = mem[0],zero
	.loc	2 32 24                         # Benchmarks/basicmath/cubic.c:32:24
	xorpd	%xmm1, %xmm1
	ucomisd	%xmm1, %xmm0
	jae	SolveCubic.__part.16
	jmp	SolveCubic.__part.15
.LBB_END1_14:
	.size	SolveCubic.__part.14, .LBB_END1_14-SolveCubic.__part.14
	.cfi_endproc
	.section	.text.SolveCubic,"ax",@progbits,unique,34
SolveCubic.__part.15:                   # %call.sqrt3
	.cfi_startproc
	.cfi_def_cfa %rsp, 224
	.cfi_offset %rbx, -16
	#DEBUG_VALUE: SolveCubic:a <- [DW_OP_LLVM_entry_value 1] $xmm0
	#DEBUG_VALUE: SolveCubic:b <- [DW_OP_LLVM_entry_value 1] $xmm1
	#DEBUG_VALUE: SolveCubic:c <- [DW_OP_LLVM_entry_value 1] $xmm2
	#DEBUG_VALUE: SolveCubic:d <- [DW_OP_LLVM_entry_value 1] $xmm3
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_LLVM_entry_value 1] $rdi
	#DEBUG_VALUE: SolveCubic:x <- $rbx
	#DEBUG_VALUE: SolveCubic:theta <- [DW_OP_plus_uconst 56, DW_OP_deref] $rsp
	.loc	2 0 24                          # Benchmarks/basicmath/cubic.c:0:24
	movsd	24(%rsp), %xmm0                 # 8-byte Reload
                                        # xmm0 = mem[0],zero
	.loc	2 32 24 is_stmt 1               # Benchmarks/basicmath/cubic.c:32:24
	callq	sqrt@PLT
.Ltmp95:
	.loc	2 0 24 is_stmt 0                # Benchmarks/basicmath/cubic.c:0:24
	movsd	%xmm0, 8(%rsp)                  # 8-byte Spill
	jmp	SolveCubic.__part.16
.LBB_END1_15:
	.size	SolveCubic.__part.15, .LBB_END1_15-SolveCubic.__part.15
	.cfi_endproc
	.section	.text.SolveCubic,"ax",@progbits,unique,35
SolveCubic.__part.16:                   # %if.then.split.split.split.split
	.cfi_startproc
	.cfi_def_cfa %rsp, 224
	.cfi_offset %rbx, -16
	#DEBUG_VALUE: SolveCubic:a <- [DW_OP_LLVM_entry_value 1] $xmm0
	#DEBUG_VALUE: SolveCubic:b <- [DW_OP_LLVM_entry_value 1] $xmm1
	#DEBUG_VALUE: SolveCubic:c <- [DW_OP_LLVM_entry_value 1] $xmm2
	#DEBUG_VALUE: SolveCubic:d <- [DW_OP_LLVM_entry_value 1] $xmm3
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_LLVM_entry_value 1] $rdi
	#DEBUG_VALUE: SolveCubic:x <- $rbx
	#DEBUG_VALUE: SolveCubic:theta <- [DW_OP_plus_uconst 56, DW_OP_deref] $rsp
	movapd	32(%rsp), %xmm0                 # 16-byte Reload
	mulsd	88(%rsp), %xmm0                 # 8-byte Folded Reload
	movapd	%xmm0, 32(%rsp)                 # 16-byte Spill
	movsd	8(%rsp), %xmm0                  # 8-byte Reload
                                        # xmm0 = mem[0],zero
	.loc	2 32 24 is_stmt 1               # Benchmarks/basicmath/cubic.c:32:24
	mulsd	.LCPI1_6(%rip), %xmm0
	movsd	%xmm0, 8(%rsp)                  # 8-byte Spill
	movsd	56(%rsp), %xmm0                 # 8-byte Reload
                                        # xmm0 = mem[0],zero
	.loc	2 32 43 is_stmt 0               # Benchmarks/basicmath/cubic.c:32:43
	addsd	.LCPI1_9(%rip), %xmm0
	.loc	2 32 51                         # Benchmarks/basicmath/cubic.c:32:51
	divsd	.LCPI1_7(%rip), %xmm0
	.loc	2 32 33                         # Benchmarks/basicmath/cubic.c:32:33
	callq	cos@PLT
.Ltmp96:
	.loc	2 32 32 is_stmt 1               # Benchmarks/basicmath/cubic.c:32:32
	mulsd	8(%rsp), %xmm0                  # 8-byte Folded Reload
	.loc	2 32 20 is_stmt 0               # Benchmarks/basicmath/cubic.c:32:20
	movsd	%xmm0, 136(%rsp)
	movaps	32(%rsp), %xmm0                 # 16-byte Reload
	fldt	68(%rsp)                        # 10-byte Folded Reload
	.loc	2 32 57                         # Benchmarks/basicmath/cubic.c:32:57
	fld	%st(0)
	fsubrl	136(%rsp)
	.loc	2 32 18                         # Benchmarks/basicmath/cubic.c:32:18
	fstpl	16(%rbx)
	jmp	SolveCubic.__part.17
.LBB_END1_16:
	.size	SolveCubic.__part.16, .LBB_END1_16-SolveCubic.__part.16
	.cfi_endproc
	.section	.text.SolveCubic,"ax",@progbits,unique,36
SolveCubic.__part.17:                   # %if.end
	.cfi_startproc
	.cfi_def_cfa %rsp, 224
	.cfi_offset %rbx, -16
	#DEBUG_VALUE: SolveCubic:a <- [DW_OP_LLVM_entry_value 1] $xmm0
	#DEBUG_VALUE: SolveCubic:b <- [DW_OP_LLVM_entry_value 1] $xmm1
	#DEBUG_VALUE: SolveCubic:c <- [DW_OP_LLVM_entry_value 1] $xmm2
	#DEBUG_VALUE: SolveCubic:d <- [DW_OP_LLVM_entry_value 1] $xmm3
	#DEBUG_VALUE: SolveCubic:solutions <- [DW_OP_LLVM_entry_value 1] $rdi
	#DEBUG_VALUE: SolveCubic:x <- $rbx
	.loc	2 0 0                           # Benchmarks/basicmath/cubic.c:0
	movsd	%xmm0, 96(%rsp)
	fsubrl	96(%rsp)
	fstpl	(%rbx)
.Ltmp97:
	.loc	2 42 1 epilogue_begin is_stmt 1 # Benchmarks/basicmath/cubic.c:42:1
	addq	$208, %rsp
	.cfi_def_cfa_offset 16
	popq	%rbx
.Ltmp98:
	#DEBUG_VALUE: SolveCubic:x <- [DW_OP_LLVM_entry_value 1] $rsi
	.cfi_def_cfa_offset 8
	retq
.LBB_END1_17:
	.size	SolveCubic.__part.17, .LBB_END1_17-SolveCubic.__part.17
	.cfi_endproc
	.section	.text.SolveCubic,"ax",@progbits
.Lfunc_end1:
	.size	SolveCubic, .Lfunc_end1-SolveCubic
	.file	6 "/usr/include/bits" "mathcalls.h"
                                        # -- End function
	.section	.text.usqrt,"ax",@progbits
	.globl	usqrt                           # -- Begin function usqrt
	.p2align	4
	.type	usqrt,@function
usqrt:                                  # @usqrt
.Lfunc_begin2:
	.loc	3 46 0                          # Benchmarks/basicmath/isqrt.c:46:0
	.cfi_startproc
# %bb.0:                                # %entry
	#DEBUG_VALUE: usqrt:x <- $rdi
	#DEBUG_VALUE: usqrt:q <- $rsi
	movl	$32, %eax
	.loc	3 46 0 prologue_end             # Benchmarks/basicmath/isqrt.c:46:0
	xorl	%ecx, %ecx
.Ltmp99:
	#DEBUG_VALUE: usqrt:a <- 0
	#DEBUG_VALUE: usqrt:r <- 0
	#DEBUG_VALUE: usqrt:e <- 0
	#DEBUG_VALUE: usqrt:i <- 0
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	jmp	usqrt.__part.1
.LBB_END2_0:
	.cfi_endproc
	.section	.text.usqrt,"ax",@progbits,unique,37
	.loc	3 0 0 is_stmt 0                 # :0:0
.Ltmp100:
	.p2align	4
usqrt.__part.1:                         # %for.body
                                        # =>This Inner Loop Header: Depth=1
	.cfi_startproc
	.cfi_def_cfa %rsp, 8
	#DEBUG_VALUE: usqrt:x <- $rdi
	#DEBUG_VALUE: usqrt:q <- $rsi
	#DEBUG_VALUE: usqrt:i <- [DW_OP_consts 32, DW_OP_minus, DW_OP_consts 18446744073709551615, DW_OP_div, DW_OP_stack_value] $eax
	#DEBUG_VALUE: usqrt:r <- $r8
	#DEBUG_VALUE: usqrt:a <- $rdx
	#DEBUG_VALUE: usqrt:x <- $rdi
	.loc	3 55 28 is_stmt 1               # Benchmarks/basicmath/isqrt.c:55:28
	movl	%edi, %r9d
	shrl	$30, %r9d
	.loc	3 55 26 is_stmt 0               # Benchmarks/basicmath/isqrt.c:55:26
	leaq	(%r9,%r8,4), %r9
.Ltmp101:
	#DEBUG_VALUE: usqrt:r <- $r9
	.loc	3 55 43 is_stmt 1               # Benchmarks/basicmath/isqrt.c:55:43
	shlq	$2, %rdi
.Ltmp102:
	#DEBUG_VALUE: usqrt:x <- $rdi
	#DEBUG_VALUE: usqrt:a <- undef
	.loc	3 57 20 is_stmt 0               # Benchmarks/basicmath/isqrt.c:57:20
	leaq	(,%rdx,4), %r8
.Ltmp103:
	#DEBUG_VALUE: usqrt:e <- [DW_OP_constu 1, DW_OP_or, DW_OP_stack_value] $r8
	.loc	3 58 19 is_stmt 1               # Benchmarks/basicmath/isqrt.c:58:19
	xorl	%r10d, %r10d
	cmpq	%r8, %r9
	seta	%r10b
	notq	%r8
.Ltmp104:
	cmovbeq	%rcx, %r8
	leaq	(%r10,%rdx,2), %rdx
	addq	%r9, %r8
.Ltmp105:
	#DEBUG_VALUE: usqrt:r <- $r8
	#DEBUG_VALUE: usqrt:a <- $rdx
	#DEBUG_VALUE: usqrt:i <- [DW_OP_consts 32, DW_OP_minus, DW_OP_consts 18446744073709551615, DW_OP_div, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $eax
	.loc	3 53 21                         # Benchmarks/basicmath/isqrt.c:53:21
	decl	%eax
.Ltmp106:
	.loc	3 53 7                          # Benchmarks/basicmath/isqrt.c:53:7
	jne	usqrt.__part.1
	jmp	usqrt.__part.2
.LBB_END2_1:
	.size	usqrt.__part.1, .LBB_END2_1-usqrt.__part.1
	.cfi_endproc
	.section	.text.usqrt,"ax",@progbits,unique,38
usqrt.__part.2:                         # %for.end
	.cfi_startproc
	.cfi_def_cfa %rsp, 8
	#DEBUG_VALUE: usqrt:x <- $rdi
	#DEBUG_VALUE: usqrt:q <- $rsi
	#DEBUG_VALUE: usqrt:a <- $rdx
	#DEBUG_VALUE: usqrt:r <- $r8
	.loc	3 64 7                          # Benchmarks/basicmath/isqrt.c:64:7
	movq	%rdx, (%rsi)
	.loc	3 65 1                          # Benchmarks/basicmath/isqrt.c:65:1
	retq
.LBB_END2_2:
	.size	usqrt.__part.2, .LBB_END2_2-usqrt.__part.2
	.cfi_endproc
	.section	.text.usqrt,"ax",@progbits
.Lfunc_end2:
	.size	usqrt, .Lfunc_end2-usqrt
                                        # -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0                          # -- Begin function rad2deg
.LCPI3_0:
	.quad	0x4066800000000000              # double 180
.LCPI3_1:
	.quad	0x400921fb54442d18              # double 3.1415926535897931
	.section	.text.rad2deg,"ax",@progbits
	.globl	rad2deg
	.p2align	4
	.type	rad2deg,@function
rad2deg:                                # @rad2deg
.Lfunc_begin3:
	.cfi_startproc
# %bb.0:                                # %entry
	#DEBUG_VALUE: rad2deg:rad <- $xmm0
	.file	7 "/projects/lyang28/rmengle/fast-compiler-level-recovery" "Benchmarks/basicmath/rad2deg.c"
	.loc	7 15 21 prologue_end            # Benchmarks/basicmath/rad2deg.c:15:21
	mulsd	.LCPI3_0(%rip), %xmm0
.Ltmp107:
	#DEBUG_VALUE: rad2deg:rad <- [DW_OP_LLVM_entry_value 1] $xmm0
	.loc	7 15 27 is_stmt 0               # Benchmarks/basicmath/rad2deg.c:15:27
	divsd	.LCPI3_1(%rip), %xmm0
	.loc	7 15 7                          # Benchmarks/basicmath/rad2deg.c:15:7
	retq
.LBB_END3_0:
	.cfi_endproc
.Lfunc_end3:
	.size	rad2deg, .Lfunc_end3-rad2deg
                                        # -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0                          # -- Begin function deg2rad
.LCPI4_0:
	.quad	0x400921fb54442d18              # double 3.1415926535897931
.LCPI4_1:
	.quad	0x4066800000000000              # double 180
	.section	.text.deg2rad,"ax",@progbits
	.globl	deg2rad
	.p2align	4
	.type	deg2rad,@function
deg2rad:                                # @deg2rad
.Lfunc_begin4:
	.cfi_startproc
# %bb.0:                                # %entry
	#DEBUG_VALUE: deg2rad:deg <- $xmm0
	.loc	7 20 18 prologue_end is_stmt 1  # Benchmarks/basicmath/rad2deg.c:20:18
	mulsd	.LCPI4_0(%rip), %xmm0
.Ltmp108:
	#DEBUG_VALUE: deg2rad:deg <- [DW_OP_LLVM_entry_value 1] $xmm0
	.loc	7 20 24 is_stmt 0               # Benchmarks/basicmath/rad2deg.c:20:24
	divsd	.LCPI4_1(%rip), %xmm0
	.loc	7 20 7                          # Benchmarks/basicmath/rad2deg.c:20:7
	retq
.LBB_END4_0:
	.cfi_endproc
.Lfunc_end4:
	.size	deg2rad, .Lfunc_end4-deg2rad
                                        # -- End function
	.type	.L.str.1,@object                # @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"Solutions:"
	.size	.L.str.1, 11

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	" %f"
	.size	.L.str.2, 4

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"sqrt(%3d) = %2d\n"
	.size	.L.str.5, 17

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"\nsqrt(%lX) = %X\n"
	.size	.L.str.6, 17

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"%3.0f degrees = %.12f radians\n"
	.size	.L.str.8, 31

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"%.12f radians = %3.0f degrees\n"
	.size	.L.str.10, 31

	.type	.Lstr,@object                   # @str
.Lstr:
	.asciz	"********* CUBIC FUNCTIONS ***********"
	.size	.Lstr, 38

	.type	.Lstr.11,@object                # @str.11
.Lstr.11:
	.asciz	"********* INTEGER SQR ROOTS ***********"
	.size	.Lstr.11, 40

	.type	.Lstr.12,@object                # @str.12
.Lstr.12:
	.asciz	"********* ANGLE CONVERSION ***********"
	.size	.Lstr.12, 39

	.section	.debug_loc,"",@progbits
.Ldebug_loc0:
	.quad	-1
	.quad	.Lfunc_begin0                   #   base address
	.quad	.Ltmp0-.Lfunc_begin0
	.quad	.Ltmp2-.Lfunc_begin0
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.quad	.Ltmp2-.Lfunc_begin0
	.quad	.Ltmp4-.Lfunc_begin0
	.short	23                              # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	16                              # DW_OP_constu
	.byte	128                             # 4618441417868443648
	.byte	128                             # 
	.byte	128                             # 
	.byte	128                             # 
	.byte	128                             # 
	.byte	128                             # 
	.byte	128                             # 
	.byte	140                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	16                              # 16
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.quad	.Ltmp4-.Lfunc_begin0
	.quad	.Ltmp11-.Lfunc_begin0
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.quad	.Ltmp11-.Lfunc_begin0
	.quad	.Ltmp15-.Lfunc_begin0
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	128                             # 4612811918334230528
	.byte	128                             # 
	.byte	128                             # 
	.byte	128                             # 
	.byte	128                             # 
	.byte	128                             # 
	.byte	128                             # 
	.byte	130                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	.Ltmp15-.Lfunc_begin0
	.quad	.Ltmp19-.Lfunc_begin0
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	201                             # 4610045978109600713
	.byte	199                             # 
	.byte	195                             # 
	.byte	219                             # 
	.byte	197                             # 
	.byte	140                             # 
	.byte	139                             # 
	.byte	253                             # 
	.byte	63                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	.Ltmp19-.Lfunc_begin0
	.quad	.LBB_END0_0-.Lfunc_begin0
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	166                             # 4623964567388385958
	.byte	229                             # 
	.byte	181                             # 
	.byte	169                             # 
	.byte	231                             # 
	.byte	232                             # 
	.byte	231                             # 
	.byte	149                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	-1
	.quad	main.__part.1                   #   base address
	.quad	main.__part.1-main.__part.1
	.quad	.LBB_END0_1-main.__part.1
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	166                             # 4623964567388385958
	.byte	229                             # 
	.byte	181                             # 
	.byte	169                             # 
	.byte	231                             # 
	.byte	232                             # 
	.byte	231                             # 
	.byte	149                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	-1
	.quad	main.__part.2                   #   base address
	.quad	main.__part.2-main.__part.2
	.quad	.LBB_END0_2-main.__part.2
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	166                             # 4623964567388385958
	.byte	229                             # 
	.byte	181                             # 
	.byte	169                             # 
	.byte	231                             # 
	.byte	232                             # 
	.byte	231                             # 
	.byte	149                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	-1
	.quad	main.__part.3                   #   base address
	.quad	main.__part.3-main.__part.3
	.quad	.LBB_END0_3-main.__part.3
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	166                             # 4623964567388385958
	.byte	229                             # 
	.byte	181                             # 
	.byte	169                             # 
	.byte	231                             # 
	.byte	232                             # 
	.byte	231                             # 
	.byte	149                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	-1
	.quad	main.__part.4                   #   base address
	.quad	main.__part.4-main.__part.4
	.quad	.LBB_END0_4-main.__part.4
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	166                             # 4623964567388385958
	.byte	229                             # 
	.byte	181                             # 
	.byte	169                             # 
	.byte	231                             # 
	.byte	232                             # 
	.byte	231                             # 
	.byte	149                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	-1
	.quad	main.__part.5                   #   base address
	.quad	main.__part.5-main.__part.5
	.quad	.LBB_END0_5-main.__part.5
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	166                             # 4623964567388385958
	.byte	229                             # 
	.byte	181                             # 
	.byte	169                             # 
	.byte	231                             # 
	.byte	232                             # 
	.byte	231                             # 
	.byte	149                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	-1
	.quad	main.__part.6                   #   base address
	.quad	main.__part.6-main.__part.6
	.quad	.LBB_END0_6-main.__part.6
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	166                             # 4623964567388385958
	.byte	229                             # 
	.byte	181                             # 
	.byte	169                             # 
	.byte	231                             # 
	.byte	232                             # 
	.byte	231                             # 
	.byte	149                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	-1
	.quad	main.__part.7                   #   base address
	.quad	main.__part.7-main.__part.7
	.quad	.LBB_END0_7-main.__part.7
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	166                             # 4623964567388385958
	.byte	229                             # 
	.byte	181                             # 
	.byte	169                             # 
	.byte	231                             # 
	.byte	232                             # 
	.byte	231                             # 
	.byte	149                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	-1
	.quad	main.__part.8                   #   base address
	.quad	main.__part.8-main.__part.8
	.quad	.LBB_END0_8-main.__part.8
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	166                             # 4623964567388385958
	.byte	229                             # 
	.byte	181                             # 
	.byte	169                             # 
	.byte	231                             # 
	.byte	232                             # 
	.byte	231                             # 
	.byte	149                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	-1
	.quad	main.__part.9                   #   base address
	.quad	main.__part.9-main.__part.9
	.quad	.LBB_END0_9-main.__part.9
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	166                             # 4623964567388385958
	.byte	229                             # 
	.byte	181                             # 
	.byte	169                             # 
	.byte	231                             # 
	.byte	232                             # 
	.byte	231                             # 
	.byte	149                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	-1
	.quad	main.__part.10                  #   base address
	.quad	main.__part.10-main.__part.10
	.quad	.LBB_END0_10-main.__part.10
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	166                             # 4623964567388385958
	.byte	229                             # 
	.byte	181                             # 
	.byte	169                             # 
	.byte	231                             # 
	.byte	232                             # 
	.byte	231                             # 
	.byte	149                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	-1
	.quad	main.__part.11                  #   base address
	.quad	main.__part.11-main.__part.11
	.quad	.LBB_END0_11-main.__part.11
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	166                             # 4623964567388385958
	.byte	229                             # 
	.byte	181                             # 
	.byte	169                             # 
	.byte	231                             # 
	.byte	232                             # 
	.byte	231                             # 
	.byte	149                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	-1
	.quad	main.__part.12                  #   base address
	.quad	main.__part.12-main.__part.12
	.quad	.LBB_END0_12-main.__part.12
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	166                             # 4623964567388385958
	.byte	229                             # 
	.byte	181                             # 
	.byte	169                             # 
	.byte	231                             # 
	.byte	232                             # 
	.byte	231                             # 
	.byte	149                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	-1
	.quad	main.__part.13                  #   base address
	.quad	main.__part.13-main.__part.13
	.quad	.LBB_END0_13-main.__part.13
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	166                             # 4623964567388385958
	.byte	229                             # 
	.byte	181                             # 
	.byte	169                             # 
	.byte	231                             # 
	.byte	232                             # 
	.byte	231                             # 
	.byte	149                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	-1
	.quad	main.__part.14                  #   base address
	.quad	main.__part.14-main.__part.14
	.quad	.LBB_END0_14-main.__part.14
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	166                             # 4623964567388385958
	.byte	229                             # 
	.byte	181                             # 
	.byte	169                             # 
	.byte	231                             # 
	.byte	232                             # 
	.byte	231                             # 
	.byte	149                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	-1
	.quad	main.__part.15                  #   base address
	.quad	main.__part.15-main.__part.15
	.quad	.LBB_END0_15-main.__part.15
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	166                             # 4623964567388385958
	.byte	229                             # 
	.byte	181                             # 
	.byte	169                             # 
	.byte	231                             # 
	.byte	232                             # 
	.byte	231                             # 
	.byte	149                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	-1
	.quad	main.__part.16                  #   base address
	.quad	main.__part.16-main.__part.16
	.quad	.LBB_END0_16-main.__part.16
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	166                             # 4623964567388385958
	.byte	229                             # 
	.byte	181                             # 
	.byte	169                             # 
	.byte	231                             # 
	.byte	232                             # 
	.byte	231                             # 
	.byte	149                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	-1
	.quad	main.__part.17                  #   base address
	.quad	main.__part.17-main.__part.17
	.quad	.LBB_END0_17-main.__part.17
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	166                             # 4623964567388385958
	.byte	229                             # 
	.byte	181                             # 
	.byte	169                             # 
	.byte	231                             # 
	.byte	232                             # 
	.byte	231                             # 
	.byte	149                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	-1
	.quad	main.__part.18                  #   base address
	.quad	main.__part.18-main.__part.18
	.quad	.LBB_END0_18-main.__part.18
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	166                             # 4623964567388385958
	.byte	229                             # 
	.byte	181                             # 
	.byte	169                             # 
	.byte	231                             # 
	.byte	232                             # 
	.byte	231                             # 
	.byte	149                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	-1
	.quad	main.__part.19                  #   base address
	.quad	main.__part.19-main.__part.19
	.quad	.LBB_END0_19-main.__part.19
	.short	19                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	166                             # 4623964567388385958
	.byte	229                             # 
	.byte	181                             # 
	.byte	169                             # 
	.byte	231                             # 
	.byte	232                             # 
	.byte	231                             # 
	.byte	149                             # 
	.byte	64                              # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	8                               # 8
	.byte	119                             # DW_OP_breg7
	.byte	48                              # 48
	.byte	35                              # DW_OP_plus_uconst
	.byte	8                               # 8
	.byte	147                             # DW_OP_piece
	.byte	16                              # 16
	.quad	0
	.quad	0
.Ldebug_loc1:
	.quad	-1
	.quad	.Lfunc_begin0                   #   base address
	.quad	.Ltmp0-.Lfunc_begin0
	.quad	.Ltmp2-.Lfunc_begin0
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	20                              # 20
	.quad	.Ltmp2-.Lfunc_begin0
	.quad	.Ltmp11-.Lfunc_begin0
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	3                               # 3
	.byte	159                             # DW_OP_stack_value
	.quad	.Ltmp11-.Lfunc_begin0
	.quad	.Ltmp15-.Lfunc_begin0
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	20                              # 20
	.quad	.Ltmp15-.Lfunc_begin0
	.quad	.LBB_END0_0-.Lfunc_begin0
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.1                   #   base address
	.quad	main.__part.1-main.__part.1
	.quad	.LBB_END0_1-main.__part.1
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.2                   #   base address
	.quad	main.__part.2-main.__part.2
	.quad	.LBB_END0_2-main.__part.2
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.3                   #   base address
	.quad	main.__part.3-main.__part.3
	.quad	.LBB_END0_3-main.__part.3
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.4                   #   base address
	.quad	main.__part.4-main.__part.4
	.quad	.LBB_END0_4-main.__part.4
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.5                   #   base address
	.quad	main.__part.5-main.__part.5
	.quad	.LBB_END0_5-main.__part.5
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.6                   #   base address
	.quad	main.__part.6-main.__part.6
	.quad	.LBB_END0_6-main.__part.6
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.7                   #   base address
	.quad	main.__part.7-main.__part.7
	.quad	.LBB_END0_7-main.__part.7
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.8                   #   base address
	.quad	main.__part.8-main.__part.8
	.quad	.LBB_END0_8-main.__part.8
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.9                   #   base address
	.quad	main.__part.9-main.__part.9
	.quad	.LBB_END0_9-main.__part.9
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.10                  #   base address
	.quad	main.__part.10-main.__part.10
	.quad	.LBB_END0_10-main.__part.10
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.11                  #   base address
	.quad	main.__part.11-main.__part.11
	.quad	.LBB_END0_11-main.__part.11
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.12                  #   base address
	.quad	main.__part.12-main.__part.12
	.quad	.LBB_END0_12-main.__part.12
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.13                  #   base address
	.quad	main.__part.13-main.__part.13
	.quad	.LBB_END0_13-main.__part.13
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.14                  #   base address
	.quad	main.__part.14-main.__part.14
	.quad	.LBB_END0_14-main.__part.14
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.15                  #   base address
	.quad	main.__part.15-main.__part.15
	.quad	.LBB_END0_15-main.__part.15
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.16                  #   base address
	.quad	main.__part.16-main.__part.16
	.quad	.LBB_END0_16-main.__part.16
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.17                  #   base address
	.quad	main.__part.17-main.__part.17
	.quad	.LBB_END0_17-main.__part.17
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.18                  #   base address
	.quad	main.__part.18-main.__part.18
	.quad	.LBB_END0_18-main.__part.18
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.19                  #   base address
	.quad	main.__part.19-main.__part.19
	.quad	.LBB_END0_19-main.__part.19
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	0
	.quad	0
.Ldebug_loc2:
	.quad	-1
	.quad	.Lfunc_begin0                   #   base address
	.quad	.Ltmp0-.Lfunc_begin0
	.quad	.LBB_END0_0-.Lfunc_begin0
	.short	10                              # Loc expr size
	.byte	158                             # DW_OP_implicit_value
	.byte	8                               # 8
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	240                             # ð
	.byte	63 # ?
	.quad	-1
	.quad	main.__part.1                   #   base address
	.quad	main.__part.1-main.__part.1
	.quad	.Ltmp25-main.__part.1
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	24                              # 24
	.quad	-1
	.quad	main.__part.2                   #   base address
	.quad	main.__part.2-main.__part.2
	.quad	.LBB_END0_2-main.__part.2
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	24                              # 24
	.quad	-1
	.quad	main.__part.3                   #   base address
	.quad	main.__part.3-main.__part.3
	.quad	.LBB_END0_3-main.__part.3
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	24                              # 24
	.quad	-1
	.quad	main.__part.4                   #   base address
	.quad	main.__part.4-main.__part.4
	.quad	.LBB_END0_4-main.__part.4
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	24                              # 24
	.quad	-1
	.quad	main.__part.5                   #   base address
	.quad	main.__part.5-main.__part.5
	.quad	.LBB_END0_5-main.__part.5
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	24                              # 24
	.quad	-1
	.quad	main.__part.6                   #   base address
	.quad	main.__part.6-main.__part.6
	.quad	.LBB_END0_6-main.__part.6
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	24                              # 24
	.quad	-1
	.quad	main.__part.7                   #   base address
	.quad	main.__part.7-main.__part.7
	.quad	.LBB_END0_7-main.__part.7
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	24                              # 24
	.quad	-1
	.quad	main.__part.8                   #   base address
	.quad	main.__part.8-main.__part.8
	.quad	.LBB_END0_8-main.__part.8
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	24                              # 24
	.quad	-1
	.quad	main.__part.9                   #   base address
	.quad	main.__part.9-main.__part.9
	.quad	.LBB_END0_9-main.__part.9
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	24                              # 24
	.quad	-1
	.quad	main.__part.10                  #   base address
	.quad	main.__part.10-main.__part.10
	.quad	.LBB_END0_10-main.__part.10
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	24                              # 24
	.quad	0
	.quad	0
.Ldebug_loc3:
	.quad	-1
	.quad	.Lfunc_begin0                   #   base address
	.quad	.Ltmp0-.Lfunc_begin0
	.quad	.LBB_END0_0-.Lfunc_begin0
	.short	10                              # Loc expr size
	.byte	158                             # DW_OP_implicit_value
	.byte	8                               # 8
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	37                              # %
	.byte	192                             # À
	.quad	-1
	.quad	main.__part.2                   #   base address
	.quad	main.__part.2-main.__part.2
	.quad	.LBB_END0_2-main.__part.2
	.short	10                              # Loc expr size
	.byte	158                             # DW_OP_implicit_value
	.byte	8                               # 8
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	36                              # $
	.byte	64                              # @
	.quad	-1
	.quad	main.__part.4                   #   base address
	.quad	.Ltmp28-main.__part.4
	.quad	.Ltmp29-main.__part.4
	.short	1                               # Loc expr size
	.byte	97                              # DW_OP_reg17
	.quad	.Ltmp29-main.__part.4
	.quad	.LBB_END0_4-main.__part.4
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	40                              # 40
	.quad	-1
	.quad	main.__part.5                   #   base address
	.quad	main.__part.5-main.__part.5
	.quad	.LBB_END0_5-main.__part.5
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	40                              # 40
	.quad	-1
	.quad	main.__part.6                   #   base address
	.quad	main.__part.6-main.__part.6
	.quad	.LBB_END0_6-main.__part.6
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	40                              # 40
	.quad	-1
	.quad	main.__part.7                   #   base address
	.quad	main.__part.7-main.__part.7
	.quad	.LBB_END0_7-main.__part.7
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	40                              # 40
	.quad	-1
	.quad	main.__part.8                   #   base address
	.quad	main.__part.8-main.__part.8
	.quad	.LBB_END0_8-main.__part.8
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	40                              # 40
	.quad	-1
	.quad	main.__part.9                   #   base address
	.quad	main.__part.9-main.__part.9
	.quad	.LBB_END0_9-main.__part.9
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	40                              # 40
	.quad	-1
	.quad	main.__part.10                  #   base address
	.quad	main.__part.10-main.__part.10
	.quad	.LBB_END0_10-main.__part.10
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	40                              # 40
	.quad	0
	.quad	0
.Ldebug_loc4:
	.quad	-1
	.quad	.Lfunc_begin0                   #   base address
	.quad	.Ltmp0-.Lfunc_begin0
	.quad	.LBB_END0_0-.Lfunc_begin0
	.short	10                              # Loc expr size
	.byte	158                             # DW_OP_implicit_value
	.byte	8                               # 8
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	64                              # @
	.byte	64                              # @
	.quad	-1
	.quad	main.__part.4                   #   base address
	.quad	.Ltmp28-main.__part.4
	.quad	.LBB_END0_4-main.__part.4
	.short	10                              # Loc expr size
	.byte	158                             # DW_OP_implicit_value
	.byte	8                               # 8
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	20                              # 
	.byte	64                              # @
	.quad	-1
	.quad	main.__part.5                   #   base address
	.quad	main.__part.5-main.__part.5
	.quad	.Ltmp31-main.__part.5
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	8                               # 8
	.quad	-1
	.quad	main.__part.6                   #   base address
	.quad	.Ltmp33-main.__part.6
	.quad	.LBB_END0_6-main.__part.6
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	8                               # 8
	.quad	-1
	.quad	main.__part.7                   #   base address
	.quad	main.__part.7-main.__part.7
	.quad	.LBB_END0_7-main.__part.7
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	8                               # 8
	.quad	-1
	.quad	main.__part.8                   #   base address
	.quad	main.__part.8-main.__part.8
	.quad	.LBB_END0_8-main.__part.8
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	8                               # 8
	.quad	-1
	.quad	main.__part.9                   #   base address
	.quad	main.__part.9-main.__part.9
	.quad	.LBB_END0_9-main.__part.9
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	8                               # 8
	.quad	-1
	.quad	main.__part.10                  #   base address
	.quad	main.__part.10-main.__part.10
	.quad	.LBB_END0_10-main.__part.10
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	8                               # 8
	.quad	0
	.quad	0
.Ldebug_loc5:
	.quad	-1
	.quad	.Lfunc_begin0                   #   base address
	.quad	.Ltmp0-.Lfunc_begin0
	.quad	.LBB_END0_0-.Lfunc_begin0
	.short	10                              # Loc expr size
	.byte	158                             # DW_OP_implicit_value
	.byte	8                               # 8
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	62                              # >
	.byte	192                             # À
	.quad	-1
	.quad	main.__part.6                   #   base address
	.quad	.Ltmp33-main.__part.6
	.quad	.LBB_END0_6-main.__part.6
	.short	10                              # Loc expr size
	.byte	158                             # DW_OP_implicit_value
	.byte	8                               # 8
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	240                             # ð
	.byte	191 # ¿
	.quad	-1
	.quad	main.__part.8                   #   base address
	.quad	.Ltmp37-main.__part.8
	.quad	.Ltmp39-main.__part.8
	.short	1                               # Loc expr size
	.byte	100                             # DW_OP_reg20
	.quad	0
	.quad	0
.Ldebug_loc6:
	.quad	-1
	.quad	.Lfunc_begin0                   #   base address
	.quad	.Ltmp5-.Lfunc_begin0
	.quad	.Ltmp7-.Lfunc_begin0
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	0                               # 0
	.byte	159                             # DW_OP_stack_value
	.quad	.Ltmp7-.Lfunc_begin0
	.quad	.Ltmp8-.Lfunc_begin0
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	.Ltmp8-.Lfunc_begin0
	.quad	.Ltmp9-.Lfunc_begin0
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	2                               # 2
	.byte	159                             # DW_OP_stack_value
	.quad	.Ltmp9-.Lfunc_begin0
	.quad	.Ltmp12-.Lfunc_begin0
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	3                               # 3
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.8                   #   base address
	.quad	.Ltmp40-main.__part.8
	.quad	.LBB_END0_8-main.__part.8
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	0                               # 0
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.9                   #   base address
	.quad	main.__part.9-main.__part.9
	.quad	.LBB_END0_9-main.__part.9
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	0                               # 0
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.10                  #   base address
	.quad	main.__part.10-main.__part.10
	.quad	.LBB_END0_10-main.__part.10
	.short	1                               # Loc expr size
	.byte	86                              # DW_OP_reg6
	.quad	-1
	.quad	main.__part.11                  #   base address
	.quad	.Ltmp46-main.__part.11
	.quad	.LBB_END0_11-main.__part.11
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	0                               # 0
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	main.__part.12                  #   base address
	.quad	.Ltmp47-main.__part.12
	.quad	.LBB_END0_12-main.__part.12
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	-1
	.quad	main.__part.13                  #   base address
	.quad	main.__part.13-main.__part.13
	.quad	.LBB_END0_13-main.__part.13
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	-1
	.quad	main.__part.14                  #   base address
	.quad	main.__part.14-main.__part.14
	.quad	.LBB_END0_14-main.__part.14
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	-1
	.quad	main.__part.15                  #   base address
	.quad	main.__part.15-main.__part.15
	.quad	.Ltmp59-main.__part.15
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	0
	.quad	0
.Ldebug_loc7:
	.quad	-1
	.quad	main.__part.13                  #   base address
	.quad	main.__part.13-main.__part.13
	.quad	.Ltmp49-main.__part.13
	.short	1                               # Loc expr size
	.byte	81                              # DW_OP_reg1
	.quad	.Ltmp52-main.__part.13
	.quad	.LBB_END0_13-main.__part.13
	.short	1                               # Loc expr size
	.byte	81                              # DW_OP_reg1
	.quad	0
	.quad	0
.Ldebug_loc8:
	.quad	-1
	.quad	main.__part.13                  #   base address
	.quad	main.__part.13-main.__part.13
	.quad	.Ltmp48-main.__part.13
	.short	1                               # Loc expr size
	.byte	84                              # DW_OP_reg4
	.quad	.Ltmp48-main.__part.13
	.quad	.Ltmp52-main.__part.13
	.short	1                               # Loc expr size
	.byte	85                              # DW_OP_reg5
	.quad	.Ltmp52-main.__part.13
	.quad	.LBB_END0_13-main.__part.13
	.short	1                               # Loc expr size
	.byte	84                              # DW_OP_reg4
	.quad	0
	.quad	0
.Ldebug_loc9:
	.quad	-1
	.quad	main.__part.13                  #   base address
	.quad	.Ltmp50-main.__part.13
	.quad	.Ltmp51-main.__part.13
	.short	5                               # Loc expr size
	.byte	116                             # DW_OP_breg4
	.byte	0                               # 0
	.byte	49                              # DW_OP_lit1
	.byte	33                              # DW_OP_or
	.byte	159                             # DW_OP_stack_value
	.quad	0
	.quad	0
.Ldebug_loc10:
	.quad	-1
	.quad	main.__part.13                  #   base address
	.quad	main.__part.13-main.__part.13
	.quad	.Ltmp52-main.__part.13
	.short	16                              # Loc expr size
	.byte	112                             # DW_OP_breg0
	.byte	0                               # 0
	.byte	16                              # DW_OP_constu
	.byte	255                             # 4294967295
	.byte	255                             # 
	.byte	255                             # 
	.byte	255                             # 
	.byte	15                              # 
	.byte	26                              # DW_OP_and
	.byte	17                              # DW_OP_consts
	.byte	32                              # 32
	.byte	28                              # DW_OP_minus
	.byte	17                              # DW_OP_consts
	.byte	127                             # -1
	.byte	27                              # DW_OP_div
	.byte	159                             # DW_OP_stack_value
	.quad	.Ltmp52-main.__part.13
	.quad	.Ltmp53-main.__part.13
	.short	19                              # Loc expr size
	.byte	112                             # DW_OP_breg0
	.byte	0                               # 0
	.byte	16                              # DW_OP_constu
	.byte	255                             # 4294967295
	.byte	255                             # 
	.byte	255                             # 
	.byte	255                             # 
	.byte	15                              # 
	.byte	26                              # DW_OP_and
	.byte	17                              # DW_OP_consts
	.byte	32                              # 32
	.byte	28                              # DW_OP_minus
	.byte	17                              # DW_OP_consts
	.byte	127                             # -1
	.byte	27                              # DW_OP_div
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	34                              # DW_OP_plus
	.byte	159                             # DW_OP_stack_value
	.quad	0
	.quad	0
.Ldebug_loc11:
	.quad	-1
	.quad	main.__part.14                  #   base address
	.quad	main.__part.14-main.__part.14
	.quad	.Ltmp54-main.__part.14
	.short	11                              # Loc expr size
	.byte	81                              # super-register DW_OP_reg1
	.byte	147                             # DW_OP_piece
	.byte	4                               # 4
	.byte	113                             # DW_OP_breg1
	.byte	0                               # 0
	.byte	16                              # DW_OP_constu
	.byte	32                              # 32
	.byte	37                              # DW_OP_shr
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	4                               # 4
	.quad	-1
	.quad	main.__part.15                  #   base address
	.quad	main.__part.15-main.__part.15
	.quad	.LBB_END0_15-main.__part.15
	.short	21                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	128                             # 2146238464
	.byte	128                             # 
	.byte	180                             # 
	.byte	255                             # 
	.byte	7                               # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	4                               # 4
	.byte	16                              # DW_OP_constu
	.byte	128                             # 2146238464
	.byte	128                             # 
	.byte	180                             # 
	.byte	255                             # 
	.byte	7                               # 
	.byte	16                              # DW_OP_constu
	.byte	32                              # 32
	.byte	37                              # DW_OP_shr
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	4                               # 4
	.quad	-1
	.quad	main.__part.16                  #   base address
	.quad	main.__part.16-main.__part.16
	.quad	.LBB_END0_16-main.__part.16
	.short	21                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	128                             # 2146238464
	.byte	128                             # 
	.byte	180                             # 
	.byte	255                             # 
	.byte	7                               # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	4                               # 4
	.byte	16                              # DW_OP_constu
	.byte	128                             # 2146238464
	.byte	128                             # 
	.byte	180                             # 
	.byte	255                             # 
	.byte	7                               # 
	.byte	16                              # DW_OP_constu
	.byte	32                              # 32
	.byte	37                              # DW_OP_shr
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	4                               # 4
	.quad	-1
	.quad	main.__part.17                  #   base address
	.quad	main.__part.17-main.__part.17
	.quad	.LBB_END0_17-main.__part.17
	.short	21                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	128                             # 2146238464
	.byte	128                             # 
	.byte	180                             # 
	.byte	255                             # 
	.byte	7                               # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	4                               # 4
	.byte	16                              # DW_OP_constu
	.byte	128                             # 2146238464
	.byte	128                             # 
	.byte	180                             # 
	.byte	255                             # 
	.byte	7                               # 
	.byte	16                              # DW_OP_constu
	.byte	32                              # 32
	.byte	37                              # DW_OP_shr
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	4                               # 4
	.quad	-1
	.quad	main.__part.18                  #   base address
	.quad	main.__part.18-main.__part.18
	.quad	.LBB_END0_18-main.__part.18
	.short	21                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	128                             # 2146238464
	.byte	128                             # 
	.byte	180                             # 
	.byte	255                             # 
	.byte	7                               # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	4                               # 4
	.byte	16                              # DW_OP_constu
	.byte	128                             # 2146238464
	.byte	128                             # 
	.byte	180                             # 
	.byte	255                             # 
	.byte	7                               # 
	.byte	16                              # DW_OP_constu
	.byte	32                              # 32
	.byte	37                              # DW_OP_shr
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	4                               # 4
	.quad	-1
	.quad	main.__part.19                  #   base address
	.quad	main.__part.19-main.__part.19
	.quad	.LBB_END0_19-main.__part.19
	.short	21                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	128                             # 2146238464
	.byte	128                             # 
	.byte	180                             # 
	.byte	255                             # 
	.byte	7                               # 
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	4                               # 4
	.byte	16                              # DW_OP_constu
	.byte	128                             # 2146238464
	.byte	128                             # 
	.byte	180                             # 
	.byte	255                             # 
	.byte	7                               # 
	.byte	16                              # DW_OP_constu
	.byte	32                              # 32
	.byte	37                              # DW_OP_shr
	.byte	159                             # DW_OP_stack_value
	.byte	147                             # DW_OP_piece
	.byte	4                               # 4
	.quad	0
	.quad	0
.Ldebug_loc12:
	.quad	-1
	.quad	main.__part.15                  #   base address
	.quad	.Ltmp59-main.__part.15
	.quad	.LBB_END0_15-main.__part.15
	.short	10                              # Loc expr size
	.byte	158                             # DW_OP_implicit_value
	.byte	8                               # 8
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.quad	-1
	.quad	main.__part.16                  #   base address
	.quad	main.__part.16-main.__part.16
	.quad	.Ltmp60-main.__part.16
	.short	1                               # Loc expr size
	.byte	98                              # DW_OP_reg18
	.quad	.Ltmp60-main.__part.16
	.quad	.Ltmp62-main.__part.16
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	8                               # 8
	.quad	-1
	.quad	main.__part.17                  #   base address
	.quad	.Ltmp65-main.__part.17
	.quad	.LBB_END0_17-main.__part.17
	.short	10                              # Loc expr size
	.byte	158                             # DW_OP_implicit_value
	.byte	8                               # 8
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.byte	0                               #  
	.quad	-1
	.quad	main.__part.18                  #   base address
	.quad	main.__part.18-main.__part.18
	.quad	.Ltmp66-main.__part.18
	.short	1                               # Loc expr size
	.byte	98                              # DW_OP_reg18
	.quad	.Ltmp66-main.__part.18
	.quad	.Ltmp68-main.__part.18
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	8                               # 8
	.quad	0
	.quad	0
.Ldebug_loc13:
	.quad	-1
	.quad	.Lfunc_begin1                   #   base address
	.quad	.Lfunc_begin1-.Lfunc_begin1
	.quad	.LBB_END1_0-.Lfunc_begin1
	.short	1                               # Loc expr size
	.byte	97                              # DW_OP_reg17
	.quad	-1
	.quad	SolveCubic.__part.1             #   base address
	.quad	SolveCubic.__part.1-SolveCubic.__part.1
	.quad	.Ltmp80-SolveCubic.__part.1
	.short	1                               # Loc expr size
	.byte	97                              # DW_OP_reg17
	.quad	.Ltmp80-SolveCubic.__part.1
	.quad	.LBB_END1_1-SolveCubic.__part.1
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	97                              # DW_OP_reg17
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.2             #   base address
	.quad	SolveCubic.__part.2-SolveCubic.__part.2
	.quad	.LBB_END1_2-SolveCubic.__part.2
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	97                              # DW_OP_reg17
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.3             #   base address
	.quad	SolveCubic.__part.3-SolveCubic.__part.3
	.quad	.Ltmp83-SolveCubic.__part.3
	.short	1                               # Loc expr size
	.byte	97                              # DW_OP_reg17
	.quad	.Ltmp83-SolveCubic.__part.3
	.quad	.LBB_END1_3-SolveCubic.__part.3
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	97                              # DW_OP_reg17
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.4             #   base address
	.quad	SolveCubic.__part.4-SolveCubic.__part.4
	.quad	.LBB_END1_4-SolveCubic.__part.4
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	97                              # DW_OP_reg17
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.5             #   base address
	.quad	SolveCubic.__part.5-SolveCubic.__part.5
	.quad	.LBB_END1_5-SolveCubic.__part.5
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	97                              # DW_OP_reg17
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.6             #   base address
	.quad	SolveCubic.__part.6-SolveCubic.__part.6
	.quad	.LBB_END1_6-SolveCubic.__part.6
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	97                              # DW_OP_reg17
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.7             #   base address
	.quad	SolveCubic.__part.7-SolveCubic.__part.7
	.quad	.LBB_END1_7-SolveCubic.__part.7
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	97                              # DW_OP_reg17
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.8             #   base address
	.quad	SolveCubic.__part.8-SolveCubic.__part.8
	.quad	.LBB_END1_8-SolveCubic.__part.8
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	97                              # DW_OP_reg17
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.9             #   base address
	.quad	SolveCubic.__part.9-SolveCubic.__part.9
	.quad	.LBB_END1_9-SolveCubic.__part.9
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	97                              # DW_OP_reg17
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.10            #   base address
	.quad	SolveCubic.__part.10-SolveCubic.__part.10
	.quad	.LBB_END1_10-SolveCubic.__part.10
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	97                              # DW_OP_reg17
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.11            #   base address
	.quad	SolveCubic.__part.11-SolveCubic.__part.11
	.quad	.LBB_END1_11-SolveCubic.__part.11
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	97                              # DW_OP_reg17
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.12            #   base address
	.quad	SolveCubic.__part.12-SolveCubic.__part.12
	.quad	.LBB_END1_12-SolveCubic.__part.12
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	97                              # DW_OP_reg17
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.13            #   base address
	.quad	SolveCubic.__part.13-SolveCubic.__part.13
	.quad	.LBB_END1_13-SolveCubic.__part.13
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	97                              # DW_OP_reg17
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.14            #   base address
	.quad	SolveCubic.__part.14-SolveCubic.__part.14
	.quad	.LBB_END1_14-SolveCubic.__part.14
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	97                              # DW_OP_reg17
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.15            #   base address
	.quad	SolveCubic.__part.15-SolveCubic.__part.15
	.quad	.LBB_END1_15-SolveCubic.__part.15
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	97                              # DW_OP_reg17
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.16            #   base address
	.quad	SolveCubic.__part.16-SolveCubic.__part.16
	.quad	.LBB_END1_16-SolveCubic.__part.16
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	97                              # DW_OP_reg17
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.17            #   base address
	.quad	SolveCubic.__part.17-SolveCubic.__part.17
	.quad	.LBB_END1_17-SolveCubic.__part.17
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	97                              # DW_OP_reg17
	.byte	159                             # DW_OP_stack_value
	.quad	0
	.quad	0
.Ldebug_loc14:
	.quad	-1
	.quad	.Lfunc_begin1                   #   base address
	.quad	.Lfunc_begin1-.Lfunc_begin1
	.quad	.Ltmp71-.Lfunc_begin1
	.short	1                               # Loc expr size
	.byte	98                              # DW_OP_reg18
	.quad	.Ltmp71-.Lfunc_begin1
	.quad	.LBB_END1_0-.Lfunc_begin1
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	98                              # DW_OP_reg18
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.1             #   base address
	.quad	SolveCubic.__part.1-SolveCubic.__part.1
	.quad	.LBB_END1_1-SolveCubic.__part.1
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	98                              # DW_OP_reg18
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.2             #   base address
	.quad	SolveCubic.__part.2-SolveCubic.__part.2
	.quad	.LBB_END1_2-SolveCubic.__part.2
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	98                              # DW_OP_reg18
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.3             #   base address
	.quad	SolveCubic.__part.3-SolveCubic.__part.3
	.quad	.LBB_END1_3-SolveCubic.__part.3
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	98                              # DW_OP_reg18
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.4             #   base address
	.quad	SolveCubic.__part.4-SolveCubic.__part.4
	.quad	.LBB_END1_4-SolveCubic.__part.4
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	98                              # DW_OP_reg18
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.5             #   base address
	.quad	SolveCubic.__part.5-SolveCubic.__part.5
	.quad	.LBB_END1_5-SolveCubic.__part.5
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	98                              # DW_OP_reg18
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.6             #   base address
	.quad	SolveCubic.__part.6-SolveCubic.__part.6
	.quad	.LBB_END1_6-SolveCubic.__part.6
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	98                              # DW_OP_reg18
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.7             #   base address
	.quad	SolveCubic.__part.7-SolveCubic.__part.7
	.quad	.LBB_END1_7-SolveCubic.__part.7
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	98                              # DW_OP_reg18
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.8             #   base address
	.quad	SolveCubic.__part.8-SolveCubic.__part.8
	.quad	.LBB_END1_8-SolveCubic.__part.8
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	98                              # DW_OP_reg18
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.9             #   base address
	.quad	SolveCubic.__part.9-SolveCubic.__part.9
	.quad	.LBB_END1_9-SolveCubic.__part.9
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	98                              # DW_OP_reg18
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.10            #   base address
	.quad	SolveCubic.__part.10-SolveCubic.__part.10
	.quad	.LBB_END1_10-SolveCubic.__part.10
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	98                              # DW_OP_reg18
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.11            #   base address
	.quad	SolveCubic.__part.11-SolveCubic.__part.11
	.quad	.LBB_END1_11-SolveCubic.__part.11
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	98                              # DW_OP_reg18
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.12            #   base address
	.quad	SolveCubic.__part.12-SolveCubic.__part.12
	.quad	.LBB_END1_12-SolveCubic.__part.12
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	98                              # DW_OP_reg18
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.13            #   base address
	.quad	SolveCubic.__part.13-SolveCubic.__part.13
	.quad	.LBB_END1_13-SolveCubic.__part.13
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	98                              # DW_OP_reg18
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.14            #   base address
	.quad	SolveCubic.__part.14-SolveCubic.__part.14
	.quad	.LBB_END1_14-SolveCubic.__part.14
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	98                              # DW_OP_reg18
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.15            #   base address
	.quad	SolveCubic.__part.15-SolveCubic.__part.15
	.quad	.LBB_END1_15-SolveCubic.__part.15
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	98                              # DW_OP_reg18
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.16            #   base address
	.quad	SolveCubic.__part.16-SolveCubic.__part.16
	.quad	.LBB_END1_16-SolveCubic.__part.16
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	98                              # DW_OP_reg18
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.17            #   base address
	.quad	SolveCubic.__part.17-SolveCubic.__part.17
	.quad	.LBB_END1_17-SolveCubic.__part.17
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	98                              # DW_OP_reg18
	.byte	159                             # DW_OP_stack_value
	.quad	0
	.quad	0
.Ldebug_loc15:
	.quad	-1
	.quad	.Lfunc_begin1                   #   base address
	.quad	.Lfunc_begin1-.Lfunc_begin1
	.quad	.Ltmp73-.Lfunc_begin1
	.short	1                               # Loc expr size
	.byte	99                              # DW_OP_reg19
	.quad	.Ltmp73-.Lfunc_begin1
	.quad	.LBB_END1_0-.Lfunc_begin1
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	99                              # DW_OP_reg19
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.1             #   base address
	.quad	SolveCubic.__part.1-SolveCubic.__part.1
	.quad	.LBB_END1_1-SolveCubic.__part.1
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	99                              # DW_OP_reg19
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.2             #   base address
	.quad	SolveCubic.__part.2-SolveCubic.__part.2
	.quad	.LBB_END1_2-SolveCubic.__part.2
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	99                              # DW_OP_reg19
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.3             #   base address
	.quad	SolveCubic.__part.3-SolveCubic.__part.3
	.quad	.LBB_END1_3-SolveCubic.__part.3
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	99                              # DW_OP_reg19
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.4             #   base address
	.quad	SolveCubic.__part.4-SolveCubic.__part.4
	.quad	.LBB_END1_4-SolveCubic.__part.4
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	99                              # DW_OP_reg19
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.5             #   base address
	.quad	SolveCubic.__part.5-SolveCubic.__part.5
	.quad	.LBB_END1_5-SolveCubic.__part.5
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	99                              # DW_OP_reg19
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.6             #   base address
	.quad	SolveCubic.__part.6-SolveCubic.__part.6
	.quad	.LBB_END1_6-SolveCubic.__part.6
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	99                              # DW_OP_reg19
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.7             #   base address
	.quad	SolveCubic.__part.7-SolveCubic.__part.7
	.quad	.LBB_END1_7-SolveCubic.__part.7
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	99                              # DW_OP_reg19
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.8             #   base address
	.quad	SolveCubic.__part.8-SolveCubic.__part.8
	.quad	.LBB_END1_8-SolveCubic.__part.8
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	99                              # DW_OP_reg19
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.9             #   base address
	.quad	SolveCubic.__part.9-SolveCubic.__part.9
	.quad	.LBB_END1_9-SolveCubic.__part.9
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	99                              # DW_OP_reg19
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.10            #   base address
	.quad	SolveCubic.__part.10-SolveCubic.__part.10
	.quad	.LBB_END1_10-SolveCubic.__part.10
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	99                              # DW_OP_reg19
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.11            #   base address
	.quad	SolveCubic.__part.11-SolveCubic.__part.11
	.quad	.LBB_END1_11-SolveCubic.__part.11
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	99                              # DW_OP_reg19
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.12            #   base address
	.quad	SolveCubic.__part.12-SolveCubic.__part.12
	.quad	.LBB_END1_12-SolveCubic.__part.12
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	99                              # DW_OP_reg19
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.13            #   base address
	.quad	SolveCubic.__part.13-SolveCubic.__part.13
	.quad	.LBB_END1_13-SolveCubic.__part.13
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	99                              # DW_OP_reg19
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.14            #   base address
	.quad	SolveCubic.__part.14-SolveCubic.__part.14
	.quad	.LBB_END1_14-SolveCubic.__part.14
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	99                              # DW_OP_reg19
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.15            #   base address
	.quad	SolveCubic.__part.15-SolveCubic.__part.15
	.quad	.LBB_END1_15-SolveCubic.__part.15
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	99                              # DW_OP_reg19
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.16            #   base address
	.quad	SolveCubic.__part.16-SolveCubic.__part.16
	.quad	.LBB_END1_16-SolveCubic.__part.16
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	99                              # DW_OP_reg19
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.17            #   base address
	.quad	SolveCubic.__part.17-SolveCubic.__part.17
	.quad	.LBB_END1_17-SolveCubic.__part.17
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	99                              # DW_OP_reg19
	.byte	159                             # DW_OP_stack_value
	.quad	0
	.quad	0
.Ldebug_loc16:
	.quad	-1
	.quad	.Lfunc_begin1                   #   base address
	.quad	.Lfunc_begin1-.Lfunc_begin1
	.quad	.Ltmp75-.Lfunc_begin1
	.short	1                               # Loc expr size
	.byte	100                             # DW_OP_reg20
	.quad	.Ltmp75-.Lfunc_begin1
	.quad	.LBB_END1_0-.Lfunc_begin1
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	100                             # DW_OP_reg20
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.1             #   base address
	.quad	SolveCubic.__part.1-SolveCubic.__part.1
	.quad	.LBB_END1_1-SolveCubic.__part.1
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	100                             # DW_OP_reg20
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.2             #   base address
	.quad	SolveCubic.__part.2-SolveCubic.__part.2
	.quad	.LBB_END1_2-SolveCubic.__part.2
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	100                             # DW_OP_reg20
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.3             #   base address
	.quad	SolveCubic.__part.3-SolveCubic.__part.3
	.quad	.LBB_END1_3-SolveCubic.__part.3
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	100                             # DW_OP_reg20
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.4             #   base address
	.quad	SolveCubic.__part.4-SolveCubic.__part.4
	.quad	.LBB_END1_4-SolveCubic.__part.4
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	100                             # DW_OP_reg20
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.5             #   base address
	.quad	SolveCubic.__part.5-SolveCubic.__part.5
	.quad	.LBB_END1_5-SolveCubic.__part.5
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	100                             # DW_OP_reg20
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.6             #   base address
	.quad	SolveCubic.__part.6-SolveCubic.__part.6
	.quad	.LBB_END1_6-SolveCubic.__part.6
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	100                             # DW_OP_reg20
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.7             #   base address
	.quad	SolveCubic.__part.7-SolveCubic.__part.7
	.quad	.LBB_END1_7-SolveCubic.__part.7
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	100                             # DW_OP_reg20
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.8             #   base address
	.quad	SolveCubic.__part.8-SolveCubic.__part.8
	.quad	.LBB_END1_8-SolveCubic.__part.8
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	100                             # DW_OP_reg20
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.9             #   base address
	.quad	SolveCubic.__part.9-SolveCubic.__part.9
	.quad	.LBB_END1_9-SolveCubic.__part.9
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	100                             # DW_OP_reg20
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.10            #   base address
	.quad	SolveCubic.__part.10-SolveCubic.__part.10
	.quad	.LBB_END1_10-SolveCubic.__part.10
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	100                             # DW_OP_reg20
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.11            #   base address
	.quad	SolveCubic.__part.11-SolveCubic.__part.11
	.quad	.LBB_END1_11-SolveCubic.__part.11
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	100                             # DW_OP_reg20
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.12            #   base address
	.quad	SolveCubic.__part.12-SolveCubic.__part.12
	.quad	.LBB_END1_12-SolveCubic.__part.12
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	100                             # DW_OP_reg20
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.13            #   base address
	.quad	SolveCubic.__part.13-SolveCubic.__part.13
	.quad	.LBB_END1_13-SolveCubic.__part.13
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	100                             # DW_OP_reg20
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.14            #   base address
	.quad	SolveCubic.__part.14-SolveCubic.__part.14
	.quad	.LBB_END1_14-SolveCubic.__part.14
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	100                             # DW_OP_reg20
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.15            #   base address
	.quad	SolveCubic.__part.15-SolveCubic.__part.15
	.quad	.LBB_END1_15-SolveCubic.__part.15
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	100                             # DW_OP_reg20
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.16            #   base address
	.quad	SolveCubic.__part.16-SolveCubic.__part.16
	.quad	.LBB_END1_16-SolveCubic.__part.16
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	100                             # DW_OP_reg20
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.17            #   base address
	.quad	SolveCubic.__part.17-SolveCubic.__part.17
	.quad	.LBB_END1_17-SolveCubic.__part.17
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	100                             # DW_OP_reg20
	.byte	159                             # DW_OP_stack_value
	.quad	0
	.quad	0
.Ldebug_loc17:
	.quad	-1
	.quad	.Lfunc_begin1                   #   base address
	.quad	.Lfunc_begin1-.Lfunc_begin1
	.quad	.LBB_END1_0-.Lfunc_begin1
	.short	1                               # Loc expr size
	.byte	85                              # DW_OP_reg5
	.quad	-1
	.quad	SolveCubic.__part.1             #   base address
	.quad	SolveCubic.__part.1-SolveCubic.__part.1
	.quad	.LBB_END1_1-SolveCubic.__part.1
	.short	1                               # Loc expr size
	.byte	85                              # DW_OP_reg5
	.quad	-1
	.quad	SolveCubic.__part.2             #   base address
	.quad	SolveCubic.__part.2-SolveCubic.__part.2
	.quad	.LBB_END1_2-SolveCubic.__part.2
	.short	1                               # Loc expr size
	.byte	85                              # DW_OP_reg5
	.quad	-1
	.quad	SolveCubic.__part.3             #   base address
	.quad	SolveCubic.__part.3-SolveCubic.__part.3
	.quad	.LBB_END1_3-SolveCubic.__part.3
	.short	1                               # Loc expr size
	.byte	85                              # DW_OP_reg5
	.quad	-1
	.quad	SolveCubic.__part.4             #   base address
	.quad	SolveCubic.__part.4-SolveCubic.__part.4
	.quad	.LBB_END1_4-SolveCubic.__part.4
	.short	1                               # Loc expr size
	.byte	85                              # DW_OP_reg5
	.quad	-1
	.quad	SolveCubic.__part.5             #   base address
	.quad	SolveCubic.__part.5-SolveCubic.__part.5
	.quad	.Ltmp85-SolveCubic.__part.5
	.short	1                               # Loc expr size
	.byte	85                              # DW_OP_reg5
	.quad	.Ltmp85-SolveCubic.__part.5
	.quad	.LBB_END1_5-SolveCubic.__part.5
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	85                              # DW_OP_reg5
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.6             #   base address
	.quad	SolveCubic.__part.6-SolveCubic.__part.6
	.quad	.LBB_END1_6-SolveCubic.__part.6
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	85                              # DW_OP_reg5
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.7             #   base address
	.quad	SolveCubic.__part.7-SolveCubic.__part.7
	.quad	.LBB_END1_7-SolveCubic.__part.7
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	85                              # DW_OP_reg5
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.8             #   base address
	.quad	SolveCubic.__part.8-SolveCubic.__part.8
	.quad	.LBB_END1_8-SolveCubic.__part.8
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	85                              # DW_OP_reg5
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.9             #   base address
	.quad	SolveCubic.__part.9-SolveCubic.__part.9
	.quad	.Ltmp88-SolveCubic.__part.9
	.short	1                               # Loc expr size
	.byte	85                              # DW_OP_reg5
	.quad	.Ltmp88-SolveCubic.__part.9
	.quad	.LBB_END1_9-SolveCubic.__part.9
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	85                              # DW_OP_reg5
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.10            #   base address
	.quad	SolveCubic.__part.10-SolveCubic.__part.10
	.quad	.LBB_END1_10-SolveCubic.__part.10
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	85                              # DW_OP_reg5
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.11            #   base address
	.quad	SolveCubic.__part.11-SolveCubic.__part.11
	.quad	.LBB_END1_11-SolveCubic.__part.11
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	85                              # DW_OP_reg5
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.12            #   base address
	.quad	SolveCubic.__part.12-SolveCubic.__part.12
	.quad	.LBB_END1_12-SolveCubic.__part.12
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	85                              # DW_OP_reg5
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.13            #   base address
	.quad	SolveCubic.__part.13-SolveCubic.__part.13
	.quad	.LBB_END1_13-SolveCubic.__part.13
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	85                              # DW_OP_reg5
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.14            #   base address
	.quad	SolveCubic.__part.14-SolveCubic.__part.14
	.quad	.LBB_END1_14-SolveCubic.__part.14
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	85                              # DW_OP_reg5
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.15            #   base address
	.quad	SolveCubic.__part.15-SolveCubic.__part.15
	.quad	.LBB_END1_15-SolveCubic.__part.15
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	85                              # DW_OP_reg5
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.16            #   base address
	.quad	SolveCubic.__part.16-SolveCubic.__part.16
	.quad	.LBB_END1_16-SolveCubic.__part.16
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	85                              # DW_OP_reg5
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	SolveCubic.__part.17            #   base address
	.quad	SolveCubic.__part.17-SolveCubic.__part.17
	.quad	.LBB_END1_17-SolveCubic.__part.17
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	85                              # DW_OP_reg5
	.byte	159                             # DW_OP_stack_value
	.quad	0
	.quad	0
.Ldebug_loc18:
	.quad	-1
	.quad	.Lfunc_begin1                   #   base address
	.quad	.Lfunc_begin1-.Lfunc_begin1
	.quad	.LBB_END1_0-.Lfunc_begin1
	.short	1                               # Loc expr size
	.byte	84                              # DW_OP_reg4
	.quad	-1
	.quad	SolveCubic.__part.1             #   base address
	.quad	SolveCubic.__part.1-SolveCubic.__part.1
	.quad	.LBB_END1_1-SolveCubic.__part.1
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	-1
	.quad	SolveCubic.__part.2             #   base address
	.quad	SolveCubic.__part.2-SolveCubic.__part.2
	.quad	.LBB_END1_2-SolveCubic.__part.2
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	-1
	.quad	SolveCubic.__part.3             #   base address
	.quad	SolveCubic.__part.3-SolveCubic.__part.3
	.quad	.LBB_END1_3-SolveCubic.__part.3
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	-1
	.quad	SolveCubic.__part.4             #   base address
	.quad	SolveCubic.__part.4-SolveCubic.__part.4
	.quad	.LBB_END1_4-SolveCubic.__part.4
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	-1
	.quad	SolveCubic.__part.5             #   base address
	.quad	SolveCubic.__part.5-SolveCubic.__part.5
	.quad	.LBB_END1_5-SolveCubic.__part.5
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	-1
	.quad	SolveCubic.__part.6             #   base address
	.quad	SolveCubic.__part.6-SolveCubic.__part.6
	.quad	.LBB_END1_6-SolveCubic.__part.6
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	-1
	.quad	SolveCubic.__part.7             #   base address
	.quad	SolveCubic.__part.7-SolveCubic.__part.7
	.quad	.LBB_END1_7-SolveCubic.__part.7
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	-1
	.quad	SolveCubic.__part.8             #   base address
	.quad	SolveCubic.__part.8-SolveCubic.__part.8
	.quad	.LBB_END1_8-SolveCubic.__part.8
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	-1
	.quad	SolveCubic.__part.9             #   base address
	.quad	SolveCubic.__part.9-SolveCubic.__part.9
	.quad	.LBB_END1_9-SolveCubic.__part.9
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	-1
	.quad	SolveCubic.__part.10            #   base address
	.quad	SolveCubic.__part.10-SolveCubic.__part.10
	.quad	.LBB_END1_10-SolveCubic.__part.10
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	-1
	.quad	SolveCubic.__part.11            #   base address
	.quad	SolveCubic.__part.11-SolveCubic.__part.11
	.quad	.LBB_END1_11-SolveCubic.__part.11
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	-1
	.quad	SolveCubic.__part.12            #   base address
	.quad	SolveCubic.__part.12-SolveCubic.__part.12
	.quad	.LBB_END1_12-SolveCubic.__part.12
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	-1
	.quad	SolveCubic.__part.13            #   base address
	.quad	SolveCubic.__part.13-SolveCubic.__part.13
	.quad	.LBB_END1_13-SolveCubic.__part.13
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	-1
	.quad	SolveCubic.__part.14            #   base address
	.quad	SolveCubic.__part.14-SolveCubic.__part.14
	.quad	.LBB_END1_14-SolveCubic.__part.14
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	-1
	.quad	SolveCubic.__part.15            #   base address
	.quad	SolveCubic.__part.15-SolveCubic.__part.15
	.quad	.LBB_END1_15-SolveCubic.__part.15
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	-1
	.quad	SolveCubic.__part.16            #   base address
	.quad	SolveCubic.__part.16-SolveCubic.__part.16
	.quad	.LBB_END1_16-SolveCubic.__part.16
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	-1
	.quad	SolveCubic.__part.17            #   base address
	.quad	SolveCubic.__part.17-SolveCubic.__part.17
	.quad	.Ltmp98-SolveCubic.__part.17
	.short	1                               # Loc expr size
	.byte	83                              # DW_OP_reg3
	.quad	.Ltmp98-SolveCubic.__part.17
	.quad	.LBB_END1_17-SolveCubic.__part.17
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	84                              # DW_OP_reg4
	.byte	159                             # DW_OP_stack_value
	.quad	0
	.quad	0
.Ldebug_loc19:
	.quad	-1
	.quad	SolveCubic.__part.1             #   base address
	.quad	.Ltmp80-SolveCubic.__part.1
	.quad	.LBB_END1_1-SolveCubic.__part.1
	.short	1                               # Loc expr size
	.byte	97                              # DW_OP_reg17
	.quad	-1
	.quad	SolveCubic.__part.2             #   base address
	.quad	SolveCubic.__part.2-SolveCubic.__part.2
	.quad	.Ltmp81-SolveCubic.__part.2
	.short	1                               # Loc expr size
	.byte	97                              # DW_OP_reg17
	.quad	-1
	.quad	SolveCubic.__part.5             #   base address
	.quad	SolveCubic.__part.5-SolveCubic.__part.5
	.quad	.Ltmp85-SolveCubic.__part.5
	.short	1                               # Loc expr size
	.byte	97                              # DW_OP_reg17
	.quad	0
	.quad	0
.Ldebug_loc20:
	.quad	-1
	.quad	SolveCubic.__part.10            #   base address
	.quad	.Ltmp90-SolveCubic.__part.10
	.quad	.LBB_END1_10-SolveCubic.__part.10
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	56                              # 56
	.quad	-1
	.quad	SolveCubic.__part.11            #   base address
	.quad	SolveCubic.__part.11-SolveCubic.__part.11
	.quad	.LBB_END1_11-SolveCubic.__part.11
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	56                              # 56
	.quad	-1
	.quad	SolveCubic.__part.12            #   base address
	.quad	SolveCubic.__part.12-SolveCubic.__part.12
	.quad	.LBB_END1_12-SolveCubic.__part.12
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	56                              # 56
	.quad	-1
	.quad	SolveCubic.__part.13            #   base address
	.quad	SolveCubic.__part.13-SolveCubic.__part.13
	.quad	.LBB_END1_13-SolveCubic.__part.13
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	56                              # 56
	.quad	-1
	.quad	SolveCubic.__part.14            #   base address
	.quad	SolveCubic.__part.14-SolveCubic.__part.14
	.quad	.LBB_END1_14-SolveCubic.__part.14
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	56                              # 56
	.quad	-1
	.quad	SolveCubic.__part.15            #   base address
	.quad	SolveCubic.__part.15-SolveCubic.__part.15
	.quad	.LBB_END1_15-SolveCubic.__part.15
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	56                              # 56
	.quad	-1
	.quad	SolveCubic.__part.16            #   base address
	.quad	SolveCubic.__part.16-SolveCubic.__part.16
	.quad	.LBB_END1_16-SolveCubic.__part.16
	.short	2                               # Loc expr size
	.byte	119                             # DW_OP_breg7
	.byte	56                              # 56
	.quad	0
	.quad	0
.Ldebug_loc21:
	.quad	-1
	.quad	.Lfunc_begin2                   #   base address
	.quad	.Ltmp99-.Lfunc_begin2
	.quad	.LBB_END2_0-.Lfunc_begin2
	.short	2                               # Loc expr size
	.byte	48                              # DW_OP_lit0
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	usqrt.__part.1                  #   base address
	.quad	usqrt.__part.1-usqrt.__part.1
	.quad	.Ltmp102-usqrt.__part.1
	.short	1                               # Loc expr size
	.byte	81                              # DW_OP_reg1
	.quad	.Ltmp105-usqrt.__part.1
	.quad	.LBB_END2_1-usqrt.__part.1
	.short	1                               # Loc expr size
	.byte	81                              # DW_OP_reg1
	.quad	-1
	.quad	usqrt.__part.2                  #   base address
	.quad	usqrt.__part.2-usqrt.__part.2
	.quad	.LBB_END2_2-usqrt.__part.2
	.short	1                               # Loc expr size
	.byte	81                              # DW_OP_reg1
	.quad	0
	.quad	0
.Ldebug_loc22:
	.quad	-1
	.quad	.Lfunc_begin2                   #   base address
	.quad	.Ltmp99-.Lfunc_begin2
	.quad	.LBB_END2_0-.Lfunc_begin2
	.short	2                               # Loc expr size
	.byte	48                              # DW_OP_lit0
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	usqrt.__part.1                  #   base address
	.quad	usqrt.__part.1-usqrt.__part.1
	.quad	.Ltmp101-usqrt.__part.1
	.short	1                               # Loc expr size
	.byte	88                              # DW_OP_reg8
	.quad	.Ltmp101-usqrt.__part.1
	.quad	.Ltmp105-usqrt.__part.1
	.short	1                               # Loc expr size
	.byte	89                              # DW_OP_reg9
	.quad	.Ltmp105-usqrt.__part.1
	.quad	.LBB_END2_1-usqrt.__part.1
	.short	1                               # Loc expr size
	.byte	88                              # DW_OP_reg8
	.quad	-1
	.quad	usqrt.__part.2                  #   base address
	.quad	usqrt.__part.2-usqrt.__part.2
	.quad	.LBB_END2_2-usqrt.__part.2
	.short	1                               # Loc expr size
	.byte	88                              # DW_OP_reg8
	.quad	0
	.quad	0
.Ldebug_loc23:
	.quad	-1
	.quad	.Lfunc_begin2                   #   base address
	.quad	.Ltmp99-.Lfunc_begin2
	.quad	.LBB_END2_0-.Lfunc_begin2
	.short	2                               # Loc expr size
	.byte	48                              # DW_OP_lit0
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	usqrt.__part.1                  #   base address
	.quad	.Ltmp103-usqrt.__part.1
	.quad	.Ltmp104-usqrt.__part.1
	.short	5                               # Loc expr size
	.byte	120                             # DW_OP_breg8
	.byte	0                               # 0
	.byte	49                              # DW_OP_lit1
	.byte	33                              # DW_OP_or
	.byte	159                             # DW_OP_stack_value
	.quad	0
	.quad	0
.Ldebug_loc24:
	.quad	-1
	.quad	.Lfunc_begin2                   #   base address
	.quad	.Ltmp99-.Lfunc_begin2
	.quad	.LBB_END2_0-.Lfunc_begin2
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	0                               # 0
	.byte	159                             # DW_OP_stack_value
	.quad	-1
	.quad	usqrt.__part.1                  #   base address
	.quad	usqrt.__part.1-usqrt.__part.1
	.quad	.Ltmp105-usqrt.__part.1
	.short	16                              # Loc expr size
	.byte	112                             # DW_OP_breg0
	.byte	0                               # 0
	.byte	16                              # DW_OP_constu
	.byte	255                             # 4294967295
	.byte	255                             # 
	.byte	255                             # 
	.byte	255                             # 
	.byte	15                              # 
	.byte	26                              # DW_OP_and
	.byte	17                              # DW_OP_consts
	.byte	32                              # 32
	.byte	28                              # DW_OP_minus
	.byte	17                              # DW_OP_consts
	.byte	127                             # -1
	.byte	27                              # DW_OP_div
	.byte	159                             # DW_OP_stack_value
	.quad	.Ltmp105-usqrt.__part.1
	.quad	.Ltmp106-usqrt.__part.1
	.short	19                              # Loc expr size
	.byte	112                             # DW_OP_breg0
	.byte	0                               # 0
	.byte	16                              # DW_OP_constu
	.byte	255                             # 4294967295
	.byte	255                             # 
	.byte	255                             # 
	.byte	255                             # 
	.byte	15                              # 
	.byte	26                              # DW_OP_and
	.byte	17                              # DW_OP_consts
	.byte	32                              # 32
	.byte	28                              # DW_OP_minus
	.byte	17                              # DW_OP_consts
	.byte	127                             # -1
	.byte	27                              # DW_OP_div
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	34                              # DW_OP_plus
	.byte	159                             # DW_OP_stack_value
	.quad	0
	.quad	0
.Ldebug_loc25:
	.quad	-1
	.quad	.Lfunc_begin3                   #   base address
	.quad	.Lfunc_begin3-.Lfunc_begin3
	.quad	.Ltmp107-.Lfunc_begin3
	.short	1                               # Loc expr size
	.byte	97                              # DW_OP_reg17
	.quad	.Ltmp107-.Lfunc_begin3
	.quad	.Lfunc_end3-.Lfunc_begin3
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	97                              # DW_OP_reg17
	.byte	159                             # DW_OP_stack_value
	.quad	0
	.quad	0
.Ldebug_loc26:
	.quad	-1
	.quad	.Lfunc_begin4                   #   base address
	.quad	.Lfunc_begin4-.Lfunc_begin4
	.quad	.Ltmp108-.Lfunc_begin4
	.short	1                               # Loc expr size
	.byte	97                              # DW_OP_reg17
	.quad	.Ltmp108-.Lfunc_begin4
	.quad	.Lfunc_end4-.Lfunc_begin4
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	97                              # DW_OP_reg17
	.byte	159                             # DW_OP_stack_value
	.quad	0
	.quad	0
	.section	.debug_abbrev,"",@progbits
	.byte	1                               # Abbreviation Code
	.byte	17                              # DW_TAG_compile_unit
	.byte	1                               # DW_CHILDREN_yes
	.byte	37                              # DW_AT_producer
	.byte	14                              # DW_FORM_strp
	.byte	19                              # DW_AT_language
	.byte	5                               # DW_FORM_data2
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	16                              # DW_AT_stmt_list
	.byte	23                              # DW_FORM_sec_offset
	.byte	27                              # DW_AT_comp_dir
	.byte	14                              # DW_FORM_strp
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	85                              # DW_AT_ranges
	.byte	23                              # DW_FORM_sec_offset
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	2                               # Abbreviation Code
	.byte	52                              # DW_TAG_variable
	.byte	0                               # DW_CHILDREN_no
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	3                               # Abbreviation Code
	.byte	1                               # DW_TAG_array_type
	.byte	1                               # DW_CHILDREN_yes
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	4                               # Abbreviation Code
	.byte	33                              # DW_TAG_subrange_type
	.byte	0                               # DW_CHILDREN_no
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	55                              # DW_AT_count
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	5                               # Abbreviation Code
	.byte	36                              # DW_TAG_base_type
	.byte	0                               # DW_CHILDREN_no
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	62                              # DW_AT_encoding
	.byte	11                              # DW_FORM_data1
	.byte	11                              # DW_AT_byte_size
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	6                               # Abbreviation Code
	.byte	36                              # DW_TAG_base_type
	.byte	0                               # DW_CHILDREN_no
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	11                              # DW_AT_byte_size
	.byte	11                              # DW_FORM_data1
	.byte	62                              # DW_AT_encoding
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	7                               # Abbreviation Code
	.byte	52                              # DW_TAG_variable
	.byte	0                               # DW_CHILDREN_no
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	2                               # DW_AT_location
	.byte	24                              # DW_FORM_exprloc
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	8                               # Abbreviation Code
	.byte	46                              # DW_TAG_subprogram
	.byte	1                               # DW_CHILDREN_yes
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	39                              # DW_AT_prototyped
	.byte	25                              # DW_FORM_flag_present
	.byte	63                              # DW_AT_external
	.byte	25                              # DW_FORM_flag_present
	.byte	32                              # DW_AT_inline
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	9                               # Abbreviation Code
	.byte	5                               # DW_TAG_formal_parameter
	.byte	0                               # DW_CHILDREN_no
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	10                              # Abbreviation Code
	.byte	52                              # DW_TAG_variable
	.byte	0                               # DW_CHILDREN_no
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	11                              # Abbreviation Code
	.byte	15                              # DW_TAG_pointer_type
	.byte	0                               # DW_CHILDREN_no
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	12                              # Abbreviation Code
	.byte	19                              # DW_TAG_structure_type
	.byte	1                               # DW_CHILDREN_yes
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	11                              # DW_AT_byte_size
	.byte	11                              # DW_FORM_data1
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	13                              # Abbreviation Code
	.byte	13                              # DW_TAG_member
	.byte	0                               # DW_CHILDREN_no
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	56                              # DW_AT_data_member_location
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	14                              # Abbreviation Code
	.byte	46                              # DW_TAG_subprogram
	.byte	1                               # DW_CHILDREN_yes
	.byte	85                              # DW_AT_ranges
	.byte	23                              # DW_FORM_sec_offset
	.byte	64                              # DW_AT_frame_base
	.byte	24                              # DW_FORM_exprloc
	.ascii	"\227B"                         # DW_AT_GNU_all_call_sites
	.byte	25                              # DW_FORM_flag_present
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	39                              # DW_AT_prototyped
	.byte	25                              # DW_FORM_flag_present
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	63                              # DW_AT_external
	.byte	25                              # DW_FORM_flag_present
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	15                              # Abbreviation Code
	.byte	52                              # DW_TAG_variable
	.byte	0                               # DW_CHILDREN_no
	.byte	2                               # DW_AT_location
	.byte	23                              # DW_FORM_sec_offset
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	16                              # Abbreviation Code
	.byte	52                              # DW_TAG_variable
	.byte	0                               # DW_CHILDREN_no
	.byte	28                              # DW_AT_const_value
	.byte	15                              # DW_FORM_udata
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	17                              # Abbreviation Code
	.byte	52                              # DW_TAG_variable
	.byte	0                               # DW_CHILDREN_no
	.byte	28                              # DW_AT_const_value
	.byte	13                              # DW_FORM_sdata
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	18                              # Abbreviation Code
	.byte	29                              # DW_TAG_inlined_subroutine
	.byte	1                               # DW_CHILDREN_yes
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	18                              # DW_AT_high_pc
	.byte	6                               # DW_FORM_data4
	.byte	88                              # DW_AT_call_file
	.byte	11                              # DW_FORM_data1
	.byte	89                              # DW_AT_call_line
	.byte	11                              # DW_FORM_data1
	.byte	87                              # DW_AT_call_column
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	19                              # Abbreviation Code
	.byte	5                               # DW_TAG_formal_parameter
	.byte	0                               # DW_CHILDREN_no
	.byte	28                              # DW_AT_const_value
	.byte	15                              # DW_FORM_udata
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	20                              # Abbreviation Code
	.byte	5                               # DW_TAG_formal_parameter
	.byte	0                               # DW_CHILDREN_no
	.byte	2                               # DW_AT_location
	.byte	24                              # DW_FORM_exprloc
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	21                              # Abbreviation Code
	.byte	52                              # DW_TAG_variable
	.byte	0                               # DW_CHILDREN_no
	.byte	28                              # DW_AT_const_value
	.byte	10                              # DW_FORM_block1
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	22                              # Abbreviation Code
	.byte	52                              # DW_TAG_variable
	.byte	0                               # DW_CHILDREN_no
	.byte	28                              # DW_AT_const_value
	.byte	15                              # DW_FORM_udata
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	23                              # Abbreviation Code
	.byte	52                              # DW_TAG_variable
	.byte	0                               # DW_CHILDREN_no
	.byte	2                               # DW_AT_location
	.byte	23                              # DW_FORM_sec_offset
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	24                              # Abbreviation Code
	.ascii	"\211\202\001"                  # DW_TAG_GNU_call_site
	.byte	0                               # DW_CHILDREN_no
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	25                              # Abbreviation Code
	.byte	46                              # DW_TAG_subprogram
	.byte	1                               # DW_CHILDREN_yes
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	5                               # DW_FORM_data2
	.byte	39                              # DW_AT_prototyped
	.byte	25                              # DW_FORM_flag_present
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	60                              # DW_AT_declaration
	.byte	25                              # DW_FORM_flag_present
	.byte	63                              # DW_AT_external
	.byte	25                              # DW_FORM_flag_present
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	26                              # Abbreviation Code
	.byte	5                               # DW_TAG_formal_parameter
	.byte	0                               # DW_CHILDREN_no
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	27                              # Abbreviation Code
	.byte	38                              # DW_TAG_const_type
	.byte	0                               # DW_CHILDREN_no
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	28                              # Abbreviation Code
	.byte	24                              # DW_TAG_unspecified_parameters
	.byte	0                               # DW_CHILDREN_no
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	29                              # Abbreviation Code
	.byte	55                              # DW_TAG_restrict_type
	.byte	0                               # DW_CHILDREN_no
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	30                              # Abbreviation Code
	.byte	46                              # DW_TAG_subprogram
	.byte	1                               # DW_CHILDREN_yes
	.byte	85                              # DW_AT_ranges
	.byte	23                              # DW_FORM_sec_offset
	.byte	64                              # DW_AT_frame_base
	.byte	24                              # DW_FORM_exprloc
	.ascii	"\227B"                         # DW_AT_GNU_all_call_sites
	.byte	25                              # DW_FORM_flag_present
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	31                              # Abbreviation Code
	.byte	5                               # DW_TAG_formal_parameter
	.byte	0                               # DW_CHILDREN_no
	.byte	2                               # DW_AT_location
	.byte	23                              # DW_FORM_sec_offset
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	32                              # Abbreviation Code
	.byte	52                              # DW_TAG_variable
	.byte	0                               # DW_CHILDREN_no
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	33                              # Abbreviation Code
	.byte	46                              # DW_TAG_subprogram
	.byte	1                               # DW_CHILDREN_yes
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	39                              # DW_AT_prototyped
	.byte	25                              # DW_FORM_flag_present
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	60                              # DW_AT_declaration
	.byte	25                              # DW_FORM_flag_present
	.byte	63                              # DW_AT_external
	.byte	25                              # DW_FORM_flag_present
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	34                              # Abbreviation Code
	.byte	46                              # DW_TAG_subprogram
	.byte	1                               # DW_CHILDREN_yes
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	18                              # DW_AT_high_pc
	.byte	6                               # DW_FORM_data4
	.byte	64                              # DW_AT_frame_base
	.byte	24                              # DW_FORM_exprloc
	.ascii	"\227B"                         # DW_AT_GNU_all_call_sites
	.byte	25                              # DW_FORM_flag_present
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	39                              # DW_AT_prototyped
	.byte	25                              # DW_FORM_flag_present
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	63                              # DW_AT_external
	.byte	25                              # DW_FORM_flag_present
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	35                              # Abbreviation Code
	.byte	5                               # DW_TAG_formal_parameter
	.byte	0                               # DW_CHILDREN_no
	.byte	2                               # DW_AT_location
	.byte	23                              # DW_FORM_sec_offset
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	0                               # EOM(3)
	.section	.debug_info,"",@progbits
.Lcu_begin0:
	.long	.Ldebug_info_end0-.Ldebug_info_start0 # Length of Unit
.Ldebug_info_start0:
	.short	4                               # DWARF version number
	.long	.debug_abbrev                   # Offset Into Abbrev. Section
	.byte	8                               # Address Size (in bytes)
	.byte	1                               # Abbrev [1] 0xb:0x8d5 DW_TAG_compile_unit
	.long	.Linfo_string0                  # DW_AT_producer
	.short	29                              # DW_AT_language
	.long	.Linfo_string1                  # DW_AT_name
	.long	.Lline_table_start0             # DW_AT_stmt_list
	.long	.Linfo_string2                  # DW_AT_comp_dir
	.quad	0                               # DW_AT_low_pc
	.long	.Ldebug_ranges3                 # DW_AT_ranges
	.byte	2                               # Abbrev [2] 0x2a:0x7 DW_TAG_variable
	.long	49                              # DW_AT_type
	.byte	1                               # DW_AT_decl_file
	.byte	21                              # DW_AT_decl_line
	.byte	3                               # Abbrev [3] 0x31:0xc DW_TAG_array_type
	.long	61                              # DW_AT_type
	.byte	4                               # Abbrev [4] 0x36:0x6 DW_TAG_subrange_type
	.long	68                              # DW_AT_type
	.byte	39                              # DW_AT_count
	.byte	0                               # End Of Children Mark
	.byte	5                               # Abbrev [5] 0x3d:0x7 DW_TAG_base_type
	.long	.Linfo_string3                  # DW_AT_name
	.byte	6                               # DW_AT_encoding
	.byte	1                               # DW_AT_byte_size
	.byte	6                               # Abbrev [6] 0x44:0x7 DW_TAG_base_type
	.long	.Linfo_string4                  # DW_AT_name
	.byte	8                               # DW_AT_byte_size
	.byte	7                               # DW_AT_encoding
	.byte	7                               # Abbrev [7] 0x4b:0x11 DW_TAG_variable
	.long	92                              # DW_AT_type
	.byte	1                               # DW_AT_decl_file
	.byte	24                              # DW_AT_decl_line
	.byte	9                               # DW_AT_location
	.byte	3
	.quad	.L.str.1
	.byte	3                               # Abbrev [3] 0x5c:0xc DW_TAG_array_type
	.long	61                              # DW_AT_type
	.byte	4                               # Abbrev [4] 0x61:0x6 DW_TAG_subrange_type
	.long	68                              # DW_AT_type
	.byte	11                              # DW_AT_count
	.byte	0                               # End Of Children Mark
	.byte	7                               # Abbrev [7] 0x68:0x11 DW_TAG_variable
	.long	121                             # DW_AT_type
	.byte	1                               # DW_AT_decl_file
	.byte	26                              # DW_AT_decl_line
	.byte	9                               # DW_AT_location
	.byte	3
	.quad	.L.str.2
	.byte	3                               # Abbrev [3] 0x79:0xc DW_TAG_array_type
	.long	61                              # DW_AT_type
	.byte	4                               # Abbrev [4] 0x7e:0x6 DW_TAG_subrange_type
	.long	68                              # DW_AT_type
	.byte	4                               # DW_AT_count
	.byte	0                               # End Of Children Mark
	.byte	2                               # Abbrev [2] 0x85:0x7 DW_TAG_variable
	.long	140                             # DW_AT_type
	.byte	1                               # DW_AT_decl_file
	.byte	27                              # DW_AT_decl_line
	.byte	3                               # Abbrev [3] 0x8c:0xc DW_TAG_array_type
	.long	61                              # DW_AT_type
	.byte	4                               # Abbrev [4] 0x91:0x6 DW_TAG_subrange_type
	.long	68                              # DW_AT_type
	.byte	2                               # DW_AT_count
	.byte	0                               # End Of Children Mark
	.byte	2                               # Abbrev [2] 0x98:0x7 DW_TAG_variable
	.long	159                             # DW_AT_type
	.byte	1                               # DW_AT_decl_file
	.byte	59                              # DW_AT_decl_line
	.byte	3                               # Abbrev [3] 0x9f:0xc DW_TAG_array_type
	.long	61                              # DW_AT_type
	.byte	4                               # Abbrev [4] 0xa4:0x6 DW_TAG_subrange_type
	.long	68                              # DW_AT_type
	.byte	41                              # DW_AT_count
	.byte	0                               # End Of Children Mark
	.byte	7                               # Abbrev [7] 0xab:0x11 DW_TAG_variable
	.long	188                             # DW_AT_type
	.byte	1                               # DW_AT_decl_file
	.byte	66                              # DW_AT_decl_line
	.byte	9                               # DW_AT_location
	.byte	3
	.quad	.L.str.5
	.byte	3                               # Abbrev [3] 0xbc:0xc DW_TAG_array_type
	.long	61                              # DW_AT_type
	.byte	4                               # Abbrev [4] 0xc1:0x6 DW_TAG_subrange_type
	.long	68                              # DW_AT_type
	.byte	17                              # DW_AT_count
	.byte	0                               # End Of Children Mark
	.byte	7                               # Abbrev [7] 0xc8:0x11 DW_TAG_variable
	.long	188                             # DW_AT_type
	.byte	1                               # DW_AT_decl_file
	.byte	71                              # DW_AT_decl_line
	.byte	9                               # DW_AT_location
	.byte	3
	.quad	.L.str.6
	.byte	2                               # Abbrev [2] 0xd9:0x7 DW_TAG_variable
	.long	224                             # DW_AT_type
	.byte	1                               # DW_AT_decl_file
	.byte	74                              # DW_AT_decl_line
	.byte	3                               # Abbrev [3] 0xe0:0xc DW_TAG_array_type
	.long	61                              # DW_AT_type
	.byte	4                               # Abbrev [4] 0xe5:0x6 DW_TAG_subrange_type
	.long	68                              # DW_AT_type
	.byte	40                              # DW_AT_count
	.byte	0                               # End Of Children Mark
	.byte	7                               # Abbrev [7] 0xec:0x11 DW_TAG_variable
	.long	253                             # DW_AT_type
	.byte	1                               # DW_AT_decl_file
	.byte	77                              # DW_AT_decl_line
	.byte	9                               # DW_AT_location
	.byte	3
	.quad	.L.str.8
	.byte	3                               # Abbrev [3] 0xfd:0xc DW_TAG_array_type
	.long	61                              # DW_AT_type
	.byte	4                               # Abbrev [4] 0x102:0x6 DW_TAG_subrange_type
	.long	68                              # DW_AT_type
	.byte	31                              # DW_AT_count
	.byte	0                               # End Of Children Mark
	.byte	2                               # Abbrev [2] 0x109:0x7 DW_TAG_variable
	.long	272                             # DW_AT_type
	.byte	1                               # DW_AT_decl_file
	.byte	78                              # DW_AT_decl_line
	.byte	3                               # Abbrev [3] 0x110:0xc DW_TAG_array_type
	.long	61                              # DW_AT_type
	.byte	4                               # Abbrev [4] 0x115:0x6 DW_TAG_subrange_type
	.long	68                              # DW_AT_type
	.byte	1                               # DW_AT_count
	.byte	0                               # End Of Children Mark
	.byte	7                               # Abbrev [7] 0x11c:0x11 DW_TAG_variable
	.long	253                             # DW_AT_type
	.byte	1                               # DW_AT_decl_file
	.byte	80                              # DW_AT_decl_line
	.byte	9                               # DW_AT_location
	.byte	3
	.quad	.L.str.10
	.byte	8                               # Abbrev [8] 0x12d:0x98 DW_TAG_subprogram
	.long	.Linfo_string5                  # DW_AT_name
	.byte	2                               # DW_AT_decl_file
	.byte	12                              # DW_AT_decl_line
                                        # DW_AT_prototyped
                                        # DW_AT_external
	.byte	1                               # DW_AT_inline
	.byte	9                               # Abbrev [9] 0x135:0xb DW_TAG_formal_parameter
	.long	.Linfo_string6                  # DW_AT_name
	.byte	2                               # DW_AT_decl_file
	.byte	12                              # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	9                               # Abbrev [9] 0x140:0xb DW_TAG_formal_parameter
	.long	.Linfo_string8                  # DW_AT_name
	.byte	2                               # DW_AT_decl_file
	.byte	13                              # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	9                               # Abbrev [9] 0x14b:0xb DW_TAG_formal_parameter
	.long	.Linfo_string9                  # DW_AT_name
	.byte	2                               # DW_AT_decl_file
	.byte	14                              # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	9                               # Abbrev [9] 0x156:0xb DW_TAG_formal_parameter
	.long	.Linfo_string10                 # DW_AT_name
	.byte	2                               # DW_AT_decl_file
	.byte	15                              # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	9                               # Abbrev [9] 0x161:0xb DW_TAG_formal_parameter
	.long	.Linfo_string11                 # DW_AT_name
	.byte	2                               # DW_AT_decl_file
	.byte	16                              # DW_AT_decl_line
	.long	460                             # DW_AT_type
	.byte	9                               # Abbrev [9] 0x16c:0xb DW_TAG_formal_parameter
	.long	.Linfo_string13                 # DW_AT_name
	.byte	2                               # DW_AT_decl_file
	.byte	17                              # DW_AT_decl_line
	.long	472                             # DW_AT_type
	.byte	10                              # Abbrev [10] 0x177:0xb DW_TAG_variable
	.long	.Linfo_string14                 # DW_AT_name
	.byte	2                               # DW_AT_decl_file
	.byte	19                              # DW_AT_decl_line
	.long	477                             # DW_AT_type
	.byte	10                              # Abbrev [10] 0x182:0xb DW_TAG_variable
	.long	.Linfo_string16                 # DW_AT_name
	.byte	2                               # DW_AT_decl_file
	.byte	19                              # DW_AT_decl_line
	.long	477                             # DW_AT_type
	.byte	10                              # Abbrev [10] 0x18d:0xb DW_TAG_variable
	.long	.Linfo_string17                 # DW_AT_name
	.byte	2                               # DW_AT_decl_file
	.byte	19                              # DW_AT_decl_line
	.long	477                             # DW_AT_type
	.byte	10                              # Abbrev [10] 0x198:0xb DW_TAG_variable
	.long	.Linfo_string18                 # DW_AT_name
	.byte	2                               # DW_AT_decl_file
	.byte	20                              # DW_AT_decl_line
	.long	477                             # DW_AT_type
	.byte	10                              # Abbrev [10] 0x1a3:0xb DW_TAG_variable
	.long	.Linfo_string19                 # DW_AT_name
	.byte	2                               # DW_AT_decl_file
	.byte	21                              # DW_AT_decl_line
	.long	477                             # DW_AT_type
	.byte	10                              # Abbrev [10] 0x1ae:0xb DW_TAG_variable
	.long	.Linfo_string20                 # DW_AT_name
	.byte	2                               # DW_AT_decl_file
	.byte	24                              # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	10                              # Abbrev [10] 0x1b9:0xb DW_TAG_variable
	.long	.Linfo_string21                 # DW_AT_name
	.byte	2                               # DW_AT_decl_file
	.byte	22                              # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	0                               # End Of Children Mark
	.byte	5                               # Abbrev [5] 0x1c5:0x7 DW_TAG_base_type
	.long	.Linfo_string7                  # DW_AT_name
	.byte	4                               # DW_AT_encoding
	.byte	8                               # DW_AT_byte_size
	.byte	11                              # Abbrev [11] 0x1cc:0x5 DW_TAG_pointer_type
	.long	465                             # DW_AT_type
	.byte	5                               # Abbrev [5] 0x1d1:0x7 DW_TAG_base_type
	.long	.Linfo_string12                 # DW_AT_name
	.byte	5                               # DW_AT_encoding
	.byte	4                               # DW_AT_byte_size
	.byte	11                              # Abbrev [11] 0x1d8:0x5 DW_TAG_pointer_type
	.long	453                             # DW_AT_type
	.byte	5                               # Abbrev [5] 0x1dd:0x7 DW_TAG_base_type
	.long	.Linfo_string15                 # DW_AT_name
	.byte	4                               # DW_AT_encoding
	.byte	16                              # DW_AT_byte_size
	.byte	8                               # Abbrev [8] 0x1e4:0x4b DW_TAG_subprogram
	.long	.Linfo_string22                 # DW_AT_name
	.byte	3                               # DW_AT_decl_file
	.byte	45                              # DW_AT_decl_line
                                        # DW_AT_prototyped
                                        # DW_AT_external
	.byte	1                               # DW_AT_inline
	.byte	9                               # Abbrev [9] 0x1ec:0xb DW_TAG_formal_parameter
	.long	.Linfo_string13                 # DW_AT_name
	.byte	3                               # DW_AT_decl_file
	.byte	45                              # DW_AT_decl_line
	.long	559                             # DW_AT_type
	.byte	9                               # Abbrev [9] 0x1f7:0xb DW_TAG_formal_parameter
	.long	.Linfo_string24                 # DW_AT_name
	.byte	3                               # DW_AT_decl_file
	.byte	45                              # DW_AT_decl_line
	.long	566                             # DW_AT_type
	.byte	10                              # Abbrev [10] 0x202:0xb DW_TAG_variable
	.long	.Linfo_string6                  # DW_AT_name
	.byte	3                               # DW_AT_decl_file
	.byte	47                              # DW_AT_decl_line
	.long	559                             # DW_AT_type
	.byte	10                              # Abbrev [10] 0x20d:0xb DW_TAG_variable
	.long	.Linfo_string29                 # DW_AT_name
	.byte	3                               # DW_AT_decl_file
	.byte	48                              # DW_AT_decl_line
	.long	559                             # DW_AT_type
	.byte	10                              # Abbrev [10] 0x218:0xb DW_TAG_variable
	.long	.Linfo_string30                 # DW_AT_name
	.byte	3                               # DW_AT_decl_file
	.byte	49                              # DW_AT_decl_line
	.long	559                             # DW_AT_type
	.byte	10                              # Abbrev [10] 0x223:0xb DW_TAG_variable
	.long	.Linfo_string31                 # DW_AT_name
	.byte	3                               # DW_AT_decl_file
	.byte	51                              # DW_AT_decl_line
	.long	465                             # DW_AT_type
	.byte	0                               # End Of Children Mark
	.byte	5                               # Abbrev [5] 0x22f:0x7 DW_TAG_base_type
	.long	.Linfo_string23                 # DW_AT_name
	.byte	7                               # DW_AT_encoding
	.byte	8                               # DW_AT_byte_size
	.byte	11                              # Abbrev [11] 0x236:0x5 DW_TAG_pointer_type
	.long	571                             # DW_AT_type
	.byte	12                              # Abbrev [12] 0x23b:0x21 DW_TAG_structure_type
	.long	.Linfo_string28                 # DW_AT_name
	.byte	8                               # DW_AT_byte_size
	.byte	4                               # DW_AT_decl_file
	.byte	67                              # DW_AT_decl_line
	.byte	13                              # Abbrev [13] 0x243:0xc DW_TAG_member
	.long	.Linfo_string25                 # DW_AT_name
	.long	604                             # DW_AT_type
	.byte	4                               # DW_AT_decl_file
	.byte	68                              # DW_AT_decl_line
	.byte	0                               # DW_AT_data_member_location
	.byte	13                              # Abbrev [13] 0x24f:0xc DW_TAG_member
	.long	.Linfo_string27                 # DW_AT_name
	.long	604                             # DW_AT_type
	.byte	4                               # DW_AT_decl_file
	.byte	69                              # DW_AT_decl_line
	.byte	4                               # DW_AT_data_member_location
	.byte	0                               # End Of Children Mark
	.byte	5                               # Abbrev [5] 0x25c:0x7 DW_TAG_base_type
	.long	.Linfo_string26                 # DW_AT_name
	.byte	7                               # DW_AT_encoding
	.byte	4                               # DW_AT_byte_size
	.byte	14                              # Abbrev [14] 0x263:0x46d DW_TAG_subprogram
	.long	.Ldebug_ranges0                 # DW_AT_ranges
	.byte	1                               # DW_AT_frame_base
	.byte	87
                                        # DW_AT_GNU_all_call_sites
	.long	.Linfo_string37                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	6                               # DW_AT_decl_line
                                        # DW_AT_prototyped
	.long	465                             # DW_AT_type
                                        # DW_AT_external
	.byte	15                              # Abbrev [15] 0x274:0xf DW_TAG_variable
	.long	.Ldebug_loc0                    # DW_AT_location
	.long	.Linfo_string13                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	12                              # DW_AT_decl_line
	.long	2252                            # DW_AT_type
	.byte	15                              # Abbrev [15] 0x283:0xf DW_TAG_variable
	.long	.Ldebug_loc1                    # DW_AT_location
	.long	.Linfo_string11                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	14                              # DW_AT_decl_line
	.long	465                             # DW_AT_type
	.byte	15                              # Abbrev [15] 0x292:0xf DW_TAG_variable
	.long	.Ldebug_loc2                    # DW_AT_location
	.long	.Linfo_string14                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	8                               # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	15                              # Abbrev [15] 0x2a1:0xf DW_TAG_variable
	.long	.Ldebug_loc3                    # DW_AT_location
	.long	.Linfo_string40                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	8                               # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	15                              # Abbrev [15] 0x2b0:0xf DW_TAG_variable
	.long	.Ldebug_loc4                    # DW_AT_location
	.long	.Linfo_string41                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	8                               # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	15                              # Abbrev [15] 0x2bf:0xf DW_TAG_variable
	.long	.Ldebug_loc5                    # DW_AT_location
	.long	.Linfo_string42                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	8                               # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	16                              # Abbrev [16] 0x2ce:0x14 DW_TAG_variable
	.ascii	"\200\200\200\200\200\200\200\370?" # DW_AT_const_value
	.long	.Linfo_string16                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	9                               # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	16                              # Abbrev [16] 0x2e2:0x15 DW_TAG_variable
	.ascii	"\200\200\200\200\200\200\200\211\300\001" # DW_AT_const_value
	.long	.Linfo_string43                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	9                               # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	16                              # Abbrev [16] 0x2f7:0x14 DW_TAG_variable
	.ascii	"\200\200\200\200\200\200\300\230@" # DW_AT_const_value
	.long	.Linfo_string44                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	9                               # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	16                              # Abbrev [16] 0x30b:0x15 DW_TAG_variable
	.ascii	"\200\200\200\200\200\200\200\237\300\001" # DW_AT_const_value
	.long	.Linfo_string45                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	9                               # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	16                              # Abbrev [16] 0x320:0x14 DW_TAG_variable
	.ascii	"\200\200\200\200\200\200\200\370?" # DW_AT_const_value
	.long	.Linfo_string17                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	10                              # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	16                              # Abbrev [16] 0x334:0x15 DW_TAG_variable
	.ascii	"\200\200\200\200\200\200\200\206\300\001" # DW_AT_const_value
	.long	.Linfo_string46                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	10                              # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	16                              # Abbrev [16] 0x349:0x14 DW_TAG_variable
	.ascii	"\200\200\200\200\200\200\200\233@" # DW_AT_const_value
	.long	.Linfo_string47                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	10                              # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	16                              # Abbrev [16] 0x35d:0x15 DW_TAG_variable
	.ascii	"\200\200\200\200\200\200\300\237\300\001" # DW_AT_const_value
	.long	.Linfo_string48                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	10                              # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	16                              # Abbrev [16] 0x372:0x14 DW_TAG_variable
	.ascii	"\200\200\200\200\200\200\200\370?" # DW_AT_const_value
	.long	.Linfo_string49                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	11                              # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	16                              # Abbrev [16] 0x386:0x15 DW_TAG_variable
	.ascii	"\346\314\231\263\346\314\331\225\300\001" # DW_AT_const_value
	.long	.Linfo_string50                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	11                              # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	16                              # Abbrev [16] 0x39b:0x14 DW_TAG_variable
	.ascii	"\200\200\200\200\200\200\200\370?" # DW_AT_const_value
	.long	.Linfo_string51                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	11                              # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	16                              # Abbrev [16] 0x3af:0x15 DW_TAG_variable
	.ascii	"\200\200\200\200\200\200\340\240\300\001" # DW_AT_const_value
	.long	.Linfo_string52                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	11                              # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	16                              # Abbrev [16] 0x3c4:0x10 DW_TAG_variable
	.ascii	"\351\202\264\377\003"          # DW_AT_const_value
	.long	.Linfo_string53                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	16                              # DW_AT_decl_line
	.long	559                             # DW_AT_type
	.byte	17                              # Abbrev [17] 0x3d4:0xc DW_TAG_variable
	.byte	0                               # DW_AT_const_value
	.long	.Linfo_string54                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	18                              # DW_AT_decl_line
	.long	2264                            # DW_AT_type
	.byte	15                              # Abbrev [15] 0x3e0:0xf DW_TAG_variable
	.long	.Ldebug_loc6                    # DW_AT_location
	.long	.Linfo_string31                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	15                              # DW_AT_decl_line
	.long	465                             # DW_AT_type
	.byte	15                              # Abbrev [15] 0x3ef:0xf DW_TAG_variable
	.long	.Ldebug_loc11                   # DW_AT_location
	.long	.Linfo_string24                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	17                              # DW_AT_decl_line
	.long	571                             # DW_AT_type
	.byte	15                              # Abbrev [15] 0x3fe:0xf DW_TAG_variable
	.long	.Ldebug_loc12                   # DW_AT_location
	.long	.Linfo_string56                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	13                              # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	18                              # Abbrev [18] 0x40d:0xbf DW_TAG_inlined_subroutine
	.long	301                             # DW_AT_abstract_origin
	.quad	.Ltmp2                          # DW_AT_low_pc
	.long	.Ltmp4-.Ltmp2                   # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	23                              # DW_AT_call_line
	.byte	3                               # DW_AT_call_column
	.byte	19                              # Abbrev [19] 0x421:0xe DW_TAG_formal_parameter
	.ascii	"\200\200\200\200\200\200\200\370?" # DW_AT_const_value
	.long	309                             # DW_AT_abstract_origin
	.byte	19                              # Abbrev [19] 0x42f:0xf DW_TAG_formal_parameter
	.ascii	"\200\200\200\200\200\200\300\222\300\001" # DW_AT_const_value
	.long	320                             # DW_AT_abstract_origin
	.byte	19                              # Abbrev [19] 0x43e:0xe DW_TAG_formal_parameter
	.ascii	"\200\200\200\200\200\200\200\240@" # DW_AT_const_value
	.long	331                             # DW_AT_abstract_origin
	.byte	19                              # Abbrev [19] 0x44c:0xf DW_TAG_formal_parameter
	.ascii	"\200\200\200\200\200\200\200\237\300\001" # DW_AT_const_value
	.long	342                             # DW_AT_abstract_origin
	.byte	20                              # Abbrev [20] 0x45b:0x9 DW_TAG_formal_parameter
	.byte	3                               # DW_AT_location
	.byte	145
	.byte	20
	.byte	159
	.long	353                             # DW_AT_abstract_origin
	.byte	20                              # Abbrev [20] 0x464:0x9 DW_TAG_formal_parameter
	.byte	3                               # DW_AT_location
	.byte	145
	.byte	48
	.byte	159
	.long	364                             # DW_AT_abstract_origin
	.byte	21                              # Abbrev [21] 0x46d:0x10 DW_TAG_variable
	.byte	10                              # DW_AT_const_value
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	168
	.byte	2
	.byte	192
	.long	375                             # DW_AT_abstract_origin
	.byte	21                              # Abbrev [21] 0x47d:0x10 DW_TAG_variable
	.byte	10                              # DW_AT_const_value
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	128
	.byte	4
	.byte	64
	.long	386                             # DW_AT_abstract_origin
	.byte	21                              # Abbrev [21] 0x48d:0x10 DW_TAG_variable
	.byte	10                              # DW_AT_const_value
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	240
	.byte	3
	.byte	192
	.long	397                             # DW_AT_abstract_origin
	.byte	21                              # Abbrev [21] 0x49d:0x10 DW_TAG_variable
	.byte	10                              # DW_AT_const_value
	.byte	171
	.byte	170
	.byte	170
	.byte	170
	.byte	170
	.byte	170
	.byte	170
	.byte	202
	.byte	255
	.byte	63
	.long	408                             # DW_AT_abstract_origin
	.byte	21                              # Abbrev [21] 0x4ad:0x10 DW_TAG_variable
	.byte	10                              # DW_AT_const_value
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	240
	.byte	255
	.byte	191
	.long	419                             # DW_AT_abstract_origin
	.byte	22                              # Abbrev [22] 0x4bd:0xe DW_TAG_variable
	.ascii	"\372\250\335\374\226\365\227\203@" # DW_AT_const_value
	.long	430                             # DW_AT_abstract_origin
	.byte	0                               # End Of Children Mark
	.byte	18                              # Abbrev [18] 0x4cc:0xbf DW_TAG_inlined_subroutine
	.long	301                             # DW_AT_abstract_origin
	.quad	.Ltmp10                         # DW_AT_low_pc
	.long	.Ltmp11-.Ltmp10                 # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	29                              # DW_AT_call_line
	.byte	3                               # DW_AT_call_column
	.byte	19                              # Abbrev [19] 0x4e0:0xe DW_TAG_formal_parameter
	.ascii	"\200\200\200\200\200\200\200\370?" # DW_AT_const_value
	.long	309                             # DW_AT_abstract_origin
	.byte	19                              # Abbrev [19] 0x4ee:0xf DW_TAG_formal_parameter
	.ascii	"\200\200\200\200\200\200\200\211\300\001" # DW_AT_const_value
	.long	320                             # DW_AT_abstract_origin
	.byte	19                              # Abbrev [19] 0x4fd:0xe DW_TAG_formal_parameter
	.ascii	"\200\200\200\200\200\200\300\230@" # DW_AT_const_value
	.long	331                             # DW_AT_abstract_origin
	.byte	19                              # Abbrev [19] 0x50b:0xf DW_TAG_formal_parameter
	.ascii	"\200\200\200\200\200\200\200\237\300\001" # DW_AT_const_value
	.long	342                             # DW_AT_abstract_origin
	.byte	20                              # Abbrev [20] 0x51a:0x9 DW_TAG_formal_parameter
	.byte	3                               # DW_AT_location
	.byte	145
	.byte	20
	.byte	159
	.long	353                             # DW_AT_abstract_origin
	.byte	20                              # Abbrev [20] 0x523:0x9 DW_TAG_formal_parameter
	.byte	3                               # DW_AT_location
	.byte	145
	.byte	48
	.byte	159
	.long	364                             # DW_AT_abstract_origin
	.byte	21                              # Abbrev [21] 0x52c:0x10 DW_TAG_variable
	.byte	10                              # DW_AT_const_value
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	144
	.byte	1
	.byte	192
	.long	375                             # DW_AT_abstract_origin
	.byte	21                              # Abbrev [21] 0x53c:0x10 DW_TAG_variable
	.byte	10                              # DW_AT_const_value
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	136
	.byte	3
	.byte	64
	.long	386                             # DW_AT_abstract_origin
	.byte	21                              # Abbrev [21] 0x54c:0x10 DW_TAG_variable
	.byte	10                              # DW_AT_const_value
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	240
	.byte	3
	.byte	192
	.long	397                             # DW_AT_abstract_origin
	.byte	21                              # Abbrev [21] 0x55c:0x10 DW_TAG_variable
	.byte	10                              # DW_AT_const_value
	.byte	171
	.byte	170
	.byte	170
	.byte	170
	.byte	170
	.byte	170
	.byte	170
	.byte	218
	.byte	0
	.byte	192
	.long	408                             # DW_AT_abstract_origin
	.byte	21                              # Abbrev [21] 0x56c:0x10 DW_TAG_variable
	.byte	10                              # DW_AT_const_value
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	180
	.byte	1
	.byte	192
	.long	419                             # DW_AT_abstract_origin
	.byte	22                              # Abbrev [22] 0x57c:0xe DW_TAG_variable
	.ascii	"\332\227\241\373\222\264\370\250@" # DW_AT_const_value
	.long	441                             # DW_AT_abstract_origin
	.byte	0                               # End Of Children Mark
	.byte	18                              # Abbrev [18] 0x58b:0x40 DW_TAG_inlined_subroutine
	.long	484                             # DW_AT_abstract_origin
	.quad	main.__part.13                  # DW_AT_low_pc
	.long	.LBB_END0_13-main.__part.13     # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	63                              # DW_AT_call_line
	.byte	7                               # DW_AT_call_column
	.byte	20                              # Abbrev [20] 0x59f:0x7 DW_TAG_formal_parameter
	.byte	1                               # DW_AT_location
	.byte	82
	.long	492                             # DW_AT_abstract_origin
	.byte	23                              # Abbrev [23] 0x5a6:0x9 DW_TAG_variable
	.long	.Ldebug_loc7                    # DW_AT_location
	.long	514                             # DW_AT_abstract_origin
	.byte	23                              # Abbrev [23] 0x5af:0x9 DW_TAG_variable
	.long	.Ldebug_loc8                    # DW_AT_location
	.long	525                             # DW_AT_abstract_origin
	.byte	23                              # Abbrev [23] 0x5b8:0x9 DW_TAG_variable
	.long	.Ldebug_loc9                    # DW_AT_location
	.long	536                             # DW_AT_abstract_origin
	.byte	23                              # Abbrev [23] 0x5c1:0x9 DW_TAG_variable
	.long	.Ldebug_loc10                   # DW_AT_location
	.long	547                             # DW_AT_abstract_origin
	.byte	0                               # End Of Children Mark
	.byte	24                              # Abbrev [24] 0x5cb:0xd DW_TAG_GNU_call_site
	.long	1744                            # DW_AT_abstract_origin
	.quad	.Ltmp1                          # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x5d8:0xd DW_TAG_GNU_call_site
	.long	1772                            # DW_AT_abstract_origin
	.quad	.Ltmp5                          # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x5e5:0xd DW_TAG_GNU_call_site
	.long	1772                            # DW_AT_abstract_origin
	.quad	.Ltmp7                          # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x5f2:0xd DW_TAG_GNU_call_site
	.long	1772                            # DW_AT_abstract_origin
	.quad	.Ltmp8                          # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x5ff:0xd DW_TAG_GNU_call_site
	.long	1772                            # DW_AT_abstract_origin
	.quad	.Ltmp9                          # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x60c:0xd DW_TAG_GNU_call_site
	.long	1772                            # DW_AT_abstract_origin
	.quad	.Ltmp12                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x619:0xd DW_TAG_GNU_call_site
	.long	1772                            # DW_AT_abstract_origin
	.quad	.Ltmp14                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x626:0xd DW_TAG_GNU_call_site
	.long	1772                            # DW_AT_abstract_origin
	.quad	.Ltmp16                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x633:0xd DW_TAG_GNU_call_site
	.long	1772                            # DW_AT_abstract_origin
	.quad	.Ltmp18                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x640:0xd DW_TAG_GNU_call_site
	.long	1772                            # DW_AT_abstract_origin
	.quad	.Ltmp20                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x64d:0xd DW_TAG_GNU_call_site
	.long	1772                            # DW_AT_abstract_origin
	.quad	.Ltmp22                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x65a:0xd DW_TAG_GNU_call_site
	.long	1796                            # DW_AT_abstract_origin
	.quad	.Ltmp39                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x667:0xd DW_TAG_GNU_call_site
	.long	1772                            # DW_AT_abstract_origin
	.quad	.Ltmp40                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x674:0xd DW_TAG_GNU_call_site
	.long	1772                            # DW_AT_abstract_origin
	.quad	.Ltmp42                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x681:0xd DW_TAG_GNU_call_site
	.long	1744                            # DW_AT_abstract_origin
	.quad	.Ltmp45                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x68e:0xd DW_TAG_GNU_call_site
	.long	1772                            # DW_AT_abstract_origin
	.quad	.Ltmp54                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x69b:0xd DW_TAG_GNU_call_site
	.long	1772                            # DW_AT_abstract_origin
	.quad	.Ltmp57                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x6a8:0xd DW_TAG_GNU_call_site
	.long	1744                            # DW_AT_abstract_origin
	.quad	.Ltmp58                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x6b5:0xd DW_TAG_GNU_call_site
	.long	1772                            # DW_AT_abstract_origin
	.quad	.Ltmp61                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x6c2:0xd DW_TAG_GNU_call_site
	.long	1772                            # DW_AT_abstract_origin
	.quad	.Ltmp67                         # DW_AT_low_pc
	.byte	0                               # End Of Children Mark
	.byte	25                              # Abbrev [25] 0x6d0:0x12 DW_TAG_subprogram
	.long	.Linfo_string32                 # DW_AT_name
	.byte	5                               # DW_AT_decl_file
	.short	638                             # DW_AT_decl_line
                                        # DW_AT_prototyped
	.long	465                             # DW_AT_type
                                        # DW_AT_declaration
                                        # DW_AT_external
	.byte	26                              # Abbrev [26] 0x6dc:0x5 DW_TAG_formal_parameter
	.long	1762                            # DW_AT_type
	.byte	0                               # End Of Children Mark
	.byte	11                              # Abbrev [11] 0x6e2:0x5 DW_TAG_pointer_type
	.long	1767                            # DW_AT_type
	.byte	27                              # Abbrev [27] 0x6e7:0x5 DW_TAG_const_type
	.long	61                              # DW_AT_type
	.byte	25                              # Abbrev [25] 0x6ec:0x13 DW_TAG_subprogram
	.long	.Linfo_string33                 # DW_AT_name
	.byte	5                               # DW_AT_decl_file
	.short	332                             # DW_AT_decl_line
                                        # DW_AT_prototyped
	.long	465                             # DW_AT_type
                                        # DW_AT_declaration
                                        # DW_AT_external
	.byte	26                              # Abbrev [26] 0x6f8:0x5 DW_TAG_formal_parameter
	.long	1791                            # DW_AT_type
	.byte	28                              # Abbrev [28] 0x6fd:0x1 DW_TAG_unspecified_parameters
	.byte	0                               # End Of Children Mark
	.byte	29                              # Abbrev [29] 0x6ff:0x5 DW_TAG_restrict_type
	.long	1762                            # DW_AT_type
	.byte	30                              # Abbrev [30] 0x704:0xef DW_TAG_subprogram
	.long	.Ldebug_ranges1                 # DW_AT_ranges
	.byte	1                               # DW_AT_frame_base
	.byte	87
                                        # DW_AT_GNU_all_call_sites
	.long	301                             # DW_AT_abstract_origin
	.byte	31                              # Abbrev [31] 0x70f:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc13                   # DW_AT_location
	.long	309                             # DW_AT_abstract_origin
	.byte	31                              # Abbrev [31] 0x718:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc14                   # DW_AT_location
	.long	320                             # DW_AT_abstract_origin
	.byte	31                              # Abbrev [31] 0x721:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc15                   # DW_AT_location
	.long	331                             # DW_AT_abstract_origin
	.byte	31                              # Abbrev [31] 0x72a:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc16                   # DW_AT_location
	.long	342                             # DW_AT_abstract_origin
	.byte	31                              # Abbrev [31] 0x733:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc17                   # DW_AT_location
	.long	353                             # DW_AT_abstract_origin
	.byte	31                              # Abbrev [31] 0x73c:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc18                   # DW_AT_location
	.long	364                             # DW_AT_abstract_origin
	.byte	23                              # Abbrev [23] 0x745:0x9 DW_TAG_variable
	.long	.Ldebug_loc19                   # DW_AT_location
	.long	441                             # DW_AT_abstract_origin
	.byte	23                              # Abbrev [23] 0x74e:0x9 DW_TAG_variable
	.long	.Ldebug_loc20                   # DW_AT_location
	.long	430                             # DW_AT_abstract_origin
	.byte	32                              # Abbrev [32] 0x757:0x5 DW_TAG_variable
	.long	375                             # DW_AT_abstract_origin
	.byte	32                              # Abbrev [32] 0x75c:0x5 DW_TAG_variable
	.long	386                             # DW_AT_abstract_origin
	.byte	32                              # Abbrev [32] 0x761:0x5 DW_TAG_variable
	.long	397                             # DW_AT_abstract_origin
	.byte	32                              # Abbrev [32] 0x766:0x5 DW_TAG_variable
	.long	408                             # DW_AT_abstract_origin
	.byte	32                              # Abbrev [32] 0x76b:0x5 DW_TAG_variable
	.long	419                             # DW_AT_abstract_origin
	.byte	24                              # Abbrev [24] 0x770:0xd DW_TAG_GNU_call_site
	.long	2035                            # DW_AT_abstract_origin
	.quad	.Ltmp85                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x77d:0xd DW_TAG_GNU_call_site
	.long	2052                            # DW_AT_abstract_origin
	.quad	.Ltmp86                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x78a:0xd DW_TAG_GNU_call_site
	.long	2035                            # DW_AT_abstract_origin
	.quad	.Ltmp88                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x797:0xd DW_TAG_GNU_call_site
	.long	2074                            # DW_AT_abstract_origin
	.quad	.Ltmp89                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x7a4:0xd DW_TAG_GNU_call_site
	.long	2035                            # DW_AT_abstract_origin
	.quad	.Ltmp91                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x7b1:0xd DW_TAG_GNU_call_site
	.long	2091                            # DW_AT_abstract_origin
	.quad	.Ltmp92                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x7be:0xd DW_TAG_GNU_call_site
	.long	2035                            # DW_AT_abstract_origin
	.quad	.Ltmp93                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x7cb:0xd DW_TAG_GNU_call_site
	.long	2091                            # DW_AT_abstract_origin
	.quad	.Ltmp94                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x7d8:0xd DW_TAG_GNU_call_site
	.long	2035                            # DW_AT_abstract_origin
	.quad	.Ltmp95                         # DW_AT_low_pc
	.byte	24                              # Abbrev [24] 0x7e5:0xd DW_TAG_GNU_call_site
	.long	2091                            # DW_AT_abstract_origin
	.quad	.Ltmp96                         # DW_AT_low_pc
	.byte	0                               # End Of Children Mark
	.byte	33                              # Abbrev [33] 0x7f3:0x11 DW_TAG_subprogram
	.long	.Linfo_string25                 # DW_AT_name
	.byte	6                               # DW_AT_decl_file
	.byte	143                             # DW_AT_decl_line
                                        # DW_AT_prototyped
	.long	453                             # DW_AT_type
                                        # DW_AT_declaration
                                        # DW_AT_external
	.byte	26                              # Abbrev [26] 0x7fe:0x5 DW_TAG_formal_parameter
	.long	453                             # DW_AT_type
	.byte	0                               # End Of Children Mark
	.byte	33                              # Abbrev [33] 0x804:0x16 DW_TAG_subprogram
	.long	.Linfo_string34                 # DW_AT_name
	.byte	6                               # DW_AT_decl_file
	.byte	140                             # DW_AT_decl_line
                                        # DW_AT_prototyped
	.long	453                             # DW_AT_type
                                        # DW_AT_declaration
                                        # DW_AT_external
	.byte	26                              # Abbrev [26] 0x80f:0x5 DW_TAG_formal_parameter
	.long	453                             # DW_AT_type
	.byte	26                              # Abbrev [26] 0x814:0x5 DW_TAG_formal_parameter
	.long	453                             # DW_AT_type
	.byte	0                               # End Of Children Mark
	.byte	33                              # Abbrev [33] 0x81a:0x11 DW_TAG_subprogram
	.long	.Linfo_string35                 # DW_AT_name
	.byte	6                               # DW_AT_decl_file
	.byte	53                              # DW_AT_decl_line
                                        # DW_AT_prototyped
	.long	453                             # DW_AT_type
                                        # DW_AT_declaration
                                        # DW_AT_external
	.byte	26                              # Abbrev [26] 0x825:0x5 DW_TAG_formal_parameter
	.long	453                             # DW_AT_type
	.byte	0                               # End Of Children Mark
	.byte	33                              # Abbrev [33] 0x82b:0x11 DW_TAG_subprogram
	.long	.Linfo_string36                 # DW_AT_name
	.byte	6                               # DW_AT_decl_file
	.byte	62                              # DW_AT_decl_line
                                        # DW_AT_prototyped
	.long	453                             # DW_AT_type
                                        # DW_AT_declaration
                                        # DW_AT_external
	.byte	26                              # Abbrev [26] 0x836:0x5 DW_TAG_formal_parameter
	.long	453                             # DW_AT_type
	.byte	0                               # End Of Children Mark
	.byte	30                              # Abbrev [30] 0x83c:0x3e DW_TAG_subprogram
	.long	.Ldebug_ranges2                 # DW_AT_ranges
	.byte	1                               # DW_AT_frame_base
	.byte	87
                                        # DW_AT_GNU_all_call_sites
	.long	484                             # DW_AT_abstract_origin
	.byte	20                              # Abbrev [20] 0x847:0x7 DW_TAG_formal_parameter
	.byte	1                               # DW_AT_location
	.byte	85
	.long	492                             # DW_AT_abstract_origin
	.byte	20                              # Abbrev [20] 0x84e:0x7 DW_TAG_formal_parameter
	.byte	1                               # DW_AT_location
	.byte	84
	.long	503                             # DW_AT_abstract_origin
	.byte	23                              # Abbrev [23] 0x855:0x9 DW_TAG_variable
	.long	.Ldebug_loc21                   # DW_AT_location
	.long	514                             # DW_AT_abstract_origin
	.byte	23                              # Abbrev [23] 0x85e:0x9 DW_TAG_variable
	.long	.Ldebug_loc22                   # DW_AT_location
	.long	525                             # DW_AT_abstract_origin
	.byte	23                              # Abbrev [23] 0x867:0x9 DW_TAG_variable
	.long	.Ldebug_loc23                   # DW_AT_location
	.long	536                             # DW_AT_abstract_origin
	.byte	23                              # Abbrev [23] 0x870:0x9 DW_TAG_variable
	.long	.Ldebug_loc24                   # DW_AT_location
	.long	547                             # DW_AT_abstract_origin
	.byte	0                               # End Of Children Mark
	.byte	34                              # Abbrev [34] 0x87a:0x29 DW_TAG_subprogram
	.quad	.Lfunc_begin3                   # DW_AT_low_pc
	.long	.Lfunc_end3-.Lfunc_begin3       # DW_AT_high_pc
	.byte	1                               # DW_AT_frame_base
	.byte	87
                                        # DW_AT_GNU_all_call_sites
	.long	.Linfo_string38                 # DW_AT_name
	.byte	7                               # DW_AT_decl_file
	.byte	13                              # DW_AT_decl_line
                                        # DW_AT_prototyped
	.long	453                             # DW_AT_type
                                        # DW_AT_external
	.byte	35                              # Abbrev [35] 0x893:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc25                   # DW_AT_location
	.long	.Linfo_string57                 # DW_AT_name
	.byte	7                               # DW_AT_decl_file
	.byte	13                              # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	0                               # End Of Children Mark
	.byte	34                              # Abbrev [34] 0x8a3:0x29 DW_TAG_subprogram
	.quad	.Lfunc_begin4                   # DW_AT_low_pc
	.long	.Lfunc_end4-.Lfunc_begin4       # DW_AT_high_pc
	.byte	1                               # DW_AT_frame_base
	.byte	87
                                        # DW_AT_GNU_all_call_sites
	.long	.Linfo_string39                 # DW_AT_name
	.byte	7                               # DW_AT_decl_file
	.byte	18                              # DW_AT_decl_line
                                        # DW_AT_prototyped
	.long	453                             # DW_AT_type
                                        # DW_AT_external
	.byte	35                              # Abbrev [35] 0x8bc:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc26                   # DW_AT_location
	.long	.Linfo_string58                 # DW_AT_name
	.byte	7                               # DW_AT_decl_file
	.byte	18                              # DW_AT_decl_line
	.long	453                             # DW_AT_type
	.byte	0                               # End Of Children Mark
	.byte	3                               # Abbrev [3] 0x8cc:0xc DW_TAG_array_type
	.long	453                             # DW_AT_type
	.byte	4                               # Abbrev [4] 0x8d1:0x6 DW_TAG_subrange_type
	.long	68                              # DW_AT_type
	.byte	3                               # DW_AT_count
	.byte	0                               # End Of Children Mark
	.byte	5                               # Abbrev [5] 0x8d8:0x7 DW_TAG_base_type
	.long	.Linfo_string55                 # DW_AT_name
	.byte	5                               # DW_AT_encoding
	.byte	8                               # DW_AT_byte_size
	.byte	0                               # End Of Children Mark
.Ldebug_info_end0:
	.section	.debug_ranges,"",@progbits
.Ldebug_ranges0:
	.quad	.Lfunc_begin0
	.quad	.Lfunc_end0
	.quad	main.__part.1
	.quad	.LBB_END0_1
	.quad	main.__part.2
	.quad	.LBB_END0_2
	.quad	main.__part.3
	.quad	.LBB_END0_3
	.quad	main.__part.4
	.quad	.LBB_END0_4
	.quad	main.__part.5
	.quad	.LBB_END0_5
	.quad	main.__part.6
	.quad	.LBB_END0_6
	.quad	main.__part.7
	.quad	.LBB_END0_7
	.quad	main.__part.8
	.quad	.LBB_END0_8
	.quad	main.__part.9
	.quad	.LBB_END0_9
	.quad	main.__part.10
	.quad	.LBB_END0_10
	.quad	main.__part.11
	.quad	.LBB_END0_11
	.quad	main.__part.12
	.quad	.LBB_END0_12
	.quad	main.__part.13
	.quad	.LBB_END0_13
	.quad	main.__part.14
	.quad	.LBB_END0_14
	.quad	main.__part.15
	.quad	.LBB_END0_15
	.quad	main.__part.16
	.quad	.LBB_END0_16
	.quad	main.__part.17
	.quad	.LBB_END0_17
	.quad	main.__part.18
	.quad	.LBB_END0_18
	.quad	main.__part.19
	.quad	.LBB_END0_19
	.quad	0
	.quad	0
.Ldebug_ranges1:
	.quad	.Lfunc_begin1
	.quad	.Lfunc_end1
	.quad	SolveCubic.__part.1
	.quad	.LBB_END1_1
	.quad	SolveCubic.__part.2
	.quad	.LBB_END1_2
	.quad	SolveCubic.__part.3
	.quad	.LBB_END1_3
	.quad	SolveCubic.__part.4
	.quad	.LBB_END1_4
	.quad	SolveCubic.__part.5
	.quad	.LBB_END1_5
	.quad	SolveCubic.__part.6
	.quad	.LBB_END1_6
	.quad	SolveCubic.__part.7
	.quad	.LBB_END1_7
	.quad	SolveCubic.__part.8
	.quad	.LBB_END1_8
	.quad	SolveCubic.__part.9
	.quad	.LBB_END1_9
	.quad	SolveCubic.__part.10
	.quad	.LBB_END1_10
	.quad	SolveCubic.__part.11
	.quad	.LBB_END1_11
	.quad	SolveCubic.__part.12
	.quad	.LBB_END1_12
	.quad	SolveCubic.__part.13
	.quad	.LBB_END1_13
	.quad	SolveCubic.__part.14
	.quad	.LBB_END1_14
	.quad	SolveCubic.__part.15
	.quad	.LBB_END1_15
	.quad	SolveCubic.__part.16
	.quad	.LBB_END1_16
	.quad	SolveCubic.__part.17
	.quad	.LBB_END1_17
	.quad	0
	.quad	0
.Ldebug_ranges2:
	.quad	.Lfunc_begin2
	.quad	.Lfunc_end2
	.quad	usqrt.__part.1
	.quad	.LBB_END2_1
	.quad	usqrt.__part.2
	.quad	.LBB_END2_2
	.quad	0
	.quad	0
.Ldebug_ranges3:
	.quad	.Lfunc_begin0
	.quad	.Lfunc_end0
	.quad	main.__part.1
	.quad	.LBB_END0_1
	.quad	main.__part.2
	.quad	.LBB_END0_2
	.quad	main.__part.3
	.quad	.LBB_END0_3
	.quad	main.__part.4
	.quad	.LBB_END0_4
	.quad	main.__part.5
	.quad	.LBB_END0_5
	.quad	main.__part.6
	.quad	.LBB_END0_6
	.quad	main.__part.7
	.quad	.LBB_END0_7
	.quad	main.__part.8
	.quad	.LBB_END0_8
	.quad	main.__part.9
	.quad	.LBB_END0_9
	.quad	main.__part.10
	.quad	.LBB_END0_10
	.quad	main.__part.11
	.quad	.LBB_END0_11
	.quad	main.__part.12
	.quad	.LBB_END0_12
	.quad	main.__part.13
	.quad	.LBB_END0_13
	.quad	main.__part.14
	.quad	.LBB_END0_14
	.quad	main.__part.15
	.quad	.LBB_END0_15
	.quad	main.__part.16
	.quad	.LBB_END0_16
	.quad	main.__part.17
	.quad	.LBB_END0_17
	.quad	main.__part.18
	.quad	.LBB_END0_18
	.quad	main.__part.19
	.quad	.LBB_END0_19
	.quad	.Lfunc_begin1
	.quad	.Lfunc_end1
	.quad	SolveCubic.__part.1
	.quad	.LBB_END1_1
	.quad	SolveCubic.__part.2
	.quad	.LBB_END1_2
	.quad	SolveCubic.__part.3
	.quad	.LBB_END1_3
	.quad	SolveCubic.__part.4
	.quad	.LBB_END1_4
	.quad	SolveCubic.__part.5
	.quad	.LBB_END1_5
	.quad	SolveCubic.__part.6
	.quad	.LBB_END1_6
	.quad	SolveCubic.__part.7
	.quad	.LBB_END1_7
	.quad	SolveCubic.__part.8
	.quad	.LBB_END1_8
	.quad	SolveCubic.__part.9
	.quad	.LBB_END1_9
	.quad	SolveCubic.__part.10
	.quad	.LBB_END1_10
	.quad	SolveCubic.__part.11
	.quad	.LBB_END1_11
	.quad	SolveCubic.__part.12
	.quad	.LBB_END1_12
	.quad	SolveCubic.__part.13
	.quad	.LBB_END1_13
	.quad	SolveCubic.__part.14
	.quad	.LBB_END1_14
	.quad	SolveCubic.__part.15
	.quad	.LBB_END1_15
	.quad	SolveCubic.__part.16
	.quad	.LBB_END1_16
	.quad	SolveCubic.__part.17
	.quad	.LBB_END1_17
	.quad	.Lfunc_begin2
	.quad	.Lfunc_end2
	.quad	usqrt.__part.1
	.quad	.LBB_END2_1
	.quad	usqrt.__part.2
	.quad	.LBB_END2_2
	.quad	.Lfunc_begin3
	.quad	.Lfunc_end3
	.quad	.Lfunc_begin4
	.quad	.Lfunc_end4
	.quad	0
	.quad	0
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"clang version 22.0.0git (https://github.com/llvm/llvm-project.git b79f4eb6b79dde33d34488a38e571ee65010ac1f)" # string offset=0
.Linfo_string1:
	.asciz	"-"                             # string offset=108
.Linfo_string2:
	.asciz	"/projects/lyang28/rmengle/fast-compiler-level-recovery" # string offset=110
.Linfo_string3:
	.asciz	"char"                          # string offset=165
.Linfo_string4:
	.asciz	"__ARRAY_SIZE_TYPE__"           # string offset=170
.Linfo_string5:
	.asciz	"SolveCubic"                    # string offset=190
.Linfo_string6:
	.asciz	"a"                             # string offset=201
.Linfo_string7:
	.asciz	"double"                        # string offset=203
.Linfo_string8:
	.asciz	"b"                             # string offset=210
.Linfo_string9:
	.asciz	"c"                             # string offset=212
.Linfo_string10:
	.asciz	"d"                             # string offset=214
.Linfo_string11:
	.asciz	"solutions"                     # string offset=216
.Linfo_string12:
	.asciz	"int"                           # string offset=226
.Linfo_string13:
	.asciz	"x"                             # string offset=230
.Linfo_string14:
	.asciz	"a1"                            # string offset=232
.Linfo_string15:
	.asciz	"long double"                   # string offset=235
.Linfo_string16:
	.asciz	"a2"                            # string offset=247
.Linfo_string17:
	.asciz	"a3"                            # string offset=250
.Linfo_string18:
	.asciz	"Q"                             # string offset=253
.Linfo_string19:
	.asciz	"R"                             # string offset=255
.Linfo_string20:
	.asciz	"theta"                         # string offset=257
.Linfo_string21:
	.asciz	"R2_Q3"                         # string offset=263
.Linfo_string22:
	.asciz	"usqrt"                         # string offset=269
.Linfo_string23:
	.asciz	"unsigned long"                 # string offset=275
.Linfo_string24:
	.asciz	"q"                             # string offset=289
.Linfo_string25:
	.asciz	"sqrt"                          # string offset=291
.Linfo_string26:
	.asciz	"unsigned int"                  # string offset=296
.Linfo_string27:
	.asciz	"frac"                          # string offset=309
.Linfo_string28:
	.asciz	"int_sqrt"                      # string offset=314
.Linfo_string29:
	.asciz	"r"                             # string offset=323
.Linfo_string30:
	.asciz	"e"                             # string offset=325
.Linfo_string31:
	.asciz	"i"                             # string offset=327
.Linfo_string32:
	.asciz	"puts"                          # string offset=329
.Linfo_string33:
	.asciz	"printf"                        # string offset=334
.Linfo_string34:
	.asciz	"pow"                           # string offset=341
.Linfo_string35:
	.asciz	"acos"                          # string offset=345
.Linfo_string36:
	.asciz	"cos"                           # string offset=350
.Linfo_string37:
	.asciz	"main"                          # string offset=354
.Linfo_string38:
	.asciz	"rad2deg"                       # string offset=359
.Linfo_string39:
	.asciz	"deg2rad"                       # string offset=367
.Linfo_string40:
	.asciz	"b1"                            # string offset=375
.Linfo_string41:
	.asciz	"c1"                            # string offset=378
.Linfo_string42:
	.asciz	"d1"                            # string offset=381
.Linfo_string43:
	.asciz	"b2"                            # string offset=384
.Linfo_string44:
	.asciz	"c2"                            # string offset=387
.Linfo_string45:
	.asciz	"d2"                            # string offset=390
.Linfo_string46:
	.asciz	"b3"                            # string offset=393
.Linfo_string47:
	.asciz	"c3"                            # string offset=396
.Linfo_string48:
	.asciz	"d3"                            # string offset=399
.Linfo_string49:
	.asciz	"a4"                            # string offset=402
.Linfo_string50:
	.asciz	"b4"                            # string offset=405
.Linfo_string51:
	.asciz	"c4"                            # string offset=408
.Linfo_string52:
	.asciz	"d4"                            # string offset=411
.Linfo_string53:
	.asciz	"l"                             # string offset=414
.Linfo_string54:
	.asciz	"n"                             # string offset=416
.Linfo_string55:
	.asciz	"long"                          # string offset=418
.Linfo_string56:
	.asciz	"X"                             # string offset=423
.Linfo_string57:
	.asciz	"rad"                           # string offset=425
.Linfo_string58:
	.asciz	"deg"                           # string offset=429
	.ident	"clang version 22.0.0git (https://github.com/llvm/llvm-project.git b79f4eb6b79dde33d34488a38e571ee65010ac1f)"
	.section	".note.GNU-stack","",@progbits
	.section	.debug_line,"",@progbits
.Lline_table_start0:
