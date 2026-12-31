import Mathlib
/-!
A carrier with finitely many hidden contents is a digit, if it meets the four premises T, E, R, G of the
joint-answer theorem (#2148, D7). Part 1: finitely many contents + E give finitely many pure states.
Part 2 repeats the definitions and the flow of D7. Part 3: finitely many pure states + T, E, R, G give a digit.
-/
open Set

/-! ## Part 1: hidden contents -/
section hidden
variable {Λ I : Type*} [Fintype Λ]

/-- mu i l = share of content l in state i; xi i l = chance of "yes" to question i at content l. If question i is
certain exactly at state i, the sets of contents that occur in the states form an antichain. -/
theorem supports_antichain (mu xi : I → Λ → ℝ) (m0 : ∀ i l, 0 ≤ mu i l) (m1 : ∀ i, ∑ l, mu i l = 1)
    (x1 : ∀ i l, xi i l ≤ 1) (own : ∀ i, ∑ l, mu i l * xi i l = 1)
    (other : ∀ i j, i ≠ j → ∑ l, mu j l * xi i l < 1) (i j : I) (h : i ≠ j) :
    ¬ ({l | 0 < mu j l} ⊆ {l | 0 < mu i l}) := by
  intro sub
  have z : ∑ l, mu i l * (1 - xi i l) = 0 := by simp [mul_sub, Finset.sum_sub_distrib, m1, own]
  have z' := (Finset.sum_eq_zero_iff_of_nonneg
    (fun l _ => mul_nonneg (m0 i l) (sub_nonneg.2 (x1 i l)))).1 z
  have : ∑ l, mu j l * xi i l = 1 := by
    rw [← m1 j]; refine Finset.sum_congr rfl fun l _ => ?_
    rcases (m0 j l).eq_or_lt with e | e
    · simp [← e]
    · have hp : 0 < mu i l := sub e
      have := (mul_eq_zero.1 (z' l (Finset.mem_univ l))).resolve_left hp.ne'
      rw [show xi i l = 1 by linarith, mul_one]
  exact (other i j h).ne this

/-- with N contents there are at most N-choose-N/2 states that own a question (Sperner) -/
theorem few_pure_states [DecidableEq Λ] (mu xi : I → Λ → ℝ) (m0 : ∀ i l, 0 ≤ mu i l) (m1 : ∀ i, ∑ l, mu i l = 1)
    (x1 : ∀ i l, xi i l ≤ 1) (own : ∀ i, ∑ l, mu i l * xi i l = 1)
    (other : ∀ i j, i ≠ j → ∑ l, mu j l * xi i l < 1) :
    Finite I ∧ Nat.card I ≤ (Fintype.card Λ).choose (Fintype.card Λ / 2) := by
  classical
  let S : I → Finset Λ := fun i => Finset.univ.filter fun l => 0 < mu i l
  have key : ∀ i j, i ≠ j → ¬ S j ⊆ S i := fun i j h s =>
    supports_antichain mu xi m0 m1 x1 own other i j h fun l hl => by
      have : l ∈ S i := s (by simpa [S] using hl)
      simpa [S] using this
  have inj : Function.Injective S := fun i j h => by
    by_contra n; exact key i j n (h ▸ Finset.Subset.refl _)
  have fin : Finite I := Finite.of_injective S inj
  refine ⟨fin, ?_⟩
  have := Fintype.ofFinite I
  have A : IsAntichain (· ⊆ ·) ((Finset.univ.image S : Finset (Finset Λ)) : Set (Finset Λ)) := by
    intro a ha b hb hab s
    simp only [Finset.coe_image, Finset.coe_univ, image_univ, mem_range] at ha hb
    obtain ⟨i, rfl⟩ := ha; obtain ⟨j, rfl⟩ := hb
    exact key j i (fun e => hab (by rw [e])) s
  have := A.sperner
  rwa [Finset.card_image_of_injective _ inj, Finset.card_univ, ← Nat.card_eq_fintype_card] at this

/-- **known equipment runs out of surprises.** With definite known equipment the word of answers is a function of the
hidden content. If at least M words can occur, there are at least M contents: k open two-way answers need 2^k. -/
theorem surprises_need_contents {A : Type*} (word : Λ → A) (s : Finset A) (h : ∀ a ∈ s, ∃ l, word l = a) :
    s.card ≤ Fintype.card Λ := by
  classical
  calc s.card ≤ (Finset.univ.image word).card :=
        Finset.card_le_card fun a ha => by obtain ⟨l, e⟩ := h a ha; simp [← e]
    _ ≤ _ := by simpa using Finset.card_image_le (s := Finset.univ) (f := word)
end hidden

/-! ## Part 2: from #2148 D7 -/
section flow
variable {V W : Type*} [AddCommGroup V] [Module ℝ V] [AddCommGroup W] [Module ℝ W]

/-- a possible test: never a negative chance -/
def Test (C : Set V) (f : V →ₗ[ℝ] ℝ) : Prop := ∀ x ∈ C, 0 ≤ f x

/-- states certain for a question: the other answer `g` has chance 0 -/
def Sure (C : Set V) (g : V →ₗ[ℝ] ℝ) : Set V := {x | x ∈ C ∧ g x = 0}

/-- no corner: a possible test that is surely "no" at both certain levels is always "no" -/
def Round (C : Set V) (e e' : V →ₗ[ℝ] ℝ) : Prop :=
  ∀ g, Test C g → (∀ x ∈ Sure C e', g x = 0) → (∀ x ∈ Sure C e, g x = 0) → ∀ x ∈ C, g x = 0

structure Gentle (C : Set V) (D : Set W) (e e' : V →ₗ[ℝ] ℝ) (d d' : W →ₗ[ℝ] ℝ)
    (N : V →ₗ[ℝ] W →ₗ[ℝ] (W →ₗ[ℝ] ℝ) →ₗ[ℝ] V) : Prop where
  possible : ∀ x ∈ C, ∀ y ∈ D, ∀ f, Test D f → N x y f ∈ C
  /-- first surely "no": left alone -/
  leftNo : ∀ x ∈ Sure C e, ∀ y f, N x y f = f y • x
  /-- second surely "no": left alone -/
  rightNo : ∀ y ∈ Sure D d, ∀ x f, N x y f = f y • x
  /-- both surely "yes": this branch does not occur -/
  yes : ∀ x ∈ Sure C e', ∀ y ∈ Sure D d', ∀ f, N x y f = 0

variable {C : Set V} {D : Set W} {e e' : V →ₗ[ℝ] ℝ} {d d' : W →ₗ[ℝ] ℝ}
  {N : V →ₗ[ℝ] W →ₗ[ℝ] (W →ₗ[ℝ] ℝ) →ₗ[ℝ] V}

/-- first surely "yes": what is left is surely "yes" -/
lemma left_yes (he' : Test C e') (rD : Round D d d') (G : Gentle C D e e' d d' N)
    {x : V} (hx : x ∈ Sure C e') {y : W} (hy : y ∈ D) {f} (hf : Test D f) : N x y f ∈ Sure C e' := by
  refine ⟨G.possible x hx.1 y hy f hf, ?_⟩
  let g : W →ₗ[ℝ] ℝ := e' ∘ₗ ((LinearMap.flip (N x)) f)
  have := rD g (fun y hy => he' _ (G.possible x hx.1 y hy f hf))
    (fun y hy => by simp [g, G.yes x hx y hy f]) (fun y hy => by simp [g, G.rightNo y hy, hx.2]) y hy
  simpa [g] using this

/-- second surely "yes": what is left on the first is surely "no" -/
theorem right_yes (he : Test C e) (rC : Round C e e') (G : Gentle C D e e' d d' N)
    {y : W} (hy : y ∈ Sure D d') {x : V} (hx : x ∈ C) {f} (hf : Test D f) : N x y f ∈ Sure C e := by
  refine ⟨G.possible x hx y hy.1 f hf, ?_⟩
  let g : V →ₗ[ℝ] ℝ := e ∘ₗ ((LinearMap.flip ((LinearMap.flip N) y)) f)
  have := rC g (fun x hx => he _ (G.possible x hx y hy.1 f hf))
    (fun x hx => by simp [g, G.yes x hx y hy f]) (fun x hx => by simp [g, G.leftNo x hx, hx.2]) x hx
  simpa [g] using this

/-- **the tangent step**: if the test f excludes the start y, what is left on the first is surely "yes" -/
theorem tangent (he' : Test C e') (rC : Round C e e') (rD : Round D d d') (G : Gentle C D e e' d d' N)
    {x : V} (hx : x ∈ C) {y : W} (hy : y ∈ D) {f} (hf : Test D f) (h0 : f y = 0) :
    N x y f ∈ Sure C e' := by
  refine ⟨G.possible x hx y hy f hf, ?_⟩
  let g : V →ₗ[ℝ] ℝ := e' ∘ₗ ((LinearMap.flip ((LinearMap.flip N) y)) f)
  have := rC g (fun x hx => he' _ (G.possible x hx y hy f hf))
    (fun x hx => by simpa [g] using (left_yes he' rD G hx hy hf).2)
    (fun x hx => by simp [g, G.leftNo x hx, h0]) x hx
  simpa [g] using this

/-- **the flow** on the second carrier. z = any average of the first that vanishes at both certain levels, x any
start with z x = 1. Then L y := (f ↦ z (N x y f)) kills the "yes" level, keeps the "no" level, and is tangent to
the cone at every boundary point, in both directions. -/
theorem flow (he : Test C e) (he' : Test C e') (rC : Round C e e') (rD : Round D d d')
    (G : Gentle C D e e' d d' N) (z : V →ₗ[ℝ] ℝ) (z1 : ∀ x ∈ Sure C e', z x = 0)
    (z0 : ∀ x ∈ Sure C e, z x = 0) {x : V} (hx : x ∈ C) (zx : z x = 1) :
    (∀ y ∈ Sure D d', ∀ f, Test D f → z (N x y f) = 0) ∧
    (∀ y ∈ Sure D d, ∀ f, z (N x y f) = f y) ∧
    (∀ y ∈ D, ∀ f, Test D f → f y = 0 → z (N x y f) = 0) :=
  ⟨fun _ hy _ hf => z0 _ (right_yes he rC G hy hx hf),
   fun y hy f => by simp [G.rightNo y hy, zx],
   fun _ hy _ hf h0 => z1 _ (tangent he' rC rD G hx hy hf h0)⟩

end flow

/-! ## Part 3: finitely many pure states -/
section digit
variable {V ι : Type*} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V] [Fintype ι]

/-- the cone of weighted states made from the pure states p i -/
def Cone (p : ι → V) : Set V := {x | ∃ a : ι → ℝ, (∀ i, 0 ≤ a i) ∧ x = ∑ i, a i • p i}

omit [FiniteDimensional ℝ V] in
lemma mem_cone (p : ι → V) (i : ι) : p i ∈ Cone p := by
  classical
  exact ⟨fun j => if j = i then 1 else 0, fun j => by dsimp; split_ifs <;> norm_num, by simp⟩

omit [FiniteDimensional ℝ V] in
lemma test_iff (p : ι → V) (f : V →ₗ[ℝ] ℝ) : Test (Cone p) f ↔ ∀ i, 0 ≤ f (p i) := by
  refine ⟨fun h i => h _ (mem_cone p i), ?_⟩
  rintro h x ⟨a, ha, rfl⟩
  simpa using Finset.sum_nonneg fun i _ => mul_nonneg (ha i) (h i)

omit [FiniteDimensional ℝ V] in
/-- a functional that vanishes on the pure states of a level vanishes on the level -/
lemma on_level {p : ι → V} {e g : V →ₗ[ℝ] ℝ} (he : ∀ i, 0 ≤ e (p i)) (h : ∀ i, e (p i) = 0 → g (p i) = 0) :
    ∀ x ∈ Sure (Cone p) e, g x = 0 := by
  rintro x ⟨⟨a, ha, rfl⟩, hx⟩
  simp only [map_sum, map_smul, smul_eq_mul] at hx ⊢
  refine Finset.sum_eq_zero fun i _ => ?_
  have := (Finset.sum_eq_zero_iff_of_nonneg fun i _ => mul_nonneg (ha i) (he i)).1 hx i (Finset.mem_univ i)
  rcases mul_eq_zero.1 this with h0 | h0
  · simp [h0]
  · simp [h i h0]

omit [FiniteDimensional ℝ V] in
/-- reweighting pure states by a function of their factor k is linear -/
lemma reweight (p : ι → V) (L : V →ₗ[ℝ] V) (k : ι → ℝ) (hL : ∀ i, L (p i) = k i • p i) (r : ℝ → ℝ)
    (g : V →ₗ[ℝ] ℝ) : ∃ g' : V →ₗ[ℝ] ℝ, ∀ i, g' (p i) = r (k i) * g (p i) := by
  classical
  let q := Lagrange.interpolate (Finset.univ.image k) id r
  have hq : ∀ i, q.eval (k i) = r (k i) := fun i =>
    Lagrange.eval_interpolate_at_node (v := id) r (by simp) (by simp)
  have ha : ∀ (q : Polynomial ℝ) i, (Polynomial.aeval L q) (p i) = q.eval (k i) • p i := by
    intro q i
    induction q using Polynomial.induction_on' with
    | add a b ha hb => simp [ha, hb, add_smul]
    | monomial n a =>
      have : ∀ n, (L ^ n) (p i) = (k i) ^ n • p i := by
        intro n; induction n with
        | zero => simp
        | succ n ih => rw [pow_succ', Module.End.mul_apply, ih, map_smul, hL, smul_smul, pow_succ]
      simp only [Polynomial.aeval_monomial, Module.algebraMap_end_eq_smul_id, Module.End.mul_apply, this, map_smul, Polynomial.eval_monomial, mul_smul, LinearMap.smul_apply, LinearMap.id_apply]
      exact smul_comm _ _ _
  exact ⟨g ∘ₗ Polynomial.aeval L q, fun i => by simp [ha, hq]⟩

/-- **A carrier with finitely many pure states that meets T, E, R, G is a digit.**
T: every functional without negative chances counts as a test (definition of `Test`).
E: `own`, `only`: state i answers its question surely "yes", no other pure state does.
R: `Round`. G: for each of these questions, "not both yes" on two alike carriers has a gentle reading. -/
theorem others_say_no (p : ι → V) (e e' : ι → V →ₗ[ℝ] ℝ)
    (he : ∀ i, Test (Cone p) (e i)) (he' : ∀ i, Test (Cone p) (e' i))
    (own : ∀ i, e' i (p i) = 0 ∧ 0 < e i (p i)) (only : ∀ i j, i ≠ j → 0 < e' i (p j))
    (R : ∀ i, Round (Cone p) (e i) (e' i))
    (G : ∀ i, ∃ N, Gentle (Cone p) (Cone p) (e i) (e' i) (e i) (e' i) N)
    (i j : ι) (hij : i ≠ j) : e i (p j) = 0 := by
  classical
  obtain ⟨N, G⟩ := G i
  have pe := (test_iff p _).1 (he i)
  have pe' := (test_iff p _).1 (he' i)
  have yes_i : ∀ l, e' i (p l) = 0 → l = i := fun l h => by
    by_contra n; exact (only i l (Ne.symm n)).ne' h
  have s1 : p i ∈ Sure (Cone p) (e' i) := ⟨mem_cone p i, (own i).1⟩
  by_cases hs : p j ∈ Submodule.span ℝ (Sure (Cone p) (e' i) ∪ Sure (Cone p) (e i))
  · -- the two levels already contain p j in their span
    rw [Submodule.span_union, Submodule.mem_sup] at hs
    obtain ⟨v, hv, w, hw, hvw⟩ := hs
    have hv' : ∃ a : ℝ, v = a • p i := by
      have : Submodule.span ℝ (Sure (Cone p) (e' i)) ≤ Submodule.span ℝ {p i} := by
        refine Submodule.span_le.2 ?_
        rintro x ⟨⟨a, ha, rfl⟩, hx⟩
        simp only [map_sum, map_smul, smul_eq_mul] at hx
        refine Submodule.sum_mem _ fun l _ => ?_
        have := (Finset.sum_eq_zero_iff_of_nonneg fun l _ => mul_nonneg (ha l) (pe' l)).1 hx l (Finset.mem_univ l)
        rcases mul_eq_zero.1 this with h0 | h0
        · simp [h0]
        · rw [yes_i l h0]; exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)
      obtain ⟨a, ha⟩ := Submodule.mem_span_singleton.1 (this hv)
      exact ⟨a, ha.symm⟩
    obtain ⟨a, rfl⟩ := hv'
    have ew : e i w = 0 := by
      have : Submodule.span ℝ (Sure (Cone p) (e i)) ≤ LinearMap.ker (e i) :=
        Submodule.span_le.2 fun x hx => hx.2
      exact this hw
    -- the "no" part w has no negative chance
    have hw0 : ∀ f, Test (Cone p) f → 0 ≤ f w := by
      intro f hf
      have A := he i _ (G.possible _ s1.1 _ (mem_cone p j) f hf)
      have B : N (p i) w f = f w • p i := by
        let M : V →ₗ[ℝ] V := (LinearMap.flip (N (p i))) f - f.smulRight (p i)
        have : Submodule.span ℝ (Sure (Cone p) (e i)) ≤ LinearMap.ker M :=
          Submodule.span_le.2 fun x hx => by simp [M, G.rightNo x hx]
        have := this hw
        simpa [M, sub_eq_zero] using this
      have D : N (p i) (p j) f = f w • p i := by
        rw [← hvw, map_add, map_smul]
        simp [G.yes _ s1 _ s1 f, B]
      rw [D, map_smul, smul_eq_mul] at A
      exact nonneg_of_mul_nonneg_left A (own i).2
    have c1 : e i (p j) = a * e i (p i) := by rw [← hvw]; simp [ew]
    have c2 : 0 = a * e' j (p i) + e' j w := by
      have := (own j).1; rw [← hvw] at this; simpa using this.symm
    have ha : 0 ≤ a := by
      have := pe j; rw [c1] at this; exact nonneg_of_mul_nonneg_left this (own i).2
    have c3 := hw0 _ (he' j)
    have c4 := only j i (Ne.symm hij)
    have : a = 0 := by nlinarith [mul_nonneg ha c4.le]
    simp [c1, this]
  · -- an average z that vanishes at both levels but not at p j
    obtain ⟨z, zj, zs⟩ := Submodule.exists_dual_map_eq_bot_of_notMem hs inferInstance
    have zs' : ∀ x ∈ Sure (Cone p) (e' i) ∪ Sure (Cone p) (e i), z x = 0 := fun x hx => by
      have : z x ∈ Submodule.map z (Submodule.span ℝ (Sure (Cone p) (e' i) ∪ Sure (Cone p) (e i))) :=
        Submodule.mem_map_of_mem (Submodule.subset_span hx)
      rw [zs] at this; simpa using this
    let z' : V →ₗ[ℝ] ℝ := (z (p j))⁻¹ • z
    obtain ⟨F1, F0, Ft⟩ := flow (he i) (he' i) (R i) (R i) G z'
      (fun x hx => by simp [z', zs' x (Or.inl hx)]) (fun x hx => by simp [z', zs' x (Or.inr hx)])
      (mem_cone p j) (by simp [z', zj])
    let Φ : V →ₗ[ℝ] Module.Dual ℝ (Module.Dual ℝ V) := (LinearMap.compRight ℝ z') ∘ₗ (N (p j))
    have hΦ : ∀ y f, Φ y f = z' (N (p j) y f) := fun _ _ => rfl
    let L : V →ₗ[ℝ] V := (Module.evalEquiv ℝ V).symm.toLinearMap ∘ₗ Φ
    have hLf : ∀ y f, f (L y) = Φ y f := by
      intro y f
      have : Module.evalEquiv ℝ V (L y) = Φ y := by simp [L]
      rw [← this]; simp
    -- each pure state is only rescaled
    have van : ∀ l (f : V →ₗ[ℝ] ℝ), f (p l) = 0 → f (L (p l)) = 0 := by
      intro l f hf
      obtain ⟨M, hM⟩ : ∃ M : ℝ, ∀ m, 0 ≤ (f + M • e' l) (p m) := by
        have : ∀ m, ∃ M : ℝ, 0 ≤ M ∧ ∀ M' ≥ M, 0 ≤ (f + M' • e' l) (p m) := by
          intro m
          by_cases h : l = m
          · subst h; exact ⟨0, le_rfl, fun M' _ => by simp [hf, (own l).1]⟩
          · have c := only l m h
            refine ⟨|f (p m)| / e' l (p m), by positivity, fun M' hM' => ?_⟩
            have : |f (p m)| ≤ M' * e' l (p m) := (div_le_iff₀ c).1 hM'
            have := neg_abs_le (f (p m))
            simp only [LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]; linarith
        choose M M0 hM using this
        exact ⟨∑ m, M m, fun m => hM m _ (Finset.single_le_sum (fun m _ => M0 m) (Finset.mem_univ m))⟩
      have a := Ft _ (mem_cone p l) _ ((test_iff p _).2 hM) (by simp [hf, (own l).1])
      have b := Ft _ (mem_cone p l) _ (he' l) (own l).1
      rw [← hΦ, ← hLf] at a b
      simpa [b] using a
    have eig : ∀ l, ∃ k : ℝ, L (p l) = k • p l := by
      intro l
      by_contra h
      have hn : L (p l) ∉ Submodule.span ℝ {p l} := fun h' => by
        obtain ⟨k, hk⟩ := Submodule.mem_span_singleton.1 h'; exact h ⟨k, hk.symm⟩
      obtain ⟨f, f1, f2⟩ := Submodule.exists_dual_map_eq_bot_of_notMem hn inferInstance
      apply f1; apply van
      have : f (p l) ∈ Submodule.map f (Submodule.span ℝ {p l}) :=
        Submodule.mem_map_of_mem (Submodule.mem_span_singleton_self _)
      rw [f2] at this; simpa using this
    choose k hk using eig
    have upos : ∀ l, 0 < (e i + e' i) (p l) := fun l => by
      by_cases h : i = l
      · subst h; simpa [(own i).1] using (own i).2
      · have := only i l h; have := pe l; simp; linarith
    have k1 : ∀ l, e i (p l) = 0 → k l = 1 := by
      intro l h
      have := F0 _ ⟨mem_cone p l, h⟩ (e i + e' i)
      rw [← hΦ, ← hLf, hk, map_smul, smul_eq_mul] at this
      exact mul_right_cancel₀ (upos l).ne' (by linarith)
    have k0 : ∀ l, e' i (p l) = 0 → k l = 0 := by
      intro l h
      have := F1 _ ⟨mem_cone p l, h⟩ (e i + e' i) ((test_iff p _).2 fun m => (upos m).le)
      rw [← hΦ, ← hLf, hk, map_smul, smul_eq_mul] at this
      exact (mul_eq_zero.1 this).resolve_right (upos l).ne'
    -- no pure state with another factor
    have only01 : ∀ l, k l = 0 ∨ k l = 1 := by
      intro l
      obtain ⟨g, hg⟩ := reweight p L k hk (fun t => if t = 0 ∨ t = 1 then 0 else 1) (e i + e' i)
      have := R i g ((test_iff p _).2 fun m => by
          rw [hg]; exact mul_nonneg (by split_ifs <;> norm_num) (upos m).le)
        (on_level pe' fun m hm => by rw [hg, k0 m hm]; simp)
        (on_level pe fun m hm => by rw [hg, k1 m hm]; simp) _ (mem_cone p l)
      rw [hg] at this
      by_contra h
      rw [if_neg h, one_mul] at this
      exact (upos l).ne' this
    rcases only01 j with h | h
    · obtain ⟨g, hg⟩ := reweight p L k hk (fun t => if t = 0 then 1 else 0) (e' i)
      have := R i g ((test_iff p _).2 fun m => by
          rw [hg]; exact mul_nonneg (by split_ifs <;> norm_num) (pe' m))
        (on_level pe' fun m hm => by rw [hg, hm]; simp)
        (on_level pe fun m hm => by rw [hg, k1 m hm]; simp) _ (mem_cone p j)
      rw [hg, h] at this
      simp at this
      exact absurd this (only i j hij).ne'
    · obtain ⟨g, hg⟩ := reweight p L k hk (fun t => if t = 1 then 1 else 0) (e i)
      have := R i g ((test_iff p _).2 fun m => by
          rw [hg]; exact mul_nonneg (by split_ifs <;> norm_num) (pe m))
        (on_level pe' fun m hm => by rw [hg, k0 m hm]; simp)
        (on_level pe fun m hm => by rw [hg, hm]; simp) _ (mem_cone p j)
      rw [hg, h] at this
      simpa using this

/-- the pure states are the values of a digit: they are independent directions, so the states form a simplex, and
one answer table e i (p j) = 0 (j ≠ i) tells them all apart -/
theorem finite_carrier_is_a_digit (p : ι → V) (e e' : ι → V →ₗ[ℝ] ℝ)
    (he : ∀ i, Test (Cone p) (e i)) (he' : ∀ i, Test (Cone p) (e' i))
    (own : ∀ i, e' i (p i) = 0 ∧ 0 < e i (p i)) (only : ∀ i j, i ≠ j → 0 < e' i (p j))
    (R : ∀ i, Round (Cone p) (e i) (e' i))
    (G : ∀ i, ∃ N, Gentle (Cone p) (Cone p) (e i) (e' i) (e i) (e' i) N) :
    LinearIndependent ℝ p := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro a ha i
  have := congrArg (e i) ha
  simp only [map_sum, map_smul, smul_eq_mul, map_zero] at this
  rw [Finset.sum_eq_single i (fun j _ h => by
    rw [others_say_no p e e' he he' own only R G i j (Ne.symm h), mul_zero]) (by simp)] at this
  exact (mul_eq_zero.1 this).resolve_right (own i).2.ne'
end digit

#print axioms few_pure_states
#print axioms surprises_need_contents
#print axioms finite_carrier_is_a_digit

/-! ## X5: the two results in one statement (everything above is B2's file, unchanged) -/
section combined
variable {V Λ ι : Type*} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V] [Fintype Λ]

/-- weighted states made from any family of pure states (finitely many at a time) -/
def Hull (p : ι → V) : Set V := {x | ∃ (s : Finset ι) (a : ι → ℝ), (∀ i, 0 ≤ a i) ∧ x = ∑ i ∈ s, a i • p i}

omit [FiniteDimensional ℝ V] in
lemma hull_eq [Fintype ι] (p : ι → V) : Hull p = Cone p := by
  classical
  ext x; constructor
  · rintro ⟨s, a, h, rfl⟩
    refine ⟨fun i => if i ∈ s then a i else 0, fun i => by dsimp; split_ifs <;> simp [h], ?_⟩
    simp [ite_smul, Finset.sum_ite_mem]
  · rintro ⟨a, h, rfl⟩; exact ⟨Finset.univ, a, h, rfl⟩

/-- **A carrier with finitely many contents and T, E, R, G is a digit.** ι: all pure states, any number of them.
mu i: shares of the contents Λ in pure state i. xi i l: chance of "yes" to the own question of i, given content l
(equipment of any size may add chance, independent of the content). e i, e' i: "yes" and "no" part of that question.
`own`, `only` = E; `R`; `G`; T sits in the definitions of `Round` and `Gentle` (every non-negative test counts).
Conclusion: at most |Λ| pure states, independent, each own question surely "no" on all others. -/
theorem finite_contents_give_a_digit (p : ι → V) (e e' : ι → V →ₗ[ℝ] ℝ) (mu xi : ι → Λ → ℝ)
    (m0 : ∀ i l, 0 ≤ mu i l) (m1 : ∀ i, ∑ l, mu i l = 1) (x0 : ∀ i l, 0 ≤ xi i l) (x1 : ∀ i l, xi i l ≤ 1)
    (yes : ∀ i j, e i (p j) = ∑ l, mu j l * xi i l) (no : ∀ i j, e' i (p j) = 1 - e i (p j))
    (own : ∀ i, e i (p i) = 1) (only : ∀ i j, i ≠ j → e i (p j) < 1)
    (R : ∀ i, Round (Hull p) (e i) (e' i))
    (G : ∀ i, ∃ N, Gentle (Hull p) (Hull p) (e i) (e' i) (e i) (e' i) N) :
    LinearIndependent ℝ p ∧ (∀ i j, i ≠ j → e i (p j) = 0) ∧ Finite ι ∧ Nat.card ι ≤ Fintype.card Λ := by
  classical
  obtain ⟨fin, -⟩ := few_pure_states mu xi m0 m1 x1 (fun i => by rw [← yes, own])
    (fun i j h => by rw [← yes]; exact only i j h)
  have := Fintype.ofFinite ι
  rw [hull_eq] at R G
  have ge : ∀ i j, 0 ≤ e i (p j) := fun i j => by
    rw [yes]; exact Finset.sum_nonneg fun l _ => mul_nonneg (m0 j l) (x0 i l)
  have le : ∀ i j, e i (p j) ≤ 1 := fun i j => by
    by_cases h : i = j
    · subst h; exact (own i).le
    · exact (only i j h).le
  have he : ∀ i, Test (Cone p) (e i) := fun i => (test_iff p _).2 (ge i)
  have he' : ∀ i, Test (Cone p) (e' i) := fun i => (test_iff p _).2 fun j => by rw [no]; linarith [le i j]
  have own' : ∀ i, e' i (p i) = 0 ∧ 0 < e i (p i) := fun i => by rw [no, own]; norm_num
  have only' : ∀ i j, i ≠ j → 0 < e' i (p j) := fun i j h => by rw [no]; linarith [only i j h]
  have z := others_say_no p e e' he he' own' only' R G
  refine ⟨finite_carrier_is_a_digit p e e' he he' own' only' R G, z, fin, ?_⟩
  have used : ∀ i, ∃ l, 0 < mu i l := fun i => by
    by_contra h; push Not at h
    have : ∑ l, mu i l ≤ 0 := Finset.sum_nonpos fun l _ => h l
    linarith [m1 i]
  choose l hl using used
  have one : ∀ i, xi i (l i) = 1 := fun i => by
    have s : ∑ k, mu i k * (1 - xi i k) = 0 := by
      simp only [mul_sub, mul_one, Finset.sum_sub_distrib, m1]; rw [← yes, own]; ring
    have := (Finset.sum_eq_zero_iff_of_nonneg
      (fun k _ => mul_nonneg (m0 i k) (sub_nonneg.2 (x1 i k)))).1 s (l i) (Finset.mem_univ _)
    rcases mul_eq_zero.1 this with h | h
    · exact absurd h (hl i).ne'
    · linarith
  have zero : ∀ i j, i ≠ j → xi i (l j) = 0 := fun i j h => by
    have s := z i j h; rw [yes] at s
    have := (Finset.sum_eq_zero_iff_of_nonneg (fun k _ => mul_nonneg (m0 j k) (x0 i k))).1 s (l j) (Finset.mem_univ _)
    exact (mul_eq_zero.1 this).resolve_left (hl j).ne'
  have inj : Function.Injective l := fun i j h => by
    by_contra hn; have := zero i j hn; rw [← h, one] at this; exact one_ne_zero this
  rw [Nat.card_eq_fintype_card]; exact Fintype.card_le_of_injective l inj
end combined
#print axioms finite_contents_give_a_digit
