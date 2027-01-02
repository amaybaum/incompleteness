import LXGradual
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel
/-! LX, the auditor's probes (Mathlib). `LXGradual` is AX/Gradual.lean, compiled. -/
open Set
/-- real answers (any ordered field), comparison = PRODUCT: the chain fails just as it does for yes-or-no answers -/
theorem chain_any_number {F G : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F] [AddCommGroup G] (f : G → F) (q : G)
    (rev : ∀ a, f (a + (q + q)) = - f a) (sure : ∀ a b c, a + b + c = 0 → f a * f b * f c = 1) : False := by
  have h1 := sure 0 0 0 (by abel)
  have h2 := sure q q (-(q+q)) (by abel)
  have h3 := rev (-(q+q))
  rw [neg_add_cancel] at h3
  have p : 0 < f 0 := by
    by_contra n
    have := mul_nonneg (mul_self_nonneg (f 0)) (by linarith : 0 ≤ - f 0)
    linarith
  have := mul_nonneg (mul_self_nonneg (f q)) p.le
  rw [h3, mul_neg] at this; linarith
/-- real answers, comparison = SUM: only the answer 0 is left -/
theorem chain_sum {F G : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F] [AddCommGroup G] (f : G → F) (q : G)
    (rev : ∀ a, f (a + (q + q)) = - f a) (sure : ∀ a b c, a + b + c = 0 → f a + f b + f c = 0) (a : G) : f a = 0 := by
  have h1 := sure 0 0 0 (by abel)
  have h3 := rev (-(q+q)); rw [neg_add_cancel] at h3
  have h4 := sure (a + (q+q)) (-a) (-(q+q)) (by abel)
  have h5 := sure a (-a) 0 (by abel)
  rw [rev] at h4; linarith
/-- `gradual` for strengths from 0 up to M only (the theorem itself asks for all real strengths, negative ones too) -/
theorem gradual_from_zero {A B α β γ : Type*} [TopologicalSpace A] [TopologicalSpace B] [TopologicalSpace α] [DiscreteTopology α] [TopologicalSpace γ] [DiscreteTopology γ]
    [TopologicalSpace β] [DiscreteTopology β] (f : A → α) (g : B → β) (m : α → β → γ) (inj : ∀ v u u', m u v = m u' v → u = u') {M : ℝ}
    (T : ℝ → (A × B) ≃ₜ (A × B)) (cont : ∀ x, ContinuousOn (fun P => T P x) (Icc 0 M)) (start : ∀ x, T 0 x = x)
    (gentle : ∀ P ∈ Icc 0 M, ∀ x, m (f (T P x).1) (g (T P x).2) = m (f x.1) (g x.2))
    (x : A × B) (hf : ContinuousAt f x.1) (hg : ContinuousAt g x.2) (P : ℝ) (hP : P ∈ Icc 0 M) : f (T P x).1 = f x.1 := by
  have hM : (0:ℝ) ≤ M := hP.1.trans hP.2
  have mem : ∀ Q : ℝ, max 0 (min Q M) ∈ Icc 0 M := fun Q => ⟨le_max_left _ _, max_le hM (min_le_right _ _)⟩
  have h := gradual f g m inj (fun Q => T (max 0 (min Q M))) (fun x => (cont x).comp_continuous (continuous_const.max (continuous_id.min continuous_const)) mem)
    (fun x => by simp only [min_eq_left hM, max_self]; exact start x) (fun Q x => gentle _ (mem Q) x) x hf hg P
  simpa only [min_eq_left hP.2, max_eq_right hP.1] using h
#print axioms chain_any_number
#print axioms chain_sum
#print axioms gradual_from_zero
