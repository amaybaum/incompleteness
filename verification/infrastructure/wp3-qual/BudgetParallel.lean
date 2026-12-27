import R1Pair

namespace WP3

theorem bounded (a b u v c : Nat) (ha : a ≤ u) (hb : b ≤ v) (fits : u + v ≤ c) :
    a + b ≤ c :=
  Nat.le_trans (R1.combine a b u v ha hb) fits

theorem extend (a b r u c : Nat) (ha : a + r ≤ u) (hb : b ≤ c) :
    a + b ≤ u + c :=
  R1.combine a b u c (R1.debit a r u ha) hb

theorem joinFour (a b c d m n cap : Nat) (left : a + b ≤ m) (right : c + d ≤ n)
    (fits : m + n ≤ cap) : (a + b) + (c + d) ≤ cap :=
  bounded (a + b) (c + d) m n cap left right fits

end WP3
