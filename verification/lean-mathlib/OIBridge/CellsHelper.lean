import OIBridge.CellsWords
import OIBridge.CellsStrong

/-! # Contacts made with a helper cell that returns

Contacts at the places (1,2), (1,3), (2,3) of three cells (`c12`, `c13`, `c23`); the third cell is a helper.
`Law.returns`: if the helper returns whenever cell 1 has a definite answer, it returns for every state
of cells 1 and 2, linked or not, provided one start of the recorder is blank and one records.
`Law.pack`: then the three-cell law is an ordinary contact with a record and a blank start.
`corrected`: a record can be made to do nothing at all when the cell is in `a`.
`word`: the word of five contacts, with powers and limits. -/
namespace OIBridge.Cells
namespace World
open Filter Topology
variable {W : World}
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys

/-- the opposite of a vector, as a linear map -/
noncomputable def Exact.rev (X : W.Exact) : W.V →ₗ[ℝ] W.V := Strong.rev X

/-- the contact keeps the statistics of the question of `a` -/
def Contact.Keeps (C : W.Contact) (X : W.Exact) (a : W.V) : Prop := ∀ x ∈ W.Ω (W.comp W.cell W.cell),
    W.val (X.e a) (W.condR (W.one _) (C.g x)) = W.val (X.e a) (W.condR (W.one _) x)

/-- a separate cell 1 in `x` beside cell 2 and `s` -/
noncomputable def Labels.beside (Z : W.Labels) (s : Tree) (x : W.V) :
    W.E ((Tree.node .leaf s).sys W) →ₗ[ℝ] W.E ((Tree.node .two s).sys W) :=
  (Z.rel (.node .leaf (.node .leaf s)) (.node .two s) (Equiv.sumAssoc _ _ _).symm).toLinearMap ∘ₗ
    W.prod (s := W.cell) (t := W.comp W.cell (s.sys W)) x

/-- three cells: 1, 2 and the helper -/
abbrev Tree.tri : Tree := .node .two .leaf

/-- A contact that does nothing if the cell is in `a`, and `J` to the recorder if it is in the opposite
state, where `J` keeps `b` and reverses `r`, is a record with blank start `b`. -/
theorem Contact.mkRecord {X : W.Exact} {a b r : W.V} (ha : W.Sharp a) (hb : W.Sharp b) (hr : W.Sharp r)
    (G : W.Contact) (hk : G.Keeps X a) (J : W.V →ₗ[ℝ] W.V) (h1 : ∀ y, G.g (W.prod a y) = W.prod a y)
    (h2 : ∀ y, G.g (W.prod (X.opp a) y) = W.prod (X.opp a) (J y)) (hJb : J b = b) (hJr : J r = X.opp r) :
    ∃ H : Record X a, H.toContact = G ∧ H.w = b :=
  ⟨{ toContact := G
     keeps := hk
     r := r
     r_sharp := hr
     f := X.e r
     rec_yes := by rw [h1]; exact (congrArg _ (margR_prod ha.1 r)).trans (X.yes hr)
     rec_no := by
       rw [h2, hJr]; exact (congrArg _ (margR_prod (X.opp_sharp ha).1 _)).trans (X.no hr)
     w := b
     w_sharp := hb
     none := by
       rw [h1, h2, hJb]
       exact (margR_prod ha.1 b).trans (margR_prod (X.opp_sharp ha).1 b).symm }, rfl, rfl⟩

/-- a direction that is reversed gives a sharp state that is reversed -/
theorem reversed_sharp (X : W.Exact) {a : W.V} (ha : W.Sharp a) (J : W.V →ₗ[ℝ] W.V) (hc : J X.c = X.c)
    {n : W.V} (hn : W.u _ n = 0) (h0 : n ≠ 0) (hJ : J n = -n) : ∃ r, W.Sharp r ∧ J r = X.opp r := by
  obtain ⟨t, -, ht⟩ := Blank.ray X ha h0 hn
  exact ⟨_, ht, by rw [map_add, map_smul, hc, hJ]; simp only [Exact.opp]; module⟩

namespace Law
variable {Z : W.Labels}

/-! ### The three places -/
def c12 (M : Law Z .two) : Law Z .tri := M.wide .leaf
def c13 (M : Law Z .two) : Law Z .tri := (M.wide .leaf).conj (Labels.midσ .leaf .leaf .leaf)
def cyc : (Tree.node .two .leaf).L ≃ Tree.tri.L := (Equiv.sumComm _ _).trans (Equiv.sumAssoc _ _ _).symm
def c23 (M : Law Z .two) : Law Z .tri := (M.wide .leaf).conj cyc

section places
variable (X : W.Exact) (hU : W.Unlinked) (M : Law Z .two)

/-- cell 1 beside cells 2 and 3 -/
theorem beside_prod (x y h : W.V) : Z.beside .leaf x (W.prod y h) = W.prod (W.prod x y) h :=
  Z.asc_prod (s := .leaf) (t := .leaf) (p := .leaf) x y h

include X hU

theorem c12_prod (x : W.P) (h : W.V) : (c12 M).L0 (W.prod x h) = W.prod (M.L0 x) h := M.on_prod X hU x h

theorem c13_prod (x y h : W.V) : (c13 M).L0 (W.prod (W.prod x y) h) =
    Z.mid .leaf .leaf .leaf (W.prod (M.L0 (W.prod x h)) y) := by
  change Z.rel .tri .tri _ (M.L .leaf (Z.rel .tri .tri _ _)) = _
  have e : Z.rel .tri .tri (Labels.midσ .leaf .leaf .leaf).symm (W.prod (W.prod x y) h) = W.prod (W.prod x h) y := by
    rw [← Z.mid_prod (s := .leaf) (t := .leaf) (p := .leaf) x y h]
    exact Z.re (by rintro ((_ | _) | _) <;> rfl) _
  rw [e]; exact congrArg _ (M.on_prod X hU _ y)

