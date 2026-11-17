; ModuleID = '/scratch/rmengle/fast-compiler-level-recovery-experiments/basicmath_small_baseline_O3_after-20261117T200042Z/program.ll'
source_filename = "-"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.int_sqrt = type { i32, i32 }

@.str.1 = private unnamed_addr constant [11 x i8] c"Solutions:\00", align 1
@.str.2 = private unnamed_addr constant [4 x i8] c" %f\00", align 1
@.str.5 = private unnamed_addr constant [17 x i8] c"sqrt(%3d) = %2d\0A\00", align 1
@.str.6 = private unnamed_addr constant [17 x i8] c"\0Asqrt(%lX) = %X\0A\00", align 1
@.str.8 = private unnamed_addr constant [31 x i8] c"%3.0f degrees = %.12f radians\0A\00", align 1
@.str.10 = private unnamed_addr constant [31 x i8] c"%.12f radians = %3.0f degrees\0A\00", align 1
@str = private unnamed_addr constant [38 x i8] c"********* CUBIC FUNCTIONS ***********\00", align 1
@str.1 = private unnamed_addr constant [40 x i8] c"********* INTEGER SQR ROOTS ***********\00", align 1
@str.2 = private unnamed_addr constant [39 x i8] c"********* ANGLE CONVERSION ***********\00", align 1

; Function Attrs: nofree noinline nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
entry:
  %x = alloca [3 x double], align 16, !llfi_index !6
  %solutions = alloca i32, align 4, !llfi_index !7
  %q = alloca %struct.int_sqrt, align 4, !llfi_index !8
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str), !llfi_index !9
  call void @SolveCubic(double noundef 1.000000e+00, double noundef -1.050000e+01, double noundef 3.200000e+01, double noundef -3.000000e+01, ptr noundef nonnull %solutions, ptr noundef nonnull %x), !llfi_index !10
  %call1 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1), !llfi_index !11
  %0 = load i32, ptr %solutions, align 4, !llfi_index !12
  %cmp46 = icmp sgt i32 %0, 0, !llfi_index !13
  br i1 %cmp46, label %for.body.preheader, label %for.end, !llfi_index !14

for.body.preheader:                               ; preds = %entry
  %wide.trip.count = zext nneg i32 %0 to i64, !llfi_index !15
  br label %for.body, !llfi_index !16

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ], !llfi_index !17
  %arrayidx = getelementptr inbounds nuw double, ptr %x, i64 %indvars.iv, !llfi_index !18
  %1 = load double, ptr %arrayidx, align 8, !llfi_index !19
  %call2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %1), !llfi_index !20
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !llfi_index !21
  %exitcond.not = icmp eq i64 %indvars.iv.next, %wide.trip.count, !llfi_index !22
  br i1 %exitcond.not, label %for.end, label %for.body, !llvm.loop !23, !llfi_index !25

for.end:                                          ; preds = %for.body, %entry
  %putchar = tail call i32 @putchar(i32 10), !llfi_index !26
  call void @SolveCubic(double noundef 1.000000e+00, double noundef -4.500000e+00, double noundef 1.700000e+01, double noundef -3.000000e+01, ptr noundef nonnull %solutions, ptr noundef nonnull %x), !llfi_index !27
  %call5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1), !llfi_index !28
  %2 = load i32, ptr %solutions, align 4, !llfi_index !29
  %cmp748 = icmp sgt i32 %2, 0, !llfi_index !30
  br i1 %cmp748, label %for.body8.preheader, label %for.end14, !llfi_index !31

for.body8.preheader:                              ; preds = %for.end
  %wide.trip.count67 = zext nneg i32 %2 to i64, !llfi_index !32
  br label %for.body8, !llfi_index !33

for.body8:                                        ; preds = %for.body8, %for.body8.preheader
  %indvars.iv64 = phi i64 [ 0, %for.body8.preheader ], [ %indvars.iv.next65, %for.body8 ], !llfi_index !34
  %arrayidx10 = getelementptr inbounds nuw double, ptr %x, i64 %indvars.iv64, !llfi_index !35
  %3 = load double, ptr %arrayidx10, align 8, !llfi_index !36
  %call11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %3), !llfi_index !37
  %indvars.iv.next65 = add nuw nsw i64 %indvars.iv64, 1, !llfi_index !38
  %exitcond68.not = icmp eq i64 %indvars.iv.next65, %wide.trip.count67, !llfi_index !39
  br i1 %exitcond68.not, label %for.end14, label %for.body8, !llvm.loop !40, !llfi_index !41

for.end14:                                        ; preds = %for.body8, %for.end
  %putchar39 = tail call i32 @putchar(i32 10), !llfi_index !42
  call void @SolveCubic(double noundef 1.000000e+00, double noundef -3.500000e+00, double noundef 2.200000e+01, double noundef -3.100000e+01, ptr noundef nonnull %solutions, ptr noundef nonnull %x), !llfi_index !43
  %call17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1), !llfi_index !44
  %4 = load i32, ptr %solutions, align 4, !llfi_index !45
  %cmp1950 = icmp sgt i32 %4, 0, !llfi_index !46
  br i1 %cmp1950, label %for.body20.preheader, label %for.end26, !llfi_index !47

for.body20.preheader:                             ; preds = %for.end14
  %wide.trip.count72 = zext nneg i32 %4 to i64, !llfi_index !48
  br label %for.body20, !llfi_index !49

for.body20:                                       ; preds = %for.body20, %for.body20.preheader
  %indvars.iv69 = phi i64 [ 0, %for.body20.preheader ], [ %indvars.iv.next70, %for.body20 ], !llfi_index !50
  %arrayidx22 = getelementptr inbounds nuw double, ptr %x, i64 %indvars.iv69, !llfi_index !51
  %5 = load double, ptr %arrayidx22, align 8, !llfi_index !52
  %call23 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %5), !llfi_index !53
  %indvars.iv.next70 = add nuw nsw i64 %indvars.iv69, 1, !llfi_index !54
  %exitcond73.not = icmp eq i64 %indvars.iv.next70, %wide.trip.count72, !llfi_index !55
  br i1 %exitcond73.not, label %for.end26, label %for.body20, !llvm.loop !56, !llfi_index !57

for.end26:                                        ; preds = %for.body20, %for.end14
  %putchar40 = tail call i32 @putchar(i32 10), !llfi_index !58
  call void @SolveCubic(double noundef 1.000000e+00, double noundef -1.370000e+01, double noundef 1.000000e+00, double noundef -3.500000e+01, ptr noundef nonnull %solutions, ptr noundef nonnull %x), !llfi_index !59
  %call29 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1), !llfi_index !60
  %6 = load i32, ptr %solutions, align 4, !llfi_index !61
  %cmp3152 = icmp sgt i32 %6, 0, !llfi_index !62
  br i1 %cmp3152, label %for.body32.preheader, label %for.end38, !llfi_index !63

