import OIBridge.CellsClean

/-! # Contacts that add no uncertainty can be undone: the theorem -/
open Filter Topology
namespace OIBridge.Cells
namespace World
open Module
variable {W : World}

/-- A recording contact WITHOUT any assumption that it can be undone. Laws run one way: `g` for the
pair, `ext R` for a pair that is linked to `R` (principle 5: `natural`). It keeps the statistics of
the question of `a` and records it perfectly from one sharp start. It adds no uncertainty: fully
known states of the pair stay fully known under every limit of repetitions (`known`; one use of the
contact is a special case), and so do those of the pair and one further cell (`known_beside`). -/
structure Clean (X : W.Exact) (a : W.V) where
  g : Module.End ℝ W.P
  g_mem : ∀ x ∈ W.Ω _, g x ∈ W.Ω _
  ext : ∀ R, Module.End ℝ (W.E (W.comp (W.comp W.cell W.cell) R))
  ext_mem : ∀ R, ∀ x ∈ W.Ω _, ext R x ∈ W.Ω _
  natural : ∀ R (r : W.Read R), W.Local r → ∀ z, W.condR r (ext R z) = g (W.condR r z)
  keeps : ∀ x ∈ W.Ω (W.comp W.cell W.cell),
    W.val (X.e a) (W.condR (W.one _) (g x)) = W.val (X.e a) (W.condR (W.one _) x)
  r : W.V
  r_sharp : W.Sharp r
  f : W.Read W.cell
  rec_yes : W.val f (W.condL (W.one _) (g (W.prod a r))) = 1
  rec_no : W.val f (W.condL (W.one _) (g (W.prod ((2 : ℝ) • X.c - a) r))) = 0
  known : ∀ (n : ℕ → ℕ) (L : Module.End ℝ W.P), (∀ j, 1 ≤ n j) →
    (∀ x, Tendsto (fun j => (g ^ n j) x) atTop (𝓝 (L x))) →
    ∀ x ∈ Known W (W.comp W.cell W.cell), L x ∈ Known W (W.comp W.cell W.cell)
  known_beside : ∀ x ∈ Known W (W.comp (W.comp W.cell W.cell) W.cell),
    ext W.cell x ∈ Known W (W.comp (W.comp W.cell W.cell) W.cell)

