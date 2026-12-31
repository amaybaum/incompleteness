import Mathlib.Analysis.Fourier.FiniteAbelian.PontryaginDuality
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Tactic.Ring

/-!
# Pointwise cancellation at a marked site

The argument works on an arbitrary additive lattice with a finite discrete abelian
alphabet. The G-QL instance has lattice `Fin d → ℤ` and alphabet `ZMod q × ZMod q`.
Local windows are finite parameters. The only cancellation input concerns the
*uncentered* cylinders against translated finite-word characters.
-/

open MeasureTheory
open scoped ComplexConjugate
noncomputable section
namespace GQLCentered

section Maps

variable {ι A : Type} [AddCommGroup ι] [AddCommGroup A]
  [TopologicalSpace A] [DiscreteTopology A]

def shift (v : ι) : C(ι → A, ι → A) :=
  ⟨fun x i => x (i + v), continuous_pi fun i => continuous_apply (i + v)⟩

variable [DecidableEq ι]

def single (a : A) (i : ι) : A := if i = 0 then a else 0

def kick (a : A) : C(ι → A, ι → A) :=
  ⟨fun x => single a + x, continuous_const.add continuous_id⟩

theorem kick_kick (a b : A) (x : ι → A) :
    kick a (kick b x) = kick (a + b) x := by
  change single a + (single b + x) = single (a + b) + x
  rw [← add_assoc]
  congr 1
  funext i
  by_cases h : i = 0 <;> simp [single, h]

variable [Fintype A]

/-- Uniformly vary the origin, keeping its exterior fixed. -/
def project (f : C(ι → A, ℝ)) : C(ι → A, ℝ) :=
  (Fintype.card A : ℝ)⁻¹ • ∑ a : A, f.comp (kick a)

theorem project_kick (f : C(ι → A, ℝ)) (a : A) (x : ι → A) :
    project f (kick a x) = project f x := by
  simp only [project, ContinuousMap.smul_apply, ContinuousMap.sum_apply,
    ContinuousMap.comp_apply, kick_kick]
  exact congrArg ((Fintype.card A : ℝ)⁻¹ • ·)
    (Equiv.sum_comp (Equiv.addRight a) (fun b => f (kick b x)))

def block (W : Finset ι) (f : C(ι → A, ℝ)) : C(ι → A, ℝ) :=
  ∑ w ∈ W, (f.comp (shift (-w)) - project (f.comp (shift (-w))))

omit [AddCommGroup ι] [AddCommGroup A] [DiscreteTopology A] [DecidableEq ι] in
theorem norm_pre (f : C(ι → A, ℝ)) (s : C(ι → A, ι → A)) :
    ‖f.comp s‖ ≤ ‖f‖ :=
  (ContinuousMap.norm_le _ (norm_nonneg _)).2 fun x => f.norm_coe_le_norm (s x)

theorem norm_project (f : C(ι → A, ℝ)) : ‖project f‖ ≤ ‖f‖ := by
  have h : 0 < (Fintype.card A : ℝ) := by exact_mod_cast Fintype.card_pos
  unfold project
  rw [norm_smul, norm_inv, Real.norm_of_nonneg h.le, inv_mul_le_iff₀ h]
  refine (norm_sum_le _ _).trans ?_
  simpa using Finset.sum_le_sum (s := Finset.univ)
    (fun (a : A) _ => norm_pre f (kick a))

theorem norm_block (W : Finset ι) (f : C(ι → A, ℝ)) :
    ‖block W f‖ ≤ 2 * (W.card * ‖f‖) := by
  have h (w : ι) :
      ‖f.comp (shift (-w)) - project (f.comp (shift (-w)))‖ ≤ ‖f‖ + ‖f‖ :=
    (norm_sub_le _ _).trans (add_le_add (norm_pre _ _) ((norm_project _).trans (norm_pre _ _)))
  refine (norm_sum_le _ _).trans ((Finset.sum_le_sum (fun w (_ : w ∈ W) => h w)).trans ?_)
  rw [Finset.sum_const, nsmul_eq_mul]
  exact le_of_eq (by ring)

