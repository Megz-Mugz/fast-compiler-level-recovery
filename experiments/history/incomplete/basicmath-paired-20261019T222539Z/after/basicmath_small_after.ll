; ModuleID = '/home/rmengle/fast-compiler-level-recovery/experiments/llfi-basicmath/basicmath.ll'
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v64:64:64-v128:128:128-a0:0:64-s0:64:64-f80:128:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.int_sqrt = type { i32, i32 }

@.str = private unnamed_addr constant [39 x i8] c"********* CUBIC FUNCTIONS ***********\0A\00", align 1
@.str1 = private unnamed_addr constant [11 x i8] c"Solutions:\00", align 1
@.str2 = private unnamed_addr constant [4 x i8] c" %f\00", align 1
@.str3 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.str4 = private unnamed_addr constant [41 x i8] c"********* INTEGER SQR ROOTS ***********\0A\00", align 1
@.str5 = private unnamed_addr constant [17 x i8] c"sqrt(%3d) = %2d\0A\00", align 1
@.str6 = private unnamed_addr constant [17 x i8] c"\0Asqrt(%lX) = %X\0A\00", align 1
@.str7 = private unnamed_addr constant [40 x i8] c"********* ANGLE CONVERSION ***********\0A\00", align 1
@.str8 = private unnamed_addr constant [31 x i8] c"%3.0f degrees = %.12f radians\0A\00", align 1
@.str9 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1
@.str10 = private unnamed_addr constant [31 x i8] c"%.12f radians = %3.0f degrees\0A\00", align 1

; Function Attrs: nounwind uwtable
define i32 @main() #0 {
  %1 = alloca i32, align 4
  %a1 = alloca double, align 8
  %b1 = alloca double, align 8
  %c1 = alloca double, align 8
  %d1 = alloca double, align 8
  %a2 = alloca double, align 8
  %b2 = alloca double, align 8
  %c2 = alloca double, align 8
  %d2 = alloca double, align 8
  %a3 = alloca double, align 8
  %b3 = alloca double, align 8
  %c3 = alloca double, align 8
  %d3 = alloca double, align 8
  %a4 = alloca double, align 8
  %b4 = alloca double, align 8
  %c4 = alloca double, align 8
  %d4 = alloca double, align 8
  %x = alloca [3 x double], align 16
  %X = alloca double, align 8
  %solutions = alloca i32, align 4
  %i = alloca i32, align 4
  %l = alloca i64, align 8
  %q = alloca %struct.int_sqrt, align 4
  %n = alloca i64, align 8
  store i32 0, i32* %1
  store double 1.000000e+00, double* %a1, align 8
  store double -1.050000e+01, double* %b1, align 8
  store double 3.200000e+01, double* %c1, align 8
  store double -3.000000e+01, double* %d1, align 8
  store double 1.000000e+00, double* %a2, align 8
  store double -4.500000e+00, double* %b2, align 8
  store double 1.700000e+01, double* %c2, align 8
  store double -3.000000e+01, double* %d2, align 8
  store double 1.000000e+00, double* %a3, align 8
  store double -3.500000e+00, double* %b3, align 8
  store double 2.200000e+01, double* %c3, align 8
  store double -3.100000e+01, double* %d3, align 8
  store double 1.000000e+00, double* %a4, align 8
  store double -1.370000e+01, double* %b4, align 8
  store double 1.000000e+00, double* %c4, align 8
  store double -3.500000e+01, double* %d4, align 8
  store i64 1072497001, i64* %l, align 8
  store i64 0, i64* %n, align 8
  %2 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([39 x i8]* @.str, i32 0, i32 0))
  %3 = load double* %a1, align 8
  %4 = load double* %a1, align 8
  %dmr.equal = fcmp ueq double %3, %4
  br i1 %dmr.equal, label %.split, label %dmr.fail

dmr.fail:                                         ; preds = %0
  call void @llvm.trap()
  unreachable

.split:                                           ; preds = %0
  %5 = load double* %b1, align 8
  %6 = load double* %c1, align 8
  %7 = load double* %d1, align 8
  %8 = getelementptr inbounds [3 x double]* %x, i32 0, i32 0
  call void @SolveCubic(double %3, double %5, double %6, double %7, i32* %solutions, double* %8)
  %9 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([11 x i8]* @.str1, i32 0, i32 0))
  store i32 0, i32* %i, align 4
  br label %10

