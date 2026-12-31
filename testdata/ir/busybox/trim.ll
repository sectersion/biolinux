; ModuleID = 'C:/Users/Oliver/.capy/work/busybox-1.37.0/libbb/trim.c'
source_filename = "C:/Users/Oliver/.capy/work/busybox-1.37.0/libbb/trim.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

; Function Attrs: noinline nounwind optnone
define hidden ptr @trim(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i8, align 1
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %8 = load ptr, ptr %2, align 8
  %9 = call i64 @strlen(ptr noundef %8) #2
  store i64 %9, ptr %3, align 8
  %10 = load i64, ptr %3, align 8
  store i64 %10, ptr %4, align 8
  br label %11

11:                                               ; preds = %37, %1
  %12 = load i64, ptr %3, align 8
  %13 = icmp ne i64 %12, 0
  br i1 %13, label %14, label %35

14:                                               ; preds = %11
  %15 = load ptr, ptr %2, align 8
  %16 = load i64, ptr %3, align 8
  %17 = sub i64 %16, 1
  %18 = getelementptr inbounds nuw i8, ptr %15, i64 %17
  %19 = load i8, ptr %18, align 1
  %20 = sext i8 %19 to i32
  %21 = sub nsw i32 %20, 9
  %22 = trunc i32 %21 to i8
  store i8 %22, ptr %5, align 1
  %23 = load i8, ptr %5, align 1
  %24 = zext i8 %23 to i32
  %25 = icmp eq i32 %24, 23
  br i1 %25, label %30, label %26

26:                                               ; preds = %14
  %27 = load i8, ptr %5, align 1
  %28 = zext i8 %27 to i32
  %29 = icmp sle i32 %28, 4
  br label %30

30:                                               ; preds = %26, %14
  %31 = phi i1 [ true, %14 ], [ %29, %26 ]
  %32 = zext i1 %31 to i32
  store i32 %32, ptr %6, align 4
  %33 = load i32, ptr %6, align 4
  %34 = icmp ne i32 %33, 0
  br label %35

35:                                               ; preds = %30, %11
  %36 = phi i1 [ false, %11 ], [ %34, %30 ]
  br i1 %36, label %37, label %40

37:                                               ; preds = %35
  %38 = load i64, ptr %3, align 8
  %39 = add i64 %38, -1
  store i64 %39, ptr %3, align 8
  br label %11, !llvm.loop !4

40:                                               ; preds = %35
  %41 = load i64, ptr %3, align 8
  %42 = icmp ne i64 %41, 0
  br i1 %42, label %43, label %65

43:                                               ; preds = %40
  %44 = load ptr, ptr %2, align 8
  %45 = call ptr @skip_whitespace(ptr noundef %44) #2
  store ptr %45, ptr %7, align 8
  %46 = load ptr, ptr %7, align 8
  %47 = load ptr, ptr %2, align 8
  %48 = ptrtoint ptr %46 to i64
  %49 = ptrtoint ptr %47 to i64
  %50 = sub i64 %48, %49
  %51 = icmp ne i64 %50, 0
  br i1 %51, label %52, label %64

52:                                               ; preds = %43
  %53 = load ptr, ptr %7, align 8
  %54 = load ptr, ptr %2, align 8
  %55 = ptrtoint ptr %53 to i64
  %56 = ptrtoint ptr %54 to i64
  %57 = sub i64 %55, %56
  %58 = load i64, ptr %3, align 8
  %59 = sub i64 %58, %57
  store i64 %59, ptr %3, align 8
  %60 = load ptr, ptr %2, align 8
  %61 = load ptr, ptr %7, align 8
  %62 = load i64, ptr %3, align 8
  %63 = call ptr @memmove(ptr noundef %60, ptr noundef %61, i64 noundef %62) #2
  br label %64

64:                                               ; preds = %52, %43
  br label %65

65:                                               ; preds = %64, %40
  %66 = load i64, ptr %3, align 8
  %67 = load ptr, ptr %2, align 8
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 %66
  store ptr %68, ptr %2, align 8
  %69 = load i64, ptr %4, align 8
  %70 = load i64, ptr %3, align 8
  %71 = icmp ne i64 %69, %70
  br i1 %71, label %72, label %74

72:                                               ; preds = %65
  %73 = load ptr, ptr %2, align 8
  store i8 0, ptr %73, align 1
  br label %74

74:                                               ; preds = %72, %65
  %75 = load ptr, ptr %2, align 8
  ret ptr %75
}

declare i64 @strlen(ptr noundef) #1

declare hidden ptr @skip_whitespace(ptr noundef) #1

declare ptr @memmove(ptr noundef, ptr noundef, i64 noundef) #1

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nobuiltin "no-builtins" }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 8, !"PIC Level", i32 2}
!1 = !{i32 7, !"PIE Level", i32 2}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{!"clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)"}
!4 = distinct !{!4, !5}
!5 = !{!"llvm.loop.mustprogress"}
