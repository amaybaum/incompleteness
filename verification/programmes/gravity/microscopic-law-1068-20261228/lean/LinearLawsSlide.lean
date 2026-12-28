import Mathlib

/-!
# Linear laws: lasting dependence of local quantities comes only from sliding characters

Contents `A` per cell: a finite abelian group (e.g. pairs of values for a second-order rule).
A linear law `F` is a homomorphism from states to states that commutes with all shifts.

* `core`, `core_finsupp` : the algebraic core, on the dual side.
* `eventually_independent` : if no non-trivial character with window `B'` slides, then for all large `T`
  and *all* displacements `n` at once, contents of `B` now and of `B' + n` after `T` ticks are
  independent under the even count (all cell contents independent and uniform).
* `eventually_uncorrelated` : the same for means of products of local quantities.
* `sliding_dependent` : a sliding character gives dependence at arbitrarily late times.
* `independent_iff_no_slide` : both directions together, for one window.
* `velocities_finite` : on `ℤ^d`, for each window the velocities `-s/N` form a finite set.

What is NOT stated: nothing for laws that aren't homomorphisms, for other starting distributions than
the even count, for three or more moments, or for quantities whose window grows with time; no bound on
the time after which independence holds.
-/

open Finset MeasureTheory ProbabilityTheory

namespace LinearLaws

/-! ### The algebraic core -/

