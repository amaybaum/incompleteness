import Std

namespace R1

theorem debit (paid left cap : Nat) (fits : paid + left ≤ cap) :
    paid ≤ cap :=
  Nat.le_trans (Nat.le_add_right paid left) fits

theorem combine (a b u v : Nat) (first : a ≤ u) (second : b ≤ v) :
    a + b ≤ u + v :=
  Nat.add_le_add first second

end R1