; <label>:10                                      ; preds = %20, %.split
  %11 = load i32* %i, align 4
  %12 = load i32* %solutions, align 4
  %13 = icmp slt i32 %11, %12
  br i1 %13, label %14, label %23

; <label>:14                                      ; preds = %10
  %15 = load i32* %i, align 4
  %16 = sext i32 %15 to i64
  %17 = getelementptr inbounds [3 x double]* %x, i32 0, i64 %16
  %18 = load double* %17, align 8
  %19 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([4 x i8]* @.str2, i32 0, i32 0), double %18)
  br label %20

; <label>:20                                      ; preds = %14
  %21 = load i32* %i, align 4
  %22 = add nsw i32 %21, 1
  store i32 %22, i32* %i, align 4
  br label %10

; <label>:23                                      ; preds = %10
  %24 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([2 x i8]* @.str3, i32 0, i32 0))
  %25 = load double* %a2, align 8
  %26 = load double* %b2, align 8
  %27 = load double* %c2, align 8
  %28 = load double* %d2, align 8
  %29 = getelementptr inbounds [3 x double]* %x, i32 0, i32 0
  call void @SolveCubic(double %25, double %26, double %27, double %28, i32* %solutions, double* %29)
  %30 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([11 x i8]* @.str1, i32 0, i32 0))
  store i32 0, i32* %i, align 4
  br label %31

; <label>:31                                      ; preds = %41, %23
  %32 = load i32* %i, align 4
  %33 = load i32* %solutions, align 4
  %34 = icmp slt i32 %32, %33
  br i1 %34, label %35, label %44

; <label>:35                                      ; preds = %31
  %36 = load i32* %i, align 4
  %37 = sext i32 %36 to i64
  %38 = getelementptr inbounds [3 x double]* %x, i32 0, i64 %37
  %39 = load double* %38, align 8
  %40 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([4 x i8]* @.str2, i32 0, i32 0), double %39)
  br label %41

; <label>:41                                      ; preds = %35
  %42 = load i32* %i, align 4
  %43 = add nsw i32 %42, 1
  store i32 %43, i32* %i, align 4
  br label %31

; <label>:44                                      ; preds = %31
  %45 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([2 x i8]* @.str3, i32 0, i32 0))
  %46 = load double* %a3, align 8
  %47 = load double* %b3, align 8
  %48 = load double* %c3, align 8
  %49 = load double* %d3, align 8
  %50 = getelementptr inbounds [3 x double]* %x, i32 0, i32 0
  call void @SolveCubic(double %46, double %47, double %48, double %49, i32* %solutions, double* %50)
  %51 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([11 x i8]* @.str1, i32 0, i32 0))
  store i32 0, i32* %i, align 4
  br label %52

; <label>:52                                      ; preds = %62, %44
  %53 = load i32* %i, align 4
  %54 = load i32* %solutions, align 4
  %55 = icmp slt i32 %53, %54
  br i1 %55, label %56, label %65

; <label>:56                                      ; preds = %52
  %57 = load i32* %i, align 4
  %58 = sext i32 %57 to i64
  %59 = getelementptr inbounds [3 x double]* %x, i32 0, i64 %58
  %60 = load double* %59, align 8
  %61 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([4 x i8]* @.str2, i32 0, i32 0), double %60)
  br label %62

; <label>:62                                      ; preds = %56
  %63 = load i32* %i, align 4
  %64 = add nsw i32 %63, 1
  store i32 %64, i32* %i, align 4
  br label %52

; <label>:65                                      ; preds = %52
  %66 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([2 x i8]* @.str3, i32 0, i32 0))
  %67 = load double* %a4, align 8
  %68 = load double* %b4, align 8
  %69 = load double* %c4, align 8
  %70 = load double* %d4, align 8
  %71 = getelementptr inbounds [3 x double]* %x, i32 0, i32 0
  call void @SolveCubic(double %67, double %68, double %69, double %70, i32* %solutions, double* %71)
  %72 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([11 x i8]* @.str1, i32 0, i32 0))
  store i32 0, i32* %i, align 4
  br label %73

; <label>:73                                      ; preds = %83, %65
  %74 = load i32* %i, align 4
  %75 = load i32* %solutions, align 4
  %76 = icmp slt i32 %74, %75
  br i1 %76, label %77, label %86

