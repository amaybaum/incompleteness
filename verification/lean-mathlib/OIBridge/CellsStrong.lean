import OIBridge.CellsDim
import OIBridge.CellsBlank

/-! # Fact 1 excludes a world of recorders without a blank start

A *reversing* contact for the question of `a` leaves every start of the recorder alone if the cell is in
`a` and turns every start into its opposite if the cell is in `a'`. If such a contact passes the test
`h1` (the word of three contacts returns everything), then it hides everything that lies at right angles
to the question (`hides`), and no contact for this question gives a strong link (`no_strong`). -/
namespace OIBridge.Cells
namespace World
open Module Filter Topology
variable {W : World}

namespace Strong
variable {X : W.Exact}

/-- the opposite of a vector: total probability kept, direction reversed -/
noncomputable def rev (X : W.Exact) : W.V →ₗ[ℝ] W.V := (2 : ℝ) • (W.u _).smulRight X.c - LinearMap.id

theorem rev_apply (y : W.V) : rev X y = (2 * W.u _ y) • X.c - y := by simp [rev, smul_smul]

theorem rev_state {y : W.V} (hy : y ∈ W.K) : rev X y = X.opp y := by
  rw [rev_apply, W.Ω_unit hy, mul_one]

theorem rev_dir {v : W.V} (hv : W.u _ v = 0) : rev X v = -v := by rw [rev_apply, hv]; simp

/-- a direction on which every sharp question gives nothing is zero -/
theorem sep (X : W.Exact) {v : W.V} (hu : W.u _ v = 0) (h : ∀ y, W.Sharp y → W.val (X.e y) v = 0) :
    v = 0 := by
  by_contra hne
  obtain ⟨a, ha⟩ := X.exists_sharp
  obtain ⟨t, -, hs⟩ := Blank.ray X ha hne hu
  have h1 := X.yes hs
  rw [map_add, map_smul, h _ hs, Blank.half X hs] at h1; norm_num at h1

/-- a reading that tells two sharp states apart with certainty: they are opposite -/
theorem opposite {f : W.Read W.cell} {p q : W.V} (hp : W.Sharp p) (hq : W.Sharp q)
    (h1 : W.val f p = 1) (h0 : W.val f q = 0) : q = X.opp p := by
  have hp' := (X.opp_sharp hp).1
  have hc : W.val f X.c = 1 / 2 := by
    have a1 := W.val_nonneg f hp'
    have a2 := val_le_one f (X.opp_sharp hq).1
    simp only [map_sub, map_smul, smul_eq_mul, h1, h0] at a1 a2
    linarith
  exact Exact.zero_unique (X := X) (fun x hx => W.val_nonneg f hx) (by rw [hc]; norm_num) hq.1 hp' h0
    (by simp only [map_sub, map_smul, smul_eq_mul, h1, hc]; norm_num)

section
variable {g : W.P ≃ₗ[ℝ] W.P} (hg : ∀ x, g x ∈ W.Ω _ ↔ x ∈ W.Ω _) {a : W.V} (ha : W.Sharp a)
  (keeps : ∀ x ∈ W.Ω (W.comp W.cell W.cell), W.val (X.e a) (margL (g x)) = W.val (X.e a) (margL x))
  (ga : ∀ y, g (W.prod a y) = W.prod a y)
  (gb : ∀ y, g (W.prod (X.opp a) y) = W.prod (X.opp a) (rev X y))

include hg ha keeps ga gb

/-- A linear test that is never negative on results of the contact and gives nothing for the two sharp
states of the question gives nothing at all. -/
theorem null {y : W.V} (hy : y ∈ W.K) (e f : W.Read W.cell)
    (h1 : W.val (W.joint e f) (W.prod a y) = 0)
    (h2 : W.val (W.joint e f) (W.prod (X.opp a) (X.opp y)) = 0) {x : W.V} (hx : x ∈ W.K) :
    W.val (W.joint e f) (g (W.prod x y)) = 0 := by
  refine Exact.eq_zero_of_c (X := X) (φ := W.val (W.joint e f) ∘ₗ g.toLinearMap ∘ₗ
    (W.prod (s := W.cell) (t := W.cell)).flip y)
    (fun x hx => W.val_nonneg _ ((hg _).2 (W.prod_mem hx hy))) ?_ hx
  have e : X.c = (1/2 : ℝ) • a + (1/2 : ℝ) • X.opp a := by module
  simp only [LinearMap.comp_apply, LinearMap.flip_apply, LinearEquiv.coe_coe]
  rw [e, map_add, map_smul, map_smul, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smul_apply,
    map_add, map_smul, map_smul, ga, gb, rev_state hy, map_add, map_smul, map_smul, h1, h2]
  simp

