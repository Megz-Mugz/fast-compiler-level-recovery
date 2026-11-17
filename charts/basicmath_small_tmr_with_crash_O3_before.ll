; ModuleID = '/scratch/rmengle/fast-compiler-level-recovery-experiments/basicmath_small_tmr_with_crash_O3_before-20261117T200059Z/llfi/program-llfi_index.ll'
source_filename = "-"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@.str.1 = private unnamed_addr constant [11 x i8] c"Solutions:\00", align 1
@.str.2 = private unnamed_addr constant [4 x i8] c" %f\00", align 1
@.str.5 = private unnamed_addr constant [17 x i8] c"sqrt(%3d) = %2d\0A\00", align 1
@.str.6 = private unnamed_addr constant [17 x i8] c"\0Asqrt(%lX) = %X\0A\00", align 1
@.str.8 = private unnamed_addr constant [31 x i8] c"%3.0f degrees = %.12f radians\0A\00", align 1
@.str.10 = private unnamed_addr constant [31 x i8] c"%.12f radians = %3.0f degrees\0A\00", align 1
@str = private unnamed_addr constant [38 x i8] c"********* CUBIC FUNCTIONS ***********\00", align 1
@str.11 = private unnamed_addr constant [40 x i8] c"********* INTEGER SQR ROOTS ***********\00", align 1
@str.12 = private unnamed_addr constant [39 x i8] c"********* ANGLE CONVERSION ***********\00", align 1

; Function Attrs: nofree nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
for.body8:
  %x = alloca [3 x double], align 16, !llfi_index !5
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str), !llfi_index !6
  %arrayidx49.i = getelementptr inbounds nuw i8, ptr %x, i64 8, !llfi_index !7
  %arrayidx49.i_tmr_1 = getelementptr inbounds nuw i8, ptr %x, i64 8, !llfi_index !8
  %arrayidx49.i_tmr_2 = getelementptr inbounds nuw i8, ptr %x, i64 8, !llfi_index !9
  %arrayidx63.i = getelementptr inbounds nuw i8, ptr %x, i64 16, !llfi_index !10
  %arrayidx63.i_tmr_1 = getelementptr inbounds nuw i8, ptr %x, i64 16, !llfi_index !11
  %arrayidx63.i_tmr_2 = getelementptr inbounds nuw i8, ptr %x, i64 16, !llfi_index !12
  %tmr.compare.orig.copy1 = icmp eq ptr %arrayidx63.i, %arrayidx63.i_tmr_1, !llfi_index !13
  %tmr.compare.orig.copy2 = icmp eq ptr %arrayidx63.i, %arrayidx63.i_tmr_2, !llfi_index !14
  %tmr.compare.copies = icmp eq ptr %arrayidx63.i_tmr_1, %arrayidx63.i_tmr_2, !llfi_index !15
  %tmr.original.majority = or i1 %tmr.compare.orig.copy1, %tmr.compare.orig.copy2, !llfi_index !16
  %tmr.any.majority = or i1 %tmr.original.majority, %tmr.compare.copies, !llfi_index !17
  br i1 %tmr.any.majority, label %1, label %0, !llfi_index !18

0:                                                ; preds = %for.body8
  call void @llvm.trap(), !llfi_index !19
  unreachable, !llfi_index !20

1:                                                ; preds = %for.body8
  %tmr.voted = select i1 %tmr.original.majority, ptr %arrayidx63.i, ptr %arrayidx63.i_tmr_1, !llfi_index !21
  store double 0x4004000000000001, ptr %tmr.voted, align 16, !tbaa !22, !llfi_index !26
  %call1 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1), !llfi_index !27
  %call2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef 2.000000e+00), !llfi_index !28
  %call2.1 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef 6.000000e+00), !llfi_index !29
  %call2.2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef 0x4004000000000001), !llfi_index !30
  %putchar = tail call i32 @putchar(i32 10), !llfi_index !31
  %call5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1), !llfi_index !32
  %call11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef 2.500000e+00), !llfi_index !33
  %putchar152 = tail call i32 @putchar(i32 10), !llfi_index !34
  %call17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1), !llfi_index !35
  %call23 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef 0x3FFA2C645B70E3C9), !llfi_index !36
  %putchar153 = tail call i32 @putchar(i32 10), !llfi_index !37
  store <2 x double> <double 0x402B9F46752D72A6, double 6.000000e+00>, ptr %x, align 16, !tbaa !22, !llfi_index !38
  %call29 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1), !llfi_index !39
  %call35 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef 0x402B9F46752D72A6), !llfi_index !40
  %putchar154 = tail call i32 @putchar(i32 10), !llfi_index !41
  br label %for.cond43.preheader, !llfi_index !42

for.cond43.preheader:                             ; preds = %59, %1
  %a1.0258.int = phi i32 [ 1, %1 ], [ %tmr.voted6, %59 ], !llfi_index !43
  %indvar.conv268 = uitofp nneg i32 %a1.0258.int to double, !llfi_index !44
  %indvar.conv268_tmr_1 = uitofp nneg i32 %a1.0258.int to double, !llfi_index !45
  %indvar.conv268_tmr_2 = uitofp nneg i32 %a1.0258.int to double, !llfi_index !46
  br label %for.cond46.preheader, !llfi_index !47

for.cond46.preheader:                             ; preds = %55, %for.cond43.preheader
  %b1.0257.int = phi i32 [ 10, %for.cond43.preheader ], [ %tmr.voted12, %55 ], !llfi_index !48
  %indvar.conv266 = sitofp i32 %b1.0257.int to double, !llfi_index !49
  %indvar.conv266_tmr_1 = sitofp i32 %b1.0257.int to double, !llfi_index !50
  %indvar.conv266_tmr_2 = sitofp i32 %b1.0257.int to double, !llfi_index !51
  %div.i = fdiv double %indvar.conv266, %indvar.conv268, !llfi_index !52
  %div.i_tmr_1 = fdiv double %indvar.conv266_tmr_1, %indvar.conv268_tmr_1, !llfi_index !53
  %div.i_tmr_2 = fdiv double %indvar.conv266_tmr_2, %indvar.conv268_tmr_2, !llfi_index !54
  %conv.i = fpext double %div.i to x86_fp80, !llfi_index !55
  %conv.i_tmr_1 = fpext double %div.i_tmr_1 to x86_fp80, !llfi_index !56
  %conv.i_tmr_2 = fpext double %div.i_tmr_2 to x86_fp80, !llfi_index !57
  %mul.i = fmul x86_fp80 %conv.i, 0xK40008000000000000000, !llfi_index !58
  %mul.i_tmr_1 = fmul x86_fp80 %conv.i_tmr_1, 0xK40008000000000000000, !llfi_index !59
  %mul.i_tmr_2 = fmul x86_fp80 %conv.i_tmr_2, 0xK40008000000000000000, !llfi_index !60
  %mul7.i = fmul x86_fp80 %mul.i, %conv.i, !llfi_index !61
  %mul7.i_tmr_1 = fmul x86_fp80 %mul.i_tmr_1, %conv.i_tmr_1, !llfi_index !62
  %mul7.i_tmr_2 = fmul x86_fp80 %mul.i_tmr_2, %conv.i_tmr_2, !llfi_index !63
  %mul9.i = fmul x86_fp80 %conv.i, 0xK40029000000000000000, !llfi_index !64
  %mul9.i_tmr_1 = fmul x86_fp80 %conv.i_tmr_1, 0xK40029000000000000000, !llfi_index !65
  %mul9.i_tmr_2 = fmul x86_fp80 %conv.i_tmr_2, 0xK40029000000000000000, !llfi_index !66
  %div80.i = fdiv x86_fp80 %conv.i, 0xK4000C000000000000000, !llfi_index !67
  %div80.i_tmr_1 = fdiv x86_fp80 %conv.i_tmr_1, 0xK4000C000000000000000, !llfi_index !68
  %div80.i_tmr_2 = fdiv x86_fp80 %conv.i_tmr_2, 0xK4000C000000000000000, !llfi_index !69
  br label %for.cond49.preheader, !llfi_index !70

for.cond49.preheader:                             ; preds = %51, %for.cond46.preheader
  %c1.0256 = phi double [ 5.000000e+00, %for.cond46.preheader ], [ %tmr.voted20, %51 ], !llfi_index !71
  %div1.i = fdiv double %c1.0256, %indvar.conv268, !llfi_index !72
  %div1.i_tmr_1 = fdiv double %c1.0256, %indvar.conv268_tmr_1, !llfi_index !73
  %div1.i_tmr_2 = fdiv double %c1.0256, %indvar.conv268_tmr_2, !llfi_index !74
  %conv2.i = fpext double %div1.i to x86_fp80, !llfi_index !75
  %conv2.i_tmr_1 = fpext double %div1.i_tmr_1 to x86_fp80, !llfi_index !76
  %conv2.i_tmr_2 = fpext double %div1.i_tmr_2 to x86_fp80, !llfi_index !77
  %neg.i = fmul x86_fp80 %conv2.i, 0xKC000C000000000000000, !llfi_index !78
  %neg.i_tmr_1 = fmul x86_fp80 %conv2.i_tmr_1, 0xKC000C000000000000000, !llfi_index !79
  %neg.i_tmr_2 = fmul x86_fp80 %conv2.i_tmr_2, 0xKC000C000000000000000, !llfi_index !80
  %original_0 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %conv.i, x86_fp80 %conv.i, x86_fp80 %neg.i), !llfi_index !81
  %original_0_tmr_1 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %conv.i_tmr_1, x86_fp80 %conv.i_tmr_1, x86_fp80 %neg.i_tmr_1), !llfi_index !82
  %original_0_tmr_2 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %conv.i_tmr_2, x86_fp80 %conv.i_tmr_2, x86_fp80 %neg.i_tmr_2), !llfi_index !83
  %div6.i = fdiv x86_fp80 %original_0, 0xK40029000000000000000, !llfi_index !84
  %div6.i_tmr_1 = fdiv x86_fp80 %original_0_tmr_1, 0xK40029000000000000000, !llfi_index !85
  %div6.i_tmr_2 = fdiv x86_fp80 %original_0_tmr_2, 0xK40029000000000000000, !llfi_index !86
  %original_1 = fneg x86_fp80 %conv2.i, !llfi_index !87
  %original_1_tmr_1 = fneg x86_fp80 %conv2.i_tmr_1, !llfi_index !88
  %original_1_tmr_2 = fneg x86_fp80 %conv2.i_tmr_2, !llfi_index !89
  %neg11.i = fmul x86_fp80 %mul9.i, %original_1, !llfi_index !90
  %neg11.i_tmr_1 = fmul x86_fp80 %mul9.i_tmr_1, %original_1_tmr_1, !llfi_index !91
  %neg11.i_tmr_2 = fmul x86_fp80 %mul9.i_tmr_2, %original_1_tmr_2, !llfi_index !92
  %original_2 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %mul7.i, x86_fp80 %conv.i, x86_fp80 %neg11.i), !llfi_index !93
  %original_2_tmr_1 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %mul7.i_tmr_1, x86_fp80 %conv.i_tmr_1, x86_fp80 %neg11.i_tmr_1), !llfi_index !94
  %original_2_tmr_2 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %mul7.i_tmr_2, x86_fp80 %conv.i_tmr_2, x86_fp80 %neg11.i_tmr_2), !llfi_index !95
  %mul15.i = fmul x86_fp80 %div6.i, %div6.i, !llfi_index !96
  %mul15.i_tmr_1 = fmul x86_fp80 %div6.i_tmr_1, %div6.i_tmr_1, !llfi_index !97
  %mul15.i_tmr_2 = fmul x86_fp80 %div6.i_tmr_2, %div6.i_tmr_2, !llfi_index !98
  %mul16.i = fmul x86_fp80 %div6.i, %mul15.i, !llfi_index !99
  %mul16.i_tmr_1 = fmul x86_fp80 %div6.i_tmr_1, %mul15.i_tmr_1, !llfi_index !100
  %mul16.i_tmr_2 = fmul x86_fp80 %div6.i_tmr_2, %mul15.i_tmr_2, !llfi_index !101
  %neg17.i = fneg x86_fp80 %mul16.i, !llfi_index !102
  %neg17.i_tmr_1 = fneg x86_fp80 %mul16.i_tmr_1, !llfi_index !103
  %neg17.i_tmr_2 = fneg x86_fp80 %mul16.i_tmr_2, !llfi_index !104
  %conv22.i = fptrunc x86_fp80 %mul16.i to double, !llfi_index !105
  %conv22.i_tmr_1 = fptrunc x86_fp80 %mul16.i_tmr_1 to double, !llfi_index !106
  %conv22.i_tmr_2 = fptrunc x86_fp80 %mul16.i_tmr_2 to double, !llfi_index !107
  %conv27.i = fptrunc x86_fp80 %div6.i to double, !llfi_index !108
  %conv27.i_tmr_1 = fptrunc x86_fp80 %div6.i_tmr_1 to double, !llfi_index !109
  %conv27.i_tmr_2 = fptrunc x86_fp80 %div6.i_tmr_2 to double, !llfi_index !110
  br label %for.body51, !llfi_index !111

for.body51:                                       ; preds = %47, %for.cond49.preheader
  %d1.0255.int = phi i32 [ -1, %for.cond49.preheader ], [ %tmr.voted26, %47 ], !llfi_index !112
  %indvar.conv = sitofp i32 %d1.0255.int to double, !llfi_index !113
  %indvar.conv_tmr_1 = sitofp i32 %d1.0255.int to double, !llfi_index !114
  %indvar.conv_tmr_2 = sitofp i32 %d1.0255.int to double, !llfi_index !115
  %div3.i = fdiv double %indvar.conv, %indvar.conv268, !llfi_index !116
  %div3.i_tmr_1 = fdiv double %indvar.conv_tmr_1, %indvar.conv268_tmr_1, !llfi_index !117
  %div3.i_tmr_2 = fdiv double %indvar.conv_tmr_2, %indvar.conv268_tmr_2, !llfi_index !118
  %conv4.i = fpext double %div3.i to x86_fp80, !llfi_index !119
  %conv4.i_tmr_1 = fpext double %div3.i_tmr_1 to x86_fp80, !llfi_index !120
  %conv4.i_tmr_2 = fpext double %div3.i_tmr_2 to x86_fp80, !llfi_index !121
  %original_3 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %conv4.i, x86_fp80 0xK4003D800000000000000, x86_fp80 %original_2), !llfi_index !122
  %original_3_tmr_1 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %conv4.i_tmr_1, x86_fp80 0xK4003D800000000000000, x86_fp80 %original_2_tmr_1), !llfi_index !123
  %original_3_tmr_2 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %conv4.i_tmr_2, x86_fp80 0xK4003D800000000000000, x86_fp80 %original_2_tmr_2), !llfi_index !124
  %div13.i = fdiv x86_fp80 %original_3, 0xK4004D800000000000000, !llfi_index !125
  %div13.i_tmr_1 = fdiv x86_fp80 %original_3_tmr_1, 0xK4004D800000000000000, !llfi_index !126
  %div13.i_tmr_2 = fdiv x86_fp80 %original_3_tmr_2, 0xK4004D800000000000000, !llfi_index !127
  %original_4 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %div13.i, x86_fp80 %div13.i, x86_fp80 %neg17.i), !llfi_index !128
  %original_4_tmr_1 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %div13.i_tmr_1, x86_fp80 %div13.i_tmr_1, x86_fp80 %neg17.i_tmr_1), !llfi_index !129
  %original_4_tmr_2 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %div13.i_tmr_2, x86_fp80 %div13.i_tmr_2, x86_fp80 %neg17.i_tmr_2), !llfi_index !130
  %cmp.i = fcmp ugt x86_fp80 %original_4, 0xK3BCC8000000000000000, !llfi_index !131
  %cmp.i_tmr_1 = fcmp ugt x86_fp80 %original_4_tmr_1, 0xK3BCC8000000000000000, !llfi_index !132
  %cmp.i_tmr_2 = fcmp ugt x86_fp80 %original_4_tmr_2, 0xK3BCC8000000000000000, !llfi_index !133
  %tmr.compare.orig.copy127 = icmp eq i1 %cmp.i, %cmp.i_tmr_1, !llfi_index !134
  %tmr.compare.orig.copy228 = icmp eq i1 %cmp.i, %cmp.i_tmr_2, !llfi_index !135
  %tmr.compare.copies29 = icmp eq i1 %cmp.i_tmr_1, %cmp.i_tmr_2, !llfi_index !136
  %tmr.original.majority30 = or i1 %tmr.compare.orig.copy127, %tmr.compare.orig.copy228, !llfi_index !137
  %tmr.any.majority31 = or i1 %tmr.original.majority30, %tmr.compare.copies29, !llfi_index !138
  br i1 %tmr.any.majority31, label %3, label %2, !llfi_index !139

2:                                                ; preds = %for.body51
  call void @llvm.trap(), !llfi_index !140
  unreachable, !llfi_index !141

3:                                                ; preds = %for.body51
  %tmr.voted32 = select i1 %tmr.original.majority30, i1 %cmp.i, i1 %cmp.i_tmr_1, !llfi_index !142
  br i1 %tmr.voted32, label %if.else.i, label %if.then.i, !llfi_index !143

if.then.i:                                        ; preds = %3
  %tmr.bits33 = bitcast double %conv22.i to i64, !llfi_index !144
  %tmr.bits34 = bitcast double %conv22.i_tmr_1 to i64, !llfi_index !145
  %tmr.bits35 = bitcast double %conv22.i_tmr_2 to i64, !llfi_index !146
  %tmr.compare.orig.copy136 = icmp eq i64 %tmr.bits33, %tmr.bits34, !llfi_index !147
  %tmr.compare.orig.copy237 = icmp eq i64 %tmr.bits33, %tmr.bits35, !llfi_index !148
  %tmr.compare.copies38 = icmp eq i64 %tmr.bits34, %tmr.bits35, !llfi_index !149
  %tmr.original.majority39 = or i1 %tmr.compare.orig.copy136, %tmr.compare.orig.copy237, !llfi_index !150
  %tmr.any.majority40 = or i1 %tmr.original.majority39, %tmr.compare.copies38, !llfi_index !151
  br i1 %tmr.any.majority40, label %5, label %4, !llfi_index !152

4:                                                ; preds = %if.then.i
  call void @llvm.trap(), !llfi_index !153
  unreachable, !llfi_index !154

5:                                                ; preds = %if.then.i
  %tmr.voted41 = select i1 %tmr.original.majority39, double %conv22.i, double %conv22.i_tmr_1, !llfi_index !155
  %call.i182 = tail call double @sqrt(double noundef %tmr.voted41) #9, !tbaa !156, !llfi_index !158
  %conv23.i183 = fpext double %call.i182 to x86_fp80, !llfi_index !159
  %conv23.i183_tmr_1 = fpext double %call.i182 to x86_fp80, !llfi_index !160
  %conv23.i183_tmr_2 = fpext double %call.i182 to x86_fp80, !llfi_index !161
  %div24.i184 = fdiv x86_fp80 %div13.i, %conv23.i183, !llfi_index !162
  %div24.i184_tmr_1 = fdiv x86_fp80 %div13.i_tmr_1, %conv23.i183_tmr_1, !llfi_index !163
  %div24.i184_tmr_2 = fdiv x86_fp80 %div13.i_tmr_2, %conv23.i183_tmr_2, !llfi_index !164
  %conv25.i185 = fptrunc x86_fp80 %div24.i184 to double, !llfi_index !165
  %conv25.i185_tmr_1 = fptrunc x86_fp80 %div24.i184_tmr_1 to double, !llfi_index !166
  %conv25.i185_tmr_2 = fptrunc x86_fp80 %div24.i184_tmr_2 to double, !llfi_index !167
  %tmr.bits42 = bitcast double %conv25.i185 to i64, !llfi_index !168
  %tmr.bits43 = bitcast double %conv25.i185_tmr_1 to i64, !llfi_index !169
  %tmr.bits44 = bitcast double %conv25.i185_tmr_2 to i64, !llfi_index !170
  %tmr.compare.orig.copy145 = icmp eq i64 %tmr.bits42, %tmr.bits43, !llfi_index !171
  %tmr.compare.orig.copy246 = icmp eq i64 %tmr.bits42, %tmr.bits44, !llfi_index !172
  %tmr.compare.copies47 = icmp eq i64 %tmr.bits43, %tmr.bits44, !llfi_index !173
  %tmr.original.majority48 = or i1 %tmr.compare.orig.copy145, %tmr.compare.orig.copy246, !llfi_index !174
  %tmr.any.majority49 = or i1 %tmr.original.majority48, %tmr.compare.copies47, !llfi_index !175
  br i1 %tmr.any.majority49, label %7, label %6, !llfi_index !176

6:                                                ; preds = %5
  call void @llvm.trap(), !llfi_index !177
  unreachable, !llfi_index !178

7:                                                ; preds = %5
  %tmr.voted50 = select i1 %tmr.original.majority48, double %conv25.i185, double %conv25.i185_tmr_1, !llfi_index !179
  %call26.i186 = tail call double @acos(double noundef %tmr.voted50) #9, !tbaa !156, !llfi_index !180
  %tmr.bits51 = bitcast double %conv27.i to i64, !llfi_index !181
  %tmr.bits52 = bitcast double %conv27.i_tmr_1 to i64, !llfi_index !182
  %tmr.bits53 = bitcast double %conv27.i_tmr_2 to i64, !llfi_index !183
  %tmr.compare.orig.copy154 = icmp eq i64 %tmr.bits51, %tmr.bits52, !llfi_index !184
  %tmr.compare.orig.copy255 = icmp eq i64 %tmr.bits51, %tmr.bits53, !llfi_index !185
  %tmr.compare.copies56 = icmp eq i64 %tmr.bits52, %tmr.bits53, !llfi_index !186
  %tmr.original.majority57 = or i1 %tmr.compare.orig.copy154, %tmr.compare.orig.copy255, !llfi_index !187
  %tmr.any.majority58 = or i1 %tmr.original.majority57, %tmr.compare.copies56, !llfi_index !188
  br i1 %tmr.any.majority58, label %9, label %8, !llfi_index !189

8:                                                ; preds = %7
  call void @llvm.trap(), !llfi_index !190
  unreachable, !llfi_index !191

9:                                                ; preds = %7
  %tmr.voted59 = select i1 %tmr.original.majority57, double %conv27.i, double %conv27.i_tmr_1, !llfi_index !192
  %call28.i187 = tail call double @sqrt(double noundef %tmr.voted59) #9, !tbaa !156, !llfi_index !193
  %mul29.i188 = fmul double %call28.i187, -2.000000e+00, !llfi_index !194
  %mul29.i188_tmr_1 = fmul double %call28.i187, -2.000000e+00, !llfi_index !195
  %mul29.i188_tmr_2 = fmul double %call28.i187, -2.000000e+00, !llfi_index !196
  %div30.i189 = fdiv double %call26.i186, 3.000000e+00, !llfi_index !197
  %div30.i189_tmr_1 = fdiv double %call26.i186, 3.000000e+00, !llfi_index !198
  %div30.i189_tmr_2 = fdiv double %call26.i186, 3.000000e+00, !llfi_index !199
  %tmr.bits60 = bitcast double %div30.i189 to i64, !llfi_index !200
  %tmr.bits61 = bitcast double %div30.i189_tmr_1 to i64, !llfi_index !201
  %tmr.bits62 = bitcast double %div30.i189_tmr_2 to i64, !llfi_index !202
  %tmr.compare.orig.copy163 = icmp eq i64 %tmr.bits60, %tmr.bits61, !llfi_index !203
  %tmr.compare.orig.copy264 = icmp eq i64 %tmr.bits60, %tmr.bits62, !llfi_index !204
  %tmr.compare.copies65 = icmp eq i64 %tmr.bits61, %tmr.bits62, !llfi_index !205
  %tmr.original.majority66 = or i1 %tmr.compare.orig.copy163, %tmr.compare.orig.copy264, !llfi_index !206
  %tmr.any.majority67 = or i1 %tmr.original.majority66, %tmr.compare.copies65, !llfi_index !207
  br i1 %tmr.any.majority67, label %11, label %10, !llfi_index !208

10:                                               ; preds = %9
  call void @llvm.trap(), !llfi_index !209
  unreachable, !llfi_index !210

11:                                               ; preds = %9
  %tmr.voted68 = select i1 %tmr.original.majority66, double %div30.i189, double %div30.i189_tmr_1, !llfi_index !211
  %call31.i190 = tail call double @cos(double noundef %tmr.voted68) #9, !tbaa !156, !llfi_index !212
  %mul32.i191 = fmul double %mul29.i188, %call31.i190, !llfi_index !213
  %mul32.i191_tmr_1 = fmul double %mul29.i188_tmr_1, %call31.i190, !llfi_index !214
  %mul32.i191_tmr_2 = fmul double %mul29.i188_tmr_2, %call31.i190, !llfi_index !215
  %tmr.bits69 = bitcast double %conv27.i to i64, !llfi_index !216
  %tmr.bits70 = bitcast double %conv27.i_tmr_1 to i64, !llfi_index !217
  %tmr.bits71 = bitcast double %conv27.i_tmr_2 to i64, !llfi_index !218
  %tmr.compare.orig.copy172 = icmp eq i64 %tmr.bits69, %tmr.bits70, !llfi_index !219
  %tmr.compare.orig.copy273 = icmp eq i64 %tmr.bits69, %tmr.bits71, !llfi_index !220
  %tmr.compare.copies74 = icmp eq i64 %tmr.bits70, %tmr.bits71, !llfi_index !221
  %tmr.original.majority75 = or i1 %tmr.compare.orig.copy172, %tmr.compare.orig.copy273, !llfi_index !222
  %tmr.any.majority76 = or i1 %tmr.original.majority75, %tmr.compare.copies74, !llfi_index !223
  br i1 %tmr.any.majority76, label %13, label %12, !llfi_index !224

