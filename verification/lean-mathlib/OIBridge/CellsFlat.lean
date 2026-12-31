import OIBridge.CellsBasic

/-! # What principles 3 and 4 say when joint readings fix the state

If joint readings of single cells fix the state, principle 3 follows from principle 1
(`unlinked_of_exact`) and principle 4 is automatic (`covert_of_LT`). -/
open OIBridge.Cells OIBridge.Cells.World
namespace OIBridge.Cells.Flat
variable {W : World}

/-- `a` lies inside no segment of the body of a cell -/
def NoFlat (W : World) (a : W.V) : Prop :=
  ∀ x ∈ W.K, ∀ y ∈ W.K, ∀ s t : ℝ, 0 < s → 0 < t → s + t = 1 → s • x + t • y = a → x = a ∧ y = a

theorem val_le {s} (r : W.Read s) {x} (hx : x ∈ W.Ω s) : W.val r x ≤ 1 := by
  have h := W.val_nonneg (W.compl r) hx
  rw [W.val_compl, LinearMap.sub_apply, W.Ω_unit hx] at h; linarith

/-- principle 1 (its "yes" half) gives: no flat piece at a sharp state -/
theorem noFlat_of_question {a : W.V} (e : W.Read W.cell) (yes : W.val e a = 1)
    (only : ∀ x ∈ W.K, W.val e x = 1 → x = a) : NoFlat W a := by
  intro x hx y hy s t hs ht hst h
  have h1 : s * W.val e x + t * W.val e y = 1 := by rw [← yes, ← h]; simp
  have hx1 := val_le e hx
  have hy1 := val_le e hy
  exact ⟨only x hx (by nlinarith), only y hy (by nlinarith)⟩

/-- joint local readings fix the state of a cell and `R` -/
def LTl (W : World) : Prop := ∀ R (x y : W.E (W.comp W.cell R)),
  (∀ (e : W.Read W.cell) (r : W.Read R), W.val (W.joint e r) x = W.val (W.joint e r) y) → x = y
def LTr (W : World) : Prop := ∀ R (x y : W.E (W.comp R W.cell)),
  (∀ (e : W.Read R) (r : W.Read W.cell), W.val (W.joint e r) x = W.val (W.joint e r) y) → x = y

theorem split {a : W.V} (hf : NoFlat W a) {p q : ℝ} {y z : W.V} (hp : 0 ≤ p) (hq : 0 ≤ q)
    (hy : y ∈ W.K) (hz : z ∈ W.K) (ha : a ∈ W.K) (h : p • y + q • z = a) : p • y = p • a := by
  have hpq : p + q = 1 := by
    have := congrArg (W.u W.cell) h
    simpa [W.Ω_unit hy, W.Ω_unit hz, W.Ω_unit ha] using this
  rcases hp.eq_or_lt with h0 | h0
  · simp [← h0]
  rcases hq.eq_or_lt with h1 | h1
  · have : p = 1 := by linarith
    subst this; subst h1; simpa using h
  · rw [(hf y hy z hz p q h0 h1 hpq h).1]

