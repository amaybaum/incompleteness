# OI-OBS-FOUND stage 1: bounded plan (#1794)

**Status.** Accepted after independent review (REVISE, then CONFIRMED WITH NITS, nits applied).
Sources read at `main` commit `4a2c1d9bbffd72e13936fa194c1f607e90854a0e`.

**Goal link (§A.47).** #914 (OI–QM reconstruction), through #1794. The work decides which observer
capabilities (registering, persistent record, repeated readout, preparation, control, information
access) a finite reversible dynamics supplies to ordinary subsystems. It also decides what each
capability costs in preparation and capacity, and which capabilities need a further resource or
hypothesis, at the stated scope. It decides this whether the answers favour or constrain the
framework.

**Owner direction.** Owner `amaybaum`, 2026-12-06. The approval is at #914 comment 7453478218 and
the thread descriptions at #914 comment 7453648060, both verbatim. Quoted from the latter: "For
embedded observers, begin from the principle that observers are ordinary physical subsystems. Do
not introduce special observer dynamics or capabilities. Investigate what observation, memory,
preparation, control and information access follow from the existing physical framework." and
"We should not treat quantum behavior as a requirement for being an observer." Lean modules are
authorized only within this plan once accepted.

***

## 1. Question

Fix a total system and one dynamics for all of it. A candidate observer is a subsystem with no
dynamics of its own. Which observer capabilities follow, under which conditions on the dynamics and
on the preparation? Which fail? No observer-specific dynamics, capability or posit is introduced.

## 2. What the corpus already says (§A.19 search)

| Source on `main` | Content used or distinguished |
| --- | --- |
| `papers/Main.md` §1.2 Definition, Axiom 1 | Observation `(S, φ, V)`: `V ⊊ S`, finitely many states, coupled to `H` through `φ`. A distinction is registered against a remainder; a momentary registering is distinct from a persistent record. |
| Main §1.2 Lemmas 2–3, status Remark | Product carrier `C_V × C_H`; bijective finite representative as a representation choice; finiteness of `S` open; the preparation is part of the realization datum. |
| Main §1.3 (C1)–(C4) | C1 is relative to a preparation; a one-step non-permutation `T` is a witness, not an equivalent (delayed revival). Records written into `H`, read back by `V`. |
| Main §2.3, §3.3 | Paper-only count `n_V!(n_H!)^{n_V}` of permutation-`T` bijections; recurrence `Γ_L = I` (`rootedMap_periodic`); coupling graph `G_φ` and causal cones. |
| Main §4.5 ledger (xiii) | Second-order update, a posit of the selected model; `ruleDynamics`; instance `SubstratumInterfaceAudit.waveRule`. |
| `papers/Substratum.md` §2, P24.5 | `(S, φ)` as lossless memory; a retained record identifies a quantity iff it is constant on compatible states. |
| `papers/Methodology.md` §3–4 | The eight-rung ladder derives `(S, φ, V)` and bijectivity from the axioms. This plan starts from `(S, φ, V)` and derives capabilities. |
| `OIBridge/RecordFibreIdentification.lean` | `record`, `recordFibre`, `Determined`: identification from a retained word. Retention is assumed there and studied here (bridge N6, §5). |
| `OIBridge/RegionTower.lean` | `DependsOnlyOn`, `CouplingGraph`, `iterate_dependsOnlyOn_ball`, reused for OF-1.4. |
| `OIBridge/QuasilocalAlgebra.lean`, `SecondOrderLayer.lean`, `SubstratumInterfaceAudit.lean` | `ReversibleDynamics`, `Rule`, `waveF`, `waveRule`. |
| `OIBridge/InternalObserver.lean` (OI-N5), `PassiveObservation.lean` (OI-N1, N2) | Matrix layer: no complete passive observation on a full matrix algebra. |
| `OIBridge/HiddenMemory.lean` | Capacity floor `capacity_floor_of_fun`. |
| `OIBridge/EmbeddedObservation.lean` | A different object (an OI⁺ regrouping principle); its name is not reused. |
| `reversible-readiness-914-20261202/A-THEOREM-RESULT.md`, "Where the distinctions fit" | General counting statement on `main`: preparing `a⋆` from `A × E_in` needs `|A|·|E_in| ≤ |E|`, with sufficiency, and the reuse bound `N ≤ CD`. OF-4.1 cites it and does not re-prove it. |
| `hobs-accessibility-wave-914-20261201/SYNTHESIS.md` | Distinction already stated: joint microscopic retention versus local retention; OBS-ACCESS loss and recovery under a reversible shift; OBS-RESOURCE class-count bounds. OF-2 and OF-6.1 cite it. |
| Other H-OBS records (`hobs-*`, `organized-preparation-914-20261202`, `measurement-record-formation`) | Fixture-specific models and physical source admission. |

