import OIBridge.CellsHelper
namespace OIBridge.Cells
namespace World
open Filter Topology
variable {W : World}
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys
namespace Law
variable {Z : W.Labels}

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
