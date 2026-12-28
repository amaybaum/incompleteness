import OIBridge.CellsTwo

/-! # Records that arise gradually, and a recorder that can be set not to record

The two facts of `CellsTwo` (one strong link, three balanced questions) are replaced by two conditions on
one single contact `g` that records a question of a cell:

* it has a quiet start: with the recorder in one sharp state, the recorder ends the same whatever the
  cell says (the field `w` of `Record`);
* it arises gradually (`Gradual`): a continuous path of contacts leads from "nothing" to `g`, and each of
  them keeps the chances of the question that is recorded.

* `quiet_spreads`: one record with a quiet start gives one to every sharp question.
* `three_of_gradual`: a cell then has three numbers.
* `bits_of_gradual`: with the common ground and the two general rules, `n` cells are `n` quantum bits. -/
namespace OIBridge.Cells
namespace World
open Module
variable {W : World}

/-- **The contact arises gradually**: from nothing (`0`) to `G` (`1`) through contacts that all can be
undone and keep the chances of the question of `a`. -/
structure Gradual (X : W.Exact) (a : W.V) (G : W.Contact) where
  path : unitInterval → W.Contact
  cont : ∀ x, Continuous fun t => (path t).g x
  start : ∀ x, (path 0).g x = x
  finish : ∀ x, (path 1).g x = G.g x
  keeps : ∀ t, Keeps X a (path t)

section
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys
variable {Z : W.Labels}