All paths above are under `verification/programmes/oi-qm/reconstruction/` or
`verification/lean-mathlib/`. No kernel definition found by the grep of `OIBridge` gives a subsystem
holding a record of another part at a time, nor a criterion for when a preparation suffices for
recording.

## 3. Definitions, in OI's terms

Carrier `S`, one map `φ : S → S`. A holder is a subsystem coordinate `o : S → V`; for `S = V × C`,
`o = Prod.fst` and `C` is the complement (target `A`, or `A × E`). A quantity is `q : S → Q` on the
initial state.

- **Holds a record.** `HoldsRecord φ o P t q`: some decoder `d : V → Q` has
  `d (o (φ^[t] s)) = q s` for all `s ∈ P`.
- **Preparation.** For `S = V × A × E` (holder, target, environment; `E` may be trivial), a
  preparation is `P = P' × A` with `P' ⊆ V × E`: holder and environment may be prepared, jointly
  if wished, and the target is unconstrained. It is **ready** when the holder coordinate is
  constant on `P'`.
- **Registers.** The holder registers at `t` when `P` is a preparation, `q` factors through the
  target coordinate, `q` is nonconstant, and `HoldsRecord φ o P t q`. A preparation of this form
  admits no record at `t = 0`, so every registered record is formed by `φ`. Records of the
  holder's own state, and correlations built into `P`, are excluded.
- **Persistent record.** The same nonconstant `q` is registered at every `t` in a window.

The holder may be `V` or `H`. Main's C2/C4 records in `H` and the records here in `V` are two
instances of the same definition.

## 4. Targets and ladder

**Principal target REC-CHAR (OF-1).** Let `V` and `A` be finite with `A` nonempty. Let
`P_V ⊆ V`, and let `q : A → Q` have class sizes `m_c = |q⁻¹(c)|`. Then some bijection `φ` of
`V × A` and some decoder record `q` at `t = 1` from every `(v,a)` with `v ∈ P_V` iff
`∑_c ⌈|P_V| · m_c / |A|⌉ ≤ |V|`. The bound is necessary at every `t` for every fixed bijection.
- Necessity: `φ^t(P_V × q⁻¹(c)) ⊆ d⁻¹(c) × A`, injectively, and the sets `d⁻¹(c)` are disjoint.
  Sufficiency: choose disjoint `D_c` of the required sizes, inject `P_V × q⁻¹(c)` into
  `D_c × A`, and extend the injection to a bijection.
- Corollaries:
  - ready (`|P_V| = 1`): `#classes ≤ |V|`, which is OF-6.1;
  - unprepared full record (`P_V = V`, `q` injective) iff `|A| ∣ |V|`, both directions (OF-1.6);
  - unprepared balanced bit (`|A|` even) iff `|V|` is even;
  - recording needs no ready state exactly when the bound holds at `P_V = V`, with the REC-CHAR
    construction as the witness (the swap when `V = A`). This is a statement about how much preparation (H-prep) record formation needs.
- Environment extension REC-CHAR-E: `S = V × (A × E)` with any `P ⊆ V × E`. The condition
  becomes `∑_c ⌈|P| · m_c / (|A||E|)⌉ ≤ |V|`, with the same proof. The one-time pad is therefore
  one bad dynamics, not a capacity obstruction.
- Evidence so far: the reviewer's exhaustive enumeration over all bijections for
  `(|V|,|A|) ∈ {(1,2),(2,2),(3,2),(2,3),(4,2),(3,3)}`, all partitions `q` and all `|P_V|`. It found
  45 cases and 0 mismatches. This is **exhaustive finite computation, not proof**; the claim is
  OPEN until the kernel proof.
