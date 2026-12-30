; ModuleID = 'examples/kernel_driver.c'
source_filename = "examples/kernel_driver.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.lnode = type { %struct.list_head, i32 }
%struct.list_head = type { ptr, ptr }
%struct.tnode = type { %struct.rb_node, i32 }
%struct.rb_node = type { i64, ptr, ptr }
%struct.rb_root = type { ptr }

@.str = private unnamed_addr constant [12 x i8] c"gcd(48,18)=\00", align 1
@.str.1 = private unnamed_addr constant [10 x i8] c"lcm(4,6)=\00", align 1
@.str.2 = private unnamed_addr constant [15 x i8] c"int_sqrt(144)=\00", align 1
@.str.3 = private unnamed_addr constant [18 x i8] c"kernel-lib: done\0A\00", align 1
@.str.4 = private unnamed_addr constant [15 x i8] c"strlen(linux)=\00", align 1
@.str.5 = private unnamed_addr constant [6 x i8] c"linux\00", align 1
@.str.6 = private unnamed_addr constant [17 x i8] c"strcmp(abc,abd)=\00", align 1
@.str.7 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@.str.8 = private unnamed_addr constant [4 x i8] c"abd\00", align 1
@.str.9 = private unnamed_addr constant [27 x i8] c"strncmp(kernel,kerning,4)=\00", align 1
@.str.10 = private unnamed_addr constant [7 x i8] c"kernel\00", align 1
@.str.11 = private unnamed_addr constant [8 x i8] c"kerning\00", align 1
@.str.12 = private unnamed_addr constant [19 x i8] c"strnlen(abcdef,3)=\00", align 1
@.str.13 = private unnamed_addr constant [7 x i8] c"abcdef\00", align 1
@.str.14 = private unnamed_addr constant [25 x i8] c"strcasecmp(Linux,LINUX)=\00", align 1
@.str.15 = private unnamed_addr constant [6 x i8] c"Linux\00", align 1
@.str.16 = private unnamed_addr constant [6 x i8] c"LINUX\00", align 1
@.str.17 = private unnamed_addr constant [8 x i8] c"booting\00", align 1
@.str.18 = private unnamed_addr constant [12 x i8] c"strcpy len=\00", align 1
@.str.19 = private unnamed_addr constant [16 x i8] c"strchr(boot,o)=\00", align 1
@.str.20 = private unnamed_addr constant [17 x i8] c"strrchr(boot,o)=\00", align 1
@.str.21 = private unnamed_addr constant [26 x i8] c"linux kernel command line\00", align 1
@.str.22 = private unnamed_addr constant [8 x i8] c"command\00", align 1
@.str.23 = private unnamed_addr constant [8 x i8] c"strstr=\00", align 1
@.str.24 = private unnamed_addr constant [16 x i8] c"strstr=notfound\00", align 1
@.str.25 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.str.26 = private unnamed_addr constant [17 x i8] c"memcmp(ab,ac,2)=\00", align 1
@.str.27 = private unnamed_addr constant [3 x i8] c"ab\00", align 1
@.str.28 = private unnamed_addr constant [3 x i8] c"ac\00", align 1
@.str.29 = private unnamed_addr constant [16 x i8] c"memcmp(same,4)=\00", align 1
@.str.30 = private unnamed_addr constant [5 x i8] c"same\00", align 1
@.str.31 = private unnamed_addr constant [16 x i8] c"foo=bar,baz=qux\00", align 1
@.str.32 = private unnamed_addr constant [8 x i8] c"strsep=\00", align 1
@.str.33 = private unnamed_addr constant [2 x i8] c",\00", align 1
@.str.34 = private unnamed_addr constant [2 x i8] c"|\00", align 1
@.str.35 = private unnamed_addr constant [6 x i8] c"sort=\00", align 1
@.str.36 = private unnamed_addr constant [2 x i8] c"-\00", align 1
@.str.37 = private unnamed_addr constant [2 x i8] c"0\00", align 1
@.str.38 = private unnamed_addr constant [11 x i8] c"list_sort=\00", align 1
@.str.39 = private unnamed_addr constant [8 x i8] c"rbtree=\00", align 1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  call void @test_strings() #2
  call void @test_sort() #2
  call void @test_list_sort() #2
  call void @test_rbtree() #2
  %1 = call i64 @gcd(i64 noundef 48, i64 noundef 18) #2
  call void @line(ptr noundef @.str, i64 noundef %1) #2
  %2 = call i64 @lcm(i64 noundef 4, i64 noundef 6) #2
  call void @line(ptr noundef @.str.1, i64 noundef %2) #2
  %3 = call i64 @int_sqrt(i64 noundef 144) #2
  call void @line(ptr noundef @.str.2, i64 noundef %3) #2
  call void @putstr(ptr noundef @.str.3) #2
  call void @bio_exit(i64 noundef 0) #2
  ret i32 0
}