/-- **One quiet start is enough**: every sharp question has a record with a quiet start. No strong link is
assumed. `Common` still assumes unlinked sharp cells and a record that can be undone for every sharp
question; what spreads is the quiet start. -/
theorem quiet_spreads (H : Common W Z) {b : W.V} (hb : W.Sharp b) (g : Record H.X b)
    (hg : Coherent Z g.toContact) {a : W.V} (ha : W.Sharp a) :
    ∃ G : Record H.X a, Coherent Z G.toContact := by
  have hU := H.unlinked
  obtain ⟨C, c1, c2, c3, T, T', t1, t2, t3⟩ := corrected Z hU ha (H.G ha)
  have hT : ∀ y, T y ∈ W.K ↔ y ∈ W.K := slice_mem ha.1 t1
  have hT' : ∀ y, T' y ∈ W.K ↔ y ∈ W.K := slice_mem (H.X.opp_sharp ha).1 t2
  have c1' : ∀ y, C.g (W.prod a y) = W.prod a y := corrected_pair Z c1 c3
  have o1 : T' (H.G ha).r = H.X.opp (T (H.G ha).r) := by
    refine Strong.opposite (f := (H.G ha).f) (Exact.sym_sharp (X := H.X) T hT (H.G ha).r_sharp)
      (Exact.sym_sharp (X := H.X) T' hT' (H.G ha).r_sharp) ?_ ?_
    · have := (H.G ha).rec_yes; rw [t1] at this; exact (congrArg _ (margR_prod ha.1 _)).symm.trans this
    · have := (H.G ha).rec_no
      exact (congrArg _ ((congrArg _ (t2 (H.G ha).r)).trans (margR_prod (H.X.opp_sharp ha).1 _))).symm.trans this
  have o2 : (T'.trans T.symm) (H.G ha).r = H.X.opp (H.G ha).r := by
    change T.symm (T' (H.G ha).r) = _
    rw [o1, Exact.sym_opp (X := H.X) T.symm (fun x => by rw [← hT]; simp), LinearEquiv.symm_apply_apply]
  obtain ⟨n, -, ⟨G', -, h, -⟩ | ⟨G', e, h3, h4⟩⟩ :=
    blank_or_universal (X := H.X) ha c1 c2 c1' (B := T'.trans T.symm) t3 (H.G ha).r_sharp o2
  · exact ⟨G', h⟩
  · obtain ⟨G, h, -⟩ := blank_transfer Z hU ha hb (C.often n) (c1.often n) (Keeps.often n c2)
      (by rw [← e]; exact h3) (by
        intro y; rw [← e]; exact (h4 y).trans (congrArg _ (Strong.rev_apply y).symm)) g hg
    exact ⟨G, h⟩
end

/-- a contact that keeps the chances of a question acts on the recorder alone while the cell gives a
certain answer -/
theorem slice_ex (hU : W.Unlinked) {X : W.Exact} {a b : W.V} {G : W.Contact} (hk : Keeps X a G)
    (hb : W.Sharp b) (only : ∀ x ∈ W.K, W.val (X.e a) x = W.val (X.e a) b → x = b) :
    ∃ T : W.V ≃ₗ[ℝ] W.V, (∀ y, G.g (W.prod b y) = W.prod b (T y)) ∧
      ∀ y, T y = margR (G.g (W.prod b y)) := by
  have s : ∀ y ∈ W.K, G.g (W.prod b y) = W.prod b (margR (G.g (W.prod b y))) := by
    intro y hy
    have h0 := W.prod_mem hb.1 hy
    have hm := (G.g_mem _).2 h0
    obtain ⟨z, hz, e⟩ := hU.left hm hb (only _ (W.condR_one_mem hm) (by
      rw [hk _ h0]; exact congrArg _ (margL_prod b hy)))
    rw [e, margR_prod hb.1]
  have s' : ∀ y, G.g (W.prod b y) = W.prod b (margR (G.g (W.prod b y))) := by
    have : G.g.toLinearMap ∘ₗ W.prod b = W.prod b ∘ₗ margR ∘ₗ G.g.toLinearMap ∘ₗ W.prod b :=
      ext_states fun y hy => s y hy
    exact fun y => LinearMap.congr_fun this y
  have inj : Function.Injective (margR ∘ₗ G.g.toLinearMap ∘ₗ W.prod b : W.V →ₗ[ℝ] W.V) := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro y hy
    have h1 := s' y
    rw [show margR (G.g (W.prod b y)) = 0 from hy, map_zero, LinearEquiv.map_eq_zero_iff] at h1
    have := margR_prod hb.1 y
    rw [h1, map_zero] at this; exact this.symm
  exact ⟨LinearEquiv.ofInjectiveEndo _ inj, fun y => s' y, fun y => rfl⟩

/-- along the way the recorder is never turned over -/
theorem Gradual.det_pos (hU : W.Unlinked) {X : W.Exact} {a b : W.V} {G : W.Contact} (γ : Gradual X a G)
    (hb : W.Sharp b) (only : ∀ x ∈ W.K, W.val (X.e a) x = W.val (X.e a) b → x = b)
    {T : W.V ≃ₗ[ℝ] W.V} (hT : ∀ y, G.g (W.prod b y) = W.prod b (T y)) :
    0 < LinearMap.det (T : W.V →ₗ[ℝ] W.V) := by
  let F : unitInterval → (W.V →ₗ[ℝ] W.V) := fun t => margR ∘ₗ (γ.path t).g.toLinearMap ∘ₗ W.prod b
  let B := Module.finBasis ℝ W.V
  have hc : Continuous fun t => LinearMap.det (F t) := by
    have : (fun t => LinearMap.det (F t)) = fun t => (LinearMap.toMatrix B B (F t)).det := by
      funext t; rw [LinearMap.det_toMatrix]
    rw [this]
    refine Continuous.matrix_det (continuous_matrix fun i j => ?_)
    simp only [LinearMap.toMatrix_apply]
    let l : W.P →ₗ[ℝ] ℝ := (LinearMap.proj i ∘ₗ B.equivFun.toLinearMap) ∘ₗ margR
    exact (LinearMap.continuous_of_finiteDimensional l).comp (γ.cont (W.prod b (B j)))
  have hne : ∀ t, LinearMap.det (F t) ≠ 0 := by
    intro t
    obtain ⟨S, -, hS⟩ := slice_ex hU (γ.keeps t) hb only
    have : F t = (S : W.V →ₗ[ℝ] W.V) := LinearMap.ext fun y => (hS y).symm
    rw [this]; exact (LinearEquiv.isUnit_det' S).ne_zero
  have h0 : LinearMap.det (F 0) = 1 := by
    have : F 0 = LinearMap.id := LinearMap.ext fun y => by
      change margR ((γ.path 0).g (W.prod b y)) = y
      rw [γ.start, margR_prod hb.1]
    rw [this, LinearMap.det_id]
  have h1 : F 1 = (T : W.V →ₗ[ℝ] W.V) := LinearMap.ext fun y => by
    change margR ((γ.path 1).g (W.prod b y)) = T y
    rw [γ.finish, hT, margR_prod hb.1]
  rw [← h1]
  by_contra hlt
  push Not at hlt
  obtain ⟨t, ht⟩ := mem_range_of_exists_le_of_exists_ge hc ⟨1, hlt⟩ ⟨0, by rw [h0]; norm_num⟩
  exact hne t ht

/-- In the plane, a symmetry of the round cell that keeps one direction and doesn't turn the plane over
does nothing. -/
theorem plane_still {X : W.Exact} (C : Coord X 2) (T : W.V ≃ₗ[ℝ] W.V) (hT : ∀ x, T x ∈ W.K ↔ x ∈ W.K)
    {w : W.V} (hw : W.Sharp w) (hTw : T w = w) (hd : 0 < LinearMap.det (T : W.V →ₗ[ℝ] W.V)) :
    ∀ x, T x = x := by
  have hwn : C.vec w ≠ 0 := by
    intro h
    have hwc : w = X.c := C.ext (by rw [W.Ω_unit hw.1, X.u_c]) (by rw [h, C.vec_c])
    have := X.no hw
    have hy := X.yes hw
    rw [show (2 : ℝ) • X.c - w = w by rw [hwc]; module, hy] at this
    norm_num at this
  set v := C.vec w with hv
  let q : EuclideanSpace ℝ (Fin 2) := !₂[-(v 1), v 0]
  have hvq : inner ℝ v q = (0 : ℝ) := by simp [q, PiLp.inner_apply, Fin.sum_univ_two]; ring
  have n0 : v 0 ^ 2 + v 1 ^ 2 ≠ 0 := by
    intro h
    have a0 : v 0 = 0 := by nlinarith [sq_nonneg (v 0), sq_nonneg (v 1)]
    have a1 : v 1 = 0 := by nlinarith [sq_nonneg (v 0), sq_nonneg (v 1)]
    exact hwn (by ext i; fin_cases i; exacts [a0, a1])
  let e : Fin 3 → W.V := ![X.c, C.pt 0 v, C.pt 0 q]
  have uT := u_sym hT
  have e0 : T (e 0) = e 0 := Exact.sym_c (X := X) T hT
  have e1 : T (e 1) = e 1 := by
    have : e 1 = w - X.c := C.ext (by simp [e, W.Ω_unit hw.1, X.u_c]) (by simp [e, hv])
    rw [this, map_sub, hTw, Exact.sym_c (X := X) T hT]
  obtain ⟨g, hg, hg1⟩ : ∃ g : ℝ, T (e 2) = g • e 2 ∧ g * g = 1 := by
    set y := C.vec (T (e 2)) with hy
    have i1 : inner ℝ v y = (0 : ℝ) := by
      have := C.sym_inner T hT (e 1) (e 2)
      rw [e1] at this
      have a1 : C.vec (e 1) = v := by simp [e]
      have a2 : C.vec (e 2) = q := by simp [e]
      rw [a1, a2, hvq] at this; exact this
    have i2 : inner ℝ y y = (inner ℝ q q : ℝ) := by
      have := C.sym_inner T hT (e 2) (e 2)
      have a2 : C.vec (e 2) = q := by simp [e]
      rwa [a2] at this
    simp only [PiLp.inner_apply, Fin.sum_univ_two, RCLike.inner_apply, conj_trivial] at i1 i2
    have q0 : q 0 = -(v 1) := by simp [q]
    have q1 : q 1 = v 0 := by simp [q]
    rw [q0, q1] at i2
    let g := (y 1 * v 0 - y 0 * v 1) / (v 0 ^ 2 + v 1 ^ 2)
    have y0 : y 0 = g * -(v 1) := by
      simp only [g]; field_simp; linear_combination (v 0) * i1
    have y1 : y 1 = g * v 0 := by
      simp only [g]; field_simp; linear_combination (v 1) * i1
    refine ⟨g, C.ext (by rw [uT, map_smul]; simp [e]) ?_, ?_⟩
    · rw [map_smul, ← hy, show C.vec (e 2) = q by simp [e]]
      ext i; fin_cases i
      · simpa [q0] using y0
      · simpa [q1] using y1
    · rw [y0, y1] at i2
      have : (g * g - 1) * (v 0 ^ 2 + v 1 ^ 2) = 0 := by linear_combination i2
      rcases mul_eq_zero.1 this with h | h
      · linarith
      · exact absurd h n0
  have li : LinearIndependent ℝ e := by
    rw [Fintype.linearIndependent_iff]
    intro k hk
    rw [Fin.sum_univ_three] at hk
    have k0 : k 0 = 0 := by simpa [e, X.u_c] using congrArg (W.u _) hk
    have hk' := congrArg C.vec hk
    have hk2 : k 1 • v + k 2 • q = 0 := by simpa [e] using hk'
    have c0 : k 1 * v 0 + k 2 * -(v 1) = 0 := by simpa [q] using congrArg (fun z => z 0) hk2
    have c1 : k 1 * v 1 + k 2 * v 0 = 0 := by simpa [q] using congrArg (fun z => z 1) hk2
    have k1 : k 1 = 0 := by
      have : k 1 * (v 0 ^ 2 + v 1 ^ 2) = 0 := by linear_combination (v 0) * c0 + (v 1) * c1
      exact (mul_eq_zero.1 this).resolve_right n0
    have k2 : k 2 = 0 := by
      have : k 2 * (v 0 ^ 2 + v 1 ^ 2) = 0 := by linear_combination (v 0) * c1 - (v 1) * c0
      exact (mul_eq_zero.1 this).resolve_right n0
    intro i; fin_cases i; exacts [k0, k1, k2]
  have sp : ⊤ ≤ Submodule.span ℝ (Set.range e) := by
    intro x _
    have key : x = W.u _ x • e 0 +
        ((C.vec x 0 * v 0 + C.vec x 1 * v 1) / (v 0 ^ 2 + v 1 ^ 2)) • e 1 +
        ((C.vec x 1 * v 0 - C.vec x 0 * v 1) / (v 0 ^ 2 + v 1 ^ 2)) • e 2 := by
      refine C.ext (by simp [e, X.u_c]) ?_
      ext i; fin_cases i
      · simp [e, q]; field_simp; ring
      · simp [e, q]; field_simp; ring
    rw [key]
    have m : ∀ i, e i ∈ Submodule.span ℝ (Set.range e) := fun i => Submodule.subset_span ⟨i, rfl⟩
    exact add_mem (add_mem (Submodule.smul_mem _ _ (m 0)) (Submodule.smul_mem _ _ (m 1)))
      (Submodule.smul_mem _ _ (m 2))
  let B : Basis (Fin 3) ℝ W.V := Basis.mk li sp
  have hB : ∀ i, B i = e i := fun i => Basis.mk_apply li sp i
  have hdet : LinearMap.det (T : W.V →ₗ[ℝ] W.V) = g := by
    have hD : LinearMap.toMatrix B B (T : W.V →ₗ[ℝ] W.V) = Matrix.diagonal ![1, 1, g] := by
      ext i j
      rw [LinearMap.toMatrix_apply]
      have : (T : W.V →ₗ[ℝ] W.V) (B j) = ![1, 1, g] j • B j := by
        fin_cases j
        · simpa [hB] using e0
        · simpa [hB] using e1
        · simpa [hB] using hg
      rw [this, map_smul, Basis.repr_self, Finsupp.smul_apply, Finsupp.single_apply, Matrix.diagonal_apply]
      by_cases h : j = i
      · subst h; simp
      · simp [h, Ne.symm h]
    rw [← LinearMap.det_toMatrix B, hD, Matrix.det_diagonal, Fin.prod_univ_three]; simp
  have g1 : g = 1 := by
    rw [hdet] at hd; nlinarith
  have : (T : W.V →ₗ[ℝ] W.V) = LinearMap.id := B.ext fun i => by
    rw [hB]; fin_cases i
    · exact e0
    · exact e1
    · simpa [g1] using hg
  exact fun x => LinearMap.congr_fun this x

variable {Z : W.Labels}

/-- **Three numbers.** Given `Common` (unlinked sharp cells, and for every sharp question a record that can
be undone), one record that arises gradually and has a quiet start leaves a cell three numbers. -/
theorem three_of_gradual (H : Common W Z) {b : W.V} (hb : W.Sharp b) (g : Record H.X b)
    (hg : Coherent Z g.toContact) (γ : Gradual H.X b g.toContact) : finrank ℝ W.V0 = 3 := by
  have hU := H.unlinked
  have Gs : ∀ {a}, W.Sharp a → Record H.X a := fun ha => (quiet_spreads H hb g hg ha).choose
  rcases Dim.dim_two_or_three (X := H.X) (fun ha => Gs ha) hU with h2 | h3
  swap
  · exact h3
  exfalso
  obtain ⟨C⟩ := exists_coord H.X (fun ha => Gs ha) hU
  rw [h2] at C
  have hb' := H.X.opp_sharp hb
  have o1 : ∀ x ∈ W.K, W.val (H.X.e b) x = W.val (H.X.e b) b → x = b :=
    fun x hx h => H.X.yes_only hb x hx (h.trans (H.X.yes hb))
  have o2 : ∀ x ∈ W.K, W.val (H.X.e b) x = W.val (H.X.e b) (H.X.opp b) → x = H.X.opp b :=
    fun x hx h => H.X.no_only hb x hx (h.trans (H.X.no hb))
  obtain ⟨T, t1, -⟩ := slice_ex hU (G := g.toContact) g.keeps hb o1
  obtain ⟨T', t2, -⟩ := slice_ex hU (G := g.toContact) g.keeps hb' o2
  have d1 := γ.det_pos hU hb o1 t1
  have d2 := γ.det_pos hU hb' o2 t2
  have m1 : ∀ y, T y ∈ W.K ↔ y ∈ W.K := slice_mem (G := g.toContact) hb.1 t1
  have m2 : ∀ y, T' y ∈ W.K ↔ y ∈ W.K := slice_mem (G := g.toContact) hb'.1 t2
  let V := T'.trans T.symm
  have hV : ∀ x, V x ∈ W.K ↔ x ∈ W.K := fun x => by
    rw [← m1, ← m2 x]; change T (T.symm (T' x)) ∈ W.K ↔ _; rw [T.apply_symm_apply]
  have hw : V g.w = g.w := by
    have h := g.none
    have e1 : W.condL (W.one _) (g.g (W.prod b g.w)) = T g.w := by rw [t1]; exact margR_prod hb.1 _
    have e2 : W.condL (W.one _) (g.g (W.prod ((2 : ℝ) • H.X.c - b) g.w)) = T' g.w :=
      (congrArg _ (t2 g.w)).trans (margR_prod hb'.1 _)
    rw [e1, e2] at h
    change T.symm (T' g.w) = g.w
    rw [← h, T.symm_apply_apply]
  have hd : 0 < LinearMap.det (V : W.V →ₗ[ℝ] W.V) := by
    have : (T' : W.V →ₗ[ℝ] W.V) = (T : W.V →ₗ[ℝ] W.V) ∘ₗ (V : W.V →ₗ[ℝ] W.V) :=
      LinearMap.ext fun x => (T.apply_symm_apply (T' x)).symm
    rw [this, LinearMap.det_comp] at d2
    exact (mul_pos_iff_of_pos_left d1).1 d2
  have still := plane_still C V hV g.w_sharp hw hd g.r
  have hr : T' g.r = T g.r := by
    have : T.symm (T' g.r) = g.r := still
    rw [← this, T.apply_symm_apply, this]
  have y := g.rec_yes
  have n := g.rec_no
  have e1 : W.condL (W.one _) (g.g (W.prod b g.r)) = T g.r := by rw [t1]; exact margR_prod hb.1 _
  have e2 : W.condL (W.one _) (g.g (W.prod ((2 : ℝ) • H.X.c - b) g.r)) = T' g.r :=
    (congrArg _ (t2 g.r)).trans (margR_prod hb'.1 _)
  rw [e1] at y; rw [e2, hr, y] at n; norm_num at n

/-- **Gradual records leave quantum bits.** Exact questions, a sharp cell linked to nothing, a record that
can be undone for every sharp question; one of these records arises gradually and has a quiet start; and
the two general rules. Then single-cell readings are enough for every group, and `n` cells are exactly `n`
quantum bits. Neither a strong link nor balanced questions are assumed. -/
theorem bits_of_gradual (H : Common W Z) {b : W.V} (hb : W.Sharp b) (g : Record H.X b)
    (hg : Coherent Z g.toContact) (γ : Gradual H.X b g.toContact) (h : CountAlike W Z) :
    W.Notes ∧ AreBits H.X := by
  have N : W.Notes := notes_of_rules H.X H.unlinked (fun ha => (quiet_spreads H hb g hg ha).choose)
    (three_of_gradual H hb g hg γ) h Z.groups.2
  obtain ⟨P, e⟩ := Full.six ⟨H.X, fun ha => (quiet_spreads H hb g hg ha).choose, H.unlinked, N⟩
  have := six_principles P Z.regroup
  rw [e] at this
  exact ⟨N, this⟩

end World
end OIBridge.Cells

#print axioms OIBridge.Cells.World.quiet_spreads
#print axioms OIBridge.Cells.World.three_of_gradual
#print axioms OIBridge.Cells.World.bits_of_gradual
