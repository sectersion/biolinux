; ModuleID = 'linux-6.12/lib/math/lcm.c'
source_filename = "linux-6.12/lib/math/lcm.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

module asm(target_features: "+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87", target_cpu: "x86-64")
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_lcm: ; .asciz \22GPL\22 ; .asciz \22\22 ; .balign 8 ; .quad lcm ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_lcm_not_zero: ; .asciz \22GPL\22 ; .asciz \22\22 ; .balign 8 ; .quad lcm_not_zero ; .previous"

@__UNIQUE_ID___addressable_lcm0 = internal global ptr @lcm, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_lcm_not_zero1 = internal global ptr @lcm_not_zero, section ".discard.addressable", align 8
@llvm.compiler.used = appending global [2 x ptr] [ptr @__UNIQUE_ID___addressable_lcm0, ptr @__UNIQUE_ID___addressable_lcm_not_zero1], section "llvm.metadata"

; Function Attrs: noinline nounwind optnone willreturn memory(none)
define dso_local i64 @lcm(i64 noundef %0, i64 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  store i64 %0, ptr %4, align 8
  store i64 %1, ptr %5, align 8
  %6 = load i64, ptr %4, align 8
  %7 = icmp ne i64 %6, 0
  br i1 %7, label %8, label %19

8:                                                ; preds = %2
  %9 = load i64, ptr %5, align 8
  %10 = icmp ne i64 %9, 0
  br i1 %10, label %11, label %19

11:                                               ; preds = %8
  %12 = load i64, ptr %4, align 8
  %13 = load i64, ptr %4, align 8
  %14 = load i64, ptr %5, align 8
  %15 = call i64 @gcd(i64 noundef %13, i64 noundef %14) #2
  %16 = udiv i64 %12, %15
  %17 = load i64, ptr %5, align 8
  %18 = mul i64 %16, %17
  store i64 %18, ptr %3, align 8
  br label %20

19:                                               ; preds = %8, %2
  store i64 0, ptr %3, align 8
  br label %20

20:                                               ; preds = %19, %11
  %21 = load i64, ptr %3, align 8
  ret i64 %21
}

; Function Attrs: nounwind willreturn memory(none)
declare i64 @gcd(i64 noundef, i64 noundef) #1

; Function Attrs: noinline nounwind optnone willreturn memory(none)
define dso_local i64 @lcm_not_zero(i64 noundef %0, i64 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  %6 = alloca i64, align 8
  store i64 %0, ptr %4, align 8
  store i64 %1, ptr %5, align 8
  %7 = load i64, ptr %4, align 8
  %8 = load i64, ptr %5, align 8
  %9 = call i64 @lcm(i64 noundef %7, i64 noundef %8) #2
  store i64 %9, ptr %6, align 8
  %10 = load i64, ptr %6, align 8
  %11 = icmp ne i64 %10, 0
  br i1 %11, label %12, label %14

12:                                               ; preds = %2
  %13 = load i64, ptr %6, align 8
  store i64 %13, ptr %3, align 8
  br label %22

14:                                               ; preds = %2
  %15 = load i64, ptr %5, align 8
  %16 = icmp ne i64 %15, 0
  br i1 %16, label %17, label %18

17:                                               ; preds = %14
  br label %20

18:                                               ; preds = %14
  %19 = load i64, ptr %4, align 8
  br label %20

20:                                               ; preds = %18, %17
  %21 = phi i64 [ %15, %17 ], [ %19, %18 ]
  store i64 %21, ptr %3, align 8
  br label %22

22:                                               ; preds = %20, %12
  %23 = load i64, ptr %3, align 8
  ret i64 %23
}

attributes #0 = { noinline nounwind optnone willreturn memory(none) "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nounwind willreturn memory(none) "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nobuiltin nounwind willreturn memory(none) "no-builtins" }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 8, !"PIC Level", i32 2}
!1 = !{i32 7, !"PIE Level", i32 2}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{!"clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)"}
