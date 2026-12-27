import QmQuota

namespace QmDemo

theorem extend (a b c : Nat) (h : a ≤ b) (k : b ≤ c) : a ≤ c :=
  Nat.le_trans (bound a b h) k

end QmDemo
