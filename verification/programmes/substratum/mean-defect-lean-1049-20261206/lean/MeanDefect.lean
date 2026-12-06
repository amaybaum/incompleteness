import Mathlib

/-!
# Mean defect of integer update rules under independent two-point offsets

Record MEAN-DEFECT-LEAN (#1049). A rule is a function `F : Finset ι → K` of the set of raised
coordinates (equivalently of a `0/1` pattern on the coordinates `s`). Each coordinate `j` is
raised independently with probability `f j`; `mom s F f` is the first moment of the rule.

* Target 1: the first moment is a multilinear integer polynomial (`momPoly`, `aeval_momPoly`,
  `degreeOf_momPoly_le`);
  mean-linearity on a two-value grid of fractions, or on all fractions, holds iff the rule is
  affine on the cube (`meanLinear_grid_iff_affine`, `meanLinear_all_iff_affine`); the weights of
  a mean-linear integer rule are integers (`weights_int_of_meanLinear`), so no integer rule is
  mean-linear with a weight `1/d`, `d ≥ 2` (`no_meanLinear_inv`).
-/

open Finset

namespace MeanDefect

variable {ι K : Type*} [DecidableEq ι] [Field K]

/-- Weight of the offset pattern `S` on the coordinates `s`, for independent fractions `f`. -/
def wt (s S : Finset ι) (f : ι → K) : K := ∏ j ∈ s, if j ∈ S then f j else 1 - f j

/-- First moment of `F` under independent two-point offsets on the coordinates `s`. -/
def mom (s : Finset ι) (F : Finset ι → K) (f : ι → K) : K :=
  ∑ S ∈ s.powerset, wt s S f * F S

lemma wt_insert_of_subset {a : ι} {s S : Finset ι} (ha : a ∉ s) (hS : S ⊆ s) (f : ι → K) :
    wt (insert a s) S f = (1 - f a) * wt s S f := by
  have haS : a ∉ S := fun h => ha (hS h)
  simp [wt, prod_insert ha, haS]

lemma wt_insert_insert {a : ι} {s S : Finset ι} (ha : a ∉ s) (f : ι → K) :
    wt (insert a s) (insert a S) f = f a * wt s S f := by
  unfold wt
  rw [prod_insert ha]
  simp only [mem_insert, true_or, if_true]
  congr 1
  refine prod_congr rfl fun j hj => ?_
  have hja : j ≠ a := fun h => ha (h ▸ hj)
  simp [hja]

lemma mom_insert {a : ι} {s : Finset ι} (ha : a ∉ s) (F : Finset ι → K) (f : ι → K) :
    mom (insert a s) F f =
      (1 - f a) * mom s F f + f a * mom s (fun S => F (insert a S)) f := by
  unfold mom
  rw [sum_powerset_insert ha, mul_sum, mul_sum]
  congr 1
  · refine sum_congr rfl fun S hS => ?_
    rw [wt_insert_of_subset ha (mem_powerset.mp hS)]; ring
  · refine sum_congr rfl fun S _ => ?_
    rw [wt_insert_insert ha]; ring

lemma mom_update {a : ι} {s : Finset ι} (ha : a ∉ s) (F : Finset ι → K) (f : ι → K) (x : K) :
    mom s F (Function.update f a x) = mom s F f := by
  unfold mom wt
  refine sum_congr rfl fun S _ => ?_
  congr 1
  refine prod_congr rfl fun j hj => ?_
  have hja : j ≠ a := fun h => ha (h ▸ hj)
  simp [Function.update_of_ne hja]

lemma mom_congr {s : Finset ι} {F G : Finset ι → K} (h : ∀ S ⊆ s, F S = G S) (f : ι → K) :
    mom s F f = mom s G f := by
  unfold mom
  exact sum_congr rfl fun S hS => by rw [h S (mem_powerset.mp hS)]

/-- Affine rules on the cube are mean-linear for every choice of fractions. -/
theorem mom_affine (w : ι → K) (s : Finset ι) (c : K) (f : ι → K) :
    mom s (fun S => c + ∑ j ∈ S, w j) f = c + ∑ j ∈ s, w j * f j := by
  induction s using Finset.induction_on generalizing c with
  | empty => simp [mom, wt]
  | insert a s ha ih =>
    rw [mom_insert ha]
    have h2 : mom s (fun S => c + ∑ j ∈ insert a S, w j) f
        = mom s (fun S => (c + w a) + ∑ j ∈ S, w j) f := by
      refine mom_congr (fun S hS => ?_) f
      have haS : a ∉ S := fun h => ha (hS h)
      rw [sum_insert haS]; ring
    rw [h2, ih, ih, sum_insert ha]; ring

/-- Target 1, main direction: mean-linearity on a two-value grid of fractions forces the
rule to be affine on the cube. Two distinct fractions per coordinate suffice. -/
theorem affine_of_meanLinear (p q : ι → K) (hpq : ∀ j, p j ≠ q j) (w : ι → K) :
    ∀ (s : Finset ι) (F : Finset ι → K) (c : K),
      (∀ f : ι → K, (∀ j, f j = p j ∨ f j = q j) → mom s F f = c + ∑ j ∈ s, w j * f j) →
      ∀ S ⊆ s, F S = c + ∑ j ∈ S, w j := by
  intro s
  induction s using Finset.induction_on with
  | empty =>
    intro F c H S hS
    have hS0 : S = ∅ := subset_empty.mp hS
    have := H p (fun j => Or.inl rfl)
    simpa [mom, wt, hS0] using this
  | insert a s ha ih =>
    intro F c H
    set F' : Finset ι → K := fun S => F (insert a S) with hF'
    have key : ∀ f : ι → K, (∀ j, f j = p j ∨ f j = q j) →
        mom s F f = c + ∑ j ∈ s, w j * f j ∧
        mom s F' f = (c + w a) + ∑ j ∈ s, w j * f j := by
      intro f hf
      have gp : ∀ j, Function.update f a (p a) j = p j ∨ Function.update f a (p a) j = q j := by
        intro j; by_cases hj : j = a
        · subst hj; simp
        · simp [Function.update_of_ne hj, hf j]
      have gq : ∀ j, Function.update f a (q a) j = p j ∨ Function.update f a (q a) j = q j := by
        intro j; by_cases hj : j = a
        · subst hj; simp
        · simp [Function.update_of_ne hj, hf j]
      have hsum : ∀ x : K, ∑ j ∈ s, w j * Function.update f a x j = ∑ j ∈ s, w j * f j := by
        intro x
        refine sum_congr rfl fun j hj => ?_
        have hja : j ≠ a := fun h => ha (h ▸ hj)
        simp [Function.update_of_ne hja]
      have E1 := H _ gp
      have E2 := H _ gq
      rw [mom_insert ha, mom_update ha, mom_update ha, sum_insert ha, hsum] at E1 E2
      simp only [Function.update_self] at E1 E2
      set X := mom s F f
      set Y := mom s F' f
      set L := ∑ j ∈ s, w j * f j
      have h3 : (q a - p a) * (Y - X - w a) = 0 := by linear_combination E2 - E1
      have hne : q a - p a ≠ 0 := sub_ne_zero.mpr (hpq a).symm
      have hY : Y = X + w a := by
        have := (mul_eq_zero.mp h3).resolve_left hne
        linear_combination this
      have hX : X = c + L := by linear_combination E1 - p a * (hY)
      exact ⟨hX, by rw [hY, hX]; ring⟩
    have IH1 := ih F c (fun f hf => (key f hf).1)
    have IH2 := ih F' (c + w a) (fun f hf => (key f hf).2)
    intro S hS
    by_cases haS : a ∈ S
    · have hsub : S.erase a ⊆ s := by
        intro j hj
        have hj' := mem_erase.mp hj
        rcases mem_insert.mp (hS hj'.2) with h | h
        · exact absurd h hj'.1
        · exact h
      have := IH2 (S.erase a) hsub
      simp only [hF', insert_erase haS] at this
      rw [this, ← add_sum_erase S w haS]; ring
    · exact IH1 S (fun j hj => by
        rcases mem_insert.mp (hS hj) with h | h
        · exact absurd (h ▸ hj) haS
        · exact h)

/-- Target 1 as an equivalence: mean-linearity on a two-value grid of fractions, mean-linearity
for all fractions, and affinity on the cube are the same condition. -/
theorem meanLinear_grid_iff_affine (p q : ι → K) (hpq : ∀ j, p j ≠ q j) (w : ι → K)
    (s : Finset ι) (F : Finset ι → K) (c : K) :
    (∀ f : ι → K, (∀ j, f j = p j ∨ f j = q j) → mom s F f = c + ∑ j ∈ s, w j * f j) ↔
      (∀ S ⊆ s, F S = c + ∑ j ∈ S, w j) := by
  constructor
  · exact affine_of_meanLinear p q hpq w s F c
  · intro h f _
    rw [mom_congr h f, mom_affine]

theorem meanLinear_all_iff_affine (w : ι → K) (s : Finset ι) (F : Finset ι → K) (c : K) :
    (∀ f : ι → K, mom s F f = c + ∑ j ∈ s, w j * f j) ↔ (∀ S ⊆ s, F S = c + ∑ j ∈ S, w j) := by
  constructor
  · intro h
    exact affine_of_meanLinear (fun _ => (0 : K)) (fun _ => 1) (fun _ => zero_ne_one) w s F c
      (fun f _ => h f)
  · intro h f
    rw [mom_congr h f, mom_affine]

/-- Integer rules: the weights of a mean-linear integer rule are integers. -/
theorem weights_int_of_meanLinear (p q : ι → K) (hpq : ∀ j, p j ≠ q j) (w : ι → K)
    (s : Finset ι) (G : Finset ι → ℤ) (c : K)
    (H : ∀ f : ι → K, (∀ j, f j = p j ∨ f j = q j) →
      mom s (fun S => (G S : K)) f = c + ∑ j ∈ s, w j * f j) :
    ∀ j ∈ s, w j = ((G {j} - G ∅ : ℤ) : K) := by
  intro j hj
  have h := affine_of_meanLinear p q hpq w s _ c H
  have h0 := h ∅ (empty_subset _)
  have h1 := h {j} (singleton_subset_iff.mpr hj)
  simp only [sum_empty, add_zero, sum_singleton] at h0 h1
  push_cast
  rw [h1, h0]; ring

/-- Target 1, obstruction: no integer rule is mean-linear with a weight `1/d`, `d ≥ 2`,
on any two-value grid of fractions. -/
theorem no_meanLinear_inv (d : ℕ) (hd : 2 ≤ d) (p q : ι → ℚ) (hpq : ∀ j, p j ≠ q j)
    (s : Finset ι) (G : Finset ι → ℤ) (c : ℚ) (j₀ : ι) (hj₀ : j₀ ∈ s) (w : ι → ℚ)
    (hw : w j₀ = 1 / d) :
    ¬ (∀ f : ι → ℚ, (∀ j, f j = p j ∨ f j = q j) →
        mom s (fun S => (G S : ℚ)) f = c + ∑ j ∈ s, w j * f j) := by
  intro H
  have h := weights_int_of_meanLinear p q hpq w s G c H j₀ hj₀
  rw [hw] at h
  set z : ℤ := G {j₀} - G ∅
  have hdpos : (0 : ℚ) < d := by exact_mod_cast (by omega : 0 < d)
  have hlt : (1 : ℚ) / d < 1 := by
    rw [div_lt_one hdpos]; exact_mod_cast (by omega : 1 < d)
  have hpos : (0 : ℚ) < 1 / d := by positivity
  rw [h] at hlt hpos
  have h1 : z < 1 := by exact_mod_cast hlt
  have h2 : 0 < z := by exact_mod_cast hpos
  omega

/-- The first moment of an integer rule is the evaluation of a polynomial with integer
coefficients, one factor `X j` or `1 - X j` per coordinate in each term. -/
noncomputable def momPoly (s : Finset ι) (G : Finset ι → ℤ) : MvPolynomial ι ℤ :=
  ∑ S ∈ s.powerset, MvPolynomial.C (G S) *
    ∏ j ∈ s, if j ∈ S then MvPolynomial.X j else 1 - MvPolynomial.X j

theorem aeval_momPoly (s : Finset ι) (G : Finset ι → ℤ) (f : ι → K) :
    MvPolynomial.aeval f (momPoly s G) = mom s (fun S => (G S : K)) f := by
  simp only [momPoly, mom, wt, map_sum, map_mul, map_prod, eq_intCast]
  refine sum_congr rfl fun S _ => ?_
  rw [map_intCast, mul_comm]
  congr 1
  refine prod_congr rfl fun j _ => ?_
  split_ifs <;> simp

/-- The first-moment polynomial is multilinear: degree at most one in each variable. -/
theorem degreeOf_momPoly_le (s : Finset ι) (G : Finset ι → ℤ) (i : ι) :
    (momPoly s G).degreeOf i ≤ 1 := by
  unfold momPoly
  refine (MvPolynomial.degreeOf_sum_le _ _ _).trans (Finset.sup_le fun S _ => ?_)
  refine (MvPolynomial.degreeOf_C_mul_le _ _ _).trans ?_
  refine (MvPolynomial.degreeOf_prod_le _ _ _).trans ?_
  have hf : ∀ j, (if j ∈ S then MvPolynomial.X j else 1 - MvPolynomial.X j :
      MvPolynomial ι ℤ).degreeOf i ≤ if i = j then 1 else 0 := by
    intro j
    have hX : (MvPolynomial.X j : MvPolynomial ι ℤ).degreeOf i = if i = j then 1 else 0 :=
      MvPolynomial.degreeOf_X i j
    split_ifs with h1 h2 h2
    · rw [hX, if_pos h2]
    · rw [hX, if_neg h2]
    · refine (MvPolynomial.degreeOf_sub_le _ _ _).trans ?_
      rw [MvPolynomial.degreeOf_one, hX, if_pos h2]; simp
    · refine (MvPolynomial.degreeOf_sub_le _ _ _).trans ?_
      rw [MvPolynomial.degreeOf_one, hX, if_neg h2]; simp
  refine (sum_le_sum fun j _ => hf j).trans ?_
  rw [sum_ite_eq]
  split_ifs <;> simp

end MeanDefect

#print axioms MeanDefect.aeval_momPoly
#print axioms MeanDefect.degreeOf_momPoly_le
#print axioms MeanDefect.meanLinear_grid_iff_affine
#print axioms MeanDefect.meanLinear_all_iff_affine
#print axioms MeanDefect.weights_int_of_meanLinear
#print axioms MeanDefect.no_meanLinear_inv
