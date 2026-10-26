; ModuleID = 'isqrt.c'
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v64:64:64-v128:128:128-a0:0:64-s0:64:64-f80:128:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.int_sqrt = type { i32, i32 }

; Function Attrs: nounwind uwtable
define void @usqrt(i64 %x, %struct.int_sqrt* %q) #0 {
  %1 = alloca i64, align 8
  %2 = alloca %struct.int_sqrt*, align 8
  %a = alloca i64, align 8
  %r = alloca i64, align 8
  %e = alloca i64, align 8
  %i = alloca i32, align 4
  store i64 %x, i64* %1, align 8
  store %struct.int_sqrt* %q, %struct.int_sqrt** %2, align 8
  store i64 0, i64* %a, align 8
  store i64 0, i64* %r, align 8
  store i64 0, i64* %e, align 8
  store i32 0, i32* %i, align 4
  br label %3

; <label>:3                                       ; preds = %30, %0
  %4 = load i32* %i, align 4
  %5 = icmp slt i32 %4, 32
  br i1 %5, label %6, label %33

; <label>:6                                       ; preds = %3
  %7 = load i64* %r, align 8
  %8 = shl i64 %7, 2
  %9 = load i64* %1, align 8
  %10 = and i64 %9, 3221225472
  %11 = lshr i64 %10, 30
  %12 = add i64 %8, %11
  store i64 %12, i64* %r, align 8
  %13 = load i64* %1, align 8
  %14 = shl i64 %13, 2
  store i64 %14, i64* %1, align 8
  %15 = load i64* %a, align 8
  %16 = shl i64 %15, 1
  store i64 %16, i64* %a, align 8
  %17 = load i64* %a, align 8
  %18 = shl i64 %17, 1
  %19 = add i64 %18, 1
  store i64 %19, i64* %e, align 8
  %20 = load i64* %r, align 8
  %21 = load i64* %e, align 8
  %22 = icmp uge i64 %20, %21
  br i1 %22, label %23, label %29

; <label>:23                                      ; preds = %6
  %24 = load i64* %e, align 8
  %25 = load i64* %r, align 8
  %26 = sub i64 %25, %24
  store i64 %26, i64* %r, align 8
  %27 = load i64* %a, align 8
  %28 = add i64 %27, 1
  store i64 %28, i64* %a, align 8
  br label %29

; <label>:29                                      ; preds = %23, %6
  br label %30

; <label>:30                                      ; preds = %29
  %31 = load i32* %i, align 4
  %32 = add nsw i32 %31, 1
  store i32 %32, i32* %i, align 4
  br label %3

; <label>:33                                      ; preds = %3
  %34 = load %struct.int_sqrt** %2, align 8
  %35 = bitcast %struct.int_sqrt* %34 to i8*
  %36 = bitcast i64* %a to i8*
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* %35, i8* %36, i64 8, i32 4, i1 false)
  ret void
}

; Function Attrs: nounwind
declare void @llvm.memcpy.p0i8.p0i8.i64(i8* nocapture, i8* nocapture readonly, i64, i32, i1) #1

attributes #0 = { nounwind uwtable "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind }

!llvm.ident = !{!0}

!0 = metadata !{metadata !"clang version 3.4.2 "}
