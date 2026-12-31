; ModuleID = 'C:/Users/Oliver/biolinux/examples/busybox_driver.c'
source_filename = "C:/Users/Oliver/biolinux/examples/busybox_driver.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [22 x i8] c"one two one three one\00", align 1
@.str.1 = private unnamed_addr constant [17 x i8] c"skip_whitespace=\00", align 1
@.str.2 = private unnamed_addr constant [10 x i8] c"  \09 linux\00", align 1
@.str.3 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.str.4 = private unnamed_addr constant [21 x i8] c"skip_non_whitespace=\00", align 1
@.str.5 = private unnamed_addr constant [20 x i8] c"kernel command line\00", align 1
@.str.6 = private unnamed_addr constant [11 x i8] c"LiNuX-1.37\00", align 1
@.str.7 = private unnamed_addr constant [13 x i8] c"str_tolower=\00", align 1
@.str.8 = private unnamed_addr constant [12 x i8] c"  busybox  \00", align 1
@.str.9 = private unnamed_addr constant [7 x i8] c"trim=[\00", align 1
@.str.10 = private unnamed_addr constant [3 x i8] c"]\0A\00", align 1
@.str.11 = private unnamed_addr constant [11 x i8] c"linux-6.12\00", align 1
@.str.12 = private unnamed_addr constant [7 x i8] c"linux-\00", align 1
@.str.13 = private unnamed_addr constant [18 x i8] c"is_prefixed_with=\00", align 1
@.str.14 = private unnamed_addr constant [7 x i8] c"(null)\00", align 1
@.str.15 = private unnamed_addr constant [18 x i8] c"is_prefixed_miss=\00", align 1
@.str.16 = private unnamed_addr constant [8 x i8] c"busybox\00", align 1
@.str.17 = private unnamed_addr constant [19 x i8] c"busybox-1.37.0.tar\00", align 1
@.str.18 = private unnamed_addr constant [5 x i8] c".tar\00", align 1
@.str.19 = private unnamed_addr constant [18 x i8] c"is_suffixed_with=\00", align 1
@.str.20 = private unnamed_addr constant [4 x i8] c"one\00", align 1
@.str.21 = private unnamed_addr constant [16 x i8] c"strrstr_offset=\00", align 1
@.str.22 = private unnamed_addr constant [19 x i8] c"a very long string\00", align 1
@.str.23 = private unnamed_addr constant [15 x i8] c"safe_strncpy=[\00", align 1
@.str.24 = private unnamed_addr constant [11 x i8] c"overlap-ok\00", align 1
@.str.25 = private unnamed_addr constant [20 x i8] c"overlapping_strcpy=\00", align 1
@.str.26 = private unnamed_addr constant [10 x i8] c"PATH=/bin\00", align 1
@.str.27 = private unnamed_addr constant [11 x i8] c"endofname=\00", align 1
@.str.28 = private unnamed_addr constant [7 x i8] c"secret\00", align 1
@.str.29 = private unnamed_addr constant [14 x i8] c"nuke_str_len=\00", align 1
@.str.30 = private unnamed_addr constant [21 x i8] c"busybox-libbb: done\0A\00", align 1
@.str.31 = private unnamed_addr constant [2 x i8] c"-\00", align 1
@.str.32 = private unnamed_addr constant [2 x i8] c"0\00", align 1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca [32 x i8], align 16
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr @.str, ptr %2, align 8
  call void @putstr(ptr noundef @.str.1) #2
  %4 = call ptr @skip_whitespace(ptr noundef @.str.2) #2
  call void @putstr(ptr noundef %4) #2
  call void @putstr(ptr noundef @.str.3) #2
  call void @putstr(ptr noundef @.str.4) #2
  %5 = call ptr @skip_non_whitespace(ptr noundef @.str.5) #2
  call void @putstr(ptr noundef %5) #2
  call void @putstr(ptr noundef @.str.3) #2
  %6 = getelementptr inbounds [32 x i8], ptr %1, i64 0, i64 0
  call void @overlapping_strcpy(ptr noundef %6, ptr noundef @.str.6) #2
  %7 = getelementptr inbounds [32 x i8], ptr %1, i64 0, i64 0
  %8 = call ptr @str_tolower(ptr noundef %7) #2
  call void @putstr(ptr noundef @.str.7) #2
  %9 = getelementptr inbounds [32 x i8], ptr %1, i64 0, i64 0
  call void @putstr(ptr noundef %9) #2
  call void @putstr(ptr noundef @.str.3) #2
  %10 = getelementptr inbounds [32 x i8], ptr %1, i64 0, i64 0
  call void @overlapping_strcpy(ptr noundef %10, ptr noundef @.str.8) #2
  %11 = getelementptr inbounds [32 x i8], ptr %1, i64 0, i64 0
  %12 = call ptr @trim(ptr noundef %11) #2
  call void @putstr(ptr noundef @.str.9) #2
  %13 = getelementptr inbounds [32 x i8], ptr %1, i64 0, i64 0
  call void @putstr(ptr noundef %13) #2
  call void @putstr(ptr noundef @.str.10) #2
  %14 = call ptr @is_prefixed_with(ptr noundef @.str.11, ptr noundef @.str.12) #2
  store ptr %14, ptr %3, align 8
  call void @putstr(ptr noundef @.str.13) #2
  %15 = load ptr, ptr %3, align 8
  %16 = icmp ne ptr %15, null
  br i1 %16, label %17, label %19

