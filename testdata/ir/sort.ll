; ModuleID = 'linux-6.12/lib/sort.c'
source_filename = "linux-6.12/lib/sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

module asm(target_features: "+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87", target_cpu: "x86-64")
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_sort_r: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad sort_r ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_sort: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad sort ; .previous"

%struct.wrapper = type { ptr, ptr }

@__UNIQUE_ID___addressable_sort_r0 = internal global ptr @sort_r, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_sort1 = internal global ptr @sort, section ".discard.addressable", align 8
@llvm.compiler.used = appending global [2 x ptr] [ptr @__UNIQUE_ID___addressable_sort_r0, ptr @__UNIQUE_ID___addressable_sort1], section "llvm.metadata"

; Function Attrs: noinline nounwind optnone
define dso_local void @sort_r(ptr noundef %0, i64 noundef %1, i64 noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5) #0 {
  %7 = alloca i64, align 8
  %8 = alloca i32, align 4
  %9 = alloca i64, align 8
  %10 = alloca i64, align 8
  %11 = alloca i32, align 4
  %12 = alloca i64, align 8
  %13 = alloca ptr, align 8
  %14 = alloca i64, align 8
  %15 = alloca i8, align 1
  %16 = alloca i8, align 1
  %17 = alloca ptr, align 8
  %18 = alloca i64, align 8
  %19 = alloca i8, align 1
  %20 = alloca i8, align 1
  %21 = alloca ptr, align 8
  %22 = alloca i64, align 8
  %23 = alloca i64, align 8
  %24 = alloca ptr, align 8
  %25 = alloca ptr, align 8
  %26 = alloca ptr, align 8
  %27 = alloca i64, align 8
  %28 = alloca i64, align 8
  %29 = alloca i32, align 4
  %30 = alloca i64, align 8
  %31 = alloca i64, align 8
  %32 = alloca i64, align 8
  %33 = alloca i64, align 8
  store ptr %0, ptr %21, align 8
  store i64 %1, ptr %22, align 8
  store i64 %2, ptr %23, align 8
  store ptr %3, ptr %24, align 8
  store ptr %4, ptr %25, align 8
  store ptr %5, ptr %26, align 8
  %34 = load i64, ptr %22, align 8
  %35 = load i64, ptr %23, align 8
  %36 = mul i64 %34, %35
  store i64 %36, ptr %27, align 8
  %37 = load i64, ptr %22, align 8
  %38 = udiv i64 %37, 2
  %39 = load i64, ptr %23, align 8
  %40 = mul i64 %38, %39
  store i64 %40, ptr %28, align 8
  %41 = load i64, ptr %23, align 8
  %42 = load i64, ptr %23, align 8
  %43 = sub i64 0, %42
  %44 = and i64 %41, %43
  %45 = trunc i64 %44 to i32
  store i32 %45, ptr %29, align 4
  store i64 0, ptr %30, align 8
  %46 = load i64, ptr %28, align 8
  %47 = icmp ne i64 %46, 0
  br i1 %47, label %49, label %48

48:                                               ; preds = %6
  br label %301

49:                                               ; preds = %6
  %50 = load ptr, ptr %25, align 8
  %51 = icmp eq ptr %50, inttoptr (i64 3 to ptr)
  br i1 %51, label %52, label %58

52:                                               ; preds = %49
  %53 = load ptr, ptr %26, align 8
  %54 = getelementptr inbounds nuw %struct.wrapper, ptr %53, i32 0, i32 1
  %55 = load ptr, ptr %54, align 8
  %56 = icmp ne ptr %55, null
  br i1 %56, label %58, label %57

57:                                               ; preds = %52
  store ptr null, ptr %25, align 8
  br label %58

58:                                               ; preds = %57, %52, %49
  %59 = load ptr, ptr %25, align 8
  %60 = icmp ne ptr %59, null
  br i1 %60, label %108, label %61

