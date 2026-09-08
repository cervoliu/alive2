#pragma once

#include "ir/instr.h"

namespace IR {
class NVVMIntrinTerOp final : public Instr {
public:
  enum Op {
    Lop3,
  };

private:
  Value *a, *b, *c;
  Op op;
  unsigned imm;

public:
  NVVMIntrinTerOp(Type &type, std::string &&name, Value &a, Value &b, Value &c,
                  Op op, unsigned imm)
      : Instr(type, std::move(name)), a(&a), b(&b), c(&c), op(op), imm(imm) {}
  std::vector<Value *> operands() const override;
  bool propagatesPoison() const override;
  bool hasSideEffects() const override;
  void rauw(const Value &what, Value &with) override;
  void print(std::ostream &os) const override;
  StateValue toSMT(State &s) const override;
  smt::expr getTypeConstraints(const Function &f) const override;
  std::unique_ptr<Instr> dup(Function &f,
                             const std::string &suffix) const override;
};

} // namespace IR