for.body32.preheader:                             ; preds = %for.end26
  %wide.trip.count77 = zext nneg i32 %6 to i64, !llfi_index !64
  br label %for.body32, !llfi_index !65

for.body32:                                       ; preds = %for.body32, %for.body32.preheader
  %indvars.iv74 = phi i64 [ 0, %for.body32.preheader ], [ %indvars.iv.next75, %for.body32 ], !llfi_index !66
  %arrayidx34 = getelementptr inbounds nuw double, ptr %x, i64 %indvars.iv74, !llfi_index !67
  %7 = load double, ptr %arrayidx34, align 8, !llfi_index !68
  %call35 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %7), !llfi_index !69
  %indvars.iv.next75 = add nuw nsw i64 %indvars.iv74, 1, !llfi_index !70
  %exitcond78.not = icmp eq i64 %indvars.iv.next75, %wide.trip.count77, !llfi_index !71
  br i1 %exitcond78.not, label %for.end38, label %for.body32, !llvm.loop !72, !llfi_index !73

for.end38:                                        ; preds = %for.body32, %for.end26
  %putchar41 = tail call i32 @putchar(i32 10), !llfi_index !74
  br label %for.cond43.preheader, !llfi_index !75

for.cond43.preheader:                             ; preds = %for.inc71, %for.end38
  %a1.059.int = phi i32 [ 1, %for.end38 ], [ %inc72.int, %for.inc71 ], !llfi_index !76
  %indvar.conv87 = uitofp nneg i32 %a1.059.int to double, !llfi_index !77
  br label %for.cond46.preheader, !llfi_index !78

for.cond46.preheader:                             ; preds = %for.inc68, %for.cond43.preheader
  %b1.058.int = phi i32 [ 10, %for.cond43.preheader ], [ %dec69.int, %for.inc68 ], !llfi_index !79
  %indvar.conv = sitofp i32 %b1.058.int to double, !llfi_index !80
  br label %for.cond49.preheader, !llfi_index !81

for.cond49.preheader:                             ; preds = %for.end62.9, %for.cond46.preheader
  %c1.057 = phi double [ 5.000000e+00, %for.cond46.preheader ], [ %add, %for.end62.9 ], !llfi_index !82
  call void @SolveCubic(double noundef %indvar.conv87, double noundef %indvar.conv, double noundef %c1.057, double noundef -1.000000e+00, ptr noundef nonnull %solutions, ptr noundef nonnull %x), !llfi_index !83
  %call53 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1), !llfi_index !84
  %8 = load i32, ptr %solutions, align 4, !llfi_index !85
  %cmp5554 = icmp sgt i32 %8, 0, !llfi_index !86
  br i1 %cmp5554, label %for.body56.preheader, label %for.end62, !llfi_index !87

for.body56.preheader:                             ; preds = %for.cond49.preheader
  %wide.trip.count82 = zext nneg i32 %8 to i64, !llfi_index !88
  br label %for.body56, !llfi_index !89

for.body56:                                       ; preds = %for.body56, %for.body56.preheader
  %indvars.iv79 = phi i64 [ 0, %for.body56.preheader ], [ %indvars.iv.next80, %for.body56 ], !llfi_index !90
  %arrayidx58 = getelementptr inbounds nuw double, ptr %x, i64 %indvars.iv79, !llfi_index !91
  %9 = load double, ptr %arrayidx58, align 8, !llfi_index !92
  %call59 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %9), !llfi_index !93
  %indvars.iv.next80 = add nuw nsw i64 %indvars.iv79, 1, !llfi_index !94
  %exitcond83.not = icmp eq i64 %indvars.iv.next80, %wide.trip.count82, !llfi_index !95
  br i1 %exitcond83.not, label %for.end62, label %for.body56, !llvm.loop !96, !llfi_index !97

for.end62:                                        ; preds = %for.body56, %for.cond49.preheader
  %putchar45 = tail call i32 @putchar(i32 10), !llfi_index !98
  call void @SolveCubic(double noundef %indvar.conv87, double noundef %indvar.conv, double noundef %c1.057, double noundef -2.000000e+00, ptr noundef nonnull %solutions, ptr noundef nonnull %x), !llfi_index !99
  %call53.1 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1), !llfi_index !100
  %10 = load i32, ptr %solutions, align 4, !llfi_index !101
  %cmp5554.1 = icmp sgt i32 %10, 0, !llfi_index !102
  br i1 %cmp5554.1, label %for.body56.preheader.1, label %for.end62.1, !llfi_index !103

for.body56.preheader.1:                           ; preds = %for.end62
  %wide.trip.count82.1 = zext nneg i32 %10 to i64, !llfi_index !104
  br label %for.body56.1, !llfi_index !105

for.body56.1:                                     ; preds = %for.body56.1, %for.body56.preheader.1
  %indvars.iv79.1 = phi i64 [ 0, %for.body56.preheader.1 ], [ %indvars.iv.next80.1, %for.body56.1 ], !llfi_index !106
  %arrayidx58.1 = getelementptr inbounds nuw double, ptr %x, i64 %indvars.iv79.1, !llfi_index !107
  %11 = load double, ptr %arrayidx58.1, align 8, !llfi_index !108
  %call59.1 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %11), !llfi_index !109
  %indvars.iv.next80.1 = add nuw nsw i64 %indvars.iv79.1, 1, !llfi_index !110
  %exitcond83.1.not = icmp eq i64 %indvars.iv.next80.1, %wide.trip.count82.1, !llfi_index !111
  br i1 %exitcond83.1.not, label %for.end62.1, label %for.body56.1, !llvm.loop !96, !llfi_index !112

for.end62.1:                                      ; preds = %for.body56.1, %for.end62
  %putchar45.1 = tail call i32 @putchar(i32 10), !llfi_index !113
  call void @SolveCubic(double noundef %indvar.conv87, double noundef %indvar.conv, double noundef %c1.057, double noundef -3.000000e+00, ptr noundef nonnull %solutions, ptr noundef nonnull %x), !llfi_index !114
  %call53.2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1), !llfi_index !115
  %12 = load i32, ptr %solutions, align 4, !llfi_index !116
  %cmp5554.2 = icmp sgt i32 %12, 0, !llfi_index !117
  br i1 %cmp5554.2, label %for.body56.preheader.2, label %for.end62.2, !llfi_index !118

for.body56.preheader.2:                           ; preds = %for.end62.1
  %wide.trip.count82.2 = zext nneg i32 %12 to i64, !llfi_index !119
  br label %for.body56.2, !llfi_index !120

