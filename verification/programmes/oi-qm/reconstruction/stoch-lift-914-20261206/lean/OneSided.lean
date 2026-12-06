import Mathlib.Analysis.InnerProductSpace.Orthonormal
import Mathlib.Analysis.InnerProductSpace.Orthogonal
import Mathlib.Data.Finsupp.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.BigOperators.Fin

/-!
# One-sided record laws on finite Walsh polynomials

Label model.  `Λ` is the set of nonzero character labels, on which the law's terms act by
bijections `σ i` (for the binary cubic rule under product Haar: `w ↦ A^{±1} w` and
`w ↦ z^{±e_k} w`).  A finite Walsh polynomial is a finitely supported coefficient function
`f : Λ →₀ ℝ`.  With orthonormal characters, the record-correlated defect `δ_O(f) = ‖P L f‖`
vanishes exactly when the coefficients of `L f` vanish on the record label set `G`
(`recordDefect_zero_iff_coeff`, below), so the one-sided question is a statement about `f`.
-/

open scoped InnerProductSpace

namespace StochLift

section Labels

variable {Λ ι : Type*} [Fintype ι]

/-- Coefficients of `L f` for `L = ∑ a i • W_{σ i}`, with `W_σ χ_w = χ_{σ w}`. -/
def lawCoeff (σ : ι → Λ ≃ Λ) (a : ι → ℝ) (f : Λ →₀ ℝ) (y : Λ) : ℝ :=
  ∑ i, a i * f ((σ i).symm y)

/-- **The one-sided question (finite Walsh form).**  An informative finite Walsh polynomial
supported on the record labels `G` whose law residual has no component on `G`
(`δ_O = 0`) and whose coefficient on the target label `β` is nonzero (`c ≠ 0`). -/
def RecordEscape (σ : ι → Λ ≃ Λ) (a : ι → ℝ) (G : Set Λ) (β : Λ) : Prop :=
  ∃ f : Λ →₀ ℝ, (↑f.support ⊆ G) ∧ (∀ y ∈ G, lawCoeff σ a f y = 0) ∧ f β ≠ 0

/-- **No escape for past-closed records (finite Walsh polynomials).**  Let `τ` grade the labels
so that each term shifts the grade by `d i`, and let `i₀` be the unique term of least shift,
with nonzero coefficient.  If the record labels are closed under `σ i₀` (for the wave law:
`A⁻¹`, i.e. past closure), every finite Walsh polynomial on `G` with `δ_O = 0` vanishes. -/
theorem eq_zero_of_pastClosed (σ : ι → Λ ≃ Λ) (a : ι → ℝ) (τ : Λ → ℤ) (d : ι → ℤ)
    (hτ : ∀ i w, τ (σ i w) = τ w + d i) (i₀ : ι) (hmin : ∀ i, i ≠ i₀ → d i₀ < d i)
    (ha : a i₀ ≠ 0) (G : Set Λ) (hG : ∀ x ∈ G, σ i₀ x ∈ G)
    (f : Λ →₀ ℝ) (hsupp : ↑f.support ⊆ G) (hlaw : ∀ y ∈ G, lawCoeff σ a f y = 0) :
    f = 0 := by
  classical
  by_contra hf
  have hne : f.support.Nonempty := Finsupp.support_nonempty_iff.mpr hf
  obtain ⟨x, hx, hxmin⟩ := f.support.exists_min_image τ hne
  have hy : σ i₀ x ∈ G := hG x (hsupp hx)
  have h := hlaw _ hy
  unfold lawCoeff at h
  rw [Finset.sum_eq_single i₀] at h
  · simp only [Equiv.symm_apply_apply] at h
    have : f x ≠ 0 := Finsupp.mem_support_iff.mp hx
    exact this ((mul_eq_zero.mp h).resolve_left ha)
  · intro i _ hi
    have hlt : τ ((σ i).symm (σ i₀ x)) < τ x := by
      have h1 := hτ i ((σ i).symm (σ i₀ x))
      have h2 := hτ i₀ x
      simp only [Equiv.apply_symm_apply] at h1
      have := hmin i hi
      omega
    have hnot : (σ i).symm (σ i₀ x) ∉ f.support := fun hm => absurd (hxmin _ hm) (not_le.mpr hlt)
    rw [Finsupp.notMem_support_iff.mp hnot, mul_zero]
  · intro h; exact absurd (Finset.mem_univ _) h

theorem not_recordEscape_of_pastClosed (σ : ι → Λ ≃ Λ) (a : ι → ℝ) (τ : Λ → ℤ) (d : ι → ℤ)
    (hτ : ∀ i w, τ (σ i w) = τ w + d i) (i₀ : ι) (hmin : ∀ i, i ≠ i₀ → d i₀ < d i)
    (ha : a i₀ ≠ 0) (G : Set Λ) (hG : ∀ x ∈ G, σ i₀ x ∈ G) (β : Λ) :
    ¬ RecordEscape σ a G β := by
  rintro ⟨f, hs, hl, hb⟩
  rw [eq_zero_of_pastClosed σ a τ d hτ i₀ hmin ha G hG f hs hl] at hb
  exact hb rfl

