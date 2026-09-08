; SKIP-IDENTITY
; ERROR: Unsupported instruction:

declare i64 @llvm.nvvm.lop3.i32(i64, i64, i64, i8)

define i64 @src() {
  %r = call i64 @llvm.nvvm.lop3.i32(i64 0, i64 0, i64 0, i8 0)
  ret i64 %r
}

define i64 @tgt() {
  ret i64 0
}
