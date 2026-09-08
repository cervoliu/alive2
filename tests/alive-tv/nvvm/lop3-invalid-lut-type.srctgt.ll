; SKIP-IDENTITY
; ERROR: Unsupported instruction:
declare i32 @llvm.nvvm.lop3.i32(i32, i32, i32, i32)

define i32 @src(i32 %a, i32 %lut) {
  %r = call i32 @llvm.nvvm.lop3.i32(i32 %a, i32 %a, i32 %a, i32 256)
  ret i32 %r
}
define i32 @tgt(i32 %a, i32 %lut) {
  ret i32 %a
}
