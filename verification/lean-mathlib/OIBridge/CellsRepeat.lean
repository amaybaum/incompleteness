import Mathlib

/-! # Laws that are repeated: what comes back -/
open Filter Topology Bornology
namespace OIBridge.Cells.Repeat

section ring
variable {A : Type*} [NormedRing A] [ProperSpace A] {T S : A}

/-- If the powers of a law and of its inverse stay bounded, some powers come back to `1`. -/
theorem back (h' : T * S = 1) (hT : ∃ C, ∀ k : ℕ, ‖T ^ k‖ ≤ C) (hS : ∃ C, ∀ k : ℕ, ‖S ^ k‖ ≤ C) :
    ∃ m : ℕ → ℕ, (∀ j, j + 1 ≤ m j) ∧ Tendsto (fun j => T ^ m j) atTop (𝓝 1) := by
  obtain ⟨C, hC⟩ := hT
  obtain ⟨D, hD⟩ := hS
  have pw : ∀ k, T ^ k * S ^ k = 1 := fun k => by
    induction k with
    | zero => simp
    | succ k ih => rw [pow_succ, pow_succ', mul_assoc, ← mul_assoc T S, h', one_mul, ih]
  obtain ⟨⟨a, b⟩, -, φ, hφ, hl⟩ := tendsto_subseq_of_bounded (x := fun k : ℕ => (T ^ k, S ^ k))
    (s := Metric.closedBall 0 (max C D)) Metric.isBounded_closedBall (fun k => by
      rw [mem_closedBall_zero_iff, Prod.norm_def]
      exact max_le_max (hC k) (hD k))
  have ha : Tendsto (fun j => T ^ φ j) atTop (𝓝 a) := (continuous_fst.tendsto _).comp hl
  have hb : Tendsto (fun j => S ^ φ j) atTop (𝓝 b) := (continuous_snd.tendsto _).comp hl
  have hab : a * b = 1 := tendsto_nhds_unique (ha.mul hb) (by simp only [pw]; exact tendsto_const_nhds)
  have hm : ∀ j, φ j + (j + 1) ≤ φ (2 * j + 1) := fun j => by
    have := hφ.add_le_nat (j + 1) j
    rw [show 2 * j + 1 = j + 1 + j by ring]; omega
  refine ⟨fun j => φ (2 * j + 1) - φ j, fun j => by have := hm j; dsimp only; omega, ?_⟩
  have ha2 : Tendsto (fun j => T ^ φ (2 * j + 1)) atTop (𝓝 a) :=
    ha.comp (tendsto_atTop_mono (fun j => by simp only [id]; omega) tendsto_id)
  have := ha2.mul hb
  rw [hab] at this
  refine this.congr fun j => ?_
  have h1 := hm j
  conv_lhs => rw [show φ (2 * j + 1) = (φ (2 * j + 1) - φ j) + φ j by omega, pow_add, mul_assoc, pw, mul_one]

omit [ProperSpace A] in
/-- If a limit of repetitions is invertible, the powers of the inverse stay bounded. -/
theorem inverse_bounded [HasSummableGeomSeries A] (h : S * T = 1) (h' : T * S = 1)
    (hT : ∃ C, ∀ k : ℕ, ‖T ^ k‖ ≤ C) {n : ℕ → ℕ} (hn : ∀ j, j + 1 ≤ n j) {L : A} (hL : IsUnit L)
    (hl : Tendsto (fun j => T ^ n j) atTop (𝓝 L)) : ∃ C, ∀ k : ℕ, ‖S ^ k‖ ≤ C := by
  obtain ⟨C, hC⟩ := hT
  let u : Aˣ := ⟨T, S, h', h⟩
  obtain ⟨v, rfl⟩ := hL
  have h1 := (NormedRing.inverse_continuousAt v).tendsto.comp hl
  have h2 : ∀ k, Ring.inverse (T ^ k) = S ^ k := fun k => by
    have : T ^ k = ((u ^ k : Aˣ) : A) := by simp [u]
    rw [this, Ring.inverse_unit, ← inv_pow, Units.val_pow_eq_pow_val]; rfl
  simp only [Function.comp_def, h2] at h1
  obtain ⟨D, hD⟩ := h1.norm.bddAbove_range
  have hD' : ∀ k, ‖S ^ n k‖ ≤ D := fun k => hD ⟨k, rfl⟩
  refine ⟨C * D, fun k => ?_⟩
  have pw : ∀ k, T ^ k * S ^ k = 1 := fun k => by
    induction k with
    | zero => simp
    | succ k ih => rw [pow_succ, pow_succ', mul_assoc, ← mul_assoc T S, h', one_mul, ih]
  have h3 : S ^ k = T ^ (n k - k) * S ^ n k := by
    have := hn k
    conv_rhs => rw [show n k = (n k - k) + k by omega, pow_add S, Nat.add_sub_cancel, ← mul_assoc, pw, one_mul]
  rw [h3]
  exact (norm_mul_le _ _).trans (mul_le_mul (hC _) (hD' _) (norm_nonneg _) ((norm_nonneg _).trans (hC 0)))
end ring

section body
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] {Ω : Set E}

omit [FiniteDimensional ℝ E] in
theorem maps_pow {T : E →L[ℝ] E} (hT : ∀ x ∈ Ω, T x ∈ Ω) (k : ℕ) : ∀ x ∈ Ω, (T ^ k) x ∈ Ω := by
  induction k with
  | zero => exact fun x hx => hx
  | succ k ih => intro x hx; rw [pow_succ]; exact ih _ (hT x hx)

/-- A law that maps a compact spanning body into itself has bounded powers. -/
theorem bounded (hc : IsCompact Ω) (hs : Submodule.span ℝ Ω = ⊤) {T : E →L[ℝ] E}
    (hT : ∀ x ∈ Ω, T x ∈ Ω) : ∃ C, ∀ k : ℕ, ‖T ^ k‖ ≤ C := by
  have := FiniteDimensional.complete ℝ E
  obtain ⟨R, hR⟩ := hc.isBounded.exists_norm_le
  refine banach_steinhaus fun x => ?_
  have hx : x ∈ Submodule.span ℝ Ω := by rw [hs]; trivial
  induction hx using Submodule.span_induction with
  | mem x hx => exact ⟨R, fun k => hR _ (maps_pow hT k x hx)⟩
  | zero => exact ⟨0, fun k => by simp⟩
  | add x y _ _ h1 h2 =>
    obtain ⟨a, ha⟩ := h1; obtain ⟨b, hb⟩ := h2
    exact ⟨a + b, fun k => by rw [map_add]; exact (norm_add_le _ _).trans (add_le_add (ha k) (hb k))⟩
  | smul r x _ h1 =>
    obtain ⟨a, ha⟩ := h1
    exact ⟨‖r‖ * a, fun k => by rw [map_smul, norm_smul]; gcongr; exact ha k⟩

omit [FiniteDimensional ℝ E] in
/-- If powers come back to `1`, the inverse maps the body into itself. -/
theorem inverse_maps (hc : IsClosed Ω) {T S : E →L[ℝ] E} (hT : ∀ x ∈ Ω, T x ∈ Ω) (h : S * T = 1)
    {m : ℕ → ℕ} (hm : ∀ j, j + 1 ≤ m j) (hl : Tendsto (fun j => T ^ m j) atTop (𝓝 1)) :
    ∀ x ∈ Ω, S x ∈ Ω := by
  intro x hx
  have h1 : Tendsto (fun j => T ^ (m j - 1)) atTop (𝓝 S) := by
    have := (tendsto_const_nhds (x := S)).mul hl
    rw [mul_one] at this
    refine this.congr fun j => ?_
    have := hm j
    rw [show m j = 1 + (m j - 1) by omega, pow_add, pow_one, ← mul_assoc, h, one_mul,
      Nat.add_sub_cancel_left]
  have h2 : Tendsto (fun j => (T ^ (m j - 1)) x) atTop (𝓝 (S x)) :=
    ((ContinuousLinearMap.apply ℝ E x).continuous.tendsto S).comp h1
  exact hc.mem_of_tendsto h2 (Eventually.of_forall fun j => maps_pow hT _ x hx)
end body
end OIBridge.Cells.Repeat
