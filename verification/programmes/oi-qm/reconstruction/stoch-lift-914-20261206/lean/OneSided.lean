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
vanishes exactly when the coefficients of `L f` vanish on the record label set `G`, for the
record subspace equal to the closed span of the record characters: `lawCoeff_eq_zero_of_perp`
gives one direction (for any record subspace containing those characters) and
`perp_of_lawCoeff_eq_zero` the converse.  So the one-sided question is a statement about `f`.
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

/-- **Converse: coefficient form ⇒ `δ_O = 0`.**  If the coefficients of `L F` vanish on the record
labels, then `L F` is orthogonal to the closed span of the record characters, i.e. its projection
onto the record subspace is zero. -/
theorem perp_of_lawCoeff_eq_zero (χ : Λ → E) (hχ : Orthonormal ℝ χ) (σ : ι → Λ ≃ Λ)
    (a : ι → ℝ) (W : ι → E →ₗ[ℝ] E) (hW : ∀ i w, W i (χ w) = χ (σ i w)) (G : Set Λ)
    (f : Λ →₀ ℝ) (hcoef : ∀ y ∈ G, lawCoeff σ a f y = 0) :
    ∑ i, a i • W i (walsh χ f) ∈ (Submodule.span ℝ (χ '' G)).topologicalClosureᗮ := by
  rw [Submodule.orthogonal_closure, Submodule.mem_orthogonal]
  intro u hu
  induction hu using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨y, hy, rfl⟩ := hx
    rw [inner_law_walsh χ hχ σ a W hW f y]
    exact hcoef y hy
  | zero => simp
  | add x z _ _ hx hz => rw [inner_add_left, hx, hz, add_zero]
  | smul c x _ hx => rw [real_inner_smul_left, hx, mul_zero]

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

/-- **Past-closed record sets on an orbit admit no finite Walsh polynomial escape.**  If the record
labels of an orbit sector are closed under one step into the past, `(t,n) ↦ (t-1,n)`, no finite
Walsh polynomial on them has `δ_O = 0` (in coefficient form) and a nonzero coefficient on any
label.  Infinite (`ℓ²`) fields are not covered. -/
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
past closure).  On the single-site window of depth `2M`, the coefficients of `L f` for the
alternating field vanish on the window (so `δ_O = 0` by `perp_of_lawCoeff_eq_zero`, given the
identification of the window on the orbit) and its coefficient on the current bit's label is `1`. -/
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

section OddWindow

/-- The free path recurrence `g(t-1) + g(t+1) = 0` on `[-K, 0]`, with `g` zero outside, has only
the zero solution when `K` is odd. -/
theorem path_kernel_zero (g : ℤ → ℝ) (K : ℕ) (hK : Odd K)
    (hout : ∀ t, (t < -(K : ℤ) ∨ 0 < t) → g t = 0)
    (hrec : ∀ t, -(K : ℤ) ≤ t → t ≤ 0 → g (t - 1) + g (t + 1) = 0) : ∀ t, g t = 0 := by
  have bot : ∀ j : ℕ, g (-(K : ℤ) + 1 + 2 * j) = 0 := by
    intro j
    induction j with
    | zero =>
      have h := hrec (-(K : ℤ)) le_rfl (by omega)
      rw [hout _ (Or.inl (by omega)), zero_add] at h
      simpa using h
    | succ j ih =>
      by_cases hle : -(K : ℤ) + 2 + 2 * j ≤ 0
      · have h := hrec (-(K : ℤ) + 2 + 2 * j) (by omega) hle
        have e1 : -(K : ℤ) + 2 + 2 * j - 1 = -(K : ℤ) + 1 + 2 * j := by ring
        have e2 : -(K : ℤ) + 2 + 2 * j + 1 = -(K : ℤ) + 1 + 2 * ((j + 1 : ℕ) : ℤ) := by push_cast; ring
        rw [e1, ih, zero_add, e2] at h; exact h
      · exact hout _ (Or.inr (by push_cast; omega))
  have top : ∀ j : ℕ, g (-1 - 2 * j) = 0 := by
    intro j
    induction j with
    | zero =>
      have h := hrec 0 (by omega) le_rfl
      norm_num at h
      rw [hout 1 (Or.inr one_pos), add_zero] at h
      simpa using h
    | succ j ih =>
      by_cases hge : -(K : ℤ) ≤ -2 - 2 * j
      · have h := hrec (-2 - 2 * j) hge (by omega)
        have e1 : (-2 - 2 * (j : ℤ) - 1) = -1 - 2 * ((j + 1 : ℕ) : ℤ) := by push_cast; ring
        have e2 : (-2 - 2 * (j : ℤ) + 1) = -1 - 2 * (j : ℤ) := by ring
        rw [e2, ih, add_zero, e1] at h; exact h
      · exact hout _ (Or.inl (by push_cast; omega))
  intro t
  by_cases hr : t < -(K : ℤ) ∨ 0 < t
  · exact hout t hr
  · push Not at hr
    obtain ⟨k, hk⟩ := hK
    rcases Int.emod_two_eq_zero_or_one t with he | ho
    · have := bot ((t + K - 1) / 2).toNat
      rw [Int.toNat_of_nonneg (by omega)] at this
      convert this using 2; omega
    · have := top ((-1 - t) / 2).toNat
      rw [Int.toNat_of_nonneg (by omega)] at this
      convert this using 2; omega

