import OIBridge.CellsBallWorld

/-! # Undoing is needed

In the world of balls (`CellsBallWorld`) with `m ≥ 3` numbers every sharp question has a contact that keeps its
chances and records it perfectly from one start, links strongly, and lets a further law give back every state
of the cell, linked or not (`GivesBack`, `gives_back`). Exact questions, "a sharp cell is linked to nothing",
single-cell readings that find everything, procedures alike in company, and three balanced questions hold.
For `m ≥ 4` the cells are nevertheless not quantum bits, so not every sharp question has a perfect record
that can be undone (`undoing_is_needed`). What fails is a way back from every state of the pair: from the
known start `r` there is one. -/
namespace OIBridge.Cells
namespace World
open Module

/-- A law from `s` to `t` with its form beside every `R`. Undoing is NOT asked. `natural` holds for every
reading of `R`. -/
structure Act (W : World) (s t : W.Sys) where
  g : W.E s →ₗ[ℝ] W.E t
  g_mem : ∀ x ∈ W.Ω s, g x ∈ W.Ω t
  ext : ∀ R, W.E (W.comp s R) →ₗ[ℝ] W.E (W.comp t R)
  ext_mem : ∀ R, ∀ x ∈ W.Ω _, ext R x ∈ W.Ω _
  natural : ∀ R (r : W.Read R) z, W.condR r (ext R z) = g (W.condR r z)

/-- **Everything but undoing**: a perfect record of the question of `a` from the start `r`, with a strong link
for some sharp state, after which a further law gives the cell back. -/
structure GivesBack {W : World} (X : W.Exact) (a : W.V) where
  G : W.Act (W.comp W.cell W.cell) (W.comp W.cell W.cell)
  keeps : ∀ x ∈ W.Ω (W.comp W.cell W.cell),
    W.val (X.e a) (W.condR (W.one _) (G.g x)) = W.val (X.e a) (W.condR (W.one _) x)
  r : W.V
  r_sharp : W.Sharp r
  f : W.Read W.cell
  rec_yes : W.val f (W.condL (W.one _) (G.g (W.prod a r))) = 1
  rec_no : W.val f (W.condL (W.one _) (G.g (W.prod ((2 : ℝ) • X.c - a) r))) = 0
  /-- a strong link -/
  strong : ∃ x, W.Sharp x ∧ ¬ Looks (G.g (W.prod x r))
  /-- the cell comes back -/
  H : W.Act (W.comp W.cell W.cell) W.cell
  back : ∀ x, H.g (G.g (W.prod x r)) = x
  /-- but the contact can't be undone -/
  lost : ¬ Function.Injective G.g

/-- The cell comes back also when it is linked to any `R`. -/
theorem GivesBack.back_linked {W : World} (N : W.Notes) {X : W.Exact} {a : W.V} (B : GivesBack X a) (R)
    (z : W.E (W.comp W.cell R)) : B.H.ext R (B.G.ext R (W.mid (W.prod z B.r))) = z :=
  N _ _ _ _ fun e q _ _ => by
    rw [W.val_joint, W.val_joint, B.H.natural, B.G.natural, W.mid_prod, B.back]