; <label>:77                                      ; preds = %73
  %78 = load i32* %i, align 4
  %79 = sext i32 %78 to i64
  %80 = getelementptr inbounds [3 x double]* %x, i32 0, i64 %79
  %81 = load double* %80, align 8
  %82 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([4 x i8]* @.str2, i32 0, i32 0), double %81)
  br label %83

; <label>:83                                      ; preds = %77
  %84 = load i32* %i, align 4
  %85 = add nsw i32 %84, 1
  store i32 %85, i32* %i, align 4
  br label %73

; <label>:86                                      ; preds = %73
  %87 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([2 x i8]* @.str3, i32 0, i32 0))
  store double 1.000000e+00, double* %a1, align 8
  br label %88

; <label>:88                                      ; preds = %137, %86
  %89 = load double* %a1, align 8
  %90 = fcmp olt double %89, 1.000000e+01
  br i1 %90, label %91, label %140

; <label>:91                                      ; preds = %88
  store double 1.000000e+01, double* %b1, align 8
  br label %92

; <label>:92                                      ; preds = %133, %91
  %93 = load double* %b1, align 8
  %94 = fcmp ogt double %93, 0.000000e+00
  br i1 %94, label %95, label %136

; <label>:95                                      ; preds = %92
  store double 5.000000e+00, double* %c1, align 8
  br label %96

; <label>:96                                      ; preds = %129, %95
  %97 = load double* %c1, align 8
  %98 = fcmp olt double %97, 1.500000e+01
  br i1 %98, label %99, label %132

; <label>:99                                      ; preds = %96
  store double -1.000000e+00, double* %d1, align 8
  br label %100

; <label>:100                                     ; preds = %125, %99
  %101 = load double* %d1, align 8
  %102 = fcmp ogt double %101, -1.100000e+01
  br i1 %102, label %103, label %128

; <label>:103                                     ; preds = %100
  %104 = load double* %a1, align 8
  %105 = load double* %b1, align 8
  %106 = load double* %c1, align 8
  %107 = load double* %d1, align 8
  %108 = getelementptr inbounds [3 x double]* %x, i32 0, i32 0
  call void @SolveCubic(double %104, double %105, double %106, double %107, i32* %solutions, double* %108)
  %109 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([11 x i8]* @.str1, i32 0, i32 0))
  store i32 0, i32* %i, align 4
  br label %110

; <label>:110                                     ; preds = %120, %103
  %111 = load i32* %i, align 4
  %112 = load i32* %solutions, align 4
  %113 = icmp slt i32 %111, %112
  br i1 %113, label %114, label %123

; <label>:114                                     ; preds = %110
  %115 = load i32* %i, align 4
  %116 = sext i32 %115 to i64
  %117 = getelementptr inbounds [3 x double]* %x, i32 0, i64 %116
  %118 = load double* %117, align 8
  %119 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([4 x i8]* @.str2, i32 0, i32 0), double %118)
  br label %120

; <label>:120                                     ; preds = %114
  %121 = load i32* %i, align 4
  %122 = add nsw i32 %121, 1
  store i32 %122, i32* %i, align 4
  br label %110

; <label>:123                                     ; preds = %110
  %124 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([2 x i8]* @.str3, i32 0, i32 0))
  br label %125

; <label>:125                                     ; preds = %123
  %126 = load double* %d1, align 8
  %127 = fadd double %126, -1.000000e+00
  store double %127, double* %d1, align 8
  br label %100

; <label>:128                                     ; preds = %100
  br label %129

; <label>:129                                     ; preds = %128
  %130 = load double* %c1, align 8
  %131 = fadd double %130, 5.000000e-01
  store double %131, double* %c1, align 8
  br label %96

; <label>:132                                     ; preds = %96
  br label %133

; <label>:133                                     ; preds = %132
  %134 = load double* %b1, align 8
  %135 = fadd double %134, -1.000000e+00
  store double %135, double* %b1, align 8
  br label %92

; <label>:136                                     ; preds = %92
  br label %137

; <label>:137                                     ; preds = %136
  %138 = load double* %a1, align 8
  %139 = fadd double %138, 1.000000e+00
  store double %139, double* %a1, align 8
  br label %88

; <label>:140                                     ; preds = %88
  %141 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([41 x i8]* @.str4, i32 0, i32 0))
  store i32 0, i32* %i, align 4
  br label %142

; <label>:142                                     ; preds = %152, %140
  %143 = load i32* %i, align 4
  %144 = icmp slt i32 %143, 1001
  br i1 %144, label %145, label %155