- Novelty: none claimed in the literature. Necessity is the injectivity count of
  A-THEOREM-RESULT.md in the dual (reset) direction. The ceiling-sum form and its unprepared
  corollaries were not found in the corpus.

**Second target LIN-REC (OF-6.3).** Let `φ` be additive on `V × A × E`, with `V`, `A`, `E` finite
abelian groups, and let the holder start ready at `r`. Then `o(φ^t s) = M_t a + N_t e + c_t`. A
function `f` of `a` is robustly recordable at `t` iff `f` is constant on the cosets of
`K_t = {a | M_t a ∈ range N_t}`. The native computations of §7(ii) are instances.

**Supporting lemmas and controls.** These are expected to be ELABORATING; none is a finding.
- OF-1.1. On `V × A` the following are equivalent:
  - some `v₀ ∈ V` and some `t` give a record;
  - some `v₀ ∈ V` gives one at `t = 1`;
  - `φ` is not `V`-autonomous.

  `v₀` ranges over `V`. For a fixed `v₀` the step-one clause fails; control `delayed_record` is Main
  §1.3's delayed-revival case. For bijective finite `φ`, `V`-autonomy is Main §2.3's
  permutation-`T` condition. OF-1.1 is therefore the record-level form of the one-step witness, not
  of (C1).
- OF-1.2 control. The one-time pad is coupled and registers `a ⊕ e` at every odd `t`, but records
  no nonconstant function of `a`. It separates registering the complement from recording the
  target.
- OF-1.3. `HoldsRecord` iff `q` is constant on each fibre (`Determined`).
- OF-1.4 (lattice). For finite `ι` and a site-local `φ` on `Q^ι`, a region `R` registers some
  function of its complement iff `∃ i ∈ R, j ∉ R, Reads φ i j`. `Reads` is the edge relation of Main
  §3.3's `G_φ`. Types are `ι Q : Type` with `[DecidableEq ι]`, as `RegionTower` requires. (→)
  applies `iterate_dependsOnlyOn_ball` site by site (`f := fun s => s i`). The step it needs is new
  work, not reuse: the single-coordinate path lemma, that for finite `ι` no `Reads φ i j` with
  `j ∉ R` implies `DependsOnlyOn (fun s => φ s i) R`, by induction on the finset of differing
  sites. The general equivalence uses only finite `ι`.
  - Instance, conditional on (xiii): `waveRule` with alphabet `ZMod 2`, `α = 1` on `Fin d → ZMod L`, with
    `d ≥ 1` and `L ≥ 3`. Every proper nonempty region registers.
  - Control: at `L = 2` the two neighbours along an axis coincide, so `waveF` is `0` over
    `ZMod 2`, every site is decoupled, and no region registers.
- OF-1.5. With `[Finite V] [Finite A] [Nonempty A]`, the `V`-autonomous permutations number
  `n_V!(n_A!)^{n_V}`. This puts Main's paper-only count into the kernel (Main uses `|C_H| ≥ 1`).

**OF-2 Persistence.**
- OF-2.1 (lemma): `¬ FormsRecord φ v₀ (orderOf φ * k)`, with no hypotheses. No record lasts for
  ever under finite bijective `φ`.
  - Controls: `copy_eternal` (not bijective) and `conveyor_eternal` (bijective, infinite carrier,
    blank incoming cells); together they show that both hypotheses are used.
- OF-2.2 (lemma): a registering window is shorter than the least `L₀` with `φ^{L₀}` fixing
  `{v₀} × A`. The sum gate on `ZMod n` attains this; for `n ≥ 2` it records all of `a` throughout
  `[1, n−1]` iff `n` is prime.
- Rung target (N7): the least `|V × A|` (and `|V|`) supporting a `k`-valued record for `W`
  consecutive steps from a ready state. First evidence: §7(i). The local/joint retention
  distinction is cited from the accessibility-wave synthesis, not claimed.

**OF-3 Repeated readout.** OF-3.1: a ready reader copies a record without disturbing it. This is a
theorem and is the classical contrast with OI-N1. OF-3.2: if the interaction on `V × W` leaves `V`
unchanged, no reader whose initial state is unconstrained ends up determining a two-valued record.
Further readouts are bounded by REC-CHAR applied to each reader.

