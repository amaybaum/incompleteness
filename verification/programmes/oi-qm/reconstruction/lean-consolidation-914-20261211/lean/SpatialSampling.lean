import ReadinessBudget

/-!
# Spatial sampling of one configuration (L1)

Finite-volume kernel form of OBS-SAMPLE §3 items 1–2 (#914): sites form a finite additive group
`ι` (a torus), and a configuration `x : ι → Q` is sampled over positions with a supplied weighting
`w : ι → ℝ`. The sampled law is `emp w x`, the law of the translate `tr g x` under `w`.

* `isLaw_emp`: the sampled law is a law.
* `emp_step`, `emp_evolve`: a translation-equivariant bijection moves it by pushforward.
* `emp_relEnt_const`: the relative entropy of the sampled whole-configuration law from uniform is
  constant in `t`. This is the finite-volume analogue, not item 2's entropy-density statement.
* `emp_window_cone`, `emp_window_cone_leap`: the backward-cone inequality for windows
  (ReadinessBudget's `cone_budget`, `cone_budget_leap`) applied to the sampled law; OBS-SAMPLE item 1
  supplies its one-step locality premise.
* `emp_unif_shift`: with uniform `w` the sampled law is translation invariant.

Only `emp_unif_shift` uses uniformity; the other statements hold for every fixed weighting, and
`emp_window_cone` uses only that `w` is a law. The weighting is supplied: no weighting over
positions, times or events is derived, and per-event weighting is not derived. No premise is
adopted.
-/

namespace SpatialSampling

open OIBridge.PrepRegressBudget OIBridge.FiniteEntropy OIBridge.RegionTower
  OIBridge.QuasilocalAlgebra OIBridge.SecondOrderCircuit OIBridge.SecondOrderLayer
  OIBridge.SecondOrderDrive ReadinessBudget

set_option autoImplicit false
set_option linter.unusedSectionVars false

variable {ι : Type} [AddCommGroup ι] [Fintype ι] [DecidableEq ι]
variable {Q : Type} [Fintype Q] [DecidableEq Q]

/-- Translation: `(tr g x) i = x (i + g)`. -/
def tr (g : ι) (x : ι → Q) : ι → Q := fun i => x (i + g)

theorem tr_tr (a b : ι) (x : ι → Q) : tr a (tr b x) = tr (a + b) x := by
  funext i; simp only [tr, add_assoc]

theorem tr_zero (x : ι → Q) : tr 0 x = x := by funext i; simp [tr]

/-- The law of `tr g x` when the position `g` is drawn with weight `w g`. -/
noncomputable def emp (w : ι → ℝ) (x : ι → Q) : (ι → Q) → ℝ := marg w (fun g => tr g x)

/-- Translation equivariance. -/
def Equivariant (Φ : (ι → Q) → (ι → Q)) : Prop := ∀ g x, Φ (tr g x) = tr g (Φ x)

theorem isLaw_emp {w : ι → ℝ} (hw : IsLaw w) (x : ι → Q) : IsLaw (emp w x) :=
  isLaw_marg hw _

/-- One step: `emp w (Φ x) = Φ_* (emp w x)`. -/
theorem emp_step (Φ : Equiv.Perm (ι → Q)) (hΦ : Equivariant ⇑Φ) (w : ι → ℝ) (x : ι → Q) :
    emp w (Φ x) = push Φ (emp w x) := by
  funext y
  simp only [emp, marg, push]
  refine Finset.sum_congr ?_ fun _ _ => rfl
  ext g
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  rw [← hΦ, Equiv.Perm.inv_def, Equiv.eq_symm_apply]

/-- The translation-equivariant permutations form a subgroup. -/
def equivSubgroup : Subgroup (Equiv.Perm (ι → Q)) where
  carrier := {σ | Equivariant ⇑σ}
  one_mem' := fun g x => rfl
  mul_mem' := fun {σ τ} hσ hτ g x => by
    simp only [Equiv.Perm.coe_mul, Function.comp_apply]
    rw [hτ, hσ]
  inv_mem' := fun {σ} hσ g x => by
    apply σ.injective
    rw [hσ]
    simp only [Equiv.Perm.inv_def, Equiv.apply_symm_apply]

/-- `emp w (Φ^t x) = evolve Φ t (emp w x)` for every `t : ℤ`. -/
theorem emp_evolve (Φ : Equiv.Perm (ι → Q)) (hΦ : Equivariant ⇑Φ) (w : ι → ℝ) (x : ι → Q)
    (t : ℤ) : emp w ((Φ ^ t) x) = evolve Φ t (emp w x) :=
  emp_step (Φ ^ t) (Subgroup.zpow_mem (equivSubgroup (ι := ι) (Q := Q)) hΦ t) w x

/-- The relative entropy of the sampled whole-configuration law from uniform is constant in `t`
(the finite-volume analogue, not item 2's entropy-density deficit). -/
theorem emp_relEnt_const (Φ : Equiv.Perm (ι → Q)) (hΦ : Equivariant ⇑Φ) (w : ι → ℝ)
    (x : ι → Q) (t : ℤ) :
    relEnt (emp w ((Φ ^ t) x)) (unif (ι → Q)) = relEnt (emp w x) (unif (ι → Q)) := by
  rw [emp_evolve Φ hΦ, relEnt_evolve_unif]

theorem equivariant_iterate (φ : (ι → Q) → (ι → Q)) (hφ : Equivariant φ) (t : ℕ) :
    Equivariant φ^[t] := by
  induction t with
  | zero => intro g x; rfl
  | succ n ih =>
    intro g x
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih, hφ]

/-- The window law at `t` is the image of the sampled law's window on the backward cone. -/
theorem emp_window_eq (φ : (ι → Q) → (ι → Q)) (hφ : Equivariant φ) (G : CouplingGraph φ)
    (w : ι → ℝ) (x : ι → Q) (R : Finset ι) (t : ℕ) (s₀ : ι → Q) :
    marg (emp w (φ^[t] x)) (glob R) =
      marg (marg (emp w x) (glob (ball G R t))) (coneMap φ G R t s₀) := by
  simp only [emp, marg_marg]
  congr 1
  funext g
  simp only [Function.comp_apply, coneMap_glob]
  rw [equivariant_iterate φ hφ t]

/-- Backward-cone inequality for the windows of the sampled law (`cone_budget` applied to it). -/
theorem emp_window_cone (Φ : Equiv.Perm (ι → Q)) (hΦ : Equivariant ⇑Φ) (G : CouplingGraph ⇑Φ)
    {w : ι → ℝ} (hw : IsLaw w) (x : ι → Q) (R : Finset ι) (t : ℕ) :
    relEnt (marg (emp w ((⇑Φ)^[t] x)) (glob R)) (unif (Conf R Q))
      ≤ relEnt (marg (emp w x) (glob (ball G R t))) (unif (Conf (ball G R t) Q)) := by
  rw [emp_window_eq (⇑Φ) hΦ G w x R t x]
  exact cone_budget Φ G R t x _ (isLaw_marg (isLaw_emp hw x) _)

/-- With uniform weighting the sampled law is translation invariant. -/
theorem emp_unif_shift (x y : ι → Q) (h : ι) :
    emp (unif ι) x (tr h y) = emp (unif ι) x y := by
  simp only [emp, marg_unif_apply]
  congr 2
  refine Finset.card_nbij' (fun g => g - h) (fun g => g + h) ?_ ?_ ?_ ?_
  · intro g hg
    simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq] at hg ⊢
    have := congrArg (tr (-h)) hg
    rwa [tr_tr, tr_tr, neg_add_cancel, tr_zero, ← sub_eq_neg_add] at this
  · intro g hg
    simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq] at hg ⊢
    rw [← hg, tr_tr, add_comm]
  · intro g _; simp
  · intro g _; simp

