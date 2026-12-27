import OIBridge.CompositeInterface
import OIBridge.EqvK2Block

/-!
Finite signed contrast calibration for complete bipartite probability laws.
The calibration extension and the probability comparison share one bilinear
table throughout.
-/

open Set
open scoped ComplexOrder
open OIBridge CompositeDimension TransitiveBody MonoidalCompletion
open OIBridge.KInfFoundations (IsEffectOn)
open OIBridge.CompositeInterface (unitEff)

noncomputable section
namespace FiniteBellCalibration

abbrev Direction := Fin 3 → ℝ
abbrev Effect := Direction →ᵃ[ℝ] ℝ
abbrev Pairing := Effect →ₗ[ℝ] Effect →ₗ[ℝ] ℝ

def signed (D : Set Direction) : Set Direction := D ∪ (fun v => -v) '' D

structure Calibration where
  directions : Set Direction
  finite : directions.Finite
  inBall : directions ⊆ eball 3
  radius : ℝ
  radius_pos : 0 < radius
  radius_le_one : radius ≤ 1
  covers : ∀ v ∈ eball 3, radius • v ∈ convexHull ℝ (signed directions)

/-- The positive outcome of the binary test with centered contrast v.
The other outcome is represented by the contrast -v. -/
def probe (v : Direction) : Effect := (1 / 2 : ℝ) • affOf (hom v)

theorem probe_apply (v x : Direction) :
    probe v x = (1 + ∑ j, v j * x j) / 2 := by
  simp only [probe, AffineMap.coe_smul, Pi.smul_apply, smul_eq_mul, affOf_apply, hom_zero, hom_succ]
  ring

private theorem ball_zero : (0 : Direction) ∈ eball 3 := by
  rw [mem_eball]
  simp

private theorem probe_combo (u v : Direction) {a b : ℝ} (hab : a + b = 1) :
    probe (a • u + b • v) = a • probe u + b • probe v := by
  apply AffineMap.ext
  intro x
  simp only [probe_apply, AffineMap.coe_add, AffineMap.coe_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul, add_mul, mul_assoc, Finset.sum_add_distrib, ← Finset.mul_sum]
  linarith

