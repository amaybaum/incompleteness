import OIBridge.CellsHelper

/-! # A blank recorder for one question gives one for another

`a` has a contact `C` that reverses the recorder if the cell is in the state opposite to `a`, `b` has a record
`g` with a blank start. On three cells (cell, recorder, helper) do `g` backwards on (recorder, helper), `C` on
(cell, helper), `g` on (recorder, helper), `C` on (cell, helper). The helper starts and ends in `g.z`, and the
recorder is given the half turn of `g` exactly if the cell is in the opposite state. -/
namespace OIBridge.Cells
namespace World
variable {W : World}
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys

/-- a question at right angles -/
theorem exists_even (X : W.Exact) {b : W.V} (hb : W.Sharp b) : ∃ r, W.Sharp r ∧ W.val (X.e b) r = 1 / 2 := by
  have hs : segment ℝ b (X.opp b) ⊆ W.K := (W.Ω_convex _).segment_subset hb.1 (X.opp_sharp hb).1
  obtain ⟨x, hx, hn⟩ : ∃ x ∈ W.K, x ∉ segment ℝ b (X.opp b) := by
    by_contra h
    push Not at h
    exact X.not_segment _ _ (Set.Subset.antisymm h hs)
  set p := W.val (X.e b) x with hp
  have hm : p • b + (1 - p) • X.opp b ∈ segment ℝ b (X.opp b) :=
    ⟨p, 1 - p, W.val_nonneg _ hx, by linarith [val_le_one (X.e b) hx], by ring, rfl⟩
  have h0 : W.val (X.e b) (X.opp b) = 0 := X.no hb
  obtain ⟨t, -, hr⟩ := Blank.ray X (v := x - (p • b + (1 - p) • X.opp b)) hb
    (fun h => hn (sub_eq_zero.1 h ▸ hm)) (by rw [map_sub, W.Ω_unit hx, W.Ω_unit (hs hm), sub_self])
  refine ⟨_, hr, ?_⟩
  rw [map_add, Exact.val_c hb, map_smul, map_sub, map_add, map_smul, map_smul, X.yes hb, h0, ← hp]
  simp

/-- the half turn sends states to states -/
theorem Record.turn_state {X : W.Exact} {b : W.V} (g : Record X b) (hb : W.Sharp b) (hU : W.Unlinked) {y : W.V}
    (hy : y ∈ W.K) : g.turn y ∈ W.K := by
  have h1 : g.bwd g.z y ∈ W.K := W.condR_one_mem ((g.symm_mem _).2 (W.prod_mem hy (g.z_sharp hb hU).1))
  exact W.condR_one_mem ((g.g_mem _).2 (W.prod_mem h1 (X.opp_sharp g.w_sharp).1))

