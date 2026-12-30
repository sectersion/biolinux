; ModuleID = 'linux-6.12/lib/math/int_sqrt.c'
source_filename = "linux-6.12/lib/math/int_sqrt.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

module asm(target_features: "+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87", target_cpu: "x86-64")
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_int_sqrt: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad int_sqrt ; .previous"

@__UNIQUE_ID___addressable_int_sqrt2 = internal global ptr @int_sqrt, section ".discard.addressable", align 8
@llvm.compiler.used = appending global [1 x ptr] [ptr @__UNIQUE_ID___addressable_int_sqrt2], section "llvm.metadata"

; Function Attrs: noinline nounwind optnone
define dso_local i64 @int_sqrt(i64 noundef %0) #0 {
  %2 = alloca i64, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  %6 = alloca i64, align 8
  %7 = alloca i64, align 8
  %8 = alloca i64, align 8
  store i64 %0, ptr %5, align 8
  store i64 0, ptr %8, align 8
  %9 = load i64, ptr %5, align 8
  %10 = icmp ule i64 %9, 1
  br i1 %10, label %11, label %13

11:                                               ; preds = %1
  %12 = load i64, ptr %5, align 8
  store i64 %12, ptr %4, align 8
  br label %55

13:                                               ; preds = %1
  %14 = load i64, ptr %5, align 8
  store i64 %14, ptr %3, align 8
  %15 = load i64, ptr %3, align 8
  %16 = call i1 @llvm.is.constant.i64(i64 %15)
  br i1 %16, label %17, label %23

17:                                               ; preds = %13
  %18 = load i64, ptr %3, align 8
  %19 = call i64 @llvm.ctlz.i64(i64 %18, i1 true)
  %20 = trunc i64 %19 to i32
  %21 = sub nsw i32 63, %20
  %22 = sext i32 %21 to i64
  store i64 %22, ptr %2, align 8
  br label %27

23:                                               ; preds = %13
  %24 = load i64, ptr %3, align 8
  %25 = call i64 asm "bsr $1,$0", "=r,r,~{dirflag},~{fpsr},~{flags}"(i64 %24) #3, !srcloc !4
  store i64 %25, ptr %3, align 8
  %26 = load i64, ptr %3, align 8
  store i64 %26, ptr %2, align 8
  br label %27

27:                                               ; preds = %17, %23
  %28 = load i64, ptr %2, align 8
  %29 = and i64 %28, -2
  %30 = shl i64 1, %29
  store i64 %30, ptr %7, align 8
  br label %31

31:                                               ; preds = %50, %27
  %32 = load i64, ptr %7, align 8
  %33 = icmp ne i64 %32, 0
  br i1 %33, label %34, label %53

34:                                               ; preds = %31
  %35 = load i64, ptr %8, align 8
  %36 = load i64, ptr %7, align 8
  %37 = add i64 %35, %36
  store i64 %37, ptr %6, align 8
  %38 = load i64, ptr %8, align 8
  %39 = lshr i64 %38, 1
  store i64 %39, ptr %8, align 8
  %40 = load i64, ptr %5, align 8
  %41 = load i64, ptr %6, align 8
  %42 = icmp uge i64 %40, %41
  br i1 %42, label %43, label %50

43:                                               ; preds = %34
  %44 = load i64, ptr %6, align 8
  %45 = load i64, ptr %5, align 8
  %46 = sub i64 %45, %44
  store i64 %46, ptr %5, align 8
  %47 = load i64, ptr %7, align 8
  %48 = load i64, ptr %8, align 8
  %49 = add i64 %48, %47
  store i64 %49, ptr %8, align 8
  br label %50

50:                                               ; preds = %43, %34
  %51 = load i64, ptr %7, align 8
  %52 = lshr i64 %51, 2
  store i64 %52, ptr %7, align 8
  br label %31, !llvm.loop !5

53:                                               ; preds = %31
  %54 = load i64, ptr %8, align 8
  store i64 %54, ptr %4, align 8
  br label %55

55:                                               ; preds = %53, %11
  %56 = load i64, ptr %4, align 8
  ret i64 %56
}

; Function Attrs: convergent nocallback nofree nosync nounwind willreturn memory(none)
declare i1 @llvm.is.constant.i64(i64) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctlz.i64(i64, i1 immarg) #2

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { convergent nocallback nofree nosync nounwind willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nounwind memory(none) }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 8, !"PIC Level", i32 2}
!1 = !{i32 7, !"PIE Level", i32 2}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{!"clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)"}
!4 = !{i64 218106}
!5 = distinct !{!5, !6}
!6 = !{!"llvm.loop.mustprogress"}
