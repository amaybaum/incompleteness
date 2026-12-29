import OIBridge.BasicRuleFronts

/-!
# The basic rule: exact independence at two moments, for the even count

Rule: `x (t+1) = S x(t) - x (t-1)` on `ℤ^d`, `S` the sum over the `2d` nearest neighbours, contents in
`ZMod q` (the proofs work for any finite abelian group).  A state holds both slices.  The *even count*
is the product probability measure under which all values of both slices are independent and uniform.

* `independence` : the contents of a box of width `W` now and of a box of width `W'` after `T` ticks
  are independent (`d ≥ 2`, `2 T > W + W'`).
* `cubes_independent` : the same for cubes of half-widths `R` and `S` and `T ≥ R + S + 2`.
* `independence_any_start` : the same with any number of ticks before the first look.
* `mean_of_product` : the mean of a product of local quantities is the product of the means.
* `present_values_independent` : present values on finite regions at two different ticks are independent (`d ≥ 1`).
* `even_count_invariant`, `even_count_unique` : the rule leaves the even count unchanged, and it is
  the only probability measure that no shift of the values (adding a fixed state) changes.

What is NOT stated: nothing about three moments, about other starting distributions, about finite
periodic nets, about the rounded rule.
-/

open Finset MeasureTheory ProbabilityTheory

namespace LocalIndependence
open BasicRuleFronts

variable {d : ℕ} {Z : Type*} [AddCommGroup Z]

/-! ### Algebra: which contents can occur together -/