theorem c13_of {x y h x' h' : W.V} (e : M.L0 (W.prod x h) = W.prod x' h') :
    (c13 M).L0 (W.prod (W.prod x y) h) = W.prod (W.prod x' y) h' := by
  rw [c13_prod X hU, e]; exact Z.mid_prod (s := .leaf) (t := .leaf) (p := .leaf) x' h' y

theorem c23_beside (x : W.V) (k : W.P) : (c23 M).L0 (Z.beside .leaf x k) = Z.beside .leaf x (M.L0 k) := by
  change Z.rel .tri .tri _ (M.L .leaf (Z.rel .tri .tri _ (Z.asc .leaf .leaf .leaf (W.prod x k)))) =
    Z.asc .leaf .leaf .leaf (W.prod x (M.L0 k))
  have e : Z.rel .tri .tri cyc.symm (Z.asc .leaf .leaf .leaf (W.prod x k)) = W.prod k x := by
    rw [← Z.com_prod (s := .leaf) (t := .two) x k, Z.rr]
    exact Z.re (by rintro (_ | (_ | _)) <;> rfl) _
  rw [e, M.on_prod X hU, ← Z.com_prod (s := .leaf) (t := .two) x, Z.rr]
  exact Z.re (by rintro (_ | (_ | _)) <;> rfl) _

theorem c23_of (x : W.V) {y h y' h' : W.V} (e : M.L0 (W.prod y h) = W.prod y' h') :
    (c23 M).L0 (W.prod (W.prod x y) h) = W.prod (W.prod x y') h' := by
  rw [← beside_prod (Z := Z), c23_beside X hU, e, beside_prod]
end places

/-! ### The question of cell 1 is kept -/

/-- the law keeps the statistics of the question of `a` on cell 1 -/
def Keep1 (X : W.Exact) (a : W.V) (M : Law Z .tri) : Prop := ∀ z ∈ W.Ω (Tree.tri.sys W),
  W.val (X.e a) (W.condR (W.one _) (W.condR (W.one _) (M.L0 z))) =
    W.val (X.e a) (W.condR (W.one _) (W.condR (W.one _) z))

section keep
variable {X : W.Exact} {a : W.V}

theorem Keep1.comp {M N : Law Z .tri} (hN : Keep1 X a N) (hM : Keep1 X a M) : Keep1 X a (N.comp M) :=
  fun z hz => (hN _ ((M.mem0 _).2 hz)).trans (hM z hz)
theorem Keep1.inv {M : Law Z .tri} (hM : Keep1 X a M) : Keep1 X a M.inv := fun z hz => by
  have := hM _ ((M.inv.mem0 _).2 hz)
  rw [show M.L0 (M.inv.L0 z) = z from M.L0.apply_symm_apply z] at this; exact this.symm

variable (M : Law Z .two)

theorem keep_c12 (h : ∀ x ∈ W.Ω (W.comp W.cell W.cell),
    W.val (X.e a) (W.condR (W.one _) (M.L0 x)) = W.val (X.e a) (W.condR (W.one _) x)) : Keep1 X a (c12 M) := by
  intro z hz
  change W.val (X.e a) (W.condR _ (W.condR _ (M.L .leaf z))) = _
  rw [M.nat .leaf _ (.one _)]; exact h _ (W.condR_one_mem hz)

theorem keep_c13 (h : ∀ x ∈ W.Ω (W.comp W.cell W.cell),
    W.val (X.e a) (W.condR (W.one _) (M.L0 x)) = W.val (X.e a) (W.condR (W.one _) x)) : Keep1 X a (c13 M) := by
  intro z hz
  change W.val (X.e a) (W.condR _ (W.condR _ (Z.mid .leaf .leaf .leaf (M.L .leaf (Z.rel .tri .tri _ z))))) = _
  have e : Z.rel .tri .tri (Labels.midσ .leaf .leaf .leaf).symm z = Z.mid .leaf .leaf .leaf z :=
    Z.re (by rintro ((_ | _) | _) <;> rfl) _
  rw [e]
  refine (congrArg _ (Z.cond_mid (s := .leaf) (t := .leaf) (p := .leaf) (W.one _) (W.one _) _)).trans ?_
  refine (congrArg _ (congrArg _ (M.nat .leaf _ (.one _) _))).trans ?_
  refine (h _ (W.condR_one_mem ((Z.rel_mem .tri (.node .two .leaf) _ z).2 hz))).trans (congrArg _ ?_)
  exact Z.cond_mid (s := .leaf) (t := .leaf) (p := .leaf) (W.one _) (W.one _) z

theorem u_law {b : Tree} (M : Law Z b) (z) : W.u _ (M.L0 z) = W.u _ z :=
  LinearMap.congr_fun (ext_states (f := W.u _ ∘ₗ M.L0.toLinearMap) fun x hx => by
    change W.u _ (M.L0 x) = _; rw [W.Ω_unit ((M.mem0 x).2 hx), W.Ω_unit hx]) z

theorem keep_c23 : Keep1 X a (c23 M) := by
  intro z _
  have e : ∀ w : W.E (Tree.tri.sys W), W.condR (W.one W.cell) (W.condR (W.one W.cell) (Z.rel .tri .tri cyc w)) =
      W.condL (W.one _) w := fun w => by
    rw [← Z.cond_comm .two .leaf]
    refine Eq.trans ?_ (Z.one_eq (s := .leaf) (t := .leaf) (p := .leaf) (Z.com .two .leaf w)).symm
    rw [Z.rr]; rfl
  have e2 : z = Z.rel .tri .tri cyc (Z.rel .tri .tri cyc.symm z) := by
    rw [Z.rr]; exact (Z.rid (by rintro ((_ | _) | _) <;> rfl) _).symm
  change W.val (X.e a) (W.condR _ (W.condR _ (Z.rel .tri .tri cyc (M.L .leaf (Z.rel .tri .tri cyc.symm z))))) = _
  conv_rhs => rw [e2]
  rw [e, e, W.val_joint', W.val_joint', W.val_one]
  exact (congrArg _ (M.nat .leaf (X.e a) (.cell _) _)).trans (M.u_law _)
end keep

/-! ### The helper returns -/
theorem dropMap_add {b c : Tree} (M : Law Z (.node b c)) (ζ ζ' : W.E (c.sys W)) (s : Tree) (z) :
    M.dropMap (ζ + ζ') s z = M.dropMap ζ s z + M.dropMap ζ' s z :=
  map_add (W.condR (W.one _) ∘ₗ (Z.mid b c s).toLinearMap ∘ₗ (M.L s).toLinearMap ∘ₗ (Z.mid b s c).toLinearMap ∘ₗ
    W.prod (s := (Tree.node b s).sys W) (t := c.sys W) z) ζ ζ'

section returns
variable {X : W.Exact} (hU : W.Unlinked)

include hU in
/-- a family of pair states that is the same product of sharp states for two opposite `x` is constant -/
theorem const_pair {a y z : W.V} (T : W.V →ₗ[ℝ] W.P) (hT : ∀ x ∈ W.K, T x ∈ W.Ω _)
    (hy : W.Sharp y) (hz : W.Sharp z) (h1 : T a = W.prod y z) (h2 : T (X.opp a) = W.prod y z) :
    ∀ x ∈ W.K, T x = W.prod y z := by
  have ec : X.c = (1/2 : ℝ) • a + (1/2 : ℝ) • X.opp a := by simp only [Exact.opp]; module
  have hc : T X.c = W.prod y z := by rw [ec, map_add, map_smul, map_smul, h1, h2]; module
  intro x hx
  have r1 : W.condL (W.one _) (T x) = z := X.yes_only hz _ (W.condL_one_mem (hT x hx))
    (Exact.eq_one_of_c (X := X) (φ := W.val (X.e z) ∘ₗ W.condL (W.one _) ∘ₗ T)
      (fun q hq => val_le_one _ (W.condL_one_mem (hT q hq)))
      (by change W.val (X.e z) (W.condL (W.one _) (T X.c)) = 1; rw [hc]
          exact (congrArg _ (margR_prod hy.1 z)).trans (X.yes hz)) hx)
  have r2 : W.condR (W.one _) (T x) = y := X.yes_only hy _ (W.condR_one_mem (hT x hx))
    (Exact.eq_one_of_c (X := X) (φ := W.val (X.e y) ∘ₗ W.condR (W.one _) ∘ₗ T)
      (fun q hq => val_le_one _ (W.condR_one_mem (hT q hq)))
      (by change W.val (X.e y) (W.condR (W.one _) (T X.c)) = 1; rw [hc]
          exact (congrArg _ (margL_prod y hz.1)).trans (X.yes hy)) hx)
  obtain ⟨σ, hσ, e⟩ := hU.right (hT x hx) hz r1
  rw [e] at r2 ⊢
  rw [← r2]; exact congrArg (fun q => W.prod q z) (margL_prod σ hz.1).symm

variable {a : W.V} (ha : W.Sharp a)
include hU

/-- After a perfect record, each answer leaves cell 1 in its sharp state, linked to nothing. -/
theorem branch (N : Law Z (.node .leaf .two)) {ζ : W.P} (hζ : ζ ∈ W.Ω _) (f : W.Read (Tree.two.sys W))
    {s : W.V} (hs : W.Sharp s) (q : W.Read W.cell) (only : ∀ x ∈ W.K, W.val q x = 0 → x = s)
    (z1 : W.val q (W.condR f (N.L0 (W.prod a ζ))) = 0)
    (z2 : W.val q (W.condR f (N.L0 (W.prod (X.opp a) ζ))) = 0) {x0 : W.P} (hx : x0 ∈ W.Ω _) :
    ∃ ρ : W.V, W.condR f (Z.mid .leaf .two .leaf (N.L .leaf (Z.mid .leaf .leaf .two (W.prod x0 ζ)))) =
      W.prod s ρ := by
  let T : W.V →ₗ[ℝ] W.V := W.condR f ∘ₗ N.L0.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := Tree.two.sys W)).flip ζ
  have hT : ∀ x, T x = W.condR f (N.L0 (W.prod x ζ)) := fun _ => rfl
  have pos : ∀ x ∈ W.K, 0 ≤ (W.val q ∘ₗ T) x := fun x hx => by
    obtain ⟨p, hp, k, hk, e⟩ := W.condR_mem f ((N.mem0 _).2 (W.prod_mem hx hζ))
    change 0 ≤ W.val q (T x)
    rw [hT, e, map_smul]; exact mul_nonneg hp (W.val_nonneg _ hk)
  have ec : X.c = (1/2 : ℝ) • a + (1/2 : ℝ) • X.opp a := by simp only [Exact.opp]; module
  have hc : (W.val q ∘ₗ T) X.c = 0 := by
    have e1 : (W.val q ∘ₗ T) a = 0 := z1
    have e2 : (W.val q ∘ₗ T) (X.opp a) = 0 := z2
    rw [ec, map_add, map_smul, map_smul, e1, e2]; simp
  have hm : Z.mid .leaf .two .leaf (N.L .leaf (Z.mid .leaf .leaf .two (W.prod x0 ζ))) ∈ W.Ω _ :=
    (Z.rel_mem _ _ _ _).2 ((N.mem _ _).2 ((Z.rel_mem _ _ _ _).2 (W.prod_mem hx hζ)))
  obtain ⟨p, hp, ω, hω, e⟩ := W.condR_mem f hm
  have h1 := Z.cond_mid (s := .leaf) (t := .two) (p := .leaf) f (W.one _) (N.L .leaf (Z.mid .leaf .leaf .two (W.prod x0 ζ)))
  rw [N.nat .leaf _ (.one _), Z.cond_mid_prod] at h1
  have h2 := Exact.eq_zero_of_c (X := X) pos hc (W.condR_one_mem hx)
  have h3 : W.val q (T (W.condR (W.one _) x0)) = 0 := h2
  rw [hT] at h3
  have h4 := (congrArg (W.val q) (congrArg (W.condR (W.one _)) e)).symm.trans ((congrArg _ h1).trans h3)
  rw [map_smul, map_smul, smul_eq_mul] at h4
  rcases mul_eq_zero.1 h4 with h | h
  · exact ⟨0, by rw [e, h]; simp⟩
  · obtain ⟨ρ, -, h5⟩ := hU.left hω hs (only _ (W.condR_one_mem hω) h)
    exact ⟨p • ρ, by rw [e, h5, map_smul]⟩

include ha
variable (M : Law Z .tri) {z b r : W.V} (hz : W.Sharp z) (hb : W.Sharp b) (hr : W.Sharp r)
  (J : W.V ≃ₗ[ℝ] W.V) (hJ : ∀ x, J x ∈ W.K ↔ x ∈ W.K) (hJb : J b = b) (hJr : J r = X.opp r)
  (e1 : ∀ y, M.L0 (W.prod (W.prod a y) z) = W.prod (W.prod a y) z)
  (e2 : ∀ y, M.L0 (W.prod (W.prod (X.opp a) y) z) = W.prod (W.prod (X.opp a) (J y)) z)

include hz hb hr hJ hJb hJr e1 e2
/-- **The helper returns for every state of cells 1 and 2, linked or not**, because every such state is
part of a mixture in which cell 1 has a definite answer. -/
theorem returns : M.Back z z := by
  let N : Law Z (.node .leaf .two) := M.conj (Equiv.sumAssoc _ _ _)
  have N0 : ∀ x y h, N.L0 (W.prod x (W.prod y h)) = Z.csa .leaf .leaf .leaf (M.L0 (W.prod (W.prod x y) h)) :=
    fun x y h => congrArg (fun q => Z.csa .leaf .leaf .leaf (M.L0 q)) (Z.asc_prod (s := .leaf) (t := .leaf) (p := .leaf) x y h)
  have n1 : ∀ y, N.L0 (W.prod a (W.prod y z)) = W.prod a (W.prod y z) := fun y => by
    rw [N0, e1]; exact Z.csa_prod (s := .leaf) (t := .leaf) (p := .leaf) _ _ _
  have n2 : ∀ y, N.L0 (W.prod (X.opp a) (W.prod y z)) = W.prod (X.opp a) (W.prod (J y) z) := fun y => by
    rw [N0, e2]; exact Z.csa_prod (s := .leaf) (t := .leaf) (p := .leaf) _ _ _
  have hJo : ∀ y, J (X.opp y) = X.opp (J y) := Exact.sym_opp (X := X) J hJ
  have ha' := X.opp_sharp ha
  -- a recorder with a blank start acts on cell 1 alone
  have back : ∀ (N : Law Z (.node .leaf .two)) {y : W.V}, W.Sharp y →
      N.L0 (W.prod a (W.prod y z)) = W.prod a (W.prod y z) →
      N.L0 (W.prod (X.opp a) (W.prod y z)) = W.prod (X.opp a) (W.prod y z) →
      N.Back (W.prod y z) (W.prod y z) := fun N y hy k1 k2 =>
    const_pair (X := X) hU (a := a)
      (W.condL (W.one _) ∘ₗ N.L0.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := Tree.two.sys W)).flip (W.prod y z))
      (fun x hx => W.condL_one_mem ((N.mem0 _).2 (W.prod_mem hx (W.prod_mem hy.1 hz.1)))) hy hz
      ((congrArg (W.condL (W.one _)) k1).trans (margR_prod (s := W.cell) (t := Tree.two.sys W) ha.1 _))
      ((congrArg (W.condL (W.one _)) k2).trans (margR_prod (s := W.cell) (t := Tree.two.sys W) ha'.1 _))
  have sym : ∀ {x y : W.E ((Tree.node .leaf .two).sys W)}, N.L0 x = y → N.inv.L0 y = x := fun h => by
    rw [← h]; exact N.L0.symm_apply_apply _
  have hb' := X.opp_sharp hb
  have kb : N.L0 (W.prod (X.opp a) (W.prod b z)) = W.prod (X.opp a) (W.prod b z) := by rw [n2, hJb]
  let P1 := drop (Rigid.pair Z X hU hb hz) (Rigid.pair Z X hU hb hz) (back N hb (n1 _) kb)
    (back N.inv hb (sym (n1 _)) (sym kb))
  have hD2 : ∀ x ∈ W.Ω _, N.dropMap (W.prod (X.opp b) z) .leaf x ∈ W.Ω _ := fun x hx =>
    dropMap_mem (Rigid.pair Z X hU hb' hz) .leaf hx
  -- started in a recording state, the recorder leaves cell 1 with a definite answer
  have split : ∀ {r}, W.Sharp r → J r = X.opp r → ∀ x ∈ W.Ω (W.comp W.cell W.cell),
      ∃ ρ ρ' : W.V, N.dropMap (W.prod r z) .leaf x = W.prod a ρ + W.prod (X.opp a) ρ' := by
    intro r hr hJr x hx
    have hζ : W.prod r z ∈ W.Ω (Tree.two.sys W) := W.prod_mem hr.1 hz.1
    have v : ∀ (k : W.Read W.cell) (s y : W.V), W.condR (W.joint k (W.one W.cell)) (W.prod s (W.prod y z)) = W.val k y • s :=
      fun k s y => by
        rw [W.condR_prod, W.val_joint, W.condR_prod, W.val_one, W.Ω_unit hz.1, one_smul]
    obtain ⟨ρ, h1⟩ := branch (X := X) hU N hζ (W.joint (X.e r) (W.one W.cell)) ha (W.compl (X.e a))
      (fun x hx h => X.yes_only ha x hx (by rw [W.val_compl, LinearMap.sub_apply, W.Ω_unit hx] at h; linarith))
      (by rw [n1]; refine (congrArg _ (v _ _ _)).trans ?_
          rw [map_smul, W.val_compl, LinearMap.sub_apply, X.yes ha, W.Ω_unit ha.1]; simp)
      (by rw [n2, hJr]; refine (congrArg _ (v _ _ _)).trans ?_
          rw [show W.val (X.e r) (X.opp r) = 0 from X.no hr]; simp) hx
    obtain ⟨ρ', h2⟩ := branch (X := X) hU N hζ (W.joint (W.compl (X.e r)) (W.one W.cell)) ha' (X.e a)
      (fun x hx h => X.no_only ha x hx h)
      (by rw [n1]; refine (congrArg _ (v _ _ _)).trans ?_
          rw [W.val_compl, LinearMap.sub_apply, X.yes hr, W.Ω_unit hr.1]; simp)
      (by rw [n2]; refine (congrArg _ (v _ _ _)).trans ?_
          rw [map_smul, show W.val (X.e a) (X.opp a) = 0 from X.no ha]; simp) hx
    refine ⟨ρ, ρ', ?_⟩
    rw [← h1, ← h2, dropMap_apply]
    generalize Z.mid .leaf .two .leaf (N.L .leaf (Z.mid .leaf .leaf .two (W.prod x (W.prod r z)))) = v
    have j1 := Z.one_eq (s := .two) (t := .leaf) (p := .leaf) v
    have j2 := Z.joint_eq (s := .two) (t := .leaf) (p := .leaf) (X.e r) (W.one W.cell) v
    have j3 := Z.joint_eq (s := .two) (t := .leaf) (p := .leaf) (W.compl (X.e r)) (W.one W.cell) v
    refine j1.trans (Eq.trans ?_ (congrArg₂ (· + ·) j2 j3).symm)
    rw [W.condR_compl]; abel
  intro x hx
  let q : W.P →ₗ[ℝ] ℝ := W.val (W.compl (X.e z)) ∘ₗ W.condL (W.one _) ∘ₗ M.L0.toLinearMap ∘ₗ
    (W.prod (s := Tree.two.sys W) (t := W.cell)).flip z
  have hq : ∀ x, q x = W.val (W.compl (X.e z)) (W.condL (W.one _) (M.L0 (W.prod x z))) := fun _ => rfl
  have hqs : ∀ x ∈ W.Ω _, W.condL (W.one _) (M.L0 (W.prod x z)) ∈ W.K := fun x hx =>
    W.condL_one_mem ((M.mem0 _).2 (W.prod_mem hx hz.1))
  have q0 : ∀ x ∈ W.Ω _, 0 ≤ q x := fun x hx => W.val_nonneg _ (hqs x hx)
  have cz : W.val (W.compl (X.e z)) z = 0 := by
    rw [W.val_compl, LinearMap.sub_apply, X.yes hz, W.Ω_unit hz.1, sub_self]
  have q1 : ∀ y, q (W.prod a y) = 0 := fun y => by
    rw [hq, e1, W.condL_prod, map_smul, cz, smul_zero]
  have q2 : ∀ y, q (W.prod (X.opp a) y) = 0 := fun y => by
    rw [hq, e2, W.condL_prod, map_smul, cz, smul_zero]
  let x1 := (P1.L .leaf).symm x
  have hx1 : x1 ∈ W.Ω _ := (P1.inv.mem .leaf x).2 hx
  have d1 : N.dropMap (W.prod b z) .leaf x1 = x := (P1.L .leaf).apply_symm_apply x
  have sum : N.dropMap (W.prod b z) .leaf x1 + N.dropMap (W.prod (X.opp b) z) .leaf x1 =
      N.dropMap (W.prod r z) .leaf x1 + N.dropMap (W.prod (X.opp r) z) .leaf x1 := by
    have lin : ∀ y y' : W.V, N.dropMap (W.prod y z) .leaf x1 + N.dropMap (W.prod y' z) .leaf x1 =
        N.dropMap (W.prod (y + y') z) .leaf x1 := fun y y' => by
      rw [map_add, LinearMap.add_apply]; exact (dropMap_add N _ _ .leaf x1).symm
    rw [lin, lin, show b + X.opp b = r + X.opp r by simp only [Exact.opp]; abel]
  obtain ⟨ρ1, ρ1', s1⟩ := split hr hJr x1 hx1
  obtain ⟨ρ2, ρ2', s2⟩ := split (X.opp_sharp hr) (by rw [hJo, hJr]) x1 hx1
  have h3 := congrArg q sum
  rw [d1, s1, s2] at h3
  simp only [map_add, q1, q2] at h3
  have h4 : q x = 0 := by linarith [q0 x hx, q0 _ (hD2 x1 hx1)]
  refine X.yes_only hz _ (hqs x hx) ?_
  rw [hq, W.val_compl, LinearMap.sub_apply, W.Ω_unit (hqs x hx)] at h4
  linarith

/-- **Package lemma.** Such a law of three cells is an ordinary contact with a blank start. -/
theorem pack (hk : Keep1 X a M) :
    ∃ G : Record X a, Coherent Z G.toContact ∧ G.w = b ∧ (∀ y, G.g (W.prod a y) = W.prod a y) ∧
      ∀ y, G.g (W.prod (X.opp a) y) = W.prod (X.opp a) (J y) := by
  have hz' := Rigid.sharp hU hz
  have B1 := returns hU ha M hz hb hr J hJ hJb hJr e1 e2
  have B2 : M.inv.Back z z := by
    refine returns (X := X) hU ha M.inv hz hb hr J.symm (fun x => by rw [← hJ]; simp)
      (by rw [LinearEquiv.symm_apply_eq, hJb])
      (by rw [LinearEquiv.symm_apply_eq, Exact.sym_opp (X := X) J hJ, hJr, X.opp_opp]) (fun y => ?_) fun y => ?_
    · exact (LinearEquiv.symm_apply_eq _).2 (e1 y).symm
    · refine (LinearEquiv.symm_apply_eq _).2 ?_
      rw [e2]; simp
  let D := drop hz' hz' B1 B2
  have hD : ∀ x, M.L0 (W.prod x z) = W.prod (D.L0 x) z := drop_L0 hz' hz' B1 B2
  have mz : ∀ x : W.P, W.condR (W.one W.cell) (W.prod x z) = x := fun x => margL_prod (s := Tree.two.sys W) x hz.1
  have hD' : ∀ x y, M.L0 (W.prod x z) = W.prod y z → D.L0 x = y := fun x y h => by
    have := congrArg (W.condR (W.one W.cell)) ((hD x).symm.trans h)
    rwa [mz, mz] at this
  obtain ⟨C, hC, hg, -⟩ := toContact D
  have g1 : ∀ y, C.g (W.prod a y) = W.prod a y := fun y => by rw [hg]; exact hD' _ _ (e1 y)
  have g2 : ∀ y, C.g (W.prod (X.opp a) y) = W.prod (X.opp a) (J y) := fun y => by rw [hg]; exact hD' _ _ (e2 y)
  have K : C.Keeps X a := fun x hx => by
    have := hk (W.prod x z) (W.prod_mem hx hz.1)
    rw [hD, mz, mz] at this
    rw [hg]; exact this
  obtain ⟨H, h1, h2⟩ := C.mkRecord ha hb hr K J.toLinearMap g1 g2 hJb hJr
  subst h1
  exact ⟨H, hC, h2, g1, g2⟩
end returns

/-! ### What a contact does to a linked recorder when cell 1 has a definite answer -/
section act
variable (X : W.Exact) (hU : W.Unlinked)
include hU

/-- If the contact leaves cell 1 in the sharp state `s`, it acts on the rest as a law `D` of cell 2. -/
theorem act (C : W.Contact) (hC : Coherent Z C) {s : W.V} (hs : W.Sharp s)
    (k1 : ∀ x ∈ W.Ω _, W.condR (W.one _) x = s → W.condR (W.one _) (C.g x) = s)
    (k2 : ∀ x ∈ W.Ω _, W.condR (W.one _) x = s → W.condR (W.one _) (C.g.symm x) = s) :
    ∃ D : Law Z .leaf, (∀ (t : Tree) z, C.ext (t.sys W) (Z.beside t s z) = Z.beside t s (D.L t z)) ∧
      ∀ y, C.g (W.prod s y) = W.prod s (D.L0 y) := by
  let M : Law Z .two := (ofContact C hC).conj (Equiv.sumComm _ _)
  have cm : ∀ w : W.P, W.condL (W.one _) (Z.com .leaf .leaf w) = W.condR (W.one _) w := fun w => by
    rw [← Z.cond_comm .leaf .leaf]; exact congrArg _ (Z.com_com .leaf .leaf w)
  have hs' := Rigid.sharp hU hs
  have M0 : ∀ x, M.L0 (W.prod x s) = Z.com .leaf .leaf (C.g (W.prod s x)) := fun x =>
    congrArg (fun q => Z.com .leaf .leaf (C.g q)) (Z.com_prod (s := .leaf) (t := .leaf) x s)
  have M0' : ∀ x, M.inv.L0 (W.prod x s) = Z.com .leaf .leaf (C.g.symm (W.prod s x)) := fun x => by
    refine (LinearEquiv.symm_apply_eq _).2 ?_
    change _ = Z.com .leaf .leaf (C.g (Z.com .leaf .leaf (Z.com .leaf .leaf (C.g.symm (W.prod s x)))))
    rw [Z.com_com, LinearEquiv.apply_symm_apply, Z.com_prod]
  have B1 : M.Back s s := fun x hx => by
    rw [M0, cm]; exact k1 _ (W.prod_mem hs.1 hx) (margL_prod s hx)
  have B2 : M.inv.Back s s := fun x hx => by
    rw [M0', cm]; exact k2 _ (W.prod_mem hs.1 hx) (margL_prod s hx)
  refine ⟨drop hs' hs' B1 B2, fun t z => ?_, fun y => ?_⟩
  · have h := drop_L hs' hs' B1 B2 t z
    have e1 : Z.rel (.node .two t) (.node .two t) (Equiv.sumCongr (Equiv.sumComm _ _).symm (Equiv.refl _))
        (Z.mid .leaf t .leaf (W.prod z s)) = Z.beside t s z := by
      change _ = Z.asc .leaf .leaf t (W.prod s z)
      rw [← Z.com_prod (s := .node .leaf t) (t := .leaf) z s, Z.rr, Z.rr]
      exact Z.re (by rintro ((_ | _) | _) <;> rfl) _
    have h2 := congrArg (fun q => Z.asc .leaf .leaf t (Z.com (.node .leaf t) .leaf q)) h
    change Z.asc .leaf .leaf t (Z.com (.node .leaf t) .leaf (Z.mid .leaf .leaf t
      (Z.rel (.node .two t) (.node .two t) (Equiv.sumCongr (Equiv.sumComm _ _) (Equiv.refl _))
        (C.ext (t.sys W) (Z.rel (.node .two t) (.node .two t) (Equiv.sumCongr (Equiv.sumComm _ _).symm (Equiv.refl _))
        (Z.mid .leaf t .leaf (W.prod z s))))))) = Z.asc .leaf .leaf t (Z.com (.node .leaf t) .leaf (W.prod _ s)) at h2
    rw [e1, Z.com_prod, Z.rr, Z.rr, Z.rr] at h2
    refine Eq.trans ?_ h2
    exact (Z.rid (s := .node .two t) (by rintro ((_ | _) | _) <;> rfl) _).symm
  · have h := drop_L0 hs' hs' B1 B2 y
    rw [M0] at h
    have h2 := congrArg (Z.com .leaf .leaf) h
    rw [Z.com_com] at h2
    exact h2.trans (Z.com_prod (s := .leaf) (t := .leaf) _ s)

omit hU in
/-- a law of one cell, applied to the second cell of a pair -/
def c2 (D : Law Z .leaf) : Law Z .two := (D.wide .leaf).conj (Equiv.sumComm _ _)

include X
theorem c2_L0 (D : Law Z .leaf) (s y : W.V) : (c2 D).L0 (W.prod s y) = W.prod s (D.L0 y) := by
  change Z.com .leaf .leaf (D.L .leaf (Z.com .leaf .leaf (W.prod s y))) = _
  rw [Z.com_prod, D.on_prod X hU, Z.com_prod]

theorem c2_beside (D : Law Z .leaf) (s : W.V) (t : Tree) (z) :
    (c2 D).L t (Z.beside t s z) = Z.beside t s (D.L t z) := by
  have h := (D.wide t).on_prod X hU z s
  change Z.asc .leaf t .leaf (D.L (.node t .leaf) (Z.csa .leaf t .leaf (W.prod z s))) = W.prod (D.L t z) s at h
  have h2 := D.move (.node t .leaf) (.node .leaf t) (Equiv.sumComm _ _) (Z.csa .leaf t .leaf (W.prod z s))
  have e1 : Z.csa .leaf .leaf t (Z.rel (.node .two t) (.node .two t) (Equiv.sumCongr (Equiv.sumComm _ _).symm (Equiv.refl _))
      (Z.beside t s z)) = Z.rel (.node .leaf (.node t .leaf)) (.node .leaf (.node .leaf t))
        (Equiv.sumCongr (Equiv.refl _) (Equiv.sumComm _ _)) (Z.csa .leaf t .leaf (W.prod z s)) := by
    change Z.csa .leaf .leaf t (Z.rel (.node .two t) (.node .two t) _ (Z.asc .leaf .leaf t (W.prod s z))) = _
    rw [← Z.com_prod (s := .node .leaf t) (t := .leaf) z s, Z.rr, Z.rr, Z.rr, Z.rr]
    exact Z.re (by rintro ((_ | _) | _) <;> rfl) _
  change Z.rel (.node .two t) (.node .two t) (Equiv.sumCongr (Equiv.sumComm _ _) (Equiv.refl _))
    (Z.asc .leaf .leaf t (D.L (.node .leaf t) (Z.csa .leaf .leaf t (Z.rel (.node .two t) (.node .two t)
      (Equiv.sumCongr (Equiv.sumComm _ _).symm (Equiv.refl _)) (Z.beside t s z))))) =
    Z.asc .leaf .leaf t (W.prod s (D.L t z))
  rw [e1, h2, ← Z.com_prod (s := .node .leaf t) (t := .leaf) _ s, ← h, Z.rr, Z.rr, Z.rr, Z.rr]
  exact Z.re (by rintro (_ | (_ | _)) <;> rfl) _

omit hU in
theorem c2_keep (D : Law Z .leaf) (a : W.V) (z : W.P) :
    W.val (X.e a) (W.condR (W.one _) ((c2 D).L0 z)) = W.val (X.e a) (W.condR (W.one _) z) := by
  change W.val (X.e a) (W.condR _ (Z.com .leaf .leaf (D.L .leaf (Z.com .leaf .leaf z)))) = _
  have e2 : W.condR (W.one _) z = W.condL (W.one _) (Z.com .leaf .leaf z) := by
    rw [← Z.cond_comm .leaf .leaf]; exact congrArg _ (Z.com_com .leaf .leaf z).symm
  rw [e2]
  refine (congrArg _ (Z.cond_comm .leaf .leaf _ _)).trans ?_
  rw [W.val_joint', W.val_joint', W.val_one]
  exact (congrArg _ (D.nat .leaf (X.e a) (.cell _) _)).trans (D.u_law _)
end act

/-! ### A law of a pair that acts on the first cell only -/

/-- a sharp state that answers the question of `y` evenly -/
theorem even_sharp (X : W.Exact) {y : W.V} (hy : W.Sharp y) : ∃ r, W.Sharp r ∧ W.val (X.e y) r = 1 / 2 := by
  obtain ⟨x, hx, hn⟩ : ∃ x ∈ W.K, x ∉ segment ℝ y (X.opp y) := by
    by_contra h; push Not at h
    exact X.not_segment _ _ (Set.Subset.antisymm h
      ((W.Ω_convex W.cell).segment_subset hy.1 (X.opp_sharp hy).1))
  set l := W.val (X.e y) x with hl
  have h0 : x - (l • y + (1 - l) • X.opp y) ≠ 0 := fun h => hn ⟨l, 1 - l, W.val_nonneg _ hx,
    by linarith [val_le_one (X.e y) hx], by ring, (sub_eq_zero.1 h).symm⟩
  obtain ⟨t, -, ht⟩ := Blank.ray X hy h0 (by
    rw [map_sub, map_add, map_smul, map_smul, W.Ω_unit hx, W.Ω_unit hy.1, W.Ω_unit (X.opp_sharp hy).1]; simp)
  refine ⟨_, ht, ?_⟩
  rw [map_add, map_smul, map_sub, map_add, map_smul, map_smul, X.yes hy, ← hl,
    show W.val (X.e y) (X.opp y) = 0 from X.no hy, Exact.val_c hy]; simp

theorem rev_rev (X : W.Exact) (y : W.V) : X.rev (X.rev y) = y := by
  change Strong.rev X (Strong.rev X y) = y
  simp only [Strong.rev_apply, map_sub, map_smul, X.u_c]; module

theorem rev_mem (X : W.Exact) {y : W.V} (hy : y ∈ W.K) : X.rev y ∈ W.K := by
  change Strong.rev X y ∈ W.K; rw [Strong.rev_state hy]; exact Exact.opp_mem hy

/-- If the law leaves the second cell alone whenever the first has a definite answer (both cells being
reversed before), it acts on the first cell only, by one symmetry `B`. Uses that a cell isn't a segment. -/
theorem split_off (X : W.Exact) (hU : W.Unlinked) {b : W.V} (hb : W.Sharp b) (Φ : W.P ≃ₗ[ℝ] W.P)
    (hΦ : ∀ x, Φ x ∈ W.Ω _ ↔ x ∈ W.Ω _)
    (h1 : ∀ y, Φ (W.prod (X.rev b) (X.rev y)) = W.prod b y)
    (h2 : ∀ y, Φ (W.prod (X.rev (X.opp b)) (X.rev y)) = W.prod (X.opp b) y) :
    ∃ B : W.V ≃ₗ[ℝ] W.V, (∀ x, B x ∈ W.K ↔ x ∈ W.K) ∧ B b = b ∧
      ∀ x y, Φ (W.prod (X.rev x) (X.rev y)) = W.prod (B x) y := by
  let T : W.V → W.V →ₗ[ℝ] W.P := fun y =>
    Φ.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip (X.rev y) ∘ₗ X.rev
  have hT : ∀ x y, T y x = Φ (W.prod (X.rev x) (X.rev y)) := fun _ _ => rfl
  have hTm : ∀ {x y}, x ∈ W.K → y ∈ W.K → T y x ∈ W.Ω _ := fun hx hy =>
    (hΦ _).2 (W.prod_mem (rev_mem X hx) (rev_mem X hy))
  have hc := Exact.c_mem (X := X)
  have rc : X.rev X.c = X.c := by
    change Strong.rev X X.c = X.c; rw [Strong.rev_state hc]; simp only [Exact.opp]; module
  have ec : X.c = (1/2 : ℝ) • b + (1/2 : ℝ) • X.opp b := by simp only [Exact.opp]; module
  have s1 : ∀ y, W.Sharp y → ∀ x, T y x = W.prod (W.condR (W.one _) (T y x)) y := fun y hy x => by
    have : T y = (W.prod (s := W.cell) (t := W.cell)).flip y ∘ₗ W.condR (W.one _) ∘ₗ T y :=
      ext_states fun x hx => by
        have r1 : W.condL (W.one _) (T y x) = y := X.yes_only hy _ (W.condL_one_mem (hTm hx hy.1))
          (Exact.eq_one_of_c (X := X) (φ := W.val (X.e y) ∘ₗ W.condL (W.one _) ∘ₗ T y)
            (fun q hq => val_le_one _ (W.condL_one_mem (hTm hq hy.1)))
            (by
              have k1 : (W.val (X.e y) ∘ₗ W.condL (W.one _) ∘ₗ T y) b = 1 :=
                (congrArg _ ((congrArg _ (h1 y)).trans (margR_prod hb.1 y))).trans (X.yes hy)
              have k2 : (W.val (X.e y) ∘ₗ W.condL (W.one _) ∘ₗ T y) (X.opp b) = 1 :=
                (congrArg _ ((congrArg _ (h2 y)).trans (margR_prod (X.opp_sharp hb).1 y))).trans (X.yes hy)
              rw [ec, map_add, map_smul, map_smul, k1, k2]; norm_num) hx)
        obtain ⟨σ, hσ, e⟩ := hU.right (hTm hx hy.1) hy r1
        change T y x = W.prod (W.condR (W.one _) (T y x)) y
        rw [e]; exact congrArg (fun q => W.prod q y) (margL_prod σ hy.1).symm
    exact LinearMap.congr_fun this x
  let B0 : W.V →ₗ[ℝ] W.V := W.condR (W.one _) ∘ₗ T X.c
  -- the first cell's state doesn't depend on `y`
  have s2 : ∀ y, W.Sharp y → ∀ x, W.condR (W.one _) (T y x) = B0 x := fun y hy x => by
    obtain ⟨r, hr, he⟩ := even_sharp X hy
    have two : ∀ (k : W.Read W.cell) (s : W.V), W.condR k (T s x) + W.condR k (T (X.opp s) x) =
        (2 : ℝ) • W.condR k (T X.c x) := fun k s => by
      simp only [hT, ← map_add]
      rw [show s + X.opp s = (2 : ℝ) • X.c by simp only [Exact.opp]; abel]
      simp only [map_smul]
    have k : ∀ s, W.Sharp s → W.condR (X.e y) (T s x) = W.val (X.e y) s • W.condR (W.one _) (T s x) := fun s hs => by
      conv_lhs => rw [s1 s hs x, W.condR_prod]
    have vo : ∀ s, W.val (X.e y) (X.opp s) = 1 - W.val (X.e y) s := fun s => by
      simp only [Exact.opp, map_sub, map_smul, Exact.val_c hy, smul_eq_mul]; ring
    have m1 := two (X.e y) r
    rw [k r hr, k _ (X.opp_sharp hr), vo, he] at m1
    have m2 := two (X.e y) y
    rw [k y hy, k _ (X.opp_sharp hy), vo, X.yes hy] at m2
    have m3 := two (W.one _) r
    change _ = W.condR (W.one _) (T X.c x)
    have m4 : (1/2 : ℝ) • ((2 : ℝ) • W.condR (W.one _) (T X.c x)) = (2 : ℝ) • W.condR (X.e y) (T X.c x) := by
      rw [← m1, ← m3]; module
    have m5 : W.condR (W.one _) (T y x) = (2 : ℝ) • W.condR (X.e y) (T X.c x) := by rw [← m2]; module
    rw [m5, ← m4]; module
  have s3 : ∀ x y, Φ (W.prod (X.rev x) (X.rev y)) = W.prod (B0 x) y := fun x y =>
    LinearMap.congr_fun (Dim.ext_sharp X (f := Φ.toLinearMap ∘ₗ W.prod (X.rev x) ∘ₗ X.rev) (h := W.prod (B0 x))
      fun y hy => by
        change T y x = _; rw [s1 y hy x, s2 y hy x]) y
  have mc : ∀ x : W.V, W.condR (W.one W.cell) (W.prod x X.c) = x := fun x => margL_prod x hc
  have inj : Function.Injective B0 := by
    rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff]
    intro x hx
    have h := s3 x X.c
    rw [LinearMap.mem_ker.1 hx, map_zero, LinearMap.zero_apply, LinearEquiv.map_eq_zero_iff, rc] at h
    have h' := congrArg (W.condR (W.one W.cell)) h
    rw [mc, map_zero] at h'
    rw [← rev_rev X x, h', map_zero]
  refine ⟨LinearEquiv.ofInjectiveEndo B0 inj, fun x => ⟨fun hx => ?_, fun hx => W.condR_one_mem (hTm hx hc)⟩, ?_, s3⟩
  · have h : Φ (W.prod (X.rev x) (X.rev X.c)) ∈ W.Ω _ := by rw [s3]; exact W.prod_mem hx hc
    rw [hΦ, rc] at h
    have h' := W.condR_one_mem h
    rw [mc] at h'
    rw [← rev_rev X x]; exact rev_mem X h'
  · change W.condR (W.one _) (T X.c b) = b
    rw [hT, h1, mc]

end Law

/-! ## The results for contacts -/
section results
variable (Z : W.Labels) {X : W.Exact}

/-- a contact that does nothing if cell 1 is in `a`, also to a linked recorder, does nothing to the pair -/
theorem corrected_pair {a : W.V} {C : W.Contact} (_ : Coherent Z C)
    (h1 : ∀ (s : Tree) z, C.ext (s.sys W) (Z.beside s a z) = Z.beside s a z) (y : W.V) :
    C.g (W.prod a y) = W.prod a y := by
  obtain ⟨h, hh⟩ := W.Ω_nonempty W.cell
  have e := C.natural W.cell (W.one _) (.one _) (Z.beside .leaf a (W.prod y h))
  have h2 := h1 .leaf (W.prod y h)
  have m : W.condR (W.one W.cell) (Z.beside .leaf a (W.prod y h)) = W.prod a y := by
    rw [Law.beside_prod]; exact margL_prod (s := Tree.two.sys W) _ hh
  exact ((congrArg C.g m).symm.trans e.symm).trans ((congrArg _ h2).trans m)

section keep
variable {a : W.V} (ha : W.Sharp a) {C : W.Contact} (hk : C.Keeps X a)
include ha hk
omit ha in
theorem Contact.Keeps.symm : ∀ x ∈ W.Ω (W.comp W.cell W.cell),
    W.val (X.e a) (W.condR (W.one _) (C.g.symm x)) = W.val (X.e a) (W.condR (W.one _) x) := fun x hx => by
  have := hk (C.g.symm x) (by rw [← C.g_mem]; simpa using hx)
  simpa using this.symm

theorem Contact.Keeps.act (Z : W.Labels) (hU : W.Unlinked) (hC : Coherent Z C) :
    (∃ D : Law Z .leaf, (∀ (t : Tree) z, C.ext (t.sys W) (Z.beside t a z) = Z.beside t a (D.L t z)) ∧
      ∀ y, C.g (W.prod a y) = W.prod a (D.L0 y)) ∧
    ∃ D : Law Z .leaf, (∀ (t : Tree) z, C.ext (t.sys W) (Z.beside t (X.opp a) z) = Z.beside t (X.opp a) (D.L t z)) ∧
      ∀ y, C.g (W.prod (X.opp a) y) = W.prod (X.opp a) (D.L0 y) := by
  have m : ∀ x ∈ W.Ω (W.comp W.cell W.cell), C.g.symm x ∈ W.Ω _ := fun x hx => by
    rw [← C.g_mem]; simpa using hx
  refine ⟨Law.act hU C hC ha (fun x hx h => ?_) (fun x hx h => ?_),
    Law.act hU C hC (X.opp_sharp ha) (fun x hx h => ?_) (fun x hx h => ?_)⟩
  · exact X.yes_only ha _ (W.condR_one_mem ((C.g_mem x).2 hx)) (by rw [hk x hx, h, X.yes ha])
  · exact X.yes_only ha _ (W.condR_one_mem (m x hx)) (by rw [hk.symm x hx, h, X.yes ha])
  · exact X.no_only ha _ (W.condR_one_mem ((C.g_mem x).2 hx)) (by rw [hk x hx, h]; exact X.no ha)
  · exact X.no_only ha _ (W.condR_one_mem (m x hx)) (by rw [hk.symm x hx, h]; exact X.no ha)
end keep

/-- **Correction.** Every record can be changed, by a law of the recorder alone, into a contact that does
nothing at all if the cell is in `a`, also when the recorder is linked. -/
theorem corrected (hU : W.Unlinked) {a : W.V} (ha : W.Sharp a) (C : Rec Z X a) :
    ∃ G : W.Contact, Coherent Z G ∧ G.Keeps X a ∧
      (∀ (s : Tree) z, G.ext (s.sys W) (Z.beside s a z) = Z.beside s a z) ∧
      ∃ T T' : W.V ≃ₗ[ℝ] W.V, (∀ y, C.g (W.prod a y) = W.prod a (T y)) ∧
        (∀ y, C.g (W.prod (X.opp a) y) = W.prod (X.opp a) (T' y)) ∧
        ∀ y, G.g (W.prod (X.opp a) y) = W.prod (X.opp a) (T.symm (T' y)) := by
  have hk : C.toContact.Keeps X a := C.keeps
  obtain ⟨⟨D, d1, d2⟩, ⟨D', -, d2'⟩⟩ := hk.act ha Z hU C.coh
  obtain ⟨G, hG, g1, g2⟩ := Law.toContact ((Law.c2 D.inv).comp (Law.ofContact C.toContact C.coh))
  refine ⟨G, hG, fun x hx => ?_, fun s z => ?_, D.L0, D'.L0, d2, d2', fun y => ?_⟩
  · rw [g1]
    exact (Law.c2_keep X D.inv a (C.g x)).trans (hk x hx)
  · rw [g2]
    change (Law.c2 D.inv).L s (C.ext (s.sys W) (Z.beside s a z)) = _
    rw [d1, Law.c2_beside X hU]
    exact congrArg _ ((D.L s).symm_apply_apply z)
  · rw [g1]
    change (Law.c2 D.inv).L0 (C.g (W.prod (X.opp a) y)) = _
    rw [d2', Law.c2_L0 X hU]; rfl

/-- **The word of five contacts.** `C` is a contact for `a` that does nothing in the state `a` and reverses
the recorder in the opposite state; `g` is a reversing contact for `b`. The word (1,3), (1,2), `g` undone on
(2,3), (1,2) undone, `g` on (2,3) does nothing if cell 1 is in `a`, and a symmetry `B` of cell 2 that keeps
`b` if it is in the opposite state. If powers of `B` tend to a law that reverses a direction, `a` has a
record with blank start `b`. -/
theorem word (hU : W.Unlinked) {a b : W.V} (ha : W.Sharp a) (hb : W.Sharp b)
    (C : W.Contact) (hCc : Coherent Z C) (hk : C.Keeps X a)
    (h1 : ∀ (s : Tree) z, C.ext (s.sys W) (Z.beside s a z) = Z.beside s a z)
    (h2 : ∀ y, C.g (W.prod (X.opp a) y) = W.prod (X.opp a) (X.rev y))
    (g : W.Contact) (hgc : Coherent Z g) (g1 : ∀ y, g.g (W.prod b y) = W.prod b y)
    (g2 : ∀ y, g.g (W.prod (X.opp b) y) = W.prod (X.opp b) (X.rev y)) :
    ∃ (R : W.P ≃ₗ[ℝ] W.P) (B : W.V ≃ₗ[ℝ] W.V),
      (∀ z, C.ext W.cell (Z.beside .leaf (X.opp a) z) = Z.beside .leaf (X.opp a) (R z)) ∧
      (∀ z, R z ∈ W.Ω _ ↔ z ∈ W.Ω _) ∧
      (∀ x y, R (W.prod x y) = W.prod (X.rev x) y) ∧
      (∀ (r : W.Read W.cell) z, W.condR r (R z) = X.rev (W.condR r z)) ∧
      (∀ x, B x ∈ W.K ↔ x ∈ W.K) ∧ B b = b ∧
      (∀ x y, g.g (R.symm (g.g.symm (W.prod (X.rev x) (X.rev y)))) = W.prod (B x) y) ∧
      ∀ (U : Ultrafilter ℕ) (k : ℕ → ℕ) (J : W.V →ₗ[ℝ] W.V),
        (∀ x, Filter.Tendsto (fun j => (B ^ k j) x) U (nhds (J x))) →
        ∀ n, W.u _ n = 0 → n ≠ 0 → J n = -n →
        ∃ G : Record X a, Coherent Z G.toContact ∧ G.w = b ∧ (∀ y, G.g (W.prod a y) = W.prod a y) ∧
          ∀ y, G.g (W.prod (X.opp a) y) = W.prod (X.opp a) (J y) := by
  have ha' := X.opp_sharp ha
  have hb' := X.opp_sharp hb
  obtain ⟨-, D, d1, d2⟩ := hk.act ha Z hU hCc
  have D0 : ∀ y, D.L0 y = X.rev y := fun y => by
    have := congrArg (W.condL (W.one _)) ((d2 y).symm.trans (h2 y))
    rwa [margR_prod ha'.1, margR_prod ha'.1] at this
  let R : W.P ≃ₗ[ℝ] W.P := D.L .leaf
  have R1 : ∀ x y, R (W.prod x y) = W.prod (X.rev x) y := fun x y => by
    rw [← D0]; exact D.on_prod X hU x y
  have R1' : ∀ x y, R.symm (W.prod (X.rev x) y) = W.prod x y := fun x y => by
    rw [LinearEquiv.symm_apply_eq, R1]
  have rb : X.rev b = X.opp b := Strong.rev_state hb.1
  have rb' : X.rev (X.opp b) = b := (Strong.rev_state hb'.1).trans (X.opp_opp b)
  let Φ : W.P ≃ₗ[ℝ] W.P := g.g.symm.trans (R.symm.trans g.g)
  have hΦ : ∀ x, Φ x ∈ W.Ω _ ↔ x ∈ W.Ω _ := fun x => by
    change g.g (R.symm (g.g.symm x)) ∈ _ ↔ _
    rw [g.g_mem]
    refine (D.inv.mem .leaf (g.g.symm x)).trans ?_
    rw [← g.g_mem]; simp
  obtain ⟨B, hB, hBb, hBx⟩ := Law.split_off X hU hb Φ hΦ
    (fun y => by
      change g.g (R.symm (g.g.symm (W.prod (X.rev b) (X.rev y)))) = _
      have e1 : g.g.symm (W.prod (X.rev b) (X.rev y)) = W.prod (X.rev b) y := by
        rw [LinearEquiv.symm_apply_eq, rb, g2]
      rw [e1, R1', g1])
    (fun y => by
      change g.g (R.symm (g.g.symm (W.prod (X.rev (X.opp b)) (X.rev y)))) = _
      have e1 : g.g.symm (W.prod (X.rev (X.opp b)) (X.rev y)) = W.prod (X.rev (X.opp b)) (X.rev y) := by
        rw [LinearEquiv.symm_apply_eq, rb', g1]
      rw [e1, R1', g2, Law.rev_rev])
  refine ⟨R, B, d1 .leaf, D.mem .leaf, R1, fun r z => ?_, hB, hBb, hBx, fun U k J hJ n hn h0 hJn => ?_⟩
  · rw [← D0]; exact D.nat .leaf r (.cell r) z
  let c := Law.ofContact C hCc
  let q := Law.ofContact g hgc
  let M : Law Z .tri := (Law.c23 q).comp ((Law.c12 c).inv.comp ((Law.c23 q.inv).comp ((Law.c12 c).comp (Law.c13 c))))
  have ga : ∀ y, C.g (W.prod a y) = W.prod a y := corrected_pair Z hCc h1
  have M1 : ∀ y z : W.V, M.L0 (W.prod (W.prod a y) z) = W.prod (W.prod a y) z := fun y z => by
    change (Law.c23 q).L0 ((Law.c12 c).L0.symm ((Law.c23 q.inv).L0 ((Law.c12 c).L0 ((Law.c13 c).L0 _)))) = _
    have t1 : ∀ k : W.P, (Law.c12 c).L0 (Z.beside .leaf a k) = Z.beside .leaf a k := fun k => h1 .leaf k
    rw [Law.c13_of X hU c (ga z), ← Law.beside_prod (Z := Z), t1, Law.c23_beside X hU,
      (LinearEquiv.symm_apply_eq _).2 (t1 _).symm, Law.c23_beside X hU]
    exact congrArg _ (g.g.apply_symm_apply _)
  have M2 : ∀ y z : W.V, M.L0 (W.prod (W.prod (X.opp a) y) z) = W.prod (W.prod (X.opp a) (B y)) z := fun y z => by
    change (Law.c23 q).L0 ((Law.c12 c).L0.symm ((Law.c23 q.inv).L0 ((Law.c12 c).L0 ((Law.c13 c).L0 _)))) = _
    have t1 : ∀ k : W.P, (Law.c12 c).L0 (Z.beside .leaf (X.opp a) k) = Z.beside .leaf (X.opp a) (R k) := fun k => d1 .leaf k
    have t2 : ∀ k : W.P, (Law.c12 c).L0.symm (Z.beside .leaf (X.opp a) k) = Z.beside .leaf (X.opp a) (R.symm k) :=
      fun k => by rw [LinearEquiv.symm_apply_eq, t1, LinearEquiv.apply_symm_apply]
    rw [Law.c13_of X hU c (h2 z), ← Law.beside_prod (Z := Z), t1, Law.c23_beside X hU, t2, Law.c23_beside X hU, R1,
      ← Law.beside_prod (Z := Z)]
    exact congrArg _ (hBx y z)
  have K1 : Law.Keep1 X a M := (Law.keep_c23 q).comp ((Law.keep_c12 c hk).inv.comp
    ((Law.keep_c23 q.inv).comp ((Law.keep_c12 c hk).comp (Law.keep_c13 c hk))))
  have P1 : ∀ (j : ℕ) (y z : W.V), (M.pow j).L0 (W.prod (W.prod a y) z) = W.prod (W.prod a y) z := by
    intro j y z
    induction j with
    | zero => rfl
    | succ j ih => exact (congrArg M.L0 ih).trans (M1 y z)
  have P2 : ∀ (j : ℕ) (y z : W.V), (M.pow j).L0 (W.prod (W.prod (X.opp a) y) z) =
      W.prod (W.prod (X.opp a) ((B ^ j) y)) z := by
    intro j y z
    induction j with
    | zero => rfl
    | succ j ih => rw [pow_succ']; exact (congrArg M.L0 ih).trans (M2 _ z)
  have PK : ∀ j, Law.Keep1 X a (M.pow j) := by
    intro j
    induction j with
    | zero => exact fun _ _ => rfl
    | succ j ih => exact K1.comp ih
  have Bm : ∀ (j : ℕ) x, (B ^ j) x ∈ W.K ↔ x ∈ W.K := by
    intro j x
    induction j with
    | zero => rfl
    | succ j ih => rw [pow_succ']; exact (hB _).trans ih
  obtain ⟨J', j1, j2, -⟩ := lim_equiv U (fun j => B ^ k j) fun j => Bm (k j)
  have JJ : ∀ x, J' x = J x := fun x => tendsto_nhds_unique (j2 x) (hJ x)
  obtain ⟨N, n1, -⟩ := Law.lim U fun j => M.pow (k j)
  have Jc : J X.c = X.c := by rw [← JJ]; exact Exact.sym_c (X := X) J' j1
  have Jb : J' b = b := by
    refine tendsto_nhds_unique (j2 b) ?_
    have : ∀ j : ℕ, (B ^ j) b = b := fun j => by
      induction j with
      | zero => rfl
      | succ j ih => rw [pow_succ']; exact (congrArg B ih).trans hBb
    simp only [this]; exact tendsto_const_nhds
  obtain ⟨r, hr, hJr⟩ := reversed_sharp X ha J Jc hn h0 hJn
  obtain ⟨G, G1, G2, G3, G4⟩ := Law.pack (X := X) hU ha N hb hb hr J' j1 Jb ((JJ r).trans hJr)
    (fun y => tendsto_nhds_unique (n1 _) (by simp only [P1]; exact tendsto_const_nhds))
    (fun y => tendsto_nhds_unique (n1 _) (by
      simp only [P2]
      exact lim_through U ((W.prod (s := Tree.two.sys W) (t := W.cell)).flip b ∘ₗ W.prod (X.opp a)) (j2 y)))
    (fun z hz => by
      have t := ((W.val (X.e a)).continuous_of_finiteDimensional.tendsto _).comp (lim_through U
        (W.condR (s := W.cell) (t := W.cell) (W.one _) ∘ₗ W.condR (s := Tree.two.sys W) (t := W.cell) (W.one _)) (n1 z))
      have t2 : Tendsto (fun _ : ℕ => W.val (X.e a) (W.condR (W.one _) (W.condR (W.one _) z))) U (𝓝 _) :=
        t.congr fun j => PK (k j) z hz
      exact tendsto_nhds_unique t2 tendsto_const_nhds)
  exact ⟨G, G1, G2, G3, fun y => by rw [G4, JJ]⟩
end results
end World
end OIBridge.Cells
#print axioms OIBridge.Cells.World.Law.pack
#print axioms OIBridge.Cells.World.corrected
#print axioms OIBridge.Cells.World.word