for.body56.2:                                     ; preds = %for.body56.2, %for.body56.preheader.2
  %indvars.iv79.2 = phi i64 [ 0, %for.body56.preheader.2 ], [ %indvars.iv.next80.2, %for.body56.2 ], !llfi_index !121
  %arrayidx58.2 = getelementptr inbounds nuw double, ptr %x, i64 %indvars.iv79.2, !llfi_index !122
  %13 = load double, ptr %arrayidx58.2, align 8, !llfi_index !123
  %call59.2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %13), !llfi_index !124
  %indvars.iv.next80.2 = add nuw nsw i64 %indvars.iv79.2, 1, !llfi_index !125
  %exitcond83.2.not = icmp eq i64 %indvars.iv.next80.2, %wide.trip.count82.2, !llfi_index !126
  br i1 %exitcond83.2.not, label %for.end62.2, label %for.body56.2, !llvm.loop !96, !llfi_index !127

for.end62.2:                                      ; preds = %for.body56.2, %for.end62.1
  %putchar45.2 = tail call i32 @putchar(i32 10), !llfi_index !128
  call void @SolveCubic(double noundef %indvar.conv87, double noundef %indvar.conv, double noundef %c1.057, double noundef -4.000000e+00, ptr noundef nonnull %solutions, ptr noundef nonnull %x), !llfi_index !129
  %call53.3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1), !llfi_index !130
  %14 = load i32, ptr %solutions, align 4, !llfi_index !131
  %cmp5554.3 = icmp sgt i32 %14, 0, !llfi_index !132
  br i1 %cmp5554.3, label %for.body56.preheader.3, label %for.end62.3, !llfi_index !133

for.body56.preheader.3:                           ; preds = %for.end62.2
  %wide.trip.count82.3 = zext nneg i32 %14 to i64, !llfi_index !134
  br label %for.body56.3, !llfi_index !135

for.body56.3:                                     ; preds = %for.body56.3, %for.body56.preheader.3
  %indvars.iv79.3 = phi i64 [ 0, %for.body56.preheader.3 ], [ %indvars.iv.next80.3, %for.body56.3 ], !llfi_index !136
  %arrayidx58.3 = getelementptr inbounds nuw double, ptr %x, i64 %indvars.iv79.3, !llfi_index !137
  %15 = load double, ptr %arrayidx58.3, align 8, !llfi_index !138
  %call59.3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %15), !llfi_index !139
  %indvars.iv.next80.3 = add nuw nsw i64 %indvars.iv79.3, 1, !llfi_index !140
  %exitcond83.3.not = icmp eq i64 %indvars.iv.next80.3, %wide.trip.count82.3, !llfi_index !141
  br i1 %exitcond83.3.not, label %for.end62.3, label %for.body56.3, !llvm.loop !96, !llfi_index !142

for.end62.3:                                      ; preds = %for.body56.3, %for.end62.2
  %putchar45.3 = tail call i32 @putchar(i32 10), !llfi_index !143
  call void @SolveCubic(double noundef %indvar.conv87, double noundef %indvar.conv, double noundef %c1.057, double noundef -5.000000e+00, ptr noundef nonnull %solutions, ptr noundef nonnull %x), !llfi_index !144
  %call53.4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1), !llfi_index !145
  %16 = load i32, ptr %solutions, align 4, !llfi_index !146
  %cmp5554.4 = icmp sgt i32 %16, 0, !llfi_index !147
  br i1 %cmp5554.4, label %for.body56.preheader.4, label %for.end62.4, !llfi_index !148

for.body56.preheader.4:                           ; preds = %for.end62.3
  %wide.trip.count82.4 = zext nneg i32 %16 to i64, !llfi_index !149
  br label %for.body56.4, !llfi_index !150

for.body56.4:                                     ; preds = %for.body56.4, %for.body56.preheader.4
  %indvars.iv79.4 = phi i64 [ 0, %for.body56.preheader.4 ], [ %indvars.iv.next80.4, %for.body56.4 ], !llfi_index !151
  %arrayidx58.4 = getelementptr inbounds nuw double, ptr %x, i64 %indvars.iv79.4, !llfi_index !152
  %17 = load double, ptr %arrayidx58.4, align 8, !llfi_index !153
  %call59.4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %17), !llfi_index !154
  %indvars.iv.next80.4 = add nuw nsw i64 %indvars.iv79.4, 1, !llfi_index !155
  %exitcond83.4.not = icmp eq i64 %indvars.iv.next80.4, %wide.trip.count82.4, !llfi_index !156
  br i1 %exitcond83.4.not, label %for.end62.4, label %for.body56.4, !llvm.loop !96, !llfi_index !157

for.end62.4:                                      ; preds = %for.body56.4, %for.end62.3
  %putchar45.4 = tail call i32 @putchar(i32 10), !llfi_index !158
  call void @SolveCubic(double noundef %indvar.conv87, double noundef %indvar.conv, double noundef %c1.057, double noundef -6.000000e+00, ptr noundef nonnull %solutions, ptr noundef nonnull %x), !llfi_index !159
  %call53.5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1), !llfi_index !160
  %18 = load i32, ptr %solutions, align 4, !llfi_index !161
  %cmp5554.5 = icmp sgt i32 %18, 0, !llfi_index !162
  br i1 %cmp5554.5, label %for.body56.preheader.5, label %for.end62.5, !llfi_index !163

for.body56.preheader.5:                           ; preds = %for.end62.4
  %wide.trip.count82.5 = zext nneg i32 %18 to i64, !llfi_index !164
  br label %for.body56.5, !llfi_index !165

for.body56.5:                                     ; preds = %for.body56.5, %for.body56.preheader.5
  %indvars.iv79.5 = phi i64 [ 0, %for.body56.preheader.5 ], [ %indvars.iv.next80.5, %for.body56.5 ], !llfi_index !166
  %arrayidx58.5 = getelementptr inbounds nuw double, ptr %x, i64 %indvars.iv79.5, !llfi_index !167
  %19 = load double, ptr %arrayidx58.5, align 8, !llfi_index !168
  %call59.5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %19), !llfi_index !169
  %indvars.iv.next80.5 = add nuw nsw i64 %indvars.iv79.5, 1, !llfi_index !170
  %exitcond83.5.not = icmp eq i64 %indvars.iv.next80.5, %wide.trip.count82.5, !llfi_index !171
  br i1 %exitcond83.5.not, label %for.end62.5, label %for.body56.5, !llvm.loop !96, !llfi_index !172

