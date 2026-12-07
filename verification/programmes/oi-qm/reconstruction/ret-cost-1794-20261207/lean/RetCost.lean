import ReadinessBudget

/-!
# RET-COST (#1794, #1147): the departure needed to keep a record over a window

Kernel statements of `PLAN.md` (parent directory), section 7. A holder reads `g t (a, z)` at
time `t`, where `a` is the target's initial state and `z` the initial state of everything else
(the medium, the holder's own initial state included). The target is uniform and independent of
the medium law `ρ`. The holder retains the record over a window `W` when at every `t ∈ W` some
decoder recovers `a` from the holder for every `a` and every `z` in the support of `ρ`
(MEAS-REC's M2 with `f` the identity, restated below). The cost of a law is its departure
`relEnt ρ (unif Z) = log |Z| − H(ρ)` (ReadinessBudget, on `main`).

Laws, `relEnt`, `condUnif`, `relEnt_ge_of_support` and `relEnt_condUnif` are imported from
`ReadinessBudget.lean` (`main`, record `readiness-budget-1794-20261206`).

Read as statements about OI's substratum, the line and ring instances are conditional on ledger
items (viii), (x) and (xiii). No premise is adopted or changed here.
-/

namespace RetCost

open ReadinessBudget OIBridge.PrepRegressBudget OIBridge.FiniteEntropy

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

/-! ### RC1: retention is compatibility of the support -/

section RC1

variable {ι T Z R : Type*}

/-- Retention over `W` on the medium set `S` (MEAS-REC's M2 with `f` the identity on the target,
one decoder per time). -/
def Retains (g : ι → T × Z → R) (W : Set ι) (S : Set Z) : Prop :=
  ∀ t ∈ W, ∃ d : R → T, ∀ a : T, ∀ z ∈ S, d (g t (a, z)) = a

/-- `S` is `W`-compatible: no two target values are confused at any time of `W`, whatever the
two media in `S`. -/
def Compat (g : ι → T × Z → R) (W : Set ι) (S : Set Z) : Prop :=
  ∀ t ∈ W, ∀ a b : T, ∀ z ∈ S, ∀ z' ∈ S, g t (a, z) = g t (b, z') → a = b

theorem retains_iff_compat [Nonempty T] (g : ι → T × Z → R) (W : Set ι) (S : Set Z) :
    Retains g W S ↔ Compat g W S := by
  classical
  constructor
  · intro h t ht a b z hz z' hz' he
    obtain ⟨d, hd⟩ := h t ht
    rw [← hd a z hz, ← hd b z' hz', he]
  · intro h t ht
    refine ⟨fun r => if hr : ∃ a : T, ∃ z ∈ S, g t (a, z) = r then hr.choose else Classical.arbitrary T,
      fun a z hz => ?_⟩
    have hr : ∃ a' : T, ∃ z' ∈ S, g t (a', z') = g t (a, z) := ⟨a, z, hz, rfl⟩
    dsimp only
    rw [dif_pos hr]
    obtain ⟨z', hz', he⟩ := hr.choose_spec
    exact h t ht _ _ z' hz' z hz he

/-- The embedded reading: with the carrier split as target × medium by `e`, retention is
`HoldsRecord` (ReadinessBudget's restatement of Q1's record) at every time of `W`, for the
preparation "medium in `S`" and the quantity "target's initial state". -/
theorem retains_iff_holdsRecord {X : Type*} (φ : X → X) (o : X → R) (e : X ≃ T × Z)
    (W : Set ℕ) (S : Set Z) :
    Retains (fun t p => o (φ^[t] (e.symm p))) W S ↔
      ∀ t ∈ W, HoldsRecord φ o {x | (e x).2 ∈ S} t (fun x => (e x).1) := by
  constructor
  · intro h t ht
    obtain ⟨d, hd⟩ := h t ht
    refine ⟨d, fun x hx => ?_⟩
    have := hd (e x).1 (e x).2 hx
    simpa using this
  · intro h t ht
    obtain ⟨d, hd⟩ := h t ht
    refine ⟨d, fun a z hz => ?_⟩
    have := hd (e.symm (a, z)) (by simpa using hz)
    simpa using this

theorem compat_mono {g : ι → T × Z → R} {W W' : Set ι} {S S' : Set Z} (hW : W ⊆ W') (hS : S ⊆ S')
    (h : Compat g W' S') : Compat g W S :=
  fun t ht a b z hz z' hz' he => h t (hW ht) a b z (hS hz) z' (hS hz') he

