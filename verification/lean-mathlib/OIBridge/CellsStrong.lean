import OIBridge.CellsDim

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

/-- a small step from the centre stays in the body -/
theorem small (X : W.Exact) (v : W.V0) : ∃ t : ℝ, 0 < t ∧ t • v ∈ X.B := by
  have h0 : (0 : W.V0) ∈ interior X.B := by
    obtain ⟨p, hp⟩ := X.B_interior
    have h1 : -p ∈ X.B := X.B_neg _ (interior_subset hp)
    have := X.B_convex.combo_interior_self_mem_interior hp h1 (a := 1/2) (b := 1/2)
      (by norm_num) (by norm_num) (by norm_num)
    simpa using this
  have h2 : Tendsto (fun t : ℝ => t • v) (𝓝[>] 0) (𝓝 0) := by
    have : Continuous fun t : ℝ => t • v := by fun_prop
    simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
  obtain ⟨t, h3, h4⟩ := ((h2.eventually (mem_interior_iff_mem_nhds.1 h0)).and self_mem_nhdsWithin).exists
  exact ⟨t, h4, h3⟩

/-- a direction on which every sharp question gives nothing is zero -/
theorem sep (X : W.Exact) {v : W.V} (hu : W.u _ v = 0) (h : ∀ y, W.Sharp y → W.val (X.e y) v = 0) :
    v = 0 := by
  by_contra hne
  let v0 : W.V0 := ⟨v, hu⟩
  have hv0 : v0 ≠ 0 := fun e => hne (congrArg Subtype.val e)
  obtain ⟨t, ht, hB⟩ := small X v0
  obtain ⟨a, ha, s, hs, -, e⟩ := X.B_ray _ hB (smul_ne_zero ht.ne' hv0)
  have h1 := Exact.e_ax (X := X) (a := X.c + (a : W.V)) ha
  have h2 : s • (a : W.V) = t • v := congrArg Subtype.val e.symm
  have h3 := h _ ha
  rw [add_sub_cancel_left] at h1
  have h4 := congrArg (W.val (X.e (X.c + (a : W.V)))) h2
  rw [map_smul, map_smul, h3, smul_zero, smul_eq_mul] at h4
  rcases mul_eq_zero.1 h4 with h5 | h5
  · exact hs.ne' h5
  · rw [h5] at h1; norm_num at h1

/-- a reading that tells two sharp states apart with certainty: they are opposite -/
theorem opposite {f : W.Read W.cell} {p q : W.V} (hp : W.Sharp p) (hq : W.Sharp q)
    (h1 : W.val f p = 1) (h0 : W.val f q = 0) : q = X.opp p := by
  have hp' := X.opp_sharp hp
  have hc : W.val f X.c = 1 / 2 := by
    have a1 := W.val_nonneg f hp'.1
    have a2 := val_le_one f (X.opp_sharp hq).1
    simp only [map_sub, map_smul, smul_eq_mul, h1, h0] at a1 a2
    linarith
  have h2 : W.val f (X.opp p) = 0 := by simp only [map_sub, map_smul, smul_eq_mul, h1, hc]; norm_num
  let m : W.V := (1/2 : ℝ) • q + (1/2 : ℝ) • X.opp p
  have hm : m ∈ W.K := W.Ω_convex _ hq.1 hp'.1 (by norm_num) (by norm_num) (by norm_num)
  have hfm : W.val f m = 0 := by simp only [m, map_add, map_smul, h0, h2]; simp
  have hne : m ≠ X.c := fun e => by rw [e, hc] at hfm; norm_num at hfm
  obtain ⟨b, hb, hb', t, ht, ht1, e⟩ := exists_frontier_ray (W.Ω_compact _) (Exact.c_mem (X := X)) hm hne
  have e1 := congrArg (W.val f) e
  simp only [map_add, map_smul, map_sub, hc, hfm, smul_eq_mul] at e1
  have hfb := W.val_nonneg f hb
  have ht2 : t = 1 := by nlinarith
  have hms : W.Sharp m := by
    rw [ht2, one_smul, add_sub_cancel] at e
    rw [e]; exact ⟨hb, hb'⟩
  have e2 := X.yes hms
  simp only [m, map_add, map_smul, smul_eq_mul] at e2
  have b1 := val_le_one (X.e m) hq.1
  have b2 := val_le_one (X.e m) hp'.1
  have c1 : W.val (X.e m) q = 1 := by linarith
  have c2 : W.val (X.e m) (X.opp p) = 1 := by linarith
  exact (X.yes_only hms _ hq.1 c1).trans (X.yes_only hms _ hp'.1 c2).symm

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

/-- started in a sharp `y`: whatever the cell, a certain answer on one side fixes the other side -/
theorem branch {y : W.V} (hy : W.Sharp y) {x : W.V} (hx : x ∈ W.K) :
    W.condR (X.e y) (g (W.prod x y)) = W.val (X.e a) x • a ∧
    W.condR (W.compl (X.e y)) (g (W.prod x y)) = W.val (W.compl (X.e a)) x • X.opp a ∧
    W.condL (X.e a) (g (W.prod x y)) = W.val (X.e a) x • y ∧
    W.condL (W.compl (X.e a)) (g (W.prod x y)) = W.val (W.compl (X.e a)) x • X.opp y := by
  have hm := (hg _).2 (W.prod_mem hx hy.1)
  have ca : W.val (W.compl (X.e a)) a = 0 := by
    rw [W.val_compl, LinearMap.sub_apply, W.Ω_unit ha.1, X.yes ha, sub_self]
  have cy : W.val (W.compl (X.e y)) y = 0 := by
    rw [W.val_compl, LinearMap.sub_apply, W.Ω_unit hy.1, X.yes hy, sub_self]
  have n1 : W.val (W.joint (X.e a) (W.compl (X.e y))) (g (W.prod x y)) = 0 :=
    null hg ha keeps ga gb hy.1 _ _ (by rw [W.val_joint, W.condR_prod, cy]; simp)
      (by rw [W.val_joint, W.condR_prod, map_smul, show W.val (X.e a) (X.opp a) = 0 from X.no ha]; simp) hx
  have n2 : W.val (W.joint (W.compl (X.e a)) (X.e y)) (g (W.prod x y)) = 0 :=
    null hg ha keeps ga gb hy.1 _ _ (by rw [W.val_joint, W.condR_prod, map_smul, ca]; simp)
      (by rw [W.val_joint, W.condR_prod, show W.val (X.e y) (X.opp y) = 0 from X.no hy]; simp) hx
  have hk : W.val (X.e a) (margL (g (W.prod x y))) = W.val (X.e a) x := by
    rw [keeps _ (W.prod_mem hx hy.1), margL_prod _ hy.1]
  have hk' : W.val (W.compl (X.e a)) (margL (g (W.prod x y))) = W.val (W.compl (X.e a)) x := by
    rw [W.val_compl, LinearMap.sub_apply, LinearMap.sub_apply, hk, W.Ω_unit (W.condR_one_mem hm), W.Ω_unit hx]
  -- a piece with no "no" is the sharp state itself
  have yes : ∀ {b : W.V} (_ : W.Sharp b) {k : W.V} (_ : ∃ p : ℝ, 0 ≤ p ∧ ∃ y ∈ W.K, k = p • y)
      (_ : W.val (W.compl (X.e b)) k = 0), k = W.val (X.e b) k • b := by
    rintro b hb _ ⟨p, hp, z, hz, rfl⟩ h
    rw [W.val_compl, LinearMap.sub_apply, map_smul, map_smul, W.Ω_unit hz, smul_eq_mul, smul_eq_mul,
      ← mul_sub] at h
    rcases mul_eq_zero.1 h with h | h
    · simp [h]
    · have h5 : W.val (X.e b) z = 1 := by linarith
      rw [map_smul, h5, X.yes_only hb z hz h5]; simp
  have no : ∀ {b : W.V} (_ : W.Sharp b) {k : W.V} (_ : ∃ p : ℝ, 0 ≤ p ∧ ∃ y ∈ W.K, k = p • y)
      (_ : W.val (X.e b) k = 0), k = W.val (W.compl (X.e b)) k • X.opp b := by
    rintro b hb _ ⟨p, hp, z, hz, rfl⟩ h
    rw [map_smul, smul_eq_mul] at h
    rcases mul_eq_zero.1 h with h | h
    · simp [h]
    · rw [W.val_compl, LinearMap.sub_apply, map_smul, map_smul, W.Ω_unit hz, h, X.no_only hb z hz h]; simp
  rw [W.val_joint] at n1 n2
  have s : ∀ (e f : W.Read W.cell) (z : W.P), W.val e (W.condR f z) + W.val e (W.condR (W.compl f) z) =
      W.val e (margL z) := fun e f z => by rw [W.condR_compl, map_sub]; ring
  have s' : ∀ (e f : W.Read W.cell) (z : W.P), W.val f (W.condL e z) + W.val (W.compl f) (W.condL e z) =
      W.val e (margL z) := fun e f z => by rw [W.val_joint', W.val_joint', s]
  refine ⟨?_, ?_, ?_, ?_⟩
  · have := yes ha (W.condR_mem (X.e y) hm) n2
    have h3 := s (X.e a) (X.e y) (g (W.prod x y))
    rw [n1, add_zero, hk] at h3
    rwa [h3] at this
  · have := no ha (W.condR_mem (W.compl (X.e y)) hm) n1
    have h3 := s (W.compl (X.e a)) (X.e y) (g (W.prod x y))
    rw [n2, zero_add, hk'] at h3
    rwa [h3] at this
  · have n3 : W.val (W.compl (X.e y)) (W.condL (X.e a) (g (W.prod x y))) = 0 := by rw [W.val_joint', n1]
    have := yes hy (W.condL_mem (X.e a) hm) n3
    have h3 := s' (X.e a) (X.e y) (g (W.prod x y))
    rw [n3, add_zero, hk] at h3
    rwa [h3] at this
  · have n3 : W.val (X.e y) (W.condL (W.compl (X.e a)) (g (W.prod x y))) = 0 := by rw [W.val_joint', n2]
    have := no hy (W.condL_mem (W.compl (X.e a)) hm) n3
    have h3 := s' (W.compl (X.e a)) (X.e y) (g (W.prod x y))
    rw [n3, zero_add, hk'] at h3
    rwa [h3] at this

/-- What lies at right angles to the question leaves no trace on either side alone, and with the
recorder started in the centre none in any pair of readings. -/
theorem perp {n : W.V} (hn : W.u _ n = 0) (he : W.val (X.e a) n = 0) :
    (∀ y, margR (g (W.prod n y)) = 0) ∧ ∀ r, W.condR r (g (W.prod n X.c)) = 0 := by
  have hn' : W.val (W.compl (X.e a)) n = 0 := by rw [W.val_compl, LinearMap.sub_apply, hn, he, sub_zero]
  -- the four equations of `branch` hold for all vectors in the first place
  have b1 : ∀ y, W.Sharp y → W.condR (X.e y) (g (W.prod n y)) = 0 := fun y hy => by
    have : W.condR (X.e y) ∘ₗ g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y =
        (W.val (X.e a)).smulRight a := ext_states fun x hx => (branch hg ha keeps ga gb hy hx).1
    have := LinearMap.congr_fun this n
    simpa [he] using this
  have b2 : ∀ y, W.Sharp y → W.condR (W.compl (X.e y)) (g (W.prod n y)) = 0 := fun y hy => by
    have : W.condR (W.compl (X.e y)) ∘ₗ g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y =
        (W.val (W.compl (X.e a))).smulRight (X.opp a) :=
      ext_states fun x hx => (branch hg ha keeps ga gb hy hx).2.1
    have := LinearMap.congr_fun this n
    simpa [hn'] using this
  have b3 : ∀ y, W.Sharp y → W.condL (X.e a) (g (W.prod n y)) = 0 := fun y hy => by
    have : W.condL (X.e a) ∘ₗ g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y =
        (W.val (X.e a)).smulRight y := ext_states fun x hx => (branch hg ha keeps ga gb hy hx).2.2.1
    have := LinearMap.congr_fun this n
    simpa [he] using this
  have b4 : ∀ y, W.Sharp y → W.condL (W.compl (X.e a)) (g (W.prod n y)) = 0 := fun y hy => by
    have : W.condL (W.compl (X.e a)) ∘ₗ g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y =
        (W.val (W.compl (X.e a))).smulRight (X.opp y) :=
      ext_states fun x hx => (branch hg ha keeps ga gb hy hx).2.2.2
    have := LinearMap.congr_fun this n
    simpa [hn'] using this
  have m1 : ∀ y, W.Sharp y → margL (g (W.prod n y)) = 0 := fun y hy => by
    have := b2 y hy; rwa [W.condR_compl, b1 y hy, sub_zero] at this
  have m2 : ∀ y, margR (g (W.prod n y)) = 0 := fun y => by
    have : margR ∘ₗ g.toLinearMap ∘ₗ W.prod n = (0 : W.V →ₗ[ℝ] W.V) := Dim.ext_sharp X fun y hy => by
      have := b4 y hy; rwa [W.condL_compl, b3 y hy, sub_zero] at this
    exact LinearMap.congr_fun this y
  refine ⟨m2, fun r => ?_⟩
  -- the readings `e_y` give nothing for the centre
  have hc : ∀ y, W.Sharp y → W.condR (X.e y) (g (W.prod n X.c)) = 0 := fun y hy => by
    have hy' := X.opp_sharp hy
    have k : W.condR (X.e y) (g (W.prod n (X.opp y))) = 0 := by
      have q : W.condR (X.e y) ∘ₗ g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip (X.opp y) =
          (W.val (W.compl (X.e a))).smulRight (X.opp a) := by
        refine ext_states fun x hx => ?_
        have hm := (hg _).2 (W.prod_mem hx hy'.1)
        change W.condR (X.e y) (g (W.prod x (X.opp y))) = W.val (W.compl (X.e a)) x • X.opp a
        have n1 : W.val (X.e a) (W.condR (X.e y) (g (W.prod x (X.opp y)))) = 0 := by
          rw [← W.val_joint]
          exact null hg ha keeps ga gb hy'.1 _ _
            (by rw [W.val_joint, W.condR_prod, show W.val (X.e y) (X.opp y) = 0 from X.no hy]; simp)
            (by rw [W.val_joint, W.condR_prod, map_smul, show W.val (X.e a) (X.opp a) = 0 from X.no ha]; simp) hx
        have n2 : W.val (W.compl (X.e a)) (W.condR (W.compl (X.e y)) (g (W.prod x (X.opp y)))) = 0 := by
          rw [← W.val_joint]
          exact null hg ha keeps ga gb hy'.1 _ _
            (by rw [W.val_joint, W.condR_prod, map_smul, W.val_compl (X.e a), LinearMap.sub_apply,
              W.Ω_unit ha.1, X.yes ha]; simp)
            (by rw [W.val_joint, W.condR_prod, X.opp_opp, W.val_compl (X.e y), LinearMap.sub_apply,
              W.Ω_unit hy.1, X.yes hy]; simp) hx
        have t : W.val (W.compl (X.e a)) (W.condR (X.e y) (g (W.prod x (X.opp y)))) =
            W.val (W.compl (X.e a)) x := by
          rw [W.condR_compl, map_sub] at n2
          rw [← sub_eq_zero.1 n2, W.val_compl, LinearMap.sub_apply, LinearMap.sub_apply]
          have := keeps _ (W.prod_mem hx hy'.1)
          rw [margL_prod _ hy'.1] at this
          rw [this, W.Ω_unit hx, W.Ω_unit (W.condR_one_mem hm)]
        obtain ⟨p, hp, z, hz, e⟩ := W.condR_mem (X.e y) hm
        rw [← t, e]
        rw [e, map_smul, smul_eq_mul] at n1
        rcases mul_eq_zero.1 n1 with h | h
        · simp [h]
        · rw [W.val_compl, LinearMap.sub_apply, map_smul, map_smul, W.Ω_unit hz, h, X.no_only ha z hz h]; simp
      have := LinearMap.congr_fun q n
      simpa [hn'] using this
    have e : X.c = (1/2 : ℝ) • y + (1/2 : ℝ) • X.opp y := by module
    rw [e, map_add, map_smul, map_smul, map_add, map_smul, map_smul, map_add, map_smul, map_smul, b1 y hy, k]
    simp
  refine LinearMap.congr_fun (f := (W.condR r)) (g := W.condR r) rfl _ |>.trans ?_
  -- every reading of the cell sees a direction of the recorder on which all sharp questions fail
  have hz : ∀ e : W.Read W.cell, W.condL e (g (W.prod n X.c)) = 0 := fun e => by
    refine sep X ?_ fun y hy => by rw [W.val_joint', hc y hy, map_zero]
    obtain ⟨y, hy⟩ := X.exists_sharp
    rw [← W.val_one, W.val_joint']
    have e1 : X.c = (1/2 : ℝ) • y + (1/2 : ℝ) • X.opp y := by module
    rw [e1, map_add, map_smul, map_smul, map_add, map_smul, map_smul, map_add, map_smul, map_smul,
      show W.condR (W.one _) (g (W.prod n y)) = 0 from m1 y hy,
      show W.condR (W.one _) (g (W.prod n (X.opp y))) = 0 from m1 _ (X.opp_sharp hy)]
    simp
  have h9 : ∀ e : W.Read W.cell, W.val e (W.condR r (g (W.prod n X.c))) = 0 := fun e => by
    rw [← W.val_joint', hz e, map_zero]
  refine sep X (by rw [← W.val_one]; exact h9 _) fun y _ => h9 _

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
  have ky : ∀ x ∈ W.Ω _, margL x = a → margL (G.g x) = a := fun x hx h =>
    X.yes_only ha _ (W.condR_one_mem ((G.g_mem x).2 hx)) (by
      rw [G.keeps x hx]; exact (congrArg _ h).trans (X.yes ha))
  have kn : ∀ x ∈ W.Ω _, margL x = X.opp a → margL (G.g x) = X.opp a := fun x hx h =>
    X.no_only ha _ (W.condR_one_mem ((G.g_mem x).2 hx)) (by
      rw [G.keeps x hx]; exact (congrArg _ h).trans (X.no ha))
  have Gs : ∀ x, G.g.symm x ∈ W.Ω _ ↔ x ∈ W.Ω _ := fun x => by rw [← G.g_mem]; simp
  have kss : ∀ x ∈ W.Ω (W.comp W.cell W.cell), W.val (X.e a) (margL (G.g.symm x)) = W.val (X.e a) (margL x) :=
    fun x hx => by have := G.keeps _ ((Gs x).2 hx); simpa using this.symm
  have ky' : ∀ x ∈ W.Ω _, margL x = a → margL (G.g.symm x) = a := fun x hx h =>
    X.yes_only ha _ (W.condR_one_mem ((Gs x).2 hx)) (by rw [kss x hx, h, X.yes ha])
  have kn' : ∀ x ∈ W.Ω _, margL x = X.opp a → margL (G.g.symm x) = X.opp a := fun x hx h =>
    X.no_only ha _ (W.condR_one_mem ((Gs x).2 hx)) (by rw [kss x hx, h]; exact X.no ha)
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
  · refine (convex_convexHull ℝ _) (subset_convexHull ℝ _ (show W.prod a p ∈ {z : W.P | ∃ p ∈ W.K, ∃ q ∈ W.K, z = W.prod p q} from ⟨a, ha.1, p, ps.1, rfl⟩))
      (subset_convexHull ℝ _ (show W.prod (X.opp a) (X.opp p) ∈ {z : W.P | ∃ p ∈ W.K, ∃ q ∈ W.K, z = W.prod p q} from ⟨_, ha'.1, _, (X.opp_sharp ps).1, rfl⟩)) t0 (by linarith) (by ring)
  · rw [key, map_add, W.val_joint e f (g.symm _),
      hides hg ha keeps ga gb hR h1 hn hen p f, map_zero, add_zero]

end Strong
end World
end OIBridge.Cells

#print axioms OIBridge.Cells.World.Strong.no_strong
