; ModuleID = 'cubic.c'
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v64:64:64-v128:128:128-a0:0:64-s0:64:64-f80:128:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

; Function Attrs: nounwind uwtable
define void @SolveCubic(double %a, double %b, double %c, double %d, i32* %solutions, double* %x) #0 {
  %1 = alloca double, align 8
  %2 = alloca double, align 8
  %3 = alloca double, align 8
  %4 = alloca double, align 8
  %5 = alloca i32*, align 8
  %6 = alloca double*, align 8
  %a1 = alloca x86_fp80, align 16
  %a2 = alloca x86_fp80, align 16
  %a3 = alloca x86_fp80, align 16
  %Q = alloca x86_fp80, align 16
  %R = alloca x86_fp80, align 16
  %R2_Q3 = alloca double, align 8
  %theta = alloca double, align 8
  store double %a, double* %1, align 8
  store double %b, double* %2, align 8
  store double %c, double* %3, align 8
  store double %d, double* %4, align 8
  store i32* %solutions, i32** %5, align 8
  store double* %x, double** %6, align 8
  %7 = load double* %2, align 8
  %8 = load double* %1, align 8
  %9 = fdiv double %7, %8
  %10 = fpext double %9 to x86_fp80
  store x86_fp80 %10, x86_fp80* %a1, align 16
  %11 = load double* %3, align 8
  %12 = load double* %1, align 8
  %13 = fdiv double %11, %12
  %14 = fpext double %13 to x86_fp80
  store x86_fp80 %14, x86_fp80* %a2, align 16
  %15 = load double* %4, align 8
  %16 = load double* %1, align 8
  %17 = fdiv double %15, %16
  %18 = fpext double %17 to x86_fp80
  store x86_fp80 %18, x86_fp80* %a3, align 16
  %19 = load x86_fp80* %a1, align 16
  %20 = load x86_fp80* %a1, align 16
  %21 = fmul x86_fp80 %19, %20
  %22 = load x86_fp80* %a2, align 16
  %23 = fmul x86_fp80 0xK4000C000000000000000, %22
  %24 = fsub x86_fp80 %21, %23
  %25 = fdiv x86_fp80 %24, 0xK40029000000000000000
  store x86_fp80 %25, x86_fp80* %Q, align 16
  %26 = load x86_fp80* %a1, align 16
  %27 = fmul x86_fp80 0xK40008000000000000000, %26
  %28 = load x86_fp80* %a1, align 16
  %29 = fmul x86_fp80 %27, %28
  %30 = load x86_fp80* %a1, align 16
  %31 = fmul x86_fp80 %29, %30
  %32 = load x86_fp80* %a1, align 16
  %33 = fmul x86_fp80 0xK40029000000000000000, %32
  %34 = load x86_fp80* %a2, align 16
  %35 = fmul x86_fp80 %33, %34
  %36 = fsub x86_fp80 %31, %35
  %37 = load x86_fp80* %a3, align 16
  %38 = fmul x86_fp80 0xK4003D800000000000000, %37
  %39 = fadd x86_fp80 %36, %38
  %40 = fdiv x86_fp80 %39, 0xK4004D800000000000000
  store x86_fp80 %40, x86_fp80* %R, align 16
  %41 = load x86_fp80* %R, align 16
  %42 = load x86_fp80* %R, align 16
  %43 = fmul x86_fp80 %41, %42
  %44 = load x86_fp80* %Q, align 16
  %45 = load x86_fp80* %Q, align 16
  %46 = fmul x86_fp80 %44, %45
  %47 = load x86_fp80* %Q, align 16
  %48 = fmul x86_fp80 %46, %47
  %49 = fsub x86_fp80 %43, %48
  %50 = fptrunc x86_fp80 %49 to double
  store double %50, double* %R2_Q3, align 8
  %51 = load double* %R2_Q3, align 8
  %52 = fcmp ole double %51, 0.000000e+00
  br i1 %52, label %53, label %120

