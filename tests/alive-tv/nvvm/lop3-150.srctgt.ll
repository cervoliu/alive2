; TEST-ARGS: -bidirectional -fail-src-ub
declare i32 @llvm.nvvm.lop3.i32(i32, i32, i32, i8 immarg) memory(none) speculatable

define i32 @src(i32 noundef %a, i32 noundef %b, i32 noundef %c) {
  %r = call i32 @llvm.nvvm.lop3.i32(i32 %a, i32 %b, i32 %c, i8 150)
  ret i32 %r
}

define i32 @tgt(i32 noundef %a, i32 noundef %b, i32 noundef %c) {
  %x = xor i32 %a, %b
  %r = xor i32 %x, %c
  ret i32 %r
}