61:                                               ; preds = %58
  %62 = load ptr, ptr %21, align 8
  %63 = load i64, ptr %23, align 8
  store ptr %62, ptr %13, align 8
  store i64 %63, ptr %14, align 8
  store i8 8, ptr %15, align 1
  %64 = load i64, ptr %14, align 8
  %65 = trunc i64 %64 to i8
  store i8 %65, ptr %16, align 1
  %66 = load ptr, ptr %13, align 8
  %67 = load ptr, ptr %13, align 8
  %68 = ptrtoint ptr %67 to i64
  %69 = trunc i64 %68 to i8
  %70 = zext i8 %69 to i32
  %71 = load i8, ptr %16, align 1
  %72 = zext i8 %71 to i32
  %73 = or i32 %72, %70
  %74 = trunc i32 %73 to i8
  store i8 %74, ptr %16, align 1
  %75 = load i8, ptr %16, align 1
  %76 = zext i8 %75 to i32
  %77 = load i8, ptr %15, align 1
  %78 = zext i8 %77 to i32
  %79 = sub nsw i32 %78, 1
  %80 = and i32 %76, %79
  %81 = icmp eq i32 %80, 0
  br i1 %81, label %82, label %83

82:                                               ; preds = %61
  store ptr null, ptr %25, align 8
  br label %107

83:                                               ; preds = %61
  %84 = load ptr, ptr %21, align 8
  %85 = load i64, ptr %23, align 8
  store ptr %84, ptr %17, align 8
  store i64 %85, ptr %18, align 8
  store i8 4, ptr %19, align 1
  %86 = load i64, ptr %18, align 8
  %87 = trunc i64 %86 to i8
  store i8 %87, ptr %20, align 1
  %88 = load ptr, ptr %17, align 8
  %89 = load ptr, ptr %17, align 8
  %90 = ptrtoint ptr %89 to i64
  %91 = trunc i64 %90 to i8
  %92 = zext i8 %91 to i32
  %93 = load i8, ptr %20, align 1
  %94 = zext i8 %93 to i32
  %95 = or i32 %94, %92
  %96 = trunc i32 %95 to i8
  store i8 %96, ptr %20, align 1
  %97 = load i8, ptr %20, align 1
  %98 = zext i8 %97 to i32
  %99 = load i8, ptr %19, align 1
  %100 = zext i8 %99 to i32
  %101 = sub nsw i32 %100, 1
  %102 = and i32 %98, %101
  %103 = icmp eq i32 %102, 0
  br i1 %103, label %104, label %105

104:                                              ; preds = %83
  store ptr inttoptr (i64 1 to ptr), ptr %25, align 8
  br label %106

105:                                              ; preds = %83
  store ptr inttoptr (i64 2 to ptr), ptr %25, align 8
  br label %106

106:                                              ; preds = %105, %104
  br label %107

107:                                              ; preds = %106, %82
  br label %108

108:                                              ; preds = %107, %58
  br label %109

109:                                              ; preds = %268, %108
  %110 = load i64, ptr %28, align 8
  %111 = icmp ne i64 %110, 0
  br i1 %111, label %112, label %118

112:                                              ; preds = %109
  %113 = load i64, ptr %23, align 8
  %114 = load i64, ptr %30, align 8
  %115 = shl i64 %113, %114
  %116 = load i64, ptr %28, align 8
  %117 = sub i64 %116, %115
  store i64 %117, ptr %28, align 8
  br label %164

118:                                              ; preds = %109
  %119 = load i64, ptr %27, align 8
  %120 = load i64, ptr %23, align 8
  %121 = mul i64 3, %120
  %122 = icmp ugt i64 %119, %121
  br i1 %122, label %123, label %162

