import BudgetParallel
import BudgetSerial

namespace WP3

theorem combineChain (a b r s u v cap : Nat) (ha : (a + r) + s ≤ u)
    (hb : b ≤ v) (fits : u + v ≤ cap) : a + b ≤ cap :=
  bounded a b u v cap (chain a r s u ha) hb fits

theorem combineChoice (flag : Bool) (a b d u v cap : Nat)
    (ha : a ≤ u) (hb : b ≤ u) (hd : d ≤ v) (fits : u + v ≤ cap) :
    cond flag a b + d ≤ cap :=
  bounded (cond flag a b) d u v cap (select flag a b u ha hb) hd fits

theorem chooseOrJoin (flag : Bool) (a b u v c cap : Nat)
    (ha : a ≤ u) (hb : b ≤ v) (fits : u + v ≤ cap) (hc : c ≤ cap) :
    cond flag (a + b) c ≤ cap :=
  select flag (a + b) c cap (bounded a b u v cap ha hb fits) hc

theorem keepReserve (a b x y u v r cap : Nat)
    (ha : a + x ≤ u) (hb : b + y ≤ v) (joint : (u + v) + r ≤ cap) :
    (a + b) + r ≤ cap :=
  bounded (a + b) r (u + v) r cap
    (R1.allocation a b x y u v (u + v) ha hb (Nat.le_refl _)) (Nat.le_refl _) joint

end WP3
