import Mathlib.Analysis.Complex.Circle
import Mathlib.Data.Complex.BigOperators
import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.MeasureTheory.Constructions.BorelSpace.Complex
import Mathlib.MeasureTheory.Measure.Haar.Unique
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Tactic

/-!
# The reflection law preserves the product Haar measure and all densities of `W`

The first part repeats the definitions and exact quantities of `AngleLaw.lean`, so that this file stands
alone. `A n m` is the number of links between the cells `n` and `m` of a finite set.

* `step_preserves_haar` : the product of the normalised Haar measures of the circle over all cells, for
  "now" and "before", is preserved (no assumption on `A`).
* `density_stationary` : for symmetric `A`, so is this measure times any measurable density `ρ(W)`.
* `gibbs_stationary` : in particular the density `exp(-β E + b P)`, for all real `β`, `b` (not normalised).

What is NOT stated: that these are the only stationary measures, or that anything approaches them.
-/

open Finset MeasureTheory
open scoped ComplexConjugate ENNReal

namespace AngleLaw

section law
variable {V : Type*} [Fintype V] (A : V → V → ℕ)

/-- Sum over the neighbours. -/
noncomputable def z (x : V → Circle) (n : V) : ℂ := ∑ m, (A n m : ℂ) * (x m : ℂ)

/-- The new value of a cell: `(z / conj z) · conj y`, or `y` if `z = 0` (see `coe_turn`). -/
noncomputable def turn (z : ℂ) (y : Circle) : Circle :=
  if h : z = 0 then y else (Circle.ofConjDivSelf z h)⁻¹ * y⁻¹

lemma coe_turn (z : ℂ) (y : Circle) :
    (turn z y : ℂ) = if z = 0 then (y : ℂ) else z / conj z * conj (y : ℂ) := by
  unfold turn
  split_ifs with h
  · rfl
  · rw [Circle.coe_mul, Circle.coe_inv, Circle.coe_inv_eq_conj]
    show (conj z / z)⁻¹ * _ = _
    rw [inv_div]

lemma turn_zero (y : Circle) : turn 0 y = y := dif_pos rfl

lemma turn_turn (z : ℂ) (y : Circle) : turn z (turn z y) = y := by
  unfold turn
  split_ifs with h
  · rfl
  · rw [mul_inv, inv_inv, inv_inv, inv_mul_cancel_left]

/-- One tick. The state is `(now, before)`. -/
noncomputable def step (s : (V → Circle) × (V → Circle)) : (V → Circle) × (V → Circle) :=
  (fun n => turn (z A s.1 n) (s.2 n), s.1)

/-- One tick backwards. -/
noncomputable def back (s : (V → Circle) × (V → Circle)) : (V → Circle) × (V → Circle) :=
  (s.2, fun n => turn (z A s.2 n) (s.1 n))

/-- Running backwards is the same law with "now" and "before" exchanged. -/
theorem back_is_step (s : (V → Circle) × (V → Circle)) : back A s = (step A s.swap).swap := rfl

/-- **(1) One-to-one**, with explicit inverse. -/
noncomputable def stepE : Equiv.Perm ((V → Circle) × (V → Circle)) where
  toFun := step A
  invFun := back A
  left_inv _ := Prod.ext rfl (funext fun _ => turn_turn _ _)
  right_inv _ := Prod.ext (funext fun _ => turn_turn _ _) rfl

/-! ### (2) Exact quantities -/

/-- `W = ∑ₙ ∑ₘ A n m · x m · conj (y n)`. -/
noncomputable def W (s : (V → Circle) × (V → Circle)) : ℂ :=
  ∑ n, ∑ m, (A n m : ℂ) * (s.1 m : ℂ) * conj (s.2 n : ℂ)

/-- Energy `∑ₙ ∑ₘ A n m (1 - Re (x m conj (y n)))`, that is `1 - cos` of the angle differences. -/
noncomputable def E (s : (V → Circle) × (V → Circle)) : ℝ :=
  ∑ n, ∑ m, (A n m : ℝ) * (1 - ((s.1 m : ℂ) * conj (s.2 n : ℂ)).re)