; <label>:145                                     ; preds = %142
  %146 = load i32* %i, align 4
  %147 = sext i32 %146 to i64
  call void @usqrt(i64 %147, %struct.int_sqrt* %q)
  %148 = load i32* %i, align 4
  %149 = getelementptr inbounds %struct.int_sqrt* %q, i32 0, i32 0
  %150 = load i32* %149, align 4
  %151 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([17 x i8]* @.str5, i32 0, i32 0), i32 %148, i32 %150)
  br label %152

; <label>:152                                     ; preds = %145
  %153 = load i32* %i, align 4
  %154 = add nsw i32 %153, 1
  store i32 %154, i32* %i, align 4
  br label %142

; <label>:155                                     ; preds = %142
  %156 = load i64* %l, align 8
  call void @usqrt(i64 %156, %struct.int_sqrt* %q)
  %157 = load i64* %l, align 8
  %158 = getelementptr inbounds %struct.int_sqrt* %q, i32 0, i32 0
  %159 = load i32* %158, align 4
  %160 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([17 x i8]* @.str6, i32 0, i32 0), i64 %157, i32 %159)
  %161 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([40 x i8]* @.str7, i32 0, i32 0))
  store double 0.000000e+00, double* %X, align 8
  br label %162

; <label>:162                                     ; preds = %173, %155
  %163 = load double* %X, align 8
  %164 = fcmp ole double %163, 3.600000e+02
  br i1 %164, label %165, label %176

; <label>:165                                     ; preds = %162
  %166 = load double* %X, align 8
  %167 = load double* %X, align 8
  %168 = call double @atan(double 1.000000e+00) #4
  %169 = fmul double 4.000000e+00, %168
  %170 = fmul double %167, %169
  %171 = fdiv double %170, 1.800000e+02
  %172 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([31 x i8]* @.str8, i32 0, i32 0), double %166, double %171)
  br label %173

; <label>:173                                     ; preds = %165
  %174 = load double* %X, align 8
  %175 = fadd double %174, 1.000000e+00
  store double %175, double* %X, align 8
  br label %162

; <label>:176                                     ; preds = %162
  %177 = call i32 (i8*, ...)* bitcast (i32 (...)* @puts to i32 (i8*, ...)*)(i8* getelementptr inbounds ([1 x i8]* @.str9, i32 0, i32 0))
  store double 0.000000e+00, double* %X, align 8
  br label %178

; <label>:178                                     ; preds = %193, %176
  %179 = load double* %X, align 8
  %180 = call double @atan(double 1.000000e+00) #4
  %181 = fmul double 4.000000e+00, %180
  %182 = fmul double 2.000000e+00, %181
  %183 = fadd double %182, 1.000000e-06
  %184 = fcmp ole double %179, %183
  br i1 %184, label %185, label %199

; <label>:185                                     ; preds = %178
  %186 = load double* %X, align 8
  %187 = load double* %X, align 8
  %188 = fmul double %187, 1.800000e+02
  %189 = call double @atan(double 1.000000e+00) #4
  %190 = fmul double 4.000000e+00, %189
  %191 = fdiv double %188, %190
  %192 = call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([31 x i8]* @.str10, i32 0, i32 0), double %186, double %191)
  br label %193

; <label>:193                                     ; preds = %185
  %194 = call double @atan(double 1.000000e+00) #4
  %195 = fmul double 4.000000e+00, %194
  %196 = fdiv double %195, 1.800000e+02
  %197 = load double* %X, align 8
  %198 = fadd double %197, %196
  store double %198, double* %X, align 8
  br label %178

; <label>:199                                     ; preds = %178
  ret i32 0
}

declare i32 @printf(i8*, ...) #1

; Function Attrs: nounwind
declare double @atan(double) #2

declare i32 @puts(...) #1

; Function Attrs: nounwind uwtable
define double @rad2deg(double %rad) #0 {
  %1 = alloca double, align 8
  store double %rad, double* %1, align 8
  %2 = load double* %1, align 8
  %3 = load double* %1, align 8
  %dmr.equal = fcmp ueq double %2, %3
  br i1 %dmr.equal, label %.split, label %dmr.fail

dmr.fail:                                         ; preds = %0
  call void @llvm.trap()
  unreachable