12:                                               ; preds = %11
  call void @llvm.trap(), !llfi_index !225
  unreachable, !llfi_index !226

13:                                               ; preds = %11
  %tmr.voted77 = select i1 %tmr.original.majority75, double %conv27.i, double %conv27.i_tmr_1, !llfi_index !227
  %call37.i192 = tail call double @sqrt(double noundef %tmr.voted77) #9, !tbaa !156, !llfi_index !228
  %mul38.i193 = fmul double %call37.i192, -2.000000e+00, !llfi_index !229
  %mul38.i193_tmr_1 = fmul double %call37.i192, -2.000000e+00, !llfi_index !230
  %mul38.i193_tmr_2 = fmul double %call37.i192, -2.000000e+00, !llfi_index !231
  %original_5 = fadd double %call26.i186, 0x401921FB54442D18, !llfi_index !232
  %original_5_tmr_1 = fadd double %call26.i186, 0x401921FB54442D18, !llfi_index !233
  %original_5_tmr_2 = fadd double %call26.i186, 0x401921FB54442D18, !llfi_index !234
  %div42.i194 = fdiv double %original_5, 3.000000e+00, !llfi_index !235
  %div42.i194_tmr_1 = fdiv double %original_5_tmr_1, 3.000000e+00, !llfi_index !236
  %div42.i194_tmr_2 = fdiv double %original_5_tmr_2, 3.000000e+00, !llfi_index !237
  %tmr.bits78 = bitcast double %div42.i194 to i64, !llfi_index !238
  %tmr.bits79 = bitcast double %div42.i194_tmr_1 to i64, !llfi_index !239
  %tmr.bits80 = bitcast double %div42.i194_tmr_2 to i64, !llfi_index !240
  %tmr.compare.orig.copy181 = icmp eq i64 %tmr.bits78, %tmr.bits79, !llfi_index !241
  %tmr.compare.orig.copy282 = icmp eq i64 %tmr.bits78, %tmr.bits80, !llfi_index !242
  %tmr.compare.copies83 = icmp eq i64 %tmr.bits79, %tmr.bits80, !llfi_index !243
  %tmr.original.majority84 = or i1 %tmr.compare.orig.copy181, %tmr.compare.orig.copy282, !llfi_index !244
  %tmr.any.majority85 = or i1 %tmr.original.majority84, %tmr.compare.copies83, !llfi_index !245
  br i1 %tmr.any.majority85, label %15, label %14, !llfi_index !246

14:                                               ; preds = %13
  call void @llvm.trap(), !llfi_index !247
  unreachable, !llfi_index !248

15:                                               ; preds = %13
  %tmr.voted86 = select i1 %tmr.original.majority84, double %div42.i194, double %div42.i194_tmr_1, !llfi_index !249
  %call43.i195 = tail call double @cos(double noundef %tmr.voted86) #9, !tbaa !156, !llfi_index !250
  %mul44.i196 = fmul double %mul38.i193, %call43.i195, !llfi_index !251
  %mul44.i196_tmr_1 = fmul double %mul38.i193_tmr_1, %call43.i195, !llfi_index !252
  %mul44.i196_tmr_2 = fmul double %mul38.i193_tmr_2, %call43.i195, !llfi_index !253
  %conv45.i197 = fpext double %mul44.i196 to x86_fp80, !llfi_index !254
  %conv45.i197_tmr_1 = fpext double %mul44.i196_tmr_1 to x86_fp80, !llfi_index !255
  %conv45.i197_tmr_2 = fpext double %mul44.i196_tmr_2 to x86_fp80, !llfi_index !256
  %sub47.i198 = fsub x86_fp80 %conv45.i197, %div80.i, !llfi_index !257
  %sub47.i198_tmr_1 = fsub x86_fp80 %conv45.i197_tmr_1, %div80.i_tmr_1, !llfi_index !258
  %sub47.i198_tmr_2 = fsub x86_fp80 %conv45.i197_tmr_2, %div80.i_tmr_2, !llfi_index !259
  %conv48.i199 = fptrunc x86_fp80 %sub47.i198 to double, !llfi_index !260
  %conv48.i199_tmr_1 = fptrunc x86_fp80 %sub47.i198_tmr_1 to double, !llfi_index !261
  %conv48.i199_tmr_2 = fptrunc x86_fp80 %sub47.i198_tmr_2 to double, !llfi_index !262
  %tmr.bits87 = bitcast double %conv48.i199 to i64, !llfi_index !263
  %tmr.bits88 = bitcast double %conv48.i199_tmr_1 to i64, !llfi_index !264
  %tmr.bits89 = bitcast double %conv48.i199_tmr_2 to i64, !llfi_index !265
  %tmr.compare.orig.copy190 = icmp eq i64 %tmr.bits87, %tmr.bits88, !llfi_index !266
  %tmr.compare.orig.copy291 = icmp eq i64 %tmr.bits87, %tmr.bits89, !llfi_index !267
  %tmr.compare.copies92 = icmp eq i64 %tmr.bits88, %tmr.bits89, !llfi_index !268
  %tmr.original.majority93 = or i1 %tmr.compare.orig.copy190, %tmr.compare.orig.copy291, !llfi_index !269
  %tmr.any.majority94 = or i1 %tmr.original.majority93, %tmr.compare.copies92, !llfi_index !270
  br i1 %tmr.any.majority94, label %17, label %16, !llfi_index !271

16:                                               ; preds = %15
  call void @llvm.trap(), !llfi_index !272
  unreachable, !llfi_index !273

17:                                               ; preds = %15
  %tmr.voted95 = select i1 %tmr.original.majority93, double %conv48.i199, double %conv48.i199_tmr_1, !llfi_index !274
  %tmr.compare.orig.copy196 = icmp eq ptr %arrayidx49.i, %arrayidx49.i_tmr_1, !llfi_index !275
  %tmr.compare.orig.copy297 = icmp eq ptr %arrayidx49.i, %arrayidx49.i_tmr_2, !llfi_index !276
  %tmr.compare.copies98 = icmp eq ptr %arrayidx49.i_tmr_1, %arrayidx49.i_tmr_2, !llfi_index !277
  %tmr.original.majority99 = or i1 %tmr.compare.orig.copy196, %tmr.compare.orig.copy297, !llfi_index !278
  %tmr.any.majority100 = or i1 %tmr.original.majority99, %tmr.compare.copies98, !llfi_index !279
  br i1 %tmr.any.majority100, label %19, label %18, !llfi_index !280

18:                                               ; preds = %17
  call void @llvm.trap(), !llfi_index !281
  unreachable, !llfi_index !282

19:                                               ; preds = %17
  %tmr.voted101 = select i1 %tmr.original.majority99, ptr %arrayidx49.i, ptr %arrayidx49.i_tmr_1, !llfi_index !283
  store double %tmr.voted95, ptr %tmr.voted101, align 8, !tbaa !22, !llfi_index !284
  %tmr.bits102 = bitcast double %conv27.i to i64, !llfi_index !285
  %tmr.bits103 = bitcast double %conv27.i_tmr_1 to i64, !llfi_index !286
  %tmr.bits104 = bitcast double %conv27.i_tmr_2 to i64, !llfi_index !287
  %tmr.compare.orig.copy1105 = icmp eq i64 %tmr.bits102, %tmr.bits103, !llfi_index !288
  %tmr.compare.orig.copy2106 = icmp eq i64 %tmr.bits102, %tmr.bits104, !llfi_index !289
  %tmr.compare.copies107 = icmp eq i64 %tmr.bits103, %tmr.bits104, !llfi_index !290
  %tmr.original.majority108 = or i1 %tmr.compare.orig.copy1105, %tmr.compare.orig.copy2106, !llfi_index !291
  %tmr.any.majority109 = or i1 %tmr.original.majority108, %tmr.compare.copies107, !llfi_index !292
  br i1 %tmr.any.majority109, label %21, label %20, !llfi_index !293

20:                                               ; preds = %19
  call void @llvm.trap(), !llfi_index !294
  unreachable, !llfi_index !295

21:                                               ; preds = %19
  %tmr.voted110 = select i1 %tmr.original.majority108, double %conv27.i, double %conv27.i_tmr_1, !llfi_index !296
  %call51.i201 = tail call double @sqrt(double noundef %tmr.voted110) #9, !tbaa !156, !llfi_index !297
  %mul52.i202 = fmul double %call51.i201, -2.000000e+00, !llfi_index !298
  %mul52.i202_tmr_1 = fmul double %call51.i201, -2.000000e+00, !llfi_index !299
  %mul52.i202_tmr_2 = fmul double %call51.i201, -2.000000e+00, !llfi_index !300
  %original_6 = fadd double %call26.i186, 0x402921FB54442D18, !llfi_index !301
  %original_6_tmr_1 = fadd double %call26.i186, 0x402921FB54442D18, !llfi_index !302
  %original_6_tmr_2 = fadd double %call26.i186, 0x402921FB54442D18, !llfi_index !303
  %div56.i203 = fdiv double %original_6, 3.000000e+00, !llfi_index !304
  %div56.i203_tmr_1 = fdiv double %original_6_tmr_1, 3.000000e+00, !llfi_index !305
  %div56.i203_tmr_2 = fdiv double %original_6_tmr_2, 3.000000e+00, !llfi_index !306
  %tmr.bits111 = bitcast double %div56.i203 to i64, !llfi_index !307
  %tmr.bits112 = bitcast double %div56.i203_tmr_1 to i64, !llfi_index !308
  %tmr.bits113 = bitcast double %div56.i203_tmr_2 to i64, !llfi_index !309
  %tmr.compare.orig.copy1114 = icmp eq i64 %tmr.bits111, %tmr.bits112, !llfi_index !310
  %tmr.compare.orig.copy2115 = icmp eq i64 %tmr.bits111, %tmr.bits113, !llfi_index !311
  %tmr.compare.copies116 = icmp eq i64 %tmr.bits112, %tmr.bits113, !llfi_index !312
  %tmr.original.majority117 = or i1 %tmr.compare.orig.copy1114, %tmr.compare.orig.copy2115, !llfi_index !313
  %tmr.any.majority118 = or i1 %tmr.original.majority117, %tmr.compare.copies116, !llfi_index !314
  br i1 %tmr.any.majority118, label %23, label %22, !llfi_index !315

22:                                               ; preds = %21
  call void @llvm.trap(), !llfi_index !316
  unreachable, !llfi_index !317

23:                                               ; preds = %21
  %tmr.voted119 = select i1 %tmr.original.majority117, double %div56.i203, double %div56.i203_tmr_1, !llfi_index !318
  %call57.i204 = tail call double @cos(double noundef %tmr.voted119) #9, !tbaa !156, !llfi_index !319
  %mul58.i205 = fmul double %mul52.i202, %call57.i204, !llfi_index !320
  %mul58.i205_tmr_1 = fmul double %mul52.i202_tmr_1, %call57.i204, !llfi_index !321
  %mul58.i205_tmr_2 = fmul double %mul52.i202_tmr_2, %call57.i204, !llfi_index !322
  %conv59.i206 = fpext double %mul58.i205 to x86_fp80, !llfi_index !323
  %conv59.i206_tmr_1 = fpext double %mul58.i205_tmr_1 to x86_fp80, !llfi_index !324
  %conv59.i206_tmr_2 = fpext double %mul58.i205_tmr_2 to x86_fp80, !llfi_index !325
  %sub61.i207 = fsub x86_fp80 %conv59.i206, %div80.i, !llfi_index !326
  %sub61.i207_tmr_1 = fsub x86_fp80 %conv59.i206_tmr_1, %div80.i_tmr_1, !llfi_index !327
  %sub61.i207_tmr_2 = fsub x86_fp80 %conv59.i206_tmr_2, %div80.i_tmr_2, !llfi_index !328
  %conv62.i208 = fptrunc x86_fp80 %sub61.i207 to double, !llfi_index !329
  %conv62.i208_tmr_1 = fptrunc x86_fp80 %sub61.i207_tmr_1 to double, !llfi_index !330
  %conv62.i208_tmr_2 = fptrunc x86_fp80 %sub61.i207_tmr_2 to double, !llfi_index !331
  %tmr.bits120 = bitcast double %conv62.i208 to i64, !llfi_index !332
  %tmr.bits121 = bitcast double %conv62.i208_tmr_1 to i64, !llfi_index !333
  %tmr.bits122 = bitcast double %conv62.i208_tmr_2 to i64, !llfi_index !334
  %tmr.compare.orig.copy1123 = icmp eq i64 %tmr.bits120, %tmr.bits121, !llfi_index !335
  %tmr.compare.orig.copy2124 = icmp eq i64 %tmr.bits120, %tmr.bits122, !llfi_index !336
  %tmr.compare.copies125 = icmp eq i64 %tmr.bits121, %tmr.bits122, !llfi_index !337
  %tmr.original.majority126 = or i1 %tmr.compare.orig.copy1123, %tmr.compare.orig.copy2124, !llfi_index !338
  %tmr.any.majority127 = or i1 %tmr.original.majority126, %tmr.compare.copies125, !llfi_index !339
  br i1 %tmr.any.majority127, label %25, label %24, !llfi_index !340

24:                                               ; preds = %23
  call void @llvm.trap(), !llfi_index !341
  unreachable, !llfi_index !342

25:                                               ; preds = %23
  %tmr.voted128 = select i1 %tmr.original.majority126, double %conv62.i208, double %conv62.i208_tmr_1, !llfi_index !343
  %tmr.compare.orig.copy1129 = icmp eq ptr %arrayidx63.i, %arrayidx63.i_tmr_1, !llfi_index !344
  %tmr.compare.orig.copy2130 = icmp eq ptr %arrayidx63.i, %arrayidx63.i_tmr_2, !llfi_index !345
  %tmr.compare.copies131 = icmp eq ptr %arrayidx63.i_tmr_1, %arrayidx63.i_tmr_2, !llfi_index !346
  %tmr.original.majority132 = or i1 %tmr.compare.orig.copy1129, %tmr.compare.orig.copy2130, !llfi_index !347
  %tmr.any.majority133 = or i1 %tmr.original.majority132, %tmr.compare.copies131, !llfi_index !348
  br i1 %tmr.any.majority133, label %27, label %26, !llfi_index !349

26:                                               ; preds = %25
  call void @llvm.trap(), !llfi_index !350
  unreachable, !llfi_index !351

27:                                               ; preds = %25
  %tmr.voted134 = select i1 %tmr.original.majority132, ptr %arrayidx63.i, ptr %arrayidx63.i_tmr_1, !llfi_index !352
  store double %tmr.voted128, ptr %tmr.voted134, align 16, !tbaa !22, !llfi_index !353
  %tmr.bits162 = bitcast double %mul32.i191 to i64, !llfi_index !354
  %tmr.bits163 = bitcast double %mul32.i191_tmr_1 to i64, !llfi_index !355
  %tmr.bits164 = bitcast double %mul32.i191_tmr_2 to i64, !llfi_index !356
  %tmr.compare.orig.copy1165 = icmp eq i64 %tmr.bits162, %tmr.bits163, !llfi_index !357
  %tmr.compare.orig.copy2166 = icmp eq i64 %tmr.bits162, %tmr.bits164, !llfi_index !358
  %tmr.compare.copies167 = icmp eq i64 %tmr.bits163, %tmr.bits164, !llfi_index !359
  %tmr.original.majority168 = or i1 %tmr.compare.orig.copy1165, %tmr.compare.orig.copy2166, !llfi_index !360
  %tmr.any.majority169 = or i1 %tmr.original.majority168, %tmr.compare.copies167, !llfi_index !361
  br i1 %tmr.any.majority169, label %29, label %28, !llfi_index !362

28:                                               ; preds = %27
  call void @llvm.trap(), !llfi_index !363
  unreachable, !llfi_index !364

29:                                               ; preds = %27
  %tmr.voted170 = select i1 %tmr.original.majority168, double %mul32.i191, double %mul32.i191_tmr_1, !llfi_index !365
  br label %SolveCubic.exit, !llfi_index !366

if.else.i:                                        ; preds = %3
  %conv18.i = fptrunc x86_fp80 %original_4 to double, !llfi_index !367
  %conv18.i_tmr_1 = fptrunc x86_fp80 %original_4_tmr_1 to double, !llfi_index !368
  %conv18.i_tmr_2 = fptrunc x86_fp80 %original_4_tmr_2 to double, !llfi_index !369
  %tmr.bits135 = bitcast double %conv18.i to i64, !llfi_index !370
  %tmr.bits136 = bitcast double %conv18.i_tmr_1 to i64, !llfi_index !371
  %tmr.bits137 = bitcast double %conv18.i_tmr_2 to i64, !llfi_index !372
  %tmr.compare.orig.copy1138 = icmp eq i64 %tmr.bits135, %tmr.bits136, !llfi_index !373
  %tmr.compare.orig.copy2139 = icmp eq i64 %tmr.bits135, %tmr.bits137, !llfi_index !374
  %tmr.compare.copies140 = icmp eq i64 %tmr.bits136, %tmr.bits137, !llfi_index !375
  %tmr.original.majority141 = or i1 %tmr.compare.orig.copy1138, %tmr.compare.orig.copy2139, !llfi_index !376
  %tmr.any.majority142 = or i1 %tmr.original.majority141, %tmr.compare.copies140, !llfi_index !377
  br i1 %tmr.any.majority142, label %31, label %30, !llfi_index !378

30:                                               ; preds = %if.else.i
  call void @llvm.trap(), !llfi_index !379
  unreachable, !llfi_index !380

31:                                               ; preds = %if.else.i
  %tmr.voted143 = select i1 %tmr.original.majority141, double %conv18.i, double %conv18.i_tmr_1, !llfi_index !381
  %call64.i213 = tail call double @sqrt(double noundef %tmr.voted143) #9, !tbaa !156, !llfi_index !382
  %conv65.i = fptrunc x86_fp80 %div13.i to double, !llfi_index !383
  %conv65.i_tmr_1 = fptrunc x86_fp80 %div13.i_tmr_1 to double, !llfi_index !384
  %conv65.i_tmr_2 = fptrunc x86_fp80 %div13.i_tmr_2 to double, !llfi_index !385
  %original_7 = tail call double @llvm.fabs.f64(double %conv65.i), !llfi_index !386
  %original_7_tmr_1 = tail call double @llvm.fabs.f64(double %conv65.i_tmr_1), !llfi_index !387
  %original_7_tmr_2 = tail call double @llvm.fabs.f64(double %conv65.i_tmr_2), !llfi_index !388
  %add.i214 = fadd double %original_7, %call64.i213, !llfi_index !389
  %add.i214_tmr_1 = fadd double %original_7_tmr_1, %call64.i213, !llfi_index !390
  %add.i214_tmr_2 = fadd double %original_7_tmr_2, %call64.i213, !llfi_index !391
  %tmr.bits144 = bitcast double %add.i214 to i64, !llfi_index !392
  %tmr.bits145 = bitcast double %add.i214_tmr_1 to i64, !llfi_index !393
  %tmr.bits146 = bitcast double %add.i214_tmr_2 to i64, !llfi_index !394
  %tmr.compare.orig.copy1147 = icmp eq i64 %tmr.bits144, %tmr.bits145, !llfi_index !395
  %tmr.compare.orig.copy2148 = icmp eq i64 %tmr.bits144, %tmr.bits146, !llfi_index !396
  %tmr.compare.copies149 = icmp eq i64 %tmr.bits145, %tmr.bits146, !llfi_index !397
  %tmr.original.majority150 = or i1 %tmr.compare.orig.copy1147, %tmr.compare.orig.copy2148, !llfi_index !398
  %tmr.any.majority151 = or i1 %tmr.original.majority150, %tmr.compare.copies149, !llfi_index !399
  br i1 %tmr.any.majority151, label %33, label %32, !llfi_index !400

32:                                               ; preds = %31
  call void @llvm.trap(), !llfi_index !401
  unreachable, !llfi_index !402

33:                                               ; preds = %31
  %tmr.voted152 = select i1 %tmr.original.majority150, double %add.i214, double %add.i214_tmr_1, !llfi_index !403
  %call66.i215 = tail call double @pow(double noundef %tmr.voted152, double noundef 0x3FD5555555555555) #9, !tbaa !156, !llfi_index !404
  %conv69.i216 = fpext double %call66.i215 to x86_fp80, !llfi_index !405
  %conv69.i216_tmr_1 = fpext double %call66.i215 to x86_fp80, !llfi_index !406
  %conv69.i216_tmr_2 = fpext double %call66.i215 to x86_fp80, !llfi_index !407
  %div70.i217 = fdiv x86_fp80 %div6.i, %conv69.i216, !llfi_index !408
  %div70.i217_tmr_1 = fdiv x86_fp80 %div6.i_tmr_1, %conv69.i216_tmr_1, !llfi_index !409
  %div70.i217_tmr_2 = fdiv x86_fp80 %div6.i_tmr_2, %conv69.i216_tmr_2, !llfi_index !410
  %add73.i218 = fadd x86_fp80 %div70.i217, %conv69.i216, !llfi_index !411
  %add73.i218_tmr_1 = fadd x86_fp80 %div70.i217_tmr_1, %conv69.i216_tmr_1, !llfi_index !412
  %add73.i218_tmr_2 = fadd x86_fp80 %div70.i217_tmr_2, %conv69.i216_tmr_2, !llfi_index !413
  %conv74.i219 = fptrunc x86_fp80 %add73.i218 to double, !llfi_index !414
  %conv74.i219_tmr_1 = fptrunc x86_fp80 %add73.i218_tmr_1 to double, !llfi_index !415
  %conv74.i219_tmr_2 = fptrunc x86_fp80 %add73.i218_tmr_2 to double, !llfi_index !416
  %cmp75.i = fcmp olt x86_fp80 %div13.i, 0xK00000000000000000000, !llfi_index !417
  %cmp75.i_tmr_1 = fcmp olt x86_fp80 %div13.i_tmr_1, 0xK00000000000000000000, !llfi_index !418
  %cmp75.i_tmr_2 = fcmp olt x86_fp80 %div13.i_tmr_2, 0xK00000000000000000000, !llfi_index !419
  %original_8 = fneg double %conv74.i219, !llfi_index !420
  %original_8_tmr_1 = fneg double %conv74.i219_tmr_1, !llfi_index !421
  %original_8_tmr_2 = fneg double %conv74.i219_tmr_2, !llfi_index !422
  %mul79.i = select i1 %cmp75.i, double %conv74.i219, double %original_8, !llfi_index !423
  %mul79.i_tmr_1 = select i1 %cmp75.i_tmr_1, double %conv74.i219_tmr_1, double %original_8_tmr_1, !llfi_index !424
  %mul79.i_tmr_2 = select i1 %cmp75.i_tmr_2, double %conv74.i219_tmr_2, double %original_8_tmr_2, !llfi_index !425
  %tmr.bits153 = bitcast double %mul79.i to i64, !llfi_index !426
  %tmr.bits154 = bitcast double %mul79.i_tmr_1 to i64, !llfi_index !427
  %tmr.bits155 = bitcast double %mul79.i_tmr_2 to i64, !llfi_index !428
  %tmr.compare.orig.copy1156 = icmp eq i64 %tmr.bits153, %tmr.bits154, !llfi_index !429
  %tmr.compare.orig.copy2157 = icmp eq i64 %tmr.bits153, %tmr.bits155, !llfi_index !430
  %tmr.compare.copies158 = icmp eq i64 %tmr.bits154, %tmr.bits155, !llfi_index !431
  %tmr.original.majority159 = or i1 %tmr.compare.orig.copy1156, %tmr.compare.orig.copy2157, !llfi_index !432
  %tmr.any.majority160 = or i1 %tmr.original.majority159, %tmr.compare.copies158, !llfi_index !433
  br i1 %tmr.any.majority160, label %35, label %34, !llfi_index !434

34:                                               ; preds = %33
  call void @llvm.trap(), !llfi_index !435
  unreachable, !llfi_index !436

35:                                               ; preds = %33
  %tmr.voted161 = select i1 %tmr.original.majority159, double %mul79.i, double %mul79.i_tmr_1, !llfi_index !437
  br label %SolveCubic.exit, !llfi_index !438

SolveCubic.exit:                                  ; preds = %35, %29
  %solutions.0 = phi i64 [ 1, %35 ], [ 3, %29 ], !llfi_index !439
  %conv82.pn.in.i = phi double [ %tmr.voted161, %35 ], [ %tmr.voted170, %29 ], !llfi_index !440
  %conv82.pn.i210 = fpext double %conv82.pn.in.i to x86_fp80, !llfi_index !441
  %conv82.pn.i210_tmr_1 = fpext double %conv82.pn.in.i to x86_fp80, !llfi_index !442
  %conv82.pn.i210_tmr_2 = fpext double %conv82.pn.in.i to x86_fp80, !llfi_index !443
  %conv35.sink.in.i211 = fsub x86_fp80 %conv82.pn.i210, %div80.i, !llfi_index !444
  %conv35.sink.in.i211_tmr_1 = fsub x86_fp80 %conv82.pn.i210_tmr_1, %div80.i_tmr_1, !llfi_index !445
  %conv35.sink.in.i211_tmr_2 = fsub x86_fp80 %conv82.pn.i210_tmr_2, %div80.i_tmr_2, !llfi_index !446
  %conv35.sink.i212 = fptrunc x86_fp80 %conv35.sink.in.i211 to double, !llfi_index !447
  %conv35.sink.i212_tmr_1 = fptrunc x86_fp80 %conv35.sink.in.i211_tmr_1 to double, !llfi_index !448
  %conv35.sink.i212_tmr_2 = fptrunc x86_fp80 %conv35.sink.in.i211_tmr_2 to double, !llfi_index !449
  %tmr.bits171 = bitcast double %conv35.sink.i212 to i64, !llfi_index !450
  %tmr.bits172 = bitcast double %conv35.sink.i212_tmr_1 to i64, !llfi_index !451
  %tmr.bits173 = bitcast double %conv35.sink.i212_tmr_2 to i64, !llfi_index !452
  %tmr.compare.orig.copy1174 = icmp eq i64 %tmr.bits171, %tmr.bits172, !llfi_index !453
  %tmr.compare.orig.copy2175 = icmp eq i64 %tmr.bits171, %tmr.bits173, !llfi_index !454
  %tmr.compare.copies176 = icmp eq i64 %tmr.bits172, %tmr.bits173, !llfi_index !455
  %tmr.original.majority177 = or i1 %tmr.compare.orig.copy1174, %tmr.compare.orig.copy2175, !llfi_index !456
  %tmr.any.majority178 = or i1 %tmr.original.majority177, %tmr.compare.copies176, !llfi_index !457
  br i1 %tmr.any.majority178, label %37, label %36, !llfi_index !458

