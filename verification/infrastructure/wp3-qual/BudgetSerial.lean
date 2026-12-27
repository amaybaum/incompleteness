import R1Pair

namespace WP3

theorem chain (a r s cap : Nat) (h : (a + r) + s ≤ cap) : a ≤ cap :=
  R1.debit a r cap (R1.debit (a + r) s cap h)

theorem narrow (a r c d : Nat) (h : a + r ≤ c) (k : c ≤ d) : a ≤ d :=
  Nat.le_trans (R1.debit a r c h) k

theorem select (flag : Bool) (a b c : Nat) (ha : a ≤ c) (hb : b ≤ c) :
    cond flag a b ≤ c :=
  Bool.rec (motive := fun f => cond f a b ≤ c) hb ha flag

end WP3