/-- Momentum `∑ₙ ∑ₘ A n m Im (x m conj (y n))`, that is the sine of the angle differences. -/
noncomputable def P (s : (V → Circle) × (V → Circle)) : ℝ :=
  ∑ n, ∑ m, (A n m : ℝ) * ((s.1 m : ℂ) * conj (s.2 n : ℂ)).im

lemma turn_mul_conj (z : ℂ) (y : Circle) : (turn z y : ℂ) * conj z = z * conj (y : ℂ) := by
  rw [coe_turn]
  split_ifs with h
  · simp [h]
  · have : conj z ≠ 0 := fun h' => h (by simpa using congrArg conj h')
    field_simp

theorem W_step (hA : ∀ n m, A n m = A m n) (s : (V → Circle) × (V → Circle)) :
    W A (step A s) = W A s := by
  have h1 : W A s = ∑ n, z A s.1 n * conj (s.2 n : ℂ) :=
    Finset.sum_congr rfl fun n _ => by rw [z, Finset.sum_mul]
  have h2 : W A (step A s) = ∑ m, (turn (z A s.1 m) (s.2 m) : ℂ) * conj (z A s.1 m) := by
    unfold W
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [z, map_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    show (A n m : ℂ) * (turn (z A s.1 m) (s.2 m) : ℂ) * conj (s.1 n : ℂ) = _
    rw [hA n m, map_mul, Complex.conj_natCast, z]; ring
  rw [h1, h2]
  exact Finset.sum_congr rfl fun n _ => turn_mul_conj _ _

lemma P_eq (s : (V → Circle) × (V → Circle)) : P A s = (W A s).im := by
  simp only [P, W, Complex.im_sum]
  refine Finset.sum_congr rfl fun n _ => Finset.sum_congr rfl fun m _ => ?_
  rw [mul_assoc, ← nsmul_eq_mul, ← nsmul_eq_mul, Complex.im_nsmul]

lemma E_eq (s : (V → Circle) × (V → Circle)) :
    E A s = ∑ n, ∑ m, (A n m : ℝ) - (W A s).re := by
  simp only [E, W, Complex.re_sum]
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun m _ => ?_
  rw [mul_assoc, ← nsmul_eq_mul (A n m) ((s.1 m : ℂ) * _), Complex.re_nsmul, nsmul_eq_mul]; ring

theorem E_step (hA : ∀ n m, A n m = A m n) (s : (V → Circle) × (V → Circle)) :
    E A (step A s) = E A s := by rw [E_eq, E_eq, W_step A hA]

theorem P_step (hA : ∀ n m, A n m = A m n) (s : (V → Circle) × (V → Circle)) :
    P A (step A s) = P A s := by rw [P_eq, P_eq, W_step A hA]

/-! ### (4) The product measure -/

variable [MeasurableSpace Circle] [BorelSpace Circle]

omit [Fintype V] [MeasurableSpace Circle] [BorelSpace Circle] in
lemma coe_cont : Continuous fun c : Circle => (c : ℂ) := by
  first
    | exact continuous_subtype_val
    | exact continuous_induced_dom
    | fun_prop

omit [Fintype V] [MeasurableSpace Circle] [BorelSpace Circle] in
lemma turn_ne {w : ℂ} (h : w ≠ 0) (y : Circle) : turn w y = (Circle.ofConjDivSelf w h)⁻¹ / y := by
  unfold turn
  rw [dif_neg h, div_eq_mul_inv]

lemma z_meas (n : V) : Measurable fun p : (V → Circle) × (V → Circle) => z A p.1 n := by
  unfold z
  exact Finset.measurable_fun_sum _ fun m _ =>
    (coe_cont.measurable.comp ((measurable_pi_apply m).comp measurable_fst)).const_mul _

attribute [local irreducible] turn z

lemma turn_meas (n : V) :
    Measurable fun p : (V → Circle) × (V → Circle) => turn (z A p.1 n) (p.2 n) := by
  have he : MeasurableEmbedding (fun c : Circle => (c : ℂ)) :=
    (coe_cont.isClosedEmbedding Circle.coe_injective).measurableEmbedding
  have hy : Measurable fun p : (V → Circle) × (V → Circle) => (p.2 n : ℂ) :=
    coe_cont.measurable.comp ((measurable_pi_apply n).comp measurable_snd)
  have hconj : Measurable fun w : ℂ => conj w := Complex.continuous_conj.measurable
  have hm : Measurable fun p : (V → Circle) × (V → Circle) =>
      (turn (z A p.1 n) (p.2 n) : ℂ) := by
    simp only [coe_turn]
    exact Measurable.ite (measurableSet_eq_fun (z_meas A n) measurable_const) hy
      (((z_meas A n).div (hconj.comp (z_meas A n))).mul (hconj.comp hy))
  exact he.measurable_comp_iff.1 hm

omit [Fintype V] in
/-- With fixed neighbours the update of a cell is the identity or `y ↦ c / y`. -/
lemma turn_pres (μ : Measure Circle) [μ.IsMulLeftInvariant] [μ.IsInvInvariant] (w : ℂ) :
    MeasurePreserving (turn w) μ μ := by
  by_cases h : w = 0
  · have e : turn w = id := funext fun y => by rw [h]; exact turn_zero y
    rw [e]
    exact MeasurePreserving.id μ
  · have e : turn w = fun y => (Circle.ofConjDivSelf w h)⁻¹ / y := funext fun y => turn_ne h y
    rw [e]
    exact Measure.measurePreserving_div_left μ _

lemma cells_pres (μ : Measure Circle) [SigmaFinite μ] [μ.IsMulLeftInvariant] [μ.IsInvInvariant]
    (x : V → Circle) : MeasurePreserving (fun (y : V → Circle) n => turn (z A x n) (y n))
      (Measure.pi fun _ : V => μ) (Measure.pi fun _ : V => μ) :=
  measurePreserving_pi (fun _ : V => μ) (fun _ : V => μ) (f := fun n => turn (z A x n))
    fun n => turn_pres μ (z A x n)

lemma pair_pres (μ : Measure Circle) [SigmaFinite μ] [μ.IsMulLeftInvariant] [μ.IsInvInvariant] :
    MeasurePreserving
      (fun p : (V → Circle) × (V → Circle) => (p.1, fun n => turn (z A p.1 n) (p.2 n)))
      ((Measure.pi fun _ : V => μ).prod (Measure.pi fun _ : V => μ))
      ((Measure.pi fun _ : V => μ).prod (Measure.pi fun _ : V => μ)) := by
  have hg : Measurable (Function.uncurry fun (x y : V → Circle) n => turn (z A x n) (y n)) :=
    measurable_pi_lambda _ fun n => turn_meas A n
  exact MeasurePreserving.skew_product (f := fun x : V → Circle => x)
    (g := fun (x y : V → Circle) n => turn (z A x n) (y n))
    (MeasurePreserving.id (Measure.pi fun _ : V => μ)) hg
    (Filter.Eventually.of_forall fun x => (cells_pres A μ x).map_eq)

/-- For every `σ`-finite measure on the circle that is invariant under rotations and inversion, the product
measure on the states is preserved. -/
theorem step_preserves (μ : Measure Circle) [SigmaFinite μ] [μ.IsMulLeftInvariant]
    [μ.IsInvInvariant] : MeasurePreserving (step A)
      ((Measure.pi fun _ : V => μ).prod (Measure.pi fun _ : V => μ))
      ((Measure.pi fun _ : V => μ).prod (Measure.pi fun _ : V => μ)) := by
  have e : step A = Prod.swap ∘
      fun p : (V → Circle) × (V → Circle) => (p.1, fun n => turn (z A p.1 n) (p.2 n)) := rfl
  rw [e]
  exact MeasurePreserving.comp Measure.measurePreserving_swap (pair_pres A μ)

/-- The product over all cells, now and before, of the normalised Haar measure of the circle. -/
noncomputable def haar (V : Type*) [Fintype V] : Measure ((V → Circle) × (V → Circle)) :=
  (Measure.pi fun _ : V => (Measure.haarMeasure ⊤ : Measure Circle)).prod
    (Measure.pi fun _ : V => (Measure.haarMeasure ⊤ : Measure Circle))

/-- **(4)** The step preserves the product Haar measure. -/
theorem step_preserves_haar : MeasurePreserving (step A) (haar V) (haar V) :=
  step_preserves A (Measure.haarMeasure ⊤)

lemma W_meas : Measurable fun s : (V → Circle) × (V → Circle) => W A s := by
  have hconj : Measurable fun w : ℂ => conj w := Complex.continuous_conj.measurable
  unfold W
  exact Finset.measurable_fun_sum _ fun n _ => Finset.measurable_fun_sum _ fun m _ =>
    ((coe_cont.measurable.comp ((measurable_pi_apply m).comp measurable_fst)).const_mul _).mul
      (hconj.comp (coe_cont.measurable.comp ((measurable_pi_apply n).comp measurable_snd)))

/-- A preserved measure times a preserved density is preserved. -/
lemma density {α : Type*} [MeasurableSpace α] {f : α → α} {μ : Measure α} {g : α → ℝ≥0∞}
    (hf : MeasurePreserving f μ μ) (hg : Measurable g) (h : ∀ a, g (f a) = g a) :
    MeasurePreserving f (μ.withDensity g) (μ.withDensity g) := by
  refine ⟨hf.measurable, Measure.ext fun s hs => ?_⟩
  rw [Measure.map_apply hf.measurable hs, withDensity_apply _ (hf.measurable hs),
    withDensity_apply _ hs, ← hf.setLIntegral_comp_preimage hs hg]
  simp only [h]

/-- **Every density that depends only on `W` is stationary.** -/
theorem density_stationary (hA : ∀ n m, A n m = A m n) {ρ : ℂ → ℝ≥0∞} (hρ : Measurable ρ) :
    MeasurePreserving (step A) ((haar V).withDensity fun s => ρ (W A s))
      ((haar V).withDensity fun s => ρ (W A s)) :=
  density (step_preserves_haar A) (hρ.comp (W_meas A)) fun s => by rw [W_step A hA]

/-- **The density `exp(-β E + b P)` is stationary.** -/
theorem gibbs_stationary (hA : ∀ n m, A n m = A m n) (β b : ℝ) :
    MeasurePreserving (step A)
      ((haar V).withDensity fun s => ENNReal.ofReal (Real.exp (-β * E A s + b * P A s)))
      ((haar V).withDensity fun s => ENNReal.ofReal (Real.exp (-β * E A s + b * P A s))) := by
  have hc : Continuous fun w : ℂ =>
      Real.exp (-β * (∑ n, ∑ m, (A n m : ℝ) - w.re) + b * w.im) := by fun_prop
  have h := density_stationary A hA (ENNReal.measurable_ofReal.comp hc.measurable)
  have e : (fun s => ENNReal.ofReal (Real.exp (-β * E A s + b * P A s))) = fun s =>
      (ENNReal.ofReal ∘ fun w : ℂ =>
        Real.exp (-β * (∑ n, ∑ m, (A n m : ℝ) - w.re) + b * w.im)) (W A s) := funext fun s => by
    rw [E_eq, P_eq]; rfl
  rw [e]
  exact h

end law

end AngleLaw

#print axioms AngleLaw.step_preserves
#print axioms AngleLaw.step_preserves_haar
#print axioms AngleLaw.density_stationary
#print axioms AngleLaw.gibbs_stationary
