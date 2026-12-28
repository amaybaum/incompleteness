import re
def cut(s,a,b):
    assert s.count(a)==1,(a,s.count(a)); i=s.index(a); j=s.index(b,i); return s[:i]+s[j:]
p='CellsLimits.lean'; s=open(p).read()
s=cut(s,"/-- nothing is done -/\n","/-- first `C'`, then `C` -/")
s=cut(s,"theorem Contact.lim_g_symm","theorem Contact.lim_ext_symm")
s=cut(s,"theorem Contact.often_g_symm","theorem Contact.often_ext_symm")
s=cut(s,"theorem Coherent.nil","theorem Coherent.mul")
s=cut(s,"/-- the same with a sharp state that is kept -/","/-- Otherwise every direction is reversed")
s=cut(s,"namespace Plain\n","end World\nend OIBridge.Cells")
s=cut(s,"#print axioms OIBridge.Cells.World.Rec.blank_or_universal","\n")
s=s.rstrip('\n')+'\n'
open(p,'w').write(s)
p='CellsLinksModel.lean'; s=open(p).read()
s=cut(s,"theorem lf_node","/-- the labels, when the cells are renamed -/")
s=cut(s,"theorem ren_ren","\n/-- readings on the second part, both")
s=cut(s,"theorem pR_comm","theorem one_sub")
open(p,'w').write(s)
p='CellsStrong.lean'; s=open(p).read()
i=s.index("/-- started in a sharp `y`: whatever"); j=s.index("end\n\n/-- **Everything at right angles")
new='''omit hg ha keeps ga gb in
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
      (fun x hx => (cu _ _).trans (by rw [show W.val (X.e a) _ = 0 from (never hy f f1 f0 x hx).1, sub_zero])) n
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
    have e1 := line (X.yes_only hy) (F := W.condL (X.e a) ∘ₗ g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y)
      (fun x hx => W.condL_mem _ ((hg _).2 (W.prod_mem hx hy.1)))
      (fun x hx => (sub_eq_zero.1 ((cu _ _).symm.trans ((W.val_joint' _ _ _).trans
        (never hy.1 _ (X.yes hy) (X.no hy) x hx).1))).symm) n
    have e2 := line (only' hy)
      (F := W.condL (W.compl (X.e a)) ∘ₗ g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y)
      (fun x hx => W.condL_mem _ ((hg _).2 (W.prod_mem hx hy.1)))
      (fun x hx => (cu _ _).trans (by rw [show W.val (X.e y) _ = 0 from (W.val_joint' _ _ _).trans
        (never hy.1 _ (X.yes hy) (X.no hy) x hx).2, sub_zero])) n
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

'''
s=s[:i]+new+s[j:]
a="  · refine (convex_convexHull ℝ _) (subset_convexHull ℝ _ (show"
i=s.index(a); j=s.index("  · rw [key, map_add, W.val_joint e f (g.symm _)",i)
s=s[:i]+'''  · exact (convex_convexHull ℝ _) (subset_convexHull ℝ _ ⟨a, ha.1, p, ps.1, rfl⟩)
      (subset_convexHull ℝ _ ⟨_, ha'.1, _, (X.opp_sharp ps).1, rfl⟩) t0 (by linarith) (by ring)
'''+s[j:]
open(p,'w').write(s)