/-- products span the pair, if notes find everything -/
theorem products_span (X : W.Exact) (N : W.Notes) :
    Submodule.span ℝ {z : W.P | ∃ x y, z = W.prod x y} = ⊤ := by
  by_contra hne
  obtain ⟨φ, hφ, hz⟩ := Submodule.exists_dual_map_eq_bot_of_lt_top (lt_top_iff_ne_top.2 hne) inferInstance
  have h0 : ∀ x y, φ (W.prod x y) = 0 := fun x y => by
    have : φ (W.prod x y) ∈ Submodule.map φ (Submodule.span ℝ {z : W.P | ∃ x y, z = W.prod x y}) :=
      Submodule.mem_map_of_mem (Submodule.subset_span ⟨x, y, rfl⟩)
    rw [hz] at this; simpa using this
  -- joint readings span the functionals
  let ι := W.Read W.cell × W.Read W.cell
  let J : ι → Dual ℝ W.P := fun i => W.val (W.joint i.1 i.2)
  have hs : Submodule.span ℝ (Set.range J) = ⊤ := by
    have h1 : (Submodule.span ℝ (Set.range J)).dualCoannihilator = ⊥ := by
      rw [Submodule.eq_bot_iff]
      intro x hx
      rw [Submodule.mem_dualCoannihilator] at hx
      refine N _ _ x 0 fun e r _ _ => ?_
      rw [map_zero]; exact hx _ (Submodule.subset_span ⟨(e, r), rfl⟩)
    have h2 := Subspace.dualCoannihilator_dualAnnihilator_eq (W := Submodule.span ℝ (Set.range J))
    rw [← h2, h1, Submodule.dualAnnihilator_bot]
  have hm : φ ∈ Submodule.span ℝ (Set.range J) := by rw [hs]; trivial
  rw [Finsupp.mem_span_range_iff_exists_finsupp] at hm
  obtain ⟨c, hc⟩ := hm
  have ev : ∀ z, φ z = ∑ i ∈ c.support, c i * W.val i.1 (W.condR i.2 z) := fun z => by
    rw [← hc, Finsupp.sum, LinearMap.sum_apply]
    exact Finset.sum_congr rfl fun i _ => by simp [J, W.val_joint]
  apply hφ
  refine LinearMap.ext fun τ => ?_
  let b := Module.finBasis ℝ W.V
  have key : ∀ k, ∑ i ∈ c.support, (c i * W.val i.1 (b k)) • W.condR i.2 τ = 0 := fun k => by
    refine cell_fixed X fun e => ?_
    have h1 : ∀ y, ∑ i ∈ c.support, (c i * W.val i.1 (b k)) * W.val i.2 y = 0 := fun y => by
      rw [← h0 (b k) y, ev]
      exact Finset.sum_congr rfl fun i _ => by rw [W.condR_prod, map_smul, smul_eq_mul]; ring
    rw [map_sum, ← h1 (W.condL e τ)]
    exact Finset.sum_congr rfl fun i _ => by rw [map_smul, smul_eq_mul, W.val_joint']
  rw [ev, LinearMap.zero_apply]
  have h2 : ∀ i : ι, W.val i.1 (W.condR i.2 τ) = ∑ k, b.repr (W.condR i.2 τ) k * W.val i.1 (b k) :=
    fun i => by
      conv_lhs => rw [← b.sum_repr (W.condR i.2 τ)]
      rw [map_sum]; exact Finset.sum_congr rfl fun k _ => by rw [map_smul, smul_eq_mul]
  calc _ = ∑ i ∈ c.support, ∑ k, b.repr ((c i * W.val i.1 (b k)) • W.condR i.2 τ) k := by
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [h2, Finset.mul_sum]; exact Finset.sum_congr rfl fun k _ => by simp; ring
    _ = ∑ k, b.repr (∑ i ∈ c.support, (c i * W.val i.1 (b k)) • W.condR i.2 τ) k := by
        rw [Finset.sum_comm]; exact Finset.sum_congr rfl fun k _ => by simp [Finsupp.finsetSum_apply]
    _ = 0 := by simp [key]

namespace Clean
variable {X : W.Exact} {a : W.V} (G : Clean X a)

/-- the recorder after the contact, when the cell is in `b` -/
noncomputable def sl (b : W.V) : Module.End ℝ W.V := W.condL (W.one _) ∘ₗ G.g ∘ₗ W.prod b

/-- a certain answer -/
structure Sure (X : W.Exact) (a b : W.V) : Prop where
  sh : W.Sharp b
  only : ∀ x ∈ W.K, W.val (X.e a) x = W.val (X.e a) b → x = b

theorem sure_a (ha : W.Sharp a) : Sure X a a := ⟨ha, fun x hx h => X.yes_only ha x hx (h.trans (X.yes ha))⟩
theorem sure_opp (ha : W.Sharp a) : Sure X a (X.opp a) :=
  ⟨X.opp_sharp ha, fun x hx h => X.no_only ha x hx (h.trans (X.no ha))⟩

variable {b : W.V} (hb : Sure X a b) (hU : W.Unlinked)
include hb hU

theorem slice : ∀ y ∈ W.K, G.sl b y ∈ W.K ∧ G.g (W.prod b y) = W.prod b (G.sl b y) := by
  intro y hy
  have h0 := W.prod_mem hb.sh.1 hy
  have hm := G.g_mem _ h0
  obtain ⟨s, hs, e⟩ := hU.left hm hb.sh (hb.only _ (W.condR_one_mem hm) (by rw [G.keeps _ h0, margR' _ hy]))
  have : G.sl b y = s := by
    change W.condL (W.one _) (G.g (W.prod b y)) = s
    rw [e, margL' hb.sh.1]
  rw [this]; exact ⟨hs, e⟩

theorem slice_all (y : W.V) : G.g (W.prod b y) = W.prod b (G.sl b y) := by
  have : G.g ∘ₗ W.prod b = W.prod b ∘ₗ G.sl b := ext_states fun y hy => (G.slice hb hU y hy).2
  exact LinearMap.congr_fun this y

theorem slice_pow (k : ℕ) (y : W.V) : (G.g ^ k) (W.prod b y) = W.prod b ((G.sl b ^ k) y) := by
  induction k generalizing y with
  | zero => rfl
  | succ k ih =>
    rw [pow_succ, Module.End.mul_apply, G.slice_all hb hU, ih, pow_succ, Module.End.mul_apply]

omit hb hU in
theorem known_one {x : W.P} (hx : x ∈ Known W (W.comp W.cell W.cell)) : G.g x ∈ Known W (W.comp W.cell W.cell) :=
  G.known (fun _ => 1) G.g (fun _ => le_rfl) (fun x => by simp only [pow_one]; exact tendsto_const_nhds) x hx

theorem slice_sharp {y : W.V} (hy : W.Sharp y) : W.Sharp (G.sl b y) := by
  obtain ⟨h1, h2⟩ := G.slice hb hU y hy.1
  have h3 := G.known_one (prod_known X hU hb.sh (sharp_known X hy))
  rw [h2] at h3
  exact known_sharp X (known_right hb.sh.1 h1 h3)

/-- **The recorder is not wiped.** Uses a third cell. -/
theorem not_wiped (N : W.Notes) (Z : W.Regroup) (ha : W.Sharp a) {s : W.V} (hs : s ∈ W.K)
    (hw : ∀ y ∈ W.K, G.sl b y = s) : False := by
  -- a sharp state without a certain answer
  obtain ⟨x, hx, x1, x0⟩ : ∃ x, W.Sharp x ∧ W.val (X.e a) x ≠ 1 ∧ W.val (X.e a) x ≠ 0 := by
    by_contra hno
    push Not at hno
    have hall : ∀ x, W.Sharp x → x = a ∨ x = X.opp a := fun x hx => by
      by_cases h : W.val (X.e a) x = 1
      · exact .inl (X.yes_only ha x hx.1 h)
      · exact .inr (X.no_only ha x hx.1 (hno x hx h))
    apply X.not_segment a (X.opp a)
    refine Set.Subset.antisymm (fun x hx => ?_) ((W.Ω_convex W.cell).segment_subset ha.1 (X.opp_sharp ha).1)
    have hcs : X.c ∈ segment ℝ a (X.opp a) := ⟨1/2, 1/2, by norm_num, by norm_num, by norm_num, (c_mid X a).symm⟩
    by_cases h : x - X.c = 0
    · rw [sub_eq_zero.1 h]; exact hcs
    have hc := Exact.c_mem (X := X)
    obtain ⟨t, ht, hz⟩ := Blank.ray X ha h (by rw [map_sub, W.Ω_unit hx, W.Ω_unit hc, sub_self])
    have h1 := X.yes hz
    have h2 := val_le_one (X.e (X.c + t • (x - X.c))) hx
    have h3 := Exact.val_c (X := X) hz
    generalize W.val (X.e (X.c + t • (x - X.c))) = ℓ at h1 h2 h3
    rw [map_add, map_smul, map_sub, h3, smul_eq_mul] at h1
    have ht1 : 1 ≤ t := by nlinarith
    have hzs : X.c + t • (x - X.c) ∈ segment ℝ a (X.opp a) := by
      rcases hall _ hz with h | h <;> rw [h]
      exacts [left_mem_segment _ _ _, right_mem_segment _ _ _]
    have := (convex_segment a (X.opp a)) hcs hzs (a := 1 - t⁻¹) (b := t⁻¹)
      (by rw [sub_nonneg]; exact inv_le_one_of_one_le₀ ht1) (by positivity) (by ring)
    convert this using 1
    have h4 : t⁻¹ * t = 1 := inv_mul_cancel₀ ht.ne'
    calc x = X.c + (t⁻¹ * t) • (x - X.c) := by rw [h4, one_smul]; abel
      _ = _ := by module
  set t := G.g (W.prod x G.r) with ht
  have hxr := prod_known X hU hx (sharp_known X G.r_sharp)
  have tk : t ∈ Known W _ := G.known_one hxr
  have tm : t ∈ W.Ω _ := tk.1
  set ρ := W.condL (W.one _) t with hρ
  have ρm : ρ ∈ W.K := W.condL_one_mem tm
  -- a third cell shows that the recorder's own state is fully known
  have ρk : W.Sharp ρ := by
    have k1 := known_equiv (Z.assoc (s := W.cell) (t := W.cell) (p := W.cell)) (fun z => Z.assoc_mem z)
      (prod_known X hU hb.sh tk)
    have k2 := G.known_beside _ k1
    have e : G.ext W.cell (Z.assoc.symm (W.prod b t)) = W.prod (W.prod b s) ρ := by
      refine N _ _ _ _ fun e r _ _ => ?_
      rw [W.val_joint, W.val_joint, G.natural _ _ (.cell r)]
      congr 1
      have e1 : W.condR r (Z.assoc.symm (W.prod b t)) = W.prod b (W.condR r t) := by
        refine N _ _ _ _ fun e' r' _ _ => ?_
        rw [W.val_joint, W.val_joint, ← Z.assoc_cond, LinearEquiv.apply_symm_apply, W.condR_prod,
          W.condR_prod, W.val_joint]
      have e2 : ∀ v, G.sl b v = W.u _ v • s := fun v => by
        have : G.sl b = (W.u _).smulRight s := ext_states fun y hy => by
          rw [hw y hy, LinearMap.smulRight_apply, W.Ω_unit hy, one_smul]
        exact LinearMap.congr_fun this v
      rw [e1, G.slice_all hb hU, e2, W.condR_prod, map_smul, hρ, W.val_joint', W.val_one]
    rw [e] at k2
    exact known_sharp X (known_right (W.prod_mem hb.sh.1 hs) ρm k2)
  obtain ⟨y, hy, ety⟩ := hU.right tm ρk rfl
  have ey : W.val (X.e a) y = W.val (X.e a) x := by
    have h1 := G.keeps _ (W.prod_mem hx.1 G.r_sharp.1)
    rwa [← ht, ety, margR' _ ρk.1, margR' _ G.r_sharp.1] at h1
  obtain ⟨-, sa⟩ := G.slice (sure_a ha) hU _ G.r_sharp.1
  obtain ⟨-, so⟩ := G.slice (sure_opp ha) hU _ G.r_sharp.1
  have ra : W.val G.f (G.sl a G.r) = 1 := G.rec_yes
  have ro : W.val G.f (G.sl (X.opp a) G.r) = 0 := G.rec_no
  have ka := (G.slice (sure_a ha) hU _ G.r_sharp.1).1
  have ko := (G.slice (sure_opp ha) hU _ G.r_sharp.1).1
  -- the two wrong pairs of answers never occur
  have zero : ∀ e f : W.Read W.cell, W.val e (W.condR f (G.g (W.prod a G.r))) = 0 →
      W.val e (W.condR f (G.g (W.prod (X.opp a) G.r))) = 0 → W.val e (W.condR f t) = 0 := by
    intro e f h1 h2
    let φ : W.V →ₗ[ℝ] ℝ := W.val e ∘ₗ W.condR f ∘ₗ G.g ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip G.r
    have h3 : ∀ z ∈ W.K, 0 ≤ φ z := fun z hz => by
      obtain ⟨p, hp, q, hq, e'⟩ := W.condR_mem f (G.g_mem _ (W.prod_mem hz G.r_sharp.1))
      change 0 ≤ W.val e (W.condR f (G.g (W.prod z G.r)))
      rw [e', map_smul, smul_eq_mul]; exact mul_nonneg hp (W.val_nonneg _ hq)
    refine Exact.eq_zero_of_c (X := X) h3 ?_ hx.1
    have h1' : φ a = 0 := h1
    have h2' : φ (X.opp a) = 0 := h2
    rw [c_mid X a, map_add, map_smul, map_smul, h1', h2']; simp
  have z1 := zero (X.e a) (W.compl G.f)
    (by rw [sa, W.condR_prod, W.val_compl, LinearMap.sub_apply, W.Ω_unit ka, ra]; simp)
    (by rw [so, W.condR_prod, map_smul, X.no ha, smul_zero])
  have z2 := zero (W.compl (X.e a)) G.f
    (by rw [sa, W.condR_prod, map_smul, W.val_compl, LinearMap.sub_apply, W.Ω_unit ha.1, X.yes ha]; simp)
    (by rw [so, W.condR_prod, ro]; simp)
  rw [ety, W.condR_prod, map_smul, smul_eq_mul, ey, W.val_compl, LinearMap.sub_apply, W.Ω_unit ρk.1] at z1
  rw [ety, W.condR_prod, map_smul, smul_eq_mul, W.val_compl, LinearMap.sub_apply, W.Ω_unit hy, ey] at z2
  have h1 := (mul_eq_zero.1 z1).resolve_right x0
  have h2 := (mul_eq_zero.1 z2).resolve_right (sub_ne_zero.2 x1.symm)
  linarith

theorem sl_injective (N : W.Notes) (Z : W.Regroup) (ha : W.Sharp a) : Function.Injective (G.sl b) := by
  rcases const_or_injective X (fun y hy => (G.slice hb hU y hy).1) (fun y hy => G.slice_sharp hb hU hy) with ⟨s, hs, h⟩ | h
  · exact (G.not_wiped hb hU N Z ha hs h).elim
  · exact h

end Clean
end World
end OIBridge.Cells