.split:                                           ; preds = %0
  %4 = fmul double 1.800000e+02, %2
  %5 = call double @atan(double 1.000000e+00) #4
  %6 = fmul double 4.000000e+00, %5
  %7 = fdiv double %4, %6
  ret double %7
}

; Function Attrs: nounwind uwtable
define double @deg2rad(double %deg) #0 {
  %1 = alloca double, align 8
  store double %deg, double* %1, align 8
  %2 = call double @atan(double 1.000000e+00) #4
  %3 = fmul double 4.000000e+00, %2
  %4 = fmul double 4.000000e+00, %2
  %dmr.equal = fcmp ueq double %3, %4
  br i1 %dmr.equal, label %.split, label %dmr.fail

dmr.fail:                                         ; preds = %0
  call void @llvm.trap()
  unreachable

.split:                                           ; preds = %0
  %5 = load double* %1, align 8
  %6 = fmul double %3, %5
  %7 = fdiv double %6, 1.800000e+02
  ret double %7
}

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
  %8 = load double* %2, align 8
  %dmr.equal = fcmp ueq double %7, %8
  br i1 %dmr.equal, label %.split, label %dmr.fail

dmr.fail:                                         ; preds = %0
  call void @llvm.trap()
  unreachable

.split:                                           ; preds = %0
  %9 = load double* %1, align 8
  %10 = fdiv double %7, %9
  %11 = fpext double %10 to x86_fp80
  store x86_fp80 %11, x86_fp80* %a1, align 16
  %12 = load double* %3, align 8
  %13 = load double* %1, align 8
  %14 = fdiv double %12, %13
  %15 = fpext double %14 to x86_fp80
  store x86_fp80 %15, x86_fp80* %a2, align 16
  %16 = load double* %4, align 8
  %17 = load double* %1, align 8
  %18 = fdiv double %16, %17
  %19 = fpext double %18 to x86_fp80
  store x86_fp80 %19, x86_fp80* %a3, align 16
  %20 = load x86_fp80* %a1, align 16
  %21 = load x86_fp80* %a1, align 16
  %22 = fmul x86_fp80 %20, %21
  %23 = load x86_fp80* %a2, align 16
  %24 = fmul x86_fp80 0xK4000C000000000000000, %23
  %25 = fsub x86_fp80 %22, %24
  %26 = fdiv x86_fp80 %25, 0xK40029000000000000000
  store x86_fp80 %26, x86_fp80* %Q, align 16
  %27 = load x86_fp80* %a1, align 16
  %28 = fmul x86_fp80 0xK40008000000000000000, %27
  %29 = load x86_fp80* %a1, align 16
  %30 = fmul x86_fp80 %28, %29
  %31 = load x86_fp80* %a1, align 16
  %32 = fmul x86_fp80 %30, %31
  %33 = load x86_fp80* %a1, align 16
  %34 = fmul x86_fp80 0xK40029000000000000000, %33
  %35 = load x86_fp80* %a2, align 16
  %36 = fmul x86_fp80 %34, %35
  %37 = fsub x86_fp80 %32, %36
  %38 = load x86_fp80* %a3, align 16
  %39 = fmul x86_fp80 0xK4003D800000000000000, %38
  %40 = fadd x86_fp80 %37, %39
  %41 = fdiv x86_fp80 %40, 0xK4004D800000000000000
  store x86_fp80 %41, x86_fp80* %R, align 16
  %42 = load x86_fp80* %R, align 16
  %43 = load x86_fp80* %R, align 16
  %44 = fmul x86_fp80 %42, %43
  %45 = load x86_fp80* %Q, align 16
  %46 = load x86_fp80* %Q, align 16
  %47 = fmul x86_fp80 %45, %46
  %48 = load x86_fp80* %Q, align 16
  %49 = fmul x86_fp80 %47, %48
  %50 = fsub x86_fp80 %44, %49
  %51 = fptrunc x86_fp80 %50 to double
  store double %51, double* %R2_Q3, align 8
  %52 = load double* %R2_Q3, align 8
  %53 = fcmp ole double %52, 0.000000e+00
  br i1 %53, label %54, label %121