36:                                               ; preds = %SolveCubic.exit
  call void @llvm.trap(), !llfi_index !459
  unreachable, !llfi_index !460

37:                                               ; preds = %SolveCubic.exit
  %tmr.voted179 = select i1 %tmr.original.majority177, double %conv35.sink.i212, double %conv35.sink.i212_tmr_1, !llfi_index !461
  store double %tmr.voted179, ptr %x, align 16, !tbaa !22, !llfi_index !462
  %call53 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1), !llfi_index !463
  br label %for.body56, !llfi_index !464

for.body56:                                       ; preds = %43, %37
  %indvars.iv = phi i64 [ 0, %37 ], [ %tmr.voted185, %43 ], !llfi_index !465
  %arrayidx58 = getelementptr inbounds nuw double, ptr %x, i64 %indvars.iv, !llfi_index !466
  %arrayidx58_tmr_1 = getelementptr inbounds nuw double, ptr %x, i64 %indvars.iv, !llfi_index !467
  %arrayidx58_tmr_2 = getelementptr inbounds nuw double, ptr %x, i64 %indvars.iv, !llfi_index !468
  %original_9 = load double, ptr %arrayidx58, align 8, !tbaa !22, !llfi_index !469
  %original_9_tmr_1 = load double, ptr %arrayidx58_tmr_1, align 8, !tbaa !22, !llfi_index !470
  %original_9_tmr_2 = load double, ptr %arrayidx58_tmr_2, align 8, !tbaa !22, !llfi_index !471
  %tmr.bits186 = bitcast double %original_9 to i64, !llfi_index !472
  %tmr.bits187 = bitcast double %original_9_tmr_1 to i64, !llfi_index !473
  %tmr.bits188 = bitcast double %original_9_tmr_2 to i64, !llfi_index !474
  %tmr.compare.orig.copy1189 = icmp eq i64 %tmr.bits186, %tmr.bits187, !llfi_index !475
  %tmr.compare.orig.copy2190 = icmp eq i64 %tmr.bits186, %tmr.bits188, !llfi_index !476
  %tmr.compare.copies191 = icmp eq i64 %tmr.bits187, %tmr.bits188, !llfi_index !477
  %tmr.original.majority192 = or i1 %tmr.compare.orig.copy1189, %tmr.compare.orig.copy2190, !llfi_index !478
  %tmr.any.majority193 = or i1 %tmr.original.majority192, %tmr.compare.copies191, !llfi_index !479
  br i1 %tmr.any.majority193, label %39, label %38, !llfi_index !480

38:                                               ; preds = %for.body56
  call void @llvm.trap(), !llfi_index !481
  unreachable, !llfi_index !482

39:                                               ; preds = %for.body56
  %tmr.voted194 = select i1 %tmr.original.majority192, double %original_9, double %original_9_tmr_1, !llfi_index !483
  %call59 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %tmr.voted194), !llfi_index !484
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !llfi_index !485
  %indvars.iv.next_tmr_1 = add nuw nsw i64 %indvars.iv, 1, !llfi_index !486
  %indvars.iv.next_tmr_2 = add nuw nsw i64 %indvars.iv, 1, !llfi_index !487
  %exitcond.not = icmp eq i64 %indvars.iv.next, %solutions.0, !llfi_index !488
  %exitcond.not_tmr_1 = icmp eq i64 %indvars.iv.next_tmr_1, %solutions.0, !llfi_index !489
  %exitcond.not_tmr_2 = icmp eq i64 %indvars.iv.next_tmr_2, %solutions.0, !llfi_index !490
  %tmr.compare.orig.copy1180 = icmp eq i64 %indvars.iv.next, %indvars.iv.next_tmr_1, !llfi_index !491
  %tmr.compare.orig.copy2181 = icmp eq i64 %indvars.iv.next, %indvars.iv.next_tmr_2, !llfi_index !492
  %tmr.compare.copies182 = icmp eq i64 %indvars.iv.next_tmr_1, %indvars.iv.next_tmr_2, !llfi_index !493
  %tmr.original.majority183 = or i1 %tmr.compare.orig.copy1180, %tmr.compare.orig.copy2181, !llfi_index !494
  %tmr.any.majority184 = or i1 %tmr.original.majority183, %tmr.compare.copies182, !llfi_index !495
  br i1 %tmr.any.majority184, label %41, label %40, !llfi_index !496

40:                                               ; preds = %39
  call void @llvm.trap(), !llfi_index !497
  unreachable, !llfi_index !498

41:                                               ; preds = %39
  %tmr.voted185 = select i1 %tmr.original.majority183, i64 %indvars.iv.next, i64 %indvars.iv.next_tmr_1, !llfi_index !499
  %tmr.compare.orig.copy1195 = icmp eq i1 %exitcond.not, %exitcond.not_tmr_1, !llfi_index !500
  %tmr.compare.orig.copy2196 = icmp eq i1 %exitcond.not, %exitcond.not_tmr_2, !llfi_index !501
  %tmr.compare.copies197 = icmp eq i1 %exitcond.not_tmr_1, %exitcond.not_tmr_2, !llfi_index !502
  %tmr.original.majority198 = or i1 %tmr.compare.orig.copy1195, %tmr.compare.orig.copy2196, !llfi_index !503
  %tmr.any.majority199 = or i1 %tmr.original.majority198, %tmr.compare.copies197, !llfi_index !504
  br i1 %tmr.any.majority199, label %43, label %42, !llfi_index !505

42:                                               ; preds = %41
  call void @llvm.trap(), !llfi_index !506
  unreachable, !llfi_index !507

43:                                               ; preds = %41
  %tmr.voted200 = select i1 %tmr.original.majority198, i1 %exitcond.not, i1 %exitcond.not_tmr_1, !llfi_index !508
  br i1 %tmr.voted200, label %for.end62, label %for.body56, !llvm.loop !509, !llfi_index !511

for.end62:                                        ; preds = %43
  %putchar158 = tail call i32 @putchar(i32 10), !llfi_index !512
  %dec.int = add nsw i32 %d1.0255.int, -1, !llfi_index !513
  %dec.int_tmr_1 = add nsw i32 %d1.0255.int, -1, !llfi_index !514
  %dec.int_tmr_2 = add nsw i32 %d1.0255.int, -1, !llfi_index !515
  %cmp50 = icmp samesign ugt i32 %dec.int, -11, !llfi_index !516
  %cmp50_tmr_1 = icmp samesign ugt i32 %dec.int_tmr_1, -11, !llfi_index !517
  %cmp50_tmr_2 = icmp samesign ugt i32 %dec.int_tmr_2, -11, !llfi_index !518
  %tmr.compare.orig.copy121 = icmp eq i32 %dec.int, %dec.int_tmr_1, !llfi_index !519
  %tmr.compare.orig.copy222 = icmp eq i32 %dec.int, %dec.int_tmr_2, !llfi_index !520
  %tmr.compare.copies23 = icmp eq i32 %dec.int_tmr_1, %dec.int_tmr_2, !llfi_index !521
  %tmr.original.majority24 = or i1 %tmr.compare.orig.copy121, %tmr.compare.orig.copy222, !llfi_index !522
  %tmr.any.majority25 = or i1 %tmr.original.majority24, %tmr.compare.copies23, !llfi_index !523
  br i1 %tmr.any.majority25, label %45, label %44, !llfi_index !524

44:                                               ; preds = %for.end62
  call void @llvm.trap(), !llfi_index !525
  unreachable, !llfi_index !526

45:                                               ; preds = %for.end62
  %tmr.voted26 = select i1 %tmr.original.majority24, i32 %dec.int, i32 %dec.int_tmr_1, !llfi_index !527
  %tmr.compare.orig.copy1201 = icmp eq i1 %cmp50, %cmp50_tmr_1, !llfi_index !528
  %tmr.compare.orig.copy2202 = icmp eq i1 %cmp50, %cmp50_tmr_2, !llfi_index !529
  %tmr.compare.copies203 = icmp eq i1 %cmp50_tmr_1, %cmp50_tmr_2, !llfi_index !530
  %tmr.original.majority204 = or i1 %tmr.compare.orig.copy1201, %tmr.compare.orig.copy2202, !llfi_index !531
  %tmr.any.majority205 = or i1 %tmr.original.majority204, %tmr.compare.copies203, !llfi_index !532
  br i1 %tmr.any.majority205, label %47, label %46, !llfi_index !533

46:                                               ; preds = %45
  call void @llvm.trap(), !llfi_index !534
  unreachable, !llfi_index !535

47:                                               ; preds = %45
  %tmr.voted206 = select i1 %tmr.original.majority204, i1 %cmp50, i1 %cmp50_tmr_1, !llfi_index !536
  br i1 %tmr.voted206, label %for.body51, label %for.inc66, !llvm.loop !537, !llfi_index !538

for.inc66:                                        ; preds = %47
  %add = fadd double %c1.0256, 5.000000e-01, !llfi_index !539
  %add_tmr_1 = fadd double %c1.0256, 5.000000e-01, !llfi_index !540
  %add_tmr_2 = fadd double %c1.0256, 5.000000e-01, !llfi_index !541
  %cmp47 = fcmp olt double %add, 1.500000e+01, !llfi_index !542
  %cmp47_tmr_1 = fcmp olt double %add_tmr_1, 1.500000e+01, !llfi_index !543
  %cmp47_tmr_2 = fcmp olt double %add_tmr_2, 1.500000e+01, !llfi_index !544
  %tmr.bits = bitcast double %add to i64, !llfi_index !545
  %tmr.bits13 = bitcast double %add_tmr_1 to i64, !llfi_index !546
  %tmr.bits14 = bitcast double %add_tmr_2 to i64, !llfi_index !547
  %tmr.compare.orig.copy115 = icmp eq i64 %tmr.bits, %tmr.bits13, !llfi_index !548
  %tmr.compare.orig.copy216 = icmp eq i64 %tmr.bits, %tmr.bits14, !llfi_index !549
  %tmr.compare.copies17 = icmp eq i64 %tmr.bits13, %tmr.bits14, !llfi_index !550
  %tmr.original.majority18 = or i1 %tmr.compare.orig.copy115, %tmr.compare.orig.copy216, !llfi_index !551
  %tmr.any.majority19 = or i1 %tmr.original.majority18, %tmr.compare.copies17, !llfi_index !552
  br i1 %tmr.any.majority19, label %49, label %48, !llfi_index !553

48:                                               ; preds = %for.inc66
  call void @llvm.trap(), !llfi_index !554
  unreachable, !llfi_index !555

49:                                               ; preds = %for.inc66
  %tmr.voted20 = select i1 %tmr.original.majority18, double %add, double %add_tmr_1, !llfi_index !556
  %tmr.compare.orig.copy1207 = icmp eq i1 %cmp47, %cmp47_tmr_1, !llfi_index !557
  %tmr.compare.orig.copy2208 = icmp eq i1 %cmp47, %cmp47_tmr_2, !llfi_index !558
  %tmr.compare.copies209 = icmp eq i1 %cmp47_tmr_1, %cmp47_tmr_2, !llfi_index !559
  %tmr.original.majority210 = or i1 %tmr.compare.orig.copy1207, %tmr.compare.orig.copy2208, !llfi_index !560
  %tmr.any.majority211 = or i1 %tmr.original.majority210, %tmr.compare.copies209, !llfi_index !561
  br i1 %tmr.any.majority211, label %51, label %50, !llfi_index !562

50:                                               ; preds = %49
  call void @llvm.trap(), !llfi_index !563
  unreachable, !llfi_index !564

51:                                               ; preds = %49
  %tmr.voted212 = select i1 %tmr.original.majority210, i1 %cmp47, i1 %cmp47_tmr_1, !llfi_index !565
  br i1 %tmr.voted212, label %for.cond49.preheader, label %for.inc68, !llvm.loop !566, !llfi_index !567

for.inc68:                                        ; preds = %51
  %dec69.int = add nsw i32 %b1.0257.int, -1, !llfi_index !568
  %dec69.int_tmr_1 = add nsw i32 %b1.0257.int, -1, !llfi_index !569
  %dec69.int_tmr_2 = add nsw i32 %b1.0257.int, -1, !llfi_index !570
  %cmp44.not = icmp eq i32 %dec69.int, 0, !llfi_index !571
  %cmp44.not_tmr_1 = icmp eq i32 %dec69.int_tmr_1, 0, !llfi_index !572
  %cmp44.not_tmr_2 = icmp eq i32 %dec69.int_tmr_2, 0, !llfi_index !573
  %tmr.compare.orig.copy17 = icmp eq i32 %dec69.int, %dec69.int_tmr_1, !llfi_index !574
  %tmr.compare.orig.copy28 = icmp eq i32 %dec69.int, %dec69.int_tmr_2, !llfi_index !575
  %tmr.compare.copies9 = icmp eq i32 %dec69.int_tmr_1, %dec69.int_tmr_2, !llfi_index !576
  %tmr.original.majority10 = or i1 %tmr.compare.orig.copy17, %tmr.compare.orig.copy28, !llfi_index !577
  %tmr.any.majority11 = or i1 %tmr.original.majority10, %tmr.compare.copies9, !llfi_index !578
  br i1 %tmr.any.majority11, label %53, label %52, !llfi_index !579

52:                                               ; preds = %for.inc68
  call void @llvm.trap(), !llfi_index !580
  unreachable, !llfi_index !581

53:                                               ; preds = %for.inc68
  %tmr.voted12 = select i1 %tmr.original.majority10, i32 %dec69.int, i32 %dec69.int_tmr_1, !llfi_index !582
  %tmr.compare.orig.copy1213 = icmp eq i1 %cmp44.not, %cmp44.not_tmr_1, !llfi_index !583
  %tmr.compare.orig.copy2214 = icmp eq i1 %cmp44.not, %cmp44.not_tmr_2, !llfi_index !584
  %tmr.compare.copies215 = icmp eq i1 %cmp44.not_tmr_1, %cmp44.not_tmr_2, !llfi_index !585
  %tmr.original.majority216 = or i1 %tmr.compare.orig.copy1213, %tmr.compare.orig.copy2214, !llfi_index !586
  %tmr.any.majority217 = or i1 %tmr.original.majority216, %tmr.compare.copies215, !llfi_index !587
  br i1 %tmr.any.majority217, label %55, label %54, !llfi_index !588

54:                                               ; preds = %53
  call void @llvm.trap(), !llfi_index !589
  unreachable, !llfi_index !590

55:                                               ; preds = %53
  %tmr.voted218 = select i1 %tmr.original.majority216, i1 %cmp44.not, i1 %cmp44.not_tmr_1, !llfi_index !591
  br i1 %tmr.voted218, label %for.inc71, label %for.cond46.preheader, !llvm.loop !592, !llfi_index !593

for.inc71:                                        ; preds = %55
  %inc72.int = add nuw nsw i32 %a1.0258.int, 1, !llfi_index !594
  %inc72.int_tmr_1 = add nuw nsw i32 %a1.0258.int, 1, !llfi_index !595
  %inc72.int_tmr_2 = add nuw nsw i32 %a1.0258.int, 1, !llfi_index !596
  %exitcond269.not = icmp eq i32 %inc72.int, 10, !llfi_index !597
  %exitcond269.not_tmr_1 = icmp eq i32 %inc72.int_tmr_1, 10, !llfi_index !598
  %exitcond269.not_tmr_2 = icmp eq i32 %inc72.int_tmr_2, 10, !llfi_index !599
  %tmr.compare.orig.copy11 = icmp eq i32 %inc72.int, %inc72.int_tmr_1, !llfi_index !600
  %tmr.compare.orig.copy22 = icmp eq i32 %inc72.int, %inc72.int_tmr_2, !llfi_index !601
  %tmr.compare.copies3 = icmp eq i32 %inc72.int_tmr_1, %inc72.int_tmr_2, !llfi_index !602
  %tmr.original.majority4 = or i1 %tmr.compare.orig.copy11, %tmr.compare.orig.copy22, !llfi_index !603
  %tmr.any.majority5 = or i1 %tmr.original.majority4, %tmr.compare.copies3, !llfi_index !604
  br i1 %tmr.any.majority5, label %57, label %56, !llfi_index !605

56:                                               ; preds = %for.inc71
  call void @llvm.trap(), !llfi_index !606
  unreachable, !llfi_index !607

57:                                               ; preds = %for.inc71
  %tmr.voted6 = select i1 %tmr.original.majority4, i32 %inc72.int, i32 %inc72.int_tmr_1, !llfi_index !608
  %tmr.compare.orig.copy1219 = icmp eq i1 %exitcond269.not, %exitcond269.not_tmr_1, !llfi_index !609
  %tmr.compare.orig.copy2220 = icmp eq i1 %exitcond269.not, %exitcond269.not_tmr_2, !llfi_index !610
  %tmr.compare.copies221 = icmp eq i1 %exitcond269.not_tmr_1, %exitcond269.not_tmr_2, !llfi_index !611
  %tmr.original.majority222 = or i1 %tmr.compare.orig.copy1219, %tmr.compare.orig.copy2220, !llfi_index !612
  %tmr.any.majority223 = or i1 %tmr.original.majority222, %tmr.compare.copies221, !llfi_index !613
  br i1 %tmr.any.majority223, label %59, label %58, !llfi_index !614

58:                                               ; preds = %57
  call void @llvm.trap(), !llfi_index !615
  unreachable, !llfi_index !616

59:                                               ; preds = %57
  %tmr.voted224 = select i1 %tmr.original.majority222, i1 %exitcond269.not, i1 %exitcond269.not_tmr_1, !llfi_index !617
  br i1 %tmr.voted224, label %for.end73, label %for.cond43.preheader, !llvm.loop !618, !llfi_index !619

for.end73:                                        ; preds = %59
  %puts155 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.11), !llfi_index !620
  br label %for.body77, !llfi_index !621

for.body77:                                       ; preds = %77, %for.end73
  %indvars.iv270 = phi i64 [ 0, %for.end73 ], [ %tmr.voted230, %77 ], !llfi_index !622
  br label %for.body.i, !llfi_index !623

for.body.i:                                       ; preds = %69, %for.body77
  %i.017.i = phi i32 [ 0, %for.body77 ], [ %tmr.voted236, %69 ], !llfi_index !624
  %r.016.i = phi i64 [ 0, %for.body77 ], [ %tmr.voted242, %69 ], !llfi_index !625
  %a.015.i = phi i64 [ 0, %for.body77 ], [ %tmr.voted248, %69 ], !llfi_index !626
  %x.addr.014.i = phi i64 [ %indvars.iv270, %for.body77 ], [ %tmr.voted254, %69 ], !llfi_index !627
  %shl.i = shl i64 %r.016.i, 2, !llfi_index !628
  %shl.i_tmr_1 = shl i64 %r.016.i, 2, !llfi_index !629
  %shl.i_tmr_2 = shl i64 %r.016.i, 2, !llfi_index !630
  %and.i = lshr i64 %x.addr.014.i, 30, !llfi_index !631
  %and.i_tmr_1 = lshr i64 %x.addr.014.i, 30, !llfi_index !632
  %and.i_tmr_2 = lshr i64 %x.addr.014.i, 30, !llfi_index !633
  %shr.i = and i64 %and.i, 3, !llfi_index !634
  %shr.i_tmr_1 = and i64 %and.i_tmr_1, 3, !llfi_index !635
  %shr.i_tmr_2 = and i64 %and.i_tmr_2, 3, !llfi_index !636
  %add.i220 = or disjoint i64 %shr.i, %shl.i, !llfi_index !637
  %add.i220_tmr_1 = or disjoint i64 %shr.i_tmr_1, %shl.i_tmr_1, !llfi_index !638
  %add.i220_tmr_2 = or disjoint i64 %shr.i_tmr_2, %shl.i_tmr_2, !llfi_index !639
  %shl1.i = shl i64 %x.addr.014.i, 2, !llfi_index !640
  %shl1.i_tmr_1 = shl i64 %x.addr.014.i, 2, !llfi_index !641
  %shl1.i_tmr_2 = shl i64 %x.addr.014.i, 2, !llfi_index !642
  %shl2.i = shl i64 %a.015.i, 1, !llfi_index !643
  %shl2.i_tmr_1 = shl i64 %a.015.i, 1, !llfi_index !644
  %shl2.i_tmr_2 = shl i64 %a.015.i, 1, !llfi_index !645
  %shl3.i = shl i64 %a.015.i, 2, !llfi_index !646
  %shl3.i_tmr_1 = shl i64 %a.015.i, 2, !llfi_index !647
  %shl3.i_tmr_2 = shl i64 %a.015.i, 2, !llfi_index !648
  %cmp5.not.not.i = icmp ugt i64 %add.i220, %shl3.i, !llfi_index !649
  %cmp5.not.not.i_tmr_1 = icmp ugt i64 %add.i220_tmr_1, %shl3.i_tmr_1, !llfi_index !650
  %cmp5.not.not.i_tmr_2 = icmp ugt i64 %add.i220_tmr_2, %shl3.i_tmr_2, !llfi_index !651
  %add4.neg.i = xor i64 %shl3.i, -1, !llfi_index !652
  %add4.neg.i_tmr_1 = xor i64 %shl3.i_tmr_1, -1, !llfi_index !653
  %add4.neg.i_tmr_2 = xor i64 %shl3.i_tmr_2, -1, !llfi_index !654
  %inc.i = zext i1 %cmp5.not.not.i to i64, !llfi_index !655
  %inc.i_tmr_1 = zext i1 %cmp5.not.not.i_tmr_1 to i64, !llfi_index !656
  %inc.i_tmr_2 = zext i1 %cmp5.not.not.i_tmr_2 to i64, !llfi_index !657
  %a.1.i = or disjoint i64 %shl2.i, %inc.i, !llfi_index !658
  %a.1.i_tmr_1 = or disjoint i64 %shl2.i_tmr_1, %inc.i_tmr_1, !llfi_index !659
  %a.1.i_tmr_2 = or disjoint i64 %shl2.i_tmr_2, %inc.i_tmr_2, !llfi_index !660
  %sub.i = select i1 %cmp5.not.not.i, i64 %add4.neg.i, i64 0, !llfi_index !661
  %sub.i_tmr_1 = select i1 %cmp5.not.not.i_tmr_1, i64 %add4.neg.i_tmr_1, i64 0, !llfi_index !662
  %sub.i_tmr_2 = select i1 %cmp5.not.not.i_tmr_2, i64 %add4.neg.i_tmr_2, i64 0, !llfi_index !663
  %r.1.i = add i64 %sub.i, %add.i220, !llfi_index !664
  %r.1.i_tmr_1 = add i64 %sub.i_tmr_1, %add.i220_tmr_1, !llfi_index !665
  %r.1.i_tmr_2 = add i64 %sub.i_tmr_2, %add.i220_tmr_2, !llfi_index !666
  %inc6.i = add nuw nsw i32 %i.017.i, 1, !llfi_index !667
  %inc6.i_tmr_1 = add nuw nsw i32 %i.017.i, 1, !llfi_index !668
  %inc6.i_tmr_2 = add nuw nsw i32 %i.017.i, 1, !llfi_index !669
  %exitcond.not.i = icmp eq i32 %inc6.i, 32, !llfi_index !670
  %exitcond.not.i_tmr_1 = icmp eq i32 %inc6.i_tmr_1, 32, !llfi_index !671
  %exitcond.not.i_tmr_2 = icmp eq i32 %inc6.i_tmr_2, 32, !llfi_index !672
  %tmr.compare.orig.copy1231 = icmp eq i32 %inc6.i, %inc6.i_tmr_1, !llfi_index !673
  %tmr.compare.orig.copy2232 = icmp eq i32 %inc6.i, %inc6.i_tmr_2, !llfi_index !674
  %tmr.compare.copies233 = icmp eq i32 %inc6.i_tmr_1, %inc6.i_tmr_2, !llfi_index !675
  %tmr.original.majority234 = or i1 %tmr.compare.orig.copy1231, %tmr.compare.orig.copy2232, !llfi_index !676
  %tmr.any.majority235 = or i1 %tmr.original.majority234, %tmr.compare.copies233, !llfi_index !677
  br i1 %tmr.any.majority235, label %61, label %60, !llfi_index !678

60:                                               ; preds = %for.body.i
  call void @llvm.trap(), !llfi_index !679
  unreachable, !llfi_index !680

