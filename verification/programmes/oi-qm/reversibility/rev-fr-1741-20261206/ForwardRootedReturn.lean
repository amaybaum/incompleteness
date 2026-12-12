import OIBridge.CausalReadback
import OIBridge.RecurrenceHorizon
import OIBridge.RootedRecurrenceBridge
import OIBridge.RootedClassification
import OIBridge.RootedClassificationAllTime

/-!
# Forward rooted return (#1741)

Setting: finite `V`, `H`, a deterministic update `step : V × H → V × H` that is a function, not
necessarily a bijection, and one hidden prior common to every visible root. The rooted maps are
those of `CausalReadback.rootedMap` with the update read as a function; for a `RootedRealization`
the two agree definitionally (`forwardRootedMap_toForward`).

Conditions, named theorem hypotheses and not premises of the framework:
* W2 on the prepared support, `ReturnsOnSupport`: every state `(a, h)` with `0 < prior h` lies on a
  cycle of `step`.
* W4: `forwardRootedMap R n = 1` for some `n ≥ 1`.

Contents.
* FR-1, `fr1_support_return`: W2 on the prepared support gives `Γ_L = 1` and `Γ_(t+L) = Γ_t` for
  all `t`, where `L = supportReturnTime R` is the least common multiple of the minimal periods of
  the prepared states. `forwardRootedMap_eq_one_of_support_return` generalizes
  `rootedMap_eq_one_of_iterate_return` from returns of every state to returns of the prepared
  states. `forwardReturnRealizable_iff_pper`: the rooted families of realizations satisfying W2 on
  the prepared support are exactly the `PPer` families, hence exactly the families of bijective
  realizations (`forwardReturnRealizable_iff_finiteRootedRealizable`).
* FR-2, `fr2_separations`: W4 does not imply periodicity (control C4), and W2 on the prepared
  support is not necessary for periodicity (control C2).
* FR-3, `fr3_full_support`: with a prior of full support, W2 on the prepared support holds iff the
  update is bijective.
* Controls C1–C4 on two- and three-state carriers: `c1_no_return`, `c2_collapse`,
  `c3_support_return_not_bijective`, `c4_return_not_periodic`.

Scope: finite carriers and rooted preparations only. Nothing here concerns infinite carriers, the
full-carrier results that use bijectivity on all of `V × H`, or the physical standing of W2 or W4.
-/

namespace OIBridge
namespace ForwardRootedReturn

open Finset Matrix CausalReadback RootedClassification

universe u

/-! ### The forward rooted layer -/

section Layer

/-- A finite rooted realization whose update is a function on `V × H`, with one hidden prior
common to every visible root. -/
structure ForwardRootedRealization (V H : Type*) [Fintype H] where
  /-- The deterministic update, not assumed injective. -/
  step : V × H → V × H
  /-- The hidden prior, shared by every root. -/
  prior : H → ℝ
  /-- The prior is nonnegative. -/
  prior_nonneg : ∀ h, 0 ≤ prior h
  /-- The prior is normalized. -/
  prior_sum : ∑ h, prior h = 1

variable {V H : Type*} [DecidableEq V] [Fintype H]

/-- The rooted visible map at time `t` of a forward realization. -/
noncomputable def forwardRootedMap (R : ForwardRootedRealization V H) (t : ℕ) : Matrix V V ℝ :=
  fun a j => ∑ h : H, if (R.step^[t] (a, h)).1 = j then R.prior h else 0

/-- A bijective rooted realization read as a forward one. -/
def _root_.OIBridge.CausalReadback.RootedRealization.toForward (R : RootedRealization V H) :
    ForwardRootedRealization V H :=
  ⟨R.step, R.prior, R.prior_nonneg, R.prior_sum⟩

/-- The forward rooted maps of a bijective realization are its rooted maps. -/
theorem forwardRootedMap_toForward (R : RootedRealization V H) :
    forwardRootedMap R.toForward = rootedMap R := rfl