; <label>:54                                      ; preds = %.split
  %55 = load i32** %5, align 8
  store i32 3, i32* %55, align 4
  %56 = load x86_fp80* %R, align 16
  %57 = load x86_fp80* %Q, align 16
  %58 = load x86_fp80* %Q, align 16
  %59 = fmul x86_fp80 %57, %58
  %60 = load x86_fp80* %Q, align 16
  %61 = fmul x86_fp80 %59, %60
  %62 = fptrunc x86_fp80 %61 to double
  %63 = call double @sqrt(double %62) #4
  %64 = fpext double %63 to x86_fp80
  %65 = fdiv x86_fp80 %56, %64
  %66 = fptrunc x86_fp80 %65 to double
  %67 = call double @acos(double %66) #4
  store double %67, double* %theta, align 8
  %68 = load x86_fp80* %Q, align 16
  %69 = fptrunc x86_fp80 %68 to double
  %70 = call double @sqrt(double %69) #4
  %71 = fmul double -2.000000e+00, %70
  %72 = load double* %theta, align 8
  %73 = fdiv double %72, 3.000000e+00
  %74 = call double @cos(double %73) #4
  %75 = fmul double %71, %74
  %76 = fpext double %75 to x86_fp80
  %77 = load x86_fp80* %a1, align 16
  %78 = fdiv x86_fp80 %77, 0xK4000C000000000000000
  %79 = fsub x86_fp80 %76, %78
  %80 = fptrunc x86_fp80 %79 to double
  %81 = load double** %6, align 8
  %82 = getelementptr inbounds double* %81, i64 0
  store double %80, double* %82, align 8
  %83 = load x86_fp80* %Q, align 16
  %84 = fptrunc x86_fp80 %83 to double
  %85 = call double @sqrt(double %84) #4
  %86 = fmul double -2.000000e+00, %85
  %87 = load double* %theta, align 8
  %88 = call double @atan(double 1.000000e+00) #4
  %89 = fmul double 4.000000e+00, %88
  %90 = fmul double 2.000000e+00, %89
  %91 = fadd double %87, %90
  %92 = fdiv double %91, 3.000000e+00
  %93 = call double @cos(double %92) #4
  %94 = fmul double %86, %93
  %95 = fpext double %94 to x86_fp80
  %96 = load x86_fp80* %a1, align 16
  %97 = fdiv x86_fp80 %96, 0xK4000C000000000000000
  %98 = fsub x86_fp80 %95, %97
  %99 = fptrunc x86_fp80 %98 to double
  %100 = load double** %6, align 8
  %101 = getelementptr inbounds double* %100, i64 1
  store double %99, double* %101, align 8
  %102 = load x86_fp80* %Q, align 16
  %103 = fptrunc x86_fp80 %102 to double
  %104 = call double @sqrt(double %103) #4
  %105 = fmul double -2.000000e+00, %104
  %106 = load double* %theta, align 8
  %107 = call double @atan(double 1.000000e+00) #4
  %108 = fmul double 4.000000e+00, %107
  %109 = fmul double 4.000000e+00, %108
  %110 = fadd double %106, %109
  %111 = fdiv double %110, 3.000000e+00
  %112 = call double @cos(double %111) #4
  %113 = fmul double %105, %112
  %114 = fpext double %113 to x86_fp80
  %115 = load x86_fp80* %a1, align 16
  %116 = fdiv x86_fp80 %115, 0xK4000C000000000000000
  %117 = fsub x86_fp80 %114, %116
  %118 = fptrunc x86_fp80 %117 to double
  %119 = load double** %6, align 8
  %120 = getelementptr inbounds double* %119, i64 2
  store double %118, double* %120, align 8
  br label %160