; Function Attrs: noinline nounwind optnone
define internal void @test_strings() #0 {
  %1 = alloca [32 x i8], align 16
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = call i64 @strlen(ptr noundef @.str.5) #2
  call void @line(ptr noundef @.str.4, i64 noundef %4) #2
  %5 = call i32 @strcmp(ptr noundef @.str.7, ptr noundef @.str.8) #2
  %6 = sext i32 %5 to i64
  call void @line(ptr noundef @.str.6, i64 noundef %6) #2
  %7 = call i32 @strncmp(ptr noundef @.str.10, ptr noundef @.str.11, i64 noundef 4) #2
  %8 = sext i32 %7 to i64
  call void @line(ptr noundef @.str.9, i64 noundef %8) #2
  %9 = call i64 @strnlen(ptr noundef @.str.13, i64 noundef 3) #2
  call void @line(ptr noundef @.str.12, i64 noundef %9) #2
  %10 = call i32 @strcasecmp(ptr noundef @.str.15, ptr noundef @.str.16) #2
  %11 = sext i32 %10 to i64
  call void @line(ptr noundef @.str.14, i64 noundef %11) #2
  %12 = getelementptr inbounds [32 x i8], ptr %1, i64 0, i64 0
  %13 = call ptr @strcpy(ptr noundef %12, ptr noundef @.str.17) #2
  %14 = getelementptr inbounds [32 x i8], ptr %1, i64 0, i64 0
  %15 = call i64 @strlen(ptr noundef %14) #2
  call void @line(ptr noundef @.str.18, i64 noundef %15) #2
  %16 = getelementptr inbounds [32 x i8], ptr %1, i64 0, i64 0
  %17 = call ptr @strchr(ptr noundef %16, i32 noundef 111) #2
  %18 = getelementptr inbounds [32 x i8], ptr %1, i64 0, i64 0
  %19 = ptrtoint ptr %17 to i64
  %20 = ptrtoint ptr %18 to i64
  %21 = sub i64 %19, %20
  call void @line(ptr noundef @.str.19, i64 noundef %21) #2
  %22 = getelementptr inbounds [32 x i8], ptr %1, i64 0, i64 0
  %23 = call ptr @strrchr(ptr noundef %22, i32 noundef 111) #2
  %24 = getelementptr inbounds [32 x i8], ptr %1, i64 0, i64 0
  %25 = ptrtoint ptr %23 to i64
  %26 = ptrtoint ptr %24 to i64
  %27 = sub i64 %25, %26
  call void @line(ptr noundef @.str.20, i64 noundef %27) #2
  %28 = call ptr @strstr(ptr noundef @.str.21, ptr noundef @.str.22) #2
  store ptr %28, ptr %2, align 8
  %29 = load ptr, ptr %2, align 8
  %30 = icmp ne ptr %29, null
  br i1 %30, label %31, label %32

31:                                               ; preds = %0
  call void @putstr(ptr noundef @.str.23) #2
  br label %33

32:                                               ; preds = %0
  call void @putstr(ptr noundef @.str.24) #2
  br label %33