omit hg ha keeps ga gb in
/-- If a law `F` sends every state to a part on which the reading `f` is certain, and `f` is certain only
in `p`, then `F` gives multiples of `p` only. -/
theorem line {f : W.Read W.cell} {p : W.V} (only : ∀ z ∈ W.K, W.val f z = 1 → z = p) {F : W.V →ₗ[ℝ] W.V}
    (hF : ∀ x ∈ W.K, ∃ q : ℝ, 0 ≤ q ∧ ∃ z ∈ W.K, F x = q • z)
    (h : ∀ x ∈ W.K, W.val f (F x) = W.u _ (F x)) (n : W.V) : F n = W.u _ (F n) • p := by
  have : F = (W.u _ ∘ₗ F).smulRight p := ext_states fun x hx => by
    obtain ⟨q, -, z, hz, e⟩ := hF x hx
    have h1 := h x hx
    change F x = W.u _ (F x) • p
    rw [e, map_smul, map_smul, W.Ω_unit hz, smul_eq_mul, smul_eq_mul] at h1
    rw [e, map_smul, W.Ω_unit hz, smul_eq_mul, mul_one]
    rcases mul_eq_mul_left_iff.1 h1 with h | h
    · rw [only z hz h]
    · simp [h]
  exact LinearMap.congr_fun this n