; <label>:53                                      ; preds = %0
  %54 = load i32** %5, align 8
  store i32 3, i32* %54, align 4
  %55 = load x86_fp80* %R, align 16
  %56 = load x86_fp80* %Q, align 16
  %57 = load x86_fp80* %Q, align 16
  %58 = fmul x86_fp80 %56, %57
  %59 = load x86_fp80* %Q, align 16
  %60 = fmul x86_fp80 %58, %59
  %61 = fptrunc x86_fp80 %60 to double
  %62 = call double @sqrt(double %61) #3
  %63 = fpext double %62 to x86_fp80
  %64 = fdiv x86_fp80 %55, %63
  %65 = fptrunc x86_fp80 %64 to double
  %66 = call double @acos(double %65) #3
  store double %66, double* %theta, align 8
  %67 = load x86_fp80* %Q, align 16
  %68 = fptrunc x86_fp80 %67 to double
  %69 = call double @sqrt(double %68) #3
  %70 = fmul double -2.000000e+00, %69
  %71 = load double* %theta, align 8
  %72 = fdiv double %71, 3.000000e+00
  %73 = call double @cos(double %72) #3
  %74 = fmul double %70, %73
  %75 = fpext double %74 to x86_fp80
  %76 = load x86_fp80* %a1, align 16
  %77 = fdiv x86_fp80 %76, 0xK4000C000000000000000
  %78 = fsub x86_fp80 %75, %77
  %79 = fptrunc x86_fp80 %78 to double
  %80 = load double** %6, align 8
  %81 = getelementptr inbounds double* %80, i64 0
  store double %79, double* %81, align 8
  %82 = load x86_fp80* %Q, align 16
  %83 = fptrunc x86_fp80 %82 to double
  %84 = call double @sqrt(double %83) #3
  %85 = fmul double -2.000000e+00, %84
  %86 = load double* %theta, align 8
  %87 = call double @atan(double 1.000000e+00) #3
  %88 = fmul double 4.000000e+00, %87
  %89 = fmul double 2.000000e+00, %88
  %90 = fadd double %86, %89
  %91 = fdiv double %90, 3.000000e+00
  %92 = call double @cos(double %91) #3
  %93 = fmul double %85, %92
  %94 = fpext double %93 to x86_fp80
  %95 = load x86_fp80* %a1, align 16
  %96 = fdiv x86_fp80 %95, 0xK4000C000000000000000
  %97 = fsub x86_fp80 %94, %96
  %98 = fptrunc x86_fp80 %97 to double
  %99 = load double** %6, align 8
  %100 = getelementptr inbounds double* %99, i64 1
  store double %98, double* %100, align 8
  %101 = load x86_fp80* %Q, align 16
  %102 = fptrunc x86_fp80 %101 to double
  %103 = call double @sqrt(double %102) #3
  %104 = fmul double -2.000000e+00, %103
  %105 = load double* %theta, align 8
  %106 = call double @atan(double 1.000000e+00) #3
  %107 = fmul double 4.000000e+00, %106
  %108 = fmul double 4.000000e+00, %107
  %109 = fadd double %105, %108
  %110 = fdiv double %109, 3.000000e+00
  %111 = call double @cos(double %110) #3
  %112 = fmul double %104, %111
  %113 = fpext double %112 to x86_fp80
  %114 = load x86_fp80* %a1, align 16
  %115 = fdiv x86_fp80 %114, 0xK4000C000000000000000
  %116 = fsub x86_fp80 %113, %115
  %117 = fptrunc x86_fp80 %116 to double
  %118 = load double** %6, align 8
  %119 = getelementptr inbounds double* %118, i64 2
  store double %117, double* %119, align 8
  br label %159

; <label>:120                                     ; preds = %0
  %121 = load i32** %5, align 8
  store i32 1, i32* %121, align 4
  %122 = load double* %R2_Q3, align 8
  %123 = call double @sqrt(double %122) #3
  %124 = load x86_fp80* %R, align 16
  %125 = fptrunc x86_fp80 %124 to double
  %126 = call double @fabs(double %125) #4
  %127 = fadd double %123, %126
  %128 = call double @pow(double %127, double 0x3FD5555555555555) #3
  %129 = load double** %6, align 8
  %130 = getelementptr inbounds double* %129, i64 0
  store double %128, double* %130, align 8
  %131 = load x86_fp80* %Q, align 16
  %132 = load double** %6, align 8
  %133 = getelementptr inbounds double* %132, i64 0
  %134 = load double* %133, align 8
  %135 = fpext double %134 to x86_fp80
  %136 = fdiv x86_fp80 %131, %135
  %137 = load double** %6, align 8
  %138 = getelementptr inbounds double* %137, i64 0
  %139 = load double* %138, align 8
  %140 = fpext double %139 to x86_fp80
  %141 = fadd x86_fp80 %140, %136
  %142 = fptrunc x86_fp80 %141 to double
  store double %142, double* %138, align 8
  %143 = load x86_fp80* %R, align 16
  %144 = fcmp olt x86_fp80 %143, 0xK00000000000000000000
  %145 = select i1 %144, i32 1, i32 -1
  %146 = sitofp i32 %145 to double
  %147 = load double** %6, align 8
  %148 = getelementptr inbounds double* %147, i64 0
  %149 = load double* %148, align 8
  %150 = fmul double %149, %146
  store double %150, double* %148, align 8
  %151 = load x86_fp80* %a1, align 16
  %152 = fdiv x86_fp80 %151, 0xK4000C000000000000000
  %153 = load double** %6, align 8
  %154 = getelementptr inbounds double* %153, i64 0
  %155 = load double* %154, align 8
  %156 = fpext double %155 to x86_fp80
  %157 = fsub x86_fp80 %156, %152
  %158 = fptrunc x86_fp80 %157 to double
  store double %158, double* %154, align 8
  br label %159

; <label>:159                                     ; preds = %120, %53
  ret void
}

; Function Attrs: nounwind
declare double @acos(double) #1

; Function Attrs: nounwind
declare double @sqrt(double) #1

; Function Attrs: nounwind
declare double @cos(double) #1

; Function Attrs: nounwind
declare double @atan(double) #1

; Function Attrs: nounwind
declare double @pow(double, double) #1

; Function Attrs: nounwind readnone
declare double @fabs(double) #2

attributes #0 = { nounwind uwtable "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind readnone "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nounwind }
attributes #4 = { nounwind readnone }

!llvm.ident = !{!0}

!0 = metadata !{metadata !"clang version 3.4.2 "}
