import ClassicalComposition
import Mathlib.Geometry.Convex.Cone.Simplicial
import Mathlib.Geometry.Convex.Cone.TensorProduct
import Mathlib.LinearAlgebra.TensorProduct.Pi

/-!
# COMP-1 transport of a cone tensor witness

The factor cones and the tensor embedding use the relative homogeneous spans of
the actual chart bodies. The classical cone witness theorem is an external
mathematical dependency, supplied as an explicit hypothesis at the final seam.
-/

open scoped TensorProduct BigOperators Topology
open Set LinearMap Filter
open OIBridge.KInfFoundations (IsEffectOn)
open OIBridge.CompositeInterface
open OIBridge.Compose868 (IsSimplexBody)
open OIBridge.CompositeInterface.Model

noncomputable section
namespace Comp1LeanBridge

abbrev Ambient (d : ℕ) := Fin (d + 1) → ℝ

abbrev Span {d : ℕ} (K : Set (Fin d → ℝ)) : Submodule ℝ (Ambient d) :=
  Submodule.span ℝ (Model.hom '' K)

def base {d : ℕ} (K : Set (Fin d → ℝ)) : Set (Span K) :=
  (fun a : Span K => (a : Ambient d)) ⁻¹' (Model.hom '' K)

def liftState {d : ℕ} {K : Set (Fin d → ℝ)} (x : Fin d → ℝ) (hx : x ∈ K) : Span K :=
  ⟨Model.hom x, Submodule.subset_span ⟨x, hx, rfl⟩⟩

def factorCone {d : ℕ} (K : Set (Fin d → ℝ)) : PointedCone ℝ (Span K) :=
  PointedCone.hull ℝ (base K)

private def coefficient {d : ℕ} (K : Set (Fin d → ℝ)) (e : (Fin d → ℝ) →ᵃ[ℝ] ℝ) :
    Module.Dual ℝ (Span K) where
  toFun a := ∑ i, Model.coeff e i * (a : Ambient d) i
  map_add' a b := by
    change ∑ i, Model.coeff e i * ((a : Ambient d) i + (b : Ambient d) i) = _
    simp only [mul_add, Finset.sum_add_distrib]
  map_smul' t a := by
    change ∑ i, Model.coeff e i * (t * (a : Ambient d) i) =
      t * ∑ i, Model.coeff e i * (a : Ambient d) i
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    ring

def unitFunctional {d : ℕ} (K : Set (Fin d → ℝ)) : Module.Dual ℝ (Span K) :=
  coefficient K (unitEff d)

@[simp] theorem unitFunctional_apply {d : ℕ} {K : Set (Fin d → ℝ)} (a : Span K) :
    unitFunctional K a = (a : Ambient d) 0 := by
  change ∑ i, Model.coeff (unitEff d) i * (a : Ambient d) i = _
  rw [Fin.sum_univ_succ]
  simp [Model.coeff_zero, Model.coeff_succ, unitEff_linear]

private theorem coefficient_mem_dual {d : ℕ} {K : Set (Fin d → ℝ)}
    {e : (Fin d → ℝ) →ᵃ[ℝ] ℝ} (he : IsEffectOn K e) :
    coefficient K e ∈ PointedCone.dual (Module.Dual.eval ℝ (Span K))
      (factorCone K : Set (Span K)) := by
  rw [factorCone, PointedCone.dual_hull, PointedCone.mem_dual]
  rintro a ⟨x, hx, hxa⟩
  change Model.hom x = (a : Ambient d) at hxa
  change 0 ≤ ∑ i, Model.coeff e i * (a : Ambient d) i
  rw [← hxa, Model.sum_coeff_hom]
  exact (he x hx).1

section ConeHypotheses

variable {d : ℕ} {K L : Set (Fin d → ℝ)}

