import Mathlib
import OIBridge.RecordFibreIdentification
import OIBridge.SubstratumInterfaceAudit
import OIBridge.SecondOrderDrive

/-!
# OI-OBS-FOUND: record formation by a subsystem of one reversible dynamics

A holder subsystem `V` of a carrier `V × A`, evolved by one bijection `φ` of the whole carrier,
*holds a record* of a quantity `q` of the target `A` when its own state after `t` steps decodes
`q` of the target's initial state, for every initial state in a preparation `P`.

Principal theorem (REC-CHAR). For finite `V`, finite nonempty `A`, admissible holder states
`PV ⊆ V` and `q : A → Q` with class sizes `m_c`, a bijection recording `q` from `PV × A`
exists iff `∑_c ⌈|PV| m_c / |A|⌉ ≤ |V|`; the bound is necessary at every time `t` for every
fixed bijection (`rec_char`, `rec_char_necessary`). Corollary: a holder records the whole
target whatever its own initial state iff `|A|` divides `|V|` (`unprepared_full_record_iff`).

Environment form (REC-CHAR-E). With holder and environment `E` jointly prepared in any
`P ⊆ V × E` and the target free, a recording bijection of `V × (A × E)` exists iff
`∑_c ⌈|P| m_c / (|A| |E|)⌉ ≤ |V|`, necessary at every time (`rec_char_env`,
`rec_char_env_necessary`); both follow from the general form for any preparation `T ⊆ V × B`
and any quantity of the initial state (`rec_char_gen`, `rec_char_gen_necessary`).

Supporting lemmas: the fibre form of a record and its bridge to the retained-word layer
(`holdsRecord_iff_fibre`, `holdsRecord_record_iff`); some ready state and time give a record iff
the dynamics is not holder-autonomous, and then already at `t = 1`
(`exists_formsRecord_iff_not_autonomous`, `exists_formsRecord_iff_step_one`); no record lasts
for ever under a bijection of a finite carrier (`not_formsRecord_at_period`,
`no_eternal_record`).

Second theorem (LIN-REC). A holder whose state is `M a + N e + c`, with `M`, `N` additive and the
environment `e` unconstrained, records `f a` iff `f` is constant on the cosets of
`{a | M a ∈ range N}` (`lin_rec`); for an additive dynamics this is the holder's state after `t`
steps from a ready start (`lin_holder`, `lin_rec_dynamics`).
For the second-order update `leap ⇑F` with additive `F` the criterion holds in the native
coordinates of `ι → Q × Q` (`lin_rec_native`), and for `ruleDynamics (waveRule d L 2 1)` in
particular (`lin_rec_wave`), a theorem about that kernel map whose reading as the substratum's
update is conditional on ledger items (xiii), (viii) and (x).

Lattice (OF-1.4). On finitely many sites, a region registers some function of its complement iff
one of its sites reads a site outside it (`region_formsRecord_iff`). For the update
`leap (waveRule d L 2 1).F`, which is ledger item (xiii)'s `ruleDynamics` with alphabet `ZMod 2`
and `α = 1`, every proper nonempty region registers when `L ≥ 3` (`wave_region_registers`), and
none does at `L = 2` (`wave_L2_no_register`). These are statements about that map; they bear on
OI's substratum only under ledger items (viii), (x) and (xiii).

Autonomy count (OF-1.5): the holder-autonomous bijections number `|V|! (|A|!)^|V|`
(`card_autonomous`). Persistence (OF-2): `persist_lt_lcm`, `persist_quadratic`,
`persist_construction`.

Site return (Q1). Over a commutative ring of characteristic 2, an alternating linear `F` with
`F 1 = 0` has `u ⬝ᵥ F^k u = 0` for `k ≥ 1`, and under `leap F` a site whose rest starts at `0`
returns to its pair at even times and to the swapped pair at odd times (`dot_pow_self_char2`,
`site_return_lin`; matrix forms `diag_pow_char2`, `site_return_char2`). For `waveRule d L 2 1` on
every torus: `wave_site_return`; no nonempty region's current slice is prepared from a ready rest
(`wave_noslice`); a free single-site holder records nothing (`wave_site_free_no_record`). These
concern unrestricted initial configurations of the region, not restricted or correlated
preparation ensembles, and bear on OI's substratum only under ledger items (viii), (x) and (xiii).

Not claimed: any physical preparation or measurement sourcing; any statement about the native
update beyond the additive form, the `waveRule` instance and the site-return corollaries above;
any literature novelty of the counting.
-/

namespace ObsFound

open Finset

universe u v w

section Basic

variable {S : Type u} {V : Type v} {Q : Type w}

/-- The holder coordinate `o` holds at time `t` a record of `q` (a quantity of the initial
state) on the preparation `P`. -/
def HoldsRecord (φ : S → S) (o : S → V) (P : Set S) (t : ℕ) (q : S → Q) : Prop :=
  ∃ d : V → Q, ∀ s ∈ P, d (o (φ^[t] s)) = q s

end Basic

section FirstWave

open OIBridge.RecordFibreIdentification (Determined record recordFibre)

variable {S : Type u} {V : Type v} {Q : Type w}

/-- **OF-1.3.** A record exists iff the quantity is determined on every fibre of the holder's
state at time `t`. -/
theorem holdsRecord_iff_fibre [Nonempty Q] (φ : S → S) (o : S → V) (P : Set S) (t : ℕ)
    (q : S → Q) :
    HoldsRecord φ o P t q ↔ ∀ x : V, Determined {s | s ∈ P ∧ o (φ^[t] s) = x} q := by
  constructor
  · rintro ⟨d, hd⟩ x
    exact ⟨d x, fun s ⟨hs, hx⟩ => by rw [← hx]; exact (hd s hs).symm⟩
  · intro h
    refine ⟨fun x => Classical.choose (h x), fun s hs => ?_⟩
    exact (Classical.choose_spec (h (o (φ^[t] s))) s ⟨hs, rfl⟩).symm

/-- **Bridge to the retained-word layer.** A retained word of passive readouts, read as the
holder state at time `0`, holds a record of `q` iff `q` is determined on every record fibre of
`RecordFibreIdentification`. -/
theorem holdsRecord_record_iff [Nonempty Q] (φ : Equiv.Perm S) (r : S → V) (P : Set S) (k : ℕ)
    (q : S → Q) :
    HoldsRecord id (record φ r k) P 0 q ↔ ∀ w, Determined (recordFibre φ r P k w) q :=
  holdsRecord_iff_fibre id (record φ r k) P 0 q

variable {A : Type*}

/-- The holder, started ready at `v₀`, registers some function of the target at time `t`. -/
def FormsRecord (φ : V × A → V × A) (v₀ : V) (t : ℕ) : Prop :=
  ∃ a a' : A, (φ^[t] (v₀, a)).1 ≠ (φ^[t] (v₀, a')).1

/-- The holder's next state never depends on the target. -/
def VAutonomous (φ : V × A → V × A) : Prop :=
  ∀ (v : V) (a a' : A), (φ (v, a)).1 = (φ (v, a')).1

