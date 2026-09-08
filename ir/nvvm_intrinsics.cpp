// Copyright (c) 2026 The Alive2 Authors.
// Distributed under the MIT license that can be found in the LICENSE file.

#include "ir/nvvm_intrinsics.h"

using namespace smt;
using namespace std;

namespace IR {

vector<Value *> NVVMIntrinTerOp::operands() const {
  return {a, b, c};
}

bool NVVMIntrinTerOp::propagatesPoison() const { return true; }
bool NVVMIntrinTerOp::hasSideEffects() const { return false; }

void NVVMIntrinTerOp::rauw(const Value &what, Value &with) {
  RAUW(a);
  RAUW(b);
  RAUW(c);
}

void NVVMIntrinTerOp::print(ostream &os) const {
  os << getName() << " = nvvm.lop3.i32 " << *a << ", " << *b << ", " << *c
     << ", " << imm;
}

StateValue NVVMIntrinTerOp::toSMT(State &s) const {
  auto &av = s[*a];
  auto &bv = s[*b];
  auto &cv = s[*c];
  auto result = expr::mkUInt(0, 32);
  // PTX LUT index: (a_bit << 2) | (b_bit << 1) | c_bit.
  // Read each operand once, including operands ignored by the LUT, so that
  // undef uses stay consistent and poison propagates even for constant LUTs.
  for (unsigned i = 0; i < 8; ++i) {
    if (imm & (1u << i))
      result = result | ((i & 4 ? av.value : ~av.value) &
                         (i & 2 ? bv.value : ~bv.value) &
                         (i & 1 ? cv.value : ~cv.value));
  }
  return {std::move(result), av.non_poison && bv.non_poison && cv.non_poison};
}

expr NVVMIntrinTerOp::getTypeConstraints(const Function &f) const {
  return Value::getTypeConstraints() && getType().enforceIntType(32) &&
         a->getType().enforceIntType(32) && b->getType().enforceIntType(32) &&
         c->getType().enforceIntType(32);
}

unique_ptr<Instr> NVVMIntrinTerOp::dup(Function &f, const string &suffix) const {
  return make_unique<NVVMIntrinTerOp>(getType(), getName() + suffix,
                                     *a, *b, *c, op, imm);
}

} // namespace IR