theorem summable_blocks (W : ℕ → Finset ι) (f : ℕ → C(ι → A, ℝ))
    (h : Summable fun r => (W r).card * ‖f r‖) :
    Summable fun r => block (W r) (f r) :=
  .of_norm_bounded (h.mul_left 2) (fun r => norm_block (W r) (f r))

end Maps

section Pairing

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X] [BorelSpace X]
  (μ : Measure X) [IsProbabilityMeasure μ]

theorem integrable_test (φ : C(X, ℂ)) (f : C(X, ℝ)) :
    Integrable (fun x => (f x : ℂ) * φ x) μ :=
  ((Complex.continuous_ofReal.comp f.continuous).mul φ.continuous).integrable_of_hasCompactSupport
    (.of_compactSpace _)

/-- Test against a single continuous complex function, real-linear in the density. -/
def test (φ : C(X, ℂ)) : C(X, ℝ) →L[ℝ] ℂ :=
  LinearMap.mkContinuous
    ({ toFun := fun f => ∫ x, (f x : ℂ) * φ x ∂μ
       map_add' := by
         intro f g
         simp only [ContinuousMap.add_apply, Complex.ofReal_add, add_mul]
         exact integral_add (integrable_test μ φ f) (integrable_test μ φ g)
       map_smul' := by
         intro c f
         simp only [ContinuousMap.smul_apply, RingHom.id_apply, smul_eq_mul,
           Complex.ofReal_mul, mul_assoc, Complex.real_smul]
         exact integral_const_mul _ _ } : C(X, ℝ) →ₗ[ℝ] ℂ)
    ‖φ‖ (by
      intro f
      change ‖∫ x, (f x : ℂ) * φ x ∂μ‖ ≤ ‖φ‖ * ‖f‖
      have b (x : X) : ‖(f x : ℂ) * φ x‖ ≤ ‖f‖ * ‖φ‖ := by
        rw [norm_mul, Complex.norm_real, Real.norm_eq_abs]
        exact mul_le_mul (f.norm_coe_le_norm x) (φ.norm_coe_le_norm x)
          (norm_nonneg _) (norm_nonneg _)
      simpa only [probReal_univ, mul_one, mul_comm ‖φ‖] using
        norm_integral_le_of_norm_le_const (μ := μ) (Filter.Eventually.of_forall b))

theorem test_apply (φ : C(X, ℂ)) (f : C(X, ℝ)) :
    test μ φ f = ∫ x, (f x : ℂ) * φ x ∂μ := rfl

variable {μ}

theorem test_pull (φ : C(X, ℂ)) (f : C(X, ℝ)) {s : C(X, X)}
    (h : MeasurePreserving s μ μ) :
    test μ (φ.comp s) (f.comp s) = test μ φ f := by
  have hi := integral_map (μ := μ) h.measurable.aemeasurable
    ((Complex.continuous_ofReal.comp f.continuous).mul φ.continuous).aestronglyMeasurable
  rw [h.map_eq] at hi
  exact hi.symm

end Pairing

section Characters

variable {ι A : Type} [AddCommGroup ι] [AddCommGroup A]
  [TopologicalSpace A] [DiscreteTopology A]

/-- A finite word of coordinates. -/
def word (B : Finset ι) : C(ι → A, B → A) :=
  ⟨fun x i => x i, continuous_pi fun i => continuous_apply i.val⟩

/-- Pull back the conjugate character, with the Fourier sign fixed here. -/
def chi (B : Finset ι) (ψ : AddChar (B → A) ℂ) : C(ι → A, ℂ) :=
  ⟨fun x => conj (ψ (word B x)),
    (continuous_of_discreteTopology (f := fun y => conj (ψ y))).comp (word B).continuous⟩

omit [AddCommGroup ι] in
theorem chi_add (B : Finset ι) (ψ : AddChar (B → A) ℂ) (x y : ι → A) :
    chi B ψ (x+y) = chi B ψ x * chi B ψ y := by
  change conj (ψ (word B x + word B y)) = _
  rw [ψ.map_add_eq_mul, map_mul]
  rfl

variable [DecidableEq ι] [Fintype A]
  [MeasurableSpace (ι → A)] [BorelSpace (ι → A)]
  {μ : Measure (ι → A)} [IsProbabilityMeasure μ]