/-- **Odd-depth single-site windows admit no escape.**  On the window of depth `2M+1` every
finite Walsh polynomial with `δ_O = 0` vanishes. -/
theorem window_odd_not_recordEscape (M : ℕ) (β : Orb) :
    ¬ RecordEscape waveσ waveCoeff (window (2 * M + 1)) β := by
  rintro ⟨f, hs, hl, hb⟩
  have hoff : ∀ x : Orb, x ∉ window (2 * M + 1) → f x = 0 := by
    intro x hx
    by_contra h
    exact hx (hs (Finsupp.mem_support_iff.mpr h))
  have hsp : ∀ (t : ℤ) (k : Fin 3) (s : ℤ), s ≠ 0 → f ((t, 0) - (0, Pi.single k s)) = 0 := by
    intro t k s hs'
    apply hoff
    rintro ⟨h2, -, -⟩
    have := congrFun h2 k
    simp at this
    exact hs' this
  set g : ℤ → ℝ := fun t => f (t, 0) with hg
  have hzero : ∀ t, g t = 0 := by
    apply path_kernel_zero g (2 * M + 1) ⟨M, rfl⟩
    · intro t ht
      apply hoff
      rintro ⟨-, h1, h2⟩
      push_cast at h1 h2
      omega
    · intro t h1 h2
      have h := hl (t, 0) ⟨rfl, by simpa using h1, h2⟩
      unfold lawCoeff at h
      simp only [Fin.sum_univ_eight, waveσ_symm_apply, waveShift] at h
      rw [hsp t 0 1 one_ne_zero, hsp t 1 1 one_ne_zero, hsp t 2 1 one_ne_zero,
        hsp t 0 (-1) (by norm_num), hsp t 1 (-1) (by norm_num),
        hsp t 2 (-1) (by norm_num)] at h
      simp only [waveCoeff, mul_zero, add_zero, one_mul, Prod.mk_sub_mk, sub_zero] at h
      simp only [hg]
      have e : t - -1 = t + 1 := by ring
      rw [e] at h
      exact h
  apply hb
  by_cases hβ : β.2 = 0
  · have := hzero β.1
    simp only [hg] at this
    rw [show β = (β.1, 0) from Prod.ext rfl hβ]; exact this
  · exact hoff β (fun h => hβ h.1)

end OddWindow

section SublatticeWindow

/-! The depth-2 window on the sublattice `2ℤ³`: records `u(0)`, `u(-1)`, `u(-2)` at the sites of
`2ℤ³`.  On the target's orbit its record set is `{(t,n) : n ∈ 2ℤ³, t even or t = -1}` (exact
label computation, `calc/window.py`, `calc/win2check.py`; the parity argument is [W]). -/

