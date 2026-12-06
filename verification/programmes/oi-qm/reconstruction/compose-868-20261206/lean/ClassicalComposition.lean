/-
  ClassicalComposition.lean — COMPOSE-868, targets T1a–T1d: a simplex factor determines the
  composite of the weak composite interface (COMP-1, `OIBridge.CompositeInterface`).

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

section Simplex

variable {dA N : ℕ} {ΩA : Set (Fin dA → ℝ)} {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- The vertices of the simplex. -/
def vtx (k : Fin N) : Fin N → ℝ := Pi.single k 1

theorem coord_isEffectOn_simplex (k : Fin N) : IsEffectOn (simplex N) (coord k) := by
  intro p hp
  rw [coord_apply]
  refine ⟨hp.1 k, ?_⟩
  rw [← hp.2]
  exact Finset.single_le_sum (fun i _ => hp.1 i) (Finset.mem_univ k)

/-- An affine functional on the simplex is the combination of the coordinates weighted by its
vertex values. -/
theorem eq_vertex_expand_on_simplex (f : (Fin N → ℝ) →ᵃ[ℝ] ℝ) {y : Fin N → ℝ}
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

/-- The unit functional on the simplex is the sum of the coordinates. -/
theorem unit_eq_sum_coord_on_simplex {y : Fin N → ℝ} (hy : y ∈ simplex N) :
    unitEff N y = (∑ k, coord k) y := by
  rw [affine_sum_apply, unitEff_apply]
  simp only [coord_apply]
  exact hy.2.symm

/-- **T1a.** Local-hidden-variable decomposition for a simplex factor. No local tomography. -/
theorem exists_lhv_of_simplex (hcA : IsCompact ΩA) (hconvA : Convex ℝ ΩA)
    (P : PreComposite ΩA (simplex N) V) {ω : V} (hω : ω ∈ P.Ω) :
    ∃ (p : Fin N → ℝ) (x : Fin N → Fin dA → ℝ),
      p ∈ simplex N ∧ (∀ k, x k ∈ ΩA) ∧
      ∀ (e : (Fin dA → ℝ) →ᵃ[ℝ] ℝ) (f : (Fin N → ℝ) →ᵃ[ℝ] ℝ),
        IsEffectOn ΩA e → IsEffectOn (simplex N) f →
        P.prodEff e f ω = ∑ k, p k * (e (x k) * f (Pi.single k 1)) := by
  classical
  set p : Fin N → ℝ := fun k => P.prodEff (unitEff dA) (coord k) ω with hp
  set x : Fin N → Fin dA → ℝ := fun k =>
    if p k = 0 then P.margA ω else P.condA (coord k) ω with hx
  -- every product-test value against a coordinate is `p k * e (x k)`
  have hcoord : ∀ (e : (Fin dA → ℝ) →ᵃ[ℝ] ℝ), IsEffectOn ΩA e → ∀ k,
      P.prodEff e (coord k) ω = p k * e (x k) := by
    intro e he k
    by_cases h0 : p k = 0
    · rw [prodEff_eq_zero_of_unit P he (coord_isEffectOn_simplex k) hω h0, h0, zero_mul]
    · have hne : P.prodEff (unitEff dA) (coord k) ω ≠ 0 := h0
      simp only [hx, h0, if_false]
      rw [P.toProductData.eff_condA (coord k) hne e]
      show _ = P.prodEff (unitEff dA) (coord k) ω * _
      field_simp
  -- the expansion of any functional on the simplex
  have hexp : ∀ (e : (Fin dA → ℝ) →ᵃ[ℝ] ℝ), IsEffectOn ΩA e → ∀ f : (Fin N → ℝ) →ᵃ[ℝ] ℝ,
      P.prodEff e f ω = ∑ k, f (vtx k) * P.prodEff e (coord k) ω := by
    intro e he f
    rw [prodEff_congr_on P he (fun y hy => eq_vertex_expand_on_simplex f hy) hω, map_sum,
      affine_sum_apply]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [LinearMap.map_smul, AffineMap.coe_smul, Pi.smul_apply, smul_eq_mul]
  refine ⟨p, x, ⟨fun k => (P.prodEff_effect _ _ (isEffectOn_unitEff ΩA)
      (coord_isEffectOn_simplex k) ω hω).1, ?_⟩, fun k => ?_, fun e f he _ => ?_⟩
  · have h1 := P.prodEff_unit ω hω
    rw [prodEff_congr_on P (isEffectOn_unitEff ΩA)
      (fun y hy => unit_eq_sum_coord_on_simplex hy) hω, map_sum, affine_sum_apply] at h1
    exact h1
  · by_cases h0 : p k = 0
    · simp only [hx, h0, if_true]
      exact P.margA_mem hcA hconvA hω
    · simp only [hx, h0, if_false]
      exact P.condA_mem hcA hconvA (coord_isEffectOn_simplex k) hω h0
  · rw [hexp e he f]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [hcoord e he k]
    simp only [vtx]
    ring

/-- An affine functional of a convex combination is the combination of its values. -/
theorem affine_apply_sum_smul {W : Type} [NormedAddCommGroup W] [NormedSpace ℝ W]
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

/-- **T1b.** With local tomography, a composite with a simplex factor has the minimal body. -/
theorem body_eq_minBody_of_simplex (hcA : IsCompact ΩA) (hconvA : Convex ℝ ΩA)
    (C : Composite ΩA (simplex N) V) :
    C.Ω = C.toProductData.minBody ΩA (simplex N) := by
  refine Set.Subset.antisymm (fun ω hω => ?_) C.toPreComposite.minBody_subset
  obtain ⟨p, x, hp, hx, hL⟩ := exists_lhv_of_simplex hcA hconvA C.toPreComposite hω
  set ω' : V := ∑ k, p k • C.prodState (x k) (Pi.single k 1) with hω'
  have hmin : ω' ∈ C.toProductData.minBody ΩA (simplex N) := by
    refine (convex_convexHull ℝ _).sum_mem (fun k _ => hp.1 k) hp.2 fun k _ => ?_
    refine subset_convexHull ℝ _ (Set.mem_image2_of_mem (hx k) ?_)
    refine ⟨fun i => ?_, ?_⟩
    · by_cases h : i = k
      · subst h; simp
      · simp [h]
    · simp
  have hmem : ω' ∈ C.Ω := C.toPreComposite.minBody_subset hmin
  have := C.lt ω hω ω' hmem fun e f he hf => by
    rw [hL e f he hf, hω', affine_apply_sum_smul _ p _ hp.2]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [C.prodEff_apply]
  rw [this]
  exact hmin

/-- **T1c.** In the coordinate model with a simplex factor, the minimal and maximal bodies
coincide. -/
theorem minBody_eq_maxBody_of_simplex (hcA : IsCompact ΩA) (hconvA : Convex ℝ ΩA) :
    (Model.modelData dA N).minBody ΩA (simplex N) =
      (Model.modelData dA N).maxBody ΩA (simplex N) :=
  (body_eq_minBody_of_simplex hcA hconvA (Model.maxComposite hcA (simplex_isCompact N))).symm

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

/-- The correlation of two two-outcome tests: the pairing of their `±1` observables. -/
def corr (P : PreComposite ΩA (simplex N) V) (e : (Fin dA → ℝ) →ᵃ[ℝ] ℝ)
    (f : (Fin N → ℝ) →ᵃ[ℝ] ℝ) (ω : V) : ℝ :=
  P.prodEff ((2 : ℝ) • e - unitEff dA) ((2 : ℝ) • f - unitEff N) ω

/-- **T1d.** CHSH for a pre-composite with a simplex factor. No local tomography. -/
theorem chsh_le_two_of_simplex (hcA : IsCompact ΩA) (hconvA : Convex ℝ ΩA)
    (P : PreComposite ΩA (simplex N) V) {ω : V} (hω : ω ∈ P.Ω)
    (e : Fin 2 → (Fin dA → ℝ) →ᵃ[ℝ] ℝ) (f : Fin 2 → (Fin N → ℝ) →ᵃ[ℝ] ℝ)
    (he : ∀ i, IsEffectOn ΩA (e i)) (hf : ∀ j, IsEffectOn (simplex N) (f j)) :
    |corr P (e 0) (f 0) ω + corr P (e 0) (f 1) ω + corr P (e 1) (f 0) ω -
      corr P (e 1) (f 1) ω| ≤ 2 := by
  obtain ⟨p, x, hp, hx, hL⟩ := exists_lhv_of_simplex hcA hconvA P hω
  have hcorr : ∀ i j, corr P (e i) (f j) ω =
      ∑ k, p k * ((2 * e i (x k) - 1) * (2 * f j (Pi.single k 1) - 1)) := by
    intro i j
    have h1 := hL (e i) (f j) (he i) (hf j)
    have h2 := hL (e i) (unitEff N) (he i) (isEffectOn_unitEff _)
    have h3 := hL (unitEff dA) (f j) (isEffectOn_unitEff _) (hf j)
    have h4 := hL (unitEff dA) (unitEff N) (isEffectOn_unitEff _) (isEffectOn_unitEff _)
    simp only [corr, map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply,
      AffineMap.coe_sub, AffineMap.coe_smul, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
    rw [h1, h2, h3, h4]
    simp only [unitEff_apply, Finset.mul_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    ring
  rw [hcorr, hcorr, hcorr, hcorr, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib,
    ← Finset.sum_sub_distrib]
  have hbd : ∀ (g : (Fin dA → ℝ) →ᵃ[ℝ] ℝ) (y : Fin dA → ℝ), IsEffectOn ΩA g → y ∈ ΩA →
      |2 * g y - 1| ≤ 1 := fun g y hg hy => by
    rw [abs_le]; constructor <;> linarith [(hg y hy).1, (hg y hy).2]
  have hbd' : ∀ (g : (Fin N → ℝ) →ᵃ[ℝ] ℝ) (k : Fin N), IsEffectOn (simplex N) g →
      |2 * g (Pi.single k 1) - 1| ≤ 1 := fun g k hg => by
    have hk : (Pi.single k 1 : Fin N → ℝ) ∈ simplex N := by
      refine ⟨fun i => ?_, by simp⟩
      by_cases h : i = k
      · subst h; simp
      · simp [h]
    rw [abs_le]; constructor <;> linarith [(hg _ hk).1, (hg _ hk).2]
  calc |∑ k, (p k * ((2 * e 0 (x k) - 1) * (2 * f 0 (Pi.single k 1) - 1)) +
          p k * ((2 * e 0 (x k) - 1) * (2 * f 1 (Pi.single k 1) - 1)) +
          p k * ((2 * e 1 (x k) - 1) * (2 * f 0 (Pi.single k 1) - 1)) -
          p k * ((2 * e 1 (x k) - 1) * (2 * f 1 (Pi.single k 1) - 1)))|
      ≤ ∑ k, |p k * ((2 * e 0 (x k) - 1) * (2 * f 0 (Pi.single k 1) - 1) +
          (2 * e 0 (x k) - 1) * (2 * f 1 (Pi.single k 1) - 1) +
          (2 * e 1 (x k) - 1) * (2 * f 0 (Pi.single k 1) - 1) -
          (2 * e 1 (x k) - 1) * (2 * f 1 (Pi.single k 1) - 1))| := by
        refine (Finset.abs_sum_le_sum_abs _ _).trans (le_of_eq (Finset.sum_congr rfl fun k _ => ?_))
        congr 1
        ring
    _ ≤ ∑ k, p k * 2 := by
        refine Finset.sum_le_sum fun k _ => ?_
        rw [abs_mul, abs_of_nonneg (hp.1 k)]
        exact mul_le_mul_of_nonneg_left (chsh_pointwise (hbd _ _ (he 0) (hx k))
          (hbd _ _ (he 1) (hx k)) (hbd' _ k (hf 0)) (hbd' _ k (hf 1))) (hp.1 k)
    _ = 2 := by rw [← Finset.sum_mul, hp.2, one_mul]

end Simplex

end

#print axioms exists_lhv_of_simplex
#print axioms body_eq_minBody_of_simplex
#print axioms minBody_eq_maxBody_of_simplex
#print axioms chsh_le_two_of_simplex

end Compose868
end OIBridge