/-- W2 on the prepared support: every prepared state lies on a cycle of the update. -/
def ReturnsOnSupport (R : ForwardRootedRealization V H) : Prop :=
  ∀ a : V, ∀ h : H, 0 < R.prior h → ∃ n : ℕ, 0 < n ∧ R.step^[n] (a, h) = (a, h)

/-- The forward rooted maps are row-stochastic. -/
theorem forwardRootedMap_isRowStochastic [Fintype V] (R : ForwardRootedRealization V H) (t : ℕ) :
    IsRowStochastic (forwardRootedMap R t) := by
  refine ⟨fun a j => ?_, fun a => ?_⟩
  · refine Finset.sum_nonneg fun h _ => ?_
    split
    · exact R.prior_nonneg h
    · exact le_refl 0
  · show (∑ j : V, ∑ h : H, if (R.step^[t] (a, h)).1 = j then R.prior h else 0) = 1
    rw [Finset.sum_comm]
    simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true]
    exact R.prior_sum

/-- **Return on the prepared support gives the rooted identity.** A common return time `n` of the
prepared states, with no condition on the unprepared ones, gives `Γ_n = 1`. -/
theorem forwardRootedMap_eq_one_of_support_return (R : ForwardRootedRealization V H) (n : ℕ)
    (hret : ∀ a : V, ∀ h : H, 0 < R.prior h → R.step^[n] (a, h) = (a, h)) :
    forwardRootedMap R n = 1 := by
  ext a j
  have hterm : ∀ h : H, (if (R.step^[n] (a, h)).1 = j then R.prior h else 0) =
      (if a = j then R.prior h else 0) := by
    intro h
    rcases (R.prior_nonneg h).lt_or_eq with hp | hp
    · rw [hret a h hp]
    · rw [← hp]
      split_ifs <;> rfl
  show (∑ h : H, if (R.step^[n] (a, h)).1 = j then R.prior h else 0) = (1 : Matrix V V ℝ) a j
  rw [Finset.sum_congr rfl fun h _ => hterm h]
  by_cases haj : a = j
  · subst haj
    simp [R.prior_sum]
  · simp [haj]

/-- The root time is the identity. -/
theorem forwardRootedMap_zero (R : ForwardRootedRealization V H) : forwardRootedMap R 0 = 1 :=
  forwardRootedMap_eq_one_of_support_return R 0 fun _ _ _ => rfl

/-- **A common return time on the prepared support is a period of the rooted family.** -/
theorem forwardRootedMap_add_of_support_return (R : ForwardRootedRealization V H) (n : ℕ)
    (hret : ∀ a : V, ∀ h : H, 0 < R.prior h → R.step^[n] (a, h) = (a, h)) (t : ℕ) :
    forwardRootedMap R (t + n) = forwardRootedMap R t := by
  ext a j
  show (∑ h : H, if (R.step^[t + n] (a, h)).1 = j then R.prior h else 0) =
    ∑ h : H, if (R.step^[t] (a, h)).1 = j then R.prior h else 0
  refine Finset.sum_congr rfl fun h _ => ?_
  rcases (R.prior_nonneg h).lt_or_eq with hp | hp
  · rw [Function.iterate_add_apply, hret a h hp]
  · rw [← hp]
    split_ifs <;> rfl

/-- The existing bijective statement `rootedMap_eq_one_of_iterate_return` as a special case. -/
theorem rootedMap_eq_one_of_iterate_return' (R : RootedRealization V H) (n : ℕ)
    (hreturn : ∀ s : V × H, ((R.step : V × H → V × H)^[n]) s = s) :
    rootedMap R n = 1 := by
  rw [← forwardRootedMap_toForward]
  exact forwardRootedMap_eq_one_of_support_return R.toForward n fun a h _ => hreturn (a, h)

/-- The least common multiple of the minimal periods of the prepared states. -/
noncomputable def supportReturnTime [Fintype V] (R : ForwardRootedRealization V H) : ℕ :=
  (Finset.univ.filter (fun z : V × H => 0 < R.prior z.2)).lcm
    (fun z => Function.minimalPeriod R.step z)

