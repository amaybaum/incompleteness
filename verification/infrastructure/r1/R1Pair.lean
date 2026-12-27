import R1Debit

namespace R1

theorem allocation (a b ra rb u v cap : Nat)
    (first : a + ra ≤ u) (second : b + rb ≤ v) (overall : u + v ≤ cap) :
    a + b ≤ cap :=
  Nat.le_trans (combine a b u v (debit a ra u first) (debit b rb v second)) overall

end R1
