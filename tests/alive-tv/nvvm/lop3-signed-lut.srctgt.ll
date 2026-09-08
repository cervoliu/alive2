; TEST-ARGS: -bidirectional -fail-src-ub

declare i32 @llvm.nvvm.lop3.i32(i32, i32, i32, i8 immarg) memory(none) speculatable

define i32 @src(i32 noundef %a, i32 %lut) {
  %r = call i32 @llvm.nvvm.lop3.i32(i32 %a, i32 %a, i32 %a, i8 -1)
  ret i32 %r
}
define i32 @tgt(i32 noundef %a, i32 %lut) {
  ret i32 -1
}