**OF-4 Preparation.**
- OF-4.1 is the counting bound of A-THEOREM-RESULT.md, cited, not re-proved.
- OF-4.2: preparation needs influence of the rest on `A`, the mirror of OF-1.1.
- OF-4.3: a reset driven by a record, with a clock subsystem, inside one fixed `φ`.

**OF-5 Control.** OF-5.1: every `V`-indexed family of permutations of `A` is realized. OF-5.2: control
that leaves `V` and the environment unchanged applies only bijections. OF-5.3: schedules need a clock
bounded by recurrence, and reach is bounded by the Main §3.3 cone.

**OF-6 Information access.**
- OF-6.1 is REC-CHAR's ready corollary, compared with Main C3 and OBS-RESOURCE.
- OF-6.2: a proper holder cannot record a larger part completely.
- OF-6.3 is LIN-REC.
- Open question (informal, outside the outcome labels): for which fixed `φ` the REC-CHAR-E bound
  is attained. LIN-REC answers it for additive `φ`.

## 5. First-wave Lean signatures

The file is `ObsFoundRecord.lean`, namespace `ObsFound`. It imports `Mathlib`,
`OIBridge.RecordFibreIdentification` and `OIBridge.RegionTower`. Iterates are written `(⇑φ)^[t]`
throughout, with `Equiv.Perm.coe_pow` at the boundary. The signatures are not yet type-checked.