for.end62.5:                                      ; preds = %for.body56.5, %for.end62.4
  %putchar45.5 = tail call i32 @putchar(i32 10), !llfi_index !173
  call void @SolveCubic(double noundef %indvar.conv87, double noundef %indvar.conv, double noundef %c1.057, double noundef -7.000000e+00, ptr noundef nonnull %solutions, ptr noundef nonnull %x), !llfi_index !174
  %call53.6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1), !llfi_index !175
  %20 = load i32, ptr %solutions, align 4, !llfi_index !176
  %cmp5554.6 = icmp sgt i32 %20, 0, !llfi_index !177
  br i1 %cmp5554.6, label %for.body56.preheader.6, label %for.end62.6, !llfi_index !178

for.body56.preheader.6:                           ; preds = %for.end62.5
  %wide.trip.count82.6 = zext nneg i32 %20 to i64, !llfi_index !179
  br label %for.body56.6, !llfi_index !180

for.body56.6:                                     ; preds = %for.body56.6, %for.body56.preheader.6
  %indvars.iv79.6 = phi i64 [ 0, %for.body56.preheader.6 ], [ %indvars.iv.next80.6, %for.body56.6 ], !llfi_index !181
  %arrayidx58.6 = getelementptr inbounds nuw double, ptr %x, i64 %indvars.iv79.6, !llfi_index !182
  %21 = load double, ptr %arrayidx58.6, align 8, !llfi_index !183
  %call59.6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %21), !llfi_index !184
  %indvars.iv.next80.6 = add nuw nsw i64 %indvars.iv79.6, 1, !llfi_index !185
  %exitcond83.6.not = icmp eq i64 %indvars.iv.next80.6, %wide.trip.count82.6, !llfi_index !186
  br i1 %exitcond83.6.not, label %for.end62.6, label %for.body56.6, !llvm.loop !96, !llfi_index !187

for.end62.6:                                      ; preds = %for.body56.6, %for.end62.5
  %putchar45.6 = tail call i32 @putchar(i32 10), !llfi_index !188
  call void @SolveCubic(double noundef %indvar.conv87, double noundef %indvar.conv, double noundef %c1.057, double noundef -8.000000e+00, ptr noundef nonnull %solutions, ptr noundef nonnull %x), !llfi_index !189
  %call53.7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1), !llfi_index !190
  %22 = load i32, ptr %solutions, align 4, !llfi_index !191
  %cmp5554.7 = icmp sgt i32 %22, 0, !llfi_index !192
  br i1 %cmp5554.7, label %for.body56.preheader.7, label %for.end62.7, !llfi_index !193

for.body56.preheader.7:                           ; preds = %for.end62.6
  %wide.trip.count82.7 = zext nneg i32 %22 to i64, !llfi_index !194
  br label %for.body56.7, !llfi_index !195

for.body56.7:                                     ; preds = %for.body56.7, %for.body56.preheader.7
  %indvars.iv79.7 = phi i64 [ 0, %for.body56.preheader.7 ], [ %indvars.iv.next80.7, %for.body56.7 ], !llfi_index !196
  %arrayidx58.7 = getelementptr inbounds nuw double, ptr %x, i64 %indvars.iv79.7, !llfi_index !197
  %23 = load double, ptr %arrayidx58.7, align 8, !llfi_index !198
  %call59.7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %23), !llfi_index !199
  %indvars.iv.next80.7 = add nuw nsw i64 %indvars.iv79.7, 1, !llfi_index !200
  %exitcond83.7.not = icmp eq i64 %indvars.iv.next80.7, %wide.trip.count82.7, !llfi_index !201
  br i1 %exitcond83.7.not, label %for.end62.7, label %for.body56.7, !llvm.loop !96, !llfi_index !202

for.end62.7:                                      ; preds = %for.body56.7, %for.end62.6
  %putchar45.7 = tail call i32 @putchar(i32 10), !llfi_index !203
  call void @SolveCubic(double noundef %indvar.conv87, double noundef %indvar.conv, double noundef %c1.057, double noundef -9.000000e+00, ptr noundef nonnull %solutions, ptr noundef nonnull %x), !llfi_index !204
  %call53.8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1), !llfi_index !205
  %24 = load i32, ptr %solutions, align 4, !llfi_index !206
  %cmp5554.8 = icmp sgt i32 %24, 0, !llfi_index !207
  br i1 %cmp5554.8, label %for.body56.preheader.8, label %for.end62.8, !llfi_index !208

for.body56.preheader.8:                           ; preds = %for.end62.7
  %wide.trip.count82.8 = zext nneg i32 %24 to i64, !llfi_index !209
  br label %for.body56.8, !llfi_index !210

for.body56.8:                                     ; preds = %for.body56.8, %for.body56.preheader.8
  %indvars.iv79.8 = phi i64 [ 0, %for.body56.preheader.8 ], [ %indvars.iv.next80.8, %for.body56.8 ], !llfi_index !211
  %arrayidx58.8 = getelementptr inbounds nuw double, ptr %x, i64 %indvars.iv79.8, !llfi_index !212
  %25 = load double, ptr %arrayidx58.8, align 8, !llfi_index !213
  %call59.8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %25), !llfi_index !214
  %indvars.iv.next80.8 = add nuw nsw i64 %indvars.iv79.8, 1, !llfi_index !215
  %exitcond83.8.not = icmp eq i64 %indvars.iv.next80.8, %wide.trip.count82.8, !llfi_index !216
  br i1 %exitcond83.8.not, label %for.end62.8, label %for.body56.8, !llvm.loop !96, !llfi_index !217

for.end62.8:                                      ; preds = %for.body56.8, %for.end62.7
  %putchar45.8 = tail call i32 @putchar(i32 10), !llfi_index !218
  call void @SolveCubic(double noundef %indvar.conv87, double noundef %indvar.conv, double noundef %c1.057, double noundef -1.000000e+01, ptr noundef nonnull %solutions, ptr noundef nonnull %x), !llfi_index !219
  %call53.9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1), !llfi_index !220
  %26 = load i32, ptr %solutions, align 4, !llfi_index !221
  %cmp5554.9 = icmp sgt i32 %26, 0, !llfi_index !222
  br i1 %cmp5554.9, label %for.body56.preheader.9, label %for.end62.9, !llfi_index !223

for.body56.preheader.9:                           ; preds = %for.end62.8
  %wide.trip.count82.9 = zext nneg i32 %26 to i64, !llfi_index !224
  br label %for.body56.9, !llfi_index !225

for.body56.9:                                     ; preds = %for.body56.9, %for.body56.preheader.9
  %indvars.iv79.9 = phi i64 [ 0, %for.body56.preheader.9 ], [ %indvars.iv.next80.9, %for.body56.9 ], !llfi_index !226
  %arrayidx58.9 = getelementptr inbounds nuw double, ptr %x, i64 %indvars.iv79.9, !llfi_index !227
  %27 = load double, ptr %arrayidx58.9, align 8, !llfi_index !228
  %call59.9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %27), !llfi_index !229
  %indvars.iv.next80.9 = add nuw nsw i64 %indvars.iv79.9, 1, !llfi_index !230
  %exitcond83.9.not = icmp eq i64 %indvars.iv.next80.9, %wide.trip.count82.9, !llfi_index !231
  br i1 %exitcond83.9.not, label %for.end62.9, label %for.body56.9, !llvm.loop !96, !llfi_index !232