/-- **FR-1.** W2 on the prepared support: the least common multiple `L` of the prepared cycle
lengths is positive, every prepared state returns at `L`, `Γ_L = 1`, and `Γ_(t+L) = Γ_t` for every
`t`. -/
theorem fr1_support_return [Fintype V] (R : ForwardRootedRealization V H)
    (hW2 : ReturnsOnSupport R) :
    0 < supportReturnTime R ∧
      (∀ a : V, ∀ h : H, 0 < R.prior h → R.step^[supportReturnTime R] (a, h) = (a, h)) ∧
      forwardRootedMap R (supportReturnTime R) = 1 ∧
      ∀ t : ℕ, forwardRootedMap R (t + supportReturnTime R) = forwardRootedMap R t := by
  set S := Finset.univ.filter (fun z : V × H => 0 < R.prior z.2) with hS
  have hmem : ∀ z ∈ S, z ∈ Function.periodicPts R.step := by
    intro z hz
    have hp : 0 < R.prior z.2 := (Finset.mem_filter.mp hz).2
    obtain ⟨n, hn, hz'⟩ := hW2 z.1 z.2 hp
    exact Function.mk_mem_periodicPts hn hz'
  have hpos : 0 < supportReturnTime R := by
    apply Nat.pos_of_ne_zero
    intro h0
    have h0' : S.lcm (fun z => Function.minimalPeriod R.step z) = 0 := h0
    rw [Finset.lcm_eq_zero_iff] at h0'
    obtain ⟨z, hz, hz0⟩ := h0'
    exact (Function.minimalPeriod_pos_of_mem_periodicPts (hmem z hz)).ne' hz0
  have hret : ∀ a : V, ∀ h : H, 0 < R.prior h →
      R.step^[supportReturnTime R] (a, h) = (a, h) := by
    intro a h hp
    have hz : (a, h) ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hp⟩
    obtain ⟨c, hc⟩ : Function.minimalPeriod R.step (a, h) ∣ supportReturnTime R :=
      Finset.dvd_lcm hz
    rw [hc]
    exact (Function.isPeriodicPt_minimalPeriod R.step (a, h)).mul_const c
  refine ⟨hpos, hret, forwardRootedMap_eq_one_of_support_return R _ hret,
    forwardRootedMap_add_of_support_return R _ hret⟩

/-- W2 on the prepared support places the rooted family in `PPer`. -/
theorem forwardRootedMap_mem_PPer [Fintype V] (R : ForwardRootedRealization V H)
    (hW2 : ReturnsOnSupport R) : PPer (fun t => forwardRootedMap R t) := by
  obtain ⟨hpos, -, -, hper⟩ := fr1_support_return R hW2
  exact ⟨forwardRootedMap_zero R, fun t => forwardRootedMap_isRowStochastic R t,
    ⟨supportReturnTime R, hpos, hper⟩⟩

/-- A bijective realization returns on every state, hence on its prepared support. -/
theorem returnsOnSupport_toForward [Fintype V] (R : RootedRealization V H) :
    ReturnsOnSupport R.toForward :=
  fun a h _ => ⟨orderOf R.step, orderOf_pos R.step,
    RootedRecurrenceBridge.iterate_return_at_order R (a, h)⟩

end Layer

/-! ### The rooted laws of W2-on-support realizations -/

section Classification

variable {V : Type u} [Fintype V] [DecidableEq V]

/-- A visible family is realized by some finite forward realization satisfying W2 on its prepared
support. -/
def ForwardReturnRealizable (Γ : ℕ → Matrix V V ℝ) : Prop :=
  ∃ (H : Type u) (_ : Fintype H) (R : ForwardRootedRealization V H),
    ReturnsOnSupport R ∧ ∀ t, forwardRootedMap R t = Γ t

