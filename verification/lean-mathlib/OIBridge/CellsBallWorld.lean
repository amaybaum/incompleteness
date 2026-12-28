import OIBridge.CellsCompany

/-! # A world of balls

For every `m ≥ 2` a world of cells with `m` numbers (`BW m`, exact questions `exact`). A cell is the ball in
`m` dimensions. A state of a group is ANY normalised table of numbers that gives a chance of at least `0` to
every question that is a product of one question for every cell. Readings are the sums of such product
questions, with their opposite. The cells can be listed in any order (`labels`), and single-cell readings fix
the state of every group (`notes`), so procedures alike alone are alike in company. -/
namespace OIBridge.Cells.BallW
open World Module
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option linter.style.haveILetI false

/-- `0` is the number that says "there is a cell", the others are the `m` directions. -/
abbrev F (m : ℕ) := Fin (m + 1)
/-- tables of numbers for the cells `ι` -/
abbrev T (m : ℕ) (ι : Type) := (ι → F m) → ℝ

noncomputable scoped instance (priority := 2000) fnF {m : ℕ} {ι : Type} [Finite ι] : Fintype (ι → F m) :=
  Fintype.ofFinite _

variable {m : ℕ} {ι κ μ : Type} [Finite ι] [Finite κ] [Finite μ]

/-! ### Products and sums -/

noncomputable def pr (h : ι → ℝ) : ℝ := @Finset.prod ι ℝ _ (@Finset.univ ι (Fintype.ofFinite ι)) h
theorem pr_eq [i : Fintype ι] (h : ι → ℝ) : pr h = ∏ l, h l := by
  have : Fintype.ofFinite ι = i := Subsingleton.elim _ _
  rw [pr, this]
theorem pr_sum (h : ι ⊕ κ → ℝ) : pr h = pr (fun i => h (.inl i)) * pr fun k => h (.inr k) := by
  haveI := Fintype.ofFinite ι; haveI := Fintype.ofFinite κ
  rw [pr_eq, pr_eq, pr_eq, Fintype.prod_sum_type]
theorem pr_equiv (e : ι ≃ κ) (h : κ → ℝ) : pr (fun i => h (e i)) = pr h := by
  haveI := Fintype.ofFinite ι; haveI := Fintype.ofFinite κ
  rw [pr_eq, pr_eq, e.prod_comp]
theorem pr_unit (h : Unit → ℝ) : pr h = h () := by rw [pr_eq]; simp
theorem pr_abs (h h' : ι → ℝ) (H : ∀ i, |h i| ≤ h' i) : |pr h| ≤ pr h' := by
  haveI := Fintype.ofFinite ι
  rw [pr_eq, pr_eq, Finset.abs_prod]
  exact Finset.prod_le_prod (fun _ _ => abs_nonneg _) fun i _ => H i

theorem sumE (φ : (ι ⊕ κ → F m) → ℝ) : ∑ h, φ h = ∑ f : ι → F m, ∑ g : κ → F m, φ (Sum.elim f g) := by
  have h1 : ∑ h, φ h = ∑ p : (ι → F m) × (κ → F m), φ (Sum.elim p.1 p.2) :=
    Fintype.sum_equiv (Equiv.sumArrowEquivProdArrow ι κ (F m)) _ _ fun h =>
      congrArg φ (Sum.elim_comp_inl_inr h).symm
  rw [h1]; exact Fintype.sum_prod_type _

/-! ### The chance rule -/

noncomputable def dot (v x : T m ι) : ℝ := ∑ f, v f * x f
theorem dot_comm (v x : T m ι) : dot v x = dot x v := Finset.sum_congr rfl fun _ _ => mul_comm _ _
theorem dot_add (v x y : T m ι) : dot v (x + y) = dot v x + dot v y := by
  simp [dot, mul_add, Finset.sum_add_distrib]
