import OIBridge.CellsFacts

/-! # Two facts that experiments can show: definitions

* `Labels`: the cells of a group can be listed and bracketed in any order.
* `Coherent`: a contact acts on its two cells and leaves everything else alone, also when several
  other cells are present (principle 5 for groups of cells).
* `Rec X Z a`: a contact that records the question of `a` perfectly from ONE sharp start and can be
  undone, also when linked. No start without a record is assumed.
* `StrongLink` (fact 1): one such contact, applied to a fresh sharp cell and its perfect start, gives
  single-cell statistics that no mixture of separately prepared cells gives.
* `ThreeEven` (fact 2): three sharp questions; a certain answer to one leaves the others at 50:50, up
  to an error below one quarter.
* `CountAlike` (the two rules): whatever can be done to a group is made of contacts that can be undone,
  of changes of single cells and of fresh cells; states that no single-cell reading ever tells apart,
  whatever is done first, are the same. -/
namespace OIBridge.Cells
namespace World
variable {W : World}

/-- the single cells of a group -/
@[reducible] def Tree.L : Tree → Type
  | .leaf => Unit
  | .node s t => s.L ⊕ t.L

/-- one chosen reading on every single cell -/
def Tree.fam (W : World) : (t : Tree) → (t.L → W.Read W.cell) → W.Read (t.sys W)
  | .leaf, r => r ()
  | .node s t, r => W.joint (s.fam W fun i => r (.inl i)) (t.fam W fun i => r (.inr i))

/-- a pair of cells -/
abbrev Tree.two : Tree := .node .leaf .leaf

