; ModuleID = 'linux-6.12/lib/rbtree.c'
source_filename = "linux-6.12/lib/rbtree.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

module asm(target_features: "+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87", target_cpu: "x86-64")
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol___rb_erase_color: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad __rb_erase_color ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_rb_insert_color: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad rb_insert_color ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_rb_erase: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad rb_erase ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol___rb_insert_augmented: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad __rb_insert_augmented ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_rb_first: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad rb_first ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_rb_last: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad rb_last ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_rb_next: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad rb_next ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_rb_prev: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad rb_prev ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_rb_replace_node: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad rb_replace_node ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_rb_replace_node_rcu: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad rb_replace_node_rcu ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_rb_next_postorder: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad rb_next_postorder ; .previous"
    ".section \22.export_symbol\22,\22a\22 ; __export_symbol_rb_first_postorder: ; .asciz \22\22 ; .asciz \22\22 ; .balign 8 ; .quad rb_first_postorder ; .previous"

%struct.rb_augment_callbacks = type { ptr, ptr, ptr }
%struct.rb_node = type { i64, ptr, ptr }
%struct.rb_root = type { ptr }

@__UNIQUE_ID___addressable___rb_erase_color86 = internal global ptr @__rb_erase_color, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_rb_insert_color87 = internal global ptr @rb_insert_color, section ".discard.addressable", align 8
@dummy_callbacks = internal constant %struct.rb_augment_callbacks { ptr @dummy_propagate, ptr @dummy_copy, ptr @dummy_rotate }, align 8
@__UNIQUE_ID___addressable_rb_erase88 = internal global ptr @rb_erase, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable___rb_insert_augmented89 = internal global ptr @__rb_insert_augmented, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_rb_first90 = internal global ptr @rb_first, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_rb_last91 = internal global ptr @rb_last, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_rb_next92 = internal global ptr @rb_next, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_rb_prev93 = internal global ptr @rb_prev, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_rb_replace_node94 = internal global ptr @rb_replace_node, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_rb_replace_node_rcu95 = internal global ptr @rb_replace_node_rcu, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_rb_next_postorder96 = internal global ptr @rb_next_postorder, section ".discard.addressable", align 8
@__UNIQUE_ID___addressable_rb_first_postorder97 = internal global ptr @rb_first_postorder, section ".discard.addressable", align 8
@llvm.compiler.used = appending global [12 x ptr] [ptr @__UNIQUE_ID___addressable___rb_erase_color86, ptr @__UNIQUE_ID___addressable_rb_insert_color87, ptr @__UNIQUE_ID___addressable_rb_erase88, ptr @__UNIQUE_ID___addressable___rb_insert_augmented89, ptr @__UNIQUE_ID___addressable_rb_first90, ptr @__UNIQUE_ID___addressable_rb_last91, ptr @__UNIQUE_ID___addressable_rb_next92, ptr @__UNIQUE_ID___addressable_rb_prev93, ptr @__UNIQUE_ID___addressable_rb_replace_node94, ptr @__UNIQUE_ID___addressable_rb_replace_node_rcu95, ptr @__UNIQUE_ID___addressable_rb_next_postorder96, ptr @__UNIQUE_ID___addressable_rb_first_postorder97], section "llvm.metadata"