/-- `V` is the universal record codomain: registering is recording some nonconstant `q : A → V`. -/
theorem formsRecord_iff_exists_record (φ : V × A → V × A) (v₀ : V) (t : ℕ) :
    FormsRecord φ v₀ t ↔ ∃ q : A → V,
      HoldsRecord φ Prod.fst {s | s.1 = v₀} t (q ∘ Prod.snd) ∧ ∃ a a', q a ≠ q a' := by
  constructor
  · rintro ⟨a, a', h⟩
    refine ⟨fun a => (φ^[t] (v₀, a)).1, ⟨id, ?_⟩, a, a', h⟩
    rintro ⟨v, b⟩ hv
    change v = v₀ at hv
    subst hv
    rfl
  · rintro ⟨q, ⟨d, hd⟩, a, a', hne⟩
    refine ⟨a, a', fun h => hne ?_⟩
    have h1 := hd (v₀, a) rfl
    have h2 := hd (v₀, a') rfl
    simp only [Function.comp] at h1 h2
    rw [← h1, ← h2, h]

theorem autonomous_iterate {φ : V × A → V × A} (h : VAutonomous φ) (t : ℕ) (v : V) (a a' : A) :
    (φ^[t] (v, a)).1 = (φ^[t] (v, a')).1 := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
    set x := φ^[t] (v, a)
    set y := φ^[t] (v, a')
    have hx : x = (y.1, x.2) := Prod.ext ih rfl
    rw [hx, h y.1 x.2 y.2]

/-- **OF-1.1.** Some ready state and time give a record iff the dynamics is not
`V`-autonomous. Neither finiteness nor bijectivity is used. -/
theorem exists_formsRecord_iff_not_autonomous (φ : V × A → V × A) :
    (∃ v₀ t, FormsRecord φ v₀ t) ↔ ¬ VAutonomous φ := by
  constructor
  · rintro ⟨v₀, t, a, a', hne⟩ h
    exact hne (autonomous_iterate h t v₀ a a')
  · intro h
    simp only [VAutonomous, not_forall] at h
    obtain ⟨v, a, a', hne⟩ := h
    exact ⟨v, 1, a, a', hne⟩

/-- **OF-1.1, step one.** With the ready state ranging over all of `V`, a record forms at some
time iff it forms at `t = 1`. For a fixed ready state this fails (`delayed_record`). -/
theorem exists_formsRecord_iff_step_one (φ : V × A → V × A) :
    (∃ v₀ t, FormsRecord φ v₀ t) ↔ ∃ v₀, FormsRecord φ v₀ 1 := by
  constructor
  · intro h
    rw [exists_formsRecord_iff_not_autonomous] at h
    simp only [VAutonomous, not_forall] at h
    obtain ⟨v, a, a', hne⟩ := h
    exact ⟨v, a, a', hne⟩
  · rintro ⟨v₀, h⟩
    exact ⟨v₀, 1, h⟩

/-- **OF-2.1.** At every multiple of the order of a bijection the holder is back in its ready
state, so no record is held. No finiteness is used. -/
theorem not_formsRecord_at_period (φ : Equiv.Perm (V × A)) (v₀ : V) (k : ℕ) :
    ¬ FormsRecord (⇑φ) v₀ (orderOf φ * k) := by
  rintro ⟨a, a', hne⟩
  apply hne
  rw [← Equiv.Perm.coe_pow, pow_mul, pow_orderOf_eq_one, one_pow]
  rfl

/-- **OF-2.1.** Under a bijection of a finite carrier no record lasts for ever. -/
theorem no_eternal_record [Finite V] [Finite A] (φ : Equiv.Perm (V × A)) (v₀ : V) :
    ¬ ∃ t₀, ∀ t ≥ t₀, FormsRecord (⇑φ) v₀ t := by
  rintro ⟨t₀, h⟩
  exact not_formsRecord_at_period φ v₀ t₀
    (h _ (Nat.le_mul_of_pos_left t₀ (orderOf_pos φ)))

/-- **Control.** Without bijectivity a record can last for ever: the copy map. -/
theorem copy_eternal (t : ℕ) (ht : 1 ≤ t) :
    FormsRecord (fun s : Bool × Bool => (s.2, s.2)) false t := by
  have key : ∀ (n : ℕ) (a : Bool),
      (fun s : Bool × Bool => (s.2, s.2))^[n + 1] (false, a) = (a, a) := by
    intro n a
    induction n with
    | zero => rfl
    | succ n ih => rw [Function.iterate_succ_apply', ih]
  obtain ⟨n, rfl⟩ : ∃ n, t = n + 1 := ⟨t - 1, by omega⟩
  exact ⟨false, true, by rw [key, key]; decide⟩

/-- **Control.** The swap registers the target in one step. -/
theorem swap_formsRecord : FormsRecord (fun s : Bool × Bool => (s.2, s.1)) false 1 :=
  ⟨false, true, by decide⟩

/-- **Control.** A dynamics in which the holder evolves on its own registers nothing; with
`f = id` and `σ = fun _ => id` this is the identity control. -/
theorem decoupled_no_record (f : V → V) (σ : V → A → A) (v₀ : V) (t : ℕ) :
    ¬ FormsRecord (fun s : V × A => (f s.1, σ s.1 s.2)) v₀ t := by
  rintro ⟨a, a', hne⟩
  exact hne (autonomous_iterate (fun _ _ _ => rfl) t v₀ a a')

/-- The fixed-ready-state counterexample to the step-one clause:
`(0,a)↦(1,a), (1,F)↦(0,F), (1,T)↦(2,T), (2,F)↦(2,F), (2,T)↦(0,T)`. -/
def delayedFun (s : Fin 3 × Bool) : Fin 3 × Bool :=
  if s.1 = 0 then (1, s.2)
  else if s.1 = 1 then (if s.2 then (2, true) else (0, false))
  else (if s.2 then (0, true) else (2, false))

/-- The inverse of `delayedFun`. -/
def delayedInv (s : Fin 3 × Bool) : Fin 3 × Bool :=
  if s.1 = 1 then (0, s.2)
  else if s.1 = 0 then (if s.2 then (2, true) else (1, false))
  else (if s.2 then (1, true) else (2, false))

/-- `delayedFun` as a bijection. -/
def delayedPerm : Equiv.Perm (Fin 3 × Bool) :=
  ⟨delayedFun, delayedInv, by decide, by decide⟩

/-- **Control (B2).** From the fixed ready state `0` there is no record at `t = 1` and a record
at `t = 2`: Main's delayed-revival case at the record level. -/
theorem delayed_record :
    ¬ FormsRecord (⇑delayedPerm) 0 1 ∧ FormsRecord (⇑delayedPerm) 0 2 := by
  unfold FormsRecord
  decide

/-- The one-time pad on holder × (target × environment). -/
def otp : Equiv.Perm (Bool × (Bool × Bool)) :=
  ⟨fun s => (xor s.1 (xor s.2.1 s.2.2), s.2), fun s => (xor s.1 (xor s.2.1 s.2.2), s.2),
   by rintro ⟨v, a, e⟩; cases v <;> cases a <;> cases e <;> rfl,
   by rintro ⟨v, a, e⟩; cases v <;> cases a <;> cases e <;> rfl⟩

theorem otp_iterate (t : ℕ) (s : Bool × (Bool × Bool)) :
    (⇑otp)^[t] s = if t % 2 = 0 then s else otp s := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [Function.iterate_succ_apply', ih]
    rcases Nat.mod_two_eq_zero_or_one t with h | h
    · have h' : (t + 1) % 2 = 1 := by omega
      simp [h, h']
    · have h' : (t + 1) % 2 = 0 := by omega
      simp only [h, h', one_ne_zero, if_false, if_true]
      exact otp.left_inv s

/-- **Control (OF-1.2).** The one-time pad is coupled. -/
theorem otp_not_autonomous : ¬ VAutonomous (⇑otp) := by
  intro h
  exact absurd (h false (false, false) (true, false)) (by decide)

/-- **Control (OF-1.2).** At every odd time the one-time pad registers `a ⊕ e`, a joint function
of target and environment. -/
theorem otp_registers_odd (v₀ : Bool) (t : ℕ) (ht : t % 2 = 1) :
    HoldsRecord (⇑otp) Prod.fst {s | s.1 = v₀} t (fun s => xor s.2.1 s.2.2) := by
  refine ⟨fun w => xor w v₀, ?_⟩
  rintro ⟨v, a, e⟩ hv
  change v = v₀ at hv
  subst hv
  rw [otp_iterate, if_neg (by omega)]
  cases v <;> cases a <;> cases e <;> rfl

/-- **Control (OF-1.2).** The one-time pad records no nonconstant function of the target at any
time: coupling does not suffice for recording when the environment is unconstrained. -/
theorem otp_no_record (v₀ : Bool) (t : ℕ) (q : Bool → Bool) (hq : q true ≠ q false) :
    ¬ HoldsRecord (⇑otp) Prod.fst {s | s.1 = v₀} t (fun s => q s.2.1) := by
  rintro ⟨d, hd⟩
  have h1 := hd (v₀, (true, true)) rfl
  have h2 := hd (v₀, (false, false)) rfl
  have heq : ((⇑otp)^[t] (v₀, (true, true))).1 = ((⇑otp)^[t] (v₀, (false, false))).1 := by
    rw [otp_iterate, otp_iterate]
    split_ifs <;> cases v₀ <;> rfl
  exact hq (h1.symm.trans ((congrArg d heq).trans h2))

/-- A bijective conveyor on an infinite carrier: the holder adds the head cell and the tape
shifts. -/
def conveyor : Equiv.Perm (Bool × (ℤ → Bool)) where
  toFun s := (xor s.1 (s.2 0), fun i => s.2 (i + 1))
  invFun s := (xor s.1 (s.2 (-1)), fun i => s.2 (i - 1))
  left_inv s := by
    obtain ⟨v, τ⟩ := s
    refine Prod.ext ?_ (funext fun i => by simp)
    simp only [neg_add_cancel]
    cases v <;> cases τ 0 <;> rfl
  right_inv s := by
    obtain ⟨v, τ⟩ := s
    refine Prod.ext ?_ (funext fun i => by simp)
    simp only [zero_sub]
    cases v <;> cases τ (-1) <;> rfl

/-- **Control (finiteness is needed in OF-2.1).** On the infinite carrier, with blank incoming
cells, the conveyor's holder records the head cell at every `t ≥ 1`. -/
theorem conveyor_eternal (t : ℕ) (ht : 1 ≤ t) :
    HoldsRecord (⇑conveyor) Prod.fst {s | s.1 = false ∧ ∀ i ≥ 1, s.2 i = false} t
      (fun s => s.2 0) := by
  refine ⟨id, ?_⟩
  rintro ⟨v, τ⟩ ⟨hv, hτ⟩
  change v = false at hv
  subst hv
  have hτ' : ∀ i : ℤ, i ≥ 1 → τ i = false := hτ
  have key : ∀ n : ℕ, (⇑conveyor)^[n + 1] (false, τ) = (τ 0, fun i => τ (i + ((n : ℤ) + 1))) := by
    intro n
    induction n with
    | zero =>
      show (xor false (τ 0), fun i => τ (i + 1)) = _
      simp
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih]
      show (xor (τ 0) (τ (0 + ((n : ℤ) + 1))), fun i => τ (i + 1 + ((n : ℤ) + 1))) = _
      rw [zero_add, hτ' ((n : ℤ) + 1) (by omega)]
      refine Prod.ext (by simp) (funext fun i => ?_)
      simp only
      congr 1
      push_cast
      ring
  obtain ⟨n, rfl⟩ : ∃ n, t = n + 1 := ⟨t - 1, by omega⟩
  rw [key]
  rfl

/-- **Independent control (REC-CHAR).** The swap records the whole target from every holder
state, checked from the definition alone. -/
theorem control_swap_direct :
    HoldsRecord (⇑(Equiv.prodComm Bool Bool)) Prod.fst Set.univ 1 Prod.snd :=
  ⟨id, fun _ _ => rfl⟩

end FirstWave

/-- Natural-number ceiling division `⌈x / n⌉`. -/
def cdiv (x n : ℕ) : ℕ := (x + n - 1) / n

theorem cdiv_le_iff {x n k : ℕ} (hn : 0 < n) : cdiv x n ≤ k ↔ x ≤ k * n := by
  unfold cdiv
  rw [← Nat.lt_succ_iff, Nat.div_lt_iff_lt_mul hn, Nat.succ_mul]
  omega

section RecChar

variable {V A Q : Type*} [Fintype V] [DecidableEq V] [Fintype A] [DecidableEq A]
  [Fintype Q] [DecidableEq Q]

/-- The demand of class `c`: `⌈|PV| · m_c / |A|⌉`. -/
def demand (PV : Finset V) (q : A → Q) (c : Q) : ℕ :=
  cdiv (PV.card * (univ.filter (q · = c)).card) (Fintype.card A)

omit [DecidableEq V] [DecidableEq A] in
/-- **REC-CHAR, necessity at every time for every fixed bijection.** -/
theorem rec_char_necessary [Nonempty A] (φ : Equiv.Perm (V × A)) (t : ℕ)
    (PV : Finset V) (q : A → Q)
    (h : HoldsRecord (⇑φ) Prod.fst {s | s.1 ∈ PV} t (q ∘ Prod.snd)) :
    ∑ c : Q, demand PV q c ≤ Fintype.card V := by
  obtain ⟨d, hd⟩ := h
  have hA : 0 < Fintype.card A := Fintype.card_pos
  have hinj : Function.Injective ((⇑φ)^[t]) := φ.injective.iterate t
  have hclass : ∀ c : Q, demand PV q c ≤ (univ.filter (d · = c)).card := by
    intro c
    unfold demand
    rw [cdiv_le_iff hA]
    have hsub : ((PV ×ˢ univ.filter (q · = c)).card) ≤
        ((univ.filter (d · = c)) ×ˢ (univ : Finset A)).card := by
      refine Finset.card_le_card_of_injOn ((⇑φ)^[t]) ?_ (hinj.injOn)
      intro s hs
      rw [Finset.mem_coe, Finset.mem_product] at hs
      have hq : q s.2 = c := by simpa using hs.2
      have := hd s hs.1
      simp only [Function.comp] at this
      simp [this, hq]
    simpa [Finset.card_product] using hsub
  calc ∑ c : Q, demand PV q c ≤ ∑ c : Q, (univ.filter (d · = c)).card :=
        Finset.sum_le_sum fun c _ => hclass c
    _ = Fintype.card V := by
        rw [← Finset.card_univ (α := V)]
        exact (Finset.card_eq_sum_card_fiberwise (fun x _ => Finset.mem_univ (d x))).symm

/-- **REC-CHAR, sufficiency.** If the class demands fit in the holder, one bijection records `q`
from every admissible holder state in one step. -/
theorem rec_char_sufficient [Nonempty A] (PV : Finset V) (q : A → Q)
    (hsum : ∑ c : Q, demand PV q c ≤ Fintype.card V) :
    ∃ φ : Equiv.Perm (V × A), HoldsRecord (⇑φ) Prod.fst {s | s.1 ∈ PV} 1 (q ∘ Prod.snd) := by
  classical
  have hA : 0 < Fintype.card A := Fintype.card_pos
  let c0 : Q := q (Classical.arbitrary A)
  -- reserve `demand c` holder states for each class
  obtain ⟨emb⟩ : Nonempty ((Σ c : Q, Fin (demand PV q c)) ↪ V) :=
    Function.Embedding.nonempty_of_card_le (by simpa [Fintype.card_sigma] using hsum)
  let d : V → Q := fun v => if h : ∃ x, emb x = v then (Classical.choose h).1 else c0
  have hd_emb : ∀ x, d (emb x) = x.1 := by
    intro x
    have h : ∃ y, emb y = emb x := ⟨x, rfl⟩
    simp only [d, dif_pos h]
    rw [emb.injective (Classical.choose_spec h)]
  -- class-by-class counting
  have hcount : ∀ c : Q, Fintype.card {s : V × A // s.1 ∈ PV ∧ q s.2 = c} ≤
      Fintype.card {s : V × A // d s.1 = c} := by
    intro c
    let f : Fin (demand PV q c) → {v : V // d v = c} := fun i => ⟨emb ⟨c, i⟩, hd_emb ⟨c, i⟩⟩
    have hf : Function.Injective f := by
      intro i j hij
      have h := emb.injective (congrArg Subtype.val hij)
      simpa using h
    have h1 : demand PV q c ≤ Fintype.card {v : V // d v = c} := by
      simpa using Fintype.card_le_of_injective f hf
    have h2 := (cdiv_le_iff hA).1 h1
    rw [Fintype.card_congr (Equiv.subtypeProdEquivProd (p := fun v : V => v ∈ PV)
        (q := fun a : A => q a = c)),
      Fintype.card_congr (Equiv.prodSubtypeFstEquivSubtypeProd (β := A)
        (p := fun v : V => d v = c)), Fintype.card_prod, Fintype.card_prod,
      Fintype.card_subtype (fun a : A => q a = c)]
    simpa [mul_comm] using h2
  have e : ∀ c : Q, {s : V × A // s.1 ∈ PV ∧ q s.2 = c} ↪ {s : V × A // d s.1 = c} :=
    fun c => Classical.choice (Function.Embedding.nonempty_of_card_le (hcount c))
  let g : {s : V × A // s.1 ∈ PV} → V × A := fun s => (e (q s.1.2) ⟨s.1, s.2, rfl⟩).1
  have hg_dec : ∀ s, d (g s).1 = q s.1.2 := fun s => (e (q s.1.2) ⟨s.1, s.2, rfl⟩).2
  have key : ∀ (c c' : Q), c = c' → ∀ (s s' : V × A) (hs : s.1 ∈ PV ∧ q s.2 = c)
      (hs' : s'.1 ∈ PV ∧ q s'.2 = c'),
      ((e c ⟨s, hs⟩ : {s : V × A // d s.1 = c}) : V × A) = (e c' ⟨s', hs'⟩ : _) → s = s' := by
    rintro c _ rfl s s' hs hs' h
    exact congrArg Subtype.val ((e c).injective (Subtype.ext h))
  have hg : Function.Injective g := by
    intro x y hxy
    have hq : q x.1.2 = q y.1.2 := by rw [← hg_dec x, ← hg_dec y, hxy]
    exact Subtype.ext (key _ _ hq x.1 y.1 _ _ hxy)
  let φ : Equiv.Perm (V × A) := Equiv.extendSubtype (p := fun s : V × A => s.1 ∈ PV)
    (Equiv.ofInjective g hg)
  refine ⟨φ, d, fun s hs => ?_⟩
  have hs' : s.1 ∈ PV := hs
  have : φ s = g ⟨s, hs'⟩ := by
    show (Equiv.extendSubtype (p := fun s : V × A => s.1 ∈ PV) (Equiv.ofInjective g hg)) s = _
    rw [Equiv.extendSubtype_apply_of_mem (p := fun s : V × A => s.1 ∈ PV) (Equiv.ofInjective g hg) s hs']
    rfl
  simp only [Function.iterate_one, Function.comp, this]
  exact hg_dec ⟨s, hs'⟩

/-- **REC-CHAR.** For finite `V`, finite nonempty `A`, admissible holder states `PV` and a
quantity `q` of the target, some bijection of `V × A` records `q` from `PV × A` iff the class
demands `⌈|PV| m_c / |A|⌉` sum to at most `|V|`. -/
theorem rec_char [Nonempty A] (PV : Finset V) (q : A → Q) :
    (∃ φ : Equiv.Perm (V × A), HoldsRecord (⇑φ) Prod.fst {s | s.1 ∈ PV} 1 (q ∘ Prod.snd)) ↔
      ∑ c : Q, demand PV q c ≤ Fintype.card V :=
  ⟨fun ⟨φ, h⟩ => rec_char_necessary φ 1 PV q h, rec_char_sufficient PV q⟩

/-- `n · ⌈x / n⌉ ≤ x` iff `n ∣ x`, for `n > 0`. -/
theorem mul_cdiv_le_iff_dvd {x n : ℕ} (hn : 0 < n) : n * cdiv x n ≤ x ↔ n ∣ x := by
  constructor
  · intro h
    have h2 : x ≤ cdiv x n * n := (cdiv_le_iff hn).1 le_rfl
    exact ⟨cdiv x n, le_antisymm (by rw [mul_comm] at h2; exact h2) h⟩
  · rintro ⟨k, rfl⟩
    have : cdiv (n * k) n ≤ k := (cdiv_le_iff hn).2 (by rw [mul_comm])
    exact Nat.mul_le_mul_left n this

/-- **Unprepared full record (corollary of REC-CHAR).** A bijection of `V × A` after which the
holder determines the target's initial state, whatever the holder's initial state, exists iff
`|A|` divides `|V|`. -/
theorem unprepared_full_record_iff [Nonempty A] :
    (∃ φ : Equiv.Perm (V × A), HoldsRecord (⇑φ) Prod.fst Set.univ 1 Prod.snd) ↔
      Fintype.card A ∣ Fintype.card V := by
  have hA : 0 < Fintype.card A := Fintype.card_pos
  have hset : ({s | s.1 ∈ (univ : Finset V)} : Set (V × A)) = Set.univ := by
    ext s; simp
  have hsum : ∑ c : A, demand (univ : Finset V) (id : A → A) c =
      Fintype.card A * cdiv (Fintype.card V) (Fintype.card A) := by
    have : ∀ c : A, demand (univ : Finset V) (id : A → A) c =
        cdiv (Fintype.card V) (Fintype.card A) := by
      intro c
      unfold demand
      congr 1
      have : (univ.filter fun a : A => id a = c) = {c} := by ext a; simp
      rw [this, Finset.card_singleton, mul_one, Finset.card_univ]
    rw [Finset.sum_congr rfl fun c _ => this c, Finset.sum_const, Finset.card_univ, smul_eq_mul]
  have h := rec_char (V := V) (A := A) (Q := A) (univ : Finset V) id
  rw [hset, hsum, mul_cdiv_le_iff_dvd hA] at h
  simpa using h

end RecChar

section RecCharGen

variable {V B Q : Type*} [Fintype V] [DecidableEq V] [Fintype B] [DecidableEq B]
  [Fintype Q] [DecidableEq Q]

/-- The demand of class `c` for a general preparation `T ⊆ V × B`: `⌈|T_c| / |B|⌉`. -/
def demandG (T : Finset (V × B)) (g : V × B → Q) (c : Q) : ℕ :=
  cdiv (T.filter (g · = c)).card (Fintype.card B)

omit [DecidableEq V] [DecidableEq B] in
/-- **REC-CHAR, general preparation, necessity at every time for every fixed bijection.** -/
theorem rec_char_gen_necessary [Nonempty B] (φ : Equiv.Perm (V × B)) (t : ℕ)
    (T : Finset (V × B)) (g : V × B → Q)
    (h : HoldsRecord (⇑φ) Prod.fst {s | s ∈ T} t g) :
    ∑ c : Q, demandG T g c ≤ Fintype.card V := by
  obtain ⟨d, hd⟩ := h
  have hB : 0 < Fintype.card B := Fintype.card_pos
  have hinj : Function.Injective ((⇑φ)^[t]) := φ.injective.iterate t
  have hclass : ∀ c : Q, demandG T g c ≤ (univ.filter (d · = c)).card := by
    intro c
    unfold demandG
    rw [cdiv_le_iff hB]
    have hsub : (T.filter (g · = c)).card ≤
        ((univ.filter (d · = c)) ×ˢ (univ : Finset B)).card := by
      refine Finset.card_le_card_of_injOn ((⇑φ)^[t]) ?_ (hinj.injOn)
      intro s hs
      rw [Finset.mem_coe, Finset.mem_filter] at hs
      have := hd s hs.1
      simp [this, hs.2]
    simpa [Finset.card_product] using hsub
  calc ∑ c : Q, demandG T g c ≤ ∑ c : Q, (univ.filter (d · = c)).card :=
        Finset.sum_le_sum fun c _ => hclass c
    _ = Fintype.card V := by
        rw [← Finset.card_univ (α := V)]
        exact (Finset.card_eq_sum_card_fiberwise (fun x _ => Finset.mem_univ (d x))).symm

/-- **REC-CHAR, general preparation, sufficiency.** -/
theorem rec_char_gen_sufficient [Nonempty B] [Nonempty Q] (T : Finset (V × B)) (g : V × B → Q)
    (hsum : ∑ c : Q, demandG T g c ≤ Fintype.card V) :
    ∃ φ : Equiv.Perm (V × B), HoldsRecord (⇑φ) Prod.fst {s | s ∈ T} 1 g := by
  classical
  have hB : 0 < Fintype.card B := Fintype.card_pos
  let c0 : Q := Classical.arbitrary Q
  obtain ⟨emb⟩ : Nonempty ((Σ c : Q, Fin (demandG T g c)) ↪ V) :=
    Function.Embedding.nonempty_of_card_le (by simpa [Fintype.card_sigma] using hsum)
  let d : V → Q := fun v => if h : ∃ x, emb x = v then (Classical.choose h).1 else c0
  have hd_emb : ∀ x, d (emb x) = x.1 := by
    intro x
    have h : ∃ y, emb y = emb x := ⟨x, rfl⟩
    simp only [d, dif_pos h]
    rw [emb.injective (Classical.choose_spec h)]
  have hcount : ∀ c : Q, Fintype.card {s : V × B // s ∈ T ∧ g s = c} ≤
      Fintype.card {s : V × B // d s.1 = c} := by
    intro c
    let f : Fin (demandG T g c) → {v : V // d v = c} := fun i => ⟨emb ⟨c, i⟩, hd_emb ⟨c, i⟩⟩
    have hf : Function.Injective f := by
      intro i j hij
      have h := emb.injective (congrArg Subtype.val hij)
      simpa using h
    have h1 : demandG T g c ≤ Fintype.card {v : V // d v = c} := by
      simpa using Fintype.card_le_of_injective f hf
    have h2 := (cdiv_le_iff hB).1 h1
    have hl : Fintype.card {s : V × B // s ∈ T ∧ g s = c} = (T.filter (g · = c)).card := by
      rw [Fintype.card_subtype]
      congr 1
      ext s
      simp
    rw [hl, Fintype.card_congr (Equiv.prodSubtypeFstEquivSubtypeProd (β := B)
        (p := fun v : V => d v = c)), Fintype.card_prod]
    exact h2
  have e : ∀ c : Q, {s : V × B // s ∈ T ∧ g s = c} ↪ {s : V × B // d s.1 = c} :=
    fun c => Classical.choice (Function.Embedding.nonempty_of_card_le (hcount c))
  let gg : {s : V × B // s ∈ T} → V × B := fun s => (e (g s.1) ⟨s.1, s.2, rfl⟩).1
  have hg_dec : ∀ s, d (gg s).1 = g s.1 := fun s => (e (g s.1) ⟨s.1, s.2, rfl⟩).2
  have key : ∀ (c c' : Q), c = c' → ∀ (s s' : V × B) (hs : s ∈ T ∧ g s = c)
      (hs' : s' ∈ T ∧ g s' = c'),
      ((e c ⟨s, hs⟩ : {s : V × B // d s.1 = c}) : V × B) = (e c' ⟨s', hs'⟩ : _) → s = s' := by
    rintro c _ rfl s s' hs hs' h
    exact congrArg Subtype.val ((e c).injective (Subtype.ext h))
  have hg : Function.Injective gg := by
    intro x y hxy
    have hq : g x.1 = g y.1 := by rw [← hg_dec x, ← hg_dec y, hxy]
    exact Subtype.ext (key _ _ hq x.1 y.1 _ _ hxy)
  let φ : Equiv.Perm (V × B) := Equiv.extendSubtype (p := fun s : V × B => s ∈ T)
    (Equiv.ofInjective gg hg)
  refine ⟨φ, d, fun s hs => ?_⟩
  have hs' : s ∈ T := hs
  have : φ s = gg ⟨s, hs'⟩ := by
    show (Equiv.extendSubtype (p := fun s : V × B => s ∈ T) (Equiv.ofInjective gg hg)) s = _
    rw [Equiv.extendSubtype_apply_of_mem (p := fun s : V × B => s ∈ T)
      (Equiv.ofInjective gg hg) s hs']
    rfl
  simp only [Function.iterate_one, this]
  exact hg_dec ⟨s, hs'⟩

/-- **REC-CHAR, general preparation.** For any preparation `T ⊆ V × B` and any quantity `g`, some
bijection of `V × B` records `g` from `T` iff `∑_c ⌈|T_c| / |B|⌉ ≤ |V|`. -/
theorem rec_char_gen [Nonempty B] [Nonempty Q] (T : Finset (V × B)) (g : V × B → Q) :
    (∃ φ : Equiv.Perm (V × B), HoldsRecord (⇑φ) Prod.fst {s | s ∈ T} 1 g) ↔
      ∑ c : Q, demandG T g c ≤ Fintype.card V :=
  ⟨fun ⟨φ, h⟩ => rec_char_gen_necessary φ 1 T g h, rec_char_gen_sufficient T g⟩

end RecCharGen

section RecCharEnv

variable {V A E Q : Type*} [Fintype V] [DecidableEq V] [Fintype A] [DecidableEq A]
  [Fintype E] [DecidableEq E] [Fintype Q] [DecidableEq Q]

/-- The preparation `{(v,(a,e)) | (v,e) ∈ P}` as a finset: target free, holder and environment
jointly prepared in `P ⊆ V × E`. -/
def envPrep (P : Finset (V × E)) : Finset (V × (A × E)) :=
  univ.filter fun s => (s.1, s.2.2) ∈ P

/-- The demand of class `c` under an environment preparation: `⌈|P| m_c / (|A| |E|)⌉`. -/
def demandE (P : Finset (V × E)) (q : A → Q) (c : Q) : ℕ :=
  cdiv (P.card * (univ.filter (q · = c)).card) (Fintype.card A * Fintype.card E)

omit [DecidableEq A] [Fintype Q] in
theorem demandG_envPrep (P : Finset (V × E)) (q : A → Q) (c : Q) :
    demandG (envPrep (A := A) P) (fun s => q s.2.1) c = demandE P q c := by
  unfold demandG demandE
  rw [Fintype.card_prod]
  congr 1
  rw [← Finset.card_product]
  symm
  refine Finset.card_nbij' (fun x => (x.1.1, (x.2, x.1.2))) (fun s => ((s.1, s.2.2), s.2.1))
    ?_ ?_ ?_ ?_
  · rintro ⟨⟨v, e⟩, a⟩ h
    simp only [Finset.coe_product, Set.mem_prod, Finset.mem_coe, Finset.mem_filter,
      Finset.mem_univ, true_and] at h
    simp [envPrep, h.1, h.2]
  · rintro ⟨v, a, e⟩ h
    simp only [Finset.coe_filter, envPrep, Finset.mem_filter, Finset.mem_univ, true_and] at h
    simp [h.1, h.2]
  · rintro ⟨⟨v, e⟩, a⟩ _
    rfl
  · rintro ⟨v, a, e⟩ _
    rfl

omit [DecidableEq A] [Fintype Q] [DecidableEq Q] in
theorem envPrep_set (P : Finset (V × E)) :
    ({s | s ∈ envPrep (A := A) P} : Set (V × (A × E))) = {s | (s.1, s.2.2) ∈ P} := by
  ext s
  simp [envPrep]

omit [DecidableEq A] in
/-- **REC-CHAR-E, necessity at every time for every fixed bijection.** With holder and
environment jointly prepared in `P ⊆ V × E` and the target free, recording `q` forces
`∑_c ⌈|P| m_c / (|A| |E|)⌉ ≤ |V|`. -/
theorem rec_char_env_necessary [Nonempty A] [Nonempty E] (φ : Equiv.Perm (V × (A × E))) (t : ℕ)
    (P : Finset (V × E)) (q : A → Q)
    (h : HoldsRecord (⇑φ) Prod.fst {s | (s.1, s.2.2) ∈ P} t (fun s => q s.2.1)) :
    ∑ c : Q, demandE P q c ≤ Fintype.card V := by
  rw [← envPrep_set (A := A)] at h
  have := rec_char_gen_necessary φ t (envPrep (A := A) P) (fun s => q s.2.1) h
  simpa only [demandG_envPrep] using this

/-- **REC-CHAR-E.** For any joint holder-environment preparation `P ⊆ V × E` and any quantity `q`
of the free target, some bijection of `V × (A × E)` records `q` from `P` iff
`∑_c ⌈|P| m_c / (|A| |E|)⌉ ≤ |V|`. -/
theorem rec_char_env [Nonempty A] [Nonempty E] [Nonempty Q] (P : Finset (V × E)) (q : A → Q) :
    (∃ φ : Equiv.Perm (V × (A × E)),
        HoldsRecord (⇑φ) Prod.fst {s | (s.1, s.2.2) ∈ P} 1 (fun s => q s.2.1)) ↔
      ∑ c : Q, demandE P q c ≤ Fintype.card V := by
  rw [← envPrep_set (A := A), rec_char_gen]
  simp only [demandG_envPrep]

end RecCharEnv

section LinRec

/-- **LIN-REC.** A holder whose state is `M a + N e + c`, with `M`, `N` additive, `a` the target
and `e` an unconstrained environment, records `f a` iff `f` is constant on the cosets of
`K = {a | M a ∈ range N}`. No finiteness is used. -/
theorem lin_rec {V A E Q : Type*} [AddCommGroup V] [AddCommGroup A] [AddCommGroup E]
    (M : A →+ V) (N : E →+ V) (c : V) (f : A → Q) :
    (∃ d : V → Q, ∀ a e, d (M a + N e + c) = f a) ↔
      ∀ a a', M (a - a') ∈ N.range → f a = f a' := by
  classical
  constructor
  · rintro ⟨d, hd⟩ a a' ⟨e₀, he₀⟩
    have h : M a + N 0 + c = M a' + N e₀ + c := by
      rw [he₀, map_sub, map_zero]; abel
    rw [← hd a 0, ← hd a' e₀, h]
  · intro h
    refine ⟨fun v => if hv : ∃ p : A × E, M p.1 + N p.2 + c = v then f (Classical.choose hv).1
      else f 0, fun a e => ?_⟩
    have hv : ∃ p : A × E, M p.1 + N p.2 + c = M a + N e + c := ⟨(a, e), rfl⟩
    simp only [dif_pos hv]
    set p := Classical.choose hv with hp
    have hpv : M p.1 + N p.2 + c = M a + N e + c := Classical.choose_spec hv
    refine (h a p.1 ⟨p.2 - e, ?_⟩).symm
    rw [map_sub, map_sub]
    have : M p.1 + N p.2 = M a + N e := add_right_cancel hpv
    rw [eq_sub_iff_add_eq]
    calc N p.2 - N e + M p.1 = M p.1 + N p.2 - N e := by abel
      _ = M a := by rw [this]; abel

variable {V A E : Type*} [AddCommGroup V] [AddCommGroup A] [AddCommGroup E]

/-- The target-to-holder map of an additive dynamics after `t` steps. -/
def linM (φ : AddMonoid.End (V × (A × E))) (t : ℕ) : A →+ V :=
  (AddMonoidHom.fst V (A × E)).comp ((φ ^ t).comp
    ((AddMonoidHom.inr V (A × E)).comp (AddMonoidHom.inl A E)))

/-- The environment-to-holder map of an additive dynamics after `t` steps. -/
def linN (φ : AddMonoid.End (V × (A × E))) (t : ℕ) : E →+ V :=
  (AddMonoidHom.fst V (A × E)).comp ((φ ^ t).comp
    ((AddMonoidHom.inr V (A × E)).comp (AddMonoidHom.inr A E)))

/-- From a ready holder state `r`, an additive dynamics puts the holder at
`M_t a + N_t e + c_t`. -/
theorem lin_holder (φ : AddMonoid.End (V × (A × E))) (t : ℕ) (r : V) (a : A) (e : E) :
    ((⇑φ)^[t] (r, (a, e))).1 = linM φ t a + linN φ t e + ((⇑φ)^[t] (r, (0, 0))).1 := by
  rw [← AddMonoid.End.coe_pow]
  have hs : ((r, (a, e)) : V × (A × E)) = (0, (a, 0)) + (0, (0, e)) + (r, (0, 0)) := by
    ext <;> simp
  rw [hs, map_add, map_add, Prod.fst_add, Prod.fst_add]
  rfl

/-- **LIN-REC for an additive dynamics.** From a ready holder state, with the environment
unconstrained, the holder records `f` of the target at time `t` iff `f` is constant on the
cosets of `{a | M_t a ∈ range N_t}`. -/
theorem lin_rec_dynamics {Q : Type*} (φ : AddMonoid.End (V × (A × E))) (t : ℕ) (r : V)
    (f : A → Q) :
    HoldsRecord (⇑φ) Prod.fst {s | s.1 = r} t (fun s => f s.2.1) ↔
      ∀ a a', linM φ t (a - a') ∈ (linN φ t).range → f a = f a' := by
  rw [← lin_rec (linM φ t) (linN φ t) ((⇑φ)^[t] (r, (0, 0))).1 f]
  constructor
  · rintro ⟨d, hd⟩
    exact ⟨d, fun a e => by rw [← lin_holder]; exact hd (r, (a, e)) rfl⟩
  · rintro ⟨d, hd⟩
    refine ⟨d, fun s hs => ?_⟩
    obtain ⟨v, a, e⟩ := s
    change v = r at hs
    subst hs
    rw [lin_holder]
    exact hd a e

end LinRec

section Persist

variable {V A Q : Type*}

/-- Every state of a bijection of a finite carrier is periodic. -/
theorem perm_mem_periodicPts [Finite V] [Finite A] (φ : Equiv.Perm (V × A)) (x : V × A) :
    x ∈ Function.periodicPts (⇑φ) := by
  refine Function.mk_mem_periodicPts (orderOf_pos φ) ?_
  show (⇑φ)^[orderOf φ] x = x
  rw [← Equiv.Perm.coe_pow, pow_orderOf_eq_one]
  rfl

/-- **OF-2, upper bound.** A window `[1, W]` on which the holder separates two target values
from the ready state `v₀` is shorter than the lcm of their periods. -/
theorem persist_lt_lcm [Finite V] [Finite A] (φ : Equiv.Perm (V × A)) (v₀ : V) (q : A → Q)
    (W : ℕ) (h : ∀ t, 1 ≤ t → t ≤ W →
      HoldsRecord (⇑φ) Prod.fst {s | s.1 = v₀} t (q ∘ Prod.snd))
    (a b : A) (hab : q a ≠ q b) :
    W < Nat.lcm (Function.minimalPeriod (⇑φ) (v₀, a)) (Function.minimalPeriod (⇑φ) (v₀, b)) := by
  have hL : 0 < Nat.lcm (Function.minimalPeriod (⇑φ) (v₀, a))
      (Function.minimalPeriod (⇑φ) (v₀, b)) :=
    Nat.lcm_pos (Function.minimalPeriod_pos_of_mem_periodicPts (perm_mem_periodicPts φ _))
      (Function.minimalPeriod_pos_of_mem_periodicPts (perm_mem_periodicPts φ _))
  by_contra hW
  obtain ⟨d, hd⟩ := h _ hL (not_lt.1 hW)
  have ha : (⇑φ)^[Nat.lcm (Function.minimalPeriod (⇑φ) (v₀, a))
      (Function.minimalPeriod (⇑φ) (v₀, b))] (v₀, a) = (v₀, a) :=
    Function.isPeriodicPt_iff_minimalPeriod_dvd.2 (Nat.dvd_lcm_left _ _)
  have hb : (⇑φ)^[Nat.lcm (Function.minimalPeriod (⇑φ) (v₀, a))
      (Function.minimalPeriod (⇑φ) (v₀, b))] (v₀, b) = (v₀, b) :=
    Function.isPeriodicPt_iff_minimalPeriod_dvd.2 (Nat.dvd_lcm_right _ _)
  have h1 := hd (v₀, a) rfl
  have h2 := hd (v₀, b) rfl
  rw [ha] at h1
  rw [hb] at h2
  exact hab (h1.symm.trans h2)

/-- The orbit of `x` lists `minimalPeriod φ x` distinct states. -/
theorem orbit_injective [Finite V] [Finite A] (φ : Equiv.Perm (V × A)) (x : V × A) :
    Function.Injective (fun i : Fin (Function.minimalPeriod (⇑φ) x) => (⇑φ)^[i.1] x) := by
  intro i j hij
  exact Fin.ext (Function.iterate_injOn_Iio_minimalPeriod i.2 j.2 hij)

/-- **OF-2, quadratic bound.** For every nonconstant `q`, a recording window `[1, W]` from a
ready state satisfies `4 W < |V × A|²`. -/
theorem persist_quadratic [Fintype V] [Fintype A] (φ : Equiv.Perm (V × A)) (v₀ : V)
    (q : A → Q) (W : ℕ) (h : ∀ t, 1 ≤ t → t ≤ W →
      HoldsRecord (⇑φ) Prod.fst {s | s.1 = v₀} t (q ∘ Prod.snd))
    (hq : ∃ a b, q a ≠ q b) :
    4 * W < (Fintype.card V * Fintype.card A) ^ 2 := by
  obtain ⟨a, b, hab⟩ := hq
  rw [← Fintype.card_prod]
  have hpos : 0 < Fintype.card (V × A) := Fintype.card_pos_iff.2 ⟨(v₀, a)⟩
  rcases Nat.eq_zero_or_pos W with hW0 | hWpos
  · subst hW0
    simpa using pow_pos hpos 2
  -- a record at `t = 1` needs two holder states and two target values: `|V × A| ≥ 4`
  have hN4 : 4 ≤ Fintype.card (V × A) := by
    obtain ⟨d, hd⟩ := h 1 le_rfl hWpos
    have h1 := hd (v₀, a) rfl
    have h2 := hd (v₀, b) rfl
    have hV : ((⇑φ)^[1] (v₀, a)).1 ≠ ((⇑φ)^[1] (v₀, b)).1 := by
      intro he
      rw [he] at h1
      exact hab (h1.symm.trans h2)
    have hab' : a ≠ b := fun e => hab (by rw [e])
    have cV : 1 < Fintype.card V := Fintype.one_lt_card_iff.2 ⟨_, _, hV⟩
    have cA : 1 < Fintype.card A := Fintype.one_lt_card_iff.2 ⟨_, _, hab'⟩
    rw [Fintype.card_prod]
    nlinarith
  have hlt := persist_lt_lcm φ v₀ q W h a b hab
  have hpa : Function.minimalPeriod (⇑φ) (v₀, a) ≤ Fintype.card (V × A) := by
    simpa using Fintype.card_le_of_injective _ (orbit_injective φ (v₀, a))
  by_cases hsame : ∃ n, (v₀, b) = (⇑φ)^[n] (v₀, a)
  · -- one cycle: the lcm is its length
    obtain ⟨n, hn⟩ := hsame
    have hp : Function.minimalPeriod (⇑φ) (v₀, b) = Function.minimalPeriod (⇑φ) (v₀, a) := by
      rw [hn]
      exact Function.minimalPeriod_apply_iterate (perm_mem_periodicPts φ _) n
    rw [hp, Nat.lcm_self] at hlt
    nlinarith
  · -- two disjoint cycles: their lengths sum to at most `|V × A|`
    set pa := Function.minimalPeriod (⇑φ) (v₀, a)
    set pb := Function.minimalPeriod (⇑φ) (v₀, b)
    have hpb0 : 0 < pb :=
      Function.minimalPeriod_pos_of_mem_periodicPts (perm_mem_periodicPts φ _)
    have hpa0 : 0 < pa :=
      Function.minimalPeriod_pos_of_mem_periodicPts (perm_mem_periodicPts φ _)
    have hcross : ∀ (i : Fin pa) (j : Fin pb),
        (⇑φ)^[i.1] (v₀, a) ≠ (⇑φ)^[j.1] (v₀, b) := by
      intro i j hij
      apply hsame
      refine ⟨(pb - j.1) + i.1, ?_⟩
      rw [Function.iterate_add_apply, hij, ← Function.iterate_add_apply,
        Nat.sub_add_cancel j.2.le]
      exact (Function.iterate_minimalPeriod).symm
    have hinj : Function.Injective (Sum.elim (fun i : Fin pa => (⇑φ)^[i.1] (v₀, a))
        (fun j : Fin pb => (⇑φ)^[j.1] (v₀, b))) := by
      rintro (i | i) (j | j) hij
      · exact congrArg Sum.inl (orbit_injective φ (v₀, a) hij)
      · exact absurd hij (hcross i j)
      · exact absurd hij.symm (hcross j i)
      · exact congrArg Sum.inr (orbit_injective φ (v₀, b) hij)
    have hsum : pa + pb ≤ Fintype.card (V × A) := by
      simpa using Fintype.card_le_of_injective _ hinj
    have hlcm : Nat.lcm pa pb ≤ pa * pb :=
      Nat.le_of_dvd (Nat.mul_pos hpa0 hpb0) (Nat.lcm_dvd_mul pa pb)
    have hamgm : 4 * (pa * pb) ≤ (pa + pb) ^ 2 := by
      zify
      nlinarith [sq_nonneg ((pa : ℤ) - pb)]
    have hsq : (pa + pb) ^ 2 ≤ Fintype.card (V × A) ^ 2 := Nat.pow_le_pow_left hsum 2
    linarith

/-- `Fin (2h + 1) ≃ Option (Fin h × Bool)`, sending `0` to `none`. -/
def oddEquiv (h : ℕ) : Fin (2 * h + 1) ≃ Option (Fin h × Bool) :=
  (finSuccEquiv (2 * h)).trans (Equiv.optionCongr ((finCongr (Nat.mul_comm 2 h)).trans
    (finProdFinEquiv.symm.trans (Equiv.prodCongr (Equiv.refl _) finTwoEquiv))))

theorem oddEquiv_eq_none {h : ℕ} {i : Fin (2 * h + 1)} : oddEquiv h i = none ↔ i = 0 := by
  have h0 : oddEquiv h 0 = none := by simp [oddEquiv, finSuccEquiv_zero]
  rw [← h0]
  exact (oddEquiv h).injective.eq_iff

/-- Two cycles' labels glued onto the carrier: the two zero labels are the ready states
`(none, false)` and `(none, true)`, and every other label has a holder state of its own side. -/
def glueEquiv (h₀ h₁ : ℕ) :
    Option (Fin h₀ × Bool) ⊕ Option (Fin h₁ × Bool) ≃ Option (Fin h₀ ⊕ Fin h₁) × Bool where
  toFun
    | .inl none => (none, false)
    | .inl (some (i, b)) => (some (.inl i), b)
    | .inr none => (none, true)
    | .inr (some (j, b)) => (some (.inr j), b)
  invFun
    | (none, false) => .inl none
    | (none, true) => .inr none
    | (some (.inl i), b) => .inl (some (i, b))
    | (some (.inr j), b) => .inr (some (j, b))
  left_inv := by rintro ((_ | ⟨i, b⟩) | (_ | ⟨j, b⟩)) <;> rfl
  right_inv := by rintro ⟨_ | (i | j), _ | _⟩ <;> rfl

theorem glueEquiv_holder (h₀ h₁ : ℕ) (x : Option (Fin h₀ × Bool)) (y : Option (Fin h₁ × Bool)) :
    (glueEquiv h₀ h₁ (.inl x)).1 = (glueEquiv h₀ h₁ (.inr y)).1 ↔ x = none ∧ y = none := by
  rcases x with _ | ⟨i, b⟩ <;> rcases y with _ | ⟨j, c⟩ <;> simp [glueEquiv]

open Fin.NatCast in
theorem finRotate_iterate_zero (n t : ℕ) : (⇑(finRotate (n + 1)))^[t] 0 = (t : Fin (n + 1)) := by
  induction t with
  | zero => simp
  | succ t ih => rw [Function.iterate_succ_apply', ih, finRotate_apply, Nat.cast_succ]

theorem sumCongr_iterate_inl {α β : Type*} (f : Equiv.Perm α) (g : Equiv.Perm β) (t : ℕ) (x : α) :
    (⇑(Equiv.sumCongr f g))^[t] (.inl x) = .inl ((⇑f)^[t] x) := by
  induction t with
  | zero => rfl
  | succ t ih => rw [Function.iterate_succ_apply', ih, Function.iterate_succ_apply']; rfl

theorem sumCongr_iterate_inr {α β : Type*} (f : Equiv.Perm α) (g : Equiv.Perm β) (t : ℕ) (y : β) :
    (⇑(Equiv.sumCongr f g))^[t] (.inr y) = .inr ((⇑g)^[t] y) := by
  induction t with
  | zero => rfl
  | succ t ih => rw [Function.iterate_succ_apply', ih, Function.iterate_succ_apply']; rfl

theorem permCongr_iterate {α β : Type*} (e : α ≃ β) (p : Equiv.Perm α) (t : ℕ) (x : β) :
    (⇑(e.permCongr p))^[t] x = e ((⇑p)^[t] (e.symm x)) := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [Function.iterate_succ_apply', ih, Equiv.permCongr_apply, Equiv.symm_apply_apply,
      Function.iterate_succ_apply']

/-- With a two-valued target, a record forms iff the two ready states' holders differ. -/
theorem formsRecord_bool_iff {V : Type*} (φ : V × Bool → V × Bool) (v₀ : V) (t : ℕ) :
    FormsRecord φ v₀ t ↔ (φ^[t] (v₀, false)).1 ≠ (φ^[t] (v₀, true)).1 := by
  constructor
  · rintro ⟨a, a', hne⟩
    cases a <;> cases a'
    · exact absurd rfl hne
    · exact hne
    · exact fun e => hne e.symm
    · exact absurd rfl hne
  · exact fun h => ⟨false, true, h⟩

open Fin.NatCast in
/-- **OF-2, construction.** On `Option (Fin h₀ ⊕ Fin h₁) × Bool` (size `2(h₀ + h₁ + 1)`), one
bijection rotates two cycles of lengths `2h₀ + 1` and `2h₁ + 1` through the ready states
`(none, false)` and `(none, true)`; the bit is recorded exactly at the times that are not common
multiples of both lengths. -/
theorem persist_construction (h₀ h₁ : ℕ) :
    ∃ φ : Equiv.Perm (Option (Fin h₀ ⊕ Fin h₁) × Bool), ∀ t,
      FormsRecord (⇑φ) none t ↔ ¬ (2 * h₀ + 1 ∣ t ∧ 2 * h₁ + 1 ∣ t) := by
  let E := (Equiv.sumCongr (oddEquiv h₀) (oddEquiv h₁)).trans (glueEquiv h₀ h₁)
  let ρ := Equiv.sumCongr (finRotate (2 * h₀ + 1)) (finRotate (2 * h₁ + 1))
  refine ⟨E.permCongr ρ, fun t => ?_⟩
  have hF : E.symm (none, false) = .inl 0 := by
    rw [Equiv.symm_apply_eq]
    show (none, false) = glueEquiv h₀ h₁ (.inl (oddEquiv h₀ 0))
    rw [oddEquiv_eq_none.2 rfl]
    rfl
  have hT : E.symm (none, true) = .inr 0 := by
    rw [Equiv.symm_apply_eq]
    show (none, true) = glueEquiv h₀ h₁ (.inr (oddEquiv h₁ 0))
    rw [oddEquiv_eq_none.2 rfl]
    rfl
  rw [formsRecord_bool_iff, permCongr_iterate, permCongr_iterate, hF, hT,
    sumCongr_iterate_inl, sumCongr_iterate_inr, finRotate_iterate_zero, finRotate_iterate_zero]
  show ¬ (glueEquiv h₀ h₁ (.inl (oddEquiv h₀ _))).1 = (glueEquiv h₀ h₁ (.inr (oddEquiv h₁ _))).1 ↔ _
  rw [glueEquiv_holder, oddEquiv_eq_none, oddEquiv_eq_none, Fin.natCast_eq_zero,
    Fin.natCast_eq_zero]

end Persist

section Lattice

variable {ι Q : Type} [DecidableEq ι]

/-- Site `i` reads site `j` (Main §3.3, the edge relation of `G_φ`): for some state, changing
only the `j`th component changes the `i`th output component. -/
def Reads (φ : (ι → Q) → (ι → Q)) (i j : ι) : Prop :=
  ∃ s s' : ι → Q, (∀ k, k ≠ j → s k = s' k) ∧ φ s i ≠ φ s' i

/-- The region `R`, started in the configuration `r` with its complement free, registers some
function of the complement at time `t`. -/
def RegionFormsRecord (φ : (ι → Q) → (ι → Q)) (R : Finset ι) (r : R → Q) (t : ℕ) : Prop :=
  ∃ x x' : ι → Q, (∀ i (hi : i ∈ R), x i = r ⟨i, hi⟩) ∧ (∀ i (hi : i ∈ R), x' i = r ⟨i, hi⟩) ∧
    ∃ i ∈ R, (φ^[t] x) i ≠ (φ^[t] x') i

/-- **Path lemma.** On finitely many sites, an output component that reads no site of `D` is
unchanged by any change confined to `D`. -/
theorem eq_of_not_reads (φ : (ι → Q) → (ι → Q)) (i : ι) (D : Finset ι)
    (hD : ∀ j ∈ D, ¬ Reads φ i j) :
    ∀ s s' : ι → Q, (∀ k, k ∉ D → s k = s' k) → φ s i = φ s' i := by
  induction D using Finset.induction_on with
  | empty =>
    intro s s' h
    rw [funext fun k => h k (Finset.notMem_empty k)]
  | insert j D hjD ih =>
    intro s s' h
    have h1 : φ s i = φ (Function.update s j (s' j)) i := by
      by_contra hne
      refine hD j (Finset.mem_insert_self j D) ⟨s, Function.update s j (s' j), ?_, hne⟩
      intro k hk
      rw [Function.update_of_ne hk]
    rw [h1]
    refine ih (fun j' hj' => hD j' (Finset.mem_insert_of_mem hj')) _ _ fun k hk => ?_
    by_cases hkj : k = j
    · subst hkj
      simp
    · rw [Function.update_of_ne hkj]
      exact h k (by simp [hkj, hk])

/-- The single-coordinate form: with no edge from `i` to a site outside `R`, the `i`th output
depends only on `R`. -/
theorem dependsOnlyOn_of_not_reads [Fintype ι] (φ : (ι → Q) → (ι → Q)) (i : ι) (R : Finset ι)
    (h : ∀ j ∉ R, ¬ Reads φ i j) :
    OIBridge.RegionTower.DependsOnlyOn (fun s => φ s i) R := by
  intro s s' hs
  refine eq_of_not_reads φ i (Finset.univ.filter (· ∉ R)) (fun j hj => h j (by simpa using hj))
    s s' fun k hk => hs k (by simpa using hk)

/-- **OF-1.4.** On finitely many sites, a region registers some function of its complement, for
some initial configuration of the region and some time, iff one of its sites reads a site
outside it. -/
theorem region_formsRecord_iff [Fintype ι] (φ : (ι → Q) → (ι → Q)) (R : Finset ι) :
    (∃ r t, RegionFormsRecord φ R r t) ↔ ∃ i ∈ R, ∃ j ∉ R, Reads φ i j := by
  constructor
  · rintro ⟨r, t, x, x', hx, hx', i, hi, hne⟩
    by_contra hno
    push Not at hno
    have hdep : ∀ i ∈ R, OIBridge.RegionTower.DependsOnlyOn (fun s => φ s i) R :=
      fun i hi => dependsOnlyOn_of_not_reads φ i R (hno i hi)
    have key : ∀ t : ℕ, ∀ i ∈ R, (φ^[t] x) i = (φ^[t] x') i := by
      intro t
      induction t with
      | zero => intro i hi; simp [hx i hi, hx' i hi]
      | succ t ih =>
        intro i hi
        rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
        exact hdep i hi _ _ ih
    exact hne (key t i hi)
  · rintro ⟨i, hi, j, hj, s, s', hss', hne⟩
    refine ⟨fun k => s k.1, 1, s, s', fun _ _ => rfl, fun k hk => ?_, i, hi, hne⟩
    exact (hss' k fun e => hj (e ▸ hk)).symm

end Lattice

section Wave

open OIBridge.SubstratumInterfaceAudit (dir waveF waveRule)
open OIBridge.SecondOrderCircuit (leap curOf)

/-- For `L ≥ 3` the unit step along axis `k` arises from exactly one direction. -/
theorem dir_eq_single_iff {d L : ℕ} (hL : 3 ≤ L) (p : Fin d × Bool) (k : Fin d) :
    dir d L p = Pi.single k 1 ↔ p = (k, true) := by
  have : Fact (1 < L) := ⟨by omega⟩
  rcases p with ⟨k', b⟩
  cases b
  · simp only [dir, Bool.false_eq_true, if_false, Prod.mk.injEq, Bool.false_eq_true, and_false,
      iff_false]
    intro h
    have hk := congrFun h k
    by_cases hkk : k' = k
    · subst hkk
      simp only [Pi.neg_apply, Pi.single_eq_same] at hk
      have h2 : ((2 : ℕ) : ZMod L) = 0 := by
        push_cast
        linear_combination -hk
      rw [ZMod.natCast_eq_zero_iff] at h2
      have := Nat.le_of_dvd (by norm_num) h2
      omega
    · simp [Ne.symm hkk] at hk
  · simp only [dir, if_true, Prod.mk.injEq, and_true]
    constructor
    · intro h
      by_contra hne
      have := congrFun h k'
      simp [hne] at this
    · rintro rfl
      rfl

/-- For `L ≥ 3`, under the wave rule with alphabet `ZMod 2` and `α = 1`, every site reads its
forward neighbour along each axis. -/
theorem wave_reads {d L : ℕ} [NeZero L] (hL : 3 ≤ L) (i : Fin d → ZMod L) (k : Fin d) :
    Reads (leap (waveRule d L 2 1).F) i (i + Pi.single k 1) := by
  set j := i + Pi.single k 1
  let s : (Fin d → ZMod L) → ZMod 2 × ZMod 2 := fun _ => (0, 0)
  refine ⟨s, Function.update s j (0, 1), fun m hm => (Function.update_of_ne hm _ _).symm, ?_⟩
  intro h
  have h2 := congrArg Prod.snd h
  have hsum : ∀ c : (Fin d → ZMod L) → ZMod 2,
      (waveRule d L 2 1).F c i = ∑ p : Fin d × Bool, c (i + dir d L p) := by
    intro c
    show (1 : ZMod 2) * _ = _
    rw [one_mul]
  simp only [OIBridge.SecondOrderCircuit.leap_apply] at h2
  rw [hsum, hsum] at h2
  have hc1 : ∀ p : Fin d × Bool,
      curOf (Function.update s j (0, 1)) (i + dir d L p) = if p = (k, true) then 1 else 0 := by
    intro p
    rw [OIBridge.SecondOrderCircuit.curOf_apply, Function.update_apply]
    have : (i + dir d L p = j) ↔ p = (k, true) := by
      rw [add_right_inj]
      exact dir_eq_single_iff hL p k
    by_cases hp : p = (k, true)
    · rw [if_pos (this.2 hp), if_pos hp]
    · rw [if_neg (fun e => hp (this.1 e)), if_neg hp]
  have hc0 : ∀ p : Fin d × Bool, curOf s (i + dir d L p) = 0 := fun _ => rfl
  simp only [hc0, hc1, Finset.sum_const_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true] at h2
  have hsi : (Function.update s j (0, 1) i).1 = 0 := by
    rw [Function.update_apply]
    split_ifs <;> rfl
  rw [hsi] at h2
  exact absurd h2 (by decide)

/-- On the torus, a nonempty region closed under every forward axis step is everything. -/
theorem torus_boundary {d L : ℕ} [NeZero L] (R : Finset (Fin d → ZMod L)) (hR : R.Nonempty)
    (hRu : R ≠ Finset.univ) : ∃ i ∈ R, ∃ k : Fin d, i + Pi.single k 1 ∉ R := by
  by_contra hno
  push Not at hno
  have hn : ∀ (n : ℕ) (k : Fin d) (i), i ∈ R → i + n • (Pi.single k 1 : Fin d → ZMod L) ∈ R := by
    intro n k
    induction n with
    | zero => intro i hi; simpa using hi
    | succ n ih =>
      intro i hi
      rw [succ_nsmul, ← add_assoc]
      exact hno _ (ih i hi) k
  have hsingle : ∀ (k : Fin d) (a : ZMod L) (i), i ∈ R → i + Pi.single k a ∈ R := by
    intro k a i hi
    have : (Pi.single k a : Fin d → ZMod L) = a.val • (Pi.single k 1 : Fin d → ZMod L) := by
      funext m
      by_cases hm : m = k
      · subst hm; simp
      · simp [hm]
    rw [this]
    exact hn _ k i hi
  have hall : ∀ (v : Fin d → ZMod L) (i), i ∈ R → i + v ∈ R := by
    intro v
    have hs : ∀ S : Finset (Fin d), ∀ i ∈ R, i + ∑ k ∈ S, Pi.single k (v k) ∈ R := by
      intro S
      induction S using Finset.induction_on with
      | empty => intro i hi; simpa using hi
      | insert a S haS ih =>
        intro i hi
        rw [Finset.sum_insert haS]
        have e : ∀ x y : Fin d → ZMod L, i + (x + y) = (i + y) + x := fun x y => by abel
        rw [e]
        exact hsingle a (v a) _ (ih i hi)
    intro i hi
    have := hs Finset.univ i hi
    rwa [Finset.univ_sum_single] at this
  obtain ⟨i₀, hi₀⟩ := hR
  apply hRu
  ext y
  simp only [Finset.mem_univ, iff_true]
  have := hall (y - i₀) i₀ hi₀
  rwa [add_sub_cancel] at this

/-- **OF-1.4, instance (conditional on ledger item (xiii)).** For `L ≥ 3`, under the wave rule
with alphabet `ZMod 2` and `α = 1`, every proper nonempty region of the torus registers some
function of its complement. -/
theorem wave_region_registers {d L : ℕ} [NeZero L] (hL : 3 ≤ L) (R : Finset (Fin d → ZMod L))
    (hR : R.Nonempty) (hRu : R ≠ Finset.univ) :
    ∃ r t, RegionFormsRecord (leap (waveRule d L 2 1).F) R r t := by
  obtain ⟨i, hi, k, hk⟩ := torus_boundary R hR hRu
  exact (region_formsRecord_iff _ R).2 ⟨i, hi, _, hk, wave_reads hL i k⟩

/-- At `L = 2` the wave rule with alphabet `ZMod 2` is identically zero. -/
theorem waveF_L2_eq_zero (d : ℕ) (c : (Fin d → ZMod 2) → ZMod 2) (i : Fin d → ZMod 2) :
    (waveRule d 2 2 1).F c i = 0 := by
  show (1 : ZMod 2) * ∑ p : Fin d × Bool, c (i + dir d 2 p) = 0
  rw [one_mul, Fintype.sum_prod_type]
  refine Finset.sum_eq_zero fun k _ => ?_
  rw [Fintype.sum_bool]
  have : dir d 2 (k, false) = dir d 2 (k, true) := by
    simp only [dir, Bool.false_eq_true, if_false, if_true]
    funext m
    exact CharTwo.neg_eq _
  rw [this]
  exact CharTwo.add_self_eq_zero _

/-- **OF-1.4, control.** At `L = 2` the two neighbours along an axis coincide, the wave rule with
alphabet `ZMod 2` vanishes, every site is decoupled, and no region registers. -/
theorem wave_L2_no_register (d : ℕ) (R : Finset (Fin d → ZMod 2))
    (r : R → ZMod 2 × ZMod 2) (t : ℕ) :
    ¬ RegionFormsRecord (leap (waveRule d 2 2 1).F) R r t := by
  intro h
  obtain ⟨i, hi, j, hj, s, s', hss', hne⟩ := (region_formsRecord_iff _ R).1 ⟨r, t, h⟩
  apply hne
  simp only [OIBridge.SecondOrderCircuit.leap_apply, waveF_L2_eq_zero]
  rw [hss' i fun e => hj (e ▸ hi)]

end Wave

section Autonomous

variable {V A : Type*} [Finite V] [Finite A] [Nonempty A]

omit [Finite A] in
theorem autonomous_holder_bijective (φ : {φ : Equiv.Perm (V × A) // VAutonomous ⇑φ}) :
    Function.Bijective fun v => (φ.1 (v, Classical.arbitrary A)).1 := by
  refine ⟨Finite.injective_iff_surjective.2 ?_, ?_⟩ <;>
  · intro w
    obtain ⟨⟨v, a⟩, hva⟩ := φ.1.surjective (w, Classical.arbitrary A)
    exact ⟨v, (φ.2 v _ a).trans (congrArg Prod.fst hva)⟩

omit [Finite V] [Nonempty A] in
theorem autonomous_fibre_bijective (φ : {φ : Equiv.Perm (V × A) // VAutonomous ⇑φ}) (v : V) :
    Function.Bijective fun a => (φ.1 (v, a)).2 := by
  have hinj : Function.Injective fun a => (φ.1 (v, a)).2 := by
    intro a a' h
    have := φ.1.injective (Prod.ext (φ.2 v a a') h)
    exact (Prod.mk.inj this).2
  exact ⟨hinj, Finite.injective_iff_surjective.1 hinj⟩

/-- The holder-autonomous bijections of `V × A` are exactly the shears `(v, a) ↦ (g v, τ v a)`. -/
noncomputable def autonomousEquiv :
    {φ : Equiv.Perm (V × A) // VAutonomous ⇑φ} ≃ Equiv.Perm V × (V → Equiv.Perm A) where
  toFun φ := (Equiv.ofBijective _ (autonomous_holder_bijective φ),
    fun v => Equiv.ofBijective _ (autonomous_fibre_bijective φ v))
  invFun p := ⟨Equiv.prodShear p.1 p.2, fun _ _ _ => rfl⟩
  left_inv φ := by
    refine Subtype.ext (Equiv.ext fun s => ?_)
    obtain ⟨v, a⟩ := s
    exact Prod.ext (φ.2 v _ a) rfl
  right_inv p := Prod.ext (Equiv.ext fun _ => rfl) (funext fun _ => Equiv.ext fun _ => rfl)

/-- **OF-1.5.** The holder-autonomous bijections of `V × A` number `|V|! (|A|!)^|V|`. -/
theorem card_autonomous :
    Nat.card {φ : Equiv.Perm (V × A) // VAutonomous ⇑φ} =
      (Nat.card V).factorial * (Nat.card A).factorial ^ Nat.card V := by
  rw [Nat.card_congr autonomousEquiv, Nat.card_prod, Nat.card_perm, Nat.card_fun, Nat.card_perm]

end Autonomous

section LinRecNative

open OIBridge.SecondOrderCircuit (leap curOf)
open OIBridge.SubstratumInterfaceAudit (waveRule waveF)

variable {ι Q : Type} [DecidableEq ι] [AddCommGroup Q]

/-- The second-order step `leap F` is additive when `F` is. -/
def leapHom (F : (ι → Q) →+ (ι → Q)) : (ι → Q × Q) →+ (ι → Q × Q) where
  toFun := leap ⇑F
  map_zero' := by
    funext i
    have h0 : curOf (0 : ι → Q × Q) = 0 := rfl
    simp only [OIBridge.SecondOrderCircuit.leap_apply, h0, map_zero]
    simp
  map_add' x y := by
    funext i
    have hc : curOf (x + y) = curOf x + curOf y := rfl
    simp only [OIBridge.SecondOrderCircuit.leap_apply, hc, map_add]
    refine Prod.ext rfl ?_
    show F (curOf x) i + F (curOf y) i - ((x i).1 + (y i).1) =
      (F (curOf x) i - (x i).1) + (F (curOf y) i - (y i).1)
    abel

omit [DecidableEq ι] in
theorem coe_leapHom (F : (ι → Q) →+ (ι → Q)) : ⇑(leapHom F) = leap ⇑F := rfl

/-- The sites split into a holder region `H`, a target region `T` and the environment. -/
def regionSplit {X : Type} [AddCommGroup X] (H T : Finset ι) (hHT : Disjoint H T) :
    (ι → X) ≃+ ((H → X) × ((T → X) × ({i : ι // i ∉ H ∧ i ∉ T} → X))) where
  toFun x := (fun i : H => x i, fun i : T => x i, fun i : {i : ι // i ∉ H ∧ i ∉ T} => x i)
  invFun y i :=
    if hi : i ∈ H then y.1 ⟨i, hi⟩ else if ht : i ∈ T then y.2.1 ⟨i, ht⟩ else y.2.2 ⟨i, hi, ht⟩
  left_inv x := by
    funext i
    dsimp only
    split_ifs <;> rfl
  right_inv y := by
    obtain ⟨h, t, e⟩ := y
    refine Prod.ext (funext fun i => ?_) (Prod.ext (funext fun i => ?_) (funext fun i => ?_))
    · simp [i.2]
    · have : (i : ι) ∉ H := Finset.disjoint_right.1 hHT i.2
      simp [this, i.2]
    · simp [i.2.1, i.2.2]
  map_add' _ _ := rfl

theorem regionSplit_apply {X : Type} [AddCommGroup X] (H T : Finset ι) (hHT : Disjoint H T)
    (x : ι → X) :
    regionSplit H T hHT x =
      (fun i : H => x i, fun i : T => x i, fun i : {i : ι // i ∉ H ∧ i ∉ T} => x i) := rfl

/-- The native step in the split coordinates. -/
def splitDyn (F : (ι → Q) →+ (ι → Q)) (H T : Finset ι) (hHT : Disjoint H T) :
    AddMonoid.End ((H → Q × Q) × ((T → Q × Q) × ({i : ι // i ∉ H ∧ i ∉ T} → Q × Q))) :=
  (regionSplit H T hHT).toAddMonoidHom.comp
    ((leapHom F).comp (regionSplit H T hHT).symm.toAddMonoidHom)

theorem splitDyn_iterate (F : (ι → Q) →+ (ι → Q)) (H T : Finset ι) (hHT : Disjoint H T)
    (t : ℕ) (s) :
    (⇑(splitDyn F H T hHT))^[t] s =
      regionSplit H T hHT ((leap ⇑F)^[t] ((regionSplit H T hHT).symm s)) := by
  induction t generalizing s with
  | zero => simp
  | succ t ih =>
    have key : (regionSplit H T hHT).symm (splitDyn F H T hHT s) =
        leap ⇑F ((regionSplit H T hHT).symm s) :=
      (regionSplit H T hHT).symm_apply_apply _
    rw [Function.iterate_succ_apply, ih, Function.iterate_succ_apply, key]

/-- **LIN-REC on the native second-order update.** With the holder region `H` started in `r`
and the target `T` and every other site free, a quantity `f` of the target's initial phase-space
state is recorded by the holder's state after `t` steps of `leap ⇑F` iff `f` is constant on the
cosets of `{a | M_t a ∈ range N_t}` of the split dynamics. -/
theorem lin_rec_native {R : Type*} (F : (ι → Q) →+ (ι → Q)) (H T : Finset ι)
    (hHT : Disjoint H T) (t : ℕ) (r : H → Q × Q) (f : (T → Q × Q) → R) :
    (∃ dec : (H → Q × Q) → R, ∀ x : ι → Q × Q, (∀ i (hi : i ∈ H), x i = r ⟨i, hi⟩) →
        dec (fun i : H => (leap ⇑F)^[t] x i) = f (fun i : T => x i)) ↔
      ∀ a a' : T → Q × Q,
        linM (splitDyn F H T hHT) t (a - a') ∈ (linN (splitDyn F H T hHT) t).range →
          f a = f a' := by
  rw [← lin_rec_dynamics (splitDyn F H T hHT) t r f]
  constructor
  · rintro ⟨dec, hdec⟩
    refine ⟨dec, fun s hs => ?_⟩
    change s.1 = r at hs
    set x := (regionSplit H T hHT).symm s
    have hx : regionSplit H T hHT x = s := AddEquiv.apply_symm_apply _ s
    have hH : ∀ i (hi : i ∈ H), x i = r ⟨i, hi⟩ := by
      intro i hi
      rw [← hs, ← hx]
      rfl
    rw [splitDyn_iterate, ← hx, AddEquiv.symm_apply_apply]
    exact hdec x hH
  · rintro ⟨dec, hdec⟩
    refine ⟨dec, fun x hx => ?_⟩
    have hs : (regionSplit H T hHT x).1 = r := funext fun i => hx i.1 i.2
    have := hdec (regionSplit H T hHT x) hs
    rw [splitDyn_iterate, AddEquiv.symm_apply_apply] at this
    exact this

/-- The wave rule is additive. -/
def waveHom (d L q : ℕ) (α : ZMod q) :
    ((Fin d → ZMod L) → ZMod q) →+ ((Fin d → ZMod L) → ZMod q) where
  toFun := waveF d L q α
  map_zero' := by
    funext i
    simp [waveF]
  map_add' c c' := by
    funext i
    simp [waveF, Finset.sum_add_distrib, mul_add]

theorem coe_waveHom (d L q : ℕ) (α : ZMod q) : ⇑(waveHom d L q α) = (waveRule d L q α).F :=
  rfl

/-- **LIN-REC on the selected model's update** (`waveRule`, alphabet `ZMod 2`, `α = 1`): a
theorem about the kernel definition; its reading as the substratum's own update is conditional on
ledger item (xiii). -/
theorem lin_rec_wave {R : Type*} (d L : ℕ) [NeZero L] (H T : Finset (Fin d → ZMod L))
    (hHT : Disjoint H T) (t : ℕ) (r : H → ZMod 2 × ZMod 2) (f : (T → ZMod 2 × ZMod 2) → R) :
    (∃ dec : (H → ZMod 2 × ZMod 2) → R, ∀ x : (Fin d → ZMod L) → ZMod 2 × ZMod 2,
        (∀ i (hi : i ∈ H), x i = r ⟨i, hi⟩) →
        dec (fun i : H =>
          (⇑(OIBridge.SecondOrderDrive.ruleDynamics (waveRule d L 2 1)).φ)^[t] x i) =
          f (fun i : T => x i)) ↔
      ∀ a a' : T → ZMod 2 × ZMod 2,
        linM (splitDyn (waveHom d L 2 1) H T hHT) t (a - a') ∈
          (linN (splitDyn (waveHom d L 2 1) H T hHT) t).range → f a = f a' := by
  have hφ : ⇑(OIBridge.SecondOrderDrive.ruleDynamics (waveRule d L 2 1)).φ =
      leap ⇑(waveHom d L 2 1) := rfl
  rw [hφ]
  exact lin_rec_native (waveHom d L 2 1) H T hHT t r f

end LinRecNative

section Readout

variable {V A W Q : Type*}

/-- OF-3.1 as first registered, without `[Nonempty V]`, is refuted at `V = Empty`, `W = Unit`:
the cardinality condition holds and no decoder `Unit → Empty` exists. -/
theorem ready_copy_iff_counterexample :
    Fintype.card Empty ≤ Fintype.card Unit ∧
      ¬ ∃ ψ : Equiv.Perm (Empty × Unit), (∀ v, (ψ (v, ())).1 = v) ∧
        HoldsRecord (⇑ψ) Prod.snd {s | s.2 = ()} 1 Prod.fst := by
  refine ⟨by simp, ?_⟩
  rintro ⟨_, _, d, _⟩
  exact (d ()).elim

/-- **OF-3.1.** For a nonempty holder, a ready reader can copy the holder's state without
changing it iff `|V| ≤ |W|`. -/
theorem ready_copy_iff [Fintype V] [Fintype W] [DecidableEq V] [DecidableEq W] [Nonempty V]
    (w₀ : W) :
    (∃ ψ : Equiv.Perm (V × W), (∀ v, (ψ (v, w₀)).1 = v) ∧
        HoldsRecord (⇑ψ) Prod.snd {s | s.2 = w₀} 1 Prod.fst) ↔
      Fintype.card V ≤ Fintype.card W := by
  constructor
  · rintro ⟨ψ, -, d, hd⟩
    refine Fintype.card_le_of_injective (fun v => (ψ (v, w₀)).2) fun v v' h => ?_
    have h1 := hd (v, w₀) rfl
    have h2 := hd (v', w₀) rfl
    simp only [Function.iterate_one] at h1 h2
    rw [← h1, ← h2]
    exact congrArg d h
  · intro h
    obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le h
    let g : {s : V × W // s.2 = w₀} → V × W := fun s => (s.1.1, e s.1.1)
    have hg : Function.Injective g := by
      rintro ⟨⟨v, w⟩, hw⟩ ⟨⟨v', w'⟩, hw'⟩ h
      have hv : v = v' := congrArg Prod.fst h
      change w = w₀ at hw
      change w' = w₀ at hw'
      subst hv hw hw'
      rfl
    let ψ := Equiv.extendSubtype (p := fun s : V × W => s.2 = w₀) (Equiv.ofInjective g hg)
    have hψ : ∀ v, ψ (v, w₀) = (v, e v) := fun v => by
      show (Equiv.extendSubtype (p := fun s : V × W => s.2 = w₀) (Equiv.ofInjective g hg)) _ = _
      rw [Equiv.extendSubtype_apply_of_mem (p := fun s : V × W => s.2 = w₀)
        (Equiv.ofInjective g hg) (v, w₀) rfl]
      rfl
    refine ⟨ψ, fun v => by rw [hψ], Function.invFun e, ?_⟩
    rintro ⟨v, w⟩ hw
    change w = w₀ at hw
    subst hw
    simp only [Function.iterate_one, hψ]
    exact Function.leftInverse_invFun e.injective v

/-- The holder evolves `t` steps under `φ`, then the reader reads it by one step of `ψ`. -/
def readStage (φ : Equiv.Perm (V × A)) (t : ℕ) (ψ : Equiv.Perm (V × W)) :
    (V × A) × W → (V × A) × W :=
  fun s => (((ψ (((⇑φ)^[t] s.1).1, s.2)).1, ((⇑φ)^[t] s.1).2), (ψ (((⇑φ)^[t] s.1).1, s.2)).2)

/-- **OF-3.1, composite.** The holder keeps its record and the reader acquires it. -/
theorem copy_preserves_record (φ : Equiv.Perm (V × A)) (ψ : Equiv.Perm (V × W))
    (P : Set (V × A)) (t : ℕ) (q : V × A → Q) (w₀ : W)
    (hrec : HoldsRecord (⇑φ) Prod.fst P t q) (hkeep : ∀ v, (ψ (v, w₀)).1 = v)
    (hread : HoldsRecord (⇑ψ) Prod.snd {s | s.2 = w₀} 1 Prod.fst) :
    HoldsRecord (readStage φ t ψ) (fun s => s.1.1) {s | s.1 ∈ P ∧ s.2 = w₀} 1 (fun s => q s.1) ∧
      HoldsRecord (readStage φ t ψ) Prod.snd {s | s.1 ∈ P ∧ s.2 = w₀} 1 (fun s => q s.1) := by
  obtain ⟨d, hd⟩ := hrec
  obtain ⟨dr, hdr⟩ := hread
  refine ⟨⟨d, ?_⟩, ⟨d ∘ dr, ?_⟩⟩
  · rintro ⟨x, w⟩ ⟨hP, hw⟩
    change w = w₀ at hw
    subst hw
    simp only [Function.iterate_one, readStage, hkeep]
    exact hd x hP
  · rintro ⟨x, w⟩ ⟨hP, hw⟩
    change w = w₀ at hw
    subst hw
    have h1 := hdr (((⇑φ)^[t] x).1, w) rfl
    simp only [Function.iterate_one] at h1
    simp only [Function.iterate_one, readStage, Function.comp_apply, h1]
    exact hd x hP

/-- **OF-3.2.** If the interaction leaves the holder unchanged for every reader state, a reader
whose initial state is unconstrained records no nonconstant function of the holder. -/
theorem unready_reader_no_record [Nonempty W] (ψ : Equiv.Perm (V × W))
    (hV : ∀ v w, (ψ (v, w)).1 = v) (t : ℕ) (q : V → Q) (hq : ∃ v v', q v ≠ q v') :
    ¬ HoldsRecord (⇑ψ) Prod.snd Set.univ t (q ∘ Prod.fst) := by
  rintro ⟨d, hd⟩
  obtain ⟨v, v', hne⟩ := hq
  have hV' : ∀ x : V × W, (ψ x).1 = x.1 := fun x => hV x.1 x.2
  have hkeep : ∀ n (s : V × W), ((⇑ψ)^[n] s).1 = s.1 := by
    intro n
    induction n with
    | zero => intro s; rfl
    | succ n ih => intro s; rw [Function.iterate_succ_apply', hV', ih]
  have hval : ∀ u, d (Classical.arbitrary W) = q u := fun u => by
    obtain ⟨s, hs⟩ := (ψ.surjective.iterate t) (u, Classical.arbitrary W)
    have h1 : s.1 = u := by rw [← hkeep t s, hs]
    have h2 := hd s trivial
    rw [hs] at h2
    rw [← h1]
    exact h2
  exact hne ((hval v).symm.trans (hval v'))

/-- The controlled-not on two bits. -/
def cnot : Equiv.Perm (Bool × Bool) :=
  ⟨fun s => (s.1, xor s.1 s.2), fun s => (s.1, xor s.1 s.2),
   by rintro ⟨v, w⟩; cases v <;> cases w <;> rfl, by rintro ⟨v, w⟩; cases v <;> cases w <;> rfl⟩

/-- Control: the controlled-not copies a bit into a ready reader without disturbance. -/
theorem control_cnot_copies :
    (∀ v, (cnot (v, false)).1 = v) ∧ HoldsRecord (⇑cnot) Prod.snd {s | s.2 = false} 1 Prod.fst := by
  refine ⟨fun v => rfl, id, ?_⟩
  rintro ⟨v, w⟩ hw
  change w = false at hw
  subst hw
  cases v <;> rfl

/-- Control: a two-state reader cannot copy a three-state holder. -/
theorem control_reader_too_small (w₀ : Bool) :
    ¬ ∃ ψ : Equiv.Perm (Fin 3 × Bool), (∀ v, (ψ (v, w₀)).1 = v) ∧
        HoldsRecord (⇑ψ) Prod.snd {s | s.2 = w₀} 1 Prod.fst := by
  rw [ready_copy_iff]
  simp

/-- Control: with the reader unconstrained, the controlled-not records nothing. -/
theorem control_cnot_unready : ¬ HoldsRecord (⇑cnot) Prod.snd Set.univ 1 Prod.fst := by
  rintro ⟨d, hd⟩
  have h1 := hd (false, false) trivial
  have h2 := hd (true, true) trivial
  change d false = false at h1
  change d false = true at h2
  rw [h1] at h2
  exact Bool.false_ne_true h2

/-- Control: the swap, which changes the holder, lets an unconstrained reader record it. -/
theorem control_reader_swap :
    HoldsRecord (⇑(Equiv.prodComm Bool Bool)) Prod.snd Set.univ 1 Prod.fst :=
  ⟨id, fun _ _ => rfl⟩

end Readout

section LinPrep

variable {V A E : Type*} [AddCommGroup V] [AddCommGroup A] [AddCommGroup E]

/-- The region-to-region block of an additive dynamics after `t` steps. -/
def linB (φ : AddMonoid.End (V × (A × E))) (t : ℕ) : V →+ V :=
  (AddMonoidHom.fst V (A × E)).comp ((φ ^ t).comp (AddMonoidHom.inl V (A × E)))

/-- The rest-to-region block of an additive dynamics after `t` steps. -/
def linC (φ : AddMonoid.End (V × (A × E))) (t : ℕ) : A × E →+ V :=
  (AddMonoidHom.fst V (A × E)).comp ((φ ^ t).comp (AddMonoidHom.inr V (A × E)))

theorem lin_region (φ : AddMonoid.End (V × (A × E))) (t : ℕ) (v : V) (b : A × E) :
    ((⇑φ)^[t] (v, b)).1 = linB φ t v + linC φ t b := by
  rw [← AddMonoid.End.coe_pow]
  have hs : ((v, b) : V × (A × E)) = (v, 0) + (0, b) := by ext <;> simp
  rw [hs, map_add, Prod.fst_add]
  rfl

/-- **OF-4, additive criterion.** From a ready rest `b`, the region is prepared at time `t` iff
the region-to-region block vanishes; the criterion does not depend on `b`. -/
theorem lin_prep (φ : AddMonoid.End (V × (A × E))) (t : ℕ) (b : A × E) :
    (∃ v₀ : V, ∀ v : V, ((⇑φ)^[t] (v, b)).1 = v₀) ↔ linB φ t = 0 := by
  constructor
  · rintro ⟨v₀, h⟩
    ext v
    have h1 := h v
    have h0 := h 0
    rw [lin_region] at h1 h0
    rw [map_zero, zero_add] at h0
    rw [← h0] at h1
    simpa using h1
  · intro h
    exact ⟨linC φ t b, fun v => by rw [lin_region, h]; simp⟩

/-- **OF-4.2, additive form.** For a bijective additive update, a prepared region is reached from
the rest onto. -/
theorem lin_prep_surjective (φ : AddMonoid.End (V × (A × E))) (hφ : Function.Bijective ⇑φ)
    (t : ℕ) (h : linB φ t = 0) : Function.Surjective (linC φ t) := by
  intro v
  obtain ⟨⟨v', b'⟩, hs⟩ := (hφ.surjective.iterate t) (v, 0)
  refine ⟨b', ?_⟩
  have := lin_region φ t v' b'
  rw [hs, h] at this
  simpa using this.symm

/-- With a trivial rest, a bijective additive update never prepares a nontrivial region. -/
theorem lin_prep_never [Subsingleton A] [Subsingleton E] [Nontrivial V]
    (φ : AddMonoid.End (V × (A × E))) (hφ : Function.Bijective ⇑φ) (t : ℕ) :
    linB φ t ≠ 0 := by
  intro h
  obtain ⟨v, hv⟩ := exists_ne (0 : V)
  obtain ⟨c, hc⟩ := lin_prep_surjective φ hφ t h v
  rw [Subsingleton.elim c 0, map_zero] at hc
  exact hv hc.symm

end LinPrep

section LinPrepNative

open OIBridge.SecondOrderCircuit (leap)
open OIBridge.SubstratumInterfaceAudit (waveRule)

variable {ι Q : Type} [DecidableEq ι] [AddCommGroup Q]

/-- **OF-4 on the native second-order update.** With every site outside `R` fixed at `e`, the
region's state after `t` steps of `leap ⇑F` is the same for every initial state of `R` iff the
region-to-region block of the split dynamics vanishes. -/
theorem lin_prep_native (F : (ι → Q) →+ (ι → Q)) (R : Finset ι) (t : ℕ) (e : ι → Q × Q) :
    (∃ y : R → Q × Q, ∀ x : ι → Q × Q, (∀ i, i ∉ R → x i = e i) →
        (fun i : R => (leap ⇑F)^[t] x i) = y) ↔
      linB (splitDyn F R ∅ (Finset.disjoint_empty_right R)) t = 0 := by
  set hd := Finset.disjoint_empty_right R
  rw [← lin_prep (splitDyn F R ∅ hd) t (regionSplit R ∅ hd e).2]
  constructor
  · rintro ⟨y, hy⟩
    refine ⟨y, fun v => ?_⟩
    set s : (R → Q × Q) × (((∅ : Finset ι) → Q × Q) × ({i : ι // i ∉ R ∧ i ∉ (∅ : Finset ι)} → Q × Q)) :=
      (v, (regionSplit R ∅ hd e).2)
    set x := (regionSplit R ∅ hd).symm s
    have hx : regionSplit R ∅ hd x = s := AddEquiv.apply_symm_apply _ s
    have hxe : ∀ i, i ∉ R → x i = e i := by
      intro i hi
      have := congrFun (congrArg (fun s => s.2.2) hx) ⟨i, hi, by simp⟩
      exact this
    rw [splitDyn_iterate]
    exact hy x hxe
  · rintro ⟨v₀, h⟩
    refine ⟨v₀, fun x hx => ?_⟩
    have hs : (regionSplit R ∅ hd x).2 = (regionSplit R ∅ hd e).2 := by
      exact Prod.ext (funext fun i => (Finset.notMem_empty _ i.2).elim) (funext fun i => hx i i.2.1)
    have := h (regionSplit R ∅ hd x).1
    have hp : (((regionSplit R ∅ hd x).1, (regionSplit R ∅ hd e).2) :
        (R → Q × Q) × (((∅ : Finset ι) → Q × Q) × ({i : ι // i ∉ R ∧ i ∉ (∅ : Finset ι)} → Q × Q))) =
        regionSplit R ∅ hd x := Prod.ext rfl hs.symm
    rw [hp, splitDyn_iterate, AddEquiv.symm_apply_apply] at this
    exact this

/-- **OF-4 on the selected model's update** (`waveRule`, alphabet `ZMod 2`, `α = 1`): a theorem
about the kernel definition; its reading as the substratum's own update is conditional on ledger
items (xiii), (viii) and (x). -/
theorem lin_prep_wave (d L : ℕ) [NeZero L] (R : Finset (Fin d → ZMod L)) (t : ℕ)
    (e : (Fin d → ZMod L) → ZMod 2 × ZMod 2) :
    (∃ y : R → ZMod 2 × ZMod 2, ∀ x : (Fin d → ZMod L) → ZMod 2 × ZMod 2,
        (∀ i, i ∉ R → x i = e i) →
        (fun i : R =>
          (⇑(OIBridge.SecondOrderDrive.ruleDynamics (waveRule d L 2 1)).φ)^[t] x i) = y) ↔
      linB (splitDyn (waveHom d L 2 1) R ∅ (Finset.disjoint_empty_right R)) t = 0 := by
  have hφ : ⇑(OIBridge.SecondOrderDrive.ruleDynamics (waveRule d L 2 1)).φ =
      leap ⇑(waveHom d L 2 1) := rfl
  rw [hφ]
  exact lin_prep_native (waveHom d L 2 1) R t e

end LinPrepNative

section WaveNoPrep

open OIBridge.SecondOrderCircuit (leap)

/-- A one-site initial state on the ring `L = 3`: `(1, 0)` at site `0`, zero elsewhere. -/
def siteOne : (Fin 1 → ZMod 3) → ZMod 2 × ZMod 2 := fun i => if i = 0 then (1, 0) else 0

theorem siteOne_period : (leap ⇑(waveHom 1 3 2 1))^[6] siteOne = siteOne := by
  decide

theorem siteOne_ne (r : ℕ) (hr : r < 6) : (leap ⇑(waveHom 1 3 2 1))^[r] siteOne 0 ≠ 0 := by
  interval_cases r <;> decide

/-- The single site `{0}` of the ring `L = 3` (`d = 1`, `waveRule`, `ZMod 2`, `α = 1`) is never
prepared from a ready rest. -/
theorem wave_noprep_site_L3 (t : ℕ) :
    linB (splitDyn (waveHom 1 3 2 1) {0} ∅ (Finset.disjoint_empty_right _)) t ≠ 0 := by
  intro h
  obtain ⟨y, hy⟩ := (lin_prep_native (waveHom 1 3 2 1) {0} t 0).2 h
  have h0 := congrFun (hy 0 fun _ _ => rfl) ⟨0, Finset.mem_singleton_self _⟩
  have h1 := congrFun (hy siteOne fun i hi => by
    simp only [Finset.mem_singleton] at hi
    simp [siteOne, hi]) ⟨0, Finset.mem_singleton_self _⟩
  have hz : ∀ n, (leap ⇑(waveHom 1 3 2 1))^[n] (0 : (Fin 1 → ZMod 3) → ZMod 2 × ZMod 2) = 0 := by
    exact Function.iterate_fixed (f := leap ⇑(waveHom 1 3 2 1)) (map_zero (leapHom _))
  have hq : ∀ q, (leap ⇑(waveHom 1 3 2 1))^[6 * q] siteOne = siteOne := by
    intro q
    induction q with
    | zero => rfl
    | succ q ih => rw [Nat.mul_succ, Function.iterate_add_apply, siteOne_period, ih]
  simp only [hz] at h0
  rw [← h0, ← Nat.mod_add_div t 6, Function.iterate_add_apply, hq] at h1
  exact siteOne_ne (t % 6) (Nat.mod_lt _ (by norm_num)) h1

end WaveNoPrep

section LinPrepWeak

variable {V A E W : Type*} [AddCommGroup V] [AddCommGroup A] [AddCommGroup E] [AddCommGroup W]

/-- **OF-4, a quantity of the region.** From a ready rest `b`, an additive quantity `p` of the
region is prepared at time `t` iff `p ∘ linB φ t = 0`. -/
theorem lin_prep_proj (φ : AddMonoid.End (V × (A × E))) (t : ℕ) (b : A × E) (p : V →+ W) :
    (∃ w₀ : W, ∀ v : V, p ((⇑φ)^[t] (v, b)).1 = w₀) ↔ p.comp (linB φ t) = 0 := by
  constructor
  · rintro ⟨w₀, h⟩
    ext v
    have h1 := h v
    have h0 := h 0
    rw [lin_region, map_add] at h1 h0
    rw [map_zero, map_zero, zero_add] at h0
    rw [← h0] at h1
    simpa using h1
  · intro h
    refine ⟨p (linC φ t b), fun v => ?_⟩
    have hv := DFunLike.congr_fun h v
    simp only [AddMonoidHom.comp_apply, AddMonoidHom.zero_apply] at hv
    rw [lin_region, map_add, hv, zero_add]

end LinPrepWeak

section LinPrepWeakNative

open OIBridge.SecondOrderCircuit (leap)
open OIBridge.SubstratumInterfaceAudit (waveRule)

variable {ι Q W : Type} [DecidableEq ι] [AddCommGroup Q] [AddCommGroup W]

/-- In the leap form the previous slot at `t + 1` is the current slot at `t`. -/
theorem leap_prev_succ (F : (ι → Q) → (ι → Q)) (x : ι → Q × Q) (t : ℕ) (i : ι) :
    ((leap F)^[t + 1] x i).1 = ((leap F)^[t] x i).2 := by
  rw [Function.iterate_succ_apply', OIBridge.SecondOrderCircuit.leap_apply]

/-- The current slot of a region's state. -/
def curR (R : Finset ι) : (R → Q × Q) →+ (R → Q) :=
  AddMonoidHom.compLeft (AddMonoidHom.snd Q Q) R

/-- `lin_prep_proj` on the native second-order update. -/
theorem lin_prep_proj_native (F : (ι → Q) →+ (ι → Q)) (R : Finset ι) (t : ℕ) (e : ι → Q × Q)
    (p : (R → Q × Q) →+ W) :
    (∃ w₀ : W, ∀ x : ι → Q × Q, (∀ i, i ∉ R → x i = e i) →
        p (fun i : R => (leap ⇑F)^[t] x i) = w₀) ↔
      p.comp (linB (splitDyn F R ∅ (Finset.disjoint_empty_right R)) t) = 0 := by
  set hd := Finset.disjoint_empty_right R
  rw [← lin_prep_proj (splitDyn F R ∅ hd) t (regionSplit R ∅ hd e).2 p]
  constructor
  · rintro ⟨w₀, hy⟩
    refine ⟨w₀, fun v => ?_⟩
    set s : (R → Q × Q) × (((∅ : Finset ι) → Q × Q) × ({i : ι // i ∉ R ∧ i ∉ (∅ : Finset ι)} → Q × Q)) :=
      (v, (regionSplit R ∅ hd e).2)
    set x := (regionSplit R ∅ hd).symm s
    have hx : regionSplit R ∅ hd x = s := AddEquiv.apply_symm_apply _ s
    have hxe : ∀ i, i ∉ R → x i = e i := by
      intro i hi
      have := congrFun (congrArg (fun s => s.2.2) hx) ⟨i, hi, by simp⟩
      exact this
    rw [splitDyn_iterate]
    exact hy x hxe
  · rintro ⟨w₀, h⟩
    refine ⟨w₀, fun x hx => ?_⟩
    have hs : (regionSplit R ∅ hd x).2 = (regionSplit R ∅ hd e).2 := by
      exact Prod.ext (funext fun i => (Finset.notMem_empty _ i.2).elim) (funext fun i => hx i i.2.1)
    have := h (regionSplit R ∅ hd x).1
    have hp : (((regionSplit R ∅ hd x).1, (regionSplit R ∅ hd e).2) :
        (R → Q × Q) × (((∅ : Finset ι) → Q × Q) × ({i : ι // i ∉ R ∧ i ∉ (∅ : Finset ι)} → Q × Q))) =
        regionSplit R ∅ hd x := Prod.ext rfl hs.symm
    rw [hp, splitDyn_iterate, AddEquiv.symm_apply_apply] at this
    exact this

/-- **The `t = 1` reason.** In the leap form one step copies the region's current slot into its
previous slot, and writes minus the previous slot into the current slot: neither the region nor
its current slice is prepared at `t = 1`. -/
theorem lin_prep_native_one [Nontrivial Q] (F : (ι → Q) →+ (ι → Q)) (R : Finset ι)
    (hR : R.Nonempty) :
    linB (splitDyn F R ∅ (Finset.disjoint_empty_right R)) 1 ≠ 0 ∧
      (curR R).comp (linB (splitDyn F R ∅ (Finset.disjoint_empty_right R)) 1) ≠ 0 := by
  obtain ⟨i, hi⟩ := hR
  obtain ⟨q, hq⟩ := exists_ne (0 : Q)
  have hz : leap ⇑F (0 : ι → Q × Q) = 0 := map_zero (leapHom F)
  have hout : ∀ (a : Q × Q), ∀ j, j ∉ R →
      (fun k => if k ∈ R then a else 0 : ι → Q × Q) j = (0 : ι → Q × Q) j := by
    intro a j hj
    simp [hj]
  constructor
  · intro h
    obtain ⟨y, hy⟩ := (lin_prep_native F R 1 0).2 h
    have h0 := congrFun (hy 0 fun _ _ => rfl) ⟨i, hi⟩
    have h1 := congrFun (hy _ (hout (0, q))) ⟨i, hi⟩
    simp only [Function.iterate_one, hz] at h0 h1
    have := congrArg Prod.fst (h1.trans h0.symm)
    simp [OIBridge.SecondOrderCircuit.leap_apply, hi] at this
    exact hq this
  · intro h
    obtain ⟨w, hy⟩ := (lin_prep_proj_native F R 1 0 (curR R)).2 h
    have h0 := congrFun (hy 0 fun _ _ => rfl) ⟨i, hi⟩
    have h1 := congrFun (hy _ (hout (q, 0))) ⟨i, hi⟩
    simp only [Function.iterate_one, hz] at h0 h1
    have := h1.trans h0.symm
    change (leap ⇑F (fun k => if k ∈ R then (q, 0) else 0) i).2 = ((0 : ι → Q × Q) i).2 at this
    have hc : OIBridge.SecondOrderCircuit.curOf (fun k => if k ∈ R then ((q, 0) : Q × Q) else 0) =
        0 := by
      funext k
      by_cases hk : k ∈ R <;> simp [hk]
    simp only [OIBridge.SecondOrderCircuit.leap_apply, hc, map_zero, hi, if_true] at this
    simp at this
    exact hq this

/-- `lin_prep_proj` on the selected model's update (`waveRule`, `ZMod 2`, `α = 1`); its reading as
the substratum's own update is conditional on ledger items (xiii), (viii) and (x). -/
theorem lin_prep_proj_wave (d L : ℕ) [NeZero L]
    (R : Finset (Fin d → ZMod L)) (t : ℕ) (e : (Fin d → ZMod L) → ZMod 2 × ZMod 2)
    (p : (R → ZMod 2 × ZMod 2) →+ W) :
    (∃ w₀ : W, ∀ x : (Fin d → ZMod L) → ZMod 2 × ZMod 2, (∀ i, i ∉ R → x i = e i) →
        p (fun i : R =>
          (⇑(OIBridge.SecondOrderDrive.ruleDynamics (waveRule d L 2 1)).φ)^[t] x i) = w₀) ↔
      p.comp (linB (splitDyn (waveHom d L 2 1) R ∅ (Finset.disjoint_empty_right R)) t) = 0 := by
  have hφ : ⇑(OIBridge.SecondOrderDrive.ruleDynamics (waveRule d L 2 1)).φ =
      leap ⇑(waveHom d L 2 1) := rfl
  rw [hφ]
  exact lin_prep_proj_native (waveHom d L 2 1) R t e p

/-- A one-site initial state on the ring `L = 3`: `(1, 1)` at site `0`, zero elsewhere. -/
def siteBoth : (Fin 1 → ZMod 3) → ZMod 2 × ZMod 2 := fun i => if i = 0 then (1, 1) else 0

theorem siteBoth_period : (leap ⇑(waveHom 1 3 2 1))^[3] siteBoth = siteBoth := by
  decide

theorem siteBoth_ne (r : ℕ) (hr : r < 3) : ((leap ⇑(waveHom 1 3 2 1))^[r] siteBoth 0).2 ≠ 0 := by
  interval_cases r <;> decide

/-- The current slot of the single site `{0}` of the ring `L = 3` is never prepared. -/
theorem wave_noslice_site_L3 (t : ℕ) :
    (curR ({0} : Finset (Fin 1 → ZMod 3)) (Q := ZMod 2)).comp
      (linB (splitDyn (waveHom 1 3 2 1) {0} ∅ (Finset.disjoint_empty_right _)) t) ≠ 0 := by
  intro h
  obtain ⟨w, hy⟩ := (lin_prep_proj_native (waveHom 1 3 2 1) {0} t 0 (curR _)).2 h
  have h0 := hy 0 fun _ _ => rfl
  have h1 := hy siteBoth fun i hi => by
    simp only [Finset.mem_singleton] at hi
    simp [siteBoth, hi]
  have h2 := congrFun (h1.trans h0.symm) ⟨0, Finset.mem_singleton_self _⟩
  change ((leap ⇑(waveHom 1 3 2 1))^[t] siteBoth 0).2 =
    ((leap ⇑(waveHom 1 3 2 1))^[t] (0 : (Fin 1 → ZMod 3) → ZMod 2 × ZMod 2) 0).2 at h2
  have hz : (leap ⇑(waveHom 1 3 2 1))^[t] (0 : (Fin 1 → ZMod 3) → ZMod 2 × ZMod 2) = 0 :=
    Function.iterate_fixed (f := leap ⇑(waveHom 1 3 2 1)) (map_zero (leapHom _)) t
  have hq : ∀ q, (leap ⇑(waveHom 1 3 2 1))^[3 * q] siteBoth = siteBoth := by
    intro q
    induction q with
    | zero => rfl
    | succ q ih => rw [Nat.mul_succ, Function.iterate_add_apply, siteBoth_period, ih]
  rw [hz, ← Nat.mod_add_div t 3, Function.iterate_add_apply, hq] at h2
  exact siteBoth_ne (t % 3) (Nat.mod_lt _ (by norm_num)) h2

/-- On the ring `L = 4`, the parity `π₀ + c₁` of the pair `{0, 1}` is prepared at `t = 2`. -/
theorem wave_func_prep_L4 :
    ∃ p : (({0, 1} : Finset (Fin 1 → ZMod 4)) → ZMod 2 × ZMod 2) →+ ZMod 2, p ≠ 0 ∧
      p.comp (linB (splitDyn (waveHom 1 4 2 1) {0, 1} ∅ (Finset.disjoint_empty_right _)) 2) = 0 := by
  have m0 : (0 : Fin 1 → ZMod 4) ∈ ({0, 1} : Finset (Fin 1 → ZMod 4)) := by simp
  have m1 : (1 : Fin 1 → ZMod 4) ∈ ({0, 1} : Finset (Fin 1 → ZMod 4)) := by simp
  let p : (({0, 1} : Finset (Fin 1 → ZMod 4)) → ZMod 2 × ZMod 2) →+ ZMod 2 :=
    { toFun := fun y => (y ⟨0, m0⟩).2 + (y ⟨1, m1⟩).1
      map_zero' := by simp
      map_add' := fun y y' => by simp only [Pi.add_apply, Prod.snd_add, Prod.fst_add]; abel }
  refine ⟨p, fun hp => ?_, ?_⟩
  · have := DFunLike.congr_fun hp (fun _ => ((0 : ZMod 2), (1 : ZMod 2)))
    change (1 : ZMod 2) + 0 = 0 at this
    exact absurd this (by decide)
  · rw [← lin_prep_proj_native (waveHom 1 4 2 1) {0, 1} 2 0 p]
    refine ⟨0, fun x hx => ?_⟩
    have hx' : x = fun j => if j = 0 then x 0 else if j = 1 then x 1 else 0 := by
      funext j
      by_cases h0 : j = 0
      · simp [h0]
      by_cases h1 : j = 1
      · subst h1
        rw [if_neg h0, if_pos rfl]
      have : j ∉ ({0, 1} : Finset (Fin 1 → ZMod 4)) := by simp [h0, h1]
      simp [h0, h1, hx j this]
    have key : ∀ a b : ZMod 2 × ZMod 2,
        ((leap ⇑(waveHom 1 4 2 1))^[2]
            (fun j => if j = 0 then a else if j = 1 then b else 0) 0).2 +
          ((leap ⇑(waveHom 1 4 2 1))^[2]
            (fun j => if j = 0 then a else if j = 1 then b else 0) 1).1 = 0 := by
      decide
    rw [hx']
    exact key (x 0) (x 1)

end LinPrepWeakNative

section PrepControls

/-- The swap of the region with one rest coordinate. -/
def prepSwap : AddMonoid.End (ZMod 2 × (ZMod 2 × ZMod 2)) where
  toFun s := (s.2.1, (s.1, s.2.2))
  map_zero' := rfl
  map_add' _ _ := rfl

/-- Control (positive): the swap prepares the region in one step. -/
theorem control_prep_swap :
    linB prepSwap 1 = 0 ∧ ∀ b, ∃ v₀ : ZMod 2, ∀ v, (prepSwap (v, b)).1 = v₀ := by
  refine ⟨?_, fun b => ⟨b.1, fun _ => rfl⟩⟩
  ext v
  simp [linB, pow_one]
  rfl

/-- Control (negative): the identity never prepares. -/
theorem control_prep_identity (t : ℕ) :
    linB (1 : AddMonoid.End (ZMod 2 × (ZMod 2 × ZMod 2))) t ≠ 0 := by
  intro h
  have := DFunLike.congr_fun h 1
  simp only [linB, one_pow, AddMonoidHom.comp_apply, AddMonoidHom.zero_apply] at this
  change (1 : ZMod 2) = 0 at this
  exact absurd this (by decide)

end PrepControls

section Copy

variable {V A E : Type*} [AddCommGroup V] [AddCommGroup A] [AddCommGroup E]

/-- The holder-to-outside block of an additive dynamics after `t` steps. -/
def linX (φ : AddMonoid.End (V × (A × E))) (t : ℕ) : V →+ A × E :=
  (AddMonoidHom.snd V (A × E)).comp ((φ ^ t).comp (AddMonoidHom.inl V (A × E)))

/-- The target-to-outside block of an additive dynamics after `t` steps. -/
def linY (φ : AddMonoid.End (V × (A × E))) (t : ℕ) : A →+ A × E :=
  (AddMonoidHom.snd V (A × E)).comp ((φ ^ t).comp
    ((AddMonoidHom.inr V (A × E)).comp (AddMonoidHom.inl A E)))

/-- The state after `t` steps splits into holder, target and environment contributions. -/
theorem lin_split (φ : AddMonoid.End (V × (A × E))) (t : ℕ) (v : V) (a : A) (e : E) :
    (⇑φ)^[t] (v, (a, e)) = (φ ^ t) (v, 0) + (φ ^ t) (0, (a, 0)) + (φ ^ t) (0, (0, e)) := by
  rw [← AddMonoid.End.coe_pow, ← map_add, ← map_add]
  congr 1
  ext <;> simp

/-- `lin_rec` with the free input's map first and the target's map second. -/
theorem rec_iff_comap {W R : Type*} [AddCommGroup W] (N : V →+ W) (M : A →+ W) (c : W)
    (f : A → R) :
    (∃ dec : W → R, ∀ v a, dec (N v + M a + c) = f a) ↔
      ∀ a a', a - a' ∈ N.range.comap M → f a = f a' := by
  have h : (∃ dec : W → R, ∀ v a, dec (N v + M a + c) = f a) ↔
      (∃ d : W → R, ∀ a v, d (M a + N v + c) = f a) :=
    ⟨fun ⟨d, h⟩ => ⟨d, fun a v => by rw [add_comm (M a)]; exact h v a⟩,
     fun ⟨d, h⟩ => ⟨d, fun v a => by rw [add_comm (N v)]; exact h a v⟩⟩
  rw [h]
  exact lin_rec M N c f

/-- With no free input, `M a + c` records `f a` iff `f` is constant on the cosets of `ker M`. -/
theorem rec_iff_ker {W R : Type*} [AddCommGroup W] (M : A →+ W) (c : W) (f : A → R) :
    (∃ dec : W → R, ∀ a, dec (M a + c) = f a) ↔ ∀ a a', a - a' ∈ M.ker → f a = f a' := by
  classical
  constructor
  · rintro ⟨d, h⟩ a a' ha
    rw [AddMonoidHom.mem_ker, map_sub, sub_eq_zero] at ha
    rw [← h a, ← h a', ha]
  · intro h
    refine ⟨fun w => if hw : ∃ a, M a + c = w then f hw.choose else f 0, fun a => ?_⟩
    have hw : ∃ a', M a' + c = M a + c := ⟨a, rfl⟩
    simp only [dif_pos hw]
    refine h _ _ ?_
    rw [AddMonoidHom.mem_ker, map_sub, sub_eq_zero]
    exact add_right_cancel hw.choose_spec

/-- Constancy on the cosets of two subgroups is constancy on the cosets of their join. -/
theorem const_sup_iff {R : Type*} (K₁ K₂ : AddSubgroup A) (f : A → R) :
    ((∀ a a', a - a' ∈ K₁ → f a = f a') ∧ (∀ a a', a - a' ∈ K₂ → f a = f a')) ↔
      ∀ a a', a - a' ∈ K₁ ⊔ K₂ → f a = f a' := by
  constructor
  · rintro ⟨h₁, h₂⟩ a a' ha
    obtain ⟨y, hy, z, hz, hyz⟩ := AddSubgroup.mem_sup.1 ha
    have e₁ : f a = f (a - y) := h₁ _ _ (by simpa using hy)
    have e₂ : f (a - y) = f a' := h₂ _ _ (by
      have : a - y - a' = z := by rw [sub_right_comm, ← hyz, add_sub_cancel_left]
      rw [this]; exact hz)
    rw [e₁, e₂]
  · intro h
    exact ⟨fun a a' ha => h a a' (AddSubgroup.mem_sup_left ha),
      fun a a' ha => h a a' (AddSubgroup.mem_sup_right ha)⟩

/-- **Copy into a free holder.** The holder and the outside both record `f a`, whatever the
holder's initial state, iff `f` is constant on the cosets of the join of the two free-holder
record kernels. -/
theorem lin_copy_free_holder {R : Type*} (φ : AddMonoid.End (V × (A × E))) (t : ℕ) (e : E)
    (f : A → R) :
    ((∃ dec : V → R, ∀ v a, dec ((⇑φ)^[t] (v, (a, e))).1 = f a) ∧
      (∃ dec' : A × E → R, ∀ v a, dec' ((⇑φ)^[t] (v, (a, e))).2 = f a)) ↔
      ∀ a a', a - a' ∈ (linB φ t).range.comap (linM φ t) ⊔ (linX φ t).range.comap (linY φ t) →
        f a = f a' := by
  have hH : ∀ v a, ((⇑φ)^[t] (v, (a, e))).1 =
      linB φ t v + linM φ t a + ((φ ^ t) (0, (0, e))).1 := by
    intro v a; rw [lin_split]; rfl
  have hO : ∀ v a, ((⇑φ)^[t] (v, (a, e))).2 =
      linX φ t v + linY φ t a + ((φ ^ t) (0, (0, e))).2 := by
    intro v a; rw [lin_split]; rfl
  simp only [hH, hO]
  rw [rec_iff_comap, rec_iff_comap, const_sup_iff]

/-- **Copy into a ready holder.** From a fixed holder state `r`, the holder and the outside both
record `f a` iff `f` is constant on the cosets of `ker (linM φ t) ⊔ ker (linY φ t)`. -/
theorem lin_copy_ready_holder {R : Type*} (φ : AddMonoid.End (V × (A × E))) (t : ℕ) (r : V)
    (e : E) (f : A → R) :
    ((∃ dec : V → R, ∀ a, dec ((⇑φ)^[t] (r, (a, e))).1 = f a) ∧
      (∃ dec' : A × E → R, ∀ a, dec' ((⇑φ)^[t] (r, (a, e))).2 = f a)) ↔
      ∀ a a', a - a' ∈ (linM φ t).ker ⊔ (linY φ t).ker → f a = f a' := by
  have hH : ∀ a, ((⇑φ)^[t] (r, (a, e))).1 =
      linM φ t a + (((φ ^ t) (r, 0)).1 + ((φ ^ t) (0, (0, e))).1) := by
    intro a
    rw [lin_split, Prod.fst_add, Prod.fst_add]
    change _ = ((φ ^ t) (0, (a, 0))).1 + _
    abel
  have hO : ∀ a, ((⇑φ)^[t] (r, (a, e))).2 =
      linY φ t a + (((φ ^ t) (r, 0)).2 + ((φ ^ t) (0, (0, e))).2) := by
    intro a
    rw [lin_split, Prod.snd_add, Prod.snd_add]
    change _ = ((φ ^ t) (0, (a, 0))).2 + _
    abel
  simp only [hH, hO]
  rw [rec_iff_ker, rec_iff_ker, const_sup_iff]

end Copy

section CopyControls

/-- The CNOT-type step: the target bit is added into the holder. -/
def freeAdd : AddMonoid.End (ZMod 2 × (ZMod 2 × ZMod 2)) where
  toFun s := (s.1 + s.2.1, s.2)
  map_zero' := rfl
  map_add' _ _ := Prod.ext (add_add_add_comm _ _ _ _) rfl

/-- Control (negative): the swap transfers the target bit and leaves no copy outside. -/
theorem control_copy_swap (r e : ZMod 2) :
    ¬ ((∃ dec : ZMod 2 → ZMod 2, ∀ a, dec ((⇑prepSwap)^[1] (r, (a, e))).1 = a) ∧
      (∃ dec' : ZMod 2 × ZMod 2 → ZMod 2, ∀ a, dec' ((⇑prepSwap)^[1] (r, (a, e))).2 = a)) := by
  rintro ⟨-, dec', h⟩
  have h0 : dec' (r, e) = 0 := h 0
  have h1 : dec' (r, e) = 1 := h 1
  rw [h0] at h1
  exact absurd h1 (by decide)

/-- Control (positive): a CNOT-type step copies the target bit into a holder prepared at `0`. -/
theorem control_copy_cnot (e : ZMod 2) :
    (∃ dec : ZMod 2 → ZMod 2, ∀ a, dec ((⇑freeAdd)^[1] (0, (a, e))).1 = a) ∧
      (∃ dec' : ZMod 2 × ZMod 2 → ZMod 2, ∀ a, dec' ((⇑freeAdd)^[1] (0, (a, e))).2 = a) :=
  ⟨⟨id, fun a => by change 0 + a = a; simp⟩, ⟨Prod.fst, fun _ => rfl⟩⟩

/-- Control (negative): the same step copies nothing into a free holder. -/
theorem control_copy_cnot_free (e : ZMod 2) :
    ¬ ((∃ dec : ZMod 2 → ZMod 2, ∀ v a, dec ((⇑freeAdd)^[1] (v, (a, e))).1 = a) ∧
      (∃ dec' : ZMod 2 × ZMod 2 → ZMod 2, ∀ v a, dec' ((⇑freeAdd)^[1] (v, (a, e))).2 = a)) := by
  rintro ⟨⟨dec, h⟩, -⟩
  have h0 : dec (0 + 0) = 0 := h 0 0
  have h1 : dec (1 + 1) = 1 := h 1 1
  have hs : (1 : ZMod 2) + 1 = 0 + 0 := by decide
  rw [hs, h0] at h1
  exact absurd h1 (by decide)

end CopyControls

section NoCopy

/-- **Nothing-ready no-copy.** With holder, target and environment all free, if the holder and the
outside both determine `f` of the target after `t` steps of a surjective `φ`, then `f` is
constant: surjectivity makes the holder decoder equal the outside decoder on every pair of states. -/
theorem no_copy_unready {V A E R : Type*} [Nonempty V] [Nonempty E]
    (φ : V × (A × E) → V × (A × E)) (hφ : Function.Surjective φ) (t : ℕ) (f : A → R)
    (h : (∃ dec : V → R, ∀ v a e, dec (φ^[t] (v, (a, e))).1 = f a) ∧
      (∃ dec' : A × E → R, ∀ v a e, dec' (φ^[t] (v, (a, e))).2 = f a)) (a a' : A) :
    f a = f a' := by
  obtain ⟨⟨dec, hd⟩, ⟨dec', hd'⟩⟩ := h
  obtain ⟨v₀⟩ := ‹Nonempty V›
  obtain ⟨e₀⟩ := ‹Nonempty E›
  have key : ∀ x o, dec x = dec' o := by
    intro x o
    obtain ⟨s, hs⟩ := hφ.iterate t (x, o)
    have h1 := hd s.1 s.2.1 s.2.2
    have h2 := hd' s.1 s.2.1 s.2.2
    simp only [Prod.mk.eta, hs] at h1 h2
    rw [h1, h2]
  rw [← hd v₀ a e₀, ← hd' v₀ a' e₀]
  exact key _ _

end NoCopy

section Controls

/-- **Control (REC-CHAR bound binds).** No bijection of `Fin 3 × Bool` lets a three-state holder
record a bit whatever its initial state: `2 ∤ 3`. -/
theorem control_three_no_unprepared_bit :
    ¬ ∃ φ : Equiv.Perm (Fin 3 × Bool), HoldsRecord (⇑φ) Prod.fst Set.univ 1 Prod.snd := by
  rw [unprepared_full_record_iff]
  decide

/-- **Control (REC-CHAR bound attained).** A two-state holder can record a bit whatever its
initial state (the swap is one witness). -/
theorem control_two_unprepared_bit :
    ∃ φ : Equiv.Perm (Fin 2 × Bool), HoldsRecord (⇑φ) Prod.fst Set.univ 1 Prod.snd := by
  rw [unprepared_full_record_iff]
  decide

/-- **Control (prepared, same sizes).** From one ready state, the three-state holder can record
the bit. -/
theorem control_three_prepared_bit :
    ∃ φ : Equiv.Perm (Fin 3 × Bool),
      HoldsRecord (⇑φ) Prod.fst {s | s.1 ∈ ({0} : Finset (Fin 3))} 1 (id ∘ Prod.snd) := by
  rw [rec_char]
  decide

/-- **Control (LIN-REC, one-time pad).** When the environment enters the holder through a
surjective map, only constant functions of the target are recordable: the holder `a + e` over
`ZMod 2` records no nonconstant `f`. -/
theorem control_lin_otp (c : ZMod 2) (f : ZMod 2 → Bool) (hf : f 0 ≠ f 1) :
    ¬ ∃ d : ZMod 2 → Bool, ∀ a e : ZMod 2,
      d (AddMonoidHom.id (ZMod 2) a + AddMonoidHom.id (ZMod 2) e + c) = f a := by
  rw [lin_rec]
  intro h
  exact hf (h 0 1 ⟨1, by decide⟩)

/-- **Countercontrol (LIN-REC, no environment input).** With `N = 0` the holder `a + c` records
the nonconstant `f = id`; with `control_lin_otp` this shows the criterion discriminates. -/
theorem control_lin_copy (c : ZMod 2) :
    ∃ d : ZMod 2 → ZMod 2, ∀ a e : ZMod 2,
      d (AddMonoidHom.id (ZMod 2) a + (0 : ZMod 2 →+ ZMod 2) e + c) = id a := by
  rw [lin_rec]
  rintro a a' ⟨e, he⟩
  simp at he
  have : a - a' = 0 := by simpa using he.symm
  simpa [sub_eq_zero] using this

/-- **Control (REC-CHAR-E, prepared environment and holder).** Holder `Fin 3`, target and
environment bits, holder prepared at `0`, environment free (`P = {0} × E`): the bit is
recordable. -/
theorem control_env_prepared_bit :
    ∃ φ : Equiv.Perm (Fin 3 × (Bool × Bool)),
      HoldsRecord (⇑φ) Prod.fst {s | (s.1, s.2.2) ∈ ({0} ×ˢ univ : Finset (Fin 3 × Bool))} 1
        (fun s => id s.2.1) := by
  rw [rec_char_env]
  decide

/-- **Control (REC-CHAR-E, unprepared, same sizes).** With `P = V × E` the bit is not
recordable by any bijection at any time. -/
theorem control_env_unprepared_bit (φ : Equiv.Perm (Fin 3 × (Bool × Bool))) (t : ℕ) :
    ¬ HoldsRecord (⇑φ) Prod.fst {s | (s.1, s.2.2) ∈ (univ : Finset (Fin 3 × Bool))} t
        (fun s => id s.2.1) := by
  intro h
  have := rec_char_env_necessary φ t _ _ h
  revert this
  decide

/-- The holder-target swap with a spectator environment. -/
def swapEnv : Equiv.Perm (Bool × (Bool × Bool)) :=
  ⟨fun s => (s.2.1, (s.1, s.2.2)), fun s => (s.2.1, (s.1, s.2.2)), fun _ => rfl, fun _ => rfl⟩

/-- **Independent control (REC-CHAR-E).** Checked from the definition alone: with holder,
target and environment bits and nothing prepared, the swap records the target; this agrees with
`rec_char_env` (`∑_c ⌈4 · 1 / 4⌉ = 2 = |V|`). -/
theorem control_swapEnv_direct :
    HoldsRecord (⇑swapEnv) Prod.fst {s | (s.1, s.2.2) ∈ (univ : Finset (Bool × Bool))} 1
      (fun s => s.2.1) :=
  ⟨id, fun _ _ => rfl⟩

/-- **Control (REC-CHAR-E, environment prepared, holder free).** Holder `Fin 3`, target and
environment bits, `P = V × {false}`: `∑_c ⌈3 · 1 / 4⌉ = 2 ≤ 3`, so the bit is recordable,
while with `P = V × E` it is not (`control_env_unprepared_bit`). -/
theorem control_env_only_prepared_bit :
    ∃ φ : Equiv.Perm (Fin 3 × (Bool × Bool)),
      HoldsRecord (⇑φ) Prod.fst {s | (s.1, s.2.2) ∈ ((univ : Finset (Fin 3)) ×ˢ {false})} 1
        (fun s => id s.2.1) := by
  rw [rec_char_env]
  decide

/-- **Independent control (OF-1.5).** Direct enumeration of the 24 bijections of
`Fin 2 × Fin 2`: 8 are holder-autonomous, `2! · (2!)^2`. -/
theorem control_card_autonomous_direct :
    (Finset.univ.filter fun φ : Equiv.Perm (Fin 2 × Fin 2) =>
      ∀ (v : Fin 2) (a a' : Fin 2), (φ (v, a)).1 = (φ (v, a')).1).card = 8 := by
  decide

end Controls

section SiteReturn

/-!
### Q1: site return over characteristic 2

The abstract theorem is stated for an `R`-linear operator `F` on `ι → R`, `R` a commutative ring
of characteristic 2 and `ι` any finite type, under two hypotheses: `F` is alternating for the
dot product (`u ⬝ᵥ F u = 0`; implied, in characteristic 2, by a symmetric matrix with zero diagonal)
and `F 1 = 0` (zero row sums). Then `u ⬝ᵥ F^k u = 0` for `k ≥ 1` (`dot_pow_self_char2`), and a
site whose rest starts at `0` returns to its pair at even times and to the swapped pair at odd
times under `leap F` (`site_return_lin`). The matrix statements over `ZMod 2` as registered,
`diag_pow_char2` and `site_return_char2`, are instances (general forms `diag_pow_char2_ring`,
`site_return_char2_ring`); `wave_site_return`, `wave_noslice` and `wave_site_free_no_record` are
the native corollaries for `waveRule d L 2 1`. These hold for unrestricted initial
configurations of the region (every initial state of the site or region, with the rest fixed);
they say nothing about restricted or correlated preparation ensembles. They are theorems about
the kernel definitions; their reading as statements about OI's substratum is conditional on
ledger items (xiii), (viii) and (x).
-/

open OIBridge.SecondOrderCircuit (leap curOf prevOf)
open OIBridge.SubstratumInterfaceAudit (waveF dir dir_flip)

section Abstract

variable {ι R : Type} [Fintype ι] [DecidableEq ι] [CommRing R] [CharP R 2]



omit [DecidableEq ι] in
/-- In characteristic 2 an alternating operator is symmetric for the dot product. -/
theorem alt_symm (F : (ι → R) →ₗ[R] (ι → R)) (ha : ∀ u, u ⬝ᵥ F u = 0) (u v : ι → R) :
    u ⬝ᵥ F v = F u ⬝ᵥ v := by
  have h := ha (u + v)
  rw [map_add, add_dotProduct, dotProduct_add, dotProduct_add, ha u, ha v, zero_add,
    add_zero] at h
  rw [eq_neg_of_add_eq_zero_left h, CharTwo.neg_eq, dotProduct_comm]

omit [DecidableEq ι] in
theorem alt_symm_pow (F : (ι → R) →ₗ[R] (ι → R)) (ha : ∀ u, u ⬝ᵥ F u = 0) (m : ℕ)
    (u v : ι → R) : u ⬝ᵥ (F ^ m) v = (F ^ m) u ⬝ᵥ v := by
  induction m generalizing v with
  | zero => simp
  | succ m ih =>
    have h : (F ^ (m + 1)) u = F ((F ^ m) u) := by rw [pow_succ', Module.End.mul_apply]
    rw [h, ← alt_symm F ha, ← ih, pow_succ, Module.End.mul_apply]

omit [DecidableEq ι] in
/-- **Lemma 1, operator form.** For an alternating `R`-linear `F` with `F 1 = 0` over a
commutative ring of characteristic 2, `u ⬝ᵥ F^k u = 0` for every `u` and every `k ≥ 1`. -/
theorem dot_pow_self_char2 (F : (ι → R) →ₗ[R] (ι → R)) (ha : ∀ u, u ⬝ᵥ F u = 0)
    (h1 : F 1 = 0) (u : ι → R) (k : ℕ) (hk : 0 < k) : u ⬝ᵥ (F ^ k) u = 0 := by
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' k
  · obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := Nat.exists_eq_succ_of_ne_zero (by omega)
    rw [two_mul, pow_add, Module.End.mul_apply, alt_symm_pow F ha]
    have hw : ∑ j, (F ^ (n + 1)) u j = 0 := by
      rw [← one_dotProduct, pow_succ', Module.End.mul_apply, alt_symm F ha, h1,
        zero_dotProduct]
    simp only [dotProduct, ← CharTwo.sum_mul_self, hw, mul_zero]
  · rw [two_mul, add_assoc, pow_add, Module.End.mul_apply, alt_symm_pow F ha, pow_succ',
      Module.End.mul_apply]
    exact ha _

/-- **Site return, operator form.** Over a commutative ring of characteristic 2, for an
alternating `R`-linear `F` with `F 1 = 0`, a site whose rest starts at `0` returns to its
initial pair at even times and to the swapped pair at odd times under `leap F`. -/
theorem site_return_lin (F : (ι → R) →ₗ[R] (ι → R)) (ha : ∀ u, u ⬝ᵥ F u = 0) (h1 : F 1 = 0)
    (i : ι) (t : ℕ) (x : ι → R × R) (hx : ∀ j, j ≠ i → x j = 0) :
    (leap ⇑F)^[t] x i = if Even t then x i else ((x i).2, (x i).1) := by
  set e : ι → R := Pi.single i 1
  set K : Submodule R (ι → R) := Submodule.span R (Set.range fun k : ℕ => (F ^ (k + 1)) e)
  have hKi : ∀ v ∈ K, v i = 0 := by
    intro v hv
    have hle : K ≤ LinearMap.ker (LinearMap.proj i : (ι → R) →ₗ[R] R) := by
      rw [Submodule.span_le]
      rintro _ ⟨k, rfl⟩
      have := dot_pow_self_char2 F ha h1 e (k + 1) (Nat.succ_pos k)
      rw [single_dotProduct, one_mul] at this
      exact this
    exact hle hv
  have hKF : ∀ v ∈ K, F v ∈ K := by
    intro v hv
    have hle : K ≤ K.comap F := by
      rw [Submodule.span_le]
      rintro _ ⟨k, rfl⟩
      show F ((F ^ (k + 1)) e) ∈ K
      rw [← Module.End.mul_apply, ← pow_succ']
      exact Submodule.subset_span ⟨k + 1, rfl⟩
    exact hle hv
  have hFe : F e ∈ K := by
    have : (F ^ (0 + 1)) e ∈ K := Submodule.subset_span ⟨0, rfl⟩
    simpa using this
  -- the pair at parity `t`
  let pr : ℕ → R × R := fun t => if Even t then x i else ((x i).2, (x i).1)
  have hpr : ∀ t, pr (t + 1) = ((pr t).2, (pr t).1) := by
    intro t
    by_cases h : Even t
    · have h' : ¬ Even (t + 1) := by simpa [Nat.even_add_one] using h
      simp [pr, h, h']
    · have h' : Even (t + 1) := by simpa [Nat.even_add_one] using h
      simp [pr, h, h']
  have inv : ∀ t, prevOf ((leap ⇑F)^[t] x) - (pr t).1 • e ∈ K ∧
      curOf ((leap ⇑F)^[t] x) - (pr t).2 • e ∈ K := by
    intro t
    induction t with
    | zero =>
      have hp : prevOf x - (x i).1 • e = 0 := by
        funext j
        by_cases hj : j = i
        · subst hj; simp [e]
        · simp [e, hj, hx j hj]
      have hc : curOf x - (x i).2 • e = 0 := by
        funext j
        by_cases hj : j = i
        · subst hj; simp [e]
        · simp [e, hj, hx j hj]
      simp only [Function.iterate_zero, id, pr, Even.zero, if_true]
      rw [hp, hc]
      exact ⟨K.zero_mem, K.zero_mem⟩
    | succ t ih =>
      obtain ⟨hp, hc⟩ := ih
      set y := (leap ⇑F)^[t] x
      have hy : (leap ⇑F)^[t + 1] x = leap ⇑F y := Function.iterate_succ_apply' _ _ _
      have hprev : prevOf (leap ⇑F y) = curOf y := rfl
      have hcur : curOf (leap ⇑F y) = F (curOf y) - prevOf y := rfl
      rw [hy, hprev, hcur, hpr]
      refine ⟨hc, ?_⟩
      have hsplit : F (curOf y) - prevOf y - (pr t).1 • e =
          F (curOf y - (pr t).2 • e) + (pr t).2 • F e - (prevOf y - (pr t).1 • e) -
            (2 : R) • ((pr t).1 • e) := by
        rw [map_sub, map_smul, two_smul]
        abel
      rw [hsplit, CharTwo.two_eq_zero, zero_smul, sub_zero]
      exact K.sub_mem (K.add_mem (hKF _ hc) (K.smul_mem _ hFe)) hp
  obtain ⟨hp, hc⟩ := inv t
  have h1' := hKi _ hp
  have h2' := hKi _ hc
  simp only [Pi.sub_apply, Pi.smul_apply, e, Pi.single_eq_same, smul_eq_mul, mul_one,
    sub_eq_zero] at h1' h2'
  exact Prod.ext h1' h2'



omit [DecidableEq ι] in
theorem matrix_alt_char2 (A : Matrix ι ι R) (hs : A.IsSymm) (hd : ∀ i, A i i = 0)
    (u : ι → R) : u ⬝ᵥ A.mulVec u = 0 := by
  have h : u ⬝ᵥ A.mulVec u = ∑ p : ι × ι, u p.1 * (A p.1 p.2 * u p.2) := by
    simp only [dotProduct, Matrix.mulVec, Finset.mul_sum]
    exact (Fintype.sum_prod_type' (fun j l => u j * (A j l * u l))).symm
  rw [h]
  refine Finset.sum_ninvolution Prod.swap (fun p => ?_) (fun p hp => ?_)
    (fun p => Finset.mem_univ _) (fun p => Prod.swap_swap p)
  · simp only [Prod.fst_swap, Prod.snd_swap]
    rw [hs.apply p.1 p.2]
    have h2 : u p.2 * (A p.1 p.2 * u p.1) = u p.1 * (A p.1 p.2 * u p.2) := by ring
    rw [h2, CharTwo.add_self_eq_zero]
  · intro h
    obtain ⟨j, l⟩ := p
    simp only [Prod.swap_prod_mk, Prod.mk.injEq] at h
    obtain ⟨rfl, -⟩ := h
    simp [hd] at hp

omit [CharP R 2] in
theorem matrix_one_char2 (A : Matrix ι ι R) (hr : ∀ i, ∑ j, A i j = 0) :
    Matrix.toLin' A 1 = 0 := by
  funext i
  simp [Matrix.mulVec, dotProduct, hr i]

theorem diag_pow_char2_ring (A : Matrix ι ι R) (hs : A.IsSymm) (hd : ∀ i, A i i = 0)
    (hr : ∀ i, ∑ j, A i j = 0) (k : ℕ) (hk : 0 < k) (i : ι) : (A ^ k) i i = 0 := by
  have h := dot_pow_self_char2 (Matrix.toLin' A)
    (fun u => by simpa using matrix_alt_char2 A hs hd u) (matrix_one_char2 A hr) (Pi.single i 1) k hk
  rw [single_dotProduct, one_mul, ← Matrix.toLin'_pow, Matrix.toLin'_apply,
    Matrix.mulVec_single_one] at h
  simpa using h

theorem site_return_char2_ring (A : Matrix ι ι R) (hs : A.IsSymm) (hd : ∀ i, A i i = 0)
    (hr : ∀ i, ∑ j, A i j = 0) (i : ι) (t : ℕ) (x : ι → R × R) (hx : ∀ j, j ≠ i → x j = 0) :
    (leap (fun c => A.mulVec c))^[t] x i = if Even t then x i else ((x i).2, (x i).1) := by
  have hF : (fun c => A.mulVec c) = ⇑(Matrix.toLin' A) := funext fun c => (Matrix.toLin'_apply A c).symm
  rw [hF]
  exact site_return_lin (Matrix.toLin' A) (fun u => by simpa using matrix_alt_char2 A hs hd u)
    (matrix_one_char2 A hr) i t x hx

end Abstract

theorem diag_pow_char2 {ι : Type} [Fintype ι] [DecidableEq ι] (A : Matrix ι ι (ZMod 2))
    (hs : A.IsSymm) (hd : ∀ i, A i i = 0) (hr : ∀ i, ∑ j, A i j = 0) (k : ℕ) (hk : 0 < k)
    (i : ι) :
    (A ^ k) i i = 0 :=
  diag_pow_char2_ring A hs hd hr k hk i

theorem site_return_char2 {ι : Type} [Fintype ι] [DecidableEq ι] (A : Matrix ι ι (ZMod 2))
    (hs : A.IsSymm) (hd : ∀ i, A i i = 0) (hr : ∀ i, ∑ j, A i j = 0) (i : ι) (t : ℕ)
    (x : ι → ZMod 2 × ZMod 2) (hx : ∀ j, j ≠ i → x j = 0) :
    (leap (fun c => A.mulVec c))^[t] x i = if Even t then x i else ((x i).2, (x i).1) :=
  site_return_char2_ring A hs hd hr i t x hx

/-- The wave rule over `ZMod 2` with `α = 1` is alternating for the dot product. -/
theorem wave_alt (d L : ℕ) [NeZero L] (u : (Fin d → ZMod L) → ZMod 2) :
    u ⬝ᵥ waveF d L 2 1 u = 0 := by
  have h : u ⬝ᵥ waveF d L 2 1 u =
      ∑ s : (Fin d → ZMod L) × (Fin d × Bool), u s.1 * u (s.1 + dir d L s.2) := by
    simp only [dotProduct, waveF, one_mul, Finset.mul_sum]
    exact (Fintype.sum_prod_type' (fun i p => u i * u (i + dir d L p))).symm
  rw [h]
  refine Finset.sum_ninvolution (fun s => (s.1 + dir d L s.2, (s.2.1, !s.2.2))) (fun s => ?_)
    (fun s _ => ?_) (fun s => Finset.mem_univ _) (fun s => ?_)
  · simp only
    rw [dir_flip, add_neg_cancel_right, mul_comm (u (s.1 + dir d L s.2)), CharTwo.add_self_eq_zero]
  · intro h
    have := congrArg (fun s => s.2.2) h
    simp at this
  · obtain ⟨i, k, b⟩ := s
    have hf := dir_flip d L (k, b)
    simp only at hf ⊢
    rw [hf, add_neg_cancel_right, Bool.not_not]

/-- Every row of the wave rule's coupling has even size `2d`. -/
theorem wave_one (d L : ℕ) [NeZero L] : waveF d L 2 1 (1 : (Fin d → ZMod L) → ZMod 2) = 0 := by
  funext i
  simp only [waveF, Pi.one_apply, Finset.sum_const, Finset.card_univ, Fintype.card_prod,
    Fintype.card_fin, Fintype.card_bool, nsmul_eq_mul, mul_one, one_mul, Nat.cast_mul,
    Pi.zero_apply]
  have h2 : ((2 : ℕ) : ZMod 2) = 0 := rfl
  rw [h2, mul_zero]

/-- **Site return on the native update** (`waveRule`, alphabet `ZMod 2`, `α = 1`), every `d` and
every `L`. -/
theorem wave_site_return (d L : ℕ) [NeZero L] (i : Fin d → ZMod L) (t : ℕ)
    (x : (Fin d → ZMod L) → ZMod 2 × ZMod 2) (hx : ∀ j, j ≠ i → x j = 0) :
    (leap ⇑(waveHom d L 2 1))^[t] x i = if Even t then x i else ((x i).2, (x i).1) :=
  site_return_lin ((waveHom d L 2 1).toZModLinearMap 2) (wave_alt d L) (wave_one d L) i t x hx

/-- **SLICE NO on every torus.** No nonempty region's current slice is prepared at any time. -/
theorem wave_noslice (d L : ℕ) [NeZero L] (R : Finset (Fin d → ZMod L)) (hR : R.Nonempty)
    (t : ℕ) :
    (curR R (Q := ZMod 2)).comp
      (linB (splitDyn (waveHom d L 2 1) R ∅ (Finset.disjoint_empty_right R)) t) ≠ 0 := by
  intro h
  obtain ⟨i, hi⟩ := hR
  obtain ⟨w, hy⟩ := (lin_prep_proj_native (waveHom d L 2 1) R t 0 (curR R)).2 h
  have h0 := hy 0 fun _ _ => rfl
  let x : (Fin d → ZMod L) → ZMod 2 × ZMod 2 := fun j => if j = i then (1, 1) else 0
  have hxo : ∀ j, j ∉ R → x j = (0 : (Fin d → ZMod L) → ZMod 2 × ZMod 2) j := by
    intro j hj
    have hji : j ≠ i := fun hji => hj (hji ▸ hi)
    simp [x, hji]
  have h2 := congrFun ((hy x hxo).trans h0.symm) ⟨i, hi⟩
  change ((leap ⇑(waveHom d L 2 1))^[t] x i).2 =
    ((leap ⇑(waveHom d L 2 1))^[t] (0 : (Fin d → ZMod L) → ZMod 2 × ZMod 2) i).2 at h2
  have hz : (leap ⇑(waveHom d L 2 1))^[t] (0 : (Fin d → ZMod L) → ZMod 2 × ZMod 2) = 0 :=
    Function.iterate_fixed (f := leap ⇑(waveHom d L 2 1)) (map_zero (leapHom _)) t
  have hxi : x i = (1, 1) := by simp [x]
  rw [hz, wave_site_return d L i t x (fun j hj => by simp [x, hj]), hxi] at h2
  split_ifs at h2 <;> simp at h2

/-- **A free single-site holder records nothing**: with the environment fixed at `e`, a free
holder `{i}` decodes no nonconstant function of a disjoint target. -/
theorem wave_site_free_no_record {R : Type*} (d L : ℕ) [NeZero L] (i : Fin d → ZMod L)
    (T : Finset (Fin d → ZMod L)) (hiT : Disjoint {i} T) (t : ℕ)
    (e : {j : Fin d → ZMod L // j ∉ ({i} : Finset (Fin d → ZMod L)) ∧ j ∉ T} → ZMod 2 × ZMod 2)
    (f : (T → ZMod 2 × ZMod 2) → R)
    (h : ∃ dec : (({i} : Finset (Fin d → ZMod L)) → ZMod 2 × ZMod 2) → R,
      ∀ v a, dec ((⇑(splitDyn (waveHom d L 2 1) {i} T hiT))^[t] (v, (a, e))).1 = f a)
    (a a' : T → ZMod 2 × ZMod 2) :
    f a = f a' := by
  set φ := splitDyn (waveHom d L 2 1) {i} T hiT
  have hi : i ∈ ({i} : Finset (Fin d → ZMod L)) := Finset.mem_singleton_self i
  have hsurj : Function.Surjective (linB φ t) := by
    intro w
    let p : ZMod 2 × ZMod 2 := if Even t then w ⟨i, hi⟩ else ((w ⟨i, hi⟩).2, (w ⟨i, hi⟩).1)
    refine ⟨fun _ => p, funext fun j => ?_⟩
    obtain ⟨j, hj⟩ := j
    rw [Finset.mem_singleton] at hj
    subst hj
    have hl := lin_region φ t (fun _ => p) 0
    rw [map_zero, add_zero] at hl
    rw [← hl, splitDyn_iterate, regionSplit_apply]
    set xv := (regionSplit {j} T hiT).symm ((fun _ => p), 0)
    have hxv : ∀ k, xv k = if hk : k ∈ ({j} : Finset (Fin d → ZMod L)) then p
        else if hkT : k ∈ T then (0 : T → ZMod 2 × ZMod 2) ⟨k, hkT⟩ else
          (0 : {k : Fin d → ZMod L // k ∉ ({j} : Finset (Fin d → ZMod L)) ∧ k ∉ T} →
            ZMod 2 × ZMod 2) ⟨k, hk, hkT⟩ := fun _ => rfl
    have hsupp : ∀ k, k ≠ j → xv k = 0 := by
      intro k hk
      have hk' : k ∉ ({j} : Finset (Fin d → ZMod L)) := by simpa using hk
      rw [hxv]
      split_ifs <;> rfl
    have hxj : xv j = p := by rw [hxv, dif_pos hi]
    show (leap ⇑(waveHom d L 2 1))^[t] xv j = w ⟨j, hi⟩
    rw [wave_site_return d L j t xv hsupp, hxj]
    by_cases ht : Even t <;> simp [p, ht]
  obtain ⟨dec, hdec⟩ := h
  obtain ⟨v', hv'⟩ := hsurj (linC φ t (a, e) - linC φ t (a', e))
  have e1 := hdec 0 a
  have e2 := hdec v' a'
  rw [lin_region, map_zero, zero_add] at e1
  rw [lin_region, hv', sub_add_cancel] at e2
  rw [← e1, ← e2]

end SiteReturn

section R3

open OIBridge.SecondOrderCircuit (leap curOf prevOf)
open Polynomial (aeval)
open Polynomial.Chebyshev (S)

/-! ### 1. The general preparation criterion (Lemma C, criterion P, Lemma D) -/

theorem endo_sub_apply {M : Type} [AddCommGroup M] (F G : AddMonoid.End M) (v : M) :
    (F - G) v = F v - G v := rfl

theorem endo_neg_apply {M : Type} [AddCommGroup M] (F : AddMonoid.End M) (v : M) :
    (-F) v = -F v := rfl

theorem aeval_S_succ {M : Type} [AddCommGroup M] (F : AddMonoid.End M) (n : ℤ) :
    aeval F (S ℤ (n + 1)) = F * aeval F (S ℤ n) - aeval F (S ℤ (n - 1)) := by
  rw [Polynomial.Chebyshev.S_add_one]; simp

/-- Lemma C. From `(previous, current) = (x₀, x₁)`, the state after `t` steps of the
second-order update with additive `F` is `(U_{t−1} x₁ − U_{t−2} x₀, U_t x₁ − U_{t−1} x₀)`, with
`U_n = S ℤ n` evaluated at `F` (`U_{−1} = 0`, `U_{−2} = −1`). -/
theorem leap_cheb {ι Q : Type} [DecidableEq ι] [AddCommGroup Q] (F : AddMonoid.End (ι → Q))
    (t : ℕ) (x : ι → Q × Q) (i : ι) :
    (leap ⇑F)^[t] x i =
      (aeval F (S ℤ ((t : ℤ) - 1)) (curOf x) i - aeval F (S ℤ ((t : ℤ) - 2)) (prevOf x) i,
       aeval F (S ℤ (t : ℤ)) (curOf x) i - aeval F (S ℤ ((t : ℤ) - 1)) (prevOf x) i) := by
  induction t generalizing i with
  | zero =>
    simp only [Nat.cast_zero, zero_sub, Polynomial.Chebyshev.S_neg_one,
      Polynomial.Chebyshev.S_neg_two, Polynomial.Chebyshev.S_zero, map_zero, map_neg, map_one,
      Function.iterate_zero, id_eq, endo_neg_apply, AddMonoid.End.one_apply]
    simp
  | succ t ih =>
    have hc : curOf ((leap ⇑F)^[t] x) =
        aeval F (S ℤ (t : ℤ)) (curOf x) - aeval F (S ℤ ((t : ℤ) - 1)) (prevOf x) := by
      funext j
      simp only [OIBridge.SecondOrderCircuit.curOf_apply, ih j, Pi.sub_apply]
    rw [Function.iterate_succ_apply', OIBridge.SecondOrderCircuit.leap_apply, hc, ih i]
    have e1 : ((t + 1 : ℕ) : ℤ) - 1 = t := by push_cast; ring
    have e2 : ((t + 1 : ℕ) : ℤ) - 2 = (t : ℤ) - 1 := by push_cast; ring
    have e3 : ((t + 1 : ℕ) : ℤ) = (t : ℤ) + 1 := by push_cast; ring
    have hp : aeval F (S ℤ (t : ℤ)) (prevOf x) i =
        F (aeval F (S ℤ ((t : ℤ) - 1)) (prevOf x)) i - aeval F (S ℤ ((t : ℤ) - 2)) (prevOf x) i := by
      have r0 := aeval_S_succ F ((t : ℤ) - 1)
      rw [sub_add_cancel, sub_sub, show (1 : ℤ) + 1 = 2 by norm_num] at r0
      rw [r0]; rfl
    rw [e1, e2, e3, aeval_S_succ F (t : ℤ), hp]
    refine Prod.ext rfl ?_
    simp only [map_sub, Pi.sub_apply, endo_sub_apply]
    change F (aeval F (S ℤ ↑t) (curOf x)) i - F (aeval F (S ℤ (↑t - 1)) (prevOf x)) i -
        (aeval F (S ℤ (↑t - 1)) (curOf x) i - aeval F (S ℤ (↑t - 2)) (prevOf x) i) =
      F (aeval F (S ℤ ↑t) (curOf x)) i - aeval F (S ℤ (↑t - 1)) (curOf x) i -
        (F (aeval F (S ℤ (↑t - 1)) (prevOf x)) i - aeval F (S ℤ (↑t - 2)) (prevOf x) i)
    abel

theorem block_zero_iff {ι Q : Type} [DecidableEq ι] [AddCommGroup Q] (G : AddMonoid.End (ι → Q))
    (R : Finset ι) (i : ι) (b : ι → Q) :
    (∀ j ∈ R, ∀ a : Q, G (Pi.single j a) i = 0) ↔
      ∀ v : ι → Q, (∀ k, k ∉ R → v k = b k) → G v i = G b i := by
  constructor
  · intro h v hv
    have hs : v - b = ∑ j ∈ R, Pi.single j ((v - b) j) := by
      funext k
      rw [Finset.sum_apply, Finset.sum_pi_single]
      split_ifs with hk
      · rfl
      · simp [hv k hk]
    have : G v i - G b i = 0 := by
      rw [← Pi.sub_apply, ← map_sub, hs, map_sum, Finset.sum_apply]
      exact Finset.sum_eq_zero fun j hj => h j hj _
    exact sub_eq_zero.1 this
  · intro h j hj a
    have hv := h (b + Pi.single j a) (fun k hk => by
      have : k ≠ j := fun hkj => hk (hkj ▸ hj)
      simp [this])
    rw [map_add, Pi.add_apply] at hv
    simpa using hv

/-- Criterion P, slice form. With every site outside `R` fixed at `e`, the current slice of `R`
after `t` steps does not depend on `R`'s initial pairs iff the `R × R` blocks of `U_t` and
`U_{t−1}` vanish. -/
theorem slice_prep_iff_cheb {ι Q : Type} [DecidableEq ι] [AddCommGroup Q]
    (F : AddMonoid.End (ι → Q)) (R : Finset ι) (t : ℕ) (e : ι → Q × Q) :
    (∃ y : R → Q, ∀ x : ι → Q × Q, (∀ i, i ∉ R → x i = e i) →
        (fun i : R => ((leap ⇑F)^[t] x i).2) = y) ↔
      ∀ i ∈ R, ∀ j ∈ R, ∀ a : Q,
        aeval F (S ℤ (t : ℤ)) (Pi.single j a) i = 0 ∧
          aeval F (S ℤ ((t : ℤ) - 1)) (Pi.single j a) i = 0 := by
  constructor
  · rintro ⟨y, hy⟩ i hi
    have key : ∀ x : ι → Q × Q, (∀ k, k ∉ R → x k = e k) →
        aeval F (S ℤ (t : ℤ)) (curOf x) i - aeval F (S ℤ ((t : ℤ) - 1)) (prevOf x) i =
          aeval F (S ℤ (t : ℤ)) (curOf e) i - aeval F (S ℤ ((t : ℤ) - 1)) (prevOf e) i := by
      intro x hx
      have h1 := congrFun (hy x hx) ⟨i, hi⟩
      have h2 := congrFun (hy e fun _ _ => rfl) ⟨i, hi⟩
      simp only [leap_cheb] at h1 h2
      rw [h1, h2]
    have hA := (block_zero_iff (aeval F (S ℤ (t : ℤ))) R i (curOf e)).2 fun v hv => by
      have := key (fun k => ((e k).1, v k)) fun k hk => Prod.ext rfl (hv k hk)
      exact sub_left_inj.1 this
    have hB := (block_zero_iff (aeval F (S ℤ ((t : ℤ) - 1))) R i (prevOf e)).2 fun v hv => by
      have := key (fun k => (v k, (e k).2)) fun k hk => Prod.ext (hv k hk) rfl
      exact sub_right_inj.1 this
    exact fun j hj a => ⟨hA j hj a, hB j hj a⟩
  · intro h
    refine ⟨fun i : R => ((leap ⇑F)^[t] e i).2, fun x hx => funext fun ⟨i, hi⟩ => ?_⟩
    simp only [leap_cheb]
    rw [(block_zero_iff (aeval F (S ℤ (t : ℤ))) R i (curOf e)).1
        (fun j hj a => (h i hi j hj a).1) (curOf x) (fun k hk => by simp [hx k hk]),
      (block_zero_iff (aeval F (S ℤ ((t : ℤ) - 1))) R i (prevOf e)).1
        (fun j hj a => (h i hi j hj a).2) (prevOf x) (fun k hk => by simp [hx k hk])]

/-- Criterion P, region form: in addition the `R × R` block of `U_{t−2}` vanishes. -/
theorem region_prep_iff_cheb {ι Q : Type} [DecidableEq ι] [AddCommGroup Q]
    (F : AddMonoid.End (ι → Q)) (R : Finset ι) (t : ℕ) (e : ι → Q × Q) :
    (∃ y : R → Q × Q, ∀ x : ι → Q × Q, (∀ i, i ∉ R → x i = e i) →
        (fun i : R => (leap ⇑F)^[t] x i) = y) ↔
      ∀ i ∈ R, ∀ j ∈ R, ∀ a : Q,
        aeval F (S ℤ (t : ℤ)) (Pi.single j a) i = 0 ∧
          aeval F (S ℤ ((t : ℤ) - 1)) (Pi.single j a) i = 0 ∧
          aeval F (S ℤ ((t : ℤ) - 2)) (Pi.single j a) i = 0 := by
  constructor
  · rintro ⟨y, hy⟩ i hi
    have key : ∀ x : ι → Q × Q, (∀ k, k ∉ R → x k = e k) → (leap ⇑F)^[t] x i = (leap ⇑F)^[t] e i := by
      intro x hx
      have h1 := congrFun (hy x hx) ⟨i, hi⟩
      have h2 := congrFun (hy e fun _ _ => rfl) ⟨i, hi⟩
      exact h1.trans h2.symm
    have hA := (block_zero_iff (aeval F (S ℤ (t : ℤ))) R i (curOf e)).2 fun v hv => by
      have := congrArg Prod.snd (key (fun k => ((e k).1, v k)) fun k hk => Prod.ext rfl (hv k hk))
      simp only [leap_cheb] at this
      exact sub_left_inj.1 this
    have hB := (block_zero_iff (aeval F (S ℤ ((t : ℤ) - 1))) R i (prevOf e)).2 fun v hv => by
      have := congrArg Prod.snd (key (fun k => (v k, (e k).2)) fun k hk => Prod.ext (hv k hk) rfl)
      simp only [leap_cheb] at this
      exact sub_right_inj.1 this
    have hC := (block_zero_iff (aeval F (S ℤ ((t : ℤ) - 2))) R i (prevOf e)).2 fun v hv => by
      have := congrArg Prod.fst (key (fun k => (v k, (e k).2)) fun k hk => Prod.ext (hv k hk) rfl)
      simp only [leap_cheb] at this
      exact sub_right_inj.1 this
    exact fun j hj a => ⟨hA j hj a, hB j hj a, hC j hj a⟩
  · intro h
    refine ⟨fun i : R => (leap ⇑F)^[t] e i, fun x hx => funext fun ⟨i, hi⟩ => ?_⟩
    simp only [leap_cheb]
    have hc : ∀ k, k ∉ R → curOf x k = curOf e k := fun k hk => by simp [hx k hk]
    have hp : ∀ k, k ∉ R → prevOf x k = prevOf e k := fun k hk => by simp [hx k hk]
    rw [(block_zero_iff (aeval F (S ℤ (t : ℤ))) R i (curOf e)).1
        (fun j hj a => (h i hi j hj a).1) (curOf x) hc,
      (block_zero_iff (aeval F (S ℤ ((t : ℤ) - 1))) R i (curOf e)).1
        (fun j hj a => (h i hi j hj a).2.1) (curOf x) hc,
      (block_zero_iff (aeval F (S ℤ ((t : ℤ) - 1))) R i (prevOf e)).1
        (fun j hj a => (h i hi j hj a).2.1) (prevOf x) hp,
      (block_zero_iff (aeval F (S ℤ ((t : ℤ) - 2))) R i (prevOf e)).1
        (fun j hj a => (h i hi j hj a).2.2) (prevOf x) hp]

/-- Lemma D. For a unit `s` of any ring, `U_n(s + s⁻¹) = Σ_{k=0}^{n} s^{n−2k}`. -/
theorem cheb_add_inv {K : Type*} [Ring K] (s : Kˣ) (n : ℕ) :
    aeval ((s : K) + ((s⁻¹ : Kˣ) : K)) (S ℤ (n : ℤ)) =
      ∑ k ∈ Finset.range (n + 1), ((s ^ ((n : ℤ) - 2 * (k : ℤ)) : Kˣ) : K) := by
  have hu : ∀ m : ℤ, ((s : K) + ((s⁻¹ : Kˣ) : K)) * ((s ^ m : Kˣ) : K) =
      ((s ^ (m + 1) : Kˣ) : K) + ((s ^ (m - 1) : Kˣ) : K) := by
    intro m
    rw [add_mul, ← Units.val_mul, ← Units.val_mul, ← zpow_one_add, ← zpow_neg_one, ← zpow_add,
      add_comm (1 : ℤ) m, neg_add_eq_sub]
  induction n using Nat.twoStepInduction with
  | zero => simp
  | one =>
    simp [Finset.sum_range_succ, Polynomial.Chebyshev.S_one]
  | more n h0 h1 =>
    have e2 : ((n + 2 : ℕ) : ℤ) = (n : ℤ) + 2 := by push_cast; ring
    have e1 : ((n + 1 : ℕ) : ℤ) = (n : ℤ) + 1 := by push_cast; ring
    rw [e1] at h1
    rw [e2, Polynomial.Chebyshev.S_add_two, map_sub, map_mul, Polynomial.aeval_X, h1, h0,
      Finset.mul_sum]
    simp_rw [hu]
    rw [Finset.sum_add_distrib, Finset.sum_range_succ (fun k : ℕ => ((s ^ ((n : ℤ) + 1 - 2 * (k : ℤ) - 1) : Kˣ) : K)),
      Finset.sum_range_succ (fun k : ℕ => ((s ^ ((n : ℤ) + 2 - 2 * (k : ℤ)) : Kˣ) : K))]
    have a1 : ∀ k : ℕ, (n : ℤ) + 1 - 2 * (k : ℤ) + 1 = (n : ℤ) + 2 - 2 * (k : ℤ) := fun k => by ring
    have a2 : ∀ k : ℕ, (n : ℤ) + 1 - 2 * (k : ℤ) - 1 = (n : ℤ) - 2 * (k : ℤ) := fun k => by ring
    simp only [a1, a2]
    have a3 : (n : ℤ) - 2 * ((n + 1 : ℕ) : ℤ) = (n : ℤ) + 2 - 2 * ((n + 2 : ℕ) : ℤ) := by
      push_cast; ring
    rw [a3]
    abel

/-! ### 2. The ring half-turn -/

/-- Translation of a ring configuration by `a`. -/
def ringShift (L q : ℕ) (a : Fin 1 → ZMod L) : AddMonoid.End ((Fin 1 → ZMod L) → ZMod q) where
  toFun c := fun i => c (i + a)
  map_zero' := rfl
  map_add' _ _ := rfl

theorem ringShift_apply (L q : ℕ) (a : Fin 1 → ZMod L) (c : (Fin 1 → ZMod L) → ZMod q)
    (i : Fin 1 → ZMod L) : ringShift L q a c i = c (i + a) := rfl

/-- The unit translation of the ring as a unit of the endomorphism ring. -/
def ringShiftU (L q : ℕ) : (AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))ˣ where
  val := ringShift L q (fun _ => 1)
  inv := ringShift L q (fun _ => -1)
  val_inv := by
    refine AddMonoidHom.ext fun c => funext fun i => ?_
    show c (i + (fun _ => 1) + fun _ => -1) = c i
    congr 1; funext k; simp
  inv_val := by
    refine AddMonoidHom.ext fun c => funext fun i => ?_
    show c (i + (fun _ => -1) + fun _ => 1) = c i
    congr 1; funext k; simp

theorem ringShiftU_zpow (L q : ℕ) (m : ℤ) (c : (Fin 1 → ZMod L) → ZMod q)
    (i : Fin 1 → ZMod L) :
    ((ringShiftU L q ^ m : (AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))ˣ) :
        AddMonoid.End ((Fin 1 → ZMod L) → ZMod q)) c i = c (i + fun _ => (m : ZMod L)) := by
  induction m using Int.induction_on generalizing c i with
  | zero =>
    simp only [zpow_zero, Units.val_one, Int.cast_zero]
    show c i = _
    congr 1; funext k; simp
  | succ n ih =>
    rw [zpow_add_one, Units.val_mul]
    show ((ringShiftU L q ^ (n : ℤ) : (AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))ˣ) :
        AddMonoid.End ((Fin 1 → ZMod L) → ZMod q)) (ringShift L q (fun _ => 1) c) i = _
    rw [ih, ringShift_apply]
    congr 1; funext k; simp only [Pi.add_apply]; push_cast; ring
  | pred n ih =>
    rw [zpow_sub_one, Units.val_mul]
    show ((ringShiftU L q ^ (-(n : ℤ)) : (AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))ˣ) :
        AddMonoid.End ((Fin 1 → ZMod L) → ZMod q)) (ringShift L q (fun _ => -1) c) i = _
    rw [ih, ringShift_apply]
    congr 1; funext k; simp only [Pi.add_apply]; push_cast; ring

open OIBridge.SubstratumInterfaceAudit (waveF dir) in
theorem waveHom_one_eq (L q : ℕ) :
    ⇑(waveHom 1 L q 1) = ⇑(((ringShiftU L q : (AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))ˣ) :
          AddMonoid.End ((Fin 1 → ZMod L) → ZMod q)) +
        ((ringShiftU L q)⁻¹ : (AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))ˣ) :
          AddMonoid.End ((Fin 1 → ZMod L) → ZMod q)) := by
  funext c i
  show waveF 1 L q 1 c i = c (i + fun _ => 1) + c (i + fun _ => -1)
  simp only [waveF, one_mul, Fintype.sum_prod_type, Fin.sum_univ_one, Fintype.sum_bool, dir]
  simp only [if_true, Bool.false_eq_true, if_false]
  congr 2 <;> funext k <;> fin_cases k <;> simp

theorem sum_range_periodic {M : Type*} [AddCommMonoid M] (f : ℕ → M) (h : ℕ)
    (hf : ∀ k, f (k + h) = f k) (q : ℕ) :
    ∑ k ∈ Finset.range (q * h), f k = q • ∑ k ∈ Finset.range h, f k := by
  have hp : ∀ m k, f (m * h + k) = f k := by
    intro m; induction m with
    | zero => simp
    | succ m ih => intro k; rw [show (m + 1) * h + k = (m * h + k) + h by ring, hf, ih]
  induction q with
  | zero => simp
  | succ q ih =>
    rw [show (q + 1) * h = q * h + h by ring, Finset.sum_range_add, ih, succ_nsmul]
    simp only [hp]

theorem nsmul_char_end (q : ℕ) {V : Type} (X : AddMonoid.End (V → ZMod q)) : q • X = 0 := by
  refine AddMonoidHom.ext fun c => funext fun i => ?_
  show q • X c i = 0
  rw [nsmul_eq_mul, ZMod.natCast_self, zero_mul]

theorem ring_cheb_block (L q h : ℕ) (hLh : L = h + h) (a : ℤ) :
    ∑ k ∈ Finset.range (q * h),
      ((ringShiftU L q ^ (a - 2 * (k : ℤ)) : (AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))ˣ) :
        AddMonoid.End ((Fin 1 → ZMod L) → ZMod q)) = 0 := by
  rw [sum_range_periodic _ h (fun k => ?_) q, nsmul_char_end]
  refine AddMonoidHom.ext fun c => funext fun i => ?_
  refine (ringShiftU_zpow L q _ c i).trans (Eq.trans ?_ (ringShiftU_zpow L q _ c i).symm)
  congr 1; funext m; simp only [Pi.add_apply]; congr 1
  have : ((a - 2 * ((k + h : ℕ) : ℤ) : ℤ) : ZMod L) = ((a - 2 * (k : ℤ) : ℤ) : ZMod L) - (L : ZMod L) := by
    rw [hLh]; push_cast; ring
  rw [this, ZMod.natCast_self, sub_zero]

/-- R3-2. On the ring with even `L` and alphabet `ZMod q`, `q` odd, `qL/2` steps translate the
whole configuration, both slots, by half the ring. -/
theorem ring_half_turn (L q : ℕ) [NeZero L] (hL : Even L) (hq : Odd q)
    (x : (Fin 1 → ZMod L) → ZMod q × ZMod q) (i : Fin 1 → ZMod L) :
    (leap ⇑(waveHom 1 L q 1))^[q * L / 2] x i = x (i + fun _ => ((L / 2 : ℕ) : ZMod L)) := by
  obtain ⟨h, hLh⟩ := hL
  obtain ⟨r, hr⟩ := hq
  have hh : L / 2 = h := by omega
  have hT : q * L / 2 = q * h := by
    rw [hLh, show q * (h + h) = 2 * (q * h) by ring, Nat.mul_div_cancel_left _ two_pos]
  have hpos : 0 < h := by
    have := NeZero.ne L; omega
  obtain ⟨n, hn⟩ : ∃ n, q * h = n + 1 := ⟨q * h - 1, by
    have : 0 < q * h := Nat.mul_pos (by omega) hpos
    omega⟩
  set U := ringShiftU L q
  set G : AddMonoid.End ((Fin 1 → ZMod L) → ZMod q) :=
    (U : AddMonoid.End ((Fin 1 → ZMod L) → ZMod q)) + ((U⁻¹ : (AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))ˣ) :
      AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))
  have hG : ⇑(waveHom 1 L q 1) = ⇑G := waveHom_one_eq L q
  have h1 : aeval G (S ℤ (((q * h : ℕ) : ℤ) - 1)) = 0 := by
    rw [hn, show (((n + 1 : ℕ) : ℤ) - 1) = (n : ℤ) by push_cast; ring, cheb_add_inv, ← hn]
    exact ring_cheb_block L q h hLh _
  have h0 : ∀ c j, aeval G (S ℤ ((q * h : ℕ) : ℤ)) c j = c (j + fun _ => ((h : ℕ) : ZMod L)) := by
    intro c j
    rw [cheb_add_inv, Finset.sum_range_succ, ring_cheb_block L q h hLh, zero_add, ringShiftU_zpow]
    congr 1; funext m; simp only [Pi.add_apply]; congr 1
    have : ((((q * h : ℕ) : ℤ) - 2 * ((q * h : ℕ) : ℤ) : ℤ) : ZMod L) =
        ((h : ℕ) : ZMod L) - ((r + 1 : ℕ) : ZMod L) * (L : ZMod L) := by
      rw [hLh, hr]; push_cast; ring
    rw [this, ZMod.natCast_self, mul_zero, sub_zero]
  have h2 : aeval G (S ℤ (((q * h : ℕ) : ℤ) - 2)) = -aeval G (S ℤ ((q * h : ℕ) : ℤ)) := by
    have r0 := aeval_S_succ G (((q * h : ℕ) : ℤ) - 1)
    rw [sub_add_cancel, sub_sub, show (1 : ℤ) + 1 = 2 by norm_num, h1, mul_zero, zero_sub] at r0
    rw [r0, neg_neg]
  rw [hG, hT, leap_cheb, hh, h1, h2]
  refine Prod.ext ?_ ?_
  · show (0 : AddMonoid.End ((Fin 1 → ZMod L) → ZMod q)) (curOf x) i -
        (-aeval G (S ℤ ((q * h : ℕ) : ℤ))) (prevOf x) i = _
    rw [endo_neg_apply, Pi.neg_apply, h0]
    simp
  · show aeval G (S ℤ ((q * h : ℕ) : ℤ)) (curOf x) i -
        (0 : AddMonoid.End ((Fin 1 → ZMod L) → ZMod q)) (prevOf x) i = _
    rw [h0]
    simp

/-- R3-3. Under R3-2, every region disjoint from its half-turn translate is prepared at `qL/2`. -/
theorem ring_region_prep (L q : ℕ) [NeZero L] (hL : Even L) (hq : Odd q)
    (R : Finset (Fin 1 → ZMod L))
    (hR : Disjoint R (R.image (· + fun _ => ((L / 2 : ℕ) : ZMod L)))) :
    linB (splitDyn (waveHom 1 L q 1) R ∅ (Finset.disjoint_empty_right R)) (q * L / 2) = 0 := by
  rw [← lin_prep_native (waveHom 1 L q 1) R (q * L / 2) 0]
  refine ⟨fun _ => 0, fun x hx => funext fun ⟨i, hi⟩ => ?_⟩
  show (leap ⇑(waveHom 1 L q 1))^[q * L / 2] x i = 0
  rw [ring_half_turn L q hL hq x i]
  exact hx _ fun h => Finset.disjoint_left.1 hR h (Finset.mem_image_of_mem _ hi)

/-- R3-1 (b). Every single site is prepared, both slots, at `qL/2`. -/
theorem ring_site_prep (L q : ℕ) [NeZero L] (hL : Even L) (hq : Odd q) (i : Fin 1 → ZMod L) :
    linB (splitDyn (waveHom 1 L q 1) {i} ∅ (Finset.disjoint_empty_right _)) (q * L / 2) = 0 := by
  apply ring_region_prep L q hL hq
  rw [Finset.image_singleton, Finset.disjoint_singleton]
  intro h
  obtain ⟨m, hm⟩ := hL
  have hpos : 0 < m := by have := NeZero.ne L; omega
  have hh : L / 2 = m := by omega
  have h0 : ((L / 2 : ℕ) : ZMod L) = 0 := by
    have := congrFun h 0
    simp only [Pi.add_apply] at this
    exact (left_eq_add.1 this)
  rw [ZMod.natCast_eq_zero_iff, hh] at h0
  have := Nat.le_of_dvd hpos h0
  omega

/-! ### 3. Even alphabets -/

theorem wave_cast_iterate (d L q : ℕ) (hq : 2 ∣ q) (t : ℕ)
    (x : (Fin d → ZMod L) → ZMod q × ZMod q) (j : Fin d → ZMod L) :
    Prod.map (ZMod.castHom hq (ZMod 2)) (ZMod.castHom hq (ZMod 2))
        ((leap ⇑(waveHom d L q 1))^[t] x j) =
      (leap ⇑(waveHom d L 2 1))^[t]
        (fun k => Prod.map (ZMod.castHom hq (ZMod 2)) (ZMod.castHom hq (ZMod 2)) (x k)) j := by
  induction t generalizing x with
  | zero => rfl
  | succ t ih =>
    rw [Function.iterate_succ_apply, Function.iterate_succ_apply, ih]
    have hs : (fun k => Prod.map (ZMod.castHom hq (ZMod 2)) (ZMod.castHom hq (ZMod 2))
        (leap ⇑(waveHom d L q 1) x k)) =
        leap ⇑(waveHom d L 2 1)
          (fun k => Prod.map (ZMod.castHom hq (ZMod 2)) (ZMod.castHom hq (ZMod 2)) (x k)) := by
      funext k
      simp only [OIBridge.SecondOrderCircuit.leap_apply, Prod.map_apply, map_sub]
      refine Prod.ext rfl ?_
      show ZMod.castHom hq (ZMod 2) (OIBridge.SubstratumInterfaceAudit.waveF d L q 1 (curOf x) k) -
          _ = OIBridge.SubstratumInterfaceAudit.waveF d L 2 1 _ k - _
      simp [OIBridge.SubstratumInterfaceAudit.waveF, map_sum]
    rw [hs]

/-- R3-4. For even `q`, in every dimension and on every torus, no nonempty region's current
slice is prepared at any time. At `q = 2` this is `wave_noslice`. -/
theorem wave_noslice_even (d L q : ℕ) [NeZero L] (hq : Even q)
    (R : Finset (Fin d → ZMod L)) (hR : R.Nonempty) (t : ℕ) :
    (curR R (Q := ZMod q)).comp
      (linB (splitDyn (waveHom d L q 1) R ∅ (Finset.disjoint_empty_right R)) t) ≠ 0 := by
  intro h
  obtain ⟨i, hi⟩ := hR
  obtain ⟨w, hy⟩ := (lin_prep_proj_native (waveHom d L q 1) R t 0 (curR R)).2 h
  have h0 := hy 0 fun _ _ => rfl
  let x : (Fin d → ZMod L) → ZMod q × ZMod q := fun j => if j = i then (1, 1) else 0
  have hxo : ∀ j, j ∉ R → x j = (0 : (Fin d → ZMod L) → ZMod q × ZMod q) j := by
    intro j hj
    have hji : j ≠ i := fun hji => hj (hji ▸ hi)
    simp [x, hji]
  have h2 := congrFun ((hy x hxo).trans h0.symm) ⟨i, hi⟩
  change ((leap ⇑(waveHom d L q 1))^[t] x i).2 =
    ((leap ⇑(waveHom d L q 1))^[t] (0 : (Fin d → ZMod L) → ZMod q × ZMod q) i).2 at h2
  have hz : (leap ⇑(waveHom d L q 1))^[t] (0 : (Fin d → ZMod L) → ZMod q × ZMod q) = 0 :=
    Function.iterate_fixed (f := leap ⇑(waveHom d L q 1)) (map_zero (leapHom _)) t
  rw [hz] at h2
  have h2q : (2 : ℕ) ∣ q := even_iff_two_dvd.1 hq
  have h3 := congrArg Prod.snd (wave_cast_iterate d L q h2q t x i)
  simp only [Prod.map_snd, h2, Pi.zero_apply, Prod.snd_zero, map_zero] at h3
  set y : (Fin d → ZMod L) → ZMod 2 × ZMod 2 :=
    fun k => Prod.map (ZMod.castHom h2q (ZMod 2)) (ZMod.castHom h2q (ZMod 2)) (x k)
  have hyo : ∀ j, j ≠ i → y j = 0 := by
    intro j hj
    show Prod.map _ _ (x j) = 0
    rw [show x j = 0 by simp [x, hj]]
    exact Prod.ext (map_zero _) (map_zero _)
  have hyi : y i = (1, 1) := by
    show Prod.map _ _ (x i) = _
    rw [show x i = (1, 1) by simp [x]]
    exact Prod.ext (map_one _) (map_one _)
  rw [wave_site_return d L i t y hyo, hyi] at h3
  split_ifs at h3 <;> simp at h3

/-! ### 4. The ring characterization -/

theorem endo_add_apply {M : Type} [AddCommGroup M] (F G : AddMonoid.End M) (v : M) :
    (F + G) v = F v + G v := rfl

/-- The diagonal sequence of the ring's Chebyshev operators, as integers. -/
def ringDiag (L : ℕ) : ℕ → ℤ
  | 0 => 1
  | 1 => if L ∣ 1 then 2 else 0
  | n + 2 => ringDiag L n + if L ∣ n + 2 then 2 else 0

theorem ringDiag_step (L : ℕ) (hL : Odd L) (n : ℕ) :
    ringDiag L (n + 1) - ringDiag L n = (-1) ^ (n + 1 + (n + 1) / L) := by
  have hL0 : L ≠ 0 := by rintro rfl; exact (Nat.not_odd_zero hL)
  induction n with
  | zero =>
    simp only [ringDiag, zero_add]
    by_cases h1 : L = 1
    · subst h1; norm_num
    · have : ¬ L ∣ 1 := fun h => h1 (Nat.dvd_one.1 h)
      rw [if_neg this, Nat.div_eq_of_lt (by omega)]
      norm_num
  | succ n ih =>
    have e : ringDiag L (n + 1 + 1) = ringDiag L n + if L ∣ n + 2 then 2 else 0 := rfl
    have hsd : (n + 2) / L = (n + 1) / L + if L ∣ n + 2 then 1 else 0 := Nat.succ_div
    rw [e, show n + 1 + 1 = n + 2 by ring, hsd]
    by_cases hd : L ∣ n + 2
    · rw [if_pos hd, if_pos hd]
      have hev : Even (n + 1 + (n + 1) / L) := by
        obtain ⟨j, hj⟩ := hd
        have hj1 : (n + 1) / L + 1 = j := by
          have := hsd
          rw [if_pos ⟨j, hj⟩, hj, Nat.mul_div_cancel_left _ (Nat.pos_of_ne_zero hL0)] at this
          omega
        have h2 : Even (n + 1 + (n + 1) / L + 2) := by
          have : n + 1 + (n + 1) / L + 2 = (L + 1) * j := by
            rw [add_mul, one_mul, ← hj, ← hj1]; ring
          rw [this]
          exact (hL.add_one).mul_right j
        exact (Nat.even_add.1 h2).2 even_two
      have hp : ((-1 : ℤ)) ^ (n + 1 + (n + 1) / L) = 1 := hev.neg_one_pow
      rw [hp] at ih
      rw [show n + 2 + ((n + 1) / L + 1) = n + 1 + (n + 1) / L + 2 by ring, pow_add, hp]
      linarith
    · rw [if_neg hd, if_neg hd, add_zero, add_zero]
      rw [show n + 2 + (n + 1) / L = n + 1 + (n + 1) / L + 1 by ring, pow_succ]
      linarith

theorem ringShiftU_zpow_diag (L q : ℕ) (m : ℤ) (i : Fin 1 → ZMod L) :
    ((ringShiftU L q ^ m : (AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))ˣ) :
        AddMonoid.End ((Fin 1 → ZMod L) → ZMod q)) (Pi.single i 1) i =
      if (L : ℤ) ∣ m then 1 else 0 := by
  rw [ringShiftU_zpow]
  by_cases hm : (L : ℤ) ∣ m
  · have : (m : ZMod L) = 0 := (ZMod.intCast_zmod_eq_zero_iff_dvd m L).2 hm
    rw [if_pos hm, this]
    have : (i + fun _ => (0 : ZMod L)) = i := by funext k; simp
    rw [this, Pi.single_eq_same]
  · rw [if_neg hm]
    apply Pi.single_eq_of_ne
    intro h
    have := congrFun h 0
    simp only [Pi.add_apply, add_eq_left] at this
    exact hm ((ZMod.intCast_zmod_eq_zero_iff_dvd m L).1 this)

theorem ring_diag_eq (L q : ℕ) (i : Fin 1 → ZMod L) (n : ℕ) :
    aeval ((ringShiftU L q : AddMonoid.End ((Fin 1 → ZMod L) → ZMod q)) +
        (((ringShiftU L q)⁻¹ : (AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))ˣ) :
          AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))) (S ℤ (n : ℤ)) (Pi.single i 1) i =
      (ringDiag L n : ZMod q) := by
  induction n using Nat.twoStepInduction with
  | zero => simp [ringDiag]
  | one =>
    rw [cheb_add_inv, Finset.sum_range_succ, Finset.sum_range_one]
    rw [endo_add_apply, Pi.add_apply, ringShiftU_zpow_diag, ringShiftU_zpow_diag]
    simp only [ringDiag]
    by_cases h : L ∣ 1
    · have h' : (L : ℤ) ∣ 1 := Int.natCast_dvd_natCast.2 h
      rw [if_pos h]
      simp [h']
      norm_num
    · have h' : ¬ (L : ℤ) ∣ 1 := fun h' => h (Int.natCast_dvd_natCast.1 h')
      rw [if_neg h]
      simp [h']
  | more n h0 h1 =>
    rw [cheb_add_inv, Finset.sum_range_succ, Finset.sum_range_succ']
    have hs : ∑ k ∈ Finset.range (n + 1),
        ((ringShiftU L q ^ (((n + 2 : ℕ) : ℤ) - 2 * ((k + 1 : ℕ) : ℤ)) :
          (AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))ˣ) : AddMonoid.End ((Fin 1 → ZMod L) → ZMod q)) =
        aeval ((ringShiftU L q : AddMonoid.End ((Fin 1 → ZMod L) → ZMod q)) +
          (((ringShiftU L q)⁻¹ : (AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))ˣ) :
            AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))) (S ℤ (n : ℤ)) := by
      rw [cheb_add_inv]
      refine Finset.sum_congr rfl fun k _ => ?_
      congr 2; push_cast; ring
    rw [hs]
    rw [endo_add_apply, endo_add_apply, Pi.add_apply, Pi.add_apply, h0, ringShiftU_zpow_diag, ringShiftU_zpow_diag]
    have e1 : ((n + 2 : ℕ) : ℤ) - 2 * ((0 : ℕ) : ℤ) = ((n + 2 : ℕ) : ℤ) := by push_cast; ring
    have e2 : ((n + 2 : ℕ) : ℤ) - 2 * ((n + 2 : ℕ) : ℤ) = -((n + 2 : ℕ) : ℤ) := by ring
    rw [e1, e2]
    show _ = ((ringDiag L n + if L ∣ n + 2 then 2 else 0 : ℤ) : ZMod q)
    by_cases h : L ∣ n + 2
    · have h' : (L : ℤ) ∣ ((n + 2 : ℕ) : ℤ) := Int.natCast_dvd_natCast.2 h
      have h'' : (L : ℤ) ∣ -((n + 2 : ℕ) : ℤ) := (dvd_neg).2 h'
      simp only [if_pos h, if_pos h', if_pos h'']; push_cast; ring
    · have h' : ¬ (L : ℤ) ∣ ((n + 2 : ℕ) : ℤ) := fun h' => h (Int.natCast_dvd_natCast.1 h')
      have h'' : ¬ (L : ℤ) ∣ -((n + 2 : ℕ) : ℤ) := fun h'' => h' ((dvd_neg).1 h'')
      simp only [if_neg h, if_neg h', if_neg h'']; push_cast; ring

theorem ring_diag_ne (L q : ℕ) (hL : Odd L) (hq : 2 ≤ q) (i : Fin 1 → ZMod L) (t : ℕ) :
    ¬ (aeval ((ringShiftU L q : AddMonoid.End ((Fin 1 → ZMod L) → ZMod q)) +
        (((ringShiftU L q)⁻¹ : (AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))ˣ) :
          AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))) (S ℤ (t : ℤ)) (Pi.single i 1) i = 0 ∧
      aeval ((ringShiftU L q : AddMonoid.End ((Fin 1 → ZMod L) → ZMod q)) +
        (((ringShiftU L q)⁻¹ : (AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))ˣ) :
          AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))) (S ℤ ((t : ℤ) - 1)) (Pi.single i 1) i = 0) := by
  have : Fact (1 < q) := ⟨by omega⟩
  rintro ⟨ha, hb⟩
  cases t with
  | zero =>
    rw [ring_diag_eq] at ha
    simp [ringDiag] at ha
  | succ n =>
    rw [ring_diag_eq] at ha
    rw [show ((n + 1 : ℕ) : ℤ) - 1 = (n : ℤ) by push_cast; ring, ring_diag_eq] at hb
    have hd := congrArg (fun z : ℤ => (z : ZMod q)) (ringDiag_step L hL n)
    simp only [Int.cast_sub, ha, hb, sub_zero, Int.cast_pow, Int.cast_neg, Int.cast_one] at hd
    exact ((isUnit_neg_one (α := ZMod q)).pow _).ne_zero hd.symm

theorem ring_noslice_odd (L q : ℕ) [NeZero L] (hL : Odd L) (hq : 2 ≤ q)
    (R : Finset (Fin 1 → ZMod L)) (hR : R.Nonempty) (t : ℕ) :
    (curR R (Q := ZMod q)).comp
      (linB (splitDyn (waveHom 1 L q 1) R ∅ (Finset.disjoint_empty_right R)) t) ≠ 0 := by
  intro h
  obtain ⟨i, hi⟩ := hR
  obtain ⟨w, hy⟩ := (lin_prep_proj_native (waveHom 1 L q 1) R t 0 (curR R)).2 h
  have hG := waveHom_one_eq L q
  have hp := (slice_prep_iff_cheb ((ringShiftU L q : AddMonoid.End ((Fin 1 → ZMod L) → ZMod q)) +
      (((ringShiftU L q)⁻¹ : (AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))ˣ) :
        AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))) R t 0).1
    ⟨w, fun x hx => by rw [← hG]; exact hy x hx⟩ i hi i hi 1
  exact ring_diag_ne L q hL hq i t hp

/-- R3-1, (a) ↔ (c). On the ring, some nonempty region's current slice is prepared at some time
iff `L` is even and `q` is odd. -/
theorem ring_slice_iff (L q : ℕ) [NeZero L] (hq : 2 ≤ q) :
    (∃ (R : Finset (Fin 1 → ZMod L)) (_ : R.Nonempty) (t : ℕ),
        (curR R (Q := ZMod q)).comp
          (linB (splitDyn (waveHom 1 L q 1) R ∅ (Finset.disjoint_empty_right R)) t) = 0) ↔
      Even L ∧ Odd q := by
  constructor
  · rintro ⟨R, hR, t, h⟩
    rcases Nat.even_or_odd q with hqe | hqo
    · exact absurd h (wave_noslice_even 1 L q hqe R hR t)
    refine ⟨?_, hqo⟩
    by_contra hLo
    rw [Nat.not_even_iff_odd] at hLo
    exact ring_noslice_odd L q hLo hq R hR t h
  · rintro ⟨hL, hq'⟩
    refine ⟨{0}, Finset.singleton_nonempty 0, q * L / 2, ?_⟩
    rw [ring_site_prep L q hL hq' 0, AddMonoidHom.comp_zero]

/-! ### 5. Recording -/

theorem waveHom_one_val (L q : ℕ) (c : (Fin 1 → ZMod L) → ZMod q) (m : Fin 1 → ZMod L) :
    waveHom 1 L q 1 c m = c (m + fun _ => 1) + c (m + fun _ => -1) := by
  rw [waveHom_one_eq]; rfl

theorem ring_leap_apply (L q : ℕ) (y : (Fin 1 → ZMod L) → ZMod q × ZMod q) (m : Fin 1 → ZMod L) :
    leap ⇑(waveHom 1 L q 1) y m =
      ((y m).2, (y (m + fun _ => 1)).2 + (y (m + fun _ => -1)).2 - (y m).1) := by
  rw [OIBridge.SecondOrderCircuit.leap_apply, waveHom_one_val]; rfl

theorem ring_half_turn_succ (L q : ℕ) [NeZero L] (hL : Even L) (hq : Odd q)
    (x : (Fin 1 → ZMod L) → ZMod q × ZMod q) (m : Fin 1 → ZMod L) :
    (leap ⇑(waveHom 1 L q 1))^[q * L / 2 + 1] x m =
      ((x (m + fun _ => ((L / 2 : ℕ) : ZMod L))).2,
        (x (m + (fun _ => ((L / 2 : ℕ) : ZMod L)) + fun _ => 1)).2 +
          (x (m + (fun _ => ((L / 2 : ℕ) : ZMod L)) + fun _ => -1)).2 -
          (x (m + fun _ => ((L / 2 : ℕ) : ZMod L))).1) := by
  have hT : (leap ⇑(waveHom 1 L q 1))^[q * L / 2] x =
      fun k => x (k + fun _ => ((L / 2 : ℕ) : ZMod L)) := funext (ring_half_turn L q hL hq x)
  rw [Function.iterate_succ_apply', hT, ring_leap_apply]
  simp only [add_right_comm _ (fun _ => ((L / 2 : ℕ) : ZMod L))]

theorem ring_ne_add (L : ℕ) (n : ℕ) (hn0 : 0 < n) (hn : n < L) (i : Fin 1 → ZMod L) :
    (i + fun _ => (n : ZMod L)) ≠ i := by
  intro h
  have := congrFun h 0
  simp only [Pi.add_apply, add_eq_left] at this
  have := Nat.le_of_dvd hn0 ((ZMod.natCast_eq_zero_iff n L).1 this)
  omega

/-- Case A, (L1) and (L2). At `qL/2` the region `R` holds the initial pairs of `R + L/2`, with
every site free, and no site outside `R` depends on them. -/
theorem ring_half_turn_swap (L q : ℕ) [NeZero L] (hL : Even L) (hq : Odd q)
    (R : Finset (Fin 1 → ZMod L)) :
    HoldsRecord (leap ⇑(waveHom 1 L q 1))
        (fun (x : (Fin 1 → ZMod L) → ZMod q × ZMod q) (i : R) => x i) Set.univ (q * L / 2)
        (fun (x : (Fin 1 → ZMod L) → ZMod q × ZMod q) (i : R) =>
          x ((i : Fin 1 → ZMod L) + fun _ => ((L / 2 : ℕ) : ZMod L))) ∧
      ∀ x x' : (Fin 1 → ZMod L) → ZMod q × ZMod q,
        (∀ k, k ∉ R.image (· + fun _ => ((L / 2 : ℕ) : ZMod L)) → x k = x' k) →
        ∀ k, k ∉ R →
          (leap ⇑(waveHom 1 L q 1))^[q * L / 2] x k = (leap ⇑(waveHom 1 L q 1))^[q * L / 2] x' k := by
  refine ⟨⟨id, fun x _ => funext fun i => ring_half_turn L q hL hq x i⟩, fun x x' hx k hk => ?_⟩
  rw [ring_half_turn L q hL hq x k, ring_half_turn L q hL hq x' k]
  refine hx _ fun hm => hk ?_
  obtain ⟨r, hr, hrk⟩ := Finset.mem_image.1 hm
  rwa [add_right_cancel hrk] at hr

/-- Case A, (L3). At `qL/2 + 1` the holder `{i}` and the sites other than `i` both determine the
current value `c_j` of `j = i + L/2`, with only the previous value `p_{j+1}` fixed. -/
theorem ring_copy_cur (L q : ℕ) [NeZero L] (hL : Even L) (hL4 : 4 ≤ L) (hq : Odd q)
    (i : Fin 1 → ZMod L) (p : ZMod q) :
    (∃ dec : ZMod q × ZMod q → ZMod q, ∀ x : (Fin 1 → ZMod L) → ZMod q × ZMod q,
        dec ((leap ⇑(waveHom 1 L q 1))^[q * L / 2 + 1] x i) =
          (x (i + fun _ => ((L / 2 : ℕ) : ZMod L))).2) ∧
      (∃ dec' : ({k : Fin 1 → ZMod L // k ≠ i} → ZMod q × ZMod q) → ZMod q,
        ∀ x : (Fin 1 → ZMod L) → ZMod q × ZMod q,
          (x (i + fun _ => ((L / 2 + 1 : ℕ) : ZMod L))).1 = p →
          dec' (fun k => (leap ⇑(waveHom 1 L q 1))^[q * L / 2 + 1] x k) =
            (x (i + fun _ => ((L / 2 : ℕ) : ZMod L))).2) := by
  refine ⟨⟨Prod.fst, fun x => by rw [ring_half_turn_succ L q hL hq]⟩, ?_⟩
  have h1 : (i + fun _ => ((1 : ℕ) : ZMod L)) ≠ i := ring_ne_add L 1 one_pos (by omega) i
  have h2 : (i + fun _ => ((2 : ℕ) : ZMod L)) ≠ i := ring_ne_add L 2 two_pos (by omega) i
  refine ⟨fun s => (s ⟨_, h1⟩).2 - (s ⟨_, h2⟩).1 + p, fun x hp => ?_⟩
  simp only [ring_half_turn_succ L q hL hq]
  have e1 : (i + (fun _ => ((1 : ℕ) : ZMod L)) + (fun _ => ((L / 2 : ℕ) : ZMod L)) + fun _ => -1) =
      i + fun _ => ((L / 2 : ℕ) : ZMod L) := by
    funext k; simp only [Pi.add_apply]; push_cast; ring
  have e2 : (i + fun _ => ((2 : ℕ) : ZMod L)) + (fun _ => ((L / 2 : ℕ) : ZMod L)) =
      (i + (fun _ => ((1 : ℕ) : ZMod L)) + (fun _ => ((L / 2 : ℕ) : ZMod L)) + fun _ => 1) := by
    funext k; simp only [Pi.add_apply]; push_cast; ring
  have e3 : (i + (fun _ => ((1 : ℕ) : ZMod L)) + fun _ => ((L / 2 : ℕ) : ZMod L)) =
      i + fun _ => ((L / 2 + 1 : ℕ) : ZMod L) := by
    funext k; simp only [Pi.add_apply]; push_cast; ring
  rw [e1, e2, e3, hp]
  ring

/-- Case A, (L3), the bound. At `qL/2 + 1` the state of the sites other than `i` does not depend
on the previous value `p_j` of `j = i + L/2`, whatever every other value is. -/
theorem ring_copy_cur_only (L q : ℕ) [NeZero L] (hL : Even L) (hq : Odd q)
    (i : Fin 1 → ZMod L) (x x' : (Fin 1 → ZMod L) → ZMod q × ZMod q)
    (hx : ∀ k, k ≠ i + (fun _ => ((L / 2 : ℕ) : ZMod L)) → x k = x' k)
    (hc : (x (i + fun _ => ((L / 2 : ℕ) : ZMod L))).2 = (x' (i + fun _ => ((L / 2 : ℕ) : ZMod L))).2)
    (k : Fin 1 → ZMod L) (hk : k ≠ i) :
    (leap ⇑(waveHom 1 L q 1))^[q * L / 2 + 1] x k =
      (leap ⇑(waveHom 1 L q 1))^[q * L / 2 + 1] x' k := by
  have hcur : ∀ m, (x m).2 = (x' m).2 := by
    intro m
    by_cases hm : m = i + fun _ => ((L / 2 : ℕ) : ZMod L)
    · rw [hm]; exact hc
    · rw [hx m hm]
  have hkx : x (k + fun _ => ((L / 2 : ℕ) : ZMod L)) = x' (k + fun _ => ((L / 2 : ℕ) : ZMod L)) :=
    hx _ fun h => hk (add_right_cancel h)
  rw [ring_half_turn_succ L q hL hq, ring_half_turn_succ L q hL hq, hcur, hcur, hcur, hkx]

/-- The ring's coupling as `s + s⁻¹` in the endomorphism ring. -/
def ringG (L q : ℕ) : AddMonoid.End ((Fin 1 → ZMod L) → ZMod q) :=
  ((ringShiftU L q : (AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))ˣ) :
      AddMonoid.End ((Fin 1 → ZMod L) → ZMod q)) +
    ((ringShiftU L q)⁻¹ : (AddMonoid.End ((Fin 1 → ZMod L) → ZMod q))ˣ)

theorem ring_cheb_entry (L q n : ℕ) (m j : Fin 1 → ZMod L) (a : ZMod q) :
    aeval (ringG L q) (S ℤ (n : ℤ)) (Pi.single m a) j =
      ∑ k ∈ Finset.range (n + 1),
        if (j + fun _ => (((n : ℤ) - 2 * (k : ℤ) : ℤ) : ZMod L)) = m then a else 0 := by
  rw [ringG, cheb_add_inv]
  rw [show ∀ (f : ℕ → AddMonoid.End ((Fin 1 → ZMod L) → ZMod q)) (v : (Fin 1 → ZMod L) → ZMod q),
      (∑ k ∈ Finset.range (n + 1), f k) v = ∑ k ∈ Finset.range (n + 1), f k v from
    fun f v => AddMonoidHom.finsetSum_apply _ _ _, Finset.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [ringShiftU_zpow, Pi.single_apply]

theorem ring_entry_diag (L q : ℕ) [NeZero L] (n : ℤ) (h1 : -1 ≤ n) (h2 : n < L)
    (j : Fin 1 → ZMod L) (a : ZMod q) :
    aeval (ringG L q) (S ℤ n) (Pi.single j a) j = if Even n then a else 0 := by
  obtain rfl | ⟨r, rfl⟩ : n = -1 ∨ ∃ r : ℕ, n = r := by
    rcases le_or_gt 0 n with h | h
    · exact Or.inr ⟨n.toNat, (Int.toNat_of_nonneg h).symm⟩
    · exact Or.inl (by omega)
  · rw [Polynomial.Chebyshev.S_neg_one, map_zero]
    have : ¬ Even (-1 : ℤ) := by decide
    rw [if_neg this]; rfl
  · rw [ring_cheb_entry]
    have hc : ∀ k ∈ Finset.range (r + 1),
        ((if (j + fun _ => (((r : ℤ) - 2 * (k : ℤ) : ℤ) : ZMod L)) = j then a else 0) =
          if r = 2 * k then a else 0) := by
      intro k hk
      have hk' : k ≤ r := Nat.lt_succ_iff.1 (Finset.mem_range.1 hk)
      congr 1
      apply propext
      constructor
      · intro h
        have := congrFun h 0
        simp only [Pi.add_apply, add_eq_left] at this
        have hd := (ZMod.intCast_zmod_eq_zero_iff_dvd _ L).1 this
        have := Int.eq_zero_of_abs_lt_dvd hd (by rw [abs_lt]; constructor <;> omega)
        omega
      · intro h
        funext t
        simp only [Pi.add_apply]
        rw [h]; push_cast; simp
    rw [Finset.sum_congr rfl hc]
    by_cases he : Even (r : ℤ)
    · obtain ⟨u, hu⟩ := (Int.even_coe_nat r).1 he
      rw [if_pos he, Finset.sum_eq_single u]
      · rw [if_pos (by omega)]
      · intro b _ hb; rw [if_neg (by omega)]
      · intro hu'; exact absurd (Finset.mem_range.2 (by omega)) hu'
    · rw [if_neg he]
      refine Finset.sum_eq_zero fun k _ => if_neg fun h => he ?_
      exact (Int.even_coe_nat r).2 ⟨k, by omega⟩

theorem ring_entry_far (L q H : ℕ) [NeZero L] (hLH : L = H + H) (n : ℤ) (h1 : -1 ≤ n) (h2 : n < H)
    (j m : Fin 1 → ZMod L) (hm : m = j + fun _ => (H : ZMod L)) (a : ZMod q) :
    aeval (ringG L q) (S ℤ n) (Pi.single m a) j = 0 := by
  obtain rfl | ⟨r, rfl⟩ : n = -1 ∨ ∃ r : ℕ, n = r := by
    rcases le_or_gt 0 n with h | h
    · exact Or.inr ⟨n.toNat, (Int.toNat_of_nonneg h).symm⟩
    · exact Or.inl (by omega)
  · rw [Polynomial.Chebyshev.S_neg_one, map_zero]; rfl
  · rw [ring_cheb_entry]
    refine Finset.sum_eq_zero fun k hk => if_neg fun h => ?_
    have hk' : k ≤ r := Nat.lt_succ_iff.1 (Finset.mem_range.1 hk)
    rw [hm] at h
    have := congrFun h 0
    simp only [Pi.add_apply, add_right_inj] at this
    have hd := (ZMod.intCast_eq_intCast_iff_dvd_sub _ ((H : ℕ) : ℤ) L).1 (by push_cast; exact this)
    have := Int.eq_zero_of_abs_lt_dvd hd (by rw [abs_lt]; constructor <;> omega)
    omega

theorem end_apply_two {ι Q : Type} [DecidableEq ι] [AddCommGroup Q] (A : AddMonoid.End (ι → Q))
    (v w : ι → Q) (i j : ι) (hij : i ≠ j) (h : ∀ m, m ≠ i → m ≠ j → v m = w m) (k : ι) :
    A v k = A w k + A (Pi.single j (v j - w j)) k + A (Pi.single i (v i - w i)) k := by
  have hv : v = w + Pi.single j (v j - w j) + Pi.single i (v i - w i) := by
    funext m
    by_cases hmi : m = i
    · subst hmi; simp [hij]
    · by_cases hmj : m = j
      · subst hmj; simp [hmi]
      · simp [hmi, hmj, h m hmi hmj]
  conv_lhs => rw [hv]
  rw [map_add, map_add]; rfl

theorem ring_half_half (L : ℕ) (hL : Even L) (i : Fin 1 → ZMod L) :
    (i + (fun _ => ((L / 2 : ℕ) : ZMod L)) + fun _ => ((L / 2 : ℕ) : ZMod L)) = i := by
  obtain ⟨H, hLH⟩ := hL
  have hh : L / 2 = H := by omega
  funext k; simp only [Pi.add_apply, hh]
  rw [add_assoc, ← Nat.cast_add, ← hLH, ZMod.natCast_self, add_zero]

/-- The window core: for `s < L/2`, the pair at `j` after `s` steps determines the initial pair
at `j`, with every site other than `j` and `j + L/2` fixed. -/
theorem ring_window_core (L q : ℕ) [NeZero L] (hL : Even L) (s : ℕ) (hs : s < L / 2)
    (j : Fin 1 → ZMod L) (e : (Fin 1 → ZMod L) → ZMod q × ZMod q) :
    ∃ dec : ZMod q × ZMod q → ZMod q × ZMod q, ∀ x : (Fin 1 → ZMod L) → ZMod q × ZMod q,
      (∀ m, m ≠ j + (fun _ => ((L / 2 : ℕ) : ZMod L)) → m ≠ j → x m = e m) →
      dec ((leap ⇑(ringG L q))^[s] x j) = x j := by
  obtain ⟨H, hLH⟩ := id hL
  have hh : L / 2 = H := by omega
  have hHL : H < L := by have := NeZero.ne L; omega
  set i := j + fun _ => ((L / 2 : ℕ) : ZMod L) with hi0
  have hij : i ≠ j := ring_ne_add L (L / 2) (by omega) (by omega) j
  have hi : i = j + fun _ => ((H : ℕ) : ZMod L) := by rw [hi0, hh]
  rcases Nat.eq_zero_or_pos s with rfl | hs0
  · exact ⟨id, fun x _ => rfl⟩
  set K := (leap ⇑(ringG L q))^[s] e j
  refine ⟨fun v => if Even s then ((e j).1 + K.1 - v.1, (e j).2 + v.2 - K.2)
      else ((e j).1 + K.2 - v.2, (e j).2 + v.1 - K.1), fun x hx => ?_⟩
  have hK : K = _ := leap_cheb (ringG L q) s e j
  rw [leap_cheb]
  have hc : ∀ m, m ≠ i → m ≠ j → curOf x m = curOf e m := fun m h1 h2 => by simp [hx m h1 h2]
  have hp : ∀ m, m ≠ i → m ≠ j → prevOf x m = prevOf e m := fun m h1 h2 => by simp [hx m h1 h2]
  have hb : ∀ n : ℤ, -1 ≤ n → n < H → ∀ v w : (Fin 1 → ZMod L) → ZMod q,
      (∀ m, m ≠ i → m ≠ j → v m = w m) →
      aeval (ringG L q) (S ℤ n) v j = aeval (ringG L q) (S ℤ n) w j +
        (if Even n then v j - w j else 0) := by
    intro n h1 h2 v w hvw
    rw [end_apply_two _ v w i j hij hvw, ring_entry_diag L q n h1 (by omega),
      ring_entry_far L q H hLH n h1 h2 j i hi, add_zero]
  have hs1 : ((s : ℤ) - 2) = -1 ∨ 0 ≤ (s : ℤ) - 2 := by omega
  rw [hb (s : ℤ) (by omega) (by omega) _ _ hc, hb ((s : ℤ) - 1) (by omega) (by omega) _ _ hc,
    hb ((s : ℤ) - 1) (by omega) (by omega) _ _ hp]
  have hm2 : ∀ v w : (Fin 1 → ZMod L) → ZMod q, (∀ m, m ≠ i → m ≠ j → v m = w m) →
      aeval (ringG L q) (S ℤ ((s : ℤ) - 2)) v j = aeval (ringG L q) (S ℤ ((s : ℤ) - 2)) w j +
        (if Even ((s : ℤ) - 2) then v j - w j else 0) := by
    intro v w hvw
    rcases hs1 with h | h
    · rw [h, Polynomial.Chebyshev.S_neg_one, map_zero]
      have : ¬ Even (-1 : ℤ) := by decide
      rw [if_neg this]; simp
    · exact hb _ (by omega) (by omega) v w hvw
  rw [hm2 _ _ hp]
  simp only [OIBridge.SecondOrderCircuit.curOf_apply, OIBridge.SecondOrderCircuit.prevOf_apply] at *
  have e1 : Even ((s : ℤ) - 1) ↔ ¬ Even s := by
    rw [Int.even_sub_one, Int.even_coe_nat]
  have e2 : Even ((s : ℤ) - 2) ↔ Even s := by
    rw [Int.even_sub, Int.even_coe_nat]; simp
  have e0 : Even (s : ℤ) ↔ Even s := Int.even_coe_nat s
  by_cases hev : Even s
  · simp only [e1, e2, e0, hev, not_true_eq_false, if_false, if_true, hK]
    refine Prod.ext ?_ ?_ <;> simp <;> ring
  · simp only [e1, e2, e0, hev, not_false_eq_true, if_false, if_true, hK]
    refine Prod.ext ?_ ?_ <;> simp <;> ring

/-- Case A, (L4), forward window. For `0 ≤ s < L/2`, the holder `{i}` determines the full initial
pair of `j = i + L/2` at `qL/2 + s`, with every site other than `i` and `j` fixed at `e`. -/
theorem ring_window_fwd (L q : ℕ) [NeZero L] (hL : Even L) (hq : Odd q) (s : ℕ) (hs : s < L / 2)
    (i : Fin 1 → ZMod L) (e : (Fin 1 → ZMod L) → ZMod q × ZMod q) :
    ∃ dec : ZMod q × ZMod q → ZMod q × ZMod q, ∀ x : (Fin 1 → ZMod L) → ZMod q × ZMod q,
      (∀ m, m ≠ i → m ≠ i + (fun _ => ((L / 2 : ℕ) : ZMod L)) → x m = e m) →
      dec ((leap ⇑(waveHom 1 L q 1))^[q * L / 2 + s] x i) =
        x (i + fun _ => ((L / 2 : ℕ) : ZMod L)) := by
  obtain ⟨dec, hdec⟩ := ring_window_core L q hL s hs (i + fun _ => ((L / 2 : ℕ) : ZMod L)) e
  have hii := ring_half_half L hL i
  refine ⟨dec, fun x hx => ?_⟩
  rw [Function.iterate_add_apply, ring_half_turn L q hL hq, waveHom_one_eq]
  exact hdec x fun m h1 h2 => hx m (by rwa [hii] at h1) h2

/-- Time reversal of the second-order update: swapping both slots, stepping and swapping back
undoes a step. -/
theorem leap_swap_leap {ι Q : Type} [DecidableEq ι] [AddCommGroup Q] (F : (ι → Q) → (ι → Q)) (w : ι → Q × Q) :
    leap F (fun m => (leap F w m).swap) = fun m => (w m).swap := by
  funext m
  have hc : curOf (fun m => (leap F w m).swap) = curOf w := by
    funext k; simp [OIBridge.SecondOrderCircuit.leap_apply]
  rw [OIBridge.SecondOrderCircuit.leap_apply, hc]
  simp [OIBridge.SecondOrderCircuit.leap_apply, Prod.swap]

theorem iterate_leap_swap {ι Q : Type} [DecidableEq ι] [AddCommGroup Q] (F : (ι → Q) → (ι → Q)) (s : ℕ)
    (w : ι → Q × Q) :
    (leap F)^[s] (fun m => ((leap F)^[s] w m).swap) = fun m => (w m).swap := by
  induction s generalizing w with
  | zero => rfl
  | succ s ih =>
    rw [Function.iterate_succ_apply, Function.iterate_succ_apply']
    rw [leap_swap_leap, ih]

/-- Case A, (L4), backward window: the same at `qL/2 − s` for `0 < s < L/2`. -/
theorem ring_window_bwd (L q : ℕ) [NeZero L] (hL : Even L) (hq : Odd q) (s : ℕ) (hs0 : 0 < s)
    (hs : s < L / 2) (i : Fin 1 → ZMod L) (e : (Fin 1 → ZMod L) → ZMod q × ZMod q) :
    ∃ dec : ZMod q × ZMod q → ZMod q × ZMod q, ∀ x : (Fin 1 → ZMod L) → ZMod q × ZMod q,
      (∀ m, m ≠ i → m ≠ i + (fun _ => ((L / 2 : ℕ) : ZMod L)) → x m = e m) →
      dec ((leap ⇑(waveHom 1 L q 1))^[q * L / 2 - s] x i) =
        x (i + fun _ => ((L / 2 : ℕ) : ZMod L)) := by
  obtain ⟨dec, hdec⟩ := ring_window_core L q hL s hs i
    (fun m => (e (m + fun _ => ((L / 2 : ℕ) : ZMod L))).swap)
  refine ⟨fun v => (dec v.swap).swap, fun x hx => ?_⟩
  have hsT : s ≤ q * L / 2 := by
    obtain ⟨r, hr⟩ := hq
    have : L / 2 ≤ q * L / 2 := Nat.div_le_div_right (Nat.le_mul_of_pos_left L (by omega))
    omega
  set f := leap ⇑(waveHom 1 L q 1)
  set z := f^[q * L / 2 - s] x
  have hz : f^[s] z = f^[q * L / 2] x := by
    rw [← Function.iterate_add_apply, Nat.add_sub_cancel' hsT]
  have hrev := iterate_leap_swap (⇑(waveHom 1 L q 1)) s z
  rw [hz] at hrev
  have hT : f^[q * L / 2] x = fun m => x (m + fun _ => ((L / 2 : ℕ) : ZMod L)) :=
    funext (ring_half_turn L q hL hq x)
  rw [hT] at hrev
  have hzi : z i = ((f^[s] (fun m => (x (m + fun _ => ((L / 2 : ℕ) : ZMod L))).swap)) i).swap := by
    have := congrFun hrev i
    simp only at this
    show z i = ((leap ⇑(waveHom 1 L q 1))^[s] _ i).swap
    rw [this, Prod.swap_swap]
  show (dec (z i).swap).swap = _
  rw [hzi, Prod.swap_swap]
  have hG : f = leap ⇑(ringG L q) := by
    rw [show f = leap ⇑(waveHom 1 L q 1) from rfl, waveHom_one_eq]; rfl
  rw [hG, hdec _ fun m h1 h2 => ?_]
  · rfl
  · congr 1
    refine hx _ (fun h => h1 ?_) (fun h => h2 (add_right_cancel h))
    rw [← h, ring_half_half L hL]

/-- Case A, (L5). With exactly `p_i`, `c_{i−1}`, the pair `x_j` and `c_{j−1}` fixed
(`j = i + L/2`), the holder `{i}` determines `c_{i+1}` at `t = 1`, holds a fixed pair at `qL/2`,
and determines `c_{j+1}` at `qL/2 + 1`. -/
theorem ring_memory_reuse (L q : ℕ) [NeZero L] (hL : Even L) (hL6 : 6 ≤ L) (hq : Odd q)
    (i : Fin 1 → ZMod L) (e : (Fin 1 → ZMod L) → ZMod q × ZMod q) :
    ∃ (dec₁ : ZMod q × ZMod q → ZMod q) (y : ZMod q × ZMod q) (dec₃ : ZMod q × ZMod q → ZMod q),
      ∀ x : (Fin 1 → ZMod L) → ZMod q × ZMod q,
        (x i).1 = (e i).1 → (x (i - fun _ => 1)).2 = (e (i - fun _ => 1)).2 →
        x (i + fun _ => ((L / 2 : ℕ) : ZMod L)) = e (i + fun _ => ((L / 2 : ℕ) : ZMod L)) →
        (x (i + (fun _ => ((L / 2 : ℕ) : ZMod L)) - fun _ => 1)).2 =
          (e (i + (fun _ => ((L / 2 : ℕ) : ZMod L)) - fun _ => 1)).2 →
        dec₁ (leap ⇑(waveHom 1 L q 1) x i) = (x (i + fun _ => 1)).2 ∧
          (leap ⇑(waveHom 1 L q 1))^[q * L / 2] x i = y ∧
          dec₃ ((leap ⇑(waveHom 1 L q 1))^[q * L / 2 + 1] x i) =
            (x (i + fun _ => ((L / 2 + 1 : ℕ) : ZMod L))).2 := by
  have hm : ∀ m : Fin 1 → ZMod L, (m + fun _ => -1) = m - fun _ => 1 := fun m => by
    funext k; simp [sub_eq_add_neg]
  refine ⟨fun v => v.2 - (e (i - fun _ => 1)).2 + (e i).1, e (i + fun _ => ((L / 2 : ℕ) : ZMod L)),
    fun v => v.2 - (e (i + (fun _ => ((L / 2 : ℕ) : ZMod L)) - fun _ => 1)).2 +
      (e (i + fun _ => ((L / 2 : ℕ) : ZMod L))).1, fun x hp hc hj hcj => ⟨?_, ?_, ?_⟩⟩
  · rw [ring_leap_apply, hm, hp, hc]; ring
  · rw [ring_half_turn L q hL hq x i, hj]
  · rw [ring_half_turn_succ L q hL hq, hm, hcj, hj]
    have e3 : (i + (fun _ => ((L / 2 : ℕ) : ZMod L)) + fun _ => 1) =
        i + fun _ => ((L / 2 + 1 : ℕ) : ZMod L) := by
      funext k; simp only [Pi.add_apply]; push_cast; ring
    rw [e3]; ring

open OIBridge.SubstratumInterfaceAudit (waveF dir dir_flip)

theorem dir_apply_axis (d L : ℕ) (p : Fin d × Bool) :
    dir d L p p.1 = if p.2 then 1 else -1 := by
  rcases p with ⟨k, b⟩; cases b <;> simp [dir]

theorem dir_apply_off (d L : ℕ) (p : Fin d × Bool) (α : Fin d) (h : p.1 ≠ α) :
    dir d L p α = 0 := by
  rcases p with ⟨k, b⟩; cases b <;> simp [dir, Ne.symm h]

theorem dir_axis_sq (d L : ℕ) (p : Fin d × Bool) : dir d L p p.1 * dir d L p p.1 = 1 := by
  rw [dir_apply_axis]; split_ifs <;> simp

/-- A step that is not the reversal of `a` reads at `a`'s axis either `a`'s own value or zero. -/
theorem dir_coord (d L : ℕ) (a y : Fin d × Bool) (hy : y ≠ (a.1, !a.2)) :
    dir d L y a.1 = dir d L a a.1 * ((if y = a then 1 else 0 : ℕ) : ZMod L) := by
  by_cases h : y.1 = a.1
  · have h2 : y.2 = a.2 := by
      by_contra h2
      exact hy (Prod.ext h (by cases hy2 : y.2 <;> cases ha : a.2 <;> simp_all))
    have : y = a := Prod.ext h h2
    subst this; simp
  · have : y ≠ a := fun e => h (e ▸ rfl)
    rw [dir_apply_off d L y a.1 h, if_neg this]; simp

theorem small_cast_ne (L n : ℕ) (h0 : 0 < n) (h : n < L) : (n : ZMod L) ≠ 0 := by
  intro hn
  have := Nat.le_of_dvd h0 ((ZMod.natCast_eq_zero_iff n L).1 hn)
  omega

theorem nat_ite_le_one (P : Prop) [Decidable P] : (if P then 1 else 0 : ℕ) ≤ 1 := by
  split_ifs <;> omega

theorem dir_ne_zero (d L : ℕ) (hL : 2 ≤ L) (a : Fin d × Bool) : dir d L a ≠ 0 := by
  intro h
  have := congrFun h a.1
  have hs := dir_axis_sq d L a
  rw [this] at hs
  have : Fact (1 < L) := ⟨by omega⟩
  exact one_ne_zero (hs.symm.trans (by simp))

theorem flip_of_sum2 (d L : ℕ) (hL : 5 ≤ L) (a b : Fin d × Bool) (h : dir d L a + dir d L b = 0) :
    b = (a.1, !a.2) := by
  by_contra hb
  have h1 := congrFun h a.1
  simp only [Pi.add_apply, Pi.zero_apply, dir_coord d L a b hb] at h1
  have e : dir d L a a.1 * ((1 + (if b = a then 1 else 0 : ℕ) : ℕ) : ZMod L) = 0 := by
    rw [Nat.cast_add, Nat.cast_one, mul_add, mul_one]; exact h1
  have e2 := congrArg (dir d L a a.1 * ·) e
  simp only [← mul_assoc, dir_axis_sq, one_mul, mul_zero] at e2
  exact small_cast_ne L _ (by omega) (by have := nat_ite_le_one (b = a); omega) e2

theorem flip_of_sum3 (d L : ℕ) (hL : 5 ≤ L) (a b c : Fin d × Bool)
    (h : dir d L a + dir d L b + dir d L c = 0) : b = (a.1, !a.2) ∨ c = (a.1, !a.2) := by
  by_contra hn
  simp only [not_or] at hn
  have h1 := congrFun h a.1
  simp only [Pi.add_apply, Pi.zero_apply, dir_coord d L a b hn.1, dir_coord d L a c hn.2] at h1
  have e : dir d L a a.1 * ((1 + (if b = a then 1 else 0 : ℕ) + (if c = a then 1 else 0 : ℕ) : ℕ) :
      ZMod L) = 0 := by
    rw [Nat.cast_add, Nat.cast_add, Nat.cast_one, mul_add, mul_add, mul_one]; exact h1
  have e2 := congrArg (dir d L a a.1 * ·) e
  simp only [← mul_assoc, dir_axis_sq, one_mul, mul_zero] at e2
  exact small_cast_ne L _ (by omega)
    (by have := nat_ite_le_one (b = a); have := nat_ite_le_one (c = a); omega) e2

theorem flip_of_sum4 (d L : ℕ) (hL : 5 ≤ L) (a b c e : Fin d × Bool)
    (h : dir d L a + dir d L b + dir d L c + dir d L e = 0) :
    b = (a.1, !a.2) ∨ c = (a.1, !a.2) ∨ e = (a.1, !a.2) := by
  by_contra hn
  simp only [not_or] at hn
  have h1 := congrFun h a.1
  simp only [Pi.add_apply, Pi.zero_apply, dir_coord d L a b hn.1, dir_coord d L a c hn.2.1,
    dir_coord d L a e hn.2.2] at h1
  have e' : dir d L a a.1 * ((1 + (if b = a then 1 else 0 : ℕ) + (if c = a then 1 else 0 : ℕ) +
      (if e = a then 1 else 0 : ℕ) : ℕ) : ZMod L) = 0 := by
    rw [Nat.cast_add, Nat.cast_add, Nat.cast_add, Nat.cast_one, mul_add, mul_add, mul_add, mul_one]
    exact h1
  have e2 := congrArg (dir d L a a.1 * ·) e'
  simp only [← mul_assoc, dir_axis_sq, one_mul, mul_zero] at e2
  exact small_cast_ne L _ (by omega)
    (by have := nat_ite_le_one (b = a); have := nat_ite_le_one (c = a); have := nat_ite_le_one (e = a); omega) e2

theorem dir_fl (d L : ℕ) (p : Fin d × Bool) : dir d L (p.1, !p.2) = -dir d L p := dir_flip d L p

theorem sum2_iff (d L : ℕ) (hL : 5 ≤ L) (a b : Fin d × Bool) :
    dir d L a + dir d L b = 0 ↔ b = (a.1, !a.2) := by
  refine ⟨flip_of_sum2 d L hL a b, fun h => ?_⟩
  rw [h, dir_fl]; abel

theorem sum3_ne (d L : ℕ) (hL : 5 ≤ L) (a b c : Fin d × Bool) :
    dir d L a + dir d L b + dir d L c ≠ 0 := by
  intro h
  rcases flip_of_sum3 d L hL a b c h with hb | hc
  · rw [hb, dir_fl, add_neg_cancel, zero_add] at h
    exact dir_ne_zero d L (by omega) c h
  · rw [hc, dir_fl, add_right_comm, add_neg_cancel, zero_add] at h
    exact dir_ne_zero d L (by omega) b h

theorem sum4_iff (d L : ℕ) (hL : 5 ≤ L) (a b c e : Fin d × Bool) :
    dir d L a + dir d L b + dir d L c + dir d L e = 0 ↔
      (b = (a.1, !a.2) ∧ e = (c.1, !c.2)) ∨ (c = (a.1, !a.2) ∧ e = (b.1, !b.2)) ∨
        (e = (a.1, !a.2) ∧ c = (b.1, !b.2)) := by
  constructor
  · intro h
    rcases flip_of_sum4 d L hL a b c e h with hb | hc | he
    · left; refine ⟨hb, (sum2_iff d L hL c e).1 ?_⟩
      rw [hb, dir_fl, add_neg_cancel, zero_add] at h; exact h
    · right; left; refine ⟨hc, (sum2_iff d L hL b e).1 ?_⟩
      rw [hc, dir_fl] at h; rw [← h]; abel
    · right; right; refine ⟨he, (sum2_iff d L hL b c).1 ?_⟩
      rw [he, dir_fl] at h; rw [← h]; abel
  · rintro (⟨hb, he⟩ | ⟨hc, he⟩ | ⟨he, hc⟩)
    · rw [hb, he, dir_fl, dir_fl]; abel
    · rw [hc, he, dir_fl, dir_fl]; abel
    · rw [he, hc, dir_fl, dir_fl]; abel

theorem fl_inj {d : ℕ} (a b : Fin d × Bool) : ((a.1, !a.2) = (b.1, !b.2)) ↔ a = b := by
  simp [Prod.ext_iff]

theorem dir_inj (d L : ℕ) (hL : 5 ≤ L) (p p' : Fin d × Bool) :
    dir d L p = dir d L p' ↔ p = p' := by
  rw [← sub_eq_zero, sub_eq_add_neg, ← dir_fl, sum2_iff d L hL]
  constructor
  · intro h; exact ((fl_inj p' p).1 h).symm
  · rintro rfl; rfl

/-- Number of steps equal to `D`, read in `ZMod q`. -/
def torN1 (d L q : ℕ) (D : Fin d → ZMod L) : ZMod q :=
  ∑ p : Fin d × Bool, if dir d L p = D then 1 else 0

/-- Number of two-step paths with displacement `D`. -/
def torN2 (d L q : ℕ) (D : Fin d → ZMod L) : ZMod q :=
  ∑ p : Fin d × Bool, torN1 d L q (D - dir d L p)

/-- Number of three-step paths with displacement `D`. -/
def torN3 (d L q : ℕ) (D : Fin d → ZMod L) : ZMod q :=
  ∑ p : Fin d × Bool, torN2 d L q (D - dir d L p)

theorem torN1_eq (d L q : ℕ) (hL : 5 ≤ L) (D : Fin d → ZMod L) :
    torN1 d L q D = if ∃ p, dir d L p = D then 1 else 0 := by
  split_ifs with h
  · obtain ⟨p0, rfl⟩ := h
    simp only [torN1, dir_inj d L hL]
    rw [Finset.sum_ite_eq']; simp
  · simp only [not_exists] at h
    exact Finset.sum_eq_zero fun p _ => if_neg (h p)

theorem card_steps (d : ℕ) : (Fintype.card (Fin d × Bool) : ℕ) = 2 * d := by
  simp [Fintype.card_prod]; ring

theorem torN2_zero (d L q : ℕ) (hL : 5 ≤ L) : torN2 d L q 0 = 2 * d := by
  have : ∀ p : Fin d × Bool, torN1 d L q (0 - dir d L p) = 1 := by
    intro p
    rw [torN1_eq d L q hL, if_pos ⟨(p.1, !p.2), by rw [dir_fl]; simp⟩]
  unfold torN2
  rw [Finset.sum_congr rfl fun p _ => this p, Finset.sum_const, Finset.card_univ, card_steps,
    nsmul_eq_mul, mul_one]
  push_cast; ring

theorem torN2_dir (d L q : ℕ) (hL : 5 ≤ L) (w : Fin d × Bool) : torN2 d L q (dir d L w) = 0 := by
  refine Finset.sum_eq_zero fun p _ => ?_
  rw [torN1_eq d L q hL, if_neg]
  rintro ⟨p', hp'⟩
  apply sum3_ne d L hL p' p (w.1, !w.2)
  rw [hp', dir_fl]; abel

theorem torN3_zero (d L q : ℕ) (hL : 5 ≤ L) : torN3 d L q 0 = 0 := by
  refine Finset.sum_eq_zero fun p _ => ?_
  rw [zero_sub, ← dir_fl, torN2_dir d L q hL]

theorem fl_ne {d : ℕ} (a : Fin d × Bool) : a ≠ (a.1, !a.2) := by
  intro h
  have := congrArg Prod.snd h
  simp only at this
  cases ha : a.2 <;> rw [ha] at this <;> exact absurd this (by decide)

theorem exists_three_iff (d L : ℕ) (hL : 5 ≤ L) (p0 p p' : Fin d × Bool) :
    (∃ p'', dir d L p'' = dir d L p0 - dir d L p - dir d L p') ↔
      (p' = p0 ∨ p = p0 ∨ p' = (p.1, !p.2)) := by
  have key : ∀ p'', dir d L p'' = dir d L p0 - dir d L p - dir d L p' ↔
      dir d L p'' + dir d L p + dir d L p' + dir d L (p0.1, !p0.2) = 0 := by
    intro p''; rw [dir_fl, ← sub_eq_zero]; constructor <;> intro h
    · rw [← sub_eq_zero.2 h]; abel
    · rw [← h]; abel
  simp only [key, sum4_iff d L hL, fl_inj]
  constructor
  · rintro ⟨p'', (⟨-, h⟩ | ⟨-, h⟩ | ⟨-, h⟩)⟩
    · exact Or.inl h.symm
    · exact Or.inr (Or.inl h.symm)
    · exact Or.inr (Or.inr h)
  · rintro (h | h | h)
    · exact ⟨(p.1, !p.2), Or.inl ⟨by simp, h.symm⟩⟩
    · exact ⟨(p'.1, !p'.2), Or.inr (Or.inl ⟨by simp, h.symm⟩)⟩
    · exact ⟨p0, Or.inr (Or.inr ⟨rfl, h⟩)⟩

theorem sum_ite_or_two {α : Type} [Fintype α] [DecidableEq α] {R : Type} [AddCommMonoidWithOne R]
    (a b : α) (hab : a ≠ b) :
    ∑ x : α, (if x = a ∨ x = b then (1 : R) else 0) = 2 := by
  have : ∀ x : α, (if x = a ∨ x = b then (1 : R) else 0) =
      (if x = a then 1 else 0) + (if x = b then 1 else 0) := by
    intro x
    by_cases ha : x = a
    · subst ha; simp [hab]
    · simp [ha]
  rw [Finset.sum_congr rfl fun x _ => this x, Finset.sum_add_distrib, Finset.sum_ite_eq',
    Finset.sum_ite_eq']
  simp [one_add_one_eq_two]

theorem torN3_dir (d L q : ℕ) (hL : 5 ≤ L) (p0 : Fin d × Bool) :
    torN3 d L q (dir d L p0) = 6 * d - 3 := by
  have hg : ∀ p : Fin d × Bool, torN2 d L q (dir d L p0 - dir d L p) =
      2 + (if p = p0 then (2 * d - 2 : ZMod q) else 0) + (if p = (p0.1, !p0.2) then -1 else 0) := by
    intro p
    have h2 : torN2 d L q (dir d L p0 - dir d L p) =
        ∑ p' : Fin d × Bool, if (p' = p0 ∨ p = p0 ∨ p' = (p.1, !p.2)) then 1 else 0 := by
      refine Finset.sum_congr rfl fun p' _ => ?_
      rw [torN1_eq d L q hL]
      exact if_congr (exists_three_iff d L hL p0 p p') rfl rfl
    rw [h2]
    by_cases hp : p = p0
    · subst hp
      simp only [true_or, or_true, if_true, Finset.sum_const, Finset.card_univ, card_steps,
        nsmul_eq_mul, mul_one, if_neg (fl_ne p)]
      push_cast; ring
    · by_cases hp' : p = (p0.1, !p0.2)
      · subst hp'
        have hne : (p0.1, !p0.2) ≠ p0 := (fl_ne p0).symm
        simp only [hne, if_false, Bool.not_not, Prod.mk.eta, false_or, or_self, if_true]
        rw [Finset.sum_ite_eq']; simp only [Finset.mem_univ, if_true]; norm_num
      · simp only [hp, false_or, if_false, if_neg hp']
        rw [sum_ite_or_two p0 (p.1, !p.2) (fun h => hp' (by rw [h]; simp))]
        ring
  simp only [torN3, hg, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, card_steps,
    Finset.sum_ite_eq', Finset.mem_univ, if_true, nsmul_eq_mul]
  push_cast; ring

theorem torF_apply (d L q : ℕ) (c : (Fin d → ZMod L) → ZMod q) (x : Fin d → ZMod L) :
    waveHom d L q 1 c x = ∑ p : Fin d × Bool, c (x + dir d L p) := by
  show waveF d L q 1 c x = _
  simp [waveF]

theorem torF_single (d L q : ℕ) (m x : Fin d → ZMod L) (a : ZMod q) :
    waveHom d L q 1 (Pi.single m a) x = torN1 d L q (m - x) * a := by
  rw [torF_apply, torN1, Finset.sum_mul]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [Pi.single_apply]
  by_cases h : dir d L p = m - x
  · rw [if_pos (eq_sub_iff_add_eq'.1 h), if_pos h, one_mul]
  · rw [if_neg (fun h' => h (eq_sub_iff_add_eq'.2 h')), if_neg h, zero_mul]

theorem torF2_single (d L q : ℕ) (m x : Fin d → ZMod L) (a : ZMod q) :
    waveHom d L q 1 (waveHom d L q 1 (Pi.single m a)) x = torN2 d L q (m - x) * a := by
  rw [torF_apply, torN2, Finset.sum_mul]
  exact Finset.sum_congr rfl fun p _ => by rw [torF_single, sub_add_eq_sub_sub]

theorem torF3_single (d L q : ℕ) (m x : Fin d → ZMod L) (a : ZMod q) :
    waveHom d L q 1 (waveHom d L q 1 (waveHom d L q 1 (Pi.single m a))) x =
      torN3 d L q (m - x) * a := by
  rw [torF_apply, torN3, Finset.sum_mul]
  exact Finset.sum_congr rfl fun p _ => by rw [torF2_single, sub_add_eq_sub_sub]

theorem leap_three {ι Q : Type} [DecidableEq ι] [AddCommGroup Q] (F : (ι → Q) →+ (ι → Q))
    (y : ι → Q × Q) (x : ι) :
    (leap ⇑F)^[3] y x =
      (F (F (curOf y)) x - curOf y x - F (prevOf y) x,
        F (F (F (curOf y))) x - F (curOf y) x - F (curOf y) x -
          (F (F (prevOf y)) x - prevOf y x)) := by
  let G : AddMonoid.End (ι → Q) := F
  have h1 : ∀ v, aeval G (S ℤ 1) v = G v := fun v => by
    rw [Polynomial.Chebyshev.S_one, Polynomial.aeval_X]
  have h2 : ∀ v, aeval G (S ℤ 2) v = G (G v) - v := fun v => by
    rw [Polynomial.Chebyshev.S_two, map_sub, map_pow, Polynomial.aeval_X, map_one, endo_sub_apply,
      pow_two]; rfl
  have h3 : ∀ v, aeval G (S ℤ 3) v = G (G (G v)) - G v - G v := fun v => by
    rw [show (3 : ℤ) = 1 + 2 by norm_num, Polynomial.Chebyshev.S_add_two,
      show (1 : ℤ) + 1 = 2 by norm_num, map_sub, map_mul, Polynomial.aeval_X, endo_sub_apply]
    change G (aeval G (S ℤ 2) v) - aeval G (S ℤ 1) v = _
    rw [h2, h1, map_sub]
  have key := leap_cheb G 3 y x
  rw [show ((3 : ℕ) : ℤ) - 1 = 2 by norm_num, show ((3 : ℕ) : ℤ) - 2 = 1 by norm_num,
    show ((3 : ℕ) : ℤ) = 3 by norm_num, h1, h2, h3, h2] at key
  exact key

theorem curOf_single {ι Q : Type} [DecidableEq ι] [AddCommGroup Q] (m : ι) (v : Q × Q) :
    curOf (Pi.single m v) = Pi.single m v.2 := by
  funext k; by_cases h : k = m
  · subst h; simp
  · simp [h]

theorem prevOf_single {ι Q : Type} [DecidableEq ι] [AddCommGroup Q] (m : ι) (v : Q × Q) :
    prevOf (Pi.single m v) = Pi.single m v.1 := by
  funext k; by_cases h : k = m
  · subst h; simp
  · simp [h]

theorem tor_contrib_same (d L q : ℕ) (hL : 5 ≤ L) (h2d : 2 * (d : ZMod q) - 1 = 0)
    (m : Fin d → ZMod L) (v : ZMod q × ZMod q) :
    (leap ⇑(waveHom d L q 1))^[3] (Pi.single m v) m = 0 := by
  have h := leap_three (waveHom d L q 1) (Pi.single m v) m
  rw [curOf_single, prevOf_single] at h
  have n1 : torN1 d L q 0 = 0 := by
    rw [torN1_eq d L q hL, if_neg]; rintro ⟨p, hp⟩; exact dir_ne_zero d L (by omega) p hp
  refine h.trans ?_
  rw [torF_single, torF_single, torF2_single, torF2_single, torF3_single, sub_self, n1,
    torN2_zero d L q hL, torN3_zero d L q hL]
  simp only [Pi.single_eq_same]
  refine Prod.ext ?_ ?_
  · show 2 * (d : ZMod q) * v.2 - v.2 - 0 * v.1 = 0
    linear_combination v.2 * h2d
  · show 0 * v.2 - 0 * v.2 - 0 * v.2 - (2 * (d : ZMod q) * v.1 - v.1) = 0
    linear_combination -v.1 * h2d

theorem tor_contrib_nbr (d L q : ℕ) (hL : 5 ≤ L) (h2d : 2 * (d : ZMod q) - 1 = 0)
    (m x : Fin d → ZMod L) (p0 : Fin d × Bool) (hx : m - x = dir d L p0) (v : ZMod q × ZMod q) :
    (leap ⇑(waveHom d L q 1))^[3] (Pi.single m v) x = (-v.1, -2 * v.2) := by
  have h := leap_three (waveHom d L q 1) (Pi.single m v) x
  rw [curOf_single, prevOf_single] at h
  have hxm : x ≠ m := by
    intro e; rw [e, sub_self] at hx; exact dir_ne_zero d L (by omega) p0 hx.symm
  have n1 : torN1 d L q (dir d L p0) = 1 := by rw [torN1_eq d L q hL, if_pos ⟨p0, rfl⟩]
  refine h.trans ?_
  rw [torF_single, torF_single, torF2_single, torF2_single, torF3_single, hx, n1,
    torN2_dir d L q hL, torN3_dir d L q hL]
  simp only [Pi.single_eq_of_ne hxm]
  refine Prod.ext ?_ ?_
  · show 0 * v.2 - 0 - 1 * v.1 = -v.1
    ring
  · show (6 * (d : ZMod q) - 3) * v.2 - 1 * v.2 - 1 * v.2 - (0 * v.1 - 0) = -2 * v.2
    linear_combination 3 * v.2 * h2d

theorem leap_add_fn {ι Q : Type} [DecidableEq ι] [AddCommGroup Q] (F : (ι → Q) →+ (ι → Q))
    (t : ℕ) (y z : ι → Q × Q) :
    (leap ⇑F)^[t] (y + z) = (leap ⇑F)^[t] y + (leap ⇑F)^[t] z := by
  induction t generalizing y z with
  | zero => rfl
  | succ t ih =>
    rw [Function.iterate_succ_apply, Function.iterate_succ_apply, Function.iterate_succ_apply]
    have : leap ⇑F (y + z) = leap ⇑F y + leap ⇑F z := by
      have hc : curOf (y + z) = curOf y + curOf z := by funext k; simp
      funext k
      simp only [OIBridge.SecondOrderCircuit.leap_apply, hc, map_add, Pi.add_apply, Prod.fst_add,
        Prod.snd_add, Prod.mk_add_mk]
      refine Prod.ext rfl ?_
      simp only; abel
    rw [this, ih]

theorem exists_dec_of_inj {X O R : Type*} [Zero R] (hyp : X → Prop) (obs : X → O) (val : X → R)
    (h : ∀ x x', hyp x → hyp x' → obs x = obs x' → val x = val x') :
    ∃ dec : O → R, ∀ x, hyp x → dec (obs x) = val x := by
  classical
  refine ⟨fun o => if hh : ∃ x, hyp x ∧ obs x = o then val (Classical.choose hh) else 0,
    fun x hx => ?_⟩
  have hh : ∃ x', hyp x' ∧ obs x' = obs x := ⟨x, hx, rfl⟩
  dsimp only
  rw [dif_pos hh]
  exact h _ _ (Classical.choose_spec hh).1 hx (Classical.choose_spec hh).2

/-- Case B, (L2) and (L3). For `q ∣ 2d − 1` and `L ≥ 5`, with every site other than `i` and
`j = i + e_k` fixed at `e`, the holder `{i}` and the sites other than `i` both determine `j`'s
full initial pair at `t = 3`. -/
theorem torus_copy_three (d L q : ℕ) [NeZero L] (hL : 5 ≤ L) (hq : q ∣ 2 * d - 1)
    (i : Fin d → ZMod L) (k : Fin d) (e : (Fin d → ZMod L) → ZMod q × ZMod q) :
    (∃ dec : ZMod q × ZMod q → ZMod q × ZMod q, ∀ x : (Fin d → ZMod L) → ZMod q × ZMod q,
        (∀ m, m ≠ i → m ≠ i + Pi.single k 1 → x m = e m) →
        dec ((leap ⇑(waveHom d L q 1))^[3] x i) = x (i + Pi.single k 1)) ∧
      (∃ dec' : ({m : Fin d → ZMod L // m ≠ i} → ZMod q × ZMod q) → ZMod q × ZMod q,
        ∀ x : (Fin d → ZMod L) → ZMod q × ZMod q,
          (∀ m, m ≠ i → m ≠ i + Pi.single k 1 → x m = e m) →
          dec' (fun m => (leap ⇑(waveHom d L q 1))^[3] x m) = x (i + Pi.single k 1)) := by
  have hd : 1 ≤ d := k.pos
  have h2d : 2 * (d : ZMod q) - 1 = 0 := by
    have := (ZMod.natCast_eq_zero_iff (2 * d - 1) q).2 hq
    rw [Nat.cast_sub (by omega)] at this; push_cast at this; exact this
  have hcancel : ∀ a : ZMod q, -2 * a = 0 → a = 0 := by
    intro a ha; linear_combination (-(d : ZMod q)) * ha - a * h2d
  set n := i + Pi.single k 1 with hn0
  have hni : n ≠ i := by
    intro h; have := congrFun h k
    simp only [hn0, Pi.add_apply, Pi.single_eq_same, add_eq_left] at this
    exact small_cast_ne L 1 one_pos (by omega) (by exact_mod_cast this)
  have hdt : Pi.single k (1 : ZMod L) = dir d L (k, true) := by simp [dir]
  have hdf : -Pi.single k (1 : ZMod L) = dir d L (k, false) := by simp [dir]
  have hz : (leap ⇑(waveHom d L q 1))^[3] 0 = 0 := Function.iterate_fixed (f := leap ⇑(waveHom d L q 1))
    (by
      funext m
      have : curOf (0 : (Fin d → ZMod L) → ZMod q × ZMod q) = 0 := funext fun _ => rfl
      simp [OIBridge.SecondOrderCircuit.leap_apply, this]) 3
  have hsplit : ∀ x x' : (Fin d → ZMod L) → ZMod q × ZMod q,
      (∀ m, m ≠ i → m ≠ n → x m = e m) → (∀ m, m ≠ i → m ≠ n → x' m = e m) →
      (leap ⇑(waveHom d L q 1))^[3] x = (leap ⇑(waveHom d L q 1))^[3] x' + (leap ⇑(waveHom d L q 1))^[3] (Pi.single i (x i - x' i)) + (leap ⇑(waveHom d L q 1))^[3] (Pi.single n (x n - x' n)) := by
    intro x x' hx hx'
    have : x = x' + (Pi.single i (x i - x' i) + Pi.single n (x n - x' n)) := by
      funext m
      by_cases hmi : m = i
      · subst hmi; simp [Pi.single_eq_of_ne hni.symm]
      · by_cases hmn : m = n
        · subst hmn; simp [hni]
        · simp [hmi, hmn, hx m hmi hmn, hx' m hmi hmn]
    conv_lhs => rw [this]
    rw [leap_add_fn, leap_add_fn, add_assoc]
  have hfin : ∀ u : ZMod q × ZMod q, (-u.1, -2 * u.2) = 0 → u = 0 := by
    intro u hu
    have h1 := congrArg Prod.fst hu; have h2 := congrArg Prod.snd hu
    simp only [Prod.fst_zero, Prod.snd_zero, neg_eq_zero] at h1 h2
    exact Prod.ext h1 (hcancel _ h2)
  constructor
  · refine exists_dec_of_inj _ (fun x => (leap ⇑(waveHom d L q 1))^[3] x i) (fun x => x n) fun x x' hx hx' ho => ?_
    have hs := congrFun (hsplit x x' hx hx') i
    simp only [Pi.add_apply] at hs
    rw [tor_contrib_same d L q hL h2d, tor_contrib_nbr d L q hL h2d n i (k, true)
      (by rw [hn0, add_sub_cancel_left, hdt]), ho, add_zero] at hs
    have := hfin _ (left_eq_add.1 hs)
    exact (sub_eq_zero.1 this).symm.symm
  · have hai : n + Pi.single k 1 ≠ i := by
      intro h; have := congrFun h k
      simp only [hn0, Pi.add_apply, Pi.single_eq_same, add_assoc] at this
      rw [add_eq_left, one_add_one_eq_two] at this
      exact small_cast_ne L 2 two_pos (by omega) (by exact_mod_cast this)
    refine exists_dec_of_inj _ (fun x (m : {m // m ≠ i}) => (leap ⇑(waveHom d L q 1))^[3] x m) (fun x => x n)
      fun x x' hx hx' ho => ?_
    have hon := congrFun ho ⟨n, hni⟩
    have hoa := congrFun ho ⟨n + Pi.single k 1, hai⟩
    simp only at hon hoa
    have hs := congrFun (hsplit x x' hx hx') n
    simp only [Pi.add_apply] at hs
    rw [tor_contrib_nbr d L q hL h2d i n (k, false)
      (by rw [hn0, sub_add_cancel_left, hdf]), tor_contrib_same d L q hL h2d, hon, add_zero] at hs
    have hi0 : x i - x' i = 0 :=
      hfin _ (left_eq_add.1 hs)
    have hs2 := congrFun (hsplit x x' hx hx') (n + Pi.single k 1)
    simp only [Pi.add_apply] at hs2
    rw [hi0, Pi.single_zero, hz, tor_contrib_nbr d L q hL h2d n (n + Pi.single k 1) (k, false)
      (by rw [sub_add_cancel_left, hdf]), hoa] at hs2
    simp only [Pi.zero_apply, add_zero] at hs2
    exact sub_eq_zero.1 (hfin _ (left_eq_add.1 hs2))

/-! ### Controls and countercontrols (proved before freeze) -/

open OIBridge.SubstratumInterfaceAudit (waveF dir)

/-- C-idx: the indexing of `U_n` against the paper's `U_1 = A`, `U_2 = A² − 1`, `U_3 = A³ − 2A`. -/
theorem control_cheb_index {K : Type*} [Ring K] (a : K) :
    aeval a (S ℤ (-1)) = 0 ∧ aeval a (S ℤ 0) = 1 ∧ aeval a (S ℤ 1) = a ∧
      aeval a (S ℤ 2) = a ^ 2 - 1 ∧ aeval a (S ℤ 3) = a ^ 3 - 2 * a := by
  have h3 : S ℤ 3 = Polynomial.X ^ 3 - 2 * Polynomial.X := by
    have := Polynomial.Chebyshev.S_add_two ℤ 1
    norm_num at this
    rw [this, Polynomial.Chebyshev.S_two]; ring
  refine ⟨by simp, by simp, by simp, by simp [Polynomial.Chebyshev.S_two], ?_⟩
  simp [h3, map_ofNat]

/-- The ring update in `ZMod L` coordinates (`d = 1`, `α = 1`). -/
def ringStep (L q : ℕ) (y : ZMod L → ZMod q × ZMod q) : ZMod L → ZMod q × ZMod q :=
  fun n => ((y n).2, (y (n + 1)).2 + (y (n - 1)).2 - (y n).1)

/-- The ring rule (`d = 1`) as the sum of the two neighbours. -/
theorem waveHom_one_apply (L q : ℕ) (c : (Fin 1 → ZMod L) → ZMod q) (i : Fin 1 → ZMod L) :
    waveHom 1 L q 1 c i = c (fun _ => i 0 + 1) + c (fun _ => i 0 - 1) := by
  show waveF 1 L q 1 c i = _
  simp only [waveF, one_mul, Fintype.sum_prod_type, Fin.sum_univ_one, Fintype.sum_bool, dir]
  simp only [if_true, Bool.false_eq_true, if_false]
  congr 2 <;> funext k <;> fin_cases k <;> simp [sub_eq_add_neg]

/-- The ring update read in `ZMod L` coordinates. -/
theorem iterate_leap_wave_one (L q : ℕ) (t : ℕ) (x : (Fin 1 → ZMod L) → ZMod q × ZMod q)
    (i : Fin 1 → ZMod L) :
    (leap ⇑(waveHom 1 L q 1))^[t] x i = (ringStep L q)^[t] (fun n => x (fun _ => n)) (i 0) := by
  induction t generalizing x with
  | zero =>
    have : (fun _ : Fin 1 => i 0) = i := funext fun k => by fin_cases k; rfl
    simp [this]
  | succ t ih =>
    have hs : (fun n => leap ⇑(waveHom 1 L q 1) x (fun _ => n)) =
        ringStep L q (fun n => x (fun _ => n)) := by
      funext n
      rw [OIBridge.SecondOrderCircuit.leap_apply, waveHom_one_apply]
      rfl
    rw [Function.iterate_succ_apply, ih, Function.iterate_succ_apply, hs]

/-- K-inst: the half-turn at `L = 4`, `q = 3`, on every single-site configuration. -/
theorem control_half_turn_L4_q3 (j : ZMod 4) (a b : ZMod 3) :
    (leap ⇑(waveHom 1 4 3 1))^[6] (fun i => if i 0 = j then (a, b) else 0) =
      fun i => if i 0 + 2 = j then (a, b) else 0 := by
  funext i
  rw [iterate_leap_wave_one]
  generalize i 0 = n
  revert n j a b
  decide

/-- CC-even: the half-turn fails at `q = 2` (`L = 4`), from an explicit witness. -/
theorem countercontrol_half_turn_q2 :
    ¬ ∀ (x : (Fin 1 → ZMod 4) → ZMod 2 × ZMod 2) (i : Fin 1 → ZMod 4),
      (leap ⇑(waveHom 1 4 2 1))^[4] x i = x (i + fun _ => 2) := by
  intro h
  have h1 := h (fun i => if i 0 = 0 then (0, 1) else 0) 0
  rw [iterate_leap_wave_one] at h1
  revert h1
  decide

/-- CC-shift (mutation): `qL/2` steps are not the identity at `L = 4`, `q = 3`. -/
theorem countercontrol_half_turn_shift :
    ¬ ∀ (x : (Fin 1 → ZMod 4) → ZMod 3 × ZMod 3) (i : Fin 1 → ZMod 4),
      (leap ⇑(waveHom 1 4 3 1))^[6] x i = x i := by
  intro h
  have h1 := h (fun i => if i 0 = 0 then (0, 1) else 0) 0
  rw [iterate_leap_wave_one] at h1
  revert h1
  decide

/-- CC-copy (mutation of fidelity): at `L = 4`, `q = 3`, with nothing fixed, the sites other
than `0` at `t = 7` do not determine `c_2`. -/
theorem countercontrol_copy_unfixed :
    ∃ x x' : (Fin 1 → ZMod 4) → ZMod 3 × ZMod 3, (x 2).2 ≠ (x' 2).2 ∧
      ∀ k, k ≠ 0 → (leap ⇑(waveHom 1 4 3 1))^[7] x k = (leap ⇑(waveHom 1 4 3 1))^[7] x' k := by
  refine ⟨fun i => if i 0 = 0 then (2, 0) else if i 0 = 1 then (1, 1) else
      if i 0 = 2 then (1, 2) else (0, 2),
    fun i => if i 0 = 0 then (2, 0) else if i 0 = 1 then (0, 1) else
      if i 0 = 2 then (2, 1) else (2, 2), by decide, fun k hk => ?_⟩
  have hk' : k 0 ≠ 0 := fun h0 => hk (funext fun m => by fin_cases m; exact h0)
  rw [iterate_leap_wave_one, iterate_leap_wave_one]
  generalize k 0 = n at hk'
  revert n
  decide

/-- CC-window: at `L = 4`, `q = 3`, with every site other than `0` and `2` at `0`, the holder `0`
at `t = 8 = qL/2 + L/2` does not determine the pair at `2`: the bound `s < L/2` is used. -/
theorem countercontrol_window_bound :
    ∃ x x' : (Fin 1 → ZMod 4) → ZMod 3 × ZMod 3,
      (∀ m, m ≠ 0 → m ≠ 2 → x m = 0 ∧ x' m = 0) ∧ x 2 ≠ x' 2 ∧
        (leap ⇑(waveHom 1 4 3 1))^[8] x 0 = (leap ⇑(waveHom 1 4 3 1))^[8] x' 0 := by
  refine ⟨fun i => if i 0 = 2 then (0, 2) else 0, fun i => if i 0 = 0 then (0, 1) else 0,
    fun m h0 h2 => ?_, by decide, ?_⟩
  · have a0 : m 0 ≠ 0 := fun h => h0 (funext fun k => by fin_cases k; exact h)
    have a2 : m 0 ≠ 2 := fun h => h2 (funext fun k => by fin_cases k; exact h)
    simp [a0, a2]
  · rw [iterate_leap_wave_one, iterate_leap_wave_one]
    decide

/-- CC-odd: at `q = 3`, `L = 4`, the current slot of site `0` is prepared at `t = 5`, so
`Even q` is used by `wave_noslice_even`. -/
theorem countercontrol_noslice_odd :
    (curR ({0} : Finset (Fin 1 → ZMod 4)) (Q := ZMod 3)).comp
      (linB (splitDyn (waveHom 1 4 3 1) {0} ∅ (Finset.disjoint_empty_right _)) 5) = 0 := by
  refine (lin_prep_proj_native (waveHom 1 4 3 1) {0} 5 0 (curR _)).1 ⟨0, fun x hx => ?_⟩
  have hx' : x = fun i => if i 0 = 0 then x 0 else 0 := by
    funext i
    by_cases h : i 0 = 0
    · have : i = 0 := funext fun m => by fin_cases m; exact h
      simp [this]
    · have hi : i ∉ ({0} : Finset (Fin 1 → ZMod 4)) := by
        simp only [Finset.mem_singleton]
        exact fun h' => h (by rw [h']; rfl)
      rw [if_neg h, hx i hi]
      rfl
  funext k
  obtain ⟨k, hk⟩ := k
  rw [Finset.mem_singleton] at hk
  subst hk
  change ((leap ⇑(waveHom 1 4 3 1))^[5] x 0).2 = 0
  rw [hx', iterate_leap_wave_one]
  generalize x 0 = v
  obtain ⟨a, b⟩ := v
  revert a b
  decide

/-- The torus update for `d = 2` in `ZMod L × ZMod L` coordinates. -/
def torusStep2 (L q : ℕ) (y : ZMod L × ZMod L → ZMod q × ZMod q) :
    ZMod L × ZMod L → ZMod q × ZMod q :=
  fun n => ((y n).2, (y (n.1 + 1, n.2)).2 + (y (n.1 - 1, n.2)).2 + (y (n.1, n.2 + 1)).2 +
    (y (n.1, n.2 - 1)).2 - (y n).1)

/-- A site of the `d = 2` torus from its two coordinates. -/
def pt2 {L : ℕ} (n : ZMod L × ZMod L) : Fin 2 → ZMod L := fun k => if k = 0 then n.1 else n.2

theorem pt2_eta {L : ℕ} (i : Fin 2 → ZMod L) : pt2 (i 0, i 1) = i :=
  funext fun k => by fin_cases k <;> rfl

/-- The rule for `d = 2` as the sum of the four axis neighbours. -/
theorem waveHom_two_apply (L q : ℕ) (c : (Fin 2 → ZMod L) → ZMod q) (i : Fin 2 → ZMod L) :
    waveHom 2 L q 1 c i = c (pt2 (i 0 + 1, i 1)) + c (pt2 (i 0 - 1, i 1)) +
      c (pt2 (i 0, i 1 + 1)) + c (pt2 (i 0, i 1 - 1)) := by
  show waveF 2 L q 1 c i = _
  simp only [waveF, one_mul, Fintype.sum_prod_type, Fin.sum_univ_two, Fintype.sum_bool, dir]
  simp only [if_true, Bool.false_eq_true, if_false]
  have h1 : i + Pi.single 0 1 = pt2 (i 0 + 1, i 1) := by
    funext k; fin_cases k <;> simp [pt2]
  have h2 : i + -Pi.single 0 1 = pt2 (i 0 - 1, i 1) := by
    funext k; fin_cases k <;> simp [pt2, sub_eq_add_neg]
  have h3 : i + Pi.single 1 1 = pt2 (i 0, i 1 + 1) := by
    funext k; fin_cases k <;> simp [pt2]
  have h4 : i + -Pi.single 1 1 = pt2 (i 0, i 1 - 1) := by
    funext k; fin_cases k <;> simp [pt2, sub_eq_add_neg]
  rw [h1, h2, h3, h4]
  abel

/-- The `d = 2` update read in `ZMod L × ZMod L` coordinates. -/
theorem iterate_leap_wave_two (L q : ℕ) (t : ℕ) (x : (Fin 2 → ZMod L) → ZMod q × ZMod q)
    (i : Fin 2 → ZMod L) :
    (leap ⇑(waveHom 2 L q 1))^[t] x i = (torusStep2 L q)^[t] (fun n => x (pt2 n)) (i 0, i 1) := by
  induction t generalizing x with
  | zero => simp [pt2_eta]
  | succ t ih =>
    have hs : (fun n => leap ⇑(waveHom 2 L q 1) x (pt2 n)) =
        torusStep2 L q (fun n => x (pt2 n)) := by
      funext n
      rw [OIBridge.SecondOrderCircuit.leap_apply, waveHom_two_apply]
      rfl
    rw [Function.iterate_succ_apply, ih, Function.iterate_succ_apply, hs]

/-- CC-div: at `(d, q, L) = (2, 5, 5)`, where `5 ∤ 3`, the holder's pair at `t = 3` depends on
its own initial pair. -/
theorem countercontrol_torus_div :
    ∃ x x' : (Fin 2 → ZMod 5) → ZMod 5 × ZMod 5, (∀ m, m ≠ 0 → x m = 0 ∧ x' m = 0) ∧
      (leap ⇑(waveHom 2 5 5 1))^[3] x 0 ≠ (leap ⇑(waveHom 2 5 5 1))^[3] x' 0 := by
  refine ⟨fun m => if m = 0 then (0, 1) else 0, 0, fun m hm => ⟨by simp [hm], rfl⟩, ?_⟩
  rw [iterate_leap_wave_two, iterate_leap_wave_two]
  have h0 : ∀ n : ZMod 5 × ZMod 5, (pt2 n = 0) ↔ n = 0 := by
    intro n
    constructor
    · intro h
      have h1 := congrFun h 0
      have h2 := congrFun h 1
      simp [pt2] at h1 h2
      exact Prod.ext h1 h2
    · rintro rfl
      funext k; fin_cases k <;> rfl
  simp only [h0]
  decide

/-- C-fid-even (fidelity check, not a control): the `q = 2` instance of `wave_noslice_even` has
the type of `wave_noslice`. -/
theorem control_noslice_even_two (d L : ℕ) [NeZero L] (R : Finset (Fin d → ZMod L))
    (hR : R.Nonempty) (t : ℕ) :
    (curR R (Q := ZMod 2)).comp
      (linB (splitDyn (waveHom d L 2 1) R ∅ (Finset.disjoint_empty_right R)) t) ≠ 0 :=
  wave_noslice_even d L 2 even_two R hR t

end R3

end ObsFound

#print axioms ObsFound.rec_char
#print axioms ObsFound.rec_char_necessary
#print axioms ObsFound.rec_char_sufficient
#print axioms ObsFound.unprepared_full_record_iff
#print axioms ObsFound.rec_char_gen
#print axioms ObsFound.rec_char_gen_necessary
#print axioms ObsFound.rec_char_env
#print axioms ObsFound.rec_char_env_necessary
#print axioms ObsFound.lin_rec
#print axioms ObsFound.lin_holder
#print axioms ObsFound.lin_rec_dynamics
#print axioms ObsFound.holdsRecord_iff_fibre
#print axioms ObsFound.holdsRecord_record_iff
#print axioms ObsFound.formsRecord_iff_exists_record
#print axioms ObsFound.exists_formsRecord_iff_not_autonomous
#print axioms ObsFound.exists_formsRecord_iff_step_one
#print axioms ObsFound.not_formsRecord_at_period
#print axioms ObsFound.no_eternal_record
#print axioms ObsFound.delayed_record
#print axioms ObsFound.otp_not_autonomous
#print axioms ObsFound.otp_registers_odd
#print axioms ObsFound.otp_no_record
#print axioms ObsFound.copy_eternal
#print axioms ObsFound.conveyor_eternal
#print axioms ObsFound.swap_formsRecord
#print axioms ObsFound.decoupled_no_record
#print axioms ObsFound.control_swap_direct
#print axioms ObsFound.control_three_no_unprepared_bit
#print axioms ObsFound.control_two_unprepared_bit
#print axioms ObsFound.control_three_prepared_bit
#print axioms ObsFound.control_lin_otp
#print axioms ObsFound.control_lin_copy
#print axioms ObsFound.control_env_prepared_bit
#print axioms ObsFound.control_env_unprepared_bit
#print axioms ObsFound.control_swapEnv_direct
#print axioms ObsFound.persist_lt_lcm
#print axioms ObsFound.persist_quadratic
#print axioms ObsFound.persist_construction
#print axioms ObsFound.eq_of_not_reads
#print axioms ObsFound.region_formsRecord_iff
#print axioms ObsFound.wave_reads
#print axioms ObsFound.wave_region_registers
#print axioms ObsFound.wave_L2_no_register
#print axioms ObsFound.card_autonomous
#print axioms ObsFound.coe_leapHom
#print axioms ObsFound.regionSplit_apply
#print axioms ObsFound.splitDyn_iterate
#print axioms ObsFound.lin_rec_native
#print axioms ObsFound.coe_waveHom
#print axioms ObsFound.lin_rec_wave
#print axioms ObsFound.dependsOnlyOn_of_not_reads
#print axioms ObsFound.torus_boundary
#print axioms ObsFound.waveF_L2_eq_zero
#print axioms ObsFound.control_env_only_prepared_bit
#print axioms ObsFound.control_card_autonomous_direct
#print axioms ObsFound.ready_copy_iff_counterexample
#print axioms ObsFound.ready_copy_iff
#print axioms ObsFound.copy_preserves_record
#print axioms ObsFound.unready_reader_no_record
#print axioms ObsFound.control_cnot_copies
#print axioms ObsFound.control_reader_too_small
#print axioms ObsFound.control_cnot_unready
#print axioms ObsFound.control_reader_swap
#print axioms ObsFound.lin_region
#print axioms ObsFound.lin_prep
#print axioms ObsFound.lin_prep_surjective
#print axioms ObsFound.lin_prep_never
#print axioms ObsFound.lin_prep_native
#print axioms ObsFound.lin_prep_wave
#print axioms ObsFound.siteOne_period
#print axioms ObsFound.siteOne_ne
#print axioms ObsFound.wave_noprep_site_L3
#print axioms ObsFound.control_prep_swap
#print axioms ObsFound.control_prep_identity
#print axioms ObsFound.lin_prep_proj
#print axioms ObsFound.lin_prep_proj_native
#print axioms ObsFound.lin_prep_native_one
#print axioms ObsFound.lin_prep_proj_wave
#print axioms ObsFound.siteBoth_period
#print axioms ObsFound.siteBoth_ne
#print axioms ObsFound.wave_noslice_site_L3
#print axioms ObsFound.wave_func_prep_L4
#print axioms ObsFound.leap_prev_succ
#print axioms ObsFound.lin_split
#print axioms ObsFound.rec_iff_comap
#print axioms ObsFound.rec_iff_ker
#print axioms ObsFound.const_sup_iff
#print axioms ObsFound.lin_copy_free_holder
#print axioms ObsFound.lin_copy_ready_holder
#print axioms ObsFound.control_copy_swap
#print axioms ObsFound.control_copy_cnot
#print axioms ObsFound.control_copy_cnot_free
#print axioms ObsFound.no_copy_unready
#print axioms ObsFound.alt_symm
#print axioms ObsFound.alt_symm_pow
#print axioms ObsFound.dot_pow_self_char2
#print axioms ObsFound.site_return_lin
#print axioms ObsFound.matrix_alt_char2
#print axioms ObsFound.matrix_one_char2
#print axioms ObsFound.diag_pow_char2_ring
#print axioms ObsFound.site_return_char2_ring
#print axioms ObsFound.diag_pow_char2
#print axioms ObsFound.site_return_char2
#print axioms ObsFound.wave_alt
#print axioms ObsFound.wave_one
#print axioms ObsFound.wave_site_return
#print axioms ObsFound.wave_noslice
#print axioms ObsFound.wave_site_free_no_record
#print axioms ObsFound.leap_cheb
#print axioms ObsFound.slice_prep_iff_cheb
#print axioms ObsFound.region_prep_iff_cheb
#print axioms ObsFound.cheb_add_inv
#print axioms ObsFound.ring_half_turn
#print axioms ObsFound.ring_region_prep
#print axioms ObsFound.ring_site_prep
#print axioms ObsFound.wave_noslice_even
#print axioms ObsFound.ring_slice_iff
#print axioms ObsFound.ring_half_turn_swap
#print axioms ObsFound.ring_copy_cur
#print axioms ObsFound.ring_copy_cur_only
#print axioms ObsFound.ring_window_fwd
#print axioms ObsFound.ring_window_bwd
#print axioms ObsFound.ring_memory_reuse
#print axioms ObsFound.torus_copy_three
#print axioms ObsFound.control_cheb_index
#print axioms ObsFound.ringStep
#print axioms ObsFound.waveHom_one_apply
#print axioms ObsFound.iterate_leap_wave_one
#print axioms ObsFound.control_half_turn_L4_q3
#print axioms ObsFound.countercontrol_half_turn_q2
#print axioms ObsFound.countercontrol_half_turn_shift
#print axioms ObsFound.countercontrol_copy_unfixed
#print axioms ObsFound.countercontrol_window_bound
#print axioms ObsFound.countercontrol_noslice_odd
#print axioms ObsFound.torusStep2
#print axioms ObsFound.pt2
#print axioms ObsFound.pt2_eta
#print axioms ObsFound.waveHom_two_apply
#print axioms ObsFound.iterate_leap_wave_two
#print axioms ObsFound.countercontrol_torus_div
#print axioms ObsFound.control_noslice_even_two