/-- Record set of the depth-2 window on `2ℤ³`, in orbit coordinates. -/
def window2 : Set Orb := {x | (∀ k, Even (x.2 k)) ∧ (Even x.1 ∨ x.1 = -1)}

/-- The field `χ(u(0)₀) - χ(u(-2)₀)` in orbit coordinates. -/
noncomputable def f2 : Orb →₀ ℝ := Finsupp.single (0, 0) 1 - Finsupp.single (-2, 0) 1

theorem f2_apply (x : Orb) :
    f2 x = (if x = (0, 0) then 1 else 0) - (if x = (-2, 0) then 1 else 0) := by
  simp only [f2, Finsupp.coe_sub, Pi.sub_apply, Finsupp.single_apply]
  congr 1 <;> split_ifs <;> simp_all [eq_comm]

/-- A label whose spatial part has an odd coordinate is not `(0,0)` or `(-2,0)`. -/
theorem f2_eq_zero_of_odd (x : Orb) (k : Fin 3) (hk : ¬ Even (x.2 k)) : f2 x = 0 := by
  rw [f2_apply, if_neg, if_neg]
  · ring
  · rintro rfl; exact hk (by simp)
  · rintro rfl; exact hk (by simp)

/-- **Exact escape on a cocompact finite-depth window (counterexample CE8).**  On the depth-2 window
over `2ℤ³`, the coefficients of `L f` for `χ(u(0)₀) - χ(u(-2)₀)` vanish on the record set (so
`δ_O = 0` by `perp_of_lawCoeff_eq_zero`) and its coefficient on the target label is `1`.  The
window fails the testability condition, so this is a counterexample, not an admissible escape. -/
theorem window2_recordEscape : RecordEscape waveσ waveCoeff window2 (0, 0) := by
  refine ⟨f2, ?_, ?_, ?_⟩
  · intro x hx
    rw [Finset.mem_coe, Finsupp.mem_support_iff, f2_apply] at hx
    by_cases h0 : x = (0, 0)
    · subst h0; exact ⟨fun k => by simp, Or.inl (by simp)⟩
    · by_cases h2 : x = (-2, 0)
      · subst h2; exact ⟨fun k => by simp, Or.inl (by decide)⟩
      · rw [if_neg h0, if_neg h2] at hx; simp at hx
  · rintro ⟨t, n⟩ ⟨hn, ht⟩
    simp only at hn ht
    unfold lawCoeff
    simp only [Fin.sum_univ_eight, waveσ_symm_apply]
    -- spatial terms: the spatial coordinate k becomes odd
    have hsp : ∀ (k : Fin 3) (s : ℤ), Odd s →
        f2 ((t, n) - (0, Pi.single k s)) = 0 := by
      intro k s hs
      apply f2_eq_zero_of_odd _ k
      simp only [Prod.snd_sub, Pi.sub_apply, Pi.single_eq_same]
      rw [Int.not_even_iff_odd]
      exact (hn k).sub_odd hs
    simp only [waveShift]
    rw [hsp 0 1 odd_one, hsp 1 1 odd_one, hsp 2 1 odd_one, hsp 0 (-1) (by decide),
      hsp 1 (-1) (by decide), hsp 2 (-1) (by decide)]
    simp only [waveCoeff, mul_zero, add_zero, one_mul, f2_apply, Prod.mk_sub_mk, sub_zero]
    by_cases hn0 : n = 0
    · subst hn0
      rcases ht with ht | ht
      · -- t even: t - 1 and t + 1 are odd, so neither is 0 or -2
        obtain ⟨r, hr⟩ := ht
        simp only [Prod.mk.injEq, and_true]
        rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]
        ring
      · subst ht
        simp only [Prod.mk.injEq, and_true]
        norm_num
    · have : ∀ c : ℤ, ((c, n) : Orb) ≠ (0, 0) ∧ ((c, n) : Orb) ≠ (-2, 0) := by
        intro c; constructor <;> intro h <;> exact hn0 (Prod.mk.inj h).2
      rw [if_neg (this _).1, if_neg (this _).2, if_neg (this _).1, if_neg (this _).2]
      ring
  · rw [f2_apply]; norm_num

end SublatticeWindow

end StochLift
