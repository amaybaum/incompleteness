import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Algebra.Module.Prod
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
Carriers with two averages: a start is (1,x,z), K the possible pairs. Two carriers meet in a copying
contact: x stays on the first; the second then shows whether the two x-answers agreed.
`E s t` : weight of z on the first carrier in the branch "agreed", for separate starts s, t.
Bilinear, because chances are linear and starts are separate. The branch "differed" is the branch
"agreed" with the second carrier turned over (`turnOver`). -/

abbrev V := ℝ × ℝ × ℝ
def turnOver (s : V) : V := (s.1, -s.2.1, s.2.2)
def st (x z : ℝ) : V := (1, x, z)

structure Copy (K : Set (ℝ × ℝ)) where
  E : V →ₗ[ℝ] V →ₗ[ℝ] ℝ
  k : ℝ
  /-- x certain leaves no z: if x is certain on either carrier, the first has no z in the branch -/
  plainL : ∀ t ∈ K, ∀ i : ℝ, i = 1 ∨ i = -1 → E (st i 0) (st t.1 t.2) = 0
  plainR : ∀ t ∈ K, ∀ i : ℝ, i = 1 ∨ i = -1 → E (st t.1 t.2) (st i 0) = 0
  /-- z is found again (share k) on the first carrier, both branches together, if the second had z = 1 -/
  back : E (st 0 1) (st 0 1) + E (st 0 1) (turnOver (st 0 1)) = k
  /-- each branch leaves a possible carrier: |z| ≤ 1, weight = chance of "agreed" -/
  branch : ∀ s ∈ K, ∀ t ∈ K, E (st s.1 s.2) (st t.1 t.2) ≤ (1 + s.1 * t.1) / 2

/-- k z² ≤ 1 - x². For k = 1 no carrier lies outside the circle. -/
theorem circle {K : Set (ℝ × ℝ)} (C : Copy K) (top : ((0 : ℝ), (1 : ℝ)) ∈ K)
    (pp : ((1 : ℝ), (0 : ℝ)) ∈ K) (mm : ((-1 : ℝ), (0 : ℝ)) ∈ K)
    (turn : ∀ s ∈ K, (-s.1, s.2) ∈ K) {x z : ℝ} (h : (x, z) ∈ K) :
    C.k * z ^ 2 ≤ 1 - x ^ 2 := by
  have dec : ∀ x z : ℝ, st x z = ((1 + x - z) / 2) • st 1 0 + ((1 - x - z) / 2) • st (-1) 0 + z • st 0 1 := by
    intro x z
    simp only [st, Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul]
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only <;> ring
  have a1 := C.plainL _ top 1 (Or.inl rfl)
  have a2 := C.plainL _ top (-1) (Or.inr rfl)
  have b1 := C.plainR _ top 1 (Or.inl rfl)
  have b2 := C.plainR _ top (-1) (Or.inr rfl)
  have c1 := C.plainL _ pp 1 (Or.inl rfl)
  have c2 := C.plainL _ pp (-1) (Or.inr rfl)
  have d1 := C.plainL _ mm 1 (Or.inl rfl)
  have d2 := C.plainL _ mm (-1) (Or.inr rfl)
  simp only at a1 a2 b1 b2 c1 c2 d1 d2
  have form : ∀ x z x' z' : ℝ, C.E (st x z) (st x' z') = z * z' * C.E (st 0 1) (st 0 1) := by
    intro x z x' z'
    rw [dec x z, dec x' z']
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul,
      a1, a2, b1, b2, c1, c2, d1, d2]
    ring
  have half : C.E (st 0 1) (st 0 1) = C.k / 2 := by
    have := C.back
    have f : turnOver (st 0 1) = st 0 1 := by simp [turnOver, st]
    rw [f] at this; linarith
  have b := C.branch _ h _ (turn _ h)
  simp only at b
  rw [form, half] at b
  nlinarith

/-- With errors: if the branch "agreed" of (x,z) and (-x,z) keeps z-weight k z²/2 - e, then k z² ≤ 1-x²+2e. -/
theorem circle_error {x z k e : ℝ} (kept : ∃ w, k * z ^ 2 / 2 - e ≤ w ∧ w ≤ (1 + x * -x) / 2) :
    k * z ^ 2 ≤ 1 - x ^ 2 + 2 * e := by
  obtain ⟨w, h1, h2⟩ := kept
  nlinarith

/-- Any partner. p, q: chances of the partner's two answers; (x,z): first carrier after each answer,
weighted with its chance. All branches in the circle: score² ≤ 8. -/
theorem score {p q x1 z1 x2 z2 y1 w1 y2 w2 : ℝ}
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hq : 0 ≤ q) (hq' : q ≤ 1)
    (c1 : x1 ^ 2 + z1 ^ 2 ≤ p ^ 2) (c2 : x2 ^ 2 + z2 ^ 2 ≤ (1 - p) ^ 2)
    (d1 : y1 ^ 2 + w1 ^ 2 ≤ q ^ 2) (d2 : y2 ^ 2 + w2 ^ 2 ≤ (1 - q) ^ 2) :
    ((x1 - x2) + (z1 - z2) + (y1 - y2) - (w1 - w2)) ^ 2 ≤ 8 := by
  have cauchy : ∀ {a b c d P Q : ℝ}, 0 ≤ P → 0 ≤ Q → a ^ 2 + b ^ 2 ≤ P ^ 2 → c ^ 2 + d ^ 2 ≤ Q ^ 2 →
      -(a * c + b * d) ≤ P * Q := by
    intro a b c d P Q hP hQ h1 h2
    have m := mul_le_mul h1 h2 (by positivity) (by positivity)
    have : (a * c + b * d) ^ 2 ≤ (P * Q) ^ 2 := by nlinarith [sq_nonneg (a * d - b * c)]
    have := (abs_le.1 (abs_le_of_sq_le_sq this (mul_nonneg hP hQ))).1
    linarith
  have e1 := cauchy hp (by linarith : 0 ≤ 1 - p) c1 c2
  have e2 := cauchy hq (by linarith : 0 ≤ 1 - q) d1 d2
  have n1 : (x1 - x2) ^ 2 + (z1 - z2) ^ 2 ≤ 1 := by nlinarith
  have n2 : (y1 - y2) ^ 2 + (w1 - w2) ^ 2 ≤ 1 := by nlinarith
  nlinarith [sq_nonneg ((x1 - x2) - (z1 - z2)), sq_nonneg ((y1 - y2) + (w1 - w2)),
    sq_nonneg ((x1 - x2) + (z1 - z2) - (y1 - y2) + (w1 - w2))]

#print axioms circle
#print axioms circle_error
#print axioms score
