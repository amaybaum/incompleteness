import QMR.Basic
open QMR World
variable {W : World}

/-- If one linear procedure `F` gives every sharp cell back while a system `M` stands by, then no
reading of `M` tells the sharp state `a` from `b` (`a, b, c` independent). Principle 1 only. -/
theorem no_lasting_copy (X : W.Exact) (M : W.Sys)
    (F : W.V →ₗ[ℝ] W.E (W.comp W.cell M))
    (hF : ∀ x, W.Sharp x → F x ∈ W.Ω _ ∧ W.condR (W.one M) (F x) = x)
    {a b : W.V} (ha : W.Sharp a) (hb : W.Sharp b)
    (hi : LinearIndependent ℝ ![a, b, X.c]) (q : W.Read M) :
    W.val q (W.condL (W.one _) (F a)) = W.val q (W.condL (W.one _) (F b)) := by
  have key : ∀ x, W.Sharp x →
      W.condR q (F x) = W.val q (W.condL (W.one _) (F x)) • x := by
    intro x hx
    obtain ⟨p, hp, y, hy, h⟩ := W.condR_mem q (hF x hx).1
    obtain ⟨p', hp', y', hy', h'⟩ := W.condR_mem (W.compl q) (hF x hx).1
    have hs : p • y + p' • y' = x := by
      rw [← h, ← h', W.condR_compl, (hF x hx).2]; abel
    have hu : p + p' = 1 := by
      have := congrArg (W.u W.cell) hs
      simpa [W.Ω_unit hy, W.Ω_unit hy', W.Ω_unit hx.1] using this
    have he : p * W.val (X.e x) y + p' * W.val (X.e x) y' = 1 := by
      have := congrArg (W.val (X.e x)) hs
      simpa [X.yes hx] using this
    have le1 : ∀ z ∈ W.K, W.val (X.e x) z ≤ 1 := by
      intro z hz
      have := W.val_nonneg (W.compl (X.e x)) hz
      rw [W.val_compl] at this
      simp [W.Ω_unit hz] at this
      exact this
    have hv : W.val q (W.condL (W.one _) (F x)) = p := by
      rw [W.val_joint', W.val_one, h]; simp [W.Ω_unit hy]
    rw [hv, h]
    rcases eq_or_lt_of_le hp with h0 | h0
    · simp [← h0]
    · have : W.val (X.e x) y = 1 := by
        have h1 := le1 y hy
        have h2 := le1 y' hy'
        by_contra hne
        have h3 : W.val (X.e x) y < 1 := lt_of_le_of_ne h1 hne
        nlinarith [mul_lt_mul_of_pos_left h3 h0, mul_le_mul_of_nonneg_left h2 hp']
      rw [X.yes_only hx y hy this]
  have h1 := key a ha
  have h2 := key _ (X.opp_sharp ha)
  have h3 := key b hb
  have h4 := key _ (X.opp_sharp hb)
  set p := W.val q (W.condL (W.one _) (F a))
  set p' := W.val q (W.condL (W.one _) (F ((2:ℝ) • X.c - a)))
  set s := W.val q (W.condL (W.one _) (F b))
  set s' := W.val q (W.condL (W.one _) (F ((2:ℝ) • X.c - b)))
  have e1 : p • a + p' • ((2:ℝ) • X.c - a) = s • b + s' • ((2:ℝ) • X.c - b) := by
    rw [← h1, ← h2, ← h3, ← h4]
    simp only [map_sub]
    abel
  have e2 : (p - p') • a + (s' - s) • b + (2 * (p' - s')) • X.c = 0 := by
    have := sub_eq_zero.mpr e1
    rw [← this]; module
  have e3 := Fintype.linearIndependent_iff.mp hi ![p - p', s' - s, 2 * (p' - s')]
    (by simpa [Fin.sum_univ_three] using e2)
  have a0 := e3 0
  have a1 := e3 1
  have a2 := e3 2
  simp at a0 a1 a2
  linarith

/-- One procedure `S` that brings back a spanning set of starts undoes `g` exactly, and `g` maps
the body onto itself. -/
theorem undo_from_starts {E : Type*} [AddCommGroup E] [Module ℝ E] [FiniteDimensional ℝ E]
    (Ω T : Set E) (hT : Submodule.span ℝ T = ⊤) (g S : E →ₗ[ℝ] E)
    (hg : ∀ x ∈ Ω, g x ∈ Ω) (hS : ∀ x ∈ Ω, S x ∈ Ω) (h : ∀ x ∈ T, S (g x) = x) :
    S ∘ₗ g = 1 ∧ g ∘ₗ S = 1 ∧ g '' Ω = Ω := by
  have h1 : S ∘ₗ g = 1 := LinearMap.ext_on hT (fun x hx => by simpa using h x hx)
  have h2 : g ∘ₗ S = 1 := by
    have : S * g = 1 := h1
    exact mul_eq_one_comm.mp this
  refine ⟨h1, h2, Set.Subset.antisymm (by rintro _ ⟨x, hx, rfl⟩; exact hg x hx) ?_⟩
  intro x hx
  exact ⟨S x, hS x hx, by simpa using LinearMap.congr_fun h2 x⟩

/-- The restored pair is recognised by its two questions alone (principles 1 and 3). -/
theorem back_by_questions (X : W.Exact) (H : W.Unlinked) {a b : W.V} (ha : W.Sharp a)
    (hb : W.Sharp b) {x : W.P} (hx : x ∈ W.Ω _)
    (h1 : W.val (X.e a) (W.condR (W.one _) x) = 1)
    (h2 : W.val (X.e b) (W.condL (W.one _) x) = 1) : x = W.prod a b := by
  have e1 := X.yes_only ha _ (W.condR_one_mem hx) h1
  obtain ⟨y, hy, rfl⟩ := H.left hx ha e1
  have e2 := X.yes_only hb _ (W.condL_one_mem hx) h2
  rw [W.condL_prod, W.val_one, W.Ω_unit ha.1, one_smul] at e2
  rw [e2]

/-- **The undo test.** `T` is a list of sharp states whose products span the pair (nothing hidden in
the pair). If one procedure `S` after the contact law `g` makes both questions answer "yes" with
certainty for all starts from `T`, then `S` undoes `g` on every pair state and `g` is onto. -/
theorem undo_test (X : W.Exact) (H : W.Unlinked) (T : Set W.V) (hT : ∀ a ∈ T, W.Sharp a)
    (hspan : Submodule.span ℝ {z : W.P | ∃ a ∈ T, ∃ b ∈ T, z = W.prod a b} = ⊤)
    (g S : W.P →ₗ[ℝ] W.P) (hg : ∀ x ∈ W.Ω _, g x ∈ W.Ω _) (hS : ∀ x ∈ W.Ω _, S x ∈ W.Ω _)
    (h1 : ∀ a ∈ T, ∀ b ∈ T, W.val (X.e a) (W.condR (W.one _) (S (g (W.prod a b)))) = 1)
    (h2 : ∀ a ∈ T, ∀ b ∈ T, W.val (X.e b) (W.condL (W.one _) (S (g (W.prod a b)))) = 1) :
    S ∘ₗ g = 1 ∧ g ∘ₗ S = 1 ∧ g '' (W.Ω _) = W.Ω _ := by
  refine undo_from_starts _ _ hspan g S hg hS ?_
  rintro _ ⟨a, ha, b, hb, rfl⟩
  exact back_by_questions X H (hT a ha) (hT b hb)
    (hS _ (hg _ (W.prod_mem (hT a ha).1 (hT b hb).1))) (h1 a ha b hb) (h2 a ha b hb)

#print axioms no_lasting_copy
#print axioms undo_from_starts
#print axioms back_by_questions
#print axioms undo_test
