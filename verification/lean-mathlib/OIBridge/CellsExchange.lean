import OIBridge.CellsConnect

/-! # Two ways to say that a cell in a boundary state has no memory

* `unlinked_iff_exchange`: "a cell in a boundary state is linked to nothing" says exactly that two cells of a
  group in the same boundary state can be exchanged without any change, also for the rest of the group.
* `flat_bound`: if a used cell is almost as good as a fresh one, chances differ little on a flat piece. -/
namespace OIBridge.Cells
namespace World
variable {W : World}

section
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys

/-- **Exchange.** If two cells of a group are in the same boundary state `b`, exchanging them changes nothing. -/
structure Exchange (W : World) (Z : W.Labels) : Prop where
  /-- the two cells beside the rest `s` of the group -/
  rest : ∀ (s : Tree) (b : W.V), W.Sharp b → ∀ x : W.E ((Tree.node (.node s .leaf) .leaf).sys W), x ∈ W.Ω _ →
    W.condL (W.one _) (W.condR (W.one _) x) = b → W.condL (W.one _) x = b → Z.mid s .leaf .leaf x = x
  /-- the two cells alone -/
  pair : ∀ b : W.V, W.Sharp b → ∀ x : W.E (Tree.two.sys W), x ∈ W.Ω _ →
    W.condR (W.one _) x = b → W.condL (W.one _) x = b → Z.com .leaf .leaf x = x

variable (Z : W.Labels)

/-- exchange beside a rest is enough -/
theorem unlinked_of_exchange (h : ∀ (s : Tree) (b : W.V), W.Sharp b →
    ∀ x : W.E ((Tree.node (.node s .leaf) .leaf).sys W), x ∈ W.Ω _ →
    W.condL (W.one _) (W.condR (W.one _) x) = b → W.condL (W.one _) x = b → Z.mid s .leaf .leaf x = x) :
    W.Unlinked := by
  -- add a separately prepared cell in `b`, exchange, and ignore it
  have right : ∀ (s : Tree) (b : W.V), W.Sharp b → ∀ x : W.E ((Tree.node s .leaf).sys W), x ∈ W.Ω _ →
      W.condL (W.one _) x = b → x = W.prod (W.condR (W.one _) x) b := by
    intro s b hb x hx hxb
    have m : W.condR (W.one _) (W.prod x b) = x := margL_prod x hb.1
    have e := h s b hb (W.prod x b) (W.prod_mem hx hb.1) ((congrArg _ m).trans hxb) (margR_prod hx b)
    have e := congrArg (W.condR (W.one _)) e
    exact m.symm.trans (e.symm.trans (Z.cond_mid_prod (s := s) (t := .leaf) (p := .leaf) (W.one _) x b))
  refine ⟨fun {R x b} hx hb h => ?_, fun {R x b} hx hb h => ?_⟩
  · obtain ⟨s, rfl⟩ := Z.groups.2 R
    have hx' : Z.com .leaf s x ∈ W.Ω _ := (Z.rel_mem _ _ _ _).2 hx
    have e : W.condL (W.one _) (Z.com .leaf s x) = b :=
      (Z.cond_comm s .leaf (W.one _) _).symm.trans ((congrArg _ (Z.com_com .leaf s x)).trans h)
    refine ⟨_, W.condR_one_mem hx', ?_⟩
    have e2 := congrArg (Z.com s .leaf) (right s b hb _ hx' e)
    exact (Z.com_com .leaf s x).symm.trans (e2.trans (Z.com_prod _ _))
  · obtain ⟨s, rfl⟩ := Z.groups.2 R
    exact ⟨_, W.condR_one_mem hx, right s b hb x hx h⟩

/-- **Linked to nothing, or exchangeable: the same condition.** -/
theorem unlinked_iff_exchange : W.Unlinked ↔ Exchange W Z := by
  refine ⟨fun hU => ⟨fun s b hb x hx h1 h2 => ?_, fun b hb x hx h1 h2 => ?_⟩, fun h => unlinked_of_exchange Z h.rest⟩
  · obtain ⟨y, hy, rfl⟩ := hU.right hx hb h2
    have h1 : W.condL (W.one _) y = b := (congrArg _ (margL_prod y hb.1)).symm.trans h1
    obtain ⟨y, hy, rfl⟩ := hU.right hy hb h1
    exact Z.mid_prod (s := s) (t := .leaf) (p := .leaf) y b b
  · obtain ⟨y, hy, rfl⟩ := hU.right hx hb h2
    obtain rfl : y = b := (margL_prod y hb.1).symm.trans h1
    exact Z.com_prod _ _
end

/-- **Flat pieces are almost points.** A cell is in `x` or in `y`, and the rest in `a` or in `a'`. Exchange the
cell for a fresh one in `½(x + y)`; the rest stays as it is. If product readings show at most `ε` of this, and
`e` tells `a` from `a'` up to `ε`, then no reading of the cell tells `x` from `y` by more than `4ε/(1 - 2ε)`. -/
theorem flat_bound {s t : W.Sys} {x y : W.E s} {a a' : W.E t} (hx : x ∈ W.Ω s) (hy : y ∈ W.Ω s) {ε : ℝ}
    (hε : ε < 1 / 2) (e : W.Read t) (yes : 1 - ε ≤ W.val e a) (no : W.val e a' ≤ ε) (f : W.Read s)
    (h : |W.val (W.joint f e) ((1/2 : ℝ) • W.prod x a + (1/2 : ℝ) • W.prod y a') -
        W.val (W.joint f e) (W.prod ((1/2 : ℝ) • x + (1/2 : ℝ) • y)
          (W.condL (W.one _) ((1/2 : ℝ) • W.prod x a + (1/2 : ℝ) • W.prod y a')))| ≤ ε) :
    |W.val f x - W.val f y| ≤ 4 * ε / (1 - 2 * ε) := by
  have d : W.val (W.joint f e) ((1/2 : ℝ) • W.prod x a + (1/2 : ℝ) • W.prod y a') -
        W.val (W.joint f e) (W.prod ((1/2 : ℝ) • x + (1/2 : ℝ) • y)
          (W.condL (W.one _) ((1/2 : ℝ) • W.prod x a + (1/2 : ℝ) • W.prod y a'))) =
      1/4 * ((W.val f x - W.val f y) * (W.val e a - W.val e a')) := by
    rw [W.val_joint, W.val_joint, W.condR_prod]
    simp only [map_add, map_smul, W.condR_prod, W.condL_prod, W.val_one, W.Ω_unit hx, W.Ω_unit hy, smul_eq_mul, one_smul]
    ring
  rw [d, abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 1/4)] at h
  have h1 : 1 - 2 * ε ≤ |W.val e a - W.val e a'| := (by linarith : _ ≤ W.val e a - W.val e a').trans (le_abs_self _)
  rw [le_div_iff₀ (by linarith)]
  nlinarith [mul_le_mul_of_nonneg_left h1 (abs_nonneg (W.val f x - W.val f y))]
end World
end OIBridge.Cells
#print axioms OIBridge.Cells.World.unlinked_iff_exchange
#print axioms OIBridge.Cells.World.flat_bound
