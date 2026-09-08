; TEST-ARGS: -bidirectional

declare i32 @llvm.nvvm.lop3.i32(i32, i32, i32, i8 immarg) memory(none) speculatable

define i32 @src(i32 %a) {
  ret i32 poison
}

define i32 @tgt(i32 %a) {
  %r = call i32 @llvm.nvvm.lop3.i32(i32 %a, i32 poison, i32 0, i8 255)
  ret i32 %r
}
