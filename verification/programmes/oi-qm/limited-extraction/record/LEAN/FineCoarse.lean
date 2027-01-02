import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination

/-! A half cell holds `z ∈ Z_4`, `z = c + 2w`; coarse part: `z mod 2`; fine part: `w mod 2`.
Integer polynomials mod 4 are the same as polynomials with coefficients in `ZMod 4`. -/
namespace FineCoarse
open MvPolynomial
variable {σ : Type*} [Fintype σ]

/-- First-order expansion is exact when `e * e = 0` (in `Z_4`: `e = 2`). -/
theorem first_order {R : Type*} [CommRing R] (e : R) (he : e * e = 0)
    (p : MvPolynomial σ R) (c w : σ → R) :
    eval (fun i => c i + e * w i) p = eval c p + e * ∑ j, eval c (pderiv j p) * w j := by
  classical
  induction p using MvPolynomial.induction_on with
  | C a => simp
  | add p q hp hq =>
    simp only [map_add, hp, hq, add_mul, Finset.sum_add_distrib]; ring
  | mul_X p i hp =>
    have hs : ∑ j, eval c (pderiv j (p * X i)) * w j
        = (∑ j, eval c (pderiv j p) * w j) * c i + eval c p * w i := by
      simp only [pderiv_mul, map_add, map_mul, eval_X, add_mul, Finset.sum_add_distrib,
        Finset.sum_mul]
      congr 1
      · exact Finset.sum_congr rfl fun j _ => by ring
      · rw [Finset.sum_eq_single i]
        · simp
        · intro j _ hj; simp [pderiv_X, Ne.symm hj]
        · simp
    rw [hs, map_mul, map_mul, hp, eval_X, eval_X]
    linear_combination (∑ j, eval c (pderiv j p) * w j) * w i * he

/-- Coarse part of a digit in `Z_4`. -/
def coarse : ZMod 4 →+* ZMod 2 := ZMod.castHom (by decide) (ZMod 2)

theorem coarse_eq_iff : ∀ a b : ZMod 4, coarse a = coarse b ↔ ∃ w, b = a + 2 * w := by decide

/-- One step of a polynomial law: `T i` gives the new value of the variable `i`. -/
noncomputable def step (T : σ → MvPolynomial σ (ZMod 4)) (z : σ → ZMod 4) : σ → ZMod 4 := fun i => eval z (T i)

/-- Any number of steps, possibly with different laws; the first in the list acts first. -/
noncomputable def run : List (σ → MvPolynomial σ (ZMod 4)) → (σ → ZMod 4) → σ → ZMod 4
  | [], z => z
  | T :: L, z => run L (step T z)

/-- The table of derivatives of one step, taken at `c`. -/
noncomputable def D (T : σ → MvPolynomial σ (ZMod 4)) (c w : σ → ZMod 4) : σ → ZMod 4 :=
  fun i => ∑ j, eval c (pderiv j (T i)) * w j

theorem step_fine (T : σ → MvPolynomial σ (ZMod 4)) (c w : σ → ZMod 4) :
    step T (fun i => c i + 2 * w i) = fun i => step T c i + 2 * D T c w i :=
  funext fun i => first_order 2 (by decide) (T i) c w

/-- How the fine part moves in a whole run started at `c`. -/
noncomputable def runD : List (σ → MvPolynomial σ (ZMod 4)) → (σ → ZMod 4) → (σ → ZMod 4) → σ → ZMod 4
  | [], _, w => w
  | T :: L, c, w => runD L (step T c) (D T c w)

