import OIBridge.CellsWords

/-! # Three cells: contacts at chosen places, and a helper that always returns

* `Law.c12`, `Law.c13`, `Law.c23`: a law of a pair, used on two of the three cells `((1 2) 3)`.
* `Law.pack`: a law of three cells that does nothing if cell 1 is in `a`, acts on cell 2 by `J` if cell 1
  is in the opposite state, and gives cell 3 (the helper) back in both cases, is a contact of cells 1
  and 2 that records the question of `a` and has a blank start. The helper is given back always, also if
  the pair is linked: this is a conclusion.
* `blank_transfer`: one question with a blank recorder gives a blank recorder to every question that has a
  universal one. -/
namespace OIBridge.Cells
namespace World
variable {W : World}
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys

/-- A sharp state is no mixture. -/
theorem sharp_half (X : W.Exact) {y p q : W.V} (hy : W.Sharp y) (hp : p ∈ W.K) (hq : q ∈ W.K)
    (h : p + q = y + y) : p = y := by
  refine X.yes_only hy p hp ?_
  have h1 := congrArg (W.val (X.e y)) h
  rw [map_add, map_add, X.yes hy] at h1
  linarith [val_le_one (X.e y) hp, val_le_one (X.e y) hq]

/-- A linear map that is never negative on states and is 0 at `a` and at the opposite state is 0. -/
theorem zero_of_two (X : W.Exact) {a : W.V} {k : W.V →ₗ[ℝ] ℝ} (h : ∀ x ∈ W.K, 0 ≤ k x) (h1 : k a = 0)
    (h2 : k (X.opp a) = 0) {x : W.V} (hx : x ∈ W.K) : k x = 0 := by
  have e : k x + k (X.opp x) = k a + k (X.opp a) := by
    rw [← map_add, ← map_add]; congr 1; simp only [Exact.opp]; abel
  linarith [h x hx, h _ (Exact.opp_mem (X := X) hx)]

namespace Law
variable {Z : W.Labels} {X : W.Exact} {a b r z : W.V}

/-! ### The helper always returns -/

section branch
variable {N : Law Z (.node .leaf .two)} (hU : W.Unlinked)