123:                                              ; preds = %118
  %124 = load i64, ptr %23, align 8
  %125 = load i64, ptr %27, align 8
  %126 = sub i64 %125, %124
  store i64 %126, ptr %27, align 8
  %127 = load ptr, ptr %21, align 8
  %128 = load ptr, ptr %21, align 8
  %129 = load i64, ptr %27, align 8
  %130 = getelementptr inbounds nuw i8, ptr %128, i64 %129
  %131 = load i64, ptr %23, align 8
  %132 = load ptr, ptr %25, align 8
  %133 = load ptr, ptr %26, align 8
  call void @do_swap(ptr noundef %127, ptr noundef %130, i64 noundef %131, ptr noundef %132, ptr noundef %133) #1
  %134 = load ptr, ptr %21, align 8
  %135 = load i64, ptr %23, align 8
  %136 = getelementptr inbounds nuw i8, ptr %134, i64 %135
  %137 = load ptr, ptr %21, align 8
  %138 = load i64, ptr %23, align 8
  %139 = mul i64 2, %138
  %140 = getelementptr inbounds nuw i8, ptr %137, i64 %139
  %141 = load ptr, ptr %24, align 8
  %142 = load ptr, ptr %26, align 8
  %143 = call i32 @do_cmp(ptr noundef %136, ptr noundef %140, ptr noundef %141, ptr noundef %142) #1
  %144 = icmp sle i32 %143, 0
  %145 = zext i1 %144 to i32
  %146 = sext i32 %145 to i64
  store i64 %146, ptr %30, align 8
  %147 = load i64, ptr %23, align 8
  %148 = load i64, ptr %30, align 8
  %149 = shl i64 %147, %148
  store i64 %149, ptr %28, align 8
  %150 = load i64, ptr %23, align 8
  %151 = load i64, ptr %27, align 8
  %152 = sub i64 %151, %150
  store i64 %152, ptr %27, align 8
  %153 = load ptr, ptr %21, align 8
  %154 = load i64, ptr %28, align 8
  %155 = getelementptr inbounds nuw i8, ptr %153, i64 %154
  %156 = load ptr, ptr %21, align 8
  %157 = load i64, ptr %27, align 8
  %158 = getelementptr inbounds nuw i8, ptr %156, i64 %157
  %159 = load i64, ptr %23, align 8
  %160 = load ptr, ptr %25, align 8
  %161 = load ptr, ptr %26, align 8
  call void @do_swap(ptr noundef %155, ptr noundef %158, i64 noundef %159, ptr noundef %160, ptr noundef %161) #1
  br label %163

162:                                              ; preds = %118
  br label %269

163:                                              ; preds = %123
  br label %164

164:                                              ; preds = %163, %112
  %165 = load i64, ptr %28, align 8
  store i64 %165, ptr %31, align 8
  br label %166

166:                                              ; preds = %191, %164
  %167 = load i64, ptr %31, align 8
  %168 = mul i64 2, %167
  %169 = load i64, ptr %23, align 8
  %170 = add i64 %168, %169
  store i64 %170, ptr %32, align 8
  %171 = load i64, ptr %32, align 8
  %172 = load i64, ptr %23, align 8
  %173 = add i64 %171, %172
  store i64 %173, ptr %33, align 8
  %174 = load i64, ptr %27, align 8
  %175 = icmp ult i64 %173, %174
  br i1 %175, label %176, label %193

176:                                              ; preds = %166
  %177 = load ptr, ptr %21, align 8
  %178 = load i64, ptr %32, align 8
  %179 = getelementptr inbounds nuw i8, ptr %177, i64 %178
  %180 = load ptr, ptr %21, align 8
  %181 = load i64, ptr %33, align 8
  %182 = getelementptr inbounds nuw i8, ptr %180, i64 %181
  %183 = load ptr, ptr %24, align 8
  %184 = load ptr, ptr %26, align 8
  %185 = call i32 @do_cmp(ptr noundef %179, ptr noundef %182, ptr noundef %183, ptr noundef %184) #1
  %186 = icmp sgt i32 %185, 0
  br i1 %186, label %187, label %189

187:                                              ; preds = %176
  %188 = load i64, ptr %32, align 8
  br label %191

189:                                              ; preds = %176
  %190 = load i64, ptr %33, align 8
  br label %191

191:                                              ; preds = %189, %187
  %192 = phi i64 [ %188, %187 ], [ %190, %189 ]
  store i64 %192, ptr %31, align 8
  br label %166, !llvm.loop !4