33:                                               ; preds = %32, %31
  %34 = load ptr, ptr %2, align 8
  %35 = icmp ne ptr %34, null
  br i1 %35, label %36, label %38

36:                                               ; preds = %33
  %37 = load ptr, ptr %2, align 8
  call void @putstr(ptr noundef %37) #2
  call void @putstr(ptr noundef @.str.25) #2
  br label %39

38:                                               ; preds = %33
  call void @putstr(ptr noundef @.str.25) #2
  br label %39

39:                                               ; preds = %38, %36
  %40 = call i32 @memcmp(ptr noundef @.str.27, ptr noundef @.str.28, i64 noundef 2) #2
  %41 = sext i32 %40 to i64
  call void @line(ptr noundef @.str.26, i64 noundef %41) #2
  %42 = call i32 @memcmp(ptr noundef @.str.30, ptr noundef @.str.30, i64 noundef 4) #2
  %43 = sext i32 %42 to i64
  call void @line(ptr noundef @.str.29, i64 noundef %43) #2
  store ptr @.str.31, ptr %3, align 8
  call void @putstr(ptr noundef @.str.32) #2
  br label %44

44:                                               ; preds = %47, %39
  %45 = call ptr @strsep(ptr noundef %3, ptr noundef @.str.33) #2
  store ptr %45, ptr %2, align 8
  %46 = icmp ne ptr %45, null
  br i1 %46, label %47, label %49

47:                                               ; preds = %44
  %48 = load ptr, ptr %2, align 8
  call void @putstr(ptr noundef %48) #2
  call void @putstr(ptr noundef @.str.34) #2
  br label %44, !llvm.loop !4

49:                                               ; preds = %44
  call void @putstr(ptr noundef @.str.25) #2
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @test_sort() #0 {
  %1 = alloca [8 x i32], align 16
  %2 = alloca i32, align 4
  %3 = getelementptr inbounds [8 x i32], ptr %1, i64 0, i64 0
  store i32 42, ptr %3, align 16
  %4 = getelementptr inbounds [8 x i32], ptr %1, i64 0, i64 1
  store i32 7, ptr %4, align 4
  %5 = getelementptr inbounds [8 x i32], ptr %1, i64 0, i64 2
  store i32 19, ptr %5, align 8
  %6 = getelementptr inbounds [8 x i32], ptr %1, i64 0, i64 3
  store i32 3, ptr %6, align 4
  %7 = getelementptr inbounds [8 x i32], ptr %1, i64 0, i64 4
  store i32 99, ptr %7, align 16
  %8 = getelementptr inbounds [8 x i32], ptr %1, i64 0, i64 5
  store i32 1, ptr %8, align 4
  %9 = getelementptr inbounds [8 x i32], ptr %1, i64 0, i64 6
  store i32 55, ptr %9, align 8
  %10 = getelementptr inbounds [8 x i32], ptr %1, i64 0, i64 7
  store i32 8, ptr %10, align 4
  %11 = getelementptr inbounds [8 x i32], ptr %1, i64 0, i64 0
  call void @sort(ptr noundef %11, i64 noundef 8, i64 noundef 4, ptr noundef @cmp_int, ptr noundef null) #2
  call void @putstr(ptr noundef @.str.35) #2
  store i32 0, ptr %2, align 4
  br label %12

12:                                               ; preds = %25, %0
  %13 = load i32, ptr %2, align 4
  %14 = icmp slt i32 %13, 8
  br i1 %14, label %15, label %28

15:                                               ; preds = %12
  %16 = load i32, ptr %2, align 4
  %17 = icmp ne i32 %16, 0
  br i1 %17, label %18, label %19

18:                                               ; preds = %15
  call void @putstr(ptr noundef @.str.33) #2
  br label %19