/-! ### Second-order form -/

variable {V : Type} [Fintype V] [DecidableEq V] [Nonempty V] [AddCommGroup V]

/-- A slice rule commuting with translations gives a pair update commuting with translations. -/
theorem leap_equivariant (F : (ι → V) → (ι → V)) (hF : ∀ g c, F (tr g c) = tr g (F c)) :
    Equivariant (leap F) := by
  intro g x
  have hc : curOf (tr g x) = tr g (curOf x) := rfl
  funext i
  simp only [leap, hc, hF]
  rfl

/-- Backward-cone inequality for the windows of the sampled law under the second-order update
(`cone_budget_leap` applied to it). -/
theorem emp_window_cone_leap (ρ : Rule ι V) (hF : ∀ g c, ρ.F (tr g c) = tr g (ρ.F c))
    {w : ι → ℝ} (hw : IsLaw w) (x : ι → V × V) (R : Finset ι) (t : ℕ) :
    relEnt (marg (emp w ((leap ρ.F)^[t] x)) (glob R)) (unif (Conf R (V × V)))
      ≤ relEnt (marg (emp w x) (glob (ball (leapFiniteRange ρ).toCouplingGraph R t)))
          (unif (Conf (ball (leapFiniteRange ρ).toCouplingGraph R t) (V × V))) := by
  rw [emp_window_eq (leap ρ.F) (leap_equivariant ρ.F hF) (leapFiniteRange ρ).toCouplingGraph
    w x R t x]
  exact cone_budget_leap ρ R t x _ (isLaw_marg (isLaw_emp hw x) _)

