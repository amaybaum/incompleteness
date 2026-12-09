/-
  ClassicalComposition.lean — COMPOSE-868, targets T1a–T1e and T4: a simplex factor fixes, given the
  product data, the body of every composite of the weak composite interface (COMP-1,
  `OIBridge.CompositeInterface`): it is the minimal body.

  Conditional mathematics on the interface. The interface fields (product data, a convex body
  containing the products, product-test validity, normalization and, where stated, local
  tomography) are premises; nothing here supplies them from an OI construction.

    T1a  `exists_lhv_of_simplex`: every state of every pre-composite with second factor
         `simplex N` reproduces, on all product tests, a mixture of products of states of the
         first factor with the vertices of the simplex. Local tomography is not used.
    T1b  `body_eq_minBody_of_simplex`: with local tomography, the body is the minimal body.
    T1c  `minBody_eq_maxBody_of_simplex`: in the coordinate model the minimal and maximal bodies
         coincide.
    T1d  `chsh_le_two_of_simplex`: the CHSH combination of product-test correlations is at most
         two in absolute value at every state of a pre-composite with a simplex factor.
    T1e  the same four statements for every factor `ΩB` with `IsSimplexBody ΩB` (the convex hull of
         an affinely independent finite family), and their mirror images for a first factor with
         `IsSimplexBody ΩA`, through the factor swap `preSwap`.

  The four statements are proved once for a factor carrying barycentric data (`Bary`): affine
  functionals that are effects on the body and expand every affine functional on it in its values
  at finitely many points of the body. The simplex and every `IsSimplexBody` carry such data.

  Correlation convention (T1d). The correlation of two two-outcome tests `e`, `f` at `ω` is defined
  here as the product pairing of their `±1` observables, `P.prodEff (2 • e - 1) (2 • f - 1) ω`
  (`corr`). The interface defines no correlation; this definition is this module's, and its
  relation to the correlations of any OI construction is not asserted.

  T4 (bookkeeping, `robustlyValid_iff`): for compact factor bodies, a joint test of the coordinate
  model is an effect on every composite over the model's product data exactly when it is an effect
  on the maximal body; with a simplex factor, exactly when it is an effect on the minimal body
  (`robustlyValid_iff_minBody_of_simplexBody`, the corollary of T1c).

  Padding control (`padded_body_ne_minBody`): the padded pre-composite over `bitComposite`, which has
  both factors simplices and is not locally tomographic, has a body different from its minimal
  body, so the conclusion of T1b fails without the field `lt`, while T1a applies to it.
-/
import OIBridge.CompositeInterface

namespace OIBridge
namespace Compose868

noncomputable section

open Set KInfFoundations CompositeInterface

section General