; Function Attrs: noinline nounwind optnone
define dso_local void @__rb_erase_color(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca ptr, align 8
  store ptr %0, ptr %11, align 8
  store ptr %1, ptr %12, align 8
  store ptr %2, ptr %13, align 8
  %14 = load ptr, ptr %11, align 8
  %15 = load ptr, ptr %12, align 8
  %16 = load ptr, ptr %13, align 8
  store ptr %14, ptr %4, align 8
  store ptr %15, ptr %5, align 8
  store ptr %16, ptr %6, align 8
  store ptr null, ptr %7, align 8
  br label %17

17:                                               ; preds = %204, %87, %3
  %18 = load ptr, ptr %4, align 8
  %19 = getelementptr inbounds nuw %struct.rb_node, ptr %18, i32 0, i32 1
  %20 = load ptr, ptr %19, align 8
  store ptr %20, ptr %8, align 8
  %21 = load ptr, ptr %7, align 8
  %22 = load ptr, ptr %8, align 8
  %23 = icmp ne ptr %21, %22
  br i1 %23, label %24, label %138

24:                                               ; preds = %17
  %25 = load ptr, ptr %8, align 8
  %26 = load i64, ptr %25, align 8
  %27 = and i64 %26, 1
  %28 = icmp ne i64 %27, 0
  br i1 %28, label %48, label %29

29:                                               ; preds = %24
  %30 = load ptr, ptr %8, align 8
  %31 = getelementptr inbounds nuw %struct.rb_node, ptr %30, i32 0, i32 2
  %32 = load ptr, ptr %31, align 8
  store ptr %32, ptr %9, align 8
  %33 = load ptr, ptr %9, align 8
  %34 = load ptr, ptr %4, align 8
  %35 = getelementptr inbounds nuw %struct.rb_node, ptr %34, i32 0, i32 1
  store volatile ptr %33, ptr %35, align 8
  %36 = load ptr, ptr %4, align 8
  %37 = load ptr, ptr %8, align 8
  %38 = getelementptr inbounds nuw %struct.rb_node, ptr %37, i32 0, i32 2
  store volatile ptr %36, ptr %38, align 8
  %39 = load ptr, ptr %9, align 8
  %40 = load ptr, ptr %4, align 8
  call void @rb_set_parent_color(ptr noundef %39, ptr noundef %40, i32 noundef 1) #2
  %41 = load ptr, ptr %4, align 8
  %42 = load ptr, ptr %8, align 8
  %43 = load ptr, ptr %5, align 8
  call void @__rb_rotate_set_parents(ptr noundef %41, ptr noundef %42, ptr noundef %43, i32 noundef 0) #2
  %44 = load ptr, ptr %6, align 8
  %45 = load ptr, ptr %4, align 8
  %46 = load ptr, ptr %8, align 8
  call void %44(ptr noundef %45, ptr noundef %46) #3, !inline_history !4
  %47 = load ptr, ptr %9, align 8
  store ptr %47, ptr %8, align 8
  br label %48

48:                                               ; preds = %29, %24
  %49 = load ptr, ptr %8, align 8
  %50 = getelementptr inbounds nuw %struct.rb_node, ptr %49, i32 0, i32 1
  %51 = load ptr, ptr %50, align 8
  store ptr %51, ptr %9, align 8
  %52 = load ptr, ptr %9, align 8
  %53 = icmp ne ptr %52, null
  br i1 %53, label %54, label %59

54:                                               ; preds = %48
  %55 = load ptr, ptr %9, align 8
  %56 = load i64, ptr %55, align 8
  %57 = and i64 %56, 1
  %58 = icmp ne i64 %57, 0
  br i1 %58, label %59, label %114

59:                                               ; preds = %54, %48
  %60 = load ptr, ptr %8, align 8
  %61 = getelementptr inbounds nuw %struct.rb_node, ptr %60, i32 0, i32 2
  %62 = load ptr, ptr %61, align 8
  store ptr %62, ptr %10, align 8
  %63 = load ptr, ptr %10, align 8
  %64 = icmp ne ptr %63, null
  br i1 %64, label %65, label %70

65:                                               ; preds = %59
  %66 = load ptr, ptr %10, align 8
  %67 = load i64, ptr %66, align 8
  %68 = and i64 %67, 1
  %69 = icmp ne i64 %68, 0
  br i1 %69, label %70, label %90

70:                                               ; preds = %65, %59
  %71 = load ptr, ptr %8, align 8
  %72 = load ptr, ptr %4, align 8
  call void @rb_set_parent_color(ptr noundef %71, ptr noundef %72, i32 noundef 0) #2
  %73 = load ptr, ptr %4, align 8
  %74 = load i64, ptr %73, align 8
  %75 = and i64 %74, 1
  %76 = icmp ne i64 %75, 0
  br i1 %76, label %79, label %77

77:                                               ; preds = %70
  %78 = load ptr, ptr %4, align 8
  call void @rb_set_black(ptr noundef %78) #2
  br label %89

79:                                               ; preds = %70
  %80 = load ptr, ptr %4, align 8
  store ptr %80, ptr %7, align 8
  %81 = load ptr, ptr %7, align 8
  %82 = load i64, ptr %81, align 8
  %83 = and i64 %82, -4
  %84 = inttoptr i64 %83 to ptr
  store ptr %84, ptr %4, align 8
  %85 = load ptr, ptr %4, align 8
  %86 = icmp ne ptr %85, null
  br i1 %86, label %87, label %88

87:                                               ; preds = %79
  br label %17

88:                                               ; preds = %79
  br label %89

89:                                               ; preds = %88, %77
  br label %255

90:                                               ; preds = %65
  %91 = load ptr, ptr %10, align 8
  %92 = getelementptr inbounds nuw %struct.rb_node, ptr %91, i32 0, i32 1
  %93 = load ptr, ptr %92, align 8
  store ptr %93, ptr %9, align 8
  %94 = load ptr, ptr %9, align 8
  %95 = load ptr, ptr %8, align 8
  %96 = getelementptr inbounds nuw %struct.rb_node, ptr %95, i32 0, i32 2
  store volatile ptr %94, ptr %96, align 8
  %97 = load ptr, ptr %8, align 8
  %98 = load ptr, ptr %10, align 8
  %99 = getelementptr inbounds nuw %struct.rb_node, ptr %98, i32 0, i32 1
  store volatile ptr %97, ptr %99, align 8
  %100 = load ptr, ptr %10, align 8
  %101 = load ptr, ptr %4, align 8
  %102 = getelementptr inbounds nuw %struct.rb_node, ptr %101, i32 0, i32 1
  store volatile ptr %100, ptr %102, align 8
  %103 = load ptr, ptr %9, align 8
  %104 = icmp ne ptr %103, null
  br i1 %104, label %105, label %108

105:                                              ; preds = %90
  %106 = load ptr, ptr %9, align 8
  %107 = load ptr, ptr %8, align 8
  call void @rb_set_parent_color(ptr noundef %106, ptr noundef %107, i32 noundef 1) #2
  br label %108

108:                                              ; preds = %105, %90
  %109 = load ptr, ptr %6, align 8
  %110 = load ptr, ptr %8, align 8
  %111 = load ptr, ptr %10, align 8
  call void %109(ptr noundef %110, ptr noundef %111) #3, !inline_history !4
  %112 = load ptr, ptr %8, align 8
  store ptr %112, ptr %9, align 8
  %113 = load ptr, ptr %10, align 8
  store ptr %113, ptr %8, align 8
  br label %114

114:                                              ; preds = %108, %54
  %115 = load ptr, ptr %8, align 8
  %116 = getelementptr inbounds nuw %struct.rb_node, ptr %115, i32 0, i32 2
  %117 = load ptr, ptr %116, align 8
  store ptr %117, ptr %10, align 8
  %118 = load ptr, ptr %10, align 8
  %119 = load ptr, ptr %4, align 8
  %120 = getelementptr inbounds nuw %struct.rb_node, ptr %119, i32 0, i32 1
  store volatile ptr %118, ptr %120, align 8
  %121 = load ptr, ptr %4, align 8
  %122 = load ptr, ptr %8, align 8
  %123 = getelementptr inbounds nuw %struct.rb_node, ptr %122, i32 0, i32 2
  store volatile ptr %121, ptr %123, align 8
  %124 = load ptr, ptr %9, align 8
  %125 = load ptr, ptr %8, align 8
  call void @rb_set_parent_color(ptr noundef %124, ptr noundef %125, i32 noundef 1) #2
  %126 = load ptr, ptr %10, align 8
  %127 = icmp ne ptr %126, null
  br i1 %127, label %128, label %131

128:                                              ; preds = %114
  %129 = load ptr, ptr %10, align 8
  %130 = load ptr, ptr %4, align 8
  call void @rb_set_parent(ptr noundef %129, ptr noundef %130) #2
  br label %131

131:                                              ; preds = %128, %114
  %132 = load ptr, ptr %4, align 8
  %133 = load ptr, ptr %8, align 8
  %134 = load ptr, ptr %5, align 8
  call void @__rb_rotate_set_parents(ptr noundef %132, ptr noundef %133, ptr noundef %134, i32 noundef 1) #2
  %135 = load ptr, ptr %6, align 8
  %136 = load ptr, ptr %4, align 8
  %137 = load ptr, ptr %8, align 8
  call void %135(ptr noundef %136, ptr noundef %137) #3, !inline_history !4
  br label %255

138:                                              ; preds = %17
  %139 = load ptr, ptr %4, align 8
  %140 = getelementptr inbounds nuw %struct.rb_node, ptr %139, i32 0, i32 2
  %141 = load ptr, ptr %140, align 8
  store ptr %141, ptr %8, align 8
  %142 = load ptr, ptr %8, align 8
  %143 = load i64, ptr %142, align 8
  %144 = and i64 %143, 1
  %145 = icmp ne i64 %144, 0
  br i1 %145, label %165, label %146

146:                                              ; preds = %138
  %147 = load ptr, ptr %8, align 8
  %148 = getelementptr inbounds nuw %struct.rb_node, ptr %147, i32 0, i32 1
  %149 = load ptr, ptr %148, align 8
  store ptr %149, ptr %9, align 8
  %150 = load ptr, ptr %9, align 8
  %151 = load ptr, ptr %4, align 8
  %152 = getelementptr inbounds nuw %struct.rb_node, ptr %151, i32 0, i32 2
  store volatile ptr %150, ptr %152, align 8
  %153 = load ptr, ptr %4, align 8
  %154 = load ptr, ptr %8, align 8
  %155 = getelementptr inbounds nuw %struct.rb_node, ptr %154, i32 0, i32 1
  store volatile ptr %153, ptr %155, align 8
  %156 = load ptr, ptr %9, align 8
  %157 = load ptr, ptr %4, align 8
  call void @rb_set_parent_color(ptr noundef %156, ptr noundef %157, i32 noundef 1) #2
  %158 = load ptr, ptr %4, align 8
  %159 = load ptr, ptr %8, align 8
  %160 = load ptr, ptr %5, align 8
  call void @__rb_rotate_set_parents(ptr noundef %158, ptr noundef %159, ptr noundef %160, i32 noundef 0) #2
  %161 = load ptr, ptr %6, align 8
  %162 = load ptr, ptr %4, align 8
  %163 = load ptr, ptr %8, align 8
  call void %161(ptr noundef %162, ptr noundef %163) #3, !inline_history !4
  %164 = load ptr, ptr %9, align 8
  store ptr %164, ptr %8, align 8
  br label %165

165:                                              ; preds = %146, %138
  %166 = load ptr, ptr %8, align 8
  %167 = getelementptr inbounds nuw %struct.rb_node, ptr %166, i32 0, i32 2
  %168 = load ptr, ptr %167, align 8
  store ptr %168, ptr %9, align 8
  %169 = load ptr, ptr %9, align 8
  %170 = icmp ne ptr %169, null
  br i1 %170, label %171, label %176

171:                                              ; preds = %165
  %172 = load ptr, ptr %9, align 8
  %173 = load i64, ptr %172, align 8
  %174 = and i64 %173, 1
  %175 = icmp ne i64 %174, 0
  br i1 %175, label %176, label %231

176:                                              ; preds = %171, %165
  %177 = load ptr, ptr %8, align 8
  %178 = getelementptr inbounds nuw %struct.rb_node, ptr %177, i32 0, i32 1
  %179 = load ptr, ptr %178, align 8
  store ptr %179, ptr %10, align 8
  %180 = load ptr, ptr %10, align 8
  %181 = icmp ne ptr %180, null
  br i1 %181, label %182, label %187

182:                                              ; preds = %176
  %183 = load ptr, ptr %10, align 8
  %184 = load i64, ptr %183, align 8
  %185 = and i64 %184, 1
  %186 = icmp ne i64 %185, 0
  br i1 %186, label %187, label %207

187:                                              ; preds = %182, %176
  %188 = load ptr, ptr %8, align 8
  %189 = load ptr, ptr %4, align 8
  call void @rb_set_parent_color(ptr noundef %188, ptr noundef %189, i32 noundef 0) #2
  %190 = load ptr, ptr %4, align 8
  %191 = load i64, ptr %190, align 8
  %192 = and i64 %191, 1
  %193 = icmp ne i64 %192, 0
  br i1 %193, label %196, label %194

194:                                              ; preds = %187
  %195 = load ptr, ptr %4, align 8
  call void @rb_set_black(ptr noundef %195) #2
  br label %206

196:                                              ; preds = %187
  %197 = load ptr, ptr %4, align 8
  store ptr %197, ptr %7, align 8
  %198 = load ptr, ptr %7, align 8
  %199 = load i64, ptr %198, align 8
  %200 = and i64 %199, -4
  %201 = inttoptr i64 %200 to ptr
  store ptr %201, ptr %4, align 8
  %202 = load ptr, ptr %4, align 8
  %203 = icmp ne ptr %202, null
  br i1 %203, label %204, label %205

204:                                              ; preds = %196
  br label %17

205:                                              ; preds = %196
  br label %206

206:                                              ; preds = %205, %194
  br label %255

207:                                              ; preds = %182
  %208 = load ptr, ptr %10, align 8
  %209 = getelementptr inbounds nuw %struct.rb_node, ptr %208, i32 0, i32 2
  %210 = load ptr, ptr %209, align 8
  store ptr %210, ptr %9, align 8
  %211 = load ptr, ptr %9, align 8
  %212 = load ptr, ptr %8, align 8
  %213 = getelementptr inbounds nuw %struct.rb_node, ptr %212, i32 0, i32 1
  store volatile ptr %211, ptr %213, align 8
  %214 = load ptr, ptr %8, align 8
  %215 = load ptr, ptr %10, align 8
  %216 = getelementptr inbounds nuw %struct.rb_node, ptr %215, i32 0, i32 2
  store volatile ptr %214, ptr %216, align 8
  %217 = load ptr, ptr %10, align 8
  %218 = load ptr, ptr %4, align 8
  %219 = getelementptr inbounds nuw %struct.rb_node, ptr %218, i32 0, i32 2
  store volatile ptr %217, ptr %219, align 8
  %220 = load ptr, ptr %9, align 8
  %221 = icmp ne ptr %220, null
  br i1 %221, label %222, label %225

222:                                              ; preds = %207
  %223 = load ptr, ptr %9, align 8
  %224 = load ptr, ptr %8, align 8
  call void @rb_set_parent_color(ptr noundef %223, ptr noundef %224, i32 noundef 1) #2
  br label %225

225:                                              ; preds = %222, %207
  %226 = load ptr, ptr %6, align 8
  %227 = load ptr, ptr %8, align 8
  %228 = load ptr, ptr %10, align 8
  call void %226(ptr noundef %227, ptr noundef %228) #3, !inline_history !4
  %229 = load ptr, ptr %8, align 8
  store ptr %229, ptr %9, align 8
  %230 = load ptr, ptr %10, align 8
  store ptr %230, ptr %8, align 8
  br label %231

231:                                              ; preds = %225, %171
  %232 = load ptr, ptr %8, align 8
  %233 = getelementptr inbounds nuw %struct.rb_node, ptr %232, i32 0, i32 1
  %234 = load ptr, ptr %233, align 8
  store ptr %234, ptr %10, align 8
  %235 = load ptr, ptr %10, align 8
  %236 = load ptr, ptr %4, align 8
  %237 = getelementptr inbounds nuw %struct.rb_node, ptr %236, i32 0, i32 2
  store volatile ptr %235, ptr %237, align 8
  %238 = load ptr, ptr %4, align 8
  %239 = load ptr, ptr %8, align 8
  %240 = getelementptr inbounds nuw %struct.rb_node, ptr %239, i32 0, i32 1
  store volatile ptr %238, ptr %240, align 8
  %241 = load ptr, ptr %9, align 8
  %242 = load ptr, ptr %8, align 8
  call void @rb_set_parent_color(ptr noundef %241, ptr noundef %242, i32 noundef 1) #2
  %243 = load ptr, ptr %10, align 8
  %244 = icmp ne ptr %243, null
  br i1 %244, label %245, label %248

245:                                              ; preds = %231
  %246 = load ptr, ptr %10, align 8
  %247 = load ptr, ptr %4, align 8
  call void @rb_set_parent(ptr noundef %246, ptr noundef %247) #2
  br label %248

248:                                              ; preds = %245, %231
  %249 = load ptr, ptr %4, align 8
  %250 = load ptr, ptr %8, align 8
  %251 = load ptr, ptr %5, align 8
  call void @__rb_rotate_set_parents(ptr noundef %249, ptr noundef %250, ptr noundef %251, i32 noundef 1) #2
  %252 = load ptr, ptr %6, align 8
  %253 = load ptr, ptr %4, align 8
  %254 = load ptr, ptr %8, align 8
  call void %252(ptr noundef %253, ptr noundef %254) #3, !inline_history !4
  br label %255

255:                                              ; preds = %89, %131, %206, %248
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @rb_insert_color(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  store ptr %0, ptr %9, align 8
  store ptr %1, ptr %10, align 8
  %11 = load ptr, ptr %9, align 8
  %12 = load ptr, ptr %10, align 8
  store ptr %11, ptr %3, align 8
  store ptr %12, ptr %4, align 8
  store ptr @dummy_rotate, ptr %5, align 8
  %13 = load ptr, ptr %3, align 8
  %14 = call ptr @rb_red_parent(ptr noundef %13) #2
  store ptr %14, ptr %6, align 8
  br label %15

15:                                               ; preds = %121, %47, %2
  %16 = load ptr, ptr %6, align 8
  %17 = icmp ne ptr %16, null
  %18 = xor i1 %17, true
  %19 = xor i1 %17, true
  %20 = zext i1 %19 to i32
  %21 = sext i32 %20 to i64
  br i1 %19, label %22, label %24

22:                                               ; preds = %15
  %23 = load ptr, ptr %3, align 8
  call void @rb_set_parent_color(ptr noundef %23, ptr noundef null, i32 noundef 1) #2
  br label %184

24:                                               ; preds = %15
  %25 = load ptr, ptr %6, align 8
  %26 = load i64, ptr %25, align 8
  %27 = and i64 %26, 1
  %28 = icmp ne i64 %27, 0
  br i1 %28, label %29, label %30

29:                                               ; preds = %24
  br label %184

30:                                               ; preds = %24
  %31 = load ptr, ptr %6, align 8
  %32 = call ptr @rb_red_parent(ptr noundef %31) #2
  store ptr %32, ptr %7, align 8
  %33 = load ptr, ptr %7, align 8
  %34 = getelementptr inbounds nuw %struct.rb_node, ptr %33, i32 0, i32 1
  %35 = load ptr, ptr %34, align 8
  store ptr %35, ptr %8, align 8
  %36 = load ptr, ptr %6, align 8
  %37 = load ptr, ptr %8, align 8
  %38 = icmp ne ptr %36, %37
  br i1 %38, label %39, label %110

39:                                               ; preds = %30
  %40 = load ptr, ptr %8, align 8
  %41 = icmp ne ptr %40, null
  br i1 %41, label %42, label %59

42:                                               ; preds = %39
  %43 = load ptr, ptr %8, align 8
  %44 = load i64, ptr %43, align 8
  %45 = and i64 %44, 1
  %46 = icmp ne i64 %45, 0
  br i1 %46, label %59, label %47

47:                                               ; preds = %42
  %48 = load ptr, ptr %8, align 8
  %49 = load ptr, ptr %7, align 8
  call void @rb_set_parent_color(ptr noundef %48, ptr noundef %49, i32 noundef 1) #2
  %50 = load ptr, ptr %6, align 8
  %51 = load ptr, ptr %7, align 8
  call void @rb_set_parent_color(ptr noundef %50, ptr noundef %51, i32 noundef 1) #2
  %52 = load ptr, ptr %7, align 8
  store ptr %52, ptr %3, align 8
  %53 = load ptr, ptr %3, align 8
  %54 = load i64, ptr %53, align 8
  %55 = and i64 %54, -4
  %56 = inttoptr i64 %55 to ptr
  store ptr %56, ptr %6, align 8
  %57 = load ptr, ptr %3, align 8
  %58 = load ptr, ptr %6, align 8
  call void @rb_set_parent_color(ptr noundef %57, ptr noundef %58, i32 noundef 0) #2
  br label %15

59:                                               ; preds = %42, %39
  %60 = load ptr, ptr %6, align 8
  %61 = getelementptr inbounds nuw %struct.rb_node, ptr %60, i32 0, i32 1
  %62 = load ptr, ptr %61, align 8
  store ptr %62, ptr %8, align 8
  %63 = load ptr, ptr %3, align 8
  %64 = load ptr, ptr %8, align 8
  %65 = icmp eq ptr %63, %64
  br i1 %65, label %66, label %91

66:                                               ; preds = %59
  %67 = load ptr, ptr %3, align 8
  %68 = getelementptr inbounds nuw %struct.rb_node, ptr %67, i32 0, i32 2
  %69 = load ptr, ptr %68, align 8
  store ptr %69, ptr %8, align 8
  %70 = load ptr, ptr %8, align 8
  %71 = load ptr, ptr %6, align 8
  %72 = getelementptr inbounds nuw %struct.rb_node, ptr %71, i32 0, i32 1
  store volatile ptr %70, ptr %72, align 8
  %73 = load ptr, ptr %6, align 8
  %74 = load ptr, ptr %3, align 8
  %75 = getelementptr inbounds nuw %struct.rb_node, ptr %74, i32 0, i32 2
  store volatile ptr %73, ptr %75, align 8
  %76 = load ptr, ptr %8, align 8
  %77 = icmp ne ptr %76, null
  br i1 %77, label %78, label %81

78:                                               ; preds = %66
  %79 = load ptr, ptr %8, align 8
  %80 = load ptr, ptr %6, align 8
  call void @rb_set_parent_color(ptr noundef %79, ptr noundef %80, i32 noundef 1) #2
  br label %81

81:                                               ; preds = %78, %66
  %82 = load ptr, ptr %6, align 8
  %83 = load ptr, ptr %3, align 8
  call void @rb_set_parent_color(ptr noundef %82, ptr noundef %83, i32 noundef 0) #2
  %84 = load ptr, ptr %5, align 8
  %85 = load ptr, ptr %6, align 8
  %86 = load ptr, ptr %3, align 8
  call void %84(ptr noundef %85, ptr noundef %86) #3, !inline_history !5
  %87 = load ptr, ptr %3, align 8
  store ptr %87, ptr %6, align 8
  %88 = load ptr, ptr %3, align 8
  %89 = getelementptr inbounds nuw %struct.rb_node, ptr %88, i32 0, i32 1
  %90 = load ptr, ptr %89, align 8
  store ptr %90, ptr %8, align 8
  br label %91

91:                                               ; preds = %81, %59
  %92 = load ptr, ptr %8, align 8
  %93 = load ptr, ptr %7, align 8
  %94 = getelementptr inbounds nuw %struct.rb_node, ptr %93, i32 0, i32 2
  store volatile ptr %92, ptr %94, align 8
  %95 = load ptr, ptr %7, align 8
  %96 = load ptr, ptr %6, align 8
  %97 = getelementptr inbounds nuw %struct.rb_node, ptr %96, i32 0, i32 1
  store volatile ptr %95, ptr %97, align 8
  %98 = load ptr, ptr %8, align 8
  %99 = icmp ne ptr %98, null
  br i1 %99, label %100, label %103

100:                                              ; preds = %91
  %101 = load ptr, ptr %8, align 8
  %102 = load ptr, ptr %7, align 8
  call void @rb_set_parent_color(ptr noundef %101, ptr noundef %102, i32 noundef 1) #2
  br label %103

103:                                              ; preds = %100, %91
  %104 = load ptr, ptr %7, align 8
  %105 = load ptr, ptr %6, align 8
  %106 = load ptr, ptr %4, align 8
  call void @__rb_rotate_set_parents(ptr noundef %104, ptr noundef %105, ptr noundef %106, i32 noundef 0) #2
  %107 = load ptr, ptr %5, align 8
  %108 = load ptr, ptr %7, align 8
  %109 = load ptr, ptr %6, align 8
  call void %107(ptr noundef %108, ptr noundef %109) #3, !inline_history !5
  br label %184

110:                                              ; preds = %30
  %111 = load ptr, ptr %7, align 8
  %112 = getelementptr inbounds nuw %struct.rb_node, ptr %111, i32 0, i32 2
  %113 = load ptr, ptr %112, align 8
  store ptr %113, ptr %8, align 8
  %114 = load ptr, ptr %8, align 8
  %115 = icmp ne ptr %114, null
  br i1 %115, label %116, label %133

116:                                              ; preds = %110
  %117 = load ptr, ptr %8, align 8
  %118 = load i64, ptr %117, align 8
  %119 = and i64 %118, 1
  %120 = icmp ne i64 %119, 0
  br i1 %120, label %133, label %121

121:                                              ; preds = %116
  %122 = load ptr, ptr %8, align 8
  %123 = load ptr, ptr %7, align 8
  call void @rb_set_parent_color(ptr noundef %122, ptr noundef %123, i32 noundef 1) #2
  %124 = load ptr, ptr %6, align 8
  %125 = load ptr, ptr %7, align 8
  call void @rb_set_parent_color(ptr noundef %124, ptr noundef %125, i32 noundef 1) #2
  %126 = load ptr, ptr %7, align 8
  store ptr %126, ptr %3, align 8
  %127 = load ptr, ptr %3, align 8
  %128 = load i64, ptr %127, align 8
  %129 = and i64 %128, -4
  %130 = inttoptr i64 %129 to ptr
  store ptr %130, ptr %6, align 8
  %131 = load ptr, ptr %3, align 8
  %132 = load ptr, ptr %6, align 8
  call void @rb_set_parent_color(ptr noundef %131, ptr noundef %132, i32 noundef 0) #2
  br label %15

133:                                              ; preds = %116, %110
  %134 = load ptr, ptr %6, align 8
  %135 = getelementptr inbounds nuw %struct.rb_node, ptr %134, i32 0, i32 2
  %136 = load ptr, ptr %135, align 8
  store ptr %136, ptr %8, align 8
  %137 = load ptr, ptr %3, align 8
  %138 = load ptr, ptr %8, align 8
  %139 = icmp eq ptr %137, %138
  br i1 %139, label %140, label %165

140:                                              ; preds = %133
  %141 = load ptr, ptr %3, align 8
  %142 = getelementptr inbounds nuw %struct.rb_node, ptr %141, i32 0, i32 1
  %143 = load ptr, ptr %142, align 8
  store ptr %143, ptr %8, align 8
  %144 = load ptr, ptr %8, align 8
  %145 = load ptr, ptr %6, align 8
  %146 = getelementptr inbounds nuw %struct.rb_node, ptr %145, i32 0, i32 2
  store volatile ptr %144, ptr %146, align 8
  %147 = load ptr, ptr %6, align 8
  %148 = load ptr, ptr %3, align 8
  %149 = getelementptr inbounds nuw %struct.rb_node, ptr %148, i32 0, i32 1
  store volatile ptr %147, ptr %149, align 8
  %150 = load ptr, ptr %8, align 8
  %151 = icmp ne ptr %150, null
  br i1 %151, label %152, label %155

152:                                              ; preds = %140
  %153 = load ptr, ptr %8, align 8
  %154 = load ptr, ptr %6, align 8
  call void @rb_set_parent_color(ptr noundef %153, ptr noundef %154, i32 noundef 1) #2
  br label %155

155:                                              ; preds = %152, %140
  %156 = load ptr, ptr %6, align 8
  %157 = load ptr, ptr %3, align 8
  call void @rb_set_parent_color(ptr noundef %156, ptr noundef %157, i32 noundef 0) #2
  %158 = load ptr, ptr %5, align 8
  %159 = load ptr, ptr %6, align 8
  %160 = load ptr, ptr %3, align 8
  call void %158(ptr noundef %159, ptr noundef %160) #3, !inline_history !5
  %161 = load ptr, ptr %3, align 8
  store ptr %161, ptr %6, align 8
  %162 = load ptr, ptr %3, align 8
  %163 = getelementptr inbounds nuw %struct.rb_node, ptr %162, i32 0, i32 2
  %164 = load ptr, ptr %163, align 8
  store ptr %164, ptr %8, align 8
  br label %165

165:                                              ; preds = %155, %133
  %166 = load ptr, ptr %8, align 8
  %167 = load ptr, ptr %7, align 8
  %168 = getelementptr inbounds nuw %struct.rb_node, ptr %167, i32 0, i32 1
  store volatile ptr %166, ptr %168, align 8
  %169 = load ptr, ptr %7, align 8
  %170 = load ptr, ptr %6, align 8
  %171 = getelementptr inbounds nuw %struct.rb_node, ptr %170, i32 0, i32 2
  store volatile ptr %169, ptr %171, align 8
  %172 = load ptr, ptr %8, align 8
  %173 = icmp ne ptr %172, null
  br i1 %173, label %174, label %177

174:                                              ; preds = %165
  %175 = load ptr, ptr %8, align 8
  %176 = load ptr, ptr %7, align 8
  call void @rb_set_parent_color(ptr noundef %175, ptr noundef %176, i32 noundef 1) #2
  br label %177

177:                                              ; preds = %174, %165
  %178 = load ptr, ptr %7, align 8
  %179 = load ptr, ptr %6, align 8
  %180 = load ptr, ptr %4, align 8
  call void @__rb_rotate_set_parents(ptr noundef %178, ptr noundef %179, ptr noundef %180, i32 noundef 0) #2
  %181 = load ptr, ptr %5, align 8
  %182 = load ptr, ptr %7, align 8
  %183 = load ptr, ptr %6, align 8
  call void %181(ptr noundef %182, ptr noundef %183) #3, !inline_history !5
  br label %184

184:                                              ; preds = %22, %29, %103, %177
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @dummy_rotate(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @rb_erase(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i64, align 8
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca ptr, align 8
  %16 = alloca ptr, align 8
  %17 = alloca ptr, align 8
  %18 = alloca ptr, align 8
  %19 = alloca ptr, align 8
  %20 = alloca ptr, align 8
  %21 = alloca ptr, align 8
  %22 = alloca ptr, align 8
  store ptr %0, ptr %20, align 8
  store ptr %1, ptr %21, align 8
  %23 = load ptr, ptr %20, align 8
  %24 = load ptr, ptr %21, align 8
  store ptr %23, ptr %3, align 8
  store ptr %24, ptr %4, align 8
  store ptr @dummy_callbacks, ptr %5, align 8
  %25 = load ptr, ptr %3, align 8
  %26 = getelementptr inbounds nuw %struct.rb_node, ptr %25, i32 0, i32 1
  %27 = load ptr, ptr %26, align 8
  store ptr %27, ptr %6, align 8
  %28 = load ptr, ptr %3, align 8
  %29 = getelementptr inbounds nuw %struct.rb_node, ptr %28, i32 0, i32 2
  %30 = load ptr, ptr %29, align 8
  store ptr %30, ptr %7, align 8
  %31 = load ptr, ptr %7, align 8
  %32 = icmp ne ptr %31, null
  br i1 %32, label %59, label %33

33:                                               ; preds = %2
  %34 = load ptr, ptr %3, align 8
  %35 = load i64, ptr %34, align 8
  store i64 %35, ptr %10, align 8
  %36 = load i64, ptr %10, align 8
  %37 = and i64 %36, -4
  %38 = inttoptr i64 %37 to ptr
  store ptr %38, ptr %8, align 8
  %39 = load ptr, ptr %3, align 8
  %40 = load ptr, ptr %6, align 8
  %41 = load ptr, ptr %8, align 8
  %42 = load ptr, ptr %4, align 8
  call void @__rb_change_child(ptr noundef %39, ptr noundef %40, ptr noundef %41, ptr noundef %42) #2
  %43 = load ptr, ptr %6, align 8
  %44 = icmp ne ptr %43, null
  br i1 %44, label %45, label %48

45:                                               ; preds = %33
  %46 = load i64, ptr %10, align 8
  %47 = load ptr, ptr %6, align 8
  store i64 %46, ptr %47, align 8
  store ptr null, ptr %9, align 8
  br label %57

48:                                               ; preds = %33
  %49 = load i64, ptr %10, align 8
  %50 = and i64 %49, 1
  %51 = icmp ne i64 %50, 0
  br i1 %51, label %52, label %54

52:                                               ; preds = %48
  %53 = load ptr, ptr %8, align 8
  br label %55

54:                                               ; preds = %48
  br label %55

55:                                               ; preds = %54, %52
  %56 = phi ptr [ %53, %52 ], [ null, %54 ]
  store ptr %56, ptr %9, align 8
  br label %57

57:                                               ; preds = %55, %45
  %58 = load ptr, ptr %8, align 8
  store ptr %58, ptr %7, align 8
  br label %159

59:                                               ; preds = %2
  %60 = load ptr, ptr %6, align 8
  %61 = icmp ne ptr %60, null
  br i1 %61, label %74, label %62

62:                                               ; preds = %59
  %63 = load ptr, ptr %3, align 8
  %64 = load i64, ptr %63, align 8
  store i64 %64, ptr %10, align 8
  %65 = load ptr, ptr %7, align 8
  store i64 %64, ptr %65, align 8
  %66 = load i64, ptr %10, align 8
  %67 = and i64 %66, -4
  %68 = inttoptr i64 %67 to ptr
  store ptr %68, ptr %8, align 8
  %69 = load ptr, ptr %3, align 8
  %70 = load ptr, ptr %7, align 8
  %71 = load ptr, ptr %8, align 8
  %72 = load ptr, ptr %4, align 8
  call void @__rb_change_child(ptr noundef %69, ptr noundef %70, ptr noundef %71, ptr noundef %72) #2
  store ptr null, ptr %9, align 8
  %73 = load ptr, ptr %8, align 8
  store ptr %73, ptr %7, align 8
  br label %158

74:                                               ; preds = %59
  %75 = load ptr, ptr %6, align 8
  store ptr %75, ptr %11, align 8
  %76 = load ptr, ptr %6, align 8
  %77 = getelementptr inbounds nuw %struct.rb_node, ptr %76, i32 0, i32 2
  %78 = load ptr, ptr %77, align 8
  store ptr %78, ptr %7, align 8
  %79 = load ptr, ptr %7, align 8
  %80 = icmp ne ptr %79, null
  br i1 %80, label %91, label %81

81:                                               ; preds = %74
  %82 = load ptr, ptr %11, align 8
  store ptr %82, ptr %8, align 8
  %83 = load ptr, ptr %11, align 8
  %84 = getelementptr inbounds nuw %struct.rb_node, ptr %83, i32 0, i32 1
  %85 = load ptr, ptr %84, align 8
  store ptr %85, ptr %12, align 8
  %86 = load ptr, ptr %5, align 8
  %87 = getelementptr inbounds nuw %struct.rb_augment_callbacks, ptr %86, i32 0, i32 1
  %88 = load ptr, ptr %87, align 8
  %89 = load ptr, ptr %3, align 8
  %90 = load ptr, ptr %11, align 8
  call void %88(ptr noundef %89, ptr noundef %90) #3, !inline_history !6
  br label %121

91:                                               ; preds = %74
  br label %92

92:                                               ; preds = %92, %91
  %93 = load ptr, ptr %11, align 8
  store ptr %93, ptr %8, align 8
  %94 = load ptr, ptr %7, align 8
  store ptr %94, ptr %11, align 8
  %95 = load ptr, ptr %7, align 8
  %96 = getelementptr inbounds nuw %struct.rb_node, ptr %95, i32 0, i32 2
  %97 = load ptr, ptr %96, align 8
  store ptr %97, ptr %7, align 8
  %98 = load ptr, ptr %7, align 8
  %99 = icmp ne ptr %98, null
  br i1 %99, label %92, label %100, !llvm.loop !7

100:                                              ; preds = %92
  %101 = load ptr, ptr %11, align 8
  %102 = getelementptr inbounds nuw %struct.rb_node, ptr %101, i32 0, i32 1
  %103 = load ptr, ptr %102, align 8
  store ptr %103, ptr %12, align 8
  %104 = load ptr, ptr %12, align 8
  %105 = load ptr, ptr %8, align 8
  %106 = getelementptr inbounds nuw %struct.rb_node, ptr %105, i32 0, i32 2
  store volatile ptr %104, ptr %106, align 8
  %107 = load ptr, ptr %6, align 8
  %108 = load ptr, ptr %11, align 8
  %109 = getelementptr inbounds nuw %struct.rb_node, ptr %108, i32 0, i32 1
  store volatile ptr %107, ptr %109, align 8
  %110 = load ptr, ptr %6, align 8
  %111 = load ptr, ptr %11, align 8
  call void @rb_set_parent(ptr noundef %110, ptr noundef %111) #2
  %112 = load ptr, ptr %5, align 8
  %113 = getelementptr inbounds nuw %struct.rb_augment_callbacks, ptr %112, i32 0, i32 1
  %114 = load ptr, ptr %113, align 8
  %115 = load ptr, ptr %3, align 8
  %116 = load ptr, ptr %11, align 8
  call void %114(ptr noundef %115, ptr noundef %116) #3, !inline_history !6
  %117 = load ptr, ptr %5, align 8
  %118 = load ptr, ptr %117, align 8
  %119 = load ptr, ptr %8, align 8
  %120 = load ptr, ptr %11, align 8
  call void %118(ptr noundef %119, ptr noundef %120) #3, !inline_history !6
  br label %121

121:                                              ; preds = %100, %81
  %122 = load ptr, ptr %3, align 8
  %123 = getelementptr inbounds nuw %struct.rb_node, ptr %122, i32 0, i32 2
  %124 = load ptr, ptr %123, align 8
  store ptr %124, ptr %7, align 8
  %125 = load ptr, ptr %7, align 8
  %126 = load ptr, ptr %11, align 8
  %127 = getelementptr inbounds nuw %struct.rb_node, ptr %126, i32 0, i32 2
  store volatile ptr %125, ptr %127, align 8
  %128 = load ptr, ptr %7, align 8
  %129 = load ptr, ptr %11, align 8
  call void @rb_set_parent(ptr noundef %128, ptr noundef %129) #2
  %130 = load ptr, ptr %3, align 8
  %131 = load i64, ptr %130, align 8
  store i64 %131, ptr %10, align 8
  %132 = load i64, ptr %10, align 8
  %133 = and i64 %132, -4
  %134 = inttoptr i64 %133 to ptr
  store ptr %134, ptr %7, align 8
  %135 = load ptr, ptr %3, align 8
  %136 = load ptr, ptr %11, align 8
  %137 = load ptr, ptr %7, align 8
  %138 = load ptr, ptr %4, align 8
  call void @__rb_change_child(ptr noundef %135, ptr noundef %136, ptr noundef %137, ptr noundef %138) #2
  %139 = load ptr, ptr %12, align 8
  %140 = icmp ne ptr %139, null
  br i1 %140, label %141, label %144

141:                                              ; preds = %121
  %142 = load ptr, ptr %12, align 8
  %143 = load ptr, ptr %8, align 8
  call void @rb_set_parent_color(ptr noundef %142, ptr noundef %143, i32 noundef 1) #2
  store ptr null, ptr %9, align 8
  br label %154

144:                                              ; preds = %121
  %145 = load ptr, ptr %11, align 8
  %146 = load i64, ptr %145, align 8
  %147 = and i64 %146, 1
  %148 = icmp ne i64 %147, 0
  br i1 %148, label %149, label %151

149:                                              ; preds = %144
  %150 = load ptr, ptr %8, align 8
  br label %152

151:                                              ; preds = %144
  br label %152

152:                                              ; preds = %151, %149
  %153 = phi ptr [ %150, %149 ], [ null, %151 ]
  store ptr %153, ptr %9, align 8
  br label %154

154:                                              ; preds = %152, %141
  %155 = load i64, ptr %10, align 8
  %156 = load ptr, ptr %11, align 8
  store i64 %155, ptr %156, align 8
  %157 = load ptr, ptr %11, align 8
  store ptr %157, ptr %7, align 8
  br label %158

158:                                              ; preds = %154, %62
  br label %159

159:                                              ; preds = %57, %158
  %160 = load ptr, ptr %5, align 8
  %161 = load ptr, ptr %160, align 8
  %162 = load ptr, ptr %7, align 8
  call void %161(ptr noundef %162, ptr noundef null) #3, !inline_history !6
  %163 = load ptr, ptr %9, align 8
  store ptr %163, ptr %22, align 8
  %164 = load ptr, ptr %22, align 8
  %165 = icmp ne ptr %164, null
  br i1 %165, label %166, label %408

166:                                              ; preds = %159
  %167 = load ptr, ptr %22, align 8
  %168 = load ptr, ptr %21, align 8
  store ptr %167, ptr %13, align 8
  store ptr %168, ptr %14, align 8
  store ptr @dummy_rotate, ptr %15, align 8
  store ptr null, ptr %16, align 8
  br label %169

169:                                              ; preds = %356, %239, %166
  %170 = load ptr, ptr %13, align 8
  %171 = getelementptr inbounds nuw %struct.rb_node, ptr %170, i32 0, i32 1
  %172 = load ptr, ptr %171, align 8
  store ptr %172, ptr %17, align 8
  %173 = load ptr, ptr %16, align 8
  %174 = load ptr, ptr %17, align 8
  %175 = icmp ne ptr %173, %174
  br i1 %175, label %176, label %290

176:                                              ; preds = %169
  %177 = load ptr, ptr %17, align 8
  %178 = load i64, ptr %177, align 8
  %179 = and i64 %178, 1
  %180 = icmp ne i64 %179, 0
  br i1 %180, label %200, label %181

181:                                              ; preds = %176
  %182 = load ptr, ptr %17, align 8
  %183 = getelementptr inbounds nuw %struct.rb_node, ptr %182, i32 0, i32 2
  %184 = load ptr, ptr %183, align 8
  store ptr %184, ptr %18, align 8
  %185 = load ptr, ptr %18, align 8
  %186 = load ptr, ptr %13, align 8
  %187 = getelementptr inbounds nuw %struct.rb_node, ptr %186, i32 0, i32 1
  store volatile ptr %185, ptr %187, align 8
  %188 = load ptr, ptr %13, align 8
  %189 = load ptr, ptr %17, align 8
  %190 = getelementptr inbounds nuw %struct.rb_node, ptr %189, i32 0, i32 2
  store volatile ptr %188, ptr %190, align 8
  %191 = load ptr, ptr %18, align 8
  %192 = load ptr, ptr %13, align 8
  call void @rb_set_parent_color(ptr noundef %191, ptr noundef %192, i32 noundef 1) #2
  %193 = load ptr, ptr %13, align 8
  %194 = load ptr, ptr %17, align 8
  %195 = load ptr, ptr %14, align 8
  call void @__rb_rotate_set_parents(ptr noundef %193, ptr noundef %194, ptr noundef %195, i32 noundef 0) #2
  %196 = load ptr, ptr %15, align 8
  %197 = load ptr, ptr %13, align 8
  %198 = load ptr, ptr %17, align 8
  call void %196(ptr noundef %197, ptr noundef %198) #3, !inline_history !4
  %199 = load ptr, ptr %18, align 8
  store ptr %199, ptr %17, align 8
  br label %200

200:                                              ; preds = %181, %176
  %201 = load ptr, ptr %17, align 8
  %202 = getelementptr inbounds nuw %struct.rb_node, ptr %201, i32 0, i32 1
  %203 = load ptr, ptr %202, align 8
  store ptr %203, ptr %18, align 8
  %204 = load ptr, ptr %18, align 8
  %205 = icmp ne ptr %204, null
  br i1 %205, label %206, label %211

206:                                              ; preds = %200
  %207 = load ptr, ptr %18, align 8
  %208 = load i64, ptr %207, align 8
  %209 = and i64 %208, 1
  %210 = icmp ne i64 %209, 0
  br i1 %210, label %211, label %266

211:                                              ; preds = %206, %200
  %212 = load ptr, ptr %17, align 8
  %213 = getelementptr inbounds nuw %struct.rb_node, ptr %212, i32 0, i32 2
  %214 = load ptr, ptr %213, align 8
  store ptr %214, ptr %19, align 8
  %215 = load ptr, ptr %19, align 8
  %216 = icmp ne ptr %215, null
  br i1 %216, label %217, label %222

217:                                              ; preds = %211
  %218 = load ptr, ptr %19, align 8
  %219 = load i64, ptr %218, align 8
  %220 = and i64 %219, 1
  %221 = icmp ne i64 %220, 0
  br i1 %221, label %222, label %242

222:                                              ; preds = %217, %211
  %223 = load ptr, ptr %17, align 8
  %224 = load ptr, ptr %13, align 8
  call void @rb_set_parent_color(ptr noundef %223, ptr noundef %224, i32 noundef 0) #2
  %225 = load ptr, ptr %13, align 8
  %226 = load i64, ptr %225, align 8
  %227 = and i64 %226, 1
  %228 = icmp ne i64 %227, 0
  br i1 %228, label %231, label %229

229:                                              ; preds = %222
  %230 = load ptr, ptr %13, align 8
  call void @rb_set_black(ptr noundef %230) #2
  br label %241

231:                                              ; preds = %222
  %232 = load ptr, ptr %13, align 8
  store ptr %232, ptr %16, align 8
  %233 = load ptr, ptr %16, align 8
  %234 = load i64, ptr %233, align 8
  %235 = and i64 %234, -4
  %236 = inttoptr i64 %235 to ptr
  store ptr %236, ptr %13, align 8
  %237 = load ptr, ptr %13, align 8
  %238 = icmp ne ptr %237, null
  br i1 %238, label %239, label %240

239:                                              ; preds = %231
  br label %169

240:                                              ; preds = %231
  br label %241

241:                                              ; preds = %240, %229
  br label %407

242:                                              ; preds = %217
  %243 = load ptr, ptr %19, align 8
  %244 = getelementptr inbounds nuw %struct.rb_node, ptr %243, i32 0, i32 1
  %245 = load ptr, ptr %244, align 8
  store ptr %245, ptr %18, align 8
  %246 = load ptr, ptr %18, align 8
  %247 = load ptr, ptr %17, align 8
  %248 = getelementptr inbounds nuw %struct.rb_node, ptr %247, i32 0, i32 2
  store volatile ptr %246, ptr %248, align 8
  %249 = load ptr, ptr %17, align 8
  %250 = load ptr, ptr %19, align 8
  %251 = getelementptr inbounds nuw %struct.rb_node, ptr %250, i32 0, i32 1
  store volatile ptr %249, ptr %251, align 8
  %252 = load ptr, ptr %19, align 8
  %253 = load ptr, ptr %13, align 8
  %254 = getelementptr inbounds nuw %struct.rb_node, ptr %253, i32 0, i32 1
  store volatile ptr %252, ptr %254, align 8
  %255 = load ptr, ptr %18, align 8
  %256 = icmp ne ptr %255, null
  br i1 %256, label %257, label %260

257:                                              ; preds = %242
  %258 = load ptr, ptr %18, align 8
  %259 = load ptr, ptr %17, align 8
  call void @rb_set_parent_color(ptr noundef %258, ptr noundef %259, i32 noundef 1) #2
  br label %260

260:                                              ; preds = %257, %242
  %261 = load ptr, ptr %15, align 8
  %262 = load ptr, ptr %17, align 8
  %263 = load ptr, ptr %19, align 8
  call void %261(ptr noundef %262, ptr noundef %263) #3, !inline_history !4
  %264 = load ptr, ptr %17, align 8
  store ptr %264, ptr %18, align 8
  %265 = load ptr, ptr %19, align 8
  store ptr %265, ptr %17, align 8
  br label %266

266:                                              ; preds = %260, %206
  %267 = load ptr, ptr %17, align 8
  %268 = getelementptr inbounds nuw %struct.rb_node, ptr %267, i32 0, i32 2
  %269 = load ptr, ptr %268, align 8
  store ptr %269, ptr %19, align 8
  %270 = load ptr, ptr %19, align 8
  %271 = load ptr, ptr %13, align 8
  %272 = getelementptr inbounds nuw %struct.rb_node, ptr %271, i32 0, i32 1
  store volatile ptr %270, ptr %272, align 8
  %273 = load ptr, ptr %13, align 8
  %274 = load ptr, ptr %17, align 8
  %275 = getelementptr inbounds nuw %struct.rb_node, ptr %274, i32 0, i32 2
  store volatile ptr %273, ptr %275, align 8
  %276 = load ptr, ptr %18, align 8
  %277 = load ptr, ptr %17, align 8
  call void @rb_set_parent_color(ptr noundef %276, ptr noundef %277, i32 noundef 1) #2
  %278 = load ptr, ptr %19, align 8
  %279 = icmp ne ptr %278, null
  br i1 %279, label %280, label %283

280:                                              ; preds = %266
  %281 = load ptr, ptr %19, align 8
  %282 = load ptr, ptr %13, align 8
  call void @rb_set_parent(ptr noundef %281, ptr noundef %282) #2
  br label %283

283:                                              ; preds = %280, %266
  %284 = load ptr, ptr %13, align 8
  %285 = load ptr, ptr %17, align 8
  %286 = load ptr, ptr %14, align 8
  call void @__rb_rotate_set_parents(ptr noundef %284, ptr noundef %285, ptr noundef %286, i32 noundef 1) #2
  %287 = load ptr, ptr %15, align 8
  %288 = load ptr, ptr %13, align 8
  %289 = load ptr, ptr %17, align 8
  call void %287(ptr noundef %288, ptr noundef %289) #3, !inline_history !4
  br label %407

290:                                              ; preds = %169
  %291 = load ptr, ptr %13, align 8
  %292 = getelementptr inbounds nuw %struct.rb_node, ptr %291, i32 0, i32 2
  %293 = load ptr, ptr %292, align 8
  store ptr %293, ptr %17, align 8
  %294 = load ptr, ptr %17, align 8
  %295 = load i64, ptr %294, align 8
  %296 = and i64 %295, 1
  %297 = icmp ne i64 %296, 0
  br i1 %297, label %317, label %298

298:                                              ; preds = %290
  %299 = load ptr, ptr %17, align 8
  %300 = getelementptr inbounds nuw %struct.rb_node, ptr %299, i32 0, i32 1
  %301 = load ptr, ptr %300, align 8
  store ptr %301, ptr %18, align 8
  %302 = load ptr, ptr %18, align 8
  %303 = load ptr, ptr %13, align 8
  %304 = getelementptr inbounds nuw %struct.rb_node, ptr %303, i32 0, i32 2
  store volatile ptr %302, ptr %304, align 8
  %305 = load ptr, ptr %13, align 8
  %306 = load ptr, ptr %17, align 8
  %307 = getelementptr inbounds nuw %struct.rb_node, ptr %306, i32 0, i32 1
  store volatile ptr %305, ptr %307, align 8
  %308 = load ptr, ptr %18, align 8
  %309 = load ptr, ptr %13, align 8
  call void @rb_set_parent_color(ptr noundef %308, ptr noundef %309, i32 noundef 1) #2
  %310 = load ptr, ptr %13, align 8
  %311 = load ptr, ptr %17, align 8
  %312 = load ptr, ptr %14, align 8
  call void @__rb_rotate_set_parents(ptr noundef %310, ptr noundef %311, ptr noundef %312, i32 noundef 0) #2
  %313 = load ptr, ptr %15, align 8
  %314 = load ptr, ptr %13, align 8
  %315 = load ptr, ptr %17, align 8
  call void %313(ptr noundef %314, ptr noundef %315) #3, !inline_history !4
  %316 = load ptr, ptr %18, align 8
  store ptr %316, ptr %17, align 8
  br label %317

317:                                              ; preds = %298, %290
  %318 = load ptr, ptr %17, align 8
  %319 = getelementptr inbounds nuw %struct.rb_node, ptr %318, i32 0, i32 2
  %320 = load ptr, ptr %319, align 8
  store ptr %320, ptr %18, align 8
  %321 = load ptr, ptr %18, align 8
  %322 = icmp ne ptr %321, null
  br i1 %322, label %323, label %328

323:                                              ; preds = %317
  %324 = load ptr, ptr %18, align 8
  %325 = load i64, ptr %324, align 8
  %326 = and i64 %325, 1
  %327 = icmp ne i64 %326, 0
  br i1 %327, label %328, label %383

328:                                              ; preds = %323, %317
  %329 = load ptr, ptr %17, align 8
  %330 = getelementptr inbounds nuw %struct.rb_node, ptr %329, i32 0, i32 1
  %331 = load ptr, ptr %330, align 8
  store ptr %331, ptr %19, align 8
  %332 = load ptr, ptr %19, align 8
  %333 = icmp ne ptr %332, null
  br i1 %333, label %334, label %339

334:                                              ; preds = %328
  %335 = load ptr, ptr %19, align 8
  %336 = load i64, ptr %335, align 8
  %337 = and i64 %336, 1
  %338 = icmp ne i64 %337, 0
  br i1 %338, label %339, label %359

339:                                              ; preds = %334, %328
  %340 = load ptr, ptr %17, align 8
  %341 = load ptr, ptr %13, align 8
  call void @rb_set_parent_color(ptr noundef %340, ptr noundef %341, i32 noundef 0) #2
  %342 = load ptr, ptr %13, align 8
  %343 = load i64, ptr %342, align 8
  %344 = and i64 %343, 1
  %345 = icmp ne i64 %344, 0
  br i1 %345, label %348, label %346

346:                                              ; preds = %339
  %347 = load ptr, ptr %13, align 8
  call void @rb_set_black(ptr noundef %347) #2
  br label %358

348:                                              ; preds = %339
  %349 = load ptr, ptr %13, align 8
  store ptr %349, ptr %16, align 8
  %350 = load ptr, ptr %16, align 8
  %351 = load i64, ptr %350, align 8
  %352 = and i64 %351, -4
  %353 = inttoptr i64 %352 to ptr
  store ptr %353, ptr %13, align 8
  %354 = load ptr, ptr %13, align 8
  %355 = icmp ne ptr %354, null
  br i1 %355, label %356, label %357

356:                                              ; preds = %348
  br label %169

357:                                              ; preds = %348
  br label %358

358:                                              ; preds = %357, %346
  br label %407

359:                                              ; preds = %334
  %360 = load ptr, ptr %19, align 8
  %361 = getelementptr inbounds nuw %struct.rb_node, ptr %360, i32 0, i32 2
  %362 = load ptr, ptr %361, align 8
  store ptr %362, ptr %18, align 8
  %363 = load ptr, ptr %18, align 8
  %364 = load ptr, ptr %17, align 8
  %365 = getelementptr inbounds nuw %struct.rb_node, ptr %364, i32 0, i32 1
  store volatile ptr %363, ptr %365, align 8
  %366 = load ptr, ptr %17, align 8
  %367 = load ptr, ptr %19, align 8
  %368 = getelementptr inbounds nuw %struct.rb_node, ptr %367, i32 0, i32 2
  store volatile ptr %366, ptr %368, align 8
  %369 = load ptr, ptr %19, align 8
  %370 = load ptr, ptr %13, align 8
  %371 = getelementptr inbounds nuw %struct.rb_node, ptr %370, i32 0, i32 2
  store volatile ptr %369, ptr %371, align 8
  %372 = load ptr, ptr %18, align 8
  %373 = icmp ne ptr %372, null
  br i1 %373, label %374, label %377

374:                                              ; preds = %359
  %375 = load ptr, ptr %18, align 8
  %376 = load ptr, ptr %17, align 8
  call void @rb_set_parent_color(ptr noundef %375, ptr noundef %376, i32 noundef 1) #2
  br label %377

377:                                              ; preds = %374, %359
  %378 = load ptr, ptr %15, align 8
  %379 = load ptr, ptr %17, align 8
  %380 = load ptr, ptr %19, align 8
  call void %378(ptr noundef %379, ptr noundef %380) #3, !inline_history !4
  %381 = load ptr, ptr %17, align 8
  store ptr %381, ptr %18, align 8
  %382 = load ptr, ptr %19, align 8
  store ptr %382, ptr %17, align 8
  br label %383

383:                                              ; preds = %377, %323
  %384 = load ptr, ptr %17, align 8
  %385 = getelementptr inbounds nuw %struct.rb_node, ptr %384, i32 0, i32 1
  %386 = load ptr, ptr %385, align 8
  store ptr %386, ptr %19, align 8
  %387 = load ptr, ptr %19, align 8
  %388 = load ptr, ptr %13, align 8
  %389 = getelementptr inbounds nuw %struct.rb_node, ptr %388, i32 0, i32 2
  store volatile ptr %387, ptr %389, align 8
  %390 = load ptr, ptr %13, align 8
  %391 = load ptr, ptr %17, align 8
  %392 = getelementptr inbounds nuw %struct.rb_node, ptr %391, i32 0, i32 1
  store volatile ptr %390, ptr %392, align 8
  %393 = load ptr, ptr %18, align 8
  %394 = load ptr, ptr %17, align 8
  call void @rb_set_parent_color(ptr noundef %393, ptr noundef %394, i32 noundef 1) #2
  %395 = load ptr, ptr %19, align 8
  %396 = icmp ne ptr %395, null
  br i1 %396, label %397, label %400

397:                                              ; preds = %383
  %398 = load ptr, ptr %19, align 8
  %399 = load ptr, ptr %13, align 8
  call void @rb_set_parent(ptr noundef %398, ptr noundef %399) #2
  br label %400

400:                                              ; preds = %397, %383
  %401 = load ptr, ptr %13, align 8
  %402 = load ptr, ptr %17, align 8
  %403 = load ptr, ptr %14, align 8
  call void @__rb_rotate_set_parents(ptr noundef %401, ptr noundef %402, ptr noundef %403, i32 noundef 1) #2
  %404 = load ptr, ptr %15, align 8
  %405 = load ptr, ptr %13, align 8
  %406 = load ptr, ptr %17, align 8
  call void %404(ptr noundef %405, ptr noundef %406) #3, !inline_history !4
  br label %407

407:                                              ; preds = %241, %283, %358, %400
  br label %408

408:                                              ; preds = %407, %159
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @__rb_insert_augmented(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  store ptr %0, ptr %10, align 8
  store ptr %1, ptr %11, align 8
  store ptr %2, ptr %12, align 8
  %13 = load ptr, ptr %10, align 8
  %14 = load ptr, ptr %11, align 8
  %15 = load ptr, ptr %12, align 8
  store ptr %13, ptr %4, align 8
  store ptr %14, ptr %5, align 8
  store ptr %15, ptr %6, align 8
  %16 = load ptr, ptr %4, align 8
  %17 = call ptr @rb_red_parent(ptr noundef %16) #2
  store ptr %17, ptr %7, align 8
  br label %18

18:                                               ; preds = %124, %50, %3
  %19 = load ptr, ptr %7, align 8
  %20 = icmp ne ptr %19, null
  %21 = xor i1 %20, true
  %22 = xor i1 %20, true
  %23 = zext i1 %22 to i32
  %24 = sext i32 %23 to i64
  br i1 %22, label %25, label %27

25:                                               ; preds = %18
  %26 = load ptr, ptr %4, align 8
  call void @rb_set_parent_color(ptr noundef %26, ptr noundef null, i32 noundef 1) #2
  br label %187

27:                                               ; preds = %18
  %28 = load ptr, ptr %7, align 8
  %29 = load i64, ptr %28, align 8
  %30 = and i64 %29, 1
  %31 = icmp ne i64 %30, 0
  br i1 %31, label %32, label %33

32:                                               ; preds = %27
  br label %187

33:                                               ; preds = %27
  %34 = load ptr, ptr %7, align 8
  %35 = call ptr @rb_red_parent(ptr noundef %34) #2
  store ptr %35, ptr %8, align 8
  %36 = load ptr, ptr %8, align 8
  %37 = getelementptr inbounds nuw %struct.rb_node, ptr %36, i32 0, i32 1
  %38 = load ptr, ptr %37, align 8
  store ptr %38, ptr %9, align 8
  %39 = load ptr, ptr %7, align 8
  %40 = load ptr, ptr %9, align 8
  %41 = icmp ne ptr %39, %40
  br i1 %41, label %42, label %113

42:                                               ; preds = %33
  %43 = load ptr, ptr %9, align 8
  %44 = icmp ne ptr %43, null
  br i1 %44, label %45, label %62

45:                                               ; preds = %42
  %46 = load ptr, ptr %9, align 8
  %47 = load i64, ptr %46, align 8
  %48 = and i64 %47, 1
  %49 = icmp ne i64 %48, 0
  br i1 %49, label %62, label %50

50:                                               ; preds = %45
  %51 = load ptr, ptr %9, align 8
  %52 = load ptr, ptr %8, align 8
  call void @rb_set_parent_color(ptr noundef %51, ptr noundef %52, i32 noundef 1) #2
  %53 = load ptr, ptr %7, align 8
  %54 = load ptr, ptr %8, align 8
  call void @rb_set_parent_color(ptr noundef %53, ptr noundef %54, i32 noundef 1) #2
  %55 = load ptr, ptr %8, align 8
  store ptr %55, ptr %4, align 8
  %56 = load ptr, ptr %4, align 8
  %57 = load i64, ptr %56, align 8
  %58 = and i64 %57, -4
  %59 = inttoptr i64 %58 to ptr
  store ptr %59, ptr %7, align 8
  %60 = load ptr, ptr %4, align 8
  %61 = load ptr, ptr %7, align 8
  call void @rb_set_parent_color(ptr noundef %60, ptr noundef %61, i32 noundef 0) #2
  br label %18

62:                                               ; preds = %45, %42
  %63 = load ptr, ptr %7, align 8
  %64 = getelementptr inbounds nuw %struct.rb_node, ptr %63, i32 0, i32 1
  %65 = load ptr, ptr %64, align 8
  store ptr %65, ptr %9, align 8
  %66 = load ptr, ptr %4, align 8
  %67 = load ptr, ptr %9, align 8
  %68 = icmp eq ptr %66, %67
  br i1 %68, label %69, label %94

69:                                               ; preds = %62
  %70 = load ptr, ptr %4, align 8
  %71 = getelementptr inbounds nuw %struct.rb_node, ptr %70, i32 0, i32 2
  %72 = load ptr, ptr %71, align 8
  store ptr %72, ptr %9, align 8
  %73 = load ptr, ptr %9, align 8
  %74 = load ptr, ptr %7, align 8
  %75 = getelementptr inbounds nuw %struct.rb_node, ptr %74, i32 0, i32 1
  store volatile ptr %73, ptr %75, align 8
  %76 = load ptr, ptr %7, align 8
  %77 = load ptr, ptr %4, align 8
  %78 = getelementptr inbounds nuw %struct.rb_node, ptr %77, i32 0, i32 2
  store volatile ptr %76, ptr %78, align 8
  %79 = load ptr, ptr %9, align 8
  %80 = icmp ne ptr %79, null
  br i1 %80, label %81, label %84

81:                                               ; preds = %69
  %82 = load ptr, ptr %9, align 8
  %83 = load ptr, ptr %7, align 8
  call void @rb_set_parent_color(ptr noundef %82, ptr noundef %83, i32 noundef 1) #2
  br label %84

84:                                               ; preds = %81, %69
  %85 = load ptr, ptr %7, align 8
  %86 = load ptr, ptr %4, align 8
  call void @rb_set_parent_color(ptr noundef %85, ptr noundef %86, i32 noundef 0) #2
  %87 = load ptr, ptr %6, align 8
  %88 = load ptr, ptr %7, align 8
  %89 = load ptr, ptr %4, align 8
  call void %87(ptr noundef %88, ptr noundef %89) #3, !inline_history !5
  %90 = load ptr, ptr %4, align 8
  store ptr %90, ptr %7, align 8
  %91 = load ptr, ptr %4, align 8
  %92 = getelementptr inbounds nuw %struct.rb_node, ptr %91, i32 0, i32 1
  %93 = load ptr, ptr %92, align 8
  store ptr %93, ptr %9, align 8
  br label %94

94:                                               ; preds = %84, %62
  %95 = load ptr, ptr %9, align 8
  %96 = load ptr, ptr %8, align 8
  %97 = getelementptr inbounds nuw %struct.rb_node, ptr %96, i32 0, i32 2
  store volatile ptr %95, ptr %97, align 8
  %98 = load ptr, ptr %8, align 8
  %99 = load ptr, ptr %7, align 8
  %100 = getelementptr inbounds nuw %struct.rb_node, ptr %99, i32 0, i32 1
  store volatile ptr %98, ptr %100, align 8
  %101 = load ptr, ptr %9, align 8
  %102 = icmp ne ptr %101, null
  br i1 %102, label %103, label %106

103:                                              ; preds = %94
  %104 = load ptr, ptr %9, align 8
  %105 = load ptr, ptr %8, align 8
  call void @rb_set_parent_color(ptr noundef %104, ptr noundef %105, i32 noundef 1) #2
  br label %106

106:                                              ; preds = %103, %94
  %107 = load ptr, ptr %8, align 8
  %108 = load ptr, ptr %7, align 8
  %109 = load ptr, ptr %5, align 8
  call void @__rb_rotate_set_parents(ptr noundef %107, ptr noundef %108, ptr noundef %109, i32 noundef 0) #2
  %110 = load ptr, ptr %6, align 8
  %111 = load ptr, ptr %8, align 8
  %112 = load ptr, ptr %7, align 8
  call void %110(ptr noundef %111, ptr noundef %112) #3, !inline_history !5
  br label %187

113:                                              ; preds = %33
  %114 = load ptr, ptr %8, align 8
  %115 = getelementptr inbounds nuw %struct.rb_node, ptr %114, i32 0, i32 2
  %116 = load ptr, ptr %115, align 8
  store ptr %116, ptr %9, align 8
  %117 = load ptr, ptr %9, align 8
  %118 = icmp ne ptr %117, null
  br i1 %118, label %119, label %136

119:                                              ; preds = %113
  %120 = load ptr, ptr %9, align 8
  %121 = load i64, ptr %120, align 8
  %122 = and i64 %121, 1
  %123 = icmp ne i64 %122, 0
  br i1 %123, label %136, label %124

124:                                              ; preds = %119
  %125 = load ptr, ptr %9, align 8
  %126 = load ptr, ptr %8, align 8
  call void @rb_set_parent_color(ptr noundef %125, ptr noundef %126, i32 noundef 1) #2
  %127 = load ptr, ptr %7, align 8
  %128 = load ptr, ptr %8, align 8
  call void @rb_set_parent_color(ptr noundef %127, ptr noundef %128, i32 noundef 1) #2
  %129 = load ptr, ptr %8, align 8
  store ptr %129, ptr %4, align 8
  %130 = load ptr, ptr %4, align 8
  %131 = load i64, ptr %130, align 8
  %132 = and i64 %131, -4
  %133 = inttoptr i64 %132 to ptr
  store ptr %133, ptr %7, align 8
  %134 = load ptr, ptr %4, align 8
  %135 = load ptr, ptr %7, align 8
  call void @rb_set_parent_color(ptr noundef %134, ptr noundef %135, i32 noundef 0) #2
  br label %18

136:                                              ; preds = %119, %113
  %137 = load ptr, ptr %7, align 8
  %138 = getelementptr inbounds nuw %struct.rb_node, ptr %137, i32 0, i32 2
  %139 = load ptr, ptr %138, align 8
  store ptr %139, ptr %9, align 8
  %140 = load ptr, ptr %4, align 8
  %141 = load ptr, ptr %9, align 8
  %142 = icmp eq ptr %140, %141
  br i1 %142, label %143, label %168

143:                                              ; preds = %136
  %144 = load ptr, ptr %4, align 8
  %145 = getelementptr inbounds nuw %struct.rb_node, ptr %144, i32 0, i32 1
  %146 = load ptr, ptr %145, align 8
  store ptr %146, ptr %9, align 8
  %147 = load ptr, ptr %9, align 8
  %148 = load ptr, ptr %7, align 8
  %149 = getelementptr inbounds nuw %struct.rb_node, ptr %148, i32 0, i32 2
  store volatile ptr %147, ptr %149, align 8
  %150 = load ptr, ptr %7, align 8
  %151 = load ptr, ptr %4, align 8
  %152 = getelementptr inbounds nuw %struct.rb_node, ptr %151, i32 0, i32 1
  store volatile ptr %150, ptr %152, align 8
  %153 = load ptr, ptr %9, align 8
  %154 = icmp ne ptr %153, null
  br i1 %154, label %155, label %158

155:                                              ; preds = %143
  %156 = load ptr, ptr %9, align 8
  %157 = load ptr, ptr %7, align 8
  call void @rb_set_parent_color(ptr noundef %156, ptr noundef %157, i32 noundef 1) #2
  br label %158

158:                                              ; preds = %155, %143
  %159 = load ptr, ptr %7, align 8
  %160 = load ptr, ptr %4, align 8
  call void @rb_set_parent_color(ptr noundef %159, ptr noundef %160, i32 noundef 0) #2
  %161 = load ptr, ptr %6, align 8
  %162 = load ptr, ptr %7, align 8
  %163 = load ptr, ptr %4, align 8
  call void %161(ptr noundef %162, ptr noundef %163) #3, !inline_history !5
  %164 = load ptr, ptr %4, align 8
  store ptr %164, ptr %7, align 8
  %165 = load ptr, ptr %4, align 8
  %166 = getelementptr inbounds nuw %struct.rb_node, ptr %165, i32 0, i32 2
  %167 = load ptr, ptr %166, align 8
  store ptr %167, ptr %9, align 8
  br label %168

168:                                              ; preds = %158, %136
  %169 = load ptr, ptr %9, align 8
  %170 = load ptr, ptr %8, align 8
  %171 = getelementptr inbounds nuw %struct.rb_node, ptr %170, i32 0, i32 1
  store volatile ptr %169, ptr %171, align 8
  %172 = load ptr, ptr %8, align 8
  %173 = load ptr, ptr %7, align 8
  %174 = getelementptr inbounds nuw %struct.rb_node, ptr %173, i32 0, i32 2
  store volatile ptr %172, ptr %174, align 8
  %175 = load ptr, ptr %9, align 8
  %176 = icmp ne ptr %175, null
  br i1 %176, label %177, label %180

177:                                              ; preds = %168
  %178 = load ptr, ptr %9, align 8
  %179 = load ptr, ptr %8, align 8
  call void @rb_set_parent_color(ptr noundef %178, ptr noundef %179, i32 noundef 1) #2
  br label %180

180:                                              ; preds = %177, %168
  %181 = load ptr, ptr %8, align 8
  %182 = load ptr, ptr %7, align 8
  %183 = load ptr, ptr %5, align 8
  call void @__rb_rotate_set_parents(ptr noundef %181, ptr noundef %182, ptr noundef %183, i32 noundef 0) #2
  %184 = load ptr, ptr %6, align 8
  %185 = load ptr, ptr %8, align 8
  %186 = load ptr, ptr %7, align 8
  call void %184(ptr noundef %185, ptr noundef %186) #3, !inline_history !5
  br label %187

187:                                              ; preds = %25, %32, %106, %180
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @rb_first(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds nuw %struct.rb_root, ptr %5, i32 0, i32 0
  %7 = load ptr, ptr %6, align 8
  store ptr %7, ptr %4, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = icmp ne ptr %8, null
  br i1 %9, label %11, label %10

10:                                               ; preds = %1
  store ptr null, ptr %2, align 8
  br label %23

11:                                               ; preds = %1
  br label %12

12:                                               ; preds = %17, %11
  %13 = load ptr, ptr %4, align 8
  %14 = getelementptr inbounds nuw %struct.rb_node, ptr %13, i32 0, i32 2
  %15 = load ptr, ptr %14, align 8
  %16 = icmp ne ptr %15, null
  br i1 %16, label %17, label %21

17:                                               ; preds = %12
  %18 = load ptr, ptr %4, align 8
  %19 = getelementptr inbounds nuw %struct.rb_node, ptr %18, i32 0, i32 2
  %20 = load ptr, ptr %19, align 8
  store ptr %20, ptr %4, align 8
  br label %12, !llvm.loop !9

21:                                               ; preds = %12
  %22 = load ptr, ptr %4, align 8
  store ptr %22, ptr %2, align 8
  br label %23

23:                                               ; preds = %21, %10
  %24 = load ptr, ptr %2, align 8
  ret ptr %24
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @rb_last(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds nuw %struct.rb_root, ptr %5, i32 0, i32 0
  %7 = load ptr, ptr %6, align 8
  store ptr %7, ptr %4, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = icmp ne ptr %8, null
  br i1 %9, label %11, label %10

10:                                               ; preds = %1
  store ptr null, ptr %2, align 8
  br label %23

11:                                               ; preds = %1
  br label %12

12:                                               ; preds = %17, %11
  %13 = load ptr, ptr %4, align 8
  %14 = getelementptr inbounds nuw %struct.rb_node, ptr %13, i32 0, i32 1
  %15 = load ptr, ptr %14, align 8
  %16 = icmp ne ptr %15, null
  br i1 %16, label %17, label %21

17:                                               ; preds = %12
  %18 = load ptr, ptr %4, align 8
  %19 = getelementptr inbounds nuw %struct.rb_node, ptr %18, i32 0, i32 1
  %20 = load ptr, ptr %19, align 8
  store ptr %20, ptr %4, align 8
  br label %12, !llvm.loop !10

21:                                               ; preds = %12
  %22 = load ptr, ptr %4, align 8
  store ptr %22, ptr %2, align 8
  br label %23

23:                                               ; preds = %21, %10
  %24 = load ptr, ptr %2, align 8
  ret ptr %24
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @rb_next(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds nuw %struct.rb_node, ptr %5, i32 0, i32 0
  %7 = load i64, ptr %6, align 8
  %8 = load ptr, ptr %3, align 8
  %9 = ptrtoint ptr %8 to i64
  %10 = icmp eq i64 %7, %9
  br i1 %10, label %11, label %12

11:                                               ; preds = %1
  store ptr null, ptr %2, align 8
  br label %52

12:                                               ; preds = %1
  %13 = load ptr, ptr %3, align 8
  %14 = getelementptr inbounds nuw %struct.rb_node, ptr %13, i32 0, i32 1
  %15 = load ptr, ptr %14, align 8
  %16 = icmp ne ptr %15, null
  br i1 %16, label %17, label %32

17:                                               ; preds = %12
  %18 = load ptr, ptr %3, align 8
  %19 = getelementptr inbounds nuw %struct.rb_node, ptr %18, i32 0, i32 1
  %20 = load ptr, ptr %19, align 8
  store ptr %20, ptr %3, align 8
  br label %21

21:                                               ; preds = %26, %17
  %22 = load ptr, ptr %3, align 8
  %23 = getelementptr inbounds nuw %struct.rb_node, ptr %22, i32 0, i32 2
  %24 = load ptr, ptr %23, align 8
  %25 = icmp ne ptr %24, null
  br i1 %25, label %26, label %30

26:                                               ; preds = %21
  %27 = load ptr, ptr %3, align 8
  %28 = getelementptr inbounds nuw %struct.rb_node, ptr %27, i32 0, i32 2
  %29 = load ptr, ptr %28, align 8
  store ptr %29, ptr %3, align 8
  br label %21, !llvm.loop !11

30:                                               ; preds = %21
  %31 = load ptr, ptr %3, align 8
  store ptr %31, ptr %2, align 8
  br label %52

32:                                               ; preds = %12
  br label %33

33:                                               ; preds = %48, %32
  %34 = load ptr, ptr %3, align 8
  %35 = getelementptr inbounds nuw %struct.rb_node, ptr %34, i32 0, i32 0
  %36 = load i64, ptr %35, align 8
  %37 = and i64 %36, -4
  %38 = inttoptr i64 %37 to ptr
  store ptr %38, ptr %4, align 8
  %39 = icmp ne ptr %38, null
  br i1 %39, label %40, label %46

40:                                               ; preds = %33
  %41 = load ptr, ptr %3, align 8
  %42 = load ptr, ptr %4, align 8
  %43 = getelementptr inbounds nuw %struct.rb_node, ptr %42, i32 0, i32 1
  %44 = load ptr, ptr %43, align 8
  %45 = icmp eq ptr %41, %44
  br label %46

46:                                               ; preds = %40, %33
  %47 = phi i1 [ false, %33 ], [ %45, %40 ]
  br i1 %47, label %48, label %50

48:                                               ; preds = %46
  %49 = load ptr, ptr %4, align 8
  store ptr %49, ptr %3, align 8
  br label %33, !llvm.loop !12

50:                                               ; preds = %46
  %51 = load ptr, ptr %4, align 8
  store ptr %51, ptr %2, align 8
  br label %52

52:                                               ; preds = %50, %30, %11
  %53 = load ptr, ptr %2, align 8
  ret ptr %53
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @rb_prev(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds nuw %struct.rb_node, ptr %5, i32 0, i32 0
  %7 = load i64, ptr %6, align 8
  %8 = load ptr, ptr %3, align 8
  %9 = ptrtoint ptr %8 to i64
  %10 = icmp eq i64 %7, %9
  br i1 %10, label %11, label %12

11:                                               ; preds = %1
  store ptr null, ptr %2, align 8
  br label %52

12:                                               ; preds = %1
  %13 = load ptr, ptr %3, align 8
  %14 = getelementptr inbounds nuw %struct.rb_node, ptr %13, i32 0, i32 2
  %15 = load ptr, ptr %14, align 8
  %16 = icmp ne ptr %15, null
  br i1 %16, label %17, label %32

17:                                               ; preds = %12
  %18 = load ptr, ptr %3, align 8
  %19 = getelementptr inbounds nuw %struct.rb_node, ptr %18, i32 0, i32 2
  %20 = load ptr, ptr %19, align 8
  store ptr %20, ptr %3, align 8
  br label %21

21:                                               ; preds = %26, %17
  %22 = load ptr, ptr %3, align 8
  %23 = getelementptr inbounds nuw %struct.rb_node, ptr %22, i32 0, i32 1
  %24 = load ptr, ptr %23, align 8
  %25 = icmp ne ptr %24, null
  br i1 %25, label %26, label %30

26:                                               ; preds = %21
  %27 = load ptr, ptr %3, align 8
  %28 = getelementptr inbounds nuw %struct.rb_node, ptr %27, i32 0, i32 1
  %29 = load ptr, ptr %28, align 8
  store ptr %29, ptr %3, align 8
  br label %21, !llvm.loop !13

30:                                               ; preds = %21
  %31 = load ptr, ptr %3, align 8
  store ptr %31, ptr %2, align 8
  br label %52

32:                                               ; preds = %12
  br label %33

33:                                               ; preds = %48, %32
  %34 = load ptr, ptr %3, align 8
  %35 = getelementptr inbounds nuw %struct.rb_node, ptr %34, i32 0, i32 0
  %36 = load i64, ptr %35, align 8
  %37 = and i64 %36, -4
  %38 = inttoptr i64 %37 to ptr
  store ptr %38, ptr %4, align 8
  %39 = icmp ne ptr %38, null
  br i1 %39, label %40, label %46

40:                                               ; preds = %33
  %41 = load ptr, ptr %3, align 8
  %42 = load ptr, ptr %4, align 8
  %43 = getelementptr inbounds nuw %struct.rb_node, ptr %42, i32 0, i32 2
  %44 = load ptr, ptr %43, align 8
  %45 = icmp eq ptr %41, %44
  br label %46

46:                                               ; preds = %40, %33
  %47 = phi i1 [ false, %33 ], [ %45, %40 ]
  br i1 %47, label %48, label %50

48:                                               ; preds = %46
  %49 = load ptr, ptr %4, align 8
  store ptr %49, ptr %3, align 8
  br label %33, !llvm.loop !14

50:                                               ; preds = %46
  %51 = load ptr, ptr %4, align 8
  store ptr %51, ptr %2, align 8
  br label %52

52:                                               ; preds = %50, %30, %11
  %53 = load ptr, ptr %2, align 8
  ret ptr %53
}

; Function Attrs: noinline nounwind optnone
define dso_local void @rb_replace_node(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = getelementptr inbounds nuw %struct.rb_node, ptr %8, i32 0, i32 0
  %10 = load i64, ptr %9, align 8
  %11 = and i64 %10, -4
  %12 = inttoptr i64 %11 to ptr
  store ptr %12, ptr %7, align 8
  %13 = load ptr, ptr %5, align 8
  %14 = load ptr, ptr %4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %13, ptr align 8 %14, i64 24, i1 false)
  %15 = load ptr, ptr %4, align 8
  %16 = getelementptr inbounds nuw %struct.rb_node, ptr %15, i32 0, i32 2
  %17 = load ptr, ptr %16, align 8
  %18 = icmp ne ptr %17, null
  br i1 %18, label %19, label %24

19:                                               ; preds = %3
  %20 = load ptr, ptr %4, align 8
  %21 = getelementptr inbounds nuw %struct.rb_node, ptr %20, i32 0, i32 2
  %22 = load ptr, ptr %21, align 8
  %23 = load ptr, ptr %5, align 8
  call void @rb_set_parent(ptr noundef %22, ptr noundef %23) #2
  br label %24

24:                                               ; preds = %19, %3
  %25 = load ptr, ptr %4, align 8
  %26 = getelementptr inbounds nuw %struct.rb_node, ptr %25, i32 0, i32 1
  %27 = load ptr, ptr %26, align 8
  %28 = icmp ne ptr %27, null
  br i1 %28, label %29, label %34

29:                                               ; preds = %24
  %30 = load ptr, ptr %4, align 8
  %31 = getelementptr inbounds nuw %struct.rb_node, ptr %30, i32 0, i32 1
  %32 = load ptr, ptr %31, align 8
  %33 = load ptr, ptr %5, align 8
  call void @rb_set_parent(ptr noundef %32, ptr noundef %33) #2
  br label %34

34:                                               ; preds = %29, %24
  %35 = load ptr, ptr %4, align 8
  %36 = load ptr, ptr %5, align 8
  %37 = load ptr, ptr %7, align 8
  %38 = load ptr, ptr %6, align 8
  call void @__rb_change_child(ptr noundef %35, ptr noundef %36, ptr noundef %37, ptr noundef %38) #2
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

; Function Attrs: noinline nounwind optnone
define internal void @rb_set_parent(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds nuw %struct.rb_node, ptr %5, i32 0, i32 0
  %7 = load i64, ptr %6, align 8
  %8 = and i64 %7, 1
  %9 = load ptr, ptr %4, align 8
  %10 = ptrtoint ptr %9 to i64
  %11 = add i64 %8, %10
  %12 = load ptr, ptr %3, align 8
  %13 = getelementptr inbounds nuw %struct.rb_node, ptr %12, i32 0, i32 0
  store i64 %11, ptr %13, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @__rb_change_child(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  store ptr %3, ptr %8, align 8
  %9 = load ptr, ptr %7, align 8
  %10 = icmp ne ptr %9, null
  br i1 %10, label %11, label %38

11:                                               ; preds = %4
  %12 = load ptr, ptr %7, align 8
  %13 = getelementptr inbounds nuw %struct.rb_node, ptr %12, i32 0, i32 2
  %14 = load ptr, ptr %13, align 8
  %15 = load ptr, ptr %5, align 8
  %16 = icmp eq ptr %14, %15
  br i1 %16, label %17, label %27

17:                                               ; preds = %11
  br label %18

18:                                               ; preds = %17
  br label %19

19:                                               ; preds = %18
  br label %20

20:                                               ; preds = %19
  br label %21

21:                                               ; preds = %20
  %22 = load ptr, ptr %6, align 8
  %23 = load ptr, ptr %7, align 8
  %24 = getelementptr inbounds nuw %struct.rb_node, ptr %23, i32 0, i32 2
  store volatile ptr %22, ptr %24, align 8
  br label %25

25:                                               ; preds = %21
  br label %26

26:                                               ; preds = %25
  br label %37

27:                                               ; preds = %11
  br label %28

28:                                               ; preds = %27
  br label %29

29:                                               ; preds = %28
  br label %30

30:                                               ; preds = %29
  br label %31

31:                                               ; preds = %30
  %32 = load ptr, ptr %6, align 8
  %33 = load ptr, ptr %7, align 8
  %34 = getelementptr inbounds nuw %struct.rb_node, ptr %33, i32 0, i32 1
  store volatile ptr %32, ptr %34, align 8
  br label %35

35:                                               ; preds = %31
  br label %36

36:                                               ; preds = %35
  br label %37

37:                                               ; preds = %36, %26
  br label %48

38:                                               ; preds = %4
  br label %39

39:                                               ; preds = %38
  br label %40

40:                                               ; preds = %39
  br label %41

41:                                               ; preds = %40
  br label %42

42:                                               ; preds = %41
  %43 = load ptr, ptr %6, align 8
  %44 = load ptr, ptr %8, align 8
  %45 = getelementptr inbounds nuw %struct.rb_root, ptr %44, i32 0, i32 0
  store volatile ptr %43, ptr %45, align 8
  br label %46

46:                                               ; preds = %42
  br label %47

47:                                               ; preds = %46
  br label %48

48:                                               ; preds = %47, %37
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @rb_replace_node_rcu(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = getelementptr inbounds nuw %struct.rb_node, ptr %8, i32 0, i32 0
  %10 = load i64, ptr %9, align 8
  %11 = and i64 %10, -4
  %12 = inttoptr i64 %11 to ptr
  store ptr %12, ptr %7, align 8
  %13 = load ptr, ptr %5, align 8
  %14 = load ptr, ptr %4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %13, ptr align 8 %14, i64 24, i1 false)
  %15 = load ptr, ptr %4, align 8
  %16 = getelementptr inbounds nuw %struct.rb_node, ptr %15, i32 0, i32 2
  %17 = load ptr, ptr %16, align 8
  %18 = icmp ne ptr %17, null
  br i1 %18, label %19, label %24

19:                                               ; preds = %3
  %20 = load ptr, ptr %4, align 8
  %21 = getelementptr inbounds nuw %struct.rb_node, ptr %20, i32 0, i32 2
  %22 = load ptr, ptr %21, align 8
  %23 = load ptr, ptr %5, align 8
  call void @rb_set_parent(ptr noundef %22, ptr noundef %23) #2
  br label %24

24:                                               ; preds = %19, %3
  %25 = load ptr, ptr %4, align 8
  %26 = getelementptr inbounds nuw %struct.rb_node, ptr %25, i32 0, i32 1
  %27 = load ptr, ptr %26, align 8
  %28 = icmp ne ptr %27, null
  br i1 %28, label %29, label %34

29:                                               ; preds = %24
  %30 = load ptr, ptr %4, align 8
  %31 = getelementptr inbounds nuw %struct.rb_node, ptr %30, i32 0, i32 1
  %32 = load ptr, ptr %31, align 8
  %33 = load ptr, ptr %5, align 8
  call void @rb_set_parent(ptr noundef %32, ptr noundef %33) #2
  br label %34

34:                                               ; preds = %29, %24
  %35 = load ptr, ptr %4, align 8
  %36 = load ptr, ptr %5, align 8
  %37 = load ptr, ptr %7, align 8
  %38 = load ptr, ptr %6, align 8
  call void @__rb_change_child_rcu(ptr noundef %35, ptr noundef %36, ptr noundef %37, ptr noundef %38) #2
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @__rb_change_child_rcu(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  %10 = alloca i64, align 8
  %11 = alloca i64, align 8
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  store ptr %3, ptr %8, align 8
  %12 = load ptr, ptr %7, align 8
  %13 = icmp ne ptr %12, null
  br i1 %13, label %14, label %99

14:                                               ; preds = %4
  %15 = load ptr, ptr %7, align 8
  %16 = getelementptr inbounds nuw %struct.rb_node, ptr %15, i32 0, i32 2
  %17 = load ptr, ptr %16, align 8
  %18 = load ptr, ptr %5, align 8
  %19 = icmp eq ptr %17, %18
  br i1 %19, label %20, label %59

20:                                               ; preds = %14
  br label %21

21:                                               ; preds = %20
  %22 = load ptr, ptr %6, align 8
  %23 = ptrtoint ptr %22 to i64
  store i64 %23, ptr %9, align 8
  br i1 false, label %24, label %38

24:                                               ; preds = %21
  %25 = load i64, ptr %9, align 8
  %26 = icmp eq i64 %25, 0
  br i1 %26, label %27, label %38

27:                                               ; preds = %24
  br label %28

28:                                               ; preds = %27
  br label %29

29:                                               ; preds = %28
  br label %30

30:                                               ; preds = %29
  br label %31

31:                                               ; preds = %30
  %32 = load i64, ptr %9, align 8
  %33 = inttoptr i64 %32 to ptr
  %34 = load ptr, ptr %7, align 8
  %35 = getelementptr inbounds nuw %struct.rb_node, ptr %34, i32 0, i32 2
  store volatile ptr %33, ptr %35, align 8
  br label %36

36:                                               ; preds = %31
  br label %37

37:                                               ; preds = %36
  br label %57

38:                                               ; preds = %24, %21
  br label %39

39:                                               ; preds = %38
  br label %40

40:                                               ; preds = %39
  br label %41

41:                                               ; preds = %40
  br label %42

42:                                               ; preds = %41
  br label %43

43:                                               ; preds = %42
  br label %44

44:                                               ; preds = %43
  call void asm sideeffect "", "~{memory},~{dirflag},~{fpsr},~{flags}"() #4, !srcloc !15
  br label %45

45:                                               ; preds = %44
  br label %46

46:                                               ; preds = %45
  br label %47

47:                                               ; preds = %46
  br label %48

48:                                               ; preds = %47
  %49 = load i64, ptr %9, align 8
  %50 = inttoptr i64 %49 to ptr
  %51 = load ptr, ptr %7, align 8
  %52 = getelementptr inbounds nuw %struct.rb_node, ptr %51, i32 0, i32 2
  store volatile ptr %50, ptr %52, align 8
  br label %53

53:                                               ; preds = %48
  br label %54

54:                                               ; preds = %53
  br label %55

55:                                               ; preds = %54
  br label %56

56:                                               ; preds = %55
  br label %57

57:                                               ; preds = %56, %37
  br label %58

58:                                               ; preds = %57
  br label %98

59:                                               ; preds = %14
  br label %60

60:                                               ; preds = %59
  %61 = load ptr, ptr %6, align 8
  %62 = ptrtoint ptr %61 to i64
  store i64 %62, ptr %10, align 8
  br i1 false, label %63, label %77

63:                                               ; preds = %60
  %64 = load i64, ptr %10, align 8
  %65 = icmp eq i64 %64, 0
  br i1 %65, label %66, label %77

66:                                               ; preds = %63
  br label %67

67:                                               ; preds = %66
  br label %68

68:                                               ; preds = %67
  br label %69

69:                                               ; preds = %68
  br label %70

70:                                               ; preds = %69
  %71 = load i64, ptr %10, align 8
  %72 = inttoptr i64 %71 to ptr
  %73 = load ptr, ptr %7, align 8
  %74 = getelementptr inbounds nuw %struct.rb_node, ptr %73, i32 0, i32 1
  store volatile ptr %72, ptr %74, align 8
  br label %75

75:                                               ; preds = %70
  br label %76

76:                                               ; preds = %75
  br label %96

77:                                               ; preds = %63, %60
  br label %78

78:                                               ; preds = %77
  br label %79

79:                                               ; preds = %78
  br label %80

80:                                               ; preds = %79
  br label %81

81:                                               ; preds = %80
  br label %82

82:                                               ; preds = %81
  br label %83

83:                                               ; preds = %82
  call void asm sideeffect "", "~{memory},~{dirflag},~{fpsr},~{flags}"() #4, !srcloc !16
  br label %84

84:                                               ; preds = %83
  br label %85

85:                                               ; preds = %84
  br label %86

86:                                               ; preds = %85
  br label %87

87:                                               ; preds = %86
  %88 = load i64, ptr %10, align 8
  %89 = inttoptr i64 %88 to ptr
  %90 = load ptr, ptr %7, align 8
  %91 = getelementptr inbounds nuw %struct.rb_node, ptr %90, i32 0, i32 1
  store volatile ptr %89, ptr %91, align 8
  br label %92

92:                                               ; preds = %87
  br label %93

93:                                               ; preds = %92
  br label %94

94:                                               ; preds = %93
  br label %95

95:                                               ; preds = %94
  br label %96

96:                                               ; preds = %95, %76
  br label %97

97:                                               ; preds = %96
  br label %98

98:                                               ; preds = %97, %58
  br label %138

99:                                               ; preds = %4
  br label %100

100:                                              ; preds = %99
  %101 = load ptr, ptr %6, align 8
  %102 = ptrtoint ptr %101 to i64
  store i64 %102, ptr %11, align 8
  br i1 false, label %103, label %117

103:                                              ; preds = %100
  %104 = load i64, ptr %11, align 8
  %105 = icmp eq i64 %104, 0
  br i1 %105, label %106, label %117

106:                                              ; preds = %103
  br label %107

107:                                              ; preds = %106
  br label %108

108:                                              ; preds = %107
  br label %109

109:                                              ; preds = %108
  br label %110

110:                                              ; preds = %109
  %111 = load i64, ptr %11, align 8
  %112 = inttoptr i64 %111 to ptr
  %113 = load ptr, ptr %8, align 8
  %114 = getelementptr inbounds nuw %struct.rb_root, ptr %113, i32 0, i32 0
  store volatile ptr %112, ptr %114, align 8
  br label %115

115:                                              ; preds = %110
  br label %116

116:                                              ; preds = %115
  br label %136

117:                                              ; preds = %103, %100
  br label %118

118:                                              ; preds = %117
  br label %119

119:                                              ; preds = %118
  br label %120

120:                                              ; preds = %119
  br label %121

121:                                              ; preds = %120
  br label %122

122:                                              ; preds = %121
  br label %123

123:                                              ; preds = %122
  call void asm sideeffect "", "~{memory},~{dirflag},~{fpsr},~{flags}"() #4, !srcloc !17
  br label %124

124:                                              ; preds = %123
  br label %125

125:                                              ; preds = %124
  br label %126

126:                                              ; preds = %125
  br label %127

127:                                              ; preds = %126
  %128 = load i64, ptr %11, align 8
  %129 = inttoptr i64 %128 to ptr
  %130 = load ptr, ptr %8, align 8
  %131 = getelementptr inbounds nuw %struct.rb_root, ptr %130, i32 0, i32 0
  store volatile ptr %129, ptr %131, align 8
  br label %132

132:                                              ; preds = %127
  br label %133

133:                                              ; preds = %132
  br label %134

134:                                              ; preds = %133
  br label %135

135:                                              ; preds = %134
  br label %136

136:                                              ; preds = %135, %116
  br label %137

137:                                              ; preds = %136
  br label %138

138:                                              ; preds = %137, %98
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @rb_next_postorder(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = icmp ne ptr %5, null
  br i1 %6, label %8, label %7

7:                                                ; preds = %1
  store ptr null, ptr %2, align 8
  br label %34

8:                                                ; preds = %1
  %9 = load ptr, ptr %3, align 8
  %10 = getelementptr inbounds nuw %struct.rb_node, ptr %9, i32 0, i32 0
  %11 = load i64, ptr %10, align 8
  %12 = and i64 %11, -4
  %13 = inttoptr i64 %12 to ptr
  store ptr %13, ptr %4, align 8
  %14 = load ptr, ptr %4, align 8
  %15 = icmp ne ptr %14, null
  br i1 %15, label %16, label %32

16:                                               ; preds = %8
  %17 = load ptr, ptr %3, align 8
  %18 = load ptr, ptr %4, align 8
  %19 = getelementptr inbounds nuw %struct.rb_node, ptr %18, i32 0, i32 2
  %20 = load ptr, ptr %19, align 8
  %21 = icmp eq ptr %17, %20
  br i1 %21, label %22, label %32

22:                                               ; preds = %16
  %23 = load ptr, ptr %4, align 8
  %24 = getelementptr inbounds nuw %struct.rb_node, ptr %23, i32 0, i32 1
  %25 = load ptr, ptr %24, align 8
  %26 = icmp ne ptr %25, null
  br i1 %26, label %27, label %32

27:                                               ; preds = %22
  %28 = load ptr, ptr %4, align 8
  %29 = getelementptr inbounds nuw %struct.rb_node, ptr %28, i32 0, i32 1
  %30 = load ptr, ptr %29, align 8
  %31 = call ptr @rb_left_deepest_node(ptr noundef %30) #2
  store ptr %31, ptr %2, align 8
  br label %34

32:                                               ; preds = %22, %16, %8
  %33 = load ptr, ptr %4, align 8
  store ptr %33, ptr %2, align 8
  br label %34

34:                                               ; preds = %32, %27, %7
  %35 = load ptr, ptr %2, align 8
  ret ptr %35
}

; Function Attrs: noinline nounwind optnone
define internal ptr @rb_left_deepest_node(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  br label %3

3:                                                ; preds = %24, %1
  %4 = load ptr, ptr %2, align 8
  %5 = getelementptr inbounds nuw %struct.rb_node, ptr %4, i32 0, i32 2
  %6 = load ptr, ptr %5, align 8
  %7 = icmp ne ptr %6, null
  br i1 %7, label %8, label %12

8:                                                ; preds = %3
  %9 = load ptr, ptr %2, align 8
  %10 = getelementptr inbounds nuw %struct.rb_node, ptr %9, i32 0, i32 2
  %11 = load ptr, ptr %10, align 8
  store ptr %11, ptr %2, align 8
  br label %24

12:                                               ; preds = %3
  %13 = load ptr, ptr %2, align 8
  %14 = getelementptr inbounds nuw %struct.rb_node, ptr %13, i32 0, i32 1
  %15 = load ptr, ptr %14, align 8
  %16 = icmp ne ptr %15, null
  br i1 %16, label %17, label %21

17:                                               ; preds = %12
  %18 = load ptr, ptr %2, align 8
  %19 = getelementptr inbounds nuw %struct.rb_node, ptr %18, i32 0, i32 1
  %20 = load ptr, ptr %19, align 8
  store ptr %20, ptr %2, align 8
  br label %23

21:                                               ; preds = %12
  %22 = load ptr, ptr %2, align 8
  ret ptr %22

23:                                               ; preds = %17
  br label %24

24:                                               ; preds = %23, %8
  br label %3
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @rb_first_postorder(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = getelementptr inbounds nuw %struct.rb_root, ptr %4, i32 0, i32 0
  %6 = load ptr, ptr %5, align 8
  %7 = icmp ne ptr %6, null
  br i1 %7, label %9, label %8

8:                                                ; preds = %1
  store ptr null, ptr %2, align 8
  br label %14

9:                                                ; preds = %1
  %10 = load ptr, ptr %3, align 8
  %11 = getelementptr inbounds nuw %struct.rb_root, ptr %10, i32 0, i32 0
  %12 = load ptr, ptr %11, align 8
  %13 = call ptr @rb_left_deepest_node(ptr noundef %12) #2
  store ptr %13, ptr %2, align 8
  br label %14

14:                                               ; preds = %9, %8
  %15 = load ptr, ptr %2, align 8
  ret ptr %15
}

; Function Attrs: noinline nounwind optnone
define internal void @rb_set_parent_color(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  %7 = load ptr, ptr %5, align 8
  %8 = ptrtoint ptr %7 to i64
  %9 = load i32, ptr %6, align 4
  %10 = sext i32 %9 to i64
  %11 = add i64 %8, %10
  %12 = load ptr, ptr %4, align 8
  %13 = getelementptr inbounds nuw %struct.rb_node, ptr %12, i32 0, i32 0
  store i64 %11, ptr %13, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @__rb_rotate_set_parents(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  store i32 %3, ptr %8, align 4
  %10 = load ptr, ptr %5, align 8
  %11 = getelementptr inbounds nuw %struct.rb_node, ptr %10, i32 0, i32 0
  %12 = load i64, ptr %11, align 8
  %13 = and i64 %12, -4
  %14 = inttoptr i64 %13 to ptr
  store ptr %14, ptr %9, align 8
  %15 = load ptr, ptr %5, align 8
  %16 = getelementptr inbounds nuw %struct.rb_node, ptr %15, i32 0, i32 0
  %17 = load i64, ptr %16, align 8
  %18 = load ptr, ptr %6, align 8
  %19 = getelementptr inbounds nuw %struct.rb_node, ptr %18, i32 0, i32 0
  store i64 %17, ptr %19, align 8
  %20 = load ptr, ptr %5, align 8
  %21 = load ptr, ptr %6, align 8
  %22 = load i32, ptr %8, align 4
  call void @rb_set_parent_color(ptr noundef %20, ptr noundef %21, i32 noundef %22) #2
  %23 = load ptr, ptr %5, align 8
  %24 = load ptr, ptr %6, align 8
  %25 = load ptr, ptr %9, align 8
  %26 = load ptr, ptr %7, align 8
  call void @__rb_change_child(ptr noundef %23, ptr noundef %24, ptr noundef %25, ptr noundef %26) #2
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @rb_set_black(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %struct.rb_node, ptr %3, i32 0, i32 0
  %5 = load i64, ptr %4, align 8
  %6 = add i64 %5, 1
  store i64 %6, ptr %4, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal ptr @rb_red_parent(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %struct.rb_node, ptr %3, i32 0, i32 0
  %5 = load i64, ptr %4, align 8
  %6 = inttoptr i64 %5 to ptr
  ret ptr %6
}

; Function Attrs: noinline nounwind optnone
define internal void @dummy_propagate(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @dummy_copy(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret void
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nobuiltin "no-builtins" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { nounwind }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 8, !"PIC Level", i32 2}
!1 = !{i32 7, !"PIE Level", i32 2}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{!"clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)"}
!4 = distinct !{null}
!5 = distinct !{null}
!6 = distinct !{null}
!7 = distinct !{!7, !8}
!8 = !{!"llvm.loop.mustprogress"}
!9 = distinct !{!9, !8}
!10 = distinct !{!10, !8}
!11 = distinct !{!11, !8}
!12 = distinct !{!12, !8}
!13 = distinct !{!13, !8}
!14 = distinct !{!14, !8}
!15 = !{i64 2149595596}
!16 = !{i64 2149600806}
!17 = !{i64 2149605893}