for.end62.9:                                      ; preds = %for.body56.9, %for.end62.8
  %putchar45.9 = tail call i32 @putchar(i32 10), !llfi_index !233
  %add = fadd double %c1.057, 5.000000e-01, !llfi_index !234
  %cmp47 = fcmp olt double %add, 1.500000e+01, !llfi_index !235
  br i1 %cmp47, label %for.cond49.preheader, label %for.inc68, !llvm.loop !236, !llfi_index !237

for.inc68:                                        ; preds = %for.end62.9
  %dec69.int = add nsw i32 %b1.058.int, -1, !llfi_index !238
  %cmp44.not = icmp eq i32 %dec69.int, 0, !llfi_index !239
  br i1 %cmp44.not, label %for.inc71, label %for.cond46.preheader, !llvm.loop !240, !llfi_index !241

for.inc71:                                        ; preds = %for.inc68
  %inc72.int = add nuw nsw i32 %a1.059.int, 1, !llfi_index !242
  %exitcond88.not = icmp eq i32 %inc72.int, 10, !llfi_index !243
  br i1 %exitcond88.not, label %for.end73, label %for.cond43.preheader, !llvm.loop !244, !llfi_index !245

for.end73:                                        ; preds = %for.inc71
  %puts42 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.1), !llfi_index !246
  br label %for.body77, !llfi_index !247

for.body77:                                       ; preds = %for.body77, %for.end73
  %indvars.iv89 = phi i64 [ 0, %for.end73 ], [ %indvars.iv.next90, %for.body77 ], !llfi_index !248
  call void @usqrt(i64 noundef %indvars.iv89, ptr noundef nonnull %q), !llfi_index !249
  %28 = load i32, ptr %q, align 4, !llfi_index !250
  %29 = trunc nuw nsw i64 %indvars.iv89 to i32, !llfi_index !251
  %call78 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, i32 noundef %29, i32 noundef %28), !llfi_index !252
  %indvars.iv.next90 = add nuw nsw i64 %indvars.iv89, 1, !llfi_index !253
  %exitcond92.not = icmp eq i64 %indvars.iv.next90, 1001, !llfi_index !254
  br i1 %exitcond92.not, label %for.end81, label %for.body77, !llvm.loop !255, !llfi_index !256

for.end81:                                        ; preds = %for.body77
  call void @usqrt(i64 noundef 1072497001, ptr noundef nonnull %q), !llfi_index !257
  %30 = load i32, ptr %q, align 4, !llfi_index !258
  %call83 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6, i64 noundef 1072497001, i32 noundef %30), !llfi_index !259
  %puts43 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.2), !llfi_index !260
  br label %for.body88, !llfi_index !261

for.body88:                                       ; preds = %for.body88, %for.end81
  %X.061.int = phi i32 [ 0, %for.end81 ], [ %add93.int, %for.body88 ], !llfi_index !262
  %indvar.conv94 = uitofp nneg i32 %X.061.int to double, !llfi_index !263
  %mul90 = fmul double %indvar.conv94, 0x400921FB54442D18, !llfi_index !264
  %div = fdiv double %mul90, 1.800000e+02, !llfi_index !265
  %call91 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.8, double noundef %indvar.conv94, double noundef %div), !llfi_index !266
  %add93.int = add nuw nsw i32 %X.061.int, 1, !llfi_index !267
  %exitcond95 = icmp eq i32 %add93.int, 361, !llfi_index !268
  br i1 %exitcond95, label %for.end94, label %for.body88, !llvm.loop !269, !llfi_index !270

for.end94:                                        ; preds = %for.body88
  %putchar44 = tail call i32 @putchar(i32 10), !llfi_index !271
  br label %for.body102, !llfi_index !272

for.body102:                                      ; preds = %for.body102, %for.end94
  %X.162 = phi double [ 0.000000e+00, %for.end94 ], [ %add112, %for.body102 ], !llfi_index !273
  %mul103 = fmul double %X.162, 1.800000e+02, !llfi_index !274
  %div106 = fdiv double %mul103, 0x400921FB54442D18, !llfi_index !275
  %call107 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.10, double noundef %X.162, double noundef %div106), !llfi_index !276
  %add112 = fadd double %X.162, 0x3F91DF46A2529D39, !llfi_index !277
  %cmp100 = fcmp ugt double %add112, 0x401921FB97600B9B, !llfi_index !278
  br i1 %cmp100, label %for.end113, label %for.body102, !llvm.loop !279, !llfi_index !280

for.end113:                                       ; preds = %for.body102
  ret i32 0, !llfi_index !281
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: write, errnomem: write) uwtable
define dso_local void @SolveCubic(double noundef %a, double noundef %b, double noundef %c, double noundef %d, ptr noundef writeonly captures(none) initializes((0, 4)) %solutions, ptr noundef writeonly captures(none) initializes((0, 8)) %x) local_unnamed_addr #2 {
entry:
  %div = fdiv double %b, %a, !llfi_index !282
  %conv = fpext double %div to x86_fp80, !llfi_index !283
  %div1 = fdiv double %c, %a, !llfi_index !284
  %conv2 = fpext double %div1 to x86_fp80, !llfi_index !285
  %div3 = fdiv double %d, %a, !llfi_index !286
  %conv4 = fpext double %div3 to x86_fp80, !llfi_index !287
  %neg = fmul x86_fp80 %conv2, 0xKC000C000000000000000, !llfi_index !288
  %0 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %conv, x86_fp80 %conv, x86_fp80 %neg), !llfi_index !289
  %div6 = fdiv x86_fp80 %0, 0xK40029000000000000000, !llfi_index !290
  %mul = fmul x86_fp80 %conv, 0xK40008000000000000000, !llfi_index !291
  %mul7 = fmul x86_fp80 %mul, %conv, !llfi_index !292
  %mul9 = fmul x86_fp80 %conv, 0xK40029000000000000000, !llfi_index !293
  %1 = fneg x86_fp80 %conv2, !llfi_index !294
  %neg11 = fmul x86_fp80 %mul9, %1, !llfi_index !295
  %2 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %mul7, x86_fp80 %conv, x86_fp80 %neg11), !llfi_index !296
  %3 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %conv4, x86_fp80 0xK4003D800000000000000, x86_fp80 %2), !llfi_index !297
  %div13 = fdiv x86_fp80 %3, 0xK4004D800000000000000, !llfi_index !298
  %mul15 = fmul x86_fp80 %div6, %div6, !llfi_index !299
  %mul16 = fmul x86_fp80 %div6, %mul15, !llfi_index !300
  %neg17 = fneg x86_fp80 %mul16, !llfi_index !301
  %4 = tail call x86_fp80 @llvm.fmuladd.f80(x86_fp80 %div13, x86_fp80 %div13, x86_fp80 %neg17), !llfi_index !302
  %cmp = fcmp ugt x86_fp80 %4, 0xK3BCC8000000000000000, !llfi_index !303
  %div80 = fdiv x86_fp80 %conv, 0xK4000C000000000000000, !llfi_index !304
  br i1 %cmp, label %if.else, label %if.then, !llfi_index !305