19:                                               ; preds = %18, %15
  %20 = load i32, ptr %2, align 4
  %21 = sext i32 %20 to i64
  %22 = getelementptr inbounds [8 x i32], ptr %1, i64 0, i64 %21
  %23 = load i32, ptr %22, align 4
  %24 = sext i32 %23 to i64
  call void @putnum(i64 noundef %24) #2
  br label %25

25:                                               ; preds = %19
  %26 = load i32, ptr %2, align 4
  %27 = add nsw i32 %26, 1
  store i32 %27, ptr %2, align 4
  br label %12, !llvm.loop !6

28:                                               ; preds = %12
  call void @putstr(ptr noundef @.str.25) #2
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @test_list_sort() #0 {
  %1 = alloca [6 x %struct.lnode], align 16
  %2 = alloca %struct.list_head, align 8
  %3 = alloca [6 x i32], align 16
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = getelementptr inbounds [6 x i32], ptr %3, i64 0, i64 0
  store i32 5, ptr %7, align 16
  %8 = getelementptr inbounds [6 x i32], ptr %3, i64 0, i64 1
  store i32 2, ptr %8, align 4
  %9 = getelementptr inbounds [6 x i32], ptr %3, i64 0, i64 2
  store i32 9, ptr %9, align 8
  %10 = getelementptr inbounds [6 x i32], ptr %3, i64 0, i64 3
  store i32 1, ptr %10, align 4
  %11 = getelementptr inbounds [6 x i32], ptr %3, i64 0, i64 4
  store i32 7, ptr %11, align 16
  %12 = getelementptr inbounds [6 x i32], ptr %3, i64 0, i64 5
  store i32 3, ptr %12, align 4
  %13 = getelementptr inbounds nuw %struct.list_head, ptr %2, i32 0, i32 0
  store ptr %2, ptr %13, align 8
  %14 = getelementptr inbounds nuw %struct.list_head, ptr %2, i32 0, i32 1
  store ptr %2, ptr %14, align 8
  store i32 0, ptr %4, align 4
  br label %15

15:                                               ; preds = %51, %0
  %16 = load i32, ptr %4, align 4
  %17 = icmp slt i32 %16, 6
  br i1 %17, label %18, label %54

18:                                               ; preds = %15
  %19 = load i32, ptr %4, align 4
  %20 = sext i32 %19 to i64
  %21 = getelementptr inbounds [6 x i32], ptr %3, i64 0, i64 %20
  %22 = load i32, ptr %21, align 4
  %23 = load i32, ptr %4, align 4
  %24 = sext i32 %23 to i64
  %25 = getelementptr inbounds [6 x %struct.lnode], ptr %1, i64 0, i64 %24
  %26 = getelementptr inbounds nuw %struct.lnode, ptr %25, i32 0, i32 1
  store i32 %22, ptr %26, align 8
  %27 = getelementptr inbounds nuw %struct.list_head, ptr %2, i32 0, i32 0
  %28 = load ptr, ptr %27, align 8
  %29 = load i32, ptr %4, align 4
  %30 = sext i32 %29 to i64
  %31 = getelementptr inbounds [6 x %struct.lnode], ptr %1, i64 0, i64 %30
  %32 = getelementptr inbounds nuw %struct.lnode, ptr %31, i32 0, i32 0
  %33 = getelementptr inbounds nuw %struct.list_head, ptr %32, i32 0, i32 0
  store ptr %28, ptr %33, align 8
  %34 = load i32, ptr %4, align 4
  %35 = sext i32 %34 to i64
  %36 = getelementptr inbounds [6 x %struct.lnode], ptr %1, i64 0, i64 %35
  %37 = getelementptr inbounds nuw %struct.lnode, ptr %36, i32 0, i32 0
  %38 = getelementptr inbounds nuw %struct.list_head, ptr %37, i32 0, i32 1
  store ptr %2, ptr %38, align 8
  %39 = load i32, ptr %4, align 4
  %40 = sext i32 %39 to i64
  %41 = getelementptr inbounds [6 x %struct.lnode], ptr %1, i64 0, i64 %40
  %42 = getelementptr inbounds nuw %struct.lnode, ptr %41, i32 0, i32 0
  %43 = getelementptr inbounds nuw %struct.list_head, ptr %2, i32 0, i32 0
  %44 = load ptr, ptr %43, align 8
  %45 = getelementptr inbounds nuw %struct.list_head, ptr %44, i32 0, i32 1
  store ptr %42, ptr %45, align 8
  %46 = load i32, ptr %4, align 4
  %47 = sext i32 %46 to i64
  %48 = getelementptr inbounds [6 x %struct.lnode], ptr %1, i64 0, i64 %47
  %49 = getelementptr inbounds nuw %struct.lnode, ptr %48, i32 0, i32 0
  %50 = getelementptr inbounds nuw %struct.list_head, ptr %2, i32 0, i32 0
  store ptr %49, ptr %50, align 8
  br label %51