/-- A singleton is compatible iff the holder is injective in the target at every time. -/
theorem compat_singleton (g : ι → T × Z → R) (W : Set ι) (z : Z) :
    Compat g W {z} ↔ ∀ t ∈ W, Function.Injective fun a => g t (a, z) := by
  constructor
  · intro h t ht a b he
    exact h t ht a b z rfl z rfl he
  · rintro h t ht a b z₁ rfl z₂ rfl he
    exact h t ht he

variable [Fintype Z] [DecidableEq Z]

open Classical in
/-- `α_W`: the size of the largest `W`-compatible set of media. -/
noncomputable def alphaW (g : ι → T × Z → R) (W : Set ι) : ℕ :=
  ((Finset.univ : Finset (Finset Z)).filter fun S : Finset Z => Compat g W (↑S : Set Z)).sup Finset.card

theorem card_le_alphaW (g : ι → T × Z → R) (W : Set ι) (S : Finset Z) (hS : Compat g W (S : Set Z)) :
    S.card ≤ alphaW g W := by
  classical
  unfold alphaW
  exact Finset.le_sup (f := Finset.card) (Finset.mem_filter.2 ⟨Finset.mem_univ _, by convert hS⟩)

theorem exists_card_eq_alphaW (g : ι → T × Z → R) (W : Set ι) :
    ∃ S : Finset Z, Compat g W (S : Set Z) ∧ S.card = alphaW g W := by
  classical
  have hne : ((Finset.univ : Finset (Finset Z)).filter fun S : Finset Z => Compat g W (↑S : Set Z)).Nonempty :=
    ⟨∅, Finset.mem_filter.2 ⟨Finset.mem_univ _, fun t _ a b z hz => absurd hz (by simp)⟩⟩
  obtain ⟨S, hS, he⟩ := Finset.exists_mem_eq_sup _ hne Finset.card
  refine ⟨S, (Finset.mem_filter.1 hS).2, ?_⟩
  unfold alphaW
  convert he.symm

/-- RC1, monotonicity: a longer window admits no larger compatible set. -/
theorem alphaW_anti (g : ι → T × Z → R) {W W' : Set ι} (hW : W ⊆ W') :
    alphaW g W' ≤ alphaW g W := by
  obtain ⟨S, hS, he⟩ := exists_card_eq_alphaW g W'
  rw [← he]
  exact card_le_alphaW g W S (compat_mono hW subset_rfl hS)

/-- Feasibility: some law retains over `W` iff some medium value keeps every holder map of `W`
injective in the target; then `α_W ≥ 1`. -/
theorem alphaW_pos_iff (g : ι → T × Z → R) (W : Set ι) :
    0 < alphaW g W ↔ ∃ z, ∀ t ∈ W, Function.Injective fun a => g t (a, z) := by
  constructor
  · intro h
    obtain ⟨S, hS, he⟩ := exists_card_eq_alphaW g W
    obtain ⟨z, hz⟩ := Finset.card_pos.1 (he ▸ h)
    exact ⟨z, (compat_singleton g W z).1 (compat_mono subset_rfl (by simpa using hz) hS)⟩
  · rintro ⟨z, hz⟩
    have := card_le_alphaW g W {z} (by simpa using (compat_singleton g W z).2 hz)
    rw [Finset.card_singleton] at this; omega

/-- The support of a law, as a finset. -/
noncomputable def supp (ρ : Z → ℝ) : Finset Z := by
  classical exact Finset.univ.filter fun z => ρ z ≠ 0

theorem mem_supp {ρ : Z → ℝ} {z : Z} : z ∈ supp ρ ↔ ρ z ≠ 0 := by
  classical
  unfold supp; simp

theorem supp_nonempty {ρ : Z → ℝ} (hρ : IsLaw ρ) : (supp ρ).Nonempty := by
  by_contra h
  rw [Finset.not_nonempty_iff_eq_empty] at h
  have : ∀ z, ρ z = 0 := fun z => by
    by_contra hz
    have := mem_supp.2 hz
    rw [h] at this; simp at this
  have h1 := hρ.2
  simp [this] at h1

