import OIBridge.DiscreteCompletion
import Mathlib.NumberTheory.Transcendental.Liouville.LiouvilleNumber
import Mathlib.NumberTheory.DiophantineApproximation.Basic

/-!
# FINPREC-LEAN-1 (#1216): finite step-local realizations of a repeated quantum gate

The benchmark is the kernel's rotation `rot θ`: prepare `|0⟩`, apply the gate `k` times, read in
the fixed basis. A finite step-local realization is a finite carrier with one bijection for the
gate, applied once per gate step, an initial weight and a response. The statements are those
registered in this directory's `PLAN.md` and its amendments.
-/

namespace OIBridge.FinPrecHorizon

open OIBridge.StateMixingCoupling OIBridge.DiscreteCompletion

/-! ### Definitions and the benchmark control (C3) -/

/-- The quantum benchmark: the Born weight of outcome `0` after `k` applications of `rot θ`. -/
noncomputable def gateLaw (θ : ℝ) (k : ℕ) : ℝ := ‖((rot θ) ^ k) 0 0‖ ^ 2

/-- The law of a finite step-local realization after `k` gate steps. -/
noncomputable def realizedLaw {C : Type*} [Fintype C] (g : Equiv.Perm C) (μ ξ : C → ℝ)
    (k : ℕ) : ℝ :=
  ∑ c, μ c * ξ ((g ^ k) c)