61:                                               ; preds = %for.body.i
  %tmr.voted236 = select i1 %tmr.original.majority234, i32 %inc6.i, i32 %inc6.i_tmr_1, !llfi_index !681
  %tmr.compare.orig.copy1237 = icmp eq i64 %r.1.i, %r.1.i_tmr_1, !llfi_index !682
  %tmr.compare.orig.copy2238 = icmp eq i64 %r.1.i, %r.1.i_tmr_2, !llfi_index !683
  %tmr.compare.copies239 = icmp eq i64 %r.1.i_tmr_1, %r.1.i_tmr_2, !llfi_index !684
  %tmr.original.majority240 = or i1 %tmr.compare.orig.copy1237, %tmr.compare.orig.copy2238, !llfi_index !685
  %tmr.any.majority241 = or i1 %tmr.original.majority240, %tmr.compare.copies239, !llfi_index !686
  br i1 %tmr.any.majority241, label %63, label %62, !llfi_index !687

62:                                               ; preds = %61
  call void @llvm.trap(), !llfi_index !688
  unreachable, !llfi_index !689

63:                                               ; preds = %61
  %tmr.voted242 = select i1 %tmr.original.majority240, i64 %r.1.i, i64 %r.1.i_tmr_1, !llfi_index !690
  %tmr.compare.orig.copy1243 = icmp eq i64 %a.1.i, %a.1.i_tmr_1, !llfi_index !691
  %tmr.compare.orig.copy2244 = icmp eq i64 %a.1.i, %a.1.i_tmr_2, !llfi_index !692
  %tmr.compare.copies245 = icmp eq i64 %a.1.i_tmr_1, %a.1.i_tmr_2, !llfi_index !693
  %tmr.original.majority246 = or i1 %tmr.compare.orig.copy1243, %tmr.compare.orig.copy2244, !llfi_index !694
  %tmr.any.majority247 = or i1 %tmr.original.majority246, %tmr.compare.copies245, !llfi_index !695
  br i1 %tmr.any.majority247, label %65, label %64, !llfi_index !696

64:                                               ; preds = %63
  call void @llvm.trap(), !llfi_index !697
  unreachable, !llfi_index !698

65:                                               ; preds = %63
  %tmr.voted248 = select i1 %tmr.original.majority246, i64 %a.1.i, i64 %a.1.i_tmr_1, !llfi_index !699
  %tmr.compare.orig.copy1249 = icmp eq i64 %shl1.i, %shl1.i_tmr_1, !llfi_index !700
  %tmr.compare.orig.copy2250 = icmp eq i64 %shl1.i, %shl1.i_tmr_2, !llfi_index !701
  %tmr.compare.copies251 = icmp eq i64 %shl1.i_tmr_1, %shl1.i_tmr_2, !llfi_index !702
  %tmr.original.majority252 = or i1 %tmr.compare.orig.copy1249, %tmr.compare.orig.copy2250, !llfi_index !703
  %tmr.any.majority253 = or i1 %tmr.original.majority252, %tmr.compare.copies251, !llfi_index !704
  br i1 %tmr.any.majority253, label %67, label %66, !llfi_index !705

66:                                               ; preds = %65
  call void @llvm.trap(), !llfi_index !706
  unreachable, !llfi_index !707

67:                                               ; preds = %65
  %tmr.voted254 = select i1 %tmr.original.majority252, i64 %shl1.i, i64 %shl1.i_tmr_1, !llfi_index !708
  %tmr.compare.orig.copy1255 = icmp eq i1 %exitcond.not.i, %exitcond.not.i_tmr_1, !llfi_index !709
  %tmr.compare.orig.copy2256 = icmp eq i1 %exitcond.not.i, %exitcond.not.i_tmr_2, !llfi_index !710
  %tmr.compare.copies257 = icmp eq i1 %exitcond.not.i_tmr_1, %exitcond.not.i_tmr_2, !llfi_index !711
  %tmr.original.majority258 = or i1 %tmr.compare.orig.copy1255, %tmr.compare.orig.copy2256, !llfi_index !712
  %tmr.any.majority259 = or i1 %tmr.original.majority258, %tmr.compare.copies257, !llfi_index !713
  br i1 %tmr.any.majority259, label %69, label %68, !llfi_index !714

68:                                               ; preds = %67
  call void @llvm.trap(), !llfi_index !715
  unreachable, !llfi_index !716

69:                                               ; preds = %67
  %tmr.voted260 = select i1 %tmr.original.majority258, i1 %exitcond.not.i, i1 %exitcond.not.i_tmr_1, !llfi_index !717
  br i1 %tmr.voted260, label %usqrt.exit, label %for.body.i, !llvm.loop !718, !llfi_index !719

usqrt.exit:                                       ; preds = %69
  %q.sroa.0.0.extract.trunc = trunc i64 %a.1.i to i32, !llfi_index !720
  %q.sroa.0.0.extract.trunc_tmr_1 = trunc i64 %a.1.i_tmr_1 to i32, !llfi_index !721
  %q.sroa.0.0.extract.trunc_tmr_2 = trunc i64 %a.1.i_tmr_2 to i32, !llfi_index !722
  %original_10 = trunc nuw nsw i64 %indvars.iv270 to i32, !llfi_index !723
  %original_10_tmr_1 = trunc nuw nsw i64 %indvars.iv270 to i32, !llfi_index !724
  %original_10_tmr_2 = trunc nuw nsw i64 %indvars.iv270 to i32, !llfi_index !725
  %tmr.compare.orig.copy1261 = icmp eq i32 %original_10, %original_10_tmr_1, !llfi_index !726
  %tmr.compare.orig.copy2262 = icmp eq i32 %original_10, %original_10_tmr_2, !llfi_index !727
  %tmr.compare.copies263 = icmp eq i32 %original_10_tmr_1, %original_10_tmr_2, !llfi_index !728
  %tmr.original.majority264 = or i1 %tmr.compare.orig.copy1261, %tmr.compare.orig.copy2262, !llfi_index !729
  %tmr.any.majority265 = or i1 %tmr.original.majority264, %tmr.compare.copies263, !llfi_index !730
  br i1 %tmr.any.majority265, label %71, label %70, !llfi_index !731

70:                                               ; preds = %usqrt.exit
  call void @llvm.trap(), !llfi_index !732
  unreachable, !llfi_index !733

71:                                               ; preds = %usqrt.exit
  %tmr.voted266 = select i1 %tmr.original.majority264, i32 %original_10, i32 %original_10_tmr_1, !llfi_index !734
  %tmr.compare.orig.copy1267 = icmp eq i32 %q.sroa.0.0.extract.trunc, %q.sroa.0.0.extract.trunc_tmr_1, !llfi_index !735
  %tmr.compare.orig.copy2268 = icmp eq i32 %q.sroa.0.0.extract.trunc, %q.sroa.0.0.extract.trunc_tmr_2, !llfi_index !736
  %tmr.compare.copies269 = icmp eq i32 %q.sroa.0.0.extract.trunc_tmr_1, %q.sroa.0.0.extract.trunc_tmr_2, !llfi_index !737
  %tmr.original.majority270 = or i1 %tmr.compare.orig.copy1267, %tmr.compare.orig.copy2268, !llfi_index !738
  %tmr.any.majority271 = or i1 %tmr.original.majority270, %tmr.compare.copies269, !llfi_index !739
  br i1 %tmr.any.majority271, label %73, label %72, !llfi_index !740

72:                                               ; preds = %71
  call void @llvm.trap(), !llfi_index !741
  unreachable, !llfi_index !742

73:                                               ; preds = %71
  %tmr.voted272 = select i1 %tmr.original.majority270, i32 %q.sroa.0.0.extract.trunc, i32 %q.sroa.0.0.extract.trunc_tmr_1, !llfi_index !743
  %call78 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, i32 noundef %tmr.voted266, i32 noundef %tmr.voted272), !llfi_index !744
  %indvars.iv.next271 = add nuw nsw i64 %indvars.iv270, 1, !llfi_index !745
  %indvars.iv.next271_tmr_1 = add nuw nsw i64 %indvars.iv270, 1, !llfi_index !746
  %indvars.iv.next271_tmr_2 = add nuw nsw i64 %indvars.iv270, 1, !llfi_index !747
  %exitcond273.not = icmp eq i64 %indvars.iv.next271, 1001, !llfi_index !748
  %exitcond273.not_tmr_1 = icmp eq i64 %indvars.iv.next271_tmr_1, 1001, !llfi_index !749
  %exitcond273.not_tmr_2 = icmp eq i64 %indvars.iv.next271_tmr_2, 1001, !llfi_index !750
  %tmr.compare.orig.copy1225 = icmp eq i64 %indvars.iv.next271, %indvars.iv.next271_tmr_1, !llfi_index !751
  %tmr.compare.orig.copy2226 = icmp eq i64 %indvars.iv.next271, %indvars.iv.next271_tmr_2, !llfi_index !752
  %tmr.compare.copies227 = icmp eq i64 %indvars.iv.next271_tmr_1, %indvars.iv.next271_tmr_2, !llfi_index !753
  %tmr.original.majority228 = or i1 %tmr.compare.orig.copy1225, %tmr.compare.orig.copy2226, !llfi_index !754
  %tmr.any.majority229 = or i1 %tmr.original.majority228, %tmr.compare.copies227, !llfi_index !755
  br i1 %tmr.any.majority229, label %75, label %74, !llfi_index !756

74:                                               ; preds = %73
  call void @llvm.trap(), !llfi_index !757
  unreachable, !llfi_index !758

75:                                               ; preds = %73
  %tmr.voted230 = select i1 %tmr.original.majority228, i64 %indvars.iv.next271, i64 %indvars.iv.next271_tmr_1, !llfi_index !759
  %tmr.compare.orig.copy1273 = icmp eq i1 %exitcond273.not, %exitcond273.not_tmr_1, !llfi_index !760
  %tmr.compare.orig.copy2274 = icmp eq i1 %exitcond273.not, %exitcond273.not_tmr_2, !llfi_index !761
  %tmr.compare.copies275 = icmp eq i1 %exitcond273.not_tmr_1, %exitcond273.not_tmr_2, !llfi_index !762
  %tmr.original.majority276 = or i1 %tmr.compare.orig.copy1273, %tmr.compare.orig.copy2274, !llfi_index !763
  %tmr.any.majority277 = or i1 %tmr.original.majority276, %tmr.compare.copies275, !llfi_index !764
  br i1 %tmr.any.majority277, label %77, label %76, !llfi_index !765

76:                                               ; preds = %75
  call void @llvm.trap(), !llfi_index !766
  unreachable, !llfi_index !767

77:                                               ; preds = %75
  %tmr.voted278 = select i1 %tmr.original.majority276, i1 %exitcond273.not, i1 %exitcond273.not_tmr_1, !llfi_index !768
  br i1 %tmr.voted278, label %for.body.i221.preheader, label %for.body77, !llvm.loop !769, !llfi_index !770

for.body.i221.preheader:                          ; preds = %77
  %call83 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6, i64 noundef 1072497001, i32 noundef 2146238464), !llfi_index !771
  %puts156 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.12), !llfi_index !772
  br label %for.body88, !llfi_index !773

for.body88:                                       ; preds = %85, %for.body.i221.preheader
  %X.0260.int = phi i32 [ 0, %for.body.i221.preheader ], [ %tmr.voted284, %85 ], !llfi_index !774
  %indvar.conv275 = uitofp nneg i32 %X.0260.int to double, !llfi_index !775
  %indvar.conv275_tmr_1 = uitofp nneg i32 %X.0260.int to double, !llfi_index !776
  %indvar.conv275_tmr_2 = uitofp nneg i32 %X.0260.int to double, !llfi_index !777
  %mul90 = fmul double %indvar.conv275, 0x400921FB54442D18, !llfi_index !778
  %mul90_tmr_1 = fmul double %indvar.conv275_tmr_1, 0x400921FB54442D18, !llfi_index !779
  %mul90_tmr_2 = fmul double %indvar.conv275_tmr_2, 0x400921FB54442D18, !llfi_index !780
  %div = fdiv double %mul90, 1.800000e+02, !llfi_index !781
  %div_tmr_1 = fdiv double %mul90_tmr_1, 1.800000e+02, !llfi_index !782
  %div_tmr_2 = fdiv double %mul90_tmr_2, 1.800000e+02, !llfi_index !783
  %tmr.bits285 = bitcast double %indvar.conv275 to i64, !llfi_index !784
  %tmr.bits286 = bitcast double %indvar.conv275_tmr_1 to i64, !llfi_index !785
  %tmr.bits287 = bitcast double %indvar.conv275_tmr_2 to i64, !llfi_index !786
  %tmr.compare.orig.copy1288 = icmp eq i64 %tmr.bits285, %tmr.bits286, !llfi_index !787
  %tmr.compare.orig.copy2289 = icmp eq i64 %tmr.bits285, %tmr.bits287, !llfi_index !788
  %tmr.compare.copies290 = icmp eq i64 %tmr.bits286, %tmr.bits287, !llfi_index !789
  %tmr.original.majority291 = or i1 %tmr.compare.orig.copy1288, %tmr.compare.orig.copy2289, !llfi_index !790
  %tmr.any.majority292 = or i1 %tmr.original.majority291, %tmr.compare.copies290, !llfi_index !791
  br i1 %tmr.any.majority292, label %79, label %78, !llfi_index !792

78:                                               ; preds = %for.body88
  call void @llvm.trap(), !llfi_index !793
  unreachable, !llfi_index !794

79:                                               ; preds = %for.body88
  %tmr.voted293 = select i1 %tmr.original.majority291, double %indvar.conv275, double %indvar.conv275_tmr_1, !llfi_index !795
  %tmr.bits294 = bitcast double %div to i64, !llfi_index !796
  %tmr.bits295 = bitcast double %div_tmr_1 to i64, !llfi_index !797
  %tmr.bits296 = bitcast double %div_tmr_2 to i64, !llfi_index !798
  %tmr.compare.orig.copy1297 = icmp eq i64 %tmr.bits294, %tmr.bits295, !llfi_index !799
  %tmr.compare.orig.copy2298 = icmp eq i64 %tmr.bits294, %tmr.bits296, !llfi_index !800
  %tmr.compare.copies299 = icmp eq i64 %tmr.bits295, %tmr.bits296, !llfi_index !801
  %tmr.original.majority300 = or i1 %tmr.compare.orig.copy1297, %tmr.compare.orig.copy2298, !llfi_index !802
  %tmr.any.majority301 = or i1 %tmr.original.majority300, %tmr.compare.copies299, !llfi_index !803
  br i1 %tmr.any.majority301, label %81, label %80, !llfi_index !804

80:                                               ; preds = %79
  call void @llvm.trap(), !llfi_index !805
  unreachable, !llfi_index !806

81:                                               ; preds = %79
  %tmr.voted302 = select i1 %tmr.original.majority300, double %div, double %div_tmr_1, !llfi_index !807
  %call91 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.8, double noundef %tmr.voted293, double noundef %tmr.voted302), !llfi_index !808
  %add93.int = add nuw nsw i32 %X.0260.int, 1, !llfi_index !809
  %add93.int_tmr_1 = add nuw nsw i32 %X.0260.int, 1, !llfi_index !810
  %add93.int_tmr_2 = add nuw nsw i32 %X.0260.int, 1, !llfi_index !811
  %exitcond276 = icmp eq i32 %add93.int, 361, !llfi_index !812
  %exitcond276_tmr_1 = icmp eq i32 %add93.int_tmr_1, 361, !llfi_index !813
  %exitcond276_tmr_2 = icmp eq i32 %add93.int_tmr_2, 361, !llfi_index !814
  %tmr.compare.orig.copy1279 = icmp eq i32 %add93.int, %add93.int_tmr_1, !llfi_index !815
  %tmr.compare.orig.copy2280 = icmp eq i32 %add93.int, %add93.int_tmr_2, !llfi_index !816
  %tmr.compare.copies281 = icmp eq i32 %add93.int_tmr_1, %add93.int_tmr_2, !llfi_index !817
  %tmr.original.majority282 = or i1 %tmr.compare.orig.copy1279, %tmr.compare.orig.copy2280, !llfi_index !818
  %tmr.any.majority283 = or i1 %tmr.original.majority282, %tmr.compare.copies281, !llfi_index !819
  br i1 %tmr.any.majority283, label %83, label %82, !llfi_index !820

82:                                               ; preds = %81
  call void @llvm.trap(), !llfi_index !821
  unreachable, !llfi_index !822

83:                                               ; preds = %81
  %tmr.voted284 = select i1 %tmr.original.majority282, i32 %add93.int, i32 %add93.int_tmr_1, !llfi_index !823
  %tmr.compare.orig.copy1303 = icmp eq i1 %exitcond276, %exitcond276_tmr_1, !llfi_index !824
  %tmr.compare.orig.copy2304 = icmp eq i1 %exitcond276, %exitcond276_tmr_2, !llfi_index !825
  %tmr.compare.copies305 = icmp eq i1 %exitcond276_tmr_1, %exitcond276_tmr_2, !llfi_index !826
  %tmr.original.majority306 = or i1 %tmr.compare.orig.copy1303, %tmr.compare.orig.copy2304, !llfi_index !827
  %tmr.any.majority307 = or i1 %tmr.original.majority306, %tmr.compare.copies305, !llfi_index !828
  br i1 %tmr.any.majority307, label %85, label %84, !llfi_index !829

84:                                               ; preds = %83
  call void @llvm.trap(), !llfi_index !830
  unreachable, !llfi_index !831

85:                                               ; preds = %83
  %tmr.voted308 = select i1 %tmr.original.majority306, i1 %exitcond276, i1 %exitcond276_tmr_1, !llfi_index !832
  br i1 %tmr.voted308, label %for.end94, label %for.body88, !llvm.loop !833, !llfi_index !834

for.end94:                                        ; preds = %85
  %putchar157 = tail call i32 @putchar(i32 10), !llfi_index !835
  br label %for.body102, !llfi_index !836

for.body102:                                      ; preds = %91, %for.end94
  %X.1261 = phi double [ 0.000000e+00, %for.end94 ], [ %tmr.voted317, %91 ], !llfi_index !837
  %mul103 = fmul double %X.1261, 1.800000e+02, !llfi_index !838
  %mul103_tmr_1 = fmul double %X.1261, 1.800000e+02, !llfi_index !839
  %mul103_tmr_2 = fmul double %X.1261, 1.800000e+02, !llfi_index !840
  %div106 = fdiv double %mul103, 0x400921FB54442D18, !llfi_index !841
  %div106_tmr_1 = fdiv double %mul103_tmr_1, 0x400921FB54442D18, !llfi_index !842
  %div106_tmr_2 = fdiv double %mul103_tmr_2, 0x400921FB54442D18, !llfi_index !843
  %tmr.bits318 = bitcast double %div106 to i64, !llfi_index !844
  %tmr.bits319 = bitcast double %div106_tmr_1 to i64, !llfi_index !845
  %tmr.bits320 = bitcast double %div106_tmr_2 to i64, !llfi_index !846
  %tmr.compare.orig.copy1321 = icmp eq i64 %tmr.bits318, %tmr.bits319, !llfi_index !847
  %tmr.compare.orig.copy2322 = icmp eq i64 %tmr.bits318, %tmr.bits320, !llfi_index !848
  %tmr.compare.copies323 = icmp eq i64 %tmr.bits319, %tmr.bits320, !llfi_index !849
  %tmr.original.majority324 = or i1 %tmr.compare.orig.copy1321, %tmr.compare.orig.copy2322, !llfi_index !850
  %tmr.any.majority325 = or i1 %tmr.original.majority324, %tmr.compare.copies323, !llfi_index !851
  br i1 %tmr.any.majority325, label %87, label %86, !llfi_index !852

86:                                               ; preds = %for.body102
  call void @llvm.trap(), !llfi_index !853
  unreachable, !llfi_index !854

87:                                               ; preds = %for.body102
  %tmr.voted326 = select i1 %tmr.original.majority324, double %div106, double %div106_tmr_1, !llfi_index !855
  %call107 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.10, double noundef %X.1261, double noundef %tmr.voted326), !llfi_index !856
  %add112 = fadd double %X.1261, 0x3F91DF46A2529D39, !llfi_index !857
  %add112_tmr_1 = fadd double %X.1261, 0x3F91DF46A2529D39, !llfi_index !858
  %add112_tmr_2 = fadd double %X.1261, 0x3F91DF46A2529D39, !llfi_index !859
  %cmp100 = fcmp ugt double %add112, 0x401921FB97600B9B, !llfi_index !860
  %cmp100_tmr_1 = fcmp ugt double %add112_tmr_1, 0x401921FB97600B9B, !llfi_index !861
  %cmp100_tmr_2 = fcmp ugt double %add112_tmr_2, 0x401921FB97600B9B, !llfi_index !862
  %tmr.bits309 = bitcast double %add112 to i64, !llfi_index !863
  %tmr.bits310 = bitcast double %add112_tmr_1 to i64, !llfi_index !864
  %tmr.bits311 = bitcast double %add112_tmr_2 to i64, !llfi_index !865
  %tmr.compare.orig.copy1312 = icmp eq i64 %tmr.bits309, %tmr.bits310, !llfi_index !866
  %tmr.compare.orig.copy2313 = icmp eq i64 %tmr.bits309, %tmr.bits311, !llfi_index !867
  %tmr.compare.copies314 = icmp eq i64 %tmr.bits310, %tmr.bits311, !llfi_index !868
  %tmr.original.majority315 = or i1 %tmr.compare.orig.copy1312, %tmr.compare.orig.copy2313, !llfi_index !869
  %tmr.any.majority316 = or i1 %tmr.original.majority315, %tmr.compare.copies314, !llfi_index !870
  br i1 %tmr.any.majority316, label %89, label %88, !llfi_index !871

88:                                               ; preds = %87
  call void @llvm.trap(), !llfi_index !872
  unreachable, !llfi_index !873

89:                                               ; preds = %87
  %tmr.voted317 = select i1 %tmr.original.majority315, double %add112, double %add112_tmr_1, !llfi_index !874
  %tmr.compare.orig.copy1327 = icmp eq i1 %cmp100, %cmp100_tmr_1, !llfi_index !875
  %tmr.compare.orig.copy2328 = icmp eq i1 %cmp100, %cmp100_tmr_2, !llfi_index !876
  %tmr.compare.copies329 = icmp eq i1 %cmp100_tmr_1, %cmp100_tmr_2, !llfi_index !877
  %tmr.original.majority330 = or i1 %tmr.compare.orig.copy1327, %tmr.compare.orig.copy2328, !llfi_index !878
  %tmr.any.majority331 = or i1 %tmr.original.majority330, %tmr.compare.copies329, !llfi_index !879
  br i1 %tmr.any.majority331, label %91, label %90, !llfi_index !880

90:                                               ; preds = %89
  call void @llvm.trap(), !llfi_index !881
  unreachable, !llfi_index !882

91:                                               ; preds = %89
  %tmr.voted332 = select i1 %tmr.original.majority330, i1 %cmp100, i1 %cmp100_tmr_1, !llfi_index !883
  br i1 %tmr.voted332, label %for.end113, label %for.body102, !llvm.loop !884, !llfi_index !885