/-- principle 3 is free where joint local readings fix the state -/
theorem unlinked_of_noFlat (hl : LTl W) (hr : LTr W) (hf : ∀ a, W.Sharp a → NoFlat W a) :
    W.Unlinked where
  left := by
    intro R x a hx ha h
    refine ⟨W.condL (W.one _) x, W.condL_one_mem hx, hl R _ _ fun e r => ?_⟩
    obtain ⟨p, hp, y, hy, h1⟩ := W.condR_mem r hx
    obtain ⟨q, hq, z, hz, h2⟩ := W.condR_mem (W.compl r) hx
    have h3 : p • y + q • z = a := by rw [← h1, ← h2, W.condR_compl, h]; abel
    have h4 : W.condR r x = p • a := by rw [h1]; exact split (hf a ha) hp hq hy hz ha.1 h3
    have h5 : W.val r (W.condL (W.one _) x) = p := by
      rw [W.val_joint' (W.one _) r x, h4, W.val_one]; simp [W.Ω_unit ha.1]
    rw [W.val_joint, W.val_joint, W.condR_prod, h5, h4]
  right := by
    intro R x a hx ha h
    refine ⟨W.condR (W.one _) x, W.condR_one_mem hx, hr R _ _ fun e r => ?_⟩
    obtain ⟨p, hp, y, hy, h1⟩ := W.condL_mem e hx
    obtain ⟨q, hq, z, hz, h2⟩ := W.condL_mem (W.compl e) hx
    have h3 : p • y + q • z = a := by rw [← h1, ← h2, W.condL_compl, h]; abel
    have h4 : W.condL e x = p • a := by rw [h1]; exact split (hf a ha) hp hq hy hz ha.1 h3
    have h5 : W.val e (W.condR (W.one _) x) = p := by
      rw [← W.val_joint' e (W.one _) x, h4, W.val_one]; simp [W.Ω_unit ha.1]
    rw [W.val_joint, W.val_joint, ← W.val_joint', ← W.val_joint', W.condL_prod, h5, h4]

/-- principles 1 + "joint local readings fix the state" give principle 3 -/
theorem unlinked_of_exact (X : W.Exact) (hl : LTl W) (hr : LTr W) : W.Unlinked :=
  unlinked_of_noFlat hl hr fun _ ha => noFlat_of_question (X.e _) (X.yes ha) (X.yes_only ha)

/-- conversely principle 3 alone forbids flat pieces, if readings of a cell tell its states apart -/
theorem noFlat_of_unlinked (H : W.Unlinked)
    (sep : ∀ x y : W.V, (∀ r : W.Read W.cell, W.val r x = W.val r y) → x = y)
    {a : W.V} (ha : W.Sharp a) : NoFlat W a := by
  intro x hx y hy s t hs ht hst h
  have hm : s • W.prod x x + t • W.prod y y ∈ W.Ω (W.comp W.cell W.cell) :=
    W.Ω_convex _ (W.prod_mem hx hx) (W.prod_mem hy hy) hs.le ht.le hst
  obtain ⟨b, hb, hz⟩ := H.left hm ha (by
    simp [W.condR_prod, W.val_one, W.Ω_unit hx, W.Ω_unit hy, h])
  have key : x = y := by
    refine sep _ _ fun r => ?_
    have h1 := congrArg (fun v => W.val r (W.condR r v)) hz
    have h2 := congrArg (fun v => W.val r (W.condR (W.one _) v)) hz
    have h3 := congrArg (fun v => W.val (W.one _) (W.condR r v)) hz
    simp only [map_add, map_smul, W.condR_prod, smul_eq_mul, W.val_one, W.Ω_unit hx, W.Ω_unit hy,
      W.Ω_unit hb, W.Ω_unit ha.1, mul_one, one_mul] at h1 h2 h3
    rw [← h2, ← h3] at h1
    have h4 : s * t * (W.val r x - W.val r y) ^ 2 = 0 := by
      have : t = 1 - s := by linarith
      subst this; linear_combination h1
    have h5 : (W.val r x - W.val r y) ^ 2 = 0 := by
      rcases mul_eq_zero.1 h4 with h | h
      · exact absurd h (mul_pos hs ht).ne'
      · exact h
    exact sub_eq_zero.1 (pow_eq_zero_iff (two_ne_zero) |>.1 h5)
  subst key
  have : x = a := by rw [← h, ← add_smul, hst, one_smul]
  exact ⟨this, this⟩

/-- a two-state cell (segment `p q`) has no contact that keeps the question `e`, records from `p` or `q`,
and stays blank from `p` or `q`; so `not_segment` in principle 1 follows from the rest -/
theorem no_bit (H : W.Unlinked) {p q : W.V} (hK : W.K = segment ℝ p q) (hp : W.Sharp p)
    (hq : W.Sharp q) (e : W.Read W.cell)
    (e1 : ∀ x ∈ W.K, W.val e x = 1 → x = p) (ep : W.val e p = 1)
    (e0 : ∀ x ∈ W.K, W.val e x = 0 → x = q) (eq : W.val e q = 0)
    (g : W.P ≃ₗ[ℝ] W.P) (gm : ∀ x, g x ∈ W.Ω _ ↔ x ∈ W.Ω _)
    (keeps : ∀ x ∈ W.Ω (W.comp W.cell W.cell),
      W.val e (W.condR (W.one _) (g x)) = W.val e (W.condR (W.one _) x))
    (r w : W.V) (hrw : (r = p ∨ r = q) ∧ (w = p ∨ w = q)) (f : W.Read W.cell)
    (yes : W.val f (W.condL (W.one _) (g (W.prod p r))) = 1)
    (no : W.val f (W.condL (W.one _) (g (W.prod q r))) = 0)
    (none : W.condL (W.one _) (g (W.prod p w)) = W.condL (W.one _) (g (W.prod q w))) : False := by
  have hr : r ∈ W.K := by rcases hrw.1 with h | h <;> rw [h]; exacts [hp.1, hq.1]
  have hw : w ∈ W.K := by rcases hrw.2 with h | h <;> rw [h]; exacts [hp.1, hq.1]
  have surj : ∀ a, W.Sharp a → (∀ x ∈ W.K, W.val e x = W.val e a → x = a) → ∀ s ∈ W.K,
      ∃ y ∈ W.K, W.condL (W.one _) (g (W.prod a y)) = s := by
    intro a ha ea s hs
    have hm : g.symm (W.prod a s) ∈ W.Ω _ := by rw [← gm]; simpa using W.prod_mem ha.1 hs
    have h1 := keeps _ hm
    rw [g.apply_symm_apply, W.condR_prod, W.val_one, W.Ω_unit hs, one_smul] at h1
    obtain ⟨y, hy, h2⟩ := H.left hm ha (ea _ (W.condR_one_mem hm) h1.symm)
    exact ⟨y, hy, by rw [← h2, g.apply_symm_apply, W.condL_prod, W.val_one, W.Ω_unit ha.1, one_smul]⟩
  by_cases hne : w = r
  · subst hne; rw [none, no] at yes; exact zero_ne_one yes
  have hseg : W.K = segment ℝ r w := by
    rcases hrw with ⟨h | h, h' | h'⟩ <;> subst h <;> subst h'
    · exact absurd rfl hne
    · exact hK
    · rw [hK, segment_symm]
    · exact absurd rfl hne
  have mem : ∀ a, a ∈ W.K → ∀ y ∈ W.K, W.condL (W.one _) (g (W.prod a y)) ∈ W.K :=
    fun a ha y hy => W.condL_one_mem ((gm _).2 (W.prod_mem ha hy))
  have z0 := W.val_nonneg f (mem p hp.1 w hw)
  obtain ⟨y1, hy1, h1⟩ := surj p hp (fun x hx h => e1 x hx (h.trans ep)) _ (mem q hq.1 r hr)
  obtain ⟨y2, hy2, h2⟩ := surj q hq (fun x hx h => e0 x hx (h.trans eq)) _ (mem p hp.1 r hr)
  rw [hseg] at hy1 hy2
  obtain ⟨s, t, hs, ht, hst, rfl⟩ := hy1
  obtain ⟨s', t', hs', ht', hst', rfl⟩ := hy2
  have k1 := congrArg (W.val f) h1
  have k2 := congrArg (W.val f) h2
  simp only [map_add, map_smul, smul_eq_mul, yes, no, ← none] at k1 k2
  have hs0 : s = 0 := by nlinarith [mul_nonneg ht z0]
  have ht1 : t = 1 := by linarith
  subst hs0; subst ht1
  have : W.val f (W.condL (W.one _) (g (W.prod p w))) = 0 := by linarith
  rw [this] at k2; linarith

theorem ends {p q r : W.V} (hr : r ∈ W.K) (hK : W.K = segment ℝ p q) (hf : NoFlat W r) :
    r = p ∨ r = q := by
  have hp : p ∈ W.K := hK ▸ left_mem_segment ℝ p q
  have hq : q ∈ W.K := hK ▸ right_mem_segment ℝ p q
  rw [hK] at hr
  obtain ⟨s, t, hs, ht, hst, h⟩ := hr
  rcases hs.eq_or_lt with h0 | h0
  · right; rw [← h]; have : t = 1 := by linarith
    simp [← h0, this]
  rcases ht.eq_or_lt with h1 | h1
  · left; rw [← h]; have : s = 1 := by linarith
    simp [← h1, this]
  · exact Or.inl (hf p hp q hq s t h0 h1 hst h).1.symm

/-- the clause "K is not a segment" follows: all other clauses of principle 1, principle 3, one sharp
state `a` and one contact that keeps its question and has the clauses c and d of principle 2 -/
theorem not_segment_of_record (H : W.Unlinked) (c : W.V) (e : W.V → W.Read W.cell)
    (yes : ∀ {a}, W.Sharp a → W.val (e a) a = 1)
    (yes_only : ∀ {a}, W.Sharp a → ∀ x ∈ W.K, W.val (e a) x = 1 → x = a)
    (opp_sharp : ∀ {a}, W.Sharp a → W.Sharp ((2 : ℝ) • c - a))
    (no : ∀ {a}, W.Sharp a → W.val (e a) ((2 : ℝ) • c - a) = 0)
    (no_only : ∀ {a}, W.Sharp a → ∀ x ∈ W.K, W.val (e a) x = 0 → x = (2 : ℝ) • c - a)
    {a : W.V} (ha : W.Sharp a) (G : W.Contact)
    (keeps : ∀ x ∈ W.Ω (W.comp W.cell W.cell),
      W.val (e a) (W.condR (W.one _) (G.g x)) = W.val (e a) (W.condR (W.one _) x))
    (r w : W.V) (hr : W.Sharp r) (hw : W.Sharp w) (f : W.Read W.cell)
    (rec_yes : W.val f (W.condL (W.one _) (G.g (W.prod a r))) = 1)
    (rec_no : W.val f (W.condL (W.one _) (G.g (W.prod ((2 : ℝ) • c - a) r))) = 0)
    (none : W.condL (W.one _) (G.g (W.prod a w)) =
      W.condL (W.one _) (G.g (W.prod ((2 : ℝ) • c - a) w))) :
    ∀ p q, W.K ≠ segment ℝ p q := by
  intro p q hK
  have nf : ∀ {b}, W.Sharp b → NoFlat W b := fun hb => noFlat_of_question _ (yes hb) (yes_only hb)
  have ho := opp_sharp ha
  have hne : a ≠ (2 : ℝ) • c - a := fun h => by
    have h1 := yes ha; have h2 := no ha; rw [← h, h1] at h2; exact one_ne_zero h2
  have hK' : W.K = segment ℝ a ((2 : ℝ) • c - a) := by
    rcases ends ha.1 hK (nf ha) with h | h <;> rcases ends ho.1 hK (nf ho) with h' | h'
    · exact absurd (h.trans h'.symm) hne
    · rw [h', h]; exact hK
    · rw [h', h, segment_symm]; exact hK
    · exact absurd (h.trans h'.symm) hne
  exact no_bit H hK' ha ho (e a) (yes_only ha) (yes ha) (no_only ha) (no ha) G.g G.g_mem keeps r w
    ⟨ends hr.1 hK' (nf hr), ends hw.1 hK' (nf hw)⟩ f rec_yes rec_no none

/-! principle 4 is free too -/
/-- the results of one-cell readings on `R`, with the states they leave in the cell, fix the state -/
def LTc (W : World) : Prop := ∀ R (x y : W.E (W.comp W.cell R)),
  (∀ r : W.Read R, W.Local r → W.condR r x = W.condR r y) → x = y

variable {X : W.Exact} {a : W.V}
theorem condR_turnR (G : Record X a) (R) (r : W.Read R) (hr : W.Local r) (x) :
    W.condR r (G.turnR R x) = G.turn (W.condR r x) := by
  have sy : ∀ z, W.condR r ((G.ext R).symm z) = G.g.symm (W.condR r z) := fun z => by
    rw [LinearEquiv.eq_symm_apply, ← G.natural R r hr, LinearEquiv.apply_symm_apply]
  have f1 : ∀ y x, W.condR r (G.fwdR R y x) = G.fwd y (W.condR r x) := fun y x => by
    simp only [Record.fwdR, Record.fwd, LinearMap.comp_apply, LinearEquiv.coe_coe,
      LinearMap.flip_apply]
    rw [← W.mid_cond, LinearEquiv.apply_symm_apply, G.natural R r hr, W.mid_prod]
  have b1 : ∀ y x, W.condR r (G.bwdR R y x) = G.bwd y (W.condR r x) := fun y x => by
    simp only [Record.bwdR, Record.bwd, LinearMap.comp_apply, LinearEquiv.coe_coe,
      LinearMap.flip_apply]
    rw [← W.mid_cond, LinearEquiv.apply_symm_apply, sy, W.mid_prod]
  simp only [Record.turnR, Record.turn, LinearMap.comp_apply, f1, b1]

theorem covert_of_LT (hl : LTc W) (G : ∀ {a}, W.Sharp a → Record X a)
    (L : List {a // W.Sharp a}) (h : (L.map fun a => (G a.2).turn).prod = 1) (R) :
    (L.map fun a => (G a.2).turnR R).prod = 1 := by
  have key : ∀ (L : List {a // W.Sharp a}) (r : W.Read R), W.Local r → ∀ x,
      W.condR r ((L.map fun a => (G a.2).turnR R).prod x) =
        (L.map fun a => (G a.2).turn).prod (W.condR r x) := by
    intro L r hr
    induction L with
    | nil => intro x; simp
    | cons a L ih => intro x; simp only [List.map_cons, List.prod_cons, Module.End.mul_apply,
        condR_turnR _ _ _ hr, ih]
  refine LinearMap.ext fun x => hl R _ _ fun r hr => ?_
  rw [key L r hr, h]; rfl

end OIBridge.Cells.Flat
#print axioms OIBridge.Cells.Flat.unlinked_of_exact
#print axioms OIBridge.Cells.Flat.noFlat_of_unlinked
#print axioms OIBridge.Cells.Flat.no_bit
#print axioms OIBridge.Cells.Flat.not_segment_of_record
#print axioms OIBridge.Cells.Flat.covert_of_LT