include hU in
/-- if the last two cells return when cell 1 is in `a` and in the opposite state, they always return -/
theorem back_two (X : W.Exact) {a y z : W.V} (hy : W.Sharp y) (hz : W.Sharp z)
    (h1 : N.L0 (W.prod a (W.prod y z)) = W.prod a (W.prod y z))
    (h2 : N.L0 (W.prod (X.opp a) (W.prod y z)) = W.prod (X.opp a) (W.prod y z)) (ha : W.Sharp a) :
    N.Back (W.prod y z) (W.prod y z) := by
  have hm : W.prod y z ∈ W.Ω (W.comp W.cell W.cell) := W.prod_mem hy.1 hz.1
  let P : W.V →ₗ[ℝ] W.P := W.condL (W.one _) ∘ₗ N.L0.toLinearMap ∘ₗ
    (W.prod (s := W.cell) (t := W.comp W.cell W.cell)).flip (W.prod y z)
  have hP : ∀ x ∈ W.K, P x ∈ W.Ω _ := fun x hx => W.condL_one_mem ((N.mem0 _).2 (W.prod_mem hx hm))
  have pa : P a = W.prod y z := (congrArg _ h1).trans (margR_prod ha.1 _)
  have pb : P (X.opp a) = W.prod y z := (congrArg _ h2).trans (margR_prod (X.opp_sharp ha).1 _)
  intro x hx
  change P x = W.prod y z
  have hx' := Exact.opp_mem (X := X) hx
  have e : P x + P (X.opp x) = W.prod y z + W.prod y z := by
    have : x + X.opp x = a + X.opp a := by simp only [Exact.opp]; abel
    rw [← map_add, this, map_add, pa, pb]
  have e1 : margL (P x) = y := by
    refine sharp_half X hy (W.condR_one_mem (hP x hx)) (W.condR_one_mem (hP _ hx')) ?_
    rw [← map_add, e, map_add, margL_prod _ hz.1]
  obtain ⟨σ, hσ, e2⟩ := hU.left (hP x hx) hy e1
  have e3 : margR (P x) = z := by
    refine sharp_half X hz (W.condL_one_mem (hP x hx)) (W.condL_one_mem (hP _ hx')) ?_
    rw [← map_add, e, map_add, margR_prod hy.1]
  rw [e2, margR_prod hy.1] at e3
  rw [e2, e3]

/-- One answer `f` of cell 2 after the law leaves cell 1 in the sharp state `d`, linked to nothing. -/
theorem answer {J : W.V → W.V} (hU : W.Unlinked) (X : W.Exact) {a y z : W.V} (ha : W.Sharp a) (hy : y ∈ W.K) (hz : z ∈ W.K)
    (h1 : N.L0 (W.prod a (W.prod y z)) = W.prod a (W.prod y z))
    (h2 : N.L0 (W.prod (X.opp a) (W.prod y z)) = W.prod (X.opp a) (W.prod (J y) z))
    (f h : W.Read W.cell) {d : W.V} (hd : W.Sharp d) (hh : ∀ x ∈ W.K, W.val h x = 0 → x = d)
    (q1 : W.val h a * W.val f y = 0) (q2 : W.val h (X.opp a) * W.val f (J y) = 0)
    (s : Tree) {x : W.E ((Tree.node .leaf s).sys W)} (hx : x ∈ W.Ω _) :
    ∃ p : ℝ, 0 ≤ p ∧ ∃ σ ∈ W.Ω (s.sys W), W.condR (W.joint f (W.one W.cell))
      (Z.mid .leaf .two s (N.L s (Z.mid .leaf s .two (W.prod x (W.prod y z))))) = p • W.prod d σ := by
  have hm : W.prod y z ∈ W.Ω (W.comp W.cell W.cell) := W.prod_mem hy hz
  set S := Z.mid .leaf .two s (N.L s (Z.mid .leaf s .two (W.prod x (W.prod y z)))) with hS
  have hSm : S ∈ W.Ω _ := (Z.rel_mem _ _ _ _).2 ((N.mem _ _).2 ((Z.rel_mem _ _ _ _).2 (W.prod_mem hx hm)))
  obtain ⟨p, hp, Y, hY, e⟩ := W.condR_mem (W.joint f (W.one W.cell)) hSm
  let k : W.V →ₗ[ℝ] ℝ := W.val h ∘ₗ W.condR (W.joint f (W.one W.cell)) ∘ₗ N.L0.toLinearMap ∘ₗ
    (W.prod (s := W.cell) (t := W.comp W.cell W.cell)).flip (W.prod y z)
  have k0 : ∀ x ∈ W.K, 0 ≤ k x := fun x hx => by
    obtain ⟨p, hp, Y, hY, e⟩ := W.condR_mem (W.joint f (W.one W.cell)) ((N.mem0 _).2 (W.prod_mem hx hm))
    change 0 ≤ W.val h (W.condR _ (N.L0 _))
    exact (mul_nonneg hp (W.val_nonneg h hY)).trans_eq (((congrArg (W.val h) e).trans (map_smul _ _ _)).symm)
  have vj : ∀ y, W.val (W.joint f (W.one W.cell)) (W.prod y z) = W.val f y := fun y => by
    rw [W.val_joint]; exact congrArg _ (margL_prod y hz)
  have ka : k a = 0 := by
    change W.val h (W.condR _ (N.L0 (W.prod a (W.prod y z)))) = 0
    rw [h1, W.condR_prod, vj, map_smul, smul_eq_mul, mul_comm]; exact q1
  have kb : k (X.opp a) = 0 := by
    change W.val h (W.condR _ (N.L0 (W.prod (X.opp a) (W.prod y z)))) = 0
    rw [h2, W.condR_prod, vj, map_smul, smul_eq_mul, mul_comm]; exact q2
  have kx := zero_of_two X k0 ka kb (W.condR_one_mem hx)
  have key : W.condR (W.one (s.sys W)) (W.condR (W.joint f (W.one W.cell)) S) =
      W.condR (W.joint f (W.one W.cell)) (N.L0 (W.prod (W.condR (W.one (s.sys W)) x) (W.prod y z))) := by
    rw [hS, Z.cond_mid, N.nat s _ (.one _), Z.cond_mid_prod]
  have e2 : p * W.val h (margL Y) = 0 := by
    rw [← smul_eq_mul, ← map_smul, margL, ← map_smul, ← e, key]; exact kx
  rcases mul_eq_zero.1 e2 with h0 | h0
  · obtain ⟨σ, hσ⟩ := W.Ω_nonempty (s.sys W)
    exact ⟨0, le_rfl, σ, hσ, by rw [e, h0, zero_smul, zero_smul]⟩
  · obtain ⟨σ, hσ, e3⟩ := hU.left hY hd (hh _ (W.condR_one_mem hY) h0)
    exact ⟨p, hp, σ, hσ, by rw [e, e3]⟩
end branch

section pack
variable (hU : W.Unlinked) (ha : W.Sharp a) (hz : W.Sharp z) (hb : W.Sharp b) (hr : W.Sharp r)
  {M : Law Z (.node .two .leaf)} {J : W.V ≃ₗ[ℝ] W.V}
  (h1 : ∀ y, M.L0 (W.prod (W.prod a y) z) = W.prod (W.prod a y) z)
  (h2 : ∀ y, M.L0 (W.prod (W.prod (X.opp a) y) z) = W.prod (W.prod (X.opp a) (J y)) z)
  (hJb : J b = b) (hJr : J r = X.opp r)

include ha hz h2 in
theorem pack_mem (y) : J y ∈ W.K ↔ y ∈ W.K := by
  have ho := (X.opp_sharp ha).1
  have m : ∀ y, W.prod (W.prod (X.opp a) y) z ∈ W.Ω (W.comp (W.comp W.cell W.cell) W.cell) ↔ y ∈ W.K := fun y =>
    ⟨fun h => by
      have h3 := W.condL_one_mem (W.condR_one_mem h)
      rwa [show W.condR (W.one _) (W.prod (W.prod (X.opp a) y) z) = W.prod (X.opp a) y from margL_prod _ hz.1,
        show W.condL (W.one _) (W.prod (X.opp a) y) = y from margR_prod ho y] at h3,
      fun h => W.prod_mem (W.prod_mem ho h) hz.1⟩
  rw [← m, ← h2, ← m]; exact M.mem0 _

include hU ha hz hb hr h1 h2 hJb hJr in
/-- **The helper always returns.** -/
theorem pack_back : M.Back z z := by
  let N : Law Z (.node .leaf .two) := M.conj (Equiv.sumAssoc Unit Unit Unit)
  have hN : ∀ x y z, N.L0 (W.prod x (W.prod y z)) = Z.csa .leaf .leaf .leaf (M.L0 (W.prod (W.prod x y) z)) :=
    fun x y z => congrArg (fun q => Z.csa .leaf .leaf .leaf (M.L0 q)) (Z.asc_prod (s := .leaf) (t := .leaf) (p := .leaf) x y z)
  have n1 : ∀ y, N.L0 (W.prod a (W.prod y z)) = W.prod a (W.prod y z) := fun y => by
    rw [hN, h1]; exact Z.csa_prod (s := .leaf) (t := .leaf) (p := .leaf) a y z
  have n2 : ∀ y, N.L0 (W.prod (X.opp a) (W.prod y z)) = W.prod (X.opp a) (W.prod (J y) z) := fun y => by
    rw [hN, h2]; exact Z.csa_prod (s := .leaf) (t := .leaf) (p := .leaf) (X.opp a) (J y) z
  have n2b := n2 b
  rw [hJb] at n2b
  have hR := Rigid.pair Z X hU hb hz
  have B1 : N.Back (W.prod b z) (W.prod b z) := back_two hU X hb hz (n1 b) n2b ha
  have B2 : N.inv.Back (W.prod b z) (W.prod b z) := back_two hU X hb hz
    ((LinearEquiv.symm_apply_eq _).2 (n1 b).symm) ((LinearEquiv.symm_apply_eq _).2 n2b.symm) ha
  let φ := drop hR hR B1 B2
  have sa := X.opp_sharp ha
  have sr := X.opp_sharp hr
  have hJr' : J (X.opp r) = r := by rw [Exact.sym_opp _ (pack_mem ha hz h2), hJr, Exact.opp_opp]
  have v0 : ∀ (e : W.Read W.cell) x, x ∈ W.K → W.val (W.compl e) x = 1 - W.val e x := fun e x hx => by
    rw [W.val_compl, LinearMap.sub_apply, W.Ω_unit hx]
  -- the chance that the helper isn't in `z`
  let q : W.P →ₗ[ℝ] ℝ := W.val (W.compl (X.e z)) ∘ₗ W.condL (W.one _) ∘ₗ M.L0.toLinearMap ∘ₗ
    (W.prod (s := W.comp W.cell W.cell) (t := W.cell)).flip z
  have hq : ∀ x, q x = W.val (W.compl (X.e z)) (W.condL (W.one _) (M.L0 (W.prod x z))) := fun _ => rfl
  have q0 : ∀ x ∈ W.Ω _, 0 ≤ q x := fun x hx =>
    W.val_nonneg _ (W.condL_one_mem ((M.mem0 _).2 (W.prod_mem hx hz.1)))
  have zz : W.val (W.compl (X.e z)) z = 0 := by rw [v0 _ _ hz.1, X.yes hz, sub_self]
  have qa : ∀ σ ∈ W.K, q (W.prod a σ) = 0 := fun σ hσ => by
    rw [hq, h1]; exact (congrArg _ (margR_prod (W.prod_mem ha.1 hσ) z)).trans zz
  have qb : ∀ σ ∈ W.K, q (W.prod (X.opp a) σ) = 0 := fun σ hσ => by
    rw [hq, h2]
    exact (congrArg _ (margR_prod (W.prod_mem sa.1 ((pack_mem ha hz h2 σ).2 hσ)) z)).trans zz
  intro x hx
  obtain ⟨x0, hx0, ex⟩ : ∃ x0 ∈ W.Ω _, N.dropMap (W.prod b z) .leaf x0 = x :=
    ⟨(φ.L .leaf).symm x, by rw [← φ.mem .leaf, LinearEquiv.apply_symm_apply]; exact hx,
      (φ.L .leaf).apply_symm_apply x⟩
  -- the start `y` of cell 2 when it is ignored afterwards
  let E : W.V → W.P := fun y => N.dropMap (W.prod y z) .leaf x0
  have lin : ∀ y y', E y + E y' = E (y + y') := fun y y' => by
    simp only [E, dropMap_apply, map_add, LinearMap.add_apply]
  have hE' : E (X.opp b) ∈ W.Ω _ :=
    dropMap_mem (Rigid.pair Z X hU (X.opp_sharp hb) hz) .leaf hx0
  have hsum : x + E (X.opp b) = E r + E (X.opp r) := by
    rw [← ex, lin b, lin r]; congr 1; simp only [Exact.opp]; abel
  -- cell 2 in `r` or its opposite: cell 1 is left in `a` or its opposite
  have split : ∀ y (f : W.Read W.cell), E y =
      W.condR (W.joint f (W.one W.cell)) (Z.mid .leaf .two .leaf (N.L .leaf (Z.mid .leaf .leaf .two (W.prod x0 (W.prod y z))))) +
      W.condR (W.joint (W.compl f) (W.one W.cell))
        (Z.mid .leaf .two .leaf (N.L .leaf (Z.mid .leaf .leaf .two (W.prod x0 (W.prod y z))))) := fun y f => by
    have e1 := Z.joint_eq (s := .node .leaf .leaf) (t := .leaf) (p := .leaf) f (W.one _)
      (Z.mid .leaf .two .leaf (N.L .leaf (Z.mid .leaf .leaf .two (W.prod x0 (W.prod y z)))))
    have e2 := Z.joint_eq (s := .node .leaf .leaf) (t := .leaf) (p := .leaf) (W.compl f) (W.one _)
      (Z.mid .leaf .two .leaf (N.L .leaf (Z.mid .leaf .leaf .two (W.prod x0 (W.prod y z)))))
    have e3 := Z.one_eq (s := .node .leaf .leaf) (t := .leaf) (p := .leaf)
      (Z.mid .leaf .two .leaf (N.L .leaf (Z.mid .leaf .leaf .two (W.prod x0 (W.prod y z)))))
    refine e3.trans (Eq.trans ?_ (congrArg₂ (· + ·) e1 e2).symm)
    rw [W.condR_compl]; abel
  have ea0 : W.val (X.e a) (X.opp a) = 0 := X.no ha
  have er0 : W.val (X.e r) (X.opp r) = 0 := X.no hr
  have ca : W.val (W.compl (X.e a)) a = 0 := by rw [v0 _ _ ha.1, X.yes ha, sub_self]
  have cr : W.val (W.compl (X.e r)) r = 0 := by rw [v0 _ _ hr.1, X.yes hr, sub_self]
  have oa : ∀ x ∈ W.K, W.val (W.compl (X.e a)) x = 0 → x = a := fun x hx h => by
    rw [v0 _ _ hx] at h; exact X.yes_only ha x hx (by linarith)
  have ob : ∀ x ∈ W.K, W.val (X.e a) x = 0 → x = X.opp a := X.no_only ha
  have q1 : q (E r) = 0 := by
    obtain ⟨p, -, σ, hσ, e⟩ := answer (N := N) (J := J) hU X ha hr.1 hz.1 (n1 r) (n2 r) (X.e r) (W.compl (X.e a)) ha oa
      (by rw [ca, zero_mul]) (by rw [hJr, er0, mul_zero]) .leaf hx0
    obtain ⟨p', -, σ', hσ', e'⟩ := answer (N := N) (J := J) hU X ha hr.1 hz.1 (n1 r) (n2 r) (W.compl (X.e r)) (X.e a) sa ob
      (by rw [cr, mul_zero]) (by rw [ea0, zero_mul]) .leaf hx0
    rw [split r (X.e r), e, e', map_add, map_smul, map_smul, qa σ hσ, qb σ' hσ', smul_zero, smul_zero, add_zero]
  have q2 : q (E (X.opp r)) = 0 := by
    obtain ⟨p, -, σ, hσ, e⟩ := answer (N := N) (J := J) hU X ha sr.1 hz.1 (n1 _) (n2 _) (X.e r) (X.e a) sa ob
      (by rw [er0, mul_zero]) (by rw [ea0, zero_mul]) .leaf hx0
    obtain ⟨p', -, σ', hσ', e'⟩ := answer (N := N) (J := J) hU X ha sr.1 hz.1 (n1 _) (n2 _) (W.compl (X.e r)) (W.compl (X.e a)) ha oa
      (by rw [ca, zero_mul]) (by rw [hJr', cr, mul_zero]) .leaf hx0
    rw [split _ (X.e r), e, e', map_add, map_smul, map_smul, qb σ hσ, qa σ' hσ', smul_zero, smul_zero, add_zero]
  have q3 := congrArg q hsum
  rw [map_add, map_add, q1, q2, add_zero] at q3
  have q4 : q x = 0 := by linarith [q0 x hx, q0 _ hE']
  have hm := W.condL_one_mem ((M.mem0 _).2 (W.prod_mem hx hz.1))
  refine X.yes_only hz _ hm ?_
  rw [hq, v0 _ _ hm] at q4; linarith

/-- the statistics of the question of `a` on cell 1 are kept -/
def Keep1 (X : W.Exact) (a : W.V) (M : Law Z (.node .two .leaf)) : Prop :=
  ∀ x ∈ W.Ω (W.comp (W.comp W.cell W.cell) W.cell),
    W.val (X.e a) (W.condR (W.one _) (W.condR (W.one _) (M.L0 x))) =
      W.val (X.e a) (W.condR (W.one _) (W.condR (W.one _) x))

include hU ha hz hb hr h1 h2 hJb hJr in
/-- **Package lemma.** A law of three cells whose helper is given back if cell 1 is in `a` or in the
opposite state is a contact of cells 1 and 2 that records the question of `a`, with the blank start `b`. -/
theorem pack (hk : Keep1 X a M) : ∃ G : Record X a, Coherent Z G.toContact ∧ G.w = b ∧
    (∀ y, G.g (W.prod a y) = W.prod a y) ∧ (∀ y, G.g (W.prod (X.opp a) y) = W.prod (X.opp a) (J y)) ∧
    ∀ x, M.L0 (W.prod x z) = W.prod (G.g x) z := by
  have sa := X.opp_sharp ha
  have hJm := pack_mem ha hz h2
  have R := Rigid.sharp hU hz
  have B1 : M.Back z z := pack_back hU ha hz hb hr h1 h2 hJb hJr
  have B2 : M.inv.Back z z := by
    refine pack_back (X := X) (J := J.symm) hU ha hz hb hr (fun y => ?_) (fun y => ?_) ?_ ?_
    · exact (LinearEquiv.symm_apply_eq _).2 (h1 y).symm
    · exact (LinearEquiv.symm_apply_eq _).2 (by rw [h2, LinearEquiv.apply_symm_apply])
    · rw [LinearEquiv.symm_apply_eq, hJb]
    · rw [LinearEquiv.symm_apply_eq, Exact.sym_opp _ hJm, hJr, Exact.opp_opp]
  obtain ⟨C, hC, e0, -⟩ := toContact (drop R R B1 B2)
  have hL : ∀ x, M.L0 (W.prod x z) = W.prod (C.g x) z := fun x => by
    rw [e0]; exact drop_L0 R R B1 B2 x
  have inj : ∀ x y : W.P, W.prod x z = W.prod y z → x = y := fun x y h => by
    have := congrArg margL h
    rwa [margL_prod _ hz.1, margL_prod _ hz.1] at this
  have g1 : ∀ y, C.g (W.prod a y) = W.prod a y := fun y => inj _ _ ((hL _).symm.trans (h1 y))
  have g2 : ∀ y, C.g (W.prod (X.opp a) y) = W.prod (X.opp a) (J y) := fun y => inj _ _ ((hL _).symm.trans (h2 y))
  refine ⟨{ C with
    keeps := fun x hx => ?_
    r := r
    r_sharp := hr
    f := X.e r
    rec_yes := ?_
    rec_no := ?_
    w := b
    w_sharp := hb
    none := ?_ }, hC, rfl, g1, g2, hL⟩
  · have := hk _ (W.prod_mem hx hz.1)
    rw [hL] at this
    rwa [show W.condR (W.one _) (W.prod (C.g x) z) = C.g x from margL_prod _ hz.1,
      show W.condR (W.one _) (W.prod x z) = x from margL_prod _ hz.1] at this
  · rw [g1]; exact (congrArg _ (margR_prod ha.1 r)).trans (X.yes hr)
  · refine (congrArg (fun q => W.val (X.e r) (W.condL (W.one _) q)) (g2 r)).trans ?_
    rw [hJr]; exact (congrArg _ (margR_prod sa.1 _)).trans (X.no hr)
  · refine (congrArg _ (g1 b)).trans ((margR_prod ha.1 b).trans ?_)
    refine Eq.symm ((congrArg _ (g2 b)).trans ?_)
    rw [hJb]; exact margR_prod sa.1 b
end pack

/-! ### Contacts at chosen places among three cells -/

/-- on cells 1 and 2 -/
def c12 (M : Law Z .two) : Law Z (.node .two .leaf) := M.wide .leaf
/-- on cell 1 and cell 3 -/
def c13 (M : Law Z .two) : Law Z (.node .two .leaf) := (M.wide .leaf).conj (Labels.midσ .leaf .leaf .leaf)
/-- `((i j) k)` seen as `((k i) j)` -/
def turn3 : (Tree.node .two .leaf).L ≃ (Tree.node .two .leaf).L :=
  (Equiv.sumComm (Unit ⊕ Unit) Unit).trans (Equiv.sumAssoc Unit Unit Unit).symm
/-- on cell 2 and cell 3 -/
def c23 (M : Law Z .two) : Law Z (.node .two .leaf) := (M.wide .leaf).conj turn3

section places
variable (hU : W.Unlinked) (M : Law Z .two) {x y h x' y' : W.V}

theorem c13_L0 (v) : (c13 M).L0 v = Z.mid .leaf .leaf .leaf (M.L .leaf (Z.mid .leaf .leaf .leaf v)) := by
  refine congrArg (fun q => Z.mid .leaf .leaf .leaf (M.L .leaf q)) ?_
  exact Z.re (by rintro ((_ | _) | _) <;> rfl) v

theorem c23_L0 (v) : (c23 M).L0 v = Z.asc .leaf .leaf .leaf (Z.com .two .leaf (M.L .leaf
    (Z.com .leaf .two (Z.csa .leaf .leaf .leaf v)))) := by
  have e1 : ∀ v, Z.rel (.node .two .leaf) (.node .two .leaf) turn3.symm v =
      Z.com .leaf .two (Z.csa .leaf .leaf .leaf v) := fun v => by
    rw [Z.rr]; exact Z.re (by rintro ((_ | _) | _) <;> rfl) v
  have e2 : ∀ v, Z.rel (.node .two .leaf) (.node .two .leaf) turn3 v =
      Z.asc .leaf .leaf .leaf (Z.com .two .leaf v) := fun v => by
    rw [Z.rr]; exact Z.re (by rintro ((_ | _) | _) <;> rfl) v
  refine (e2 _).trans ?_
  exact congrArg (fun q => Z.asc .leaf .leaf .leaf (Z.com .two .leaf (M.L .leaf q))) (e1 v)

include hU
theorem c12_prod (X : W.Exact) (h) (e : M.L0 (W.prod x y) = W.prod x' y') :
    (c12 M).L0 (W.prod (W.prod x y) h) = W.prod (W.prod x' y') h := by
  refine (on_prod X hU M (W.prod x y) h).trans ?_
  rw [e]
theorem c13_prod (X : W.Exact) (h) (e : M.L0 (W.prod x y) = W.prod x' y') :
    (c13 M).L0 (W.prod (W.prod x h) y) = W.prod (W.prod x' h) y' := by
  have p := fun x y z : W.V => Z.mid_prod (s := .leaf) (t := .leaf) (p := .leaf) x y z
  rw [c13_L0]
  refine (congrArg (fun q => Z.mid .leaf .leaf .leaf (M.L .leaf q)) (p x h y)).trans ?_
  refine (congrArg _ (on_prod X hU M (W.prod x y) h)).trans ?_
  rw [e]; exact p x' y' h
theorem c23_prod (X : W.Exact) (h) (e : M.L0 (W.prod x y) = W.prod x' y') :
    (c23 M).L0 (W.prod (W.prod h x) y) = W.prod (W.prod h x') y' := by
  rw [c23_L0]
  refine (congrArg (fun q => Z.asc .leaf .leaf .leaf (Z.com .two .leaf (M.L .leaf (Z.com .leaf .two q))))
    (Z.csa_prod (s := .leaf) (t := .leaf) (p := .leaf) h x y)).trans ?_
  refine (congrArg (fun q => Z.asc .leaf .leaf .leaf (Z.com .two .leaf (M.L .leaf q)))
    (Z.com_prod (s := .leaf) (t := .two) h (W.prod x y))).trans ?_
  refine (congrArg (fun q => Z.asc .leaf .leaf .leaf (Z.com .two .leaf q)) (on_prod X hU M (W.prod x y) h)).trans ?_
  rw [e]
  refine (congrArg _ (Z.com_prod (s := .two) (t := .leaf) (W.prod x' y') h)).trans ?_
  exact Z.asc_prod (s := .leaf) (t := .leaf) (p := .leaf) h x' y'
end places

section keep
variable {M N : Law Z (.node .two .leaf)}
theorem Keep1.comp (h : Keep1 X a N) (h' : Keep1 X a M) : Keep1 X a (N.comp M) := fun x hx =>
  (h _ ((M.mem0 x).2 hx)).trans (h' x hx)
theorem Keep1.inv (h : Keep1 X a M) : Keep1 X a M.inv := fun x hx => by
  have h1 : M.inv.L0 x ∈ W.Ω _ := (M.inv.mem0 x).2 hx
  have h2 := h _ h1
  have e : M.L0 (M.inv.L0 x) = x := M.L0.apply_symm_apply x
  rw [e] at h2; exact h2.symm

/-- a law of a pair that keeps the statistics of the question of `a` on its first cell -/
def Keep (X : W.Exact) (a : W.V) (M : Law Z .two) : Prop := ∀ x ∈ W.Ω (W.comp W.cell W.cell),
  W.val (X.e a) (W.condR (W.one _) (M.L0 x)) = W.val (X.e a) (W.condR (W.one _) x)

theorem Keep.c12 {M : Law Z .two} (h : Keep X a M) : Keep1 X a (c12 M) := fun x hx => by
  have := h _ (W.condR_one_mem hx)
  rw [← M.nat .leaf (W.one _) (.one _) x] at this; exact this
theorem Keep.c13 {M : Law Z .two} (h : Keep X a M) : Keep1 X a (c13 M) := fun x hx => by
  have hm : Z.mid .leaf .leaf .leaf x ∈ W.Ω _ := (Z.rel_mem _ _ _ _).2 hx
  have := h _ (W.condR_one_mem hm)
  rw [← M.nat .leaf (W.one _) (.one _) _] at this
  rw [c13_L0]
  refine (congrArg (W.val (X.e a)) (Z.cond_mid (s := .leaf) (t := .leaf) (p := .leaf) (W.one _) (W.one _) _)).trans
    (this.trans (congrArg (W.val (X.e a)) (Z.cond_mid (s := .leaf) (t := .leaf) (p := .leaf) (W.one _) (W.one _) x)))

/-- a law of cells 2 and 3 changes nothing on cell 1 -/
theorem c23_marg (X : W.Exact) (M : Law Z .two) (x) :
    W.condR (W.one _) (W.condR (W.one _) ((Law.c23 M).L0 x)) = W.condR (W.one _) (W.condR (W.one _) x) := by
  have um : ∀ v, W.u _ (M.L0 v) = W.u _ v := fun v => by
    have : W.u _ ∘ₗ M.L0.toLinearMap = W.u _ := ext_states fun v hv => by
      rw [LinearMap.comp_apply, W.Ω_unit hv]; exact W.Ω_unit ((M.mem0 v).2 hv)
    exact LinearMap.congr_fun this v
  have key : ∀ v, W.condL (W.one _) (M.L .leaf v) = W.condL (W.one _) v := fun v => by
    rw [← sub_eq_zero]
    refine cell_fixed X fun r => ?_
    rw [map_sub, sub_eq_zero, W.val_joint', W.val_joint', W.val_one]
    exact (congrArg _ (M.nat .leaf r (.cell r) v)).trans (um _)
  have one2 := fun v => Z.one_eq (s := .leaf) (t := .leaf) (p := .leaf) v
  have cm := fun v => Z.cond_comm .two .leaf (W.one _) v
  rw [c23_L0]
  refine (one2 _).symm.trans ((cm _).trans ((key _).trans ((cm _).symm.trans ?_)))
  refine (congrArg _ (Z.com_com .leaf .two _)).trans ((one2 _).trans ?_)
  exact congrArg (fun q => W.condR (W.one _) (W.condR (W.one _) q)) (Z.asc_csa .leaf .leaf .leaf x)
theorem c23_keep (X : W.Exact) (a : W.V) (M : Law Z .two) : Keep1 X a (Law.c23 M) := fun x _ =>
  congrArg _ (c23_marg X M x)
end keep
end Law

/-! ### A blank recorder for one question gives one for another -/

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

/-- **One blank recorder is enough.** `a` has a universal contact `C`, `b` a record with a blank start: then
`a` has a record with a blank start as well. -/
theorem blank_transfer' (Z : W.Labels) {X : W.Exact} (hU : W.Unlinked) {a b : W.V} (ha : W.Sharp a) (hb : W.Sharp b)
    (C : W.Contact) (hCc : Coherent Z C) (hk : ∀ x ∈ W.Ω (W.comp W.cell W.cell),
      W.val (X.e a) (W.condR (W.one _) (C.g x)) = W.val (X.e a) (W.condR (W.one _) x))
    (h1 : ∀ y, C.g (W.prod a y) = W.prod a y)
    (h2 : ∀ y ∈ W.K, C.g (W.prod (X.opp a) y) = W.prod (X.opp a) (X.opp y))
    (g : Record X b) (hg : Coherent Z g.toContact) :
    ∃ G : Record X a, Coherent Z G.toContact ∧ G.w = b ∧ (∀ y, G.g (W.prod a y) = W.prod a y) ∧
      ∀ y, G.g (W.prod (X.opp a) y) = W.prod (X.opp a) (g.turn y) := by
  let MC : Law Z .two := Law.ofContact C hCc
  let Mg : Law Z .two := Law.ofContact g.toContact hg
  let M : Law Z (.node .two .leaf) := (Law.c13 MC).comp ((Law.c23 Mg).comp ((Law.c13 MC).comp (Law.c23 Mg.inv)))
  have hz := g.z_sharp hb hU
  have zz := (X.opp_sharp hz).1
  have wK := g.w_sharp.1
  have s1 : ∀ x y, (Law.c23 Mg.inv).L0 (W.prod (W.prod x y) g.z) = W.prod (W.prod x (g.bwd g.z y)) g.w := fun x y =>
    Law.c23_prod hU Mg.inv X x (g.g_symm_z hb hU y)
  have s3 : ∀ x y, (Law.c23 Mg).L0 (W.prod (W.prod x y) g.w) = W.prod (W.prod x (g.fwd g.w y)) g.z := fun x y =>
    Law.c23_prod hU Mg X x (g.g_w hb hU y)
  have s3' : ∀ x y, (Law.c23 Mg).L0 (W.prod (W.prod x y) (X.opp g.w)) =
      W.prod (W.prod x (g.fwd (X.opp g.w) y)) (X.opp g.z) := fun x y =>
    Law.c23_prod hU Mg X x (g.g_w' hb hU y)
  have ca : ∀ y h, (Law.c13 MC).L0 (W.prod (W.prod a h) y) = W.prod (W.prod a h) y := fun y h =>
    Law.c13_prod hU MC X h (h1 y)
  have cb : ∀ y ∈ W.K, ∀ h, (Law.c13 MC).L0 (W.prod (W.prod (X.opp a) h) y) =
      W.prod (W.prod (X.opp a) h) (X.opp y) := fun y hy h => Law.c13_prod hU MC X h (h2 y hy)
  have m1 : ∀ y, M.L0 (W.prod (W.prod a y) g.z) = W.prod (W.prod a y) g.z := fun y => by
    change (Law.c13 MC).L0 ((Law.c23 Mg).L0 ((Law.c13 MC).L0 ((Law.c23 Mg.inv).L0 _))) = _
    rw [s1, ca, s3, ca, g.fwd_bwd hb hU]
  have m2 : ∀ y, M.L0 (W.prod (W.prod (X.opp a) y) g.z) = W.prod (W.prod (X.opp a) (g.turn y)) g.z := fun y => by
    change (Law.c13 MC).L0 ((Law.c23 Mg).L0 ((Law.c13 MC).L0 ((Law.c23 Mg.inv).L0 _))) = _
    rw [s1, cb _ wK, s3', cb _ zz, Exact.opp_opp]; rfl
  obtain ⟨r, hr, e⟩ := exists_even X hb
  have uD : ∀ y, W.val (W.compl (X.e b)) y = W.u _ y - W.val (X.e b) y := fun y => by
    rw [W.val_compl, LinearMap.sub_apply]
  have tb : g.turn b = b := by
    rw [g.turn_eq hb hU]; simp [D, uD, X.yes hb, W.Ω_unit hb.1, two_smul]
  have tr : g.turn r = X.opp r := by
    rw [g.turn_eq hb hU]
    simp only [D, LinearMap.add_apply, LinearMap.smulRight_apply, uD, e, W.Ω_unit hr.1, Exact.opp]; module
  let J : W.V ≃ₗ[ℝ] W.V := LinearEquiv.ofInvolutive g.turn fun y => g.turn_turn hb hU y
  have kC : Law.Keep X a MC := hk
  obtain ⟨G, a1, a2, a3, a4, -⟩ := Law.pack hU ha hz hb hr (M := M) (J := J) m1 m2 tb tr
    (kC.c13.comp ((Law.c23_keep X a Mg).comp (kC.c13.comp (Law.c23_keep X a Mg.inv))))
  exact ⟨G, a1, a2, a3, a4⟩

end World
end OIBridge.Cells
#print axioms OIBridge.Cells.World.Law.pack
#print axioms OIBridge.Cells.World.blank_transfer'