/-- What lies at right angles to the question leaves no trace on either side alone, and with the
recorder started in the centre none in any pair of readings. -/
theorem perp {n : W.V} (hn : W.u _ n = 0) (he : W.val (X.e a) n = 0) :
    (∀ y, margR (g (W.prod n y)) = 0) ∧ ∀ r, W.condR r (g (W.prod n X.c)) = 0 := by
  have cu : ∀ (e : W.Read W.cell) z, W.val (W.compl e) z = W.u _ z - W.val e z := fun e z => by
    rw [W.val_compl, LinearMap.sub_apply]
  have no : W.val (X.e a) (X.opp a) = 0 := X.no ha
  have ca : W.val (W.compl (X.e a)) a = 0 := by rw [cu, W.Ω_unit ha.1, X.yes ha, sub_self]
  have only' : ∀ {b}, W.Sharp b → ∀ z ∈ W.K, W.val (W.compl (X.e b)) z = 1 → z = X.opp b :=
    fun hb z hz h => X.no_only hb z hz (by rw [cu, W.Ω_unit hz] at h; linarith)
  -- `f` is certain in the start `y`, and certainly fails in its opposite: two joint readings never occur
  have never : ∀ {y}, y ∈ W.K → ∀ f, W.val f y = 1 → W.val f (X.opp y) = 0 → ∀ x ∈ W.K,
      W.val (X.e a) (W.condR (W.compl f) (g (W.prod x y))) = 0 ∧
      W.val (W.compl (X.e a)) (W.condR f (g (W.prod x y))) = 0 := fun {y} hy f f1 f0 x hx => by
    rw [← W.val_joint, ← W.val_joint]
    exact ⟨null hg ha keeps ga gb hy _ _ (by rw [W.val_joint, W.condR_prod, cu, W.Ω_unit hy, f1]; simp)
        (by rw [W.val_joint, W.condR_prod, map_smul, no, smul_zero]) hx,
      null hg ha keeps ga gb hy _ _ (by rw [W.val_joint, W.condR_prod, map_smul, ca, smul_zero])
        (by rw [W.val_joint, W.condR_prod, f0]; simp) hx⟩
  -- the statistics of the question and the total are kept, for all vectors in the first place
  have k1 : ∀ {y}, y ∈ W.K → W.val (X.e a) (margL (g (W.prod n y))) = 0 := fun {y} hy => by
    have : W.val (X.e a) ∘ₗ margL ∘ₗ g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y =
        W.val (X.e a) := ext_states fun x hx =>
      (keeps _ (W.prod_mem hx hy)).trans (congrArg _ (margL_prod x hy))
    exact (LinearMap.congr_fun this n).trans he
  have k2 : ∀ {y}, y ∈ W.K → W.u _ (margL (g (W.prod n y))) = 0 := fun {y} hy => by
    have : W.u _ ∘ₗ margL ∘ₗ g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y = W.u _ :=
      ext_states fun x hx => (W.Ω_unit (W.condR_one_mem ((hg _).2 (W.prod_mem hx hy)))).trans (W.Ω_unit hx).symm
    exact (LinearMap.congr_fun this n).trans hn
  have cut : ∀ {y}, y ∈ W.K → ∀ f, W.val f y = 1 → W.val f (X.opp y) = 0 →
      W.condR f (g (W.prod n y)) = 0 ∧ W.condR (W.compl f) (g (W.prod n y)) = 0 := fun {y} hy f f1 f0 => by
    have e1 := line (X.yes_only ha) (F := W.condR f ∘ₗ g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y)
      (fun x hx => W.condR_mem f ((hg _).2 (W.prod_mem hx hy)))
      (fun x hx => (sub_eq_zero.1 ((cu _ _).symm.trans (never hy f f1 f0 x hx).2)).symm) n
    have e2 := line (only' ha)
      (F := W.condR (W.compl f) ∘ₗ g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y)
      (fun x hx => W.condR_mem _ ((hg _).2 (W.prod_mem hx hy)))
      (fun x hx => (cu _ _).trans (sub_eq_self.2 (never hy f f1 f0 x hx).1)) n
    simp only [LinearMap.comp_apply, LinearMap.flip_apply, LinearEquiv.coe_coe] at e1 e2
    have s : margL (g (W.prod n y)) = W.condR f (g (W.prod n y)) + W.condR (W.compl f) (g (W.prod n y)) := by
      rw [W.condR_compl, add_sub_cancel]
    have h1 := k1 hy
    have h2 := k2 hy
    rw [s, map_add] at h1 h2
    rw [e1, e2, map_smul, map_smul, X.yes ha, no, smul_zero, add_zero, smul_eq_mul, mul_one] at h1
    rw [h1, zero_add] at h2
    exact ⟨by rw [e1, h1, zero_smul], by rw [e2, h2, zero_smul]⟩
  have at_y : ∀ {y}, W.Sharp y → W.condR (X.e y) (g (W.prod n y)) = 0 ∧ margL (g (W.prod n y)) = 0 := fun {y} hy => by
    obtain ⟨h1, h2⟩ := cut hy.1 _ (X.yes hy) (X.no hy)
    rw [W.condR_compl, h1, sub_zero] at h2; exact ⟨h1, h2⟩
  constructor
  · refine LinearMap.congr_fun (f := margR ∘ₗ g.toLinearMap ∘ₗ W.prod n) (g := 0) (Dim.ext_sharp X fun y hy => ?_)
    have e1 := line (X.yes_only hy)
      (F := W.condL (X.e a) ∘ₗ g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y)
      (fun x hx => W.condL_mem _ ((hg _).2 (W.prod_mem hx hy.1)))
      (fun x hx => (sub_eq_zero.1 ((cu _ _).symm.trans ((W.val_joint' _ _ _).trans
        (never hy.1 _ (X.yes hy) (X.no hy) x hx).1))).symm) n
    have e2 := line (only' hy)
      (F := W.condL (W.compl (X.e a)) ∘ₗ g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y)
      (fun x hx => W.condL_mem _ ((hg _).2 (W.prod_mem hx hy.1)))
      (fun x hx => (cu _ _).trans (sub_eq_self.2 ((W.val_joint' _ _ _).trans
        (never hy.1 _ (X.yes hy) (X.no hy) x hx).2))) n
    simp only [LinearMap.comp_apply, LinearMap.flip_apply, LinearEquiv.coe_coe] at e1 e2
    have u : ∀ e, W.u _ (W.condL e (g (W.prod n y))) = 0 := fun e => by
      rw [← W.val_one, W.val_joint']; exact (congrArg _ (at_y hy).2).trans (map_zero _)
    rw [u, zero_smul] at e1 e2
    rw [W.condL_compl, e1, sub_zero] at e2; exact e2
  · -- every reading of the cell sees a direction of the recorder on which all sharp questions fail
    intro r
    have hc : ∀ y, W.Sharp y → W.condR (X.e y) (g (W.prod n X.c)) = 0 ∧ margL (g (W.prod n X.c)) = 0 := fun y hy => by
      have hy' := X.opp_sharp hy
      have h1 := (cut hy'.1 (W.compl (X.e y)) (by rw [cu, W.Ω_unit hy'.1, X.no hy, sub_zero])
        (by rw [X.opp_opp, cu, W.Ω_unit hy.1, X.yes hy, sub_self])).1
      rw [W.condR_compl, show W.condR (W.one _) _ = 0 from (at_y hy').2, zero_sub, neg_eq_zero] at h1
      have e : X.c = (1/2 : ℝ) • y + (1/2 : ℝ) • X.opp y := by module
      rw [e]
      simp only [map_add, map_smul, h1, (at_y hy).1, (at_y hy).2, (at_y hy').2, smul_zero, add_zero, and_self]
    obtain ⟨y, hy⟩ := X.exists_sharp
    have hz : ∀ e : W.Read W.cell, W.condL e (g (W.prod n X.c)) = 0 := fun e =>
      sep X (by rw [← W.val_one, W.val_joint']; exact (congrArg _ (hc y hy).2).trans (map_zero _))
        fun y hy => by rw [W.val_joint', (hc y hy).1, map_zero]
    have h9 : ∀ e : W.Read W.cell, W.val e (W.condR r (g (W.prod n X.c))) = 0 := fun e => by
      rw [← W.val_joint', hz e, map_zero]
    exact sep X (by rw [← W.val_one]; exact h9 _) fun y _ => h9 _

end

/-- **Everything at right angles to the question is hidden** by a reversing contact, undone, that
passes the test `h1`. `R` is the reversal of the first cell of the pair by another contact. -/
theorem hides {g R : W.P ≃ₗ[ℝ] W.P} (hg : ∀ x, g x ∈ W.Ω _ ↔ x ∈ W.Ω _) {a : W.V} (ha : W.Sharp a)
    (keeps : ∀ x ∈ W.Ω (W.comp W.cell W.cell), W.val (X.e a) (margL (g x)) = W.val (X.e a) (margL x))
    (ga : ∀ y, g (W.prod a y) = W.prod a y)
    (gb : ∀ y, g (W.prod (X.opp a) y) = W.prod (X.opp a) (rev X y))
    (hR : ∀ r z, W.condR r (R z) = rev X (W.condR r z))
    (h1 : ∀ x y, g (R.symm (g.symm (W.prod (rev X x) (rev X y)))) = W.prod x y)
    {n : W.V} (hn : W.u _ n = 0) (he : W.val (X.e a) n = 0) (y : W.V) (r : W.Read W.cell) :
    W.condR r (g.symm (W.prod n y)) = 0 := by
  have hgs : ∀ x, g.symm x ∈ W.Ω _ ↔ x ∈ W.Ω _ := fun x => by rw [← hg]; simp
  have rr : ∀ y, rev X (rev X y) = y := fun y => by
    simp only [rev_apply, map_sub, map_smul, X.u_c]; module
  have ks : ∀ x ∈ W.Ω (W.comp W.cell W.cell), W.val (X.e a) (margL (g.symm x)) = W.val (X.e a) (margL x) :=
    fun x hx => by have := keeps _ ((hgs x).2 hx); simpa using this.symm
  obtain ⟨p1, p2⟩ := perp (X := X) hgs ha ks (fun y => by rw [LinearEquiv.symm_apply_eq, ga])
    (fun y => by rw [LinearEquiv.symm_apply_eq, gb, rr]) hn he
  have dir : ∀ v, W.u _ v = 0 → W.condR r (g.symm (W.prod n v)) = 0 := fun v hv => by
    have k1 := h1 n v
    rw [rev_dir hn, rev_dir hv] at k1
    simp only [map_neg, LinearMap.neg_apply, neg_neg] at k1
    have k2 : g.symm (W.prod n v) = R (g.symm (W.prod n v)) := by
      rw [← LinearEquiv.symm_apply_eq]; apply g.injective; rw [k1, LinearEquiv.apply_symm_apply]
    have k3 := hR r (g.symm (W.prod n v))
    rw [← k2, rev_apply] at k3
    have k4 : W.u _ (W.condR r (g.symm (W.prod n v))) = 0 := by
      rw [← W.val_one, ← W.val_joint']
      exact (congrArg _ (p1 v)).trans (map_zero _)
    rw [k4, mul_zero, zero_smul, zero_sub] at k3
    have k5 : (2 : ℝ) • W.condR r (g.symm (W.prod n v)) = 0 := by rw [two_smul]; nth_rewrite 1 [k3]; simp
    exact (smul_eq_zero.1 k5).resolve_left two_ne_zero
  have e : y = W.u _ y • X.c + (y - W.u _ y • X.c) := by abel
  rw [e, map_add, map_smul, map_add, map_smul, map_add, map_smul, p2,
    dir _ (by rw [map_sub, map_smul, X.u_c]; simp)]
  simp

/-- **No strong link** then arises from any contact that records this question. -/
theorem no_strong {g R : W.P ≃ₗ[ℝ] W.P} (hU : W.Unlinked) (hg : ∀ x, g x ∈ W.Ω _ ↔ x ∈ W.Ω _) {a : W.V}
    (ha : W.Sharp a)
    (keeps : ∀ x ∈ W.Ω (W.comp W.cell W.cell), W.val (X.e a) (margL (g x)) = W.val (X.e a) (margL x))
    (ga : ∀ y, g (W.prod a y) = W.prod a y)
    (gb : ∀ y, g (W.prod (X.opp a) y) = W.prod (X.opp a) (rev X y))
    (hR : ∀ r z, W.condR r (R z) = rev X (W.condR r z))
    (h1 : ∀ x y, g (R.symm (g.symm (W.prod (rev X x) (rev X y)))) = W.prod x y)
    (G : Plain X a) {x : W.V} (hx : x ∈ W.K) :
    ∃ m ∈ convexHull ℝ {z : W.P | ∃ p ∈ W.K, ∃ q ∈ W.K, z = W.prod p q},
      ∀ e f : W.Read W.cell, W.val (W.joint e f) (G.g (W.prod x G.r)) = W.val (W.joint e f) m := by
  have hgs : ∀ x, g.symm x ∈ W.Ω _ ↔ x ∈ W.Ω _ := fun x => by rw [← hg]; simp
  have ha' := X.opp_sharp ha
  -- the two ends of the recorder are opposite sharp states
  have Gs : ∀ x, G.g.symm x ∈ W.Ω _ ↔ x ∈ W.Ω _ := fun x => by rw [← G.g_mem]; simp
  have ends : ∀ {h : W.P ≃ₗ[ℝ] W.P}, (∀ x, h x ∈ W.Ω _ ↔ x ∈ W.Ω _) →
      (∀ x ∈ W.Ω (W.comp W.cell W.cell), W.val (X.e a) (margL (h x)) = W.val (X.e a) (margL x)) →
      (∀ x ∈ W.Ω _, margL x = a → margL (h x) = a) ∧
        ∀ x ∈ W.Ω _, margL x = X.opp a → margL (h x) = X.opp a := fun hm hk =>
    ⟨fun x hx h => X.yes_only ha _ (W.condR_one_mem ((hm x).2 hx)) (by rw [hk x hx, h, X.yes ha]),
      fun x hx h => X.no_only ha _ (W.condR_one_mem ((hm x).2 hx)) (by rw [hk x hx, h]; exact X.no ha)⟩
  obtain ⟨ky, kn⟩ := ends G.g_mem G.keeps
  obtain ⟨ky', kn'⟩ := ends Gs fun x hx => by have := G.keeps _ ((Gs x).2 hx); simpa using this.symm
  -- symmetries of a cell made by the contact
  have sym : ∀ {b : W.V} (_ : W.Sharp b) (_ : ∀ x ∈ W.Ω _, margL x = b → margL (G.g x) = b)
      (_ : ∀ x ∈ W.Ω _, margL x = b → margL (G.g.symm x) = b), W.Sharp (U G.g b G.r) := by
    intro b hb k k'
    let T : W.V ≃ₗ[ℝ] W.V := LinearEquiv.ofLinearMap (U G.g b) (U G.g.symm b)
      (LinearMap.ext fun y => by simpa using U_symm_U (g := G.g.symm) Gs hU hb k' y)
      (LinearMap.ext fun y => by simpa using U_symm_U G.g_mem hU hb k y)
    refine Exact.sym_sharp (X := X) T (fun x => ⟨fun h => ?_, fun h => U_mem G.g_mem hb.1 h⟩) G.r_sharp
    have := U_mem (g := G.g.symm) Gs hb.1 h
    have h2 := U_symm_U G.g_mem hU hb k x
    change U G.g.symm b (U G.g b x) ∈ W.K at this
    rwa [h2] at this
  set p := U G.g a G.r with hp
  have ps : W.Sharp p := sym ha ky ky'
  have qs : W.Sharp (U G.g (X.opp a) G.r) := sym ha' kn kn'
  have hq : U G.g (X.opp a) G.r = X.opp p := opposite (f := G.f) ps qs G.rec_yes G.rec_no
  have g1 : G.g (W.prod a G.r) = W.prod a p := U_split G.g_mem hU ha ky G.r
  have g2 : G.g (W.prod (X.opp a) G.r) = W.prod (X.opp a) (X.opp p) := by
    rw [← hq]; exact U_split G.g_mem hU ha' kn G.r
  -- then the reversing contact brings the recorder back to `p`
  have hL : ∀ x, (G.g.trans g) x ∈ W.Ω _ ↔ x ∈ W.Ω _ := fun x => by
    simp only [LinearEquiv.trans_apply]; rw [hg, G.g_mem]
  have N := neutral (X := X) (g := G.g.trans g) hL hU ha G.r_sharp.1 ps
    (by simp only [LinearEquiv.trans_apply]; rw [g1, ga, margR_prod ha.1])
    (by simp only [LinearEquiv.trans_apply]
        rw [g2, gb, rev_state (X.opp_sharp ps).1, X.opp_opp, margR_prod ha'.1]) x
  simp only [LinearEquiv.trans_apply] at N
  have hm1 := (G.g_mem _).2 (W.prod_mem hx G.r_sharp.1)
  set b := margL (g (G.g (W.prod x G.r))) with hb
  have hbK : b ∈ W.K := W.condR_one_mem ((hg _).2 hm1)
  have heb : W.val (X.e a) b = W.val (X.e a) x := by
    rw [hb, keeps _ hm1, G.keeps _ (W.prod_mem hx G.r_sharp.1), margL_prod _ G.r_sharp.1]
  set t := W.val (X.e a) x with ht
  have t0 : 0 ≤ t := W.val_nonneg _ hx
  have t1 : t ≤ 1 := val_le_one _ hx
  let n := b - (t • a + (1 - t) • X.opp a)
  have hn : W.u _ n = 0 := by
    simp only [n, map_sub, map_add, map_smul]
    rw [W.Ω_unit hbK, W.Ω_unit ha.1, X.u_c]; simp; ring
  have hen : W.val (X.e a) n = 0 := by
    have := X.no ha
    simp only [n]
    rw [map_sub, map_add, map_smul, map_smul, heb, X.yes ha, this]; simp
  have key : G.g (W.prod x G.r) = (t • W.prod a p + (1 - t) • W.prod (X.opp a) (X.opp p)) +
      g.symm (W.prod n p) := by
    have e1 : G.g (W.prod x G.r) = g.symm (W.prod b p) := by rw [← N, LinearEquiv.symm_apply_apply]
    have e2 : b = (t • a + (1 - t) • X.opp a) + n := by simp only [n]; abel
    have e3 : g.symm (W.prod a p) = W.prod a p := by rw [LinearEquiv.symm_apply_eq, ga]
    have e4 : g.symm (W.prod (X.opp a) p) = W.prod (X.opp a) (X.opp p) := by
      rw [LinearEquiv.symm_apply_eq, gb, rev_state (X.opp_sharp ps).1, X.opp_opp]
    rw [e1, e2, map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, map_smul, map_smul,
      LinearMap.smul_apply, LinearMap.smul_apply, map_add, map_add, map_smul, map_smul, e3, e4]
  refine ⟨t • W.prod a p + (1 - t) • W.prod (X.opp a) (X.opp p), ?_, fun e f => ?_⟩
  · have hull : ∀ {p q}, p ∈ W.K → q ∈ W.K →
        W.prod p q ∈ convexHull ℝ {z : W.P | ∃ p ∈ W.K, ∃ q ∈ W.K, z = W.prod p q} :=
      fun hp hq => subset_convexHull ℝ _ ⟨_, hp, _, hq, rfl⟩
    exact convex_convexHull ℝ _ (hull ha.1 ps.1) (hull ha'.1 (X.opp_sharp ps).1) t0 (by linarith) (by ring)
  · rw [key, map_add, W.val_joint e f (g.symm _),
      hides hg ha keeps ga gb hR h1 hn hen p f, map_zero, add_zero]

end Strong
end World
end OIBridge.Cells

#print axioms OIBridge.Cells.World.Strong.no_strong
