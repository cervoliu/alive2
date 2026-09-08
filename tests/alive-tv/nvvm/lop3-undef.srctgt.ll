; TEST-ARGS: -bidirectional -fail-src-ub

declare i32 @llvm.nvvm.lop3.i32(i32, i32, i32, i8 immarg) memory(none) speculatable

define i32 @src() {
  %r = call i32 @llvm.nvvm.lop3.i32(i32 undef, i32 undef, i32 undef, i8 255)
  ret i32 %r
}

define i32 @tgt() {
  ret i32 -1
}