for.end113:                                       ; preds = %91
  ret i32 0, !llfi_index !886
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #1

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: write, errnomem: write) uwtable
define dso_local void @SolveCubic(double noundef %a, double noundef %b, double noundef %c, double noundef %d, ptr noundef writeonly captures(none) initializes((0, 4)) %solutions, ptr noundef writeonly captures(none) initializes((0, 8)) %x) local_unnamed_addr #2 {
entry:
  %div = fdiv double %b, %a, !llfi_index !887
  %div_tmr_1 = fdiv double %b, %a, !llfi_index !888
  %div_tmr_2 = fdiv double %b, %a, !llfi_index !889
  %conv = fpext double %div to x86_fp80, !llfi_index !890
  %conv_tmr_1 = fpext double %div_tmr_1 to x86_fp80, !llfi_index !891
  %conv_tmr_2 = fpext double %div_tmr_2 to x86_fp80, !llfi_index !892
  %div1 = fdiv double %c, %a, !llfi_index !893
  %div1_tmr_1 = fdiv double %c, %a, !llfi_index !894
  %div1_tmr_2 = fdiv double %c, %a, !llfi_index !895
  %conv2 = fpext double %div1 to x86_fp80, !llfi_index !896
  %conv2_tmr_1 = fpext double %div1_tmr_1 to x86_fp80, !llfi_index !897
  %conv2_tmr_2 = fpext double %div1_tmr_2 to x86_fp80, !llfi_index !898
  %div3 = fdiv double %d, %a, !llfi_index !899
  %div3_tmr_1 = fdiv double %d, %a, !llfi_index !900
  %div3_tmr_2 = fdiv double %d, %a, !llfi_index !901
  %conv4 = fpext double %div3 to x86_fp80, !llfi_index !902
  %conv4_tmr_1 = fpext double %div3_tmr_1 to x86_fp80, !llfi_index !903
  %conv4_tmr_2 = fpext double %div3_tmr_2 to x86_fp80, !llfi_index !904
  %neg = fmul x86_fp80 %conv2, 0xKC000C000000000000000, !llfi_index !905
  %neg_tmr_1 = fmul x86_fp80 %conv2_tmr_1, 0xKC000C000000000000000, !llfi_index !906
  %neg_tmr_2 = fmul x86_fp80 %conv2_tmr_2, 0xKC000C000000000000000, !llfi_index !907
  %original_0 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %conv, x86_fp80 %conv, x86_fp80 %neg), !llfi_index !908
  %original_0_tmr_1 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %conv_tmr_1, x86_fp80 %conv_tmr_1, x86_fp80 %neg_tmr_1), !llfi_index !909
  %original_0_tmr_2 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %conv_tmr_2, x86_fp80 %conv_tmr_2, x86_fp80 %neg_tmr_2), !llfi_index !910
  %div6 = fdiv x86_fp80 %original_0, 0xK40029000000000000000, !llfi_index !911
  %div6_tmr_1 = fdiv x86_fp80 %original_0_tmr_1, 0xK40029000000000000000, !llfi_index !912
  %div6_tmr_2 = fdiv x86_fp80 %original_0_tmr_2, 0xK40029000000000000000, !llfi_index !913
  %mul = fmul x86_fp80 %conv, 0xK40008000000000000000, !llfi_index !914
  %mul_tmr_1 = fmul x86_fp80 %conv_tmr_1, 0xK40008000000000000000, !llfi_index !915
  %mul_tmr_2 = fmul x86_fp80 %conv_tmr_2, 0xK40008000000000000000, !llfi_index !916
  %mul7 = fmul x86_fp80 %mul, %conv, !llfi_index !917
  %mul7_tmr_1 = fmul x86_fp80 %mul_tmr_1, %conv_tmr_1, !llfi_index !918
  %mul7_tmr_2 = fmul x86_fp80 %mul_tmr_2, %conv_tmr_2, !llfi_index !919
  %mul9 = fmul x86_fp80 %conv, 0xK40029000000000000000, !llfi_index !920
  %mul9_tmr_1 = fmul x86_fp80 %conv_tmr_1, 0xK40029000000000000000, !llfi_index !921
  %mul9_tmr_2 = fmul x86_fp80 %conv_tmr_2, 0xK40029000000000000000, !llfi_index !922
  %original_1 = fneg x86_fp80 %conv2, !llfi_index !923
  %original_1_tmr_1 = fneg x86_fp80 %conv2_tmr_1, !llfi_index !924
  %original_1_tmr_2 = fneg x86_fp80 %conv2_tmr_2, !llfi_index !925
  %neg11 = fmul x86_fp80 %mul9, %original_1, !llfi_index !926
  %neg11_tmr_1 = fmul x86_fp80 %mul9_tmr_1, %original_1_tmr_1, !llfi_index !927
  %neg11_tmr_2 = fmul x86_fp80 %mul9_tmr_2, %original_1_tmr_2, !llfi_index !928
  %original_2 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %mul7, x86_fp80 %conv, x86_fp80 %neg11), !llfi_index !929
  %original_2_tmr_1 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %mul7_tmr_1, x86_fp80 %conv_tmr_1, x86_fp80 %neg11_tmr_1), !llfi_index !930
  %original_2_tmr_2 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %mul7_tmr_2, x86_fp80 %conv_tmr_2, x86_fp80 %neg11_tmr_2), !llfi_index !931
  %original_3 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %conv4, x86_fp80 0xK4003D800000000000000, x86_fp80 %original_2), !llfi_index !932
  %original_3_tmr_1 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %conv4_tmr_1, x86_fp80 0xK4003D800000000000000, x86_fp80 %original_2_tmr_1), !llfi_index !933
  %original_3_tmr_2 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %conv4_tmr_2, x86_fp80 0xK4003D800000000000000, x86_fp80 %original_2_tmr_2), !llfi_index !934
  %div13 = fdiv x86_fp80 %original_3, 0xK4004D800000000000000, !llfi_index !935
  %div13_tmr_1 = fdiv x86_fp80 %original_3_tmr_1, 0xK4004D800000000000000, !llfi_index !936
  %div13_tmr_2 = fdiv x86_fp80 %original_3_tmr_2, 0xK4004D800000000000000, !llfi_index !937
  %mul15 = fmul x86_fp80 %div6, %div6, !llfi_index !938
  %mul15_tmr_1 = fmul x86_fp80 %div6_tmr_1, %div6_tmr_1, !llfi_index !939
  %mul15_tmr_2 = fmul x86_fp80 %div6_tmr_2, %div6_tmr_2, !llfi_index !940
  %mul16 = fmul x86_fp80 %div6, %mul15, !llfi_index !941
  %mul16_tmr_1 = fmul x86_fp80 %div6_tmr_1, %mul15_tmr_1, !llfi_index !942
  %mul16_tmr_2 = fmul x86_fp80 %div6_tmr_2, %mul15_tmr_2, !llfi_index !943
  %neg17 = fneg x86_fp80 %mul16, !llfi_index !944
  %neg17_tmr_1 = fneg x86_fp80 %mul16_tmr_1, !llfi_index !945
  %neg17_tmr_2 = fneg x86_fp80 %mul16_tmr_2, !llfi_index !946
  %original_4 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %div13, x86_fp80 %div13, x86_fp80 %neg17), !llfi_index !947
  %original_4_tmr_1 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %div13_tmr_1, x86_fp80 %div13_tmr_1, x86_fp80 %neg17_tmr_1), !llfi_index !948
  %original_4_tmr_2 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %div13_tmr_2, x86_fp80 %div13_tmr_2, x86_fp80 %neg17_tmr_2), !llfi_index !949
  %cmp = fcmp ugt x86_fp80 %original_4, 0xK3BCC8000000000000000, !llfi_index !950
  %cmp_tmr_1 = fcmp ugt x86_fp80 %original_4_tmr_1, 0xK3BCC8000000000000000, !llfi_index !951
  %cmp_tmr_2 = fcmp ugt x86_fp80 %original_4_tmr_2, 0xK3BCC8000000000000000, !llfi_index !952
  %div80 = fdiv x86_fp80 %conv, 0xK4000C000000000000000, !llfi_index !953
  %div80_tmr_1 = fdiv x86_fp80 %conv_tmr_1, 0xK4000C000000000000000, !llfi_index !954
  %div80_tmr_2 = fdiv x86_fp80 %conv_tmr_2, 0xK4000C000000000000000, !llfi_index !955
  %tmr.compare.orig.copy1 = icmp eq i1 %cmp, %cmp_tmr_1, !llfi_index !956
  %tmr.compare.orig.copy2 = icmp eq i1 %cmp, %cmp_tmr_2, !llfi_index !957
  %tmr.compare.copies = icmp eq i1 %cmp_tmr_1, %cmp_tmr_2, !llfi_index !958
  %tmr.original.majority = or i1 %tmr.compare.orig.copy1, %tmr.compare.orig.copy2, !llfi_index !959
  %tmr.any.majority = or i1 %tmr.original.majority, %tmr.compare.copies, !llfi_index !960
  br i1 %tmr.any.majority, label %1, label %0, !llfi_index !961

0:                                                ; preds = %entry
  call void @llvm.trap(), !llfi_index !962
  unreachable, !llfi_index !963

1:                                                ; preds = %entry
  %tmr.voted = select i1 %tmr.original.majority, i1 %cmp, i1 %cmp_tmr_1, !llfi_index !964
  br i1 %tmr.voted, label %if.else, label %if.then, !llfi_index !965

if.then:                                          ; preds = %1
  store i32 3, ptr %solutions, align 4, !tbaa !156, !llfi_index !966
  %conv22 = fptrunc x86_fp80 %mul16 to double, !llfi_index !967
  %conv22_tmr_1 = fptrunc x86_fp80 %mul16_tmr_1 to double, !llfi_index !968
  %conv22_tmr_2 = fptrunc x86_fp80 %mul16_tmr_2 to double, !llfi_index !969
  %tmr.bits = bitcast double %conv22 to i64, !llfi_index !970
  %tmr.bits1 = bitcast double %conv22_tmr_1 to i64, !llfi_index !971
  %tmr.bits2 = bitcast double %conv22_tmr_2 to i64, !llfi_index !972
  %tmr.compare.orig.copy13 = icmp eq i64 %tmr.bits, %tmr.bits1, !llfi_index !973
  %tmr.compare.orig.copy24 = icmp eq i64 %tmr.bits, %tmr.bits2, !llfi_index !974
  %tmr.compare.copies5 = icmp eq i64 %tmr.bits1, %tmr.bits2, !llfi_index !975
  %tmr.original.majority6 = or i1 %tmr.compare.orig.copy13, %tmr.compare.orig.copy24, !llfi_index !976
  %tmr.any.majority7 = or i1 %tmr.original.majority6, %tmr.compare.copies5, !llfi_index !977
  br i1 %tmr.any.majority7, label %3, label %2, !llfi_index !978

2:                                                ; preds = %if.then
  call void @llvm.trap(), !llfi_index !979
  unreachable, !llfi_index !980

3:                                                ; preds = %if.then
  %tmr.voted8 = select i1 %tmr.original.majority6, double %conv22, double %conv22_tmr_1, !llfi_index !981
  %call = tail call double @sqrt(double noundef %tmr.voted8) #9, !tbaa !156, !llfi_index !982
  %conv23 = fpext double %call to x86_fp80, !llfi_index !983
  %conv23_tmr_1 = fpext double %call to x86_fp80, !llfi_index !984
  %conv23_tmr_2 = fpext double %call to x86_fp80, !llfi_index !985
  %div24 = fdiv x86_fp80 %div13, %conv23, !llfi_index !986
  %div24_tmr_1 = fdiv x86_fp80 %div13_tmr_1, %conv23_tmr_1, !llfi_index !987
  %div24_tmr_2 = fdiv x86_fp80 %div13_tmr_2, %conv23_tmr_2, !llfi_index !988
  %conv25 = fptrunc x86_fp80 %div24 to double, !llfi_index !989
  %conv25_tmr_1 = fptrunc x86_fp80 %div24_tmr_1 to double, !llfi_index !990
  %conv25_tmr_2 = fptrunc x86_fp80 %div24_tmr_2 to double, !llfi_index !991
  %tmr.bits9 = bitcast double %conv25 to i64, !llfi_index !992
  %tmr.bits10 = bitcast double %conv25_tmr_1 to i64, !llfi_index !993
  %tmr.bits11 = bitcast double %conv25_tmr_2 to i64, !llfi_index !994
  %tmr.compare.orig.copy112 = icmp eq i64 %tmr.bits9, %tmr.bits10, !llfi_index !995
  %tmr.compare.orig.copy213 = icmp eq i64 %tmr.bits9, %tmr.bits11, !llfi_index !996
  %tmr.compare.copies14 = icmp eq i64 %tmr.bits10, %tmr.bits11, !llfi_index !997
  %tmr.original.majority15 = or i1 %tmr.compare.orig.copy112, %tmr.compare.orig.copy213, !llfi_index !998
  %tmr.any.majority16 = or i1 %tmr.original.majority15, %tmr.compare.copies14, !llfi_index !999
  br i1 %tmr.any.majority16, label %5, label %4, !llfi_index !1000

4:                                                ; preds = %3
  call void @llvm.trap(), !llfi_index !1001
  unreachable, !llfi_index !1002

5:                                                ; preds = %3
  %tmr.voted17 = select i1 %tmr.original.majority15, double %conv25, double %conv25_tmr_1, !llfi_index !1003
  %call26 = tail call double @acos(double noundef %tmr.voted17) #9, !tbaa !156, !llfi_index !1004
  %conv27 = fptrunc x86_fp80 %div6 to double, !llfi_index !1005
  %conv27_tmr_1 = fptrunc x86_fp80 %div6_tmr_1 to double, !llfi_index !1006
  %conv27_tmr_2 = fptrunc x86_fp80 %div6_tmr_2 to double, !llfi_index !1007
  %tmr.bits18 = bitcast double %conv27 to i64, !llfi_index !1008
  %tmr.bits19 = bitcast double %conv27_tmr_1 to i64, !llfi_index !1009
  %tmr.bits20 = bitcast double %conv27_tmr_2 to i64, !llfi_index !1010
  %tmr.compare.orig.copy121 = icmp eq i64 %tmr.bits18, %tmr.bits19, !llfi_index !1011
  %tmr.compare.orig.copy222 = icmp eq i64 %tmr.bits18, %tmr.bits20, !llfi_index !1012
  %tmr.compare.copies23 = icmp eq i64 %tmr.bits19, %tmr.bits20, !llfi_index !1013
  %tmr.original.majority24 = or i1 %tmr.compare.orig.copy121, %tmr.compare.orig.copy222, !llfi_index !1014
  %tmr.any.majority25 = or i1 %tmr.original.majority24, %tmr.compare.copies23, !llfi_index !1015
  br i1 %tmr.any.majority25, label %7, label %6, !llfi_index !1016

6:                                                ; preds = %5
  call void @llvm.trap(), !llfi_index !1017
  unreachable, !llfi_index !1018

7:                                                ; preds = %5
  %tmr.voted26 = select i1 %tmr.original.majority24, double %conv27, double %conv27_tmr_1, !llfi_index !1019
  %call28 = tail call double @sqrt(double noundef %tmr.voted26) #9, !tbaa !156, !llfi_index !1020
  %mul29 = fmul double %call28, -2.000000e+00, !llfi_index !1021
  %mul29_tmr_1 = fmul double %call28, -2.000000e+00, !llfi_index !1022
  %mul29_tmr_2 = fmul double %call28, -2.000000e+00, !llfi_index !1023
  %div30 = fdiv double %call26, 3.000000e+00, !llfi_index !1024
  %div30_tmr_1 = fdiv double %call26, 3.000000e+00, !llfi_index !1025
  %div30_tmr_2 = fdiv double %call26, 3.000000e+00, !llfi_index !1026
  %tmr.bits27 = bitcast double %div30 to i64, !llfi_index !1027
  %tmr.bits28 = bitcast double %div30_tmr_1 to i64, !llfi_index !1028
  %tmr.bits29 = bitcast double %div30_tmr_2 to i64, !llfi_index !1029
  %tmr.compare.orig.copy130 = icmp eq i64 %tmr.bits27, %tmr.bits28, !llfi_index !1030
  %tmr.compare.orig.copy231 = icmp eq i64 %tmr.bits27, %tmr.bits29, !llfi_index !1031
  %tmr.compare.copies32 = icmp eq i64 %tmr.bits28, %tmr.bits29, !llfi_index !1032
  %tmr.original.majority33 = or i1 %tmr.compare.orig.copy130, %tmr.compare.orig.copy231, !llfi_index !1033
  %tmr.any.majority34 = or i1 %tmr.original.majority33, %tmr.compare.copies32, !llfi_index !1034
  br i1 %tmr.any.majority34, label %9, label %8, !llfi_index !1035

8:                                                ; preds = %7
  call void @llvm.trap(), !llfi_index !1036
  unreachable, !llfi_index !1037

9:                                                ; preds = %7
  %tmr.voted35 = select i1 %tmr.original.majority33, double %div30, double %div30_tmr_1, !llfi_index !1038
  %call31 = tail call double @cos(double noundef %tmr.voted35) #9, !tbaa !156, !llfi_index !1039
  %mul32 = fmul double %mul29, %call31, !llfi_index !1040
  %mul32_tmr_1 = fmul double %mul29_tmr_1, %call31, !llfi_index !1041
  %mul32_tmr_2 = fmul double %mul29_tmr_2, %call31, !llfi_index !1042
  %tmr.bits36 = bitcast double %conv27 to i64, !llfi_index !1043
  %tmr.bits37 = bitcast double %conv27_tmr_1 to i64, !llfi_index !1044
  %tmr.bits38 = bitcast double %conv27_tmr_2 to i64, !llfi_index !1045
  %tmr.compare.orig.copy139 = icmp eq i64 %tmr.bits36, %tmr.bits37, !llfi_index !1046
  %tmr.compare.orig.copy240 = icmp eq i64 %tmr.bits36, %tmr.bits38, !llfi_index !1047
  %tmr.compare.copies41 = icmp eq i64 %tmr.bits37, %tmr.bits38, !llfi_index !1048
  %tmr.original.majority42 = or i1 %tmr.compare.orig.copy139, %tmr.compare.orig.copy240, !llfi_index !1049
  %tmr.any.majority43 = or i1 %tmr.original.majority42, %tmr.compare.copies41, !llfi_index !1050
  br i1 %tmr.any.majority43, label %11, label %10, !llfi_index !1051

10:                                               ; preds = %9
  call void @llvm.trap(), !llfi_index !1052
  unreachable, !llfi_index !1053

11:                                               ; preds = %9
  %tmr.voted44 = select i1 %tmr.original.majority42, double %conv27, double %conv27_tmr_1, !llfi_index !1054
  %call37 = tail call double @sqrt(double noundef %tmr.voted44) #9, !tbaa !156, !llfi_index !1055
  %mul38 = fmul double %call37, -2.000000e+00, !llfi_index !1056
  %mul38_tmr_1 = fmul double %call37, -2.000000e+00, !llfi_index !1057
  %mul38_tmr_2 = fmul double %call37, -2.000000e+00, !llfi_index !1058
  %original_5 = fadd double %call26, 0x401921FB54442D18, !llfi_index !1059
  %original_5_tmr_1 = fadd double %call26, 0x401921FB54442D18, !llfi_index !1060
  %original_5_tmr_2 = fadd double %call26, 0x401921FB54442D18, !llfi_index !1061
  %div42 = fdiv double %original_5, 3.000000e+00, !llfi_index !1062
  %div42_tmr_1 = fdiv double %original_5_tmr_1, 3.000000e+00, !llfi_index !1063
  %div42_tmr_2 = fdiv double %original_5_tmr_2, 3.000000e+00, !llfi_index !1064
  %tmr.bits45 = bitcast double %div42 to i64, !llfi_index !1065
  %tmr.bits46 = bitcast double %div42_tmr_1 to i64, !llfi_index !1066
  %tmr.bits47 = bitcast double %div42_tmr_2 to i64, !llfi_index !1067
  %tmr.compare.orig.copy148 = icmp eq i64 %tmr.bits45, %tmr.bits46, !llfi_index !1068
  %tmr.compare.orig.copy249 = icmp eq i64 %tmr.bits45, %tmr.bits47, !llfi_index !1069
  %tmr.compare.copies50 = icmp eq i64 %tmr.bits46, %tmr.bits47, !llfi_index !1070
  %tmr.original.majority51 = or i1 %tmr.compare.orig.copy148, %tmr.compare.orig.copy249, !llfi_index !1071
  %tmr.any.majority52 = or i1 %tmr.original.majority51, %tmr.compare.copies50, !llfi_index !1072
  br i1 %tmr.any.majority52, label %13, label %12, !llfi_index !1073

12:                                               ; preds = %11
  call void @llvm.trap(), !llfi_index !1074
  unreachable, !llfi_index !1075

13:                                               ; preds = %11
  %tmr.voted53 = select i1 %tmr.original.majority51, double %div42, double %div42_tmr_1, !llfi_index !1076
  %call43 = tail call double @cos(double noundef %tmr.voted53) #9, !tbaa !156, !llfi_index !1077
  %mul44 = fmul double %mul38, %call43, !llfi_index !1078
  %mul44_tmr_1 = fmul double %mul38_tmr_1, %call43, !llfi_index !1079
  %mul44_tmr_2 = fmul double %mul38_tmr_2, %call43, !llfi_index !1080
  %conv45 = fpext double %mul44 to x86_fp80, !llfi_index !1081
  %conv45_tmr_1 = fpext double %mul44_tmr_1 to x86_fp80, !llfi_index !1082
  %conv45_tmr_2 = fpext double %mul44_tmr_2 to x86_fp80, !llfi_index !1083
  %sub47 = fsub x86_fp80 %conv45, %div80, !llfi_index !1084
  %sub47_tmr_1 = fsub x86_fp80 %conv45_tmr_1, %div80_tmr_1, !llfi_index !1085
  %sub47_tmr_2 = fsub x86_fp80 %conv45_tmr_2, %div80_tmr_2, !llfi_index !1086
  %conv48 = fptrunc x86_fp80 %sub47 to double, !llfi_index !1087
  %conv48_tmr_1 = fptrunc x86_fp80 %sub47_tmr_1 to double, !llfi_index !1088
  %conv48_tmr_2 = fptrunc x86_fp80 %sub47_tmr_2 to double, !llfi_index !1089
  %arrayidx49 = getelementptr inbounds nuw i8, ptr %x, i64 8, !llfi_index !1090
  %arrayidx49_tmr_1 = getelementptr inbounds nuw i8, ptr %x, i64 8, !llfi_index !1091
  %arrayidx49_tmr_2 = getelementptr inbounds nuw i8, ptr %x, i64 8, !llfi_index !1092
  %tmr.bits54 = bitcast double %conv48 to i64, !llfi_index !1093
  %tmr.bits55 = bitcast double %conv48_tmr_1 to i64, !llfi_index !1094
  %tmr.bits56 = bitcast double %conv48_tmr_2 to i64, !llfi_index !1095
  %tmr.compare.orig.copy157 = icmp eq i64 %tmr.bits54, %tmr.bits55, !llfi_index !1096
  %tmr.compare.orig.copy258 = icmp eq i64 %tmr.bits54, %tmr.bits56, !llfi_index !1097
  %tmr.compare.copies59 = icmp eq i64 %tmr.bits55, %tmr.bits56, !llfi_index !1098
  %tmr.original.majority60 = or i1 %tmr.compare.orig.copy157, %tmr.compare.orig.copy258, !llfi_index !1099
  %tmr.any.majority61 = or i1 %tmr.original.majority60, %tmr.compare.copies59, !llfi_index !1100
  br i1 %tmr.any.majority61, label %15, label %14, !llfi_index !1101

14:                                               ; preds = %13
  call void @llvm.trap(), !llfi_index !1102
  unreachable, !llfi_index !1103

15:                                               ; preds = %13
  %tmr.voted62 = select i1 %tmr.original.majority60, double %conv48, double %conv48_tmr_1, !llfi_index !1104
  %tmr.compare.orig.copy163 = icmp eq ptr %arrayidx49, %arrayidx49_tmr_1, !llfi_index !1105
  %tmr.compare.orig.copy264 = icmp eq ptr %arrayidx49, %arrayidx49_tmr_2, !llfi_index !1106
  %tmr.compare.copies65 = icmp eq ptr %arrayidx49_tmr_1, %arrayidx49_tmr_2, !llfi_index !1107
  %tmr.original.majority66 = or i1 %tmr.compare.orig.copy163, %tmr.compare.orig.copy264, !llfi_index !1108
  %tmr.any.majority67 = or i1 %tmr.original.majority66, %tmr.compare.copies65, !llfi_index !1109
  br i1 %tmr.any.majority67, label %17, label %16, !llfi_index !1110

16:                                               ; preds = %15
  call void @llvm.trap(), !llfi_index !1111
  unreachable, !llfi_index !1112

17:                                               ; preds = %15
  %tmr.voted68 = select i1 %tmr.original.majority66, ptr %arrayidx49, ptr %arrayidx49_tmr_1, !llfi_index !1113
  store double %tmr.voted62, ptr %tmr.voted68, align 8, !tbaa !22, !llfi_index !1114
  %tmr.bits69 = bitcast double %conv27 to i64, !llfi_index !1115
  %tmr.bits70 = bitcast double %conv27_tmr_1 to i64, !llfi_index !1116
  %tmr.bits71 = bitcast double %conv27_tmr_2 to i64, !llfi_index !1117
  %tmr.compare.orig.copy172 = icmp eq i64 %tmr.bits69, %tmr.bits70, !llfi_index !1118
  %tmr.compare.orig.copy273 = icmp eq i64 %tmr.bits69, %tmr.bits71, !llfi_index !1119
  %tmr.compare.copies74 = icmp eq i64 %tmr.bits70, %tmr.bits71, !llfi_index !1120
  %tmr.original.majority75 = or i1 %tmr.compare.orig.copy172, %tmr.compare.orig.copy273, !llfi_index !1121
  %tmr.any.majority76 = or i1 %tmr.original.majority75, %tmr.compare.copies74, !llfi_index !1122
  br i1 %tmr.any.majority76, label %19, label %18, !llfi_index !1123

18:                                               ; preds = %17
  call void @llvm.trap(), !llfi_index !1124
  unreachable, !llfi_index !1125

19:                                               ; preds = %17
  %tmr.voted77 = select i1 %tmr.original.majority75, double %conv27, double %conv27_tmr_1, !llfi_index !1126
  %call51 = tail call double @sqrt(double noundef %tmr.voted77) #9, !tbaa !156, !llfi_index !1127
  %mul52 = fmul double %call51, -2.000000e+00, !llfi_index !1128
  %mul52_tmr_1 = fmul double %call51, -2.000000e+00, !llfi_index !1129
  %mul52_tmr_2 = fmul double %call51, -2.000000e+00, !llfi_index !1130
  %original_6 = fadd double %call26, 0x402921FB54442D18, !llfi_index !1131
  %original_6_tmr_1 = fadd double %call26, 0x402921FB54442D18, !llfi_index !1132
  %original_6_tmr_2 = fadd double %call26, 0x402921FB54442D18, !llfi_index !1133
  %div56 = fdiv double %original_6, 3.000000e+00, !llfi_index !1134
  %div56_tmr_1 = fdiv double %original_6_tmr_1, 3.000000e+00, !llfi_index !1135
  %div56_tmr_2 = fdiv double %original_6_tmr_2, 3.000000e+00, !llfi_index !1136
  %tmr.bits78 = bitcast double %div56 to i64, !llfi_index !1137
  %tmr.bits79 = bitcast double %div56_tmr_1 to i64, !llfi_index !1138
  %tmr.bits80 = bitcast double %div56_tmr_2 to i64, !llfi_index !1139
  %tmr.compare.orig.copy181 = icmp eq i64 %tmr.bits78, %tmr.bits79, !llfi_index !1140
  %tmr.compare.orig.copy282 = icmp eq i64 %tmr.bits78, %tmr.bits80, !llfi_index !1141
  %tmr.compare.copies83 = icmp eq i64 %tmr.bits79, %tmr.bits80, !llfi_index !1142
  %tmr.original.majority84 = or i1 %tmr.compare.orig.copy181, %tmr.compare.orig.copy282, !llfi_index !1143
  %tmr.any.majority85 = or i1 %tmr.original.majority84, %tmr.compare.copies83, !llfi_index !1144
  br i1 %tmr.any.majority85, label %21, label %20, !llfi_index !1145

20:                                               ; preds = %19
  call void @llvm.trap(), !llfi_index !1146
  unreachable, !llfi_index !1147

