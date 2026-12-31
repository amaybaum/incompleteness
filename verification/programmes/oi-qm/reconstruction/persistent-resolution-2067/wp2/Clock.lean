import Std

/- Finite histogram units, not normalized probabilities. Pair the left
and right shells from the first unequal digit. Each full shell on one
side has half the mass of the remaining parent. The last index represents
all deeper comparisons (a capped clock). -/
namespace ClockLoss

def dist : List Nat → List Nat → Nat
  | [], ys => ys.sum
  | xs, [] => xs.sum
  | x::xs, y::ys => (x-y)+(y-x)+dist xs ys

theorem dist_zero (xs ys : List Nat) (hlen : xs.length = ys.length) : dist xs ys = 0 ↔ xs = ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => simp [dist]
    | cons y ys => simp at hlen
  | cons x xs ih =>
    cases ys with
    | nil => simp at hlen
    | cons y ys =>
      simp only [List.length_cons, Nat.succ.injEq] at hlen
      simp only [dist, List.cons.injEq, ← ih _ hlen]
      omega

abbrev Row := List Nat

def oneSide (base : Row) (cap : Row) : List Row → Nat
  | [] => dist base cap
  | r::rs => 2^rs.length * dist base r + oneSide base cap rs

def shells (cap : Row) : List Row → List Row
  | [] => [cap]
  | r::rs => List.replicate (2^rs.length) r ++ shells cap rs

def score (base : Row) (obs : List Row) :=
  (obs.map (dist base)).sum

theorem repeatScore (a b : Row) (n : Nat) :
    score a (List.replicate n b) = n * dist a b := by
  induction n with
  | zero => simp [score]
  | succ n ih =>
    simp only [score, List.replicate_succ, List.map_cons, List.sum_cons] at *
    rw [ih, Nat.succ_mul, Nat.add_comm]

theorem shellIdentity (a cap : Row) (rs : List Row) :
    2 * score a (shells cap rs) = 2 * oneSide a cap rs := by
  suffices score a (shells cap rs) = oneSide a cap rs by rw [this]
  induction rs with
  | nil => simp [score, shells, oneSide]
  | cons r rs ih =>
    have app (xs ys : List Row) : score a (xs ++ ys) = score a xs + score a ys := by
      simp [score]
    rw [shells, app, repeatScore, ih, oneSide]

/-- Specialize to fixed alphabets, since missing trailing zero counts
should not create distinguishable clock values. -/
theorem zeroJump (a cap : Row) (rs : List Row)
    (hc : cap.length = a.length) (hr : ∀ r ∈ rs, r.length = a.length) :
    2 * oneSide a cap rs = 0 ↔ a = cap ∧ ∀ r ∈ rs, a = r := by
  induction rs with
  | nil => simp [oneSide, Nat.mul_eq_zero, dist_zero a cap hc.symm]
  | cons r rs ih =>
    specialize ih (fun t ht => hr t (by simp [ht]))
    have z := dist_zero a r (hr r (by simp)).symm
    rw [oneSide, Nat.mul_add]
    have p : 2 * (2^rs.length * dist a r) = 0 ↔ a = r := by simp [Nat.mul_eq_zero, z]
    simp only [List.forall_mem_cons, Nat.add_eq_zero_iff, p, ih]
    grind

/-- Projected boundary lower bound. Errors are measured on the same
scale as one row distance times the number of affected threshold bins.
Contraction and the two endpoint inequalities are supplied. -/
theorem lower (width alpha input t1 t2 e : Nat)
    (sameInput : input = 0)
    (contract : t1 ≤ input)
    (triangle : 2 * (width*alpha) ≤ t2 + e)
    (triangle' : t2 ≤ e + t1) :
    width*alpha ≤ e := by omega

/-- Conditional row scores for a report refreshed from row zero.
The flag occurs on exactly width bins. -/
theorem refresh (a b : Row) (width rest : Nat) :
    score a (List.replicate width b ++ List.replicate rest a) =
      width * dist a b := by
  have h : dist a a = 0 := (dist_zero _ _ rfl).mpr rfl
  have app (xs ys : List Row) : score a (xs ++ ys) = score a xs + score a ys := by
    simp [score]
  rw [app, repeatScore, repeatScore, h]
  simp

/-- If unaligned input distances can be made arbitrarily small,
the projected lower bound still applies to full observations. -/
theorem limitLower (b e : Rat)
    (h : ∀ t : Rat, 0 < t → 2*b ≤ t + 2*e) : b ≤ e := by
  apply Classical.byContradiction
  intro hn
  have ht := h (b-e) (by grind)
  grind

#print axioms shellIdentity
#print axioms zeroJump
#print axioms lower
#print axioms refresh
#print axioms limitLower
end ClockLoss
