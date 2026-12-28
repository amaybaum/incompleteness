import OIBridge.CellsOne
import Mathlib.Analysis.Normed.Group.Quotient

/-! # What single-cell readings show, seen as a world of its own

A state of a group of cells may contain hidden numbers: numbers that no joint reading of single cells shows.
`Seen Z X` is the world whose states are the tables of all joint single-cell readings, that is, the states
with the hidden numbers forgotten. No rule says that hidden numbers count as nothing; they are left out
because the statement concerns what is seen. -/
namespace OIBridge.Cells
namespace World
open Module Count
variable {W : World}

section
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys

/-- the hidden numbers of a group -/
def HS (W : World) (t : Tree) : Submodule ℝ (W.E (t.sys W)) where
  carrier := {x | Hid W t x}
  add_mem' h k r := by rw [map_add, h r, k r, add_zero]
  zero_mem' r := map_zero _
  smul_mem' c x h r := by rw [map_smul, h r, smul_zero]

theorem u_condR {s t} (x : W.E (W.comp s t)) : W.u s (W.condR (W.one t) x) = W.u _ x := by
  have h : W.u s ∘ₗ W.condR (W.one t) = W.u (W.comp s t) := by
    refine LinearMap.ext_on (W.Ω_span _) fun y hy => ?_
    rw [LinearMap.comp_apply, W.Ω_unit (W.condR_one_mem hy), W.Ω_unit hy]
  exact LinearMap.congr_fun h x

theorem u_condL {s t} (x : W.E (W.comp s t)) : W.u t (W.condL (W.one s) x) = W.u _ x := by
  have h : W.u t ∘ₗ W.condL (W.one s) = W.u (W.comp s t) := by
    refine LinearMap.ext_on (W.Ω_span _) fun y hy => ?_
    rw [LinearMap.comp_apply, W.Ω_unit (W.condL_one_mem hy), W.Ω_unit hy]
  exact LinearMap.congr_fun h x

