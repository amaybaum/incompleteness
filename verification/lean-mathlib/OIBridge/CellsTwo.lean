import OIBridge.CellsLists
import OIBridge.CellsWords
import OIBridge.CellsLinks
import OIBridge.CellsCounting

/-! # Strong links give a blank recorder for every question; two facts and principle 4 leave quantum bits

* `blank_everywhere`: in the common ground (`Common`), one strong link (`StrongLink`) gives every sharp
  question a record with a blank start. No counting rule and no assumption about joint readings is used.
* `two_or_three`, `three_numbers`: a cell has two or three numbers, and three with the balanced questions.
* `bits_of_two_facts`: with principle 4 the groups of `n` cells are `n` quantum bits. -/
namespace OIBridge.Cells
namespace World
open Module Filter Topology Matrix
open scoped ComplexOrder
variable {W : World}

section
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys
variable {Z : W.Labels} {X : W.Exact}

/-- **A reversing contact without a blank recorder anywhere** can be replaced by one that passes the test
of `Strong.no_strong`. -/
theorem tested (hU : W.Unlinked) (hno : ∀ {b}, W.Sharp b → ∀ G : Record X b, ¬ Coherent Z G.toContact)
    {a : W.V} (ha : W.Sharp a) (C : W.Contact) (hCc : Coherent Z C) (hk : Keeps X a C)
    (h1 : ∀ (s : Tree) z, C.ext (s.sys W) (Z.beside s a z) = Z.beside s a z)
    (h1' : ∀ y, C.g (W.prod a y) = W.prod a y)
    (h2 : ∀ y, C.g (W.prod (X.opp a) y) = W.prod (X.opp a) (X.rev y)) :
    ∃ R : W.P ≃ₗ[ℝ] W.P, (∀ (r : W.Read W.cell) z, W.condR r (R z) = X.rev (W.condR r z)) ∧
      ∀ x y, C.g (R.symm (C.g.symm (W.prod (X.rev x) (X.rev y)))) = W.prod x y := by
  have ha' := X.opp_sharp ha
  obtain ⟨R, B, r1, r2, r3, r4, b1, b2, b3, b4⟩ := word Z hU ha ha C hCc hk h1 h2 C hCc h1' h2
  rcases Repeat.halving (W.Ω_compact _) (W.Ω_span _) B b1 with ⟨k, J, -, hJm, hJ, hJJ, x, hx⟩ | ⟨q, hq, hl⟩
  · exfalso
    obtain ⟨G, hG, -⟩ := b4 (hyperfilter ℕ) k J.toLinearMap hJ (J x - x)
      (by rw [map_sub, u_sym hJm, sub_self]) (sub_ne_zero.2 hx)
      (by change J (J x - x) = _; rw [map_sub, hJJ]; abel)
    exact hno ha G hG
  -- an odd number of repetitions comes near to a contact whose word returns everything
  have rr : ∀ y, X.rev (X.rev y) = y := fun y => by
    change Strong.rev X (Strong.rev X y) = y
    simp only [Strong.rev_apply, map_sub, map_smul, X.u_c]; module
  have ro : ∀ j y, (X.rev ^ q j) y = X.rev y := fun j y => by
    obtain ⟨m, hm⟩ := hq j
    have : (X.rev ^ 2 : Module.End ℝ W.V) = 1 := LinearMap.ext fun y => by rw [pow_two]; exact rr y
    rw [hm, pow_succ, pow_mul, this, one_pow, one_mul]
  have h1q : ∀ (s : Tree) z, (C.often q).ext (s.sys W) (Z.beside s a z) = Z.beside s a z := fun s z =>
    Contact.often_fix_ext q (h1 s z)
  have h2q : ∀ y, (C.often q).g (W.prod (X.opp a) y) = W.prod (X.opp a) (X.rev y) := by
    let T : W.V ≃ₗ[ℝ] W.V := LinearEquiv.ofInvolutive X.rev rr
    have hT : ∀ (k : ℕ) y, (T ^ k) y = (X.rev ^ k) y := fun k => by
      induction k with
      | zero => exact fun _ => rfl
      | succ k ih => intro y; rw [pow_succ, pow_succ]; exact ih _
    intro y
    exact often_slice (B := T) q h2 (J := fun y => X.rev y) (fun y => by
      simp only [hT, ro]; exact tendsto_const_nhds) y
  obtain ⟨R', B', s1, s2, s3, s4, -, -, c3, -⟩ :=
    word Z hU ha ha (C.often q) (hCc.often q) (hk.often q) h1q h2q C hCc h1' h2
  refine ⟨R', s4, fun x y => ?_⟩
  -- the action on the recorder of the limit is the limit of the actions
  have inv : ∀ (k : ℕ) z, ((C.ext W.cell ^ k)).symm (Z.beside .leaf (X.opp a) z) =
      Z.beside .leaf (X.opp a) ((R ^ k).symm z) := by
    have p : ∀ (k : ℕ) z, (C.ext W.cell ^ k) (Z.beside .leaf (X.opp a) z) =
        Z.beside .leaf (X.opp a) ((R ^ k) z) := fun k => by
      induction k with
      | zero => exact fun _ => rfl
      | succ k ih => intro z; rw [pow_succ, pow_succ]; exact (congrArg _ (r1 z)).trans (ih _)
    intro k z
    exact (LinearEquiv.symm_apply_eq _).2 (by rw [p, LinearEquiv.apply_symm_apply])
  have inv' : ∀ z, ((C.often q).ext W.cell).symm (Z.beside .leaf (X.opp a) z) =
      Z.beside .leaf (X.opp a) (R'.symm z) := fun z => by
    exact (LinearEquiv.symm_apply_eq _).2 (by rw [s1, LinearEquiv.apply_symm_apply])
  have lim1 : ∀ z, Tendsto (fun j => (R ^ q j).symm z) late (𝓝 (R'.symm z)) := by
    -- read off the second factor
    let rd : W.E (W.comp (W.comp W.cell W.cell) W.cell) →ₗ[ℝ] W.P :=
      W.condL (s := W.cell) (t := W.comp W.cell W.cell) (W.one _) ∘ₗ
        (Z.rel (.node .leaf (.node .leaf .leaf)) (.node .two .leaf) (Equiv.sumAssoc _ _ _).symm).symm.toLinearMap
    have hrd : ∀ z : W.P, rd (Z.beside .leaf (X.opp a) z) = z := fun z => by
      exact (congrArg (W.condL (s := W.cell) (t := W.comp W.cell W.cell) (W.one _))
        (LinearEquiv.symm_apply_apply (Z.rel (.node .leaf (.node .leaf .leaf)) (.node .two .leaf)
          (Equiv.sumAssoc _ _ _).symm) (W.prod (X.opp a) z))).trans (margR_prod ha'.1 z)
    intro z
    have h5 := lin_late rd (Contact.often_ext_symm C q W.cell (Z.beside .leaf (X.opp a) z))
    simp only [inv] at h5
    rw [inv', hrd] at h5
    simpa only [hrd] using h5
  have pw : ∀ (k : ℕ) x y, C.g ((R ^ k).symm (C.g.symm (W.prod ((X.rev ^ k) x) ((X.rev ^ k) y)))) =
      W.prod ((B ^ k) x) y := by
    have cB : ∀ x, B (X.rev x) = X.rev (B x) := fun x => by
      change B (Strong.rev X x) = Strong.rev X (B x)
      rw [Strong.rev_apply, Strong.rev_apply, map_sub, map_smul, Exact.sym_c B b1, u_sym b1]
    have cBk : ∀ (k : ℕ) x, (B ^ k) (X.rev x) = X.rev ((B ^ k) x) := fun k => by
      induction k with
      | zero => exact fun _ => rfl
      | succ k ih => intro x; rw [pow_succ]; exact (congrArg _ (cB x)).trans (ih _)
    intro k
    induction k with
    | zero => intro x y; exact C.g.apply_symm_apply _
    | succ k ih =>
      intro x y
      have e1 : ∀ z, (R ^ (k+1)).symm z = R.symm ((R ^ k).symm z) := fun z => by
        rw [LinearEquiv.symm_apply_eq, pow_succ]
        change z = (R ^ k) (R (R.symm _)); simp
      have e2 := ih (X.rev x) (X.rev y)
      have e3 : ∀ y, (X.rev ^ (k+1)) y = (X.rev ^ k) (X.rev y) := fun y => by rw [pow_succ]; rfl
      rw [e1, e3, e3]
      have e4 : (R ^ k).symm (C.g.symm (W.prod ((X.rev ^ k) (X.rev x)) ((X.rev ^ k) (X.rev y)))) =
          C.g.symm (W.prod ((B ^ k) (X.rev x)) (X.rev y)) := by rw [← e2, LinearEquiv.symm_apply_apply]
      rw [e4, cBk, b3, pow_succ']; rfl
  -- so the limit law of the word does nothing
  have l1 : Tendsto (fun j => W.prod ((B ^ q j) x) y) late
      (𝓝 (C.g (R'.symm (C.g.symm (W.prod (X.rev x) (X.rev y)))))) := by
    have := lin_late C.g.toLinearMap (lim1 (C.g.symm (W.prod (X.rev x) (X.rev y))))
    refine this.congr fun j => ?_
    rw [← pw, ro, ro]; rfl
  exact tendsto_nhds_unique l1 (lin_late ((W.prod (s := W.cell) (t := W.cell)).flip y) (hl x))

/-- **Fact 1 gives blank recorders.** Exact questions, a sharp cell linked to nothing, and for every
sharp question a record that can be undone also when linked: if one of these contacts gives a strong
link, every sharp question has a record with a blank start. -/
theorem blank_everywhere (H : Common W Z) (hs : StrongLink Z H.X) {a : W.V} (ha : W.Sharp a) :
    ∃ G : Record H.X a, Coherent Z G.toContact := by
  have hU := H.unlinked
  -- each question: a blank start, or a contact that turns every start
  have two : ∀ {a}, W.Sharp a → ∀ G : Rec Z H.X a, (∃ G : Record H.X a, Coherent Z G.toContact) ∨
      ∃ C : W.Contact, Coherent Z C ∧ Keeps H.X a C ∧
        (∀ (s : Tree) z, C.ext (s.sys W) (Z.beside s a z) = Z.beside s a z) ∧
        (∀ y, C.g (W.prod a y) = W.prod a y) ∧
        ∀ y, C.g (W.prod (H.X.opp a) y) = W.prod (H.X.opp a) (H.X.rev y) := by
    intro a ha G
    obtain ⟨C, c1, c2, c3, T, T', t1, t2, t3⟩ := corrected Z hU ha G
    have hT : ∀ y, T y ∈ W.K ↔ y ∈ W.K := slice_mem ha.1 t1
    have hT' : ∀ y, T' y ∈ W.K ↔ y ∈ W.K := slice_mem (H.X.opp_sharp ha).1 t2
    have c1' : ∀ y, C.g (W.prod a y) = W.prod a y := corrected_pair Z c1 c3
    have o1 : T' G.r = H.X.opp (T G.r) := by
      refine Strong.opposite (f := G.f) (Exact.sym_sharp (X := H.X) T hT G.r_sharp)
        (Exact.sym_sharp (X := H.X) T' hT' G.r_sharp) ?_ ?_
      · have := G.rec_yes; rw [t1] at this; exact (congrArg _ (margR_prod ha.1 _)).symm.trans this
      · have := G.rec_no
        exact (congrArg _ ((congrArg _ (t2 G.r)).trans (margR_prod (H.X.opp_sharp ha).1 _))).symm.trans this
    have o2 : (T'.trans T.symm) G.r = H.X.opp G.r := by
      change T.symm (T' G.r) = _
      rw [o1, Exact.sym_opp (X := H.X) T.symm (fun x => by rw [← hT]; simp), LinearEquiv.symm_apply_apply]
    obtain ⟨n, -, ⟨G', -, h, -⟩ | ⟨G', e, h3, h4⟩⟩ :=
      blank_or_universal (X := H.X) ha c1 c2 c1' (B := T'.trans T.symm) t3 G.r_sharp o2
    · exact .inl ⟨G', h⟩
    · refine .inr ⟨C.often n, c1.often n, Keeps.often n c2, fun s z => Contact.often_fix_ext n (c3 s z), ?_, ?_⟩
      · rw [← e]; exact h3
      · intro y; rw [← e]; exact (h4 y).trans (congrArg _ (Strong.rev_apply y).symm)
  -- some question has one
  have one : ∃ b, W.Sharp b ∧ ∃ G : Record H.X b, Coherent Z G.toContact := by
    by_contra hno
    have hno' : ∀ {b}, W.Sharp b → ∀ G : Record H.X b, ¬ Coherent Z G.toContact :=
      fun hb G h => hno ⟨_, hb, G, h⟩
    obtain ⟨a, ha, G, x, hx, hm⟩ := hs
    rcases two ha G with ⟨G', h⟩ | ⟨C, c1, c2, c3, c4, c5⟩
    · exact hno' ha G' h
    obtain ⟨R, r1, r2⟩ := tested hU hno' ha C c1 c2 c3 c4 c5
    exact hm (Strong.no_strong hU C.g_mem ha c2 c4 c5 r1 r2 G.toPlain hx.1)
  obtain ⟨b, hb, g, hg⟩ := one
  rcases two ha (H.G ha) with h | ⟨C, c1, c2, c3, c4, c5⟩
  · exact h
  · obtain ⟨G, h, -⟩ := blank_transfer Z hU ha hb C c1 c2 c4 c5 g hg
    exact ⟨G, h⟩

/-- **Two or three numbers** describe a cell, once there is one strong link. -/
theorem two_or_three (H : Common W Z) (hs : StrongLink Z H.X) : finrank ℝ W.V0 = 2 ∨ finrank ℝ W.V0 = 3 :=
  Dim.dim_two_or_three (X := H.X) (fun ha => (blank_everywhere H hs ha).choose) H.unlinked

/-- **Three numbers**, with the three balanced questions. -/
theorem three_numbers (H : Common W Z) (hs : StrongLink Z H.X) (h3 : ThreeEven H.X) : finrank ℝ W.V0 = 3 :=
  Dim.dim_three (X := H.X) (fun ha => (blank_everywhere H hs ha).choose) H.unlinked h3

/-- the six principles, from the two facts and principle 4 -/
theorem principles_of_two_facts (H : Common W Z) (hs : StrongLink Z H.X) (h3 : ThreeEven H.X)
    (h4 : NoCovert Z H.X) : ∃ P : W.Principles, P.X = H.X :=
  principles_of_even (X := H.X) (fun ha => (blank_everywhere H hs ha).choose)
    (fun ha => (blank_everywhere H hs ha).choose_spec) H.unlinked h3 h4
end

end World
end OIBridge.Cells

/-! # The main theorems of Round 5

* `two_facts_rules`: common ground, one strong link, three balanced questions and the two general rules
  leave exactly `n` quantum bits, for every number of cells; single-cell readings are enough for every
  group (`notes_of_two_facts`).
* `two_facts_covert`: the same with principle 4 in place of the two rules. -/
namespace OIBridge.Cells
namespace World
open Module Matrix
open scoped ComplexOrder
variable {W : World}

/-- What "the cells are `n` quantum bits" means: a matrix for each state of a row of `n + 1` cells and
one for each reading of a cell; different states have different matrices; the matrices of the states are
exactly the density matrices; readings follow the trace rule; readings have matrices between `0` and `1`;
the question of a sharp state has the matrix of that state. -/
def AreBits (X : W.Exact) : Prop :=
  ∃ (ρ : ∀ n, W.E (W.chain n) →ₗ[ℝ] Matrix (Fin (n + 1) → Fin 2) (Fin (n + 1) → Fin 2) ℂ)
    (eff : W.Read W.cell → Matrix (Fin 2) (Fin 2) ℂ),
    (∀ n, Function.Injective (ρ n)) ∧
    (∀ n, ρ n '' W.Ω (W.chain n) = {D | D.PosSemidef ∧ D.trace = 1}) ∧
    (∀ n (r : Fin (n + 1) → W.Read W.cell) (x : W.E (W.chain n)),
      (W.val (W.jr n r) x : ℂ) = (ρ n x * ten fun i => eff (r i)).trace) ∧
    (∀ r, (eff r).PosSemidef ∧ (1 - eff r).PosSemidef) ∧
    ∀ a, W.Sharp a → (ten fun _ : Fin 1 => eff (X.e a)) = ρ 0 a

variable {Z : W.Labels} (H : Common W Z) (hs : StrongLink Z H.X) (h3 : ThreeEven H.X)
include hs h3

/-- **With principle 4.** -/
theorem two_facts_covert (h4 : NoCovert Z H.X) : AreBits H.X := by
  obtain ⟨P, e⟩ := principles_of_two_facts H hs h3 h4
  have := six_principles P Z.regroup
  rw [e] at this
  exact this

/-- With principle 4, too, single-cell readings are enough for every group of cells. -/
theorem notes_covert (h4 : NoCovert Z H.X) : W.Notes := by
  obtain ⟨P, -⟩ := principles_of_two_facts H hs h3 h4
  exact notes_of_principles P Z.regroup Z.onlyCells

/-- **Single-cell readings are enough for every group of cells**: a conclusion, not an assumption. -/
theorem notes_of_two_facts (h : CountAlike W Z) : W.Notes :=
  notes_of_rules H.X H.unlinked (fun ha => (blank_everywhere H hs ha).choose) (three_numbers H hs h3) h
    Z.groups.2

/-- **Two facts and two rules leave exactly `n` quantum bits.** -/
theorem two_facts_rules (h : CountAlike W Z) : AreBits H.X := by
  have N := notes_of_two_facts H hs h3 h
  obtain ⟨P, e⟩ := Full.six ⟨H.X, fun ha => (blank_everywhere H hs ha).choose, H.unlinked, N⟩
  have := six_principles P Z.regroup
  rw [e] at this
  exact this

end World
end OIBridge.Cells

#print axioms OIBridge.Cells.World.blank_everywhere
#print axioms OIBridge.Cells.World.two_or_three
#print axioms OIBridge.Cells.World.three_numbers
#print axioms OIBridge.Cells.World.sep_of_rules
#print axioms OIBridge.Cells.World.notes_of_two_facts
#print axioms OIBridge.Cells.World.notes_covert
#print axioms OIBridge.Cells.World.two_facts_covert
#print axioms OIBridge.Cells.World.two_facts_rules