theorem D_add (T : σ → MvPolynomial σ (ZMod 4)) (c w w' : σ → ZMod 4) :
    D T c (w + w') = D T c w + D T c w' := by
  funext i; simp [D, mul_add, Finset.sum_add_distrib]

theorem runD_add (L : List (σ → MvPolynomial σ (ZMod 4))) (c w w' : σ → ZMod 4) :
    runD L c (w + w') = runD L c w + runD L c w' := by
  induction L generalizing c w w' with
  | nil => rfl
  | cons T L ih => simp only [runD, D_add, ih]

/-- **Fine part moves additively.** For a run of any length: changing the fine part of the start by
`w` changes the end by `2 * runD L c w`, and `runD L c` is additive (`runD_add`) and depends only on
the law and on `c`. -/
theorem run_fine (L : List (σ → MvPolynomial σ (ZMod 4))) (c w : σ → ZMod 4) :
    run L (fun i => c i + 2 * w i) = fun i => run L c i + 2 * runD L c w i := by
  induction L generalizing c w with
  | nil => rfl
  | cons T L ih => simp only [run, runD, step_fine, ih]

/-- **Fine never influences coarse (O1, Lemma 1).** Two starts with the same coarse parts have the
same coarse parts after a run of any length. -/
theorem coarse_autonomous (L : List (σ → MvPolynomial σ (ZMod 4))) (z z' : σ → ZMod 4)
    (h : ∀ i, coarse (z i) = coarse (z' i)) (i : σ) :
    coarse (run L z i) = coarse (run L z' i) := by
  choose w hw using fun i => (coarse_eq_iff _ _).1 (h i)
  rw [show z' = fun i => z i + 2 * w i from funext hw, run_fine]
  exact (coarse_eq_iff _ _).2 ⟨_, rfl⟩

/-- Example and control: `x ↦ x^2` in `Z_4` depends only on the coarse part, and is not constant;
a non-polynomial map ("write the fine bit into the coarse place") violates the conclusion. -/
example : step (fun _ : Fin 1 => (X 0 ^ 2 : MvPolynomial (Fin 1) (ZMod 4))) (fun _ => 3) 0 = 1 ∧
    step (fun _ : Fin 1 => (X 0 ^ 2 : MvPolynomial (Fin 1) (ZMod 4))) (fun _ => 2) 0 = 0 := by
  constructor <;> simp [step] <;> decide

example : ¬ ∀ g : ZMod 4 → ZMod 4, ∀ z z', coarse z = coarse z' → coarse (g z) = coarse (g z') := by
  intro h
  exact absurd (h (fun z => if z = 2 then 1 else 0) 0 2 (by decide)) (by decide)

/-! ### O1 no-go 4a: three contacts -/
section Copy
variable {R : Type*} [CommRing R]

/-- carrier `(x,px)`, target `(y,py)`, helper `(z,pz)` -/
structure Cells (R : Type*) where
  (x px y py z pz : R)
  deriving DecidableEq

/-- `z += x`, kick `px -= pz`. -/
def add (s : Cells R) : Cells R := { s with z := s.z + s.x, px := s.px - s.pz }
/-- `y += x*z`, kicks `px -= z*py`, `pz -= x*py`. -/
def mul (s : Cells R) : Cells R :=
  { s with y := s.y + s.x * s.z, px := s.px - s.z * s.py, pz := s.pz - s.x * s.py }
/-- `z -= x`, kick `px += pz` (the first contact undone). -/
def sub (s : Cells R) : Cells R := { s with z := s.z - s.x, px := s.px + s.pz }

/-- The three contacts, in any commutative ring, helper known only in `z = 0`. -/
theorem three_contacts (s : Cells R) (hz : s.z = 0) :
    sub (mul (add s)) = { s with y := s.y + s.x ^ 2, px := s.px - 2 * s.x * s.py,
                                 pz := s.pz - s.x * s.py } := by
  obtain ⟨x, px, y, py, z, pz⟩ := s
  simp only at hz; subst hz
  simp only [add, mul, sub, Cells.mk.injEq, true_and]
  and_intros <;> first | trivial | ring

/-- **One-digit cells (`Z_2`)**: `x` is copied into `y`; carrier `(x,px)` entirely unchanged; the
helper's `z` is back at `0`. NOT back: the helper's unknown half `pz`, which changes by `x*py`. -/
theorem copy_one_digit (s : Cells (ZMod 2)) (hz : s.z = 0) :
    let e := sub (mul (add s))
    e.y = s.y + s.x ∧ e.x = s.x ∧ e.px = s.px ∧ e.z = 0 ∧ e.py = s.py ∧ e.pz = s.pz - s.x * s.py := by
  have h2 : (2 : ZMod 2) = 0 := by decide
  have hx : ∀ a : ZMod 2, a ^ 2 = a := by decide
  simp [three_contacts s hz, h2, hx, hz]

/-- The helper is NOT returned entirely. -/
theorem helper_kicked : ∃ s : Cells (ZMod 2), s.z = 0 ∧ (sub (mul (add s))).pz ≠ s.pz :=
  ⟨⟨1, 0, 0, 1, 0, 0⟩, by decide⟩

/-- **Two-digit cells (`Z_4`)**: the same contacts write into `y` only the coarse bit of `x`
(`0` or `1`, the same for `x` and `x + 2`), keep the coarse part of `px`, and change `px` by
`2*x*py`: the fine part of `px` is flipped exactly when `x` and `py` are both odd. -/
theorem copy_two_digits (s : Cells (ZMod 4)) (hz : s.z = 0) :
    let e := sub (mul (add s))
    e.y = s.y + (if coarse s.x = 1 then 1 else 0) ∧ e.x = s.x ∧ e.z = 0 ∧
      e.px = s.px + (if coarse s.x = 1 ∧ coarse s.py = 1 then 2 else 0) := by
  have h1 : ∀ a : ZMod 4, a ^ 2 = if coarse a = 1 then 1 else 0 := by decide
  have h2 : ∀ a b : ZMod 4, -(2 * a * b) = if coarse a = 1 ∧ coarse b = 1 then 2 else 0 := by decide
  simp only [three_contacts s hz, h1, ← h2, hz, sub_eq_add_neg, and_self]

end Copy
end FineCoarse
#print axioms FineCoarse.run_fine
#print axioms FineCoarse.coarse_autonomous
#print axioms FineCoarse.copy_one_digit
#print axioms FineCoarse.copy_two_digits