/-- RC1, lower bound: every law that retains over `W` departs by at least `log (|Z| / α_W)`. -/
theorem cost_lower [Nonempty T] (g : ι → T × Z → R) (W : Set ι) (ρ : Z → ℝ) (hρ : IsLaw ρ)
    (hret : Retains g W {z | ρ z ≠ 0}) :
    Real.log (Fintype.card Z / alphaW g W) ≤ relEnt ρ (unif Z) := by
  have hc : Compat g W (supp ρ : Set Z) := by
    have := (retains_iff_compat g W _).1 hret
    convert this using 1
    ext z; simp [mem_supp]
  have hle := card_le_alphaW g W _ hc
  have hpos : 0 < (supp ρ).card := Finset.card_pos.2 (supp_nonempty hρ)
  have := nonempty_of_isLaw hρ
  have hZ : (0 : ℝ) < Fintype.card Z := by exact_mod_cast Fintype.card_pos
  have h1 := relEnt_ge_of_support ρ hρ (supp ρ) (supp_nonempty hρ) (fun z hz => mem_supp.2 hz)
  refine le_trans ?_ h1
  apply Real.log_le_log (div_pos hZ (by exact_mod_cast (lt_of_lt_of_le hpos hle)))
  have hS0 : (0 : ℝ) < (supp ρ).card := by exact_mod_cast hpos
  have hle' : ((supp ρ).card : ℝ) ≤ alphaW g W := by exact_mod_cast hle
  gcongr