/-- **One blank recorder is enough.** If `a` has a universal contact `C` and `b` a record with a blank start,
then `a` has a record with blank start `b`, which gives the recorder the half turn about `b`. -/
theorem blank_transfer (Z : W.Labels) {X : W.Exact} (hU : W.Unlinked) {a b : W.V} (ha : W.Sharp a)
    (hb : W.Sharp b) (C : W.Contact) (hCc : Coherent Z C) (hk : C.Keeps X a)
    (h1 : ∀ y, C.g (W.prod a y) = W.prod a y)
    (h2 : ∀ y, C.g (W.prod (X.opp a) y) = W.prod (X.opp a) (X.rev y))
    (g : Record X b) (hg : Coherent Z g.toContact) :
    ∃ G : Record X a, Coherent Z G.toContact ∧ G.w = b ∧ (∀ y, G.g (W.prod a y) = W.prod a y) ∧
      ∀ y, G.g (W.prod (X.opp a) y) = W.prod (X.opp a) (g.turn y) := by
  let MC : Law Z .two := Law.ofContact C hCc
  let Mg : Law Z .two := Law.ofContact g.toContact hg
  let M : Law Z .tri := (Law.c13 MC).comp ((Law.c23 Mg).comp ((Law.c13 MC).comp (Law.c23 Mg.inv)))
  have hz := g.z_sharp hb hU
  have s1 : ∀ x y, (Law.c23 Mg.inv).L0 (W.prod (W.prod x y) g.z) = W.prod (W.prod x (g.bwd g.z y)) g.w :=
    fun x y => Law.c23_of X hU Mg.inv x (g.g_symm_z hb hU y)
  have s3 : ∀ x y, (Law.c23 Mg).L0 (W.prod (W.prod x y) g.w) = W.prod (W.prod x (g.fwd g.w y)) g.z :=
    fun x y => Law.c23_of X hU Mg x (g.g_w hb hU y)
  have s3' : ∀ x y, (Law.c23 Mg).L0 (W.prod (W.prod x y) (X.opp g.w)) =
      W.prod (W.prod x (g.fwd (X.opp g.w) y)) (X.opp g.z) :=
    fun x y => Law.c23_of X hU Mg x (g.g_w' hb hU y)
  have ca : ∀ y h, (Law.c13 MC).L0 (W.prod (W.prod a h) y) = W.prod (W.prod a h) y := fun y h =>
    Law.c13_of X hU MC (h1 y)
  have cb : ∀ y ∈ W.K, ∀ h, (Law.c13 MC).L0 (W.prod (W.prod (X.opp a) h) y) =
      W.prod (W.prod (X.opp a) h) (X.opp y) := fun y hy h =>
    Law.c13_of X hU MC ((h2 y).trans (congrArg _ (Strong.rev_state hy)))
  have m1 : ∀ y, M.L0 (W.prod (W.prod a y) g.z) = W.prod (W.prod a y) g.z := fun y => by
    change (Law.c13 MC).L0 ((Law.c23 Mg).L0 ((Law.c13 MC).L0 ((Law.c23 Mg.inv).L0 _))) = _
    rw [s1, ca, s3, ca, g.fwd_bwd hb hU]
  have m2 : ∀ y, M.L0 (W.prod (W.prod (X.opp a) y) g.z) = W.prod (W.prod (X.opp a) (g.turn y)) g.z :=
    fun y => by
      change (Law.c13 MC).L0 ((Law.c23 Mg).L0 ((Law.c13 MC).L0 ((Law.c23 Mg.inv).L0 _))) = _
      rw [s1, cb _ g.w_sharp.1, s3', cb _ (X.opp_sharp hz).1, Exact.opp_opp]; rfl
  obtain ⟨r, hr, e⟩ := exists_even X hb
  have uD : ∀ y, W.val (W.compl (X.e b)) y = W.u _ y - W.val (X.e b) y := fun y => by
    rw [W.val_compl, LinearMap.sub_apply]
  have tb : g.turn b = b := by
    rw [g.turn_eq hb hU]; simp [D, uD, X.yes hb, W.Ω_unit hb.1, two_smul]
  have tr : g.turn r = X.opp r := by
    rw [g.turn_eq hb hU]
    simp only [D, LinearMap.add_apply, LinearMap.smulRight_apply, uD, e, W.Ω_unit hr.1, Exact.opp]; module
  let J : W.V ≃ₗ[ℝ] W.V := LinearEquiv.ofInvolutive g.turn fun y => g.turn_turn hb hU y
  have hJ : ∀ y, J y ∈ W.K ↔ y ∈ W.K := fun y =>
    ⟨fun h => by have := g.turn_state hb hU h; rwa [show g.turn (J y) = y from g.turn_turn hb hU y] at this,
      g.turn_state hb hU⟩
  have kC : Law.Keep1 X a (Law.c13 MC) := Law.keep_c13 MC hk
  exact Law.pack hU ha M hz hb hr J hJ tb tr m1 m2
    (kC.comp ((Law.keep_c23 Mg).comp (kC.comp (Law.keep_c23 Mg.inv))))

end World
end OIBridge.Cells
#print axioms OIBridge.Cells.World.blank_transfer