if.then:                                          ; preds = %entry
  store i32 3, ptr %solutions, align 4, !llfi_index !306
  %conv22 = fptrunc x86_fp80 %mul16 to double, !llfi_index !307
  %call = tail call double @sqrt(double noundef %conv22) #8, !llfi_index !308
  %conv23 = fpext double %call to x86_fp80, !llfi_index !309
  %div24 = fdiv x86_fp80 %div13, %conv23, !llfi_index !310
  %conv25 = fptrunc x86_fp80 %div24 to double, !llfi_index !311
  %call26 = tail call double @acos(double noundef %conv25) #8, !llfi_index !312
  %conv27 = fptrunc x86_fp80 %div6 to double, !llfi_index !313
  %call28 = tail call double @sqrt(double noundef %conv27) #8, !llfi_index !314
  %mul29 = fmul double %call28, -2.000000e+00, !llfi_index !315
  %div30 = fdiv double %call26, 3.000000e+00, !llfi_index !316
  %call31 = tail call double @cos(double noundef %div30) #8, !llfi_index !317
  %mul32 = fmul double %mul29, %call31, !llfi_index !318
  %call37 = tail call double @sqrt(double noundef %conv27) #8, !llfi_index !319
  %mul38 = fmul double %call37, -2.000000e+00, !llfi_index !320
  %5 = fadd double %call26, 0x401921FB54442D18, !llfi_index !321
  %div42 = fdiv double %5, 3.000000e+00, !llfi_index !322
  %call43 = tail call double @cos(double noundef %div42) #8, !llfi_index !323
  %mul44 = fmul double %mul38, %call43, !llfi_index !324
  %conv45 = fpext double %mul44 to x86_fp80, !llfi_index !325
  %sub47 = fsub x86_fp80 %conv45, %div80, !llfi_index !326
  %conv48 = fptrunc x86_fp80 %sub47 to double, !llfi_index !327
  %arrayidx49 = getelementptr inbounds nuw i8, ptr %x, i64 8, !llfi_index !328
  store double %conv48, ptr %arrayidx49, align 8, !llfi_index !329
  %call51 = tail call double @sqrt(double noundef %conv27) #8, !llfi_index !330
  %mul52 = fmul double %call51, -2.000000e+00, !llfi_index !331
  %6 = fadd double %call26, 0x402921FB54442D18, !llfi_index !332
  %div56 = fdiv double %6, 3.000000e+00, !llfi_index !333
  %call57 = tail call double @cos(double noundef %div56) #8, !llfi_index !334
  %mul58 = fmul double %mul52, %call57, !llfi_index !335
  %conv59 = fpext double %mul58 to x86_fp80, !llfi_index !336
  %sub61 = fsub x86_fp80 %conv59, %div80, !llfi_index !337
  %conv62 = fptrunc x86_fp80 %sub61 to double, !llfi_index !338
  %arrayidx63 = getelementptr inbounds nuw i8, ptr %x, i64 16, !llfi_index !339
  store double %conv62, ptr %arrayidx63, align 8, !llfi_index !340
  br label %if.end, !llfi_index !341

if.else:                                          ; preds = %entry
  %conv18 = fptrunc x86_fp80 %4 to double, !llfi_index !342
  store i32 1, ptr %solutions, align 4, !llfi_index !343
  %call64 = tail call double @sqrt(double noundef %conv18) #8, !llfi_index !344
  %conv65 = fptrunc x86_fp80 %div13 to double, !llfi_index !345
  %7 = tail call double @llvm.fabs.f64(double %conv65), !llfi_index !346
  %add = fadd double %7, %call64, !llfi_index !347
  %call66 = tail call double @pow(double noundef %add, double noundef 0x3FD5555555555555) #8, !llfi_index !348
  %conv69 = fpext double %call66 to x86_fp80, !llfi_index !349
  %div70 = fdiv x86_fp80 %div6, %conv69, !llfi_index !350
  %add73 = fadd x86_fp80 %div70, %conv69, !llfi_index !351
  %conv74 = fptrunc x86_fp80 %add73 to double, !llfi_index !352
  %cmp75 = fcmp olt x86_fp80 %div13, 0xK00000000000000000000, !llfi_index !353
  %8 = fneg double %conv74, !llfi_index !354
  %mul79 = select i1 %cmp75, double %conv74, double %8, !llfi_index !355
  br label %if.end, !llfi_index !356

if.end:                                           ; preds = %if.else, %if.then
  %conv82.pn.in = phi double [ %mul79, %if.else ], [ %mul32, %if.then ], !llfi_index !357
  %conv82.pn = fpext double %conv82.pn.in to x86_fp80, !llfi_index !358
  %conv35.sink.in = fsub x86_fp80 %conv82.pn, %div80, !llfi_index !359
  %conv35.sink = fptrunc x86_fp80 %conv35.sink.in to double, !llfi_index !360
  store double %conv35.sink, ptr %x, align 8, !llfi_index !361
  ret void, !llfi_index !362
}

; Function Attrs: nofree noinline norecurse nosync nounwind memory(argmem: write) uwtable
define dso_local void @usqrt(i64 noundef %x, ptr noundef writeonly captures(none) %q) local_unnamed_addr #3 {
entry:
  br label %for.body, !llfi_index !363