51:                                               ; preds = %18
  %52 = load i32, ptr %4, align 4
  %53 = add nsw i32 %52, 1
  store i32 %53, ptr %4, align 4
  br label %15, !llvm.loop !7

54:                                               ; preds = %15
  call void @list_sort(ptr noundef null, ptr noundef %2, ptr noundef @list_cmp) #2
  call void @putstr(ptr noundef @.str.38) #2
  %55 = getelementptr inbounds nuw %struct.list_head, ptr %2, i32 0, i32 0
  %56 = load ptr, ptr %55, align 8
  store ptr %56, ptr %5, align 8
  br label %57

57:                                               ; preds = %72, %54
  %58 = load ptr, ptr %5, align 8
  %59 = icmp ne ptr %58, %2
  br i1 %59, label %60, label %76

60:                                               ; preds = %57
  %61 = load ptr, ptr %5, align 8
  store ptr %61, ptr %6, align 8
  %62 = load ptr, ptr %5, align 8
  %63 = getelementptr inbounds nuw %struct.list_head, ptr %2, i32 0, i32 0
  %64 = load ptr, ptr %63, align 8
  %65 = icmp ne ptr %62, %64
  br i1 %65, label %66, label %67

66:                                               ; preds = %60
  call void @putstr(ptr noundef @.str.33) #2
  br label %67

67:                                               ; preds = %66, %60
  %68 = load ptr, ptr %6, align 8
  %69 = getelementptr inbounds nuw %struct.lnode, ptr %68, i32 0, i32 1
  %70 = load i32, ptr %69, align 8
  %71 = sext i32 %70 to i64
  call void @putnum(i64 noundef %71) #2
  br label %72

72:                                               ; preds = %67
  %73 = load ptr, ptr %5, align 8
  %74 = getelementptr inbounds nuw %struct.list_head, ptr %73, i32 0, i32 0
  %75 = load ptr, ptr %74, align 8
  store ptr %75, ptr %5, align 8
  br label %57, !llvm.loop !8

76:                                               ; preds = %57
  call void @putstr(ptr noundef @.str.25) #2
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @test_rbtree() #0 {
  %1 = alloca [7 x %struct.tnode], align 16
  %2 = alloca %struct.rb_root, align 8
  %3 = alloca [7 x i32], align 16
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = getelementptr inbounds [7 x i32], ptr %3, i64 0, i64 0
  store i32 10, ptr %7, align 16
  %8 = getelementptr inbounds [7 x i32], ptr %3, i64 0, i64 1
  store i32 5, ptr %8, align 4
  %9 = getelementptr inbounds [7 x i32], ptr %3, i64 0, i64 2
  store i32 15, ptr %9, align 8
  %10 = getelementptr inbounds [7 x i32], ptr %3, i64 0, i64 3
  store i32 3, ptr %10, align 4
  %11 = getelementptr inbounds [7 x i32], ptr %3, i64 0, i64 4
  store i32 7, ptr %11, align 16
  %12 = getelementptr inbounds [7 x i32], ptr %3, i64 0, i64 5
  store i32 12, ptr %12, align 4
  %13 = getelementptr inbounds [7 x i32], ptr %3, i64 0, i64 6
  store i32 20, ptr %13, align 8
  %14 = getelementptr inbounds nuw %struct.rb_root, ptr %2, i32 0, i32 0
  store ptr null, ptr %14, align 8
  store i32 0, ptr %4, align 4
  br label %15