omit [AddCommGroup A] [DiscreteTopology A] [DecidableEq ι] in
/-- The dual test at a shifted window has argument T_w, with the opposite sign
to the translation of the primal density. -/
theorem test_shift (h : ∀ w : ι, MeasurePreserving (shift w) μ μ)
    (φ : C(ι → A, ℂ)) (f : C(ι → A, ℝ)) (w : ι) :
    test μ φ (f.comp (shift (-w))) = test μ (φ.comp (shift w)) f := by
  have he : (f.comp (shift (-w))).comp (shift w) = f := by
    ext x
    change f (fun i => x (i + -w + w)) = f x
    simp
  rw [← test_pull φ (f.comp (shift (-w))) (h w), he]

theorem kick_weight (h : ∀ a : A, MeasurePreserving (kick a) μ μ)
    (B : Finset ι) (ψ : AddChar (B → A) ℂ) (f : C(ι → A, ℝ)) (a : A) :
    test μ (chi B ψ) f = chi B ψ (single a) * test μ (chi B ψ) (f.comp (kick a)) := by
  rw [← test_pull (chi B ψ) f (h a), test_apply, test_apply, ← integral_const_mul]
  apply integral_congr_ae
  apply Filter.Eventually.of_forall
  intro x
  dsimp only [ContinuousMap.comp_apply]
  change _ * chi B ψ (single a + x) = _
  rw [chi_add, mul_left_comm]