193:                                              ; preds = %166
  %194 = load i64, ptr %33, align 8
  %195 = load i64, ptr %27, align 8
  %196 = icmp eq i64 %194, %195
  br i1 %196, label %197, label %199

197:                                              ; preds = %193
  %198 = load i64, ptr %32, align 8
  store i64 %198, ptr %31, align 8
  br label %199

199:                                              ; preds = %197, %193
  br label %200

200:                                              ; preds = %217, %199
  %201 = load i64, ptr %31, align 8
  %202 = load i64, ptr %28, align 8
  %203 = icmp ne i64 %201, %202
  br i1 %203, label %204, label %215

204:                                              ; preds = %200
  %205 = load ptr, ptr %21, align 8
  %206 = load i64, ptr %28, align 8
  %207 = getelementptr inbounds nuw i8, ptr %205, i64 %206
  %208 = load ptr, ptr %21, align 8
  %209 = load i64, ptr %31, align 8
  %210 = getelementptr inbounds nuw i8, ptr %208, i64 %209
  %211 = load ptr, ptr %24, align 8
  %212 = load ptr, ptr %26, align 8
  %213 = call i32 @do_cmp(ptr noundef %207, ptr noundef %210, ptr noundef %211, ptr noundef %212) #1
  %214 = icmp sge i32 %213, 0
  br label %215

215:                                              ; preds = %204, %200
  %216 = phi i1 [ false, %200 ], [ %214, %204 ]
  br i1 %216, label %217, label %235

217:                                              ; preds = %215
  %218 = load i64, ptr %31, align 8
  %219 = load i32, ptr %29, align 4
  %220 = load i64, ptr %23, align 8
  store i64 %218, ptr %7, align 8
  store i32 %219, ptr %8, align 4
  store i64 %220, ptr %9, align 8
  %221 = load i64, ptr %9, align 8
  %222 = load i64, ptr %7, align 8
  %223 = sub i64 %222, %221
  store i64 %223, ptr %7, align 8
  %224 = load i64, ptr %9, align 8
  %225 = load i64, ptr %7, align 8
  %226 = load i32, ptr %8, align 4
  %227 = zext i32 %226 to i64
  %228 = and i64 %225, %227
  %229 = sub i64 0, %228
  %230 = and i64 %224, %229
  %231 = load i64, ptr %7, align 8
  %232 = sub i64 %231, %230
  store i64 %232, ptr %7, align 8
  %233 = load i64, ptr %7, align 8
  %234 = udiv i64 %233, 2
  store i64 %234, ptr %31, align 8
  br label %200, !llvm.loop !6

235:                                              ; preds = %215
  %236 = load i64, ptr %31, align 8
  store i64 %236, ptr %32, align 8
  br label %237

237:                                              ; preds = %241, %235
  %238 = load i64, ptr %31, align 8
  %239 = load i64, ptr %28, align 8
  %240 = icmp ne i64 %238, %239
  br i1 %240, label %241, label %268

241:                                              ; preds = %237
  %242 = load i64, ptr %31, align 8
  %243 = load i32, ptr %29, align 4
  %244 = load i64, ptr %23, align 8
  store i64 %242, ptr %10, align 8
  store i32 %243, ptr %11, align 4
  store i64 %244, ptr %12, align 8
  %245 = load i64, ptr %12, align 8
  %246 = load i64, ptr %10, align 8
  %247 = sub i64 %246, %245
  store i64 %247, ptr %10, align 8
  %248 = load i64, ptr %12, align 8
  %249 = load i64, ptr %10, align 8
  %250 = load i32, ptr %11, align 4
  %251 = zext i32 %250 to i64
  %252 = and i64 %249, %251
  %253 = sub i64 0, %252
  %254 = and i64 %248, %253
  %255 = load i64, ptr %10, align 8
  %256 = sub i64 %255, %254
  store i64 %256, ptr %10, align 8
  %257 = load i64, ptr %10, align 8
  %258 = udiv i64 %257, 2
  store i64 %258, ptr %31, align 8
  %259 = load ptr, ptr %21, align 8
  %260 = load i64, ptr %31, align 8
  %261 = getelementptr inbounds nuw i8, ptr %259, i64 %260
  %262 = load ptr, ptr %21, align 8
  %263 = load i64, ptr %32, align 8
  %264 = getelementptr inbounds nuw i8, ptr %262, i64 %263
  %265 = load i64, ptr %23, align 8
  %266 = load ptr, ptr %25, align 8
  %267 = load ptr, ptr %26, align 8
  call void @do_swap(ptr noundef %261, ptr noundef %264, i64 noundef %265, ptr noundef %266, ptr noundef %267) #1
  br label %237, !llvm.loop !7