/-- Positive combinations of lifts of a convex body are scaled lifts of points in the body. -/
private theorem scaled_of_mem_subbody_hull (hL : Convex ℝ L) (hne : L.Nonempty)
    {a : Span K}
    (ha : a ∈ PointedCone.hull ℝ ((fun v : Span K => (v : Ambient d)) ⁻¹' (Model.hom '' L))) :
    ∃ t : ℝ, 0 ≤ t ∧ ∃ x ∈ L, (a : Ambient d) = t • Model.hom x := by
  induction ha using Submodule.span_induction with
  | mem v hv =>
      obtain ⟨x, hx, he⟩ := hv
      exact ⟨1, zero_le_one, x, hx, by simpa using he.symm⟩
  | zero =>
      obtain ⟨x, hx⟩ := hne
      exact ⟨0, le_rfl, x, hx, by simp⟩
  | add a b _ _ ha hb =>
      obtain ⟨r, hr, x, hx, hax⟩ := ha
      obtain ⟨s, hs, y, hy, hby⟩ := hb
      by_cases h : r + s = 0
      · have hr0 : r = 0 := by linarith
        have hs0 : s = 0 := by linarith
        refine ⟨0, le_rfl, x, hx, ?_⟩
        change (a : Ambient d) + (b : Ambient d) = 0 • Model.hom x
        simp [hax, hby, hr0, hs0]
      · have hp := add_nonneg hr hs
        have hab : r / (r + s) + s / (r + s) = 1 := by rw [← add_div, div_self h]
        refine ⟨r + s, hp, _, hL hx hy (div_nonneg hr hp) (div_nonneg hs hp) hab, ?_⟩
        change (a : Ambient d) + (b : Ambient d) =
          (r + s) • Model.hom ((r / (r + s)) • x + (s / (r + s)) • y)
        rw [hax, hby, Model.hom_combo hab, smul_add, smul_smul, smul_smul]
        have hl : (r + s) * (r / (r + s)) = r := by field_simp
        have hright : (r + s) * (s / (r + s)) = s := by field_simp
        rw [hl, hright]
  | smul c a _ ha =>
      obtain ⟨t, ht, x, hx, hax⟩ := ha
      refine ⟨(c : ℝ) * t, mul_nonneg c.property ht, x, hx, ?_⟩
      change (c : ℝ) • (a : Ambient d) = ((c : ℝ) * t) • Model.hom x
      rw [hax, smul_smul]

theorem factorCone_mem_iff (hc : Convex ℝ K) (hne : K.Nonempty) {a : Span K} :
    a ∈ factorCone K ↔ ∃ t : ℝ, 0 ≤ t ∧ ∃ x ∈ K, (a : Ambient d) = t • Model.hom x := by
  constructor
  · exact scaled_of_mem_subbody_hull hc hne
  · rintro ⟨t, ht, x, hx, hax⟩
    have h : a = t • liftState x hx := Subtype.ext hax
    rw [h]
    exact (factorCone K).smul_mem ht (PointedCone.subset_hull ⟨x, hx, rfl⟩)

private theorem scale_eq_unit {a : Span K} {r : ℝ} {x : Fin d → ℝ}
    (h : (a : Ambient d) = r • Model.hom x) : unitFunctional K a = r := by
  rw [unitFunctional_apply, h]
  simp [Model.hom_zero]

theorem factorCone_salient (hc : Convex ℝ K) (hne : K.Nonempty) {a : Span K}
    (ha : a ∈ factorCone K) (hna : -a ∈ factorCone K) : a = 0 := by
  obtain ⟨r, hr, x, _, hax⟩ := (factorCone_mem_iff hc hne).mp ha
  obtain ⟨s, hs, y, _, hay⟩ := (factorCone_mem_iff hc hne).mp hna
  have h₁ := scale_eq_unit hax
  have h₂ := scale_eq_unit hay
  rw [map_neg] at h₂
  have hr0 : r = 0 := by linarith
  apply Subtype.ext
  simp [hax, hr0]

example : FiniteDimensional ℝ (Span K) := inferInstance

theorem factorCone_spans (K : Set (Fin d → ℝ)) :
    Submodule.span ℝ (factorCone K : Set (Span K)) = ⊤ := by
  have hbase : Submodule.span ℝ (base K) = ⊤ := by
    have himage : (Span K).subtype '' base K = Model.hom '' K := by
      ext v
      constructor
      · rintro ⟨a, ha, rfl⟩
        exact ha
      · rintro ⟨x, hx, rfl⟩
        exact ⟨liftState x hx, ⟨x, hx, rfl⟩, rfl⟩
    apply Submodule.map_injective_of_injective (f := (Span K).subtype) Subtype.val_injective
    rw [Submodule.map_span, himage, Submodule.map_top, Submodule.range_subtype]
  have h : Submodule.span ℝ (base K) ≤ Submodule.span ℝ (factorCone K : Set (Span K)) :=
    Submodule.span_mono (PointedCone.subset_hull (R := ℝ) (s := base K))
  rw [hbase] at h
  exact top_unique h

private theorem continuous_hom (d : ℕ) : Continuous (Model.hom : (Fin d → ℝ) → Ambient d) := by
  apply continuous_pi
  intro i
  refine Fin.cases ?_ (fun j => ?_) i
  · simp only [Model.hom_zero]
    exact continuous_const
  · simp only [Model.hom_succ]
    exact continuous_apply j

theorem factorCone_isClosed (hc : Convex ℝ K) (hne : K.Nonempty) (hK : IsCompact K) :
    IsClosed (factorCone K : Set (Span K)) := by
  rw [← isSeqClosed_iff_isClosed]
  intro aseq a hseq hlim
  choose r hr x hx hrepr using fun n => (factorCone_mem_iff hc hne).mp (hseq n)
  have hmass : Continuous (unitFunctional K) := by
    have h : (unitFunctional K : Span K → ℝ) = fun v : Span K => (v : Ambient d) 0 :=
      funext unitFunctional_apply
    rw [h]
    exact (continuous_apply 0).comp continuous_subtype_val
  have hrLim : Tendsto r atTop (𝓝 (unitFunctional K a)) := by
    have heq : r = fun n => unitFunctional K (aseq n) := funext fun n => (scale_eq_unit (hrepr n)).symm
    rw [heq]
    exact (hmass.tendsto a).comp hlim
  have hu : unitFunctional K a ∈ Set.Ici (0 : ℝ) :=
    isClosed_Ici.mem_of_tendsto hrLim (Eventually.of_forall hr)
  obtain ⟨y, hy, phi, hphi, hylim⟩ := hK.isSeqCompact hx
  have hlim' := (continuous_subtype_val.tendsto a).comp (hlim.comp hphi.tendsto_atTop)
  have hscaled := (hrLim.comp hphi.tendsto_atTop).smul ((continuous_hom d).tendsto y |>.comp hylim)
  have hseq' : (fun n => (aseq (phi n) : Ambient d)) =
      (fun n => r (phi n) • Model.hom (x (phi n))) := funext fun n => hrepr (phi n)
  change Tendsto (fun n => r (phi n) • Model.hom (x (phi n))) atTop
    (𝓝 (unitFunctional K a • Model.hom y)) at hscaled
  rw [← hseq'] at hscaled
  exact (factorCone_mem_iff hc hne).mpr
    ⟨unitFunctional K a, hu, y, hy, tendsto_nhds_unique hlim' hscaled⟩


private theorem affineIndependent_of_hom {ι : Type*} {v : ι → Fin d → ℝ}
    (hv : LinearIndependent ℝ (fun i => Model.hom (v i))) : AffineIndependent ℝ v := by
  rw [affineIndependent_iff]
  intro s w hsum hcomb
  apply linearIndependent_iff'.mp hv s w
  funext k
  refine Fin.cases ?_ (fun j => ?_) k
  · simpa [Finset.sum_apply, Model.hom_zero] using hsum
  · simpa [Finset.sum_apply, Model.hom_succ] using congrFun hcomb j

/-- A simplicial relative cone has a simplex as its unit slice. -/
theorem isSimplexBody_of_factorCone_isSimplicial (hc : Convex ℝ K) (hne : K.Nonempty)
    (hC : PointedCone.IsSimplicial (factorCone K)) : IsSimplexBody K := by
  classical
  obtain ⟨S, hSFin, hli, hSgenerates⟩ := hC
  change LinearIndependent ℝ (fun a : S => (a : Span K)) at hli
  have hrays (a : S) : ∃ (x : Fin d → ℝ) (_ : x ∈ K) (t : ℝ), 0 < t ∧
      ((a : Span K) : Ambient d) = t • Model.hom x := by
    have ha : (a : Span K) ∈ factorCone K := hSgenerates ▸ PointedCone.subset_hull a.property
    obtain ⟨t, ht, x, hx, hax⟩ := (factorCone_mem_iff hc hne).mp ha
    refine ⟨x, hx, t, lt_of_le_of_ne ht ?_, hax⟩
    intro ht0
    apply hli.ne_zero a
    exact Subtype.ext (by simpa [← ht0] using hax)
  choose x hx t ht hray using hrays
  have hAmbient := hli.map' (Span K).subtype (Span K).ker_subtype
  have hnormalized : LinearIndependent ℝ (fun a : S => Model.hom (x a)) := by
    let scales (a : S) := (Units.mk0 (t a) (ht a).ne')⁻¹
    have hscaled := hAmbient.units_smul scales
    change LinearIndependent ℝ (fun a : S => scales a • ((a : Span K) : Ambient d)) at hscaled
    have heq : (fun a : S => scales a • ((a : Span K) : Ambient d)) = fun a => Model.hom (x a) := by
      funext a
      dsimp only [scales]
      rw [Units.smul_def, Units.val_inv_eq_inv_val, Units.val_mk0, hray a, smul_smul,
        inv_mul_cancel₀ (ht a).ne', one_smul]
    rwa [heq] at hscaled
  have hSNE : S.Nonempty := by
    by_contra! h
    rw [h, PointedCone.hull, Submodule.span_empty] at hSgenerates
    obtain ⟨y, hy⟩ := hne
    have hl : liftState y hy ∈ factorCone K := PointedCone.subset_hull ⟨y, hy, rfl⟩
    rw [← hSgenerates] at hl
    have hzero : liftState y hy = 0 := by simpa only [Submodule.mem_bot] using hl
    have hfirst := congrArg (unitFunctional K) hzero
    simp [liftState, Model.hom_zero] at hfirst
  let L := convexHull ℝ (Set.range x)
  have hLNE : L.Nonempty := by
    obtain ⟨a, ha⟩ := hSNE
    let j : S := ⟨a, ha⟩
    exact ⟨x j, subset_convexHull ℝ _ (Set.mem_range_self j)⟩
  have hCLe : factorCone K ≤
      PointedCone.hull ℝ ((fun v : Span K => (v : Ambient d)) ⁻¹' (Model.hom '' L)) := by
    rw [← hSgenerates]
    apply Submodule.span_le.mpr
    intro a ha
    let j : S := ⟨a, ha⟩
    have hLift : liftState (x j) (hx j) ∈
        PointedCone.hull ℝ ((fun v : Span K => (v : Ambient d)) ⁻¹' (Model.hom '' L)) :=
      PointedCone.subset_hull ⟨x j, subset_convexHull ℝ _ (Set.mem_range_self j), rfl⟩
    have hScale : a = t j • liftState (x j) (hx j) := Subtype.ext (hray j)
    exact hScale ▸ (PointedCone.smul_mem _ (ht j).le hLift)
  have hKL : K = L := by
    apply Set.Subset.antisymm ?_ (convexHull_min (Set.range_subset_iff.mpr hx) hc)
    intro y hy
    have hl : liftState y hy ∈ factorCone K := PointedCone.subset_hull ⟨y, hy, rfl⟩
    obtain ⟨r, _, z, hz, he⟩ := scaled_of_mem_subbody_hull (convex_convexHull ℝ _) hLNE (hCLe hl)
    have hr : r = 1 := by
      have h := scale_eq_unit he
      simpa [liftState, Model.hom_zero] using h.symm
    have hyz : y = z := by
      funext i
      simpa [liftState, hr, Model.hom_succ] using congrFun he i.succ
    exact hyz ▸ hz
  let _ : Fintype S := hSFin.fintype
  let e := (Fintype.equivFin S).symm
  refine ⟨Fintype.card S, x ∘ e, affineIndependent_of_hom (hnormalized.comp e e.injective), ?_⟩
  have hRange : Set.range (x ∘ e) = Set.range x := by
    ext y
    exact ⟨fun ⟨i, hi⟩ => ⟨e i, hi⟩, fun ⟨a, ha⟩ => ⟨e.symm a, by simpa using ha⟩⟩
  rwa [hRange]

end ConeHypotheses

section Pair

variable {dA dB : ℕ} (KA : Set (Fin dA → ℝ)) (KB : Set (Fin dB → ℝ))

private def transpose : (Fin (dB + 1) → Ambient dA) →ₗ[ℝ] Model.Carrier dA dB where
  toFun m i j := m j i
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def embed : Span KA ⊗[ℝ] Span KB →ₗ[ℝ] Model.Carrier dA dB :=
  transpose.comp ((TensorProduct.piScalarRight ℝ ℝ (Ambient dA) (Fin (dB + 1))).toLinearMap.comp
    (TensorProduct.map (Span KA).subtype (Span KB).subtype))

@[simp] theorem embed_tmul (a : Span KA) (b : Span KB) (i : Fin (dA + 1)) (j : Fin (dB + 1)) :
    embed KA KB (a ⊗ₜ[ℝ] b) i j = (a : Ambient dA) i * (b : Ambient dB) j := by
  simp [embed, transpose, mul_comm]

theorem embed_injective : Function.Injective (embed KA KB) := by
  obtain ⟨rA, hA⟩ := (Span KA).subtype.exists_leftInverse_of_injective (Span KA).ker_subtype
  obtain ⟨rB, hB⟩ := (Span KB).subtype.exists_leftInverse_of_injective (Span KB).ker_subtype
  have hleft : (TensorProduct.map rA rB).comp (TensorProduct.map (Span KA).subtype (Span KB).subtype)
      = LinearMap.id := by
    rw [← TensorProduct.map_comp, hA, hB, TensorProduct.map_id]
  have hmap : Function.Injective (TensorProduct.map (Span KA).subtype (Span KB).subtype) := by
    intro x y h
    have h' := congrArg (TensorProduct.map rA rB) h
    change ((TensorProduct.map rA rB).comp
      (TensorProduct.map (Span KA).subtype (Span KB).subtype)) x =
      ((TensorProduct.map rA rB).comp (TensorProduct.map (Span KA).subtype (Span KB).subtype)) y at h'
    simpa only [hleft, LinearMap.id_apply] using h'
  have ht : Function.Injective (transpose (dA := dA) (dB := dB)) := by
    intro M N h
    funext j i
    exact congrFun (congrFun h i) j
  exact ht.comp ((TensorProduct.piScalarRight ℝ ℝ (Ambient dA) (Fin (dB + 1))).injective.comp hmap)

theorem prodEff_embed (e : (Fin dA → ℝ) →ᵃ[ℝ] ℝ) (f : (Fin dB → ℝ) →ᵃ[ℝ] ℝ)
    (z : Span KA ⊗[ℝ] Span KB) :
    (Model.modelData dA dB).prodEff e f (embed KA KB z) =
      TensorProduct.dualDistrib ℝ (Span KA) (Span KB) (coefficient KA e ⊗ₜ[ℝ] coefficient KB f) z := by
  rw [Model.modelData_prodEff]
  have h : (Model.pEffLin e f).comp (embed KA KB) =
      TensorProduct.dualDistrib ℝ (Span KA) (Span KB) (coefficient KA e ⊗ₜ[ℝ] coefficient KB f) := by
    apply TensorProduct.ext'
    intro a b
    rw [TensorProduct.dualDistrib_apply]
    change (∑ i, ∑ j, Model.coeff e i * Model.coeff f j * (embed KA KB (a ⊗ₜ[ℝ] b) i j)) =
      (∑ i, Model.coeff e i * (a : Ambient dA) i) * (∑ j, Model.coeff f j * (b : Ambient dB) j)
    rw [Finset.sum_mul_sum]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [embed_tmul]
    ring
  exact DFunLike.congr_fun h z

def mass : Module.Dual ℝ (Span KA ⊗[ℝ] Span KB) :=
  TensorProduct.dualDistrib ℝ (Span KA) (Span KB) (unitFunctional KA ⊗ₜ[ℝ] unitFunctional KB)

theorem unit_prodEff_embed (z : Span KA ⊗[ℝ] Span KB) :
    (Model.modelData dA dB).prodEff (unitEff dA) (unitEff dB) (embed KA KB z) = mass KA KB z :=
  prodEff_embed KA KB (unitEff dA) (unitEff dB) z

theorem prodEff_embed_nonneg {z : Span KA ⊗[ℝ] Span KB}
    (hz : z ∈ PointedCone.maxTensorProduct (factorCone KA) (factorCone KB))
    {e : (Fin dA → ℝ) →ᵃ[ℝ] ℝ} {f : (Fin dB → ℝ) →ᵃ[ℝ] ℝ}
    (he : IsEffectOn KA e) (hf : IsEffectOn KB f) :
    0 ≤ (Model.modelData dA dB).prodEff e f (embed KA KB z) := by
  rw [prodEff_embed]
  exact PointedCone.mem_maxTensorProduct.mp hz (coefficient KA e) (coefficient_mem_dual he)
    (coefficient KB f) (coefficient_mem_dual hf)

/-- A unit-mass maximal tensor witness satisfies the actual COMP-1 product tests. -/
theorem embed_mem_maxBody {z : Span KA ⊗[ℝ] Span KB}
    (hz : z ∈ PointedCone.maxTensorProduct (factorCone KA) (factorCone KB))
    (hunit : mass KA KB z = 1) :
    embed KA KB z ∈ (Model.modelData dA dB).maxBody KA KB :=
  ⟨(unit_prodEff_embed KA KB z).trans hunit,
    fun _ _ he hf => prodEff_embed_nonneg KA KB hz he hf⟩

/-- Every coordinate mixture of products lies in the image of the minimal tensor cone. -/
theorem minBody_subset_minTensor_image :
    (Model.modelData dA dB).minBody KA KB ⊆
      embed KA KB '' (PointedCone.minTensorProduct (factorCone KA) (factorCone KB) :
        Set (Span KA ⊗[ℝ] Span KB)) := by
  unfold ProductData.minBody
  refine convexHull_min ?_ ((PointedCone.minTensorProduct (factorCone KA) (factorCone KB)).convex.linear_image _)
  rintro _ ⟨x, hx, y, hy, rfl⟩
  have hx' : liftState x hx ∈ factorCone KA :=
    PointedCone.subset_hull (show liftState x hx ∈ base KA from ⟨x, hx, rfl⟩)
  have hy' : liftState y hy ∈ factorCone KB :=
    PointedCone.subset_hull (show liftState y hy ∈ base KB from ⟨y, hy, rfl⟩)
  refine ⟨liftState x hx ⊗ₜ[ℝ] liftState y hy, PointedCone.tmul_mem_minTensorProduct hx' hy', ?_⟩
  funext i j
  rw [embed_tmul]
  rfl

theorem embed_not_mem_minBody {z : Span KA ⊗[ℝ] Span KB}
    (hz : z ∉ PointedCone.minTensorProduct (factorCone KA) (factorCone KB)) :
    embed KA KB z ∉ (Model.modelData dA dB).minBody KA KB := by
  intro h
  obtain ⟨w, hw, hwz⟩ := minBody_subset_minTensor_image KA KB h
  exact hz (embed_injective KA KB hwz ▸ hw)

private theorem prodEff_zero (e : (Fin dA → ℝ) →ᵃ[ℝ] ℝ) (f : (Fin dB → ℝ) →ᵃ[ℝ] ℝ) :
    (Model.modelData dA dB).prodEff e f 0 = 0 := by
  simp [Model.modelData_prodEff, Model.pEff_apply]

/-- Product positivity and compact local bodies force positive mass on each nonzero maximal tensor. -/
theorem mass_pos (hcA : IsCompact KA) (hcB : IsCompact KB) {z : Span KA ⊗[ℝ] Span KB}
    (hz : z ∈ PointedCone.maxTensorProduct (factorCone KA) (factorCone KB)) (hnz : z ≠ 0) :
    0 < mass KA KB z := by
  have hnonneg : 0 ≤ mass KA KB z := by
    rw [← unit_prodEff_embed]
    exact prodEff_embed_nonneg KA KB hz (isEffectOn_unitEff KA) (isEffectOn_unitEff KB)
  by_contra! hle
  have hzero : (Model.modelData dA dB).prodEff (unitEff dA) (unitEff dB) (embed KA KB z) = 0 :=
    (unit_prodEff_embed KA KB z).trans (le_antisymm hle hnonneg)
  apply hnz
  apply embed_injective KA KB
  rw [map_zero]
  apply Model.modelData_ext
  apply (Model.modelData dA dB).prodEff_eq_of_eff_eq
    (boundedAffine_of_isCompact hcA) (boundedAffine_of_isCompact hcB)
  intro e f he hf
  have h := prodEff_embed_nonneg KA KB hz he hf
  have ha := prodEff_embed_nonneg KA KB hz (isEffectOn_unitEff_sub he) hf
  have hb := prodEff_embed_nonneg KA KB hz (isEffectOn_unitEff KA) (isEffectOn_unitEff_sub hf)
  rw [map_sub, LinearMap.sub_apply, AffineMap.coe_sub, Pi.sub_apply] at ha
  rw [map_sub, AffineMap.coe_sub, Pi.sub_apply, hzero] at hb
  rw [prodEff_zero]
  linarith

/-- The exact external input is a tensor-cone witness in the relative spans. -/
theorem coordinate_witness_of_tensor_witness (hcA : IsCompact KA) (hcB : IsCompact KB)
    {z : Span KA ⊗[ℝ] Span KB}
    (hzmax : z ∈ PointedCone.maxTensorProduct (factorCone KA) (factorCone KB))
    (hzmin : z ∉ PointedCone.minTensorProduct (factorCone KA) (factorCone KB)) :
    ∃ ω ∈ (Model.modelData dA dB).maxBody KA KB, ω ∉ (Model.modelData dA dB).minBody KA KB := by
  have hnz : z ≠ 0 := by
    intro h
    subst z
    exact hzmin (PointedCone.minTensorProduct (factorCone KA) (factorCone KB)).zero_mem
  have hp := mass_pos KA KB hcA hcB hzmax hnz
  let y := (mass KA KB z)⁻¹ • z
  have hymax : y ∈ PointedCone.maxTensorProduct (factorCone KA) (factorCone KB) :=
    ((PointedCone.maxTensorProduct (factorCone KA) (factorCone KB)).smul_mem_iff (inv_pos.mpr hp)).mpr hzmax
  have hymin : y ∉ PointedCone.minTensorProduct (factorCone KA) (factorCone KB) := fun h =>
    hzmin (((PointedCone.minTensorProduct (factorCone KA) (factorCone KB)).smul_mem_iff (inv_pos.mpr hp)).mp h)
  have hyunit : mass KA KB y = 1 := by
    change mass KA KB ((mass KA KB z)⁻¹ • z) = 1
    rw [map_smul, smul_eq_mul, inv_mul_cancel₀ hp.ne']
  exact ⟨embed KA KB y, embed_mem_maxBody KA KB hymax hyunit, embed_not_mem_minBody KA KB hymin⟩

/-- COMP-1 strict separation conditional on the published strictness witness in the declared cones. -/
theorem strict_of_tensor_witness (hcA : IsCompact KA) (hcB : IsCompact KB)
    (hw : ∃ z ∈ PointedCone.maxTensorProduct (factorCone KA) (factorCone KB),
      z ∉ PointedCone.minTensorProduct (factorCone KA) (factorCone KB)) :
    (Model.modelData dA dB).minBody KA KB ⊂ (Model.modelData dA dB).maxBody KA KB := by
  obtain ⟨z, hzmax, hzmin⟩ := hw
  obtain ⟨q, hqmax, hqmin⟩ := coordinate_witness_of_tensor_witness KA KB hcA hcB hzmax hzmin
  exact ⟨((Model.modelData dA dB).minPre KA KB).subset_maxBody, fun h => hqmin (h hqmax)⟩

/-- The strictness direction of Theorem A of Aubrun, Lami, Palazuelos and Plávala,
specialized to the chart cones. The bridge takes this proposition as an input. -/
def ExternalStrictness : Prop :=
  IsClosed (factorCone KA : Set (Span KA)) →
  Submodule.span ℝ (factorCone KA : Set (Span KA)) = ⊤ →
  (∀ a ∈ factorCone KA, -a ∈ factorCone KA → a = 0) →
  IsClosed (factorCone KB : Set (Span KB)) →
  Submodule.span ℝ (factorCone KB : Set (Span KB)) = ⊤ →
  (∀ b ∈ factorCone KB, -b ∈ factorCone KB → b = 0) →
  ¬ PointedCone.IsSimplicial (factorCone KA) →
  ¬ PointedCone.IsSimplicial (factorCone KB) →
  ∃ z ∈ PointedCone.maxTensorProduct (factorCone KA) (factorCone KB),
    z ∉ PointedCone.minTensorProduct (factorCone KA) (factorCone KB)

theorem strict_of_nonSimplex (hneA : KA.Nonempty) (hcA : IsCompact KA) (hvA : Convex ℝ KA)
    (hneB : KB.Nonempty) (hcB : IsCompact KB) (hvB : Convex ℝ KB)
    (hsA : ¬ IsSimplexBody KA) (hsB : ¬ IsSimplexBody KB) (hExternal : ExternalStrictness KA KB) :
    (Model.modelData dA dB).minBody KA KB ⊂ (Model.modelData dA dB).maxBody KA KB := by
  apply strict_of_tensor_witness KA KB hcA hcB
  exact hExternal
    (factorCone_isClosed hvA hneA hcA) (factorCone_spans KA)
    (fun _ ha hna => factorCone_salient hvA hneA ha hna)
    (factorCone_isClosed hvB hneB hcB) (factorCone_spans KB)
    (fun _ hb hnb => factorCone_salient hvB hneB hb hnb)
    (fun h => hsA (isSimplexBody_of_factorCone_isSimplicial hvA hneA h))
    (fun h => hsB (isSimplexBody_of_factorCone_isSimplicial hvB hneB h))

/-- The full chart characterization with the published cone strictness premise.
The equality directions reuse the archived COMP-1 simplex theorems. -/
theorem minBody_eq_maxBody_iff (hneA : KA.Nonempty) (hcA : IsCompact KA) (hvA : Convex ℝ KA)
    (hneB : KB.Nonempty) (hcB : IsCompact KB) (hvB : Convex ℝ KB)
    (hExternal : ExternalStrictness KA KB) :
    (Model.modelData dA dB).minBody KA KB = (Model.modelData dA dB).maxBody KA KB ↔
      IsSimplexBody KA ∨ IsSimplexBody KB := by
  constructor
  · intro heq
    by_contra! hs
    have hStrict := strict_of_nonSimplex KA KB hneA hcA hvA hneB hcB hvB hs.1 hs.2 hExternal
    exact hStrict.2 (ge_of_eq heq)
  · rintro (ha | hb)
    · exact OIBridge.Compose868.minBody_eq_maxBody_of_simplexBody_left ha hcB hvB
    · exact OIBridge.Compose868.minBody_eq_maxBody_of_simplexBody hb hcA hvA

end Pair

section EmbeddedDisk

/-- The paper's disk control in a three-coordinate chart. -/
def embeddedDisk : Set (Fin 3 → ℝ) := {x | x 2 = 1 ∧ x 0 ^ 2 + x 1 ^ 2 ≤ 1}

theorem embeddedDisk_isCompact : IsCompact embeddedDisk := by
  have hClosed : IsClosed embeddedDisk := by
    have hLast : IsClosed {x : Fin 3 → ℝ | x 2 = 1} :=
      isClosed_eq (continuous_apply 2) continuous_const
    have hSquares : Continuous (fun x : Fin 3 → ℝ => x 0 ^ 2 + x 1 ^ 2) :=
      ((continuous_apply 0).pow 2).add ((continuous_apply 1).pow 2)
    exact hLast.inter (isClosed_le hSquares continuous_const)
  apply (isCompact_Icc (a := fun _ : Fin 3 => (-1 : ℝ)) (b := fun _ : Fin 3 => (1 : ℝ))).of_isClosed_subset hClosed
  rintro x ⟨hLast, hSquares⟩
  have h₀ : x 0 ^ 2 ≤ (1 : ℝ) ^ 2 := by nlinarith [sq_nonneg (x 1)]
  have h₁ : x 1 ^ 2 ≤ (1 : ℝ) ^ 2 := by nlinarith [sq_nonneg (x 0)]
  have hBound (i : Fin 3) : -1 ≤ x i ∧ x i ≤ 1 := by
    fin_cases i
    · exact abs_le.mp (by simpa using sq_le_sq.mp h₀)
    · exact abs_le.mp (by simpa using sq_le_sq.mp h₁)
    · simp [hLast]
  exact ⟨fun i => (hBound i).1, fun i => (hBound i).2⟩

theorem embeddedDisk_span_ne_top : Span embeddedDisk ≠ ⊤ := by
  let p : Ambient 3 →ₗ[ℝ] ℝ := LinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) 3 - LinearMap.proj 0
  have hSpan : Span embeddedDisk ≤ LinearMap.ker p := by
    apply Submodule.span_le.mpr
    rintro _ ⟨x, hx, rfl⟩
    apply LinearMap.mem_ker.mpr
    change Model.hom x (2 : Fin 3).succ - Model.hom x 0 = 0
    rw [Model.hom_succ, Model.hom_zero, hx.1, sub_self]
  intro h
  let v : Ambient 3 := fun i => if i = 3 then 1 else 0
  have hv : v ∈ Span embeddedDisk := by simp [h]
  have hp : p v = 0 := LinearMap.mem_ker.mp (hSpan hv)
  change v 3 - v 0 = 0 at hp
  norm_num [v, show (0 : Fin 4) ≠ 3 by decide] at hp

/-- The witness transport specializes to this proper-span control in the ambient array. -/
theorem strict_of_embeddedDisk_tensor_witness
    (hw : ∃ z ∈ PointedCone.maxTensorProduct (factorCone embeddedDisk) (factorCone embeddedDisk),
      z ∉ PointedCone.minTensorProduct (factorCone embeddedDisk) (factorCone embeddedDisk)) :
    (Model.modelData 3 3).minBody embeddedDisk embeddedDisk ⊂
      (Model.modelData 3 3).maxBody embeddedDisk embeddedDisk :=
  strict_of_tensor_witness embeddedDisk embeddedDisk embeddedDisk_isCompact embeddedDisk_isCompact hw

end EmbeddedDisk

end Comp1LeanBridge

#print axioms Comp1LeanBridge.factorCone_isClosed
#print axioms Comp1LeanBridge.factorCone_salient
#print axioms Comp1LeanBridge.factorCone_spans
#print axioms Comp1LeanBridge.isSimplexBody_of_factorCone_isSimplicial
#print axioms Comp1LeanBridge.embed_mem_maxBody
#print axioms Comp1LeanBridge.embed_injective
#print axioms Comp1LeanBridge.mass_pos
#print axioms Comp1LeanBridge.coordinate_witness_of_tensor_witness
#print axioms Comp1LeanBridge.strict_of_nonSimplex
#print axioms Comp1LeanBridge.minBody_eq_maxBody_iff
#print axioms Comp1LeanBridge.embeddedDisk_span_ne_top
#print axioms Comp1LeanBridge.strict_of_embeddedDisk_tensor_witness