/-- **C3**: the benchmark is `cos² (k θ)`. -/
theorem gateLaw_eq (θ : ℝ) (k : ℕ) : gateLaw θ k = Real.cos (k * θ) ^ 2 := by
  unfold gateLaw
  rw [rot_pow]
  simp only [rot, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
    Matrix.empty_val', Matrix.cons_val_fin_one]
  rw [Complex.norm_real, Real.norm_eq_abs, sq_abs]

theorem gateLaw_eq_half (θ : ℝ) (k : ℕ) :
    gateLaw θ k = 1 / 2 + Real.cos (2 * (k * θ)) / 2 := by
  rw [gateLaw_eq, Real.cos_sq]

theorem gateLaw_nonneg (θ : ℝ) (k : ℕ) : 0 ≤ gateLaw θ k := by
  rw [gateLaw_eq]; positivity

theorem gateLaw_le_one (θ : ℝ) (k : ℕ) : gateLaw θ k ≤ 1 := by
  rw [gateLaw_eq]; exact Real.cos_sq_le_one _

/-! ### Periodicity of a finite step-local realization -/

theorem realizedLaw_add_orderOf {C : Type*} [Fintype C] (g : Equiv.Perm C) (μ ξ : C → ℝ)
    (k : ℕ) : realizedLaw g μ ξ (k + orderOf g) = realizedLaw g μ ξ k := by
  unfold realizedLaw
  rw [pow_add, pow_orderOf_eq_one, mul_one]

theorem realizedLaw_add_mul_orderOf {C : Type*} [Fintype C] (g : Equiv.Perm C) (μ ξ : C → ℝ)
    (k j : ℕ) : realizedLaw g μ ξ (k + orderOf g * j) = realizedLaw g μ ξ k := by
  induction j with
  | zero => simp
  | succ j ih => rw [mul_add, mul_one, ← add_assoc, realizedLaw_add_orderOf, ih]

/-! ### Forward density of an irrational rotation -/

/-- A positive multiple of `β` returns within `δ` of `2πℤ`, without landing on it. -/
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

/-- Stepping by a small positive quantity `v` from `0` reaches within `v` of any real
`T ≥ 0`. -/
theorem exists_nat_step {v T : ℝ} (hv : 0 < v) (hT : 0 ≤ T) :
    ∃ ℓ : ℕ, |(ℓ : ℝ) * v - T| < v := by
  refine ⟨⌊T / v⌋₊, ?_⟩
  have h1 : (⌊T / v⌋₊ : ℝ) ≤ T / v := Nat.floor_le (div_nonneg hT hv.le)
  have h2 : T / v < ⌊T / v⌋₊ + 1 := Nat.lt_floor_add_one _
  have a : (⌊T / v⌋₊ : ℝ) * v ≤ T := by rwa [le_div_iff₀ hv] at h1
  have b : T < ((⌊T / v⌋₊ : ℝ) + 1) * v := by rwa [div_lt_iff₀ hv] at h2
  rw [abs_lt]; constructor <;> nlinarith

/-- Stepping by `v > 0` reaches within `v` of any target modulo `2π`. -/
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

/-- **Forward density.** The nonnegative multiples of `β` come within any `δ` of any target
modulo `2π`. -/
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

/-- Along the class `k₀ + P j`, the benchmark comes within `δ` of any value `cos`-target. -/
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

/-- **T1a.** No finite step-local realization tracks an irrational gate within less than `1/2`
at all horizons. -/
theorem horizon_gap {C : Type*} [Fintype C] (g : Equiv.Perm C) (μ ξ : C → ℝ)
    {θ : ℝ} (hθ : Irrational (θ / Real.pi)) {η : ℝ} (hη : 0 < η) (k₀ : ℕ) :
    ∃ k : ℕ, k₀ ≤ k ∧ 1 / 2 - η < |realizedLaw g μ ξ k - gateLaw θ k| := by
  have hP : 0 < orderOf g := orderOf_pos g
  set c := realizedLaw g μ ξ k₀
  obtain ⟨j₁, h₁⟩ := benchmark_near hθ hP k₀ 0 hη
  obtain ⟨j₂, h₂⟩ := benchmark_near hθ hP k₀ Real.pi hη
  rw [Real.cos_zero] at h₁
  rw [Real.cos_pi] at h₂
  have e₁ := realizedLaw_add_mul_orderOf g μ ξ k₀ j₁
  have e₂ := realizedLaw_add_mul_orderOf g μ ξ k₀ j₂
  have b₁ := gateLaw_eq_half θ (k₀ + orderOf g * j₁)
  have b₂ := gateLaw_eq_half θ (k₀ + orderOf g * j₂)
  by_cases hc : c ≤ 1 / 2
  · refine ⟨k₀ + orderOf g * j₁, by omega, ?_⟩
    rw [e₁, b₁, abs_sub_comm]
    have := (abs_lt.mp h₁).1
    refine lt_of_lt_of_le ?_ (le_abs_self _)
    linarith
  · refine ⟨k₀ + orderOf g * j₂, by omega, ?_⟩
    rw [e₂, b₂]
    have := (abs_lt.mp h₂).2
    refine lt_of_lt_of_le ?_ (le_abs_self _)
    linarith

/-! ### T1b: the coin -/

/-- **T1b.** The fair coin attains error at most `1/2` at every horizon. -/
theorem coin_le_half (θ : ℝ) (k : ℕ) :
    |realizedLaw (1 : Equiv.Perm (Fin 1)) (fun _ => 1) (fun _ => 1 / 2) k - gateLaw θ k|
      ≤ 1 / 2 := by
  have h0 := gateLaw_nonneg θ k
  have h1 := gateLaw_le_one θ k
  simp only [realizedLaw, Finset.univ_unique, Finset.sum_singleton, one_mul]
  rw [abs_le]; constructor <;> linarith

/-! ### Cycles with a table response -/

theorem finRotate_pow_zero (n k : ℕ) :
    (((finRotate (n + 1)) ^ k) 0).val = k % (n + 1) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ', Equiv.Perm.mul_apply, finRotate_apply, Fin.val_add, ih]
    simp [Nat.add_mod]

/-- A cycle of length `n + 1`, started at `0`, with the response `f` on its states. -/
theorem cycle_law (n : ℕ) (f : ℕ → ℝ) (k : ℕ) :
    realizedLaw (finRotate (n + 1)) (fun i => if i = 0 then 1 else 0) (fun i => f i.val) k
      = f (k % (n + 1)) := by
  unfold realizedLaw
  simp only [ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  rw [finRotate_pow_zero]

theorem delta_valid (n : ℕ) :
    (∀ i : Fin (n + 1), 0 ≤ (if i = 0 then (1 : ℝ) else 0)) ∧
      ∑ i : Fin (n + 1), (if i = 0 then (1 : ℝ) else 0) = 1 := by
  refine ⟨fun i => by split_ifs <;> norm_num, ?_⟩
  simp

/-- The benchmark is periodic when `q θ` is an integer multiple of `π`. -/
theorem gateLaw_periodic {θ : ℝ} {q : ℕ} {a : ℤ} (h : (q : ℝ) * θ = a * Real.pi) (k : ℕ) :
    gateLaw θ (k % q) = gateLaw θ k := by
  have key : ∀ r d : ℕ, gateLaw θ r = gateLaw θ (r + q * d) := by
    intro r d
    rw [gateLaw_eq_half, gateLaw_eq_half]
    have : 2 * (((r + q * d : ℕ) : ℝ) * θ)
        = 2 * ((r : ℝ) * θ) + (((d : ℤ) * a : ℤ) : ℝ) * (2 * Real.pi) := by
      push_cast; linear_combination (2 * (d : ℝ)) * h
    rw [this, Real.cos_add_int_mul_two_pi]
  conv_rhs => rw [← Nat.mod_add_div k q]
  exact key _ _

/-! ### T1c, T1d -/

/-- **T1c.** Rational angles are realized exactly by a cycle with a table response. -/
theorem exact_of_not_irrational {θ : ℝ} (hθ : ¬ Irrational (θ / Real.pi)) :
    ∃ (n : ℕ) (g : Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ), (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧
      (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧ ∀ k, realizedLaw g μ ξ k = gateLaw θ k := by
  unfold Irrational at hθ
  push Not at hθ
  obtain ⟨r, hr⟩ := hθ
  obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero r.den_nz
  have hq : ((n + 1 : ℕ) : ℝ) * θ = r.num * Real.pi := by
    have hπ := Real.pi_ne_zero
    have hθr : θ = (r : ℝ) * Real.pi := by rw [hr]; field_simp
    have hn' : (n + 1 : ℕ) = r.den := hn.symm
    rw [hθr, hn', Rat.cast_def]
    have hd : (r.den : ℝ) ≠ 0 := by exact_mod_cast r.den_nz
    field_simp
  obtain ⟨hμ0, hμ1⟩ := delta_valid n
  refine ⟨n + 1, finRotate (n + 1), fun i => if i = 0 then 1 else 0,
    fun i => gateLaw θ i.val, hμ0, hμ1,
    fun i => ⟨gateLaw_nonneg _ _, gateLaw_le_one _ _⟩, fun k => ?_⟩
  rw [cycle_law, gateLaw_periodic hq]

/-- **T1d.** `→` from `horizon_gap`; `←` from `exact_of_not_irrational`. -/
theorem uniform_iff (θ : ℝ) :
    (∃ (n : ℕ) (g : Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ) (ε : ℝ), ε < 1 / 2 ∧
        ∀ k, |realizedLaw g μ ξ k - gateLaw θ k| ≤ ε) ↔ ¬ Irrational (θ / Real.pi) := by
  constructor
  · rintro ⟨n, g, μ, ξ, ε, hε, hk⟩ hθ
    obtain ⟨k, -, hgap⟩ := horizon_gap g μ ξ hθ (η := 1 / 2 - ε) (by linarith) 0
    have := hk k
    linarith
  · intro hθ
    obtain ⟨n, g, μ, ξ, -, -, -, h⟩ := exact_of_not_irrational hθ
    exact ⟨n, g, μ, ξ, 0, by norm_num, fun k => by rw [h k]; simp⟩

/-! ### T2: the finite-horizon carrier law -/

section Carrier

open Complex Matrix Polynomial

variable {C : Type*} [Fintype C] [DecidableEq C]

/-- The complex matrix of the gate's step on responses: `(permMat g *ᵥ v) c = v (g c)`. -/
def permMat (g : Equiv.Perm C) : Matrix C C ℂ := fun c d => if g c = d then 1 else 0

theorem permMat_mulVec (g : Equiv.Perm C) (v : C → ℂ) (c : C) :
    (permMat g *ᵥ v) c = v (g c) := by
  simp [permMat, Matrix.mulVec, dotProduct]

theorem permMat_pow_mulVec (g : Equiv.Perm C) (v : C → ℂ) (k : ℕ) (c : C) :
    (permMat g ^ k *ᵥ v) c = v ((g ^ k) c) := by
  induction k generalizing c with
  | zero => simp
  | succ k ih =>
    rw [pow_succ', ← Matrix.mulVec_mulVec, permMat_mulVec, ih, pow_succ, Equiv.Perm.mul_apply]

/-- The realized law as a complex bilinear expression in the gate's matrix. -/
theorem realizedLaw_complex (g : Equiv.Perm C) (μ ξ : C → ℝ) (k : ℕ) :
    ((realizedLaw g μ ξ k : ℝ) : ℂ)
      = ∑ c, (μ c : ℂ) * (permMat g ^ k *ᵥ fun d => (ξ d : ℂ)) c := by
  simp [realizedLaw, permMat_pow_mulVec]

/-- **Cayley–Hamilton recurrence.** The realized law obeys the linear recurrence of the
characteristic polynomial of the gate's matrix. -/
theorem realizedLaw_recurrence (g : Equiv.Perm C) (μ ξ : C → ℝ) (k : ℕ) :
    ∑ i ∈ Finset.range ((permMat g).charpoly.natDegree + 1),
      (permMat g).charpoly.coeff i * ((realizedLaw g μ ξ (k + i) : ℝ) : ℂ) = 0 := by
  have hCH := Matrix.aeval_self_charpoly (permMat g)
  rw [Polynomial.aeval_eq_sum_range] at hCH
  set w : C → ℂ := fun d => (ξ d : ℂ)
  have h0 : ∑ c, (μ c : ℂ) * (((∑ i ∈ Finset.range ((permMat g).charpoly.natDegree + 1),
      (permMat g).charpoly.coeff i • permMat g ^ i) * permMat g ^ k) *ᵥ w) c = 0 := by
    rw [hCH]; simp
  rw [← h0]
  simp only [realizedLaw_complex, Matrix.sum_mul, Matrix.sum_mulVec, Finset.sum_apply,
    Matrix.smul_mul, Matrix.smul_mulVec, Pi.smul_apply, smul_eq_mul, ← pow_add,
    Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun i _ => ?_
  rw [show k + i = i + k from add_comm k i]; ring

/-- De Moivre on the real unit circle, as complex numbers. -/
theorem circ_pow (x : ℝ) (k : ℕ) :
    ((Real.cos x : ℂ) + Real.sin x * I) ^ k = Real.cos (k * x) + Real.sin (k * x) * I := by
  rw [Complex.ofReal_cos, Complex.ofReal_sin, Complex.cos_add_sin_mul_I_pow,
    Complex.ofReal_cos, Complex.ofReal_sin]
  push_cast; ring_nf

/-- The two benchmark nodes `z = e^{2iθ}` and `w = e^{-2iθ}`. -/
noncomputable def zNode (θ : ℝ) : ℂ := (Real.cos (2 * θ) : ℂ) + Real.sin (2 * θ) * I
noncomputable def wNode (θ : ℝ) : ℂ := (Real.cos (-(2 * θ)) : ℂ) + Real.sin (-(2 * θ)) * I

theorem gateLaw_complex (θ : ℝ) (k : ℕ) :
    ((gateLaw θ k : ℝ) : ℂ) = 1 / 2 + (zNode θ ^ k + wNode θ ^ k) / 4 := by
  rw [zNode, wNode, circ_pow, circ_pow, gateLaw_eq_half]
  rw [show (k : ℝ) * -(2 * θ) = -(2 * ((k : ℝ) * θ)) by ring,
    show (k : ℝ) * (2 * θ) = 2 * ((k : ℝ) * θ) by ring, Real.cos_neg, Real.sin_neg]
  push_cast; ring

/-- An irrational angle has no nonzero multiple of `2θ` in `πℤ`. -/
theorem sin_ne_zero_of_irrational {θ : ℝ} (hθ : Irrational (θ / Real.pi)) {n : ℕ}
    (hn : 0 < n) : Real.sin (n * (2 * θ)) ≠ 0 := by
  intro h
  obtain ⟨m, hm⟩ := Real.sin_eq_zero_iff.mp h
  apply hθ
  refine ⟨(m : ℚ) / (2 * n), ?_⟩
  have hπ := Real.pi_ne_zero
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  push_cast
  field_simp
  linarith

theorem zNode_sub_wNode_ne {θ : ℝ} (hθ : Irrational (θ / Real.pi)) : zNode θ - wNode θ ≠ 0 := by
  have hs := sin_ne_zero_of_irrational hθ (n := 1) one_pos
  rw [Nat.cast_one, one_mul] at hs
  intro h
  have := congrArg Complex.im h
  simp only [zNode, wNode, Complex.sub_im, Complex.add_im, Complex.ofReal_im, Complex.mul_im,
    Complex.ofReal_re, Complex.I_im, Complex.I_re, mul_zero, mul_one, zero_add,
    Complex.zero_im, Real.sin_neg] at this
  exact hs (by linarith)

theorem zNode_sub_one_ne {θ : ℝ} (hθ : Irrational (θ / Real.pi)) : zNode θ - 1 ≠ 0 := by
  have hs := sin_ne_zero_of_irrational hθ (n := 1) one_pos
  rw [Nat.cast_one, one_mul] at hs
  intro h
  have := congrArg Complex.im h
  simp only [zNode, Complex.sub_im, Complex.add_im, Complex.ofReal_im, Complex.mul_im,
    Complex.ofReal_re, Complex.I_im, Complex.I_re, Complex.one_im, mul_zero, mul_one, zero_add,
    Complex.zero_im] at this
  exact hs (by linarith)

/-- The recurrence applied to the benchmark: three exponential modes. -/
theorem benchmark_recurrence (θ : ℝ) (p : Polynomial ℂ) (k : ℕ) :
    ∑ i ∈ Finset.range (p.natDegree + 1), p.coeff i * ((gateLaw θ (k + i) : ℝ) : ℂ)
      = p.eval 1 / 2 + zNode θ ^ k * p.eval (zNode θ) / 4
        + wNode θ ^ k * p.eval (wNode θ) / 4 := by
  simp only [Polynomial.eval_eq_sum_range, Finset.mul_sum, Finset.sum_div,
    ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [gateLaw_complex, pow_add, pow_add, one_pow]; ring

/-- The common core: an exact realization on `0..K` gives the three-mode identity at every
`k` with `k + card C ≤ K`. -/
theorem modes_of_exact (g : Equiv.Perm C) (μ ξ : C → ℝ) {θ : ℝ} {K : ℕ}
    (h : ∀ k ≤ K, realizedLaw g μ ξ k = gateLaw θ k) {k : ℕ} (hk : k + Fintype.card C ≤ K) :
    (permMat g).charpoly.eval 1 / 2 + zNode θ ^ k * (permMat g).charpoly.eval (zNode θ) / 4
      + wNode θ ^ k * (permMat g).charpoly.eval (wNode θ) / 4 = 0 := by
  rw [← benchmark_recurrence, ← realizedLaw_recurrence g μ ξ k]
  have hdeg : (permMat g).charpoly.natDegree = Fintype.card C :=
    Matrix.charpoly_natDegree_eq_dim _
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [Finset.mem_range, hdeg] at hi
  rw [h (k + i) (by omega)]

/-- A root of the characteristic polynomial of the gate's matrix is a root of unity of the
gate's order. -/
theorem pow_orderOf_eq_one_of_eval (g : Equiv.Perm C) {z : ℂ}
    (hz : (permMat g).charpoly.eval z = 0) : z ^ orderOf g = 1 := by
  rw [Matrix.eval_charpoly] at hz
  obtain ⟨v, hv0, hv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hz
  have hMv : permMat g *ᵥ v = z • v := by
    rw [Matrix.sub_mulVec, sub_eq_zero] at hv
    rw [← hv]; ext c; simp [Matrix.scalar_apply]
  have hpow : ∀ n : ℕ, permMat g ^ n *ᵥ v = z ^ n • v := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ', ← Matrix.mulVec_mulVec, ih, Matrix.mulVec_smul, hMv, smul_smul, pow_succ, mul_comm]
  have hret : permMat g ^ orderOf g *ᵥ v = v := by
    ext c; rw [permMat_pow_mulVec, pow_orderOf_eq_one]; rfl
  rw [hpow] at hret
  obtain ⟨c, hc⟩ : ∃ c, v c ≠ 0 := by
    by_contra hall; push Not at hall; exact hv0 (funext hall)
  have := congrFun hret c
  simp only [Pi.smul_apply, smul_eq_mul] at this
  have h2 : (z ^ orderOf g - 1) * v c = 0 := by rw [sub_mul, this]; ring
  rcases mul_eq_zero.mp h2 with h3 | h3
  · exact sub_eq_zero.mp h3
  · exact absurd h3 hc

/-- An irrational node is not a root of unity. -/
theorem zNode_pow_ne_one {θ : ℝ} (hθ : Irrational (θ / Real.pi)) {n : ℕ} (hn : 0 < n) :
    zNode θ ^ n ≠ 1 := by
  intro h
  rw [zNode, circ_pow] at h
  have := congrArg Complex.im h
  simp only [Complex.add_im, Complex.ofReal_im, Complex.mul_im, Complex.ofReal_re, Complex.I_im,
    Complex.I_re, Complex.one_im, mul_zero, mul_one, zero_add] at this
  exact sin_ne_zero_of_irrational hθ hn (by linarith)

/-- **T2-exact.** An exact finite step-local realization to horizon `K` of an irrational gate
needs at least `K - 1` carrier states. -/
theorem card_ge_of_exact_to_horizon {C : Type*} [Fintype C] (g : Equiv.Perm C) (μ ξ : C → ℝ)
    {θ : ℝ} (hθ : Irrational (θ / Real.pi)) (K : ℕ)
    (h : ∀ k ≤ K, realizedLaw g μ ξ k = gateLaw θ k) : K ≤ Fintype.card C + 1 := by
  classical
  by_contra hlt
  push Not at hlt
  have E0 := modes_of_exact g μ ξ h (k := 0) (by omega)
  have E1 := modes_of_exact g μ ξ h (k := 1) (by omega)
  have E2 := modes_of_exact g μ ξ h (k := 2) (by omega)
  set X := (permMat g).charpoly.eval 1
  set Y := (permMat g).charpoly.eval (zNode θ)
  set Z := (permMat g).charpoly.eval (wNode θ)
  set z := zNode θ
  set w := wNode θ
  have hY : (z - w) * (z - 1) * Y = 0 := by
    linear_combination (4 : ℂ) * ((E2 - E1) - w * (E1 - E0))
  have hY0 : Y = 0 := by
    rcases mul_eq_zero.mp hY with h1 | h1
    · rcases mul_eq_zero.mp h1 with h2 | h2
      · exact absurd h2 (zNode_sub_wNode_ne hθ)
      · exact absurd h2 (zNode_sub_one_ne hθ)
    · exact h1
  exact zNode_pow_ne_one hθ (orderOf_pos g) (pow_orderOf_eq_one_of_eval g hY0)

/-- The all-ones response is fixed by the gate, so `1` is a root of the characteristic
polynomial on a nonempty carrier. -/
theorem charpoly_eval_one [Nonempty C] (g : Equiv.Perm C) : (permMat g).charpoly.eval 1 = 0 := by
  rw [Matrix.eval_charpoly]
  refine Matrix.exists_mulVec_eq_zero_iff.mp ⟨fun _ => 1, ?_, ?_⟩
  · intro h0
    have := congrFun h0 (Classical.arbitrary C)
    simp at this
  · ext c; simp [Matrix.sub_mulVec, permMat_mulVec, Matrix.scalar_apply]

/-- **T2-sharp.** The lower bound improves to `K`. -/
theorem card_ge_of_exact_to_horizon' {C : Type*} [Fintype C] (g : Equiv.Perm C) (μ ξ : C → ℝ)
    {θ : ℝ} (hθ : Irrational (θ / Real.pi)) (K : ℕ)
    (h : ∀ k ≤ K, realizedLaw g μ ξ k = gateLaw θ k) : K ≤ Fintype.card C := by
  classical
  have hne : Nonempty C := by
    by_contra hC
    rw [not_nonempty_iff] at hC
    have := h 0 (Nat.zero_le _)
    simp [realizedLaw, gateLaw_eq] at this
  by_contra hlt
  push Not at hlt
  have E0 := modes_of_exact g μ ξ h (k := 0) (by omega)
  have E1 := modes_of_exact g μ ξ h (k := 1) (by omega)
  have hX := charpoly_eval_one g
  set X := (permMat g).charpoly.eval 1
  set Y := (permMat g).charpoly.eval (zNode θ)
  set Z := (permMat g).charpoly.eval (wNode θ)
  set z := zNode θ
  set w := wNode θ
  have hY : (z - w) * Y = 0 := by
    linear_combination (4 : ℂ) * (E1 - w * E0) + (2 * w - 2) * hX
  have hY0 : Y = 0 := by
    rcases mul_eq_zero.mp hY with h1 | h1
    · exact absurd h1 (zNode_sub_wNode_ne hθ)
    · exact h1
  exact zNode_pow_ne_one hθ (orderOf_pos g) (pow_orderOf_eq_one_of_eval g hY0)

theorem permMat_mul_transpose (g : Equiv.Perm C) : permMat g * (permMat g)ᵀ = 1 := by
  ext c d
  simp only [Matrix.mul_apply, Matrix.transpose_apply, permMat, Matrix.one_apply, mul_ite,
    mul_one, mul_zero]
  rw [Finset.sum_eq_single (g c)]
  · by_cases hcd : c = d
    · subst hcd; simp
    · simp [hcd, Ne.symm hcd]
  · intro e _ he; simp [Ne.symm he]
  · simp

theorem zNode_mul_wNode (θ : ℝ) : zNode θ * wNode θ = 1 := by
  apply Complex.ext <;>
  simp only [zNode, wNode, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
    Complex.ofReal_re, Complex.ofReal_im, Complex.mul_re, Complex.mul_im, Complex.I_re,
    Complex.I_im, Complex.one_re, Complex.one_im, Real.cos_neg, Real.sin_neg] <;>
  nlinarith [Real.sin_sq_add_cos_sq (2 * θ)]

/-- The reflection identity of the gate's characteristic polynomial on the unit circle:
`χ(z) = (-z)^N det P · χ(w)` for `z w = 1`. -/
theorem charpoly_reflect (g : Equiv.Perm C) {z w : ℂ} (hzw : z * w = 1) :
    (permMat g).charpoly.eval z
      = (-z) ^ Fintype.card C * (permMat g).det * (permMat g).charpoly.eval w := by
  rw [Matrix.eval_charpoly, Matrix.eval_charpoly]
  have key : Matrix.scalar C z - permMat g
      = (-z) • (permMat g * (Matrix.scalar C w - (permMat g)ᵀ)) := by
    rw [Matrix.mul_sub, permMat_mul_transpose, smul_sub]
    ext c d
    simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.mul_apply, Matrix.scalar_apply,
      Matrix.diagonal_apply, Matrix.one_apply, smul_eq_mul, mul_ite, mul_zero]
    rw [Finset.sum_ite_eq']
    simp only [Finset.mem_univ, if_true]
    split_ifs with h
    · subst h; linear_combination (permMat g c c) * hzw
    · linear_combination (permMat g c d) * hzw
  rw [key, Matrix.det_smul, Matrix.det_mul]
  have ht : Matrix.scalar C w - (permMat g)ᵀ = (Matrix.scalar C w - permMat g)ᵀ := by
    rw [Matrix.transpose_sub]
    congr 1
    ext c d
    simp only [Matrix.transpose_apply, Matrix.scalar_apply, Matrix.diagonal_apply]
    by_cases hcd : c = d
    · subst hcd; simp
    · simp [hcd, Ne.symm hcd]
  rw [ht, Matrix.det_transpose]; ring

theorem det_permMat_sq (g : Equiv.Perm C) : (permMat g).det ^ 2 = 1 := by
  have := congrArg Matrix.det (permMat_mul_transpose g)
  rw [Matrix.det_mul, Matrix.det_transpose, Matrix.det_one] at this
  rw [sq]; exact this

/-- **T2-exact+.** The lower bound improves to `K + 1`, which the cycle of `T2-table`
attains. -/
theorem card_ge_succ_of_exact_to_horizon {C : Type*} [Fintype C] (g : Equiv.Perm C)
    (μ ξ : C → ℝ) {θ : ℝ} (hθ : Irrational (θ / Real.pi)) (K : ℕ)
    (h : ∀ k ≤ K, realizedLaw g μ ξ k = gateLaw θ k) : K + 1 ≤ Fintype.card C := by
  classical
  have hne : Nonempty C := by
    by_contra hC
    rw [not_nonempty_iff] at hC
    have := h 0 (Nat.zero_le _)
    simp [realizedLaw, gateLaw_eq] at this
  have hN : 0 < Fintype.card C := Fintype.card_pos
  by_contra hlt
  push Not at hlt
  have E0 := modes_of_exact g μ ξ h (k := 0) (by omega)
  have hX := charpoly_eval_one g
  have hR := charpoly_reflect g (zNode_mul_wNode θ)
  have hd := det_permMat_sq g
  set X := (permMat g).charpoly.eval 1
  set Y := (permMat g).charpoly.eval (zNode θ)
  set Z := (permMat g).charpoly.eval (wNode θ)
  set d := (permMat g).det
  set z := zNode θ
  set N := Fintype.card C
  simp only [pow_zero, one_mul] at E0
  have hYZ : Y + Z = 0 := by linear_combination (4 : ℂ) * E0 - 2 * hX
  by_cases hZ : Z = 0
  · have hY0 : Y = 0 := by rw [hR, hZ, mul_zero]
    exact zNode_pow_ne_one hθ (orderOf_pos g) (pow_orderOf_eq_one_of_eval g hY0)
  · have h1 : (-z) ^ N * d = -1 := by
      apply mul_right_cancel₀ hZ
      linear_combination hYZ - hR
    have h2 : z ^ (2 * N) = 1 := by
      have : ((-z) ^ N * d) ^ 2 = 1 := by rw [h1]; ring
      rw [mul_pow, hd, mul_one, ← pow_mul, neg_pow] at this
      rw [mul_comm 2 N]
      have hm : ((-1 : ℂ) ^ (N * 2)) = 1 := by rw [mul_comm]; exact (even_two_mul N).neg_one_pow
      rw [hm, one_mul] at this
      exact this
    exact zNode_pow_ne_one hθ (by omega) h2

end Carrier

/-! ### T2-table, T2a and the countercontrols T1e, T1f -/

/-- **T2-table.** A `(K+1)`-cycle with a table response realizes any gate exactly to horizon
`K`. -/
theorem exact_to_horizon_table (θ : ℝ) (K : ℕ) :
    ∃ (g : Equiv.Perm (Fin (K + 1))) (μ ξ : Fin (K + 1) → ℝ), (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧
      (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧ ∀ k ≤ K, realizedLaw g μ ξ k = gateLaw θ k := by
  obtain ⟨hμ0, hμ1⟩ := delta_valid K
  refine ⟨finRotate (K + 1), fun i => if i = 0 then 1 else 0, fun i => gateLaw θ i.val, hμ0, hμ1,
    fun i => ⟨gateLaw_nonneg _ _, gateLaw_le_one _ _⟩, fun k hk => ?_⟩
  rw [cycle_law, Nat.mod_eq_of_lt (by omega)]

/-- `cos²` is `1`-Lipschitz. -/
theorem cos_sq_sub_le (a b : ℝ) : |Real.cos a ^ 2 - Real.cos b ^ 2| ≤ |a - b| := by
  rw [Real.cos_sq a, Real.cos_sq b]
  have h := Real.abs_cos_sub_cos_le (2 * a) (2 * b)
  have e1 : 1 / 2 + Real.cos (2 * a) / 2 - (1 / 2 + Real.cos (2 * b) / 2)
      = (Real.cos (2 * a) - Real.cos (2 * b)) / 2 := by ring
  have e2 : 2 * a - 2 * b = 2 * (a - b) := by ring
  have h2 : |2 * a - 2 * b| = 2 * |a - b| := by rw [e2, abs_mul, abs_two]
  rw [e1, abs_div, abs_two]
  linarith

/-- `cos²` has period `π`. -/
theorem cos_sq_add_int_mul_pi (y : ℝ) (j : ℤ) :
    Real.cos (y + j * Real.pi) ^ 2 = Real.cos y ^ 2 := by
  rw [Real.cos_sq, Real.cos_sq]
  rw [show 2 * (y + j * Real.pi) = 2 * y + (j : ℝ) * (2 * Real.pi) by ring,
    Real.cos_add_int_mul_two_pi]

/-- **T2a.** A `q`-cycle tracks to horizon `K` within the rational-approximation error. -/
theorem tracks_of_approx (θ : ℝ) (K q : ℕ) (hq : 0 < q) (p : ℤ) :
    ∃ (g : Equiv.Perm (Fin q)) (μ ξ : Fin q → ℝ), (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧
      (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧
      ∀ k ≤ K, |realizedLaw g μ ξ k - gateLaw θ k| ≤ K * |θ - p * Real.pi / q| := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_lt hq
  rw [zero_add]
  set φ : ℝ := p * Real.pi / ((n + 1 : ℕ) : ℝ)
  have hφ : ((n + 1 : ℕ) : ℝ) * φ = p * Real.pi := by
    have : ((n + 1 : ℕ) : ℝ) ≠ 0 := by positivity
    simp only [φ]; field_simp
  obtain ⟨hμ0, hμ1⟩ := delta_valid n
  refine ⟨finRotate (n + 1), fun i => if i = 0 then 1 else 0, fun i => gateLaw φ i.val, hμ0, hμ1,
    fun i => ⟨gateLaw_nonneg _ _, gateLaw_le_one _ _⟩, fun k hk => ?_⟩
  rw [cycle_law, gateLaw_periodic hφ, gateLaw_eq, gateLaw_eq]
  calc |Real.cos (k * φ) ^ 2 - Real.cos (k * θ) ^ 2| ≤ |k * φ - k * θ| := cos_sq_sub_le _ _
    _ = k * |θ - φ| := by
        rw [← mul_sub, abs_mul, Nat.abs_cast, abs_sub_comm]
    _ ≤ K * |θ - φ| := by
        gcongr

/-- **T1e (C4).** An unbounded step counter tracks every gate exactly. -/
theorem counter_exact (θ : ℝ) :
    ∀ k : ℕ, (fun n : ℤ => Real.cos (n * θ) ^ 2) (((Equiv.addRight (1 : ℤ)) ^ k) 0)
      = gateLaw θ k := by
  intro k
  have : ((Equiv.addRight (1 : ℤ)) ^ k) 0 = k := by
    induction k with
    | zero => rfl
    | succ k ih => rw [pow_succ', Equiv.Perm.mul_apply, ih]; simp
  simp only [this, gateLaw_eq, Int.cast_natCast]

/-- **T1f (C5).** With a schedule, a finite carrier tracks within any `ε` at every horizon. -/
theorem compiled_tracks (θ : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ (n : ℕ) (g : Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ) (s : ℕ → ℕ),
      (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧ (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧
      ∀ k, |realizedLaw g μ ξ (s k) - gateLaw θ k| ≤ ε := by
  set n : ℕ := ⌈Real.pi / ε⌉₊
  set Q : ℝ := ((n + 1 : ℕ) : ℝ)
  have hQ : 0 < Q := by positivity
  have hπ := Real.pi_pos
  have hQε : Real.pi / Q ≤ ε := by
    rw [div_le_iff₀ hQ]
    have h1 : Real.pi / ε ≤ n := Nat.le_ceil _
    have h2 : (n : ℝ) ≤ Q := by simp only [Q]; push_cast; linarith
    rw [div_le_iff₀ hε] at h1
    nlinarith
  let m : ℕ → ℤ := fun k => ⌊(k : ℝ) * θ / (Real.pi / Q)⌋
  let r : ℕ → ℤ := fun k => m k % ((n + 1 : ℕ) : ℤ)
  have hr0 : ∀ k, 0 ≤ r k := fun k => Int.emod_nonneg _ (by omega)
  have hrl : ∀ k, r k < ((n + 1 : ℕ) : ℤ) := fun k => Int.emod_lt_of_pos _ (by omega)
  obtain ⟨hμ0, hμ1⟩ := delta_valid n
  refine ⟨n + 1, finRotate (n + 1), fun i => if i = 0 then 1 else 0,
    fun i => Real.cos (i.val * (Real.pi / Q)) ^ 2, fun k => (r k).toNat, hμ0, hμ1,
    fun i => ⟨by positivity, Real.cos_sq_le_one _⟩, fun k => ?_⟩
  rw [cycle_law (f := fun i => Real.cos (i * (Real.pi / Q)) ^ 2),
    Nat.mod_eq_of_lt (show (r k).toNat < n + 1 by have := hrl k; omega), gateLaw_eq]
  have hcast : (((r k).toNat : ℕ) : ℝ) = (r k : ℝ) := by
    rw [← Int.cast_natCast, Int.toNat_of_nonneg (hr0 k)]
  rw [hcast]
  have hdecomp : (r k : ℝ) * (Real.pi / Q)
      = (m k : ℝ) * (Real.pi / Q) + (-(m k / ((n + 1 : ℕ) : ℤ)) : ℤ) * Real.pi := by
    have := Int.emod_add_mul_ediv (m k) ((n + 1 : ℕ) : ℤ)
    have e : (r k : ℝ) = (m k : ℝ) - ((n + 1 : ℕ) : ℤ) * (m k / ((n + 1 : ℕ) : ℤ) : ℤ) := by
      rw [eq_sub_iff_add_eq]; exact_mod_cast this
    rw [e]; simp only [Q]; push_cast; field_simp; ring
  rw [hdecomp, cos_sq_add_int_mul_pi]
  have hpos : 0 < Real.pi / Q := by positivity
  have hfl1 : (m k : ℝ) ≤ (k : ℝ) * θ / (Real.pi / Q) := Int.floor_le _
  have hfl2 : (k : ℝ) * θ / (Real.pi / Q) < m k + 1 := Int.lt_floor_add_one _
  rw [le_div_iff₀ hpos] at hfl1
  rw [div_lt_iff₀ hpos] at hfl2
  calc |Real.cos (m k * (Real.pi / Q)) ^ 2 - Real.cos (k * θ) ^ 2|
      ≤ |m k * (Real.pi / Q) - k * θ| := cos_sq_sub_le _ _
    _ ≤ Real.pi / Q := by rw [abs_le]; constructor <;> nlinarith
    _ ≤ ε := hQε

/-- **C1.** T1c at `θ = π/2`: a rational angle is realized exactly. -/
theorem control_C1 :
    ∃ (n : ℕ) (g : Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ), (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧
      (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧ ∀ k, realizedLaw g μ ξ k = gateLaw (Real.pi / 2) k := by
  apply exact_of_not_irrational
  rw [show Real.pi / 2 / Real.pi = ((1 / 2 : ℚ) : ℝ) by
    push_cast; field_simp [Real.pi_ne_zero]]
  exact fun h => h.ne_rat _ rfl

/-- Non-vacuity of the irrational hypothesis of T1a and T2 (unregistered control): it holds at
`θ = 1`. -/
theorem irrational_hyp_inhabited : Irrational ((1 : ℝ) / Real.pi) := by
  simp [irrational_pi.inv]

/-! ### T2c (amendment 1): carrier growth at `ε > 0` -/

/-- **T2c-unb.** At every accuracy below `1/2`, a bounded carrier fails at some horizon,
whatever its weights and response. -/
theorem carrier_unbounded {θ : ℝ} (hθ : Irrational (θ / Real.pi)) {ε : ℝ} (hε : ε < 1 / 2)
    (N : ℕ) : ∃ K : ℕ, ∀ (n : ℕ), n ≤ N → ∀ (g : Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
      ∃ k ≤ K, ε < |realizedLaw g μ ξ k - gateLaw θ k| := by
  have hη : 0 < 1 / 2 - ε := by linarith
  have hP : 0 < N.factorial := Nat.factorial_pos N
  obtain ⟨j₁, h₁⟩ := benchmark_near hθ hP 0 0 hη
  obtain ⟨j₂, h₂⟩ := benchmark_near hθ hP 0 Real.pi hη
  rw [Real.cos_zero] at h₁
  rw [Real.cos_pi] at h₂
  refine ⟨N.factorial * max j₁ j₂, fun n hn g μ ξ => ?_⟩
  obtain ⟨t, ht⟩ : orderOf g ∣ N.factorial := by
    have h1 := orderOf_dvd_card (x := g)
    rw [Fintype.card_perm, Fintype.card_fin] at h1
    exact h1.trans (Nat.factorial_dvd_factorial hn)
  have e : ∀ j, realizedLaw g μ ξ (0 + N.factorial * j) = realizedLaw g μ ξ 0 := by
    intro j
    rw [ht, mul_assoc]
    exact realizedLaw_add_mul_orderOf g μ ξ 0 (t * j)
  have b₁ := gateLaw_eq_half θ (0 + N.factorial * j₁)
  have b₂ := gateLaw_eq_half θ (0 + N.factorial * j₂)
  by_cases hc : realizedLaw g μ ξ 0 ≤ 1 / 2
  · refine ⟨0 + N.factorial * j₁, ?_, ?_⟩
    · rw [zero_add]; exact Nat.mul_le_mul_left _ (le_max_left _ _)
    rw [e, b₁, abs_sub_comm]
    have := (abs_lt.mp h₁).1
    refine lt_of_lt_of_le ?_ (le_abs_self _)
    linarith
  · refine ⟨0 + N.factorial * j₂, ?_, ?_⟩
    · rw [zero_add]; exact Nat.mul_le_mul_left _ (le_max_right _ _)
    rw [e, b₂]
    have := (abs_lt.mp h₂).2
    refine lt_of_lt_of_le ?_ (le_abs_self _)
    linarith

/-- **T2c-ba.** For `θ/π` badly approximable with constant `c`, a cycle of at most
`√(πK/(cε)) + 1` states tracks within `ε` to horizon `K`, with a valid law. -/
theorem tracks_badly_approximable {θ c ε : ℝ} (hc : 0 < c)
    (hba : ∀ (p : ℤ) (q : ℕ), 0 < q → c / (q : ℝ) ^ 2 ≤ |θ / Real.pi - p / q|)
    (hε : 0 < ε) (K : ℕ) :
    ∃ (n : ℕ) (g : Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
      (n : ℝ) ≤ Real.sqrt (Real.pi * K / (c * ε)) + 1 ∧
      (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧ (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧
      ∀ k ≤ K, |realizedLaw g μ ξ k - gateLaw θ k| ≤ ε := by
  have hπ := Real.pi_pos
  set S := Real.sqrt (Real.pi * K / (c * ε)) with hSdef
  have hS0 : 0 ≤ S := Real.sqrt_nonneg _
  set Q : ℕ := max 1 ⌈S⌉₊ with hQdef
  have hQpos : 0 < Q := lt_of_lt_of_le one_pos (le_max_left _ _)
  obtain ⟨j, k, hk0, hkQ, hjk⟩ := Real.exists_int_int_abs_mul_sub_le (θ / Real.pi) hQpos
  set q := k.toNat with hqdef
  have hqk : (q : ℤ) = k := Int.toNat_of_nonneg hk0.le
  have hqpos : 0 < q := by omega
  have hqR : (q : ℝ) = (k : ℝ) := by exact_mod_cast hqk
  have hq' : (0 : ℝ) < q := by exact_mod_cast hqpos
  have hQR : (0 : ℝ) < (Q : ℝ) + 1 := by positivity
  obtain ⟨g, μ, ξ, h1, h2, h3, h4⟩ := tracks_of_approx θ K q hqpos j
  refine ⟨q, g, μ, ξ, ?_, h1, h2, h3, fun t ht => (h4 t ht).trans ?_⟩
  · have hqQ : (q : ℝ) ≤ Q := by rw [hqR]; exact_mod_cast hkQ
    have hQ : (Q : ℝ) ≤ S + 1 := by
      rw [hQdef, Nat.cast_max, Nat.cast_one]
      exact max_le (by linarith) (Nat.ceil_lt_add_one hS0).le
    linarith
  · set d := |θ / Real.pi - j / q| with hddef
    have hd0 : 0 ≤ d := abs_nonneg _
    have e1 : |θ - j * Real.pi / q| = Real.pi * d := by
      rw [show θ - j * Real.pi / q = Real.pi * (θ / Real.pi - j / q) by
        field_simp, abs_mul, abs_of_pos hπ]
    have e2 : |(k : ℝ) * (θ / Real.pi) - j| = q * d := by
      rw [← hqR, show (q : ℝ) * (θ / Real.pi) - j = q * (θ / Real.pi - j / q) by
        field_simp, abs_mul, abs_of_pos hq']
    have hd1 : q * d * ((Q : ℝ) + 1) ≤ 1 := by
      rw [← e2]; rw [le_div_iff₀ hQR] at hjk; exact hjk
    have hd2 : c ≤ (q : ℝ) ^ 2 * d := by
      have := hba j q hqpos
      rwa [div_le_iff₀ (by positivity), mul_comm] at this
    have hSQ : S ≤ Q := by
      rw [hQdef, Nat.cast_max]; exact le_max_of_le_right (Nat.le_ceil S)
    have hS2 : Real.pi * K / (c * ε) ≤ ((Q : ℝ) + 1) ^ 2 := by
      rw [← Real.sq_sqrt (by positivity : 0 ≤ Real.pi * K / (c * ε)), ← hSdef]
      nlinarith
    have hS3 : Real.pi * K ≤ c * ε * ((Q : ℝ) + 1) ^ 2 := by
      rw [div_le_iff₀ (by positivity)] at hS2; linarith
    have hx0 : 0 ≤ q * d * ((Q : ℝ) + 1) := by positivity
    have hsq : (q * d * ((Q : ℝ) + 1)) ^ 2 ≤ 1 := pow_le_one₀ hx0 hd1
    have key : c * ((Q : ℝ) + 1) ^ 2 * d ≤ 1 := by
      calc c * ((Q : ℝ) + 1) ^ 2 * d ≤ (q : ℝ) ^ 2 * d * ((Q : ℝ) + 1) ^ 2 * d := by
            apply mul_le_mul_of_nonneg_right _ hd0
            exact mul_le_mul_of_nonneg_right hd2 (by positivity)
        _ = (q * d * ((Q : ℝ) + 1)) ^ 2 := by ring
        _ ≤ 1 := hsq
    rw [e1]
    calc (K : ℝ) * (Real.pi * d) = (Real.pi * K) * d := by ring
      _ ≤ (c * ε * ((Q : ℝ) + 1) ^ 2) * d := mul_le_mul_of_nonneg_right hS3 hd0
      _ = ε * (c * ((Q : ℝ) + 1) ^ 2 * d) := by ring
      _ ≤ ε * 1 := mul_le_mul_of_nonneg_left key hε.le
      _ = ε := mul_one ε

/-- **T2c-liou.** For `θ/π` a Liouville number, at every accuracy and every power `s > 0`,
arbitrarily late horizons `K` are tracked by at most `K ^ s` states, with a valid law. -/
theorem tracks_liouville {θ : ℝ} (hθ : Liouville (θ / Real.pi)) {ε s : ℝ} (hε : 0 < ε)
    (hs : 0 < s) (M : ℕ) :
    ∃ K : ℕ, M ≤ K ∧ ∃ (n : ℕ) (g : Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
      (n : ℝ) ≤ (K : ℝ) ^ s ∧
      (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧ (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧
      ∀ k ≤ K, |realizedLaw g μ ξ k - gateLaw θ k| ≤ ε := by
  have hπ := Real.pi_pos
  set r : ℕ := ⌈1 / s⌉₊ with hrdef
  obtain ⟨L, hL⟩ := pow_unbounded_of_one_lt (Real.pi / ε * (M + 2)) (by norm_num : (1 : ℝ) < 2)
  obtain ⟨a, b, hb, -, hab⟩ := hθ (r + L)
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb
  have hb1 : (1 : ℝ) ≤ b := by linarith
  set x : ℝ := ε * (b : ℝ) ^ (r + L) / Real.pi with hxdef
  set K : ℕ := ⌊x⌋₊ with hKdef
  have hbr1 : (1 : ℝ) ≤ (b : ℝ) ^ r := one_le_pow₀ hb1
  have hbL : (2 : ℝ) ^ L ≤ (b : ℝ) ^ L := pow_le_pow_left₀ (by norm_num) hbR L
  have hx : (M + 2 : ℝ) * (b : ℝ) ^ r ≤ x := by
    have h1 : Real.pi / ε * (M + 2) < (b : ℝ) ^ L := lt_of_lt_of_le hL hbL
    have h2 : (M + 2 : ℝ) < ε * (b : ℝ) ^ L / Real.pi := by
      rw [lt_div_iff₀ hπ]; rw [div_mul_eq_mul_div, div_lt_iff₀ hε] at h1; linarith
    rw [hxdef, pow_add]
    have : ε * ((b : ℝ) ^ r * (b : ℝ) ^ L) / Real.pi = (b : ℝ) ^ r * (ε * (b : ℝ) ^ L / Real.pi) := by
      ring
    rw [this]
    nlinarith
  have hx0 : 0 ≤ x := by positivity
  have hKlow : x - 1 < K := by have := Nat.lt_floor_add_one x; linarith
  have hKup : (K : ℝ) ≤ x := Nat.floor_le hx0
  have hMK : M ≤ K := by
    apply Nat.le_floor
    have : (M : ℝ) + 2 ≤ (M + 2 : ℝ) * (b : ℝ) ^ r := by nlinarith
    linarith
  have hbrK : (b : ℝ) ^ r ≤ K := by nlinarith
  set n := b.toNat with hndef
  have hnb : (n : ℤ) = b := Int.toNat_of_nonneg (by omega)
  have hnR : (n : ℝ) = (b : ℝ) := by exact_mod_cast hnb
  have hnpos : 0 < n := by omega
  obtain ⟨g, μ, ξ, h1, h2, h3, h4⟩ := tracks_of_approx θ K n hnpos a
  refine ⟨K, hMK, n, g, μ, ξ, ?_, h1, h2, h3, fun t ht => (h4 t ht).trans ?_⟩
  · have hrs : 1 ≤ (r : ℝ) * s := by
      have := Nat.le_ceil (1 / s)
      rw [← hrdef] at this
      rw [div_le_iff₀ hs] at this; linarith
    calc (n : ℝ) = (b : ℝ) ^ (1 : ℝ) := by rw [hnR, Real.rpow_one]
      _ ≤ (b : ℝ) ^ ((r : ℝ) * s) := Real.rpow_le_rpow_of_exponent_le hb1 hrs
      _ = ((b : ℝ) ^ r) ^ s := by rw [Real.rpow_mul (by linarith), Real.rpow_natCast]
      _ ≤ (K : ℝ) ^ s := Real.rpow_le_rpow (by positivity) hbrK hs.le
  · have e1 : |θ - a * Real.pi / n| = Real.pi * |θ / Real.pi - a / b| := by
      rw [hnR, show θ - a * Real.pi / b = Real.pi * (θ / Real.pi - a / b) by
        field_simp, abs_mul, abs_of_pos hπ]
    rw [e1]
    have hbm : (0 : ℝ) < (b : ℝ) ^ (r + L) := by positivity
    have hab' : |θ / Real.pi - a / b| ≤ 1 / (b : ℝ) ^ (r + L) := hab.le
    calc (K : ℝ) * (Real.pi * |θ / Real.pi - a / b|)
        ≤ (K : ℝ) * (Real.pi * (1 / (b : ℝ) ^ (r + L))) := by gcongr
      _ ≤ x * (Real.pi * (1 / (b : ℝ) ^ (r + L))) := by gcongr
      _ = ε := by rw [hxdef]; field_simp

/-- **C9.** `θ = π√2` satisfies T2c-ba's hypothesis with `c = 1/4`. -/
theorem sqrt_two_badly_approximable :
    ∀ (p : ℤ) (q : ℕ), 0 < q →
      (1 / 4 : ℝ) / (q : ℝ) ^ 2 ≤ |Real.pi * Real.sqrt 2 / Real.pi - p / q| := by
  intro p q hq
  rw [mul_div_cancel_left₀ _ Real.pi_ne_zero]
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have hq1 : (1 : ℝ) ≤ q := by exact_mod_cast hq
  have hs : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hs0 : 0 ≤ Real.sqrt 2 := Real.sqrt_nonneg 2
  set u := Real.sqrt 2 - p / q with hu
  have hid : u * (2 * Real.sqrt 2 - u) * (q : ℝ) ^ 2 = 2 * (q : ℝ) ^ 2 - (p : ℝ) ^ 2 := by
    rw [hu]; field_simp; linear_combination (q : ℝ) ^ 2 * hs
  have hne : (2 * (q : ℤ) ^ 2 - p ^ 2) ≠ 0 := by
    intro h
    apply irrational_sqrt_two
    refine ⟨(|p| : ℚ) / q, ?_⟩
    have hpq : (p : ℝ) ^ 2 = 2 * (q : ℝ) ^ 2 := by
      have : ((2 * (q : ℤ) ^ 2 - p ^ 2 : ℤ) : ℝ) = 0 := by exact_mod_cast h
      push_cast at this; linarith
    push_cast
    rw [eq_comm, Real.sqrt_eq_iff_mul_self_eq (by norm_num) (by positivity)]
    field_simp
    rw [sq_abs]; linarith
  have hint : (1 : ℝ) ≤ |2 * (q : ℝ) ^ 2 - (p : ℝ) ^ 2| := by
    have := Int.one_le_abs hne
    exact_mod_cast this
  rw [← hid, abs_mul, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < (q : ℝ) ^ 2)] at hint
  have hqq : (1 : ℝ) ≤ (q : ℝ) ^ 2 := one_le_pow₀ hq1
  rw [div_le_iff₀ (by positivity)]
  by_cases hu1 : 1 ≤ |u|
  · nlinarith
  · push Not at hu1
    have hs15 : Real.sqrt 2 < 3 / 2 := by nlinarith
    have h4 : |2 * Real.sqrt 2 - u| ≤ 4 := by
      rw [abs_le]; constructor <;> nlinarith [abs_lt.mp hu1, abs_nonneg u, le_abs_self u, neg_abs_le u]
    have h5 : |u| * |2 * Real.sqrt 2 - u| * (q : ℝ) ^ 2 ≤ |u| * 4 * (q : ℝ) ^ 2 := by gcongr
    linarith

/-- **C10.** `θ = π · liouvilleNumber 2` satisfies T2c-liou's hypothesis. -/
theorem liouville_inhabited : Liouville (Real.pi * liouvilleNumber 2 / Real.pi) := by
  rw [mul_div_cancel_left₀ _ Real.pi_ne_zero]
  exact liouville_liouvilleNumber (le_refl 2)

/-! ### T2c-rate (amendment 2): a power lower rate over valid laws -/

/-- **C11.** At `θ = π√2` and every `ε ∈ (0, 1/4)`, every horizon has a valid realization within
`ε` on at most `√(4πK/ε) + 1` states. -/
theorem sqrt_two_tracked {ε : ℝ} (hε0 : 0 < ε) (hε : ε < 1 / 4) (K : ℕ) :
    ∃ (n : ℕ) (g : Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
      (n : ℝ) ≤ Real.sqrt (4 * Real.pi * K / ε) + 1 ∧
      (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧ (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧
      ∀ k ≤ K, |realizedLaw g μ ξ k - gateLaw (Real.pi * Real.sqrt 2) k| ≤ ε := by
  have _h := hε
  have h := tracks_badly_approximable (θ := Real.pi * Real.sqrt 2) (c := 1 / 4) (by norm_num)
    sqrt_two_badly_approximable hε0 K
  have e : Real.pi * K / (1 / 4 * ε) = 4 * Real.pi * K / ε := by
    field_simp
  rw [e] at h
  exact h

/-- A bounded `l`-periodic sequence against `cos (k · 2θ)`: the partial sums are at most
`l / |sin (l θ)|`. -/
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

/-- Jordan's inequality at distance from the integers: `|sin (π y)| ≥ 2 δ` when `y` is at
distance at least `δ` from every integer. -/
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

/-- From the badly-approximable hypothesis: `|sin (l θ)| ≥ 2c/l`. -/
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

/-- Each state of a finite permutation returns within `n` steps. -/
theorem exists_return {n : ℕ} (g : Equiv.Perm (Fin n)) (c : Fin n) :
    ∃ l : ℕ, 0 < l ∧ l ≤ n ∧ (g ^ l) c = c := by
  obtain ⟨i, j, hij, h⟩ := Fintype.exists_ne_map_eq_of_card_lt
    (fun i : Fin (n + 1) => (g ^ (i : ℕ)) c) (by simp)
  rcases lt_or_gt_of_ne (Fin.val_ne_of_ne hij) with hlt | hlt
  · refine ⟨j - i, by omega, by omega, ?_⟩
    refine (g ^ (i : ℕ)).injective ?_
    rw [← Equiv.Perm.mul_apply, ← pow_add, Nat.add_sub_cancel' hlt.le]
    exact h.symm
  · refine ⟨i - j, by omega, by omega, ?_⟩
    refine (g ^ (j : ℕ)).injective ?_
    rw [← Equiv.Perm.mul_apply, ← pow_add, Nat.add_sub_cancel' hlt.le]
    exact h

/-- **T2c-rate.** For `θ/π` badly approximable with constant `c` and `ε < 1/4`, every finite
step-local realization with a valid law tracking within `ε` to horizon `K` satisfies
`n² ≥ 2c((1/4 - ε)(K + 1) - E)`, with `E = 1/(2|sin θ|) + 1/(4|sin 2θ|)`. -/
theorem carrier_lower_rate {θ c ε : ℝ} (hc : 0 < c)
    (hba : ∀ (p : ℤ) (q : ℕ), 0 < q → c / (q : ℝ) ^ 2 ≤ |θ / Real.pi - p / q|)
    (hε : ε < 1 / 4) (K n : ℕ) (g : Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ)
    (hμ : ∀ i, 0 ≤ μ i) (hμ1 : ∑ i, μ i = 1) (hξ : ∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1)
    (h : ∀ k ≤ K, |realizedLaw g μ ξ k - gateLaw θ k| ≤ ε) :
    2 * c * ((1 / 4 - ε) * (K + 1)
        - (1 / (2 * |Real.sin θ|) + 1 / (4 * |Real.sin (2 * θ)|))) ≤ (n : ℝ) ^ 2 := by
  have _h := hε
  have hs1 : 0 < |Real.sin θ| := by
    have := sin_mul_ge_of_ba hba (l := 1) one_pos
    rw [Nat.cast_one, one_mul] at this
    linarith [div_pos hc (show (0 : ℝ) < ((1 : ℕ) : ℝ) by norm_num)]
  have hs2 : 0 < |Real.sin (2 * θ)| := by
    have := sin_mul_ge_of_ba hba (l := 2) two_pos
    have hp : 0 < 2 * (c / ((2 : ℕ) : ℝ)) := by positivity
    push_cast at this hp
    linarith
  set C : ℕ → ℝ := fun k => Real.cos (k * (2 * θ)) with hC
  -- the realized sum
  set R := ∑ k ∈ Finset.range (K + 1), realizedLaw g μ ξ k * C k with hR
  have hRe : R = ∑ i, μ i * ∑ k ∈ Finset.range (K + 1), ξ ((g ^ k) i) * C k := by
    rw [hR]
    simp only [realizedLaw, Finset.sum_mul, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun k _ => ?_
    ring
  have hstate : ∀ i, |∑ k ∈ Finset.range (K + 1), ξ ((g ^ k) i) * C k| ≤ (n : ℝ) ^ 2 / (2 * c) := by
    intro i
    obtain ⟨l, hl0, hln, hret⟩ := exists_return g i
    have hper := periodic_cos_sum θ (fun k => ξ ((g ^ k) i)) l (K + 1)
      (fun k => by have := hξ ((g ^ k) i); rw [abs_le]; constructor <;> linarith)
      (fun k => by
        show ξ ((g ^ (k + l)) i) = ξ ((g ^ k) i)
        rw [pow_add, Equiv.Perm.mul_apply, hret])
    have hsin := sin_mul_ge_of_ba hba hl0
    have hl' : (0 : ℝ) < l := by exact_mod_cast hl0
    have hln' : (l : ℝ) ≤ n := by exact_mod_cast hln
    set A := |∑ k ∈ Finset.range (K + 1), ξ ((g ^ k) i) * C k|
    have hA0 : 0 ≤ A := abs_nonneg _
    have h1 : A * (2 * (c / l)) ≤ l := (mul_le_mul_of_nonneg_left hsin hA0).trans hper
    have h2 : A * (2 * c) ≤ (l : ℝ) ^ 2 := by
      have : A * (2 * (c / l)) * l = A * (2 * c) := by field_simp
      nlinarith
    rw [le_div_iff₀ (by positivity)]
    nlinarith
  have hRle : R ≤ (n : ℝ) ^ 2 / (2 * c) := by
    rw [hRe]
    calc ∑ i, μ i * ∑ k ∈ Finset.range (K + 1), ξ ((g ^ k) i) * C k
        ≤ ∑ i, μ i * ((n : ℝ) ^ 2 / (2 * c)) := by
          refine Finset.sum_le_sum fun i _ => ?_
          exact mul_le_mul_of_nonneg_left ((le_abs_self _).trans (hstate i)) (hμ i)
      _ = (n : ℝ) ^ 2 / (2 * c) := by rw [← Finset.sum_mul, hμ1, one_mul]
  -- the benchmark sum
  set B := ∑ k ∈ Finset.range (K + 1), gateLaw θ k * C k with hB
  have hB1 := periodic_cos_sum θ (fun _ => 1) 1 (K + 1) (fun _ => by simp) (fun _ => rfl)
  have hB2 := periodic_cos_sum (2 * θ) (fun _ => 1) 1 (K + 1) (fun _ => by simp) (fun _ => rfl)
  simp only [one_mul, Nat.cast_one] at hB1 hB2
  set U := ∑ k ∈ Finset.range (K + 1), Real.cos (k * (2 * θ))
  set V := ∑ k ∈ Finset.range (K + 1), Real.cos (k * (2 * (2 * θ)))
  have hBe : B = U / 2 + (K + 1) / 4 + V / 4 := by
    rw [hB]
    have : ∀ k : ℕ, gateLaw θ k * C k
        = Real.cos (k * (2 * θ)) / 2 + 1 / 4 + Real.cos (k * (2 * (2 * θ))) / 4 := by
      intro k
      rw [gateLaw_eq_half, hC]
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
    calc ∑ k ∈ Finset.range (K + 1), |realizedLaw g μ ξ k * C k - gateLaw θ k * C k|
        ≤ ∑ _k ∈ Finset.range (K + 1), ε := by
          refine Finset.sum_le_sum fun k hk => ?_
          rw [← sub_mul, abs_mul]
          have hk' : k ≤ K := by rw [Finset.mem_range] at hk; omega
          have h1 := h k hk'
          have h2 : |C k| ≤ 1 := Real.abs_cos_le_one _
          have h3 := abs_nonneg (realizedLaw g μ ξ k - gateLaw θ k)
          nlinarith [abs_nonneg (C k)]
      _ = ε * (K + 1) := by simp; ring
  have hfin : (1 / 4 - ε) * (K + 1) - (1 / (2 * |Real.sin θ|) + 1 / (4 * |Real.sin (2 * θ)|))
      ≤ (n : ℝ) ^ 2 / (2 * c) := by
    have := (abs_le.mp hD).1
    linarith
  rw [le_div_iff₀ (by positivity)] at hfin
  linarith

/-- **T2c-rate-√2.** The form fixed in `AMENDMENT-1.md` §4, at `θ = π√2`, with `s = 1/2`, for
every `ε ∈ (0, 1/4)`. -/
theorem carrier_lower_sqrt_two {ε : ℝ} (hε0 : 0 < ε) (hε : ε < 1 / 4) :
    ∃ (c₀ : ℝ) (K₀ : ℕ), 0 < c₀ ∧ ∀ K : ℕ, K₀ ≤ K →
      ∀ (n : ℕ) (g : Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
        (∀ i, 0 ≤ μ i) → ∑ i, μ i = 1 → (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) →
        (∀ k ≤ K, |realizedLaw g μ ξ k - gateLaw (Real.pi * Real.sqrt 2) k| ≤ ε) →
        c₀ * (K : ℝ) ^ ((1 : ℝ) / 2) ≤ n := by
  have _h := hε0
  set θ := Real.pi * Real.sqrt 2
  set E := 1 / (2 * |Real.sin θ|) + 1 / (4 * |Real.sin (2 * θ)|) with hE
  have hE0 : 0 ≤ E := by positivity
  have hη : 0 < 1 / 4 - ε := by linarith
  refine ⟨Real.sqrt ((1 / 4 - ε) / 4), ⌈2 * E / (1 / 4 - ε)⌉₊,
    Real.sqrt_pos.mpr (by positivity), fun K hK n g μ ξ hμ hμ1 hξ htr => ?_⟩
  have hlow := carrier_lower_rate (θ := θ) (c := 1 / 4) (by norm_num)
    sqrt_two_badly_approximable hε K n g μ ξ hμ hμ1 hξ htr
  rw [← hE] at hlow
  have hK' : 2 * E / (1 / 4 - ε) ≤ K := (Nat.ceil_le.mp hK)
  have hK'' : 2 * E ≤ (1 / 4 - ε) * K := by
    rw [div_le_iff₀ hη] at hK'; linarith
  have hn2 : (1 / 4 - ε) / 4 * K ≤ (n : ℝ) ^ 2 := by nlinarith
  rw [← Real.sqrt_eq_rpow, ← Real.sqrt_mul (by positivity)]
  calc Real.sqrt ((1 / 4 - ε) / 4 * K) ≤ Real.sqrt ((n : ℝ) ^ 2) := Real.sqrt_le_sqrt hn2
    _ = n := Real.sqrt_sq (Nat.cast_nonneg n)
/-! ### Amendment 3: sequences of gates -/

section Words

/-- The phase gate `diag(1, e^{iφ})`. -/
noncomputable def phase2 (φ : ℝ) : Matrix (Fin 2) (Fin 2) ℂ :=
  Matrix.diagonal ![1, Complex.exp (φ * Complex.I)]

/-- The bit-flip gate. -/
def flip2 : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; 1, 0]

/-- The matrix of a word of gates, first letter applied first. -/
noncomputable def wordMat {A : Type*} (U : A → Matrix (Fin 2) (Fin 2) ℂ) (w : List A) :
    Matrix (Fin 2) (Fin 2) ℂ :=
  w.foldl (fun M a => U a * M) 1

/-- The quantum benchmark of a word: prepare `|0⟩`, apply the word, read outcome `0`. -/
noncomputable def wordLaw {A : Type*} (U : A → Matrix (Fin 2) (Fin 2) ℂ) (w : List A) : ℝ :=
  ‖(wordMat U w) 0 0‖ ^ 2

/-- The carrier bijection of a word: one fixed bijection per gate, first letter applied first. -/
def wordPerm {A C : Type*} (g : A → Equiv.Perm C) (w : List A) : Equiv.Perm C :=
  w.foldl (fun h a => g a * h) 1

/-- The realized law of a word. -/
noncomputable def wordRealized {A C : Type*} [Fintype C] (g : A → Equiv.Perm C) (μ ξ : C → ℝ)
    (w : List A) : ℝ :=
  ∑ c, μ c * ξ ((wordPerm g w) c)

/-- The word `v` repeated `m` times. -/
def repWord {A : Type*} (v : List A) (m : ℕ) : List A := (List.replicate m v).flatten

/-- The solvable pair: `true ↦ rot θ`, `false ↦ flip2`. -/
noncomputable def flipPair (θ : ℝ) : Bool → Matrix (Fin 2) (Fin 2) ℂ :=
  fun b => if b then rot θ else flip2

/-- The dense pair: `true ↦ rot θ`, `false ↦ phase2 φ`. -/
noncomputable def densePair (θ φ : ℝ) : Bool → Matrix (Fin 2) (Fin 2) ℂ :=
  fun b => if b then rot θ else phase2 φ

/-! #### Ordered products of words -/

/-- The ordered product `f aₙ * ⋯ * f a₁` of a word `[a₁, …, aₙ]`. -/
def foldMul {M A : Type*} [Monoid M] (f : A → M) (w : List A) : M :=
  w.foldl (fun y a => f a * y) 1

theorem foldl_mul_right {M A : Type*} [Monoid M] (f : A → M) (w : List A) (x : M) :
    w.foldl (fun y a => f a * y) x = foldMul f w * x := by
  induction w generalizing x with
  | nil => simp [foldMul]
  | cons a w ih =>
    unfold foldMul
    rw [List.foldl_cons, List.foldl_cons, ih (f a * x), ih (f a * 1), mul_one, mul_assoc]

theorem foldMul_append {M A : Type*} [Monoid M] (f : A → M) (v w : List A) :
    foldMul f (v ++ w) = foldMul f w * foldMul f v := by
  unfold foldMul
  rw [List.foldl_append]
  exact foldl_mul_right f w _

theorem foldMul_concat {M A : Type*} [Monoid M] (f : A → M) (w : List A) (a : A) :
    foldMul f (w ++ [a]) = f a * foldMul f w := by
  rw [foldMul_append]
  simp [foldMul]

theorem foldMul_replicate {M A : Type*} [Monoid M] (f : A → M) (a : A) (k : ℕ) :
    foldMul f (List.replicate k a) = f a ^ k := by
  induction k with
  | zero => simp [foldMul]
  | succ k ih => rw [List.replicate_succ', foldMul_concat, ih, pow_succ']

theorem repWord_succ {A : Type*} (v : List A) (m : ℕ) : repWord v (m + 1) = repWord v m ++ v := by
  simp [repWord, List.replicate_succ', List.flatten_append]

theorem repWord_length {A : Type*} (v : List A) (m : ℕ) : (repWord v m).length = m * v.length := by
  induction m with
  | zero => simp [repWord]
  | succ m ih => rw [repWord_succ, List.length_append, ih]; ring

theorem foldMul_repWord {M A : Type*} [Monoid M] (f : A → M) (v : List A) (m : ℕ) :
    foldMul f (repWord v m) = foldMul f v ^ m := by
  induction m with
  | zero => simp [repWord, foldMul]
  | succ m ih => rw [repWord_succ, foldMul_append, ih, pow_succ']

theorem foldMul_map {M N A : Type*} [Monoid M] [Monoid N] (f : A → M) (φ : M →* N) (w : List A) :
    foldMul (fun a => φ (f a)) w = φ (foldMul f w) := by
  induction w using List.reverseRecOn with
  | nil => simp [foldMul]
  | append_singleton w a ih => rw [foldMul_concat, foldMul_concat, ih, map_mul]

theorem wordMat_eq {A : Type*} (U : A → Matrix (Fin 2) (Fin 2) ℂ) (w : List A) :
    wordMat U w = foldMul U w := rfl

theorem wordPerm_eq {A C : Type*} (g : A → Equiv.Perm C) (w : List A) :
    wordPerm g w = foldMul g w := rfl

/-! #### Controls C12–C14 and the regime-(i) reduction -/

/-- C12 (registered control): one-letter words are the single-gate model. -/
theorem word_single {A : Type*} (U : A → Matrix (Fin 2) (Fin 2) ℂ) (a : A) {θ : ℝ}
    (hU : U a = rot θ) {C : Type*} [Fintype C] (g : A → Equiv.Perm C) (μ ξ : C → ℝ) (k : ℕ) :
    wordLaw U (List.replicate k a) = gateLaw θ k ∧
      wordRealized g μ ξ (List.replicate k a) = realizedLaw (g a) μ ξ k := by
  refine ⟨?_, ?_⟩
  · unfold wordLaw gateLaw
    rw [wordMat_eq, foldMul_replicate, hU]
  · unfold wordRealized realizedLaw
    rw [wordPerm_eq, foldMul_replicate]

/-- C13 (registered control): the gates of `flipPair θ` do not commute when `sin θ ≠ 0`. -/
theorem flipPair_noncomm {θ : ℝ} (hθ : Real.sin θ ≠ 0) : rot θ * flip2 ≠ flip2 * rot θ := by
  intro h
  have h00 := congrFun (congrFun h 0) 0
  simp [rot, flip2, Matrix.mul_apply, Fin.sum_univ_two, -Complex.ofReal_sin,
    -Complex.ofReal_cos] at h00
  have h2 : (Real.sin θ : ℂ) = 0 := by linear_combination -h00 / 2
  exact hθ (by exact_mod_cast h2)

/-- T3-red (registered, regime (i)): a periodic schedule is a single bijection at multiples of
its period. -/
theorem word_rep {A C : Type*} [Fintype C] (U : A → Matrix (Fin 2) (Fin 2) ℂ)
    (g : A → Equiv.Perm C) (μ ξ : C → ℝ) (v : List A) (m : ℕ) :
    wordMat U (repWord v m) = wordMat U v ^ m ∧
      wordRealized g μ ξ (repWord v m) = realizedLaw (wordPerm g v) μ ξ m := by
  refine ⟨?_, ?_⟩
  · simp only [wordMat_eq, foldMul_repWord]
  · unfold wordRealized realizedLaw
    simp only [wordPerm_eq, foldMul_repWord]

/-- C14 (registered control): the hypothesis `hlaw` of the regime-(i) statements is inhabited,
by the one-letter period `[true]` of `flipPair θ`, with `a = b = 1/2`. -/
theorem flipPair_hlaw (θ : ℝ) (m : ℕ) :
    wordLaw (flipPair θ) (repWord [true] m) = 1 / 2 + 1 / 2 * Real.cos (m * (2 * θ)) := by
  have h1 : foldMul (flipPair θ) [true] = rot θ := by simp [foldMul, flipPair]
  have h2 := gateLaw_eq_half θ m
  unfold gateLaw at h2
  unfold wordLaw
  rw [wordMat_eq, foldMul_repWord, h1, h2, show 2 * ((m : ℝ) * θ) = (m : ℝ) * (2 * θ) by ring]
  ring

/-! #### Regime (i): unboundedness and the lower rate for a periodic schedule -/

/-- T3i-unb (registered, regime (i)): a periodic schedule whose period law oscillates with
amplitude `b` at an irrational angle forces an unbounded carrier at every `ε < b`. -/
theorem schedule_unbounded {A : Type*} (U : A → Matrix (Fin 2) (Fin 2) ℂ) (v : List A)
    {a b θ : ℝ} (hb : 0 < b) (hθ : Irrational (θ / Real.pi))
    (hlaw : ∀ m : ℕ, wordLaw U (repWord v m) = a + b * Real.cos (m * (2 * θ)))
    {ε : ℝ} (hε : ε < b) (N : ℕ) :
    ∃ K : ℕ, ∀ (n : ℕ), n ≤ N → ∀ (g : A → Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
      ∃ m : ℕ, m * v.length ≤ K ∧
        ε < |wordRealized g μ ξ (repWord v m) - wordLaw U (repWord v m)| := by
  have hδ : 0 < (b - ε) / b := div_pos (by linarith) hb
  have hbδ : b * ((b - ε) / b) = b - ε := by field_simp
  have hP : 0 < N.factorial := Nat.factorial_pos N
  obtain ⟨j₁, h₁⟩ := benchmark_near hθ hP 0 0 hδ
  obtain ⟨j₂, h₂⟩ := benchmark_near hθ hP 0 Real.pi hδ
  rw [Real.cos_zero] at h₁
  rw [Real.cos_pi] at h₂
  refine ⟨N.factorial * max j₁ j₂ * v.length, fun n hn g μ ξ => ?_⟩
  obtain ⟨t, ht⟩ : orderOf (wordPerm g v) ∣ N.factorial := by
    have h1 := orderOf_dvd_card (x := wordPerm g v)
    rw [Fintype.card_perm, Fintype.card_fin] at h1
    exact h1.trans (Nat.factorial_dvd_factorial hn)
  have e : ∀ j, wordRealized g μ ξ (repWord v (0 + N.factorial * j))
      = realizedLaw (wordPerm g v) μ ξ 0 := by
    intro j
    rw [(word_rep U g μ ξ v _).2, ht, mul_assoc]
    exact realizedLaw_add_mul_orderOf (wordPerm g v) μ ξ 0 (t * j)
  have b₁ := hlaw (0 + N.factorial * j₁)
  have b₂ := hlaw (0 + N.factorial * j₂)
  rw [show (((0 + N.factorial * j₁ : ℕ) : ℝ)) * (2 * θ)
      = 2 * (((0 + N.factorial * j₁ : ℕ) : ℝ) * θ) by ring] at b₁
  rw [show (((0 + N.factorial * j₂ : ℕ) : ℝ)) * (2 * θ)
      = 2 * (((0 + N.factorial * j₂ : ℕ) : ℝ) * θ) by ring] at b₂
  by_cases hc : realizedLaw (wordPerm g v) μ ξ 0 ≤ a
  · refine ⟨0 + N.factorial * j₁, ?_, ?_⟩
    · rw [zero_add]
      exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (le_max_left _ _))
    rw [e, b₁, abs_sub_comm]
    have k1 := mul_lt_mul_of_pos_left (abs_lt.mp h₁).1 hb
    rw [mul_neg, hbδ, mul_sub, mul_one] at k1
    refine lt_of_lt_of_le ?_ (le_abs_self _)
    linarith
  · refine ⟨0 + N.factorial * j₂, ?_, ?_⟩
    · rw [zero_add]
      exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (le_max_right _ _))
    rw [e, b₂]
    have k2 := mul_lt_mul_of_pos_left (abs_lt.mp h₂).2 hb
    rw [hbδ, sub_neg_eq_add, mul_add, mul_one] at k2
    refine lt_of_lt_of_le ?_ (le_abs_self _)
    linarith

/-- T3i-rate (registered, regime (i)): the single-gate lower rate for a periodic schedule. -/
theorem schedule_lower_rate {A : Type*} (U : A → Matrix (Fin 2) (Fin 2) ℂ) (v : List A)
    {a b θ c ε : ℝ} (hb : 0 < b) (hc : 0 < c)
    (hba : ∀ (p : ℤ) (q : ℕ), 0 < q → c / (q : ℝ) ^ 2 ≤ |θ / Real.pi - p / q|)
    (hlaw : ∀ m : ℕ, wordLaw U (repWord v m) = a + b * Real.cos (m * (2 * θ)))
    (M n : ℕ) (g : A → Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ)
    (hμ : ∀ i, 0 ≤ μ i) (hμ1 : ∑ i, μ i = 1) (hξ : ∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1)
    (h : ∀ m ≤ M, |wordRealized g μ ξ (repWord v m) - wordLaw U (repWord v m)| ≤ ε) :
    2 * c * ((b / 2 - ε) * (M + 1)
        - (|a| / |Real.sin θ| + b / (2 * |Real.sin (2 * θ)|))) ≤ (n : ℝ) ^ 2 := by
  have hs1 : 0 < |Real.sin θ| := by
    have := sin_mul_ge_of_ba hba (l := 1) one_pos
    rw [Nat.cast_one, one_mul] at this
    linarith [div_pos hc (show (0 : ℝ) < ((1 : ℕ) : ℝ) by norm_num)]
  have hs2 : 0 < |Real.sin (2 * θ)| := by
    have := sin_mul_ge_of_ba hba (l := 2) two_pos
    have hp : 0 < 2 * (c / ((2 : ℕ) : ℝ)) := by positivity
    push_cast at this hp
    linarith
  set G := wordPerm g v with hG
  set C : ℕ → ℝ := fun k => Real.cos (k * (2 * θ)) with hC
  have h' : ∀ k ≤ M, |realizedLaw G μ ξ k - (a + b * C k)| ≤ ε := by
    intro k hk
    have := h k hk
    rwa [(word_rep U g μ ξ v k).2, hlaw k] at this
  -- the realized sum
  set R := ∑ k ∈ Finset.range (M + 1), realizedLaw G μ ξ k * C k with hR
  have hRe : R = ∑ i, μ i * ∑ k ∈ Finset.range (M + 1), ξ ((G ^ k) i) * C k := by
    rw [hR]
    simp only [realizedLaw, Finset.sum_mul, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun k _ => ?_
    ring
  have hstate : ∀ i, |∑ k ∈ Finset.range (M + 1), ξ ((G ^ k) i) * C k| ≤ (n : ℝ) ^ 2 / (2 * c) := by
    intro i
    obtain ⟨l, hl0, hln, hret⟩ := exists_return G i
    have hper := periodic_cos_sum θ (fun k => ξ ((G ^ k) i)) l (M + 1)
      (fun k => by have := hξ ((G ^ k) i); rw [abs_le]; constructor <;> linarith)
      (fun k => by
        show ξ ((G ^ (k + l)) i) = ξ ((G ^ k) i)
        rw [pow_add, Equiv.Perm.mul_apply, hret])
    have hsin := sin_mul_ge_of_ba hba hl0
    have hl' : (0 : ℝ) < l := by exact_mod_cast hl0
    have hln' : (l : ℝ) ≤ n := by exact_mod_cast hln
    set A := |∑ k ∈ Finset.range (M + 1), ξ ((G ^ k) i) * C k|
    have hA0 : 0 ≤ A := abs_nonneg _
    have h1 : A * (2 * (c / l)) ≤ l := (mul_le_mul_of_nonneg_left hsin hA0).trans hper
    have h2 : A * (2 * c) ≤ (l : ℝ) ^ 2 := by
      have : A * (2 * (c / l)) * l = A * (2 * c) := by field_simp
      nlinarith
    rw [le_div_iff₀ (by positivity)]
    nlinarith
  have hRle : R ≤ (n : ℝ) ^ 2 / (2 * c) := by
    rw [hRe]
    calc ∑ i, μ i * ∑ k ∈ Finset.range (M + 1), ξ ((G ^ k) i) * C k
        ≤ ∑ i, μ i * ((n : ℝ) ^ 2 / (2 * c)) := by
          refine Finset.sum_le_sum fun i _ => ?_
          exact mul_le_mul_of_nonneg_left ((le_abs_self _).trans (hstate i)) (hμ i)
      _ = (n : ℝ) ^ 2 / (2 * c) := by rw [← Finset.sum_mul, hμ1, one_mul]
  -- the benchmark sum
  set B := ∑ k ∈ Finset.range (M + 1), (a + b * C k) * C k with hB
  have hB1 := periodic_cos_sum θ (fun _ => 1) 1 (M + 1) (fun _ => by simp) (fun _ => rfl)
  have hB2 := periodic_cos_sum (2 * θ) (fun _ => 1) 1 (M + 1) (fun _ => by simp) (fun _ => rfl)
  simp only [one_mul, Nat.cast_one] at hB1 hB2
  set U' := ∑ k ∈ Finset.range (M + 1), Real.cos (k * (2 * θ))
  set V := ∑ k ∈ Finset.range (M + 1), Real.cos (k * (2 * (2 * θ)))
  have hBe : B = a * U' + b * ((M + 1) / 2 + V / 2) := by
    rw [hB]
    have : ∀ k : ℕ, (a + b * C k) * C k
        = a * Real.cos (k * (2 * θ)) + b * (1 / 2 + Real.cos (k * (2 * (2 * θ))) / 2) := by
      intro k
      rw [hC]
      simp only
      have := Real.cos_sq ((k : ℝ) * (2 * θ))
      rw [show 2 * ((k : ℝ) * (2 * θ)) = k * (2 * (2 * θ)) by ring] at this
      linear_combination b * this
    simp only [this, Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.sum_div,
      Finset.sum_const, Finset.card_range, nsmul_eq_mul]
    push_cast; ring
  have hU : |U'| ≤ 1 / |Real.sin θ| := by rw [le_div_iff₀ hs1]; exact hB1
  have hV : |V| ≤ 1 / |Real.sin (2 * θ)| := by rw [le_div_iff₀ hs2]; exact hB2
  have hBge : b * (M + 1 : ℝ) / 2 - (|a| / |Real.sin θ| + b / (2 * |Real.sin (2 * θ)|)) ≤ B := by
    rw [hBe]
    have e1 : |a| / |Real.sin θ| = |a| * (1 / |Real.sin θ|) := by ring
    have e2 : b / (2 * |Real.sin (2 * θ)|) = b * (1 / |Real.sin (2 * θ)|) / 2 := by
      field_simp
    have k1 : |a| * |U'| ≤ |a| * (1 / |Real.sin θ|) :=
      mul_le_mul_of_nonneg_left hU (abs_nonneg a)
    have k2 : b * |V| ≤ b * (1 / |Real.sin (2 * θ)|) := mul_le_mul_of_nonneg_left hV hb.le
    have k3 : -(|a| * |U'|) ≤ a * U' := by rw [← abs_mul]; exact neg_abs_le _
    have k4 : -(b * |V|) ≤ b * V := by
      rw [← abs_of_pos hb, ← abs_mul, abs_of_pos hb]; exact neg_abs_le _
    rw [e1, e2]
    nlinarith
  -- the tracking error
  have hD : |R - B| ≤ ε * (M + 1) := by
    rw [hR, hB, ← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    calc ∑ k ∈ Finset.range (M + 1), |realizedLaw G μ ξ k * C k - (a + b * C k) * C k|
        ≤ ∑ _k ∈ Finset.range (M + 1), ε := by
          refine Finset.sum_le_sum fun k hk => ?_
          rw [← sub_mul, abs_mul]
          have hk' : k ≤ M := by rw [Finset.mem_range] at hk; omega
          have h1 := h' k hk'
          have h2 : |C k| ≤ 1 := Real.abs_cos_le_one _
          have h3 := abs_nonneg (realizedLaw G μ ξ k - (a + b * C k))
          nlinarith [abs_nonneg (C k)]
      _ = ε * (M + 1) := by simp; ring
  have hfin : (b / 2 - ε) * (M + 1) - (|a| / |Real.sin θ| + b / (2 * |Real.sin (2 * θ)|))
      ≤ (n : ℝ) ^ 2 / (2 * c) := by
    have := (abs_le.mp hD).1
    nlinarith
  rw [le_div_iff₀ (by positivity)] at hfin
  linarith

/-! #### Regime (ii): every word -/

/-- T3ii-unb (registered, regime (ii)): one fixed bijection per gate for every word; some word
oscillating at an irrational angle forces an unbounded carrier at every `ε < b`. -/
theorem words_unbounded {A : Type*} (U : A → Matrix (Fin 2) (Fin 2) ℂ) (v : List A)
    {a b θ : ℝ} (hb : 0 < b) (hθ : Irrational (θ / Real.pi))
    (hlaw : ∀ m : ℕ, wordLaw U (repWord v m) = a + b * Real.cos (m * (2 * θ)))
    {ε : ℝ} (hε : ε < b) (N : ℕ) :
    ∃ K : ℕ, ∀ (n : ℕ), n ≤ N → ∀ (g : A → Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
      ∃ w : List A, w.length ≤ K ∧ ε < |wordRealized g μ ξ w - wordLaw U w| := by
  obtain ⟨K, hK⟩ := schedule_unbounded U v hb hθ hlaw hε N
  refine ⟨K, fun n hn g μ ξ => ?_⟩
  obtain ⟨m, hm, hgt⟩ := hK n hn g μ ξ
  exact ⟨repWord v m, by rw [repWord_length]; exact hm, hgt⟩

/-- T3ii-flip-low (registered, regime (ii)): the solvable pair at `θ = π√2` inherits the
single-gate lower rate. -/
theorem flipPair_lower {ε : ℝ} (hε0 : 0 < ε) (hε : ε < 1 / 4) :
    ∃ (c₀ : ℝ) (K₀ : ℕ), 0 < c₀ ∧ ∀ K : ℕ, K₀ ≤ K →
      ∀ (n : ℕ) (g : Bool → Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
        (∀ i, 0 ≤ μ i) → ∑ i, μ i = 1 → (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) →
        (∀ w : List Bool, w.length ≤ K →
          |wordRealized g μ ξ w - wordLaw (flipPair (Real.pi * Real.sqrt 2)) w| ≤ ε) →
        c₀ * (K : ℝ) ^ ((1 : ℝ) / 2) ≤ n := by
  obtain ⟨c₀, K₀, hc₀, hK⟩ := carrier_lower_sqrt_two hε0 hε
  refine ⟨c₀, K₀, hc₀, fun K hK0 n g μ ξ hμ hμ1 hξ htr => ?_⟩
  refine hK K hK0 n (g true) μ ξ hμ hμ1 hξ fun k hk => ?_
  have h1 := htr (List.replicate k true) (by simpa using hk)
  obtain ⟨e1, e2⟩ := word_single (flipPair (Real.pi * Real.sqrt 2)) true
    (θ := Real.pi * Real.sqrt 2) (by simp [flipPair]) g μ ξ k
  rwa [e1, e2] at h1

/-! #### The solvable pair: a dihedral carrier -/

/-- The rotation step of the dihedral carrier `ℤ/q × ℤ/2`. -/
def dRot (q : ℕ) : Equiv.Perm (ZMod q × Bool) :=
  Equiv.prodCongr (Equiv.addRight 1) (Equiv.refl Bool)

/-- The flip step of the dihedral carrier. -/
def dFlip (q : ℕ) : Equiv.Perm (ZMod q × Bool) :=
  Function.Involutive.toPerm (fun x => (-x.1, !x.2)) (fun x => by simp)

/-- One bijection per gate of the solvable pair. -/
def dGate (q : ℕ) : Bool → Equiv.Perm (ZMod q × Bool) := fun b => if b then dRot q else dFlip q

theorem flip2_mul_self : flip2 * flip2 = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [flip2, Matrix.mul_apply, Fin.sum_univ_two]

theorem rot_mul_flip2 (x : ℝ) : rot x * flip2 = flip2 * rot (-x) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [rot, flip2, Matrix.mul_apply, Fin.sum_univ_two, Real.cos_neg, Real.sin_neg]

/-- Normal form of a word of the solvable pair, and the carrier state it reaches. -/
theorem flip_normal (θ : ℝ) (q : ℕ) (w : List Bool) :
    ∃ (t : ℤ) (e : Bool), |t| ≤ w.length ∧
      wordMat (flipPair θ) w = (if e then flip2 else 1) * rot (t * θ) ∧
      wordPerm (dGate q) w (0, false) = (((if e then -t else t : ℤ) : ZMod q), e) := by
  induction w using List.reverseRecOn with
  | nil => exact ⟨0, false, by simp, by simp [wordMat, rot_zero], by simp [wordPerm]⟩
  | append_singleton w a ih =>
    obtain ⟨t, e, ht, hM, hP⟩ := ih
    rw [wordMat_eq] at hM ⊢
    rw [wordPerm_eq] at hP ⊢
    rw [foldMul_concat, foldMul_concat, hM, Equiv.Perm.mul_apply, hP]
    have hlen : (((w ++ [a]).length : ℕ) : ℤ) = (w.length : ℤ) + 1 := by simp
    rw [hlen]
    have hp1 : |t + 1| ≤ |t| + 1 := by simpa using abs_add_le t 1
    have hm1 : |t - 1| ≤ |t| + 1 := by simpa using abs_sub_le t 0 1
    cases a <;> cases e <;> simp only [Bool.false_eq_true, ↓reduceIte, one_mul]
    · refine ⟨t, true, by linarith [abs_nonneg t], ?_, ?_⟩
      · simp [flipPair]
      · simp [dGate, dFlip, Function.Involutive.toPerm]
    · refine ⟨t, false, by linarith [abs_nonneg t], ?_, ?_⟩
      · simp [flipPair, ← mul_assoc, flip2_mul_self]
      · simp [dGate, dFlip, Function.Involutive.toPerm]
    · refine ⟨t + 1, false, by linarith, ?_, ?_⟩
      · simp only [flipPair, Bool.false_eq_true, ↓reduceIte, one_mul]
        rw [rot_mul]
        congr 1
        push_cast; ring
      · simp [dGate, dRot]
    · refine ⟨t - 1, true, by linarith, ?_, ?_⟩
      · simp only [flipPair, ↓reduceIte]
        rw [← mul_assoc, rot_mul_flip2, mul_assoc, rot_mul]
        congr 2
        push_cast; ring
      · simp [dGate, dRot]
        ring

/-- `cos²` at a residue: the angle step `pπ/q` makes `cos²(j · pπ/q)` depend only on `j mod q`. -/
theorem cos_sq_zmod (q : ℕ) [NeZero q] (p t : ℤ) :
    Real.cos (((t : ZMod q).val : ℝ) * (p * Real.pi / q)) ^ 2
      = Real.cos (t * (p * Real.pi / q)) ^ 2 := by
  have hq : (q : ℝ) ≠ 0 := by exact_mod_cast NeZero.ne q
  have h1 : ((t : ZMod q).val : ℝ) = ((t % (q : ℤ) : ℤ) : ℝ) := by
    have := ZMod.val_intCast (n := q) t
    exact_mod_cast this
  have h2 := Int.emod_add_mul_ediv t q
  have h3 : ((t % (q : ℤ) : ℤ) : ℝ) = t - q * ((t / (q : ℤ) : ℤ) : ℝ) := by
    rw [eq_sub_iff_add_eq]; exact_mod_cast h2
  have e : ((t : ZMod q).val : ℝ) * (p * Real.pi / q)
      = t * (p * Real.pi / q) + ((-(t / (q : ℤ)) * p : ℤ) : ℝ) * Real.pi := by
    rw [h1, h3]; push_cast; field_simp; ring
  rw [e, cos_sq_add_int_mul_pi]

/-- The weight of the dihedral carrier: the state `(0, false)`. -/
noncomputable def dMu (q : ℕ) : ZMod q × Bool → ℝ := fun x => if x = (0, false) then 1 else 0

/-- The response of the dihedral carrier. -/
noncomputable def dXi (q : ℕ) (φ : ℝ) : ZMod q × Bool → ℝ := fun x =>
  if x.2 then 1 - Real.cos (x.1.val * φ) ^ 2 else Real.cos (x.1.val * φ) ^ 2

/-- The dihedral carrier tracks every word of the solvable pair within `K · |θ - pπ/q|`. -/
theorem dihedral_tracks (θ : ℝ) (q : ℕ) [NeZero q] (p : ℤ) (K : ℕ) (w : List Bool)
    (hw : w.length ≤ K) :
    |wordRealized (dGate q) (dMu q) (dXi q (p * Real.pi / q)) w - wordLaw (flipPair θ) w|
      ≤ K * |θ - p * Real.pi / q| := by
  set φ := p * Real.pi / q with hφ
  obtain ⟨t, e, ht, hM, hP⟩ := flip_normal θ q w
  have hR : wordRealized (dGate q) (dMu q) (dXi q φ) w
      = dXi q φ (wordPerm (dGate q) w (0, false)) := by
    unfold wordRealized dMu
    simp [ite_mul]
  have htK : |(t : ℝ)| ≤ K := by
    have : |t| ≤ (K : ℤ) := ht.trans (by exact_mod_cast hw)
    rw [← Int.cast_abs]; exact_mod_cast this
  have hbase : |Real.cos (t * φ) ^ 2 - Real.cos (t * θ) ^ 2| ≤ K * |θ - φ| := by
    calc |Real.cos (t * φ) ^ 2 - Real.cos (t * θ) ^ 2| ≤ |t * φ - t * θ| := cos_sq_sub_le _ _
      _ = |(t : ℝ)| * |θ - φ| := by rw [← mul_sub, abs_mul, abs_sub_comm]
      _ ≤ K * |θ - φ| := mul_le_mul_of_nonneg_right htK (abs_nonneg _)
  rw [hR, hP]
  unfold wordLaw
  rw [hM]
  cases e <;> simp only [Bool.false_eq_true, ↓reduceIte, one_mul]
  · simp only [dXi, Bool.false_eq_true, ↓reduceIte]
    rw [cos_sq_zmod q p t]
    have : ‖(rot (t * θ)) 0 0‖ ^ 2 = Real.cos (t * θ) ^ 2 := by
      simp only [rot, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
        Matrix.empty_val', Matrix.cons_val_fin_one]
      rw [Complex.norm_real, Real.norm_eq_abs, sq_abs]
    rw [this]; exact hbase
  · simp only [dXi, ↓reduceIte]
    rw [cos_sq_zmod q p (-t)]
    have : ‖(flip2 * rot (t * θ)) 0 0‖ ^ 2 = 1 - Real.cos (t * θ) ^ 2 := by
      simp [flip2, rot, Matrix.mul_apply, Fin.sum_univ_two, -Complex.ofReal_sin,
        -Complex.ofReal_cos]
      exact Real.sin_sq _
    rw [this]
    push_cast
    rw [neg_mul, Real.cos_neg, abs_sub_comm]
    calc |1 - Real.cos (t * θ) ^ 2 - (1 - Real.cos (t * φ) ^ 2)|
        = |Real.cos (t * φ) ^ 2 - Real.cos (t * θ) ^ 2| := by ring_nf
      _ ≤ K * |θ - φ| := hbase

/-- A realization on any finite carrier transfers to `Fin n` along an equivalence. -/
def permTransfer {C D : Type*} (e : C ≃ D) : Equiv.Perm C →* Equiv.Perm D where
  toFun p := e.symm.trans (p.trans e)
  map_one' := by ext x; simp
  map_mul' p r := by ext x; simp

theorem wordRealized_transfer {A C : Type*} [Fintype C] {n : ℕ} (e : C ≃ Fin n)
    (g : A → Equiv.Perm C) (μ ξ : C → ℝ) (w : List A) :
    wordRealized (fun a => permTransfer e (g a)) (μ ∘ e.symm) (ξ ∘ e.symm) w
      = wordRealized g μ ξ w := by
  unfold wordRealized
  rw [wordPerm_eq, foldMul_map g (permTransfer e), ← wordPerm_eq]
  simp only [permTransfer, MonoidHom.coe_mk, OneHom.coe_mk, Equiv.trans_apply,
    Function.comp_apply, Equiv.symm_apply_apply]
  exact Equiv.sum_comp e.symm (fun c => μ c * ξ (wordPerm g w c))

/-- The Dirichlet step of T2c-ba, as a rational approximation. -/
theorem ba_approx {θ c ε : ℝ} (hc : 0 < c)
    (hba : ∀ (p : ℤ) (q : ℕ), 0 < q → c / (q : ℝ) ^ 2 ≤ |θ / Real.pi - p / q|)
    (hε : 0 < ε) (K : ℕ) :
    ∃ (q : ℕ) (p : ℤ), 0 < q ∧ (q : ℝ) ≤ Real.sqrt (Real.pi * K / (c * ε)) + 1 ∧
      K * |θ - p * Real.pi / q| ≤ ε := by
  have hπ := Real.pi_pos
  set S := Real.sqrt (Real.pi * K / (c * ε)) with hSdef
  have hS0 : 0 ≤ S := Real.sqrt_nonneg _
  set Q : ℕ := max 1 ⌈S⌉₊ with hQdef
  have hQpos : 0 < Q := lt_of_lt_of_le one_pos (le_max_left _ _)
  obtain ⟨j, k, hk0, hkQ, hjk⟩ := Real.exists_int_int_abs_mul_sub_le (θ / Real.pi) hQpos
  set q := k.toNat with hqdef
  have hqk : (q : ℤ) = k := Int.toNat_of_nonneg hk0.le
  have hqpos : 0 < q := by omega
  have hqR : (q : ℝ) = (k : ℝ) := by exact_mod_cast hqk
  have hq' : (0 : ℝ) < q := by exact_mod_cast hqpos
  have hQR : (0 : ℝ) < (Q : ℝ) + 1 := by positivity
  refine ⟨q, j, hqpos, ?_, ?_⟩
  · have hqQ : (q : ℝ) ≤ Q := by rw [hqR]; exact_mod_cast hkQ
    have hQ : (Q : ℝ) ≤ S + 1 := by
      rw [hQdef, Nat.cast_max, Nat.cast_one]
      exact max_le (by linarith) (Nat.ceil_lt_add_one hS0).le
    linarith
  · set d := |θ / Real.pi - j / q| with hddef
    have hd0 : 0 ≤ d := abs_nonneg _
    have e1 : |θ - j * Real.pi / q| = Real.pi * d := by
      rw [show θ - j * Real.pi / q = Real.pi * (θ / Real.pi - j / q) by
        field_simp, abs_mul, abs_of_pos hπ]
    have e2 : |(k : ℝ) * (θ / Real.pi) - j| = q * d := by
      rw [← hqR, show (q : ℝ) * (θ / Real.pi) - j = q * (θ / Real.pi - j / q) by
        field_simp, abs_mul, abs_of_pos hq']
    have hd1 : q * d * ((Q : ℝ) + 1) ≤ 1 := by
      rw [← e2]; rw [le_div_iff₀ hQR] at hjk; exact hjk
    have hd2 : c ≤ (q : ℝ) ^ 2 * d := by
      have := hba j q hqpos
      rwa [div_le_iff₀ (by positivity), mul_comm] at this
    have hSQ : S ≤ Q := by
      rw [hQdef, Nat.cast_max]; exact le_max_of_le_right (Nat.le_ceil S)
    have hS2 : Real.pi * K / (c * ε) ≤ ((Q : ℝ) + 1) ^ 2 := by
      rw [← Real.sq_sqrt (by positivity : 0 ≤ Real.pi * K / (c * ε)), ← hSdef]
      nlinarith
    have hS3 : Real.pi * K ≤ c * ε * ((Q : ℝ) + 1) ^ 2 := by
      rw [div_le_iff₀ (by positivity)] at hS2; linarith
    have hx0 : 0 ≤ q * d * ((Q : ℝ) + 1) := by positivity
    have hsq : (q * d * ((Q : ℝ) + 1)) ^ 2 ≤ 1 := pow_le_one₀ hx0 hd1
    have key : c * ((Q : ℝ) + 1) ^ 2 * d ≤ 1 := by
      calc c * ((Q : ℝ) + 1) ^ 2 * d ≤ (q : ℝ) ^ 2 * d * ((Q : ℝ) + 1) ^ 2 * d := by
            apply mul_le_mul_of_nonneg_right _ hd0
            exact mul_le_mul_of_nonneg_right hd2 (by positivity)
        _ = (q * d * ((Q : ℝ) + 1)) ^ 2 := by ring
        _ ≤ 1 := hsq
    rw [e1]
    calc (K : ℝ) * (Real.pi * d) = (Real.pi * K) * d := by ring
      _ ≤ (c * ε * ((Q : ℝ) + 1) ^ 2) * d := mul_le_mul_of_nonneg_right hS3 hd0
      _ = ε * (c * ((Q : ℝ) + 1) ^ 2 * d) := by ring
      _ ≤ ε * 1 := mul_le_mul_of_nonneg_left key hε.le
      _ = ε := mul_one ε

/-- T3ii-flip-up (registered, regime (ii)): for the solvable pair, a dihedral carrier of at most
`2(√(πK/(cε)) + 1)` states tracks every word of length at most `K`, with a valid law. -/
theorem flipPair_tracks {θ c ε : ℝ} (hc : 0 < c)
    (hba : ∀ (p : ℤ) (q : ℕ), 0 < q → c / (q : ℝ) ^ 2 ≤ |θ / Real.pi - p / q|)
    (hε : 0 < ε) (K : ℕ) :
    ∃ (n : ℕ) (g : Bool → Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
      (n : ℝ) ≤ 2 * (Real.sqrt (Real.pi * K / (c * ε)) + 1) ∧
      (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧ (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧
      ∀ w : List Bool, w.length ≤ K → |wordRealized g μ ξ w - wordLaw (flipPair θ) w| ≤ ε := by
  obtain ⟨q, p, hq, hqS, herr⟩ := ba_approx hc hba hε K
  have : NeZero q := ⟨hq.ne'⟩
  set φ := p * Real.pi / q with hφ
  set e := Fintype.equivFin (ZMod q × Bool)
  have hcard : (Fintype.card (ZMod q × Bool) : ℝ) = 2 * q := by
    simp [Fintype.card_prod, ZMod.card]; ring
  refine ⟨Fintype.card (ZMod q × Bool), fun b => permTransfer e (dGate q b), dMu q ∘ e.symm,
    dXi q φ ∘ e.symm, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hcard]; linarith
  · intro i; simp only [Function.comp_apply, dMu]; split_ifs <;> norm_num
  · show ∑ i, dMu q (e.symm i) = 1
    rw [Equiv.sum_comp e.symm (dMu q)]
    simp [dMu]
  · intro i
    simp only [Function.comp_apply, dXi]
    split_ifs
    · exact ⟨by linarith [Real.cos_sq_le_one ((e.symm i).1.val * φ)], by
        linarith [sq_nonneg (Real.cos ((e.symm i).1.val * φ))]⟩
    · exact ⟨sq_nonneg _, Real.cos_sq_le_one _⟩
  · intro w hw
    rw [wordRealized_transfer e (dGate q) (dMu q) (dXi q φ) w]
    exact (dihedral_tracks θ q p K w hw).trans herr

/-! #### The dense pair: fixed forms S and W exclude each other -/

/-- C15 (registered control): the fixed forms S and W exclude each other. -/
theorem S_excl_W :
    (∃ (ε₀ s c₀ : ℝ) (K₀ : ℕ), 0 < ε₀ ∧ 1 / 2 < s ∧ 0 < c₀ ∧ ∀ K : ℕ, K₀ ≤ K →
      ∀ (n : ℕ) (g : Bool → Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
        (∀ i, 0 ≤ μ i) → ∑ i, μ i = 1 → (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) →
        (∀ w : List Bool, w.length ≤ K → |wordRealized g μ ξ w
            - wordLaw (densePair (Real.pi * Real.sqrt 2) (Real.pi * Real.sqrt 2)) w| ≤ ε₀) →
        c₀ * (K : ℝ) ^ s ≤ n) →
    (∀ (ε s : ℝ), 0 < ε → 1 / 2 < s → ∃ K₀ : ℕ, ∀ K : ℕ, K₀ ≤ K →
      ∃ (n : ℕ) (g : Bool → Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
        (n : ℝ) ≤ (K : ℝ) ^ s ∧
        (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧ (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧
        ∀ w : List Bool, w.length ≤ K → |wordRealized g μ ξ w
            - wordLaw (densePair (Real.pi * Real.sqrt 2) (Real.pi * Real.sqrt 2)) w| ≤ ε) →
    False := by
  rintro ⟨ε₀, s₀, c₀, K₀, hε₀, hs₀, hc₀, hS⟩ hW
  set s := (1 / 2 + s₀) / 2 with hs
  have hs1 : 1 / 2 < s := by rw [hs]; linarith
  have hd : 0 < s₀ - s := by rw [hs]; linarith
  obtain ⟨K₁, hW'⟩ := hW ε₀ s hε₀ hs1
  have ht : Filter.Tendsto (fun K : ℕ => (K : ℝ) ^ (s₀ - s)) Filter.atTop Filter.atTop :=
    (tendsto_rpow_atTop hd).comp tendsto_natCast_atTop_atTop
  obtain ⟨K, hK1, hK2⟩ := ((ht.eventually_ge_atTop (2 / c₀)).and
    (Filter.eventually_ge_atTop (max (max K₀ K₁) 1))).exists
  have hKK₀ : K₀ ≤ K := le_trans (le_trans (le_max_left _ _) (le_max_left _ _)) hK2
  have hKK₁ : K₁ ≤ K := le_trans (le_trans (le_max_right _ _) (le_max_left _ _)) hK2
  have hK1' : 1 ≤ K := le_trans (le_max_right _ _) hK2
  obtain ⟨n, g, μ, ξ, hn, hμ, hμ1, hξ, htr⟩ := hW' K hKK₁
  have hlow := hS K hKK₀ n g μ ξ hμ hμ1 hξ htr
  have hKpos : (0 : ℝ) < K := by exact_mod_cast hK1'
  have hsplit : (K : ℝ) ^ s₀ = (K : ℝ) ^ s * (K : ℝ) ^ (s₀ - s) := by
    rw [← Real.rpow_add hKpos]
    congr 1
    ring
  have hKs : 0 < (K : ℝ) ^ s := Real.rpow_pos_of_pos hKpos s
  have hK1'' : 2 / c₀ ≤ (K : ℝ) ^ (s₀ - s) := hK1
  have key : 2 * (K : ℝ) ^ s ≤ c₀ * (K : ℝ) ^ s₀ := by
    rw [hsplit]
    have h1 := mul_le_mul_of_nonneg_left hK1'' (le_of_lt (mul_pos hc₀ hKs))
    have h2 : c₀ * (K : ℝ) ^ s * (2 / c₀) = 2 * (K : ℝ) ^ s := by field_simp
    nlinarith
  linarith

end Words

#print axioms gateLaw_eq
#print axioms horizon_gap
#print axioms coin_le_half
#print axioms exact_of_not_irrational
#print axioms uniform_iff
#print axioms card_ge_of_exact_to_horizon
#print axioms card_ge_of_exact_to_horizon'
#print axioms card_ge_succ_of_exact_to_horizon
#print axioms exact_to_horizon_table
#print axioms tracks_of_approx
#print axioms counter_exact
#print axioms compiled_tracks
#print axioms control_C1
#print axioms irrational_hyp_inhabited
#print axioms carrier_unbounded
#print axioms tracks_badly_approximable
#print axioms tracks_liouville
#print axioms sqrt_two_badly_approximable
#print axioms liouville_inhabited
#print axioms sqrt_two_tracked
#print axioms carrier_lower_rate
#print axioms carrier_lower_sqrt_two
#print axioms word_single
#print axioms flipPair_noncomm
#print axioms flipPair_hlaw
#print axioms S_excl_W
#print axioms word_rep
#print axioms schedule_unbounded
#print axioms schedule_lower_rate
#print axioms words_unbounded
#print axioms flipPair_lower
#print axioms flipPair_tracks

end OIBridge.FinPrecHorizon