/-- The cells of a group can be listed and bracketed in any order: a convention about description. The
systems of the frame are the groups of cells themselves (`groups`). -/
structure Labels (W : World) where
  groups : Function.Bijective (Tree.sys W)
  rel : ∀ s t : Tree, (s.L ≃ t.L) → W.E (s.sys W) ≃ₗ[ℝ] W.E (t.sys W)
  rel_refl : ∀ s x, rel s s (Equiv.refl _) x = x
  rel_trans : ∀ s t p σ τ x, rel t p τ (rel s t σ x) = rel s p (σ.trans τ) x
  rel_mem : ∀ s t σ x, rel s t σ x ∈ W.Ω _ ↔ x ∈ W.Ω _
  /-- separately prepared parts -/
  rel_prod : ∀ s t s' t' (σ : s.L ≃ s'.L) (τ : t.L ≃ t'.L) x y,
    rel (.node s t) (.node s' t') (Equiv.sumCongr σ τ) (W.prod x y) = W.prod (rel s s' σ x) (rel t t' τ y)
  rel_comm : ∀ (s t : Tree) (x : W.E (s.sys W)) (y : W.E (t.sys W)),
    rel (.node s t) (.node t s) (Equiv.sumComm _ _) (W.prod x y) = W.prod y x
  rel_assoc : ∀ (s t p : Tree) (x : W.E (s.sys W)) (y : W.E (t.sys W)) (z : W.E (p.sys W)),
    rel (.node (.node s t) p) (.node s (.node t p)) (Equiv.sumAssoc _ _ _) (W.prod (W.prod x y) z) =
      W.prod x (W.prod y z)
  /-- readings on one part, relabelling of both -/
  fam_rel : ∀ s t s' t' (σ : s.L ≃ s'.L) (τ : t.L ≃ t'.L) (r : t'.L → W.Read W.cell) z,
    W.condR (t'.fam W r) (rel (.node s t) (.node s' t') (Equiv.sumCongr σ τ) z) =
      rel s s' σ (W.condR (t.fam W fun i => r (τ i)) z)
  one_rel : ∀ s t s' t' (σ : s.L ≃ s'.L) (τ : t.L ≃ t'.L) z,
    W.condR (W.one (t'.sys W)) (rel (.node s t) (.node s' t') (Equiv.sumCongr σ τ) z) =
      rel s s' σ (W.condR (W.one (t.sys W)) z)
  cond_comm : ∀ (s t : Tree) (r : W.Read (s.sys W)) (z : W.E (W.comp (s.sys W) (t.sys W))),
    W.condR r (rel (.node s t) (.node t s) (Equiv.sumComm _ _) z) = W.condL r z
  cond_assoc : ∀ (s t p : Tree) (r : W.Read (t.sys W)) (q : W.Read (p.sys W))
    (z : W.E (W.comp (W.comp (s.sys W) (t.sys W)) (p.sys W))),
    W.condR (W.joint r q) (rel (.node (.node s t) p) (.node s (.node t p)) (Equiv.sumAssoc _ _ _) z) =
      W.condR r (W.condR q z)
  one_assoc : ∀ (s t p : Tree) (z : W.E (W.comp (W.comp (s.sys W) (t.sys W)) (p.sys W))),
    W.condR (W.one (W.comp (t.sys W) (p.sys W)))
        (rel (.node (.node s t) p) (.node s (.node t p)) (Equiv.sumAssoc _ _ _) z) =
      W.condR (W.one (t.sys W)) (W.condR (W.one (p.sys W)) z)
  /-- single-cell readings under any relabelling -/
  rel_val : ∀ s t (σ : s.L ≃ t.L) (r : t.L → W.Read W.cell) x,
    W.val (t.fam W r) (rel s t σ x) = W.val (s.fam W fun i => r (σ i)) x
  /-- the exchange `mid` of the frame is a relabelling -/
  rel_mid : ∀ (s t p : Tree) (z : W.E (W.comp (W.comp (s.sys W) (t.sys W)) (p.sys W))),
    rel (.node (.node s t) p) (.node (.node s p) t)
      ((Equiv.sumAssoc _ _ _).trans (((Equiv.refl _).sumCongr (Equiv.sumComm _ _)).trans
        (Equiv.sumAssoc _ _ _).symm)) z = W.mid z

variable (Z : W.Labels)

/-- `z`, a pair beside `s` and `t`, seen as (pair and `s`) beside `t` -/
def Labels.out (s t : Tree) (z : W.E (W.comp (W.comp W.cell W.cell) (W.comp (s.sys W) (t.sys W)))) :
    W.E (W.comp (W.comp (W.comp W.cell W.cell) (s.sys W)) (t.sys W)) :=
  Z.rel (.node .two (.node s t)) (.node (.node .two s) t) (Equiv.sumAssoc _ _ _).symm z

/-- **Principle 5 for groups.** The contact acts on its two cells only: relabelling the others makes no
difference, and given any result on some of the others it acts on the rest as if those were absent. -/
structure Coherent (G : W.Contact) : Prop where
  move : ∀ (s t : Tree) (τ : s.L ≃ t.L) z,
    G.ext (t.sys W) (Z.rel (.node .two s) (.node .two t) (Equiv.sumCongr (Equiv.refl _) τ) z) =
      Z.rel (.node .two s) (.node .two t) (Equiv.sumCongr (Equiv.refl _) τ) (G.ext (s.sys W) z)
  part : ∀ (s t : Tree) (r : W.Read (t.sys W)), W.Local r → ∀ z,
    W.condR r (Z.out s t (G.ext (W.comp (s.sys W) (t.sys W)) z)) =
      G.ext (s.sys W) (W.condR r (Z.out s t z))

/-- A record of the question of `a` that can be undone; no blank start is assumed. -/
structure Rec (X : W.Exact) (a : W.V) extends Plain X a where
  coh : Coherent Z toContact

/-- **Fact 1, strong links.** -/
def StrongLink (X : W.Exact) : Prop :=
  ∃ a, W.Sharp a ∧ ∃ G : Rec Z X a, ∃ x, W.Sharp x ∧
    ¬ ∃ m ∈ convexHull ℝ {z : W.P | ∃ p ∈ W.K, ∃ q ∈ W.K, z = W.prod p q},
      ∀ e f : W.Read W.cell, W.val (W.joint e f) (G.g (W.prod x G.r)) = W.val (W.joint e f) m

/-- **Fact 2, three balanced questions**, with room for errors below one quarter. -/
def ThreeEven (X : W.Exact) : Prop :=
  ∃ a : Fin 3 → W.V, (∀ i, W.Sharp (a i)) ∧ ∀ i j, i ≠ j → |W.val (X.e (a i)) (a j) - 1 / 2| < 1 / 4

/-- a change of one cell, also when it is linked -/
structure Change (W : World) where
  g : Module.End ℝ W.V
  ext : ∀ R, Module.End ℝ (W.E (W.comp W.cell R))
  g_mem : ∀ x ∈ W.K, g x ∈ W.K
  ext_mem : ∀ R, ∀ x ∈ W.Ω _, ext R x ∈ W.Ω _
  natural : ∀ R (r : W.Read R), W.Local r → ∀ z, W.condR r (ext R z) = g (W.condR r z)

/-- **Rule 1.** Everything that can be done to a group of cells: relabelling, contacts (all of them can be
undone: `Contact` is a one-to-one law whose inverse is a law), changes of one cell, adding a fresh cell,
one after the other. -/
inductive Doing (W : World) (Z : W.Labels) : ∀ s t : Tree, (W.E (s.sys W) →ₗ[ℝ] W.E (t.sys W)) → Prop
  | rel (s t σ) : Doing W Z s t (Z.rel s t σ).toLinearMap
  | pair (G : W.Contact) : Coherent Z G → Doing W Z .two .two G.g.toLinearMap
  | contact (G : W.Contact) (s) : Coherent Z G →
      Doing W Z (.node .two s) (.node .two s) (G.ext (s.sys W)).toLinearMap
  | cell (C : W.Change) : Doing W Z .leaf .leaf C.g
  | change (C : W.Change) (s) : Doing W Z (.node .leaf s) (.node .leaf s) (C.ext (s.sys W))
  | fresh (s) (y : W.V) : y ∈ W.K → Doing W Z s (.node s .leaf) ((W.prod (s := s.sys W) (t := W.cell)).flip y)
  | comp {s t p F F'} : Doing W Z s t F → Doing W Z t p F' → Doing W Z s p (F' ∘ₗ F)

/-- **Rule 2.** States that no single-cell reading ever tells apart, whatever is done first, count as the
same. -/
def CountAlike (W : World) (Z : W.Labels) : Prop :=
  ∀ (s : Tree), ∀ x ∈ W.Ω (s.sys W), ∀ y ∈ W.Ω (s.sys W),
    (∀ (t : Tree) (F : W.E (s.sys W) →ₗ[ℝ] W.E (t.sys W)), Doing W Z s t F →
      ∀ r : t.L → W.Read W.cell, W.val (t.fam W r) (F x) = W.val (t.fam W r) (F y)) → x = y

/-- principle 4, for whichever records with a blank start are used -/
def NoCovert (X : W.Exact) : Prop := ∀ (G : ∀ {a}, W.Sharp a → Record X a),
  (∀ {a} (h : W.Sharp a), Coherent Z (G h).toContact) →
  ∀ L : List {a // W.Sharp a}, (L.map fun a => (G a.2).turn).prod = 1 →
    ∀ R, (L.map fun a => (G a.2).turnR R).prod = 1

/-- The common ground: exact questions, a sharp cell is linked to nothing, and a record that can be undone
for every sharp question (principle 5 is part of it). -/
structure Common (W : World) (Z : W.Labels) where
  X : W.Exact
  unlinked : W.Unlinked
  G : ∀ {a}, W.Sharp a → Rec Z X a

end World
end OIBridge.Cells

/-! # Listing and bracketing the cells of a group gives the older entry `Regroup` -/
namespace OIBridge.Cells
namespace World
variable {W : World} (Z : W.Labels)
include Z

/-- brackets can be moved for all systems, since every system is a group of cells -/
theorem Labels.assoc_ex (s t p : W.Sys) :
    ∃ A : W.E (W.comp (W.comp s t) p) ≃ₗ[ℝ] W.E (W.comp s (W.comp t p)), (∀ z, A z ∈ W.Ω _ ↔ z ∈ W.Ω _) ∧
      ∀ (r : W.Read t) (q : W.Read p) z, W.condR (W.joint r q) (A z) = W.condR r (W.condR q z) := by
  obtain ⟨s, rfl⟩ := Z.groups.2 s
  obtain ⟨t, rfl⟩ := Z.groups.2 t
  obtain ⟨p, rfl⟩ := Z.groups.2 p
  exact ⟨Z.rel (.node (.node s t) p) (.node s (.node t p)) (Equiv.sumAssoc _ _ _), Z.rel_mem (.node (.node s t) p) (.node s (.node t p)) _,
    Z.cond_assoc s t p⟩

omit Z in
/-- a system with one reading for every choice of `n + 1` readings of a cell -/
abbrev Listed (W : World) (n : ℕ) : Type := Σ s : W.Sys, (Fin (n + 1) → W.Read W.cell) → W.Read s

omit Z in
/-- one more cell in front -/
def frontE {L : Type} {n : ℕ} (e : L ≃ Fin (n + 1)) : Unit ⊕ L ≃ Fin (n + 1 + 1) where
  toFun := Sum.elim (fun _ => 0) fun i => (e i).succ
  invFun := Fin.cases (.inl ()) fun i => .inr (e.symm i)
  left_inv := by rintro (_ | i) <;> simp
  right_inv i := by refine Fin.cases ?_ (fun i => ?_) i <;> simp

omit Z in
/-- a row of cells is a group, with its cells numbered as in `jr` -/
theorem row_ex (W : World) : ∀ n, ∃ (t : Tree) (e : t.L ≃ Fin (n + 1)),
    (⟨t.sys W, fun r => t.fam W fun i => r (e i)⟩ : Listed W n) = ⟨W.chain n, W.jr n⟩
  | 0 => ⟨.leaf, (Equiv.ofUnique Unit (Fin 1)), Sigma.ext rfl (heq_of_eq (funext fun r =>
      congrArg r (Subsingleton.elim (α := Fin 1) _ _)))⟩
  | n + 1 => by
    obtain ⟨t, e, h⟩ := row_ex W n
    exact ⟨.node .leaf t, frontE e, congrArg (fun p : Listed W n =>
      (⟨W.comp W.cell p.1, fun r => W.joint (r 0) (p.2 fun i => r i.succ)⟩ : Listed W (n + 1))) h⟩

/-- the cells of a row can be listed in any order -/
theorem Labels.order_ex (n : ℕ) : ∃ L : Equiv.Perm (Fin (n + 1)) → W.E (W.chain n) ≃ₗ[ℝ] W.E (W.chain n),
    (∀ σ x, L σ x ∈ W.Ω _ ↔ x ∈ W.Ω _) ∧
      ∀ σ r x, W.val (W.jr n r) (L σ x) = W.val (W.jr n fun i => r (σ i)) x := by
  obtain ⟨t, e, h⟩ := row_ex W n
  have key : ∃ L : Equiv.Perm (Fin (n + 1)) → W.E (t.sys W) ≃ₗ[ℝ] W.E (t.sys W),
      (∀ σ x, L σ x ∈ W.Ω _ ↔ x ∈ W.Ω _) ∧ ∀ σ (r : Fin (n + 1) → W.Read W.cell) x,
        W.val (t.fam W fun i => r (e i)) (L σ x) = W.val (t.fam W fun i => r (σ (e i))) x :=
    ⟨fun σ => Z.rel t t ((e.trans σ).trans e.symm), fun σ x => Z.rel_mem _ _ _ x, fun σ r x => by
      rw [Z.rel_val]; simp⟩
  exact Eq.rec (motive := fun (p : Listed W n) _ => ∃ L : Equiv.Perm (Fin (n + 1)) → W.E p.1 ≃ₗ[ℝ] W.E p.1,
    (∀ σ x, L σ x ∈ W.Ω _ ↔ x ∈ W.Ω _) ∧ ∀ σ (r : Fin (n + 1) → W.Read W.cell) x,
      W.val (p.2 r) (L σ x) = W.val (p.2 fun i => r (σ i)) x) key h

/-- **Labels give the older entry.** -/
noncomputable def Labels.regroup : W.Regroup where
  assoc {s t p} := (Z.assoc_ex s t p).choose
  assoc_mem {s t p} := (Z.assoc_ex s t p).choose_spec.1
  assoc_cond {s t p} := (Z.assoc_ex s t p).choose_spec.2
  relabel n := (Z.order_ex n).choose
  relabel_mem n := (Z.order_ex n).choose_spec.1
  relabel_val n := (Z.order_ex n).choose_spec.2

theorem Labels.onlyCells : W.OnlyCells := Z.groups.2

end World
end OIBridge.Cells
