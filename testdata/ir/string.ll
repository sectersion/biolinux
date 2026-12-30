; ModuleID = 'linux-6.12/lib/string.c'
source_filename = "linux-6.12/lib/string.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

module asm(target_features: "+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87", target_cpu: "x86-64")
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strncasecmp: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strncasecmp ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strcasecmp: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strcasecmp ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strcpy: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strcpy ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strncpy: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strncpy ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_sized_strscpy: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad sized_strscpy ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_stpcpy: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad stpcpy ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strcat: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strcat ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strncat: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strncat ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strlcat: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strlcat ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strcmp: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strcmp ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strncmp: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strncmp ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strchr: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strchr ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strchrnul: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strchrnul ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strrchr: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strrchr ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strnchr: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strnchr ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strlen: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strlen ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strnlen: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strnlen ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strspn: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strspn ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strcspn: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strcspn ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strpbrk: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strpbrk ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strsep: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strsep ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_memcmp: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad memcmp ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_bcmp: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad bcmp ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_memscan: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad memscan ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strstr: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strstr ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_strnstr: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad strnstr ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_memchr: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad memchr ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_memchr_inv: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad memchr_inv ; .previous"

%struct.word_at_a_time = type { i64, i64 }

@__UNIQUE_ID___addressable_strncasecmp10 = internal global ptr @strncasecmp, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_strcasecmp11 = internal global ptr @strcasecmp, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_strcpy12 = internal global ptr @strcpy, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_strncpy13 = internal global ptr @strncpy, section ".discard.addressable", align 8
@__const.sized_strscpy.constants = private unnamed_addr constant %struct.word_at_a_time { i64 72340172838076673, i64 -9187201950435737472 }, align 8
@__UNIQUE_ID___addressable_sized_strscpy14 = internal global ptr @sized_strscpy, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_stpcpy15 = internal global ptr @stpcpy, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_strcat16 = internal global ptr @strcat, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_strncat17 = internal global ptr @strncat, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_strlcat18 = internal global ptr @strlcat, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_strcmp19 = internal global ptr @strcmp, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_strncmp20 = internal global ptr @strncmp, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_strchr21 = internal global ptr @strchr, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_strchrnul22 = internal global ptr @strchrnul, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_strrchr23 = internal global ptr @strrchr, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_strnchr24 = internal global ptr @strnchr, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_strlen25 = internal global ptr @strlen, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_strnlen26 = internal global ptr @strnlen, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_strspn27 = internal global ptr @strspn, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_strcspn28 = internal global ptr @strcspn, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_strpbrk29 = internal global ptr @strpbrk, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_strsep30 = internal global ptr @strsep, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_memcmp31 = internal global ptr @memcmp, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_bcmp32 = internal global ptr @bcmp, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_memscan33 = internal global ptr @memscan, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_strstr34 = internal global ptr @strstr, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_strnstr35 = internal global ptr @strnstr, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_memchr36 = internal global ptr @memchr, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_memchr_inv37 = internal global ptr @memchr_inv, section ".discard.addressable", align 8
@_ctype = external constant [0 x i8], align 1
@llvm.compiler.used = appending global [28 x ptr] [ptr @__UNIQUE_ID___addressable_strncasecmp10, ptr @__UNIQUE_ID___addressable_strcasecmp11, ptr @__UNIQUE_ID___addressable_strcpy12, ptr @__UNIQUE_ID___addressable_strncpy13, ptr @__UNIQUE_ID___addressable_sized_strscpy14, ptr @__UNIQUE_ID___addressable_stpcpy15, ptr @__UNIQUE_ID___addressable_strcat16, ptr @__UNIQUE_ID___addressable_strncat17, ptr @__UNIQUE_ID___addressable_strlcat18, ptr @__UNIQUE_ID___addressable_strcmp19, ptr @__UNIQUE_ID___addressable_strncmp20, ptr @__UNIQUE_ID___addressable_strchr21, ptr @__UNIQUE_ID___addressable_strchrnul22, ptr @__UNIQUE_ID___addressable_strrchr23, ptr @__UNIQUE_ID___addressable_strnchr24, ptr @__UNIQUE_ID___addressable_strlen25, ptr @__UNIQUE_ID___addressable_strnlen26, ptr @__UNIQUE_ID___addressable_strspn27, ptr @__UNIQUE_ID___addressable_strcspn28, ptr @__UNIQUE_ID___addressable_strpbrk29, ptr @__UNIQUE_ID___addressable_strsep30, ptr @__UNIQUE_ID___addressable_memcmp31, ptr @__UNIQUE_ID___addressable_bcmp32, ptr @__UNIQUE_ID___addressable_memscan33, ptr @__UNIQUE_ID___addressable_strstr34, ptr @__UNIQUE_ID___addressable_strnstr35, ptr @__UNIQUE_ID___addressable_memchr36, ptr @__UNIQUE_ID___addressable_memchr_inv37], section "llvm.metadata"