theorem test_project_trivial (h : ∀ a : A, MeasurePreserving (kick a) μ μ)
    (B : Finset ι) (ψ : AddChar (B → A) ℂ)
    (ht : ∀ a, chi B ψ (single a) = 1) (f : C(ι → A, ℝ)) :
    test μ (chi B ψ) (project f) = test μ (chi B ψ) f := by
  have he (a : A) : test μ (chi B ψ) (f.comp (kick a)) = test μ (chi B ψ) f := by
    simpa only [ht a, one_mul] using (kick_weight h B ψ f a).symm
  have hA : (Fintype.card A : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  unfold project
  rw [map_smul, map_sum]
  simp only [he, Finset.sum_const, Finset.card_univ]
  rw [← Nat.cast_smul_eq_nsmul ℝ, smul_smul, inv_mul_cancel₀ hA, one_smul]

theorem test_project_nontrivial (h : ∀ a : A, MeasurePreserving (kick a) μ μ)
    (B : Finset ι) (ψ : AddChar (B → A) ℂ)
    (ht : ∃ a, chi B ψ (single a) ≠ 1) (f : C(ι → A, ℝ)) :
    test μ (chi B ψ) (project f) = 0 := by
  obtain ⟨a, ha⟩ := ht
  have he : (project f).comp (kick a) = project f :=
    ContinuousMap.ext (project_kick f a)
  have hh := kick_weight h B ψ (project f) a
  rw [he] at hh
  exact (mul_eq_zero.mp (show (chi B ψ (single a) - 1) *
    test μ (chi B ψ) (project f) = 0 by rw [sub_mul, one_mul, ← hh, sub_self])).resolve_left
      (sub_ne_zero.mpr ha)

/-- Input for each marked test separately. There is no sum over character classes. -/
def MarkedCancellation (μ : Measure (ι → A)) (W : ℕ → Finset ι)
    (f : ℕ → C(ι → A, ℝ)) : Prop :=
  ∀ (B : Finset ι) (ψ : AddChar (B → A) ℂ), (∃ a, chi B ψ (single a) ≠ 1) →
    HasSum (fun r => ∑ w ∈ W r,
      ∫ x, (f r x : ℂ) * chi B ψ (shift w x) ∂μ) 0

/-- Every finite-word character annihilates the sum of centered blocks. -/
theorem character_zero (W : ℕ → Finset ι) (f : ℕ → C(ι → A, ℝ))
    (hW : Summable fun r => (W r).card * ‖f r‖)
    (hk : ∀ a : A, MeasurePreserving (kick a) μ μ)
    (hs : ∀ v : ι, MeasurePreserving (shift v) μ μ)
    (hc : MarkedCancellation μ W f) (B : Finset ι) (ψ : AddChar (B → A) ℂ) :
    test μ (chi B ψ) (∑' r, block (W r) (f r)) = 0 := by
  apply ((test μ (chi B ψ)).hasSum (summable_blocks W f hW).hasSum).unique
  by_cases ht : ∀ a, chi B ψ (single a) = 1
  · simp only [block, map_sum, map_sub, test_project_trivial hk B ψ ht, sub_self,
      Finset.sum_const_zero]
    exact hasSum_zero
  · have hn := not_forall.mp ht
    simp only [block, map_sum, map_sub, test_project_nontrivial hk B ψ hn, sub_zero,
      test_shift hs]
    exact hc B ψ hn

end Characters

section Cylinders

variable {ι A : Type}

/-- Equality on the indicated coordinates suffices to determine the value. -/
def LocalOn (B : Finset ι) (f : (ι → A) → ℝ) : Prop :=
  ∀ x y, (∀ i ∈ B, x i = y i) → f x = f y

variable [AddCommGroup ι] [DecidableEq ι] [AddCommGroup A] [Fintype A]
  [TopologicalSpace A] [DiscreteTopology A]

theorem block_local (W : Finset ι) (f : C(ι → A, ℝ)) (hf : LocalOn W f) :
    LocalOn (W.biUnion fun w => W.image (fun i => i + -w)) (block W f) := by
  intro x y hxy
  simp only [block, ContinuousMap.sum_apply, ContinuousMap.sub_apply]
  refine Finset.sum_congr rfl fun w hw => ?_
  have hw' (i : ι) (hi : i ∈ W) : x (i + -w) = y (i + -w) :=
    hxy _ (Finset.mem_biUnion.mpr ⟨w, hw, Finset.mem_image.mpr ⟨i, hi, rfl⟩⟩)
  apply congrArg₂ (· - ·)
  · exact hf _ _ hw'
  · simp only [project, ContinuousMap.smul_apply, ContinuousMap.sum_apply]
    refine congrArg ((Fintype.card A : ℝ)⁻¹ • ·) (Finset.sum_congr rfl fun a _ => ?_)
    apply hf
    intro i hi
    change single a (i + -w) + x (i + -w) = single a (i + -w) + y (i + -w)
    exact congrArg (_ + ·) (hw' i hi)

variable [MeasurableSpace (ι → A)] [BorelSpace (ι → A)]
  {μ : Measure (ι → A)} [IsProbabilityMeasure μ]

omit [AddCommGroup ι] [DecidableEq ι] in
theorem test_word (G : C(ι → A, ℝ)) (B : Finset ι)
    (hz : ∀ ψ : AddChar (B → A) ℂ, test μ (chi B ψ) G = 0)
    (F : (B → A) → ℂ) :
    (∫ x, (G x : ℂ) * conj (F (word B x)) ∂μ) = 0 := by
  have hi (f : (B → A) → ℂ) :
      Integrable (fun x => (G x : ℂ) * conj (f (word B x))) μ :=
    integrable_test μ
      ⟨_, (continuous_of_discreteTopology (f := fun y => conj (f y))).comp
        (word B).continuous⟩ G
  have hF : F ∈ Submodule.span ℂ (Set.range (AddChar.complexBasis (B → A))) := by
    rw [Module.Basis.span_eq]
    trivial
  induction hF using Submodule.span_induction with
  | mem f h =>
    obtain ⟨ψ, rfl⟩ := h
    rw [AddChar.complexBasis_apply]
    exact hz ψ
  | zero => simp
  | add f g _ _ ihf ihg =>
    simp only [Pi.add_apply, map_add, mul_add]
    rw [integral_add (hi f) (hi g), ihf, ihg, add_zero]
  | smul c f _ ih =>
    simp only [Pi.smul_apply, smul_eq_mul, map_mul]
    simp_rw [mul_left_comm (↑(G _) : ℂ) (conj c)]
    rw [integral_const_mul, ih, mul_zero]

omit [AddCommGroup ι] in
/-- Orthogonality to a finite table, obtained from finite character completeness. -/
theorem orthogonal_local (G f : C(ι → A, ℝ)) (B : Finset ι) (hf : LocalOn B f)
    (hz : ∀ ψ : AddChar (B → A) ℂ, test μ (chi B ψ) G = 0) :
    (∫ x, f x * G x ∂μ) = 0 := by
  let ext (u : B → A) (i : ι) : A := if hi : i ∈ B then u ⟨i,hi⟩ else 0
  let F (u : B → A) : ℂ := f (ext u)
  have he (x : ι → A) : F (word B x) = (f x : ℂ) := by
    have h : f (ext (word B x)) = f x := by
      apply hf
      intro i hi
      simp only [ext, dif_pos hi]
      rfl
    exact congrArg Complex.ofReal h
  have ht := test_word G B hz F
  apply Complex.ofReal_injective
  rw [← integral_complex_ofReal, Complex.ofReal_zero]
  simpa only [he, Complex.conj_ofReal, Complex.ofReal_mul, mul_comm (↑(G _) : ℂ)]
    using ht

end Cylinders

section Conclusion

variable {ι A : Type} [AddCommGroup ι] [DecidableEq ι] [AddCommGroup A] [Fintype A]
  [TopologicalSpace A] [DiscreteTopology A]
  [MeasurableSpace (ι → A)] [BorelSpace (ι → A)]
  {μ : Measure (ι → A)} [IsProbabilityMeasure μ] [Measure.IsOpenPosMeasure μ]

/-- Test the sum G against its own blocks, then pass to G².
Full support upgrades the conclusion to all configurations. -/
theorem centered_one_site_eq_zero (W : ℕ → Finset ι) (f : ℕ → C(ι → A, ℝ))
    (hloc : ∀ r, LocalOn (W r) (f r))
    (hW : Summable fun r => (W r).card * ‖f r‖)
    (hk : ∀ a : A, MeasurePreserving (kick a) μ μ)
    (hs : ∀ v : ι, MeasurePreserving (shift v) μ μ)
    (hc : MarkedCancellation μ W f) :
    (∑' r, block (W r) (f r)) = 0 := by
  let G := ∑' r, block (W r) (f r)
  let φ : C(ι → A, ℂ) := ⟨fun x => G x, Complex.continuous_ofReal.comp G.continuous⟩
  have hz (r : ℕ) : test μ φ (block (W r) (f r)) = 0 := by
    have h := orthogonal_local G _ _ (block_local (W r) (f r) (hloc r))
      (character_zero W f hW hk hs hc _)
    change (∫ x, (↑(block (W r) (f r) x) : ℂ) * ↑(G x) ∂μ) = 0
    simp_rw [← Complex.ofReal_mul]
    rw [integral_complex_ofReal, h, Complex.ofReal_zero]
  have hzero : test μ φ G = 0 := by
    apply ((test μ φ).hasSum (summable_blocks W f hW).hasSum).unique
    simp only [hz]
    exact hasSum_zero
  have hsq : (∫ x, G x * G x ∂μ) = 0 := by
    change (∫ x, (G x : ℂ) * ↑(G x) ∂μ) = 0 at hzero
    simp_rw [← Complex.ofReal_mul] at hzero
    rw [integral_complex_ofReal, Complex.ofReal_eq_zero] at hzero
    exact hzero
  change G = 0
  ext x
  change G x = 0
  by_contra hn
  have cont : Continuous (fun y => G y * G y) := G.continuous.mul G.continuous
  have hi : Integrable (fun y => G y * G y) μ :=
    cont.integrable_of_hasCompactSupport (.of_compactSpace _)
  have hpos := integral_pos_of_integrable_nonneg_nonzero cont hi
    (fun y => mul_self_nonneg (G y)) (x := x) (mul_ne_zero hn hn)
  exact (ne_of_gt hpos) hsq

/-- For any two exteriors identical off zero, the total response of all
windows meeting zero converges to zero. This uses actual density differences. -/
theorem one_site_change (W : ℕ → Finset ι) (f : ℕ → C(ι → A, ℝ))
    (hloc : ∀ r, LocalOn (W r) (f r))
    (hW : Summable fun r => (W r).card * ‖f r‖)
    (hk : ∀ a : A, MeasurePreserving (kick a) μ μ)
    (hs : ∀ v : ι, MeasurePreserving (shift v) μ μ)
    (hc : MarkedCancellation μ W f) (x y : ι → A) (hxy : ∀ i, i ≠ 0 → x i = y i) :
    HasSum (fun r => ∑ w ∈ W r, (f r (shift (-w) x) - f r (shift (-w) y))) 0 := by
  have h : HasSum (fun r => block (W r) (f r)) 0 :=
    (centered_one_site_eq_zero W f hloc hW hk hs hc) ▸ (summable_blocks W f hW).hasSum
  have k : kick (x 0 - y 0) y = x := by
    funext i
    change single (x 0 - y 0) i + y i = x i
    by_cases hi : i = 0
    · simp [single, hi]
    · simp [single, hi, hxy i hi]
  have he (g : C(ι → A, ℝ)) : project g x = project g y := by
    rw [← k, project_kick]
  have ev (z : ι → A) : HasSum (fun r => block (W r) (f r) z) 0 :=
    (ContinuousMap.evalCLM ℝ z).hasSum h
  have hdiff := (ev x).sub (ev y)
  simpa only [block, ContinuousMap.sum_apply, ← Finset.sum_sub_distrib,
    ContinuousMap.sub_apply, he, sub_sub_sub_cancel_right, ContinuousMap.comp_apply,
    sub_zero] using hdiff

end Conclusion

section Lattice

/-- The paper windows, including the single-site window at radius zero. -/
def cube (d r : ℕ) : Finset (Fin d → ℤ) :=
  Fintype.piFinset fun _ => Finset.Icc (0 : ℤ) (r : ℤ)

theorem cube_card (d r : ℕ) : (cube d r).card = (r + 1)^d := by
  simp [cube, Fintype.card_piFinset, Int.card_Icc]

local instance zTop (q : ℕ) : TopologicalSpace (ZMod q) := ⊥
local instance zDisc (q : ℕ) : DiscreteTopology (ZMod q) := ⟨rfl⟩

/-- Two finite symbols at each site. No primality assumption. -/
abbrev Lattice (d q : ℕ) := (Fin d → ℤ) → ZMod q × ZMod q

/-- Concrete cubic-window specialization under the paper's weighted bound.
The invariant full-support probability and the raw marked identity remain inputs. -/
theorem lattice_centered (d q : ℕ) [NeZero q]
    [MeasurableSpace (Lattice d q)] [BorelSpace (Lattice d q)]
    {μ : Measure (Lattice d q)} [IsProbabilityMeasure μ] [Measure.IsOpenPosMeasure μ]
    (f : ℕ → C(Lattice d q, ℝ))
    (hloc : ∀ r, LocalOn (cube d r) (f r))
    (hW : Summable fun r : ℕ => (2 * (r : ℝ) + 3)^d * ‖f r‖)
    (hk : ∀ a : ZMod q × ZMod q, MeasurePreserving (kick a) μ μ)
    (hs : ∀ v : Fin d → ℤ, MeasurePreserving (shift v) μ μ)
    (hc : MarkedCancellation μ (cube d) f) :
    Summable (fun r => block (cube d r) (f r)) ∧
      (∑' r, block (cube d r) (f r)) = 0 := by
  have hsumm : Summable fun r => (cube d r).card * ‖f r‖ := by
    refine Summable.of_nonneg_of_le (fun r => mul_nonneg (Nat.cast_nonneg _) (norm_nonneg _))
      (fun r => ?_) hW
    apply mul_le_mul_of_nonneg_right _ (norm_nonneg _)
    rw [cube_card, Nat.cast_pow, Nat.cast_add, Nat.cast_one]
    apply pow_le_pow_left₀ (by positivity)
    rw [two_mul, add_assoc]
    exact add_le_add_right (by have h := Nat.cast_nonneg (α := ℝ) r; linarith) _
  exact ⟨summable_blocks _ _ hsumm, centered_one_site_eq_zero _ _ hloc hsumm hk hs hc⟩

end Lattice
end GQLCentered

#print axioms GQLCentered.summable_blocks
#print axioms GQLCentered.character_zero
#print axioms GQLCentered.orthogonal_local
#print axioms GQLCentered.centered_one_site_eq_zero
#print axioms GQLCentered.one_site_change
#print axioms GQLCentered.lattice_centered