variable {dA dB : ℕ} {ΩA : Set (Fin dA → ℝ)} {ΩB : Set (Fin dB → ℝ)} {V : Type}
  [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- A functional vanishing on the second factor body pairs to zero against every effect, at every
state of a pre-composite: it and its negative are effects. -/
theorem prodEff_eq_zero_of_vanish (P : PreComposite ΩA ΩB V) {e : (Fin dA → ℝ) →ᵃ[ℝ] ℝ}
    (he : IsEffectOn ΩA e) {g : (Fin dB → ℝ) →ᵃ[ℝ] ℝ} (hg : ∀ y ∈ ΩB, g y = 0) {ω : V}
    (hω : ω ∈ P.Ω) : P.prodEff e g ω = 0 := by
  have hg1 : IsEffectOn ΩB g := fun y hy => by rw [hg y hy]; exact ⟨le_rfl, zero_le_one⟩
  have hg2 : IsEffectOn ΩB (-g) := fun y hy => by
    rw [AffineMap.coe_neg, Pi.neg_apply, hg y hy, neg_zero]; exact ⟨le_rfl, zero_le_one⟩
  have h1 := (P.prodEff_effect e g he hg1 ω hω).1
  have h2 := (P.prodEff_effect e (-g) he hg2 ω hω).1
  rw [map_neg, AffineMap.coe_neg, Pi.neg_apply] at h2
  linarith

/-- Functionals that agree on the second factor body have equal pairings against effects. -/
theorem prodEff_congr_on (P : PreComposite ΩA ΩB V) {e : (Fin dA → ℝ) →ᵃ[ℝ] ℝ}
    (he : IsEffectOn ΩA e) {f f' : (Fin dB → ℝ) →ᵃ[ℝ] ℝ} (hff : ∀ y ∈ ΩB, f y = f' y) {ω : V}
    (hω : ω ∈ P.Ω) : P.prodEff e f ω = P.prodEff e f' ω := by
  have h := prodEff_eq_zero_of_vanish P he (g := f - f') (fun y hy => by
    rw [AffineMap.coe_sub, Pi.sub_apply, hff y hy, sub_self]) hω
  rw [map_sub, AffineMap.coe_sub, Pi.sub_apply] at h
  linarith

/-- An effect `δ` on the second factor with unit pairing zero pairs to zero with every effect. -/
theorem prodEff_eq_zero_of_unit (P : PreComposite ΩA ΩB V) {e : (Fin dA → ℝ) →ᵃ[ℝ] ℝ}
    (he : IsEffectOn ΩA e) {δ : (Fin dB → ℝ) →ᵃ[ℝ] ℝ} (hδ : IsEffectOn ΩB δ) {ω : V}
    (hω : ω ∈ P.Ω) (h0 : P.prodEff (unitEff dA) δ ω = 0) : P.prodEff e δ ω = 0 := by
  have h1 := (P.prodEff_effect e δ he hδ ω hω).1
  have h2 := (P.prodEff_effect (unitEff dA - e) δ (isEffectOn_unitEff_sub he) hδ ω hω).1
  rw [map_sub, LinearMap.sub_apply, AffineMap.coe_sub, Pi.sub_apply, h0] at h2
  linarith

end General

section Bary

variable {d : ℕ}

/-- A simplex body: the convex hull of an affinely independent finite family of chart points. -/
def IsSimplexBody (Ω : Set (Fin d → ℝ)) : Prop :=
  ∃ (n : ℕ) (v : Fin n → Fin d → ℝ), AffineIndependent ℝ v ∧ Ω = convexHull ℝ (Set.range v)

/-- Barycentric data of a body at the points `w`: affine functionals `lam k`, effects on the body,
in which every affine functional on the body expands with its values at the points `w k`, which lie
in the body. -/
structure Bary (Ω : Set (Fin d → ℝ)) (n : ℕ) (w : Fin n → Fin d → ℝ) where
  lam : Fin n → (Fin d → ℝ) →ᵃ[ℝ] ℝ
  eff : ∀ k, IsEffectOn Ω (lam k)
  expand : ∀ (f : (Fin d → ℝ) →ᵃ[ℝ] ℝ) (y : Fin d → ℝ), y ∈ Ω → f y = ∑ k, f (w k) * lam k y
  mem : ∀ k, w k ∈ Ω

/-- The vertices of the simplex. -/
def vtx {N : ℕ} (k : Fin N) : Fin N → ℝ := Pi.single k 1

theorem vtx_mem_simplex {N : ℕ} (k : Fin N) : vtx k ∈ simplex N := by
  refine ⟨fun i => ?_, by simp [vtx]⟩
  by_cases h : i = k
  · subst h; simp [vtx]
  · simp [vtx, h]

theorem coord_isEffectOn_simplex {N : ℕ} (k : Fin N) : IsEffectOn (simplex N) (coord k) := by
  intro p hp
  rw [coord_apply]
  refine ⟨hp.1 k, ?_⟩
  rw [← hp.2]
  exact Finset.single_le_sum (fun i _ => hp.1 i) (Finset.mem_univ k)

/-- An affine functional on the simplex is the combination of the coordinates weighted by its
vertex values. -/
theorem eq_vertex_expand_on_simplex {N : ℕ} (f : (Fin N → ℝ) →ᵃ[ℝ] ℝ) {y : Fin N → ℝ}
    (hy : y ∈ simplex N) : f y = (∑ k, f (vtx k) • coord k) y := by
  rw [affine_sum_apply, affine_eval f y]
  have hv : ∀ k : Fin N, f (vtx k) = f 0 + f.linear (fun j => if k = j then 1 else 0) := by
    intro k
    rw [affine_eval f (vtx k)]
    congr 1
    rw [Finset.sum_eq_single k]
    · simp [vtx]
    · intro i _ hik
      simp [vtx, hik]
    · intro h; exact absurd (Finset.mem_univ k) h
  simp only [AffineMap.coe_smul, Pi.smul_apply, smul_eq_mul, coord_apply, hv, add_mul,
    Finset.sum_add_distrib, ← Finset.mul_sum, hy.2, mul_one]

/-- The simplex carries barycentric data at its vertices: the coordinate functionals. -/
def simplexBary (N : ℕ) : Bary (simplex N) N vtx where
  lam := coord
  eff := coord_isEffectOn_simplex
  expand f y hy := by
    rw [eq_vertex_expand_on_simplex f hy, affine_sum_apply]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [AffineMap.coe_smul, Pi.smul_apply, smul_eq_mul]
  mem := vtx_mem_simplex

/-- An affinely independent family has affine functionals dual to it: the coordinates of an affine
basis extending it. -/
theorem exists_dual_affine {n : ℕ} {v : Fin n → Fin d → ℝ} (hv : AffineIndependent ℝ v) :
    ∃ lam : Fin n → (Fin d → ℝ) →ᵃ[ℝ] ℝ, ∀ k j, lam k (v j) = if k = j then 1 else 0 := by
  classical
  obtain ⟨t, hst, hind, hspan⟩ := exists_subset_affineIndependent_affineSpan_eq_top hv.range
  let b : AffineBasis t ℝ (Fin d → ℝ) :=
    ⟨fun p => p, hind, by rw [Subtype.range_coe]; exact hspan⟩
  have hvt : ∀ k, v k ∈ t := fun k => hst ⟨k, rfl⟩
  refine ⟨fun k => b.coord ⟨v k, hvt k⟩, fun k j => ?_⟩
  have hb : v j = b ⟨v j, hvt j⟩ := rfl
  rw [hb, b.coord_apply]
  by_cases hkj : k = j
  · subst hkj; simp
  · have : (⟨v k, hvt k⟩ : t) ≠ ⟨v j, hvt j⟩ := fun h =>
      hkj (hv.injective (congrArg Subtype.val h))
    simp [hkj, this]

/-- An affinely independent family carries barycentric data on its convex hull. -/
theorem nonempty_bary {n : ℕ} {v : Fin n → Fin d → ℝ} (hv : AffineIndependent ℝ v) :
    Nonempty (Bary (convexHull ℝ (Set.range v)) n v) := by
  classical
  obtain ⟨lam, hlam⟩ := exists_dual_affine hv
  refine ⟨⟨lam, fun k => ?_, fun f => ?_, fun k => subset_convexHull ℝ _ ⟨k, rfl⟩⟩⟩
  · intro y hy
    have hsub : Set.range v ⊆ lam k ⁻¹' Set.Icc 0 1 := by
      rintro _ ⟨j, rfl⟩
      rw [Set.mem_preimage, hlam k j]
      split_ifs <;> norm_num
    exact convexHull_min hsub ((convex_Icc 0 1).affine_preimage (lam k)) hy
  · intro y hy
    set g : (Fin d → ℝ) →ᵃ[ℝ] ℝ := ∑ k, f (v k) • lam k with hg
    have hgap : ∀ z, g z = ∑ k, f (v k) * lam k z := fun z => by
      rw [hg, affine_sum_apply]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [AffineMap.coe_smul, Pi.smul_apply, smul_eq_mul]
    have hsub : Set.range v ⊆ (f - g) ⁻¹' {0} := by
      rintro _ ⟨j, rfl⟩
      rw [Set.mem_preimage, Set.mem_singleton_iff, AffineMap.coe_sub, Pi.sub_apply, hgap]
      simp [hlam]
    have h := convexHull_min hsub ((convex_singleton 0).affine_preimage (f - g)) hy
    rw [Set.mem_preimage, Set.mem_singleton_iff, AffineMap.coe_sub, Pi.sub_apply, hgap] at h
    linarith

theorem isCompact_of_isSimplexBody {Ω : Set (Fin d → ℝ)} (h : IsSimplexBody Ω) : IsCompact Ω := by
  obtain ⟨n, v, _, rfl⟩ := h
  exact Set.Finite.isCompact_convexHull (𝕜 := ℝ) (Set.finite_range v)

theorem convex_of_isSimplexBody {Ω : Set (Fin d → ℝ)} (h : IsSimplexBody Ω) : Convex ℝ Ω := by
  obtain ⟨n, v, _, rfl⟩ := h
  exact convex_convexHull ℝ _

end Bary

section Second

variable {dA dB : ℕ} {ΩA : Set (Fin dA → ℝ)} {ΩB : Set (Fin dB → ℝ)} {V : Type}
  [NormedAddCommGroup V] [NormedSpace ℝ V] {n : ℕ} {w : Fin n → Fin dB → ℝ}

/-- An affine functional of a convex combination is the combination of its values. -/
theorem affine_apply_sum_smul {W : Type} [NormedAddCommGroup W] [NormedSpace ℝ W] {N : ℕ}
    (g : W →ᵃ[ℝ] ℝ) (p : Fin N → ℝ) (v : Fin N → W) (hp : ∑ k, p k = 1) :
    g (∑ k, p k • v k) = ∑ k, p k * g (v k) := by
  have h : ∀ z, g z = g.linear z + g 0 := fun z => by
    have := congrFun (AffineMap.decomp g) z
    rw [Pi.add_apply] at this
    exact this
  rw [h, map_sum]
  simp only [LinearMap.map_smul, smul_eq_mul]
  have h2 : ∀ k, p k * g (v k) = p k * g.linear (v k) + p k * g 0 := fun k => by
    rw [h (v k), mul_add]
  rw [Finset.sum_congr rfl fun k _ => h2 k, Finset.sum_add_distrib, ← Finset.sum_mul, hp, one_mul]

/-- **T1a, barycentric form.** Local-hidden-variable decomposition for a second factor carrying
barycentric data. No local tomography. -/
theorem exists_lhv_of_bary (b : Bary ΩB n w) (hcA : IsCompact ΩA) (hconvA : Convex ℝ ΩA)
    (P : PreComposite ΩA ΩB V) {ω : V} (hω : ω ∈ P.Ω) :
    ∃ (p : Fin n → ℝ) (x : Fin n → Fin dA → ℝ),
      p ∈ simplex n ∧ (∀ k, x k ∈ ΩA) ∧
      ∀ (e : (Fin dA → ℝ) →ᵃ[ℝ] ℝ) (f : (Fin dB → ℝ) →ᵃ[ℝ] ℝ),
        IsEffectOn ΩA e → IsEffectOn ΩB f →
        P.prodEff e f ω = ∑ k, p k * (e (x k) * f (w k)) := by
  classical
  set p : Fin n → ℝ := fun k => P.prodEff (unitEff dA) (b.lam k) ω with hp
  set x : Fin n → Fin dA → ℝ := fun k =>
    if p k = 0 then P.margA ω else P.condA (b.lam k) ω with hx
  have hcoord : ∀ (e : (Fin dA → ℝ) →ᵃ[ℝ] ℝ), IsEffectOn ΩA e → ∀ k,
      P.prodEff e (b.lam k) ω = p k * e (x k) := by
    intro e he k
    by_cases h0 : p k = 0
    · rw [prodEff_eq_zero_of_unit P he (b.eff k) hω h0, h0, zero_mul]
    · have hne : P.prodEff (unitEff dA) (b.lam k) ω ≠ 0 := h0
      simp only [hx, h0, if_false]
      rw [P.toProductData.eff_condA (b.lam k) hne e]
      show _ = P.prodEff (unitEff dA) (b.lam k) ω * _
      field_simp
  have hexp : ∀ (e : (Fin dA → ℝ) →ᵃ[ℝ] ℝ), IsEffectOn ΩA e → ∀ f : (Fin dB → ℝ) →ᵃ[ℝ] ℝ,
      P.prodEff e f ω = ∑ k, f (w k) * P.prodEff e (b.lam k) ω := by
    intro e he f
    have hf : ∀ y ∈ ΩB, f y = (∑ k, f (w k) • b.lam k) y := fun y hy => by
      rw [b.expand f y hy, affine_sum_apply]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [AffineMap.coe_smul, Pi.smul_apply, smul_eq_mul]
    rw [prodEff_congr_on P he hf hω, map_sum, affine_sum_apply]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [LinearMap.map_smul, AffineMap.coe_smul, Pi.smul_apply, smul_eq_mul]
  refine ⟨p, x, ⟨fun k => (P.prodEff_effect _ _ (isEffectOn_unitEff ΩA)
      (b.eff k) ω hω).1, ?_⟩, fun k => ?_, fun e f he _ => ?_⟩
  · have h1 := P.prodEff_unit ω hω
    rw [hexp _ (isEffectOn_unitEff ΩA)] at h1
    simpa only [unitEff_apply, one_mul] using h1
  · by_cases h0 : p k = 0
    · simp only [hx, h0, if_true]
      exact P.margA_mem hcA hconvA hω
    · simp only [hx, h0, if_false]
      exact P.condA_mem hcA hconvA (b.eff k) hω h0
  · rw [hexp e he f]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [hcoord e he k]
    ring

/-- **T1b, barycentric form.** With local tomography, the body is the minimal body. -/
theorem body_eq_minBody_of_bary (b : Bary ΩB n w) (hcA : IsCompact ΩA) (hconvA : Convex ℝ ΩA)
    (C : Composite ΩA ΩB V) : C.Ω = C.toProductData.minBody ΩA ΩB := by
  refine Set.Subset.antisymm (fun ω hω => ?_) C.toPreComposite.minBody_subset
  obtain ⟨p, x, hp, hx, hL⟩ := exists_lhv_of_bary b hcA hconvA C.toPreComposite hω
  set ω' : V := ∑ k, p k • C.prodState (x k) (w k) with hω'
  have hmin : ω' ∈ C.toProductData.minBody ΩA ΩB :=
    (convex_convexHull ℝ _).sum_mem (fun k _ => hp.1 k) hp.2 fun k _ =>
      subset_convexHull ℝ _ (Set.mem_image2_of_mem (hx k) (b.mem k))
  have hmem : ω' ∈ C.Ω := C.toPreComposite.minBody_subset hmin
  have := C.lt ω hω ω' hmem fun e f he hf => by
    rw [hL e f he hf, hω', affine_apply_sum_smul _ p _ hp.2]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [C.prodEff_apply]
  rw [this]
  exact hmin

/-- The CHSH bound for numbers in `[-1, 1]`. -/
theorem chsh_pointwise {a₀ a₁ b₀ b₁ : ℝ} (ha₀ : |a₀| ≤ 1) (ha₁ : |a₁| ≤ 1) (hb₀ : |b₀| ≤ 1)
    (hb₁ : |b₁| ≤ 1) : |a₀ * b₀ + a₀ * b₁ + a₁ * b₀ - a₁ * b₁| ≤ 2 := by
  have h : a₀ * b₀ + a₀ * b₁ + a₁ * b₀ - a₁ * b₁ = a₀ * (b₀ + b₁) + a₁ * (b₀ - b₁) := by ring
  rw [h]
  calc |a₀ * (b₀ + b₁) + a₁ * (b₀ - b₁)|
      ≤ |a₀ * (b₀ + b₁)| + |a₁ * (b₀ - b₁)| := abs_add_le _ _
    _ = |a₀| * |b₀ + b₁| + |a₁| * |b₀ - b₁| := by rw [abs_mul, abs_mul]
    _ ≤ 1 * |b₀ + b₁| + 1 * |b₀ - b₁| :=
        add_le_add (mul_le_mul_of_nonneg_right ha₀ (abs_nonneg _))
          (mul_le_mul_of_nonneg_right ha₁ (abs_nonneg _))
    _ ≤ 2 := by
        rw [one_mul, one_mul]
        rw [abs_le] at hb₀ hb₁
        rcases abs_cases (b₀ + b₁) with ⟨h1, _⟩ | ⟨h1, _⟩ <;>
          rcases abs_cases (b₀ - b₁) with ⟨h2, _⟩ | ⟨h2, _⟩ <;>
          rw [h1, h2] <;> linarith [hb₀.1, hb₀.2, hb₁.1, hb₁.2]

/-- The correlation of two two-outcome tests: the pairing of their `±1` observables. This is the
module's definition (see the module docstring); the interface defines no correlation. -/
def corr (P : PreComposite ΩA ΩB V) (e : (Fin dA → ℝ) →ᵃ[ℝ] ℝ)
    (f : (Fin dB → ℝ) →ᵃ[ℝ] ℝ) (ω : V) : ℝ :=
  P.prodEff ((2 : ℝ) • e - unitEff dA) ((2 : ℝ) • f - unitEff dB) ω

/-- The correlation is the outcome-weighted sum of the four joint outcome probabilities. -/
theorem corr_eq_outcomes (P : PreComposite ΩA ΩB V) (e : (Fin dA → ℝ) →ᵃ[ℝ] ℝ)
    (f : (Fin dB → ℝ) →ᵃ[ℝ] ℝ) (ω : V) :
    corr P e f ω = P.prodEff e f ω + P.prodEff (unitEff dA - e) (unitEff dB - f) ω
      - P.prodEff e (unitEff dB - f) ω - P.prodEff (unitEff dA - e) f ω := by
  simp only [corr, map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply,
      AffineMap.coe_sub, AffineMap.coe_smul, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  ring

/-- **T1d, barycentric form.** CHSH for a pre-composite whose second factor carries barycentric
data. No local tomography. -/
theorem chsh_le_two_of_bary (b : Bary ΩB n w) (hcA : IsCompact ΩA) (hconvA : Convex ℝ ΩA)
    (P : PreComposite ΩA ΩB V) {ω : V} (hω : ω ∈ P.Ω)
    (e : Fin 2 → (Fin dA → ℝ) →ᵃ[ℝ] ℝ) (f : Fin 2 → (Fin dB → ℝ) →ᵃ[ℝ] ℝ)
    (he : ∀ i, IsEffectOn ΩA (e i)) (hf : ∀ j, IsEffectOn ΩB (f j)) :
    |corr P (e 0) (f 0) ω + corr P (e 0) (f 1) ω + corr P (e 1) (f 0) ω -
      corr P (e 1) (f 1) ω| ≤ 2 := by
  obtain ⟨p, x, hp, hx, hL⟩ := exists_lhv_of_bary b hcA hconvA P hω
  have hcorr : ∀ i j, corr P (e i) (f j) ω =
      ∑ k, p k * ((2 * e i (x k) - 1) * (2 * f j (w k) - 1)) := by
    intro i j
    have h1 := hL (e i) (f j) (he i) (hf j)
    have h2 := hL (e i) (unitEff dB) (he i) (isEffectOn_unitEff _)
    have h3 := hL (unitEff dA) (f j) (isEffectOn_unitEff _) (hf j)
    have h4 := hL (unitEff dA) (unitEff dB) (isEffectOn_unitEff _) (isEffectOn_unitEff _)
    simp only [corr, map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply,
      AffineMap.coe_sub, AffineMap.coe_smul, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
    rw [h1, h2, h3, h4]
    simp only [unitEff_apply, Finset.mul_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    ring
  rw [hcorr, hcorr, hcorr, hcorr, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib,
    ← Finset.sum_sub_distrib]
  have hbd : ∀ {d' : ℕ} {Ω' : Set (Fin d' → ℝ)} (g : (Fin d' → ℝ) →ᵃ[ℝ] ℝ) (y : Fin d' → ℝ),
      IsEffectOn Ω' g → y ∈ Ω' → |2 * g y - 1| ≤ 1 := fun g y hg hy => by
    rw [abs_le]; constructor <;> linarith [(hg y hy).1, (hg y hy).2]
  calc |∑ k, (p k * ((2 * e 0 (x k) - 1) * (2 * f 0 (w k) - 1)) +
          p k * ((2 * e 0 (x k) - 1) * (2 * f 1 (w k) - 1)) +
          p k * ((2 * e 1 (x k) - 1) * (2 * f 0 (w k) - 1)) -
          p k * ((2 * e 1 (x k) - 1) * (2 * f 1 (w k) - 1)))|
      ≤ ∑ k, |p k * ((2 * e 0 (x k) - 1) * (2 * f 0 (w k) - 1) +
          (2 * e 0 (x k) - 1) * (2 * f 1 (w k) - 1) +
          (2 * e 1 (x k) - 1) * (2 * f 0 (w k) - 1) -
          (2 * e 1 (x k) - 1) * (2 * f 1 (w k) - 1))| := by
        refine (Finset.abs_sum_le_sum_abs _ _).trans (le_of_eq (Finset.sum_congr rfl fun k _ => ?_))
        congr 1
        ring
    _ ≤ ∑ k, p k * 2 := by
        refine Finset.sum_le_sum fun k _ => ?_
        rw [abs_mul, abs_of_nonneg (hp.1 k)]
        exact mul_le_mul_of_nonneg_left (chsh_pointwise (hbd _ _ (he 0) (hx k))
          (hbd _ _ (he 1) (hx k)) (hbd _ _ (hf 0) (b.mem k)) (hbd _ _ (hf 1) (b.mem k))) (hp.1 k)
    _ = 2 := by rw [← Finset.sum_mul, hp.2, one_mul]

end Second

section Simplex

variable {dA N : ℕ} {ΩA : Set (Fin dA → ℝ)} {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- **T1a.** Local-hidden-variable decomposition for a simplex factor. No local tomography. -/
theorem exists_lhv_of_simplex (hcA : IsCompact ΩA) (hconvA : Convex ℝ ΩA)
    (P : PreComposite ΩA (simplex N) V) {ω : V} (hω : ω ∈ P.Ω) :
    ∃ (p : Fin N → ℝ) (x : Fin N → Fin dA → ℝ),
      p ∈ simplex N ∧ (∀ k, x k ∈ ΩA) ∧
      ∀ (e : (Fin dA → ℝ) →ᵃ[ℝ] ℝ) (f : (Fin N → ℝ) →ᵃ[ℝ] ℝ),
        IsEffectOn ΩA e → IsEffectOn (simplex N) f →
        P.prodEff e f ω = ∑ k, p k * (e (x k) * f (Pi.single k 1)) :=
  exists_lhv_of_bary (simplexBary N) hcA hconvA P hω

/-- **T1b.** With local tomography, a composite with a simplex factor has the minimal body. -/
theorem body_eq_minBody_of_simplex (hcA : IsCompact ΩA) (hconvA : Convex ℝ ΩA)
    (C : Composite ΩA (simplex N) V) :
    C.Ω = C.toProductData.minBody ΩA (simplex N) :=
  body_eq_minBody_of_bary (simplexBary N) hcA hconvA C

/-- **T1c.** In the coordinate model with a simplex factor, the minimal and maximal bodies
coincide. -/
theorem minBody_eq_maxBody_of_simplex (hcA : IsCompact ΩA) (hconvA : Convex ℝ ΩA) :
    (Model.modelData dA N).minBody ΩA (simplex N) =
      (Model.modelData dA N).maxBody ΩA (simplex N) :=
  (body_eq_minBody_of_simplex hcA hconvA (Model.maxComposite hcA (simplex_isCompact N))).symm

/-- **T1d.** CHSH for a pre-composite with a simplex factor. No local tomography. -/
theorem chsh_le_two_of_simplex (hcA : IsCompact ΩA) (hconvA : Convex ℝ ΩA)
    (P : PreComposite ΩA (simplex N) V) {ω : V} (hω : ω ∈ P.Ω)
    (e : Fin 2 → (Fin dA → ℝ) →ᵃ[ℝ] ℝ) (f : Fin 2 → (Fin N → ℝ) →ᵃ[ℝ] ℝ)
    (he : ∀ i, IsEffectOn ΩA (e i)) (hf : ∀ j, IsEffectOn (simplex N) (f j)) :
    |corr P (e 0) (f 0) ω + corr P (e 0) (f 1) ω + corr P (e 1) (f 0) ω -
      corr P (e 1) (f 1) ω| ≤ 2 :=
  chsh_le_two_of_bary (simplexBary N) hcA hconvA P hω e f he hf

end Simplex

section SimplexBody

variable {dA dB : ℕ} {ΩA : Set (Fin dA → ℝ)} {ΩB : Set (Fin dB → ℝ)} {V : Type}
  [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- **T1e (T1a, second factor).** For the convex hull of an affinely independent family `v` as
second factor, every state reproduces on product tests a mixture of products of states of the first
factor with the points `v k`. No local tomography. -/
theorem exists_lhv_of_simplexBody {n : ℕ} {v : Fin n → Fin dB → ℝ} (hv : AffineIndependent ℝ v)
    (hcA : IsCompact ΩA) (hconvA : Convex ℝ ΩA)
    (P : PreComposite ΩA (convexHull ℝ (Set.range v)) V) {ω : V} (hω : ω ∈ P.Ω) :
    ∃ (p : Fin n → ℝ) (x : Fin n → Fin dA → ℝ),
      p ∈ simplex n ∧ (∀ k, x k ∈ ΩA) ∧
      ∀ (e : (Fin dA → ℝ) →ᵃ[ℝ] ℝ) (f : (Fin dB → ℝ) →ᵃ[ℝ] ℝ),
        IsEffectOn ΩA e → IsEffectOn (convexHull ℝ (Set.range v)) f →
        P.prodEff e f ω = ∑ k, p k * (e (x k) * f (v k)) :=
  exists_lhv_of_bary (nonempty_bary hv).some hcA hconvA P hω

/-- **T1e (T1b, second factor).** -/
theorem body_eq_minBody_of_simplexBody (hB : IsSimplexBody ΩB) (hcA : IsCompact ΩA)
    (hconvA : Convex ℝ ΩA) (C : Composite ΩA ΩB V) :
    C.Ω = C.toProductData.minBody ΩA ΩB := by
  obtain ⟨n, v, hv, rfl⟩ := hB
  exact body_eq_minBody_of_bary (nonempty_bary hv).some hcA hconvA C

/-- **T1e (T1c, second factor).** -/
theorem minBody_eq_maxBody_of_simplexBody (hB : IsSimplexBody ΩB) (hcA : IsCompact ΩA)
    (hconvA : Convex ℝ ΩA) :
    (Model.modelData dA dB).minBody ΩA ΩB = (Model.modelData dA dB).maxBody ΩA ΩB :=
  (body_eq_minBody_of_simplexBody hB hcA hconvA
    (Model.maxComposite hcA (isCompact_of_isSimplexBody hB))).symm

/-- **T1e (T1d, second factor).** -/
theorem chsh_le_two_of_simplexBody (hB : IsSimplexBody ΩB) (hcA : IsCompact ΩA)
    (hconvA : Convex ℝ ΩA) (P : PreComposite ΩA ΩB V) {ω : V} (hω : ω ∈ P.Ω)
    (e : Fin 2 → (Fin dA → ℝ) →ᵃ[ℝ] ℝ) (f : Fin 2 → (Fin dB → ℝ) →ᵃ[ℝ] ℝ)
    (he : ∀ i, IsEffectOn ΩA (e i)) (hf : ∀ j, IsEffectOn ΩB (f j)) :
    |corr P (e 0) (f 0) ω + corr P (e 0) (f 1) ω + corr P (e 1) (f 0) ω -
      corr P (e 1) (f 1) ω| ≤ 2 := by
  obtain ⟨n, v, hv, rfl⟩ := hB
  exact chsh_le_two_of_bary (nonempty_bary hv).some hcA hconvA P hω e f he hf

end SimplexBody

section Swap

variable {dA dB : ℕ} {ΩA : Set (Fin dA → ℝ)} {ΩB : Set (Fin dB → ℝ)} {V : Type}
  [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- The factor swap of a pre-composite: the same carrier and body, with the factors exchanged in the
product states and the product pairing. -/
def preSwap (P : PreComposite ΩA ΩB V) : PreComposite ΩB ΩA V where
  prodState y x := P.prodState x y
  prodState_combo_left y y' x a b hab := P.prodState_combo_right x y y' a b hab
  prodState_combo_right y x x' a b hab := P.prodState_combo_left x x' y a b hab
  prodEff := P.prodEff.flip
  prodEff_apply f e y x := by rw [LinearMap.flip_apply, P.prodEff_apply, mul_comm]
  Ω := P.Ω
  convex := P.convex
  prod_mem y hy x hx := P.prod_mem x hx y hy
  prodEff_effect f e hf he := P.prodEff_effect e f he hf
  prodEff_unit := P.prodEff_unit

theorem preSwap_prodEff (P : PreComposite ΩA ΩB V) (f : (Fin dB → ℝ) →ᵃ[ℝ] ℝ)
    (e : (Fin dA → ℝ) →ᵃ[ℝ] ℝ) : (preSwap P).prodEff f e = P.prodEff e f := rfl

theorem preSwap_minBody (P : PreComposite ΩA ΩB V) :
    (preSwap P).toProductData.minBody ΩB ΩA = P.toProductData.minBody ΩA ΩB := by
  simp only [ProductData.minBody]
  congr 1
  exact Set.image2_swap _ _ _

/-- The factor swap of a composite. -/
def compSwap (C : Composite ΩA ΩB V) : Composite ΩB ΩA V where
  toPreComposite := preSwap C.toPreComposite
  lt ω hω ω' hω' H := C.lt ω hω ω' hω' fun e f he hf => H f e hf he

/-- **T1e (T1a, first factor).** -/
theorem exists_lhv_of_simplexBody_left {n : ℕ} {v : Fin n → Fin dA → ℝ}
    (hv : AffineIndependent ℝ v) (hcB : IsCompact ΩB) (hconvB : Convex ℝ ΩB)
    (P : PreComposite (convexHull ℝ (Set.range v)) ΩB V) {ω : V} (hω : ω ∈ P.Ω) :
    ∃ (p : Fin n → ℝ) (y : Fin n → Fin dB → ℝ),
      p ∈ simplex n ∧ (∀ k, y k ∈ ΩB) ∧
      ∀ (e : (Fin dA → ℝ) →ᵃ[ℝ] ℝ) (f : (Fin dB → ℝ) →ᵃ[ℝ] ℝ),
        IsEffectOn (convexHull ℝ (Set.range v)) e → IsEffectOn ΩB f →
        P.prodEff e f ω = ∑ k, p k * (e (v k) * f (y k)) := by
  obtain ⟨p, y, hp, hy, hL⟩ := exists_lhv_of_simplexBody hv hcB hconvB (preSwap P) (ω := ω) hω
  refine ⟨p, y, hp, hy, fun e f he hf => ?_⟩
  rw [← preSwap_prodEff P, hL f e hf he]
  exact Finset.sum_congr rfl fun k _ => by ring

/-- **T1e (T1b, first factor).** -/
theorem body_eq_minBody_of_simplexBody_left (hA : IsSimplexBody ΩA) (hcB : IsCompact ΩB)
    (hconvB : Convex ℝ ΩB) (C : Composite ΩA ΩB V) :
    C.Ω = C.toProductData.minBody ΩA ΩB := by
  have h := body_eq_minBody_of_simplexBody hA hcB hconvB (compSwap C)
  rw [← preSwap_minBody C.toPreComposite]
  exact h

/-- **T1e (T1c, first factor).** -/
theorem minBody_eq_maxBody_of_simplexBody_left (hA : IsSimplexBody ΩA) (hcB : IsCompact ΩB)
    (hconvB : Convex ℝ ΩB) :
    (Model.modelData dA dB).minBody ΩA ΩB = (Model.modelData dA dB).maxBody ΩA ΩB :=
  (body_eq_minBody_of_simplexBody_left hA hcB hconvB
    (Model.maxComposite (isCompact_of_isSimplexBody hA) hcB)).symm

/-- **T1e (T1d, first factor).** -/
theorem chsh_le_two_of_simplexBody_left (hA : IsSimplexBody ΩA) (hcB : IsCompact ΩB)
    (hconvB : Convex ℝ ΩB) (P : PreComposite ΩA ΩB V) {ω : V} (hω : ω ∈ P.Ω)
    (e : Fin 2 → (Fin dA → ℝ) →ᵃ[ℝ] ℝ) (f : Fin 2 → (Fin dB → ℝ) →ᵃ[ℝ] ℝ)
    (he : ∀ i, IsEffectOn ΩA (e i)) (hf : ∀ j, IsEffectOn ΩB (f j)) :
    |corr P (e 0) (f 0) ω + corr P (e 0) (f 1) ω + corr P (e 1) (f 0) ω -
      corr P (e 1) (f 1) ω| ≤ 2 := by
  have h := chsh_le_two_of_simplexBody hA hcB hconvB (preSwap P) hω f e hf he
  have hs : ∀ i j, corr (preSwap P) (f j) (e i) ω = corr P (e i) (f j) ω := fun _ _ => rfl
  rw [hs, hs, hs, hs] at h
  have : corr P (e 0) (f 0) ω + corr P (e 0) (f 1) ω + corr P (e 1) (f 0) ω -
      corr P (e 1) (f 1) ω = corr P (e 0) (f 0) ω + corr P (e 1) (f 0) ω +
      corr P (e 0) (f 1) ω - corr P (e 1) (f 1) ω := by ring
  rw [this]
  exact h

end Swap

section PaddingControl

/-- **Padding control.** The padded pre-composite over `bitComposite` (both factors simplices, not
locally tomographic) has a body different from its minimal body: the conclusion of T1b fails
without local tomography. -/
theorem padded_body_ne_minBody :
    (paddedPre bitComposite.toPreComposite).Ω ≠
      (paddedPre bitComposite.toPreComposite).toProductData.minBody (simplex 2) (simplex 2) := by
  intro h
  obtain ⟨ω₀, hω₀⟩ := bitComposite_nonempty
  have hmem : ((ω₀, (1 : ℝ)) : _ × ℝ) ∈ (paddedPre bitComposite.toPreComposite).Ω :=
    ⟨hω₀, zero_le_one, le_rfl⟩
  rw [h] at hmem
  have hsub : (paddedPre bitComposite.toPreComposite).toProductData.minBody (simplex 2) (simplex 2)
      ⊆ {q | q.2 = (0 : ℝ)} := by
    refine convexHull_min ?_ ?_
    · rintro _ ⟨x, _, y, _, rfl⟩
      rfl
    · exact (convex_singleton (0 : ℝ)).linear_preimage (LinearMap.snd ℝ _ ℝ)
  exact one_ne_zero (hsub hmem)

end PaddingControl

section JointTests

variable {dA dB : ℕ} {ΩA : Set (Fin dA → ℝ)} {ΩB : Set (Fin dB → ℝ)}

/-- A joint test of the coordinate model is robustly valid when it is an effect on the body of every
composite over the coordinate model's product data. -/
def RobustlyValid (ΩA : Set (Fin dA → ℝ)) (ΩB : Set (Fin dB → ℝ))
    (g : Model.Carrier dA dB →ᵃ[ℝ] ℝ) : Prop :=
  ∀ C : Composite ΩA ΩB (Model.Carrier dA dB), C.toProductData = Model.modelData dA dB →
    IsEffectOn C.Ω g

/-- **T4 (bookkeeping).** For compact factor bodies, a joint test of the coordinate model is
robustly valid exactly when it is an effect on the maximal body. -/
theorem robustlyValid_iff (hcA : IsCompact ΩA) (hcB : IsCompact ΩB)
    (g : Model.Carrier dA dB →ᵃ[ℝ] ℝ) :
    RobustlyValid ΩA ΩB g ↔ IsEffectOn ((Model.modelData dA dB).maxBody ΩA ΩB) g := by
  constructor
  · intro h
    exact h (Model.maxComposite hcA hcB) rfl
  · intro h C hC ω hω
    have hmax := C.toPreComposite.subset_maxBody hω
    rw [hC] at hmax
    exact h ω hmax

/-- With a simplex factor, a joint test of the coordinate model is robustly valid exactly when it is
an effect on the minimal body. -/
theorem robustlyValid_iff_minBody_of_simplexBody (hB : IsSimplexBody ΩB) (hcA : IsCompact ΩA)
    (hconvA : Convex ℝ ΩA) (g : Model.Carrier dA dB →ᵃ[ℝ] ℝ) :
    RobustlyValid ΩA ΩB g ↔ IsEffectOn ((Model.modelData dA dB).minBody ΩA ΩB) g := by
  rw [robustlyValid_iff hcA (isCompact_of_isSimplexBody hB),
    minBody_eq_maxBody_of_simplexBody hB hcA hconvA]

end JointTests

end

#print axioms robustlyValid_iff
#print axioms robustlyValid_iff_minBody_of_simplexBody
#print axioms corr_eq_outcomes
#print axioms exists_lhv_of_simplex
#print axioms body_eq_minBody_of_simplex
#print axioms minBody_eq_maxBody_of_simplex
#print axioms chsh_le_two_of_simplex
#print axioms exists_lhv_of_simplexBody
#print axioms body_eq_minBody_of_simplexBody
#print axioms minBody_eq_maxBody_of_simplexBody
#print axioms chsh_le_two_of_simplexBody
#print axioms exists_lhv_of_simplexBody_left
#print axioms body_eq_minBody_of_simplexBody_left
#print axioms minBody_eq_maxBody_of_simplexBody_left
#print axioms chsh_le_two_of_simplexBody_left
#print axioms padded_body_ne_minBody

end Compose868
end OIBridge
