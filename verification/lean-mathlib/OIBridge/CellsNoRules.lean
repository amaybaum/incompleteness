import OIBridge.CellsSeen

/-! # Single-cell readings are enough: no rule about hidden numbers is needed

Three half turns about perpendicular axes do nothing to a free cell. Let a recorder decide whether they are
done to a cell that is linked to a group `s`. A sharp state of the recorder at right angles to the blank axis
then goes to a sharp state, whatever the cell is linked to, because the free cell notices nothing (`key`). So
the recorder ends unlinked, and the three half turns do nothing to the linked cell either. But each half turn
reverses hidden numbers. So there are none (`none_hidden`).

* `notes_of_records`: labels, exact questions, unlinked sharp cells, a coherent record with a quiet start for
  every sharp question, three numbers per cell: then `Notes`.
* `countAlike_of_records`: the second general rule follows.
* `OneRecord.bits_of_record`, `bits_of_two_facts'`: quantum bits, without `CountAlike` and without `Notes`. -/
namespace OIBridge.Cells
namespace World
open Module Pair
variable {W : World}

section
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys
variable {Z : W.Labels} {X : W.Exact}

/-- The law `M` of a cell and a helper takes the helper from `ζ` to `ζ1` and acts on the cell as `N`, also when
the cell is linked. -/
structure Go (M : Law Z .two) (ζ : W.V) (N : Law Z .leaf) (ζ1 : W.V) : Prop where
  free : ∀ x : W.V, M.L0 (W.prod x ζ) = W.prod (N.L0 x) ζ1
  link : ∀ (s : Tree) (x : W.E ((Tree.node .leaf s).sys W)),
    M.L s (Z.mid .leaf s .leaf (W.prod x ζ)) = Z.mid .leaf s .leaf (W.prod (N.L s x) ζ1)

namespace Go
variable {M M' : Law Z .two} {N N' : Law Z .leaf} {ζ ζ1 ζ2 : W.V}