for.body:                                         ; preds = %for.body, %entry
  %i.011 = phi i32 [ 0, %entry ], [ %inc6, %for.body ], !llfi_index !364
  %r.010 = phi i64 [ 0, %entry ], [ %r.1, %for.body ], !llfi_index !365
  %a.09 = phi i64 [ 0, %entry ], [ %a.1, %for.body ], !llfi_index !366
  %x.addr.08 = phi i64 [ %x, %entry ], [ %shl1, %for.body ], !llfi_index !367
  %shl = shl i64 %r.010, 2, !llfi_index !368
  %and = lshr i64 %x.addr.08, 30, !llfi_index !369
  %shr = and i64 %and, 3, !llfi_index !370
  %add = or disjoint i64 %shl, %shr, !llfi_index !371
  %shl1 = shl i64 %x.addr.08, 2, !llfi_index !372
  %shl2 = shl i64 %a.09, 1, !llfi_index !373
  %shl3 = shl i64 %a.09, 2, !llfi_index !374
  %cmp5.not.not = icmp ugt i64 %add, %shl3, !llfi_index !375
  %add4.neg = xor i64 %shl3, -1, !llfi_index !376
  %inc = zext i1 %cmp5.not.not to i64, !llfi_index !377
  %a.1 = or disjoint i64 %shl2, %inc, !llfi_index !378
  %sub = select i1 %cmp5.not.not, i64 %add4.neg, i64 0, !llfi_index !379
  %r.1 = add i64 %sub, %add, !llfi_index !380
  %inc6 = add nuw nsw i32 %i.011, 1, !llfi_index !381
  %exitcond.not = icmp eq i32 %inc6, 32, !llfi_index !382
  br i1 %exitcond.not, label %for.end, label %for.body, !llvm.loop !383, !llfi_index !384

for.end:                                          ; preds = %for.body
  store i64 %a.1, ptr %q, align 4, !llfi_index !385
  ret void, !llfi_index !386
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @rad2deg(double noundef %rad) local_unnamed_addr #4 {
entry:
  %mul = fmul double %rad, 1.800000e+02, !llfi_index !387
  %div = fdiv double %mul, 0x400921FB54442D18, !llfi_index !388
  ret double %div, !llfi_index !389
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @deg2rad(double noundef %deg) local_unnamed_addr #4 {
entry:
  %mul1 = fmul double %deg, 0x400921FB54442D18, !llfi_index !390
  %div = fdiv double %mul1, 1.800000e+02, !llfi_index !391
  ret double %div, !llfi_index !392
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