17:                                               ; preds = %0
  %18 = load ptr, ptr %3, align 8
  br label %20

19:                                               ; preds = %0
  br label %20

20:                                               ; preds = %19, %17
  %21 = phi ptr [ %18, %17 ], [ @.str.14, %19 ]
  call void @putstr(ptr noundef %21) #2
  call void @putstr(ptr noundef @.str.3) #2
  %22 = call ptr @is_prefixed_with(ptr noundef @.str.16, ptr noundef @.str.12) #2
  %23 = icmp ne ptr %22, null
  %24 = zext i1 %23 to i64
  %25 = select i1 %23, i32 1, i32 0
  %26 = sext i32 %25 to i64
  call void @line(ptr noundef @.str.15, i64 noundef %26) #2
  %27 = call ptr @is_suffixed_with(ptr noundef @.str.17, ptr noundef @.str.18) #2
  store ptr %27, ptr %3, align 8
  call void @putstr(ptr noundef @.str.19) #2
  %28 = load ptr, ptr %3, align 8
  %29 = icmp ne ptr %28, null
  br i1 %29, label %30, label %32

30:                                               ; preds = %20
  %31 = load ptr, ptr %3, align 8
  br label %33

32:                                               ; preds = %20
  br label %33

33:                                               ; preds = %32, %30
  %34 = phi ptr [ %31, %30 ], [ @.str.14, %32 ]
  call void @putstr(ptr noundef %34) #2
  call void @putstr(ptr noundef @.str.3) #2
  %35 = load ptr, ptr %2, align 8
  %36 = call ptr @strrstr(ptr noundef %35, ptr noundef @.str.20) #2
  store ptr %36, ptr %3, align 8
  %37 = load ptr, ptr %3, align 8
  %38 = icmp ne ptr %37, null
  br i1 %38, label %39, label %45

39:                                               ; preds = %33
  %40 = load ptr, ptr %3, align 8
  %41 = load ptr, ptr %2, align 8
  %42 = ptrtoint ptr %40 to i64
  %43 = ptrtoint ptr %41 to i64
  %44 = sub i64 %42, %43
  br label %46

45:                                               ; preds = %33
  br label %46

46:                                               ; preds = %45, %39
  %47 = phi i64 [ %44, %39 ], [ -1, %45 ]
  call void @line(ptr noundef @.str.21, i64 noundef %47) #2
  %48 = getelementptr inbounds [32 x i8], ptr %1, i64 0, i64 0
  %49 = call ptr @safe_strncpy(ptr noundef %48, ptr noundef @.str.22, i64 noundef 8) #2
  call void @putstr(ptr noundef @.str.23) #2
  %50 = getelementptr inbounds [32 x i8], ptr %1, i64 0, i64 0
  call void @putstr(ptr noundef %50) #2
  call void @putstr(ptr noundef @.str.10) #2
  %51 = getelementptr inbounds [32 x i8], ptr %1, i64 0, i64 0
  call void @overlapping_strcpy(ptr noundef %51, ptr noundef @.str.24) #2
  call void @putstr(ptr noundef @.str.25) #2
  %52 = getelementptr inbounds [32 x i8], ptr %1, i64 0, i64 0
  call void @putstr(ptr noundef %52) #2
  call void @putstr(ptr noundef @.str.3) #2
  %53 = call ptr @endofname(ptr noundef @.str.26) #2
  store ptr %53, ptr %3, align 8
  call void @putstr(ptr noundef @.str.27) #2
  %54 = load ptr, ptr %3, align 8
  call void @putstr(ptr noundef %54) #2
  call void @putstr(ptr noundef @.str.3) #2
  %55 = getelementptr inbounds [32 x i8], ptr %1, i64 0, i64 0
  call void @overlapping_strcpy(ptr noundef %55, ptr noundef @.str.28) #2
  %56 = getelementptr inbounds [32 x i8], ptr %1, i64 0, i64 0
  call void @nuke_str(ptr noundef %56) #2
  %57 = getelementptr inbounds [32 x i8], ptr %1, i64 0, i64 0
  %58 = call i64 @strlen(ptr noundef %57) #2
  call void @line(ptr noundef @.str.29, i64 noundef %58) #2
  call void @putstr(ptr noundef @.str.30) #2
  call void @bio_exit(i64 noundef 0) #2
  ret i32 0
}

