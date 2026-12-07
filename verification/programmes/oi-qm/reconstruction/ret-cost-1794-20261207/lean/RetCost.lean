import ReadinessBudget
import ObsFoundRecord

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
`ReadinessBudget.lean` (`main`, record `readiness-budget-1794-20261206`); `ring_half_turn` and
`waveHom` from `ObsFoundRecord.lean` (`main`, record `observer-foundations-1794-20261206`).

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

/-- RC1, monotonicity: a longer window allows no larger compatible set. -/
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

namespace RetCost

open ReadinessBudget

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

/-! ### RC3 (D1): a permutation cage returns the holder to its initial reading -/

section Cage

variable {X C R : Type*}

/-- D1 in abstract form: on the class `P`, the cage coordinate `π` evolves by the permutation `F`
whatever the rest does, and `P` is invariant. -/
def PermCage (φ : X → X) (P : Set X) (π : X → C) (F : Equiv.Perm C) : Prop :=
  ∀ x ∈ P, φ x ∈ P ∧ π (φ x) = F (π x)

theorem permCage_iterate {φ : X → X} {P : Set X} {π : X → C} {F : Equiv.Perm C}
    (h : PermCage φ P π F) (t : ℕ) (x : X) (hx : x ∈ P) :
    φ^[t] x ∈ P ∧ π (φ^[t] x) = (F ^ t) (π x) := by
  induction t with
  | zero => exact ⟨hx, rfl⟩
  | succ t ih =>
    rw [Function.iterate_succ_apply']
    refine ⟨(h _ ih.1).1, ?_⟩
    rw [(h _ ih.1).2, ih.2, pow_succ', Equiv.Perm.mul_apply]

/-- **RC3, D1.** A holder inside a finite permutation cage reads at every multiple of the
cage's period exactly what it read at time `0`. -/
theorem permCage_return [Finite C] {φ : X → X} {P : Set X} {π : X → C} {F : Equiv.Perm C}
    (h : PermCage φ P π F) (o : C → R) (k : ℕ) (x : X) (hx : x ∈ P) :
    o (π (φ^[k * orderOf F] x)) = o (π x) := by
  rw [(permCage_iterate h _ x hx).2, pow_mul', pow_orderOf_eq_one, one_pow, Equiv.Perm.one_apply]

/-- Hence, with the holder disjoint from the target (its time-`0` reading ignores the target), no
medium in the cage class keeps the holder injective in the target at a positive multiple of the
period, and every window containing such a time is infeasible on the class. -/
theorem permCage_no_record [Finite C] {T Z : Type*} [Nontrivial T] {φ : X → X} {P : Set X}
    {π : X → C} {F : Equiv.Perm C} (h : PermCage φ P π F) (o : C → R) (e : T × Z → X)
    (hdisj : ∀ a b z, o (π (e (a, z))) = o (π (e (b, z)))) (k : ℕ) (z : Z)
    (hz : ∀ a, e (a, z) ∈ P) :
    ¬ Function.Injective fun a => o (π (φ^[k * orderOf F] (e (a, z)))) := by
  intro hinj
  obtain ⟨a, b, hab⟩ := exists_pair_ne T
  apply hab
  apply hinj
  simp only
  rw [permCage_return h o k _ (hz a), permCage_return h o k _ (hz b), hdisj a b z]

/-- **RC3 countercontrol to H-CAGE's "if" direction.** Under the identity update every region is
a permutation cage (`F = 1`), and a holder disjoint from the target never records: `α_W = 0` for
every nonempty window. -/
theorem identity_cage_no_record {ι T Z : Type*} [Nontrivial T] [Fintype Z] [DecidableEq Z]
    (o : Z → R) (W : Set ι) (hW : W.Nonempty) :
    PermCage (id : T × Z → T × Z) Set.univ id 1 ∧
      alphaW (fun (_ : ι) (p : T × Z) => o p.2) W = 0 := by
  refine ⟨fun x _ => ⟨trivial, rfl⟩, ?_⟩
  by_contra h
  obtain ⟨z, hz⟩ := (alphaW_pos_iff _ W).1 (Nat.pos_of_ne_zero h)
  obtain ⟨t, ht⟩ := hW
  obtain ⟨a, b, hab⟩ := exists_pair_ne T
  exact hab (hz t ht rfl)

end Cage

/-! ### RC3 (D2): additive dynamics on any carrier -/

section AddNoGo

variable {T Z R : Type*} [AddCommGroup T] [AddCommGroup Z] [AddCommGroup R]

theorem iterate_map_add (φ : (T × Z) ≃+ (T × Z)) (t : ℕ) (x y : T × Z) :
    (⇑φ)^[t] (x + y) = (⇑φ)^[t] x + (⇑φ)^[t] y := by
  induction t generalizing x y with
  | zero => rfl
  | succ t ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply',
      Function.iterate_succ_apply', ih, map_add]

theorem iterate_map_zero (φ : (T × Z) ≃+ (T × Z)) (t : ℕ) : (⇑φ)^[t] 0 = 0 := by
  induction t with
  | zero => rfl
  | succ t ih => rw [Function.iterate_succ_apply', ih, map_zero]

theorem iterate_map_neg (φ : (T × Z) ≃+ (T × Z)) (t : ℕ) (x : T × Z) :
    (⇑φ)^[t] (-x) = -(⇑φ)^[t] x := by
  have := iterate_map_add φ t x (-x)
  rw [add_neg_cancel, iterate_map_zero] at this
  exact (neg_eq_of_add_eq_zero_right this.symm).symm

/-- The carrier configurations the holder `h` never sees from time `s` on. -/
def Nstat (φ : (T × Z) ≃+ (T × Z)) (h : T × Z →+ R) (s : ℕ) : AddSubgroup (T × Z) where
  carrier := {x | ∀ t, s ≤ t → h ((⇑φ)^[t] x) = 0}
  add_mem' := by
    intro x y hx hy t ht
    rw [iterate_map_add, map_add, hx t ht, hy t ht, add_zero]
  zero_mem' := by
    intro t _; rw [iterate_map_zero, map_zero]
  neg_mem' := by
    intro x hx t ht
    rw [iterate_map_neg, map_neg, hx t ht, neg_zero]

/-- `K_∞`: the media the holder never sees from time `s` on. -/
def Kinf (φ : (T × Z) ≃+ (T × Z)) (h : T × Z →+ R) (s : ℕ) : AddSubgroup Z :=
  (Nstat φ h s).comap (AddMonoidHom.inr T Z)

/-- `K_W` for the window `[s, s + w]`. -/
def Kwin (φ : (T × Z) ≃+ (T × Z)) (h : T × Z →+ R) (s w : ℕ) : AddSubgroup Z where
  carrier := {z | ∀ t, s ≤ t → t ≤ s + w → h ((⇑φ)^[t] (0, z)) = 0}
  add_mem' := by
    intro x y hx hy t h1 h2
    rw [show ((0 : T), x + y) = (0, x) + (0, y) by simp, iterate_map_add, map_add, hx t h1 h2,
      hy t h1 h2, add_zero]
  zero_mem' := by
    intro t _ _; rw [show ((0 : T), (0 : Z)) = 0 from rfl, iterate_map_zero, map_zero]
  neg_mem' := by
    intro x hx t h1 h2
    rw [show ((0 : T), -x) = -(0, x) by simp, iterate_map_neg, map_neg, hx t h1 h2, neg_zero]

theorem Kinf_le_Kwin (φ : (T × Z) ≃+ (T × Z)) (h : T × Z →+ R) (s w : ℕ) :
    Kinf φ h s ≤ Kwin φ h s w := fun z hz t h1 _ => hz t h1

theorem Kwin_anti (φ : (T × Z) ≃+ (T × Z)) (h : T × Z →+ R) (s : ℕ) {w w' : ℕ} (hw : w ≤ w') :
    Kwin φ h s w' ≤ Kwin φ h s w := fun z hz t h1 h2 => hz t h1 (by omega)

/-- Bounded window index is the same as finite index of `K_∞` (each `K_W` of finite index). -/
theorem bounded_index_iff (φ : (T × Z) ≃+ (T × Z)) (h : T × Z →+ R) (s : ℕ)
    (hfin : ∀ w, (Kwin φ h s w).index ≠ 0) :
    (∃ c, ∀ w, (Kwin φ h s w).index ≤ c) ↔ (Kinf φ h s).index ≠ 0 := by
  constructor
  · rintro ⟨c, hc⟩
    have hbdd : BddAbove (Set.range fun w => (Kwin φ h s w).index) :=
      ⟨c, by rintro _ ⟨w, rfl⟩; exact hc w⟩
    obtain ⟨w₀, hw₀'⟩ := Nat.sSup_mem (Set.range_nonempty fun w => (Kwin φ h s w).index) hbdd
    have hw₀ : (Kwin φ h s w₀).index = sSup (Set.range fun w => (Kwin φ h s w).index) := hw₀'
    have hmono : ∀ w, w₀ ≤ w → Kwin φ h s w = Kwin φ h s w₀ := by
      intro w hw
      have hle := Kwin_anti φ h s hw
      have hdvd := AddSubgroup.index_dvd_of_le hle
      have hge : (Kwin φ h s w).index ≤ (Kwin φ h s w₀).index := by
        rw [hw₀]; exact le_csSup hbdd ⟨w, rfl⟩
      have heq : (Kwin φ h s w).index = (Kwin φ h s w₀).index :=
        le_antisymm hge (Nat.le_of_dvd (Nat.pos_of_ne_zero (hfin w)) hdvd)
      have hrel := AddSubgroup.relIndex_mul_index hle
      rw [heq] at hrel
      have h1 : (Kwin φ h s w).relIndex (Kwin φ h s w₀) = 1 := by
        have hp := Nat.pos_of_ne_zero (hfin w₀)
        have : (Kwin φ h s w).relIndex (Kwin φ h s w₀) * (Kwin φ h s w₀).index =
            1 * (Kwin φ h s w₀).index := by rw [hrel, one_mul]
        exact Nat.eq_of_mul_eq_mul_right hp this
      exact le_antisymm hle (AddSubgroup.relIndex_eq_one.1 h1)
    have : Kinf φ h s = Kwin φ h s w₀ := by
      apply le_antisymm (Kinf_le_Kwin φ h s w₀)
      intro z hz t ht
      have := hmono (t - s + w₀) (by omega)
      rw [← this] at hz
      exact hz t ht (by omega)
    rw [this]; exact hfin w₀
  · intro hK
    exact ⟨(Kinf φ h s).index, fun w =>
      Nat.le_of_dvd (Nat.pos_of_ne_zero hK) (AddSubgroup.index_dvd_of_le (Kinf_le_Kwin φ h s w))⟩

theorem Nstat_map_le (φ : (T × Z) ≃+ (T × Z)) (h : T × Z →+ R) (s : ℕ) :
    Nstat φ h s ≤ (Nstat φ h s).comap φ.toAddMonoidHom := by
  intro x hx t ht
  show h ((⇑φ)^[t] (φ x)) = 0
  rw [← Function.iterate_succ_apply]
  exact hx (t + 1) (by omega)

/-- With `K_∞` of finite index and a finite target, the unseen configurations form a finite-index
subgroup that `φ` maps onto itself (a D2 cage). -/
theorem Nstat_cage [Finite T] (φ : (T × Z) ≃+ (T × Z)) (h : T × Z →+ R) (s : ℕ)
    (hK : (Kinf φ h s).index ≠ 0) :
    (Nstat φ h s).index ≠ 0 ∧ (Nstat φ h s).comap φ.toAddMonoidHom = Nstat φ h s := by
  set N := Nstat φ h s
  have hle : (⊥ : AddSubgroup T).prod (Kinf φ h s) ≤ N := by
    rintro ⟨a, z⟩ ⟨ha, hz⟩
    have ha' : a = 0 := ha
    subst ha'
    exact hz
  have hN : N.index ≠ 0 := by
    intro h0
    have hd := AddSubgroup.index_dvd_of_le hle
    rw [h0, zero_dvd_iff, AddSubgroup.index_prod, AddSubgroup.index_bot] at hd
    rcases Nat.mul_eq_zero.1 hd with h1 | h1
    · exact (Nat.card_pos (α := T)).ne' h1
    · exact hK h1
  refine ⟨hN, ?_⟩
  have hl := Nstat_map_le φ h s
  have hidx : (N.comap φ.toAddMonoidHom).index = N.index :=
    AddSubgroup.index_comap_of_surjective N φ.surjective
  have hrel := AddSubgroup.relIndex_mul_index hl
  rw [hidx] at hrel
  have h1 : N.relIndex (N.comap φ.toAddMonoidHom) = 1 := by
    have hp := Nat.pos_of_ne_zero hN
    exact Nat.eq_of_mul_eq_mul_right hp (by rw [hrel, one_mul])
  exact le_antisymm (AddSubgroup.relIndex_eq_one.1 h1) hl

/-- **RC3, additive no-go.** For an additive bijection of any carrier `T × Z` (finite or
infinite), a holder disjoint from a finite nontrivial target (`h (a, 0) = 0`) cannot have both
`K_∞` of finite index (bounded window index, `bounded_index_iff`) and an injective target block
`a ↦ h (φ^t (a, 0))` at every `t ≥ s`. -/
theorem add_no_bounded_eternal [Finite T] [Nontrivial T] (φ : (T × Z) ≃+ (T × Z))
    (h : T × Z →+ R) (s : ℕ) (hdisj : ∀ a : T, h (a, 0) = 0)
    (hK : (Kinf φ h s).index ≠ 0)
    (hA : ∀ t, s ≤ t → Function.Injective fun a : T => h ((⇑φ)^[t] (a, 0))) : False := by
  classical
  set N := Nstat φ h s
  obtain ⟨hN, hinv⟩ := Nstat_cage φ h s hK
  have : N.FiniteIndex := ⟨hN⟩
  -- the induced map on the finite quotient
  set Φ : (T × Z) ⧸ N →+ (T × Z) ⧸ N :=
    QuotientAddGroup.map N N φ.toAddMonoidHom (Nstat_map_le φ h s)
  have hΦ : ∀ x, Φ (QuotientAddGroup.mk x) = QuotientAddGroup.mk (φ x) := fun x => rfl
  have hinj : Function.Injective Φ := by
    rw [injective_iff_map_eq_zero]
    intro q hq
    induction q using QuotientAddGroup.induction_on with
    | H x =>
      rw [hΦ, QuotientAddGroup.eq_zero_iff] at hq
      rw [QuotientAddGroup.eq_zero_iff]
      have : x ∈ N.comap φ.toAddMonoidHom := hq
      rwa [hinv] at this
  have hbij : Function.Bijective Φ := Finite.injective_iff_bijective.1 hinj
  set σ : Equiv.Perm ((T × Z) ⧸ N) := Equiv.ofBijective Φ hbij
  set P := orderOf σ
  have hP : 0 < P := orderOf_pos σ
  have hσ : ∀ k x, (σ ^ k) (QuotientAddGroup.mk x) = QuotientAddGroup.mk ((⇑φ)^[k] x) := by
    intro k
    induction k with
    | zero => intro x; rfl
    | succ k ih =>
      intro x
      rw [pow_succ', Equiv.Perm.mul_apply, ih, Function.iterate_succ_apply']
      rfl
  -- unseen configurations are unseen at time 0 too
  have hN0 : ∀ x ∈ N, h x = 0 := by
    intro x hx
    have hy : ∀ k, ∃ y ∈ N, (⇑φ)^[k] y = x := by
      intro k
      induction k with
      | zero => exact ⟨x, hx, rfl⟩
      | succ k ih =>
        obtain ⟨y, hy, hyx⟩ := ih
        refine ⟨φ.symm y, ?_, ?_⟩
        · have : φ.symm y ∈ N.comap φ.toAddMonoidHom := by
            show φ (φ.symm y) ∈ N; simpa using hy
          rwa [hinv] at this
        · rw [Function.iterate_succ_apply, φ.apply_symm_apply, hyx]
    obtain ⟨y, hy, hyx⟩ := hy s
    rw [← hyx]; exact hy s le_rfl
  -- at the time (s + 1) * P the holder reads what it read at time 0
  obtain ⟨a, b, hab⟩ := exists_pair_ne T
  apply hab
  apply hA ((s + 1) * P) (by nlinarith)
  have hret : ∀ c : T, h ((⇑φ)^[(s + 1) * P] (c, 0)) = 0 := by
    intro c
    have hq : (σ ^ ((s + 1) * P)) (QuotientAddGroup.mk (c, (0 : Z))) =
        QuotientAddGroup.mk (c, (0 : Z)) := by
      rw [mul_comm, pow_mul, pow_orderOf_eq_one, one_pow, Equiv.Perm.one_apply]
    rw [hσ, QuotientAddGroup.eq] at hq
    have h2 := hN0 _ hq
    rw [map_add, map_neg, hdisj c, add_zero, neg_eq_zero] at h2
    exact h2
  simp only
  rw [hret a, hret b]

/-- **RC3, D2 equivalence.** With a finite target, `K_∞` has finite index iff some finite-index
subgroup that `φ` maps onto itself is unseen by the holder from `s` on. -/
theorem Kinf_finite_iff_cage [Finite T] (φ : (T × Z) ≃+ (T × Z)) (h : T × Z →+ R) (s : ℕ) :
    (Kinf φ h s).index ≠ 0 ↔
      ∃ N : AddSubgroup (T × Z), N.index ≠ 0 ∧ N.comap φ.toAddMonoidHom = N ∧
        ∀ x ∈ N, ∀ t, s ≤ t → h ((⇑φ)^[t] x) = 0 := by
  constructor
  · intro hK
    obtain ⟨hN, hinv⟩ := Nstat_cage φ h s hK
    exact ⟨Nstat φ h s, hN, hinv, fun x hx => hx⟩
  · rintro ⟨N, hN, -, hvan⟩
    have hle : N.comap (AddMonoidHom.inr T Z) ≤ Kinf φ h s := fun z hz t ht => hvan _ hz t ht
    have hc : (N.comap (AddMonoidHom.inr T Z)).index ≠ 0 := by
      rw [AddSubgroup.index_comap]
      have : N.FiniteIndex := ⟨hN⟩
      have := AddSubgroup.isFiniteRelIndex_of_finiteIndex (H := N) (K := (AddMonoidHom.inr T Z).range)
      exact AddSubgroup.relIndex_ne_zero
    intro h0
    have := AddSubgroup.index_dvd_of_le hle
    rw [h0, zero_dvd_iff] at this
    exact hc this

end AddNoGo

/-! ### RC2 with slack: a largest compatible set need not be affine -/

section Slack

/-- A vector of `(ZMod 2)^3`. -/
def v3 (a b c : ZMod 2) : Fin 3 → ZMod 2 := fun r => if r = 0 then a else if r = 1 then b else c

/-- A vector of `(ZMod 2)^4`. -/
def v4 (a b c d : ZMod 2) : Fin 4 → ZMod 2 :=
  fun i => if i = 0 then a else if i = 1 then b else if i = 2 then c else d

/-- Target block `A t` (a column of `R = (ZMod 2)^3`). -/
def slA (t : Fin 3) : Fin 3 → ZMod 2 :=
  if t = 0 then v3 1 1 0 else if t = 1 then v3 1 0 1 else v3 0 1 0

/-- Medium block `B t`: `slB t r` is row `r`. -/
def slB (t : Fin 3) (r : Fin 3) : Fin 4 → ZMod 2 :=
  if t = 0 then (if r = 0 then v4 0 0 0 1 else if r = 1 then v4 1 1 1 1 else v4 1 0 1 1)
  else if t = 1 then (if r = 0 then v4 0 1 1 1 else if r = 1 then v4 1 1 1 1 else v4 1 0 1 1)
  else (if r = 0 then v4 1 0 0 1 else if r = 1 then v4 0 0 1 1 else v4 1 0 1 1)

/-- The additive holder `A t a + B t z`, with one target bit, four medium bits and three holder
bits (two bits of slack). -/
def slG (t : Fin 3) (p : ZMod 2 × (Fin 4 → ZMod 2)) : Fin 3 → ZMod 2 :=
  fun r => p.1 * slA t r + ∑ i, slB t r i * p.2 i

/-- Five media, pairwise compatible over the three times. -/
def slS : Finset (Fin 4 → ZMod 2) :=
  {v4 0 0 0 0, v4 1 0 0 0, v4 0 0 1 0, v4 0 1 1 0, v4 0 0 1 1}

theorem slS_card : slS.card = 5 := by decide

theorem slS_compat_dec : ∀ t : Fin 3, ∀ a b : ZMod 2, ∀ z ∈ slS, ∀ z' ∈ slS,
    slG t (a, z) = slG t (b, z') → a = b := by decide

theorem slS_compat : Compat slG Set.univ (slS : Set (Fin 4 → ZMod 2)) :=
  fun t _ a b z hz z' hz' he => slS_compat_dec t a b z hz z' hz' he

/-- The confusable differences `D`; four of them sum to the fifth. -/
def slD : Finset (Fin 4 → ZMod 2) :=
  {v4 1 1 0 0, v4 1 0 0 1, v4 1 1 0 1, v4 0 1 1 1, v4 1 1 1 1}

theorem slD_confuse : ∀ z₀ : Fin 4 → ZMod 2, ∀ d ∈ slD, ∃ t : Fin 3,
    slG t (1, z₀ + d) = slG t (0, z₀) := by decide

theorem slD_sum : v4 1 1 0 0 + v4 1 0 0 1 + (v4 1 1 0 1 + v4 0 1 1 1) = v4 1 1 1 1 := by decide

/-- A compatible coset of a subgroup avoids `D`. -/
theorem slCoset_avoids (H : AddSubgroup (Fin 4 → ZMod 2)) (z₀ : Fin 4 → ZMod 2)
    (hc : Compat slG Set.univ {z | z - z₀ ∈ H}) : ∀ d ∈ slD, d ∉ H := by
  intro d hd hdH
  obtain ⟨t, ht⟩ := slD_confuse z₀ d hd
  have := hc t trivial 1 0 (z₀ + d) (by simpa using hdH) z₀ (by simp) ht
  exact absurd this (by decide)

/-- **RC2, slack.** Every compatible coset of a subgroup (an affine set over `ZMod 2`) has at most
four elements, while `α_W ≥ 5`: no affine set attains `α_W`. -/
theorem slack_not_affine :
    (∀ (H : AddSubgroup (Fin 4 → ZMod 2)) (z₀ : Fin 4 → ZMod 2),
      Compat slG Set.univ {z | z - z₀ ∈ H} → Nat.card H ≤ 4) ∧
      5 ≤ alphaW slG Set.univ := by
  refine ⟨fun H z₀ hc => ?_, slS_card ▸ card_le_alphaW slG Set.univ slS slS_compat⟩
  have hav := slCoset_avoids H z₀ hc
  have hdvd : Nat.card H ∣ 16 := by
    have := AddSubgroup.card_addSubgroup_dvd_card H
    simpa using this
  by_contra hlt
  have hlt' : 4 < Nat.card H := not_le.1 hlt
  have h8 : 8 ≤ Nat.card H := by
    have h16 : Nat.card H ≤ 16 := Nat.le_of_dvd (by norm_num) hdvd
    interval_cases hc : Nat.card H <;> simp_all
  have hidx := AddSubgroup.card_mul_index H
  have hG : Nat.card (Fin 4 → ZMod 2) = 16 := by simp
  rw [hG] at hidx
  have hpos : 0 < H.index := by
    rcases Nat.eq_zero_or_pos H.index with h0 | h0
    · rw [h0] at hidx; omega
    · exact h0
  have hle2 : H.index ≤ 2 := by
    by_contra h3
    have h3 : 3 ≤ H.index := by omega
    have : Nat.card H * 3 ≤ 16 := by
      calc Nat.card H * 3 ≤ Nat.card H * H.index := Nat.mul_le_mul_left _ h3
        _ = 16 := hidx
    omega
  have m1 : v4 1 1 0 0 ∈ slD := by decide
  have m2 : v4 1 0 0 1 ∈ slD := by decide
  have m3 : v4 1 1 0 1 ∈ slD := by decide
  have m4 : v4 0 1 1 1 ∈ slD := by decide
  have m5 : v4 1 1 1 1 ∈ slD := by decide
  rcases (show H.index = 1 ∨ H.index = 2 by omega) with h1 | h2
  · rw [AddSubgroup.index_eq_one] at h1
    exact hav _ m1 (h1 ▸ AddSubgroup.mem_top _)
  · have s12 := (AddSubgroup.add_mem_iff_of_index_two h2).2
      (iff_of_false (hav _ m1) (hav _ m2))
    have s34 := (AddSubgroup.add_mem_iff_of_index_two h2).2
      (iff_of_false (hav _ m3) (hav _ m4))
    have := H.add_mem s12 s34
    rw [slD_sum] at this
    exact hav _ m5 this

end Slack

/-! ### RC4, the line: the selected update's local formula on `ℤ` -/

section Line

variable {Q : Type*} [AddCommGroup Q]

/-- The second-order update on the line, slot convention `(previous, current)`; the same local
formula as `ring_leap_apply` (ObsFoundRecord, on `main`) with `ℤ` in place of `ZMod L`. -/
def lineStep (x : ℤ → Q × Q) : ℤ → Q × Q :=
  fun k => ((x k).2, (x (k + 1)).2 + (x (k - 1)).2 - (x k).1)

/-- The line update as an additive map. -/
def lineHom : (ℤ → Q × Q) →+ (ℤ → Q × Q) where
  toFun := lineStep
  map_zero' := by funext k; simp [lineStep]
  map_add' := by
    intro x y; funext k
    simp only [lineStep, Pi.add_apply, Prod.fst_add, Prod.snd_add, Prod.mk_add_mk]
    congr 1; abel

theorem lineHom_iterate (t : ℕ) (x : ℤ → Q × Q) : (⇑(lineHom (Q := Q)))^[t] x = lineStep^[t] x := rfl

/-- Right cone: a configuration vanishing below site `m` is still invisible at `k` after `t`
steps when `k + t < m`. -/
theorem line_cone_right (m : ℤ) (y : ℤ → Q × Q) (hy : ∀ j, j < m → y j = 0) :
    ∀ t : ℕ, ∀ k : ℤ, k + t < m → lineStep^[t] y k = 0 := by
  intro t
  induction t with
  | zero => intro k hk; simpa using hy k (by simpa using hk)
  | succ t ih =>
    intro k hk
    rw [Function.iterate_succ_apply']
    have h0 := ih k (by push_cast at hk; omega)
    have h1 := ih (k + 1) (by push_cast at hk; omega)
    have h2 := ih (k - 1) (by push_cast at hk; omega)
    simp [lineStep, h0, h1, h2]

/-- Left cone, the mirror statement. -/
theorem line_cone_left (m : ℤ) (y : ℤ → Q × Q) (hy : ∀ j, m < j → y j = 0) :
    ∀ t : ℕ, ∀ k : ℤ, m < k - t → lineStep^[t] y k = 0 := by
  intro t
  induction t with
  | zero => intro k hk; simpa using hy k (by simpa using hk)
  | succ t ih =>
    intro k hk
    rw [Function.iterate_succ_apply']
    have h0 := ih k (by push_cast at hk; omega)
    have h1 := ih (k + 1) (by push_cast at hk; omega)
    have h2 := ih (k - 1) (by push_cast at hk; omega)
    simp [lineStep, h0, h1, h2]

/-- A single current-slot value `v` at site `m`. -/
def spike (m : ℤ) (v : Q) : ℤ → Q × Q := fun j => if j = m then (0, v) else 0

/-- Right edge: the spike at `m` reaches site `m - t` at time `t` with coefficient one. -/
theorem line_edge_right (m : ℤ) (v : Q) (t : ℕ) : (lineStep^[t] (spike m v) (m - t)).2 = v := by
  have hz : ∀ j, j < m → spike m v j = 0 := fun j hj => by simp [spike, show j ≠ m by omega]
  induction t with
  | zero => simp [spike]
  | succ t ih =>
    rw [Function.iterate_succ_apply']
    have e1 : (m - ((t + 1 : ℕ) : ℤ)) + 1 = m - t := by push_cast; ring
    have h2 := line_cone_right m (spike m v) hz t (m - ((t + 1 : ℕ) : ℤ) - 1) (by push_cast; omega)
    have h0 := line_cone_right m (spike m v) hz t (m - ((t + 1 : ℕ) : ℤ)) (by push_cast; omega)
    simp only [lineStep]
    rw [e1, ih, h2, h0]
    simp

/-- Left edge, the mirror statement. -/
theorem line_edge_left (m : ℤ) (v : Q) (t : ℕ) : (lineStep^[t] (spike m v) (m + t)).2 = v := by
  have hz : ∀ j, m < j → spike m v j = 0 := fun j hj => by simp [spike, show j ≠ m by omega]
  induction t with
  | zero => simp [spike]
  | succ t ih =>
    rw [Function.iterate_succ_apply']
    have e1 : (m + ((t + 1 : ℕ) : ℤ)) - 1 = m + t := by push_cast; ring
    have h2 := line_cone_left m (spike m v) hz t (m + ((t + 1 : ℕ) : ℤ) + 1) (by push_cast; omega)
    have h0 := line_cone_left m (spike m v) hz t (m + ((t + 1 : ℕ) : ℤ)) (by push_cast; omega)
    simp only [lineStep]
    rw [e1, ih, h2, h0]
    simp

/-- Medium coordinates: the configuration with the target sites `Ts` cleared. -/
def mask (Ts : Finset ℤ) : (ℤ → Q × Q) →+ (ℤ → Q × Q) where
  toFun z := fun j => if j ∈ Ts then 0 else z j
  map_zero' := by funext j; simp
  map_add' := by intro x y; funext j; by_cases h : j ∈ Ts <;> simp [h]

theorem mask_spike (Ts : Finset ℤ) (m : ℤ) (hm : m ∉ Ts) (v : Q) : mask Ts (spike m v) = spike m v := by
  funext j
  show (if j ∈ Ts then 0 else spike m v j) = spike m v j
  by_cases h : j ∈ Ts
  · rw [if_pos h]; simp [spike, show j ≠ m by rintro rfl; exact hm h]
  · rw [if_neg h]

theorem line_iterate_add (u : ℕ) (x y : ℤ → Q × Q) :
    lineStep^[u] (x + y) = lineStep^[u] x + lineStep^[u] y := by
  induction u generalizing x y with
  | zero => rfl
  | succ u ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', Function.iterate_succ_apply', ih]
    exact lineHom.map_add _ _

theorem line_iterate_zero (u : ℕ) : lineStep^[u] (0 : ℤ → Q × Q) = 0 := by
  induction u with
  | zero => rfl
  | succ u ih => rw [Function.iterate_succ_apply', ih]; exact lineHom.map_zero

/-- The medium row: the current slot at site `k` after `u` steps, as a function of the medium. -/
def row (Ts : Finset ℤ) (k : ℤ) (u : ℕ) : (ℤ → Q × Q) →+ Q where
  toFun z := (lineStep^[u] (mask Ts z) k).2
  map_zero' := by simp [line_iterate_zero]
  map_add' := by intro x y; simp [line_iterate_add]

theorem row_apply (Ts : Finset ℤ) (k : ℤ) (u : ℕ) (z : ℤ → Q × Q) :
    row Ts k u z = (lineStep^[u] (mask Ts z) k).2 := rfl

/-- Triangular surjectivity: rows each with a private direction invisible to all earlier rows. -/
theorem tri_surj {M : Type*} [AddCommGroup M] (n : ℕ) (f : ℕ → M →+ Q) (ε : ℕ → Q → M)
    (hself : ∀ i < n, ∀ v, f i (ε i v) = v) (hearly : ∀ i < n, ∀ j < i, ∀ v, f j (ε i v) = 0) :
    ∀ c : ℕ → Q, ∃ z : M, ∀ i < n, f i z = c i := by
  intro c
  induction n with
  | zero => exact ⟨0, fun i hi => absurd hi (Nat.not_lt_zero _)⟩
  | succ n ih =>
    obtain ⟨z, hz⟩ := ih (fun i hi v => hself i (by omega) v)
      (fun i hi j hj v => hearly i (by omega) j hj v)
    refine ⟨z + ε n (c n - f n z), fun i hi => ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.1 hi with h | rfl
    · rw [map_add, hz i h, hearly n (by omega) i h _, add_zero]
    · rw [map_add, hself i (by omega)]; abel

/-- **RC4, line, rows.** On the line, the current-slot rows of the holder site `k` at the times
`u₀, …, u₀ + n − 1` are jointly surjective on the medium when every site `k + u` reached by their
right edges is a medium site. -/
theorem line_rows_surj (Ts : Finset ℤ) (k : ℤ) (u₀ n : ℕ)
    (hfresh : ∀ i < n, k + ((u₀ + i : ℕ) : ℤ) ∉ Ts) :
    ∀ c : ℕ → Q, ∃ z : ℤ → Q × Q, ∀ i < n, row Ts k (u₀ + i) z = c i := by
  refine tri_surj (Q := Q) (M := ℤ → Q × Q) n (fun i => row Ts k (u₀ + i)) (fun i v => spike (k + ((u₀ + i : ℕ) : ℤ)) v)
    (fun i hi v => ?_) (fun i hi j hj v => ?_)
  · show row Ts k (u₀ + i) (spike _ v) = v
    rw [row_apply, mask_spike Ts _ (hfresh i hi)]
    have := line_edge_right (Q := Q) (k + ((u₀ + i : ℕ) : ℤ)) v (u₀ + i)
    rwa [show k + ((u₀ + i : ℕ) : ℤ) - ((u₀ + i : ℕ) : ℤ) = k by ring] at this
  · show row Ts k (u₀ + j) (spike _ v) = 0
    rw [row_apply, mask_spike Ts _ (hfresh i hi)]
    have hz : ∀ x, x < k + ((u₀ + i : ℕ) : ℤ) → spike (k + ((u₀ + i : ℕ) : ℤ)) v x = 0 := by
      intro x hx; simp only [spike]; rw [if_neg (by omega)]
    rw [line_cone_right _ _ hz (u₀ + j) k (by push_cast; omega)]
    rfl


/-- Two-sided cone: the reading at `k` after `t` steps depends only on the sites of
`[k − t, k + t]`. -/
theorem line_box (t : ℕ) (k : ℤ) (z z' : ℤ → Q × Q)
    (h : ∀ j, k - t ≤ j → j ≤ k + t → z j = z' j) : lineStep^[t] z k = lineStep^[t] z' k := by
  classical
  set dr : ℤ → Q × Q := fun j => if k + t < j then z j - z' j else 0
  set dl : ℤ → Q × Q := fun j => if k + t < j then 0 else z j - z' j
  have hsplit : z = z' + dr + dl := by
    funext j; simp only [dr, dl, Pi.add_apply]; split_ifs <;> abel
  have hr : lineStep^[t] dr k = 0 :=
    line_cone_right (k + t + 1) dr (fun j hj => by simp only [dr]; rw [if_neg (by omega)]) t k
      (by omega)
  have hl : lineStep^[t] dl k = 0 :=
    line_cone_left (k - t - 1) dl (fun j hj => by
      simp only [dl]; split_ifs with h1
      · rfl
      · rw [h j (by omega) (by omega), sub_self]) t k (by omega)
  rw [hsplit, line_iterate_add, line_iterate_add, Pi.add_apply, Pi.add_apply, hr, hl, add_zero,
    add_zero]

/-- The stacked medium map of the current-slot rows at times `u₀, …, u₀ + n − 1`. -/
def rows (Ts : Finset ℤ) (k : ℤ) (u₀ n : ℕ) : (ℤ → Q × Q) →+ (Fin n → Q) :=
  AddMonoidHom.pi fun i : Fin n => row Ts k (u₀ + i)

theorem index_ker_of_surj {M : Type*} [AddCommGroup M] [Finite Q] {n : ℕ} (ρ : M →+ (Fin n → Q))
    (hρ : Function.Surjective ρ) : ρ.ker.index = Nat.card Q ^ n := by
  rw [AddSubgroup.index_ker, AddMonoidHom.range_eq_top.2 hρ]
  rw [Nat.card_congr (AddSubgroup.topEquiv.toEquiv), Nat.card_fun, Nat.card_fin]

theorem rows_surj_of (Ts : Finset ℤ) (k : ℤ) (u₀ n : ℕ)
    (h : ∀ c : ℕ → Q, ∃ z : ℤ → Q × Q, ∀ i < n, row Ts k (u₀ + i) z = c i) :
    Function.Surjective (rows (Q := Q) Ts k u₀ n) := by
  intro c
  obtain ⟨z, hz⟩ := h (fun i => if hi : i < n then c ⟨i, hi⟩ else 0)
  refine ⟨z, funext fun i => ?_⟩
  have := hz i i.2
  simpa [rows] using this

/-- **RC4, line, RUN (lower bound).** Any holder whose readings over the window determine the
current slot of one site `k` at `n` consecutive times `u₀, …` (each right-edge site `k + u` a
medium site) leaves invisible a subgroup `K` of the medium of index at least `|Q| ^ n`: with no
slack, by RC2 and the cone (`line_box`), the departure over a window of `n` times is at least
`n log |Q|`. -/
theorem line_run [Finite Q] (Ts : Finset ℤ) (k : ℤ) (u₀ n : ℕ)
    (hfresh : ∀ i < n, k + ((u₀ + i : ℕ) : ℤ) ∉ Ts) (K : AddSubgroup (ℤ → Q × Q))
    (hK : K ≤ (rows (Q := Q) Ts k u₀ n).ker) (hfin : K.index ≠ 0) :
    Nat.card Q ^ n ≤ K.index := by
  have hs := rows_surj_of (Q := Q) Ts k u₀ n (line_rows_surj Ts k u₀ n hfresh)
  rw [← index_ker_of_surj _ hs]
  exact Nat.le_of_dvd (Nat.pos_of_ne_zero hfin) (AddSubgroup.index_dvd_of_le hK)

/-- The previous slot after `t + 1` steps is the current slot after `t`. -/
theorem line_prev (t : ℕ) (x : ℤ → Q × Q) (k : ℤ) :
    (lineStep^[t + 1] x k).1 = (lineStep^[t] x k).2 := by
  rw [Function.iterate_succ_apply']; rfl

/-- `K_W` of a one-site holder (both slots of site `k`) over the window `[u₀ + 1, u₀ + 1 + w]`. -/
def Kpair (Ts : Finset ℤ) (k : ℤ) (u₀ w : ℕ) : AddSubgroup (ℤ → Q × Q) where
  carrier := {z | ∀ t : ℕ, u₀ + 1 ≤ t → t ≤ u₀ + 1 + w → lineStep^[t] (mask Ts z) k = 0}
  add_mem' := by
    intro x y hx hy t h1 h2
    rw [map_add, line_iterate_add, Pi.add_apply, hx t h1 h2, hy t h1 h2, add_zero]
  zero_mem' := by intro t _ _; rw [map_zero, line_iterate_zero]; rfl
  neg_mem' := by
    intro x hx t h1 h2
    have := line_iterate_add (Q := Q) t (mask Ts x) (mask Ts (-x))
    rw [← map_add, add_neg_cancel, map_zero, line_iterate_zero] at this
    have h3 := congrFun this k
    rw [Pi.add_apply, Pi.zero_apply, hx t h1 h2, zero_add] at h3
    exact h3.symm

theorem Kpair_eq_ker (Ts : Finset ℤ) (k : ℤ) (u₀ w : ℕ) :
    Kpair (Q := Q) Ts k u₀ w = (rows (Q := Q) Ts k u₀ (w + 2)).ker := by
  ext z
  simp only [Kpair, AddSubgroup.mem_mk, AddMonoidHom.mem_ker]
  constructor
  · intro h
    funext i
    show row Ts k (u₀ + i) z = 0
    rw [row_apply]
    rcases Nat.eq_zero_or_pos (i : ℕ) with hi | hi
    · rw [hi, add_zero, ← line_prev, h (u₀ + 1) le_rfl (by omega)]; rfl
    · rw [h (u₀ + i) (by omega) (by have := i.2; omega)]; rfl
  · intro h t h1 h2
    have hr : ∀ i : Fin (w + 2), (lineStep^[u₀ + i] (mask Ts z) k).2 = 0 := fun i => by
      have := congrFun h i
      simpa [rows, row_apply] using this
    obtain ⟨t', rfl⟩ : ∃ t', t = t' + 1 := ⟨t - 1, by omega⟩
    refine Prod.ext ?_ ?_
    · rw [line_prev]
      have := hr ⟨t' - u₀, by omega⟩
      simpa [show u₀ + (t' - u₀) = t' by omega] using this
    · have := hr ⟨t' + 1 - u₀, by omega⟩
      simpa [show u₀ + (t' + 1 - u₀) = t' + 1 by omega] using this

/-- **RC4, line, exact.** One-site holder `k` (both slots), target sites `Ts`, window
`[u₀ + 1, u₀ + 1 + w]`: when the left-edge site `k − u₀` and the right-edge sites `k + u`,
`u ∈ [u₀ + 1, u₀ + 1 + w]`, are medium sites, `K_W` has index exactly `|Q| ^ (|W| + 1)`. -/
theorem line_pair_exact [Finite Q] (Ts : Finset ℤ) (k : ℤ) (u₀ w : ℕ) (hleft : k - u₀ ∉ Ts)
    (hright : ∀ i, 1 ≤ i → i < w + 2 → k + ((u₀ + i : ℕ) : ℤ) ∉ Ts) :
    (Kpair (Q := Q) Ts k u₀ w).index = Nat.card Q ^ (w + 2) := by
  rw [Kpair_eq_ker]
  apply index_ker_of_surj
  apply rows_surj_of
  refine tri_surj (Q := Q) (M := ℤ → Q × Q) (w + 2) (fun i => row Ts k (u₀ + i))
    (fun i v => if i = 0 then spike (k - u₀) v else spike (k + ((u₀ + i : ℕ) : ℤ)) v)
    (fun i hi v => ?_) (fun i hi j hj v => ?_)
  · show row Ts k (u₀ + i) (if i = 0 then _ else _) = v
    rcases Nat.eq_zero_or_pos i with rfl | hi0
    · rw [if_pos rfl, row_apply, mask_spike Ts _ hleft, add_zero]
      have := line_edge_left (Q := Q) (k - u₀) v u₀
      rwa [show k - (u₀ : ℤ) + u₀ = k by ring] at this
    · rw [if_neg (by omega), row_apply, mask_spike Ts _ (hright i hi0 hi)]
      have := line_edge_right (Q := Q) (k + ((u₀ + i : ℕ) : ℤ)) v (u₀ + i)
      rwa [show k + ((u₀ + i : ℕ) : ℤ) - ((u₀ + i : ℕ) : ℤ) = k by ring] at this
  · show row Ts k (u₀ + j) (if i = 0 then _ else _) = 0
    rw [if_neg (by omega), row_apply, mask_spike Ts _ (hright i (by omega) hi)]
    have hz : ∀ x, x < k + ((u₀ + i : ℕ) : ℤ) → spike (k + ((u₀ + i : ℕ) : ℤ)) v x = 0 := by
      intro x hx; simp only [spike]; rw [if_neg (by omega)]
    rw [line_cone_right _ _ hz (u₀ + j) k (by push_cast; omega)]
    rfl

end Line

/-! ### Countercontrols for the additive no-go: each hypothesis is needed -/

section NoGoCounter

/-- Without disjointness (the holder is the target), retention is free for ever:
`K_∞ = ⊤` and every target block is injective. -/
theorem cc_nogo_holder_is_target :
    (Kinf (AddEquiv.refl (ZMod 2 × ZMod 2)) (AddMonoidHom.fst (ZMod 2) (ZMod 2)) 0).index = 1 ∧
      ∀ t, Function.Injective fun a : ZMod 2 =>
        AddMonoidHom.fst (ZMod 2) (ZMod 2) ((⇑(AddEquiv.refl (ZMod 2 × ZMod 2)))^[t] (a, 0)) := by
  have hit : ∀ t (x : ZMod 2 × ZMod 2), (⇑(AddEquiv.refl (ZMod 2 × ZMod 2)))^[t] x = x := by
    intro t x
    induction t with
    | zero => rfl
    | succ t ih => rw [Function.iterate_succ_apply', ih]; rfl
  refine ⟨?_, fun t a b he => by simpa [hit] using he⟩
  rw [AddSubgroup.index_eq_one, eq_top_iff]
  intro z _ t _
  rw [hit]; rfl

/-- Without bijectivity, the copy map `(a, z) ↦ (a, a)` read at `z` keeps an exact record of the
target from `t = 1` on, the holder disjoint from the target and nothing of the medium seen. -/
theorem cc_nogo_copy :
    let c : ZMod 2 × ZMod 2 → ZMod 2 × ZMod 2 := fun p => (p.1, p.1)
    (∀ a : ZMod 2, (a, (0 : ZMod 2)).2 = 0) ∧
      ∀ t, 1 ≤ t → ∀ a z : ZMod 2, (c^[t] (a, z)).2 = a := by
  intro c
  refine ⟨fun _ => rfl, fun t ht a z => ?_⟩
  obtain ⟨n, rfl⟩ : ∃ n, t = n + 1 := ⟨t - 1, by omega⟩
  have : ∀ n, c^[n + 1] (a, z) = (a, a) := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih => rw [Function.iterate_succ_apply', ih]
  rw [this]

end NoGoCounter

/-! ### Control K-HT in kernel form: the half-turn makes a single access free -/

section RingHalfTurn

open ObsFound OIBridge.SecondOrderCircuit

/-- A holder from which a fixed decoder reads the target over `W` makes every medium compatible. -/
theorem alphaW_eq_card_of_reads {ι T Z R : Type*} [Fintype Z] [DecidableEq Z] (g : ι → T × Z → R)
    (W : Set ι) (e : R → T) (h : ∀ t ∈ W, ∀ a z, e (g t (a, z)) = a) :
    alphaW g W = Fintype.card Z := by
  apply le_antisymm
  · obtain ⟨S, -, he⟩ := exists_card_eq_alphaW g W
    rw [← he]; exact Finset.card_le_univ S
  · have := card_le_alphaW g W Finset.univ (fun t ht a b z _ z' _ hg => by
      rw [← h t ht a z, ← h t ht b z', hg])
    simpa using this

/-- K-HT, first half, for every even `L` and odd `q`: one-site holder `i`, target `i + L/2`
(the target's slot in the medium is a dummy the update overwrites), single access at `qL/2`:
`α = |Z|`, departure `0`. -/
theorem ring_half_turn_free (L q : ℕ) [NeZero L] [NeZero q] (hL : Even L) (hq : Odd q)
    (i : Fin 1 → ZMod L) :
    alphaW (fun (t : ℕ) (p : (ZMod q × ZMod q) × ((Fin 1 → ZMod L) → ZMod q × ZMod q)) =>
      (leap ⇑(waveHom 1 L q 1))^[t] (Function.update p.2 (i + fun _ => ((L / 2 : ℕ) : ZMod L)) p.1) i)
      {q * L / 2} = Fintype.card ((Fin 1 → ZMod L) → ZMod q × ZMod q) := by
  apply alphaW_eq_card_of_reads _ _ id
  intro t ht a z
  rw [Set.mem_singleton_iff.1 ht, ring_half_turn L q hL hq]
  simp

end RingHalfTurn

end RetCost

/-! ### Axiom audit -/

#print axioms RetCost.retains_iff_compat
#print axioms RetCost.retains_iff_holdsRecord
#print axioms RetCost.compat_mono
#print axioms RetCost.compat_singleton
#print axioms RetCost.card_le_alphaW
#print axioms RetCost.exists_card_eq_alphaW
#print axioms RetCost.alphaW_anti
#print axioms RetCost.alphaW_pos_iff
#print axioms RetCost.mem_supp
#print axioms RetCost.supp_nonempty
#print axioms RetCost.cost_lower
#print axioms RetCost.cost_attained
#print axioms RetCost.no_law_of_not_feasible
#print axioms RetCost.cost_le_cone
#print axioms RetCost.mem_classOf
#print axioms RetCost.compat_noslack
#print axioms RetCost.alphaW_noslack
#print axioms RetCost.mem_KW
#print axioms RetCost.lin_inj_iff
#print axioms RetCost.lin_class_iff
#print axioms RetCost.card_classOf_lin
#print axioms RetCost.lin_alphaW
#print axioms RetCost.lin_alphaW_zero
#print axioms RetCost.lin_rank
#print axioms RetCost.KW_eq_ker
#print axioms RetCost.control_K_ID
#print axioms RetCost.permCage_iterate
#print axioms RetCost.permCage_return
#print axioms RetCost.permCage_no_record
#print axioms RetCost.identity_cage_no_record
#print axioms RetCost.iterate_map_add
#print axioms RetCost.iterate_map_zero
#print axioms RetCost.iterate_map_neg
#print axioms RetCost.Kinf_le_Kwin
#print axioms RetCost.Kwin_anti
#print axioms RetCost.bounded_index_iff
#print axioms RetCost.Nstat_map_le
#print axioms RetCost.Nstat_cage
#print axioms RetCost.add_no_bounded_eternal
#print axioms RetCost.Kinf_finite_iff_cage
#print axioms RetCost.slS_card
#print axioms RetCost.slS_compat_dec
#print axioms RetCost.slS_compat
#print axioms RetCost.slD_confuse
#print axioms RetCost.slD_sum
#print axioms RetCost.slCoset_avoids
#print axioms RetCost.slack_not_affine
#print axioms RetCost.lineHom_iterate
#print axioms RetCost.line_cone_right
#print axioms RetCost.line_cone_left
#print axioms RetCost.line_edge_right
#print axioms RetCost.line_edge_left
#print axioms RetCost.mask_spike
#print axioms RetCost.line_iterate_add
#print axioms RetCost.line_iterate_zero
#print axioms RetCost.row_apply
#print axioms RetCost.tri_surj
#print axioms RetCost.line_rows_surj
#print axioms RetCost.line_box
#print axioms RetCost.index_ker_of_surj
#print axioms RetCost.rows_surj_of
#print axioms RetCost.line_run
#print axioms RetCost.line_prev
#print axioms RetCost.Kpair_eq_ker
#print axioms RetCost.line_pair_exact
#print axioms RetCost.cc_nogo_holder_is_target
#print axioms RetCost.cc_nogo_copy
#print axioms RetCost.alphaW_eq_card_of_reads
#print axioms RetCost.ring_half_turn_free