15:                                               ; preds = %30, %0
  %16 = load i32, ptr %4, align 4
  %17 = icmp slt i32 %16, 7
  br i1 %17, label %18, label %33

18:                                               ; preds = %15
  %19 = load i32, ptr %4, align 4
  %20 = sext i32 %19 to i64
  %21 = getelementptr inbounds [7 x i32], ptr %3, i64 0, i64 %20
  %22 = load i32, ptr %21, align 4
  %23 = load i32, ptr %4, align 4
  %24 = sext i32 %23 to i64
  %25 = getelementptr inbounds [7 x %struct.tnode], ptr %1, i64 0, i64 %24
  %26 = getelementptr inbounds nuw %struct.tnode, ptr %25, i32 0, i32 1
  store i32 %22, ptr %26, align 8
  %27 = load i32, ptr %4, align 4
  %28 = sext i32 %27 to i64
  %29 = getelementptr inbounds [7 x %struct.tnode], ptr %1, i64 0, i64 %28
  call void @tree_insert(ptr noundef %2, ptr noundef %29) #2
  br label %30

30:                                               ; preds = %18
  %31 = load i32, ptr %4, align 4
  %32 = add nsw i32 %31, 1
  store i32 %32, ptr %4, align 4
  br label %15, !llvm.loop !9

33:                                               ; preds = %15
  call void @putstr(ptr noundef @.str.39) #2
  store i32 0, ptr %4, align 4
  %34 = call ptr @rb_first(ptr noundef %2) #2
  store ptr %34, ptr %5, align 8
  br label %35

35:                                               ; preds = %49, %33
  %36 = load ptr, ptr %5, align 8
  %37 = icmp ne ptr %36, null
  br i1 %37, label %38, label %52

38:                                               ; preds = %35
  %39 = load ptr, ptr %5, align 8
  store ptr %39, ptr %6, align 8
  %40 = load i32, ptr %4, align 4
  %41 = add nsw i32 %40, 1
  store i32 %41, ptr %4, align 4
  %42 = icmp ne i32 %40, 0
  br i1 %42, label %43, label %44

43:                                               ; preds = %38
  call void @putstr(ptr noundef @.str.33) #2
  br label %44

44:                                               ; preds = %43, %38
  %45 = load ptr, ptr %6, align 8
  %46 = getelementptr inbounds nuw %struct.tnode, ptr %45, i32 0, i32 1
  %47 = load i32, ptr %46, align 8
  %48 = sext i32 %47 to i64
  call void @putnum(i64 noundef %48) #2
  br label %49

49:                                               ; preds = %44
  %50 = load ptr, ptr %5, align 8
  %51 = call ptr @rb_next(ptr noundef %50) #2
  store ptr %51, ptr %5, align 8
  br label %35, !llvm.loop !10

52:                                               ; preds = %35
  call void @putstr(ptr noundef @.str.25) #2
  ret void
}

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
  call void @putstr(ptr noundef @.str.25) #2
  ret void
}

declare i64 @gcd(i64 noundef, i64 noundef) #1

declare i64 @lcm(i64 noundef, i64 noundef) #1

declare i64 @int_sqrt(i64 noundef) #1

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
  br label %4, !llvm.loop !11

13:                                               ; preds = %4
  %14 = load ptr, ptr %2, align 8
  %15 = load i64, ptr %3, align 8
  %16 = call i64 @bio_write(ptr noundef %14, i64 noundef %15) #2
  ret void
}

declare void @bio_exit(i64 noundef) #1

declare i64 @strlen(ptr noundef) #1

declare i32 @strcmp(ptr noundef, ptr noundef) #1