theorem dot_smul (c : ℝ) (v x : T m ι) : dot v (c • x) = c * dot v x := by
  simp only [dot, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => mul_left_comm _ _ _
theorem dot_sub (v x y : T m ι) : dot v (x - y) = dot v x - dot v y := by
  simp [dot, mul_sub, Finset.sum_sub_distrib]
theorem add_dot (v w x : T m ι) : dot (v + w) x = dot v x + dot w x := by
  rw [dot_comm, dot_add, dot_comm x, dot_comm x]
theorem smul_dot (c : ℝ) (v x : T m ι) : dot (c • v) x = c * dot v x := by
  rw [dot_comm, dot_smul, dot_comm x]
theorem sub_dot (v w x : T m ι) : dot (v - w) x = dot v x - dot w x := by
  rw [dot_comm, dot_sub, dot_comm x, dot_comm x]
theorem dot_zero (v : T m ι) : dot v 0 = 0 := by simp [dot]
theorem zero_dot (v : T m ι) : dot 0 v = 0 := by simp [dot]

noncomputable def dotL (v : T m ι) : T m ι →ₗ[ℝ] ℝ where
  toFun := dot v
  map_add' := dot_add v
  map_smul' c x := dot_smul c v x

theorem dot_self_nonneg (v : T m ι) : 0 ≤ dot v v := Finset.sum_nonneg fun _ _ => mul_self_nonneg _
theorem eq_zero_of_dot {v : T m ι} (h : dot v v ≤ 0) : v = 0 := by
  have := (Finset.sum_eq_zero_iff_of_nonneg fun f _ => mul_self_nonneg (v f)).1 (h.antisymm (dot_self_nonneg v))
  funext f; exact mul_self_eq_zero.1 (this f (Finset.mem_univ _))
theorem dot_sq (v w : T m ι) : dot v w ^ 2 ≤ dot v v * dot w w := by
  have := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ v w
  simpa only [dot, ← pow_two] using this

open scoped Classical in
/-- the table with a single `1` -/
noncomputable def ix (f₀ : ι → F m) : T m ι := fun f => if f = f₀ then 1 else 0
/-- the question "is there a cell", for all cells -/
noncomputable abbrev un : T m ι := ix 0
omit [Finite ι] in
theorem ix_self (f : ι → F m) : ix f f = 1 := if_pos rfl
omit [Finite ι] in
theorem un_zero : (un : T m ι) 0 = 1 := if_pos rfl
omit [Finite ι] in
theorem ix_ne {f g : ι → F m} (h : g ≠ f) : ix f g = 0 := if_neg h
theorem ix_dot (f : ι → F m) (x : T m ι) : dot (ix f) x = x f := by
  classical
  simp [dot, ix]
theorem dot_ix (f : ι → F m) (x : T m ι) : dot x (ix f) = x f := by rw [dot_comm, ix_dot]

/-! ### Two parts -/

def tn (v : T m ι) (w : T m κ) : T m (ι ⊕ κ) := fun h => v (fun i => h (.inl i)) * w fun k => h (.inr k)
noncomputable def cR (r : T m κ) (z : T m (ι ⊕ κ)) : T m ι := fun f => ∑ g, r g * z (Sum.elim f g)
noncomputable def cL (r : T m ι) (z : T m (ι ⊕ κ)) : T m κ := fun g => ∑ f, r f * z (Sum.elim f g)

omit [Finite ι] [Finite κ] in
theorem ix_tn (f : ι → F m) (g : κ → F m) : tn (ix f) (ix g) = ix (Sum.elim f g) := by
  funext h
  by_cases h1 : (fun i => h (.inl i)) = f
  · by_cases h2 : (fun k => h (.inr k)) = g
    · have : h = Sum.elim f g := by subst h1; subst h2; funext x; rcases x with i | i <;> rfl
      change ix f (fun i => h (.inl i)) * ix g (fun k => h (.inr k)) = _
      rw [h1, h2, ix_self, ix_self, this, ix_self, one_mul]
    · have : h ≠ Sum.elim f g := fun e => h2 (by rw [e]; rfl)
      simp only [tn, ix_ne h2, ix_ne this, mul_zero]
  · have : h ≠ Sum.elim f g := fun e => h1 (by rw [e]; rfl)
    simp only [tn, ix_ne h1, ix_ne this, zero_mul]
omit [Finite ι] [Finite κ] in
theorem un_tn : tn (un : T m ι) (un : T m κ) = un := by
  rw [un, un, ix_tn]; congr 1; funext x; rcases x with i | i <;> rfl

omit [Finite κ] in
theorem dot_tn_R [Finite κ] (v : T m ι) (w : T m κ) (z : T m (ι ⊕ κ)) : dot (tn v w) z = dot v (cR w z) := by
  simp only [dot, sumE, tn, cR, Sum.elim_inl, Sum.elim_inr, Finset.mul_sum, mul_assoc]
theorem dot_tn_L (v : T m ι) (w : T m κ) (z : T m (ι ⊕ κ)) : dot (tn v w) z = dot w (cL v z) := by
  simp only [dot, sumE, tn, cL, Sum.elim_inl, Sum.elim_inr, Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
omit [Finite ι] in
theorem cR_tn (r : T m κ) (x : T m ι) (y : T m κ) : cR r (tn x y) = dot r y • x := by
  funext f
  simp only [cR, tn, dot, Sum.elim_inl, Sum.elim_inr, Pi.smul_apply, smul_eq_mul, Finset.sum_mul]
  exact Finset.sum_congr rfl fun _ _ => by ring
omit [Finite κ] in
theorem cL_tn (r : T m ι) (x : T m ι) (y : T m κ) : cL r (tn x y) = dot r x • y := by
  funext f
  simp only [cL, tn, dot, Sum.elim_inl, Sum.elim_inr, Pi.smul_apply, smul_eq_mul, Finset.sum_mul]
  exact Finset.sum_congr rfl fun _ _ => by ring
omit [Finite ι] in
theorem cR_un (z : T m (ι ⊕ κ)) : cR un z = fun f => z (Sum.elim f 0) := by
  funext f; exact ix_dot (0 : κ → F m) fun g => z (Sum.elim f g)
omit [Finite κ] in
theorem cL_un (z : T m (ι ⊕ κ)) : cL un z = fun g => z (Sum.elim 0 g) := by
  funext g; exact ix_dot (0 : ι → F m) fun f => z (Sum.elim f g)

def tnL : T m ι →ₗ[ℝ] T m κ →ₗ[ℝ] T m (ι ⊕ κ) := LinearMap.mk₂ ℝ tn
  (fun _ _ _ => by funext h; simp [tn, add_mul]) (fun _ _ _ => by funext h; simp [tn, mul_assoc])
  (fun _ _ _ => by funext h; simp [tn, mul_add]) (fun _ _ _ => by funext h; simp [tn, mul_left_comm])
noncomputable def cRL (r : T m κ) : T m (ι ⊕ κ) →ₗ[ℝ] T m ι where
  toFun := cR r
  map_add' x y := by funext f; exact dot_add r _ _
  map_smul' c x := by funext f; exact dot_smul c r _
noncomputable def cLL (r : T m ι) : T m (ι ⊕ κ) →ₗ[ℝ] T m κ where
  toFun := cL r
  map_add' x y := by funext f; exact dot_add r _ _
  map_smul' c x := by funext f; exact dot_smul c r _
omit [Finite ι] in
theorem cR_sub (r r' : T m κ) (z : T m (ι ⊕ κ)) : cR (r - r') z = cR r z - cR r' z := by
  funext f; exact sub_dot r r' _
omit [Finite κ] in
theorem cL_sub (r r' : T m ι) (z : T m (ι ⊕ κ)) : cL (r - r') z = cL r z - cL r' z := by
  funext f; exact sub_dot r r' _

/-! ### Questions of one cell: a round cone -/

def L (m : ℕ) : Set (T m Unit) := {v | 0 ≤ v 0 ∧ dot v v ≤ 2 * v 0 ^ 2}

theorem perp_sq (v w : T m ι) : (dot v w - v 0 * w 0) ^ 2 ≤ (dot v v - v 0 ^ 2) * (dot w w - w 0 ^ 2) := by
  have e : ∀ v w : T m ι, dot (v - v 0 • un) (w - w 0 • un) = dot v w - v 0 * w 0 := fun v w => by
    simp only [dot_sub, sub_dot, dot_smul, smul_dot, dot_ix, ix_dot, ix_self, un_zero, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  have := dot_sq (v - v 0 • un) (w - w 0 • un)
  rw [e, e, e] at this; simpa only [pow_two] using this

theorem L_cs {v w : T m Unit} (hv : v ∈ L m) (hw : w ∈ L m) : 0 ≤ dot v w ∧ dot v w ≤ 2 * (v 0 * w 0) := by
  have h1 := perp_sq v v
  have hw0 := perp_sq w w
  have a : 0 ≤ dot w w - w 0 ^ 2 := by
    have := dot_self_nonneg (w - w 0 • un)
    simp only [dot_sub, sub_dot, dot_smul, smul_dot, dot_ix, ix_dot, ix_self, un_zero, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at this; nlinarith
  have h : (dot v w - v 0 * w 0) ^ 2 ≤ (v 0 * w 0) ^ 2 := by
    refine (perp_sq v w).trans ?_
    rw [mul_pow]
    exact mul_le_mul (by linarith [hv.2]) (by linarith [hw.2]) a (sq_nonneg _)
  have := abs_le_of_sq_le_sq' h (mul_nonneg hv.1 hw.1)
  constructor <;> linarith [this.1, this.2]

theorem L_add {v w : T m Unit} (hv : v ∈ L m) (hw : w ∈ L m) : v + w ∈ L m := by
  refine ⟨add_nonneg hv.1 hw.1, ?_⟩
  have := (L_cs hv hw).2
  simp only [dot_add, add_dot, dot_comm w v, Pi.add_apply]
  nlinarith [hv.2, hw.2]
theorem L_smul {c : ℝ} (hc : 0 ≤ c) {v : T m Unit} (hv : v ∈ L m) : c • v ∈ L m := by
  refine ⟨mul_nonneg hc hv.1, ?_⟩
  simp only [dot_smul, smul_dot, Pi.smul_apply, smul_eq_mul]
  nlinarith [hv.2, mul_nonneg hc hc, mul_le_mul_of_nonneg_left hv.2 (mul_nonneg hc hc)]

theorem L_un : (un : T m Unit) ∈ L m := by
  constructor
  · rw [un_zero]; norm_num
  · rw [ix_dot, un_zero]; norm_num

theorem L_dual {w : T m Unit} (h : ∀ v ∈ L m, 0 ≤ dot v w) : w ∈ L m := by
  have h0 : 0 ≤ w 0 := by have := h _ L_un; rwa [ix_dot] at this
  refine ⟨h0, ?_⟩
  set d := dot w w - w 0 ^ 2 with hd
  have e : dot (w - w 0 • un) (w - w 0 • un) = d := by
    simp only [dot_sub, sub_dot, dot_smul, smul_dot, dot_ix, ix_dot, ix_self, un_zero, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  have d0 : 0 ≤ d := e ▸ dot_self_nonneg _
  set n := Real.sqrt d with hn
  have n0 : 0 ≤ n := Real.sqrt_nonneg _
  have n2 : n * n = d := Real.mul_self_sqrt d0
  let q : T m Unit := n • un - (w - w 0 • un)
  have q0 : q 0 = n := by simp [q, un_zero]
  have hq : q ∈ L m := by
    refine ⟨by rw [q0]; exact n0, ?_⟩
    rw [q0]
    simp only [q, dot_sub, sub_dot, dot_smul, smul_dot, dot_ix, ix_dot, ix_self, un_zero, Pi.sub_apply, Pi.smul_apply,
      smul_eq_mul]
    nlinarith
  have h1 := h q hq
  simp only [q, sub_dot, smul_dot, ix_dot] at h1
  have h2 : d ≤ n * w 0 := by linarith
  have h3 : n ≤ w 0 := by
    by_contra hlt; push Not at hlt
    have : 0 < n := lt_of_le_of_lt h0 hlt
    nlinarith [mul_lt_mul_of_pos_left hlt this]
  nlinarith

/-! ### Questions of several cells -/

/-- products of one question for every cell -/
def gen (m : ℕ) (ι : Type) [Finite ι] : Set (T m ι) := {v | ∃ c : ℝ, 0 ≤ c ∧ ∃ w : ι → T m Unit,
  (∀ l, w l ∈ L m) ∧ v = fun f => c * pr fun l => w l fun _ => f l}
/-- sums of products -/
def C (m : ℕ) (ι : Type) [Finite ι] : AddSubmonoid (T m ι) := AddSubmonoid.closure (gen m ι)

theorem C_smul {c : ℝ} (hc : 0 ≤ c) {v : T m ι} (hv : v ∈ C m ι) : c • v ∈ C m ι := by
  induction hv using AddSubmonoid.closure_induction with
  | mem v h =>
    obtain ⟨d, hd, w, hw, rfl⟩ := h
    exact AddSubmonoid.subset_closure ⟨c * d, mul_nonneg hc hd, w, hw, by funext f; simp [mul_assoc]⟩
  | zero => rw [smul_zero]; exact zero_mem _
  | add x y _ _ h h' => rw [smul_add]; exact add_mem h h'

theorem mem_C_unit {v : T m Unit} : v ∈ C m Unit ↔ v ∈ L m := by
  constructor
  · intro hv
    induction hv using AddSubmonoid.closure_induction with
    | mem v h =>
      obtain ⟨d, hd, w, hw, rfl⟩ := h
      have := L_smul hd (hw ())
      convert this using 1
      funext f; rw [pr_unit]; rfl
    | zero => exact ⟨le_rfl, by rw [dot_zero]; simp⟩
    | add x y _ _ h h' => exact L_add h h'
  · intro hv
    exact AddSubmonoid.subset_closure ⟨1, zero_le_one, fun _ => v, fun _ => hv, by
      funext f; rw [pr_unit, one_mul]⟩

theorem tn_mem {v : T m ι} {w : T m κ} (hv : v ∈ C m ι) (hw : w ∈ C m κ) : tn v w ∈ C m (ι ⊕ κ) := by
  induction hv using AddSubmonoid.closure_induction with
  | mem v h =>
    induction hw using AddSubmonoid.closure_induction with
    | mem w h' =>
      obtain ⟨c, hc, p, hp, rfl⟩ := h
      obtain ⟨d, hd, q, hq, rfl⟩ := h'
      refine AddSubmonoid.subset_closure ⟨c * d, mul_nonneg hc hd, Sum.elim p q, ?_, ?_⟩
      · rintro (i | i); exacts [hp i, hq i]
      · funext f; rw [pr_sum]; simp only [tn, Sum.elim_inl, Sum.elim_inr]; ring
    | zero => convert zero_mem (C m (ι ⊕ κ)); funext f; simp [tn]
    | add x y _ _ h h' => convert add_mem h h' using 1; funext f; simp [tn, mul_add]
  | zero => convert zero_mem (C m (ι ⊕ κ)); funext f; simp [tn]
  | add x y _ _ h h' => convert add_mem h h' using 1; funext f; simp [tn, add_mul]

theorem unit_pm (f : Unit → F m) : un + ix f ∈ L m ∧ un - ix f ∈ L m := by
  have h1 : ix f 0 = (0 : ℝ) ∨ ix f 0 = (1 : ℝ) := by
    by_cases h : (0 : Unit → F m) = f
    · exact .inr (by rw [h, ix_self])
    · exact .inl (ix_ne h)
  have h2 : (un : T m Unit) f = ix f 0 := by
    by_cases h : (0 : Unit → F m) = f
    · rw [← h]
    · rw [ix_ne h, un, ix_ne (Ne.symm h)]
  constructor <;> constructor <;>
    simp only [dot_add, add_dot, dot_sub, sub_dot, ix_dot, ix_self, un_zero, Pi.add_apply, Pi.sub_apply, h2] <;>
    rcases h1 with h | h <;> rw [h] <;> norm_num

theorem L_abs {v : T m Unit} (hv : v ∈ L m) (f) : |v f| ≤ v 0 := by
  have h1 := (L_cs hv (unit_pm f).1).1
  have h2 := (L_cs hv (unit_pm f).2).1
  rw [dot_add, dot_ix, dot_ix] at h1
  rw [dot_sub, dot_ix, dot_ix] at h2
  exact abs_le.2 ⟨by linarith, by linarith⟩

theorem C_abs {v : T m ι} (hv : v ∈ C m ι) (f) : |v f| ≤ v 0 := by
  induction hv using AddSubmonoid.closure_induction with
  | mem v h =>
    obtain ⟨c, hc, w, hw, rfl⟩ := h
    rw [abs_mul, abs_of_nonneg hc]
    exact mul_le_mul_of_nonneg_left (pr_abs _ _ fun i => L_abs (hw i) _) hc
  | zero => simp
  | add x y _ _ h h' => exact (abs_add_le _ _).trans (add_le_add h h')

instance tf : ∀ t : Tree, Finite t.L
  | .leaf => inferInstanceAs (Finite Unit)
  | .node s t => have := tf s; have := tf t; inferInstanceAs (Finite (s.L ⊕ t.L))

theorem pm : ∀ (t : Tree) (f : t.L → F m), un + ix f ∈ C m t.L ∧ un - ix f ∈ C m t.L
  | .leaf, f => ⟨mem_C_unit.2 (unit_pm f).1, mem_C_unit.2 (unit_pm f).2⟩
  | .node s t, f => by
    obtain ⟨a, b⟩ := pm s fun i => f (.inl i)
    obtain ⟨c, d⟩ := pm t fun i => f (.inr i)
    have e : ix f = tn (ix fun i => f (.inl i)) (ix fun i => f (.inr i)) := by
      rw [ix_tn]; congr 1; funext x; rcases x with i | i <;> rfl
    have h : (0:ℝ) ≤ 1 / 2 := by norm_num
    rw [e, ← un_tn]
    constructor
    · convert C_smul h (add_mem (tn_mem a c) (tn_mem b d)) using 1
      funext h; simp only [tn, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
    · convert C_smul h (add_mem (tn_mem a d) (tn_mem b c)) using 1
      funext h; simp only [tn, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring

theorem un_mem (t : Tree) : (un : T m t.L) ∈ C m t.L := by
  convert C_smul (by norm_num : (0:ℝ) ≤ 1 / 2) (pm (m := m) t 0).1 using 1
  funext f; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring

/-! ### States -/

/-- all normalised tables that give no product question a negative chance -/
def Om (m : ℕ) (ι : Type) [Finite ι] : Set (T m ι) := {x | x 0 = 1 ∧ ∀ v ∈ C m ι, 0 ≤ dot v x}

theorem dual_abs (t : Tree) {x : T m t.L} (h : ∀ v ∈ C m t.L, 0 ≤ dot v x) (f) : |x f| ≤ x 0 := by
  have h1 := h _ (pm t f).1
  have h2 := h _ (pm t f).2
  rw [add_dot, ix_dot, ix_dot] at h1
  rw [sub_dot, ix_dot, ix_dot] at h2
  exact abs_le.2 ⟨by linarith, by linarith⟩

theorem un_Om : (un : T m ι) ∈ Om m ι :=
  ⟨ix_self _, fun v hv => by rw [dot_ix]; exact (abs_nonneg _).trans (C_abs hv 0)⟩

theorem scale (t : Tree) {x : T m t.L} (h : ∀ v ∈ C m t.L, 0 ≤ dot v x) :
    ∃ p : ℝ, 0 ≤ p ∧ ∃ y ∈ Om m t.L, x = p • y := by
  have h0 : 0 ≤ x 0 := (abs_nonneg _).trans (dual_abs t h 0)
  by_cases hx : x 0 = 0
  · refine ⟨0, le_rfl, un, un_Om, ?_⟩
    funext f
    have := dual_abs t h f
    rw [hx] at this
    simpa using abs_nonpos_iff.1 this
  · refine ⟨x 0, h0, (x 0)⁻¹ • x, ⟨by simp [hx], fun v hv => ?_⟩, by rw [smul_smul, mul_inv_cancel₀ hx, one_smul]⟩
    rw [dot_smul]; exact mul_nonneg (inv_nonneg.2 h0) (h v hv)

theorem Om_convex : Convex ℝ (Om m ι) := fun x hx y hy a b ha hb hab =>
  ⟨by simp [hx.1, hy.1, hab], fun v hv => by
    rw [dot_add, dot_smul, dot_smul]
    exact add_nonneg (mul_nonneg ha (hx.2 v hv)) (mul_nonneg hb (hy.2 v hv))⟩

theorem dot_cont (v : T m ι) : Continuous (dot v) := by unfold dot; fun_prop

theorem Om_compact (t : Tree) : IsCompact (Om m t.L) := by
  refine (isCompact_Icc : IsCompact (Set.Icc (-1 : T m t.L) 1)).of_isClosed_subset ?_ fun x hx => ?_
  · have e : Om m t.L = {x | x 0 = 1} ∩ ⋂ v ∈ C m t.L, {x | 0 ≤ dot v x} := by
      ext x; simp [Om]
    rw [e]
    exact (isClosed_eq (continuous_apply _) continuous_const).inter
      (isClosed_biInter fun v _ => isClosed_le continuous_const (dot_cont v))
  · have := fun f => abs_le.1 ((dual_abs t hx.2 f).trans_eq hx.1)
    exact ⟨fun f => (this f).1, fun f => (this f).2⟩

theorem sum_ix (x : T m ι) : ∑ f, x f • ix f = x := by
  classical
  funext g; simp [Finset.sum_apply, ix]

theorem Om_span : Submodule.span ℝ (Om m ι) = ⊤ := by
  refine (Submodule.eq_top_iff').2 fun x => ?_
  rw [← sum_ix x]
  refine Submodule.sum_mem _ fun f _ => Submodule.smul_mem _ _ ?_
  have h0 : (un : T m ι) ∈ Submodule.span ℝ (Om m ι) := Submodule.subset_span un_Om
  by_cases hf : (0 : ι → F m) = f
  · rw [← hf]; exact h0
  have h1 : un + ix f ∈ Om m ι := ⟨by rw [Pi.add_apply, un_zero, ix_ne hf, add_zero], fun v hv => by
    rw [dot_add, dot_ix, dot_ix]; linarith [(abs_le.1 (C_abs hv f)).1]⟩
  have := Submodule.sub_mem _ (Submodule.subset_span h1) h0
  rwa [add_sub_cancel_left] at this

/-! ### Renaming -/

def ren (e : ι ≃ κ) : T m ι ≃ₗ[ℝ] T m κ where
  toFun x f := x fun i => f (e i)
  invFun x f := x fun k => f (e.symm k)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv x := by funext f; simp
  right_inv x := by funext f; simp
omit [Finite ι] [Finite κ] in
theorem ren_apply (e : ι ≃ κ) (x : T m ι) (f) : ren e x f = x fun i => f (e i) := rfl

theorem ren_C (e : ι ≃ κ) {v : T m ι} (hv : v ∈ C m ι) : ren e v ∈ C m κ := by
  induction hv using AddSubmonoid.closure_induction with
  | mem v h =>
    obtain ⟨c, hc, w, hw, rfl⟩ := h
    refine AddSubmonoid.subset_closure ⟨c, hc, fun k => w (e.symm k), fun k => hw _, ?_⟩
    funext f
    rw [ren_apply, ← pr_equiv e]; simp
  | zero => rw [map_zero]; exact zero_mem _
  | add x y _ _ h h' => rw [map_add]; exact add_mem h h'

theorem sum_ren (e : ι ≃ κ) (φ : (ι → F m) → ℝ) : ∑ g : κ → F m, φ (fun i => g (e i)) = ∑ f, φ f :=
  Fintype.sum_equiv (Equiv.arrowCongr e.symm (Equiv.refl (F m))) _ _ fun _ => rfl

theorem dot_ren (e : ι ≃ κ) (v : T m κ) (x : T m ι) : dot v (ren e x) = dot (ren e.symm v) x := by
  rw [dot, dot, ← sum_ren e]
  exact Finset.sum_congr rfl fun f _ => by simp [ren_apply]

theorem ren_mem (e : ι ≃ κ) (x : T m ι) : ren e x ∈ Om m κ ↔ x ∈ Om m ι := by
  have h : ∀ {ι κ : Type} [Finite ι] [Finite κ] (e : ι ≃ κ) (x : T m ι), x ∈ Om m ι → ren e x ∈ Om m κ :=
    fun e x hx => ⟨hx.1, fun v hv => by rw [dot_ren]; exact hx.2 _ (ren_C _ hv)⟩
  refine ⟨fun hx => ?_, h e x⟩
  have := h e.symm _ hx
  rwa [show ren e.symm (ren e x) = x from by funext f; simp [ren_apply]] at this

omit [Finite ι] in
theorem cR_ren {ι' κ' : Type} [Finite κ'] (e : ι ≃ ι') (f : κ ≃ κ') (r : T m κ') (z : T m (ι ⊕ κ)) :
    cR r (ren (Equiv.sumCongr e f) z) = ren e (cR (ren f.symm r) z) := by
  funext φ
  rw [ren_apply, cR, cR, ← sum_ren f]
  refine Finset.sum_congr rfl fun g _ => ?_
  rw [ren_apply, ren_apply]
  congr 2
  · funext k; simp
  · funext x; rcases x with i | i <;> rfl

/-- `(a b) c` as `(a c) b` -/
def midE (ι κ μ : Type) : (ι ⊕ κ) ⊕ μ ≃ (ι ⊕ μ) ⊕ κ where
  toFun := Sum.elim (Sum.elim (fun i => .inl (.inl i)) fun k => .inr k) fun j => .inl (.inr j)
  invFun := Sum.elim (Sum.elim (fun i => .inl (.inl i)) fun k => .inr k) fun j => .inl (.inr j)
  left_inv := by rintro ((i | i) | i) <;> rfl
  right_inv := by rintro ((i | i) | i) <;> rfl

omit [Finite ι] in
theorem mid_cond (r : T m κ) (q : T m μ) (z : T m ((ι ⊕ κ) ⊕ μ)) :
    cR q (cR r (ren (midE ι κ μ) z)) = cR r (cR q z) := by
  funext f
  simp only [cR, Finset.mul_sum, ren_apply]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun g _ => ?_
  rw [mul_left_comm]; congr 3
  funext x; rcases x with (i | i) | i <;> rfl
omit [Finite ι] [Finite μ] in
theorem mid_prod (r : T m κ) (x : T m (ι ⊕ κ)) (y : T m μ) :
    cR r (ren (midE ι κ μ) (tn x y)) = tn (cR r x) y := by
  funext f
  simp only [cR, tn, Finset.sum_mul, ren_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [mul_assoc]; congr 2
  congr 1
  funext x; rcases x with i | i <;> rfl
omit [Finite μ] in
theorem mid_marg (z : T m ((ι ⊕ κ) ⊕ μ)) :
    cL un z = cL un (cR un (ren (midE ι κ μ) z)) := by
  rw [cL_un, cL_un, cR_un]
  funext g
  change z (Sum.elim 0 g) = z fun i => Sum.elim (Sum.elim 0 g) 0 (midE ι κ μ i)
  congr 1
  funext x; rcases x with (i | i) | i <;> rfl

/-! ### The world -/

/-- a question together with its opposite -/
def Rd (m : ℕ) (ι : Type) [Finite ι] : Type := {r : T m ι // r ∈ C m ι ∧ un - r ∈ C m ι}
noncomputable def Rd.one (t : Tree) : Rd m t.L := ⟨un, un_mem t, by rw [sub_self]; exact zero_mem _⟩
noncomputable def Rd.not (r : Rd m ι) : Rd m ι := ⟨un - r.1, r.2.2, by rw [sub_sub_cancel]; exact r.2.1⟩
noncomputable def Rd.and {s t : Tree} (e : Rd m s.L) (r : Rd m t.L) : Rd m (s.L ⊕ t.L) :=
  ⟨tn e.1 r.1, tn_mem e.2.1 r.2.1, by
    have h : un - tn e.1 r.1 = tn (un - e.1) un + tn e.1 (un - r.1) := by
      rw [← un_tn]; funext f; simp only [tn, Pi.add_apply, Pi.sub_apply]; ring
    rw [h]; exact add_mem (tn_mem e.2.2 (un_mem t)) (tn_mem e.2.1 r.2.2)⟩

theorem cR_dual {r : T m κ} (hr : r ∈ C m κ) {x : T m (ι ⊕ κ)} (hx : ∀ v ∈ C m (ι ⊕ κ), 0 ≤ dot v x) :
    ∀ v ∈ C m ι, 0 ≤ dot v (cR r x) := fun v hv => by rw [← dot_tn_R]; exact hx _ (tn_mem hv hr)
theorem cL_dual {r : T m ι} (hr : r ∈ C m ι) {x : T m (ι ⊕ κ)} (hx : ∀ v ∈ C m (ι ⊕ κ), 0 ≤ dot v x) :
    ∀ v ∈ C m κ, 0 ≤ dot v (cL r x) := fun v hv => by rw [← dot_tn_L]; exact hx _ (tn_mem hr hv)
omit [Finite ι] in
theorem cR_un_zero (z : T m (ι ⊕ κ)) : cR un z 0 = z 0 := by
  rw [cR_un]; change z _ = z 0; congr 1; funext x; rcases x with i | i <;> rfl
omit [Finite κ] in
theorem cL_un_zero (z : T m (ι ⊕ κ)) : cL un z 0 = z 0 := by
  rw [cL_un]; change z _ = z 0; congr 1; funext x; rcases x with i | i <;> rfl

/-- **The world of balls with `m` numbers.** -/
noncomputable def BW (m : ℕ) : World where
  Sys := Tree
  cell := .leaf
  comp := .node
  E s := T m s.L
  normed _ := inferInstance
  space _ := inferInstance
  finite _ := inferInstance
  u s := LinearMap.proj (0 : s.L → F m)
  Ω s := Om m s.L
  Ω_unit h := h.1
  Ω_nonempty _ := ⟨un, un_Om⟩
  Ω_convex _ := Om_convex
  Ω_compact := Om_compact
  Ω_span _ := Om_span
  prod {s t} := tnL (ι := s.L) (κ := t.L)
  prod_mem {s t x y} hx hy := ⟨by
      change x _ * y _ = 1
      exact (congrArg₂ (· * ·) hx.1 hy.1).trans (one_mul 1), fun v hv => by
    change 0 ≤ dot v (tn (ι := s.L) (κ := t.L) x y)
    induction hv using AddSubmonoid.closure_induction with
    | mem v h =>
      obtain ⟨c, hc, w, hw, rfl⟩ := h
      have e : (fun f : s.L ⊕ t.L → F m => c * pr fun l => w l fun _ => f l) =
          tn (fun f => c * pr fun l => w (.inl l) fun _ => f l) (fun f => 1 * pr fun l => w (.inr l) fun _ => f l) := by
        funext f; rw [pr_sum]; simp only [tn]; ring
      refine Eq.trans_ge (congrArg (fun v => dot v (tn (ι := s.L) (κ := t.L) x y)) e) ?_
      rw [dot_tn_R, cR_tn, dot_smul]
      exact mul_nonneg (hy.2 _ (AddSubmonoid.subset_closure ⟨1, zero_le_one, _, fun l => hw (.inr l), rfl⟩))
        (hx.2 _ (AddSubmonoid.subset_closure ⟨c, hc, _, fun l => hw (.inl l), rfl⟩))
    | zero => rw [zero_dot]
    | add a b _ _ h h' => rw [add_dot]; exact add_nonneg h h'⟩
  Read s := Rd m s.L
  val r := dotL r.1
  val_nonneg r _ hx := hx.2 _ r.2.1
  one := Rd.one
  val_one s := LinearMap.ext fun x => ix_dot 0 x
  compl := Rd.not
  val_compl r := LinearMap.ext fun x => (sub_dot _ _ x).trans (congrArg (· - _) (ix_dot 0 x))
  condR {s t} r := cRL (ι := s.L) (κ := t.L) r.1
  condL {s t} r := cLL (ι := s.L) (κ := t.L) r.1
  condR_mem {s t} r x hx := scale s (cR_dual (ι := s.L) (κ := t.L) r.2.1 hx.2)
  condL_mem {s t} r x hx := scale t (cL_dual (ι := s.L) (κ := t.L) r.2.1 hx.2)
  condR_one_mem {s t x} hx := ⟨(cR_un_zero (ι := s.L) (κ := t.L) x).trans hx.1,
    cR_dual (ι := s.L) (κ := t.L) (un_mem t) hx.2⟩
  condL_one_mem {s t x} hx := ⟨(cL_un_zero (ι := s.L) (κ := t.L) x).trans hx.1,
    cL_dual (ι := s.L) (κ := t.L) (un_mem s) hx.2⟩
  condR_compl {s t} r x := cR_sub (ι := s.L) (κ := t.L) _ _ x
  condL_compl {s t} r x := cL_sub (ι := s.L) (κ := t.L) _ _ x
  condR_prod {s t} r x y := cR_tn (ι := s.L) (κ := t.L) r.1 x y
  condL_prod {s t} r x y := cL_tn (ι := s.L) (κ := t.L) r.1 x y
  joint {s t} e r := Rd.and (s := s) (t := t) e r
  val_joint {s t} e r x := dot_tn_R (ι := s.L) (κ := t.L) e.1 r.1 x
  val_joint' {s t} e r x := (dot_tn_L (ι := s.L) (κ := t.L) e.1 r.1 x).symm.trans (dot_tn_R (ι := s.L) (κ := t.L) e.1 r.1 x)
  mid {s t p} := ren (midE s.L t.L p.L)
  mid_mem {s t p} z := ren_mem (midE s.L t.L p.L) z
  mid_cond {s t p} r q z := mid_cond (ι := s.L) (κ := t.L) (μ := p.L) r.1 q.1 z
  mid_prod {s t p} r x y := mid_prod (ι := s.L) (κ := t.L) (μ := p.L) r.1 x y
  mid_marg {s t p} z := mid_marg (ι := s.L) (κ := t.L) (μ := p.L) z

/-! ### Single-cell readings find everything -/

theorem loc : ∀ (t : Tree) (y : T m t.L), (∀ r : (BW m).Read t, (BW m).Local r → dot (Subtype.val r) y = 0) → y = 0
  | .leaf, y, h => by
    funext f
    have h1 : y 0 = 0 := by rw [← ix_dot 0 y]; exact h (Rd.one .leaf) (.one _)
    let r : Rd m Unit := ⟨(1 / 2 : ℝ) • (un + ix f), C_smul (by norm_num) (pm .leaf f).1, by
      convert C_smul (by norm_num : (0:ℝ) ≤ 1 / 2) (pm (m := m) .leaf f).2 using 1
      module⟩
    have h2 : dot ((1 / 2 : ℝ) • (un + ix f)) y = 0 := h r (.cell (W := BW m) r)
    rw [smul_dot, add_dot, ix_dot, ix_dot, h1] at h2
    change y f = 0
    linarith
  | .node s t, y, h => by
    have h1 : ∀ r : (BW m).Read t, (BW m).Local r → cR (ι := s.L) (κ := t.L) (Subtype.val r) y = 0 := fun r hr =>
      loc s _ fun e he => by
        rw [← dot_tn_R]
        exact h ((BW m).joint (s := s) (t := t) e r) (.joint e r he hr)
    funext f
    have h2 := loc t (fun g => y (Sum.elim (fun i => f (.inl i)) g)) fun r hr => congrFun (h1 r hr) _
    have h3 := congrFun h2 fun i => f (.inr i)
    have : Sum.elim (fun i => f (.inl i)) (fun i => f (.inr i)) = f := by
      funext x; rcases x with i | i <;> rfl
    rw [this] at h3; exact h3

theorem notes : (BW m).Notes := by
  intro (s : Tree) (t : Tree) (x : T m (s.L ⊕ t.L)) (y : T m (s.L ⊕ t.L)) h
  refine sub_eq_zero.1 ?_
  have h1 : ∀ r : (BW m).Read t, (BW m).Local r → cR (ι := s.L) (κ := t.L) (Subtype.val r) (x - y) = 0 := fun r hr =>
    loc s _ fun e he => by
      rw [← dot_tn_R, dot_sub, sub_eq_zero]; exact h e r he hr
  funext f
  have h2 := loc t (fun g => (x - y) (Sum.elim (fun i => f (.inl i)) g)) fun r hr => congrFun (h1 r hr) _
  have h3 := congrFun h2 fun i => f (.inr i)
  have : Sum.elim (fun i => f (.inl i)) (fun i => f (.inr i)) = f := by
    funext x; rcases x with i | i <;> rfl
  rw [this] at h3; exact h3

/-! ### Exact questions -/

theorem mem_K {x : T m Unit} : x ∈ Om m Unit ↔ x 0 = 1 ∧ dot x x ≤ 2 := by
  constructor
  · intro h
    have h1 : x 0 = 1 := h.1
    have := (L_dual fun v hv => h.2 v (mem_C_unit.2 hv)).2
    rw [h1] at this; exact ⟨h1, by linarith⟩
  · intro h
    refine ⟨h.1, fun v hv => (L_cs (mem_C_unit.1 hv) ⟨by rw [h.1]; norm_num, by rw [h.1]; linarith [h.2]⟩).1⟩

/-- the sharp states are the points of the sphere -/
theorem sharp_iff {a : T m Unit} : (BW m).Sharp a ↔ a 0 = 1 ∧ dot a a = 2 := by
  constructor
  · rintro ⟨hK, hf⟩
    have ha := mem_K.1 hK
    refine ⟨ha.1, ha.2.eq_or_lt.resolve_right fun hlt => ?_⟩
    have hi : a ∈ intrinsicInterior ℝ (Om m Unit) := by
      have haff : ∀ y ∈ affineSpan ℝ (Om m Unit), y 0 = 1 := by
        intro y hy
        refine affineSpan_induction (p := fun y : T m Unit => y 0 = 1) hy (fun x hx => hx.1) ?_
        intro c u v w hu hv hw
        change c * (u 0 - v 0) + w 0 = 1
        rw [hu, hv, hw]; ring
      have hc : Continuous fun y : T m Unit => dot y y := by unfold dot; fun_prop
      rw [mem_intrinsicInterior]
      refine ⟨⟨a, subset_affineSpan ℝ _ hK⟩, ?_, rfl⟩
      rw [mem_interior]
      refine ⟨{y | dot (y : T m Unit) y < 2}, fun y hy => ?_, isOpen_lt (hc.comp continuous_subtype_val) continuous_const, hlt⟩
      exact mem_K.2 ⟨haff _ y.2, le_of_lt hy⟩
    have hf : a ∈ intrinsicFrontier ℝ (Om m Unit) := hf
    rw [← intrinsicClosure_sdiff_intrinsicInterior] at hf
    exact hf.2 hi
  · rintro ⟨h0, h2⟩
    have hK : a ∈ Om m Unit := mem_K.2 ⟨h0, h2.le⟩
    refine ⟨hK, mem_frontier_of_stop (K := Om m Unit) hK un_Om fun ε hε hx => ?_⟩
    have := (mem_K.1 hx).2
    simp only [dot_add, add_dot, dot_smul, smul_dot, dot_sub, sub_dot, dot_ix, ix_dot, ix_self, un_zero, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, h0, h2] at this
    nlinarith

theorem half_mem {a : T m Unit} (ha : a ∈ Om m Unit) :
    (1 / 2 : ℝ) • a ∈ C m Unit ∧ un - (1 / 2 : ℝ) • a ∈ C m Unit := by
  obtain ⟨h0, h2⟩ := mem_K.1 ha
  have h : (0:ℝ) ≤ 1 / 2 := by norm_num
  refine ⟨C_smul h (mem_C_unit.2 ⟨by rw [h0]; norm_num, by rw [h0]; linarith⟩), ?_⟩
  have : (2 : ℝ) • un - a ∈ L m := by
    constructor
    · simp only [Pi.sub_apply, Pi.smul_apply, un_zero, h0]; norm_num
    · simp only [dot_sub, sub_dot, dot_smul, smul_dot, dot_ix, ix_dot, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, un_zero, h0]
      linarith
  convert C_smul h (mem_C_unit.2 this) using 1
  module

noncomputable def halfR {a : T m Unit} (h : a ∈ Om m Unit) : Rd m Unit := ⟨_, half_mem h⟩
open scoped Classical in
/-- the question of `a` -/
noncomputable def qu (a : T m Unit) : Rd m Unit := if h : a ∈ Om m Unit then halfR h else Rd.one .leaf
theorem qu_eq {a : T m Unit} (h : a ∈ Om m Unit) : (qu a).1 = (1 / 2 : ℝ) • a := by rw [qu, dif_pos h]; rfl
theorem qu_val {a : T m Unit} (h : a ∈ Om m Unit) (x : T m Unit) :
    (BW m).val (s := .leaf) (qu a) x = 1 / 2 * dot a x := by
  change dot (qu a).1 x = _; rw [qu_eq h, smul_dot]

/-- the direction number `i` -/
def ax (i : Fin m) : Unit → F m := fun _ => i.succ
theorem ax_ne (i : Fin m) : (0 : Unit → F m) ≠ ax i := fun h => (Fin.succ_ne_zero i) (congrFun h ()).symm
theorem ax_inj {i j : Fin m} (h : ax i = ax j) : i = j := Fin.succ_injective _ (congrFun h ())
/-- its positive end -/
noncomputable def pt (i : Fin m) : T m Unit := un + ix (ax i)
theorem pt_dot (i j : Fin m) : dot (pt i) (pt j) = 1 + if i = j then 1 else 0 := by
  have h1 : (un : T m Unit) (ax j) = 0 := ix_ne (ax_ne j).symm
  have h2 : ix (ax j) (ax i) = if i = j then (1 : ℝ) else 0 := by
    split_ifs with h
    · rw [h, ix_self]
    · exact ix_ne fun e => h (ax_inj e)
  have h3 : (un : T m Unit) (ax i) = 0 := ix_ne (ax_ne i).symm
  have h4 : ∀ i : Fin m, ix (ax i) (0 : Unit → F m) = (0 : ℝ) := fun i => ix_ne (ax_ne i)
  simp only [pt, dot_add, add_dot, ix_dot, un_zero, h4, h1, h2, h3, Pi.add_apply]; ring
theorem pt_sharp (i : Fin m) : (BW m).Sharp (pt i) :=
  sharp_iff.2 ⟨by rw [pt, Pi.add_apply, un_zero, ix_ne (ax_ne i), add_zero], by rw [pt_dot, if_pos rfl]; norm_num⟩

theorem not_segment (hm : 2 ≤ m) (p q : T m Unit) : (BW m).K ≠ segment ℝ p q := by
  intro h
  let i : Fin m := ⟨0, by omega⟩
  let j : Fin m := ⟨1, by omega⟩
  have hij : ax j ≠ ax i := fun h => by simpa [i, j] using ax_inj h
  have h1 : pt i ∈ segment ℝ p q := h ▸ (pt_sharp i).1
  have h2 : pt j ∈ segment ℝ p q := h ▸ (pt_sharp j).1
  have h3 : (2 : ℝ) • un - pt i ∈ segment ℝ p q := by
    rw [← h]
    have := sharp_iff.1 (pt_sharp i)
    refine mem_K.2 ⟨by simp only [Pi.sub_apply, Pi.smul_apply, un_zero, this.1]; norm_num, ?_⟩
    simp only [dot_sub, sub_dot, dot_smul, smul_dot, dot_ix, ix_dot, un_zero, this.1, this.2,
      Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
    norm_num
  obtain ⟨a, a', -, -, ha, e1⟩ := h1
  obtain ⟨b, b', -, -, hb, e2⟩ := h2
  obtain ⟨c, c', -, -, hc, e3⟩ := h3
  have k : ∀ (f : Unit → F m), f ≠ 0 → (un : T m Unit) f = 0 := fun f hf => ix_ne hf
  have ki := k _ (ax_ne i).symm
  have kj := k _ (ax_ne j).symm
  have u1 := congrFun e1 (ax i)
  have u2 := congrFun e3 (ax i)
  have v1 := congrFun e1 (ax j)
  have v2 := congrFun e3 (ax j)
  have v3 := congrFun e2 (ax j)
  simp only [pt, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, ki, kj, ix_self, ix_ne hij] at u1 u2 v1 v2 v3
  obtain rfl : a = 1 - a' := by linarith
  obtain rfl : b = 1 - b' := by linarith
  obtain rfl : c = 1 - c' := by linarith
  have w1 : (a' - c') * (q (ax i) - p (ax i)) = 2 := by linarith
  have w2 : (a' - c') * (q (ax j) - p (ax j)) = 0 := by linarith
  have w3 : q (ax j) - p (ax j) = 0 := by
    rcases mul_eq_zero.1 w2 with h | h
    · rw [h] at w1; norm_num at w1
    · exact h
  have w4 : q (ax j) = p (ax j) := by linarith
  rw [w4] at v1 v3
  linarith

theorem opp_sharp' {a : T m Unit} (h : a 0 = 1 ∧ dot a a = 2) :
    ((2 : ℝ) • un - a : T m Unit) 0 = 1 ∧ dot ((2 : ℝ) • un - a) ((2 : ℝ) • un - a) = 2 := by
  obtain ⟨h0, h2⟩ := h
  constructor
  · simp only [Pi.sub_apply, Pi.smul_apply, un_zero, h0]; norm_num
  · simp only [dot_sub, sub_dot, dot_smul, smul_dot, dot_ix, ix_dot, un_zero, h0, h2, Pi.sub_apply,
      Pi.smul_apply, smul_eq_mul]
    norm_num
theorem dot_opp {a : T m Unit} (h : a 0 = 1 ∧ dot a a = 2) : dot a ((2 : ℝ) • un - a) = 0 := by
  rw [dot_sub, dot_smul, dot_ix, h.1, h.2]; norm_num
theorem eq_of_two {a x : T m Unit} (h : a 0 = 1 ∧ dot a a = 2) (hx : x ∈ Om m Unit) (h2 : dot a x = 2) :
    x = a := by
  refine sub_eq_zero.1 (eq_zero_of_dot ?_)
  rw [dot_sub, sub_dot, sub_dot, dot_comm x a, h.2, h2]
  linarith [(mem_K.1 hx).2]
theorem eq_opp {a x : T m Unit} (h : a 0 = 1 ∧ dot a a = 2) (hx : x ∈ Om m Unit) (h2 : dot a x = 0) :
    x = (2 : ℝ) • un - a := by
  refine eq_of_two (opp_sharp' h) hx ?_
  rw [sub_dot, smul_dot, ix_dot, h2, hx.1]; norm_num

/-- **Balls have exact questions.** -/
noncomputable def exact (hm : 2 ≤ m) : (BW m).Exact where
  not_segment := not_segment hm
  c := (un : T m Unit)
  e := qu (m := m)
  yes {a} ha := (qu_val ha.1 a).trans (by rw [(sharp_iff.1 ha).2]; norm_num)
  yes_only {a} ha x hx h := eq_of_two (sharp_iff.1 ha) hx (by
    have := (qu_val (m := m) ha.1 x).symm.trans h; linarith)
  opp_sharp ha := sharp_iff.2 (opp_sharp' (sharp_iff.1 ha))
  no {a} ha := (qu_val (m := m) ha.1 _).trans ((congrArg (fun t : ℝ => 1 / 2 * t) (dot_opp (sharp_iff.1 ha))).trans (mul_zero _))
  no_only {a} ha x hx h := eq_opp (sharp_iff.1 ha) hx (by
    have := (qu_val (m := m) ha.1 x).symm.trans h; linarith)

/-- three balanced questions -/
theorem three_even (hm : 3 ≤ m) : ThreeEven (exact (m := m) (by omega)) := by
  refine ⟨fun i => pt (Fin.castLE hm i), fun i => pt_sharp _, fun i j hij => ?_⟩
  have e : (BW m).val ((exact (m := m) (by omega)).e (pt (Fin.castLE hm i))) (pt (Fin.castLE hm j)) = 1 / 2 := by
    refine (qu_val (pt_sharp _).1 _).trans ?_
    rw [pt_dot, if_neg fun h => hij ((Fin.castLE_injective hm) h)]; norm_num
  rw [e]; norm_num

end OIBridge.Cells.BallW
#print axioms OIBridge.Cells.BallW.notes
#print axioms OIBridge.Cells.BallW.exact
#print axioms OIBridge.Cells.BallW.three_even