/-- A quantum bit has at most four numbers. -/
theorem finrank_le_of_bits {W : World} {X : W.Exact} (h : AreBits X) : finrank ℝ W.V ≤ 4 := by
  obtain ⟨ρ, -, hi, him, -⟩ := h
  let ρ' : W.V →ₗ[ℝ] Matrix (Fin 1 → Fin 2) (Fin 1 → Fin 2) ℂ := ρ 0
  have hs : ∀ x : W.V, (ρ' x).conjTranspose = ρ' x := fun x => by
    have hx : x ∈ Submodule.span ℝ W.K := by rw [W.Ω_span]; trivial
    induction hx using Submodule.span_induction with
    | mem x hx => exact ((him 0).subset ⟨x, hx, rfl⟩ : _ ∧ _).1.1
    | zero => simp
    | add x y _ _ h h' => rw [map_add, Matrix.conjTranspose_add, h, h']
    | smul c x _ h => rw [map_smul, Matrix.conjTranspose_smul, h]; simp
  let p : Fin 1 → Fin 2 := fun _ => 0
  let q : Fin 1 → Fin 2 := fun _ => 1
  have all : ∀ i : Fin 1 → Fin 2, i = p ∨ i = q := by decide
  let Ψ : W.V →ₗ[ℝ] (Fin 4 → ℝ) :=
    { toFun := fun x => ![(ρ' x p p).re, (ρ' x q q).re, (ρ' x p q).re, (ρ' x p q).im]
      map_add' := fun x y => by ext i; fin_cases i <;> simp
      map_smul' := fun c x => by ext i; fin_cases i <;> simp }
  have hΨ : Function.Injective Ψ := by
    refine (injective_iff_map_eq_zero Ψ).2 fun x hx => ?_
    have h0 : (ρ' x p p).re = 0 := congrFun hx 0
    have h1 : (ρ' x q q).re = 0 := congrFun hx 1
    have h2 : (ρ' x p q).re = 0 := congrFun hx 2
    have h3 : (ρ' x p q).im = 0 := congrFun hx 3
    have st : ∀ i j, star (ρ' x j i) = ρ' x i j := fun i j => congrFun (congrFun (hs x) i) j
    have e3 : ρ' x p q = 0 := Complex.ext h2 h3
    have e4 : ρ' x q p = 0 := by rw [← st, e3, star_zero]
    have d : ∀ i, (ρ' x i i).re = 0 → ρ' x i i = 0 := fun i h => by
      have := congrArg Complex.im (st i i)
      refine Complex.ext h ?_
      change -(ρ' x i i).im = _ at this
      change _ = (0:ℝ); linarith
    refine hi 0 (Eq.trans (b := 0) ?_ (map_zero (ρ 0)).symm)
    change ρ' x = 0
    ext i j
    rcases all i with rfl | rfl <;> rcases all j with rfl | rfl
    exacts [d _ h0, e3, e4, d _ h1]
  simpa using LinearMap.finrank_le_finrank_of_injective hΨ
end World

namespace BallW
open World Module
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {m : ℕ}

/-! ### The cells can be listed in any order -/

instance sysF (t : (BW m).Sys) : Finite (Tree.L t) := tf t

/-- the system of a group is the group -/
noncomputable abbrev sy (m : ℕ) (t : Tree) : Tree := Tree.sys (BW m) t

noncomputable def bl (m : ℕ) : (t : Tree) → (sy m t).L ≃ t.L
  | .leaf => Equiv.refl Unit
  | .node s t => Equiv.sumCongr (bl m s) (bl m t)

/-- the places, when the cells are renamed -/
noncomputable def rl {s t : Tree} (σ : s.L ≃ t.L) : (sy m s).L ≃ (sy m t).L := (bl m s).trans (σ.trans (bl m t).symm)

theorem rl_eq {s t : Tree} (σ : s.L ≃ t.L) (e : (sy m s).L ≃ (sy m t).L)
    (h : ∀ l, bl m t (e l) = σ (bl m s l)) : rl σ = e :=
  Equiv.ext fun l => (bl m t).injective (by rw [h]; simp [rl])

theorem rl_refl (s : Tree) : rl (m := m) (Equiv.refl s.L) = Equiv.refl _ := rl_eq _ _ fun _ => rfl
theorem rl_trans {s t p : Tree} (σ : s.L ≃ t.L) (τ : t.L ≃ p.L) :
    (rl (m := m) σ).trans (rl τ) = rl (σ.trans τ) := (rl_eq _ _ fun i => by simp [rl]).symm
theorem rl_node {s t s' t' : Tree} (σ : s.L ≃ s'.L) (τ : t.L ≃ t'.L) :
    rl (m := m) (s := .node s t) (t := .node s' t') (Equiv.sumCongr σ τ) = Equiv.sumCongr (rl σ) (rl τ) := by
  refine rl_eq _ _ ?_
  rintro (l | l)
  · exact congrArg Sum.inl (by simp [rl] : bl m s' ((rl (m := m) σ) l) = σ (bl m s l))
  · exact congrArg Sum.inr (by simp [rl] : bl m t' ((rl (m := m) τ) l) = τ (bl m t l))
theorem rl_comm (s t : Tree) : rl (m := m) (s := .node s t) (t := .node t s) (Equiv.sumComm _ _) =
    Equiv.sumComm (sy m s).L (sy m t).L := by
  refine rl_eq _ _ ?_
  rintro (l | l) <;> rfl
theorem rl_assoc (s t p : Tree) : rl (m := m) (s := .node (.node s t) p) (t := .node s (.node t p))
    (Equiv.sumAssoc _ _ _) = Equiv.sumAssoc (sy m s).L (sy m t).L (sy m p).L := by
  refine rl_eq _ _ ?_
  rintro ((l | l) | l) <;> rfl
theorem rl_mid (s t p : Tree) : rl (m := m) (s := .node (.node s t) p) (t := .node (.node s p) t)
    ((Equiv.sumAssoc _ _ _).trans (((Equiv.refl _).sumCongr (Equiv.sumComm _ _)).trans (Equiv.sumAssoc _ _ _).symm)) =
    midE (sy m s).L (sy m t).L (sy m p).L := by
  refine rl_eq _ _ ?_
  rintro ((l | l) | l) <;> rfl

/-- the table of a reading -/
def tab {t : Tree} (r : Rd m t.L) : T m t.L := r.1

theorem fam_entry : ∀ (t : Tree) (r : t.L → Rd m Unit) (f : (sy m t).L → F m),
    tab (t := sy m t) (t.fam (BW m) r) f = pr fun l => (r l).1 fun _ => f ((bl m t).symm l)
  | .leaf, r, f => (pr_unit fun l => (r l).1 fun _ => f ((bl m .leaf).symm l)).symm
  | .node s t, r, f => by
    refine Eq.trans ?_ (pr_sum (ι := s.L) (κ := t.L) _).symm
    exact congrArg₂ (· * ·) (fam_entry s (fun i => r (.inl i)) fun i => f (.inl i))
      (fam_entry t (fun i => r (.inr i)) fun i => f (.inr i))

theorem fam_ren {s t : Tree} (σ : s.L ≃ t.L) (r : t.L → Rd m Unit) :
    ren (rl σ).symm (tab (t := sy m t) (t.fam (BW m) r)) = tab (t := sy m s) (s.fam (BW m) fun i => r (σ i)) := by
  funext f
  rw [ren_apply, fam_entry, fam_entry, ← pr_equiv σ]
  congr 1; funext l
  refine congrArg (r (σ l)).1 (funext fun _ => congrArg f ?_)
  simp [rl]

section
variable {ι κ μ : Type} [Finite ι] [Finite κ] [Finite μ]
theorem ren_un (e : ι ≃ κ) : ren e (un : T m ι) = un := by
  funext f
  rw [ren_apply]
  by_cases h : f = 0
  · rw [h]; exact un_zero.trans un_zero.symm
  · rw [show (un : T m κ) f = 0 from ix_ne h]
    refine ix_ne fun h' => h (funext fun k => ?_)
    have := congrFun h' (e.symm k)
    simpa using this
theorem cR_comm (r : T m ι) (z : T m (ι ⊕ κ)) : cR r (ren (Equiv.sumComm ι κ) z) = cL r z := by
  funext g
  refine Finset.sum_congr rfl fun f _ => ?_
  rw [ren_apply]; congr 2
  funext x; rcases x with i | i <;> rfl
theorem cR_assoc (r : T m κ) (q : T m μ) (z : T m ((ι ⊕ κ) ⊕ μ)) :
    cR (tn r q) (ren (Equiv.sumAssoc ι κ μ) z) = cR r (cR q z) := by
  funext f
  simp only [cR, sumE, tn, Finset.mul_sum, ren_apply, Sum.elim_inl, Sum.elim_inr, mul_assoc]
  refine Finset.sum_congr rfl fun g _ => Finset.sum_congr rfl fun h _ => ?_
  congr 3
  funext x; rcases x with (i | i) | i <;> rfl
end

/-- **The cells of a group of balls can be listed and bracketed in any order.** -/
noncomputable def labels (m : ℕ) : (BW m).Labels where
  groups := by
    have e : (Tree.sys (BW m) : Tree → Tree) = id := funext fun t => by
      induction t with
      | leaf => rfl
      | node a b ha hb => exact congrArg₂ World.Tree.node ha hb
    have : Function.Bijective (Tree.sys (BW m) : Tree → Tree) := by rw [e]; exact Function.bijective_id
    exact this
  rel s t σ := ren (rl σ)
  rel_refl s x := by rw [rl_refl]; rfl
  rel_trans s t p σ τ x := by rw [← rl_trans]; rfl
  rel_mem s t σ x := ren_mem (rl σ) x
  rel_prod s t s' t' σ τ x y := by rw [rl_node]; rfl
  rel_comm s t x y := by rw [rl_comm]; funext f; exact mul_comm _ _
  rel_assoc s t p x y z := by rw [rl_assoc]; funext f; exact mul_assoc _ _ _
  fam_rel s t s' t' σ τ r z := by
    rw [rl_node]
    exact (cR_ren (rl σ) (rl τ) _ z).trans (congrArg (fun v => ren (rl σ) (cR v z)) (fam_ren τ r))
  one_rel s t s' t' σ τ z := by
    rw [rl_node]
    exact (cR_ren (rl σ) (rl τ) un z).trans (congrArg (fun v => ren (rl σ) (cR v z)) (ren_un _))
  cond_comm s t r z := by rw [rl_comm]; exact cR_comm (ι := (sy m s).L) (κ := (sy m t).L) _ z
  cond_assoc s t p r q z := by
    rw [rl_assoc]; exact cR_assoc (ι := (sy m s).L) (κ := (sy m t).L) (μ := (sy m p).L) _ _ z
  one_assoc s t p z := by
    rw [rl_assoc]
    refine Eq.trans ?_ (cR_assoc (ι := (sy m s).L) (κ := (sy m t).L) (μ := (sy m p).L) un un z)
    exact congrArg (fun v => cR v (ren (Equiv.sumAssoc (sy m s).L (sy m t).L (sy m p).L) z)) un_tn.symm
  rel_val s t σ r x := (dot_ren (rl σ) _ x).trans (congrArg (fun v => dot v x) (fam_ren σ r))
  rel_mid s t p z := by rw [rl_mid]; rfl

/-! ### Laws beside anything -/

section
variable {ι κ μ : Type} [Finite ι] [Finite κ] [Finite μ]

/-- a table of two parts is allowed as soon as no product of questions of the parts forbids it -/
theorem dual_of_tn {x : T m (ι ⊕ κ)} (h : ∀ v ∈ C m ι, ∀ w ∈ C m κ, 0 ≤ dot (tn v w) x) :
    ∀ v ∈ C m (ι ⊕ κ), 0 ≤ dot v x := fun v hv => by
  induction hv using AddSubmonoid.closure_induction with
  | mem v hv =>
    obtain ⟨c, hc, w, hw, rfl⟩ := hv
    have e : (fun f : ι ⊕ κ → F m => c * pr fun l => w l fun _ => f l) =
        tn (fun f => c * pr fun l => w (.inl l) fun _ => f l) (fun f => 1 * pr fun l => w (.inr l) fun _ => f l) := by
      funext f; rw [pr_sum]; simp only [tn]; ring
    rw [e]
    exact h _ (AddSubmonoid.subset_closure ⟨c, hc, _, fun l => hw (.inl l), rfl⟩) _
      (AddSubmonoid.subset_closure ⟨1, zero_le_one, _, fun l => hw (.inr l), rfl⟩)
  | zero => rw [zero_dot]
  | add a b _ _ h h' => rw [add_dot]; exact add_nonneg h h'

/-- the law `G` on the first part, nothing on the second -/
def beside (G : T m ι →ₗ[ℝ] T m κ) (μ : Type) : T m (ι ⊕ μ) →ₗ[ℝ] T m (κ ⊕ μ) where
  toFun z h := G (fun f => z (Sum.elim f fun j => h (.inr j))) fun k => h (.inl k)
  map_add' x y := by funext h; exact congrFun (G.map_add _ _) _
  map_smul' c x := by funext h; exact congrFun (G.map_smul c _) _

theorem cR_beside (G : T m ι →ₗ[ℝ] T m κ) (r : T m μ) (z : T m (ι ⊕ μ)) :
    cR r (beside G μ z) = G (cR r z) := by
  have e : cR r z = ∑ g, r g • fun f => z (Sum.elim f g) := by
    funext f; simp [cR, Finset.sum_apply]
  rw [e, map_sum]
  funext f
  rw [Finset.sum_apply]
  refine Finset.sum_congr rfl fun g _ => ?_
  rw [map_smul]; rfl
end

theorem beside_mem {s t : Tree} (G : T m s.L →ₗ[ℝ] T m t.L) (h : ∀ x ∈ Om m s.L, G x ∈ Om m t.L) (R : Tree)
    {z : T m (s.L ⊕ R.L)} (hz : z ∈ Om m (s.L ⊕ R.L)) : beside G R.L z ∈ Om m (t.L ⊕ R.L) := by
  constructor
  · rw [← cR_un_zero (ι := t.L) (κ := R.L) (beside G R.L z), cR_beside]
    exact (h _ ⟨(cR_un_zero z).trans hz.1, cR_dual (un_mem R) hz.2⟩).1
  · refine dual_of_tn fun v hv w hw => ?_
    rw [dot_tn_R, cR_beside]
    obtain ⟨p, hp, y, hy, e⟩ := scale s (cR_dual hw hz.2)
    rw [e, map_smul, dot_smul]
    exact mul_nonneg hp ((h y hy).2 v hv)

/-- a linear map that carries states to states is a law, beside anything -/
noncomputable def act {s t : Tree} (G : T m s.L →ₗ[ℝ] T m t.L) (h : ∀ x ∈ Om m s.L, G x ∈ Om m t.L) :
    (BW m).Act s t where
  g := G
  g_mem := h
  ext R := beside (ι := s.L) (κ := t.L) G (Tree.L R)
  ext_mem R x hx := beside_mem G h R hx
  natural R r z := cR_beside (ι := s.L) (κ := t.L) (μ := Tree.L R) G r.1 z

/-! ### The contact -/

/-- `a` and `a'` are opposite sharp states, `w` is a direction at right angles to them -/
structure Fr (a a' w : T m Unit) : Prop where
  a0 : a 0 = 1
  a0' : a' 0 = 1
  w0 : w 0 = 0
  aa : dot a a = 2
  aa' : dot a' a' = 2
  ab : dot a a' = 0
  aw : dot a w = 0
  aw' : dot a' w = 0
  ww : dot w w = 1
  sum : a + a' = (2 : ℝ) • un

theorem Fr.symm {a a' w : T m Unit} (h : Fr a a' w) : Fr a' a w :=
  ⟨h.a0', h.a0, h.w0, h.aa', h.aa, by rw [dot_comm, h.ab], h.aw', h.aw, h.ww, by rw [add_comm, h.sum]⟩

theorem Fr.of {a w : T m Unit} (a0 : a 0 = 1) (aa : dot a a = 2) (w0 : w 0 = 0) (aw : dot a w = 0)
    (ww : dot w w = 1) : Fr a ((2 : ℝ) • un - a) w where
  a0 := a0
  a0' := (opp_sharp' ⟨a0, aa⟩).1
  w0 := w0
  aa := aa
  aa' := (opp_sharp' ⟨a0, aa⟩).2
  ab := dot_opp ⟨a0, aa⟩
  aw := aw
  aw' := by rw [sub_dot, smul_dot, ix_dot, w0, aw]; norm_num
  ww := ww
  sum := by module

section contact
variable {a a' w : T m Unit}

/-- what is left of a cell at right angles to `a`, `a'` -/
noncomputable def Pp (a a' : T m Unit) : T m Unit →ₗ[ℝ] T m Unit :=
  LinearMap.id - ((1 / 2 : ℝ) • dotL a).smulRight a - ((1 / 2 : ℝ) • dotL a').smulRight a'
theorem Pp_apply (x) : Pp a a' x = x - (1 / 2 * dot a x) • a - (1 / 2 * dot a' x) • a' := rfl

/-- the pair after the contact, for a recorder that goes to `u` on "yes" and to `u'` on "no" -/
noncomputable def io (a a' u u' w : T m Unit) : T m Unit →ₗ[ℝ] T m (Unit ⊕ Unit) :=
  ((1 / 2 : ℝ) • dotL a).smulRight (tn a u) + ((1 / 2 : ℝ) • dotL a').smulRight (tn a' u') +
    (tnL (ι := Unit) (κ := Unit)).flip w ∘ₗ Pp a a'
theorem io_apply (u u' x) : io a a' u u' w x =
    (1 / 2 * dot a x) • tn a u + (1 / 2 * dot a' x) • tn a' u' + tn (Pp a a' x) w := rfl

/-- **the contact** -/
noncomputable def con (a a' w : T m Unit) : T m (Unit ⊕ Unit) →ₗ[ℝ] T m (Unit ⊕ Unit) :=
  io a a' a a' w ∘ₗ cRL ((1 / 2 : ℝ) • a) + io a a' a' a w ∘ₗ cRL ((1 / 2 : ℝ) • a')
theorem con_apply (z) : con a a' w z =
    io a a' a a' w (cR ((1 / 2 : ℝ) • a) z) + io a a' a' a w (cR ((1 / 2 : ℝ) • a') z) := rfl

/-- half turn about `a` -/
noncomputable def Th (a a' : T m Unit) : T m Unit →ₗ[ℝ] T m Unit :=
  (dotL a).smulRight a + (dotL a').smulRight a' - LinearMap.id
theorem Th_apply (x) : Th a a' x = dot a x • a + dot a' x • a' - x := rfl

/-- **the way back**: read `w` on the recorder, and on "no" make a half turn about `a` -/
noncomputable def bk (a a' w : T m Unit) : T m (Unit ⊕ Unit) →ₗ[ℝ] T m Unit :=
  cRL ((1 / 2 : ℝ) • (un + w)) + Th a a' ∘ₗ cRL ((1 / 2 : ℝ) • (un - w))
theorem bk_apply (z) : bk a a' w z = cR ((1 / 2 : ℝ) • (un + w)) z + Th a a' (cR ((1 / 2 : ℝ) • (un - w)) z) := rfl

theorem tn_dot (v w x y : T m Unit) : dot (tn v w) (tn x y) = dot v x * dot w y := by
  rw [dot_tn_R, cR_tn, dot_smul, mul_comm]

theorem Pp_dot (x q : T m Unit) :
    dot (Pp a a' x) q = dot x q - 1 / 2 * dot a x * dot a q - 1 / 2 * dot a' x * dot a' q := by
  simp only [Pp_apply, sub_dot, smul_dot]

variable (h : Fr a a' w)
include h

theorem Fr.two (x : T m Unit) : dot a x + dot a' x = 2 * x 0 := by
  rw [← add_dot, h.sum, smul_dot, ix_dot]
theorem Fr.memL : a ∈ L m := ⟨by rw [h.a0]; norm_num, by rw [h.a0, h.aa]; norm_num⟩
theorem Fr.half : (1 / 2 : ℝ) • a' = un - (1 / 2 : ℝ) • a := by
  have : a' = (2 : ℝ) • un - a := by rw [← h.sum]; abel
  rw [this]; module

theorem Pp_Pp (x q : T m Unit) : dot (Pp a a' x) (Pp a a' q) = dot (Pp a a' x) q := by
  have h1 : dot (Pp a a' x) a = 0 := by
    rw [Pp_dot, h.aa, dot_comm a' a, h.ab, dot_comm x a]; ring
  have h2 : dot (Pp a a' x) a' = 0 := by
    rw [Pp_dot, h.aa', h.ab, dot_comm x a']; ring
  rw [Pp_apply q, dot_sub, dot_sub, dot_smul, dot_smul, h1, h2]; ring
theorem Pp_le {x : T m Unit} (hx : x ∈ L m) : dot (Pp a a' x) (Pp a a' x) ≤ dot a x * dot a' x := by
  rw [Pp_Pp h, Pp_dot]
  have := h.two x
  have h2 := hx.2
  have e : x 0 = (dot a x + dot a' x) / 2 := by linarith
  rw [e] at h2; nlinarith
theorem w_sq (q : T m Unit) : dot w q ^ 2 ≤ dot (Pp a a' q) (Pp a a' q) := by
  have e : dot w q = dot w (Pp a a' q) := by
    rw [Pp_apply, dot_sub, dot_sub, dot_smul, dot_smul, dot_comm w a, dot_comm w a', h.aw, h.aw']; ring
  have := dot_sq w (Pp a a' q)
  rwa [h.ww, one_mul, ← e] at this

/-- the heart: no product question gets a negative chance -/
theorem io_nonneg {u u' x v q : T m Unit} (hu : 0 ≤ dot u q) (hu' : 0 ≤ dot u' q)
    (huu : dot u q * dot u' q = dot a q * dot a' q) (hx : x ∈ L m) (hv : v ∈ L m) (hq : q ∈ L m) :
    0 ≤ dot (tn v q) (io a a' u u' w x) := by
  have e : dot (tn v q) (io a a' u u' w x) = 1 / 2 * (dot a x * dot a v * dot u q) +
      1 / 2 * (dot a' x * dot a' v * dot u' q) + dot (Pp a a' x) v * dot w q := by
    rw [io_apply, dot_add, dot_add, dot_smul, dot_smul, tn_dot, tn_dot, tn_dot, dot_comm v a, dot_comm q u,
      dot_comm v a', dot_comm q u', dot_comm v, dot_comm q w]
    ring
  have x1 := (L_cs h.memL hx).1
  have x2 := (L_cs h.symm.memL hx).1
  have v1 := (L_cs h.memL hv).1
  have v2 := (L_cs h.symm.memL hv).1
  set A := dot a x * dot a v * dot u q
  set B := dot a' x * dot a' v * dot u' q
  have hA : 0 ≤ A := mul_nonneg (mul_nonneg x1 v1) hu
  have hB : 0 ≤ B := mul_nonneg (mul_nonneg x2 v2) hu'
  have s1 : dot (Pp a a' x) v ^ 2 ≤ (dot a x * dot a' x) * (dot a v * dot a' v) := by
    rw [← Pp_Pp h]
    exact (dot_sq _ _).trans (mul_le_mul (Pp_le h hx) (Pp_le h hv) (dot_self_nonneg _) (mul_nonneg x1 x2))
  have s2 : dot w q ^ 2 ≤ dot u q * dot u' q := (w_sq h q).trans ((Pp_le h hq).trans_eq huu.symm)
  have s3 : (dot (Pp a a' x) v * dot w q) ^ 2 ≤ ((A + B) / 2) ^ 2 := by
    have : (dot (Pp a a' x) v * dot w q) ^ 2 ≤ A * B := by
      rw [mul_pow]
      refine (mul_le_mul s1 s2 (sq_nonneg _) (mul_nonneg (mul_nonneg x1 x2) (mul_nonneg v1 v2))).trans_eq ?_
      simp only [A, B]; ring
    nlinarith [sq_nonneg (A - B)]
  have := (abs_le_of_sq_le_sq' s3 (by linarith)).1
  rw [e]; linarith

theorem io_zero (u u' x : T m Unit) (hu : u 0 = 1) (hu' : u' 0 = 1) : io a a' u u' w x 0 = x 0 := by
  have e : ∀ p q : T m Unit, tn p q 0 = p 0 * q 0 := fun _ _ => rfl
  rw [io_apply, Pi.add_apply, Pi.add_apply, Pi.smul_apply, Pi.smul_apply, e, e, e, h.a0, h.a0', hu, hu', h.w0]
  have := h.two x
  simp only [smul_eq_mul]; linarith

theorem Fr.split (z : T m (Unit ⊕ Unit)) :
    cR ((1 / 2 : ℝ) • a') z = cR un z - cR ((1 / 2 : ℝ) • a) z := by rw [h.half, cR_sub]

theorem part_L {z : T m (Unit ⊕ Unit)} (hz : z ∈ Om m (Unit ⊕ Unit)) : cR ((1 / 2 : ℝ) • a) z ∈ L m :=
  L_dual fun v hv => cR_dual (C_smul (by norm_num) (mem_C_unit.2 h.memL)) hz.2 v (mem_C_unit.2 hv)

/-- **the contact is a law** -/
theorem con_mem (z) (hz : z ∈ Om m (Unit ⊕ Unit)) : con a a' w z ∈ Om m (Unit ⊕ Unit) := by
  constructor
  · rw [con_apply, Pi.add_apply, io_zero h _ _ _ h.a0 h.a0', io_zero h _ _ _ h.a0' h.a0, h.split,
      Pi.sub_apply, cR_un_zero, hz.1]
    ring
  · refine dual_of_tn fun v hv q hq => ?_
    have hv := mem_C_unit.1 hv
    have hq := mem_C_unit.1 hq
    have q1 := (L_cs h.memL hq).1
    have q2 := (L_cs h.symm.memL hq).1
    rw [con_apply, dot_add]
    exact add_nonneg (io_nonneg h q1 q2 rfl (part_L h hz) hv hq)
      (io_nonneg h q2 q1 (mul_comm _ _) (part_L h.symm hz) hv hq)

theorem con_start (x : T m Unit) : con a a' w (tn x a) = io a a' a a' w x := by
  rw [con_apply, cR_tn, cR_tn, smul_dot, smul_dot, h.aa, dot_comm a' a, h.ab]
  norm_num

/-- the chances of the question of `a` are kept -/
theorem con_keeps (z) : dot ((1 / 2 : ℝ) • a) (cR un (con a a' w z)) = dot ((1 / 2 : ℝ) • a) (cR un z) := by
  have k : ∀ u u' x : T m Unit, u 0 = 1 → u' 0 = 1 →
      dot ((1 / 2 : ℝ) • a) (cR un (io a a' u u' w x)) = dot ((1 / 2 : ℝ) • a) x := fun u u' x hu hu' => by
    rw [← dot_tn_R]
    simp only [io_apply, dot_add, dot_smul, tn_dot, smul_dot, ix_dot, hu, hu', h.w0, h.aa, h.ab]; ring
  have e : cR un (con a a' w z) = cR un (io a a' a a' w (cR ((1 / 2 : ℝ) • a) z)) +
      cR un (io a a' a' a w (cR ((1 / 2 : ℝ) • a') z)) := (cRL (un : T m Unit)).map_add _ _
  rw [e, dot_add, k _ _ _ h.a0 h.a0', k _ _ _ h.a0' h.a0, h.split, dot_sub]; ring

/-- the recorder says what the cell says -/
theorem con_rec (x : T m Unit) :
    dot ((1 / 2 : ℝ) • a) (cL un (con a a' w (tn x a))) = 1 / 2 * dot a x := by
  rw [con_start h, ← dot_tn_L]
  simp only [io_apply, dot_add, dot_smul, tn_dot, smul_dot, ix_dot, h.a0, h.a0', h.aw, h.aa, h.ab]; ring

theorem con_yes : dot ((1 / 2 : ℝ) • a) (cL un (con a a' w (tn a a))) = 1 := by
  rw [con_rec h, h.aa]; norm_num
theorem con_no : dot ((1 / 2 : ℝ) • a) (cL un (con a a' w (tn a' a))) = 0 := by
  rw [con_rec h, h.ab]; norm_num

/-- the contact is not one-to-one -/
theorem con_lost : ¬ Function.Injective (con a a' w) := fun hi => by
  have e : con a a' w (tn un w) = con a a' w 0 := by
    rw [map_zero, con_apply, cR_tn, cR_tn, smul_dot, smul_dot, h.aw, h.aw']; simp
  have := congrArg (dot (tn un w)) (hi e)
  rw [tn_dot, dot_zero, ix_dot, un_zero, h.ww] at this
  norm_num at this

theorem Th_zero (x : T m Unit) : Th a a' x 0 = x 0 := by
  have := h.two x
  rw [Th_apply]; simp only [Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, h.a0, h.a0']; linarith
theorem Th_L {x : T m Unit} (hx : x ∈ L m) : Th a a' x ∈ L m := by
  have e0 := Th_zero h x
  refine ⟨by rw [e0]; exact hx.1, ?_⟩
  rw [e0]
  refine le_of_eq_of_le ?_ hx.2
  simp only [Th_apply, dot_sub, sub_dot, dot_add, add_dot, dot_smul, smul_dot, h.aa, h.aa', h.ab,
    dot_comm a' a, dot_comm x a, dot_comm x a']
  ring

theorem Fr.side : Fr (un + w) (un - w) (a - un) := by
  constructor <;>
    try simp only [Pi.add_apply, Pi.sub_apply, un_zero, dot_add, add_dot, dot_sub, sub_dot, dot_ix, ix_dot, h.w0,
      h.ww, h.a0, h.aa, h.aw, dot_comm w a]
  all_goals first | (norm_num; done) | module

theorem bk_mem (z) (hz : z ∈ Om m (Unit ⊕ Unit)) : bk a a' w z ∈ Om m Unit := by
  have s := h.side
  have h3 := L_add (part_L s hz) (Th_L h (part_L s.symm hz))
  have e : bk a a' w z 0 = 1 := by
    rw [bk_apply, Pi.add_apply, Th_zero h, s.split, Pi.sub_apply, cR_un_zero, hz.1]; ring
  refine mem_K.2 ⟨e, ?_⟩
  have := h3.2
  change dot (bk a a' w z) (bk a a' w z) ≤ 2 * (bk a a' w z 0) ^ 2 at this
  rw [e] at this; linarith

/-- **every state of the cell comes back** -/
theorem bk_con (x : T m Unit) : bk a a' w (con a a' w (tn x a)) = x := by
  have k : ∀ r : T m Unit, cR r (io a a' a a' w x) = (1 / 2 * dot a x * dot r a) • a +
      (1 / 2 * dot a' x * dot r a') • a' + dot r w • Pp a a' x := fun r => by
    have : cR r (io a a' a a' w x) = cRL r ((1 / 2 * dot a x) • tn a a) + cRL r ((1 / 2 * dot a' x) • tn a' a') +
      cRL r (tn (Pp a a' x) w) := by rw [io_apply, ← map_add, ← map_add]; rfl
    rw [this, map_smul, map_smul]
    change (1 / 2 * dot a x) • cR r (tn a a) + (1 / 2 * dot a' x) • cR r (tn a' a') + cR r (tn (Pp a a' x) w) = _
    rw [cR_tn, cR_tn, cR_tn, smul_smul, smul_smul]
  have k1 := k ((1 / 2 : ℝ) • (un + w))
  have k2 := k ((1 / 2 : ℝ) • (un - w))
  simp only [smul_dot, add_dot, sub_dot, ix_dot, dot_comm w a, dot_comm w a', h.aw, h.aw', h.a0, h.a0', h.w0, h.ww] at k1 k2
  have pa : dot a (Pp a a' x) = 0 := by
    rw [Pp_apply, dot_sub, dot_sub, dot_smul, dot_smul, h.aa, h.ab]; ring
  have pa' : dot a' (Pp a a' x) = 0 := by
    rw [Pp_apply, dot_sub, dot_sub, dot_smul, dot_smul, h.aa', dot_comm a' a, h.ab]; ring
  rw [con_start h, bk_apply, k1, k2, Th_apply]
  simp only [dot_add, dot_smul, pa, pa', h.aa, h.aa', h.ab, dot_comm a' a]
  rw [Pp_apply]; module

/-- **a strong link**: two correlations of size `1` -/
theorem con_strong : ¬ Looks (W := BW m) (con a a' w (tn (un + w) a)) := by
  rintro ⟨n, hn, hr⟩
  have s := h.side
  have ha : a ∈ Om m Unit := mem_K.2 ⟨h.a0, h.aa.le⟩
  have hb : un + w ∈ Om m Unit := mem_K.2 ⟨s.a0, s.aa.le⟩
  let n' : T m (Unit ⊕ Unit) := n
  let Φ : T m (Unit ⊕ Unit) →ₗ[ℝ] ℝ := dotL (tn (a - un) (a - un)) + dotL (tn w w)
  have Φa : ∀ z, Φ z = dot (tn (a - un) (a - un)) z + dot (tn w w) z := fun _ => rfl
  -- it is read by single-cell readings
  have tb : ∀ (c : T m Unit) (z : T m (Unit ⊕ Unit)), dot (tn (c - un) (c - un)) z =
      4 * dot (tn ((1 / 2 : ℝ) • c) ((1 / 2 : ℝ) • c)) z - 2 * dot (tn ((1 / 2 : ℝ) • c) un) z -
        2 * dot (tn un ((1 / 2 : ℝ) • c)) z + dot (tn un un) z := fun c z => by
    rw [← smul_dot, ← smul_dot, ← smul_dot, ← sub_dot, ← sub_dot, ← add_dot]
    congr 1; funext f; simp only [tn, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  have rd : ∀ e f : Rd m Unit, dot (tn e.1 f.1) (con a a' w (tn (un + w) a)) = dot (tn e.1 f.1) n' :=
    fun e f => hr e f
  have tc : ∀ c : T m Unit, c ∈ Om m Unit → dot (tn (c - un) (c - un)) (con a a' w (tn (un + w) a)) =
      dot (tn (c - un) (c - un)) n' := fun c hc => by
    have r1 := rd (halfR hc) (halfR hc)
    have r2 := rd (halfR hc) (Rd.one .leaf)
    have r3 := rd (Rd.one .leaf) (halfR hc)
    have r4 := rd (Rd.one .leaf) (Rd.one .leaf)
    rw [tb, tb]
    exact congrArg₂ (· + ·) (congrArg₂ (· - ·) (congrArg₂ (· - ·) (congrArg (4 * ·) r1) (congrArg (2 * ·) r2))
      (congrArg (2 * ·) r3)) r4
  have hw : (un + w) - un = w := by abel
  have h1 := tc a ha
  have h2 := tc _ hb
  rw [hw] at h2
  have v : Φ n' = 2 := by
    rw [Φa, ← h1, ← h2, con_start h, io_apply]
    have x1 : dot a (un + w) = 1 := by rw [dot_add, dot_ix, h.a0, h.aw]; norm_num
    have x2 : dot a' (un + w) = 1 := by rw [dot_add, dot_ix, h.a0', h.aw']; norm_num
    have x3 : dot w (Pp a a' (un + w)) = 1 := by
      rw [dot_comm, Pp_dot, h.aw, h.aw', add_dot, ix_dot, h.w0, h.ww]; ring
    simp only [dot_add, dot_smul, tn_dot] at x1 x2 x3 ⊢
    simp only [sub_dot, ix_dot, h.aa, h.ab, h.aw, h.a0, h.a0', h.w0, h.ww, dot_comm w a, dot_comm w a', h.aw']
      at x1 x2 x3 ⊢
    rw [x1, x2, x3]; norm_num
  -- separately prepared cells give at most 1
  have le : Φ n' ≤ 1 := by
    refine convexHull_min (t := {z | Φ z ≤ 1}) ?_ (convex_halfSpace_le Φ.isLinear _) hn
    rintro _ ⟨p, hp, q, hq, rfl⟩
    have b : ∀ p ∈ Om m Unit, (dot (a - un) p) ^ 2 + dot w p ^ 2 ≤ 1 := fun p hp => by
      have p0 : p 0 = 1 := hp.1
      have p2 := (mem_K.1 hp).2
      have h3 := w_sq h p
      rw [Pp_Pp h, Pp_dot] at h3
      have h4 := h.two p
      rw [sub_dot, ix_dot, p0]
      have : dot a' p = 2 - dot a p := by rw [p0] at h4; linarith
      rw [this] at h3
      nlinarith
    have c : ∀ p q : T m Unit, p ∈ Om m Unit → q ∈ Om m Unit →
        dot (tn (a - un) (a - un)) (tn p q) + dot (tn w w) (tn p q) ≤ 1 := fun p q hp hq => by
      have b1 := b p hp
      have b2 := b q hq
      rw [tn_dot, tn_dot]
      nlinarith [sq_nonneg (dot (a - un) p - dot (a - un) q), sq_nonneg (dot w p - dot w q)]
    exact c p q hp hq
  rw [v] at le; norm_num at le

end contact

/-- the space of a cell has `m + 1` numbers -/
theorem finrank_cell : finrank ℝ (T m Unit) = m + 1 := by
  rw [Module.finrank_fintype_fun_eq_card, Fintype.card_congr (Equiv.funUnique Unit (F m)), Fintype.card_fin]

/-- with two or more directions there is one at right angles to `a` -/
theorem exists_perp (hm : 2 ≤ m) (a : T m Unit) : ∃ w : T m Unit, w 0 = 0 ∧ dot a w = 0 ∧ dot w w = 1 := by
  let f : T m Unit →ₗ[ℝ] ℝ × ℝ := (dotL un).prod (dotL a)
  have hk : LinearMap.ker f ≠ ⊥ := LinearMap.ker_ne_bot_of_finrank_lt (by
    rw [finrank_cell, Module.finrank_prod, Module.finrank_self]; omega)
  obtain ⟨v, hv, hne⟩ := (Submodule.ne_bot_iff _).1 hk
  have hv' : (dot un v, dot a v) = ((0 : ℝ), (0 : ℝ)) := hv
  have v0 : v 0 = 0 := by rw [← ix_dot 0 v]; exact congrArg Prod.fst hv'
  have va : dot a v = 0 := congrArg Prod.snd hv'
  have pos : 0 < dot v v := lt_of_not_ge fun h => hne (eq_zero_of_dot h)
  have sq : Real.sqrt (dot v v) * Real.sqrt (dot v v) = dot v v := Real.mul_self_sqrt pos.le
  have sp : 0 < Real.sqrt (dot v v) := Real.sqrt_pos.2 pos
  refine ⟨(Real.sqrt (dot v v))⁻¹ • v, ?_, ?_, ?_⟩
  · rw [Pi.smul_apply, v0, smul_zero]
  · rw [dot_smul, va, mul_zero]
  · rw [dot_smul, smul_dot]
    generalize Real.sqrt (dot v v) = n at sq sp
    rw [← sq]; field_simp

/-- **Everything but undoing** holds in the world of balls. -/
theorem gives_back (hm : 2 ≤ m) {a : (BW m).V} (ha : (BW m).Sharp a) : Nonempty (GivesBack (exact hm) a) := by
  let a₁ : T m Unit := a
  obtain ⟨a0, aa⟩ := sharp_iff.1 ha
  obtain ⟨w, w0, aw, ww⟩ := exists_perp hm a₁
  have h : Fr a₁ ((2 : ℝ) • un - a₁) w := Fr.of a0 aa w0 aw ww
  have hq : (qu a₁).1 = (1 / 2 : ℝ) • a₁ := qu_eq ha.1
  refine ⟨{
    G := act (s := .node .leaf .leaf) (t := .node .leaf .leaf) (con a₁ ((2 : ℝ) • un - a₁) w) (con_mem h)
    keeps := fun x _ => ?_
    r := a, r_sharp := ha, f := qu a₁, rec_yes := ?_, rec_no := ?_
    strong := ⟨un + w, sharp_iff.2 ⟨h.side.a0, h.side.aa⟩, con_strong h⟩
    H := act (s := .node .leaf .leaf) (t := .leaf) (bk a₁ ((2 : ℝ) • un - a₁) w) (bk_mem h)
    back := bk_con h
    lost := con_lost h }⟩
  · change dot (qu a₁).1 (cR un (con a₁ _ w x)) = dot (qu a₁).1 (cR un x)
    rw [hq]; exact con_keeps h x
  · exact (congrArg (fun r : T m Unit => dot r _) hq).trans (con_yes h)
  · exact (congrArg (fun r : T m Unit => dot r _) hq).trans (con_no h)

/-- **Undoing is needed.** For every `m ≥ 4` there is a world of cells with `m` numbers beside the total chance
in which the cells can be listed in any order, questions are exact, a sharp cell is linked to nothing,
single-cell readings find everything, procedures alike alone are alike in company, there are three balanced
questions, and EVERY sharp question has a contact that keeps it, records it perfectly from one start, gives
a strong link, and after which a further law gives the cell back, linked or not. Yet the cells are not quantum
bits, and not every sharp question has a perfect record that can be undone. -/
theorem undoing_is_needed (hm : 4 ≤ m) : ∃ (W : World) (_ : W.Labels) (X : W.Exact), finrank ℝ W.V = m + 1 ∧
    W.Unlinked ∧ W.Notes ∧ W.Alike ∧ ThreeEven X ∧
    (∀ a, W.Sharp a → ∃ B : GivesBack X a, ∀ R z, B.H.ext R (B.G.ext R (W.mid (W.prod z B.r))) = z) ∧
    ¬ AreBits X ∧ ¬ ∀ a, W.Sharp a → Nonempty (Plain X a) := by
  have hd : finrank ℝ (BW m).V = m + 1 := finrank_cell
  have hA : (BW m).Alike := (alikeW_of_notes notes).alike
  have hb : ¬ AreBits (exact (m := m) (by omega)) := fun h => by
    have := finrank_le_of_bits h
    omega
  exact ⟨BW m, labels m, exact (by omega), hd, notes.unlinked (exact (by omega)), notes, hA,
    three_even (by omega), fun a ha => ⟨(gives_back (by omega) ha).some, fun R z => GivesBack.back_linked notes _ R z⟩, hb,
    fun h => hb (bits_of_company (labels m) _ hA fun ha => (h _ ha).map Plain.driven).2⟩

/-- The same positive part for three numbers. The last two statements are not made there. -/
theorem three_numbers_give_back : ∃ (W : World) (_ : W.Labels) (X : W.Exact), finrank ℝ W.V = 4 ∧
    W.Unlinked ∧ W.Notes ∧ W.Alike ∧ ThreeEven X ∧ ∀ a, W.Sharp a → Nonempty (GivesBack X a) :=
  ⟨BW 3, labels 3, exact (by omega), finrank_cell, notes.unlinked (exact (by omega)), notes,
    (alikeW_of_notes notes).alike, three_even (by omega), fun _ ha => gives_back (by omega) ha⟩

end BallW
end OIBridge.Cells
#print axioms OIBridge.Cells.BallW.labels
#print axioms OIBridge.Cells.BallW.gives_back
#print axioms OIBridge.Cells.BallW.undoing_is_needed
#print axioms OIBridge.Cells.BallW.three_numbers_give_back