end Labels

section Hilbert

/-! Bridge to the Hilbert space: with orthonormal characters, `P (L F) = 0` for the closed record
subspace is equivalent to the vanishing of the coefficients of `L F` on `G`. -/

variable {Λ ι : Type*} [Fintype ι] {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The Walsh polynomial with coefficients `f`. -/
noncomputable def walsh (χ : Λ → E) (f : Λ →₀ ℝ) : E := f.sum fun w c => c • χ w

theorem inner_walsh (χ : Λ → E) (hχ : Orthonormal ℝ χ) (f : Λ →₀ ℝ) (y : Λ) :
    ⟪χ y, walsh χ f⟫_ℝ = f y := by
  classical
  unfold walsh
  rw [Finsupp.sum, inner_sum]
  simp_rw [inner_smul_right]
  by_cases hy : y ∈ f.support
  · rw [Finset.sum_eq_single y]
    · simp [hχ.1 y]
    · intro w _ hw; rw [hχ.2 (Ne.symm hw)]; ring
    · intro h; exact absurd hy h
  · rw [Finsupp.notMem_support_iff.mp hy]
    apply Finset.sum_eq_zero
    intro w hw
    have : y ≠ w := fun h => hy (h ▸ hw)
    rw [hχ.2 this]; ring

/-- Coefficient of `L F` at a label, for `L = ∑ a i • W i` with `W i (χ w) = χ (σ i w)`. -/
theorem inner_law_walsh (χ : Λ → E) (hχ : Orthonormal ℝ χ) (σ : ι → Λ ≃ Λ) (a : ι → ℝ)
    (W : ι → E →ₗ[ℝ] E) (hW : ∀ i w, W i (χ w) = χ (σ i w)) (f : Λ →₀ ℝ) (y : Λ) :
    ⟪χ y, ∑ i, a i • W i (walsh χ f)⟫_ℝ = lawCoeff σ a f y := by
  classical
  unfold lawCoeff
  rw [inner_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [inner_smul_right]
  congr 1
  -- W i (walsh f) = walsh (f ∘ (σ i).symm)
  have hmap : W i (walsh χ f) = walsh χ (Finsupp.equivMapDomain (σ i) f) := by
    unfold walsh
    rw [Finsupp.sum, map_sum, Finsupp.sum_equivMapDomain]
    simp [hW, Finsupp.sum]
  rw [hmap, inner_walsh χ hχ, Finsupp.equivMapDomain_apply]

/-- **`δ_O = 0` in coefficient form.**  If the residual `L F` of a finite Walsh polynomial is
orthogonal to a record subspace `K` containing the record characters, its coefficients vanish on
the record labels. -/
theorem lawCoeff_eq_zero_of_perp (χ : Λ → E) (hχ : Orthonormal ℝ χ) (σ : ι → Λ ≃ Λ)
    (a : ι → ℝ) (W : ι → E →ₗ[ℝ] E) (hW : ∀ i w, W i (χ w) = χ (σ i w)) (G : Set Λ)
    (K : Submodule ℝ E) (hK : ∀ y ∈ G, χ y ∈ K) (f : Λ →₀ ℝ)
    (hperp : ∑ i, a i • W i (walsh χ f) ∈ Kᗮ) : ∀ y ∈ G, lawCoeff σ a f y = 0 := by
  intro y hy
  rw [← inner_law_walsh χ hχ σ a W hW f y]
  exact Submodule.inner_right_of_mem_orthogonal (hK y hy) hperp

/-- **No escape for past-closed records, Hilbert form.**  Under the hypotheses of
`eq_zero_of_pastClosed`, a finite Walsh polynomial `F` on the record labels whose law residual is
orthogonal to the record subspace is zero; in particular it has no correlation with any target. -/
theorem walsh_eq_zero_of_pastClosed (χ : Λ → E) (hχ : Orthonormal ℝ χ) (σ : ι → Λ ≃ Λ)
    (a : ι → ℝ) (W : ι → E →ₗ[ℝ] E) (hW : ∀ i w, W i (χ w) = χ (σ i w))
    (τ : Λ → ℤ) (d : ι → ℤ) (hτ : ∀ i w, τ (σ i w) = τ w + d i) (i₀ : ι)
    (hmin : ∀ i, i ≠ i₀ → d i₀ < d i) (ha : a i₀ ≠ 0) (G : Set Λ) (hG : ∀ x ∈ G, σ i₀ x ∈ G)
    (K : Submodule ℝ E) (hK : ∀ y ∈ G, χ y ∈ K) (f : Λ →₀ ℝ) (hsupp : ↑f.support ⊆ G)
    (hperp : ∑ i, a i • W i (walsh χ f) ∈ Kᗮ) : walsh χ f = 0 := by
  have := eq_zero_of_pastClosed σ a τ d hτ i₀ hmin ha G hG f hsupp
    (lawCoeff_eq_zero_of_perp χ hχ σ a W hW G K hK f hperp)
  simp [this, walsh]

end Hilbert

section WaveModel

/-! Orbit coordinates for the binary cubic wave law.  Under product Haar every nonzero label has
a free `ℤ × ℤ³` orbit, so an orbit sector is `ℓ²(ℤ × ℤ³)` and the law's eight terms act by
translations: `U` by `(1,0)`, `U⁻¹` by `(-1,0)`, `T_{±e_k}` by `(0,±e_k)`.  The record labels on
the orbit form a subset `E ⊆ ℤ × ℤ³`. -/

/-- Orbit coordinates: time and the three spatial coordinates. -/
abbrev Orb := ℤ × (Fin 3 → ℤ)

/-- Shift of each law term: `0 ↦ U`, `1 ↦ U⁻¹`, `2,3,4 ↦ T_{e_k}`, `5,6,7 ↦ T_{-e_k}`. -/
def waveShift : Fin 8 → Orb
  | 0 => (1, 0)
  | 1 => (-1, 0)
  | 2 => (0, Pi.single 0 1)
  | 3 => (0, Pi.single 1 1)
  | 4 => (0, Pi.single 2 1)
  | 5 => (0, Pi.single 0 (-1))
  | 6 => (0, Pi.single 1 (-1))
  | 7 => (0, Pi.single 2 (-1))

/-- Coefficients of `L = U + U⁻¹ - (1/3) ∑_k (T_{e_k} + T_{-e_k})`. -/
noncomputable def waveCoeff : Fin 8 → ℝ
  | 0 => 1
  | 1 => 1
  | _ => -(1 / 3)

def waveσ (i : Fin 8) : Orb ≃ Orb := Equiv.addRight (waveShift i)

/-- **Past-closed record sets on an orbit admit no finite escape.**  If the record labels of an
orbit sector are closed under one step into the past, `(t,n) ↦ (t-1,n)`, no finite Walsh
polynomial on them has `δ_O = 0` and a nonzero coefficient on any label. -/
theorem wave_not_recordEscape (G : Set Orb) (hG : ∀ x ∈ G, x + (-1, 0) ∈ G) (β : Orb) :
    ¬ RecordEscape waveσ waveCoeff G β := by
  refine not_recordEscape_of_pastClosed waveσ waveCoeff Prod.fst (fun i => (waveShift i).1)
    ?_ 1 ?_ ?_ G ?_ β
  · intro i w; simp [waveσ]
  · intro i hi; fin_cases i <;> simp_all [waveShift]
  · simp [waveCoeff]
  · intro x hx; simpa [waveσ, waveShift] using hG x hx

/-- The finite-depth single-site window `{(t,0) : -K ≤ t ≤ 0}`. -/
def window (K : ℕ) : Set Orb := {x | x.2 = 0 ∧ -(K : ℤ) ≤ x.1 ∧ x.1 ≤ 0}

/-- The alternating field `∑_{m ≤ M} (-1)^m χ(u(-2m)_0)` in orbit coordinates:
`cos(π t / 2)` on the window of depth `2M`, zero elsewhere. -/
noncomputable def altField (M : ℕ) : Orb →₀ ℝ :=
  Finsupp.onFinset ((Finset.Icc (-(2 * M : ℤ)) 0) ×ˢ {(0 : Fin 3 → ℤ)})
    (fun x => if x.2 = 0 ∧ -(2 * M : ℤ) ≤ x.1 ∧ x.1 ≤ 0 then Real.cos (Real.pi * x.1 / 2) else 0)
    (by
      intro x hx
      by_contra h
      apply hx
      simp only [Finset.mem_product, Finset.mem_Icc, Finset.mem_singleton] at h
      rw [if_neg]
      tauto)

theorem altField_apply (M : ℕ) (x : Orb) :
    altField M x =
      if x.2 = 0 ∧ -(2 * M : ℤ) ≤ x.1 ∧ x.1 ≤ 0 then Real.cos (Real.pi * x.1 / 2) else 0 := rfl

theorem cos_pi_odd_div_two (t : ℤ) : Real.cos (Real.pi * ((2 * t + 1 : ℤ) : ℝ) / 2) = 0 := by
  have h : Real.pi * ((2 * t + 1 : ℤ) : ℝ) / 2 = (t : ℝ) * Real.pi + Real.pi / 2 := by
    push_cast; ring
  rw [h, Real.cos_add_pi_div_two, Real.sin_int_mul_pi, neg_zero]

/-- Time profile of `altField` on the spatial origin. -/
noncomputable def altTime (M : ℕ) (t : ℤ) : ℝ :=
  if -(2 * M : ℤ) ≤ t ∧ t ≤ 0 then Real.cos (Real.pi * t / 2) else 0

theorem altTime_cancel (M : ℕ) (t : ℤ) (hlo : -(2 * M : ℤ) ≤ t) (hhi : t ≤ 0) :
    altTime M (t - 1) + altTime M (t + 1) = 0 := by
  have hsum : Real.cos (Real.pi * ((t - 1 : ℤ) : ℝ) / 2)
      + Real.cos (Real.pi * ((t + 1 : ℤ) : ℝ) / 2) = 0 := by
    have h1 : Real.pi * ((t - 1 : ℤ) : ℝ) / 2 = Real.pi * t / 2 - Real.pi / 2 := by push_cast; ring
    have h2 : Real.pi * ((t + 1 : ℤ) : ℝ) / 2 = Real.pi * t / 2 + Real.pi / 2 := by push_cast; ring
    rw [h1, h2, Real.cos_sub, Real.cos_add, Real.cos_pi_div_two, Real.sin_pi_div_two]
    ring
  have hodd : ∀ u : ℤ, Real.cos (Real.pi * ((2 * u + 1 : ℤ) : ℝ) / 2) = 0 := cos_pi_odd_div_two
  unfold altTime
  split_ifs with h1 h2 h2
  · exact hsum
  · -- t + 1 > 0, so t = 0 and t - 1 = 2 * (-1) + 1
    have ht : t - 1 = 2 * (-1) + 1 := by omega
    rw [ht, hodd]; ring
  · -- t - 1 < -2M, so t = -2M and t + 1 = 2 * (-M) + 1
    have ht : t + 1 = 2 * (-(M : ℤ)) + 1 := by omega
    rw [ht, hodd]; ring
  · ring

theorem altField_eq_altTime (M : ℕ) (t : ℤ) : altField M (t, 0) = altTime M t := by
  simp [altField_apply, altTime]

theorem altField_snd_ne (M : ℕ) (x : Orb) (h : x.2 ≠ 0) : altField M x = 0 := by
  rw [altField_apply, if_neg]; tauto

theorem waveσ_symm_apply (i : Fin 8) (y : Orb) : (waveσ i).symm y = y - waveShift i := by
  simp [waveσ, sub_eq_add_neg]

theorem spatial_ne (k : Fin 3) (s : ℤ) (hs : s ≠ 0) : (0 : Fin 3 → ℤ) - Pi.single k s ≠ 0 := by
  intro h
  have := congrFun h k
  simp at this
  exact hs this

/-- **Finite-depth windows of even depth admit an exact escape** (counterexample to dropping
past closure).  On the single-site window of depth `2M`, the alternating field has `δ_O = 0`
and coefficient `1` on the current bit's label. -/
theorem window_recordEscape (M : ℕ) : RecordEscape waveσ waveCoeff (window (2 * M)) (0, 0) := by
  refine ⟨altField M, ?_, ?_, ?_⟩
  · intro x hx
    rw [Finset.mem_coe, Finsupp.mem_support_iff, altField_apply] at hx
    by_contra h
    apply hx
    rw [if_neg]
    simpa [window] using h
  · rintro ⟨t, n⟩ ⟨hn, hlo, hhi⟩
    simp only at hn hlo hhi
    subst hn
    unfold lawCoeff
    simp only [Fin.sum_univ_eight, waveσ_symm_apply]
    have e0 : altField M ((t, 0) - waveShift 0) = altTime M (t - 1) := by
      rw [← altField_eq_altTime]; simp [waveShift]
    have e1 : altField M ((t, 0) - waveShift 1) = altTime M (t + 1) := by
      rw [← altField_eq_altTime]; simp [waveShift]
    have hsp : ∀ i : Fin 8, 2 ≤ i.val → altField M ((t, 0) - waveShift i) = 0 := by
      intro i hi
      apply altField_snd_ne
      fin_cases i <;> simp at hi <;> simp only [waveShift, Prod.snd_sub] <;>
        exact spatial_ne _ _ (by norm_num)
    rw [e0, e1, hsp 2 (by decide), hsp 3 (by decide), hsp 4 (by decide), hsp 5 (by decide),
      hsp 6 (by decide), hsp 7 (by decide)]
    have := altTime_cancel M t (by exact_mod_cast hlo) hhi
    simp only [waveCoeff, mul_zero, add_zero, one_mul]
    exact this
  · rw [altField_apply, if_pos ⟨rfl, by omega, le_refl _⟩]
    simp

end WaveModel

end StochLift
