; SKIP-IDENTITY
; ERROR: Unsupported instruction:

declare i64 @llvm.nvvm.lop3.i32(i64)

define i64 @src() {
  %r = call i64 @llvm.nvvm.lop3.i32(i64 0)
  ret i64 %r
}

define i64 @tgt() {
  ret i64 0
}