268:                                              ; preds = %237
  br label %109

269:                                              ; preds = %162
  %270 = load i64, ptr %23, align 8
  %271 = load i64, ptr %27, align 8
  %272 = sub i64 %271, %270
  store i64 %272, ptr %27, align 8
  %273 = load ptr, ptr %21, align 8
  %274 = load ptr, ptr %21, align 8
  %275 = load i64, ptr %27, align 8
  %276 = getelementptr inbounds nuw i8, ptr %274, i64 %275
  %277 = load i64, ptr %23, align 8
  %278 = load ptr, ptr %25, align 8
  %279 = load ptr, ptr %26, align 8
  call void @do_swap(ptr noundef %273, ptr noundef %276, i64 noundef %277, ptr noundef %278, ptr noundef %279) #1
  %280 = load i64, ptr %27, align 8
  %281 = load i64, ptr %23, align 8
  %282 = mul i64 %281, 2
  %283 = icmp eq i64 %280, %282
  br i1 %283, label %284, label %301

284:                                              ; preds = %269
  %285 = load ptr, ptr %21, align 8
  %286 = load ptr, ptr %21, align 8
  %287 = load i64, ptr %23, align 8
  %288 = getelementptr inbounds nuw i8, ptr %286, i64 %287
  %289 = load ptr, ptr %24, align 8
  %290 = load ptr, ptr %26, align 8
  %291 = call i32 @do_cmp(ptr noundef %285, ptr noundef %288, ptr noundef %289, ptr noundef %290) #1
  %292 = icmp sgt i32 %291, 0
  br i1 %292, label %293, label %301

293:                                              ; preds = %284
  %294 = load ptr, ptr %21, align 8
  %295 = load ptr, ptr %21, align 8
  %296 = load i64, ptr %23, align 8
  %297 = getelementptr inbounds nuw i8, ptr %295, i64 %296
  %298 = load i64, ptr %23, align 8
  %299 = load ptr, ptr %25, align 8
  %300 = load ptr, ptr %26, align 8
  call void @do_swap(ptr noundef %294, ptr noundef %297, i64 noundef %298, ptr noundef %299, ptr noundef %300) #1
  br label %301

