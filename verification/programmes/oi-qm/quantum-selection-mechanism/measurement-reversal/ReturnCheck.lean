import Std
/- c lists coordinates in a row basis. t sets the pivot values of
   a signed test combination. Finite rational formulation. -/
namespace ReturnCheck
abbrev V := Nat → Rat
def pairing : Nat → V → V → Rat
  | 0, _, _ => 0
  | n+1, c, t => pairing n c t + c n * t n
def pick (i : Nat) : V := fun j => if j = i then 1 else 0

theorem coordinate (d i : Nat) (c : V) :
    pairing d c (pick i) = if i < d then c i else 0 := by
  induction d with
  | zero => simp [pairing]
  | succ n ih =>
    rw [pairing,ih]
    by_cases e : n = i
    · subst i
      simp [pick] <;> grind
    · have a : i < n+1 ↔ i < n := by omega
      simp only [pick,if_neg e,a]
      grind only

theorem cancel_pos (a b r : Rat) (h : 0 < a) (e : b*a = a*r) : b = r := by
  apply Classical.byContradiction
  intro ne
  rcases (show b < r ∨ r < b by grind) with l | l
  · have := Rat.mul_lt_mul_of_pos_left l h
    grind only
  · have := Rat.mul_lt_mul_of_pos_left l h
    grind only

theorem criterion (d : Nat) (c r : V) (b : Rat) :
    (∀ t : V, b * pairing d c t = pairing d (fun i => c i * r i) t) ↔
    (∀ i, i < d → c i ≠ 0 → b = r i) := by
  constructor
  · intro h i hi hc
    have eq := h (pick i)
    simp only [coordinate,if_pos hi] at eq
    by_cases pos : 0 < c i
    · exact cancel_pos _ _ _ pos eq
    · exact cancel_pos (-c i) _ _ (by grind) (by grind only)
  · intro edges t
    induction d with
    | zero => simp [pairing]
    | succ k ih =>
      have eq := ih (by intro i hi; exact edges i (by omega))
      simp only [pairing]
      by_cases z : c k = 0
      · rw [z]
        grind only
      · have last := edges k (by omega) z
        grind only

/- Transfer of the agreement event. -/
theorem residual (g e both x z d : Rat) (nn : 0 ≤ both)
    (sum : 2*x = 1+g-2*e+4*both) (same : x ≤ z+d) :
    g - 2*e - 2*d ≤ 2*z-1 := by grind

theorem independent (g e both x z d : Rat) (nn : 0 ≤ both)
    (sum : 2*x = 1+g-2*e+4*both) (same : x ≤ z+d) (fresh : 2*z = 1) :
    g ≤ 2*(e+d) := by
  have := residual g e both x z d nn sum same
  grind

/- The combinatorial averaging estimate is supplied by the paper proof. -/
theorem balls (mass dist bias capacity volume count hit : Rat)
    (target : mass ≤ hit + dist)
    (upper : count * (hit - bias) ≤ capacity * volume)
    (positive : 0 ≤ count) :
    count * (mass-dist-bias) ≤ capacity * volume := by
  have t := Rat.mul_le_mul_of_nonneg_left target positive
  grind only

#print axioms coordinate
#print axioms criterion
#print axioms residual
#print axioms independent
#print axioms balls
end ReturnCheck