theorem comp (h' : Go M' ζ1 N' ζ2) (h : Go M ζ N ζ1) : Go (M'.comp M) ζ (N'.comp N) ζ2 where
  free x := (congrArg M'.L0 (h.free x)).trans (h'.free _)
  link s x := (congrArg (M'.L s) (h.link s x)).trans (h'.link s _)

theorem inv (h : Go M ζ N ζ1) : Go M.inv ζ1 N.inv ζ where
  free x := (LinearEquiv.symm_apply_eq _).2 (by
    refine Eq.trans ?_ (h.free _).symm
    exact congrArg (fun q => W.prod q ζ1) (N.L0.apply_symm_apply x).symm)
  link s x := (LinearEquiv.symm_apply_eq _).2 (by
    refine Eq.trans ?_ (h.link s _).symm
    exact congrArg (fun q => Z.mid .leaf s .leaf (W.prod q ζ1)) ((N.L s).apply_symm_apply x).symm)

/-- a law of the cell alone leaves the helper alone -/
theorem wide (X : W.Exact) (hU : W.Unlinked) (T : Law Z .leaf) (ζ : W.V) : Go (T.wide .leaf) ζ T ζ where
  free x := T.on_prod X hU x ζ
  link s x := by
    have h := (T.wide s).on_prod X hU x ζ
    change Z.asc .leaf s .leaf (T.L (.node s .leaf) (Z.csa .leaf s .leaf (W.prod x ζ))) = W.prod (T.L s x) ζ at h
    have h1 : T.L (.node s .leaf) (Z.csa .leaf s .leaf (W.prod x ζ)) = Z.csa .leaf s .leaf (W.prod (T.L s x) ζ) := by
      rw [← h, Z.csa_asc]
    change Z.asc .leaf .leaf s (T.L (.node .leaf s) (Z.csa .leaf .leaf s (Z.mid .leaf s .leaf (W.prod x ζ)))) = _
    have e : ∀ y, Z.csa .leaf .leaf s (Z.mid .leaf s .leaf y) = Z.rel (.node .leaf (.node s .leaf))
        (.node .leaf (.node .leaf s)) (Equiv.sumCongr (Equiv.refl _) (Equiv.sumComm _ _)) (Z.csa .leaf s .leaf y) :=
      fun y => Z.sq (by rintro ((_ | _) | _) <;> rfl) _
    rw [e, T.move, h1, ← e, Z.asc_csa]
end Go

/-- a record contact, seen from its quiet axis -/
theorem turn_law (hU : W.Unlinked) {a : W.V} (ha : W.Sharp a) (K : Record X a) (hK : Coherent Z K.toContact) :
    ∃ D D' : Law Z .leaf, Go (Law.ofContact K.toContact hK) K.w D K.z ∧
      Go (Law.ofContact K.toContact hK) (X.opp K.w) D' (X.opp K.z) ∧
      (∀ x : W.V, (D'.comp D.inv).L0 x = K.turn x) ∧
      ∀ (s : Tree) (x : W.E ((Tree.node .leaf s).sys W)), (D'.comp D.inv).L s x = K.turnR (s.sys W) x := by
  have sz := K.z_sharp ha hU
  have hw' := X.opp_sharp K.w_sharp
  have hz' := X.opp_sharp sz
  let M := Law.ofContact K.toContact hK
  have mf : ∀ {y : W.V}, y ∈ W.K → ∀ x ∈ W.K, K.fwd y x ∈ W.K := fun hy x hx =>
    W.condR_one_mem ((K.g_mem _).2 (W.prod_mem hx hy))
  have mb : ∀ {y : W.V}, y ∈ W.K → ∀ x ∈ W.K, K.bwd y x ∈ W.K := fun hy x hx =>
    W.condR_one_mem ((K.symm_mem _).2 (W.prod_mem hx hy))
  have gz' : ∀ x, K.g.symm (W.prod x (X.opp K.z)) = W.prod (K.bwd (X.opp K.z) x) (X.opp K.w) := fun x => by
    refine neutral (X := X) (g := K.g.symm) K.symm_mem hU ha hz'.1 hw' ?_ ?_ x
    · have := K.g_a ha hU (X.opp K.w)
      rw [K.opp_w_a ha hU] at this
      rw [← this, LinearEquiv.symm_apply_apply, margR_prod ha.1]
    · have := K.g_b ha hU (X.opp K.w)
      rw [K.opp_w_b ha hU] at this
      rw [← this, LinearEquiv.symm_apply_apply, margR_prod (X.opp_sharp ha).1]
  have go : ∀ {ζ ζ1 : W.V}, W.Sharp ζ → W.Sharp ζ1 → (∀ x ∈ W.K, margR (K.g (W.prod x ζ)) = ζ1) →
      (∀ x ∈ W.K, margR (K.g.symm (W.prod x ζ1)) = ζ) → ∃ D : Law Z .leaf, Go M ζ D ζ1 := by
    intro ζ ζ1 h0 h1 h h'
    obtain ⟨D, d1, d2⟩ := Law.drop (M := M) (c := .leaf) (Rigid.sharp hU h0) (Rigid.sharp hU h1) h h'
    exact ⟨D, d1, fun s x => (Z.mid_mid .leaf .leaf s _).symm.trans (congrArg (Z.mid .leaf s .leaf) (d2 s x))⟩
  obtain ⟨D, hD⟩ := go K.w_sharp sz (fun x hx => by rw [K.g_w ha hU, margR_prod (mf K.w_sharp.1 x hx)])
    fun x hx => by rw [K.g_symm_z ha hU, margR_prod (mb sz.1 x hx)]
  obtain ⟨D', hD'⟩ := go hw' hz' (fun x hx => by rw [K.g_w' ha hU, margR_prod (mf hw'.1 x hx)])
    fun x hx => by rw [gz', margR_prod (mb hz'.1 x hx)]
  have f0 : ∀ {ζ ζ1 : W.V} {D : Law Z .leaf}, ζ1 ∈ W.K → Go M ζ D ζ1 → ∀ x, K.fwd ζ x = D.L0 x := fun h1 hD x =>
    (congrArg margL (hD.free x)).trans (margL_prod _ h1)
  have fs : ∀ {ζ ζ1 : W.V} {D : Law Z .leaf}, ζ1 ∈ W.K → Go M ζ D ζ1 → ∀ (s : Tree) x,
      K.fwdR (s.sys W) ζ x = D.L s x := fun {ζ ζ1 D} h1 hD s x => by
    have e : ∀ y : W.E (W.comp (W.comp W.cell (s.sys W)) W.cell), Z.mid .leaf s .leaf y = W.mid y :=
      Z.rel_mid .leaf s .leaf
    have h := hD.link s x
    rw [e, e] at h
    change W.condR (W.one _) (W.mid.symm (K.ext (s.sys W) (W.mid (W.prod x ζ)))) = _
    refine (congrArg _ ((LinearEquiv.symm_apply_eq _).2 h)).trans ?_
    exact margL_prod _ h1
  refine ⟨D, D', hD, hD', fun x => ?_, fun s x => ?_⟩
  · have : D.inv.L0 x = K.bwd K.z x := (LinearEquiv.symm_apply_eq _).2 (by
      rw [← f0 sz.1 hD]; exact (K.fwd_bwd ha hU x).symm)
    change D'.L0 (D.inv.L0 x) = K.fwd (X.opp K.w) (K.bwd K.z x)
    rw [this, f0 hz'.1 hD']
  · have : D.inv.L s x = K.bwdR (s.sys W) K.z x := (LinearEquiv.symm_apply_eq _).2 (by
      rw [← fs sz.1 hD]; exact (K.fwdR_bwdR ha hU x).symm)
    change D'.L s (D.inv.L s x) = K.fwdR (s.sys W) (X.opp K.w) (K.bwdR (s.sys W) K.z x)
    rw [this, fs hz'.1 hD']

theorem opp_add (X : W.Exact) (y w : W.V) : X.opp y = w + X.opp w - y := by simp only [Exact.opp]; module

/-- A law of the pair that does nothing to a free cell for `w` and for the opposite state keeps every sharp
state of the cell, whatever the helper starts in. -/
theorem keeps_sharp (hU : W.Unlinked) (M : Law Z .two) {w z : W.V} (hz : z ∈ W.K) (hz' : X.opp z ∈ W.K)
    (f1 : ∀ x : W.V, M.L0 (W.prod x w) = W.prod x z) (f2 : ∀ x : W.V, M.L0 (W.prod x (X.opp w)) = W.prod x (X.opp z))
    {x y : W.V} (hx : W.Sharp x) (hy : y ∈ W.K) : ∃ σ ∈ W.K, M.L0 (W.prod x y) = W.prod x σ := by
  let f : W.V →ₗ[ℝ] W.V := margL ∘ₗ M.L0.toLinearMap ∘ₗ W.prod (s := W.cell) (t := W.cell) x
  have fK : ∀ y ∈ W.K, f y ∈ W.K := fun y hy => W.condR_one_mem ((M.mem0 _).2 (W.prod_mem hx.1 hy))
  have e1 : f w = x := (congrArg margL (f1 x)).trans (margL_prod x hz)
  have e2 : f (X.opp w) = x := (congrArg margL (f2 x)).trans (margL_prod x hz')
  have ec : (W.val (X.e x) ∘ₗ f) X.c = 1 := by
    have e : X.c = (1/2 : ℝ) • w + (1/2 : ℝ) • X.opp w := by module
    have h1 : (W.val (X.e x) ∘ₗ f) w = 1 := (congrArg _ e1).trans (X.yes hx)
    have h2 : (W.val (X.e x) ∘ₗ f) (X.opp w) = 1 := (congrArg _ e2).trans (X.yes hx)
    rw [e, map_add, map_smul, map_smul, h1, h2]; norm_num
  have h1 : f y = x := X.yes_only hx _ (fK y hy)
    (Exact.eq_one_of_c (X := X) (φ := W.val (X.e x) ∘ₗ f) (fun y hy => val_le_one _ (fK y hy)) ec hy)
  exact hU.left ((M.mem0 _).2 (W.prod_mem hx.1 hy)) hx h1

/-- **The key step.** `hp`: every question has a balanced sharp state. The law `M` lets the helper decide
whether `N` is done to the cell. If `N` does nothing to a free cell, it does nothing to a linked one. -/
theorem key (hU : W.Unlinked) (hp : ∀ {a}, W.Sharp a → ∃ b, W.Sharp b ∧ W.val (X.e a) b = 1/2)
    (M : Law Z .two) {w z : W.V} (hw : W.Sharp w) (hz : W.Sharp z)
    (f1 : ∀ x : W.V, M.L0 (W.prod x w) = W.prod x z) (f2 : ∀ x : W.V, M.L0 (W.prod x (X.opp w)) = W.prod x (X.opp z))
    (s : Tree) (N : W.E ((Tree.node .leaf s).sys W) →ₗ[ℝ] W.E ((Tree.node .leaf s).sys W))
    (b1 : ∀ x, M.L s (Z.mid .leaf s .leaf (W.prod x w)) = Z.mid .leaf s .leaf (W.prod x z))
    (b2 : ∀ x, M.L s (Z.mid .leaf s .leaf (W.prod x (X.opp w))) = Z.mid .leaf s .leaf (W.prod (N x) (X.opp z))) (x) :
    N x = x := by
  have hw' := X.opp_sharp hw
  have hz' := X.opp_sharp hz
  have vo : ∀ {a b : W.V}, W.Sharp a → W.val (X.e a) b = 1/2 → W.val (X.e a) (X.opp b) = 1/2 := fun ha h => by
    simp only [Exact.opp, map_sub, map_smul, Exact.val_c ha, h, smul_eq_mul]; norm_num
  obtain ⟨a, ha⟩ := X.exists_sharp
  obtain ⟨b, hb, hab⟩ := hp ha
  obtain ⟨q, hq, hzq⟩ := hp hz
  have ha' := X.opp_sharp ha
  have hb' := X.opp_sharp hb
  -- a start `r` of the helper that ends in `q`
  obtain ⟨r, hr, er⟩ := keeps_sharp (X := X) hU M.inv hw.1 hw'.1
    (fun x => (LinearEquiv.symm_apply_eq _).2 (f1 x).symm) (fun x => (LinearEquiv.symm_apply_eq _).2 (f2 x).symm) ha hq.1
  have er : M.L0 (W.prod a r) = W.prod a q := ((LinearEquiv.symm_apply_eq _).1 er).symm
  obtain ⟨q1, hq1, e1⟩ := keeps_sharp hU M hz.1 hz'.1 f1 f2 ha' hr
  obtain ⟨t0, ht0, e2⟩ := keeps_sharp hU M hz.1 hz'.1 f1 f2 hb hr
  obtain ⟨t1, ht1, e3⟩ := keeps_sharp hU M hz.1 hz'.1 f1 f2 hb' hr
  have sum : W.prod a q + W.prod (X.opp a) q1 = W.prod b t0 + W.prod (X.opp b) t1 := by
    have l : ∀ u v : W.V, M.L0 (W.prod u r) + M.L0 (W.prod v r) = M.L0 (W.prod (u + v) r) := fun u v => by
      rw [← map_add, ← LinearMap.add_apply, ← map_add]
    have e : a + X.opp a = b + X.opp b := by simp only [Exact.opp]; module
    rw [← er, ← e1, ← e2, ← e3, l, l, e]
  have mix : q = (1/2 : ℝ) • t0 + (1/2 : ℝ) • t1 := by
    have h := congrArg (W.condL (X.e a)) sum
    rw [map_add, map_add, W.condL_prod, W.condL_prod, W.condL_prod, W.condL_prod, X.yes ha,
      show W.val (X.e a) (X.opp a) = 0 from X.no ha, hab, vo ha hab, one_smul, zero_smul, add_zero] at h
    exact h
  have hv := congrArg (W.val (X.e q)) mix
  rw [X.yes hq, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul] at hv
  have v0 := val_le_one (X.e q) ht0
  have v1 := val_le_one (X.e q) ht1
  have t0q : t0 = q := X.yes_only hq _ ht0 (by linarith)
  have t1q : t1 = q := X.yes_only hq _ ht1 (by linarith)
  -- the helper ends in `q` for every state of a free cell
  let p : W.V →ₗ[ℝ] W.V := margR ∘ₗ M.L0.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip r
  have pK : ∀ x ∈ W.K, p x ∈ W.K := fun x hx => W.condL_one_mem ((M.mem0 _).2 (W.prod_mem hx hr))
  have pb : p b = q := (congrArg margR e2).trans ((margR_prod hb.1 _).trans t0q)
  have pb' : p (X.opp b) = q := (congrArg margR e3).trans ((margR_prod hb'.1 _).trans t1q)
  have pc : (W.val (X.e q) ∘ₗ p) X.c = 1 := by
    have e : X.c = (1/2 : ℝ) • b + (1/2 : ℝ) • X.opp b := by module
    have h1 : (W.val (X.e q) ∘ₗ p) b = 1 := (congrArg _ pb).trans (X.yes hq)
    have h2 : (W.val (X.e q) ∘ₗ p) (X.opp b) = 1 := (congrArg _ pb').trans (X.yes hq)
    rw [e, map_add, map_smul, map_smul, h1, h2]; norm_num
  have pq : ∀ x ∈ W.K, margR (M.L0 (W.prod x r)) = q := fun x hx => X.yes_only hq _ (pK x hx)
    (Exact.eq_one_of_c (X := X) (φ := W.val (X.e q) ∘ₗ p) (fun y hy => val_le_one _ (pK y hy)) pc hx)
  have pq' : ∀ x ∈ W.K, margR (M.L0 (W.prod x (X.opp r))) = X.opp q := fun x hx => by
    rw [opp_add X r w, map_sub, map_add, map_sub, map_add, f1, f2, map_sub, map_add, pq x hx, margR_prod hx,
      margR_prod hx, ← opp_add]
  -- the same beside `s`
  let Φ : W.V →ₗ[ℝ] W.E ((Tree.node .leaf s).sys W) →ₗ[ℝ] W.E ((Tree.node (.node .leaf s) .leaf).sys W) :=
    ((W.prod (s := (Tree.node .leaf s).sys W) (t := W.cell)).compr₂
      ((Z.mid .leaf s .leaf).trans ((M.L s).trans (Z.mid .leaf .leaf s))).toLinearMap).flip
  have hΦ : ∀ y x, Φ y x = Z.mid .leaf .leaf s (M.L s (Z.mid .leaf s .leaf (W.prod x y))) := fun _ _ => rfl
  have spl : ∀ {y y1 : W.V}, y ∈ W.K → W.Sharp y1 → (∀ x ∈ W.K, margR (M.L0 (W.prod x y)) = y1) →
      ∀ x ∈ W.Ω ((Tree.node .leaf s).sys W), ∃ σ : W.E ((Tree.node .leaf s).sys W), Φ y x = W.prod σ y1 := by
    intro y y1 hy hy1 h x hx
    have hm : Φ y x ∈ W.Ω _ := by
      rw [hΦ]; exact (Z.rel_mem _ _ _ _).2 ((M.mem _ _).2 ((Z.rel_mem _ _ _ _).2 (W.prod_mem hx hy)))
    obtain ⟨σ, -, e⟩ := hU.right hm hy1 (by
      rw [hΦ]
      refine (Z.marg_mid (s := .leaf) (t := s) (p := .leaf) _).trans ?_
      rw [Z.mid_mid, M.nat s _ (.one _), Z.cond_mid_prod]
      exact h _ (W.condR_one_mem hx))
    exact ⟨σ, e⟩
  refine LinearMap.congr_fun (ext_states (f := N) (g := LinearMap.id) fun x hx => ?_) x
  obtain ⟨x1, h1⟩ := spl hr hq pq x hx
  obtain ⟨x2, h2⟩ := spl (Exact.opp_mem (X := X) hr) (X.opp_sharp hq) pq' x hx
  have h3 : Φ w x = W.prod x z := by rw [hΦ, b1, Z.mid_mid]
  have h4 : Φ (X.opp w) x = W.prod (N x) (X.opp z) := by rw [hΦ, b2, Z.mid_mid]
  have h5 : W.prod x z + W.prod (N x) (X.opp z) = W.prod x1 q + W.prod x2 (X.opp q) := by
    rw [← h1, ← h2, ← h3, ← h4, ← LinearMap.add_apply, ← LinearMap.add_apply, ← map_add, ← map_add]
    congr 2; simp only [Exact.opp]; module
  have h6 := congrArg (W.condR (W.one _)) h5
  have h7 := congrArg (W.condR (X.e z)) h5
  simp only [map_add, W.condR_prod, W.val_one, W.Ω_unit hz.1, W.Ω_unit hz'.1, W.Ω_unit hq.1,
    W.Ω_unit (X.opp_sharp hq).1, one_smul] at h6
  rw [map_add, map_add, W.condR_prod, W.condR_prod, W.condR_prod, W.condR_prod, X.yes hz,
    show W.val (X.e z) (X.opp z) = 0 from X.no hz, hzq, vo hz hzq, one_smul, zero_smul, add_zero, ← smul_add,
    ← h6] at h7
  change N x = x
  have h8 : (2 : ℝ) • x = x + N x := by
    nth_rewrite 1 [h7]; rw [smul_smul]; norm_num
  rw [two_smul] at h8; exact (add_left_cancel h8).symm

/-! ### Three half turns -/

theorem rho_conj {m : E3} (hm : ‖m‖ = 1) (β v : E3) : rho m (rho β (rho m v)) = rho (rho m β) v := by
  have h := inner_self_one hm
  simp only [rho, inner_sub_left, inner_sub_right, real_inner_smul_left, real_inner_smul_right, h,
    real_inner_comm β m]
  module

theorem rho_twice {m : E3} (hm : ‖m‖ = 1) (v : E3) : rho m (rho m v) = v := by
  have h := inner_self_one hm
  simp only [rho, inner_sub_left, real_inner_smul_left, h]; module

/-- a half turn that takes one direction to a perpendicular one -/
theorem between {α β : E3} (ha : ‖α‖ = 1) (hb : ‖β‖ = 1) (h : inner ℝ α β = (0 : ℝ)) :
    ∃ m : E3, ‖m‖ = 1 ∧ rho m α = β := by
  obtain ⟨m, hm, e⟩ := unit_of (α + β)
  set t := ‖α + β‖
  have ha1 := inner_self_one ha
  have h2 : inner ℝ α m * t = 1 := by
    have := congrArg (inner ℝ α) e
    rw [inner_add_right, ha1, h, real_inner_smul_right] at this; linarith
  have h3 : t * t = 2 := by
    rw [← real_inner_self_eq_norm_mul_norm, inner_add_left, inner_add_right, inner_add_right, ha1,
      inner_self_one hb, h, real_inner_comm, h]; norm_num
  refine ⟨m, hm, ?_⟩
  have h4 : 2 * inner ℝ α m = t := by
    have h0 : t ≠ 0 := fun h0 => by rw [h0] at h3; norm_num at h3
    exact mul_right_cancel₀ h0 (by rw [mul_assoc, h2, h3]; norm_num)
  rw [rho, h4, ← e]; abel

/-- **Nothing is hidden**: a cell linked to a group `s` has no numbers that joint readings do not show, if `s`
has none itself. -/
theorem none_hidden (hU : W.Unlinked) (G : ∀ {a}, W.Sharp a → Record X a)
    (hG : ∀ {a} (h : W.Sharp a), Coherent Z (G h).toContact) (h3 : finrank ℝ W.V0 = 3) (s : Tree)
    (hsep : ∀ y : W.E (s.sys W), (∀ r, W.Local r → W.val r y = 0) → y = 0)
    (h : W.E (W.comp W.cell (s.sys W))) (hh : ∀ r, W.Local r → W.condR r h = 0) : h = 0 := by
  obtain ⟨C⟩ := exists_coord X (fun ha => G ha) hU
  rw [h3] at C
  have hp : ∀ {a}, W.Sharp a → ∃ b, W.Sharp b ∧ W.val (X.e a) b = 1/2 := fun {a} ha => by
    obtain ⟨α, hα, e⟩ := perp_unit (C.vec a)
    exact ⟨_, C.sharp_pt hα, by rw [C.val_e (G ha) ha hU, C.u_pt, C.vec_pt, real_inner_comm, e]; norm_num⟩
  let n : OrthonormalBasis (Fin 3) ℝ E3 := (stdOrthonormalBasis ℝ E3).reindex (finCongr (by simp))
  have nn : ∀ i, ‖n i‖ = 1 := fun i => n.orthonormal.1 i
  have np : ∀ i j, i ≠ j → inner ℝ (n i) (n j) = (0 : ℝ) := fun i j hij => n.orthonormal.2 hij
  let b := C.pt 1 (n 0)
  have hb : W.Sharp b := C.sharp_pt (nn 0)
  let K := G hb
  obtain ⟨D, D', g1, g2, t0, ts⟩ := turn_law hU hb K (hG hb)
  have hz := K.z_sharp hb hU
  -- half turns as laws
  have law : ∀ m : E3, ‖m‖ = 1 → ∃ T : Law Z .leaf, ∀ x : W.V, T.L0 x = tu C m x := fun m hm => by
    obtain ⟨E, E', -, -, e, -⟩ := turn_law hU (C.sharp_pt hm) (G (C.sharp_pt hm)) (hG _)
    exact ⟨E'.comp E.inv, fun x => (e x).trans (turn_tu C hU G hm x)⟩
  -- the half turn about another axis, decided by the helper
  have one : ∀ T : Law Z .leaf, ∃ (M : Law Z .two) (I S : Law Z .leaf), Go M K.w I K.z ∧
      Go M (X.opp K.w) S (X.opp K.z) ∧ (∀ x : W.V, I.L0 x = x) ∧ (∀ s x, I.L s x = x) ∧
      (∀ x : W.V, S.L0 x = T.L0 (tu C (n 0) (T.inv.L0 x))) ∧
      ∀ k : W.E (W.comp W.cell (s.sys W)), (∀ r, W.Local r → W.condR r k = 0) → S.L s k = -k := by
    intro T
    refine ⟨(T.wide .leaf).comp ((Law.ofContact K.toContact (hG hb)).comp ((D.inv.comp T.inv).wide .leaf)),
      T.comp (D.comp (D.inv.comp T.inv)), T.comp (D'.comp (D.inv.comp T.inv)),
      (Go.wide X hU T _).comp (g1.comp (Go.wide X hU _ _)), (Go.wide X hU T _).comp (g2.comp (Go.wide X hU _ _)),
      fun x => ?_, fun s x => ?_, fun x => ?_, fun k hk => ?_⟩
    · change T.L0 (D.L0 (D.L0.symm (T.L0.symm x))) = x
      rw [LinearEquiv.apply_symm_apply, LinearEquiv.apply_symm_apply]
    · change T.L s (D.L s ((D.L s).symm ((T.L s).symm x))) = x
      rw [LinearEquiv.apply_symm_apply, LinearEquiv.apply_symm_apply]
    · exact congrArg T.L0 ((t0 _).trans (turn_tu C hU G (nn 0) _))
    · have hk' : ∀ r : W.Read (s.sys W), W.Local r → W.condR r (T.inv.L s k) = 0 := fun r hr => by
        rw [T.inv.nat s r hr]; exact (congrArg _ (hk r hr)).trans (map_zero _)
      refine (congrArg (T.L s) ((ts s _).trans (K.turnR_hidden hb hU hsep hk'))).trans ?_
      rw [map_neg]; exact congrArg _ ((T.L s).apply_symm_apply k)
  have ax : ∀ i, i ≠ 0 → ∃ (M : Law Z .two) (I S : Law Z .leaf), Go M K.w I K.z ∧
      Go M (X.opp K.w) S (X.opp K.z) ∧ (∀ x : W.V, I.L0 x = x) ∧ (∀ s x, I.L s x = x) ∧
      (∀ x : W.V, S.L0 x = tu C (n i) x) ∧
      ∀ k : W.E (W.comp W.cell (s.sys W)), (∀ r, W.Local r → W.condR r k = 0) → S.L s k = -k := by
    intro i hi
    obtain ⟨m, hm, e⟩ := between (nn 0) (nn i) (np 0 i (Ne.symm hi))
    obtain ⟨T, hT⟩ := law m hm
    obtain ⟨M, I, S, a1, a2, a3, a4, a5, a6⟩ := one T
    refine ⟨M, I, S, a1, a2, a3, a4, fun x => ?_, a6⟩
    have ti : T.inv.L0 x = tu C m x := (LinearEquiv.symm_apply_eq _).2 (by
      rw [hT]; exact C.ext (by simp) (by simp [rho_twice hm]))
    rw [a5, ti, hT]
    exact C.ext (by simp) (by rw [vec_tu, vec_tu, vec_tu, vec_tu, rho_conj hm, e])
  obtain ⟨M0, I0, S0, a1, a2, a3, a4, a5, a6⟩ := one Law.one
  obtain ⟨M1, I1, S1, b1, b2, b3, b4, b5, b6⟩ := ax 1 (by decide)
  obtain ⟨M2, I2, S2, c1, c2, c3, c4, c5, c6⟩ := ax 2 (by decide)
  have u1 := b1.comp (c1.inv.comp a1)
  have u2 := b2.comp (c2.inv.comp a2)
  have i0 : ∀ x : W.V, (I1.comp (I2.inv.comp I0)).L0 x = x := fun x => by
    change I1.L0 (I2.L0.symm (I0.L0 x)) = x
    rw [a3, b3]; exact (LinearEquiv.symm_apply_eq _).2 (c3 x).symm
  have is : ∀ x, (I1.comp (I2.inv.comp I0)).L s x = x := fun x => by
    change I1.L s ((I2.L s).symm (I0.L s x)) = x
    rw [a4, b4]; exact (LinearEquiv.symm_apply_eq _).2 (c4 s x).symm
  have j0 : ∀ x : W.V, (S1.comp (S2.inv.comp S0)).L0 x = x := fun x => by
    change S1.L0 (S2.L0.symm (S0.L0 x)) = x
    have e0 : S0.L0 x = tu C (n 0) x := a5 x
    have e2 : S2.L0.symm (S0.L0 x) = tu C (n 2) (S0.L0 x) := (LinearEquiv.symm_apply_eq _).2 (by
      rw [c5]; exact C.ext (by simp) (by simp [rho_twice (nn 2)]))
    rw [e2, b5, e0]
    refine C.ext (by simp) ?_
    have := rho_rho n 0 (rho (n 0) (C.vec x))
    rw [vec_tu, vec_tu, vec_tu]
    exact this.trans (rho_twice (nn 0) _)
  have k1 := key (X := X) hU hp (M1.comp (M2.inv.comp M0)) K.w_sharp hz
    (fun x => (u1.free x).trans (congrArg (fun q => W.prod q K.z) (i0 x)))
    (fun x => (u2.free x).trans (congrArg (fun q => W.prod q (X.opp K.z)) (j0 x))) s
    ((S1.comp (S2.inv.comp S0)).L s).toLinearMap
    (fun x => (u1.link s x).trans (congrArg (fun q => Z.mid .leaf s .leaf (W.prod q K.z)) (is x)))
    (fun x => u2.link s x) h
  have k2 : (S1.comp (S2.inv.comp S0)).L s h = -h := by
    change S1.L s ((S2.L s).symm (S0.L s h)) = -h
    have e2 : (S2.L s).symm (-h) = h := (LinearEquiv.symm_apply_eq _).2 (c6 h hh).symm
    rw [a6 h hh, e2, b6 h hh]
  have k3 : h = -h := k1.symm.trans k2
  have k4 : (2 : ℝ) • h = 0 := by rw [two_smul]; nth_rewrite 2 [k3]; abel
  exact (smul_eq_zero.1 k4).resolve_left two_ne_zero

/-! ### All groups -/

theorem sep_of_records (hU : W.Unlinked) (G : ∀ {a}, W.Sharp a → Record X a)
    (hG : ∀ {a} (h : W.Sharp a), Coherent Z (G h).toContact) (h3 : finrank ℝ W.V0 = 3) : ∀ t : Tree, t.Sep W := by
  have nd : ∀ (t p : Tree), p.Sep W → Tree.Sep W (.node t p) := by
    intro t
    induction t with
    | leaf =>
      intro p hp x h
      refine none_hidden hU (fun ha => G ha) hG h3 p (fun y hy => hp y fun r hr => hy r (Tree.PR.isLocal p r hr)) x
        fun r hr => ?_
      refine cell_fixed X fun e => ?_
      have : W.condL e x = 0 := hp _ fun q hq => by
        rw [W.val_joint', ← W.val_joint]; exact h _ ⟨e, q, trivial, hq, rfl⟩
      rw [← W.val_joint', this, map_zero]
    | node a b ia ib => exact fun p hp => fix_assoc Z.regroup (ia (.node b p) (ib p hp))
  intro t
  cases t with
  | leaf => exact fun y h => cell_fixed X fun r => h r trivial
  | node s t =>
    refine nd s t ?_
    induction t with
    | leaf => exact fun y h => cell_fixed X fun r => h r trivial
    | node a b _ ib => exact nd a b ib

/-- **Local tomography is a conclusion.** Labels, exact questions, a sharp cell linked to nothing, for every
sharp question a record that can be undone, has a quiet start and leaves the rest alone, three numbers per
cell: then joint readings of single cells are enough for every group. No rule about hidden numbers. -/
theorem notes_of_records (Z : W.Labels) (X : W.Exact) (hU : W.Unlinked) (G : ∀ {a}, W.Sharp a → Record X a)
    (hG : ∀ {a} (h : W.Sharp a), Coherent Z (G h).toContact) (h3 : finrank ℝ W.V0 = 3) : W.Notes := by
  intro s t x y h
  obtain ⟨s, rfl⟩ := Z.groups.2 s
  obtain ⟨t, rfl⟩ := Z.groups.2 t
  exact fix_diff (Tree.PR.isLocal s) (Tree.PR.isLocal t) (sep_of_records hU (fun ha => G ha) hG h3 (.node s t)) x y h

theorem fam_of_PR : ∀ (t : Tree) (r : W.Read (t.sys W)), t.PR W r → ∃ f, r = t.fam W f
  | .leaf, r, _ => ⟨fun _ => r, rfl⟩
  | .node s t, _, ⟨e, r, h1, h2, h⟩ => by
    obtain ⟨f, rfl⟩ := fam_of_PR s e h1
    obtain ⟨g, rfl⟩ := fam_of_PR t r h2
    exact ⟨Sum.elim f g, h⟩

/-- The rule "states that no single-cell reading ever tells apart count as the same" is a conclusion. -/
theorem countAlike_of_records (hU : W.Unlinked) (G : ∀ {a}, W.Sharp a → Record X a)
    (hG : ∀ {a} (h : W.Sharp a), Coherent Z (G h).toContact) (h3 : finrank ℝ W.V0 = 3) : CountAlike W Z := by
  intro s x _ y _ h
  refine sub_eq_zero.1 (sep_of_records hU (fun ha => G ha) hG h3 s _ fun r hr => ?_)
  obtain ⟨f, rfl⟩ := fam_of_PR s r hr
  have := h s _ (.rel s s (Equiv.refl _)) f
  rw [LinearEquiv.coe_coe, Z.rel_refl, Z.rel_refl] at this
  rw [map_sub, sub_eq_zero]; exact this

theorem bits_of_records (Z : W.Labels) (X : W.Exact) (hU : W.Unlinked) (G : ∀ {a}, W.Sharp a → Record X a)
    (hG : ∀ {a} (h : W.Sharp a), Coherent Z (G h).toContact) (h3 : finrank ℝ W.V0 = 3) :
    W.Notes ∧ AreBits X := by
  have N := notes_of_records Z X hU (fun ha => G ha) hG h3
  obtain ⟨P, e⟩ := Full.six ⟨X, fun ha => G ha, hU, N⟩
  have := six_principles P Z.regroup
  rw [e] at this
  exact ⟨N, this⟩

/-- **One question, one gradual record: quantum bits.** Nothing about hidden numbers or about joint readings is
assumed. -/
theorem OneRecord.bits_of_record (O : OneRecord W Z) : ∃ X : W.Exact, X.e O.a = O.e ∧ W.Notes ∧ AreBits X := by
  obtain ⟨H, g, he, hg, ⟨γ⟩⟩ := O.ground_of_one
  exact ⟨H.X, he, bits_of_records Z H.X H.unlinked (fun ha => (quiet_spreads H O.a_sharp g hg ha).choose)
    (fun ha => (quiet_spreads H O.a_sharp g hg ha).choose_spec) (three_of_gradual H O.a_sharp g hg γ)⟩

/-- **The two facts alone** give quantum bits. -/
theorem bits_of_two_facts' (H : Common W Z) (hs : StrongLink Z H.X) (h3 : ThreeEven H.X) :
    W.Notes ∧ AreBits H.X :=
  bits_of_records Z H.X H.unlinked (fun ha => (blank_everywhere H hs ha).choose)
    (fun ha => (blank_everywhere H hs ha).choose_spec) (three_numbers H hs h3)

end
end World
end OIBridge.Cells

#print axioms OIBridge.Cells.World.key
#print axioms OIBridge.Cells.World.none_hidden
#print axioms OIBridge.Cells.World.notes_of_records
#print axioms OIBridge.Cells.World.countAlike_of_records
#print axioms OIBridge.Cells.World.OneRecord.bits_of_record
#print axioms OIBridge.Cells.World.bits_of_two_facts'