```lean
open OIBridge.RecordFibreIdentification (Determined record recordFibre)
universe u v w
variable {S : Type u} {V : Type v} {Q : Type w} {A E : Type*}

def HoldsRecord (φ : S → S) (o : S → V) (P : Set S) (t : ℕ) (q : S → Q) : Prop :=
  ∃ d : V → Q, ∀ s ∈ P, d (o (φ^[t] s)) = q s

-- REC-CHAR (principal; one ↔, both directions in one kernel witness)
theorem rec_char [Fintype V] [DecidableEq V] [Fintype A] [DecidableEq A] [Nonempty A]
    [Fintype Q] [DecidableEq Q] (PV : Finset V) (q : A → Q) :
    (∃ φ : Equiv.Perm (V × A), HoldsRecord (⇑φ) Prod.fst {s | s.1 ∈ PV} 1 (q ∘ Prod.snd)) ↔
      ∑ c : Q, (PV.card * (Finset.univ.filter (q · = c)).card + Fintype.card A - 1)
        / Fintype.card A ≤ Fintype.card V
theorem rec_char_necessary [Fintype V] [DecidableEq V] [Fintype A] [DecidableEq A]
    [Nonempty A] [Fintype Q] [DecidableEq Q] (φ : Equiv.Perm (V × A)) (t : ℕ)
    (PV : Finset V) (q : A → Q)
    (h : HoldsRecord (⇑φ) Prod.fst {s | s.1 ∈ PV} t (q ∘ Prod.snd)) :
    ∑ c : Q, (PV.card * (Finset.univ.filter (q · = c)).card + Fintype.card A - 1)
      / Fintype.card A ≤ Fintype.card V
theorem unprepared_full_record_iff [Fintype V] [DecidableEq V] [Fintype A] [DecidableEq A]
    [Nonempty A] :
    (∃ φ : Equiv.Perm (V × A), HoldsRecord (⇑φ) Prod.fst Set.univ 1 Prod.snd) ↔
      Fintype.card A ∣ Fintype.card V

-- supporting lemmas
theorem holdsRecord_iff_fibre [Nonempty Q] (φ : S → S) (o : S → V) (P : Set S) (t : ℕ)
    (q : S → Q) :
    HoldsRecord φ o P t q ↔ ∀ x : V, Determined {s | s ∈ P ∧ o (φ^[t] s) = x} q
theorem holdsRecord_record_iff [Nonempty Q] (φ : Equiv.Perm S) (r : S → V) (P : Set S) (k : ℕ)
    (q : S → Q) :   -- N6: bridge to the retained-word layer
    HoldsRecord id (record φ r k) P 0 q ↔ ∀ w, Determined (recordFibre φ r P k w) q

def FormsRecord (φ : V × A → V × A) (v₀ : V) (t : ℕ) : Prop :=
  ∃ a a' : A, (φ^[t] (v₀, a)).1 ≠ (φ^[t] (v₀, a')).1
def VAutonomous (φ : V × A → V × A) : Prop :=
  ∀ (v : V) (a a' : A), (φ (v, a)).1 = (φ (v, a')).1

-- N2: V is the universal codomain; any Q with two distinct values factors through it
theorem formsRecord_iff_exists_record (φ : V × A → V × A) (v₀ : V) (t : ℕ) :
    FormsRecord φ v₀ t ↔ ∃ q : A → V,
      HoldsRecord φ Prod.fst {s | s.1 = v₀} t (q ∘ Prod.snd) ∧ ∃ a a', q a ≠ q a'
theorem exists_formsRecord_iff_not_autonomous (φ : V × A → V × A) :
    (∃ v₀ t, FormsRecord φ v₀ t) ↔ ¬ VAutonomous φ
theorem exists_formsRecord_iff_step_one (φ : V × A → V × A) :
    (∃ v₀ t, FormsRecord φ v₀ t) ↔ ∃ v₀, FormsRecord φ v₀ 1

-- controls
def delayedFun : Fin 3 × Bool → Fin 3 × Bool
  | (0, a) => (1, a) | (1, false) => (0, false) | (1, true) => (2, true)
  | (2, false) => (2, false) | (2, true) => (0, true)
def delayedPerm : Equiv.Perm (Fin 3 × Bool) :=
  Equiv.ofBijective delayedFun (by decide)
theorem delayed_record :
    ¬ FormsRecord (⇑delayedPerm) 0 1 ∧ FormsRecord (⇑delayedPerm) 0 2
def otp : Equiv.Perm (Bool × (Bool × Bool)) :=
  ⟨fun s => (xor s.1 (xor s.2.1 s.2.2), s.2), fun s => (xor s.1 (xor s.2.1 s.2.2), s.2),
   by rintro ⟨v, a, e⟩; cases v <;> cases a <;> cases e <;> rfl,
   by rintro ⟨v, a, e⟩; cases v <;> cases a <;> cases e <;> rfl⟩
theorem otp_not_autonomous : ¬ VAutonomous (⇑otp)
theorem otp_registers_odd (v₀ : Bool) (t : ℕ) (ht : t % 2 = 1) :
    HoldsRecord (⇑otp) Prod.fst {s | s.1 = v₀} t (fun s => xor s.2.1 s.2.2)
theorem otp_no_record (v₀ : Bool) (t : ℕ) (q : Bool → Bool) (hq : q true ≠ q false) :
    ¬ HoldsRecord (⇑otp) Prod.fst {s | s.1 = v₀} t (fun s => q s.2.1)
theorem not_formsRecord_at_period (φ : Equiv.Perm (V × A)) (v₀ : V) (k : ℕ) :
    ¬ FormsRecord (⇑φ) v₀ (orderOf φ * k)
theorem no_eternal_record [Finite V] [Finite A] (φ : Equiv.Perm (V × A)) (v₀ : V) :
    ¬ ∃ t₀, ∀ t ≥ t₀, FormsRecord (⇑φ) v₀ t
theorem copy_eternal (t : ℕ) (ht : 1 ≤ t) :
    FormsRecord (fun s : Bool × Bool => (s.2, s.2)) false t
def conveyor : Equiv.Perm (Bool × (ℤ → Bool))
  -- (v, τ) ↦ (xor v (τ 0), fun i => τ (i + 1)); inverse (v', τ') ↦ (xor v' (τ' (-1)), fun i => τ' (i - 1))
theorem conveyor_eternal (t : ℕ) (ht : 1 ≤ t) :
    HoldsRecord (⇑conveyor) Prod.fst {s | s.1 = false ∧ ∀ i ≥ 1, s.2 i = false} t
      (fun s => s.2 0)
theorem swap_formsRecord : FormsRecord (fun s : Bool × Bool => (s.2, s.1)) false 1
theorem decoupled_no_record (f : V → V) (σ : V → A → A) (v₀ : V) (t : ℕ) :
    ¬ FormsRecord (fun s : V × A => (f s.1, σ s.1 s.2)) v₀ t   -- f = id, σ = fun _ => id: identity control
```

