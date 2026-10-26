; ModuleID = 'rad2deg.c'
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v64:64:64-v128:128:128-a0:0:64-s0:64:64-f80:128:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

; Function Attrs: nounwind uwtable
define double @rad2deg(double %rad) #0 {
  %1 = alloca double, align 8
  store double %rad, double* %1, align 8
  %2 = load double* %1, align 8
  %3 = fmul double 1.800000e+02, %2
  %4 = call double @atan(double 1.000000e+00) #2
  %5 = fmul double 4.000000e+00, %4
  %6 = fdiv double %3, %5
  ret double %6
}

; Function Attrs: nounwind
declare double @atan(double) #1

; Function Attrs: nounwind uwtable
define double @deg2rad(double %deg) #0 {
  %1 = alloca double, align 8
  store double %deg, double* %1, align 8
  %2 = call double @atan(double 1.000000e+00) #2
  %3 = fmul double 4.000000e+00, %2
  %4 = load double* %1, align 8
  %5 = fmul double %3, %4
  %6 = fdiv double %5, 1.800000e+02
  ret double %6
}

attributes #0 = { nounwind uwtable "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind }

!llvm.ident = !{!0}

!0 = metadata !{metadata !"clang version 3.4.2 "}