attributes #0 = { nofree noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: write, errnomem: write) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree noinline norecurse nosync nounwind memory(argmem: write) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(errnomem: write) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nofree nounwind }
attributes #8 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"clang version 22.0.0git (https://github.com/llvm/llvm-project.git b79f4eb6b79dde33d34488a38e571ee65010ac1f)"}
!6 = !{i64 1}
!7 = !{i64 2}
!8 = !{i64 3}
!9 = !{i64 4}
!10 = !{i64 5}
!11 = !{i64 6}
!12 = !{i64 7}
!13 = !{i64 8}
!14 = !{i64 9}
!15 = !{i64 10}
!16 = !{i64 11}
!17 = !{i64 12}
!18 = !{i64 13}
!19 = !{i64 14}
!20 = !{i64 15}
!21 = !{i64 16}
!22 = !{i64 17}
!23 = distinct !{!23, !24}
!24 = !{!"llvm.loop.mustprogress"}
!25 = !{i64 18}
!26 = !{i64 19}
!27 = !{i64 20}
!28 = !{i64 21}
!29 = !{i64 22}
!30 = !{i64 23}
!31 = !{i64 24}
!32 = !{i64 25}
!33 = !{i64 26}
!34 = !{i64 27}
!35 = !{i64 28}
!36 = !{i64 29}
!37 = !{i64 30}
!38 = !{i64 31}
!39 = !{i64 32}
!40 = distinct !{!40, !24}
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
!56 = distinct !{!56, !24}
!57 = !{i64 48}
!58 = !{i64 49}
!59 = !{i64 50}
!60 = !{i64 51}
!61 = !{i64 52}
!62 = !{i64 53}
!63 = !{i64 54}
!64 = !{i64 55}
!65 = !{i64 56}
!66 = !{i64 57}
!67 = !{i64 58}
!68 = !{i64 59}
!69 = !{i64 60}
!70 = !{i64 61}
!71 = !{i64 62}
!72 = distinct !{!72, !24}
!73 = !{i64 63}
!74 = !{i64 64}
!75 = !{i64 65}
!76 = !{i64 66}
!77 = !{i64 67}
!78 = !{i64 68}
!79 = !{i64 69}
!80 = !{i64 70}
!81 = !{i64 71}
!82 = !{i64 72}
!83 = !{i64 73}
!84 = !{i64 74}
!85 = !{i64 75}
!86 = !{i64 76}
!87 = !{i64 77}
!88 = !{i64 78}
!89 = !{i64 79}
!90 = !{i64 80}
!91 = !{i64 81}
!92 = !{i64 82}
!93 = !{i64 83}
!94 = !{i64 84}
!95 = !{i64 85}
!96 = distinct !{!96, !24}
!97 = !{i64 86}
!98 = !{i64 87}
!99 = !{i64 88}
!100 = !{i64 89}
!101 = !{i64 90}
!102 = !{i64 91}
!103 = !{i64 92}
!104 = !{i64 93}
!105 = !{i64 94}
!106 = !{i64 95}
!107 = !{i64 96}
!108 = !{i64 97}
!109 = !{i64 98}
!110 = !{i64 99}
!111 = !{i64 100}
!112 = !{i64 101}
!113 = !{i64 102}
!114 = !{i64 103}
!115 = !{i64 104}
!116 = !{i64 105}
!117 = !{i64 106}
!118 = !{i64 107}
!119 = !{i64 108}
!120 = !{i64 109}
!121 = !{i64 110}
!122 = !{i64 111}
!123 = !{i64 112}
!124 = !{i64 113}
!125 = !{i64 114}
!126 = !{i64 115}
!127 = !{i64 116}
!128 = !{i64 117}
!129 = !{i64 118}
!130 = !{i64 119}
!131 = !{i64 120}
!132 = !{i64 121}
!133 = !{i64 122}
!134 = !{i64 123}
!135 = !{i64 124}
!136 = !{i64 125}
!137 = !{i64 126}
!138 = !{i64 127}
!139 = !{i64 128}
!140 = !{i64 129}
!141 = !{i64 130}
!142 = !{i64 131}
!143 = !{i64 132}
!144 = !{i64 133}
!145 = !{i64 134}
!146 = !{i64 135}
!147 = !{i64 136}
!148 = !{i64 137}
!149 = !{i64 138}
!150 = !{i64 139}
!151 = !{i64 140}
!152 = !{i64 141}
!153 = !{i64 142}
!154 = !{i64 143}
!155 = !{i64 144}
!156 = !{i64 145}
!157 = !{i64 146}
!158 = !{i64 147}
!159 = !{i64 148}
!160 = !{i64 149}
!161 = !{i64 150}
!162 = !{i64 151}
!163 = !{i64 152}
!164 = !{i64 153}
!165 = !{i64 154}
!166 = !{i64 155}
!167 = !{i64 156}
!168 = !{i64 157}
!169 = !{i64 158}
!170 = !{i64 159}
!171 = !{i64 160}
!172 = !{i64 161}
!173 = !{i64 162}
!174 = !{i64 163}
!175 = !{i64 164}
!176 = !{i64 165}
!177 = !{i64 166}
!178 = !{i64 167}
!179 = !{i64 168}
!180 = !{i64 169}
!181 = !{i64 170}
!182 = !{i64 171}
!183 = !{i64 172}
!184 = !{i64 173}
!185 = !{i64 174}
!186 = !{i64 175}
!187 = !{i64 176}
!188 = !{i64 177}
!189 = !{i64 178}
!190 = !{i64 179}
!191 = !{i64 180}
!192 = !{i64 181}
!193 = !{i64 182}
!194 = !{i64 183}
!195 = !{i64 184}
!196 = !{i64 185}
!197 = !{i64 186}
!198 = !{i64 187}
!199 = !{i64 188}
!200 = !{i64 189}
!201 = !{i64 190}
!202 = !{i64 191}
!203 = !{i64 192}
!204 = !{i64 193}
!205 = !{i64 194}
!206 = !{i64 195}
!207 = !{i64 196}
!208 = !{i64 197}
!209 = !{i64 198}
!210 = !{i64 199}
!211 = !{i64 200}
!212 = !{i64 201}
!213 = !{i64 202}
!214 = !{i64 203}
!215 = !{i64 204}
!216 = !{i64 205}
!217 = !{i64 206}
!218 = !{i64 207}
!219 = !{i64 208}
!220 = !{i64 209}
!221 = !{i64 210}
!222 = !{i64 211}
!223 = !{i64 212}
!224 = !{i64 213}
!225 = !{i64 214}
!226 = !{i64 215}
!227 = !{i64 216}
!228 = !{i64 217}
!229 = !{i64 218}
!230 = !{i64 219}
!231 = !{i64 220}
!232 = !{i64 221}
!233 = !{i64 222}
!234 = !{i64 223}
!235 = !{i64 224}
!236 = distinct !{!236, !24}
!237 = !{i64 225}
!238 = !{i64 226}
!239 = !{i64 227}
!240 = distinct !{!240, !24}
!241 = !{i64 228}
!242 = !{i64 229}
!243 = !{i64 230}
!244 = distinct !{!244, !24}
!245 = !{i64 231}
!246 = !{i64 232}
!247 = !{i64 233}
!248 = !{i64 234}
!249 = !{i64 235}
!250 = !{i64 236}
!251 = !{i64 237}
!252 = !{i64 238}
!253 = !{i64 239}
!254 = !{i64 240}
!255 = distinct !{!255, !24}
!256 = !{i64 241}
!257 = !{i64 242}
!258 = !{i64 243}
!259 = !{i64 244}
!260 = !{i64 245}
!261 = !{i64 246}
!262 = !{i64 247}
!263 = !{i64 248}
!264 = !{i64 249}
!265 = !{i64 250}
!266 = !{i64 251}
!267 = !{i64 252}
!268 = !{i64 253}
!269 = distinct !{!269, !24}
!270 = !{i64 254}
!271 = !{i64 255}
!272 = !{i64 256}
!273 = !{i64 257}
!274 = !{i64 258}
!275 = !{i64 259}
!276 = !{i64 260}
!277 = !{i64 261}
!278 = !{i64 262}
!279 = distinct !{!279, !24}
!280 = !{i64 263}
!281 = !{i64 264}
!282 = !{i64 265}
!283 = !{i64 266}
!284 = !{i64 267}
!285 = !{i64 268}
!286 = !{i64 269}
!287 = !{i64 270}
!288 = !{i64 271}
!289 = !{i64 272}
!290 = !{i64 273}
!291 = !{i64 274}
!292 = !{i64 275}
!293 = !{i64 276}
!294 = !{i64 277}
!295 = !{i64 278}
!296 = !{i64 279}
!297 = !{i64 280}
!298 = !{i64 281}
!299 = !{i64 282}
!300 = !{i64 283}
!301 = !{i64 284}
!302 = !{i64 285}
!303 = !{i64 286}
!304 = !{i64 287}
!305 = !{i64 288}
!306 = !{i64 289}
!307 = !{i64 290}
!308 = !{i64 291}
!309 = !{i64 292}
!310 = !{i64 293}
!311 = !{i64 294}
!312 = !{i64 295}
!313 = !{i64 296}
!314 = !{i64 297}
!315 = !{i64 298}
!316 = !{i64 299}
!317 = !{i64 300}
!318 = !{i64 301}
!319 = !{i64 302}
!320 = !{i64 303}
!321 = !{i64 304}
!322 = !{i64 305}
!323 = !{i64 306}
!324 = !{i64 307}
!325 = !{i64 308}
!326 = !{i64 309}
!327 = !{i64 310}
!328 = !{i64 311}
!329 = !{i64 312}
!330 = !{i64 313}
!331 = !{i64 314}
!332 = !{i64 315}
!333 = !{i64 316}
!334 = !{i64 317}
!335 = !{i64 318}
!336 = !{i64 319}
!337 = !{i64 320}
!338 = !{i64 321}
!339 = !{i64 322}
!340 = !{i64 323}
!341 = !{i64 324}
!342 = !{i64 325}
!343 = !{i64 326}
!344 = !{i64 327}
!345 = !{i64 328}
!346 = !{i64 329}
!347 = !{i64 330}
!348 = !{i64 331}
!349 = !{i64 332}
!350 = !{i64 333}
!351 = !{i64 334}
!352 = !{i64 335}
!353 = !{i64 336}
!354 = !{i64 337}
!355 = !{i64 338}
!356 = !{i64 339}
!357 = !{i64 340}
!358 = !{i64 341}
!359 = !{i64 342}
!360 = !{i64 343}
!361 = !{i64 344}
!362 = !{i64 345}
!363 = !{i64 346}
!364 = !{i64 347}
!365 = !{i64 348}
!366 = !{i64 349}
!367 = !{i64 350}
!368 = !{i64 351}
!369 = !{i64 352}
!370 = !{i64 353}
!371 = !{i64 354}
!372 = !{i64 355}
!373 = !{i64 356}
!374 = !{i64 357}
!375 = !{i64 358}
!376 = !{i64 359}
!377 = !{i64 360}
!378 = !{i64 361}
!379 = !{i64 362}
!380 = !{i64 363}
!381 = !{i64 364}
!382 = !{i64 365}
!383 = distinct !{!383, !24}
!384 = !{i64 366}
!385 = !{i64 367}
!386 = !{i64 368}
!387 = !{i64 369}
!388 = !{i64 370}
!389 = !{i64 371}
!390 = !{i64 372}
!391 = !{i64 373}
!392 = !{i64 374}