/-- **FR-1 with `pper_has_responseRealization`.** The rooted families of finite forward
realizations satisfying W2 on the prepared support are exactly the `PPer` families. -/
theorem forwardReturnRealizable_iff_pper (Γ : ℕ → Matrix V V ℝ) :
    ForwardReturnRealizable Γ ↔ PPer Γ := by
  constructor
  · rintro ⟨H, _, R, hW2, hR⟩
    have hfun : (fun t => forwardRootedMap R t) = Γ := funext hR
    have h := forwardRootedMap_mem_PPer R hW2
    rwa [hfun] at h
  · intro hΓ
    obtain ⟨M, _hM, R, hR⟩ := pper_has_responseRealization (V := V) hΓ
    exact ⟨ResponseHidden V M, inferInstance, R.toForward, returnsOnSupport_toForward R, hR⟩

/-- The same rooted all-time laws as bijective finite realizations. -/
theorem forwardReturnRealizable_iff_finiteRootedRealizable (Γ : ℕ → Matrix V V ℝ) :
    ForwardReturnRealizable Γ ↔ FiniteRootedRealizable (V := V) Γ :=
  (forwardReturnRealizable_iff_pper Γ).trans (finiteRootedRealizable_iff_pper Γ).symm

end Classification

/-! ### FR-3: full-support priors -/

section FullSupport

variable {V H : Type*} [Fintype V] [Fintype H]

/-- **FR-3.** With a prior of full support, W2 on the prepared support holds iff the update is
bijective. -/
theorem fr3_full_support (R : ForwardRootedRealization V H) (hfull : ∀ h, 0 < R.prior h) :
    ReturnsOnSupport R ↔ Function.Bijective R.step := by
  constructor
  · intro hW2
    refine Finite.injective_iff_bijective.mp ?_
    intro z₁ z₂ heq
    obtain ⟨n₁, hn₁, h₁⟩ := hW2 z₁.1 z₁.2 (hfull z₁.2)
    obtain ⟨n₂, hn₂, h₂⟩ := hW2 z₂.1 z₂.2 (hfull z₂.2)
    have p₁ : Function.IsPeriodicPt R.step (n₁ * n₂) z₁ :=
      Function.IsPeriodicPt.mul_const (f := R.step) (x := z₁) h₁ n₂
    have p₂ : Function.IsPeriodicPt R.step (n₁ * n₂) z₂ := by
      rw [Nat.mul_comm]
      exact Function.IsPeriodicPt.mul_const (f := R.step) (x := z₂) h₂ n₁
    obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.mul_pos hn₁ hn₂).ne'
    have e₁ : R.step^[k] (R.step z₁) = z₁ := by
      rw [← Function.iterate_succ_apply, ← hk]; exact p₁
    have e₂ : R.step^[k] (R.step z₂) = z₂ := by
      rw [← Function.iterate_succ_apply, ← hk]; exact p₂
    rw [← e₁, ← e₂, heq]
  · intro hb a h _
    let e : Equiv.Perm (V × H) := Equiv.ofBijective R.step hb
    refine ⟨orderOf e, orderOf_pos e, ?_⟩
    show (⇑e)^[orderOf e] (a, h) = (a, h)
    rw [Equiv.Perm.iterate_eq_pow, pow_orderOf_eq_one]
    rfl

end FullSupport

/-! ### Controls -/

section Controls

/-- A forward realization with the point prior at `h₀`. -/
noncomputable def deltaRealization {V H : Type*} [Fintype H] [DecidableEq H]
    (f : V × H → V × H) (h₀ : H) : ForwardRootedRealization V H where
  step := f
  prior := fun h => if h = h₀ then 1 else 0
  prior_nonneg := fun h => by split <;> norm_num
  prior_sum := by simp

theorem deltaRealization_map {V H : Type*} [DecidableEq V] [Fintype H] [DecidableEq H]
    (f : V × H → V × H) (h₀ : H) (t : ℕ) (a j : V) :
    forwardRootedMap (deltaRealization f h₀) t a j = if (f^[t] (a, h₀)).1 = j then 1 else 0 := by
  show (∑ h : H, if (f^[t] (a, h)).1 = j then (if h = h₀ then (1 : ℝ) else 0) else 0) = _
  rw [Finset.sum_eq_single h₀]
  · simp
  · intro b _ hb
    simp [hb]
  · intro h
    exact absurd (Finset.mem_univ h₀) h