; <label>:121                                     ; preds = %.split
  %122 = load i32** %5, align 8
  store i32 1, i32* %122, align 4
  %123 = load double* %R2_Q3, align 8
  %124 = call double @sqrt(double %123) #4
  %125 = load x86_fp80* %R, align 16
  %126 = fptrunc x86_fp80 %125 to double
  %127 = call double @fabs(double %126) #6
  %128 = fadd double %124, %127
  %129 = call double @pow(double %128, double 0x3FD5555555555555) #4
  %130 = load double** %6, align 8
  %131 = getelementptr inbounds double* %130, i64 0
  store double %129, double* %131, align 8
  %132 = load x86_fp80* %Q, align 16
  %133 = load double** %6, align 8
  %134 = getelementptr inbounds double* %133, i64 0
  %135 = load double* %134, align 8
  %136 = fpext double %135 to x86_fp80
  %137 = fdiv x86_fp80 %132, %136
  %138 = load double** %6, align 8
  %139 = getelementptr inbounds double* %138, i64 0
  %140 = load double* %139, align 8
  %141 = fpext double %140 to x86_fp80
  %142 = fadd x86_fp80 %141, %137
  %143 = fptrunc x86_fp80 %142 to double
  store double %143, double* %139, align 8
  %144 = load x86_fp80* %R, align 16
  %145 = fcmp olt x86_fp80 %144, 0xK00000000000000000000
  %146 = select i1 %145, i32 1, i32 -1
  %147 = sitofp i32 %146 to double
  %148 = load double** %6, align 8
  %149 = getelementptr inbounds double* %148, i64 0
  %150 = load double* %149, align 8
  %151 = fmul double %150, %147
  store double %151, double* %149, align 8
  %152 = load x86_fp80* %a1, align 16
  %153 = fdiv x86_fp80 %152, 0xK4000C000000000000000
  %154 = load double** %6, align 8
  %155 = getelementptr inbounds double* %154, i64 0
  %156 = load double* %155, align 8
  %157 = fpext double %156 to x86_fp80
  %158 = fsub x86_fp80 %157, %153
  %159 = fptrunc x86_fp80 %158 to double
  store double %159, double* %155, align 8
  br label %160

; <label>:160                                     ; preds = %121, %54
  ret void
}

; Function Attrs: nounwind
declare double @acos(double) #2

; Function Attrs: nounwind
declare double @sqrt(double) #2

; Function Attrs: nounwind
declare double @cos(double) #2

; Function Attrs: nounwind
declare double @pow(double, double) #2

; Function Attrs: nounwind readnone
declare double @fabs(double) #3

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

; <label>:3                                       ; preds = %31, %0
  %4 = load i32* %i, align 4
  %5 = load i32* %i, align 4
  %dmr.equal = icmp eq i32 %4, %5
  br i1 %dmr.equal, label %.split, label %dmr.fail

dmr.fail:                                         ; preds = %3
  call void @llvm.trap()
  unreachable

.split:                                           ; preds = %3
  %6 = icmp slt i32 %4, 32
  br i1 %6, label %7, label %34

; <label>:7                                       ; preds = %.split
  %8 = load i64* %r, align 8
  %9 = shl i64 %8, 2
  %10 = load i64* %1, align 8
  %11 = and i64 %10, 3221225472
  %12 = lshr i64 %11, 30
  %13 = add i64 %9, %12
  store i64 %13, i64* %r, align 8
  %14 = load i64* %1, align 8
  %15 = shl i64 %14, 2
  store i64 %15, i64* %1, align 8
  %16 = load i64* %a, align 8
  %17 = shl i64 %16, 1
  store i64 %17, i64* %a, align 8
  %18 = load i64* %a, align 8
  %19 = shl i64 %18, 1
  %20 = add i64 %19, 1
  store i64 %20, i64* %e, align 8
  %21 = load i64* %r, align 8
  %22 = load i64* %e, align 8
  %23 = icmp uge i64 %21, %22
  br i1 %23, label %24, label %30

; <label>:24                                      ; preds = %7
  %25 = load i64* %e, align 8
  %26 = load i64* %r, align 8
  %27 = sub i64 %26, %25
  store i64 %27, i64* %r, align 8
  %28 = load i64* %a, align 8
  %29 = add i64 %28, 1
  store i64 %29, i64* %a, align 8
  br label %30

; <label>:30                                      ; preds = %24, %7
  br label %31

; <label>:31                                      ; preds = %30
  %32 = load i32* %i, align 4
  %33 = add nsw i32 %32, 1
  store i32 %33, i32* %i, align 4
  br label %3

; <label>:34                                      ; preds = %.split
  %35 = load %struct.int_sqrt** %2, align 8
  %36 = bitcast %struct.int_sqrt* %35 to i8*
  %37 = bitcast i64* %a to i8*
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* %36, i8* %37, i64 8, i32 4, i1 false)
  ret void
}

; Function Attrs: nounwind
declare void @llvm.memcpy.p0i8.p0i8.i64(i8* nocapture, i8* nocapture readonly, i64, i32, i1) #4

; Function Attrs: noreturn nounwind
declare void @llvm.trap() #5

attributes #0 = { nounwind uwtable "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nounwind readnone "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind }
attributes #5 = { noreturn nounwind }
attributes #6 = { nounwind readnone }

!llvm.ident = !{!0, !0, !0, !0}

!0 = metadata !{metadata !"clang version 3.4.2 "}