/-- Shrink the contrast while preserving the effect's value at the ball centre. -/
def shrink (r : ℝ) : Effect →ₗ[ℝ] Effect where
  toFun e := r • e + ((1 - r) * e 0) • unitEff 3
  map_add' e f := by
    apply AffineMap.ext
    intro x
    simp only [AffineMap.coe_add, Pi.add_apply, AffineMap.coe_smul, Pi.smul_apply, smul_eq_mul]
    ring
  map_smul' t e := by
    apply AffineMap.ext
    intro x
    simp only [AffineMap.coe_add, Pi.add_apply, AffineMap.coe_smul, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    ring

theorem shrink_apply (r : ℝ) (e : Effect) (x : Direction) :
    shrink r e x = r * e x + (1 - r) * e 0 := by
  simp [shrink, unitEff]

private theorem shrink_unit (r : ℝ) : shrink r (unitEff 3) = unitEff 3 := by
  apply AffineMap.ext
  intro x
  simp [shrink_apply, unitEff]

private theorem affOf_ehom_effect (e : Effect) : affOf (ehom e) = e := by
  apply AffineMap.ext
  intro x
  have h := ehom_dot e x
  rw [Fin.sum_univ_succ, hom_zero, mul_one] at h
  simpa only [affOf_apply, hom_succ] using h.symm

private theorem affOf_scale (c : ℝ) (v : HVec 3) : affOf (c • v) = c • affOf v := by
  apply AffineMap.ext
  intro x
  simp only [affOf_apply, AffineMap.coe_smul, Pi.smul_apply, smul_eq_mul, mul_assoc,
    ← Finset.mul_sum]
  ring

private theorem effect_chart {e : Effect} (he : IsEffectOn (eball 3) e) :
    ∃ c ≥ (0 : ℝ), ∃ v ∈ eball 3, e = (2 * c) • probe v := by
  have h := lor_ehom he
  rcases eq_or_lt_of_le h.1 with hzero | hpos
  · refine ⟨0, le_rfl, 0, ball_zero, ?_⟩
    calc
      e = affOf (ehom e) := (affOf_ehom_effect e).symm
      _ = affOf 0 := congrArg affOf (lor_eq_zero_of_head h hzero.symm)
      _ = (2 * (0 : ℝ)) • probe 0 := by
        apply AffineMap.ext
        intro x
        simp [affOf_apply]
  · obtain ⟨heq,hmem⟩ := lor_eq_smul_hom h hpos
    refine ⟨ehom e 0, hpos.le, _, hmem, ?_⟩
    calc
      e = affOf (ehom e) := (affOf_ehom_effect e).symm
      _ = affOf _ := congrArg affOf heq
      _ = _ := by rw [affOf_scale, probe, smul_smul]; congr 1; ring

private theorem shrink_probe (r : ℝ) (v : Direction) : shrink r (probe v) = probe (r • v) := by
  apply AffineMap.ext
  intro x
  simp only [shrink_apply, probe_apply, Pi.zero_apply, mul_zero, Finset.sum_const_zero,
    add_zero, Pi.smul_apply, smul_eq_mul, mul_assoc, ← Finset.mul_sum]
  ring

/-- Positivity on all joint pairs of actual calibration contrasts extends to their hulls. -/
theorem nonnegative_on_hulls {B : Pairing} {A D : Calibration}
    (h : ∀ v ∈ signed A.directions, ∀ w ∈ signed D.directions, 0 ≤ B (probe v) (probe w))
    {v w : Direction} (hv : v ∈ convexHull ℝ (signed A.directions))
    (hw : w ∈ convexHull ℝ (signed D.directions)) : 0 ≤ B (probe v) (probe w) := by
  have hleft (y : Direction) (hy : y ∈ signed D.directions) : 0 ≤ B (probe v) (probe y) := by
    have hc : Convex ℝ {x | 0 ≤ B (probe x) (probe y)} := by
      intro x hx x' hx' a b ha hb hab
      change 0 ≤ B (probe x) (probe y) at hx
      change 0 ≤ B (probe x') (probe y) at hx'
      show 0 ≤ B (probe (a • x + b • x')) (probe y)
      rw [probe_combo x x' hab]
      simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]
      exact add_nonneg (mul_nonneg ha hx) (mul_nonneg hb hx')
    exact convexHull_min (fun x hx => h x hx y hy) hc hv
  have hc : Convex ℝ {y | 0 ≤ B (probe v) (probe y)} := by
    intro y hy y' hy' a b ha hb hab
    change 0 ≤ B (probe v) (probe y) at hy
    change 0 ≤ B (probe v) (probe y') at hy'
    show 0 ≤ B (probe v) (probe (a • y + b • y'))
    rw [probe_combo y y' hab]
    simp only [map_add, map_smul, smul_eq_mul]
    exact add_nonneg (mul_nonneg ha hy) (mul_nonneg hb hy')
  exact convexHull_min (fun y hy => hleft y hy) hc hw

/-- Both local shrink maps act on the same pairing. -/
def shrunkPairing (B : Pairing) (r s : ℝ) : Pairing where
  toFun e := (B (shrink r e)).comp (shrink s)
  map_add' e f := by
    ext g
    simp only [LinearMap.comp_apply, map_add, LinearMap.add_apply]
  map_smul' c e := by
    ext f
    simp only [LinearMap.comp_apply, map_smul, LinearMap.smul_apply, RingHom.id_apply]

theorem shrunkPairing_apply (B : Pairing) (r s : ℝ) (e f : Effect) :
    shrunkPairing B r s e f = B (shrink r e) (shrink s f) := rfl

theorem shrunkPairing_unit {B : Pairing} (hB : B (unitEff 3) (unitEff 3) = 1) (r s : ℝ) :
    shrunkPairing B r s (unitEff 3) (unitEff 3) = 1 := by
  rw [shrunkPairing_apply, shrink_unit, shrink_unit, hB]

theorem shrunkPairing_nonnegative {B : Pairing} {A D : Calibration}
    (h : ∀ v ∈ signed A.directions, ∀ w ∈ signed D.directions, 0 ≤ B (probe v) (probe w))
    {e f : Effect} (he : IsEffectOn (eball 3) e) (hf : IsEffectOn (eball 3) f) :
    0 ≤ shrunkPairing B A.radius D.radius e f := by
  obtain ⟨a, ha, v, hv, heq⟩ := effect_chart he
  obtain ⟨b, hb, w, hw, hfeq⟩ := effect_chart hf
  simp only [shrunkPairing_apply, heq, hfeq, map_smul, shrink_probe, LinearMap.smul_apply, smul_eq_mul]
  exact mul_nonneg (by positivity) (mul_nonneg (by positivity)
    (nonnegative_on_hulls h (A.covers v hv) (D.covers w hw)))


open OIBridge.CompositeInterface.Model (Carrier modelData basisEff coeff)

def tableOf (B : Pairing) : Carrier 3 3 :=
  fun i j => B (basisEff i) (basisEff j)

private theorem coeff_expansion (e : Effect) : e = ∑ i : Fin 4, coeff e i • basisEff i := by
  rw [Fin.sum_univ_succ, OIBridge.CompositeInterface.Model.coeff_zero]
  exact OIBridge.CompositeInterface.affine_expand e

/-- The one bilinear table has the same product tests in the COMP-1 coordinates. -/
theorem productEffect_pairing (B : Pairing) (e f : Effect) :
    (modelData 3 3).prodEff e f (tableOf B) = B e f := by
  rw [OIBridge.CompositeInterface.Model.modelData_prodEff,
    OIBridge.CompositeInterface.Model.pEff_apply]
  symm
  calc
    B e f = B (∑ i : Fin 4, coeff e i • basisEff i) f :=
      congrArg (fun g => B g f) (coeff_expansion e)
    _ = ∑ i : Fin 4, coeff e i * B (basisEff i) f := by
      simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul]
    _ = ∑ i : Fin 4, coeff e i * B (basisEff i) (∑ j : Fin 4, coeff f j • basisEff j) :=
      congrArg (fun g => ∑ i : Fin 4, coeff e i * B (basisEff i) g) (coeff_expansion f)
    _ = ∑ i : Fin 4, ∑ j : Fin 4, coeff e i * coeff f j * tableOf B i j := by
      simp only [map_sum, map_smul, smul_eq_mul, Finset.mul_sum, tableOf, mul_assoc]

theorem shrunkPairing_maxBody {B : Pairing} {A D : Calibration}
    (hB : B (unitEff 3) (unitEff 3) = 1)
    (h : ∀ v ∈ signed A.directions, ∀ w ∈ signed D.directions, 0 ≤ B (probe v) (probe w)) :
    tableOf (shrunkPairing B A.radius D.radius) ∈ (modelData 3 3).maxBody (eball 3) (eball 3) := by
  constructor
  · rw [productEffect_pairing, shrunkPairing_unit hB]
  · intro e f he hf
    rw [productEffect_pairing]
    exact shrunkPairing_nonnegative h he hf

/-- Total variation of two complete distributions over a finite record space. -/
def tv {J : Type*} [Fintype J] (p q : J → ℝ) : ℝ :=
  (∑ j, |p j - q j|) / 2

theorem tv_of_common_weight {J : Type*} [Fintype J] {p q : J → ℝ} {w : ℝ}
    (hw : w ≤ 1) (hnonneg : ∀ j, 0 ≤ p j) (hp : ∑ j, p j = 1)
    (hq : ∑ j, q j = 1) (hdom : ∀ j, w * p j ≤ q j) :
    tv p q ≤ 1 - w := by
  rw [tv]
  apply (div_le_iff₀ (show (0 : ℝ) < 2 by norm_num)).2
  calc
    ∑ j, |p j - q j| ≤ ∑ j, ((1 - w) * p j + (q j - w * p j)) := by
      apply Finset.sum_le_sum
      intro j _
      have ha : 0 ≤ (1 - w) * p j := mul_nonneg (sub_nonneg.mpr hw) (hnonneg j)
      have hb : 0 ≤ q j - w * p j := sub_nonneg.mpr (hdom j)
      rw [show p j - q j = (1 - w) * p j - (q j - w * p j) by ring]
      simpa only [abs_of_nonneg ha, abs_of_nonneg hb] using abs_sub ((1 - w) * p j) (q j - w * p j)
    _ = (1 - w) * 2 := by
      rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hp, hq]
      ring

/-- A finite menu with a unit sum over all of its record labels. -/
structure LocalMenu (settings outcomes : ℕ) where
  effect : Fin settings → Fin outcomes → Effect
  valid : ∀ x a, IsEffectOn (eball 3) (effect x a)
  complete : ∀ x, ∑ a, effect x a = unitEff 3

def behavior (B : Pairing) {sx sy ma mb : ℕ}
    (A : LocalMenu sx ma) (D : LocalMenu sy mb) (x : Fin sx) (y : Fin sy)
    (ab : Fin ma × Fin mb) : ℝ :=
  B (A.effect x ab.1) (D.effect y ab.2)

theorem behavior_mass {B : Pairing} (hB : B (unitEff 3) (unitEff 3) = 1)
    {sx sy ma mb : ℕ} (A : LocalMenu sx ma) (D : LocalMenu sy mb)
    (x : Fin sx) (y : Fin sy) : ∑ ab, behavior B A D x y ab = 1 := by
  rw [Fintype.sum_prod_type]
  calc
    ∑ a, ∑ b, behavior B A D x y (a,b) =
        ∑ a, B (A.effect x a) (∑ b, D.effect y b) := by simp [behavior, map_sum]
    _ = B (∑ a, A.effect x a) (∑ b, D.effect y b) := by
      simp only [map_sum, LinearMap.sum_apply]
      exact Finset.sum_comm
    _ = 1 := by rw [A.complete x, D.complete y, hB]

theorem behavior_shared_weight {B : Pairing} (hB : B (unitEff 3) (unitEff 3) = 1)
    {sx sy ma mb : ℕ} (A : LocalMenu sx ma) (D : LocalMenu sy mb)
    (x : Fin sx) (y : Fin sy) (hP : ∀ ab, 0 ≤ behavior B A D x y ab)
    {r s : ℝ} (hr : 0 ≤ r) (hr1 : r ≤ 1) (hs : 0 ≤ s) (hs1 : s ≤ 1)
    (ab : Fin ma × Fin mb) :
    (r * s) * behavior B A D x y ab ≤ behavior (shrunkPairing B r s) A D x y ab := by
  let e := A.effect x ab.1
  let f := D.effect y ab.2
  have ha : 0 ≤ B e (unitEff 3) := by
    rw [← D.complete y, map_sum]
    exact Finset.sum_nonneg fun j _ => hP (ab.1, j)
  have hb : 0 ≤ B (unitEff 3) f := by
    rw [← A.complete x, map_sum, LinearMap.sum_apply]
    exact Finset.sum_nonneg fun i _ => hP (i, ab.2)
  let α := (1 - r) * e 0
  let β := (1 - s) * f 0
  have hα : 0 ≤ α := mul_nonneg (sub_nonneg.mpr hr1) (A.valid x ab.1 0 ball_zero).1
  have hβ : 0 ≤ β := mul_nonneg (sub_nonneg.mpr hs1) (D.valid y ab.2 0 ball_zero).1
  change (r * s) * B e f ≤ B (r • e + α • unitEff 3) (s • f + β • unitEff 3)
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, hB, mul_one]
  nlinarith only [mul_nonneg hr (mul_nonneg hβ ha), mul_nonneg hα (mul_nonneg hs hb),
    mul_nonneg hα hβ]

theorem calibrated_behavior_tv {B : Pairing} (hB : B (unitEff 3) (unitEff 3) = 1)
    (C D : Calibration) {sx sy ma mb : ℕ} (A : LocalMenu sx ma) (F : LocalMenu sy mb)
    (hP : ∀ x y ab, 0 ≤ behavior B A F x y ab) (x : Fin sx) (y : Fin sy) :
    tv (behavior B A F x y) (behavior (shrunkPairing B C.radius D.radius) A F x y) ≤
      1 - C.radius * D.radius := by
  have hw : C.radius * D.radius ≤ 1 := calc
    C.radius * D.radius ≤ 1 * D.radius :=
      mul_le_mul_of_nonneg_right C.radius_le_one D.radius_pos.le
    _ ≤ 1 := by simpa only [one_mul] using D.radius_le_one
  exact tv_of_common_weight hw (hP x y) (behavior_mass hB A F x y)
    (behavior_mass (shrunkPairing_unit hB _ _) A F x y)
    (behavior_shared_weight hB A F x y (hP x y) C.radius_pos.le C.radius_le_one
      D.radius_pos.le D.radius_le_one)

theorem centered_pairing_scales (B : Pairing) (r s : ℝ) {e f : Effect}
    (he : e 0 = 0) (hf : f 0 = 0) :
    shrunkPairing B r s e f = (r * s) * B e f := by
  change B (r • e + ((1 - r) * e 0) • unitEff 3)
    (s • f + ((1 - s) * f 0) • unitEff 3) = _
  simp only [he, hf, mul_zero, zero_smul, add_zero, map_smul, LinearMap.smul_apply, smul_eq_mul]
  ring

abbrev LocalMatrix := Matrix (Fin 2) (Fin 2) ℂ
abbrev JointMatrix := Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ


/-- The positive-operator chart of a local affine effect. -/
def localOperator (e : Effect) : LocalMatrix := (2 : ℂ) • EqvK2Schema.tokMat (coeff e)

theorem product_trace (B : Pairing) (e f : Effect) :
    ((B e f : ℝ) : ℂ) =
      Matrix.trace (EqvK2Schema.dict (tableOf B) * tensorOf (localOperator e) (localOperator f)) := by
  have h : B e f = EqvK2Schema.ipW (tableOf B) (tens (coeff e) (coeff f)) := by
    rw [← productEffect_pairing B e f, OIBridge.CompositeInterface.Model.modelData_prodEff,
      OIBridge.CompositeInterface.Model.pEff_apply]
    unfold EqvK2Schema.ipW tens
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [h, EqvK2Schema.ipW_eq_trace, EqvK2Schema.dict_tens]
  simp only [localOperator, EqvK2Block.tensorOf_smul_left, EqvK2Block.tensorOf_smul_right,
    Matrix.mul_smul, Matrix.trace_smul, smul_eq_mul]
  ring

theorem localOperator_unit : localOperator (unitEff 3) = 1 := by
  have h0 : coeff (unitEff 3) 0 = 1 := rfl
  have h1 : coeff (unitEff 3) 1 = 0 := rfl
  have h2 : coeff (unitEff 3) 2 = 0 := rfl
  have h3 : coeff (unitEff 3) 3 = 0 := rfl
  rw [localOperator, EqvK2Converse.tokMat_eq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [h0, h1, h2, h3, Matrix.smul_apply, smul_eq_mul, Matrix.one_apply]

theorem tableOf_trace (B : Pairing) :
    Matrix.trace (EqvK2Schema.dict (tableOf B)) = ((B (unitEff 3) (unitEff 3) : ℝ) : ℂ) := by
  have h := product_trace B (unitEff 3) (unitEff 3)
  have hId : tensorOf (1 : LocalMatrix) 1 = (1 : JointMatrix) := by
    ext ⟨i,k⟩ ⟨j,l⟩
    by_cases h₁ : i = j <;> by_cases h₂ : k = l <;>
      simp [tensorOf_apply, Matrix.one_apply, Prod.ext_iff, h₁, h₂]
  rwa [localOperator_unit, hId, Matrix.mul_one, eq_comm] at h

/-- One shared state and a local POVM per setting reproduce all complete records. -/
def QuantumBehavior {sx sy ma mb : ℕ}
    (P : Fin sx → Fin sy → Fin ma × Fin mb → ℝ) : Prop :=
  ∃ (ρ : JointMatrix) (E : Fin sx → Fin ma → LocalMatrix)
    (F : Fin sy → Fin mb → LocalMatrix),
    ρ.PosSemidef ∧ Matrix.trace ρ = 1 ∧
    (∀ x a, (E x a).PosSemidef) ∧ (∀ y b, (F y b).PosSemidef) ∧
    (∀ x, ∑ a, E x a = 1) ∧ (∀ y, ∑ b, F y b = 1) ∧
    ∀ x y ab, (Matrix.trace (ρ * tensorOf (E x ab.1) (F y ab.2))).re = P x y ab

/-- The bipartite POPT representation theorem expressed in the affine qubit chart.
This proposition is an input to the comparison theorem. -/
def BarnumRepresentation {sx sy ma mb : ℕ} (A : LocalMenu sx ma) (D : LocalMenu sy mb) : Prop :=
  ∀ B : Pairing, B (unitEff 3) (unitEff 3) = 1 →
    (∀ e f : Effect, IsEffectOn (eball 3) e → IsEffectOn (eball 3) f → 0 ≤ B e f) →
    QuantumBehavior (behavior B A D)

/-- Finite calibration gives a single quantum comparison across the entire menu. -/
theorem exists_quantum_comparison {B : Pairing} (hB : B (unitEff 3) (unitEff 3) = 1)
    {C D : Calibration}
    (hcal : ∀ v ∈ signed C.directions, ∀ w ∈ signed D.directions,
      0 ≤ B (probe v) (probe w))
    {sx sy ma mb : ℕ} (A : LocalMenu sx ma) (F : LocalMenu sy mb)
    (hP : ∀ x y ab, 0 ≤ behavior B A F x y ab)
    (hRep : BarnumRepresentation A F) :
    ∃ Q : Fin sx → Fin sy → Fin ma × Fin mb → ℝ, QuantumBehavior Q ∧
      ∀ x y, tv (behavior B A F x y) (Q x y) ≤ 1 - C.radius * D.radius := by
  let B' := shrunkPairing B C.radius D.radius
  exact ⟨behavior B' A F,
    hRep B' (shrunkPairing_unit hB _ _)
      (fun _ _ he hf => shrunkPairing_nonnegative hcal he hf),
    calibrated_behavior_tv hB C D A F hP⟩

end FiniteBellCalibration

#print axioms FiniteBellCalibration.nonnegative_on_hulls
#print axioms FiniteBellCalibration.shrunkPairing_nonnegative
#print axioms FiniteBellCalibration.shrunkPairing_unit
#print axioms FiniteBellCalibration.tv_of_common_weight
#print axioms FiniteBellCalibration.behavior_shared_weight
#print axioms FiniteBellCalibration.centered_pairing_scales
#print axioms FiniteBellCalibration.exists_quantum_comparison
#print axioms FiniteBellCalibration.productEffect_pairing
#print axioms FiniteBellCalibration.shrunkPairing_maxBody
#print axioms FiniteBellCalibration.product_trace
#print axioms FiniteBellCalibration.tableOf_trace
