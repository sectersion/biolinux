; ModuleID = 'C:/Users/Oliver/.capy/work/busybox-1.37.0/libbb/endofname.c'
source_filename = "C:/Users/Oliver/.capy/work/busybox-1.37.0/libbb/endofname.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

; Function Attrs: noinline nounwind optnone
define hidden ptr @endofname(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = load i8, ptr %4, align 1
  %6 = sext i8 %5 to i32
  %7 = icmp eq i32 %6, 95
  br i1 %7, label %19, label %8

8:                                                ; preds = %1
  %9 = load ptr, ptr %3, align 8
  %10 = load i8, ptr %9, align 1
  %11 = zext i8 %10 to i32
  %12 = or i32 %11, 32
  %13 = sub nsw i32 %12, 97
  %14 = trunc i32 %13 to i8
  %15 = zext i8 %14 to i32
  %16 = icmp sle i32 %15, 25
  br i1 %16, label %19, label %17

17:                                               ; preds = %8
  %18 = load ptr, ptr %3, align 8
  store ptr %18, ptr %2, align 8
  br label %39

19:                                               ; preds = %8, %1
  br label %20

20:                                               ; preds = %36, %19
  %21 = load ptr, ptr %3, align 8
  %22 = getelementptr inbounds nuw i8, ptr %21, i32 1
  store ptr %22, ptr %3, align 8
  %23 = load i8, ptr %22, align 1
  %24 = icmp ne i8 %23, 0
  br i1 %24, label %25, label %37

25:                                               ; preds = %20
  %26 = load ptr, ptr %3, align 8
  %27 = load i8, ptr %26, align 1
  %28 = sext i8 %27 to i32
  %29 = icmp eq i32 %28, 95
  br i1 %29, label %36, label %30

30:                                               ; preds = %25
  %31 = load ptr, ptr %3, align 8
  %32 = load i8, ptr %31, align 1
  %33 = call i32 @bb_ascii_isalnum(i8 noundef zeroext %32) #1
  %34 = icmp ne i32 %33, 0
  br i1 %34, label %36, label %35

35:                                               ; preds = %30
  br label %37

36:                                               ; preds = %30, %25
  br label %20, !llvm.loop !4

37:                                               ; preds = %35, %20
  %38 = load ptr, ptr %3, align 8
  store ptr %38, ptr %2, align 8
  br label %39

39:                                               ; preds = %37, %17
  %40 = load ptr, ptr %2, align 8
  ret ptr %40
}

; Function Attrs: noinline nounwind optnone
define internal i32 @bb_ascii_isalnum(i8 noundef zeroext %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i8, align 1
  %4 = alloca i8, align 1
  store i8 %0, ptr %3, align 1
  %5 = load i8, ptr %3, align 1
  %6 = zext i8 %5 to i32
  %7 = sub nsw i32 %6, 48
  %8 = trunc i32 %7 to i8
  store i8 %8, ptr %4, align 1
  %9 = load i8, ptr %4, align 1
  %10 = zext i8 %9 to i32
  %11 = icmp sle i32 %10, 9
  br i1 %11, label %12, label %17

12:                                               ; preds = %1
  %13 = load i8, ptr %4, align 1
  %14 = zext i8 %13 to i32
  %15 = icmp sle i32 %14, 9
  %16 = zext i1 %15 to i32
  store i32 %16, ptr %2, align 4
  br label %27

17:                                               ; preds = %1
  %18 = load i8, ptr %3, align 1
  %19 = zext i8 %18 to i32
  %20 = or i32 %19, 32
  %21 = sub nsw i32 %20, 97
  %22 = trunc i32 %21 to i8
  store i8 %22, ptr %4, align 1
  %23 = load i8, ptr %4, align 1
  %24 = zext i8 %23 to i32
  %25 = icmp sle i32 %24, 25
  %26 = zext i1 %25 to i32
  store i32 %26, ptr %2, align 4
  br label %27

27:                                               ; preds = %17, %12
  %28 = load i32, ptr %2, align 4
  ret i32 %28
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nobuiltin "no-builtins" }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 8, !"PIC Level", i32 2}
!1 = !{i32 7, !"PIE Level", i32 2}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{!"clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)"}
!4 = distinct !{!4, !5}
!5 = !{!"llvm.loop.mustprogress"}