; Function Attrs: noinline nounwind optnone
define dso_local i32 @strncasecmp(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca i8, align 1
  %9 = alloca i8, align 1
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store i64 %2, ptr %7, align 8
  %10 = load i64, ptr %7, align 8
  %11 = icmp ne i64 %10, 0
  br i1 %11, label %13, label %12

12:                                               ; preds = %3
  store i32 0, ptr %4, align 4
  br label %56

13:                                               ; preds = %3
  br label %14

14:                                               ; preds = %46, %13
  %15 = load ptr, ptr %5, align 8
  %16 = getelementptr inbounds nuw i8, ptr %15, i32 1
  store ptr %16, ptr %5, align 8
  %17 = load i8, ptr %15, align 1
  store i8 %17, ptr %8, align 1
  %18 = load ptr, ptr %6, align 8
  %19 = getelementptr inbounds nuw i8, ptr %18, i32 1
  store ptr %19, ptr %6, align 8
  %20 = load i8, ptr %18, align 1
  store i8 %20, ptr %9, align 1
  %21 = load i8, ptr %8, align 1
  %22 = icmp ne i8 %21, 0
  br i1 %22, label %23, label %26

23:                                               ; preds = %14
  %24 = load i8, ptr %9, align 1
  %25 = icmp ne i8 %24, 0
  br i1 %25, label %27, label %26

26:                                               ; preds = %23, %14
  br label %50

27:                                               ; preds = %23
  %28 = load i8, ptr %8, align 1
  %29 = zext i8 %28 to i32
  %30 = load i8, ptr %9, align 1
  %31 = zext i8 %30 to i32
  %32 = icmp eq i32 %29, %31
  br i1 %32, label %33, label %34

33:                                               ; preds = %27
  br label %46

34:                                               ; preds = %27
  %35 = load i8, ptr %8, align 1
  %36 = call zeroext i8 @__tolower(i8 noundef zeroext %35) #4
  store i8 %36, ptr %8, align 1
  %37 = load i8, ptr %9, align 1
  %38 = call zeroext i8 @__tolower(i8 noundef zeroext %37) #4
  store i8 %38, ptr %9, align 1
  %39 = load i8, ptr %8, align 1
  %40 = zext i8 %39 to i32
  %41 = load i8, ptr %9, align 1
  %42 = zext i8 %41 to i32
  %43 = icmp ne i32 %40, %42
  br i1 %43, label %44, label %45

44:                                               ; preds = %34
  br label %50

45:                                               ; preds = %34
  br label %46

46:                                               ; preds = %45, %33
  %47 = load i64, ptr %7, align 8
  %48 = add i64 %47, -1
  store i64 %48, ptr %7, align 8
  %49 = icmp ne i64 %48, 0
  br i1 %49, label %14, label %50, !llvm.loop !4

50:                                               ; preds = %46, %44, %26
  %51 = load i8, ptr %8, align 1
  %52 = zext i8 %51 to i32
  %53 = load i8, ptr %9, align 1
  %54 = zext i8 %53 to i32
  %55 = sub nsw i32 %52, %54
  store i32 %55, ptr %4, align 4
  br label %56

56:                                               ; preds = %50, %12
  %57 = load i32, ptr %4, align 4
  ret i32 %57
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i8 @__tolower(i8 noundef zeroext %0) #0 {
  %2 = alloca i8, align 1
  store i8 %0, ptr %2, align 1
  %3 = load i8, ptr %2, align 1
  %4 = zext i8 %3 to i32
  %5 = sext i32 %4 to i64
  %6 = getelementptr inbounds [0 x i8], ptr @_ctype, i64 0, i64 %5
  %7 = load i8, ptr %6, align 1
  %8 = zext i8 %7 to i32
  %9 = and i32 %8, 1
  %10 = icmp ne i32 %9, 0
  br i1 %10, label %11, label %16

11:                                               ; preds = %1
  %12 = load i8, ptr %2, align 1
  %13 = zext i8 %12 to i32
  %14 = sub nsw i32 %13, -32
  %15 = trunc i32 %14 to i8
  store i8 %15, ptr %2, align 1
  br label %16

16:                                               ; preds = %11, %1
  %17 = load i8, ptr %2, align 1
  ret i8 %17
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @strcasecmp(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  br label %7

7:                                                ; preds = %25, %2
  %8 = load ptr, ptr %3, align 8
  %9 = getelementptr inbounds nuw i8, ptr %8, i32 1
  store ptr %9, ptr %3, align 8
  %10 = load i8, ptr %8, align 1
  %11 = call zeroext i8 @__tolower(i8 noundef zeroext %10) #4
  %12 = zext i8 %11 to i32
  store i32 %12, ptr %5, align 4
  %13 = load ptr, ptr %4, align 8
  %14 = getelementptr inbounds nuw i8, ptr %13, i32 1
  store ptr %14, ptr %4, align 8
  %15 = load i8, ptr %13, align 1
  %16 = call zeroext i8 @__tolower(i8 noundef zeroext %15) #4
  %17 = zext i8 %16 to i32
  store i32 %17, ptr %6, align 4
  br label %18

18:                                               ; preds = %7
  %19 = load i32, ptr %5, align 4
  %20 = load i32, ptr %6, align 4
  %21 = icmp eq i32 %19, %20
  br i1 %21, label %22, label %25

22:                                               ; preds = %18
  %23 = load i32, ptr %5, align 4
  %24 = icmp ne i32 %23, 0
  br label %25

25:                                               ; preds = %22, %18
  %26 = phi i1 [ false, %18 ], [ %24, %22 ]
  br i1 %26, label %7, label %27, !llvm.loop !6

27:                                               ; preds = %25
  %28 = load i32, ptr %5, align 4
  %29 = load i32, ptr %6, align 4
  %30 = sub nsw i32 %28, %29
  ret i32 %30
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @strcpy(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  store ptr %6, ptr %5, align 8
  br label %7

7:                                                ; preds = %15, %2
  %8 = load ptr, ptr %4, align 8
  %9 = getelementptr inbounds nuw i8, ptr %8, i32 1
  store ptr %9, ptr %4, align 8
  %10 = load i8, ptr %8, align 1
  %11 = load ptr, ptr %3, align 8
  %12 = getelementptr inbounds nuw i8, ptr %11, i32 1
  store ptr %12, ptr %3, align 8
  store i8 %10, ptr %11, align 1
  %13 = sext i8 %10 to i32
  %14 = icmp ne i32 %13, 0
  br i1 %14, label %15, label %16

15:                                               ; preds = %7
  br label %7, !llvm.loop !7

16:                                               ; preds = %7
  %17 = load ptr, ptr %5, align 8
  ret ptr %17
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @strncpy(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  %7 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %8 = load ptr, ptr %4, align 8
  store ptr %8, ptr %7, align 8
  br label %9

9:                                                ; preds = %21, %3
  %10 = load i64, ptr %6, align 8
  %11 = icmp ne i64 %10, 0
  br i1 %11, label %12, label %26

12:                                               ; preds = %9
  %13 = load ptr, ptr %5, align 8
  %14 = load i8, ptr %13, align 1
  %15 = load ptr, ptr %7, align 8
  store i8 %14, ptr %15, align 1
  %16 = sext i8 %14 to i32
  %17 = icmp ne i32 %16, 0
  br i1 %17, label %18, label %21

18:                                               ; preds = %12
  %19 = load ptr, ptr %5, align 8
  %20 = getelementptr inbounds nuw i8, ptr %19, i32 1
  store ptr %20, ptr %5, align 8
  br label %21

21:                                               ; preds = %18, %12
  %22 = load ptr, ptr %7, align 8
  %23 = getelementptr inbounds nuw i8, ptr %22, i32 1
  store ptr %23, ptr %7, align 8
  %24 = load i64, ptr %6, align 8
  %25 = add i64 %24, -1
  store i64 %25, ptr %6, align 8
  br label %9, !llvm.loop !8

26:                                               ; preds = %9
  %27 = load ptr, ptr %4, align 8
  ret ptr %27
}

; Function Attrs: noinline nounwind optnone
define dso_local i64 @sized_strscpy(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 {
  %4 = alloca i64, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  %10 = alloca %struct.word_at_a_time, align 8
  %11 = alloca i64, align 8
  %12 = alloca i64, align 8
  %13 = alloca i32, align 4
  %14 = alloca i64, align 8
  %15 = alloca i64, align 8
  %16 = alloca i64, align 8
  %17 = alloca i8, align 1
  store ptr %0, ptr %7, align 8
  store ptr %1, ptr %8, align 8
  store i64 %2, ptr %9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %10, ptr align 8 @__const.sized_strscpy.constants, i64 16, i1 false)
  %18 = load i64, ptr %9, align 8
  store i64 %18, ptr %11, align 8
  store i64 0, ptr %12, align 8
  %19 = load i64, ptr %9, align 8
  %20 = icmp eq i64 %19, 0
  br i1 %20, label %35, label %21

21:                                               ; preds = %3
  %22 = load i64, ptr %9, align 8
  %23 = icmp ugt i64 %22, 2147483647
  %24 = xor i1 %23, true
  %25 = xor i1 %24, true
  %26 = zext i1 %25 to i32
  store i32 %26, ptr %13, align 4
  %27 = load i32, ptr %13, align 4
  %28 = icmp ne i32 %27, 0
  %29 = xor i1 %28, true
  %30 = xor i1 %29, true
  %31 = zext i1 %30 to i32
  %32 = sext i32 %31 to i64
  store i64 %32, ptr %14, align 8
  %33 = load i64, ptr %14, align 8
  %34 = icmp ne i64 %33, 0
  br i1 %34, label %35, label %36

35:                                               ; preds = %21, %3
  store i64 -7, ptr %6, align 8
  br label %131

36:                                               ; preds = %21
  %37 = load ptr, ptr %7, align 8
  %38 = ptrtoint ptr %37 to i64
  %39 = load ptr, ptr %8, align 8
  %40 = ptrtoint ptr %39 to i64
  %41 = or i64 %38, %40
  %42 = and i64 %41, 7
  %43 = icmp ne i64 %42, 0
  br i1 %43, label %44, label %45

44:                                               ; preds = %36
  store i64 0, ptr %11, align 8
  br label %45

45:                                               ; preds = %44, %36
  br label %46

46:                                               ; preds = %89, %45
  %47 = load i64, ptr %11, align 8
  %48 = icmp uge i64 %47, 8
  br i1 %48, label %49, label %100

49:                                               ; preds = %46
  %50 = load ptr, ptr %8, align 8
  %51 = load i64, ptr %12, align 8
  %52 = getelementptr inbounds i8, ptr %50, i64 %51
  store ptr %52, ptr %5, align 8
  %53 = load ptr, ptr %5, align 8
  %54 = call zeroext i1 @kasan_check_read(ptr noundef %53, i32 noundef 1) #4
  %55 = load ptr, ptr %5, align 8
  %56 = load i64, ptr %55, align 8
  store i64 %56, ptr %15, align 8
  %57 = load i64, ptr %15, align 8
  %58 = call i64 @has_zero(i64 noundef %57, ptr noundef %16, ptr noundef %10) #4
  %59 = icmp ne i64 %58, 0
  br i1 %59, label %60, label %89

60:                                               ; preds = %49
  %61 = load i64, ptr %15, align 8
  %62 = load i64, ptr %16, align 8
  %63 = call i64 @prep_zero_mask(i64 noundef %61, i64 noundef %62, ptr noundef %10) #4
  store i64 %63, ptr %16, align 8
  %64 = load i64, ptr %16, align 8
  store i64 %64, ptr %16, align 8
  %65 = load i64, ptr %15, align 8
  %66 = load i64, ptr %16, align 8
  %67 = call i64 @zero_bytemask(i64 noundef %66) #4
  %68 = and i64 %65, %67
  %69 = load ptr, ptr %7, align 8
  %70 = load i64, ptr %12, align 8
  %71 = getelementptr inbounds i8, ptr %69, i64 %70
  store i64 %68, ptr %71, align 8
  %72 = load i64, ptr %12, align 8
  %73 = load i64, ptr %16, align 8
  %74 = call i1 @llvm.is.constant.i64(i64 %73)
  br i1 %74, label %75, label %80

75:                                               ; preds = %60
  %76 = load i64, ptr %16, align 8
  %77 = call i64 @llvm.cttz.i64(i64 %76, i1 true)
  %78 = trunc i64 %77 to i32
  %79 = sext i32 %78 to i64
  br label %85

80:                                               ; preds = %60
  %81 = load i64, ptr %16, align 8
  store i64 %81, ptr %4, align 8
  %82 = load i64, ptr %4, align 8
  %83 = call i64 asm "rep; bsf $1,$0", "=r,r,~{dirflag},~{fpsr},~{flags}"(i64 %82) #5, !srcloc !9
  store i64 %83, ptr %4, align 8
  %84 = load i64, ptr %4, align 8
  br label %85

85:                                               ; preds = %80, %75
  %86 = phi i64 [ %79, %75 ], [ %84, %80 ]
  %87 = lshr i64 %86, 3
  %88 = add i64 %72, %87
  store i64 %88, ptr %6, align 8
  br label %131

89:                                               ; preds = %49
  %90 = load i64, ptr %15, align 8
  %91 = load ptr, ptr %7, align 8
  %92 = load i64, ptr %12, align 8
  %93 = getelementptr inbounds i8, ptr %91, i64 %92
  store i64 %90, ptr %93, align 8
  %94 = load i64, ptr %12, align 8
  %95 = add i64 %94, 8
  store i64 %95, ptr %12, align 8
  %96 = load i64, ptr %9, align 8
  %97 = sub i64 %96, 8
  store i64 %97, ptr %9, align 8
  %98 = load i64, ptr %11, align 8
  %99 = sub i64 %98, 8
  store i64 %99, ptr %11, align 8
  br label %46, !llvm.loop !10

100:                                              ; preds = %46
  br label %101

101:                                              ; preds = %117, %100
  %102 = load i64, ptr %9, align 8
  %103 = icmp ne i64 %102, 0
  br i1 %103, label %104, label %122

104:                                              ; preds = %101
  %105 = load ptr, ptr %8, align 8
  %106 = load i64, ptr %12, align 8
  %107 = getelementptr inbounds i8, ptr %105, i64 %106
  %108 = load i8, ptr %107, align 1
  store i8 %108, ptr %17, align 1
  %109 = load i8, ptr %17, align 1
  %110 = load ptr, ptr %7, align 8
  %111 = load i64, ptr %12, align 8
  %112 = getelementptr inbounds i8, ptr %110, i64 %111
  store i8 %109, ptr %112, align 1
  %113 = load i8, ptr %17, align 1
  %114 = icmp ne i8 %113, 0
  br i1 %114, label %117, label %115

115:                                              ; preds = %104
  %116 = load i64, ptr %12, align 8
  store i64 %116, ptr %6, align 8
  br label %131

117:                                              ; preds = %104
  %118 = load i64, ptr %12, align 8
  %119 = add nsw i64 %118, 1
  store i64 %119, ptr %12, align 8
  %120 = load i64, ptr %9, align 8
  %121 = add i64 %120, -1
  store i64 %121, ptr %9, align 8
  br label %101, !llvm.loop !11

122:                                              ; preds = %101
  %123 = load i64, ptr %12, align 8
  %124 = icmp ne i64 %123, 0
  br i1 %124, label %125, label %130

125:                                              ; preds = %122
  %126 = load ptr, ptr %7, align 8
  %127 = load i64, ptr %12, align 8
  %128 = sub nsw i64 %127, 1
  %129 = getelementptr inbounds i8, ptr %126, i64 %128
  store i8 0, ptr %129, align 1
  br label %130

130:                                              ; preds = %125, %122
  store i64 -7, ptr %6, align 8
  br label %131

131:                                              ; preds = %130, %115, %85, %35
  %132 = load i64, ptr %6, align 8
  ret i64 %132
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

; Function Attrs: noinline nounwind optnone
define internal i64 @has_zero(i64 noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca i64, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  store i64 %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %8 = load i64, ptr %4, align 8
  %9 = load ptr, ptr %6, align 8
  %10 = getelementptr inbounds nuw %struct.word_at_a_time, ptr %9, i32 0, i32 0
  %11 = load i64, ptr %10, align 8
  %12 = sub i64 %8, %11
  %13 = load i64, ptr %4, align 8
  %14 = xor i64 %13, -1
  %15 = and i64 %12, %14
  %16 = load ptr, ptr %6, align 8
  %17 = getelementptr inbounds nuw %struct.word_at_a_time, ptr %16, i32 0, i32 1
  %18 = load i64, ptr %17, align 8
  %19 = and i64 %15, %18
  store i64 %19, ptr %7, align 8
  %20 = load i64, ptr %7, align 8
  %21 = load ptr, ptr %5, align 8
  store i64 %20, ptr %21, align 8
  %22 = load i64, ptr %7, align 8
  ret i64 %22
}

; Function Attrs: noinline nounwind optnone
define internal i64 @prep_zero_mask(i64 noundef %0, i64 noundef %1, ptr noundef %2) #0 {
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  %6 = alloca ptr, align 8
  store i64 %0, ptr %4, align 8
  store i64 %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load i64, ptr %5, align 8
  ret i64 %7
}

; Function Attrs: noinline nounwind optnone
define internal i64 @zero_bytemask(i64 noundef %0) #0 {
  %2 = alloca i64, align 8
  store i64 %0, ptr %2, align 8
  %3 = load i64, ptr %2, align 8
  %4 = sub i64 %3, 1
  %5 = load i64, ptr %2, align 8
  %6 = xor i64 %5, -1
  %7 = and i64 %4, %6
  store i64 %7, ptr %2, align 8
  %8 = load i64, ptr %2, align 8
  %9 = lshr i64 %8, 7
  ret i64 %9
}

; Function Attrs: convergent nocallback nofree nosync nounwind willreturn memory(none)
declare i1 @llvm.is.constant.i64(i64) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.cttz.i64(i64, i1 immarg) #3

; Function Attrs: noinline nounwind optnone
define dso_local ptr @stpcpy(ptr noalias noundef %0, ptr noalias noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  br label %5

5:                                                ; preds = %13, %2
  %6 = load ptr, ptr %4, align 8
  %7 = getelementptr inbounds nuw i8, ptr %6, i32 1
  store ptr %7, ptr %4, align 8
  %8 = load i8, ptr %6, align 1
  %9 = load ptr, ptr %3, align 8
  %10 = getelementptr inbounds nuw i8, ptr %9, i32 1
  store ptr %10, ptr %3, align 8
  store i8 %8, ptr %9, align 1
  %11 = sext i8 %8 to i32
  %12 = icmp ne i32 %11, 0
  br i1 %12, label %13, label %14

13:                                               ; preds = %5
  br label %5, !llvm.loop !12

14:                                               ; preds = %5
  %15 = load ptr, ptr %3, align 8
  %16 = getelementptr inbounds i8, ptr %15, i32 -1
  store ptr %16, ptr %3, align 8
  ret ptr %16
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @strcat(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  store ptr %6, ptr %5, align 8
  br label %7

7:                                                ; preds = %11, %2
  %8 = load ptr, ptr %3, align 8
  %9 = load i8, ptr %8, align 1
  %10 = icmp ne i8 %9, 0
  br i1 %10, label %11, label %14

11:                                               ; preds = %7
  %12 = load ptr, ptr %3, align 8
  %13 = getelementptr inbounds nuw i8, ptr %12, i32 1
  store ptr %13, ptr %3, align 8
  br label %7, !llvm.loop !13

14:                                               ; preds = %7
  br label %15

15:                                               ; preds = %23, %14
  %16 = load ptr, ptr %4, align 8
  %17 = getelementptr inbounds nuw i8, ptr %16, i32 1
  store ptr %17, ptr %4, align 8
  %18 = load i8, ptr %16, align 1
  %19 = load ptr, ptr %3, align 8
  %20 = getelementptr inbounds nuw i8, ptr %19, i32 1
  store ptr %20, ptr %3, align 8
  store i8 %18, ptr %19, align 1
  %21 = sext i8 %18 to i32
  %22 = icmp ne i32 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %15
  br label %15, !llvm.loop !14

24:                                               ; preds = %15
  %25 = load ptr, ptr %5, align 8
  ret ptr %25
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @strncat(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  %7 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %8 = load ptr, ptr %4, align 8
  store ptr %8, ptr %7, align 8
  %9 = load i64, ptr %6, align 8
  %10 = icmp ne i64 %9, 0
  br i1 %10, label %11, label %36

11:                                               ; preds = %3
  br label %12

12:                                               ; preds = %16, %11
  %13 = load ptr, ptr %4, align 8
  %14 = load i8, ptr %13, align 1
  %15 = icmp ne i8 %14, 0
  br i1 %15, label %16, label %19

16:                                               ; preds = %12
  %17 = load ptr, ptr %4, align 8
  %18 = getelementptr inbounds nuw i8, ptr %17, i32 1
  store ptr %18, ptr %4, align 8
  br label %12, !llvm.loop !15

19:                                               ; preds = %12
  br label %20

20:                                               ; preds = %34, %19
  %21 = load ptr, ptr %5, align 8
  %22 = getelementptr inbounds nuw i8, ptr %21, i32 1
  store ptr %22, ptr %5, align 8
  %23 = load i8, ptr %21, align 1
  %24 = load ptr, ptr %4, align 8
  %25 = getelementptr inbounds nuw i8, ptr %24, i32 1
  store ptr %25, ptr %4, align 8
  store i8 %23, ptr %24, align 1
  %26 = sext i8 %23 to i32
  %27 = icmp ne i32 %26, 0
  br i1 %27, label %28, label %35

28:                                               ; preds = %20
  %29 = load i64, ptr %6, align 8
  %30 = add i64 %29, -1
  store i64 %30, ptr %6, align 8
  %31 = icmp eq i64 %30, 0
  br i1 %31, label %32, label %34

32:                                               ; preds = %28
  %33 = load ptr, ptr %4, align 8
  store i8 0, ptr %33, align 1
  br label %35

34:                                               ; preds = %28
  br label %20, !llvm.loop !16

35:                                               ; preds = %32, %20
  br label %36

36:                                               ; preds = %35, %3
  %37 = load ptr, ptr %7, align 8
  ret ptr %37
}

; Function Attrs: noinline nounwind optnone
define dso_local i64 @strlcat(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  %7 = alloca i64, align 8
  %8 = alloca i64, align 8
  %9 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %10 = load ptr, ptr %4, align 8
  %11 = call i64 @strlen(ptr noundef %10) #4
  store i64 %11, ptr %7, align 8
  %12 = load ptr, ptr %5, align 8
  %13 = call i64 @strlen(ptr noundef %12) #4
  store i64 %13, ptr %8, align 8
  %14 = load i64, ptr %7, align 8
  %15 = load i64, ptr %8, align 8
  %16 = add i64 %14, %15
  store i64 %16, ptr %9, align 8
  br label %17

17:                                               ; preds = %3
  %18 = load i64, ptr %7, align 8
  %19 = load i64, ptr %6, align 8
  %20 = icmp uge i64 %18, %19
  %21 = xor i1 %20, true
  %22 = xor i1 %21, true
  %23 = zext i1 %22 to i32
  %24 = sext i32 %23 to i64
  %25 = icmp ne i64 %24, 0
  br i1 %25, label %26, label %31

26:                                               ; preds = %17
  br label %27

27:                                               ; preds = %26
  br label %28

28:                                               ; preds = %27
  br label %29

29:                                               ; preds = %28
  call void asm sideeffect ".byte 0x0f, 0x0b", "~{dirflag},~{fpsr},~{flags}"() #6, !srcloc !17
  unreachable

30:                                               ; No predecessors!
  br label %31

31:                                               ; preds = %30, %17
  br label %32

32:                                               ; preds = %31
  %33 = load i64, ptr %7, align 8
  %34 = load ptr, ptr %4, align 8
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 %33
  store ptr %35, ptr %4, align 8
  %36 = load i64, ptr %7, align 8
  %37 = load i64, ptr %6, align 8
  %38 = sub i64 %37, %36
  store i64 %38, ptr %6, align 8
  %39 = load i64, ptr %8, align 8
  %40 = load i64, ptr %6, align 8
  %41 = icmp uge i64 %39, %40
  br i1 %41, label %42, label %45

42:                                               ; preds = %32
  %43 = load i64, ptr %6, align 8
  %44 = sub i64 %43, 1
  store i64 %44, ptr %8, align 8
  br label %45

45:                                               ; preds = %42, %32
  %46 = load ptr, ptr %4, align 8
  %47 = load ptr, ptr %5, align 8
  %48 = load i64, ptr %8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %46, ptr align 1 %47, i64 %48, i1 false)
  %49 = load ptr, ptr %4, align 8
  %50 = load i64, ptr %8, align 8
  %51 = getelementptr inbounds nuw i8, ptr %49, i64 %50
  store i8 0, ptr %51, align 1
  %52 = load i64, ptr %9, align 8
  ret i64 %52
}

; Function Attrs: noinline nounwind optnone
define dso_local i64 @strlen(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %4 = load ptr, ptr %2, align 8
  store ptr %4, ptr %3, align 8
  br label %5

5:                                                ; preds = %11, %1
  %6 = load ptr, ptr %3, align 8
  %7 = load i8, ptr %6, align 1
  %8 = sext i8 %7 to i32
  %9 = icmp ne i32 %8, 0
  br i1 %9, label %10, label %14

10:                                               ; preds = %5
  br label %11

11:                                               ; preds = %10
  %12 = load ptr, ptr %3, align 8
  %13 = getelementptr inbounds nuw i8, ptr %12, i32 1
  store ptr %13, ptr %3, align 8
  br label %5, !llvm.loop !18

14:                                               ; preds = %5
  %15 = load ptr, ptr %3, align 8
  %16 = load ptr, ptr %2, align 8
  %17 = ptrtoint ptr %15 to i64
  %18 = ptrtoint ptr %16 to i64
  %19 = sub i64 %17, %18
  ret i64 %19
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @strcmp(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i8, align 1
  %7 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  br label %8

8:                                                ; preds = %2, %32
  %9 = load ptr, ptr %4, align 8
  %10 = getelementptr inbounds nuw i8, ptr %9, i32 1
  store ptr %10, ptr %4, align 8
  %11 = load i8, ptr %9, align 1
  store i8 %11, ptr %6, align 1
  %12 = load ptr, ptr %5, align 8
  %13 = getelementptr inbounds nuw i8, ptr %12, i32 1
  store ptr %13, ptr %5, align 8
  %14 = load i8, ptr %12, align 1
  store i8 %14, ptr %7, align 1
  %15 = load i8, ptr %6, align 1
  %16 = zext i8 %15 to i32
  %17 = load i8, ptr %7, align 1
  %18 = zext i8 %17 to i32
  %19 = icmp ne i32 %16, %18
  br i1 %19, label %20, label %28

20:                                               ; preds = %8
  %21 = load i8, ptr %6, align 1
  %22 = zext i8 %21 to i32
  %23 = load i8, ptr %7, align 1
  %24 = zext i8 %23 to i32
  %25 = icmp slt i32 %22, %24
  %26 = zext i1 %25 to i64
  %27 = select i1 %25, i32 -1, i32 1
  store i32 %27, ptr %3, align 4
  br label %34

28:                                               ; preds = %8
  %29 = load i8, ptr %6, align 1
  %30 = icmp ne i8 %29, 0
  br i1 %30, label %32, label %31

31:                                               ; preds = %28
  br label %33

32:                                               ; preds = %28
  br label %8

33:                                               ; preds = %31
  store i32 0, ptr %3, align 4
  br label %34

34:                                               ; preds = %33, %20
  %35 = load i32, ptr %3, align 4
  ret i32 %35
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @strncmp(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca i8, align 1
  %9 = alloca i8, align 1
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store i64 %2, ptr %7, align 8
  br label %10

10:                                               ; preds = %37, %3
  %11 = load i64, ptr %7, align 8
  %12 = icmp ne i64 %11, 0
  br i1 %12, label %13, label %40

13:                                               ; preds = %10
  %14 = load ptr, ptr %5, align 8
  %15 = getelementptr inbounds nuw i8, ptr %14, i32 1
  store ptr %15, ptr %5, align 8
  %16 = load i8, ptr %14, align 1
  store i8 %16, ptr %8, align 1
  %17 = load ptr, ptr %6, align 8
  %18 = getelementptr inbounds nuw i8, ptr %17, i32 1
  store ptr %18, ptr %6, align 8
  %19 = load i8, ptr %17, align 1
  store i8 %19, ptr %9, align 1
  %20 = load i8, ptr %8, align 1
  %21 = zext i8 %20 to i32
  %22 = load i8, ptr %9, align 1
  %23 = zext i8 %22 to i32
  %24 = icmp ne i32 %21, %23
  br i1 %24, label %25, label %33

25:                                               ; preds = %13
  %26 = load i8, ptr %8, align 1
  %27 = zext i8 %26 to i32
  %28 = load i8, ptr %9, align 1
  %29 = zext i8 %28 to i32
  %30 = icmp slt i32 %27, %29
  %31 = zext i1 %30 to i64
  %32 = select i1 %30, i32 -1, i32 1
  store i32 %32, ptr %4, align 4
  br label %41

33:                                               ; preds = %13
  %34 = load i8, ptr %8, align 1
  %35 = icmp ne i8 %34, 0
  br i1 %35, label %37, label %36

36:                                               ; preds = %33
  br label %40

37:                                               ; preds = %33
  %38 = load i64, ptr %7, align 8
  %39 = add i64 %38, -1
  store i64 %39, ptr %7, align 8
  br label %10, !llvm.loop !19

40:                                               ; preds = %36, %10
  store i32 0, ptr %4, align 4
  br label %41

41:                                               ; preds = %40, %25
  %42 = load i32, ptr %4, align 4
  ret i32 %42
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @strchr(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  br label %6

6:                                                ; preds = %21, %2
  %7 = load ptr, ptr %4, align 8
  %8 = load i8, ptr %7, align 1
  %9 = sext i8 %8 to i32
  %10 = load i32, ptr %5, align 4
  %11 = trunc i32 %10 to i8
  %12 = sext i8 %11 to i32
  %13 = icmp ne i32 %9, %12
  br i1 %13, label %14, label %24

14:                                               ; preds = %6
  %15 = load ptr, ptr %4, align 8
  %16 = load i8, ptr %15, align 1
  %17 = sext i8 %16 to i32
  %18 = icmp eq i32 %17, 0
  br i1 %18, label %19, label %20

19:                                               ; preds = %14
  store ptr null, ptr %3, align 8
  br label %26

20:                                               ; preds = %14
  br label %21

21:                                               ; preds = %20
  %22 = load ptr, ptr %4, align 8
  %23 = getelementptr inbounds nuw i8, ptr %22, i32 1
  store ptr %23, ptr %4, align 8
  br label %6, !llvm.loop !20

24:                                               ; preds = %6
  %25 = load ptr, ptr %4, align 8
  store ptr %25, ptr %3, align 8
  br label %26

26:                                               ; preds = %24, %19
  %27 = load ptr, ptr %3, align 8
  ret ptr %27
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @strchrnul(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  br label %5

5:                                                ; preds = %20, %2
  %6 = load ptr, ptr %3, align 8
  %7 = load i8, ptr %6, align 1
  %8 = sext i8 %7 to i32
  %9 = icmp ne i32 %8, 0
  br i1 %9, label %10, label %18

10:                                               ; preds = %5
  %11 = load ptr, ptr %3, align 8
  %12 = load i8, ptr %11, align 1
  %13 = sext i8 %12 to i32
  %14 = load i32, ptr %4, align 4
  %15 = trunc i32 %14 to i8
  %16 = sext i8 %15 to i32
  %17 = icmp ne i32 %13, %16
  br label %18

18:                                               ; preds = %10, %5
  %19 = phi i1 [ false, %5 ], [ %17, %10 ]
  br i1 %19, label %20, label %23

20:                                               ; preds = %18
  %21 = load ptr, ptr %3, align 8
  %22 = getelementptr inbounds nuw i8, ptr %21, i32 1
  store ptr %22, ptr %3, align 8
  br label %5, !llvm.loop !21

23:                                               ; preds = %18
  %24 = load ptr, ptr %3, align 8
  ret ptr %24
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @strnchrnul(ptr noundef %0, i64 noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store i64 %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  br label %7

7:                                                ; preds = %26, %3
  %8 = load i64, ptr %5, align 8
  %9 = add i64 %8, -1
  store i64 %9, ptr %5, align 8
  %10 = icmp ne i64 %8, 0
  br i1 %10, label %11, label %24

11:                                               ; preds = %7
  %12 = load ptr, ptr %4, align 8
  %13 = load i8, ptr %12, align 1
  %14 = sext i8 %13 to i32
  %15 = icmp ne i32 %14, 0
  br i1 %15, label %16, label %24

16:                                               ; preds = %11
  %17 = load ptr, ptr %4, align 8
  %18 = load i8, ptr %17, align 1
  %19 = sext i8 %18 to i32
  %20 = load i32, ptr %6, align 4
  %21 = trunc i32 %20 to i8
  %22 = sext i8 %21 to i32
  %23 = icmp ne i32 %19, %22
  br label %24

24:                                               ; preds = %16, %11, %7
  %25 = phi i1 [ false, %11 ], [ false, %7 ], [ %23, %16 ]
  br i1 %25, label %26, label %29

26:                                               ; preds = %24
  %27 = load ptr, ptr %4, align 8
  %28 = getelementptr inbounds nuw i8, ptr %27, i32 1
  store ptr %28, ptr %4, align 8
  br label %7, !llvm.loop !22

29:                                               ; preds = %24
  %30 = load ptr, ptr %4, align 8
  ret ptr %30
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @strrchr(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  store ptr null, ptr %5, align 8
  br label %6

6:                                                ; preds = %17, %2
  %7 = load ptr, ptr %3, align 8
  %8 = load i8, ptr %7, align 1
  %9 = sext i8 %8 to i32
  %10 = load i32, ptr %4, align 4
  %11 = trunc i32 %10 to i8
  %12 = sext i8 %11 to i32
  %13 = icmp eq i32 %9, %12
  br i1 %13, label %14, label %16

14:                                               ; preds = %6
  %15 = load ptr, ptr %3, align 8
  store ptr %15, ptr %5, align 8
  br label %16

16:                                               ; preds = %14, %6
  br label %17

17:                                               ; preds = %16
  %18 = load ptr, ptr %3, align 8
  %19 = getelementptr inbounds nuw i8, ptr %18, i32 1
  store ptr %19, ptr %3, align 8
  %20 = load i8, ptr %18, align 1
  %21 = icmp ne i8 %20, 0
  br i1 %21, label %6, label %22, !llvm.loop !23

22:                                               ; preds = %17
  %23 = load ptr, ptr %5, align 8
  ret ptr %23
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @strnchr(ptr noundef %0, i64 noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  %7 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i64 %1, ptr %6, align 8
  store i32 %2, ptr %7, align 4
  br label %8

8:                                                ; preds = %29, %3
  %9 = load i64, ptr %6, align 8
  %10 = add i64 %9, -1
  store i64 %10, ptr %6, align 8
  %11 = icmp ne i64 %9, 0
  br i1 %11, label %12, label %30

12:                                               ; preds = %8
  %13 = load ptr, ptr %5, align 8
  %14 = load i8, ptr %13, align 1
  %15 = sext i8 %14 to i32
  %16 = load i32, ptr %7, align 4
  %17 = trunc i32 %16 to i8
  %18 = sext i8 %17 to i32
  %19 = icmp eq i32 %15, %18
  br i1 %19, label %20, label %22

20:                                               ; preds = %12
  %21 = load ptr, ptr %5, align 8
  store ptr %21, ptr %4, align 8
  br label %31

22:                                               ; preds = %12
  %23 = load ptr, ptr %5, align 8
  %24 = getelementptr inbounds nuw i8, ptr %23, i32 1
  store ptr %24, ptr %5, align 8
  %25 = load i8, ptr %23, align 1
  %26 = sext i8 %25 to i32
  %27 = icmp eq i32 %26, 0
  br i1 %27, label %28, label %29

28:                                               ; preds = %22
  br label %30

29:                                               ; preds = %22
  br label %8, !llvm.loop !24

30:                                               ; preds = %28, %8
  store ptr null, ptr %4, align 8
  br label %31

31:                                               ; preds = %30, %20
  %32 = load ptr, ptr %4, align 8
  ret ptr %32
}

; Function Attrs: noinline nounwind optnone
define dso_local i64 @strnlen(ptr noundef %0, i64 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  store ptr %6, ptr %5, align 8
  br label %7

7:                                                ; preds = %19, %2
  %8 = load i64, ptr %4, align 8
  %9 = add i64 %8, -1
  store i64 %9, ptr %4, align 8
  %10 = icmp ne i64 %8, 0
  br i1 %10, label %11, label %16

11:                                               ; preds = %7
  %12 = load ptr, ptr %5, align 8
  %13 = load i8, ptr %12, align 1
  %14 = sext i8 %13 to i32
  %15 = icmp ne i32 %14, 0
  br label %16

16:                                               ; preds = %11, %7
  %17 = phi i1 [ false, %7 ], [ %15, %11 ]
  br i1 %17, label %18, label %22

18:                                               ; preds = %16
  br label %19

19:                                               ; preds = %18
  %20 = load ptr, ptr %5, align 8
  %21 = getelementptr inbounds nuw i8, ptr %20, i32 1
  store ptr %21, ptr %5, align 8
  br label %7, !llvm.loop !25

22:                                               ; preds = %16
  %23 = load ptr, ptr %5, align 8
  %24 = load ptr, ptr %3, align 8
  %25 = ptrtoint ptr %23 to i64
  %26 = ptrtoint ptr %24 to i64
  %27 = sub i64 %25, %26
  ret i64 %27
}

; Function Attrs: noinline nounwind optnone
define dso_local i64 @strspn(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  store ptr %6, ptr %5, align 8
  br label %7

7:                                                ; preds = %21, %2
  %8 = load ptr, ptr %5, align 8
  %9 = load i8, ptr %8, align 1
  %10 = sext i8 %9 to i32
  %11 = icmp ne i32 %10, 0
  br i1 %11, label %12, label %24

12:                                               ; preds = %7
  %13 = load ptr, ptr %4, align 8
  %14 = load ptr, ptr %5, align 8
  %15 = load i8, ptr %14, align 1
  %16 = sext i8 %15 to i32
  %17 = call ptr @strchr(ptr noundef %13, i32 noundef %16) #4
  %18 = icmp ne ptr %17, null
  br i1 %18, label %20, label %19

19:                                               ; preds = %12
  br label %24

20:                                               ; preds = %12
  br label %21

21:                                               ; preds = %20
  %22 = load ptr, ptr %5, align 8
  %23 = getelementptr inbounds nuw i8, ptr %22, i32 1
  store ptr %23, ptr %5, align 8
  br label %7, !llvm.loop !26

24:                                               ; preds = %19, %7
  %25 = load ptr, ptr %5, align 8
  %26 = load ptr, ptr %3, align 8
  %27 = ptrtoint ptr %25 to i64
  %28 = ptrtoint ptr %26 to i64
  %29 = sub i64 %27, %28
  ret i64 %29
}

; Function Attrs: noinline nounwind optnone
define dso_local i64 @strcspn(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  store ptr %6, ptr %5, align 8
  br label %7

7:                                                ; preds = %21, %2
  %8 = load ptr, ptr %5, align 8
  %9 = load i8, ptr %8, align 1
  %10 = sext i8 %9 to i32
  %11 = icmp ne i32 %10, 0
  br i1 %11, label %12, label %24

12:                                               ; preds = %7
  %13 = load ptr, ptr %4, align 8
  %14 = load ptr, ptr %5, align 8
  %15 = load i8, ptr %14, align 1
  %16 = sext i8 %15 to i32
  %17 = call ptr @strchr(ptr noundef %13, i32 noundef %16) #4
  %18 = icmp ne ptr %17, null
  br i1 %18, label %19, label %20

19:                                               ; preds = %12
  br label %24

20:                                               ; preds = %12
  br label %21

21:                                               ; preds = %20
  %22 = load ptr, ptr %5, align 8
  %23 = getelementptr inbounds nuw i8, ptr %22, i32 1
  store ptr %23, ptr %5, align 8
  br label %7, !llvm.loop !27

24:                                               ; preds = %19, %7
  %25 = load ptr, ptr %5, align 8
  %26 = load ptr, ptr %3, align 8
  %27 = ptrtoint ptr %25 to i64
  %28 = ptrtoint ptr %26 to i64
  %29 = sub i64 %27, %28
  ret i64 %29
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @strpbrk(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %7 = load ptr, ptr %4, align 8
  store ptr %7, ptr %6, align 8
  br label %8

8:                                                ; preds = %23, %2
  %9 = load ptr, ptr %6, align 8
  %10 = load i8, ptr %9, align 1
  %11 = sext i8 %10 to i32
  %12 = icmp ne i32 %11, 0
  br i1 %12, label %13, label %26

13:                                               ; preds = %8
  %14 = load ptr, ptr %5, align 8
  %15 = load ptr, ptr %6, align 8
  %16 = load i8, ptr %15, align 1
  %17 = sext i8 %16 to i32
  %18 = call ptr @strchr(ptr noundef %14, i32 noundef %17) #4
  %19 = icmp ne ptr %18, null
  br i1 %19, label %20, label %22

20:                                               ; preds = %13
  %21 = load ptr, ptr %6, align 8
  store ptr %21, ptr %3, align 8
  br label %27

22:                                               ; preds = %13
  br label %23

23:                                               ; preds = %22
  %24 = load ptr, ptr %6, align 8
  %25 = getelementptr inbounds nuw i8, ptr %24, i32 1
  store ptr %25, ptr %6, align 8
  br label %8, !llvm.loop !28

26:                                               ; preds = %8
  store ptr null, ptr %3, align 8
  br label %27

27:                                               ; preds = %26, %20
  %28 = load ptr, ptr %3, align 8
  ret ptr %28
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @strsep(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = load ptr, ptr %8, align 8
  store ptr %9, ptr %6, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %2
  store ptr null, ptr %3, align 8
  br label %26

13:                                               ; preds = %2
  %14 = load ptr, ptr %6, align 8
  %15 = load ptr, ptr %5, align 8
  %16 = call ptr @strpbrk(ptr noundef %14, ptr noundef %15) #4
  store ptr %16, ptr %7, align 8
  %17 = load ptr, ptr %7, align 8
  %18 = icmp ne ptr %17, null
  br i1 %18, label %19, label %22

19:                                               ; preds = %13
  %20 = load ptr, ptr %7, align 8
  %21 = getelementptr inbounds nuw i8, ptr %20, i32 1
  store ptr %21, ptr %7, align 8
  store i8 0, ptr %20, align 1
  br label %22

22:                                               ; preds = %19, %13
  %23 = load ptr, ptr %7, align 8
  %24 = load ptr, ptr %4, align 8
  store ptr %23, ptr %24, align 8
  %25 = load ptr, ptr %6, align 8
  store ptr %25, ptr %3, align 8
  br label %26

26:                                               ; preds = %22, %12
  %27 = load ptr, ptr %3, align 8
  ret ptr %27
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @memcmp(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  store i32 0, ptr %9, align 4
  %10 = load ptr, ptr %4, align 8
  store ptr %10, ptr %7, align 8
  %11 = load ptr, ptr %5, align 8
  store ptr %11, ptr %8, align 8
  br label %12

12:                                               ; preds = %26, %3
  %13 = load i64, ptr %6, align 8
  %14 = icmp ult i64 0, %13
  br i1 %14, label %15, label %33

15:                                               ; preds = %12
  %16 = load ptr, ptr %7, align 8
  %17 = load i8, ptr %16, align 1
  %18 = zext i8 %17 to i32
  %19 = load ptr, ptr %8, align 8
  %20 = load i8, ptr %19, align 1
  %21 = zext i8 %20 to i32
  %22 = sub nsw i32 %18, %21
  store i32 %22, ptr %9, align 4
  %23 = icmp ne i32 %22, 0
  br i1 %23, label %24, label %25

24:                                               ; preds = %15
  br label %33

25:                                               ; preds = %15
  br label %26

26:                                               ; preds = %25
  %27 = load ptr, ptr %7, align 8
  %28 = getelementptr inbounds nuw i8, ptr %27, i32 1
  store ptr %28, ptr %7, align 8
  %29 = load ptr, ptr %8, align 8
  %30 = getelementptr inbounds nuw i8, ptr %29, i32 1
  store ptr %30, ptr %8, align 8
  %31 = load i64, ptr %6, align 8
  %32 = add i64 %31, -1
  store i64 %32, ptr %6, align 8
  br label %12, !llvm.loop !29

33:                                               ; preds = %24, %12
  %34 = load i32, ptr %9, align 4
  ret i32 %34
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @bcmp(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = load i64, ptr %6, align 8
  %10 = call i32 @memcmp(ptr noundef %7, ptr noundef %8, i64 noundef %9) #4
  ret i32 %10
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @memscan(ptr noundef %0, i32 noundef %1, i64 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i64, align 8
  %8 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store i64 %2, ptr %7, align 8
  %9 = load ptr, ptr %5, align 8
  store ptr %9, ptr %8, align 8
  br label %10

10:                                               ; preds = %23, %3
  %11 = load i64, ptr %7, align 8
  %12 = icmp ne i64 %11, 0
  br i1 %12, label %13, label %28

13:                                               ; preds = %10
  %14 = load ptr, ptr %8, align 8
  %15 = load i8, ptr %14, align 1
  %16 = zext i8 %15 to i32
  %17 = load i32, ptr %6, align 4
  %18 = trunc i32 %17 to i8
  %19 = zext i8 %18 to i32
  %20 = icmp eq i32 %16, %19
  br i1 %20, label %21, label %23

21:                                               ; preds = %13
  %22 = load ptr, ptr %8, align 8
  store ptr %22, ptr %4, align 8
  br label %30

23:                                               ; preds = %13
  %24 = load ptr, ptr %8, align 8
  %25 = getelementptr inbounds nuw i8, ptr %24, i32 1
  store ptr %25, ptr %8, align 8
  %26 = load i64, ptr %7, align 8
  %27 = add i64 %26, -1
  store i64 %27, ptr %7, align 8
  br label %10, !llvm.loop !30

28:                                               ; preds = %10
  %29 = load ptr, ptr %8, align 8
  store ptr %29, ptr %4, align 8
  br label %30

30:                                               ; preds = %28, %21
  %31 = load ptr, ptr %4, align 8
  ret ptr %31
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @strstr(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  %7 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = call i64 @strlen(ptr noundef %8) #4
  store i64 %9, ptr %7, align 8
  %10 = load i64, ptr %7, align 8
  %11 = icmp ne i64 %10, 0
  br i1 %11, label %14, label %12

12:                                               ; preds = %2
  %13 = load ptr, ptr %4, align 8
  store ptr %13, ptr %3, align 8
  br label %35

14:                                               ; preds = %2
  %15 = load ptr, ptr %4, align 8
  %16 = call i64 @strlen(ptr noundef %15) #4
  store i64 %16, ptr %6, align 8
  br label %17

17:                                               ; preds = %31, %14
  %18 = load i64, ptr %6, align 8
  %19 = load i64, ptr %7, align 8
  %20 = icmp uge i64 %18, %19
  br i1 %20, label %21, label %34

21:                                               ; preds = %17
  %22 = load i64, ptr %6, align 8
  %23 = add i64 %22, -1
  store i64 %23, ptr %6, align 8
  %24 = load ptr, ptr %4, align 8
  %25 = load ptr, ptr %5, align 8
  %26 = load i64, ptr %7, align 8
  %27 = call i32 @memcmp(ptr noundef %24, ptr noundef %25, i64 noundef %26) #4
  %28 = icmp ne i32 %27, 0
  br i1 %28, label %31, label %29

29:                                               ; preds = %21
  %30 = load ptr, ptr %4, align 8
  store ptr %30, ptr %3, align 8
  br label %35

31:                                               ; preds = %21
  %32 = load ptr, ptr %4, align 8
  %33 = getelementptr inbounds nuw i8, ptr %32, i32 1
  store ptr %33, ptr %4, align 8
  br label %17, !llvm.loop !31

34:                                               ; preds = %17
  store ptr null, ptr %3, align 8
  br label %35

35:                                               ; preds = %34, %29, %12
  %36 = load ptr, ptr %3, align 8
  ret ptr %36
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @strnstr(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca i64, align 8
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store i64 %2, ptr %7, align 8
  %9 = load ptr, ptr %6, align 8
  %10 = call i64 @strlen(ptr noundef %9) #4
  store i64 %10, ptr %8, align 8
  %11 = load i64, ptr %8, align 8
  %12 = icmp ne i64 %11, 0
  br i1 %12, label %15, label %13

13:                                               ; preds = %3
  %14 = load ptr, ptr %5, align 8
  store ptr %14, ptr %4, align 8
  br label %34

15:                                               ; preds = %3
  br label %16

16:                                               ; preds = %30, %15
  %17 = load i64, ptr %7, align 8
  %18 = load i64, ptr %8, align 8
  %19 = icmp uge i64 %17, %18
  br i1 %19, label %20, label %33

20:                                               ; preds = %16
  %21 = load i64, ptr %7, align 8
  %22 = add i64 %21, -1
  store i64 %22, ptr %7, align 8
  %23 = load ptr, ptr %5, align 8
  %24 = load ptr, ptr %6, align 8
  %25 = load i64, ptr %8, align 8
  %26 = call i32 @memcmp(ptr noundef %23, ptr noundef %24, i64 noundef %25) #4
  %27 = icmp ne i32 %26, 0
  br i1 %27, label %30, label %28

28:                                               ; preds = %20
  %29 = load ptr, ptr %5, align 8
  store ptr %29, ptr %4, align 8
  br label %34

30:                                               ; preds = %20
  %31 = load ptr, ptr %5, align 8
  %32 = getelementptr inbounds nuw i8, ptr %31, i32 1
  store ptr %32, ptr %5, align 8
  br label %16, !llvm.loop !32

33:                                               ; preds = %16
  store ptr null, ptr %4, align 8
  br label %34

34:                                               ; preds = %33, %28, %13
  %35 = load ptr, ptr %4, align 8
  ret ptr %35
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @memchr(ptr noundef %0, i32 noundef %1, i64 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i64, align 8
  %8 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store i64 %2, ptr %7, align 8
  %9 = load ptr, ptr %5, align 8
  store ptr %9, ptr %8, align 8
  br label %10

10:                                               ; preds = %26, %3
  %11 = load i64, ptr %7, align 8
  %12 = add i64 %11, -1
  store i64 %12, ptr %7, align 8
  %13 = icmp ne i64 %11, 0
  br i1 %13, label %14, label %27

14:                                               ; preds = %10
  %15 = load i32, ptr %6, align 4
  %16 = trunc i32 %15 to i8
  %17 = zext i8 %16 to i32
  %18 = load ptr, ptr %8, align 8
  %19 = getelementptr inbounds nuw i8, ptr %18, i32 1
  store ptr %19, ptr %8, align 8
  %20 = load i8, ptr %18, align 1
  %21 = zext i8 %20 to i32
  %22 = icmp eq i32 %17, %21
  br i1 %22, label %23, label %26

23:                                               ; preds = %14
  %24 = load ptr, ptr %8, align 8
  %25 = getelementptr inbounds i8, ptr %24, i64 -1
  store ptr %25, ptr %4, align 8
  br label %28

26:                                               ; preds = %14
  br label %10, !llvm.loop !33

27:                                               ; preds = %10
  store ptr null, ptr %4, align 8
  br label %28

28:                                               ; preds = %27, %23
  %29 = load ptr, ptr %4, align 8
  ret ptr %29
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @memchr_inv(ptr noundef %0, i32 noundef %1, i64 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i64, align 8
  %8 = alloca i8, align 1
  %9 = alloca i64, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store i64 %2, ptr %7, align 8
  %13 = load i32, ptr %6, align 4
  %14 = trunc i32 %13 to i8
  store i8 %14, ptr %8, align 1
  %15 = load i64, ptr %7, align 8
  %16 = icmp ule i64 %15, 16
  br i1 %16, label %17, label %23

17:                                               ; preds = %3
  %18 = load ptr, ptr %5, align 8
  %19 = load i8, ptr %8, align 1
  %20 = load i64, ptr %7, align 8
  %21 = trunc i64 %20 to i32
  %22 = call ptr @check_bytes8(ptr noundef %18, i8 noundef zeroext %19, i32 noundef %21) #4
  store ptr %22, ptr %4, align 8
  br label %92

23:                                               ; preds = %3
  %24 = load i8, ptr %8, align 1
  %25 = zext i8 %24 to i64
  store i64 %25, ptr %9, align 8
  %26 = load i64, ptr %9, align 8
  %27 = shl i64 %26, 8
  %28 = load i64, ptr %9, align 8
  %29 = or i64 %28, %27
  store i64 %29, ptr %9, align 8
  %30 = load i64, ptr %9, align 8
  %31 = shl i64 %30, 16
  %32 = load i64, ptr %9, align 8
  %33 = or i64 %32, %31
  store i64 %33, ptr %9, align 8
  %34 = load i64, ptr %9, align 8
  %35 = shl i64 %34, 32
  %36 = load i64, ptr %9, align 8
  %37 = or i64 %36, %35
  store i64 %37, ptr %9, align 8
  %38 = load ptr, ptr %5, align 8
  %39 = ptrtoint ptr %38 to i64
  %40 = urem i64 %39, 8
  %41 = trunc i64 %40 to i32
  store i32 %41, ptr %11, align 4
  %42 = load i32, ptr %11, align 4
  %43 = icmp ne i32 %42, 0
  br i1 %43, label %44, label %64

44:                                               ; preds = %23
  %45 = load i32, ptr %11, align 4
  %46 = sub i32 8, %45
  store i32 %46, ptr %11, align 4
  %47 = load ptr, ptr %5, align 8
  %48 = load i8, ptr %8, align 1
  %49 = load i32, ptr %11, align 4
  %50 = call ptr @check_bytes8(ptr noundef %47, i8 noundef zeroext %48, i32 noundef %49) #4
  store ptr %50, ptr %12, align 8
  %51 = load ptr, ptr %12, align 8
  %52 = icmp ne ptr %51, null
  br i1 %52, label %53, label %55

53:                                               ; preds = %44
  %54 = load ptr, ptr %12, align 8
  store ptr %54, ptr %4, align 8
  br label %92

55:                                               ; preds = %44
  %56 = load i32, ptr %11, align 4
  %57 = load ptr, ptr %5, align 8
  %58 = zext i32 %56 to i64
  %59 = getelementptr inbounds nuw i8, ptr %57, i64 %58
  store ptr %59, ptr %5, align 8
  %60 = load i32, ptr %11, align 4
  %61 = zext i32 %60 to i64
  %62 = load i64, ptr %7, align 8
  %63 = sub i64 %62, %61
  store i64 %63, ptr %7, align 8
  br label %64

64:                                               ; preds = %55, %23
  %65 = load i64, ptr %7, align 8
  %66 = udiv i64 %65, 8
  %67 = trunc i64 %66 to i32
  store i32 %67, ptr %10, align 4
  br label %68

68:                                               ; preds = %80, %64
  %69 = load i32, ptr %10, align 4
  %70 = icmp ne i32 %69, 0
  br i1 %70, label %71, label %85

71:                                               ; preds = %68
  %72 = load ptr, ptr %5, align 8
  %73 = load i64, ptr %72, align 8
  %74 = load i64, ptr %9, align 8
  %75 = icmp ne i64 %73, %74
  br i1 %75, label %76, label %80

76:                                               ; preds = %71
  %77 = load ptr, ptr %5, align 8
  %78 = load i8, ptr %8, align 1
  %79 = call ptr @check_bytes8(ptr noundef %77, i8 noundef zeroext %78, i32 noundef 8) #4
  store ptr %79, ptr %4, align 8
  br label %92

80:                                               ; preds = %71
  %81 = load ptr, ptr %5, align 8
  %82 = getelementptr inbounds i8, ptr %81, i64 8
  store ptr %82, ptr %5, align 8
  %83 = load i32, ptr %10, align 4
  %84 = add i32 %83, -1
  store i32 %84, ptr %10, align 4
  br label %68, !llvm.loop !34

85:                                               ; preds = %68
  %86 = load ptr, ptr %5, align 8
  %87 = load i8, ptr %8, align 1
  %88 = load i64, ptr %7, align 8
  %89 = urem i64 %88, 8
  %90 = trunc i64 %89 to i32
  %91 = call ptr @check_bytes8(ptr noundef %86, i8 noundef zeroext %87, i32 noundef %90) #4
  store ptr %91, ptr %4, align 8
  br label %92

92:                                               ; preds = %85, %76, %53, %17
  %93 = load ptr, ptr %4, align 8
  ret ptr %93
}

; Function Attrs: noinline nounwind optnone
define internal ptr @check_bytes8(ptr noundef %0, i8 noundef zeroext %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i8, align 1
  %7 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i8 %1, ptr %6, align 1
  store i32 %2, ptr %7, align 4
  br label %8

8:                                                ; preds = %20, %3
  %9 = load i32, ptr %7, align 4
  %10 = icmp ne i32 %9, 0
  br i1 %10, label %11, label %25

11:                                               ; preds = %8
  %12 = load ptr, ptr %5, align 8
  %13 = load i8, ptr %12, align 1
  %14 = zext i8 %13 to i32
  %15 = load i8, ptr %6, align 1
  %16 = zext i8 %15 to i32
  %17 = icmp ne i32 %14, %16
  br i1 %17, label %18, label %20

18:                                               ; preds = %11
  %19 = load ptr, ptr %5, align 8
  store ptr %19, ptr %4, align 8
  br label %26

20:                                               ; preds = %11
  %21 = load ptr, ptr %5, align 8
  %22 = getelementptr inbounds nuw i8, ptr %21, i32 1
  store ptr %22, ptr %5, align 8
  %23 = load i32, ptr %7, align 4
  %24 = add i32 %23, -1
  store i32 %24, ptr %7, align 4
  br label %8, !llvm.loop !35

25:                                               ; preds = %8
  store ptr null, ptr %4, align 8
  br label %26

26:                                               ; preds = %25, %18
  %27 = load ptr, ptr %4, align 8
  ret ptr %27
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @kasan_check_read(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  ret i1 true
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { convergent nocallback nofree nosync nounwind willreturn memory(none) }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nobuiltin "no-builtins" }
attributes #5 = { nounwind memory(none) }
attributes #6 = { nounwind }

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
!9 = !{i64 1069763}
!10 = distinct !{!10, !5}
!11 = distinct !{!11, !5}
!12 = distinct !{!12, !5}
!13 = distinct !{!13, !5}
!14 = distinct !{!14, !5}
!15 = distinct !{!15, !5}
!16 = distinct !{!16, !5}
!17 = !{i64 2148669983}
!18 = distinct !{!18, !5}
!19 = distinct !{!19, !5}
!20 = distinct !{!20, !5}
!21 = distinct !{!21, !5}
!22 = distinct !{!22, !5}
!23 = distinct !{!23, !5}
!24 = distinct !{!24, !5}
!25 = distinct !{!25, !5}
!26 = distinct !{!26, !5}
!27 = distinct !{!27, !5}
!28 = distinct !{!28, !5}
!29 = distinct !{!29, !5}
!30 = distinct !{!30, !5}
!31 = distinct !{!31, !5}
!32 = distinct !{!32, !5}
!33 = distinct !{!33, !5}
!34 = distinct !{!34, !5}
!35 = distinct !{!35, !5}