21:                                               ; preds = %19
  %tmr.voted86 = select i1 %tmr.original.majority84, double %div56, double %div56_tmr_1, !llfi_index !1148
  %call57 = tail call double @cos(double noundef %tmr.voted86) #9, !tbaa !156, !llfi_index !1149
  %mul58 = fmul double %mul52, %call57, !llfi_index !1150
  %mul58_tmr_1 = fmul double %mul52_tmr_1, %call57, !llfi_index !1151
  %mul58_tmr_2 = fmul double %mul52_tmr_2, %call57, !llfi_index !1152
  %conv59 = fpext double %mul58 to x86_fp80, !llfi_index !1153
  %conv59_tmr_1 = fpext double %mul58_tmr_1 to x86_fp80, !llfi_index !1154
  %conv59_tmr_2 = fpext double %mul58_tmr_2 to x86_fp80, !llfi_index !1155
  %sub61 = fsub x86_fp80 %conv59, %div80, !llfi_index !1156
  %sub61_tmr_1 = fsub x86_fp80 %conv59_tmr_1, %div80_tmr_1, !llfi_index !1157
  %sub61_tmr_2 = fsub x86_fp80 %conv59_tmr_2, %div80_tmr_2, !llfi_index !1158
  %conv62 = fptrunc x86_fp80 %sub61 to double, !llfi_index !1159
  %conv62_tmr_1 = fptrunc x86_fp80 %sub61_tmr_1 to double, !llfi_index !1160
  %conv62_tmr_2 = fptrunc x86_fp80 %sub61_tmr_2 to double, !llfi_index !1161
  %arrayidx63 = getelementptr inbounds nuw i8, ptr %x, i64 16, !llfi_index !1162
  %arrayidx63_tmr_1 = getelementptr inbounds nuw i8, ptr %x, i64 16, !llfi_index !1163
  %arrayidx63_tmr_2 = getelementptr inbounds nuw i8, ptr %x, i64 16, !llfi_index !1164
  %tmr.bits87 = bitcast double %conv62 to i64, !llfi_index !1165
  %tmr.bits88 = bitcast double %conv62_tmr_1 to i64, !llfi_index !1166
  %tmr.bits89 = bitcast double %conv62_tmr_2 to i64, !llfi_index !1167
  %tmr.compare.orig.copy190 = icmp eq i64 %tmr.bits87, %tmr.bits88, !llfi_index !1168
  %tmr.compare.orig.copy291 = icmp eq i64 %tmr.bits87, %tmr.bits89, !llfi_index !1169
  %tmr.compare.copies92 = icmp eq i64 %tmr.bits88, %tmr.bits89, !llfi_index !1170
  %tmr.original.majority93 = or i1 %tmr.compare.orig.copy190, %tmr.compare.orig.copy291, !llfi_index !1171
  %tmr.any.majority94 = or i1 %tmr.original.majority93, %tmr.compare.copies92, !llfi_index !1172
  br i1 %tmr.any.majority94, label %23, label %22, !llfi_index !1173

22:                                               ; preds = %21
  call void @llvm.trap(), !llfi_index !1174
  unreachable, !llfi_index !1175

23:                                               ; preds = %21
  %tmr.voted95 = select i1 %tmr.original.majority93, double %conv62, double %conv62_tmr_1, !llfi_index !1176
  %tmr.compare.orig.copy196 = icmp eq ptr %arrayidx63, %arrayidx63_tmr_1, !llfi_index !1177
  %tmr.compare.orig.copy297 = icmp eq ptr %arrayidx63, %arrayidx63_tmr_2, !llfi_index !1178
  %tmr.compare.copies98 = icmp eq ptr %arrayidx63_tmr_1, %arrayidx63_tmr_2, !llfi_index !1179
  %tmr.original.majority99 = or i1 %tmr.compare.orig.copy196, %tmr.compare.orig.copy297, !llfi_index !1180
  %tmr.any.majority100 = or i1 %tmr.original.majority99, %tmr.compare.copies98, !llfi_index !1181
  br i1 %tmr.any.majority100, label %25, label %24, !llfi_index !1182

24:                                               ; preds = %23
  call void @llvm.trap(), !llfi_index !1183
  unreachable, !llfi_index !1184

25:                                               ; preds = %23
  %tmr.voted101 = select i1 %tmr.original.majority99, ptr %arrayidx63, ptr %arrayidx63_tmr_1, !llfi_index !1185
  store double %tmr.voted95, ptr %tmr.voted101, align 8, !tbaa !22, !llfi_index !1186
  %tmr.bits129 = bitcast double %mul32 to i64, !llfi_index !1187
  %tmr.bits130 = bitcast double %mul32_tmr_1 to i64, !llfi_index !1188
  %tmr.bits131 = bitcast double %mul32_tmr_2 to i64, !llfi_index !1189
  %tmr.compare.orig.copy1132 = icmp eq i64 %tmr.bits129, %tmr.bits130, !llfi_index !1190
  %tmr.compare.orig.copy2133 = icmp eq i64 %tmr.bits129, %tmr.bits131, !llfi_index !1191
  %tmr.compare.copies134 = icmp eq i64 %tmr.bits130, %tmr.bits131, !llfi_index !1192
  %tmr.original.majority135 = or i1 %tmr.compare.orig.copy1132, %tmr.compare.orig.copy2133, !llfi_index !1193
  %tmr.any.majority136 = or i1 %tmr.original.majority135, %tmr.compare.copies134, !llfi_index !1194
  br i1 %tmr.any.majority136, label %27, label %26, !llfi_index !1195

26:                                               ; preds = %25
  call void @llvm.trap(), !llfi_index !1196
  unreachable, !llfi_index !1197

27:                                               ; preds = %25
  %tmr.voted137 = select i1 %tmr.original.majority135, double %mul32, double %mul32_tmr_1, !llfi_index !1198
  br label %if.end, !llfi_index !1199

if.else:                                          ; preds = %1
  %conv18 = fptrunc x86_fp80 %original_4 to double, !llfi_index !1200
  %conv18_tmr_1 = fptrunc x86_fp80 %original_4_tmr_1 to double, !llfi_index !1201
  %conv18_tmr_2 = fptrunc x86_fp80 %original_4_tmr_2 to double, !llfi_index !1202
  store i32 1, ptr %solutions, align 4, !tbaa !156, !llfi_index !1203
  %tmr.bits102 = bitcast double %conv18 to i64, !llfi_index !1204
  %tmr.bits103 = bitcast double %conv18_tmr_1 to i64, !llfi_index !1205
  %tmr.bits104 = bitcast double %conv18_tmr_2 to i64, !llfi_index !1206
  %tmr.compare.orig.copy1105 = icmp eq i64 %tmr.bits102, %tmr.bits103, !llfi_index !1207
  %tmr.compare.orig.copy2106 = icmp eq i64 %tmr.bits102, %tmr.bits104, !llfi_index !1208
  %tmr.compare.copies107 = icmp eq i64 %tmr.bits103, %tmr.bits104, !llfi_index !1209
  %tmr.original.majority108 = or i1 %tmr.compare.orig.copy1105, %tmr.compare.orig.copy2106, !llfi_index !1210
  %tmr.any.majority109 = or i1 %tmr.original.majority108, %tmr.compare.copies107, !llfi_index !1211
  br i1 %tmr.any.majority109, label %29, label %28, !llfi_index !1212

28:                                               ; preds = %if.else
  call void @llvm.trap(), !llfi_index !1213
  unreachable, !llfi_index !1214

29:                                               ; preds = %if.else
  %tmr.voted110 = select i1 %tmr.original.majority108, double %conv18, double %conv18_tmr_1, !llfi_index !1215
  %call64 = tail call double @sqrt(double noundef %tmr.voted110) #9, !tbaa !156, !llfi_index !1216
  %conv65 = fptrunc x86_fp80 %div13 to double, !llfi_index !1217
  %conv65_tmr_1 = fptrunc x86_fp80 %div13_tmr_1 to double, !llfi_index !1218
  %conv65_tmr_2 = fptrunc x86_fp80 %div13_tmr_2 to double, !llfi_index !1219
  %original_7 = tail call double @llvm.fabs.f64(double %conv65), !llfi_index !1220
  %original_7_tmr_1 = tail call double @llvm.fabs.f64(double %conv65_tmr_1), !llfi_index !1221
  %original_7_tmr_2 = tail call double @llvm.fabs.f64(double %conv65_tmr_2), !llfi_index !1222
  %add = fadd double %original_7, %call64, !llfi_index !1223
  %add_tmr_1 = fadd double %original_7_tmr_1, %call64, !llfi_index !1224
  %add_tmr_2 = fadd double %original_7_tmr_2, %call64, !llfi_index !1225
  %tmr.bits111 = bitcast double %add to i64, !llfi_index !1226
  %tmr.bits112 = bitcast double %add_tmr_1 to i64, !llfi_index !1227
  %tmr.bits113 = bitcast double %add_tmr_2 to i64, !llfi_index !1228
  %tmr.compare.orig.copy1114 = icmp eq i64 %tmr.bits111, %tmr.bits112, !llfi_index !1229
  %tmr.compare.orig.copy2115 = icmp eq i64 %tmr.bits111, %tmr.bits113, !llfi_index !1230
  %tmr.compare.copies116 = icmp eq i64 %tmr.bits112, %tmr.bits113, !llfi_index !1231
  %tmr.original.majority117 = or i1 %tmr.compare.orig.copy1114, %tmr.compare.orig.copy2115, !llfi_index !1232
  %tmr.any.majority118 = or i1 %tmr.original.majority117, %tmr.compare.copies116, !llfi_index !1233
  br i1 %tmr.any.majority118, label %31, label %30, !llfi_index !1234

30:                                               ; preds = %29
  call void @llvm.trap(), !llfi_index !1235
  unreachable, !llfi_index !1236

31:                                               ; preds = %29
  %tmr.voted119 = select i1 %tmr.original.majority117, double %add, double %add_tmr_1, !llfi_index !1237
  %call66 = tail call double @pow(double noundef %tmr.voted119, double noundef 0x3FD5555555555555) #9, !tbaa !156, !llfi_index !1238
  %conv69 = fpext double %call66 to x86_fp80, !llfi_index !1239
  %conv69_tmr_1 = fpext double %call66 to x86_fp80, !llfi_index !1240
  %conv69_tmr_2 = fpext double %call66 to x86_fp80, !llfi_index !1241
  %div70 = fdiv x86_fp80 %div6, %conv69, !llfi_index !1242
  %div70_tmr_1 = fdiv x86_fp80 %div6_tmr_1, %conv69_tmr_1, !llfi_index !1243
  %div70_tmr_2 = fdiv x86_fp80 %div6_tmr_2, %conv69_tmr_2, !llfi_index !1244
  %add73 = fadd x86_fp80 %div70, %conv69, !llfi_index !1245
  %add73_tmr_1 = fadd x86_fp80 %div70_tmr_1, %conv69_tmr_1, !llfi_index !1246
  %add73_tmr_2 = fadd x86_fp80 %div70_tmr_2, %conv69_tmr_2, !llfi_index !1247
  %conv74 = fptrunc x86_fp80 %add73 to double, !llfi_index !1248
  %conv74_tmr_1 = fptrunc x86_fp80 %add73_tmr_1 to double, !llfi_index !1249
  %conv74_tmr_2 = fptrunc x86_fp80 %add73_tmr_2 to double, !llfi_index !1250
  %cmp75 = fcmp olt x86_fp80 %div13, 0xK00000000000000000000, !llfi_index !1251
  %cmp75_tmr_1 = fcmp olt x86_fp80 %div13_tmr_1, 0xK00000000000000000000, !llfi_index !1252
  %cmp75_tmr_2 = fcmp olt x86_fp80 %div13_tmr_2, 0xK00000000000000000000, !llfi_index !1253
  %original_8 = fneg double %conv74, !llfi_index !1254
  %original_8_tmr_1 = fneg double %conv74_tmr_1, !llfi_index !1255
  %original_8_tmr_2 = fneg double %conv74_tmr_2, !llfi_index !1256
  %mul79 = select i1 %cmp75, double %conv74, double %original_8, !llfi_index !1257
  %mul79_tmr_1 = select i1 %cmp75_tmr_1, double %conv74_tmr_1, double %original_8_tmr_1, !llfi_index !1258
  %mul79_tmr_2 = select i1 %cmp75_tmr_2, double %conv74_tmr_2, double %original_8_tmr_2, !llfi_index !1259
  %tmr.bits120 = bitcast double %mul79 to i64, !llfi_index !1260
  %tmr.bits121 = bitcast double %mul79_tmr_1 to i64, !llfi_index !1261
  %tmr.bits122 = bitcast double %mul79_tmr_2 to i64, !llfi_index !1262
  %tmr.compare.orig.copy1123 = icmp eq i64 %tmr.bits120, %tmr.bits121, !llfi_index !1263
  %tmr.compare.orig.copy2124 = icmp eq i64 %tmr.bits120, %tmr.bits122, !llfi_index !1264
  %tmr.compare.copies125 = icmp eq i64 %tmr.bits121, %tmr.bits122, !llfi_index !1265
  %tmr.original.majority126 = or i1 %tmr.compare.orig.copy1123, %tmr.compare.orig.copy2124, !llfi_index !1266
  %tmr.any.majority127 = or i1 %tmr.original.majority126, %tmr.compare.copies125, !llfi_index !1267
  br i1 %tmr.any.majority127, label %33, label %32, !llfi_index !1268

32:                                               ; preds = %31
  call void @llvm.trap(), !llfi_index !1269
  unreachable, !llfi_index !1270

33:                                               ; preds = %31
  %tmr.voted128 = select i1 %tmr.original.majority126, double %mul79, double %mul79_tmr_1, !llfi_index !1271
  br label %if.end, !llfi_index !1272

if.end:                                           ; preds = %33, %27
  %conv82.pn.in = phi double [ %tmr.voted128, %33 ], [ %tmr.voted137, %27 ], !llfi_index !1273
  %conv82.pn = fpext double %conv82.pn.in to x86_fp80, !llfi_index !1274
  %conv82.pn_tmr_1 = fpext double %conv82.pn.in to x86_fp80, !llfi_index !1275
  %conv82.pn_tmr_2 = fpext double %conv82.pn.in to x86_fp80, !llfi_index !1276
  %conv35.sink.in = fsub x86_fp80 %conv82.pn, %div80, !llfi_index !1277
  %conv35.sink.in_tmr_1 = fsub x86_fp80 %conv82.pn_tmr_1, %div80_tmr_1, !llfi_index !1278
  %conv35.sink.in_tmr_2 = fsub x86_fp80 %conv82.pn_tmr_2, %div80_tmr_2, !llfi_index !1279
  %conv35.sink = fptrunc x86_fp80 %conv35.sink.in to double, !llfi_index !1280
  %conv35.sink_tmr_1 = fptrunc x86_fp80 %conv35.sink.in_tmr_1 to double, !llfi_index !1281
  %conv35.sink_tmr_2 = fptrunc x86_fp80 %conv35.sink.in_tmr_2 to double, !llfi_index !1282
  %tmr.bits138 = bitcast double %conv35.sink to i64, !llfi_index !1283
  %tmr.bits139 = bitcast double %conv35.sink_tmr_1 to i64, !llfi_index !1284
  %tmr.bits140 = bitcast double %conv35.sink_tmr_2 to i64, !llfi_index !1285
  %tmr.compare.orig.copy1141 = icmp eq i64 %tmr.bits138, %tmr.bits139, !llfi_index !1286
  %tmr.compare.orig.copy2142 = icmp eq i64 %tmr.bits138, %tmr.bits140, !llfi_index !1287
  %tmr.compare.copies143 = icmp eq i64 %tmr.bits139, %tmr.bits140, !llfi_index !1288
  %tmr.original.majority144 = or i1 %tmr.compare.orig.copy1141, %tmr.compare.orig.copy2142, !llfi_index !1289
  %tmr.any.majority145 = or i1 %tmr.original.majority144, %tmr.compare.copies143, !llfi_index !1290
  br i1 %tmr.any.majority145, label %35, label %34, !llfi_index !1291

34:                                               ; preds = %if.end
  call void @llvm.trap(), !llfi_index !1292
  unreachable, !llfi_index !1293

35:                                               ; preds = %if.end
  %tmr.voted146 = select i1 %tmr.original.majority144, double %conv35.sink, double %conv35.sink_tmr_1, !llfi_index !1294
  store double %tmr.voted146, ptr %x, align 8, !tbaa !22, !llfi_index !1295
  ret void, !llfi_index !1296
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: write) uwtable
define dso_local void @usqrt(i64 noundef %x, ptr noundef writeonly captures(none) %q) local_unnamed_addr #3 {
entry:
  br label %for.body, !llfi_index !1297

for.body:                                         ; preds = %9, %entry
  %i.017 = phi i32 [ 0, %entry ], [ %tmr.voted, %9 ], !llfi_index !1298
  %r.016 = phi i64 [ 0, %entry ], [ %tmr.voted6, %9 ], !llfi_index !1299
  %a.015 = phi i64 [ 0, %entry ], [ %tmr.voted12, %9 ], !llfi_index !1300
  %x.addr.014 = phi i64 [ %x, %entry ], [ %tmr.voted18, %9 ], !llfi_index !1301
  %shl = shl i64 %r.016, 2, !llfi_index !1302
  %shl_tmr_1 = shl i64 %r.016, 2, !llfi_index !1303
  %shl_tmr_2 = shl i64 %r.016, 2, !llfi_index !1304
  %and = lshr i64 %x.addr.014, 30, !llfi_index !1305
  %and_tmr_1 = lshr i64 %x.addr.014, 30, !llfi_index !1306
  %and_tmr_2 = lshr i64 %x.addr.014, 30, !llfi_index !1307
  %shr = and i64 %and, 3, !llfi_index !1308
  %shr_tmr_1 = and i64 %and_tmr_1, 3, !llfi_index !1309
  %shr_tmr_2 = and i64 %and_tmr_2, 3, !llfi_index !1310
  %add = or disjoint i64 %shl, %shr, !llfi_index !1311
  %add_tmr_1 = or disjoint i64 %shl_tmr_1, %shr_tmr_1, !llfi_index !1312
  %add_tmr_2 = or disjoint i64 %shl_tmr_2, %shr_tmr_2, !llfi_index !1313
  %shl1 = shl i64 %x.addr.014, 2, !llfi_index !1314
  %shl1_tmr_1 = shl i64 %x.addr.014, 2, !llfi_index !1315
  %shl1_tmr_2 = shl i64 %x.addr.014, 2, !llfi_index !1316
  %shl2 = shl i64 %a.015, 1, !llfi_index !1317
  %shl2_tmr_1 = shl i64 %a.015, 1, !llfi_index !1318
  %shl2_tmr_2 = shl i64 %a.015, 1, !llfi_index !1319
  %shl3 = shl i64 %a.015, 2, !llfi_index !1320
  %shl3_tmr_1 = shl i64 %a.015, 2, !llfi_index !1321
  %shl3_tmr_2 = shl i64 %a.015, 2, !llfi_index !1322
  %cmp5.not.not = icmp ugt i64 %add, %shl3, !llfi_index !1323
  %cmp5.not.not_tmr_1 = icmp ugt i64 %add_tmr_1, %shl3_tmr_1, !llfi_index !1324
  %cmp5.not.not_tmr_2 = icmp ugt i64 %add_tmr_2, %shl3_tmr_2, !llfi_index !1325
  %add4.neg = xor i64 %shl3, -1, !llfi_index !1326
  %add4.neg_tmr_1 = xor i64 %shl3_tmr_1, -1, !llfi_index !1327
  %add4.neg_tmr_2 = xor i64 %shl3_tmr_2, -1, !llfi_index !1328
  %inc = zext i1 %cmp5.not.not to i64, !llfi_index !1329
  %inc_tmr_1 = zext i1 %cmp5.not.not_tmr_1 to i64, !llfi_index !1330
  %inc_tmr_2 = zext i1 %cmp5.not.not_tmr_2 to i64, !llfi_index !1331
  %a.1 = or disjoint i64 %shl2, %inc, !llfi_index !1332
  %a.1_tmr_1 = or disjoint i64 %shl2_tmr_1, %inc_tmr_1, !llfi_index !1333
  %a.1_tmr_2 = or disjoint i64 %shl2_tmr_2, %inc_tmr_2, !llfi_index !1334
  %sub = select i1 %cmp5.not.not, i64 %add4.neg, i64 0, !llfi_index !1335
  %sub_tmr_1 = select i1 %cmp5.not.not_tmr_1, i64 %add4.neg_tmr_1, i64 0, !llfi_index !1336
  %sub_tmr_2 = select i1 %cmp5.not.not_tmr_2, i64 %add4.neg_tmr_2, i64 0, !llfi_index !1337
  %r.1 = add i64 %sub, %add, !llfi_index !1338
  %r.1_tmr_1 = add i64 %sub_tmr_1, %add_tmr_1, !llfi_index !1339
  %r.1_tmr_2 = add i64 %sub_tmr_2, %add_tmr_2, !llfi_index !1340
  %inc6 = add nuw nsw i32 %i.017, 1, !llfi_index !1341
  %inc6_tmr_1 = add nuw nsw i32 %i.017, 1, !llfi_index !1342
  %inc6_tmr_2 = add nuw nsw i32 %i.017, 1, !llfi_index !1343
  %exitcond.not = icmp eq i32 %inc6, 32, !llfi_index !1344
  %exitcond.not_tmr_1 = icmp eq i32 %inc6_tmr_1, 32, !llfi_index !1345
  %exitcond.not_tmr_2 = icmp eq i32 %inc6_tmr_2, 32, !llfi_index !1346
  %tmr.compare.orig.copy1 = icmp eq i32 %inc6, %inc6_tmr_1, !llfi_index !1347
  %tmr.compare.orig.copy2 = icmp eq i32 %inc6, %inc6_tmr_2, !llfi_index !1348
  %tmr.compare.copies = icmp eq i32 %inc6_tmr_1, %inc6_tmr_2, !llfi_index !1349
  %tmr.original.majority = or i1 %tmr.compare.orig.copy1, %tmr.compare.orig.copy2, !llfi_index !1350
  %tmr.any.majority = or i1 %tmr.original.majority, %tmr.compare.copies, !llfi_index !1351
  br i1 %tmr.any.majority, label %1, label %0, !llfi_index !1352

0:                                                ; preds = %for.body
  call void @llvm.trap(), !llfi_index !1353
  unreachable, !llfi_index !1354

1:                                                ; preds = %for.body
  %tmr.voted = select i1 %tmr.original.majority, i32 %inc6, i32 %inc6_tmr_1, !llfi_index !1355
  %tmr.compare.orig.copy11 = icmp eq i64 %r.1, %r.1_tmr_1, !llfi_index !1356
  %tmr.compare.orig.copy22 = icmp eq i64 %r.1, %r.1_tmr_2, !llfi_index !1357
  %tmr.compare.copies3 = icmp eq i64 %r.1_tmr_1, %r.1_tmr_2, !llfi_index !1358
  %tmr.original.majority4 = or i1 %tmr.compare.orig.copy11, %tmr.compare.orig.copy22, !llfi_index !1359
  %tmr.any.majority5 = or i1 %tmr.original.majority4, %tmr.compare.copies3, !llfi_index !1360
  br i1 %tmr.any.majority5, label %3, label %2, !llfi_index !1361

2:                                                ; preds = %1
  call void @llvm.trap(), !llfi_index !1362
  unreachable, !llfi_index !1363

3:                                                ; preds = %1
  %tmr.voted6 = select i1 %tmr.original.majority4, i64 %r.1, i64 %r.1_tmr_1, !llfi_index !1364
  %tmr.compare.orig.copy17 = icmp eq i64 %a.1, %a.1_tmr_1, !llfi_index !1365
  %tmr.compare.orig.copy28 = icmp eq i64 %a.1, %a.1_tmr_2, !llfi_index !1366
  %tmr.compare.copies9 = icmp eq i64 %a.1_tmr_1, %a.1_tmr_2, !llfi_index !1367
  %tmr.original.majority10 = or i1 %tmr.compare.orig.copy17, %tmr.compare.orig.copy28, !llfi_index !1368
  %tmr.any.majority11 = or i1 %tmr.original.majority10, %tmr.compare.copies9, !llfi_index !1369
  br i1 %tmr.any.majority11, label %5, label %4, !llfi_index !1370

4:                                                ; preds = %3
  call void @llvm.trap(), !llfi_index !1371
  unreachable, !llfi_index !1372

5:                                                ; preds = %3
  %tmr.voted12 = select i1 %tmr.original.majority10, i64 %a.1, i64 %a.1_tmr_1, !llfi_index !1373
  %tmr.compare.orig.copy113 = icmp eq i64 %shl1, %shl1_tmr_1, !llfi_index !1374
  %tmr.compare.orig.copy214 = icmp eq i64 %shl1, %shl1_tmr_2, !llfi_index !1375
  %tmr.compare.copies15 = icmp eq i64 %shl1_tmr_1, %shl1_tmr_2, !llfi_index !1376
  %tmr.original.majority16 = or i1 %tmr.compare.orig.copy113, %tmr.compare.orig.copy214, !llfi_index !1377
  %tmr.any.majority17 = or i1 %tmr.original.majority16, %tmr.compare.copies15, !llfi_index !1378
  br i1 %tmr.any.majority17, label %7, label %6, !llfi_index !1379

6:                                                ; preds = %5
  call void @llvm.trap(), !llfi_index !1380
  unreachable, !llfi_index !1381

