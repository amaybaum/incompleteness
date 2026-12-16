import Std

/-!
Weighted calibration cells. Rows are true signs, columns are declared signs.
Entries are masses, not conditional probabilities. In each cell, x is the sum
of a fixed transverse quadrature, while yp and yn sum the test quadrature
oriented by the respective true signs. Tail allowances allow clipping at s.
No probability space, optical law or physical transport assumption is inferred.
-/

namespace Recoil

structure Cell where
  pp : Rat
  pn : Rat
  np : Rat
  nn : Rat
  x : Rat
  yp : Rat
  yn : Rat
  tp : Rat
  tn : Rat

def Cell.mass (c : Cell) := c.pp + c.pn + c.np + c.nn
def Cell.errors (c : Cell) := c.pn + c.np
def Cell.score (c : Cell) := c.x + c.yp + c.yn
def Cell.tail (c : Cell) := c.tp + c.tn

/-- The two signed linear tests, and upper bounds for clipped contributions. -/
structure Envelope (c : Cell) (h s : Rat) : Prop where
  plus : c.x + c.yp - c.yn ≤ h * c.mass
  minus : c.x - c.yp + c.yn ≤ h * c.mass
  clipP : c.yp ≤ s * (c.pp + c.pn) + c.tp
  clipN : c.yn ≤ s * (c.np + c.nn) + c.tn
  posP : 0 ≤ c.tp
  posN : 0 ≤ c.tn

/-- A sign-blind randomized declaration has equal products. Even one
direction suffices to bound this particular decoder. No division by cell mass. -/
theorem blind (c : Cell) (b : 0 ≤ c.pn) (d : 0 ≤ c.np)
    (det : c.pp * c.nn ≤ c.pn * c.np) :
    c.pp ≤ c.np ∨ c.nn ≤ c.pn := by
  by_cases a : c.pp ≤ c.np
  · exact Or.inl a
  by_cases f : c.nn ≤ c.pn
  · exact Or.inr f
  have g : c.np < c.pp := Rat.not_le.mp a
  have i : c.pn < c.nn := Rat.not_le.mp f
  have j := Rat.mul_lt_mul_of_pos_left i (show 0 < c.pp by grind)
  have k := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt g) b
  rw [Rat.mul_comm c.pn] at det
  grind

/-- An auxiliary channel can give the decoder an edge d over the better
constant action. The condition below is exact, even for asymmetric errors. -/
theorem gain (c : Cell) (d : Rat) :
    (c.pp ≤ c.np + d ∨ c.nn ≤ c.pn + d) ↔
    (c.pp + c.pn ≤ c.errors + d ∨ c.np + c.nn ≤ c.errors + d) := by
  unfold Cell.errors
  grind

theorem one (c : Cell) (h s d : Rat) (hs : 0 ≤ s)
    (e : Envelope c h s) (edge : c.pp ≤ c.np + d ∨ c.nn ≤ c.pn + d) :
    c.score ≤ h * c.mass + 2 * s * (c.errors + d) + 2 * c.tail := by
  obtain ⟨a,b,p,n,t,u⟩ := e
  unfold Cell.score Cell.tail
  rcases (gain c d).mp edge with hp | hn
  · have j := Rat.mul_le_mul_of_nonneg_left hp hs
    grind
  · have j := Rat.mul_le_mul_of_nonneg_left hn hs
    grind

def total (f : Cell → Rat) (xs : List Cell) := (xs.map f).sum

theorem weighted (xs : List Cell) (h s : Rat) (d : Cell → Rat)
    (hs : 0 ≤ s) (ok : ∀ c ∈ xs, Envelope c h s)
    (edge : ∀ c ∈ xs, c.pp ≤ c.np + d c ∨ c.nn ≤ c.pn + d c) :
    total Cell.score xs ≤ h * total Cell.mass xs +
      2 * s * (total Cell.errors xs + total d xs) + 2 * total Cell.tail xs := by
  induction xs with
  | nil => simp [total]; grind
  | cons a xs ih =>
    have here := one a h s (d a) hs (ok a (by simp)) (edge a (by simp))
    have rest := ih (fun c hc => ok c (by simp [hc])) (fun c hc => edge c (by simp [hc]))
    simp only [total, List.map_cons, List.sum_cons] at rest ⊢
    grind

/-- With no tails and unit clipping, this one projection suffices for a
strict floor. The numerical inputs are bounds on weighted scores only. -/
theorem strict_floor (xs : List Cell)
    (ok : ∀ c ∈ xs, Envelope c (6432/10000) 1)
    (noTail : total Cell.tail xs = 0)
    (screen : ∀ c ∈ xs, 0 ≤ c.pn ∧ 0 ≤ c.np ∧ c.pp * c.nn ≤ c.pn * c.np)
    (score : 6492 * total Cell.mass xs < 10000 * total Cell.score xs) :
    3 * total Cell.mass xs < 1000 * total Cell.errors xs := by
  have edge : ∀ c ∈ xs, c.pp ≤ c.np + 0 ∨ c.nn ≤ c.pn + 0 := by
    intro c hc
    obtain ⟨b,d,g⟩ := screen c hc
    have h := blind c b d g
    grind
  have zero : total (fun _ => 0) xs = 0 := by
    clear ok noTail screen score edge
    induction xs with
    | nil => rfl
    | cons c l ih =>
      simp only [total, List.map_cons, List.sum_cons] at ih ⊢
      grind
  have j := weighted xs (6432/10000) 1 (fun _ => 0) (by decide) ok edge
  rw [zero, noTail] at j
  grind

#print axioms blind
#print axioms gain
#print axioms one
#print axioms weighted
#print axioms strict_floor
end Recoil