/-- ignoring a group is a table entry -/
theorem fam_one : ∀ (t : Tree) (x : W.E (t.sys W)), W.val (t.fam W fun _ => W.one _) x = W.u _ x
  | .leaf, x => by change W.val (W.one _) x = _; rw [W.val_one]
  | .node s t, x => by
    refine (val_node s t _ x).trans ((fam_one s _).trans ?_)
    rw [← W.val_one, ← W.val_joint', fam_one t, u_condL]

theorem hid_condL {s t : Tree} {x : W.E (W.comp (s.sys W) (t.sys W))} (h : Hid W (.node s t) x)
    (r : s.L → W.Read W.cell) : Hid W t (W.condL (s.fam W r) x) := fun e => by
  have := h (Sum.elim r e)
  rwa [val_node, ← W.val_joint'] at this

theorem hid_of_cond {s t : Tree} {x : W.E (W.comp (s.sys W) (t.sys W))}
    (h : ∀ r : t.L → W.Read W.cell, Hid W s (W.condR (t.fam W r) x)) : Hid W (.node s t) x := fun r => by
  rw [val_node]; exact h _ _

/-- a reading that takes no notice of hidden numbers -/
structure Fair (W : World) (t : Tree) (r : W.Read (t.sys W)) : Prop where
  val : ∀ x, Hid W t x → W.val r x = 0
  right : ∀ s x, Hid W (.node s t) x → Hid W s (W.condR r x)
  left : ∀ s x, Hid W (.node t s) x → Hid W s (W.condL r x)

theorem Fair.one (t : Tree) : Fair W t (W.one _) where
  val x h := by rw [W.val_one, ← fam_one]; exact h _
  right s x h e := by
    rw [← W.val_joint', W.val_one, ← fam_one, W.val_joint']; exact hid_cond h _ e
  left s x h e := by
    rw [W.val_joint', W.val_one, ← fam_one]; exact hid_cond h e _

theorem Fair.compl {t : Tree} {r : W.Read (t.sys W)} (h : Fair W t r) : Fair W t (W.compl r) where
  val x hx := by rw [W.val_compl, LinearMap.sub_apply, h.val x hx, ← W.val_one, (Fair.one t).val x hx, sub_zero]
  right s x hx := by rw [W.condR_compl]; exact (HS W s).sub_mem ((Fair.one t).right s x hx) (h.right s x hx)
  left s x hx := by rw [W.condL_compl]; exact (HS W s).sub_mem ((Fair.one t).left s x hx) (h.left s x hx)

theorem Fair.joint {s t : Tree} {e : W.Read (s.sys W)} {r : W.Read (t.sys W)} (h : Fair W s e) (k : Fair W t r) :
    Fair W (.node s t) (W.joint e r) where
  val x hx := by rw [W.val_joint]; exact h.val _ (k.right s x hx)
  right p x hx f := by
    rw [← W.val_joint', W.val_joint]; exact h.val _ (k.right s _ (hid_condL hx f))
  left p x hx f := by
    rw [W.val_joint', W.val_joint]; exact h.val _ (k.right s _ (hid_cond hx f))

theorem Fair.cell (r : W.Read W.cell) : Fair W .leaf r where
  val x h := h fun _ => r
  right s x h := hid_cond (t := .leaf) h fun _ => r
  left s x h := hid_condL (s := .leaf) h fun _ => r

theorem hid_mid {s t p : Tree} {x : W.E (W.comp (W.comp (s.sys W) (t.sys W)) (p.sys W))}
    (h : Hid W (.node (.node s t) p) x) : Hid W (.node (.node s p) t) (W.mid x) :=
  hid_of_cond fun r => hid_of_cond fun q => by
    rw [W.mid_cond]; exact hid_cond (hid_cond h q) r

instance (t : Tree) : IsClosed (HS W t : Set (W.E (t.sys W))) := (HS W t).closed_of_finiteDimensional

/-- a table -/
abbrev Tab (W : World) (t : Tree) : Type := W.E (t.sys W) ⧸ HS W t
/-- the table of a state -/
abbrev tb (W : World) (t : Tree) : W.E (t.sys W) →ₗ[ℝ] Tab W t := (HS W t).mkQ

theorem tb_surj (t : Tree) : Function.Surjective (tb W t) := (HS W t).mkQ_surjective

noncomputable def sval {t : Tree} (r : {r : W.Read (t.sys W) // Fair W t r}) : Tab W t →ₗ[ℝ] ℝ :=
  (HS W t).liftQ (W.val r.1) fun x h => r.2.val x h
noncomputable def sR {s t : Tree} (r : {r : W.Read (t.sys W) // Fair W t r}) : Tab W (.node s t) →ₗ[ℝ] Tab W s :=
  (HS W (.node s t)).mapQ (HS W s) (W.condR r.1) fun x h => r.2.right s x h
noncomputable def sL {s t : Tree} (r : {r : W.Read (s.sys W) // Fair W s r}) : Tab W (.node s t) →ₗ[ℝ] Tab W t :=
  (HS W (.node s t)).mapQ (HS W t) (W.condL r.1) fun x h => r.2.left t x h

theorem hid_prod_l {s t : Tree} {x : W.E (s.sys W)} (h : Hid W s x) (y : W.E (t.sys W)) :
    Hid W (.node s t) (W.prod x y) := hid_of_cond fun r => by
  rw [W.condR_prod]; exact (HS W s).smul_mem _ h
theorem hid_prod_r {s t : Tree} (x : W.E (s.sys W)) {y : W.E (t.sys W)} (h : Hid W t y) :
    Hid W (.node s t) (W.prod x y) := hid_of_cond fun r => by
  rw [W.condR_prod, h r, zero_smul]; exact (HS W s).zero_mem

noncomputable def sprod {s t : Tree} : Tab W s →ₗ[ℝ] Tab W t →ₗ[ℝ] Tab W (.node s t) :=
  (HS W s).liftQ
    ((HS W t).liftQ ((W.prod (s := s.sys W) (t := t.sys W)).compr₂ (tb W (.node s t))).flip fun y h =>
      LinearMap.ext fun x => (Submodule.Quotient.mk_eq_zero _).2 (hid_prod_r x h)).flip
    fun x h => LinearMap.ext fun y => by
      obtain ⟨y, rfl⟩ := tb_surj t y
      exact (Submodule.Quotient.mk_eq_zero _).2 (hid_prod_l h y)

/-- a law of states that respects hidden numbers in both directions gives a law of tables -/
noncomputable def dq {s t : Tree} (L : W.E (s.sys W) ≃ₗ[ℝ] W.E (t.sys W)) (h : ∀ x, Hid W t (L x) ↔ Hid W s x) :
    Tab W s ≃ₗ[ℝ] Tab W t :=
  Submodule.Quotient.equiv (HS W s) (HS W t) L (by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩; exact (h x).2 hx
    · intro hy
      refine ⟨L.symm y, (h _).1 ?_, L.apply_symm_apply y⟩
      rw [L.apply_symm_apply]; exact hy)

theorem dq_mem {s t : Tree} {L : W.E (s.sys W) ≃ₗ[ℝ] W.E (t.sys W)} {h : ∀ x, Hid W t (L x) ↔ Hid W s x}
    (hm : ∀ x, L x ∈ W.Ω _ ↔ x ∈ W.Ω _) (x : Tab W s) :
    dq L h x ∈ tb W t '' W.Ω (t.sys W) ↔ x ∈ tb W s '' W.Ω (s.sys W) := by
  constructor
  · rintro ⟨y, hy, e⟩
    refine ⟨L.symm y, (hm _).1 (by rw [L.apply_symm_apply]; exact hy), (dq L h).injective ?_⟩
    refine Eq.trans ?_ e
    exact congrArg (tb W t) (L.apply_symm_apply y)
  · rintro ⟨y, hy, rfl⟩
    exact ⟨L y, (hm y).2 hy, rfl⟩

theorem hid_mid_iff {s t p : Tree} (x : W.E (W.comp (W.comp (s.sys W) (t.sys W)) (p.sys W))) :
    Hid W (.node (.node s p) t) (W.mid x) ↔ Hid W (.node (.node s t) p) x :=
  ⟨fun h => hid_of_cond fun r => hid_of_cond fun q => by
    rw [← W.mid_cond]; exact hid_cond (hid_cond h q) r, hid_mid⟩

noncomputable def smid {s t p : Tree} : Tab W (.node (.node s t) p) ≃ₗ[ℝ] Tab W (.node (.node s p) t) :=
  dq (s := .node (.node s t) p) (t := .node (.node s p) t)
    (W.mid (s := s.sys W) (t := t.sys W) (p := p.sys W)) hid_mid_iff

/-- **What is seen.** Groups of cells; a state is the table of all joint single-cell readings; readings are
those that take no notice of hidden numbers. -/
noncomputable def Seen (W : World) : World where
  Sys := Tree
  cell := .leaf
  comp := .node
  E := Tab W
  normed t := Submodule.Quotient.normedAddCommGroup (HS W t)
  space t := Submodule.Quotient.normedSpace (HS W t) ℝ
  finite t := inferInstance
  u t := (HS W t).liftQ (W.u _) fun x h => by
    rw [LinearMap.mem_ker, ← fam_one t x]; exact h _
  Ω t := tb W t '' W.Ω (t.sys W)
  Ω_unit := by rintro t _ ⟨x, hx, rfl⟩; exact W.Ω_unit hx
  Ω_nonempty t := (W.Ω_nonempty _).image _
  Ω_convex t := (W.Ω_convex _).linear_image _
  Ω_compact t := (W.Ω_compact _).image (LinearMap.continuous_of_finiteDimensional (tb W t))
  Ω_span t := by
    rw [Submodule.span_image, W.Ω_span, Submodule.map_top]; exact Submodule.range_mkQ _
  prod := sprod
  prod_mem := by
    rintro s t _ _ ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
    exact ⟨W.prod x y, W.prod_mem hx hy, rfl⟩
  Read t := {r : W.Read (t.sys W) // Fair W t r}
  val := sval
  val_nonneg := by rintro t r _ ⟨x, hx, rfl⟩; exact W.val_nonneg r.1 hx
  one t := ⟨W.one _, .one t⟩
  val_one t := LinearMap.ext fun x => by
    obtain ⟨x, rfl⟩ := tb_surj t x
    exact LinearMap.congr_fun (W.val_one _) x
  compl r := ⟨W.compl r.1, r.2.compl⟩
  val_compl {t} r := LinearMap.ext fun x => by
    obtain ⟨x, rfl⟩ := tb_surj t x
    exact LinearMap.congr_fun (W.val_compl r.1) x
  condR := sR
  condL := sL
  condR_mem := by
    rintro s t r _ ⟨x, hx, rfl⟩
    obtain ⟨p, hp, y, hy, e⟩ := W.condR_mem r.1 hx
    exact ⟨p, hp, _, ⟨y, hy, rfl⟩, congrArg (tb W s) e⟩
  condL_mem := by
    rintro s t r _ ⟨x, hx, rfl⟩
    obtain ⟨p, hp, y, hy, e⟩ := W.condL_mem r.1 hx
    exact ⟨p, hp, _, ⟨y, hy, rfl⟩, congrArg (tb W t) e⟩
  condR_one_mem := by rintro s t _ ⟨x, hx, rfl⟩; exact ⟨_, W.condR_one_mem hx, rfl⟩
  condL_one_mem := by rintro s t _ ⟨x, hx, rfl⟩; exact ⟨_, W.condL_one_mem hx, rfl⟩
  condR_compl {s t} r x := by
    obtain ⟨x, rfl⟩ := tb_surj _ x
    exact congrArg (tb W s) (W.condR_compl r.1 x)
  condL_compl {s t} r x := by
    obtain ⟨x, rfl⟩ := tb_surj _ x
    exact congrArg (tb W t) (W.condL_compl r.1 x)
  condR_prod {s t} r x y := by
    obtain ⟨x, rfl⟩ := tb_surj _ x
    obtain ⟨y, rfl⟩ := tb_surj _ y
    exact congrArg (tb W s) (W.condR_prod r.1 x y)
  condL_prod {s t} r x y := by
    obtain ⟨x, rfl⟩ := tb_surj _ x
    obtain ⟨y, rfl⟩ := tb_surj _ y
    exact congrArg (tb W t) (W.condL_prod r.1 x y)
  joint e r := ⟨W.joint e.1 r.1, e.2.joint r.2⟩
  val_joint e r x := by
    obtain ⟨x, rfl⟩ := tb_surj _ x
    exact W.val_joint e.1 r.1 x
  val_joint' e r x := by
    obtain ⟨x, rfl⟩ := tb_surj _ x
    exact W.val_joint' e.1 r.1 x
  mid := smid
  mid_mem {s t p} z := dq_mem (s := .node (.node s t) p) (t := .node (.node s p) t) W.mid_mem z
  mid_cond {s t p} r q z := by
    obtain ⟨z, rfl⟩ := tb_surj _ z
    exact congrArg (tb W s) (W.mid_cond r.1 q.1 z)
  mid_prod {s t p} r x y := by
    obtain ⟨x, rfl⟩ := tb_surj _ x
    obtain ⟨y, rfl⟩ := tb_surj _ y
    exact congrArg (tb W (.node s p)) (W.mid_prod r.1 x y)
  mid_marg {s t p} z := by
    obtain ⟨z, rfl⟩ := tb_surj _ z
    exact congrArg (tb W p) (W.mid_marg z)

/-! ### Joint single-cell readings of the seen world -/

theorem sfam : ∀ (t : Tree) (r : t.L → W.Read W.cell),
    ∃ h : Fair W t (t.fam W r), (Seen W).Local (s := t) ⟨t.fam W r, h⟩
  | .leaf, r => ⟨.cell _, .cell (W := Seen W) ⟨r (), .cell _⟩⟩
  | .node s t, r => by
    obtain ⟨h, h'⟩ := sfam s fun i => r (.inl i)
    obtain ⟨k, k'⟩ := sfam t fun i => r (.inr i)
    exact ⟨h.joint k, .joint (W := Seen W) (s := s) (t := t) ⟨_, h⟩ ⟨_, k⟩ h' k'⟩

theorem local_seen {t : (Seen W).Sys} {r : (Seen W).Read t} (h : (Seen W).Local r) :
    W.Local (Subtype.val (p := fun r => Fair W t r) r) := by
  induction h with
  | one s => exact .one _
  | cell r => exact .cell _
  | joint e r _ _ h k => exact .joint _ _ h k

theorem tb_eq {t : Tree} {x y : W.E (t.sys W)} :
    tb W t x = tb W t y ↔ ∀ r : t.L → W.Read W.cell, W.val (t.fam W r) x = W.val (t.fam W r) y := by
  refine (Submodule.Quotient.eq _).trans (forall_congr' fun r => ?_)
  rw [map_sub, sub_eq_zero]

/-- in the seen world joint single-cell readings find everything: by construction -/
theorem seen_notes : (Seen W).Notes := by
  intro s t x y h
  obtain ⟨x, rfl⟩ := tb_surj (W := W) (.node s t) x
  obtain ⟨y, rfl⟩ := tb_surj (W := W) (.node s t) y
  refine tb_eq.2 fun r => ?_
  obtain ⟨h1, h1'⟩ := sfam (W := W) s fun i => r (.inl i)
  obtain ⟨h2, h2'⟩ := sfam (W := W) t fun i => r (.inr i)
  exact h _ _ h1' h2'

/-- the cells of the seen world can be listed and bracketed in any order -/
theorem hid_rel (Z : W.Labels) (s t : Tree) (σ : s.L ≃ t.L) (x) : Hid W t (Z.rel s t σ x) ↔ Hid W s x := by
  refine ⟨fun h r => ?_, fun h r => (Z.rel_val s t σ r x).trans (h _)⟩
  have := h fun i => r (σ.symm i)
  rw [Z.rel_val] at this
  simpa using this

theorem seen_row (W : World) : ∀ n, ∃ e : Tree.L ((Seen W).chain n) ≃ Fin (n + 1), ∀ r : Fin (n + 1) → (Seen W).Read .leaf,
    ((Seen W).jr n r).1 = Tree.fam W ((Seen W).chain n) fun i => (r (e i)).1
  | 0 => ⟨Equiv.ofUnique Unit (Fin 1), fun r => congrArg (fun i => (r i).1) (Subsingleton.elim (α := Fin 1) _ _)⟩
  | n + 1 => by
    obtain ⟨e, h⟩ := seen_row W n
    exact ⟨frontE e, fun r => congrArg (W.joint (r 0).1) (h fun i => r i.succ)⟩

theorem seen_chain (W : World) : ∀ n, (⟨Tree.sys W ((Seen W).chain n), fun r => ((Seen W).jr n fun i => ⟨r i, .cell (r i)⟩).1⟩ : Listed W n) =
    ⟨W.chain n, W.jr n⟩
  | 0 => rfl
  | n + 1 => congrArg (fun p : Listed W n =>
      (⟨W.comp W.cell p.1, fun r => W.joint (r 0) (p.2 fun i => r i.succ)⟩ : Listed W (n + 1))) (seen_chain W n)

noncomputable def seen_regroup (Z : W.Labels) : (Seen W).Regroup where
  assoc {s t p} := dq (Z.rel (.node (.node s t) p) (.node s (.node t p)) (Equiv.sumAssoc _ _ _)) (hid_rel Z _ _ _)
  assoc_mem {s t p} z := dq_mem (s := .node (.node s t) p) (t := .node s (.node t p)) (Z.rel_mem _ _ _) z
  assoc_cond {s t p} r q z := by
    obtain ⟨z, rfl⟩ := tb_surj (W := W) (.node (.node s t) p) z
    exact congrArg (tb W s) (Z.cond_assoc s t p r.1 q.1 z)
  relabel n σ := dq (Z.rel _ _ (((seen_row W n).choose.trans σ).trans (seen_row W n).choose.symm)) (hid_rel Z _ _ _)
  relabel_mem n σ x := dq_mem (Z.rel_mem _ _ _) x
  relabel_val n σ r x := by
    obtain ⟨x, rfl⟩ := tb_surj (W := W) _ x
    have h := (seen_row W n).choose_spec
    change W.val ((Seen W).jr n r).1 (Z.rel _ _ _ x) = W.val ((Seen W).jr n fun i => r (σ i)).1 x
    refine (congrArg (fun q => W.val q _) (h r)).trans ((Z.rel_val _ _ _ _ x).trans
      (Eq.trans ?_ (congrArg (fun q => W.val q x) (h _)).symm))
    exact congrArg (fun q => W.val (Tree.fam W ((Seen W).chain n) q) x) (funext fun i => by simp)

/-! ### A cell has no hidden numbers -/

/-- a cell and its table -/
noncomputable def ce (X : W.Exact) : W.V ≃ₗ[ℝ] Tab W .leaf :=
  LinearEquiv.ofBijective (tb W .leaf) ⟨fun x y h => by
    refine sub_eq_zero.1 (cell_fixed X fun r => ?_)
    have := tb_eq.1 h fun _ => r
    rw [map_sub, sub_eq_zero]; exact this, tb_surj _⟩

theorem ce_symm (X : W.Exact) (x : W.V) : (ce X).symm (tb W .leaf x) = x := (ce X).symm_apply_apply x

theorem tb_inj (X : W.Exact) : Function.Injective (tb W .leaf) := (ce X).injective

noncomputable def ci (X : W.Exact) : W.V →ₗᵢ[ℝ] (Seen W).V where
  toLinearMap := tb W .leaf
  norm_map' x := by
    refine le_antisymm (Submodule.Quotient.norm_mk_le _ x) (not_lt.1 fun h => ?_)
    obtain ⟨m, e, hm⟩ := QuotientAddGroup.norm_lt_iff.1 h
    have : m = x := tb_inj X e
    rw [this] at hm; exact lt_irrefl _ hm

theorem seen_sharp (X : W.Exact) {a : W.V} : (Seen W).Sharp (tb W .leaf a) ↔ W.Sharp a := by
  have h := AffineIsometry.intrinsicFrontier_image (ci X).toAffineIsometry W.K
  have i : ∀ (S : Set W.V) (x : W.V), tb W .leaf x ∈ tb W .leaf '' S ↔ x ∈ S := fun S x => (tb_inj X).mem_set_image
  refine and_congr (i W.K a) ?_
  exact (iff_of_eq (congrArg (fun S => tb W .leaf a ∈ S) h)).trans (i _ a)

/-- exact questions stay exact -/
noncomputable def seenExact (X : W.Exact) : (Seen W).Exact where
  not_segment p q h := by
    obtain ⟨p, rfl⟩ := tb_surj (W := W) .leaf p
    obtain ⟨q, rfl⟩ := tb_surj (W := W) .leaf q
    refine X.not_segment p q ((tb_inj X).image_injective (Eq.trans h ?_))
    exact (image_segment ℝ (tb W .leaf).toAffineMap p q).symm
  c := tb W .leaf X.c
  e x := ⟨X.e ((ce X).symm x), .cell _⟩
  yes {a} ha := by
    obtain ⟨a, rfl⟩ := tb_surj (W := W) .leaf a
    change W.val (X.e ((ce X).symm (tb W .leaf a))) a = 1
    rw [ce_symm]; exact X.yes ((seen_sharp X).1 ha)
  yes_only {a} ha := by
    obtain ⟨a, rfl⟩ := tb_surj (W := W) .leaf a
    rintro _ ⟨x, hx, rfl⟩ h
    change W.val (X.e ((ce X).symm (tb W .leaf a))) x = 1 at h
    rw [ce_symm] at h; exact congrArg (tb W .leaf) (X.yes_only ((seen_sharp X).1 ha) x hx h)
  opp_sharp {a} ha := by
    obtain ⟨a, rfl⟩ := tb_surj (W := W) .leaf a
    exact (seen_sharp X).2 (X.opp_sharp ((seen_sharp X).1 ha))
  no {a} ha := by
    obtain ⟨a, rfl⟩ := tb_surj (W := W) .leaf a
    change W.val (X.e ((ce X).symm (tb W .leaf a))) ((2 : ℝ) • X.c - a) = 0
    rw [ce_symm]; exact X.no ((seen_sharp X).1 ha)
  no_only {a} ha := by
    obtain ⟨a, rfl⟩ := tb_surj (W := W) .leaf a
    rintro _ ⟨x, hx, rfl⟩ h
    change W.val (X.e ((ce X).symm (tb W .leaf a))) x = 0 at h
    rw [ce_symm] at h; exact congrArg (tb W .leaf) (X.no_only ((seen_sharp X).1 ha) x hx h)

/-! ### Contacts and records in the seen world -/

/-- a contact that respects hidden numbers of a pair respects those of the pair and any other group -/
theorem hid_ext {F : W.P →ₗ[ℝ] W.P} (R : Tree) {E : W.E ((Tree.node .two R).sys W) →ₗ[ℝ] W.E ((Tree.node .two R).sys W)}
    (nat : ∀ r : W.Read (R.sys W), W.Local r → ∀ z, W.condR r (E z) = F (W.condR r z))
    (hF : ∀ z, Pair.Hidden z → Pair.Hidden (F z)) (x) (h : Hid W (.node .two R) x) : Hid W (.node .two R) (E x) :=
  hid_of_cond (s := .two) (t := R) fun r => by
    rw [nat _ (fam_local R r)]
    exact hid_two.2 (hF _ (hid_two.1 (hid_cond (s := .two) h r)))

noncomputable def seenContact (G : W.Contact) (hp : ∀ z, Pair.Hidden z → Pair.Hidden (G.g z))
    (hp' : ∀ z, Pair.Hidden z → Pair.Hidden (G.g.symm z)) : (Seen W).Contact where
  g := dq (s := .two) (t := .two) G.g fun x =>
    ⟨fun h => hid_two.2 (by have := hp' _ (hid_two.1 h); rwa [G.g.symm_apply_apply] at this),
      fun h => hid_two.2 (hp _ (hid_two.1 h))⟩
  g_mem x := dq_mem (s := .two) (t := .two) G.g_mem x
  ext R := dq (s := .node .two R) (t := .node .two R) (G.ext (R.sys W)) fun x =>
    ⟨fun h => by
      have := hid_ext (F := G.g.symm.toLinearMap) R (E := (G.ext (R.sys W)).symm.toLinearMap) (fun r hr z => by
        refine (LinearEquiv.eq_symm_apply _).2 ?_
        refine (G.natural _ r hr _).symm.trans (congrArg _ ?_)
        exact (G.ext (R.sys W)).apply_symm_apply z) hp' _ h
      rwa [LinearEquiv.coe_coe, (G.ext (R.sys W)).symm_apply_apply] at this,
      hid_ext (F := G.g.toLinearMap) R (E := (G.ext (R.sys W)).toLinearMap) (G.natural (R.sys W)) hp x⟩
  ext_mem R x := dq_mem (s := .node .two R) (t := .node .two R) (G.ext_mem (R.sys W)) x
  natural R r hr z := by
    obtain ⟨z, rfl⟩ := tb_surj (W := W) (.node .two R) z
    exact congrArg (tb W .two) (G.natural _ r.1 (local_seen hr) z)

noncomputable def seenRecord {X : W.Exact} {a : W.V} (K : Record X a) (hp : ∀ z, Pair.Hidden z → Pair.Hidden (K.g z))
    (hp' : ∀ z, Pair.Hidden z → Pair.Hidden (K.g.symm z)) : Record (seenExact X) (tb W .leaf a) where
  toContact := seenContact K.toContact hp hp'
  keeps := by
    rintro _ ⟨x, hx, rfl⟩
    change W.val (X.e ((ce X).symm (tb W .leaf a))) (W.condR (W.one _) (K.g x)) =
      W.val (X.e ((ce X).symm (tb W .leaf a))) (W.condR (W.one _) x)
    rw [ce_symm]; exact K.keeps x hx
  r := tb W .leaf K.r
  r_sharp := (seen_sharp X).2 K.r_sharp
  f := ⟨K.f, .cell _⟩
  rec_yes := K.rec_yes
  rec_no := K.rec_no
  w := tb W .leaf K.w
  w_sharp := (seen_sharp X).2 K.w_sharp
  none := congrArg (tb W .leaf) K.none

/-! ### The theorem -/
open Matrix
open scoped ComplexOrder

/-- What "what is seen of the cells is `n` quantum bits" means: a matrix for each state of a row of `n + 1`
cells and one for each reading of a cell; two states have the same matrix exactly when all joint readings of
single cells agree on them; the matrices of the states are exactly the density matrices; joint readings of
single cells follow the trace rule; readings have matrices between `0` and `1`; the question of a sharp state
has the matrix of that state. Nothing is said about numbers that joint single-cell readings do not show. -/
def SeenBits (X : W.Exact) : Prop :=
  ∃ (ρ : ∀ n, W.E (W.chain n) →ₗ[ℝ] Matrix (Fin (n + 1) → Fin 2) (Fin (n + 1) → Fin 2) ℂ)
    (eff : W.Read W.cell → Matrix (Fin 2) (Fin 2) ℂ),
    (∀ n x y, ρ n x = ρ n y ↔ ∀ r, W.val (W.jr n r) x = W.val (W.jr n r) y) ∧
    (∀ n, ρ n '' W.Ω (W.chain n) = {D | D.PosSemidef ∧ D.trace = 1}) ∧
    (∀ n (r : Fin (n + 1) → W.Read W.cell) (x : W.E (W.chain n)),
      (W.val (W.jr n r) x : ℂ) = (ρ n x * ten fun i => eff (r i)).trace) ∧
    (∀ r, (eff r).PosSemidef ∧ (1 - eff r).PosSemidef) ∧
    ∀ a, W.Sharp a → (ten fun _ : Fin 1 => eff (X.e a)) = ρ 0 a

/-- one row -/
def RowBits (n : ℕ) (eff : W.Read W.cell → Matrix (Fin 2) (Fin 2) ℂ) (p : Listed W n)
    (ρ : W.E p.1 →ₗ[ℝ] Matrix (Fin (n + 1) → Fin 2) (Fin (n + 1) → Fin 2) ℂ) : Prop :=
  (∀ x y, ρ x = ρ y ↔ ∀ r, W.val (p.2 r) x = W.val (p.2 r) y) ∧
    ρ '' W.Ω p.1 = {D | D.PosSemidef ∧ D.trace = 1} ∧
    ∀ (r : Fin (n + 1) → W.Read W.cell) (x : W.E p.1), (W.val (p.2 r) x : ℂ) = (ρ x * ten fun i => eff (r i)).trace

theorem seenBits_of (X : W.Exact) (h : AreBits (seenExact X)) : SeenBits X := by
  obtain ⟨ρ, eff, inj, im, tr, btw, q⟩ := h
  let ef : W.Read W.cell → Matrix (Fin 2) (Fin 2) ℂ := fun r => eff ⟨r, .cell r⟩
  have base : ∀ n, RowBits n ef
      ⟨Tree.sys W ((Seen W).chain n), fun r => ((Seen W).jr n fun i => ⟨r i, .cell (r i)⟩).1⟩
      (ρ n ∘ₗ tb W ((Seen W).chain n)) := fun n => by
    refine ⟨fun x y => ?_, ?_, fun r x => tr n (fun i => ⟨r i, .cell (r i)⟩) (tb W _ x)⟩
    · refine ((inj n).eq_iff (a := tb W _ x) (b := tb W _ y)).trans (tb_eq.trans ?_)
      obtain ⟨e, he⟩ := seen_row W n
      constructor
      · intro h r
        have k := he fun i => ⟨r i, .cell (r i)⟩
        exact (congrArg (fun q => W.val q x) k).trans ((h _).trans (congrArg (fun q => W.val q y) k).symm)
      · intro h r
        have h1 := h fun i => r (e.symm i)
        have h2 := (congrArg (fun q => W.val q x) (he _)).symm.trans (h1.trans (congrArg (fun q => W.val q y) (he _)))
        simpa using h2
    · exact (Set.image_comp (ρ n) (tb W ((Seen W).chain n)) _).trans (im n)
  have key : ∀ n, ∃ R, RowBits n ef ⟨W.chain n, W.jr n⟩ R := fun n =>
    Eq.rec (motive := fun (p : Listed W n) _ => ∃ R, RowBits n ef p R) ⟨_, base n⟩ (seen_chain W n)
  choose R hR using fun n => key (n + 1)
  let R' : ∀ n, W.E (W.chain n) →ₗ[ℝ] Matrix (Fin (n + 1) → Fin 2) (Fin (n + 1) → Fin 2) ℂ
    | 0 => ρ 0 ∘ₗ tb W .leaf
    | n + 1 => R n
  have all : ∀ n, RowBits n ef ⟨W.chain n, W.jr n⟩ (R' n)
    | 0 => base 0
    | n + 1 => hR n
  refine ⟨R', ef, fun n => (all n).1, fun n => (all n).2.1, fun n => (all n).2.2, fun r => btw _, fun a ha => ?_⟩
  have := q (tb W .leaf a) ((seen_sharp X).2 ha)
  refine Eq.trans ?_ this
  exact congrArg (fun v => ten fun _ : Fin 1 => eff ⟨X.e v, .cell _⟩) (ce_symm X a).symm

/-- If joint single-cell readings do tell all states of a row apart, the older statement comes back. -/
theorem SeenBits.all {X : W.Exact} (h : SeenBits X)
    (N : ∀ n (x y : W.E (W.chain n)), (∀ r, W.val (W.jr n r) x = W.val (W.jr n r) y) → x = y) : AreBits X := by
  obtain ⟨ρ, eff, ag, rest⟩ := h
  exact ⟨ρ, eff, fun n x y h => N n x y ((ag n x y).1 h), rest⟩

/-- **What single-cell readings show is quantum bits.** Exact questions, sharp cells linked to nothing, a record
with a quiet start for every sharp question, three numbers per cell. No rule about hidden numbers. -/
theorem seen_bits (Z : W.Labels) (X : W.Exact) (hU : W.Unlinked) (G : ∀ {a}, W.Sharp a → Record X a)
    (h3 : finrank ℝ W.V0 = 3) : SeenBits X := by
  have G' : ∀ {a : (Seen W).V}, (Seen W).Sharp a → Nonempty (Record (seenExact X) a) := fun {a} ha => by
    obtain ⟨a, rfl⟩ := tb_surj (W := W) .leaf a
    let K := G ((seen_sharp X).1 ha)
    exact ⟨seenRecord K (fun z => Pair.contact_hidden Z X hU (fun ha => G ha) h3 K.g_mem)
      fun z => Pair.contact_hidden Z X hU (fun ha => G ha) h3 (h := K.g.symm)
        fun x => by rw [← K.g_mem, LinearEquiv.apply_symm_apply]⟩
  obtain ⟨P, e⟩ := Full.six ⟨seenExact X, fun ha => (G' ha).some, seen_notes.unlinked (seenExact X), seen_notes⟩
  have := six_principles P (seen_regroup Z)
  rw [e] at this
  exact seenBits_of X this

/-- **One question, one gradual record.** All of `OneQuestion.bits_of_one` but the two general rules: then all
that joint readings of single cells show of `n` cells is exactly `n` quantum bits. -/
theorem OneRecord.seen {Z : W.Labels} (O : OneRecord W Z) : ∃ X : W.Exact, X.e O.a = O.e ∧ SeenBits X := by
  obtain ⟨H, g, he, hg, ⟨γ⟩⟩ := O.ground_of_one
  exact ⟨H.X, he, seen_bits Z H.X H.unlinked (fun ha => (quiet_spreads H O.a_sharp g hg ha).choose)
    (three_of_gradual H O.a_sharp g hg γ)⟩

/-- The same from common ground, one strong link and three balanced questions. -/
theorem seen_of_two_facts {Z : W.Labels} (H : Common W Z) (hs : StrongLink Z H.X) (h3 : ThreeEven H.X) :
    SeenBits H.X :=
  seen_bits Z H.X H.unlinked (fun ha => (blank_everywhere H hs ha).choose) (three_numbers H hs h3)

end
end World
end OIBridge.Cells

#print axioms OIBridge.Cells.World.seen_bits
#print axioms OIBridge.Cells.World.OneRecord.seen
#print axioms OIBridge.Cells.World.seen_of_two_facts