declare i32 @strncmp(ptr noundef, ptr noundef, i64 noundef) #1

declare i64 @strnlen(ptr noundef, i64 noundef) #1

declare i32 @strcasecmp(ptr noundef, ptr noundef) #1

declare ptr @strcpy(ptr noundef, ptr noundef) #1

declare ptr @strchr(ptr noundef, i32 noundef) #1

declare ptr @strrchr(ptr noundef, i32 noundef) #1

declare ptr @strstr(ptr noundef, ptr noundef) #1

declare i32 @memcmp(ptr noundef, ptr noundef, i64 noundef) #1

declare ptr @strsep(ptr noundef, ptr noundef) #1

declare void @sort(ptr noundef, i64 noundef, i64 noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define internal i32 @cmp_int(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = load i32, ptr %8, align 4
  store i32 %9, ptr %6, align 4
  %10 = load ptr, ptr %5, align 8
  %11 = load i32, ptr %10, align 4
  store i32 %11, ptr %7, align 4
  %12 = load i32, ptr %6, align 4
  %13 = load i32, ptr %7, align 4
  %14 = icmp slt i32 %12, %13
  br i1 %14, label %15, label %16

15:                                               ; preds = %2
  store i32 -1, ptr %3, align 4
  br label %22

16:                                               ; preds = %2
  %17 = load i32, ptr %6, align 4
  %18 = load i32, ptr %7, align 4
  %19 = icmp sgt i32 %17, %18
  br i1 %19, label %20, label %21

20:                                               ; preds = %16
  store i32 1, ptr %3, align 4
  br label %22

21:                                               ; preds = %16
  store i32 0, ptr %3, align 4
  br label %22

22:                                               ; preds = %21, %20, %15
  %23 = load i32, ptr %3, align 4
  ret i32 %23
}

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
  %9 = call i64 @bio_write(ptr noundef @.str.36, i64 noundef 1) #2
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
  %18 = call i64 @bio_write(ptr noundef @.str.37, i64 noundef 1) #2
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
  br label %20, !llvm.loop !12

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
  br label %35, !llvm.loop !13

45:                                               ; preds = %17, %35
  ret void
}

declare i64 @bio_write(ptr noundef, i64 noundef) #1