/-- **Core, abstract form.** `act` is an action of the group `V` on a set `X`, `f : X → X` is injective
and commutes with it, `K` is a finite subset. If for infinitely many `T` some shift of `f^T χ` lies in
`K`, then `f^N χ` is a shift of `χ` for some `N ≥ 1`. -/
theorem core {V X : Type*} [AddCommGroup V] (act : V → X → X) (h0 : ∀ x, act 0 x = x)
    (hadd : ∀ s t x, act (s + t) x = act s (act t x)) (f : X → X) (hf : Function.Injective f)
    (hc : ∀ s x, f (act s x) = act s (f x)) {K : Set X} (hK : K.Finite) (χ : X)
    (h : {T : ℕ | ∃ s, act s (f^[T] χ) ∈ K}.Infinite) :
    ∃ N : ℕ, 1 ≤ N ∧ ∃ s, f^[N] χ = act s χ := by
  classical
  have hc' : ∀ (n : ℕ) s x, f^[n] (act s x) = act s (f^[n] x) := fun n => by
    induction n with
    | zero => intro s x; rfl
    | succ n ih => intro s x; rw [Function.iterate_succ_apply, hc, ih, Function.iterate_succ_apply]
  have h1 : ∀ T, ∃ s, (∃ s, act s (f^[T] χ) ∈ K) → act s (f^[T] χ) ∈ K := fun T => by
    by_cases hT : ∃ s, act s (f^[T] χ) ∈ K
    · obtain ⟨s, hs⟩ := hT; exact ⟨s, fun _ => hs⟩
    · exact ⟨0, fun h => absurd h hT⟩
  choose σ hσ using h1
  obtain ⟨m, -, n, -, hmn, he⟩ :=
    h.exists_lt_map_eq_of_mapsTo (f := fun T => act (σ T) (f^[T] χ)) (fun T hT => hσ T hT) hK
  have e1 : f^[m] (act (σ m) χ) = f^[m] (act (σ n) (f^[n - m] χ)) := by
    rw [hc', hc', ← Function.iterate_add_apply, Nat.add_sub_cancel' hmn.le]
    exact he
  have e2 := hf.iterate m e1
  refine ⟨n - m, by omega, -σ n + σ m, ?_⟩
  rw [hadd, e2, ← hadd, neg_add_cancel, h0]

/-- The configuration `χ` moved by `s`. -/
def moved {V A : Type*} [AddCommGroup V] [Zero A] (s : V) (χ : V →₀ A) : V →₀ A :=
  χ.equivMapDomain (Equiv.addRight s)

/-- **Core for finitely supported configurations.** `A` any additive group, `F` any bijection of the
finitely supported configurations that commutes with the shifts (additivity isn't needed), `K` a
finite set of configurations. If for infinitely many `T` some shift of `F^T χ` lies in `K`, then
`F^N χ` is a shift of `χ` for some `N ≥ 1`. (If `0 ∉ K`, then `χ ≠ 0` for additive `F`; for `χ = 0` the
statement is empty.) -/
theorem core_finsupp {V A : Type*} [AddCommGroup V] [AddCommGroup A] (F : (V →₀ A) ≃ (V →₀ A))
    (hc : ∀ s χ, F (moved s χ) = moved s (F χ)) (K : Finset (V →₀ A)) (χ : V →₀ A)
    (h : {T : ℕ | ∃ s, moved s (F^[T] χ) ∈ K}.Infinite) :
    ∃ N : ℕ, 1 ≤ N ∧ ∃ s, F^[N] χ = moved s χ :=
  core moved (fun x => by
      ext v
      show x ((Equiv.addRight (0 : V)).symm v) = x v
      rw [Equiv.addRight_symm, Equiv.coe_addRight]; simp)
    (fun s t x => by
      ext v
      simp only [moved, Finsupp.equivMapDomain_apply, Equiv.addRight_symm, Equiv.coe_addRight]
      congr 1; abel)
    F F.injective hc K.finite_toSet χ h

/-! ### Characters of the states -/

section chars
variable {V A : Type*} [AddCommGroup V] [AddCommGroup A]

/-- The state `c` seen from cell `s`. -/
def shift (s : V) : (V → A) →+ (V → A) where
  toFun c := fun x => c (x + s)
  map_zero' := rfl
  map_add' _ _ := rfl

/-- `T` steps of `F`. -/
def pw (F : (V → A) →+ (V → A)) (T : ℕ) : (V → A) →+ (V → A) where
  toFun := F^[T]
  map_zero' := iterate_map_zero F T
  map_add' := iterate_map_add F T

/-- The character `ψ` has window `B`: it is `1` on all states that vanish on `B`. -/
def Win (B : Finset V) (ψ : AddChar (V → A) ℂ) : Prop := ∀ c, (∀ x ∈ B, c x = 0) → ψ c = 1

/-- `ψ` slides: after `N` steps of `F` it shows what it shows now at the place moved by `s`. -/
def Slides (F : (V → A) →+ (V → A)) (ψ : AddChar (V → A) ℂ) (N : ℕ) (s : V) : Prop :=
  ∀ c, ψ (F^[N] c) = ψ (shift s c)

/-- The contents of `B`. -/
def res (B : Finset V) : (V → A) →+ (B → A) where
  toFun c := fun x => c x
  map_zero' := rfl
  map_add' _ _ := rfl

omit [AddCommGroup V] in
lemma res_onto (B : Finset V) : Function.Surjective (res (A := A) B) := by
  classical
  exact fun g => ⟨fun x => if h : x ∈ B then g ⟨x, h⟩ else 0, by funext x; simp [res]⟩

lemma shift_add (s t : V) (c : V → A) : shift (s + t) c = shift s (shift t c) := by
  funext x; show c _ = c _; congr 1; abel

lemma shift_zero (c : V → A) : shift 0 c = c := by funext x; show c _ = c _; rw [add_zero]

lemma shift_onto (s : V) : Function.Surjective (shift (A := A) s) := fun c =>
  ⟨shift (-s) c, by rw [← shift_add, add_neg_cancel, shift_zero]⟩

omit [AddCommGroup V] in
/-- If two states agree on the window, the character agrees. -/
lemma Win.congr {B : Finset V} {ψ : AddChar (V → A) ℂ} (h : Win B ψ) {c c' : V → A}
    (hcc : ∀ x ∈ B, c x = c' x) : ψ c = ψ c' := by
  have h1 := h (c - c') fun x hx => by rw [Pi.sub_apply, hcc x hx, sub_self]
  have h2 := ψ.map_add_eq_mul (c - c') c'
  rwa [sub_add_cancel, h1, one_mul] at h2

omit [AddCommGroup V] in
/-- For each finite window there are only finitely many characters. -/
lemma win_finite [Finite A] (B : Finset V) : {ψ : AddChar (V → A) ℂ | Win B ψ}.Finite := by
  classical
  let e : (B → A) →+ (V → A) :=
    { toFun := fun g x => if h : x ∈ B then g ⟨x, h⟩ else 0
      map_zero' := by funext x; simp
      map_add' := fun g g' => by funext x; by_cases h : x ∈ B <;> simp [h] }
  have : Finite (AddChar (B → A) ℂ) := Finite.of_fintype _
  refine Set.Finite.of_finite_image (f := fun ψ => ψ.compAddMonoidHom e) (Set.toFinite _) ?_
  intro ψ hψ ψ' hψ' h
  ext c
  have h1 : ψ (e (res B c)) = ψ' (e (res B c)) := DFunLike.congr_fun h (res B c)
  have h2 : ∀ x ∈ B, c x = e (res B c) x := fun x hx => by simp [e, res, hx]
  rw [hψ.congr h2, hψ'.congr h2, h1]

variable {F : (V → A) →+ (V → A)}

lemma pw_shift (hc : ∀ s c, F (shift s c) = shift s (F c)) (n : ℕ) (s : V) (c : V → A) :
    F^[n] (shift s c) = shift s (F^[n] c) := by
  induction n generalizing c with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply, hc, ih, Function.iterate_succ_apply]

lemma Slides.mul (hc : ∀ s c, F (shift s c) = shift s (F c)) {ψ : AddChar (V → A) ℂ} {N : ℕ} {s : V}
    (h : Slides F ψ N s) (k : ℕ) : Slides F ψ (k * N) (k • s) := by
  induction k with
  | zero => intro c; rw [Nat.zero_mul, zero_smul, shift_zero]; rfl
  | succ k ih =>
    intro c
    rw [Nat.succ_mul, Function.iterate_add_apply, ih, ← pw_shift hc, h, succ_nsmul', shift_add]

/-- **Dichotomy for one character.** `F` onto, commuting with the shifts; `ψ` a character that doesn't
slide. Then for all large `T` no shift of `ψ ∘ F^T` has window `B`. -/
theorem escapes [Finite A] (hF : Function.Surjective F) (hc : ∀ s c, F (shift s c) = shift s (F c))
    (B : Finset V) (ψ : AddChar (V → A) ℂ) (hψ : ∀ N : ℕ, 1 ≤ N → ∀ s, ¬ Slides F ψ N s) :
    ∃ T₀ : ℕ, ∀ T ≥ T₀, ∀ s : V, ¬ Win B ((ψ.compAddMonoidHom (pw F T)).compAddMonoidHom (shift s)) := by
  let f : AddChar (V → A) ℂ → AddChar (V → A) ℂ := fun χ => χ.compAddMonoidHom F
  let act : V → AddChar (V → A) ℂ → AddChar (V → A) ℂ := fun s χ => χ.compAddMonoidHom (shift s)
  have hit : ∀ (T : ℕ) (χ : AddChar (V → A) ℂ), f^[T] χ = χ.compAddMonoidHom (pw F T) := fun T => by
    induction T with
    | zero => intro χ; rfl
    | succ T ih =>
      intro χ
      rw [Function.iterate_succ_apply, ih]
      ext c
      show χ (F (F^[T] c)) = χ (F^[T + 1] c)
      rw [Function.iterate_succ_apply']
  by_contra hcon
  push Not at hcon
  have hinf : {T : ℕ | ∃ s, act s (f^[T] ψ) ∈ {χ | Win B χ}}.Infinite := by
    refine Set.infinite_of_not_bddAbove fun ⟨M, hM⟩ => ?_
    obtain ⟨T, hT, s, hs⟩ := hcon (M + 1)
    have : T ≤ M := hM ⟨s, by rw [hit]; exact hs⟩
    omega
  obtain ⟨N, hN, s, hs⟩ := core act (fun χ => by ext c; show χ _ = χ _; rw [shift_zero])
    (fun s t χ => by ext c; show χ _ = χ _; rw [← shift_add, add_comm]) f
    (AddChar.compAddMonoidHom_injective_left F hF)
    (fun s χ => by ext c; show χ _ = χ _; rw [hc]) (win_finite B) ψ hinf
  exact hψ N hN s fun c => by
    rw [hit] at hs
    exact DFunLike.congr_fun hs c

/-- A proper subgroup of a finite abelian group is killed by a non-trivial character. -/
lemma exists_char {G : Type*} [AddCommGroup G] [Finite G] (H : AddSubgroup G) (hH : H ≠ ⊤) :
    ∃ χ : AddChar G ℂ, χ ≠ 1 ∧ ∀ h ∈ H, χ h = 1 := by
  obtain ⟨g, hg⟩ : ∃ g, g ∉ H := by
    by_contra hcon; push Not at hcon; exact hH (eq_top_iff.2 fun g _ => hcon g)
  have h1 : (QuotientAddGroup.mk' H g) ≠ 0 := fun h => hg ((QuotientAddGroup.eq_zero_iff g).1 h)
  obtain ⟨χ, hχ⟩ := AddChar.exists_apply_ne_zero.2 h1
  refine ⟨χ.compAddMonoidHom (QuotientAddGroup.mk' H), fun h => hχ ?_, fun h hh => ?_⟩
  · exact DFunLike.congr_fun h g
  · show χ (QuotientAddGroup.mk' H h) = 1
    rw [show QuotientAddGroup.mk' H h = 0 from (QuotientAddGroup.eq_zero_iff h).2 hh]
    exact χ.map_zero_eq_one

/-- **Direct side, algebraic form.** If no non-trivial character with window `B'` slides, then for all
large `T` and all `n`, any contents of `B` now and any contents of `B'` in the state after `T` steps,
seen from `n`, occur together. -/
theorem eventually_onto [Finite A] (hF : Function.Surjective F)
    (hc : ∀ s c, F (shift s c) = shift s (F c)) (B B' : Finset V)
    (hψ : ∀ ψ : AddChar (V → A) ℂ, Win B' ψ → ψ ≠ 1 → ∀ N : ℕ, 1 ≤ N → ∀ s, ¬ Slides F ψ N s) :
    ∃ T₀ : ℕ, ∀ T ≥ T₀, ∀ (n : V) (g : B → A) (h : B' → A),
      ∃ c, res B c = g ∧ res B' (shift n (F^[T] c)) = h := by
  have h1 : ∀ᶠ T in Filter.atTop, ∀ ψ ∈ {ψ : AddChar (V → A) ℂ | Win B' ψ}, ψ ≠ 1 →
      ∀ s : V, ¬ Win B ((ψ.compAddMonoidHom (pw F T)).compAddMonoidHom (shift s)) := by
    rw [Filter.eventually_all_finite (win_finite B')]
    intro ψ hw
    by_cases h1 : ψ = 1
    · exact Filter.Eventually.of_forall fun T h => absurd h1 h
    · obtain ⟨T₀, h2⟩ := escapes hF hc B ψ (hψ ψ hw h1)
      exact Filter.eventually_atTop.2 ⟨T₀, fun T hT _ => h2 T hT⟩
  obtain ⟨T₀, h2⟩ := Filter.eventually_atTop.1 h1
  refine ⟨T₀, fun T hT n => ?_⟩
  let Φ : (V → A) →+ (B → A) × (B' → A) :=
    (res B).prod (((res B').comp (shift n)).comp (pw F T))
  suffices hs : Φ.range = ⊤ by
    intro g h
    obtain ⟨c, hc'⟩ := AddMonoidHom.range_eq_top.1 hs (g, h)
    exact ⟨c, congrArg Prod.fst hc', congrArg Prod.snd hc'⟩
  by_contra hne
  obtain ⟨χ, hχ, hχ'⟩ := exists_char Φ.range hne
  let ψ : AddChar (V → A) ℂ := (χ.compAddMonoidHom (AddMonoidHom.inr _ _)).compAddMonoidHom (res B')
  have hsplit : ∀ (g : B → A) (h : B' → A), χ (g, h) = χ (g, 0) * χ (0, h) := fun g h => by
    rw [← AddChar.map_add_eq_mul, Prod.mk_add_mk, add_zero, zero_add]
  have hrel : ∀ c, χ (res B c, 0) * ψ (shift n (F^[T] c)) = 1 := fun c => by
    rw [← hχ' (Φ c) ⟨c, rfl⟩]; exact (hsplit _ _).symm
  have hw : Win B' ψ := fun c h => by
    show χ (0, res B' c) = 1
    rw [show res B' c = 0 from funext fun x => h x x.2]
    exact χ.map_zero_eq_one
  by_cases h1 : ψ = 1
  · refine hχ (DFunLike.ext _ _ fun ⟨g, h⟩ => ?_)
    obtain ⟨c, rfl⟩ := res_onto B g
    obtain ⟨c', rfl⟩ := res_onto B' h
    have e1 := hrel c
    rw [h1, AddChar.one_apply, mul_one] at e1
    have e2 : χ (0, res B' c') = 1 := DFunLike.congr_fun h1 c'
    rw [hsplit, e1, e2, one_mul]; rfl
  · refine h2 T hT ψ hw h1 n fun c h => ?_
    show ψ (F^[T] (shift n c)) = 1
    have e := hrel c
    rw [show res B c = 0 from funext fun x => h x x.2] at e
    rw [pw_shift hc]
    exact (one_mul _).symm.trans ((congrArg (· * _) χ.map_zero_eq_one.symm).trans e)

/-! ### The measure part -/

variable [Fintype A] [MeasurableSpace A] [MeasurableSingletonClass A]

/-- **The even count**: the contents of all cells are independent and uniform on `A`. -/
noncomputable def even (V A : Type*) [MeasurableSpace A] : Measure (V → A) :=
  Measure.infinitePi fun _ => uniformOn Set.univ

instance : IsProbabilityMeasure (even V A) := by unfold even; infer_instance

omit [AddCommGroup V] in
lemma even_add (c : V → A) : (even V A).map (fun x => x + c) = even V A := by
  have h1 : ∀ z : A, (uniformOn (Set.univ : Set A)).map (fun x => x + z) = uniformOn Set.univ :=
    fun z => by
      have hm : Measurable fun x : A => x + z := measurable_id.add_const z
      refine Measure.ext_of_singleton fun a => ?_
      rw [Measure.map_apply hm (measurableSet_singleton a)]
      have : (fun x => x + z) ⁻¹' {a} = {a - z} := by ext x; exact eq_sub_iff_add_eq.symm
      rw [this, uniformOn_univ, uniformOn_univ, Measure.count_singleton, Measure.count_singleton]
  have := Measure.infinitePi_map_pi (fun _ : V => uniformOn (Set.univ : Set A))
    (f := fun i z => z + c i) (fun i => measurable_id.add_const (c i))
  simp only [h1] at this
  exact this

omit [AddCommGroup V] in
/-- A homomorphism onto a finite group takes the even count to the uniform probability. -/
lemma map_unif {G : Type*} [AddCommGroup G] [Fintype G] [MeasurableSpace G]
    [MeasurableSingletonClass G] (Φ : (V → A) →+ G) (hm : Measurable Φ)
    (hs : Function.Surjective Φ) : (even V A).map Φ = uniformOn Set.univ := by
  have key : ∀ g, (even V A).map Φ {g} = (even V A).map Φ {0} := fun g => by
    obtain ⟨c, hc⟩ := hs g
    have h0 : MeasurableSet (Φ ⁻¹' {0}) := hm (measurableSet_singleton 0)
    have ha : Measurable fun x : V → A => x + -c := measurable_id.add_const (-c)
    rw [Measure.map_apply hm (measurableSet_singleton _),
      Measure.map_apply hm (measurableSet_singleton _)]
    conv_rhs => rw [← even_add (-c), Measure.map_apply ha h0]
    congr 1
    ext x
    simp [hc, add_neg_eq_zero]
  have : IsProbabilityMeasure ((even V A).map Φ) := Measure.isProbabilityMeasure_map hm.aemeasurable
  have h1 : (Fintype.card G : ENNReal) * (even V A).map Φ {0} = 1 := by
    have h : ∑ g : G, (even V A).map Φ {g} = (even V A).map Φ ((Finset.univ : Finset G) : Set G) :=
      sum_measure_singleton
    rw [Finset.sum_congr rfl fun g _ => key g, Finset.sum_const, Finset.coe_univ, measure_univ,
      nsmul_eq_mul] at h
    exact h
  refine Measure.ext_of_singleton fun g => ?_
  rw [key, uniformOn_univ, Measure.count_singleton,
    ENNReal.eq_div_iff (by exact_mod_cast Fintype.card_ne_zero) (ENNReal.natCast_ne_top _), h1]

lemma indep_of_onto {G H : Type*} [AddCommGroup G] [Fintype G] [MeasurableSpace G]
    [MeasurableSingletonClass G] [AddCommGroup H] [Fintype H] [MeasurableSpace H]
    [MeasurableSingletonClass H] (Φ : (V → A) →+ G) (Ψ : (V → A) →+ H) (hm : Measurable Φ)
    (hm' : Measurable Ψ) (hs : ∀ g h, ∃ c, Φ c = g ∧ Ψ c = h) : IndepFun Φ Ψ (even V A) := by
  rw [indepFun_iff_map_prod_eq_prod_map_map hm.aemeasurable hm'.aemeasurable]
  have h1 := map_unif (Φ.prod Ψ) (hm.prodMk hm') (fun ⟨g, h⟩ => by
    obtain ⟨c, h1, h2⟩ := hs g h; exact ⟨c, Prod.ext h1 h2⟩)
  have h2 := map_unif Φ hm (fun g => (hs g 0).imp fun _ h => h.1)
  have h3 := map_unif Ψ hm' (fun h => (hs 0 h).imp fun _ h => h.2)
  rw [h2, h3]
  refine Eq.trans h1 (Measure.ext_of_singleton fun ⟨g, h⟩ => ?_)
  rw [← Set.singleton_prod_singleton, Measure.prod_prod, Set.singleton_prod_singleton,
    uniformOn_univ, uniformOn_univ, uniformOn_univ, Measure.count_singleton,
    Measure.count_singleton, Measure.count_singleton, Fintype.card_prod, Nat.cast_mul,
    one_div, one_div, one_div,
    ENNReal.mul_inv (Or.inr (ENNReal.natCast_ne_top _)) (Or.inl (ENNReal.natCast_ne_top _))]

omit [AddCommGroup V] [Fintype A] [MeasurableSingletonClass A] in
lemma meas_res (B : Finset V) : Measurable (res (A := A) B) :=
  measurable_pi_lambda _ fun _ => measurable_pi_apply _

omit [Fintype A] [MeasurableSingletonClass A] in
lemma meas_late (hm : Measurable F) (B : Finset V) (n : V) (T : ℕ) :
    Measurable (((res (A := A) B).comp (shift n)).comp (pw F T)) := by
  have h1 : Measurable (shift (A := A) n) := measurable_pi_lambda _ fun _ => measurable_pi_apply _
  exact ((meas_res B).comp h1).comp (hm.iterate T)

/-- **Independence unless something slides.** `V` any abelian group of cells, `A` a finite abelian
group, `F` a measurable homomorphism of the states `V → A` onto themselves (e.g. a bijection given by a
finite-range linear rule) that commutes with all shifts. `B`, `B'` finite sets of cells. If no non-trivial
character with window `B'` slides, then there is `T₀` such that for every `T ≥ T₀` and every
displacement `n`, under the even count, the contents of `B` now and the contents of `B' + n` after
`T` steps are independent. -/
theorem eventually_independent (hF : Function.Surjective F) (hm : Measurable F)
    (hc : ∀ s c, F (shift s c) = shift s (F c)) (B B' : Finset V)
    (hψ : ∀ ψ : AddChar (V → A) ℂ, Win B' ψ → ψ ≠ 1 → ∀ N : ℕ, 1 ≤ N → ∀ s, ¬ Slides F ψ N s) :
    ∃ T₀ : ℕ, ∀ T ≥ T₀, ∀ n : V,
      IndepFun (fun c => res B c) (fun c => res B' (shift n (F^[T] c))) (even V A) := by
  classical
  obtain ⟨T₀, h⟩ := eventually_onto hF hc B B' hψ
  exact ⟨T₀, fun T hT n => indep_of_onto (res B) (((res B').comp (shift n)).comp (pw F T))
    (meas_res B) (meas_late hm B' n T) (h T hT n)⟩

/-- **Correlations vanish unless something slides.** Hypotheses of `eventually_independent`. For all
large `T`, all `n` and all complex functions `g`, `g'` of the contents, the mean of the product is the
product of the means; `T₀` depends on neither `n` nor `g`, `g'`. -/
theorem eventually_uncorrelated (hF : Function.Surjective F) (hm : Measurable F)
    (hc : ∀ s c, F (shift s c) = shift s (F c)) (B B' : Finset V)
    (hψ : ∀ ψ : AddChar (V → A) ℂ, Win B' ψ → ψ ≠ 1 → ∀ N : ℕ, 1 ≤ N → ∀ s, ¬ Slides F ψ N s) :
    ∃ T₀ : ℕ, ∀ T ≥ T₀, ∀ (n : V) (g : (B → A) → ℂ) (g' : (B' → A) → ℂ),
      ∫ c, g (res B c) * g' (res B' (shift n (F^[T] c))) ∂even V A =
        (∫ c, g (res B c) ∂even V A) * ∫ c, g' (res B' (shift n (F^[T] c))) ∂even V A := by
  obtain ⟨T₀, h⟩ := eventually_independent hF hm hc B B' hψ
  exact ⟨T₀, fun T hT n g g' => (h T hT n).integral_fun_comp_mul_comp (meas_res B).aemeasurable
    (meas_late hm B' n T).aemeasurable (Measurable.of_discrete.aestronglyMeasurable)
    (Measurable.of_discrete.aestronglyMeasurable)⟩

/-- **Converse.** If a non-trivial character with window `B` slides (`N` steps, displacement `s`), then
for every `k` the contents of `B` now and of `B - k s` after `k N` steps are dependent. -/
theorem sliding_dependent (hF : Function.Surjective F) (hm : Measurable F)
    (hc : ∀ s c, F (shift s c) = shift s (F c)) (B : Finset V) {ψ : AddChar (V → A) ℂ}
    (hw : Win B ψ) (h1 : ψ ≠ 1) {N : ℕ} {s : V} (hs : Slides F ψ N s) (k : ℕ) :
    ¬ IndepFun (fun c => res B c) (fun c => res B (shift (-(k • s)) (F^[k * N] c))) (even V A) := by
  classical
  intro hi
  obtain ⟨c₀, hc₀⟩ := AddChar.ne_one_iff.1 h1
  have m1 := meas_res (A := A) B
  have m2 := meas_late hm B (-(k • s)) (k * N)
  have u1 := map_unif (res (A := A) B) m1 (res_onto B)
  have u2 := map_unif _ m2 (((res_onto B).comp (shift_onto _)).comp (hF.iterate (k * N)))
  have p1 : even V A (res B ⁻¹' {res B c₀}) ≠ 0 := by
    rw [← Measure.map_apply m1 (measurableSet_singleton _), u1, uniformOn_univ,
      Measure.count_singleton]
    exact ENNReal.div_ne_zero.2 ⟨one_ne_zero, ENNReal.natCast_ne_top _⟩
  have p2 : even V A ((((res (A := A) B).comp (shift (-(k • s)))).comp (pw F (k * N))) ⁻¹' {0}) ≠ 0 := by
    rw [← Measure.map_apply m2 (measurableSet_singleton _), u2, uniformOn_univ,
      Measure.count_singleton]
    exact ENNReal.div_ne_zero.2 ⟨one_ne_zero, ENNReal.natCast_ne_top _⟩
  have p3 := (indepFun_iff_measure_inter_preimage_eq_mul.1 hi) {res B c₀} {0}
    (measurableSet_singleton _) (measurableSet_singleton _)
  have p4 : even V A ((fun c => res B c) ⁻¹' {res B c₀} ∩
      (fun c => res B (shift (-(k • s)) (F^[k * N] c))) ⁻¹' {0}) ≠ 0 := by
    rw [p3]; exact mul_ne_zero p1 p2
  obtain ⟨c, hx, hy⟩ := nonempty_of_measure_ne_zero p4
  have e1 : ψ c = ψ c₀ := hw.congr fun x hx' => congrFun hx ⟨x, hx'⟩
  have e2 : ψ (shift (-(k • s)) (F^[k * N] c)) = 1 := hw _ fun x hx' => congrFun hy ⟨x, hx'⟩
  rw [← pw_shift hc, hs.mul hc k, ← shift_add, add_neg_cancel, shift_zero, e1] at e2
  exact hc₀ e2

/-- **Both directions, for one window.** `F` as in `eventually_independent`. The contents of `B` now and
of `B + n` after `T` steps are independent for all large `T` and all `n` if and only if no non-trivial
character with window `B` slides. (`←` is `eventually_independent`, `→` is `sliding_dependent`.) -/
theorem independent_iff_no_slide (hF : Function.Surjective F) (hm : Measurable F)
    (hc : ∀ s c, F (shift s c) = shift s (F c)) (B : Finset V) :
    (∃ T₀ : ℕ, ∀ T ≥ T₀, ∀ n : V,
      IndepFun (fun c => res B c) (fun c => res B (shift n (F^[T] c))) (even V A)) ↔
    ∀ ψ : AddChar (V → A) ℂ, Win B ψ → ψ ≠ 1 → ∀ N : ℕ, 1 ≤ N → ∀ s, ¬ Slides F ψ N s := by
  refine ⟨fun ⟨T₀, h⟩ ψ hw h1 N hN s hs => ?_, eventually_independent hF hm hc B B⟩
  exact sliding_dependent hF hm hc B hw h1 hs T₀ (h (T₀ * N) (Nat.le_mul_of_pos_right _ hN) _)

end chars

/-! ### Velocities on `ℤ^d` -/

section velocities
variable {d : ℕ} {A : Type*} [AddCommGroup A] {F : ((Fin d → ℤ) → A) →+ ((Fin d → ℤ) → A)}

/-- A non-trivial character with a finite window has no period. -/
lemma no_period {B : Finset (Fin d → ℤ)} {ψ : AddChar ((Fin d → ℤ) → A) ℂ} (hw : Win B ψ)
    (h1 : ψ ≠ 1) {p : Fin d → ℤ} (hp : ∀ c, ψ (shift p c) = ψ c) : p = 0 := by
  classical
  by_contra hne
  obtain ⟨i, hi⟩ : ∃ i, p i ≠ 0 := by
    by_contra h; push Not at h; exact hne (funext h)
  have hk : ∀ (k : ℕ) c, ψ (shift (k • p) c) = ψ c := fun k => by
    induction k with
    | zero => intro c; rw [zero_smul, shift_zero]
    | succ k ih => intro c; rw [succ_nsmul, shift_add, ih, hp]
  have hfin : (⋃ x ∈ B, {k : ℕ | x + k • p ∈ B}).Finite := by
    refine B.finite_toSet.biUnion fun x _ => B.finite_toSet.preimage ?_
    intro k _ l _ h
    have h2 := congrFun h i
    simp only [Pi.add_apply, Pi.smul_apply, add_right_inj] at h2
    rw [nsmul_eq_mul, nsmul_eq_mul] at h2
    exact_mod_cast mul_right_cancel₀ hi h2
  obtain ⟨k, hk'⟩ := hfin.exists_notMem
  simp only [Set.mem_iUnion, Set.mem_ofPred_eq, not_exists] at hk'
  refine h1 (DFunLike.ext _ _ fun c => ?_)
  let c1 : (Fin d → ℤ) → A := fun x => if x ∈ B then c x else 0
  have e1 : ψ c = ψ c1 := hw.congr fun x hx => by simp [c1, hx]
  rw [e1, ← hk k, AddChar.one_apply]
  exact hw _ fun x hx => if_neg (hk' x hx)

/-- The velocities (cells per step, one rational number for each axis) of the sliding non-trivial
characters with window `B`. After `N` steps the pattern read at `B` stands at `B - s`. -/
def Vel (F : ((Fin d → ℤ) → A) →+ ((Fin d → ℤ) → A)) (B : Finset (Fin d → ℤ)) : Set (Fin d → ℚ) :=
  {v | ∃ ψ : AddChar ((Fin d → ℤ) → A) ℂ, Win B ψ ∧ ψ ≠ 1 ∧
    ∃ N : ℕ, 1 ≤ N ∧ ∃ s, Slides F ψ N s ∧ v = fun i => -(s i : ℚ) / N}

/-- **Finitely many velocities.** On `ℤ^d`, with contents in a finite abelian group, for a homomorphism
`F` of the states that commutes with the shifts: for each finite window `B`, the velocities of all
sliding non-trivial characters with window `B` form a finite set. -/
theorem velocities_finite [Finite A] (hc : ∀ s c, F (shift s c) = shift s (F c))
    (B : Finset (Fin d → ℤ)) : (Vel F B).Finite := by
  refine ((win_finite (A := A) B).biUnion (t := fun ψ => {v : Fin d → ℚ | Win B ψ ∧ ψ ≠ 1 ∧
    ∃ N : ℕ, 1 ≤ N ∧ ∃ s, Slides F ψ N s ∧ v = fun i => -(s i : ℚ) / N}) fun ψ _ =>
      Set.Subsingleton.finite ?_).subset ?_
  · rintro _ ⟨hw, h1, N, hN, s, hs, rfl⟩ _ ⟨-, -, M, hM, t, ht, rfl⟩
    have e : M • s - N • t = 0 := no_period hw h1 fun c => by
      have a1 := hs.mul hc M (shift (-(N • t)) c)
      have a2 := ht.mul hc N (shift (-(N • t)) c)
      rw [Nat.mul_comm N M, a1, ← shift_add, ← shift_add, add_neg_cancel, shift_zero] at a2
      rwa [sub_eq_add_neg]
    funext i
    have e2 := congrFun (sub_eq_zero.1 e) i
    simp only [Pi.smul_apply, nsmul_eq_mul] at e2
    have e3 : (M : ℚ) * s i = N * t i := by exact_mod_cast e2
    have hN' : (N : ℚ) ≠ 0 := by positivity
    have hM' : (M : ℚ) ≠ 0 := by positivity
    show -(s i : ℚ) / N = -(t i : ℚ) / M
    rw [div_eq_div_iff hN' hM']
    linarith
  · rintro v ⟨ψ, hw, h⟩
    exact Set.mem_biUnion (x := ψ) hw ⟨hw, h⟩

end velocities

end LinearLaws

#print axioms LinearLaws.core
#print axioms LinearLaws.core_finsupp
#print axioms LinearLaws.escapes
#print axioms LinearLaws.eventually_independent
#print axioms LinearLaws.eventually_uncorrelated
#print axioms LinearLaws.sliding_dependent
#print axioms LinearLaws.independent_iff_no_slide
#print axioms LinearLaws.velocities_finite