/-! ### Controls -/

/-- Flip site `0`. -/
def flip0 : Equiv.Perm (ZMod 2 → ZMod 2) where
  toFun x := Function.update x 0 (x 0 + 1)
  invFun x := Function.update x 0 (x 0 + 1)
  left_inv x := by
    funext i; by_cases hi : i = 0
    · subst hi; simp only [Function.update_self]; revert x; decide
    · simp [Function.update_of_ne hi]
  right_inv x := by
    funext i; by_cases hi : i = 0
    · subst hi; simp only [Function.update_self]; revert x; decide
    · simp [Function.update_of_ne hi]

/-- Countercontrol: a bijection that is not translation equivariant does not move the sampled
law by pushforward. At `y = (0, 1)` the left side is `1/2` and the right side `0`. -/
theorem emp_step_fails :
    ¬ Equivariant ⇑flip0 ∧
    emp (unif (ZMod 2)) (flip0 0) (fun i => if i = 1 then 1 else 0) = 1 / 2 ∧
    push flip0 (emp (unif (ZMod 2)) 0) (fun i => if i = 1 then 1 else 0) = 0 := by
  refine ⟨fun h => ?_, ?_, ?_⟩
  · have := congrFun (h 1 0) 0
    revert this; decide
  · rw [emp, marg_unif_apply]
    have : (Finset.univ.filter fun g : ZMod 2 =>
        tr g (flip0 0) = fun i => if i = 1 then (1 : ZMod 2) else 0).card = 1 := by decide
    rw [this]; norm_num [ZMod.card]
  · rw [push, emp, marg_unif_apply]
    have : (Finset.univ.filter fun g : ZMod 2 =>
        tr g (0 : ZMod 2 → ZMod 2) = flip0⁻¹ (fun i => if i = 1 then (1 : ZMod 2) else 0)).card
        = 0 := by decide
    rw [this]; simp

/-- Countercontrol: a non-uniform weighting gives a law that is not translation invariant
(`emp_unif_shift` uses uniformity). -/
theorem emp_not_shift_invariant :
    let x : ZMod 2 → ZMod 2 := fun i => if i = 0 then 1 else 0
    let w : ZMod 2 → ℝ := fun g => if g = 0 then 1 else 0
    IsLaw w ∧ emp w x (tr 1 x) = 0 ∧ emp w x x = 1 := by
  intro x w
  have huniv : (Finset.univ : Finset (ZMod 2)) = {0, 1} := by decide
  have h01 : (0 : ZMod 2) ≠ 1 := by decide
  refine ⟨⟨fun g => by simp only [w]; split_ifs <;> norm_num, ?_⟩, ?_, ?_⟩
  · rw [huniv, Finset.sum_pair h01]; simp [w]
  · simp only [emp, marg, Finset.sum_filter, huniv, Finset.sum_pair h01]
    have e1 : ¬ tr 0 x = tr 1 x := by decide
    simp [w, e1]
  · simp only [emp, marg, Finset.sum_filter, huniv, Finset.sum_pair h01]
    have e0 : tr 0 x = x := tr_zero x
    have e1 : ¬ tr 1 x = x := by decide
    simp [w, e0, e1]

end SpatialSampling

#print axioms SpatialSampling.isLaw_emp
#print axioms SpatialSampling.emp_step
#print axioms SpatialSampling.emp_evolve
#print axioms SpatialSampling.emp_relEnt_const
#print axioms SpatialSampling.emp_window_eq
#print axioms SpatialSampling.emp_window_cone
#print axioms SpatialSampling.emp_unif_shift
#print axioms SpatialSampling.leap_equivariant
#print axioms SpatialSampling.emp_window_cone_leap
#print axioms SpatialSampling.emp_step_fails
#print axioms SpatialSampling.emp_not_shift_invariant
