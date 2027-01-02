import Mathlib
/-! How much a signal can grow with knowledge of the hidden part; counting measure and present records; no attraction to balance. -/
open Finset
set_option linter.unusedSectionVars false
namespace Info

/-- log t against a fraction; the core of Pinsker's inequality -/
theorem log_core {t : ℝ} (ht : 0 < t) : 3 * (t - 1) ^ 2 ≤ (2 * t + 4) * (t * Real.log t - t + 1) := by
  let g : ℝ → ℝ := fun t => Real.log t - (t - 1) * (5 * t + 1) / (2 * t * (t + 2))
  have dg : ∀ x : ℝ, 0 < x → HasDerivAt g ((x - 1) ^ 3 / (x ^ 2 * (x + 2) ^ 2)) x := by
    intro x hx
    have n : 2 * x * (x + 2) ≠ 0 := by positivity
    have h1 : HasDerivAt (fun x : ℝ => (x - 1) * (5 * x + 1)) (1 * (5 * x + 1) + (x - 1) * (5 * 1)) x :=
      ((hasDerivAt_id' x).sub_const 1).mul (((hasDerivAt_id' x).const_mul 5).add_const 1)
    have h2 : HasDerivAt (fun x : ℝ => 2 * x * (x + 2)) (2 * 1 * (x + 2) + 2 * x * 1) x :=
      ((hasDerivAt_id' x).const_mul 2).mul ((hasDerivAt_id' x).add_const 2)
    refine ((Real.hasDerivAt_log hx.ne').sub (h1.div h2 n)).congr_deriv ?_
    field_simp; ring
  have g1 : g 1 = 0 := by simp [g]
  have cont : ∀ s ⊆ Set.Ioi (0:ℝ), ContinuousOn g s := fun s hs x hx => (dg x (hs hx)).continuousAt.continuousWithinAt
  have key : 0 ≤ g t := by
    rcases le_total 1 t with h | h
    · have m : MonotoneOn g (Set.Icc 1 t) := by
        refine monotoneOn_of_deriv_nonneg (convex_Icc _ _) (cont _ fun x hx => lt_of_lt_of_le one_pos hx.1)
          (fun x hx => ?_) (fun x hx => ?_) <;> rw [interior_Icc] at hx
        · exact (dg x (one_pos.trans hx.1)).differentiableAt.differentiableWithinAt
        · rw [(dg x (one_pos.trans hx.1)).deriv]
          have : 0 ≤ x - 1 := by linarith [hx.1]
          positivity
      have := m ⟨le_refl 1, h⟩ ⟨h, le_refl t⟩ h
      linarith
    · have m : AntitoneOn g (Set.Icc t 1) := by
        refine antitoneOn_of_deriv_nonpos (convex_Icc _ _) (cont _ fun x hx => lt_of_lt_of_le ht hx.1)
          (fun x hx => ?_) (fun x hx => ?_) <;> rw [interior_Icc] at hx
        · exact (dg x (ht.trans hx.1)).differentiableAt.differentiableWithinAt
        · rw [(dg x (ht.trans hx.1)).deriv]
          have : (x - 1) ^ 3 ≤ 0 := by
            have : x - 1 ≤ 0 := by linarith [hx.2]
            nlinarith [sq_nonneg (x - 1), mul_nonneg (sq_nonneg (x-1)) (neg_nonneg.2 this)]
          exact div_nonpos_of_nonpos_of_nonneg this (by positivity)
      have := m ⟨le_refl t, h⟩ ⟨h, le_refl 1⟩ h
      linarith
  have e : (2 * t + 4) * (t * Real.log t - t + 1) - 3 * (t - 1) ^ 2 = (2 * t + 4) * t * g t := by
    simp only [g]; field_simp; ring
  have : 0 ≤ (2 * t + 4) * t * g t := by positivity
  linarith

variable {ι : Type*} [Fintype ι]
/-- knowledge beyond `q`, in natural units (relative entropy) -/
noncomputable def KL (p q : ι → ℝ) : ℝ := ∑ i, p i * Real.log (p i / q i)

/-- **Pinsker's inequality**, finite case (well known; proved here because Mathlib seems not to have it) -/
theorem pinsker (p q : ι → ℝ) (p0 : ∀ i, 0 ≤ p i) (q0 : ∀ i, 0 ≤ q i) (ac : ∀ i, q i = 0 → p i = 0)
    (p1 : ∑ i, p i = 1) (q1 : ∑ i, q i = 1) : (∑ i, |p i - q i|) ^ 2 ≤ 2 * KL p q := by
  have pt : ∀ i, |p i - q i| ^ 2 ≤ ((2 * p i + 4 * q i) / 3) * (p i * Real.log (p i / q i) - p i + q i) ∧
      0 ≤ p i * Real.log (p i / q i) - p i + q i := by
    intro i
    rcases (q0 i).eq_or_lt with h | h
    · have := ac i h.symm; simp [this, ← h]
    rcases (p0 i).eq_or_lt with h' | h'
    · rw [← h']; simp only [zero_sub, abs_neg, sq_abs, zero_mul, zero_add, mul_zero, zero_sub, neg_zero]
      constructor <;> nlinarith
    · have t := log_core (div_pos h' h)
      have k1 : p i = q i * (p i / q i) := by field_simp
      set r := p i / q i with hr
      have rp : 0 < r := div_pos h' h
      have nn : 0 ≤ r * Real.log r - r + 1 := by
        have : 0 ≤ (2 * r + 4) * (r * Real.log r - r + 1) := le_trans (by positivity) t
        exact nonneg_of_mul_nonneg_right this (by positivity)
      rw [sq_abs, k1]
      have c : 0 ≤ q i ^ 2 := by positivity
      constructor
      · nlinarith [mul_le_mul_of_nonneg_left t c]
      · nlinarith [mul_nonneg h.le nn]
  have cs := Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul univ (r := fun i => |p i - q i|)
    (f := fun i => (2 * p i + 4 * q i) / 3) (g := fun i => p i * Real.log (p i / q i) - p i + q i)
    (fun i _ => by have := p0 i; have := q0 i; positivity) (fun i _ => (pt i).2) (fun i _ => (pt i).1)
  have a : ∑ i, (2 * p i + 4 * q i) / 3 = 2 := by
    rw [← sum_div, sum_add_distrib, ← mul_sum, ← mul_sum, p1, q1]; norm_num
  have b : ∑ i, (p i * Real.log (p i / q i) - p i + q i) = KL p q := by
    rw [sum_add_distrib, sum_sub_distrib, p1, q1]; simp [KL]
  rwa [a, b] at cs

/-- **Signal bounded by knowledge.** `P c h` = true joint chances of everything the cooperating readers hold (`c`) and the hidden part (`h`).
`u h|c` = veil. D = change of an answer by the far setting (|D| ≤ 1), balanced under the veil. Then the mean size of the signal over
all records, sorted as finely as the readers can, is at most the root of twice the readers' extra knowledge. -/
theorem signal_le_knowledge {C H : Type*} [Fintype C] [Fintype H] (P : C → H → ℝ) (u D : C → H → ℝ) (P0 : ∀ c h, 0 ≤ P c h)
    (P1 : ∑ c, ∑ h, P c h = 1) (u0 : ∀ c h, 0 ≤ u c h) (u1 : ∀ c, ∑ h, u c h = 1)
    (ac : ∀ c h, (∑ h', P c h') * u c h = 0 → P c h = 0) (D1 : ∀ c h, |D c h| ≤ 1) (bal : ∀ c, ∑ h, u c h * D c h = 0) :
    (∑ c, |∑ h, P c h * D c h|) ^ 2 ≤ 2 * KL (fun w : C × H => P w.1 w.2) (fun w => (∑ h', P w.1 h') * u w.1 w.2) := by
  refine le_trans ?_ (pinsker _ _ (fun w => P0 _ _) (fun w => mul_nonneg (sum_nonneg fun _ _ => P0 _ _) (u0 _ _)) (fun w => ac _ _) ?_ ?_)
  · refine pow_le_pow_left₀ (sum_nonneg fun _ _ => abs_nonneg _) ?_ 2
    rw [Fintype.sum_prod_type]
    refine sum_le_sum fun c _ => ?_
    have : ∑ h, P c h * D c h = ∑ h, (P c h - (∑ h', P c h') * u c h) * D c h := by
      simp_rw [sub_mul, sum_sub_distrib, mul_assoc]; rw [← mul_sum, bal c, mul_zero, sub_zero]
    rw [this]
    refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun h _ => ?_)
    rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) (D1 c h)
  · rw [Fintype.sum_prod_type]; exact P1
  · rw [Fintype.sum_prod_type]; simp_rw [← mul_sum, u1, mul_one]; exact P1

/-- a start that misses the veil by δ in total never shows more than δ in any joint frequency, at any time, under any law -/
theorem drift {Ω : Type*} [Fintype Ω] (p q : Ω → ℝ) (F : Ω → Ω) (n : ℕ) (Φ : Ω → ℝ) (b : ∀ w, |Φ w| ≤ 1) :
    |∑ w, p w * Φ (F^[n] w) - ∑ w, q w * Φ (F^[n] w)| ≤ ∑ w, |p w - q w| := by
  rw [← sum_sub_distrib]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun w _ => ?_)
  rw [← sub_mul, abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) (b _)

/-- **Counting measure.** One-to-one law, all starts counted alike: at every time, among the starts with a given present visible state,
the hidden contents are spread as in the bare list of world states. -/
theorem present_records {Ω X : Type*} [Fintype Ω] [DecidableEq X] (σ : Equiv.Perm Ω) (c : Ω → X) (n : ℕ) (x : X) (Φ : Ω → ℝ) :
    ∑ w, (if c ((σ ^ n) w) = x then Φ ((σ ^ n) w) else 0) = ∑ w, if c w = x then Φ w else 0 :=
  Equiv.sum_comp (σ ^ n) fun w => if c w = x then Φ w else 0

/-- **…but then readers are blind.** Under the same measure the present state of the reader `R` and of the rest `A` are independent
at every time: nothing in the reader is a record of anything. -/
theorem blind {A R : Type*} [Fintype A] [Fintype R] [DecidableEq A] [DecidableEq R] (σ : Equiv.Perm (A × R)) (n : ℕ) (a : A) (r : R) :
    (univ.filter fun w => (σ ^ n) w = (a, r)).card = 1 := by
  rw [card_eq_one]; refine ⟨(σ ^ n).symm (a, r), ?_⟩
  ext w; simp [Equiv.eq_symm_apply]
end Info
#print axioms Info.pinsker
#print axioms Info.signal_le_knowledge
#print axioms Info.drift
#print axioms Info.present_records
#print axioms Info.blind