; Function Attrs: noinline nounwind optnone
define internal void @putstr(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  store ptr %0, ptr %2, align 8
  store i64 0, ptr %3, align 8
  br label %4

4:                                                ; preds = %10, %1
  %5 = load ptr, ptr %2, align 8
  %6 = load i64, ptr %3, align 8
  %7 = getelementptr inbounds i8, ptr %5, i64 %6
  %8 = load i8, ptr %7, align 1
  %9 = icmp ne i8 %8, 0
  br i1 %9, label %10, label %13

10:                                               ; preds = %4
  %11 = load i64, ptr %3, align 8
  %12 = add nsw i64 %11, 1
  store i64 %12, ptr %3, align 8
  br label %4, !llvm.loop !4

13:                                               ; preds = %4
  %14 = load ptr, ptr %2, align 8
  %15 = load i64, ptr %3, align 8
  %16 = call i64 @bio_write(ptr noundef %14, i64 noundef %15) #2
  ret void
}

declare ptr @skip_whitespace(ptr noundef) #1

declare ptr @skip_non_whitespace(ptr noundef) #1

declare void @overlapping_strcpy(ptr noundef, ptr noundef) #1

declare ptr @str_tolower(ptr noundef) #1

declare ptr @trim(ptr noundef) #1

declare ptr @is_prefixed_with(ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define internal void @line(ptr noundef %0, i64 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  call void @putstr(ptr noundef %5) #2
  %6 = load i64, ptr %4, align 8
  call void @putnum(i64 noundef %6) #2
  call void @putstr(ptr noundef @.str.3) #2
  ret void
}

declare ptr @is_suffixed_with(ptr noundef, ptr noundef) #1

declare ptr @strrstr(ptr noundef, ptr noundef) #1

declare ptr @safe_strncpy(ptr noundef, ptr noundef, i64 noundef) #1

declare ptr @endofname(ptr noundef) #1

declare void @nuke_str(ptr noundef) #1

declare i64 @strlen(ptr noundef) #1

declare void @bio_exit(i64 noundef) #1

declare i64 @bio_write(ptr noundef, i64 noundef) #1

; Function Attrs: noinline nounwind optnone
define internal void @putnum(i64 noundef %0) #0 {
  %2 = alloca i64, align 8
  %3 = alloca [24 x i8], align 16
  %4 = alloca i32, align 4
  %5 = alloca i64, align 8
  store i64 %0, ptr %2, align 8
  store i32 0, ptr %4, align 4
  %6 = load i64, ptr %2, align 8
  %7 = icmp slt i64 %6, 0
  br i1 %7, label %8, label %12

8:                                                ; preds = %1
  %9 = call i64 @bio_write(ptr noundef @.str.31, i64 noundef 1) #2
  %10 = load i64, ptr %2, align 8
  %11 = sub nsw i64 0, %10
  store i64 %11, ptr %5, align 8
  br label %14

12:                                               ; preds = %1
  %13 = load i64, ptr %2, align 8
  store i64 %13, ptr %5, align 8
  br label %14

14:                                               ; preds = %12, %8
  %15 = load i64, ptr %5, align 8
  %16 = icmp eq i64 %15, 0
  br i1 %16, label %17, label %19

17:                                               ; preds = %14
  %18 = call i64 @bio_write(ptr noundef @.str.32, i64 noundef 1) #2
  br label %45

19:                                               ; preds = %14
  br label %20

20:                                               ; preds = %23, %19
  %21 = load i64, ptr %5, align 8
  %22 = icmp ugt i64 %21, 0
  br i1 %22, label %23, label %34

23:                                               ; preds = %20
  %24 = load i64, ptr %5, align 8
  %25 = urem i64 %24, 10
  %26 = add i64 48, %25
  %27 = trunc i64 %26 to i8
  %28 = load i32, ptr %4, align 4
  %29 = add nsw i32 %28, 1
  store i32 %29, ptr %4, align 4
  %30 = sext i32 %28 to i64
  %31 = getelementptr inbounds [24 x i8], ptr %3, i64 0, i64 %30
  store i8 %27, ptr %31, align 1
  %32 = load i64, ptr %5, align 8
  %33 = udiv i64 %32, 10
  store i64 %33, ptr %5, align 8
  br label %20, !llvm.loop !6

34:                                               ; preds = %20
  br label %35

35:                                               ; preds = %38, %34
  %36 = load i32, ptr %4, align 4
  %37 = icmp sgt i32 %36, 0
  br i1 %37, label %38, label %45

38:                                               ; preds = %35
  %39 = load i32, ptr %4, align 4
  %40 = add nsw i32 %39, -1
  store i32 %40, ptr %4, align 4
  %41 = load i32, ptr %4, align 4
  %42 = sext i32 %41 to i64
  %43 = getelementptr inbounds [24 x i8], ptr %3, i64 0, i64 %42
  %44 = call i64 @bio_write(ptr noundef %43, i64 noundef 1) #2
  br label %35, !llvm.loop !7

45:                                               ; preds = %17, %35
  ret void
}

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
!6 = distinct !{!6, !5}
!7 = distinct !{!7, !5}
