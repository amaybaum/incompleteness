import OIBridge.DiscreteCompletion

/-!
# FINCAP-1 (#1500, #1037): carriers that are unions of finite pieces

The statements are those registered in §3.2 of this directory's `PLAN.md`. The benchmark
definitions and lemmas below are copied, with their proofs and under their names, from
`../finprec-lean-1216-20261206/FinPrecHorizon.lean` at
`e91285aafa24ddecfa2e4f5f12196f55fd9e5fde`; each copy cites its source line.
-/

namespace OIBridge.FinCapOrbit

open OIBridge.StateMixingCoupling OIBridge.DiscreteCompletion

/-! ### Copied from FINPREC -/

/-- The quantum benchmark (FinPrecHorizon.lean:21). -/
noncomputable def gateLaw (θ : ℝ) (k : ℕ) : ℝ := ‖((rot θ) ^ k) 0 0‖ ^ 2

/-- FinPrecHorizon.lean:29. -/
theorem gateLaw_eq (θ : ℝ) (k : ℕ) : gateLaw θ k = Real.cos (k * θ) ^ 2 := by
  unfold gateLaw
  rw [rot_pow]
  simp only [rot, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
    Matrix.empty_val', Matrix.cons_val_fin_one]
  rw [Complex.norm_real, Real.norm_eq_abs, sq_abs]

/-- FinPrecHorizon.lean:36. -/
theorem gateLaw_eq_half (θ : ℝ) (k : ℕ) :
    gateLaw θ k = 1 / 2 + Real.cos (2 * (k * θ)) / 2 := by
  rw [gateLaw_eq, Real.cos_sq]

/-- FinPrecHorizon.lean:62. -/
theorem exists_pos_return {β : ℝ} (hβ : Irrational (β / Real.pi)) {δ : ℝ} (hδ : 0 < δ) :
    ∃ (n : ℕ) (m : ℤ), 0 < n ∧ 0 < |(n : ℝ) * β + m * (2 * Real.pi)| ∧
      |(n : ℝ) * β + m * (2 * Real.pi)| < δ := by
  set δ' := min δ Real.pi with hδ'
  have hδ'pos : 0 < δ' := lt_min hδ Real.pi_pos
  obtain ⟨k, m, hkm⟩ := dense_angles hβ (δ' / 2) (δ' / 2) (by positivity)
  set v := (k : ℝ) * β + m * (2 * Real.pi) with hv
  have hv0 : 0 < v := by
    have := (abs_lt.mp hkm).1; linarith
  have hv1 : v < δ' := by
    have := (abs_lt.mp hkm).2; linarith
  have hk : k ≠ 0 := by
    rintro rfl
    have hv' : v = m * (2 * Real.pi) := by rw [hv]; simp
    rw [hv'] at hv0 hv1
    have hpi := Real.pi_pos
    have hm : (0 : ℝ) < m := by
      by_contra h; push Not at h; nlinarith
    have hm1 : (1 : ℝ) ≤ m := by exact_mod_cast (Int.cast_pos.mp hm)
    have : δ' ≤ Real.pi := min_le_right _ _
    nlinarith
  rcases lt_or_gt_of_ne hk with hneg | hpos
  · refine ⟨(-k).toNat, -m, by omega, ?_, ?_⟩
    · have : ((-k).toNat : ℝ) = -(k : ℝ) := by
        rw [show (((-k).toNat : ℕ) : ℝ) = (((-k).toNat : ℤ) : ℝ) by norm_cast,
          Int.toNat_of_nonneg (by omega)]; push_cast; ring
      rw [this]; push_cast
      rw [show -(k : ℝ) * β + -(m : ℝ) * (2 * Real.pi) = -v by rw [hv]; ring, abs_neg]
      exact abs_pos.mpr hv0.ne'
    · have : ((-k).toNat : ℝ) = -(k : ℝ) := by
        rw [show (((-k).toNat : ℕ) : ℝ) = (((-k).toNat : ℤ) : ℝ) by norm_cast,
          Int.toNat_of_nonneg (by omega)]; push_cast; ring
      rw [this]; push_cast
      rw [show -(k : ℝ) * β + -(m : ℝ) * (2 * Real.pi) = -v by rw [hv]; ring, abs_neg,
        abs_of_pos hv0]
      exact lt_of_lt_of_le hv1 (min_le_left _ _)
  · refine ⟨k.toNat, m, by omega, ?_, ?_⟩
    · have : (k.toNat : ℝ) = (k : ℝ) := by
        rw [show ((k.toNat : ℕ) : ℝ) = ((k.toNat : ℤ) : ℝ) by norm_cast,
          Int.toNat_of_nonneg (by omega)]
      rw [this, ← hv]; exact abs_pos.mpr hv0.ne'
    · have : (k.toNat : ℝ) = (k : ℝ) := by
        rw [show ((k.toNat : ℕ) : ℝ) = ((k.toNat : ℤ) : ℝ) by norm_cast,
          Int.toNat_of_nonneg (by omega)]
      rw [this, ← hv, abs_of_pos hv0]
      exact lt_of_lt_of_le hv1 (min_le_left _ _)

/-- FinPrecHorizon.lean:111. -/
theorem exists_nat_step {v T : ℝ} (hv : 0 < v) (hT : 0 ≤ T) :
    ∃ ℓ : ℕ, |(ℓ : ℝ) * v - T| < v := by
  refine ⟨⌊T / v⌋₊, ?_⟩
  have h1 : (⌊T / v⌋₊ : ℝ) ≤ T / v := Nat.floor_le (div_nonneg hT hv.le)
  have h2 : T / v < ⌊T / v⌋₊ + 1 := Nat.lt_floor_add_one _
  have a : (⌊T / v⌋₊ : ℝ) * v ≤ T := by rwa [le_div_iff₀ hv] at h1
  have b : T < ((⌊T / v⌋₊ : ℝ) + 1) * v := by rwa [div_lt_iff₀ hv] at h2
  rw [abs_lt]; constructor <;> nlinarith

/-- FinPrecHorizon.lean:121. -/
theorem step_pos {v : ℝ} (hv : 0 < v) (t : ℝ) :
    ∃ (ℓ : ℕ) (M : ℤ), |(ℓ : ℝ) * v + M * (2 * Real.pi) - t| < v := by
  have hpi := Real.pi_pos
  have hT : 0 ≤ t - ⌊t / (2 * Real.pi)⌋ * (2 * Real.pi) := by
    have := Int.floor_le (t / (2 * Real.pi))
    rw [le_div_iff₀ (by positivity)] at this; linarith
  obtain ⟨ℓ, hℓ⟩ := exists_nat_step hv hT
  refine ⟨ℓ, ⌊t / (2 * Real.pi)⌋, ?_⟩
  have : (ℓ : ℝ) * v + (⌊t / (2 * Real.pi)⌋ : ℝ) * (2 * Real.pi) - t
      = (ℓ : ℝ) * v - (t - ⌊t / (2 * Real.pi)⌋ * (2 * Real.pi)) := by ring
  rw [this]; exact hℓ


/-- FinPrecHorizon.lean:135. -/
theorem forward_dense {β : ℝ} (hβ : Irrational (β / Real.pi)) (t : ℝ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ (j : ℕ) (m : ℤ), |(j : ℝ) * β + m * (2 * Real.pi) - t| < δ := by
  obtain ⟨n, m₀, hn, hv0, hvδ⟩ := exists_pos_return hβ hδ
  set v := (n : ℝ) * β + m₀ * (2 * Real.pi) with hv
  rcases lt_or_gt_of_ne (abs_pos.mp hv0) with hneg | hpos
  · obtain ⟨ℓ, M, hℓ⟩ := step_pos (neg_pos.mpr hneg) (-t)
    refine ⟨ℓ * n, ℓ * m₀ - M, ?_⟩
    rw [abs_of_neg hneg] at hvδ
    have : (((ℓ * n : ℕ) : ℝ) * β + ((ℓ * m₀ - M : ℤ) : ℝ) * (2 * Real.pi) - t)
        = -((ℓ : ℝ) * (-v) + M * (2 * Real.pi) - -t) := by
      rw [hv]; push_cast; ring
    rw [this, abs_neg]; linarith
  · obtain ⟨ℓ, M, hℓ⟩ := step_pos hpos t
    refine ⟨ℓ * n, ℓ * m₀ + M, ?_⟩
    rw [abs_of_pos hpos] at hvδ
    have : (((ℓ * n : ℕ) : ℝ) * β + ((ℓ * m₀ + M : ℤ) : ℝ) * (2 * Real.pi) - t)
        = (ℓ : ℝ) * v + M * (2 * Real.pi) - t := by
      rw [hv]; push_cast; ring
    rw [this]; linarith

/-! ### T1a: the horizon-uniform gap -/

/-- FinPrecHorizon.lean:158. -/
theorem benchmark_near {θ : ℝ} (hθ : Irrational (θ / Real.pi)) {P : ℕ} (hP : 0 < P) (k₀ : ℕ)
    (t : ℝ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ j : ℕ, |Real.cos (2 * (((k₀ + P * j : ℕ) : ℝ) * θ)) - Real.cos t| < δ := by
  have hβ : Irrational ((2 * P * θ) / Real.pi) := by
    have h := hθ.natCast_mul (m := 2 * P) (by omega)
    rw [show ((2 * P : ℕ) : ℝ) * (θ / Real.pi) = (2 * P * θ) / Real.pi by push_cast; ring] at h
    exact h
  obtain ⟨j, m, hjm⟩ := forward_dense hβ (t - 2 * (k₀ * θ)) hδ
  refine ⟨j, ?_⟩
  have hcos : Real.cos (2 * (((k₀ + P * j : ℕ) : ℝ) * θ))
      = Real.cos ((j : ℝ) * (2 * P * θ) + m * (2 * Real.pi) + 2 * (k₀ * θ)) := by
    rw [show (j : ℝ) * (2 * P * θ) + m * (2 * Real.pi) + 2 * (k₀ * θ)
        = 2 * (((k₀ + P * j : ℕ) : ℝ) * θ) + m * (2 * Real.pi) by push_cast; ring,
      Real.cos_add_int_mul_two_pi]
  rw [hcos]
  refine lt_of_le_of_lt (Real.abs_cos_sub_cos_le _ _) ?_
  have : (j : ℝ) * (2 * P * θ) + m * (2 * Real.pi) + 2 * (k₀ * θ) - t
      = (j : ℝ) * (2 * P * θ) + m * (2 * Real.pi) - (t - 2 * (k₀ * θ)) := by ring
  rw [this]; exact hjm

/-! ### Copied from FINPREC for the optional T-B3 -/

section Circle

open Complex

/-- De Moivre on the real unit circle (FinPrecHorizon.lean:337). -/
theorem circ_pow (x : ℝ) (k : ℕ) :
    ((Real.cos x : ℂ) + Real.sin x * I) ^ k = Real.cos (k * x) + Real.sin (k * x) * I := by
  rw [Complex.ofReal_cos, Complex.ofReal_sin, Complex.cos_add_sin_mul_I_pow,
    Complex.ofReal_cos, Complex.ofReal_sin]
  push_cast; ring_nf

/-- The benchmark node `z = e^{2iθ}` (FinPrecHorizon.lean:344). -/
noncomputable def zNode (θ : ℝ) : ℂ := (Real.cos (2 * θ) : ℂ) + Real.sin (2 * θ) * I

end Circle

/-- FinPrecHorizon.lean:950. -/
theorem periodic_cos_sum (θ : ℝ) (s : ℕ → ℝ) (l N : ℕ) (hs : ∀ k, |s k| ≤ 1)
    (hp : ∀ k, s (k + l) = s k) :
    |∑ k ∈ Finset.range N, s k * Real.cos (k * (2 * θ))| * |Real.sin (l * θ)| ≤ l := by
  set z : ℂ := zNode θ with hzdef
  have hzpow : ∀ k : ℕ, z ^ k = (Real.cos (k * (2 * θ)) : ℂ) + Real.sin (k * (2 * θ)) * Complex.I := by
    intro k; rw [hzdef, zNode, circ_pow]
  set u : ℕ → ℂ := fun k => (s k : ℂ) * z ^ k with hudef
  have hnormz : ∀ k : ℕ, ‖z ^ k‖ = 1 := by
    intro k
    have h2 : ‖z ^ k‖ ^ 2 = 1 := by
      rw [Complex.sq_norm, hzpow, Complex.normSq_apply]
      simp only [Complex.add_re, Complex.ofReal_re, Complex.mul_re, Complex.ofReal_im,
        Complex.I_re, Complex.I_im, Complex.add_im, Complex.mul_im]
      nlinarith [Real.sin_sq_add_cos_sq (k * (2 * θ))]
    have h0 := norm_nonneg (z ^ k)
    nlinarith
  have hu : ∀ k, ‖u k‖ ≤ 1 := by
    intro k
    simp only [hudef, norm_mul, hnormz, mul_one, Complex.norm_real, Real.norm_eq_abs]
    exact hs k
  have hre : (∑ k ∈ Finset.range N, u k).re
      = ∑ k ∈ Finset.range N, s k * Real.cos (k * (2 * θ)) := by
    rw [Complex.re_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    simp only [hudef, hzpow, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      Complex.add_re, Complex.add_im, Complex.mul_im, Complex.I_re, Complex.I_im]
    ring
  have hshift : z ^ l * ∑ k ∈ Finset.range N, u k = ∑ k ∈ Finset.Ico l (N + l), u k := by
    rw [Finset.sum_Ico_eq_sum_range, Nat.add_sub_cancel, Finset.mul_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    simp only [hudef]
    rw [show l + k = k + l from add_comm l k, hp k, pow_add]
    ring
  have hkey : (1 - z ^ l) * ∑ k ∈ Finset.range N, u k
      = ∑ k ∈ Finset.range l, u k - ∑ k ∈ Finset.Ico N (N + l), u k := by
    have h1 := Finset.sum_range_add_sum_Ico u (show l ≤ N + l by omega)
    have h2 := Finset.sum_range_add_sum_Ico u (show N ≤ N + l by omega)
    rw [sub_mul, one_mul, hshift]
    linear_combination h2 - h1
  have hbound : ‖(1 - z ^ l) * ∑ k ∈ Finset.range N, u k‖ ≤ 2 * l := by
    rw [hkey]
    have hA : ‖∑ k ∈ Finset.range l, u k‖ ≤ l := by
      refine (norm_sum_le _ _).trans ?_
      calc ∑ k ∈ Finset.range l, ‖u k‖ ≤ ∑ _k ∈ Finset.range l, (1 : ℝ) :=
            Finset.sum_le_sum fun k _ => hu k
        _ = l := by simp
    have hB : ‖∑ k ∈ Finset.Ico N (N + l), u k‖ ≤ l := by
      refine (norm_sum_le _ _).trans ?_
      calc ∑ k ∈ Finset.Ico N (N + l), ‖u k‖ ≤ ∑ _k ∈ Finset.Ico N (N + l), (1 : ℝ) :=
            Finset.sum_le_sum fun k _ => hu k
        _ = l := by simp
    calc ‖∑ k ∈ Finset.range l, u k - ∑ k ∈ Finset.Ico N (N + l), u k‖
        ≤ ‖∑ k ∈ Finset.range l, u k‖ + ‖∑ k ∈ Finset.Ico N (N + l), u k‖ := norm_sub_le _ _
      _ ≤ 2 * l := by linarith
  have hw : 2 * |Real.sin (l * θ)| ≤ ‖1 - z ^ l‖ := by
    have hsq : ‖1 - z ^ l‖ ^ 2 = (2 * |Real.sin (l * θ)|) ^ 2 := by
      rw [Complex.sq_norm, hzpow, Complex.normSq_apply]
      simp only [Complex.sub_re, Complex.one_re, Complex.add_re, Complex.ofReal_re,
        Complex.mul_re, Complex.ofReal_im, Complex.I_re, Complex.I_im, Complex.sub_im,
        Complex.one_im, Complex.add_im, Complex.mul_im]
      rw [mul_pow, sq_abs, show (l : ℝ) * (2 * θ) = 2 * (l * θ) by ring, Real.cos_two_mul,
        Real.sin_two_mul]
      linear_combination (4 * Real.cos (l * θ) ^ 2 - 4) * Real.sin_sq_add_cos_sq (l * θ)
    have h0 := norm_nonneg (1 - z ^ l)
    have h1 := abs_nonneg (Real.sin (l * θ))
    nlinarith
  have hre' : |∑ k ∈ Finset.range N, s k * Real.cos (k * (2 * θ))|
      ≤ ‖∑ k ∈ Finset.range N, u k‖ := by
    rw [← hre]; exact Complex.abs_re_le_norm _
  rw [norm_mul] at hbound
  have h0 := abs_nonneg (Real.sin (l * θ))
  have h1 := norm_nonneg (∑ k ∈ Finset.range N, u k)
  nlinarith
/-- FinPrecHorizon.lean:1026. -/
theorem sin_ge_of_dist {y δ : ℝ} (h : ∀ p : ℤ, δ ≤ |y - p|) : 2 * δ ≤ |Real.sin (Real.pi * y)| := by
  set p := round y
  set d := y - p with hd
  have hd2 : |d| ≤ 1 / 2 := abs_sub_round y
  have hδ : δ ≤ |d| := h p
  have hπ := Real.pi_pos
  have hsin : |Real.sin (Real.pi * y)| = |Real.sin (Real.pi * d)| := by
    rw [show Real.pi * y = Real.pi * d + p * Real.pi by rw [hd]; ring, Real.sin_add_int_mul_pi,
      abs_mul, abs_zpow, abs_neg, abs_one, one_zpow, one_mul]
  rw [hsin]
  have key : ∀ x : ℝ, 0 ≤ x → x ≤ 1 / 2 → 2 * x ≤ Real.sin (Real.pi * x) := by
    intro x hx0 hx1
    have := Real.mul_le_sin (x := Real.pi * x) (by positivity) (by nlinarith)
    rw [show 2 / Real.pi * (Real.pi * x) = 2 * x by field_simp] at this
    exact this
  rcases le_or_gt 0 d with h0 | h0
  · rw [abs_of_nonneg h0] at hd2 hδ
    have := key d h0 hd2
    rw [abs_of_nonneg (by linarith)]
    linarith
  · rw [abs_of_neg h0] at hd2 hδ
    have := key (-d) (by linarith) hd2
    rw [show Real.pi * -d = -(Real.pi * d) by ring, Real.sin_neg] at this
    rw [abs_of_neg (by linarith)]
    linarith

/-- FinPrecHorizon.lean:1053. -/
theorem sin_mul_ge_of_ba {θ c : ℝ}
    (hba : ∀ (p : ℤ) (q : ℕ), 0 < q → c / (q : ℝ) ^ 2 ≤ |θ / Real.pi - p / q|)
    {l : ℕ} (hl : 0 < l) : 2 * (c / l) ≤ |Real.sin (l * θ)| := by
  have hl' : (0 : ℝ) < l := by exact_mod_cast hl
  have hπ := Real.pi_ne_zero
  have h := sin_ge_of_dist (y := l * θ / Real.pi) (δ := c / l) (fun p => by
    have := hba p l hl
    have e : |(l : ℝ) * θ / Real.pi - p| = l * |θ / Real.pi - p / l| := by
      rw [show (l : ℝ) * θ / Real.pi - p = l * (θ / Real.pi - p / l) by field_simp,
        abs_mul, abs_of_pos hl']
    rw [e, div_le_iff₀ hl']
    rw [div_le_iff₀ (by positivity)] at this
    nlinarith [abs_nonneg (θ / Real.pi - p / l)])
  rwa [show Real.pi * (l * θ / Real.pi) = l * θ by field_simp] at h

/-! ### Definitions (§3.2) -/

noncomputable def realizedLawT {C : Type*} (g : Equiv.Perm C) (μ ξ : C → ℝ) (k : ℕ) : ℝ :=
  ∑' c, μ c * ξ ((g ^ k) c)
def FiniteOrbit {C : Type*} (g : Equiv.Perm C) (c : C) : Prop := ∃ l : ℕ, 0 < l ∧ (g ^ l) c = c

/-! ### Auxiliary lemmas (unregistered) -/

/-- FinPrecHorizon.lean:40. -/
theorem gateLaw_nonneg (θ : ℝ) (k : ℕ) : 0 ≤ gateLaw θ k := by
  rw [gateLaw_eq]; positivity

/-- FinPrecHorizon.lean:43. -/
theorem gateLaw_le_one (θ : ℝ) (k : ℕ) : gateLaw θ k ≤ 1 := by
  rw [gateLaw_eq]; exact Real.cos_sq_le_one _

theorem addRight_one_pow_apply (k : ℕ) (n : ℤ) : ((Equiv.addRight (1 : ℤ)) ^ k) n = n + k := by
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ', Equiv.Perm.mul_apply, ih]; simp; ring

theorem optionCongr_pow_apply {α : Type*} (e : Equiv.Perm α) (k : ℕ) (x : Option α) :
    ((Equiv.optionCongr e : Equiv.Perm (Option α)) ^ k) x = Option.map (e ^ k) x := by
  induction k generalizing x with
  | zero => cases x <;> simp
  | succ k ih =>
    rw [pow_succ', Equiv.Perm.mul_apply, ih, Equiv.optionCongr_apply, Option.map_map]
    rw [pow_succ']
    rfl

/-- The points outside a finite set carry no weight, so the weight on the set's complement is
small when the set is large. -/
theorem exists_finset_near {C : Type*} {f : C → ℝ} (hf : Summable f) {δ : ℝ} (hδ : 0 < δ) :
    ∃ s : Finset C, |∑ c ∈ s, f c - ∑' c, f c| < δ := by
  have h := hf.hasSum
  unfold HasSum at h
  obtain ⟨s, hs⟩ := (h.eventually (Metric.ball_mem_nhds _ hδ)).exists
  exact ⟨s, by simpa [Real.dist_eq] using hs⟩

/-- A finite set of points has a common period for those of its points that lie on finite
orbits. -/
theorem exists_common_period {C : Type*} (g : Equiv.Perm C) (s : Finset C) :
    ∃ P : ℕ, 0 < P ∧ ∀ c ∈ s, FiniteOrbit g c → (g ^ P) c = c := by
  classical
  let per : C → ℕ := fun c => if h : FiniteOrbit g c then h.choose else 1
  have hper : ∀ c, 0 < per c := by
    intro c
    by_cases h : FiniteOrbit g c
    · simp only [per, dif_pos h]; exact h.choose_spec.1
    · simp only [per, dif_neg h]; exact Nat.one_pos
  refine ⟨∏ c ∈ s, per c, Finset.prod_pos (fun c _ => hper c), fun c hc h => ?_⟩
  obtain ⟨q, hq⟩ := Finset.dvd_prod_of_mem per hc
  have hfix : (g ^ per c) c = c := by
    simp only [per, dif_pos h]; exact h.choose_spec.2
  rw [hq, pow_mul]
  exact Equiv.Perm.pow_apply_eq_self_of_apply_eq_self hfix q

/-! ### Registered statements (§3.2) -/

-- T-B1 (T, main): uniform ε-tracking of an irrational gate puts weight ≥ 1 - 2ε on infinite
-- orbits. Sharp: C-B4 attains equality. Vacuous for ε ≥ 1/2.
theorem aperiodic_mass_bound {C : Type*} (g : Equiv.Perm C) (μ ξ : C → ℝ)
    (hμ : ∀ c, 0 ≤ μ c) (hs : Summable μ) (hμ1 : ∑' c, μ c = 1)
    (hξ : ∀ c, 0 ≤ ξ c ∧ ξ c ≤ 1) {θ : ℝ} (hθ : Irrational (θ / Real.pi)) {ε : ℝ}
    (h : ∀ k, |realizedLawT g μ ξ k - gateLaw θ k| ≤ ε) :
    1 - 2 * ε ≤ ∑' c, {c | ¬ FiniteOrbit g c}.indicator μ c := by
  classical
  set A : Set C := {c | ¬ FiniteOrbit g c} with hA
  set f : C → ℝ := Aᶜ.indicator μ with hf
  set m := ∑' c, A.indicator μ c with hm
  have hAs : Summable (A.indicator μ) := hs.indicator _
  have hfs : Summable f := hs.indicator _
  have hsplit : ∀ c, A.indicator μ c + f c = μ c := fun c => Set.indicator_self_add_compl_apply A μ c
  have hf0 : ∀ c, 0 ≤ f c := fun c => Set.indicator_nonneg (fun c _ => hμ c) c
  have hfle : ∀ c, f c ≤ μ c := fun c => Set.indicator_le_self' (fun c _ => hμ c) c
  have hA0 : ∀ c, 0 ≤ A.indicator μ c := fun c => Set.indicator_nonneg (fun c _ => hμ c) c
  have htot : m + ∑' c, f c = 1 := by
    rw [hm, ← hAs.tsum_add hfs]; simp_rw [hsplit]; exact hμ1
  have hsumm : ∀ k, Summable (fun c => μ c * ξ ((g ^ k) c)) := fun k =>
    hs.of_nonneg_of_le (fun c => mul_nonneg (hμ c) (hξ _).1)
      (fun c => mul_le_of_le_one_right (hμ c) (hξ _).2)
  refine le_of_forall_pos_lt_add (fun δ hδ => ?_)
  obtain ⟨s, hs0⟩ := exists_finset_near hfs (show 0 < δ / 4 by positivity)
  obtain ⟨P, hP, hper⟩ := exists_common_period g s
  let p : ℕ → ℝ := fun k => ∑ c ∈ s, f c * ξ ((g ^ k) c)
  have hp : ∀ j, p (0 + P * j) = p 0 := by
    intro j
    refine Finset.sum_congr rfl (fun c hc => ?_)
    by_cases h : FiniteOrbit g c
    · rw [zero_add, pow_mul, Equiv.Perm.pow_apply_eq_self_of_apply_eq_self (hper c hc h) j,
        pow_zero, Equiv.Perm.one_apply]
    · have : f c = 0 := Set.indicator_of_notMem (by simpa [hA] using h) μ
      rw [this, zero_mul, zero_mul]
  have lower : ∀ k, p k ≤ realizedLawT g μ ξ k := by
    intro k
    refine le_trans (Finset.sum_le_sum (fun c _ => mul_le_mul_of_nonneg_right (hfle c) (hξ _).1))
      ((hsumm k).sum_le_tsum s (fun c _ => mul_nonneg (hμ c) (hξ _).1))
  have upper : ∀ k, realizedLawT g μ ξ k ≤ m + p k + δ / 4 := by
    intro k
    let h : C → ℝ := fun c => f c * (1 - ξ ((g ^ k) c))
    let G : C → ℝ := fun c => f c - (↑s : Set C).indicator h c
    have hhs : Summable ((↑s : Set C).indicator h) :=
      summable_of_ne_finset_zero (s := s) (fun c hc => Set.indicator_of_notMem (by simpa using hc) h)
    have hGs : Summable G := hfs.sub hhs
    have hpt : ∀ c, μ c * ξ ((g ^ k) c) ≤ A.indicator μ c + G c := by
      intro c
      have hx := hξ ((g ^ k) c)
      by_cases hcA : c ∈ A
      · have hfc : f c = 0 := Set.indicator_of_notMem (by simpa using hcA) μ
        have hAc : A.indicator μ c = μ c := Set.indicator_of_mem hcA μ
        have hhc : (↑s : Set C).indicator h c = 0 := by
          simp only [Set.indicator_apply, h, hfc]; split_ifs <;> simp
        simp only [G, hfc, hAc, hhc]
        nlinarith [hμ c]
      · have hfc : f c = μ c := Set.indicator_of_mem (by simpa using hcA) μ
        have hAc : A.indicator μ c = 0 := Set.indicator_of_notMem hcA μ
        simp only [G, hfc, hAc, Set.indicator_apply, h]
        split_ifs <;> nlinarith [hμ c]
    have hGsum : ∑' c, G c = ∑' c, f c - ∑ c ∈ s, f c + p k := by
      simp only [G]
      rw [hfs.tsum_sub hhs, tsum_eq_sum (s := s)
        (fun c hc => Set.indicator_of_notMem (by simpa using hc) h)]
      rw [Finset.sum_congr rfl (fun c hc => Set.indicator_of_mem (by simpa using hc) h)]
      simp only [h, p, mul_sub, mul_one, Finset.sum_sub_distrib]
      ring
    have hle := (hsumm k).tsum_le_tsum hpt (hAs.add hGs)
    rw [hAs.tsum_add hGs, hGsum, ← hm] at hle
    have := (abs_lt.mp hs0).1
    unfold realizedLawT
    linarith
  obtain ⟨j₁, h₁⟩ := benchmark_near hθ hP 0 0 (show 0 < δ / 4 by positivity)
  obtain ⟨j₂, h₂⟩ := benchmark_near hθ hP 0 Real.pi (show 0 < δ / 4 by positivity)
  rw [Real.cos_zero] at h₁
  rw [Real.cos_pi] at h₂
  have b₁ := gateLaw_eq_half θ (0 + P * j₁)
  have b₂ := gateLaw_eq_half θ (0 + P * j₂)
  have t₁ := abs_le.mp (h (0 + P * j₁))
  have t₂ := abs_le.mp (h (0 + P * j₂))
  have u₁ := upper (0 + P * j₁)
  have l₂ := lower (0 + P * j₂)
  rw [hp] at u₁ l₂
  have c₁ := (abs_lt.mp h₁).1
  have c₂ := (abs_lt.mp h₂).2
  linarith

-- T-B1c (T, corollary): carriers whose weight lies on finite orbits, of any cardinality, fail at
-- every ε < 1/2. The threshold is sharp: the fair coin (C-B4 at m = 0) has error 1/2.
theorem locallyFinite_no_uniform {C : Type*} (g : Equiv.Perm C) (μ ξ : C → ℝ)
    (hμ : ∀ c, 0 ≤ μ c) (hs : Summable μ) (hμ1 : ∑' c, μ c = 1)
    (hξ : ∀ c, 0 ≤ ξ c ∧ ξ c ≤ 1) (hfin : ∀ c, 0 < μ c → FiniteOrbit g c)
    {θ : ℝ} (hθ : Irrational (θ / Real.pi)) {ε : ℝ} (hε : ε < 1 / 2) :
    ¬ ∀ k, |realizedLawT g μ ξ k - gateLaw θ k| ≤ ε := by
  intro h
  have hb := aperiodic_mass_bound g μ ξ hμ hs hμ1 hξ hθ h
  have h0 : ∑' c, {c | ¬ FiniteOrbit g c}.indicator μ c = 0 := by
    have hz : {c | ¬ FiniteOrbit g c}.indicator μ = 0 := by
      funext c
      by_cases hc : c ∈ {c | ¬ FiniteOrbit g c}
      · rw [Set.indicator_of_mem hc]
        by_contra hne
        exact hc (hfin c (lt_of_le_of_ne (hμ c) (Ne.symm hne)))
      · exact Set.indicator_of_notMem hc μ
    rw [hz]; simp
  linarith

-- T-B2 (T, corollary for #1500): no exact or uniformly ε-close (ε < 1/2) model lives on a
-- carrier covered by finite g-invariant pieces, nested or not. The hypotheses hinv and hcov are
-- equivalent to every orbit being finite, so T-B2 is a two-line corollary of T-B1c.
theorem no_invariant_tower {C : Type*} (g : Equiv.Perm C) (P : ℕ → Finset C)
    (hinv : ∀ n, ∀ c ∈ P n, g c ∈ P n) (hcov : ∀ c, ∃ n, c ∈ P n) (μ ξ : C → ℝ)
    (hμ : ∀ c, 0 ≤ μ c) (hs : Summable μ) (hμ1 : ∑' c, μ c = 1)
    (hξ : ∀ c, 0 ≤ ξ c ∧ ξ c ≤ 1) {θ : ℝ} (hθ : Irrational (θ / Real.pi)) {ε : ℝ}
    (hε : ε < 1 / 2) : ¬ ∀ k, |realizedLawT g μ ξ k - gateLaw θ k| ≤ ε := by
  classical
  refine locallyFinite_no_uniform g μ ξ hμ hs hμ1 hξ (fun c _ => ?_) hθ hε
  obtain ⟨n, hn⟩ := hcov c
  have hmap : ∀ k : ℕ, (g ^ k) c ∈ P n := by
    intro k
    induction k with
    | zero => simpa using hn
    | succ k ih => rw [pow_succ', Equiv.Perm.mul_apply]; exact hinv n _ ih
  have key : ∀ a b : ℕ, a < b → (g ^ a) c = (g ^ b) c → FiniteOrbit g c := by
    intro a b hab he
    refine ⟨b - a, by omega, (g ^ a).injective ?_⟩
    rw [← Equiv.Perm.mul_apply, ← pow_add, Nat.add_sub_cancel' hab.le, he]
  obtain ⟨a, -, b, -, hab, he⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to
    (s := Finset.range ((P n).card + 1)) (t := P n) (f := fun k => (g ^ k) c)
    (by simp) (fun k _ => hmap k)
  rcases lt_or_gt_of_ne hab with hlt | hlt
  · exact key a b hlt he
  · exact key b a hlt he.symm

-- T-B3 (T, optional): FINPREC's rate with a mass term. For badly approximable θ, if the
-- finite-orbit points have periods ≤ L, tracking within ε to horizon K forces
--   2c((1/4 - ε - m)(K + 1) - E) ≤ L²,   m the weight on infinite orbits,
-- with E = 1/(2|sin θ|) + 1/(4|sin 2θ|) as in `carrier_lower_rate`.
theorem lower_rate_mass {C : Type*} (g : Equiv.Perm C) (μ ξ : C → ℝ)
    (hμ : ∀ c, 0 ≤ μ c) (hs : Summable μ) (hμ1 : ∑' c, μ c = 1)
    (hξ : ∀ c, 0 ≤ ξ c ∧ ξ c ≤ 1) {θ c₀ ε : ℝ} (hc : 0 < c₀)
    (hba : ∀ (p : ℤ) (q : ℕ), 0 < q → c₀ / (q : ℝ) ^ 2 ≤ |θ / Real.pi - p / q|)
    (L K : ℕ) (hL : ∀ c, FiniteOrbit g c → ∃ l, 0 < l ∧ l ≤ L ∧ (g ^ l) c = c)
    (h : ∀ k ≤ K, |realizedLawT g μ ξ k - gateLaw θ k| ≤ ε) :
    2 * c₀ * ((1 / 4 - ε - ∑' c, {c | ¬ FiniteOrbit g c}.indicator μ c) * (K + 1)
      - (1 / (2 * |Real.sin θ|) + 1 / (4 * |Real.sin (2 * θ)|))) ≤ (L : ℝ) ^ 2 := by
  classical
  have hs1 : 0 < |Real.sin θ| := by
    have := sin_mul_ge_of_ba hba (l := 1) one_pos
    rw [Nat.cast_one, one_mul] at this
    linarith [div_pos hc (show (0 : ℝ) < ((1 : ℕ) : ℝ) by norm_num)]
  have hs2 : 0 < |Real.sin (2 * θ)| := by
    have := sin_mul_ge_of_ba hba (l := 2) two_pos
    have hp : 0 < 2 * (c₀ / ((2 : ℕ) : ℝ)) := by positivity
    push_cast at this hp
    linarith
  set A : Set C := {c | ¬ FiniteOrbit g c} with hA
  set m := ∑' c, A.indicator μ c with hm
  have hAs : Summable (A.indicator μ) := hs.indicator _
  have hBs : Summable (Aᶜ.indicator μ) := hs.indicator _
  have hsplit : ∀ c, A.indicator μ c + Aᶜ.indicator μ c = μ c :=
    fun c => Set.indicator_self_add_compl_apply A μ c
  have hm0 : 0 ≤ m := tsum_nonneg (fun c => Set.indicator_nonneg (fun c _ => hμ c) c)
  have htot : m + ∑' c, Aᶜ.indicator μ c = 1 := by
    rw [hm, ← hAs.tsum_add hBs]; simp_rw [hsplit]; exact hμ1
  set Cs : ℕ → ℝ := fun k => Real.cos (k * (2 * θ)) with hCs
  set S : C → ℝ := fun c => ∑ k ∈ Finset.range (K + 1), ξ ((g ^ k) c) * Cs k with hS
  set Q : ℝ := (L : ℝ) ^ 2 / (2 * c₀) with hQ
  have hQ0 : 0 ≤ Q := by positivity
  have hSall : ∀ c, |S c| ≤ K + 1 := by
    intro c
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    calc ∑ k ∈ Finset.range (K + 1), |ξ ((g ^ k) c) * Cs k|
        ≤ ∑ _k ∈ Finset.range (K + 1), (1 : ℝ) := by
          refine Finset.sum_le_sum fun k _ => ?_
          rw [abs_mul]
          have h1 := hξ ((g ^ k) c)
          have h2 : |Cs k| ≤ 1 := Real.abs_cos_le_one _
          rw [abs_of_nonneg h1.1]
          nlinarith [abs_nonneg (Cs k)]
      _ = K + 1 := by simp
  have hSfin : ∀ c, FiniteOrbit g c → |S c| ≤ Q := by
    intro c hc
    obtain ⟨l, hl0, hlL, hret⟩ := hL c hc
    have hper := periodic_cos_sum θ (fun k => ξ ((g ^ k) c)) l (K + 1)
      (fun k => by have := hξ ((g ^ k) c); rw [abs_le]; constructor <;> linarith)
      (fun k => by
        show ξ ((g ^ (k + l)) c) = ξ ((g ^ k) c)
        rw [pow_add, Equiv.Perm.mul_apply, hret])
    have hsin := sin_mul_ge_of_ba hba hl0
    have hl' : (0 : ℝ) < l := by exact_mod_cast hl0
    have hlL' : (l : ℝ) ≤ L := by exact_mod_cast hlL
    set X := |S c| with hX
    have hX0 : 0 ≤ X := abs_nonneg _
    have h1 : X * (2 * (c₀ / l)) ≤ l := (mul_le_mul_of_nonneg_left hsin hX0).trans hper
    have h2 : X * (2 * c₀) ≤ (l : ℝ) ^ 2 := by
      have : X * (2 * (c₀ / l)) * l = X * (2 * c₀) := by field_simp
      nlinarith
    rw [hQ, le_div_iff₀ (by positivity)]
    nlinarith
  have hterm : ∀ k, Summable (fun c => μ c * ξ ((g ^ k) c) * Cs k) := by
    intro k
    refine Summable.of_norm_bounded hs (fun c => ?_)
    rw [Real.norm_eq_abs, abs_mul, abs_mul, abs_of_nonneg (hμ c), abs_of_nonneg (hξ _).1]
    have h1 := hξ ((g ^ k) c)
    have h2 : |Cs k| ≤ 1 := Real.abs_cos_le_one _
    have h3 := hμ c
    nlinarith [abs_nonneg (Cs k), mul_nonneg h3 h1.1]
  set R := ∑ k ∈ Finset.range (K + 1), realizedLawT g μ ξ k * Cs k with hR
  have hRe : R = ∑' c, μ c * S c := by
    rw [hR]
    have : ∀ k, realizedLawT g μ ξ k * Cs k = ∑' c, μ c * ξ ((g ^ k) c) * Cs k := by
      intro k; unfold realizedLawT; rw [tsum_mul_right]
    simp only [this]
    rw [← Summable.tsum_finsetSum (fun k _ => hterm k)]
    refine tsum_congr (fun c => ?_)
    rw [hS, Finset.mul_sum]
    refine Finset.sum_congr rfl (fun k _ => ?_)
    ring
  have hpt : ∀ c, μ c * S c ≤ Aᶜ.indicator μ c * Q + A.indicator μ c * (K + 1) := by
    intro c
    by_cases hcA : c ∈ A
    · rw [Set.indicator_of_mem hcA, Set.indicator_of_notMem (by simpa using hcA), zero_mul,
        zero_add]
      exact mul_le_mul_of_nonneg_left ((le_abs_self _).trans (hSall c)) (hμ c)
    · rw [Set.indicator_of_notMem hcA, Set.indicator_of_mem (by simpa using hcA), zero_mul,
        add_zero]
      have hfo : FiniteOrbit g c := by simpa [hA] using hcA
      exact mul_le_mul_of_nonneg_left ((le_abs_self _).trans (hSfin c hfo)) (hμ c)
  have hlhs : Summable (fun c => μ c * S c) := by
    refine Summable.of_norm_bounded (g := fun c => μ c * (K + 1)) (hs.mul_right _) (fun c => ?_)
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (hμ c)]
    exact mul_le_mul_of_nonneg_left (hSall c) (hμ c)
  have hRle : R ≤ Q + m * (K + 1) := by
    rw [hRe]
    have h1 := hlhs.tsum_le_tsum hpt ((hBs.mul_right Q).add (hAs.mul_right _))
    rw [(hBs.mul_right Q).tsum_add (hAs.mul_right _), hBs.tsum_mul_right, hAs.tsum_mul_right,
      ← hm] at h1
    have : ∑' c, Aᶜ.indicator μ c = 1 - m := by linarith
    rw [this] at h1
    nlinarith
  -- the benchmark sum
  set B := ∑ k ∈ Finset.range (K + 1), gateLaw θ k * Cs k with hB
  have hB1 := periodic_cos_sum θ (fun _ => 1) 1 (K + 1) (fun _ => by simp) (fun _ => rfl)
  have hB2 := periodic_cos_sum (2 * θ) (fun _ => 1) 1 (K + 1) (fun _ => by simp) (fun _ => rfl)
  simp only [one_mul, Nat.cast_one] at hB1 hB2
  set U := ∑ k ∈ Finset.range (K + 1), Real.cos (k * (2 * θ))
  set V := ∑ k ∈ Finset.range (K + 1), Real.cos (k * (2 * (2 * θ)))
  have hBe : B = U / 2 + (K + 1) / 4 + V / 4 := by
    rw [hB]
    have : ∀ k : ℕ, gateLaw θ k * Cs k
        = Real.cos (k * (2 * θ)) / 2 + 1 / 4 + Real.cos (k * (2 * (2 * θ))) / 4 := by
      intro k
      rw [gateLaw_eq_half, hCs]
      simp only
      rw [show 2 * ((k : ℝ) * θ) = k * (2 * θ) by ring]
      have := Real.cos_sq ((k : ℝ) * (2 * θ))
      rw [show 2 * ((k : ℝ) * (2 * θ)) = k * (2 * (2 * θ)) by ring] at this
      linear_combination this / 2
    simp only [this, Finset.sum_add_distrib, ← Finset.sum_div, Finset.sum_const,
      Finset.card_range, nsmul_eq_mul]
    push_cast; ring
  have hU : |U| ≤ 1 / |Real.sin θ| := by rw [le_div_iff₀ hs1]; exact hB1
  have hV : |V| ≤ 1 / |Real.sin (2 * θ)| := by rw [le_div_iff₀ hs2]; exact hB2
  have hBge : (K + 1 : ℝ) / 4 - (1 / (2 * |Real.sin θ|) + 1 / (4 * |Real.sin (2 * θ)|)) ≤ B := by
    rw [hBe]
    have e1 : 1 / (2 * |Real.sin θ|) = (1 / |Real.sin θ|) / 2 := by field_simp
    have e2 : 1 / (4 * |Real.sin (2 * θ)|) = (1 / |Real.sin (2 * θ)|) / 4 := by field_simp
    rw [e1, e2]
    have := neg_abs_le U
    have := neg_abs_le V
    linarith
  -- the tracking error
  have hD : |R - B| ≤ ε * (K + 1) := by
    rw [hR, hB, ← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    calc ∑ k ∈ Finset.range (K + 1), |realizedLawT g μ ξ k * Cs k - gateLaw θ k * Cs k|
        ≤ ∑ _k ∈ Finset.range (K + 1), ε := by
          refine Finset.sum_le_sum fun k hk => ?_
          rw [← sub_mul, abs_mul]
          have hk' : k ≤ K := by rw [Finset.mem_range] at hk; omega
          have h1 := h k hk'
          have h2 : |Cs k| ≤ 1 := Real.abs_cos_le_one _
          have h3 := abs_nonneg (realizedLawT g μ ξ k - gateLaw θ k)
          nlinarith [abs_nonneg (Cs k)]
      _ = ε * (K + 1) := by simp; ring
  have hfin : (1 / 4 - ε - m) * (K + 1)
      - (1 / (2 * |Real.sin θ|) + 1 / (4 * |Real.sin (2 * θ)|)) ≤ Q := by
    have := (abs_le.mp hD).1
    nlinarith
  rw [hQ, le_div_iff₀ (by positivity)] at hfin
  linarith

-- C-B1 (CC): infinite orbits are needed. The counter on ℤ is exact, with all its weight on
-- an infinite orbit.
theorem counter_exactT (θ : ℝ) (k : ℕ) :
    realizedLawT (Equiv.addRight (1 : ℤ)) (Pi.single 0 1) (fun n : ℤ => Real.cos (n * θ) ^ 2) k
      = gateLaw θ k := by
  unfold realizedLawT
  rw [tsum_eq_single 0 (fun n hn => by simp [Pi.single_eq_of_ne hn]), gateLaw_eq,
    addRight_one_pow_apply]
  simp
theorem counter_aperiodic : ∀ n : ℤ, ¬ FiniteOrbit (Equiv.addRight (1 : ℤ)) n := by
  rintro n ⟨l, hl, h⟩
  rw [addRight_one_pow_apply] at h
  omega

-- C-B2 (CC): irrationality is needed. At θ = π/2 a two-state cycle is exact, and every orbit
-- is finite.
theorem rational_exactT : ∃ (g : Equiv.Perm (Fin 2)) (μ ξ : Fin 2 → ℝ), (∀ i, 0 ≤ μ i) ∧
    ∑' i, μ i = 1 ∧ (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧ (∀ i, FiniteOrbit g i) ∧
    ∀ k, realizedLawT g μ ξ k = gateLaw (Real.pi / 2) k := by
  classical
  let g : Equiv.Perm (Fin 2) := Equiv.swap 0 1
  let e : Fin 2 → ℝ := fun i => if i = 0 then 1 else 0
  have hpow : ∀ k : ℕ, (g ^ k) 0 = if Even k then 0 else 1 := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [pow_succ', Equiv.Perm.mul_apply, ih]
      simp only [Nat.even_add_one]
      by_cases hk : Even k
      · simp [hk, g]
      · simp [hk, g]
  refine ⟨g, e, e, fun i => ?_, ?_, fun i => ?_, fun i => ⟨2, by norm_num, ?_⟩, fun k => ?_⟩
  · simp only [e]; split_ifs <;> norm_num
  · rw [tsum_fintype, Fin.sum_univ_two]; simp [e]
  · simp only [e]; split_ifs <;> norm_num
  · rw [pow_two, Equiv.swap_mul_self]; rfl
  · unfold realizedLawT
    rw [tsum_fintype, Fin.sum_univ_two, gateLaw_eq_half, hpow]
    have hc : Real.cos (2 * (k * (Real.pi / 2))) = (-1) ^ k := by
      rw [show 2 * ((k : ℝ) * (Real.pi / 2)) = k * Real.pi by ring, Real.cos_nat_mul_pi]
    rw [hc]
    rcases Nat.even_or_odd k with hk | hk
    · simp [hk, hk.neg_one_pow, e]; norm_num
    · simp [Nat.not_even_iff_odd.mpr hk, hk.neg_one_pow, e]; norm_num

-- C-B3 (C): on a finite carrier, realizedLawT is FINPREC's sum, and every orbit is finite.
theorem realizedLawT_fintype {C : Type*} [Fintype C] (g : Equiv.Perm C) (μ ξ : C → ℝ) (k : ℕ) :
    realizedLawT g μ ξ k = ∑ c, μ c * ξ ((g ^ k) c) := by
  unfold realizedLawT
  exact tsum_fintype _
theorem finiteOrbit_of_finite {C : Type*} [Finite C] (g : Equiv.Perm C) (c : C) : FiniteOrbit g c := by
  exact ⟨orderOf g, orderOf_pos g, by rw [pow_orderOf_eq_one]; rfl⟩

-- C-B4 (CC, sharpness of T-B1 and of T-B1c's threshold): the counter with weight m plus a
-- fixed point with weight 1 - m and response 1/2. Its law is valid, its uniform error is exactly
-- (1 - m)/2, attained at k = 0, and its weight on infinite orbits is m, so T-B1 holds with
-- equality at ε = (1 - m)/2. At m = 0 it is FINPREC's fair coin (`coin_le_half`).
def mixPerm : Equiv.Perm (Option ℤ) := Equiv.optionCongr (Equiv.addRight (1 : ℤ))
noncomputable def mixLaw (m : ℝ) (c : Option ℤ) : ℝ := Option.elim c (1 - m) (Pi.single 0 m)
noncomputable def mixResp (θ : ℝ) (c : Option ℤ) : ℝ :=
  Option.elim c (1 / 2) (fun n : ℤ => Real.cos (n * θ) ^ 2)
theorem mixture_sharp (θ : ℝ) {m : ℝ} (hm0 : 0 ≤ m) (hm1 : m ≤ 1) :
    (∀ c, 0 ≤ mixLaw m c) ∧ Summable (mixLaw m) ∧ ∑' c, mixLaw m c = 1 ∧
    (∀ c, 0 ≤ mixResp θ c ∧ mixResp θ c ≤ 1) ∧
    (∀ k, |realizedLawT mixPerm (mixLaw m) (mixResp θ) k - gateLaw θ k| ≤ (1 - m) / 2) ∧
    |realizedLawT mixPerm (mixLaw m) (mixResp θ) 0 - gateLaw θ 0| = (1 - m) / 2 ∧
    ∑' c, {c | ¬ FiniteOrbit mixPerm c}.indicator (mixLaw m) c = m := by
  classical
  have hpow : ∀ (k : ℕ) (x : Option ℤ),
      (mixPerm ^ k) x = Option.map ((Equiv.addRight (1 : ℤ)) ^ k) x := fun k x => by
    unfold mixPerm; exact optionCongr_pow_apply _ k x
  let s : Finset (Option ℤ) := {none, some 0}
  have hns : (none : Option ℤ) ≠ some 0 := by simp
  have hout : ∀ c ∉ s, mixLaw m c = 0 := by
    intro c hc
    cases c with
    | none => simp [s] at hc
    | some n =>
      have hn : n ≠ 0 := by rintro rfl; simp [s] at hc
      simp [mixLaw, Pi.single_eq_of_ne hn]
  have hlaw : ∀ k, realizedLawT mixPerm (mixLaw m) (mixResp θ) k
      = (1 - m) * (1 / 2) + m * gateLaw θ k := by
    intro k
    unfold realizedLawT
    rw [tsum_eq_sum (s := s) (fun c hc => by rw [hout c hc, zero_mul]), Finset.sum_pair hns,
      hpow, hpow, gateLaw_eq]
    simp [mixLaw, mixResp]
  have hfo_none : FiniteOrbit mixPerm none := ⟨1, Nat.one_pos, by rw [hpow]; rfl⟩
  have hfo_some : ∀ n : ℤ, ¬ FiniteOrbit mixPerm (some n) := by
    rintro n ⟨l, hl, h⟩
    rw [hpow] at h
    simp only [Option.map_some, Option.some.injEq, addRight_one_pow_apply] at h
    omega
  refine ⟨fun c => ?_, summable_of_ne_finset_zero hout, ?_, fun c => ?_, fun k => ?_, ?_, ?_⟩
  · cases c with
    | none => simp [mixLaw]; linarith
    | some n =>
      by_cases hn : n = 0
      · subst hn; simp [mixLaw, hm0]
      · simp [mixLaw, Pi.single_eq_of_ne hn]
  · rw [tsum_eq_sum (s := s) hout, Finset.sum_pair hns]
    simp [mixLaw]
  · cases c with
    | none => simp [mixResp]; norm_num
    | some n =>
      simp only [mixResp, Option.elim_some]
      exact ⟨by positivity, Real.cos_sq_le_one _⟩
  · rw [hlaw]
    have h0 := gateLaw_nonneg θ k
    have h1 := gateLaw_le_one θ k
    rw [abs_le]
    constructor <;> nlinarith
  · rw [hlaw]
    have hg : gateLaw θ 0 = 1 := by rw [gateLaw_eq]; simp
    rw [hg, show (1 - m) * (1 / 2) + m * 1 - 1 = -((1 - m) / 2) by ring, abs_neg,
      abs_of_nonneg (by linarith)]
  · rw [tsum_eq_sum (s := s) (fun c hc => by
        simp only [Set.indicator_apply]; split_ifs <;> simp [hout c hc]),
      Finset.sum_pair hns]
    rw [Set.indicator_of_notMem (by simpa using hfo_none),
      Set.indicator_of_mem (by simpa using hfo_some 0)]
    simp [mixLaw]

end OIBridge.FinCapOrbit

#print axioms OIBridge.FinCapOrbit.aperiodic_mass_bound
#print axioms OIBridge.FinCapOrbit.locallyFinite_no_uniform
#print axioms OIBridge.FinCapOrbit.no_invariant_tower
#print axioms OIBridge.FinCapOrbit.lower_rate_mass
#print axioms OIBridge.FinCapOrbit.counter_exactT
#print axioms OIBridge.FinCapOrbit.counter_aperiodic
#print axioms OIBridge.FinCapOrbit.rational_exactT
#print axioms OIBridge.FinCapOrbit.realizedLawT_fintype
#print axioms OIBridge.FinCapOrbit.finiteOrbit_of_finite
#print axioms OIBridge.FinCapOrbit.mixture_sharp