7:                                                ; preds = %5
  %tmr.voted18 = select i1 %tmr.original.majority16, i64 %shl1, i64 %shl1_tmr_1, !llfi_index !1382
  %tmr.compare.orig.copy119 = icmp eq i1 %exitcond.not, %exitcond.not_tmr_1, !llfi_index !1383
  %tmr.compare.orig.copy220 = icmp eq i1 %exitcond.not, %exitcond.not_tmr_2, !llfi_index !1384
  %tmr.compare.copies21 = icmp eq i1 %exitcond.not_tmr_1, %exitcond.not_tmr_2, !llfi_index !1385
  %tmr.original.majority22 = or i1 %tmr.compare.orig.copy119, %tmr.compare.orig.copy220, !llfi_index !1386
  %tmr.any.majority23 = or i1 %tmr.original.majority22, %tmr.compare.copies21, !llfi_index !1387
  br i1 %tmr.any.majority23, label %9, label %8, !llfi_index !1388

8:                                                ; preds = %7
  call void @llvm.trap(), !llfi_index !1389
  unreachable, !llfi_index !1390

9:                                                ; preds = %7
  %tmr.voted24 = select i1 %tmr.original.majority22, i1 %exitcond.not, i1 %exitcond.not_tmr_1, !llfi_index !1391
  br i1 %tmr.voted24, label %for.end, label %for.body, !llvm.loop !718, !llfi_index !1392

for.end:                                          ; preds = %9
  %tmr.compare.orig.copy125 = icmp eq i64 %a.1, %a.1_tmr_1, !llfi_index !1393
  %tmr.compare.orig.copy226 = icmp eq i64 %a.1, %a.1_tmr_2, !llfi_index !1394
  %tmr.compare.copies27 = icmp eq i64 %a.1_tmr_1, %a.1_tmr_2, !llfi_index !1395
  %tmr.original.majority28 = or i1 %tmr.compare.orig.copy125, %tmr.compare.orig.copy226, !llfi_index !1396
  %tmr.any.majority29 = or i1 %tmr.original.majority28, %tmr.compare.copies27, !llfi_index !1397
  br i1 %tmr.any.majority29, label %11, label %10, !llfi_index !1398

10:                                               ; preds = %for.end
  call void @llvm.trap(), !llfi_index !1399
  unreachable, !llfi_index !1400

11:                                               ; preds = %for.end
  %tmr.voted30 = select i1 %tmr.original.majority28, i64 %a.1, i64 %a.1_tmr_1, !llfi_index !1401
  store i64 %tmr.voted30, ptr %q, align 4, !llfi_index !1402
  ret void, !llfi_index !1403
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @rad2deg(double noundef %rad) local_unnamed_addr #4 {
entry:
  %mul = fmul double %rad, 1.800000e+02, !llfi_index !1404
  %mul_tmr_1 = fmul double %rad, 1.800000e+02, !llfi_index !1405
  %mul_tmr_2 = fmul double %rad, 1.800000e+02, !llfi_index !1406
  %div = fdiv double %mul, 0x400921FB54442D18, !llfi_index !1407
  %div_tmr_1 = fdiv double %mul_tmr_1, 0x400921FB54442D18, !llfi_index !1408
  %div_tmr_2 = fdiv double %mul_tmr_2, 0x400921FB54442D18, !llfi_index !1409
  %tmr.bits = bitcast double %div to i64, !llfi_index !1410
  %tmr.bits1 = bitcast double %div_tmr_1 to i64, !llfi_index !1411
  %tmr.bits2 = bitcast double %div_tmr_2 to i64, !llfi_index !1412
  %tmr.compare.orig.copy1 = icmp eq i64 %tmr.bits, %tmr.bits1, !llfi_index !1413
  %tmr.compare.orig.copy2 = icmp eq i64 %tmr.bits, %tmr.bits2, !llfi_index !1414
  %tmr.compare.copies = icmp eq i64 %tmr.bits1, %tmr.bits2, !llfi_index !1415
  %tmr.original.majority = or i1 %tmr.compare.orig.copy1, %tmr.compare.orig.copy2, !llfi_index !1416
  %tmr.any.majority = or i1 %tmr.original.majority, %tmr.compare.copies, !llfi_index !1417
  br i1 %tmr.any.majority, label %1, label %0, !llfi_index !1418

0:                                                ; preds = %entry
  call void @llvm.trap(), !llfi_index !1419
  unreachable, !llfi_index !1420

1:                                                ; preds = %entry
  %tmr.voted = select i1 %tmr.original.majority, double %div, double %div_tmr_1, !llfi_index !1421
  ret double %tmr.voted, !llfi_index !1422
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @deg2rad(double noundef %deg) local_unnamed_addr #4 {
entry:
  %mul1 = fmul double %deg, 0x400921FB54442D18, !llfi_index !1423
  %mul1_tmr_1 = fmul double %deg, 0x400921FB54442D18, !llfi_index !1424
  %mul1_tmr_2 = fmul double %deg, 0x400921FB54442D18, !llfi_index !1425
  %div = fdiv double %mul1, 1.800000e+02, !llfi_index !1426
  %div_tmr_1 = fdiv double %mul1_tmr_1, 1.800000e+02, !llfi_index !1427
  %div_tmr_2 = fdiv double %mul1_tmr_2, 1.800000e+02, !llfi_index !1428
  %tmr.bits = bitcast double %div to i64, !llfi_index !1429
  %tmr.bits1 = bitcast double %div_tmr_1 to i64, !llfi_index !1430
  %tmr.bits2 = bitcast double %div_tmr_2 to i64, !llfi_index !1431
  %tmr.compare.orig.copy1 = icmp eq i64 %tmr.bits, %tmr.bits1, !llfi_index !1432
  %tmr.compare.orig.copy2 = icmp eq i64 %tmr.bits, %tmr.bits2, !llfi_index !1433
  %tmr.compare.copies = icmp eq i64 %tmr.bits1, %tmr.bits2, !llfi_index !1434
  %tmr.original.majority = or i1 %tmr.compare.orig.copy1, %tmr.compare.orig.copy2, !llfi_index !1435
  %tmr.any.majority = or i1 %tmr.original.majority, %tmr.compare.copies, !llfi_index !1436
  br i1 %tmr.any.majority, label %1, label %0, !llfi_index !1437

0:                                                ; preds = %entry
  call void @llvm.trap(), !llfi_index !1438
  unreachable, !llfi_index !1439

1:                                                ; preds = %entry
  %tmr.voted = select i1 %tmr.original.majority, double %div, double %div_tmr_1, !llfi_index !1440
  ret double %tmr.voted, !llfi_index !1441
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare x86_fp80 @llvm.fmuladd.f80(x86_fp80, x86_fp80, x86_fp80) #5

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @acos(double noundef) local_unnamed_addr #6

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @sqrt(double noundef) local_unnamed_addr #6

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @cos(double noundef) local_unnamed_addr #6

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @pow(double noundef, double noundef) local_unnamed_addr #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #5

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #7

; Function Attrs: cold noreturn nounwind memory(inaccessiblemem: write)
declare void @llvm.trap() #8

