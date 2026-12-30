; ModuleID = 'linux-6.12/lib/math/gcd.c'
source_filename = "linux-6.12/lib/math/gcd.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

module asm(target_features: "+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87", target_cpu: "x86-64")
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_gcd: ; .asciz \22GPL\22 ; .asciz \22\22 ; .balign 8 ; .quad gcd ; .previous"

@__UNIQUE_ID___addressable_gcd2 = internal global ptr @gcd, section ".discard.addressable", align 8
@llvm.compiler.used = appending global [1 x ptr] [ptr @__UNIQUE_ID___addressable_gcd2], section "llvm.metadata"

; Function Attrs: noinline nounwind optnone willreturn memory(none)
define dso_local i64 @gcd(i64 noundef %0, i64 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  %6 = alloca i64, align 8
  %7 = alloca i64, align 8
  %8 = alloca i64, align 8
  %9 = alloca i64, align 8
  %10 = alloca i64, align 8
  store i64 %0, ptr %7, align 8
  store i64 %1, ptr %8, align 8
  %11 = load i64, ptr %7, align 8
  %12 = load i64, ptr %8, align 8
  %13 = or i64 %11, %12
  store i64 %13, ptr %9, align 8
  %14 = load i64, ptr %7, align 8
  %15 = icmp ne i64 %14, 0
  br i1 %15, label %16, label %19

16:                                               ; preds = %2
  %17 = load i64, ptr %8, align 8
  %18 = icmp ne i64 %17, 0
  br i1 %18, label %21, label %19

19:                                               ; preds = %16, %2
  %20 = load i64, ptr %9, align 8
  store i64 %20, ptr %6, align 8
  br label %105

21:                                               ; preds = %16
  %22 = load i64, ptr %8, align 8
  %23 = call i1 @llvm.is.constant.i64(i64 %22)
  br i1 %23, label %24, label %29

24:                                               ; preds = %21
  %25 = load i64, ptr %8, align 8
  %26 = call i64 @llvm.cttz.i64(i64 %25, i1 true)
  %27 = trunc i64 %26 to i32
  %28 = sext i32 %27 to i64
  br label %34

29:                                               ; preds = %21
  %30 = load i64, ptr %8, align 8
  store i64 %30, ptr %3, align 8
  %31 = load i64, ptr %3, align 8
  %32 = call i64 asm "rep; bsf $1,$0", "=r,r,~{dirflag},~{fpsr},~{flags}"(i64 %31) #3, !srcloc !4
  store i64 %32, ptr %3, align 8
  %33 = load i64, ptr %3, align 8
  br label %34

34:                                               ; preds = %29, %24
  %35 = phi i64 [ %28, %24 ], [ %33, %29 ]
  %36 = load i64, ptr %8, align 8
  %37 = lshr i64 %36, %35
  store i64 %37, ptr %8, align 8
  %38 = load i64, ptr %8, align 8
  %39 = icmp eq i64 %38, 1
  br i1 %39, label %40, label %45

40:                                               ; preds = %34
  %41 = load i64, ptr %9, align 8
  %42 = load i64, ptr %9, align 8
  %43 = sub i64 0, %42
  %44 = and i64 %41, %43
  store i64 %44, ptr %6, align 8
  br label %105

45:                                               ; preds = %34
  br label %46

46:                                               ; preds = %101, %45
  %47 = load i64, ptr %7, align 8
  %48 = call i1 @llvm.is.constant.i64(i64 %47)
  br i1 %48, label %49, label %54

49:                                               ; preds = %46
  %50 = load i64, ptr %7, align 8
  %51 = call i64 @llvm.cttz.i64(i64 %50, i1 true)
  %52 = trunc i64 %51 to i32
  %53 = sext i32 %52 to i64
  br label %59

54:                                               ; preds = %46
  %55 = load i64, ptr %7, align 8
  store i64 %55, ptr %4, align 8
  %56 = load i64, ptr %4, align 8
  %57 = call i64 asm "rep; bsf $1,$0", "=r,r,~{dirflag},~{fpsr},~{flags}"(i64 %56) #3, !srcloc !4
  store i64 %57, ptr %4, align 8
  %58 = load i64, ptr %4, align 8
  br label %59

59:                                               ; preds = %54, %49
  %60 = phi i64 [ %53, %49 ], [ %58, %54 ]
  %61 = load i64, ptr %7, align 8
  %62 = lshr i64 %61, %60
  store i64 %62, ptr %7, align 8
  %63 = load i64, ptr %7, align 8
  %64 = icmp eq i64 %63, 1
  br i1 %64, label %65, label %70

65:                                               ; preds = %59
  %66 = load i64, ptr %9, align 8
  %67 = load i64, ptr %9, align 8
  %68 = sub i64 0, %67
  %69 = and i64 %66, %68
  store i64 %69, ptr %6, align 8
  br label %105

70:                                               ; preds = %59
  %71 = load i64, ptr %7, align 8
  %72 = load i64, ptr %8, align 8
  %73 = icmp eq i64 %71, %72
  br i1 %73, label %74, label %91

74:                                               ; preds = %70
  %75 = load i64, ptr %7, align 8
  %76 = load i64, ptr %9, align 8
  %77 = call i1 @llvm.is.constant.i64(i64 %76)
  br i1 %77, label %78, label %83

78:                                               ; preds = %74
  %79 = load i64, ptr %9, align 8
  %80 = call i64 @llvm.cttz.i64(i64 %79, i1 true)
  %81 = trunc i64 %80 to i32
  %82 = sext i32 %81 to i64
  br label %88

83:                                               ; preds = %74
  %84 = load i64, ptr %9, align 8
  store i64 %84, ptr %5, align 8
  %85 = load i64, ptr %5, align 8
  %86 = call i64 asm "rep; bsf $1,$0", "=r,r,~{dirflag},~{fpsr},~{flags}"(i64 %85) #3, !srcloc !4
  store i64 %86, ptr %5, align 8
  %87 = load i64, ptr %5, align 8
  br label %88

88:                                               ; preds = %83, %78
  %89 = phi i64 [ %82, %78 ], [ %87, %83 ]
  %90 = shl i64 %75, %89
  store i64 %90, ptr %6, align 8
  br label %105

91:                                               ; preds = %70
  %92 = load i64, ptr %7, align 8
  %93 = load i64, ptr %8, align 8
  %94 = icmp ult i64 %92, %93
  br i1 %94, label %95, label %101

95:                                               ; preds = %91
  br label %96

96:                                               ; preds = %95
  %97 = load i64, ptr %7, align 8
  store i64 %97, ptr %10, align 8
  %98 = load i64, ptr %8, align 8
  store i64 %98, ptr %7, align 8
  %99 = load i64, ptr %10, align 8
  store i64 %99, ptr %8, align 8
  br label %100

100:                                              ; preds = %96
  br label %101

101:                                              ; preds = %100, %91
  %102 = load i64, ptr %8, align 8
  %103 = load i64, ptr %7, align 8
  %104 = sub i64 %103, %102
  store i64 %104, ptr %7, align 8
  br label %46

105:                                              ; preds = %88, %65, %40, %19
  %106 = load i64, ptr %6, align 8
  ret i64 %106
}

; Function Attrs: convergent nocallback nofree nosync nounwind willreturn memory(none)
declare i1 @llvm.is.constant.i64(i64) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.cttz.i64(i64, i1 immarg) #2

attributes #0 = { noinline nounwind optnone willreturn memory(none) "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { convergent nocallback nofree nosync nounwind willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nounwind memory(none) }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 8, !"PIC Level", i32 2}
!1 = !{i32 7, !"PIE Level", i32 2}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{!"clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)"}
!4 = !{i64 243125}