lemma FZ_iter (n : ℕ) (c : Cf d Z) : FZ (n : ℤ) c = bstep^[n] c := by
  induction n generalizing c with
  | zero => exact FZ_zero c
  | succ n ih =>
    rw [Function.iterate_succ_apply', ← ih, Nat.cast_succ, add_comm, FZ_add, FZ_one]; rfl

/-- Every group of states gives a run of the rule with values in a group of homomorphisms. -/
lemma exists_run (Q : AddSubgroup (Cf d Z)) :
    ∃ v : ℤ → (Fin d → ℤ) → Z →+ Cf d Z ⧸ Q, Run hop v ∧
      (∀ s x z, v s x z = QuotientAddGroup.mk' Q (FZ s (ey x z))) ∧
      ∀ s x z, QuotientAddGroup.mk' Q (FZ s (ep x z)) = -v (s - 1) x z := by
  obtain ⟨φ, hφ⟩ : ∃ φ, φ = QuotientAddGroup.mk' Q := ⟨_, rfl⟩
  let v : ℤ → (Fin d → ℤ) → Z →+ Cf d Z ⧸ Q := fun s x =>
    (φ.comp (FZ (d := d) (Z := Z) s).toAddMonoidHom).comp
      ((AddMonoidHom.inr _ _).comp (AddMonoidHom.single (fun _ => Z) x))
  have hve : ∀ s x z, v s x z = φ ((FZ s) (ey x z)) := fun _ _ _ => rfl
  have hvp : ∀ s x z, φ ((FZ s) (ep x z)) = -v (s - 1) x z := fun s x z => by
    have h : FZ s (ep x z) = -FZ (s - 1) (ey x z) := by
      have h' := FZ_add (s - 1) 1 (ep x z)
      rwa [sub_add_cancel, FZ_one, FE_ep, map_neg] at h'
    rw [h, map_neg, hve]
  rw [← hφ]
  refine ⟨v, fun t x => ?_, hve, hvp⟩
  have hs : ∑ l, v t (x + hop l) =
      ∑ i, (v t (x + Pi.single i 1) + v t (x - Pi.single i 1)) := by
    rw [Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Fintype.sum_bool]; simp [hop, sub_eq_add_neg]
  rw [hs]
  ext z
  rw [hve, FZ_add, FZ_one, FE_ey, map_add, map_add, hvp, map_sum, map_sum]
  have h : ∑ i, φ (FZ t (ey (x + Pi.single i 1) z + ey (x - Pi.single i 1) z)) =
      (∑ i, (v t (x + Pi.single i 1) + v t (x - Pi.single i 1))) z := by
    rw [AddMonoidHom.finsetSum_apply]
    exact Finset.sum_congr rfl fun i _ => by
      rw [map_add, map_add, AddMonoidHom.add_apply, hve, hve]
  rw [h, AddMonoidHom.sub_apply, neg_add_eq_sub]

lemma zero_iff {R : Type*} [AddCommGroup R] {a b : R} (h : a = 0 - b) : b = 0 ↔ a = 0 := by
  rw [h, zero_sub, neg_eq_zero]

/-- Any present values on a finite region now and any present values on a finite region after
`T ≥ 1` ticks occur together, in every dimension `d ≥ 1`. -/
theorem present_onto (hd : 1 ≤ d) {T : ℕ} (hT : 1 ≤ T) (B B' : Finset (Fin d → ℤ))
    (α β : (Fin d → ℤ) → Z) :
    ∃ c : Cf d Z, (∀ x ∈ B, c.2 x = α x) ∧ ∀ x ∈ B', (bstep^[T] c).2 x = β x := by
  let K : Finset (Fin d → ℤ) → AddSubgroup (Cf d Z) := fun D =>
    { carrier := {c | ∀ x ∈ D, c.2 x = 0}
      zero_mem' := fun x _ => rfl
      add_mem' := fun {c c'} h h' x hx => by simp [h x hx, h' x hx]
      neg_mem' := fun {c} h x hx => by simp [h x hx] }
  let K' : AddSubgroup (Cf d Z) := (K B').comap (FZ (d := d) (Z := Z) (T : ℤ)).toAddMonoidHom
  obtain ⟨Q, hQ⟩ : ∃ Q, Q = K B ⊔ K' := ⟨_, rfl⟩
  obtain ⟨v, hrun, hve, hvp⟩ := exists_run Q
  have hφ : ∀ c, QuotientAddGroup.mk' Q c = 0 ↔ c ∈ Q := fun c => QuotientAddGroup.eq_zero_iff c
  have hy : ∀ (D : Finset (Fin d → ℤ)) x z, x ∉ D → ey x z ∈ K D := fun D x z hx k hk => by
    have : k ≠ x := fun h => hx (h ▸ hk)
    simp [ey, this]
  have hp : ∀ (D : Finset (Fin d → ℤ)) x z, ep x z ∈ K D := fun D x z k hk => rfl
  have h0 : ∀ c ∈ K B, QuotientAddGroup.mk' Q c = 0 := fun c hc =>
    (hφ c).2 (hQ ▸ AddSubgroup.mem_sup_left hc)
  have h1 : ∀ c ∈ K B', QuotientAddGroup.mk' Q ((FZ (-(T : ℤ))) c) = 0 := fun c hc =>
    (hφ _).2 (hQ ▸ AddSubgroup.mem_sup_right (by
      show (FZ (T : ℤ)) ((FZ (-(T : ℤ))) c) ∈ K B'
      rw [← FZ_add, add_neg_cancel, FZ_zero]; exact hc))
  have z0 : ∀ x, x ∉ B → v 0 x = 0 := fun x hx => by
    ext z; rw [hve, FZ_zero]; exact h0 _ (hy B x z hx)
  have z1 : ∀ x, v (-1) x = 0 := fun x => by
    ext z
    have := hvp 0 x z
    rw [FZ_zero, h0 _ (hp B x z)] at this
    simpa using this
  have z2 : ∀ x, v (-(T : ℤ) - 1) x = 0 := fun x => by
    ext z
    have := hvp (-(T : ℤ)) x z
    rw [h1 _ (hp B' x z)] at this
    exact neg_eq_zero.1 this.symm
  have z3 : ∀ x, v (-2) x = 0 ↔ v 0 x = 0 := fun x => by
    have h := hrun (-1) x
    rw [show (-1 : ℤ) + 1 = 0 by norm_num, show (-1 : ℤ) - 1 = -2 by norm_num,
      Finset.sum_eq_zero fun l _ => z1 _] at h
    exact zero_iff h
  have hall : ∀ x, v 0 x = 0 := by
    by_contra hne
    push Not at hne
    have hfin : {x | v 0 x ≠ 0}.Finite := B.finite_toSet.subset fun x hx => by
      by_contra h; exact hx (z0 x h)
    obtain ⟨m, hm, hmax⟩ := Set.exists_max_image _ (co ⟨0, hd⟩) hfin hne
    obtain ⟨y, hy', -⟩ := expand (hrun.rev (-1)) (co ⟨0, hd⟩) (ax_co _) (t := 0)
      (a := co ⟨0, hd⟩ m)
      (fun x hx => hmax x (by
        intro h
        exact hx (by rw [show (-1 : ℤ) - 1 - 0 = -2 by norm_num]; exact (z3 x).2 h)))
      (fun x hx => absurd (by rw [show (-1 : ℤ) - 1 - (0 - 1) = -1 by norm_num]; exact z1 x) hx)
      m (by rw [show (-1 : ℤ) - 1 - 0 = -2 by norm_num]; exact fun h => hm ((z3 m).1 h)) rfl (T - 1)
    exact hy' (by
      rw [show (-1 : ℤ) - 1 - (0 + ((T - 1 : ℕ) : ℤ)) = -(T : ℤ) - 1 by omega]; exact z2 y)
  have htop : ∀ c : Cf d Z, c ∈ Q := fun c => by
    have h2 : ∑ x ∈ B, ey x (c.2 x) ∈ Q := sum_mem fun x _ => (hφ _).1 (by
      have := hve 0 x (c.2 x)
      rw [hall, FZ_zero] at this
      exact this.symm)
    have h3 : c - ∑ x ∈ B, ey x (c.2 x) ∈ K B := fun x hx => by
      simp [ey, Prod.snd_sum, Finset.sum_apply, Pi.single_apply, hx]
    have := add_mem (hQ ▸ AddSubgroup.mem_sup_left h3 : _ ∈ Q) h2
    rwa [sub_add_cancel] at this
  have h4 := htop (((0, α) : Cf d Z) - (FZ (-(T : ℤ))) (0, β))
  rw [hQ] at h4
  obtain ⟨k1, hk1, k2, hk2, hk⟩ := AddSubgroup.mem_sup.1 h4
  have hc : ((0, α) : Cf d Z) - k1 = (FZ (-(T : ℤ))) (0, β) + k2 := by
    rw [sub_eq_iff_eq_add, add_assoc, add_comm k2 k1, hk]; abel
  refine ⟨(0, α) - k1, fun x hx => ?_, fun x hx => ?_⟩
  · have : k1.2 x = 0 := hk1 x hx
    simp [this]
  · have h2 : (FZ (T : ℤ)) k2 ∈ K B' := hk2
    have h3 : ((FZ (T : ℤ)) k2).2 x = 0 := h2 x hx
    rw [← FZ_iter, hc, map_add, ← FZ_add, add_neg_cancel, FZ_zero]
    simp [h3]

/-! ### The even count -/

section measure
variable [Fintype Z] [MeasurableSpace Z] [MeasurableSingletonClass Z]

/-- **The even count**: all values of both slices are independent and uniform on `Z`. -/
noncomputable def evenCount (d : ℕ) (Z : Type*) [MeasurableSpace Z] : Measure (Cf d Z) :=
  (Measure.infinitePi fun _ => uniformOn Set.univ).prod
    (Measure.infinitePi fun _ => uniformOn Set.univ)

instance : IsProbabilityMeasure (evenCount d Z) := by unfold evenCount; infer_instance

/-- `ν` does not change when a fixed state is added to all states. -/
def Even (ν : Measure (Cf d Z)) : Prop := ∀ c, ν.map (fun x => x + c) = ν

lemma unif_add (z : Z) : (uniformOn (Set.univ : Set Z)).map (fun x => x + z) = uniformOn Set.univ := by
  have hm : Measurable fun x : Z => x + z := measurable_id.add_const z
  refine Measure.ext_of_singleton fun a => ?_
  rw [Measure.map_apply hm (measurableSet_singleton a)]
  have : (fun x => x + z) ⁻¹' {a} = {a - z} := by
    ext x; exact eq_sub_iff_add_eq.symm
  rw [this, uniformOn_univ, uniformOn_univ, Measure.count_singleton, Measure.count_singleton]

lemma slice_add (c : (Fin d → ℤ) → Z) :
    (Measure.infinitePi fun _ : Fin d → ℤ => uniformOn (Set.univ : Set Z)).map (fun x => x + c) =
      Measure.infinitePi fun _ => uniformOn Set.univ := by
  have := Measure.infinitePi_map_pi (fun _ : Fin d → ℤ => uniformOn (Set.univ : Set Z))
    (f := fun i z => z + c i) (fun i => measurable_id.add_const (c i))
  simp only [unif_add] at this
  exact this

lemma meas_add (c : Cf d Z) : Measurable fun x : Cf d Z => x + c :=
  (measurable_fst.add_const c.1).prodMk (measurable_snd.add_const c.2)

lemma evenCount_even : Even (evenCount d Z) := fun c => by
  have h := Measure.map_prod_map (Measure.infinitePi fun _ : Fin d → ℤ => uniformOn (Set.univ : Set Z))
    (Measure.infinitePi fun _ : Fin d → ℤ => uniformOn (Set.univ : Set Z))
    (f := fun x => x + c.1) (g := fun x => x + c.2)
    (measurable_id.add_const c.1) (measurable_id.add_const c.2)
  rw [slice_add, slice_add] at h
  exact h.symm

/-- A homomorphism onto a finite group takes an `Even` probability to the uniform one. -/
lemma map_unif {G : Type*} [AddCommGroup G] [Fintype G] [MeasurableSpace G]
    [MeasurableSingletonClass G] {ν : Measure (Cf d Z)} [IsProbabilityMeasure ν] (hν : Even ν)
    (Φ : Cf d Z →+ G) (hm : Measurable Φ) (hs : Function.Surjective Φ) :
    ν.map Φ = uniformOn Set.univ := by
  have key : ∀ g, ν.map Φ {g} = ν.map Φ {0} := fun g => by
    obtain ⟨c, hc⟩ := hs g
    have h0 : MeasurableSet (Φ ⁻¹' {0}) := hm (measurableSet_singleton 0)
    rw [Measure.map_apply hm (measurableSet_singleton _),
      Measure.map_apply hm (measurableSet_singleton _)]
    conv_rhs => rw [← hν (-c), Measure.map_apply (meas_add _) h0]
    congr 1
    ext x
    simp [hc, add_neg_eq_zero]
  have : IsProbabilityMeasure (ν.map Φ) := Measure.isProbabilityMeasure_map hm.aemeasurable
  have h1 : (Fintype.card G : ENNReal) * ν.map Φ {0} = 1 := by
    have h : ∑ g : G, ν.map Φ {g} = ν.map Φ ((Finset.univ : Finset G) : Set G) :=
      sum_measure_singleton
    rw [Finset.sum_congr rfl fun g _ => key g, Finset.sum_const, Finset.coe_univ, measure_univ,
      nsmul_eq_mul] at h
    exact h
  refine Measure.ext_of_singleton fun g => ?_
  rw [key, uniformOn_univ, Measure.count_singleton,
    ENNReal.eq_div_iff (by exact_mod_cast Fintype.card_ne_zero) (ENNReal.natCast_ne_top _), h1]

/-- Two homomorphisms that are jointly onto are independent under an `Even` probability. -/
lemma indep_of_onto {G H : Type*} [AddCommGroup G] [Fintype G] [MeasurableSpace G]
    [MeasurableSingletonClass G] [AddCommGroup H] [Fintype H] [MeasurableSpace H]
    [MeasurableSingletonClass H] {ν : Measure (Cf d Z)} [IsProbabilityMeasure ν] (hν : Even ν)
    (Φ : Cf d Z →+ G) (Ψ : Cf d Z →+ H) (hm : Measurable Φ) (hm' : Measurable Ψ)
    (hs : ∀ g h, ∃ c, Φ c = g ∧ Ψ c = h) : IndepFun Φ Ψ ν := by
  rw [indepFun_iff_map_prod_eq_prod_map_map hm.aemeasurable hm'.aemeasurable]
  have h1 := map_unif hν (Φ.prod Ψ) (hm.prodMk hm') (fun ⟨g, h⟩ => by
    obtain ⟨c, h1, h2⟩ := hs g h; exact ⟨c, Prod.ext h1 h2⟩)
  have h2 := map_unif hν Φ hm (fun g => (hs g 0).imp fun _ h => h.1)
  have h3 := map_unif hν Ψ hm' (fun h => (hs 0 h).imp fun _ h => h.2)
  rw [h2, h3]
  refine Eq.trans h1 (Measure.ext_of_singleton fun ⟨g, h⟩ => ?_)
  rw [← Set.singleton_prod_singleton, Measure.prod_prod, Set.singleton_prod_singleton,
    uniformOn_univ, uniformOn_univ, uniformOn_univ, Measure.count_singleton,
    Measure.count_singleton, Measure.count_singleton, Fintype.card_prod, Nat.cast_mul,
    one_div, one_div, one_div,
    ENNReal.mul_inv (Or.inr (ENNReal.natCast_ne_top _)) (Or.inl (ENNReal.natCast_ne_top _))]

/-! ### Contents of finite regions -/

/-- The contents of `B` in the state `c`: both slices, on the cells of `B`. -/
def contents (B : Finset (Fin d → ℤ)) : Cf d Z →+ (B → Z × Z) where
  toFun c := fun x => (c.1 x, c.2 x)
  map_zero' := rfl
  map_add' _ _ := rfl

/-- The present values on `B` in the state `c`. -/
def present (B : Finset (Fin d → ℤ)) : Cf d Z →+ (B → Z) where
  toFun c := fun x => c.2 x
  map_zero' := rfl
  map_add' _ _ := rfl

/-- `T` ticks, as a homomorphism. -/
def ticks (T : ℕ) : Cf d Z →+ Cf d Z where
  toFun := bstep^[T]
  map_zero' := iterate_map_zero (FE : AddAut (Cf d Z)) T
  map_add' := iterate_map_add (FE : AddAut (Cf d Z)) T

omit [Fintype Z] [MeasurableSingletonClass Z] in
lemma meas_contents (B : Finset (Fin d → ℤ)) : Measurable (contents (Z := Z) B) :=
  measurable_pi_lambda _ fun _ =>
    ((measurable_pi_apply _).comp measurable_fst).prodMk ((measurable_pi_apply _).comp measurable_snd)

omit [Fintype Z] [MeasurableSingletonClass Z] in
lemma meas_present (B : Finset (Fin d → ℤ)) : Measurable (present (Z := Z) B) :=
  measurable_pi_lambda _ fun x =>
    show Measurable fun c : Cf d Z => c.2 x from (measurable_pi_apply _).comp measurable_snd

lemma meas_bstep : Measurable (bstep : Cf d Z → Cf d Z) := by
  refine measurable_snd.prodMk (measurable_pi_lambda _ fun x => Measurable.sub ?_ ?_)
  · exact Finset.measurable_fun_sum _ fun i _ =>
      ((measurable_pi_apply _).comp measurable_snd).add ((measurable_pi_apply _).comp measurable_snd)
  · exact (measurable_pi_apply _).comp measurable_fst

lemma meas_ticks (T : ℕ) : Measurable (ticks T : Cf d Z → Cf d Z) := meas_bstep.iterate T

omit [Fintype Z] [MeasurableSpace Z] [MeasurableSingletonClass Z] in
lemma contents_onto (B : Finset (Fin d → ℤ)) : Function.Surjective (contents (Z := Z) B) :=
  fun g => ⟨(fun x => if h : x ∈ B then (g ⟨x, h⟩).1 else 0,
    fun x => if h : x ∈ B then (g ⟨x, h⟩).2 else 0), by
      funext x; simp [contents]⟩

omit [Fintype Z] [MeasurableSpace Z] [MeasurableSingletonClass Z] in
lemma present_surj (B : Finset (Fin d → ℤ)) (g : B → Z) :
    ∃ α : (Fin d → ℤ) → Z, ∀ x (h : x ∈ B), α x = g ⟨x, h⟩ :=
  ⟨fun x => if h : x ∈ B then g ⟨x, h⟩ else 0, fun x h => by simp [h]⟩

/-! ### The even count is unchanged by the rule, and it is unique -/

/-- **Uniqueness.** The even count is the only probability measure on the states (both slices, all of
`ℤ^d`, product σ-algebra) that does not change when a fixed state is added to all states. -/
theorem even_count_unique {ν : Measure (Cf d Z)} [IsProbabilityMeasure ν] (hν : Even ν) :
    ν = evenCount d Z := by
  have key : ∀ ρ : Measure (Cf d Z), IsProbabilityMeasure ρ → Even ρ →
      IsProjectiveLimit (ρ.map (MeasurableEquiv.arrowProdEquivProdArrow Z Z (Fin d → ℤ)).symm)
        (fun I : Finset (Fin d → ℤ) => uniformOn (Set.univ : Set (I → Z × Z))) := fun ρ _ hρ I => by
    rw [Measure.map_map (Finset.measurable_restrict I) (MeasurableEquiv.measurable _)]
    exact map_unif hρ (contents I) (meas_contents I) (contents_onto I)
  exact (MeasurableEquiv.arrowProdEquivProdArrow Z Z (Fin d → ℤ)).symm.map_measurableEquiv_injective
    ((key ν inferInstance hν).unique (key _ inferInstance evenCount_even))

/-- **The rule leaves the even count unchanged** (any `d`, any finite abelian group of values). -/
theorem even_count_invariant : MeasurePreserving (bstep : Cf d Z → Cf d Z) (evenCount d Z)
    (evenCount d Z) := by
  refine ⟨meas_bstep, ?_⟩
  have := Measure.isProbabilityMeasure_map (μ := evenCount d Z) (meas_bstep (d := d) (Z := Z)).aemeasurable
  refine even_count_unique fun c => ?_
  rw [Measure.map_map (meas_add c) meas_bstep]
  have h : (fun x : Cf d Z => x + c) ∘ bstep = bstep ∘ fun x => x + FE.symm c := by
    funext x
    show FE x + c = FE (x + FE.symm c)
    rw [map_add, AddEquiv.apply_symm_apply]
  rw [h, ← Measure.map_map meas_bstep (meas_add _), evenCount_even]

/-! ### Independence, any finite abelian group of values -/

/-- See `independence`; here the values lie in any finite abelian group. -/
theorem contents_indep {a b : Fin d} (hab : a ≠ b) (W W' T : ℕ) (hT : W + W' < 2 * T)
    (B B' : Finset (Fin d → ℤ)) (hB : ∀ x ∈ B, ∀ y ∈ B, x a - y a < W ∧ x b - y b < W)
    (hB' : ∀ x ∈ B', ∀ y ∈ B', x a - y a < W' ∧ x b - y b < W') :
    IndepFun (fun c => contents B c) (fun c => contents B' (bstep^[T] c)) (evenCount d Z) := by
  have key := indep_of_onto (ν := evenCount d Z) evenCount_even (contents (Z := Z) B)
    ((contents (Z := Z) B').comp (ticks T)) (meas_contents B)
    (by exact (meas_contents B').comp (meas_ticks T))
  refine key fun g h => ?_
  obtain ⟨α, hα⟩ := contents_onto B g
  obtain ⟨β, hβ⟩ := contents_onto B' h
  obtain ⟨c, h1, h2⟩ := box_independence hab W W' T hT B B' hB hB' α β
  refine ⟨c, ?_, ?_⟩
  · rw [← hα]; funext x; exact Prod.ext (h1 x x.2).1 (h1 x x.2).2
  · rw [← hβ]; funext x; exact Prod.ext (h2 x x.2).1 (h2 x x.2).2

/-- See `present_values_independent`; here the values lie in any finite abelian group. -/
theorem present_indep (hd : 1 ≤ d) {T : ℕ} (hT : 1 ≤ T) (B B' : Finset (Fin d → ℤ)) :
    IndepFun (fun c => present B c) (fun c => present B' (bstep^[T] c)) (evenCount d Z) := by
  have key := indep_of_onto (ν := evenCount d Z) evenCount_even (present (Z := Z) B)
    ((present (Z := Z) B').comp (ticks T)) (meas_present B)
    (by exact (meas_present B').comp (meas_ticks T))
  refine key fun g h => ?_
  obtain ⟨α, hα⟩ := present_surj B g
  obtain ⟨β, hβ⟩ := present_surj B' h
  obtain ⟨c, h1, h2⟩ := present_onto hd hT B B' α β
  exact ⟨c, funext fun x => (h1 x x.2).trans (hα x x.2), funext fun x => (h2 x x.2).trans (hβ x x.2)⟩

end measure

/-! ### The statements, for values in `ZMod q` -/

section statements
variable {q : ℕ} [NeZero q]

/-- **Independence at two moments.** The basic rule on `ℤ^d` with values in `ZMod q`, any `q ≥ 1`. `a ≠ b` are two axes
(so `d ≥ 2`). `B`, `B'` are finite sets of cells, anywhere, of any shape; along
`a` and along `b`, two cells of `B` differ by less than `W`, two cells of `B'` by less than `W'`. If
`2 T > W + W'`, then under the even count (all
values of both slices independent and uniform) the contents (both slices) of `B` now and the
contents of `B'` after `T` ticks are independent random variables. -/
theorem independence {a b : Fin d} (hab : a ≠ b) (W W' T : ℕ) (hT : W + W' < 2 * T)
    (B B' : Finset (Fin d → ℤ)) (hB : ∀ x ∈ B, ∀ y ∈ B, x a - y a < W ∧ x b - y b < W)
    (hB' : ∀ x ∈ B', ∀ y ∈ B', x a - y a < W' ∧ x b - y b < W') :
    IndepFun (fun c => contents B c) (fun c => contents B' (bstep^[T] c)) (evenCount d (ZMod q)) :=
  contents_indep hab W W' T hT B B' hB hB'

/-- **Cubes.** `B` lies in the cube of half-width `R` around `c₀`, `B'` in the cube of half-width `S`
around `c₁`, the centres are arbitrary. For `T ≥ R + S + 2` the contents are independent. For
concentric cubes the statement fails at `T = R + S + 1` (not formalised here). -/
theorem cubes_independent (hd : 2 ≤ d) (R S T : ℕ) (hT : R + S + 2 ≤ T) (c₀ c₁ : Fin d → ℤ)
    (B B' : Finset (Fin d → ℤ)) (hB : ∀ x ∈ B, ∀ i, |x i - c₀ i| ≤ R)
    (hB' : ∀ x ∈ B', ∀ i, |x i - c₁ i| ≤ S) :
    IndepFun (fun c => contents B c) (fun c => contents B' (bstep^[T] c)) (evenCount d (ZMod q)) := by
  have hab : (⟨0, by omega⟩ : Fin d) ≠ ⟨1, by omega⟩ := by simp
  refine independence hab (2 * R + 1) (2 * S + 1) T (by omega) B B' (fun x hx y hy => ?_)
    fun x hx y hy => ?_
  · have h := fun i => abs_le.1 (hB x hx i)
    have h' := fun i => abs_le.1 (hB y hy i)
    constructor <;> push_cast <;> linarith [(h ⟨0, by omega⟩).2, (h' ⟨0, by omega⟩).1,
      (h ⟨1, by omega⟩).2, (h' ⟨1, by omega⟩).1]
  · have h := fun i => abs_le.1 (hB' x hx i)
    have h' := fun i => abs_le.1 (hB' y hy i)
    constructor <;> push_cast <;> linarith [(h ⟨0, by omega⟩).2, (h' ⟨0, by omega⟩).1,
      (h ⟨1, by omega⟩).2, (h' ⟨1, by omega⟩).1]

/-- **Independence at any two moments**: the same for the contents after `t` and after `t + T` ticks. -/
theorem independence_any_start {a b : Fin d} (hab : a ≠ b) (W W' T : ℕ) (hT : W + W' < 2 * T)
    (B B' : Finset (Fin d → ℤ)) (hB : ∀ x ∈ B, ∀ y ∈ B, x a - y a < W ∧ x b - y b < W)
    (hB' : ∀ x ∈ B', ∀ y ∈ B', x a - y a < W' ∧ x b - y b < W') (t : ℕ) :
    IndepFun (fun c => contents B (bstep^[t] c)) (fun c => contents B' (bstep^[t + T] c))
      (evenCount d (ZMod q)) := by
  have hp := (even_count_invariant (d := d) (Z := ZMod q)).iterate t
  have h := independence (q := q) hab W W' T hT B B' hB hB'
  have m1 := meas_contents (Z := ZMod q) B
  have m2 := (meas_contents (Z := ZMod q) B').comp (meas_ticks T)
  rw [indepFun_iff_measure_inter_preimage_eq_mul] at h ⊢
  intro s u hs hu
  have e := h s u hs hu
  have p1 := hp.measure_preimage (m1 hs).nullMeasurableSet
  have p2 := hp.measure_preimage (m2 hu).nullMeasurableSet
  have p3 := hp.measure_preimage ((m1 hs).inter (m2 hu)).nullMeasurableSet
  have hc : ∀ c : Cf d (ZMod q), bstep^[t + T] c = bstep^[T] (bstep^[t] c) := fun c => by
    rw [add_comm, Function.iterate_add_apply]
  simp only [hc]
  exact p3.trans (e.trans (congrArg₂ (· * ·) p1.symm p2.symm))

/-- **Mean of a product.** Hypotheses of `independence`. For complex functions `g`, `g'` of the contents, the
mean of `g(B now) * g'(B' after T ticks)` is the product of the two means. So for mean zero the
correlation is exactly zero, for every pair of boxes, hence at every displacement. -/
theorem mean_of_product {a b : Fin d} (hab : a ≠ b) (W W' T : ℕ) (hT : W + W' < 2 * T)
    (B B' : Finset (Fin d → ℤ)) (hB : ∀ x ∈ B, ∀ y ∈ B, x a - y a < W ∧ x b - y b < W)
    (hB' : ∀ x ∈ B', ∀ y ∈ B', x a - y a < W' ∧ x b - y b < W')
    (g : (B → ZMod q × ZMod q) → ℂ) (g' : (B' → ZMod q × ZMod q) → ℂ) :
    ∫ c, g (contents B c) * g' (contents B' (bstep^[T] c)) ∂evenCount d (ZMod q) =
      (∫ c, g (contents B c) ∂evenCount d (ZMod q)) *
        ∫ c, g' (contents B' (bstep^[T] c)) ∂evenCount d (ZMod q) :=
  (independence hab W W' T hT B B' hB hB').integral_fun_comp_mul_comp (meas_contents B).aemeasurable
    ((meas_contents B').comp (meas_ticks T)).aemeasurable
    (Measurable.of_discrete.aestronglyMeasurable) (Measurable.of_discrete.aestronglyMeasurable)

/-- **Present values.** Every dimension `d ≥ 1`, every `q ≥ 1`, all finite sets of
cells `B`, `B'`, every `T ≥ 1`: under the even count the present values on `B` now and the present
values on `B'` after `T` ticks are independent. (The slice before the present one is not included.) -/
theorem present_values_independent (hd : 1 ≤ d) {T : ℕ} (hT : 1 ≤ T) (B B' : Finset (Fin d → ℤ)) :
    IndepFun (fun c => present B c) (fun c => present B' (bstep^[T] c)) (evenCount d (ZMod q)) :=
  present_indep hd hT B B'

end statements

end LocalIndependence

#print axioms LocalIndependence.independence
#print axioms LocalIndependence.cubes_independent
#print axioms LocalIndependence.independence_any_start
#print axioms LocalIndependence.mean_of_product
#print axioms LocalIndependence.present_values_independent
#print axioms LocalIndependence.even_count_invariant
#print axioms LocalIndependence.even_count_unique