attributes #0 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: write, errnomem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree norecurse nosync nounwind memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(errnomem: write) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nofree nounwind }
attributes #8 = { cold noreturn nounwind memory(inaccessiblemem: write) }
attributes #9 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{!"clang version 22.0.0git (https://github.com/llvm/llvm-project.git b79f4eb6b79dde33d34488a38e571ee65010ac1f)"}
!5 = !{i64 1}
!6 = !{i64 2}
!7 = !{i64 3}
!8 = !{i64 4}
!9 = !{i64 5}
!10 = !{i64 6}
!11 = !{i64 7}
!12 = !{i64 8}
!13 = !{i64 9}
!14 = !{i64 10}
!15 = !{i64 11}
!16 = !{i64 12}
!17 = !{i64 13}
!18 = !{i64 14}
!19 = !{i64 15}
!20 = !{i64 16}
!21 = !{i64 17}
!22 = !{!23, !23, i64 0}
!23 = !{!"double", !24, i64 0}
!24 = !{!"omnipotent char", !25, i64 0}
!25 = !{!"Simple C/C++ TBAA"}
!26 = !{i64 18}
!27 = !{i64 19}
!28 = !{i64 20}
!29 = !{i64 21}
!30 = !{i64 22}
!31 = !{i64 23}
!32 = !{i64 24}
!33 = !{i64 25}
!34 = !{i64 26}
!35 = !{i64 27}
!36 = !{i64 28}
!37 = !{i64 29}
!38 = !{i64 30}
!39 = !{i64 31}
!40 = !{i64 32}
!41 = !{i64 33}
!42 = !{i64 34}
!43 = !{i64 35}
!44 = !{i64 36}
!45 = !{i64 37}
!46 = !{i64 38}
!47 = !{i64 39}
!48 = !{i64 40}
!49 = !{i64 41}
!50 = !{i64 42}
!51 = !{i64 43}
!52 = !{i64 44}
!53 = !{i64 45}
!54 = !{i64 46}
!55 = !{i64 47}
!56 = !{i64 48}
!57 = !{i64 49}
!58 = !{i64 50}
!59 = !{i64 51}
!60 = !{i64 52}
!61 = !{i64 53}
!62 = !{i64 54}
!63 = !{i64 55}
!64 = !{i64 56}
!65 = !{i64 57}
!66 = !{i64 58}
!67 = !{i64 59}
!68 = !{i64 60}
!69 = !{i64 61}
!70 = !{i64 62}
!71 = !{i64 63}
!72 = !{i64 64}
!73 = !{i64 65}
!74 = !{i64 66}
!75 = !{i64 67}
!76 = !{i64 68}
!77 = !{i64 69}
!78 = !{i64 70}
!79 = !{i64 71}
!80 = !{i64 72}
!81 = !{i64 73}
!82 = !{i64 74}
!83 = !{i64 75}
!84 = !{i64 76}
!85 = !{i64 77}
!86 = !{i64 78}
!87 = !{i64 79}
!88 = !{i64 80}
!89 = !{i64 81}
!90 = !{i64 82}
!91 = !{i64 83}
!92 = !{i64 84}
!93 = !{i64 85}
!94 = !{i64 86}
!95 = !{i64 87}
!96 = !{i64 88}
!97 = !{i64 89}
!98 = !{i64 90}
!99 = !{i64 91}
!100 = !{i64 92}
!101 = !{i64 93}
!102 = !{i64 94}
!103 = !{i64 95}
!104 = !{i64 96}
!105 = !{i64 97}
!106 = !{i64 98}
!107 = !{i64 99}
!108 = !{i64 100}
!109 = !{i64 101}
!110 = !{i64 102}
!111 = !{i64 103}
!112 = !{i64 104}
!113 = !{i64 105}
!114 = !{i64 106}
!115 = !{i64 107}
!116 = !{i64 108}
!117 = !{i64 109}
!118 = !{i64 110}
!119 = !{i64 111}
!120 = !{i64 112}
!121 = !{i64 113}
!122 = !{i64 114}
!123 = !{i64 115}
!124 = !{i64 116}
!125 = !{i64 117}
!126 = !{i64 118}
!127 = !{i64 119}
!128 = !{i64 120}
!129 = !{i64 121}
!130 = !{i64 122}
!131 = !{i64 123}
!132 = !{i64 124}
!133 = !{i64 125}
!134 = !{i64 126}
!135 = !{i64 127}
!136 = !{i64 128}
!137 = !{i64 129}
!138 = !{i64 130}
!139 = !{i64 131}
!140 = !{i64 132}
!141 = !{i64 133}
!142 = !{i64 134}
!143 = !{i64 135}
!144 = !{i64 136}
!145 = !{i64 137}
!146 = !{i64 138}
!147 = !{i64 139}
!148 = !{i64 140}
!149 = !{i64 141}
!150 = !{i64 142}
!151 = !{i64 143}
!152 = !{i64 144}
!153 = !{i64 145}
!154 = !{i64 146}
!155 = !{i64 147}
!156 = !{!157, !157, i64 0}
!157 = !{!"int", !24, i64 0}
!158 = !{i64 148}
!159 = !{i64 149}
!160 = !{i64 150}
!161 = !{i64 151}
!162 = !{i64 152}
!163 = !{i64 153}
!164 = !{i64 154}
!165 = !{i64 155}
!166 = !{i64 156}
!167 = !{i64 157}
!168 = !{i64 158}
!169 = !{i64 159}
!170 = !{i64 160}
!171 = !{i64 161}
!172 = !{i64 162}
!173 = !{i64 163}
!174 = !{i64 164}
!175 = !{i64 165}
!176 = !{i64 166}
!177 = !{i64 167}
!178 = !{i64 168}
!179 = !{i64 169}
!180 = !{i64 170}
!181 = !{i64 171}
!182 = !{i64 172}
!183 = !{i64 173}
!184 = !{i64 174}
!185 = !{i64 175}
!186 = !{i64 176}
!187 = !{i64 177}
!188 = !{i64 178}
!189 = !{i64 179}
!190 = !{i64 180}
!191 = !{i64 181}
!192 = !{i64 182}
!193 = !{i64 183}
!194 = !{i64 184}
!195 = !{i64 185}
!196 = !{i64 186}
!197 = !{i64 187}
!198 = !{i64 188}
!199 = !{i64 189}
!200 = !{i64 190}
!201 = !{i64 191}
!202 = !{i64 192}
!203 = !{i64 193}
!204 = !{i64 194}
!205 = !{i64 195}
!206 = !{i64 196}
!207 = !{i64 197}
!208 = !{i64 198}
!209 = !{i64 199}
!210 = !{i64 200}
!211 = !{i64 201}
!212 = !{i64 202}
!213 = !{i64 203}
!214 = !{i64 204}
!215 = !{i64 205}
!216 = !{i64 206}
!217 = !{i64 207}
!218 = !{i64 208}
!219 = !{i64 209}
!220 = !{i64 210}
!221 = !{i64 211}
!222 = !{i64 212}
!223 = !{i64 213}
!224 = !{i64 214}
!225 = !{i64 215}
!226 = !{i64 216}
!227 = !{i64 217}
!228 = !{i64 218}
!229 = !{i64 219}
!230 = !{i64 220}
!231 = !{i64 221}
!232 = !{i64 222}
!233 = !{i64 223}
!234 = !{i64 224}
!235 = !{i64 225}
!236 = !{i64 226}
!237 = !{i64 227}
!238 = !{i64 228}
!239 = !{i64 229}
!240 = !{i64 230}
!241 = !{i64 231}
!242 = !{i64 232}
!243 = !{i64 233}
!244 = !{i64 234}
!245 = !{i64 235}
!246 = !{i64 236}
!247 = !{i64 237}
!248 = !{i64 238}
!249 = !{i64 239}
!250 = !{i64 240}
!251 = !{i64 241}
!252 = !{i64 242}
!253 = !{i64 243}
!254 = !{i64 244}
!255 = !{i64 245}
!256 = !{i64 246}
!257 = !{i64 247}
!258 = !{i64 248}
!259 = !{i64 249}
!260 = !{i64 250}
!261 = !{i64 251}
!262 = !{i64 252}
!263 = !{i64 253}
!264 = !{i64 254}
!265 = !{i64 255}
!266 = !{i64 256}
!267 = !{i64 257}
!268 = !{i64 258}
!269 = !{i64 259}
!270 = !{i64 260}
!271 = !{i64 261}
!272 = !{i64 262}
!273 = !{i64 263}
!274 = !{i64 264}
!275 = !{i64 265}
!276 = !{i64 266}
!277 = !{i64 267}
!278 = !{i64 268}
!279 = !{i64 269}
!280 = !{i64 270}
!281 = !{i64 271}
!282 = !{i64 272}
!283 = !{i64 273}
!284 = !{i64 274}
!285 = !{i64 275}
!286 = !{i64 276}
!287 = !{i64 277}
!288 = !{i64 278}
!289 = !{i64 279}
!290 = !{i64 280}
!291 = !{i64 281}
!292 = !{i64 282}
!293 = !{i64 283}
!294 = !{i64 284}
!295 = !{i64 285}
!296 = !{i64 286}
!297 = !{i64 287}
!298 = !{i64 288}
!299 = !{i64 289}
!300 = !{i64 290}
!301 = !{i64 291}
!302 = !{i64 292}
!303 = !{i64 293}
!304 = !{i64 294}
!305 = !{i64 295}
!306 = !{i64 296}
!307 = !{i64 297}
!308 = !{i64 298}
!309 = !{i64 299}
!310 = !{i64 300}
!311 = !{i64 301}
!312 = !{i64 302}
!313 = !{i64 303}
!314 = !{i64 304}
!315 = !{i64 305}
!316 = !{i64 306}
!317 = !{i64 307}
!318 = !{i64 308}
!319 = !{i64 309}
!320 = !{i64 310}
!321 = !{i64 311}
!322 = !{i64 312}
!323 = !{i64 313}
!324 = !{i64 314}
!325 = !{i64 315}
!326 = !{i64 316}
!327 = !{i64 317}
!328 = !{i64 318}
!329 = !{i64 319}
!330 = !{i64 320}
!331 = !{i64 321}
!332 = !{i64 322}
!333 = !{i64 323}
!334 = !{i64 324}
!335 = !{i64 325}
!336 = !{i64 326}
!337 = !{i64 327}
!338 = !{i64 328}
!339 = !{i64 329}
!340 = !{i64 330}
!341 = !{i64 331}
!342 = !{i64 332}
!343 = !{i64 333}
!344 = !{i64 334}
!345 = !{i64 335}
!346 = !{i64 336}
!347 = !{i64 337}
!348 = !{i64 338}
!349 = !{i64 339}
!350 = !{i64 340}
!351 = !{i64 341}
!352 = !{i64 342}
!353 = !{i64 343}
!354 = !{i64 344}
!355 = !{i64 345}
!356 = !{i64 346}
!357 = !{i64 347}
!358 = !{i64 348}
!359 = !{i64 349}
!360 = !{i64 350}
!361 = !{i64 351}
!362 = !{i64 352}
!363 = !{i64 353}
!364 = !{i64 354}
!365 = !{i64 355}
!366 = !{i64 356}
!367 = !{i64 357}
!368 = !{i64 358}
!369 = !{i64 359}
!370 = !{i64 360}
!371 = !{i64 361}
!372 = !{i64 362}
!373 = !{i64 363}
!374 = !{i64 364}
!375 = !{i64 365}
!376 = !{i64 366}
!377 = !{i64 367}
!378 = !{i64 368}
!379 = !{i64 369}
!380 = !{i64 370}
!381 = !{i64 371}
!382 = !{i64 372}
!383 = !{i64 373}
!384 = !{i64 374}
!385 = !{i64 375}
!386 = !{i64 376}
!387 = !{i64 377}
!388 = !{i64 378}
!389 = !{i64 379}
!390 = !{i64 380}
!391 = !{i64 381}
!392 = !{i64 382}
!393 = !{i64 383}
!394 = !{i64 384}
!395 = !{i64 385}
!396 = !{i64 386}
!397 = !{i64 387}
!398 = !{i64 388}
!399 = !{i64 389}
!400 = !{i64 390}
!401 = !{i64 391}
!402 = !{i64 392}
!403 = !{i64 393}
!404 = !{i64 394}
!405 = !{i64 395}
!406 = !{i64 396}
!407 = !{i64 397}
!408 = !{i64 398}
!409 = !{i64 399}
!410 = !{i64 400}
!411 = !{i64 401}
!412 = !{i64 402}
!413 = !{i64 403}
!414 = !{i64 404}
!415 = !{i64 405}
!416 = !{i64 406}
!417 = !{i64 407}
!418 = !{i64 408}
!419 = !{i64 409}
!420 = !{i64 410}
!421 = !{i64 411}
!422 = !{i64 412}
!423 = !{i64 413}
!424 = !{i64 414}
!425 = !{i64 415}
!426 = !{i64 416}
!427 = !{i64 417}
!428 = !{i64 418}
!429 = !{i64 419}
!430 = !{i64 420}
!431 = !{i64 421}
!432 = !{i64 422}
!433 = !{i64 423}
!434 = !{i64 424}
!435 = !{i64 425}
!436 = !{i64 426}
!437 = !{i64 427}
!438 = !{i64 428}
!439 = !{i64 429}
!440 = !{i64 430}
!441 = !{i64 431}
!442 = !{i64 432}
!443 = !{i64 433}
!444 = !{i64 434}
!445 = !{i64 435}
!446 = !{i64 436}
!447 = !{i64 437}
!448 = !{i64 438}
!449 = !{i64 439}
!450 = !{i64 440}
!451 = !{i64 441}
!452 = !{i64 442}
!453 = !{i64 443}
!454 = !{i64 444}
!455 = !{i64 445}
!456 = !{i64 446}
!457 = !{i64 447}
!458 = !{i64 448}
!459 = !{i64 449}
!460 = !{i64 450}
!461 = !{i64 451}
!462 = !{i64 452}
!463 = !{i64 453}
!464 = !{i64 454}
!465 = !{i64 455}
!466 = !{i64 456}
!467 = !{i64 457}
!468 = !{i64 458}
!469 = !{i64 459}
!470 = !{i64 460}
!471 = !{i64 461}
!472 = !{i64 462}
!473 = !{i64 463}
!474 = !{i64 464}
!475 = !{i64 465}
!476 = !{i64 466}
!477 = !{i64 467}
!478 = !{i64 468}
!479 = !{i64 469}
!480 = !{i64 470}
!481 = !{i64 471}
!482 = !{i64 472}
!483 = !{i64 473}
!484 = !{i64 474}
!485 = !{i64 475}
!486 = !{i64 476}
!487 = !{i64 477}
!488 = !{i64 478}
!489 = !{i64 479}
!490 = !{i64 480}
!491 = !{i64 481}
!492 = !{i64 482}
!493 = !{i64 483}
!494 = !{i64 484}
!495 = !{i64 485}
!496 = !{i64 486}
!497 = !{i64 487}
!498 = !{i64 488}
!499 = !{i64 489}
!500 = !{i64 490}
!501 = !{i64 491}
!502 = !{i64 492}
!503 = !{i64 493}
!504 = !{i64 494}
!505 = !{i64 495}
!506 = !{i64 496}
!507 = !{i64 497}
!508 = !{i64 498}
!509 = distinct !{!509, !510}
!510 = !{!"llvm.loop.mustprogress"}
!511 = !{i64 499}
!512 = !{i64 500}
!513 = !{i64 501}
!514 = !{i64 502}
!515 = !{i64 503}
!516 = !{i64 504}
!517 = !{i64 505}
!518 = !{i64 506}
!519 = !{i64 507}
!520 = !{i64 508}
!521 = !{i64 509}
!522 = !{i64 510}
!523 = !{i64 511}
!524 = !{i64 512}
!525 = !{i64 513}
!526 = !{i64 514}
!527 = !{i64 515}
!528 = !{i64 516}
!529 = !{i64 517}
!530 = !{i64 518}
!531 = !{i64 519}
!532 = !{i64 520}
!533 = !{i64 521}
!534 = !{i64 522}
!535 = !{i64 523}
!536 = !{i64 524}
!537 = distinct !{!537, !510}
!538 = !{i64 525}
!539 = !{i64 526}
!540 = !{i64 527}
!541 = !{i64 528}
!542 = !{i64 529}
!543 = !{i64 530}
!544 = !{i64 531}
!545 = !{i64 532}
!546 = !{i64 533}
!547 = !{i64 534}
!548 = !{i64 535}
!549 = !{i64 536}
!550 = !{i64 537}
!551 = !{i64 538}
!552 = !{i64 539}
!553 = !{i64 540}
!554 = !{i64 541}
!555 = !{i64 542}
!556 = !{i64 543}
!557 = !{i64 544}
!558 = !{i64 545}
!559 = !{i64 546}
!560 = !{i64 547}
!561 = !{i64 548}
!562 = !{i64 549}
!563 = !{i64 550}
!564 = !{i64 551}
!565 = !{i64 552}
!566 = distinct !{!566, !510}
!567 = !{i64 553}
!568 = !{i64 554}
!569 = !{i64 555}
!570 = !{i64 556}
!571 = !{i64 557}
!572 = !{i64 558}
!573 = !{i64 559}
!574 = !{i64 560}
!575 = !{i64 561}
!576 = !{i64 562}
!577 = !{i64 563}
!578 = !{i64 564}
!579 = !{i64 565}
!580 = !{i64 566}
!581 = !{i64 567}
!582 = !{i64 568}
!583 = !{i64 569}
!584 = !{i64 570}
!585 = !{i64 571}
!586 = !{i64 572}
!587 = !{i64 573}
!588 = !{i64 574}
!589 = !{i64 575}
!590 = !{i64 576}
!591 = !{i64 577}
!592 = distinct !{!592, !510}
!593 = !{i64 578}
!594 = !{i64 579}
!595 = !{i64 580}
!596 = !{i64 581}
!597 = !{i64 582}
!598 = !{i64 583}
!599 = !{i64 584}
!600 = !{i64 585}
!601 = !{i64 586}
!602 = !{i64 587}
!603 = !{i64 588}
!604 = !{i64 589}
!605 = !{i64 590}
!606 = !{i64 591}
!607 = !{i64 592}
!608 = !{i64 593}
!609 = !{i64 594}
!610 = !{i64 595}
!611 = !{i64 596}
!612 = !{i64 597}
!613 = !{i64 598}
!614 = !{i64 599}
!615 = !{i64 600}
!616 = !{i64 601}
!617 = !{i64 602}
!618 = distinct !{!618, !510}
!619 = !{i64 603}
!620 = !{i64 604}
!621 = !{i64 605}
!622 = !{i64 606}
!623 = !{i64 607}
!624 = !{i64 608}
!625 = !{i64 609}
!626 = !{i64 610}
!627 = !{i64 611}
!628 = !{i64 612}
!629 = !{i64 613}
!630 = !{i64 614}
!631 = !{i64 615}
!632 = !{i64 616}
!633 = !{i64 617}
!634 = !{i64 618}
!635 = !{i64 619}
!636 = !{i64 620}
!637 = !{i64 621}
!638 = !{i64 622}
!639 = !{i64 623}
!640 = !{i64 624}
!641 = !{i64 625}
!642 = !{i64 626}
!643 = !{i64 627}
!644 = !{i64 628}
!645 = !{i64 629}
!646 = !{i64 630}
!647 = !{i64 631}
!648 = !{i64 632}
!649 = !{i64 633}
!650 = !{i64 634}
!651 = !{i64 635}
!652 = !{i64 636}
!653 = !{i64 637}
!654 = !{i64 638}
!655 = !{i64 639}
!656 = !{i64 640}
!657 = !{i64 641}
!658 = !{i64 642}
!659 = !{i64 643}
!660 = !{i64 644}
!661 = !{i64 645}
!662 = !{i64 646}
!663 = !{i64 647}
!664 = !{i64 648}
!665 = !{i64 649}
!666 = !{i64 650}
!667 = !{i64 651}
!668 = !{i64 652}
!669 = !{i64 653}
!670 = !{i64 654}
!671 = !{i64 655}
!672 = !{i64 656}
!673 = !{i64 657}
!674 = !{i64 658}
!675 = !{i64 659}
!676 = !{i64 660}
!677 = !{i64 661}
!678 = !{i64 662}
!679 = !{i64 663}
!680 = !{i64 664}
!681 = !{i64 665}
!682 = !{i64 666}
!683 = !{i64 667}
!684 = !{i64 668}
!685 = !{i64 669}
!686 = !{i64 670}
!687 = !{i64 671}
!688 = !{i64 672}
!689 = !{i64 673}
!690 = !{i64 674}
!691 = !{i64 675}
!692 = !{i64 676}
!693 = !{i64 677}
!694 = !{i64 678}
!695 = !{i64 679}
!696 = !{i64 680}
!697 = !{i64 681}
!698 = !{i64 682}
!699 = !{i64 683}
!700 = !{i64 684}
!701 = !{i64 685}
!702 = !{i64 686}
!703 = !{i64 687}
!704 = !{i64 688}
!705 = !{i64 689}
!706 = !{i64 690}
!707 = !{i64 691}
!708 = !{i64 692}
!709 = !{i64 693}
!710 = !{i64 694}
!711 = !{i64 695}
!712 = !{i64 696}
!713 = !{i64 697}
!714 = !{i64 698}
!715 = !{i64 699}
!716 = !{i64 700}
!717 = !{i64 701}
!718 = distinct !{!718, !510}
!719 = !{i64 702}
!720 = !{i64 703}
!721 = !{i64 704}
!722 = !{i64 705}
!723 = !{i64 706}
!724 = !{i64 707}
!725 = !{i64 708}
!726 = !{i64 709}
!727 = !{i64 710}
!728 = !{i64 711}
!729 = !{i64 712}
!730 = !{i64 713}
!731 = !{i64 714}
!732 = !{i64 715}
!733 = !{i64 716}
!734 = !{i64 717}
!735 = !{i64 718}
!736 = !{i64 719}
!737 = !{i64 720}
!738 = !{i64 721}
!739 = !{i64 722}
!740 = !{i64 723}
!741 = !{i64 724}
!742 = !{i64 725}
!743 = !{i64 726}
!744 = !{i64 727}
!745 = !{i64 728}
!746 = !{i64 729}
!747 = !{i64 730}
!748 = !{i64 731}
!749 = !{i64 732}
!750 = !{i64 733}
!751 = !{i64 734}
!752 = !{i64 735}
!753 = !{i64 736}
!754 = !{i64 737}
!755 = !{i64 738}
!756 = !{i64 739}
!757 = !{i64 740}
!758 = !{i64 741}
!759 = !{i64 742}
!760 = !{i64 743}
!761 = !{i64 744}
!762 = !{i64 745}
!763 = !{i64 746}
!764 = !{i64 747}
!765 = !{i64 748}
!766 = !{i64 749}
!767 = !{i64 750}
!768 = !{i64 751}
!769 = distinct !{!769, !510}
!770 = !{i64 752}
!771 = !{i64 753}
!772 = !{i64 754}
!773 = !{i64 755}
!774 = !{i64 756}
!775 = !{i64 757}
!776 = !{i64 758}
!777 = !{i64 759}
!778 = !{i64 760}
!779 = !{i64 761}
!780 = !{i64 762}
!781 = !{i64 763}
!782 = !{i64 764}
!783 = !{i64 765}
!784 = !{i64 766}
!785 = !{i64 767}
!786 = !{i64 768}
!787 = !{i64 769}
!788 = !{i64 770}
!789 = !{i64 771}
!790 = !{i64 772}
!791 = !{i64 773}
!792 = !{i64 774}
!793 = !{i64 775}
!794 = !{i64 776}
!795 = !{i64 777}
!796 = !{i64 778}
!797 = !{i64 779}
!798 = !{i64 780}
!799 = !{i64 781}
!800 = !{i64 782}
!801 = !{i64 783}
!802 = !{i64 784}
!803 = !{i64 785}
!804 = !{i64 786}
!805 = !{i64 787}
!806 = !{i64 788}
!807 = !{i64 789}
!808 = !{i64 790}
!809 = !{i64 791}
!810 = !{i64 792}
!811 = !{i64 793}
!812 = !{i64 794}
!813 = !{i64 795}
!814 = !{i64 796}
!815 = !{i64 797}
!816 = !{i64 798}
!817 = !{i64 799}
!818 = !{i64 800}
!819 = !{i64 801}
!820 = !{i64 802}
!821 = !{i64 803}
!822 = !{i64 804}
!823 = !{i64 805}
!824 = !{i64 806}
!825 = !{i64 807}
!826 = !{i64 808}
!827 = !{i64 809}
!828 = !{i64 810}
!829 = !{i64 811}
!830 = !{i64 812}
!831 = !{i64 813}
!832 = !{i64 814}
!833 = distinct !{!833, !510}
!834 = !{i64 815}
!835 = !{i64 816}
!836 = !{i64 817}
!837 = !{i64 818}
!838 = !{i64 819}
!839 = !{i64 820}
!840 = !{i64 821}
!841 = !{i64 822}
!842 = !{i64 823}
!843 = !{i64 824}
!844 = !{i64 825}
!845 = !{i64 826}
!846 = !{i64 827}
!847 = !{i64 828}
!848 = !{i64 829}
!849 = !{i64 830}
!850 = !{i64 831}
!851 = !{i64 832}
!852 = !{i64 833}
!853 = !{i64 834}
!854 = !{i64 835}
!855 = !{i64 836}
!856 = !{i64 837}
!857 = !{i64 838}
!858 = !{i64 839}
!859 = !{i64 840}
!860 = !{i64 841}
!861 = !{i64 842}
!862 = !{i64 843}
!863 = !{i64 844}
!864 = !{i64 845}
!865 = !{i64 846}
!866 = !{i64 847}
!867 = !{i64 848}
!868 = !{i64 849}
!869 = !{i64 850}
!870 = !{i64 851}
!871 = !{i64 852}
!872 = !{i64 853}
!873 = !{i64 854}
!874 = !{i64 855}
!875 = !{i64 856}
!876 = !{i64 857}
!877 = !{i64 858}
!878 = !{i64 859}
!879 = !{i64 860}
!880 = !{i64 861}
!881 = !{i64 862}
!882 = !{i64 863}
!883 = !{i64 864}
!884 = distinct !{!884, !510}
!885 = !{i64 865}
!886 = !{i64 866}
!887 = !{i64 867}
!888 = !{i64 868}
!889 = !{i64 869}
!890 = !{i64 870}
!891 = !{i64 871}
!892 = !{i64 872}
!893 = !{i64 873}
!894 = !{i64 874}
!895 = !{i64 875}
!896 = !{i64 876}
!897 = !{i64 877}
!898 = !{i64 878}
!899 = !{i64 879}
!900 = !{i64 880}
!901 = !{i64 881}
!902 = !{i64 882}
!903 = !{i64 883}
!904 = !{i64 884}
!905 = !{i64 885}
!906 = !{i64 886}
!907 = !{i64 887}
!908 = !{i64 888}
!909 = !{i64 889}
!910 = !{i64 890}
!911 = !{i64 891}
!912 = !{i64 892}
!913 = !{i64 893}
!914 = !{i64 894}
!915 = !{i64 895}
!916 = !{i64 896}
!917 = !{i64 897}
!918 = !{i64 898}
!919 = !{i64 899}
!920 = !{i64 900}
!921 = !{i64 901}
!922 = !{i64 902}
!923 = !{i64 903}
!924 = !{i64 904}
!925 = !{i64 905}
!926 = !{i64 906}
!927 = !{i64 907}
!928 = !{i64 908}
!929 = !{i64 909}
!930 = !{i64 910}
!931 = !{i64 911}
!932 = !{i64 912}
!933 = !{i64 913}
!934 = !{i64 914}
!935 = !{i64 915}
!936 = !{i64 916}
!937 = !{i64 917}
!938 = !{i64 918}
!939 = !{i64 919}
!940 = !{i64 920}
!941 = !{i64 921}
!942 = !{i64 922}
!943 = !{i64 923}
!944 = !{i64 924}
!945 = !{i64 925}
!946 = !{i64 926}
!947 = !{i64 927}
!948 = !{i64 928}
!949 = !{i64 929}
!950 = !{i64 930}
!951 = !{i64 931}
!952 = !{i64 932}
!953 = !{i64 933}
!954 = !{i64 934}
!955 = !{i64 935}
!956 = !{i64 936}
!957 = !{i64 937}
!958 = !{i64 938}
!959 = !{i64 939}
!960 = !{i64 940}
!961 = !{i64 941}
!962 = !{i64 942}
!963 = !{i64 943}
!964 = !{i64 944}
!965 = !{i64 945}
!966 = !{i64 946}
!967 = !{i64 947}
!968 = !{i64 948}
!969 = !{i64 949}
!970 = !{i64 950}
!971 = !{i64 951}
!972 = !{i64 952}
!973 = !{i64 953}
!974 = !{i64 954}
!975 = !{i64 955}
!976 = !{i64 956}
!977 = !{i64 957}
!978 = !{i64 958}
!979 = !{i64 959}
!980 = !{i64 960}
!981 = !{i64 961}
!982 = !{i64 962}
!983 = !{i64 963}
!984 = !{i64 964}
!985 = !{i64 965}
!986 = !{i64 966}
!987 = !{i64 967}
!988 = !{i64 968}
!989 = !{i64 969}
!990 = !{i64 970}
!991 = !{i64 971}
!992 = !{i64 972}
!993 = !{i64 973}
!994 = !{i64 974}
!995 = !{i64 975}
!996 = !{i64 976}
!997 = !{i64 977}
!998 = !{i64 978}
!999 = !{i64 979}
!1000 = !{i64 980}
!1001 = !{i64 981}
!1002 = !{i64 982}
!1003 = !{i64 983}
!1004 = !{i64 984}
!1005 = !{i64 985}
!1006 = !{i64 986}
!1007 = !{i64 987}
!1008 = !{i64 988}
!1009 = !{i64 989}
!1010 = !{i64 990}
!1011 = !{i64 991}
!1012 = !{i64 992}
!1013 = !{i64 993}
!1014 = !{i64 994}
!1015 = !{i64 995}
!1016 = !{i64 996}
!1017 = !{i64 997}
!1018 = !{i64 998}
!1019 = !{i64 999}
!1020 = !{i64 1000}
!1021 = !{i64 1001}
!1022 = !{i64 1002}
!1023 = !{i64 1003}
!1024 = !{i64 1004}
!1025 = !{i64 1005}
!1026 = !{i64 1006}
!1027 = !{i64 1007}
!1028 = !{i64 1008}
!1029 = !{i64 1009}
!1030 = !{i64 1010}
!1031 = !{i64 1011}
!1032 = !{i64 1012}
!1033 = !{i64 1013}
!1034 = !{i64 1014}
!1035 = !{i64 1015}
!1036 = !{i64 1016}
!1037 = !{i64 1017}
!1038 = !{i64 1018}
!1039 = !{i64 1019}
!1040 = !{i64 1020}
!1041 = !{i64 1021}
!1042 = !{i64 1022}
!1043 = !{i64 1023}
!1044 = !{i64 1024}
!1045 = !{i64 1025}
!1046 = !{i64 1026}
!1047 = !{i64 1027}
!1048 = !{i64 1028}
!1049 = !{i64 1029}
!1050 = !{i64 1030}
!1051 = !{i64 1031}
!1052 = !{i64 1032}
!1053 = !{i64 1033}
!1054 = !{i64 1034}
!1055 = !{i64 1035}
!1056 = !{i64 1036}
!1057 = !{i64 1037}
!1058 = !{i64 1038}
!1059 = !{i64 1039}
!1060 = !{i64 1040}
!1061 = !{i64 1041}
!1062 = !{i64 1042}
!1063 = !{i64 1043}
!1064 = !{i64 1044}
!1065 = !{i64 1045}
!1066 = !{i64 1046}
!1067 = !{i64 1047}
!1068 = !{i64 1048}
!1069 = !{i64 1049}
!1070 = !{i64 1050}
!1071 = !{i64 1051}
!1072 = !{i64 1052}
!1073 = !{i64 1053}
!1074 = !{i64 1054}
!1075 = !{i64 1055}
!1076 = !{i64 1056}
!1077 = !{i64 1057}
!1078 = !{i64 1058}
!1079 = !{i64 1059}
!1080 = !{i64 1060}
!1081 = !{i64 1061}
!1082 = !{i64 1062}
!1083 = !{i64 1063}
!1084 = !{i64 1064}
!1085 = !{i64 1065}
!1086 = !{i64 1066}
!1087 = !{i64 1067}
!1088 = !{i64 1068}
!1089 = !{i64 1069}
!1090 = !{i64 1070}
!1091 = !{i64 1071}
!1092 = !{i64 1072}
!1093 = !{i64 1073}
!1094 = !{i64 1074}
!1095 = !{i64 1075}
!1096 = !{i64 1076}
!1097 = !{i64 1077}
!1098 = !{i64 1078}
!1099 = !{i64 1079}
!1100 = !{i64 1080}
!1101 = !{i64 1081}
!1102 = !{i64 1082}
!1103 = !{i64 1083}
!1104 = !{i64 1084}
!1105 = !{i64 1085}
!1106 = !{i64 1086}
!1107 = !{i64 1087}
!1108 = !{i64 1088}
!1109 = !{i64 1089}
!1110 = !{i64 1090}
!1111 = !{i64 1091}
!1112 = !{i64 1092}
!1113 = !{i64 1093}
!1114 = !{i64 1094}
!1115 = !{i64 1095}
!1116 = !{i64 1096}
!1117 = !{i64 1097}
!1118 = !{i64 1098}
!1119 = !{i64 1099}
!1120 = !{i64 1100}
!1121 = !{i64 1101}
!1122 = !{i64 1102}
!1123 = !{i64 1103}
!1124 = !{i64 1104}
!1125 = !{i64 1105}
!1126 = !{i64 1106}
!1127 = !{i64 1107}
!1128 = !{i64 1108}
!1129 = !{i64 1109}
!1130 = !{i64 1110}
!1131 = !{i64 1111}
!1132 = !{i64 1112}
!1133 = !{i64 1113}
!1134 = !{i64 1114}
!1135 = !{i64 1115}
!1136 = !{i64 1116}
!1137 = !{i64 1117}
!1138 = !{i64 1118}
!1139 = !{i64 1119}
!1140 = !{i64 1120}
!1141 = !{i64 1121}
!1142 = !{i64 1122}
!1143 = !{i64 1123}
!1144 = !{i64 1124}
!1145 = !{i64 1125}
!1146 = !{i64 1126}
!1147 = !{i64 1127}
!1148 = !{i64 1128}
!1149 = !{i64 1129}
!1150 = !{i64 1130}
!1151 = !{i64 1131}
!1152 = !{i64 1132}
!1153 = !{i64 1133}
!1154 = !{i64 1134}
!1155 = !{i64 1135}
!1156 = !{i64 1136}
!1157 = !{i64 1137}
!1158 = !{i64 1138}
!1159 = !{i64 1139}
!1160 = !{i64 1140}
!1161 = !{i64 1141}
!1162 = !{i64 1142}
!1163 = !{i64 1143}
!1164 = !{i64 1144}
!1165 = !{i64 1145}
!1166 = !{i64 1146}
!1167 = !{i64 1147}
!1168 = !{i64 1148}
!1169 = !{i64 1149}
!1170 = !{i64 1150}
!1171 = !{i64 1151}
!1172 = !{i64 1152}
!1173 = !{i64 1153}
!1174 = !{i64 1154}
!1175 = !{i64 1155}
!1176 = !{i64 1156}
!1177 = !{i64 1157}
!1178 = !{i64 1158}
!1179 = !{i64 1159}
!1180 = !{i64 1160}
!1181 = !{i64 1161}
!1182 = !{i64 1162}
!1183 = !{i64 1163}
!1184 = !{i64 1164}
!1185 = !{i64 1165}
!1186 = !{i64 1166}
!1187 = !{i64 1167}
!1188 = !{i64 1168}
!1189 = !{i64 1169}
!1190 = !{i64 1170}
!1191 = !{i64 1171}
!1192 = !{i64 1172}
!1193 = !{i64 1173}
!1194 = !{i64 1174}
!1195 = !{i64 1175}
!1196 = !{i64 1176}
!1197 = !{i64 1177}
!1198 = !{i64 1178}
!1199 = !{i64 1179}
!1200 = !{i64 1180}
!1201 = !{i64 1181}
!1202 = !{i64 1182}
!1203 = !{i64 1183}
!1204 = !{i64 1184}
!1205 = !{i64 1185}
!1206 = !{i64 1186}
!1207 = !{i64 1187}
!1208 = !{i64 1188}
!1209 = !{i64 1189}
!1210 = !{i64 1190}
!1211 = !{i64 1191}
!1212 = !{i64 1192}
!1213 = !{i64 1193}
!1214 = !{i64 1194}
!1215 = !{i64 1195}
!1216 = !{i64 1196}
!1217 = !{i64 1197}
!1218 = !{i64 1198}
!1219 = !{i64 1199}
!1220 = !{i64 1200}
!1221 = !{i64 1201}
!1222 = !{i64 1202}
!1223 = !{i64 1203}
!1224 = !{i64 1204}
!1225 = !{i64 1205}
!1226 = !{i64 1206}
!1227 = !{i64 1207}
!1228 = !{i64 1208}
!1229 = !{i64 1209}
!1230 = !{i64 1210}
!1231 = !{i64 1211}
!1232 = !{i64 1212}
!1233 = !{i64 1213}
!1234 = !{i64 1214}
!1235 = !{i64 1215}
!1236 = !{i64 1216}
!1237 = !{i64 1217}
!1238 = !{i64 1218}
!1239 = !{i64 1219}
!1240 = !{i64 1220}
!1241 = !{i64 1221}
!1242 = !{i64 1222}
!1243 = !{i64 1223}
!1244 = !{i64 1224}
!1245 = !{i64 1225}
!1246 = !{i64 1226}
!1247 = !{i64 1227}
!1248 = !{i64 1228}
!1249 = !{i64 1229}
!1250 = !{i64 1230}
!1251 = !{i64 1231}
!1252 = !{i64 1232}
!1253 = !{i64 1233}
!1254 = !{i64 1234}
!1255 = !{i64 1235}
!1256 = !{i64 1236}
!1257 = !{i64 1237}
!1258 = !{i64 1238}
!1259 = !{i64 1239}
!1260 = !{i64 1240}
!1261 = !{i64 1241}
!1262 = !{i64 1242}
!1263 = !{i64 1243}
!1264 = !{i64 1244}
!1265 = !{i64 1245}
!1266 = !{i64 1246}
!1267 = !{i64 1247}
!1268 = !{i64 1248}
!1269 = !{i64 1249}
!1270 = !{i64 1250}
!1271 = !{i64 1251}
!1272 = !{i64 1252}
!1273 = !{i64 1253}
!1274 = !{i64 1254}
!1275 = !{i64 1255}
!1276 = !{i64 1256}
!1277 = !{i64 1257}
!1278 = !{i64 1258}
!1279 = !{i64 1259}
!1280 = !{i64 1260}
!1281 = !{i64 1261}
!1282 = !{i64 1262}
!1283 = !{i64 1263}
!1284 = !{i64 1264}
!1285 = !{i64 1265}
!1286 = !{i64 1266}
!1287 = !{i64 1267}
!1288 = !{i64 1268}
!1289 = !{i64 1269}
!1290 = !{i64 1270}
!1291 = !{i64 1271}
!1292 = !{i64 1272}
!1293 = !{i64 1273}
!1294 = !{i64 1274}
!1295 = !{i64 1275}
!1296 = !{i64 1276}
!1297 = !{i64 1277}
!1298 = !{i64 1278}
!1299 = !{i64 1279}
!1300 = !{i64 1280}
!1301 = !{i64 1281}
!1302 = !{i64 1282}
!1303 = !{i64 1283}
!1304 = !{i64 1284}
!1305 = !{i64 1285}
!1306 = !{i64 1286}
!1307 = !{i64 1287}
!1308 = !{i64 1288}
!1309 = !{i64 1289}
!1310 = !{i64 1290}
!1311 = !{i64 1291}
!1312 = !{i64 1292}
!1313 = !{i64 1293}
!1314 = !{i64 1294}
!1315 = !{i64 1295}
!1316 = !{i64 1296}
!1317 = !{i64 1297}
!1318 = !{i64 1298}
!1319 = !{i64 1299}
!1320 = !{i64 1300}
!1321 = !{i64 1301}
!1322 = !{i64 1302}
!1323 = !{i64 1303}
!1324 = !{i64 1304}
!1325 = !{i64 1305}
!1326 = !{i64 1306}
!1327 = !{i64 1307}
!1328 = !{i64 1308}
!1329 = !{i64 1309}
!1330 = !{i64 1310}
!1331 = !{i64 1311}
!1332 = !{i64 1312}
!1333 = !{i64 1313}
!1334 = !{i64 1314}
!1335 = !{i64 1315}
!1336 = !{i64 1316}
!1337 = !{i64 1317}
!1338 = !{i64 1318}
!1339 = !{i64 1319}
!1340 = !{i64 1320}
!1341 = !{i64 1321}
!1342 = !{i64 1322}
!1343 = !{i64 1323}
!1344 = !{i64 1324}
!1345 = !{i64 1325}
!1346 = !{i64 1326}
!1347 = !{i64 1327}
!1348 = !{i64 1328}
!1349 = !{i64 1329}
!1350 = !{i64 1330}
!1351 = !{i64 1331}
!1352 = !{i64 1332}
!1353 = !{i64 1333}
!1354 = !{i64 1334}
!1355 = !{i64 1335}
!1356 = !{i64 1336}
!1357 = !{i64 1337}
!1358 = !{i64 1338}
!1359 = !{i64 1339}
!1360 = !{i64 1340}
!1361 = !{i64 1341}
!1362 = !{i64 1342}
!1363 = !{i64 1343}
!1364 = !{i64 1344}
!1365 = !{i64 1345}
!1366 = !{i64 1346}
!1367 = !{i64 1347}
!1368 = !{i64 1348}
!1369 = !{i64 1349}
!1370 = !{i64 1350}
!1371 = !{i64 1351}
!1372 = !{i64 1352}
!1373 = !{i64 1353}
!1374 = !{i64 1354}
!1375 = !{i64 1355}
!1376 = !{i64 1356}
!1377 = !{i64 1357}
!1378 = !{i64 1358}
!1379 = !{i64 1359}
!1380 = !{i64 1360}
!1381 = !{i64 1361}
!1382 = !{i64 1362}
!1383 = !{i64 1363}
!1384 = !{i64 1364}
!1385 = !{i64 1365}
!1386 = !{i64 1366}
!1387 = !{i64 1367}
!1388 = !{i64 1368}
!1389 = !{i64 1369}
!1390 = !{i64 1370}
!1391 = !{i64 1371}
!1392 = !{i64 1372}
!1393 = !{i64 1373}
!1394 = !{i64 1374}
!1395 = !{i64 1375}
!1396 = !{i64 1376}
!1397 = !{i64 1377}
!1398 = !{i64 1378}
!1399 = !{i64 1379}
!1400 = !{i64 1380}
!1401 = !{i64 1381}
!1402 = !{i64 1382}
!1403 = !{i64 1383}
!1404 = !{i64 1384}
!1405 = !{i64 1385}
!1406 = !{i64 1386}
!1407 = !{i64 1387}
!1408 = !{i64 1388}
!1409 = !{i64 1389}
!1410 = !{i64 1390}
!1411 = !{i64 1391}
!1412 = !{i64 1392}
!1413 = !{i64 1393}
!1414 = !{i64 1394}
!1415 = !{i64 1395}
!1416 = !{i64 1396}
!1417 = !{i64 1397}
!1418 = !{i64 1398}
!1419 = !{i64 1399}
!1420 = !{i64 1400}
!1421 = !{i64 1401}
!1422 = !{i64 1402}
!1423 = !{i64 1403}
!1424 = !{i64 1404}
!1425 = !{i64 1405}
!1426 = !{i64 1406}
!1427 = !{i64 1407}
!1428 = !{i64 1408}
!1429 = !{i64 1409}
!1430 = !{i64 1410}
!1431 = !{i64 1411}
!1432 = !{i64 1412}
!1433 = !{i64 1413}
!1434 = !{i64 1414}
!1435 = !{i64 1415}
!1436 = !{i64 1416}
!1437 = !{i64 1417}
!1438 = !{i64 1418}
!1439 = !{i64 1419}
!1440 = !{i64 1420}
!1441 = !{i64 1421}