301:                                              ; preds = %48, %293, %284, %269
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @do_swap(ptr noundef %0, ptr noundef %1, i64 noundef %2, ptr noundef %3, ptr noundef %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i64, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  store ptr %0, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store i64 %2, ptr %8, align 8
  store ptr %3, ptr %9, align 8
  store ptr %4, ptr %10, align 8
  %11 = load ptr, ptr %9, align 8
  %12 = icmp eq ptr %11, inttoptr (i64 3 to ptr)
  br i1 %12, label %13, label %21

13:                                               ; preds = %5
  %14 = load ptr, ptr %10, align 8
  %15 = getelementptr inbounds nuw %struct.wrapper, ptr %14, i32 0, i32 1
  %16 = load ptr, ptr %15, align 8
  %17 = load ptr, ptr %6, align 8
  %18 = load ptr, ptr %7, align 8
  %19 = load i64, ptr %8, align 8
  %20 = trunc i64 %19 to i32
  call void %16(ptr noundef %17, ptr noundef %18, i32 noundef %20) #1
  br label %51

21:                                               ; preds = %5
  %22 = load ptr, ptr %9, align 8
  %23 = icmp eq ptr %22, null
  br i1 %23, label %24, label %28

24:                                               ; preds = %21
  %25 = load ptr, ptr %6, align 8
  %26 = load ptr, ptr %7, align 8
  %27 = load i64, ptr %8, align 8
  call void @swap_words_64(ptr noundef %25, ptr noundef %26, i64 noundef %27) #1
  br label %51

28:                                               ; preds = %21
  %29 = load ptr, ptr %9, align 8
  %30 = icmp eq ptr %29, inttoptr (i64 1 to ptr)
  br i1 %30, label %31, label %35

31:                                               ; preds = %28
  %32 = load ptr, ptr %6, align 8
  %33 = load ptr, ptr %7, align 8
  %34 = load i64, ptr %8, align 8
  call void @swap_words_32(ptr noundef %32, ptr noundef %33, i64 noundef %34) #1
  br label %50

35:                                               ; preds = %28
  %36 = load ptr, ptr %9, align 8
  %37 = icmp eq ptr %36, inttoptr (i64 2 to ptr)
  br i1 %37, label %38, label %42

38:                                               ; preds = %35
  %39 = load ptr, ptr %6, align 8
  %40 = load ptr, ptr %7, align 8
  %41 = load i64, ptr %8, align 8
  call void @swap_bytes(ptr noundef %39, ptr noundef %40, i64 noundef %41) #1
  br label %49

42:                                               ; preds = %35
  %43 = load ptr, ptr %9, align 8
  %44 = load ptr, ptr %6, align 8
  %45 = load ptr, ptr %7, align 8
  %46 = load i64, ptr %8, align 8
  %47 = trunc i64 %46 to i32
  %48 = load ptr, ptr %10, align 8
  call void %43(ptr noundef %44, ptr noundef %45, i32 noundef %47, ptr noundef %48) #1
  br label %49

49:                                               ; preds = %42, %38
  br label %50

50:                                               ; preds = %49, %31
  br label %51

51:                                               ; preds = %13, %50, %24
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal i32 @do_cmp(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  store ptr %0, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store ptr %2, ptr %8, align 8
  store ptr %3, ptr %9, align 8
  %10 = load ptr, ptr %8, align 8
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %19

12:                                               ; preds = %4
  %13 = load ptr, ptr %9, align 8
  %14 = getelementptr inbounds nuw %struct.wrapper, ptr %13, i32 0, i32 0
  %15 = load ptr, ptr %14, align 8
  %16 = load ptr, ptr %6, align 8
  %17 = load ptr, ptr %7, align 8
  %18 = call i32 %15(ptr noundef %16, ptr noundef %17) #1
  store i32 %18, ptr %5, align 4
  br label %25

19:                                               ; preds = %4
  %20 = load ptr, ptr %8, align 8
  %21 = load ptr, ptr %6, align 8
  %22 = load ptr, ptr %7, align 8
  %23 = load ptr, ptr %9, align 8
  %24 = call i32 %20(ptr noundef %21, ptr noundef %22, ptr noundef %23) #1
  store i32 %24, ptr %5, align 4
  br label %25

25:                                               ; preds = %19, %12
  %26 = load i32, ptr %5, align 4
  ret i32 %26
}

; Function Attrs: noinline nounwind optnone
define dso_local void @sort(ptr noundef %0, i64 noundef %1, i64 noundef %2, ptr noundef %3, ptr noundef %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca i64, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca %struct.wrapper, align 8
  store ptr %0, ptr %6, align 8
  store i64 %1, ptr %7, align 8
  store i64 %2, ptr %8, align 8
  store ptr %3, ptr %9, align 8
  store ptr %4, ptr %10, align 8
  %12 = getelementptr inbounds nuw %struct.wrapper, ptr %11, i32 0, i32 0
  %13 = load ptr, ptr %9, align 8
  store ptr %13, ptr %12, align 8
  %14 = getelementptr inbounds nuw %struct.wrapper, ptr %11, i32 0, i32 1
  %15 = load ptr, ptr %10, align 8
  store ptr %15, ptr %14, align 8
  %16 = load ptr, ptr %6, align 8
  %17 = load i64, ptr %7, align 8
  %18 = load i64, ptr %8, align 8
  call void @sort_r(ptr noundef %16, i64 noundef %17, i64 noundef %18, ptr noundef null, ptr noundef inttoptr (i64 3 to ptr), ptr noundef %11) #1
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @swap_words_64(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  %7 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  br label %8

8:                                                ; preds = %25, %3
  %9 = load ptr, ptr %4, align 8
  %10 = load i64, ptr %6, align 8
  %11 = sub i64 %10, 8
  store i64 %11, ptr %6, align 8
  %12 = getelementptr inbounds nuw i8, ptr %9, i64 %11
  %13 = load i64, ptr %12, align 8
  store i64 %13, ptr %7, align 8
  %14 = load ptr, ptr %5, align 8
  %15 = load i64, ptr %6, align 8
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 %15
  %17 = load i64, ptr %16, align 8
  %18 = load ptr, ptr %4, align 8
  %19 = load i64, ptr %6, align 8
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 %19
  store i64 %17, ptr %20, align 8
  %21 = load i64, ptr %7, align 8
  %22 = load ptr, ptr %5, align 8
  %23 = load i64, ptr %6, align 8
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 %23
  store i64 %21, ptr %24, align 8
  br label %25

25:                                               ; preds = %8
  %26 = load i64, ptr %6, align 8
  %27 = icmp ne i64 %26, 0
  br i1 %27, label %8, label %28, !llvm.loop !8

28:                                               ; preds = %25
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @swap_words_32(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  br label %8

8:                                                ; preds = %25, %3
  %9 = load ptr, ptr %4, align 8
  %10 = load i64, ptr %6, align 8
  %11 = sub i64 %10, 4
  store i64 %11, ptr %6, align 8
  %12 = getelementptr inbounds nuw i8, ptr %9, i64 %11
  %13 = load i32, ptr %12, align 4
  store i32 %13, ptr %7, align 4
  %14 = load ptr, ptr %5, align 8
  %15 = load i64, ptr %6, align 8
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 %15
  %17 = load i32, ptr %16, align 4
  %18 = load ptr, ptr %4, align 8
  %19 = load i64, ptr %6, align 8
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 %19
  store i32 %17, ptr %20, align 4
  %21 = load i32, ptr %7, align 4
  %22 = load ptr, ptr %5, align 8
  %23 = load i64, ptr %6, align 8
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 %23
  store i32 %21, ptr %24, align 4
  br label %25

25:                                               ; preds = %8
  %26 = load i64, ptr %6, align 8
  %27 = icmp ne i64 %26, 0
  br i1 %27, label %8, label %28, !llvm.loop !9

28:                                               ; preds = %25
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @swap_bytes(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  %7 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  br label %8

8:                                                ; preds = %25, %3
  %9 = load ptr, ptr %4, align 8
  %10 = load i64, ptr %6, align 8
  %11 = add i64 %10, -1
  store i64 %11, ptr %6, align 8
  %12 = getelementptr inbounds nuw i8, ptr %9, i64 %11
  %13 = load i8, ptr %12, align 1
  store i8 %13, ptr %7, align 1
  %14 = load ptr, ptr %5, align 8
  %15 = load i64, ptr %6, align 8
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 %15
  %17 = load i8, ptr %16, align 1
  %18 = load ptr, ptr %4, align 8
  %19 = load i64, ptr %6, align 8
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 %19
  store i8 %17, ptr %20, align 1
  %21 = load i8, ptr %7, align 1
  %22 = load ptr, ptr %5, align 8
  %23 = load i64, ptr %6, align 8
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 %23
  store i8 %21, ptr %24, align 1
  br label %25

25:                                               ; preds = %8
  %26 = load i64, ptr %6, align 8
  %27 = icmp ne i64 %26, 0
  br i1 %27, label %8, label %28, !llvm.loop !10

28:                                               ; preds = %25
  ret void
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
!6 = distinct !{!6, !5}
!7 = distinct !{!7, !5}
!8 = distinct !{!8, !5}
!9 = distinct !{!9, !5}
!10 = distinct !{!10, !5}
