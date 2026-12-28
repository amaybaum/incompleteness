import OIBridge.CellsGradual

/-! # One exact question is enough

`OneRecord` speaks of ONE reading `e` of a cell and of one contact that records it. Nothing is said about
other sharp states, about a centre, or about opposites, except that laws of one cell that can be undone take
the state `a` of the answer "yes" to every extreme state, and the question with it.

* `extreme_of_unlinked`: if every boundary state is unlinked, every boundary state is extreme.
* `centre`: the body has a centre that all its symmetries keep, and the opposite of a boundary state is a state.
* `exact_of_one`: the principle "exact questions" (`Exact`) is a conclusion; `e` is its question for `a`.
* `rec_of_one`: every sharp question has a record that can be undone, also when linked.
* `OneQuestion.bits_of_one`: with the two general rules, `n` cells are `n` quantum bits. -/
namespace OIBridge.Cells
namespace World
open Module Set
variable {W : World}

/-- **One question, one record.** No general rule is part of this. -/
structure OneRecord (W : World) (Z : W.Labels) where
  /-- one reading of a cell, with two certain answers, each given by one state only -/
  e : W.Read W.cell
  a : W.V
  a' : W.V
  a_mem : a ∈ W.K
  a'_mem : a' ∈ W.K
  yes : W.val e a = 1
  no : W.val e a' = 0
  yes_only : ∀ x ∈ W.K, W.val e x = 1 → x = a
  no_only : ∀ x ∈ W.K, W.val e x = 0 → x = a'
  /-- a cell is more than a classical bit -/
  not_segment : ∀ p q, W.K ≠ segment ℝ p q
  /-- a cell in a boundary state is linked to nothing -/
  unlinked : W.Unlinked
  /-- laws of one cell that can be undone take `a` to every extreme state, and `e` with it -/
  turn : ∀ k ∈ W.K.extremePoints ℝ, ∃ (M : Law Z .leaf) (f : W.Read W.cell),
    (M.L0 : W.V ≃ₗ[ℝ] W.V) a = k ∧ ∀ x : W.V, W.val f ((M.L0 : W.V ≃ₗ[ℝ] W.V) x) = W.val e x
  /-- the contact, which can be undone and leaves the rest alone -/
  G : W.Contact
  coh : Coherent Z G
  keeps : ∀ x ∈ W.Ω (W.comp W.cell W.cell),
    W.val e (W.condR (W.one _) (G.g x)) = W.val e (W.condR (W.one _) x)
  /-- the start that records, and the reading of the record -/
  r : W.V
  r_sharp : W.Sharp r
  f : W.Read W.cell
  rec_yes : W.val f (W.condL (W.one _) (G.g (W.prod a r))) = 1
  rec_no : W.val f (W.condL (W.one _) (G.g (W.prod a' r))) = 0
  /-- the quiet start -/
  w : W.V
  w_sharp : W.Sharp w
  none : W.condL (W.one _) (G.g (W.prod a w)) = W.condL (W.one _) (G.g (W.prod a' w))
  /-- the contact arises gradually, through contacts that keep the chances of `e` -/
  path : unitInterval → W.Contact
  cont : ∀ x, Continuous fun t => (path t).g x
  start : ∀ x, (path 0).g x = x
  finish : ∀ x, (path 1).g x = G.g x
  path_keeps : ∀ t, ∀ x ∈ W.Ω (W.comp W.cell W.cell),
    W.val e (W.condR (W.one _) ((path t).g x)) = W.val e (W.condR (W.one _) x)

/-- One question, one record and the two general rules. -/
structure OneQuestion (W : World) (Z : W.Labels) extends OneRecord W Z where
  /-- the two general rules -/
  rules : CountAlike W Z

/-- **Unlinked boundary, extreme boundary.** If a boundary state is linked to nothing it isn't a mixture. -/
theorem extreme_of_unlinked (hU : W.Unlinked) {e : W.Read W.cell} {a a' : W.V} (ha : a ∈ W.K) (ha' : a' ∈ W.K)
    (yes : W.val e a = 1) (no : W.val e a' = 0) {b : W.V} (hb : W.Sharp b) : b ∈ W.K.extremePoints ℝ := by
  have key : ∀ x ∈ W.K, ∀ y ∈ W.K, ∀ s t : ℝ, 0 < s → 0 < t → s + t = 1 → s • x + t • y = b → x = b := by
    intro x hx y hy s t hs ht hst h
    have hz : s • W.prod x a + t • W.prod y a' ∈ W.Ω (W.comp W.cell W.cell) :=
      W.Ω_convex _ (W.prod_mem hx ha) (W.prod_mem hy ha') hs.le ht.le hst
    obtain ⟨w, hw, h2⟩ := hU.left hz hb (by
      rw [map_add, map_smul, map_smul, W.condR_prod, W.condR_prod, W.val_one, W.Ω_unit ha, W.Ω_unit ha', one_smul,
        one_smul, h])
    have h3 := congrArg (W.condR e) h2
    rw [map_add, map_smul, map_smul, W.condR_prod, W.condR_prod, W.condR_prod, yes, no, one_smul, zero_smul,
      smul_zero, add_zero] at h3
    have h4 := congrArg (W.u _) h3
    rw [map_smul, map_smul, W.Ω_unit hx, W.Ω_unit hb.1, smul_eq_mul, smul_eq_mul, mul_one, mul_one] at h4
    rw [← h4] at h3
    exact smul_right_injective _ hs.ne' h3
  rw [mem_extremePoints]
  refine ⟨hb.1, fun x hx y hy h => ?_⟩
  obtain ⟨s, t, hs, ht, hst, h⟩ := h
  exact ⟨key x hx y hy s t hs ht hst h, key y hy x hx t s ht hs (by rw [add_comm, hst]) (by rw [add_comm, h])⟩

/-- **The centre.** If the symmetries of the body take one boundary state to every other, and there are two,
the body has a centre that every symmetry keeps, and with a boundary state its opposite is a state. -/
theorem centre {a : W.V} (turn : ∀ b, W.Sharp b → ∃ L : W.V ≃ₗ[ℝ] W.V, (∀ x, L x ∈ W.K ↔ x ∈ W.K) ∧ L a = b)
    (two : ∃ b, W.Sharp b ∧ b ≠ a) : ∃ c ∈ W.K,
      (∀ L : W.V ≃ₗ[ℝ] W.V, (∀ x, L x ∈ W.K ↔ x ∈ W.K) → L c = c) ∧ ∀ b, W.Sharp b → (2 : ℝ) • c - b ∈ W.K := by
  obtain ⟨B, hs, hn, hd, hi⟩ := Pair.exists_form (W := W) W.cell
  have hinj : Function.Injective B := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro x hx; exact hd x (by rw [hx]; rfl)
  obtain ⟨c0, h0⟩ : ∃ c0, B c0 = W.u W.cell :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
      (Subspace.dual_finrank_eq (K := ℝ) (V := W.V)).symm).1 hinj _
  have hN : W.u _ c0 ≠ 0 := fun h => by
    have h1 : c0 = 0 := hd _ (by rw [h0, h])
    obtain ⟨x, hx⟩ := W.Ω_nonempty W.cell
    have := W.Ω_unit hx
    rw [← h0, h1, map_zero] at this; simp at this
  set N := W.u W.cell c0
  let c : W.V := N⁻¹ • c0
  have uc : W.u _ c = 1 := by change W.u _ (N⁻¹ • c0) = 1; rw [map_smul, smul_eq_mul]; exact inv_mul_cancel₀ hN
  have Bc : ∀ x, B c x = N⁻¹ * W.u _ x := fun x => by
    change B (N⁻¹ • c0) x = _; rw [map_smul, h0]; rfl
  have Lc : ∀ L : W.V ≃ₗ[ℝ] W.V, (∀ x, L x ∈ W.K ↔ x ∈ W.K) → L c = c := fun L hL => by
    refine hinj (LinearMap.ext fun x => ?_)
    obtain ⟨y, rfl⟩ := L.surjective x
    rw [hi L hL, Bc, Bc, u_sym hL]
  have hcont : Continuous fun y => B y y := by
    let b := Module.finBasis ℝ W.V
    have : (fun y => B y y) = fun y => ∑ i, b.coord i y * B (b i) y := by
      funext y
      calc B y y = B.flip y (∑ i, b.repr y i • b i) := by rw [b.sum_repr]; rfl
        _ = _ := by rw [map_sum]; exact Finset.sum_congr rfl fun i _ => by rw [map_smul]; rfl
    rw [this]
    exact continuous_finsetSum _ fun i _ => (LinearMap.continuous_of_finiteDimensional (b.coord i)).mul
      (LinearMap.continuous_of_finiteDimensional (B (b i)))
  -- the state nearest to a point outside is a boundary state
  have near : ∀ x, W.u _ x = 1 → x ∉ W.K → ∃ p, W.Sharp p ∧ ∀ y ∈ W.K, B (x - p) (y - p) ≤ 0 := by
    intro x ux hx
    obtain ⟨p, hp, hm⟩ := (W.Ω_compact W.cell).exists_isMinOn (W.Ω_nonempty _)
      ((hcont.comp (continuous_const.sub continuous_id : Continuous fun y : W.V => x - y)).continuousOn)
    have hm : ∀ y ∈ W.K, B (x - p) (x - p) ≤ B (x - y) (x - y) := fun y hy => hm hy
    have var : ∀ y ∈ W.K, B (x - p) (y - p) ≤ 0 := by
      intro y hy
      by_contra h
      push Not at h
      set s := B (x - p) (y - p) with hsd
      set d := B (y - p) (y - p) with hdd
      have d0 : 0 ≤ d := hn _
      have hsd0 : 0 < s + d := by linarith
      have t0 : 0 < s / (s + d) := div_pos h hsd0
      have t1 : s / (s + d) ≤ 1 := (div_le_one hsd0).2 (by linarith)
      have hq := hm _ (W.Ω_convex _ hp hy (sub_nonneg.2 t1) t0.le (sub_add_cancel _ _))
      have tm : s / (s + d) * (s + d) = s := div_mul_cancel₀ _ hsd0.ne'
      generalize s / (s + d) = t at t0 t1 hq tm
      rw [show x - ((1 - t) • p + t • y) = (x - p) - t • (y - p) by module] at hq
      simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul] at hq hsd hdd
      have e1 : B y x = B x y := hs _ _
      have e2 : B p x = B x p := hs _ _
      have e3 : B y p = B p y := hs _ _
      rw [e1, e2, e3] at hq
      rw [e3] at hdd
      have : t * (2 * s) ≤ t * (t * d) := by rw [hsd, hdd]; linarith
      have := le_of_mul_le_mul_left this t0
      nlinarith
    refine ⟨p, ⟨hp, ?_⟩, var⟩
    obtain ⟨k, hk, hlt⟩ : ∃ k ∈ W.K, B (x - p) k < B (x - p) p := by
      by_contra hall
      push Not at hall
      have : B (x - p) = B (x - p) p • W.u W.cell := ext_states fun k hk => by
        have := var k hk
        rw [map_sub] at this
        rw [LinearMap.smul_apply, W.Ω_unit hk, smul_eq_mul, mul_one]
        linarith [hall k hk]
      have h1 : B (x - p) (x - p) = 0 := (LinearMap.congr_fun this (x - p)).trans (by
        rw [LinearMap.smul_apply, map_sub (W.u W.cell), ux, W.Ω_unit hp, sub_self, smul_zero])
      exact hx (by rw [sub_eq_zero.1 (hd _ h1)]; exact hp)
    refine mem_frontier_of_stop hp hk fun ε hε h => ?_
    have := var _ h
    rw [add_sub_cancel_left, map_smul, map_sub, smul_eq_mul] at this
    nlinarith
  have norm : ∀ b, W.Sharp b → B b b = B a a := fun b hb => by
    obtain ⟨L, hL, rfl⟩ := turn b hb
    exact hi L hL _ _
  have sym_symm : ∀ L : W.V ≃ₗ[ℝ] W.V, (∀ x, L x ∈ W.K ↔ x ∈ W.K) → ∀ x, L.symm x ∈ W.K ↔ x ∈ W.K := fun L hL x => by
    rw [← hL, LinearEquiv.apply_symm_apply]
  have hc : c ∈ W.K := by
    by_contra hc
    obtain ⟨p, hp, hv⟩ := near c uc hc
    have fix : ∀ L : W.V ≃ₗ[ℝ] W.V, (∀ x, L x ∈ W.K ↔ x ∈ W.K) → L p = p := by
      intro L hL
      have h1 := hv _ ((hL p).2 hp.1)
      have h2 := hv _ ((sym_symm L hL p).2 hp.1)
      rw [← hi L hL, map_sub L, map_sub L, Lc L hL, LinearEquiv.apply_symm_apply] at h2
      refine sub_eq_zero.1 (hd _ (le_antisymm ?_ (hn _)))
      have : B (L p - p) (L p - p) = B (c - p) (L p - p) + B (c - L p) (p - L p) := by
        simp only [map_sub, LinearMap.sub_apply]; ring
      rw [this]; linarith
    obtain ⟨L, hL, e1⟩ := turn p hp
    have pa : a = p := L.injective (by rw [e1, fix L hL])
    obtain ⟨b, hb, hne⟩ := two
    obtain ⟨L, hL, e2⟩ := turn b hb
    exact hne (by rw [← e2, pa, fix L hL])
  refine ⟨c, hc, Lc, fun b hb => ?_⟩
  by_contra hy
  have uy : W.u _ ((2 : ℝ) • c - b) = 1 := by rw [map_sub, map_smul, uc, W.Ω_unit hb.1, smul_eq_mul]; norm_num
  obtain ⟨p, hp, hv⟩ := near _ uy hy
  have h1 := hv c hc
  have n1 := norm b hb
  have n2 := norm p hp
  have c1 : B c c = N⁻¹ := by rw [Bc, uc, mul_one]
  have c2 : B c b = N⁻¹ := by rw [Bc, W.Ω_unit hb.1, mul_one]
  have c3 : B c p = N⁻¹ := by rw [Bc, W.Ω_unit hp.1, mul_one]
  have c4 : B b c = N⁻¹ := by rw [hs, c2]
  have c5 : B p c = N⁻¹ := by rw [hs, c3]
  refine hy ?_
  have : (2 : ℝ) • c - b - p = 0 := hd _ (le_antisymm ?_ (hn _))
  · rw [sub_eq_zero.1 this]; exact hp.1
  · have c6 : B p b = B b p := hs _ _
    simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul, c1, c2, c3, c4, c5, c6, n1, n2]
      at h1 ⊢
    linarith

section
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys
variable {Z : W.Labels} (O : OneRecord W Z)

namespace OneRecord

/-- a certain answer, moved by a symmetry, lies in the boundary -/
theorem stop (L : W.V ≃ₗ[ℝ] W.V) (hL : ∀ x, L x ∈ W.K ↔ x ∈ W.K) : W.Sharp (L O.a) ∧ W.Sharp (L O.a') := by
  have st : ∀ p ∈ W.K, ∀ q ∈ W.K, (∀ ε : ℝ, 0 < ε → p + ε • (p - q) ∉ W.K) → W.Sharp (L p) := fun p hp q hq h =>
    ⟨(hL p).2 hp, mem_frontier_of_stop ((hL p).2 hp) ((hL q).2 hq) fun ε hε h' => h ε hε (by
      rw [← hL, map_add, map_smul, map_sub]; exact h')⟩
  refine ⟨st _ O.a_mem _ O.a'_mem fun ε hε h => ?_, st _ O.a'_mem _ O.a_mem fun ε hε h => ?_⟩
  · have := val_le_one O.e h
    rw [map_add, map_smul, map_sub, O.yes, O.no, smul_eq_mul] at this; linarith
  · have := W.val_nonneg O.e h
    rw [map_add, map_smul, map_sub, O.yes, O.no, smul_eq_mul] at this; linarith

theorem a_sharp : W.Sharp O.a := (O.stop (.refl ℝ _) fun _ => .rfl).1
theorem a'_sharp : W.Sharp O.a' := (O.stop (.refl ℝ _) fun _ => .rfl).2

/-- **Exact questions are a conclusion.** `e` itself is the question of `a`, and `a'` the opposite state. -/
theorem exact_of_one : ∃ X : W.Exact, X.e O.a = O.e ∧ X.opp O.a = O.a' ∧ ∀ b, W.Sharp b →
    ∃ M : Law Z .leaf, (M.L0 : W.V ≃ₗ[ℝ] W.V) O.a = b ∧
      (∀ x : W.V, W.val (X.e b) ((M.L0 : W.V ≃ₗ[ℝ] W.V) x) = W.val O.e x) ∧ (M.L0 : W.V ≃ₗ[ℝ] W.V) O.a' = X.opp b := by
  classical
  have ex : ∀ b, W.Sharp b → b ∈ W.K.extremePoints ℝ := fun b hb =>
    extreme_of_unlinked O.unlinked O.a_mem O.a'_mem O.yes O.no hb
  have ne : O.a' ≠ O.a := fun h => by have := O.no; rw [h, O.yes] at this; norm_num at this
  obtain ⟨c, hc, Lc, opp⟩ := centre (W := W) (a := O.a) (fun b hb => by
    obtain ⟨M, -, h, -⟩ := O.turn b (ex b hb)
    exact ⟨M.L0, M.mem0, h⟩) ⟨O.a', O.a'_sharp, ne⟩
  have ea : (2 : ℝ) • c - O.a = O.a' := by
    have h1 := W.val_nonneg O.e (opp _ O.a_sharp)
    have h2 := val_le_one O.e (opp _ O.a'_sharp)
    refine O.no_only _ (opp _ O.a_sharp) ?_
    rw [map_sub, map_smul, O.yes, smul_eq_mul] at h1 ⊢
    rw [map_sub, map_smul, O.no, smul_eq_mul] at h2
    linarith
  have hE : ∀ b, ∃ f : W.Read W.cell, (b = O.a → f = O.e) ∧ (W.Sharp b → ∃ M : Law Z .leaf,
      (M.L0 : W.V ≃ₗ[ℝ] W.V) O.a = b ∧ ∀ x : W.V, W.val f ((M.L0 : W.V ≃ₗ[ℝ] W.V) x) = W.val O.e x) := by
    intro b
    by_cases h : b = O.a
    · exact ⟨O.e, fun _ => rfl, fun _ => ⟨Law.one, h.symm, fun _ => rfl⟩⟩
    · by_cases hb : W.Sharp b
      · obtain ⟨M, f, h1, h2⟩ := O.turn b (ex b hb)
        exact ⟨f, fun h' => absurd h' h, fun _ => ⟨M, h1, h2⟩⟩
      · exact ⟨O.e, fun h' => absurd h' h, fun h' => absurd h' hb⟩
  choose E E1 E2 using hE
  have opp' : ∀ {b : W.V} (M : Law Z .leaf), (M.L0 : W.V ≃ₗ[ℝ] W.V) O.a = b →
      (M.L0 : W.V ≃ₗ[ℝ] W.V) O.a' = (2 : ℝ) • c - b := fun {b} M h => by
    have h3 := Lc M.L0 M.mem0
    have h4 : (M.L0 : W.V ≃ₗ[ℝ] W.V) ((2 : ℝ) • c - O.a) = (2 : ℝ) • c - b := by
      rw [map_sub, map_smul, h3, h]
    rwa [ea] at h4
  let X : W.Exact :=
    { not_segment := O.not_segment
      c := c
      e := E
      yes := fun {b} hb => by
        obtain ⟨M, h1, h2⟩ := E2 b hb
        have := h2 O.a
        rwa [h1, O.yes] at this
      yes_only := fun {b} hb x hx h => by
        obtain ⟨M, h1, h2⟩ := E2 b hb
        obtain ⟨y, rfl⟩ := (M.L0 : W.V ≃ₗ[ℝ] W.V).surjective x
        rw [h2] at h
        rw [O.yes_only y ((M.mem0 y).1 hx) h, h1]
      opp_sharp := fun {b} hb => by
        obtain ⟨M, h1, h2⟩ := E2 b hb
        rw [← opp' M h1]; exact (O.stop M.L0 M.mem0).2
      no := fun {b} hb => by
        obtain ⟨M, h1, h2⟩ := E2 b hb
        rw [← opp' M h1]; exact (h2 _).trans O.no
      no_only := fun {b} hb x hx h => by
        obtain ⟨M, h1, h2⟩ := E2 b hb
        obtain ⟨y, rfl⟩ := (M.L0 : W.V ≃ₗ[ℝ] W.V).surjective x
        rw [h2] at h
        rw [O.no_only y ((M.mem0 y).1 hx) h, opp' M h1] }
  refine ⟨X, E1 _ rfl, ea, fun b hb => ?_⟩
  obtain ⟨M, h1, h2⟩ := E2 b hb
  exact ⟨M, h1, h2, opp' M h1⟩

/-- **Every sharp question has a record**: turn back, record `e`, turn forth. -/
theorem rec_of_one {X : W.Exact} {b : W.V} {M : Law Z .leaf} (h1 : (M.L0 : W.V ≃ₗ[ℝ] W.V) O.a = b)
    (h2 : ∀ x : W.V, W.val (X.e b) ((M.L0 : W.V ≃ₗ[ℝ] W.V) x) = W.val O.e x)
    (h3 : (M.L0 : W.V ≃ₗ[ℝ] W.V) O.a' = X.opp b) : Nonempty (Rec Z X b) := by
  let J : W.P ≃ₗ[ℝ] W.P := M.L .leaf
  have Jm : ∀ x, J x ∈ W.Ω (W.comp W.cell W.cell) ↔ x ∈ W.Ω (W.comp W.cell W.cell) := M.mem .leaf
  have m1 : ∀ z, W.condR (W.one W.cell) (J z) = (M.L0 : W.V ≃ₗ[ℝ] W.V) (W.condR (W.one W.cell) z) :=
    M.nat .leaf (W.one _) (.one _)
  have m2 : ∀ (f : W.Read W.cell) z, W.val f (W.condL (W.one W.cell) (J z)) = W.val f (W.condL (W.one W.cell) z) := by
    intro f z
    rw [W.val_joint', W.val_joint', W.val_one]
    exact (congrArg _ (M.nat .leaf f (.cell f) z)).trans (M.u_law _)
  have m3 : ∀ x y : W.V, J.symm (W.prod ((M.L0 : W.V ≃ₗ[ℝ] W.V) x) y) = W.prod x y := fun x y =>
    (LinearEquiv.symm_apply_eq _).2 (M.on_prod X O.unlinked x y).symm
  obtain ⟨C, hC, hg, -⟩ := Law.toContact
    (((M.wide .leaf).comp (Law.ofContact O.G O.coh)).comp (M.wide .leaf).inv)
  have g : ∀ z, C.g z = J (O.G.g (J.symm z)) := fun z => by rw [hg]; rfl
  refine ⟨{
    toContact := C
    keeps := fun x hx => ?_
    r := O.r
    r_sharp := O.r_sharp
    f := O.f
    rec_yes := ?_
    rec_no := ?_
    coh := hC }⟩
  · have hx' : J.symm x ∈ W.Ω (W.comp W.cell W.cell) := by rw [← Jm, LinearEquiv.apply_symm_apply]; exact hx
    rw [g, m1, h2, O.keeps _ hx', ← h2, ← m1, LinearEquiv.apply_symm_apply]
  · rw [g, m2, ← h1, m3]; exact O.rec_yes
  · rw [g, m2]
    refine Eq.trans (congrArg (fun v => W.val O.f (W.condL (W.one _) (O.G.g (J.symm (W.prod v O.r))))) h3.symm) ?_
    rw [m3]; exact O.rec_no

/-- One question and its record give the common ground, a quiet record and its gradual path. -/
theorem ground_of_one : ∃ (H : Common W Z) (g : Record H.X O.a), H.X.e O.a = O.e ∧ Coherent Z g.toContact ∧
    Nonempty (Gradual H.X O.a g.toContact) := by
  obtain ⟨X, he, ho, hM⟩ := O.exact_of_one
  have R : ∀ {b}, W.Sharp b → Nonempty (Rec Z X b) := fun {b} hb => by
    obtain ⟨M, h1, h2, h3⟩ := hM b hb
    exact O.rec_of_one h1 h2 h3
  let H : Common W Z := ⟨X, O.unlinked, fun hb => (R hb).some⟩
  have ho' : (2 : ℝ) • X.c - O.a = O.a' := ho
  let g : Record H.X O.a :=
    { toContact := O.G
      keeps := fun x hx => by change W.val (X.e O.a) _ = W.val (X.e O.a) _; rw [he]; exact O.keeps x hx
      r := O.r, r_sharp := O.r_sharp, f := O.f, rec_yes := O.rec_yes
      rec_no := by change W.val O.f (W.condL _ (O.G.g (W.prod ((2 : ℝ) • X.c - O.a) O.r))) = 0; rw [ho']; exact O.rec_no
      w := O.w, w_sharp := O.w_sharp
      none := by
        change _ = W.condL _ (O.G.g (W.prod ((2 : ℝ) • X.c - O.a) O.w)); rw [ho']; exact O.none }
  let γ : Gradual H.X O.a g.toContact :=
    { path := O.path, cont := O.cont, start := O.start, finish := O.finish
      keeps := fun t x hx => by
        change W.val (X.e O.a) _ = W.val (X.e O.a) _; rw [he]; exact O.path_keeps t x hx }
  exact ⟨H, g, he, O.coh, ⟨γ⟩⟩

end OneRecord

/-- **One exact question is enough.** Every boundary state of a cell is linked to nothing; one question has
two certain answers; laws that can be undone take one of its states, with the question, to every extreme
state; the question has one record that can be undone, has a quiet start and arises gradually; and the two
general rules. Then questions are exact, single-cell readings are enough for every group, and `n` cells are
exactly `n` quantum bits. -/
theorem OneQuestion.bits_of_one (Q : OneQuestion W Z) : ∃ X : W.Exact, X.e Q.a = Q.e ∧ W.Notes ∧ AreBits X := by
  obtain ⟨H, g, he, hg, ⟨γ⟩⟩ := Q.ground_of_one
  exact ⟨H.X, he, bits_of_gradual H Q.a_sharp g hg γ Q.rules⟩

end
end World
end OIBridge.Cells

#print axioms OIBridge.Cells.World.extreme_of_unlinked
#print axioms OIBridge.Cells.World.centre
#print axioms OIBridge.Cells.World.OneRecord.exact_of_one
#print axioms OIBridge.Cells.World.OneQuestion.bits_of_one