/-- C1 update: both visible values are sent to `1`. -/
def c1Step : Fin 2 × Fin 1 → Fin 2 × Fin 1 := fun z => (1, z.2)

/-- C1 realization, on `Fin 2 × Fin 1`. -/
noncomputable def c1 : ForwardRootedRealization (Fin 2) (Fin 1) := deltaRealization c1Step 0

/-- **C1.** `Γ_t ≠ 1` for every `t ≥ 1`; in particular the family is not periodic. -/
theorem c1_no_return :
    (∀ t : ℕ, 1 ≤ t → forwardRootedMap c1 t ≠ 1) ∧
      ¬ PeriodicFamily (fun t => forwardRootedMap c1 t) := by
  have key : ∀ t : ℕ, forwardRootedMap c1 (t + 1) 0 0 = 0 := by
    intro t
    rw [c1, deltaRealization_map, Function.iterate_succ_apply']
    simp [c1Step]
  have hne : ∀ t : ℕ, 1 ≤ t → forwardRootedMap c1 t ≠ 1 := by
    intro t ht h
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' ht
    have := key k
    rw [h] at this
    simp at this
  refine ⟨hne, ?_⟩
  rintro ⟨M, hM, hper⟩
  have h0 : forwardRootedMap c1 (0 + M) = forwardRootedMap c1 0 := hper 0
  rw [Nat.zero_add, forwardRootedMap_zero] at h0
  exact hne M hM h0

/-- C2 update: the collapse `(v, h) ↦ (v, 0)`. -/
def c2Step : Fin 2 × Fin 2 → Fin 2 × Fin 2 := fun z => (z.1, 0)

/-- C2 realization: collapse with prior `δ₁`. -/
noncomputable def c2 : ForwardRootedRealization (Fin 2) (Fin 2) := deltaRealization c2Step 1

theorem c2Step_iterate_fst (t : ℕ) (z : Fin 2 × Fin 2) : (c2Step^[t] z).1 = z.1 := by
  induction t with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply']; exact ih

theorem c2Step_iterate_succ (t : ℕ) (z : Fin 2 × Fin 2) : c2Step^[t + 1] z = (z.1, 0) := by
  rw [Function.iterate_succ_apply']
  exact Prod.ext (c2Step_iterate_fst t z) rfl

/-- **C2.** `Γ_t = 1` for every `t`, W2 on the prepared support fails, and the family is in
`PPer`. -/
theorem c2_collapse :
    (∀ t : ℕ, forwardRootedMap c2 t = 1) ∧ ¬ ReturnsOnSupport c2 ∧
      PPer (fun t => forwardRootedMap c2 t) := by
  have hone : ∀ t : ℕ, forwardRootedMap c2 t = 1 := by
    intro t
    ext a j
    rw [c2, deltaRealization_map, c2Step_iterate_fst]
    simp [Matrix.one_apply]
  refine ⟨hone, ?_, ?_⟩
  · intro hW2
    have hp : 0 < c2.prior 1 := by
      show (0 : ℝ) < if (1 : Fin 2) = 1 then 1 else 0
      norm_num
    obtain ⟨n, hn, hret⟩ := hW2 0 1 hp
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
    have h' : c2Step^[k + 1] ((0 : Fin 2), (1 : Fin 2)) = (0, 1) := hret
    rw [c2Step_iterate_succ] at h'
    exact absurd (congrArg Prod.snd h') (by decide)
  · refine ⟨hone 0, fun t => forwardRootedMap_isRowStochastic c2 t, 1, Nat.one_pos, ?_⟩
    intro t
    show forwardRootedMap c2 (t + 1) = forwardRootedMap c2 t
    rw [hone, hone]

/-- The swap of `Fin 2`. -/
def sw (v : Fin 2) : Fin 2 := if v = 0 then 1 else 0

/-- C3 update: permutes `V × {0}` by the swap and merges `V × {1}` into `V × {0}`. -/
def c3Step : Fin 2 × Fin 2 → Fin 2 × Fin 2 := fun z => if z.2 = 0 then (sw z.1, 0) else (z.1, 0)

/-- C3 realization: prior `δ₀`. -/
noncomputable def c3 : ForwardRootedRealization (Fin 2) (Fin 2) := deltaRealization c3Step 0

/-- **C3.** W2 on the prepared support holds and the update is not bijective; FR-1 then gives the
return and period, and the family is not constant (`Γ_1 ≠ 1`). -/
theorem c3_support_return_not_bijective :
    ReturnsOnSupport c3 ∧ ¬ Function.Bijective c3.step ∧
      forwardRootedMap c3 1 ≠ 1 ∧ PPer (fun t => forwardRootedMap c3 t) := by
  have hW2 : ReturnsOnSupport c3 := by
    intro a h hp
    have hh : h = 0 := by
      by_contra hne
      have : c3.prior h = 0 := by
        show (if h = (0 : Fin 2) then (1 : ℝ) else 0) = 0
        simp [hne]
      rw [this] at hp
      exact lt_irrefl 0 hp
    subst hh
    refine ⟨2, by norm_num, ?_⟩
    show c3Step (c3Step (a, 0)) = (a, 0)
    revert a
    decide
  refine ⟨hW2, ?_, ?_, forwardRootedMap_mem_PPer c3 hW2⟩
  · intro hb
    have h1 : c3.step (1, 0) = c3.step (0, 1) := by
      show c3Step (1, 0) = c3Step (0, 1)
      decide
    exact absurd (hb.1 h1) (by decide)
  · intro h
    have := congrFun (congrFun h 0) 0
    rw [c3, deltaRealization_map] at this
    simp [c3Step, sw] at this

/-- C4 update on `Fin 2 × Fin 3`: `(a, 0) ↦ (a, 1) ↦ (a, 2)`, then `(·, 2) ↦ (1, 2)`. -/
def c4Step : Fin 2 × Fin 3 → Fin 2 × Fin 3 := fun z =>
  if z.2 = 0 then (z.1, 1) else if z.2 = 1 then (z.1, 2) else (1, 2)

/-- C4 realization: prior `δ₀`. -/
noncomputable def c4 : ForwardRootedRealization (Fin 2) (Fin 3) := deltaRealization c4Step 0

theorem c4Step_iterate_three (t : ℕ) (a : Fin 2) : c4Step^[t + 3] (a, 0) = (1, 2) := by
  induction t with
  | zero =>
    show c4Step (c4Step (c4Step (a, 0))) = (1, 2)
    revert a
    decide
  | succ n ih =>
    rw [show n + 1 + 3 = (n + 3) + 1 by omega, Function.iterate_succ_apply', ih]
    decide

/-- **C4.** `Γ_1 = Γ_2 = 1` (so W4 holds), row `0` of `Γ_t` is `δ₁` for every `t ≥ 3`, and the
family is not periodic. -/
theorem c4_return_not_periodic :
    (forwardRootedMap c4 1 = 1 ∧ forwardRootedMap c4 2 = 1) ∧
      (∀ t : ℕ, 3 ≤ t → forwardRootedMap c4 t 0 1 = 1 ∧ forwardRootedMap c4 t 0 0 = 0) ∧
      ¬ PeriodicFamily (fun t => forwardRootedMap c4 t) := by
  have h1 : forwardRootedMap c4 1 = 1 := by
    ext a j
    rw [c4, deltaRealization_map]
    show (if (c4Step (a, 0)).1 = j then (1 : ℝ) else 0) = (1 : Matrix (Fin 2) (Fin 2) ℝ) a j
    simp [c4Step, Matrix.one_apply]
  have h2 : forwardRootedMap c4 2 = 1 := by
    ext a j
    rw [c4, deltaRealization_map]
    show (if (c4Step (c4Step (a, 0))).1 = j then (1 : ℝ) else 0) =
      (1 : Matrix (Fin 2) (Fin 2) ℝ) a j
    simp [c4Step, Matrix.one_apply]
  have hlate : ∀ t : ℕ, 3 ≤ t →
      forwardRootedMap c4 t 0 1 = 1 ∧ forwardRootedMap c4 t 0 0 = 0 := by
    intro t ht
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' ht
    rw [c4, deltaRealization_map, deltaRealization_map, c4Step_iterate_three]
    simp
  refine ⟨⟨h1, h2⟩, hlate, ?_⟩
  rintro ⟨M, hM, hper⟩
  have hp : forwardRootedMap c4 (2 + M) 0 1 = forwardRootedMap c4 2 0 1 :=
    congrFun (congrFun (hper 2) 0) 1
  have hl := (hlate (2 + M) (by omega)).1
  rw [hp, h2] at hl
  simp at hl

/-- **FR-2.** W4 does not imply periodicity (C4), and W2 on the prepared support is not necessary
for periodicity (C2). -/
theorem fr2_separations :
    (∃ R : ForwardRootedRealization (Fin 2) (Fin 3),
        (∃ n : ℕ, 1 ≤ n ∧ forwardRootedMap R n = 1) ∧
          ¬ PeriodicFamily (fun t => forwardRootedMap R t)) ∧
      (∃ R : ForwardRootedRealization (Fin 2) (Fin 2),
        PPer (fun t => forwardRootedMap R t) ∧ ¬ ReturnsOnSupport R) :=
  ⟨⟨c4, ⟨1, le_rfl, c4_return_not_periodic.1.1⟩, c4_return_not_periodic.2.2⟩,
    ⟨c2, c2_collapse.2.2, c2_collapse.2.1⟩⟩

/-- C4 fails W2 on its prepared support, as FR-1 requires of a non-periodic family. -/
theorem c4_not_returnsOnSupport : ¬ ReturnsOnSupport c4 := fun hW2 =>
  c4_return_not_periodic.2.2 (forwardRootedMap_mem_PPer c4 hW2).2.2

end Controls

end ForwardRootedReturn
end OIBridge

#print axioms OIBridge.ForwardRootedReturn.forwardRootedMap_toForward
#print axioms OIBridge.ForwardRootedReturn.forwardRootedMap_isRowStochastic
#print axioms OIBridge.ForwardRootedReturn.forwardRootedMap_eq_one_of_support_return
#print axioms OIBridge.ForwardRootedReturn.forwardRootedMap_zero
#print axioms OIBridge.ForwardRootedReturn.forwardRootedMap_add_of_support_return
#print axioms OIBridge.ForwardRootedReturn.rootedMap_eq_one_of_iterate_return'
#print axioms OIBridge.ForwardRootedReturn.fr1_support_return
#print axioms OIBridge.ForwardRootedReturn.forwardRootedMap_mem_PPer
#print axioms OIBridge.ForwardRootedReturn.returnsOnSupport_toForward
#print axioms OIBridge.ForwardRootedReturn.forwardReturnRealizable_iff_pper
#print axioms OIBridge.ForwardRootedReturn.forwardReturnRealizable_iff_finiteRootedRealizable
#print axioms OIBridge.ForwardRootedReturn.fr3_full_support
#print axioms OIBridge.ForwardRootedReturn.deltaRealization_map
#print axioms OIBridge.ForwardRootedReturn.c1_no_return
#print axioms OIBridge.ForwardRootedReturn.c2Step_iterate_fst
#print axioms OIBridge.ForwardRootedReturn.c2Step_iterate_succ
#print axioms OIBridge.ForwardRootedReturn.c2_collapse
#print axioms OIBridge.ForwardRootedReturn.c3_support_return_not_bijective
#print axioms OIBridge.ForwardRootedReturn.c4Step_iterate_three
#print axioms OIBridge.ForwardRootedReturn.c4_return_not_periodic
#print axioms OIBridge.ForwardRootedReturn.fr2_separations
#print axioms OIBridge.ForwardRootedReturn.c4_not_returnsOnSupport