**Second wave**, after the first wave is reported:
- REC-CHAR-E (environment);
- LIN-REC, registered now, before any proof attempt:
  ```lean
  theorem lin_rec {V A E Q : Type*} [AddCommGroup V] [AddCommGroup A] [AddCommGroup E]
      (M : A →+ V) (N : E →+ V) (c : V) (f : A → Q) :
      (∃ d : V → Q, ∀ a e, d (M a + N e + c) = f a) ↔
        ∀ a a', M (a - a') ∈ N.range → f a = f a'
  ```
  with a lemma that an additive `φ` on `V × A × E` gives holder state `M_t a + N_t e + c_t` from a
  ready start;
- OF-1.4 (`ι Q : Type`), with `Reads` and with `RegionFormsRecord φ (R : Finset ι) (r : R → Q) t` defined on the
  initial states `{x | ∀ i ∈ R, x i = r ⟨i, _⟩}`, the complement free;
- the `waveRule` instance with `L ≥ 3` and its `L = 2` control;
- OF-1.5 with `[Finite V] [Finite A] [Nonempty A]`, via `{φ // VAutonomous ⇑φ} ≃ Perm V × (V → Perm A)`.

OF-2 to OF-6 get their own signatures in a stage report before they are built.

## 6. Hypotheses and status

| Name | Content | Status | Used by |
| --- | --- | --- | --- |
| H-prod | Product carrier, or `Q^ι` with site regions | justified: Main Lemma 2; Main §3.3 | all |
| H-prep | A specified preparation `P' × A`, with `P' ⊆ V × E` | justified as convention (realization datum, Main Lemma 3 Remark). REC-CHAR measures how much is needed, and OF-4 asks where it comes from | all |
| H-fin | Finite carrier | open as a physical claim; a stated hypothesis of each result using it | REC-CHAR, OF-1.4–1.5, OF-2, OF-6 |
| H-bij | `φ` bijective | posited as Main's representation choice; not adopted for nature | REC-CHAR, OF-2 to OF-4 |
| H-add | `φ` additive on abelian groups; finiteness is not used by LIN-REC | stated model class | LIN-REC |
| H-xiii | `waveRule`, alphabet `ZMod 2`, `α = 1`, `d ≥ 1`, `L ≥ 3` | posited (Main §4.5 ledger (xiii)); attached to the instance only | OF-1.4 instance, §7(ii) |

OF-1.1 to OF-1.3 use only H-prod and H-prep. No hypothesis is adopted as a premise of OI.

## 7. Method, computations, outcome labels and decision rule

- Lean is the discovery instrument. A failed statement is reformulated with fewer hypotheses or
  replaced by its counterexample, and both are recorded.
- The only exact finite computations named are the following. Both use integer arithmetic only and
  are deterministic.
  - (i) For OF-2's rung target: all permutations of `V × A` for
    `(|V|,|A|) ∈ {(2,2),(2,3),(3,2),(3,3)}`, computing registering windows and full-record windows
    from every ready state.
  - (ii) For LIN-REC: the matrices `M_t`, `N_t` of `waveRule` (alphabet `ZMod 2`) for `d ∈ {1,2}` and
    `L ∈ {3,4}`, with `L = 2` as the degenerate control, for `t ≤ 2 · period`, with exact ranks
    over `ZMod 2`.
  - (iii) A re-run of the reviewer's REC-CHAR enumeration under this thread's own trail, extended to
    REC-CHAR-E by brute force at `(|V|,|A|,|E|) ∈ {(1,2,2),(2,2,2),(1,3,2)}`. Larger sizes use an
    exact injection-existence (Hall-matching) check over class-respecting placements, which is
    valid because any injection extends to a bijection.

  Results of these computations are labelled exhaustive finite computation unless re-proved in
  Lean.
- **Labels per proposition.**
  - PROVED: checked with `lake env lean`, no `sorry`, and `#print axioms` lists only `propext`,
    `Classical.choice` and `Quot.sound`.
  - REFUTED: a kernel-checked counterexample.
  - REFORMULATED: the original and the replacement are both reported, with the reason. For a
    REFORMULATED core, the rung verdict is that of the replacement, with the original reported.
  - OPEN: neither of the above.