declare void @list_sort(ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define internal i32 @list_cmp(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  %10 = load ptr, ptr %6, align 8
  store ptr %10, ptr %8, align 8
  %11 = load ptr, ptr %7, align 8
  store ptr %11, ptr %9, align 8
  %12 = load ptr, ptr %5, align 8
  %13 = load ptr, ptr %8, align 8
  %14 = getelementptr inbounds nuw %struct.lnode, ptr %13, i32 0, i32 1
  %15 = load i32, ptr %14, align 8
  %16 = load ptr, ptr %9, align 8
  %17 = getelementptr inbounds nuw %struct.lnode, ptr %16, i32 0, i32 1
  %18 = load i32, ptr %17, align 8
  %19 = icmp slt i32 %15, %18
  br i1 %19, label %20, label %21

20:                                               ; preds = %3
  store i32 -1, ptr %4, align 4
  br label %31

21:                                               ; preds = %3
  %22 = load ptr, ptr %8, align 8
  %23 = getelementptr inbounds nuw %struct.lnode, ptr %22, i32 0, i32 1
  %24 = load i32, ptr %23, align 8
  %25 = load ptr, ptr %9, align 8
  %26 = getelementptr inbounds nuw %struct.lnode, ptr %25, i32 0, i32 1
  %27 = load i32, ptr %26, align 8
  %28 = icmp sgt i32 %24, %27
  br i1 %28, label %29, label %30

29:                                               ; preds = %21
  store i32 1, ptr %4, align 4
  br label %31

30:                                               ; preds = %21
  store i32 0, ptr %4, align 4
  br label %31

31:                                               ; preds = %30, %29, %20
  %32 = load i32, ptr %4, align 4
  ret i32 %32
}

; Function Attrs: noinline nounwind optnone
define internal void @tree_insert(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %8 = load ptr, ptr %3, align 8
  %9 = getelementptr inbounds nuw %struct.rb_root, ptr %8, i32 0, i32 0
  store ptr %9, ptr %5, align 8
  store ptr null, ptr %6, align 8
  br label %10

10:                                               ; preds = %31, %2
  %11 = load ptr, ptr %5, align 8
  %12 = load ptr, ptr %11, align 8
  %13 = icmp ne ptr %12, null
  br i1 %13, label %14, label %32

14:                                               ; preds = %10
  %15 = load ptr, ptr %5, align 8
  %16 = load ptr, ptr %15, align 8
  store ptr %16, ptr %6, align 8
  %17 = load ptr, ptr %6, align 8
  store ptr %17, ptr %7, align 8
  %18 = load ptr, ptr %4, align 8
  %19 = getelementptr inbounds nuw %struct.tnode, ptr %18, i32 0, i32 1
  %20 = load i32, ptr %19, align 8
  %21 = load ptr, ptr %7, align 8
  %22 = getelementptr inbounds nuw %struct.tnode, ptr %21, i32 0, i32 1
  %23 = load i32, ptr %22, align 8
  %24 = icmp slt i32 %20, %23
  br i1 %24, label %25, label %28

25:                                               ; preds = %14
  %26 = load ptr, ptr %6, align 8
  %27 = getelementptr inbounds nuw %struct.rb_node, ptr %26, i32 0, i32 2
  store ptr %27, ptr %5, align 8
  br label %31

28:                                               ; preds = %14
  %29 = load ptr, ptr %6, align 8
  %30 = getelementptr inbounds nuw %struct.rb_node, ptr %29, i32 0, i32 1
  store ptr %30, ptr %5, align 8
  br label %31

31:                                               ; preds = %28, %25
  br label %10, !llvm.loop !14

32:                                               ; preds = %10
  %33 = load ptr, ptr %6, align 8
  %34 = ptrtoint ptr %33 to i64
  %35 = load ptr, ptr %4, align 8
  %36 = getelementptr inbounds nuw %struct.tnode, ptr %35, i32 0, i32 0
  %37 = getelementptr inbounds nuw %struct.rb_node, ptr %36, i32 0, i32 0
  store i64 %34, ptr %37, align 8
  %38 = load ptr, ptr %4, align 8
  %39 = getelementptr inbounds nuw %struct.tnode, ptr %38, i32 0, i32 0
  %40 = getelementptr inbounds nuw %struct.rb_node, ptr %39, i32 0, i32 2
  store ptr null, ptr %40, align 8
  %41 = load ptr, ptr %4, align 8
  %42 = getelementptr inbounds nuw %struct.tnode, ptr %41, i32 0, i32 0
  %43 = getelementptr inbounds nuw %struct.rb_node, ptr %42, i32 0, i32 1
  store ptr null, ptr %43, align 8
  %44 = load ptr, ptr %4, align 8
  %45 = getelementptr inbounds nuw %struct.tnode, ptr %44, i32 0, i32 0
  %46 = load ptr, ptr %5, align 8
  store ptr %45, ptr %46, align 8
  %47 = load ptr, ptr %4, align 8
  %48 = getelementptr inbounds nuw %struct.tnode, ptr %47, i32 0, i32 0
  %49 = load ptr, ptr %3, align 8
  call void @rb_insert_color(ptr noundef %48, ptr noundef %49) #2
  ret void
}

declare ptr @rb_first(ptr noundef) #1

declare ptr @rb_next(ptr noundef) #1

declare void @rb_insert_color(ptr noundef, ptr noundef) #1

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
!8 = distinct !{!8, !5}
!9 = distinct !{!9, !5}
!10 = distinct !{!10, !5}
!11 = distinct !{!11, !5}
!12 = distinct !{!12, !5}
!13 = distinct !{!13, !5}
!14 = distinct !{!14, !5}