/-- RC1, tightness: when retention over `W` is feasible, the uniform law on a largest compatible
set retains and departs by exactly `log (|Z| / α_W)`. -/
theorem cost_attained [Nonempty T] (g : ι → T × Z → R) (W : Set ι) (hpos : 0 < alphaW g W) :
    ∃ ρ : Z → ℝ, IsLaw ρ ∧ Retains g W {z | ρ z ≠ 0} ∧
      relEnt ρ (unif Z) = Real.log (Fintype.card Z / alphaW g W) := by
  obtain ⟨S, hS, he⟩ := exists_card_eq_alphaW g W
  have hne : S.Nonempty := Finset.card_pos.1 (he ▸ hpos)
  refine ⟨condUnif S, isLaw_condUnif S hne, ?_, ?_⟩
  · rw [retains_iff_compat]
    refine compat_mono subset_rfl (fun z hz => ?_) hS
    by_contra hzS
    have hzS' : z ∉ S := hzS
    exact hz (by simp [condUnif, hzS'])
  · rw [relEnt_condUnif S hne, he]

/-- RC1, infeasibility: without an injective medium value no law retains. -/
theorem no_law_of_not_feasible [Nonempty T] (g : ι → T × Z → R) (W : Set ι)
    (h : ¬ ∃ z, ∀ t ∈ W, Function.Injective fun a => g t (a, z)) (ρ : Z → ℝ) (hρ : IsLaw ρ) :
    ¬ Retains g W {z | ρ z ≠ 0} := by
  intro hret
  obtain ⟨z, hz⟩ := supp_nonempty hρ
  apply h
  refine ⟨z, (compat_singleton g W z).1 ?_⟩
  refine compat_mono subset_rfl ?_ ((retains_iff_compat g W _).1 hret)
  intro y hy; rw [Set.mem_singleton_iff.1 hy]; exact mem_supp.1 hz

/-- RC1, cone bound (control K-CONE in general form): if over `W` the holder reads the medium
only through `π`, feasibility costs at most `log` of the number of values of `π`... stated with
`Z ≃ Z₁ × Z₂` and the holder reading `Z₁` only. -/
theorem cost_le_cone [Fintype T] {Z₁ Z₂ : Type*} [Fintype Z₁] [Fintype Z₂] (e : Z ≃ Z₁ × Z₂)
    (g : ι → T × Z → R) (W : Set ι)
    (hdep : ∀ t ∈ W, ∀ a z z', (e z).1 = (e z').1 → g t (a, z) = g t (a, z'))
    (hpos : 0 < alphaW g W) :
    Real.log (Fintype.card Z / alphaW g W) ≤ Real.log (Fintype.card Z₁) := by
  classical
  obtain ⟨z₀, hz₀⟩ := (alphaW_pos_iff g W).1 hpos
  set S : Finset Z := Finset.univ.filter fun z => (e z).1 = (e z₀).1
  have hS : Compat g W (S : Set Z) := by
    intro t ht a b z hz z' hz' he
    simp only [S, Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq] at hz hz'
    rw [hdep t ht a z z₀ hz, hdep t ht b z' z₀ hz'] at he
    exact hz₀ t ht he
  have hcard : S.card = Fintype.card Z₂ := by
    rw [show S = (Finset.univ.filter fun p : Z₁ × Z₂ => p.1 = (e z₀).1).map e.symm.toEmbedding by
      ext z; simp [S]]
    rw [Finset.card_map]
    rw [show (Finset.univ.filter fun p : Z₁ × Z₂ => p.1 = (e z₀).1) =
      ({(e z₀).1} : Finset Z₁) ×ˢ (Finset.univ : Finset Z₂) by
        ext p; simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_product,
          Finset.mem_singleton, and_true]]
    rw [Finset.card_product, Finset.card_singleton, one_mul, Finset.card_univ]
  have hle : Fintype.card Z₂ ≤ alphaW g W := hcard ▸ card_le_alphaW g W S hS
  have h2 : (0 : ℝ) < Fintype.card Z₂ := by
    have : Nonempty Z₂ := ⟨(e z₀).2⟩
    exact_mod_cast Fintype.card_pos
  have hZ : (Fintype.card Z : ℝ) = Fintype.card Z₁ * Fintype.card Z₂ := by
    rw [Fintype.card_congr e, Fintype.card_prod]; push_cast; ring
  have hA : (0 : ℝ) < alphaW g W := by exact_mod_cast hpos
  have hZpos : (0 : ℝ) < Fintype.card Z := by
    have : Nonempty Z := ⟨z₀⟩; exact_mod_cast Fintype.card_pos
  apply Real.log_le_log (div_pos hZpos hA)
  rw [div_le_iff₀ hA, hZ]
  have : (Fintype.card Z₂ : ℝ) ≤ alphaW g W := by exact_mod_cast hle
  have h1 : (0 : ℝ) ≤ Fintype.card Z₁ := by positivity
  nlinarith

end RC1

/-! ### RC1, no-slack corollary -/

section NoSlack

variable {ι T Z R : Type*}

/-- The class of `z`: the media whose holder maps agree with those of `z` at every time of `W`. -/
noncomputable def classOf [Fintype Z] (g : ι → T × Z → R) (W : Set ι) (z : Z) : Finset Z := by
  classical exact Finset.univ.filter fun z' => ∀ t ∈ W, ∀ a, g t (a, z') = g t (a, z)

theorem mem_classOf [Fintype Z] {g : ι → T × Z → R} {W : Set ι} {z z' : Z} :
    z' ∈ classOf g W z ↔ ∀ t ∈ W, ∀ a, g t (a, z') = g t (a, z) := by
  classical
  unfold classOf; simp

/-- No slack (`|R| = |T|`, every holder map injective in the target): a set is compatible iff
all its media induce the same holder maps over `W`. -/
theorem compat_noslack [Fintype T] [Fintype R] (hcard : Fintype.card R = Fintype.card T)
    (g : ι → T × Z → R) (W : Set ι) (S : Set Z)
    (hinj : ∀ t ∈ W, ∀ z, Function.Injective fun a => g t (a, z)) :
    Compat g W S ↔ ∀ t ∈ W, ∀ z ∈ S, ∀ z' ∈ S, ∀ a, g t (a, z) = g t (a, z') := by
  constructor
  · intro h t ht z hz z' hz' a
    have hsurj : Function.Surjective fun b => g t (b, z') :=
      ((Fintype.bijective_iff_injective_and_card _).2 ⟨hinj t ht z', hcard.symm⟩).2
    obtain ⟨b, hb⟩ := hsurj (g t (a, z))
    have hab : a = b := h t ht a b z hz z' hz' hb.symm
    subst hab
    exact hb.symm
  · intro h t ht a b z hz z' hz' he
    apply hinj t ht z
    show g t (a, z) = g t (b, z)
    rw [he, h t ht z hz z' hz' b]

/-- No slack: `α_W` is the size of the largest class. -/
theorem alphaW_noslack [Fintype T] [Fintype R] [Fintype Z] [DecidableEq Z]
    (hcard : Fintype.card R = Fintype.card T) (g : ι → T × Z → R) (W : Set ι)
    (hinj : ∀ t ∈ W, ∀ z, Function.Injective fun a => g t (a, z)) :
    (∀ z, (classOf g W z).card ≤ alphaW g W) ∧
      ∀ z₀ : Z, ∃ z, alphaW g W = (classOf g W z).card := by
  have hcl : ∀ z, Compat g W (classOf g W z : Set Z) := by
    intro z
    rw [compat_noslack hcard g W _ hinj]
    intro t ht y hy y' hy' a
    rw [Finset.mem_coe, mem_classOf] at hy hy'
    rw [hy t ht a, hy' t ht a]
  refine ⟨fun z => card_le_alphaW g W _ (hcl z), fun z₀ => ?_⟩
  obtain ⟨S, hS, he⟩ := exists_card_eq_alphaW g W
  rcases S.eq_empty_or_nonempty with h0 | ⟨z, hz⟩
  · exfalso
    have h1 := card_le_alphaW g W _ (hcl z₀)
    have h2 : 0 < (classOf g W z₀).card := Finset.card_pos.2 ⟨z₀, mem_classOf.2 fun _ _ _ => rfl⟩
    have h3 : alphaW g W = 0 := by rw [← he, h0, Finset.card_empty]
    omega
  · refine ⟨z, le_antisymm ?_ (card_le_alphaW g W _ (hcl z))⟩
    rw [← he]
    apply Finset.card_le_card
    intro y hy
    rw [mem_classOf]
    intro t ht a
    exact ((compat_noslack hcard g W _ hinj).1 hS) t ht y hy z hz a

end NoSlack

/-! ### RC2: the additive case -/

section RC2

variable {ι T Z R : Type*} [AddCommGroup T] [AddCommGroup Z] [AddCommGroup R]

/-- The additive holder: `A t a + B t z`. -/
def linG (A : ι → T →+ R) (B : ι → Z →+ R) : ι → T × Z → R := fun t p => A t p.1 + B t p.2

/-- `K_W`: the media invisible to the holder over `W`. -/
def KW (B : ι → Z →+ R) (W : Set ι) : AddSubgroup Z := ⨅ t ∈ W, (B t).ker

theorem mem_KW {B : ι → Z →+ R} {W : Set ι} {z : Z} : z ∈ KW B W ↔ ∀ t ∈ W, B t z = 0 := by
  simp [KW, AddSubgroup.mem_iInf]

/-- Additive feasibility: some medium works iff every `A t`, `t ∈ W`, is injective (and then every
medium value does). -/
theorem lin_inj_iff (A : ι → T →+ R) (B : ι → Z →+ R) (t : ι) (z : Z) :
    Function.Injective (fun a => linG A B t (a, z)) ↔ Function.Injective (A t) := by
  constructor
  · intro h a b he
    exact h (show A t a + B t z = A t b + B t z by rw [he])
  · intro h a b he
    exact h (add_right_cancel (show A t a + B t z = A t b + B t z from he))

theorem lin_class_iff [Fintype Z] (A : ι → T →+ R) (B : ι → Z →+ R) (W : Set ι) (z z' : Z) :
    z' ∈ classOf (linG A B) W z ↔ z' - z ∈ KW B W := by
  rw [mem_classOf, mem_KW]
  constructor
  · intro h t ht
    have := h t ht 0
    simp only [linG, map_zero, zero_add] at this
    rw [map_sub, this, sub_self]
  · intro h t ht a
    have := h t ht
    rw [map_sub, sub_eq_zero] at this
    simp only [linG, this]

theorem card_classOf_lin [Fintype Z] (A : ι → T →+ R) (B : ι → Z →+ R) (W : Set ι) (z : Z) :
    (classOf (linG A B) W z).card = Nat.card (KW B W) := by
  classical
  have e : {z' // z' ∈ classOf (linG A B) W z} ≃ KW B W :=
    { toFun := fun y => ⟨y.1 - z, (lin_class_iff A B W z y.1).1 y.2⟩
      invFun := fun k => ⟨k.1 + z, (lin_class_iff A B W z _).2 (by simp [k.2])⟩
      left_inv := fun y => by ext; simp
      right_inv := fun k => by ext; simp }
  rw [← Nat.card_congr e, Nat.card_eq_fintype_card, Fintype.card_coe]

/-- **RC2.** No slack, additive holder, every `A t` (`t ∈ W`) injective: `α_W = |K_W|`, so the
least departure is `log (|Z| / |K_W|)`, attained by the uniform law on a coset of `K_W`. -/
theorem lin_alphaW [Fintype T] [Fintype R] [Fintype Z] [DecidableEq Z]
    (hcard : Fintype.card R = Fintype.card T) (A : ι → T →+ R) (B : ι → Z →+ R) (W : Set ι)
    (hA : ∀ t ∈ W, Function.Injective (A t)) :
    alphaW (linG A B) W = Nat.card (KW B W) := by
  have hinj : ∀ t ∈ W, ∀ z, Function.Injective fun a => linG A B t (a, z) :=
    fun t ht z => (lin_inj_iff A B t z).2 (hA t ht)
  obtain ⟨h1, h2⟩ := alphaW_noslack hcard (linG A B) W hinj
  obtain ⟨z, hz⟩ := h2 0
  rw [hz, card_classOf_lin]

/-- RC2, infeasible case: if some `A t` with `t ∈ W` is not injective, `α_W = 0` and no law
retains over `W`. -/
theorem lin_alphaW_zero [Fintype Z] [DecidableEq Z] (A : ι → T →+ R) (B : ι → Z →+ R)
    (W : Set ι) (t : ι) (ht : t ∈ W) (hA : ¬ Function.Injective (A t)) :
    alphaW (linG A B) W = 0 := by
  by_contra h
  obtain ⟨z, hz⟩ := (alphaW_pos_iff _ W).1 (Nat.pos_of_ne_zero h)
  exact hA ((lin_inj_iff A B t z).1 (hz t ht))

/-- RC2 over a finite field: `|Z| / |K_W| = |K| ^ rank B_W`, with `B_W` the stacked map. -/
theorem lin_rank (K : Type*) [Field K] [Fintype K] {Z R : Type*} [AddCommGroup Z] [Module K Z]
    [Fintype Z] [AddCommGroup R] [Module K R] {ι : Type*} [Fintype ι] (B : ι → Z →ₗ[K] R) :
    (Nat.card Z : ℝ) / Nat.card (⨅ t, LinearMap.ker (B t) : Submodule K Z) =
      (Fintype.card K : ℝ) ^ Module.finrank K (LinearMap.range (LinearMap.pi B)) := by
  classical
  have hk : (⨅ t, LinearMap.ker (B t) : Submodule K Z) = LinearMap.ker (LinearMap.pi B) :=
    (LinearMap.ker_pi B).symm
  rw [hk]
  have hrn := LinearMap.finrank_range_add_finrank_ker (LinearMap.pi B)
  rw [Module.natCard_eq_pow_finrank (K := K) (V := Z),
    Module.natCard_eq_pow_finrank (K := K) (V := LinearMap.ker (LinearMap.pi B)),
    Nat.card_eq_fintype_card (α := K)]
  have hpos : (0 : ℝ) < Fintype.card K := by exact_mod_cast Fintype.card_pos
  rw [← hrn]
  push_cast
  rw [pow_add, mul_div_assoc, div_self (pow_ne_zero _ hpos.ne'), mul_one]

/-- The additive kernel in the linear setting is the `AddSubgroup` of the stacked kernel. -/
theorem KW_eq_ker {K : Type*} [Field K] {Z R : Type*} [AddCommGroup Z] [Module K Z]
    [AddCommGroup R] [Module K R] {ι : Type*} (B : ι → Z →ₗ[K] R) :
    KW (fun t => (B t).toAddMonoidHom) Set.univ =
      (⨅ t, LinearMap.ker (B t) : Submodule K Z).toAddSubgroup := by
  ext z
  rw [mem_KW]
  simp [Submodule.mem_iInf]

end RC2

/-! ### Control K-ID -/

/-- K-ID: an uncoupled site read as its own holder (`g t (a, z) = a`) costs nothing over every
window: `α_W = |Z|`, departure `0`. -/
theorem control_K_ID {ι T Z : Type*} [Fintype Z] [DecidableEq Z] [Nonempty T] [Nonempty Z]
    (W : Set ι) :
    Real.log (Fintype.card Z / alphaW (fun (_ : ι) (p : T × Z) => p.1) W) = 0 := by
  have h : alphaW (fun (_ : ι) (p : T × Z) => p.1) W = Fintype.card Z := by
    apply le_antisymm
    · obtain ⟨S, -, he⟩ := exists_card_eq_alphaW (fun (_ : ι) (p : T × Z) => p.1) W
      rw [← he]; exact Finset.card_le_univ S
    · have := card_le_alphaW (fun (_ : ι) (p : T × Z) => p.1) W Finset.univ
        (fun t _ a b z _ z' _ he => he)
      simpa using this
  rw [h, div_self (by exact_mod_cast Fintype.card_pos.ne'), Real.log_one]

end RetCost