- **Rung verdict.**
  - ESTABLISHED at scope X: the core proposition and every named control are PROVED.
  - NOT ESTABLISHED: the core is PROVED and some control has failed or is OPEN.
  - OPEN or REFUTED: as for the core.

  A failed or vacuous control voids a favourable verdict.
- **Productivity test (§A.31).** A result is a finding only if it is stronger than a restatement
  and constrains a capability or exposes a hidden assumption.
  - OF-1.1, OF-1.2, OF-1.3 and OF-2.1 are expected to be ELABORATING lemmas.
  - The principal targets are REC-CHAR (OF-1) and LIN-REC (OF-6.3).
  - OF-1.6 is a corollary of REC-CHAR.
- **Novelty.** The classical facts used are standard (reversible copying and Landauer counting:
  Bennett 1973, 1982; Landauer 1961; finite recurrence). No novelty is claimed for them.

## 8. Scope and distinctions

**Physical scope.** No OF result is physical measurement sourcing or physical preparation
sourcing. Physical measurement sourcing remains NOT PASSED, OBS-EMPIRICAL remains INCONCLUSIVE,
QX-4a remains blocked, and H-OBS remains a research question. OF-3 and OF-4 concern the existence of
bijections on a declared carrier. They do not address the physical preparation questions of #866 or
the readiness records.

| Rung | #1558 (Witten–Everett comparison) | #1569 (P8–P12(b) adaptive requests) | #1723 (H-SR self-reference) |
| --- | --- | --- | --- |
| OF-1 | No literature or quantum-gravity comparison; the observer is a subsystem of OI's own `φ` | No retained-read bridge or request pattern | No diagonal argument; no predictor |
| OF-2 | Memory from recurrence, not an observer-worldline algebra | Not about one construction's gap bound | Not self-verification |
| OF-3 | Classical readout resources; no Everett branching | Readout is not a request schedule | No reading of one's own prediction |
| OF-4 | No de Sitter entropy | Not P8 physical preparation (#866) | No prediction–feedback loop |
| OF-5 | No observer algebra | #1569's selectable and adaptive requests are not reopened; they enter only as a corollary, if one follows | Control without self-reference |
| OF-6 | Classical access limits compared with OI-N1; no imported algebra | No gap-1/15 bound | #1723's diagonal limits are out of scope |

H-OBS fixture and physical-sourcing records are not reopened. Their models may serve as instances,
cited as provenance.

## 9. Stops

1. A rung needs a new posit about observers or the dynamics: stop and report (§A.29, §A.50 item 6).
2. A definition needs a change under `OIBridge`: stop and request it from the coordinator.
3. A proposition is not settled after two reformulations, or after about one working session per
   rung: label it OPEN and stop that rung.
4. A result contradicts a statement on `main`: stop and report.
5. Resource limits (§A.40): only `lake env lean` on single files; the §7 computations only.
6. Stage gate: after the first wave, report before the second wave and OF-2 to OF-6.

## 10. §A.42 item 8 trace

| Reference | Attached to | Classification |
| --- | --- | --- |
| #914 comments 7453478218, 7453648060 | authorization, owner direction | provenance; quoted |
| #1794, #1558, #1569, #1723, #866 | scope distinctions | provenance; the claims do not use their content |
| Main, Substratum and Methodology at `4a2c1d9b` | definitions, hypotheses | support on `main` |
| OIBridge modules in §2 and §5 at `4a2c1d9b` | reused definitions and lemmas | support on `main` |
| A-THEOREM-RESULT.md, accessibility-wave SYNTHESIS.md at `4a2c1d9b` | OF-4.1, OF-2, OF-6.1 | support on `main`; cited, not re-proved |
| Other H-OBS records | §2, §8 | provenance |
| Reviewer's enumeration (review 1) | REC-CHAR evidence | off `main`; provenance only. Item §7(iii) re-runs it before any claim rests on it |
| Bennett 1973, 1982; Landauer 1961 | standard facts | external literature, not used as proof |

No claim of this plan rests on content off `main`.
