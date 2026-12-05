# G3-A/B/C: physical energy, gravitational coupling and vacuum-energy decoupling (#873)

**Status.** Plan, rev0, for independent review. Paper-only. No stage runs before the plan is accepted and the owner authorizes execution.

**Authority.** Owner `amaybaum`, 2026-12-05, WP-2 writer session chat, recorded at #873 c.7441126093: G3 is redirected, not deferred. "G3-A and G3-B are the immediate priorities. G3-C may follow naturally from their resolution." "No additional foundational assumptions should be adopted." Planning only: "No new premises, computations or manuscript changes are authorized." Writer: Claude.

**Goal link (§A.47).** #873 (High, owner). The plan decides, for stated classes of the substratum dynamics, whether OI supplies (A) a physical energy, (B) a native response of geometry to it and (C) a coupling insensitive to emergent vacuum-energy offsets, or which missing mechanism blocks each. It does not decide the value of Λ, w(z) or any observable.

**Drafting snapshot D.** `main` at `63a7fc6320259a74d290446ee329805c30d468a2`. Every line number below is at D.

***

## 1. What is already settled and is not repeated

The plan reuses the following results as fixed inputs and controls. Paths are under `verification/programmes/gravity/` unless stated.

| Result on `main` | Source | Use here |
| --- | --- | --- |
| Routes R-A to R-F cannot be formulated without an import. Earliest imports: 𝓘1 for R-A, R-B, R-E and R-F; 𝓘2 for R-D; 𝓘3 for R-C | `g3-scope-873-20261130/REPORT.md:331-355` | Those routes stay closed. 𝓘1–𝓘3 are forbidden inputs (§3) |
| Exact linear rule: no real additive conserved quantity beyond N, at any finite range, for d = 2, 3 (MOD-Q-ONLY) | `energy-inv-873-20261130/VERDICT-S5.md:38-82` | Control K-A1 (§4) |
| Rounded rule, 47 tested classes: only λN is conserved and additive | `drafts/g3-w1-20261120/RESULT.md:31-50` | Control K-A2 |
| Any native additive conserved energy has the zero freedom E → μE + λN; G-REF: no principle tested selects λ | `g3-scope-873-20261130/REPORT.md:212-216`; `grav-phys-873-20261130/VERDICT-S5.md:43-60` | Control K-C1; marker AW-1 below |
| A uniform energy shift is unobservable in transition data | `shift_modsq`, `verification/lean-mathlib/OIBridge/BohrFrequency.lean:235`; `papers/GR.md:581` | Control K-C2 |
| C-OFF: two completions with and without ρ_C g share all substratum, partition and quantum data | `papers/GR.md:354`; `g3-scope-873-20261130/REPORT.md:68` | Control K-C3: no criterion from shared data alone may be claimed to select |
| The configuration-diagonal shell state is not Gibbs for Ω_eff; naive H-energy fails | `papers/GR.md:84-86` | Control K-A3 |
| Coupling feasibility: the first missing input is a native local stress/flux map from the same (S, φ) | `drafts/g3-coupling-feasibility-20261118/G3-COUPLING-FEASIBILITY.md:45-49` | Target of B2 |
| LAT-EXP: comoving and fixed-spacing lattices differ physically; C-DRIFT, SL, Q-L3 and the metric functional are unowned | `lat-exp-873-20261130/VERDICT-S5.md:81-85, :127-133, :149` | Inputs that B1 states and does not decide |
| UNIFY-1B: compatible with a static weak-field metric when a lapse is supplied; a native branch needs a source-conditioned clock-rate map | `verification/audits/foundations/unify-capacity-20261128/PRESERVATION.md:9` | Target of B3 |
| Off de Sitter, no completion is selected without A-KH | `drafts/g3-offds-20261122/PRESERVATION.md:11-15` | Out of scope (§2) |
| W1 is not derived by any of the examined arguments | `verification/programmes/physical-realization/w1-1-20261112/STATUS.md:48-84` | Not re-examined |

**Assumption-watch marker AW-1, and the plan's starting point.** Every native energy test on `main` asked for a quantity that is local, additive and exactly conserved. Additivity is what produces the λN freedom, and on the tested rules it leaves only λN. No record asks whether physical energy can be defined from the update itself, through the generator conjugate to the update, the "update-conjugate generator" that LAT-EXP mentions (`lat-exp-873-20261130/VERDICT-S5.md:95`). Nor does any record ask whether a non-additive or quasi-local conserved structure can serve. Gem-finding mode (§A.31) applies: the plan asks first which requirement on "energy" is load-bearing and whether it is forced by observation or only by the earlier plans.

## 2. Scope

**In scope.** The exact linear rule of [Main §3.2] (ledger items (viii), (xi), (xiii)) and the rounded rule, at the classes ENERGY-INV and G3-W1 fixed, together with the observer interface of [Main] and the emergent description of GR §2–§3. All work is paper derivation from records on `main`, with literature where cited.

**Out of scope.** New rules or substratum posits; site creation (LAT-EXP (iv), H-GROW), which is recorded in §6 as a premise question for the owner; off-de-Sitter completions; lensing; any E3 reading; H-BD; any value of Λ, w(z) or a₀.

## 3. Forbidden inputs (non-circularity)

No stage may use as an input:
- Einstein's or Friedmann's equations, or any hypothesis of Jacobson's step (𝓘1);
- the horizon first law (𝓘2);
- ρ_vac, Λ, or the dynamics of a supplied metric (𝓘3);
- H-count, H-slope or H-balance as a premise of G3-A (they may be compared with A's output, §4 K-A4);
- an E3 reading, or H-BD.

A stage that cannot proceed without one of these stops with the label NEEDS-IMPORT and names the item.

## 4. Controls

Each must hold for any candidate a stage proposes; a candidate that fails a control is rejected, and the failure is recorded.

- **K-A1.** Reproduces MOD-Q-ONLY for the exact rule's additive invariants: a candidate claimed as an additive real conserved quantity on that rule is a contradiction.
- **K-A2.** Consistent with G3-W1's 47 classes.
- **K-A3.** Does not reinstate the Gibbs shell identification of GR:84–86.
- **K-A4.** Comparison only: where a candidate energy exists, its relation to emergent ħω (GR:70–74) is stated, not assumed.
- **K-C1.** States how the candidate transforms under E → μE + λN, or why that freedom does not arise for it.
- **K-C2.** Respects the unobservability of a uniform shift in transition data.
- **K-C3.** Claims no selection from data that C-OFF shows to be shared.
- **K-REL (Casimir).** A configuration-dependent interaction energy must still source the response. A mechanism that removes all constant offsets by removing all energy fails.

## 5. Stages

Stages run in order. Each ends with a result note, one independent non-author review, and a checkpoint on the guiding pull request. A stage's labels are applied by the rule stated with it; the rule is fixed here, not after the result.

### Stage 0. Duplicate-scope check

Confirm against `main` at the execution base, and the open pull requests that touch #873, #1245, #914 and #1169, that A1–A3, B1–B3 and C1 are not already answered or in progress. That includes the NL-ENERGY record cited from `verification/programmes/oi-qm/reconstruction/observer-domain-preservation-914-20261201/PRESERVATION.md:21`, which is off `main`. A sub-question already answered is replaced by a citation; one in progress elsewhere is removed and its home named. Output: the confirmed list.

### G3-A. Physical energy (priority)

- **A1. Which requirement is load-bearing.** List the properties earlier work required of "physical energy": additivity over sites, locality of a current, exact conservation, reality, configuration dependence, connection to emergent frequency. For each, state whether observation forces it (with the observation), whether a stated OI result needs it (with the result), or neither. Gem-finding: the question is which of these is an unexamined assumption.
- **A2. Energy from the update.** For the exact rule, derive on paper whether the substratum carries a quantity defined from φ itself (the generator conjugate to the update, a local phase or frequency of the dynamics, or an orbit-level quantity) that:
  - (a) is defined from (S, φ) and the interface alone;
  - (b) has a local density and a local balance law, exact or with a stated error;
  - (c) is configuration-dependent (K-REL);
  - (d) relates to emergent ħΔω at the visible interface in a stated way (K-A4).

  The rounded rule is treated only where the result transfers by an argument, not by enumeration.
- **A3. Non-additive and quasi-local structure.** ENERGY-INV's out-of-scope classes, on paper only: quasi-local densities of unbounded range, sector invariants, and non-additive lifts of the mod-q invariants. Specifically, whether a coarse-grained version of a non-additive conserved function can carry (b) and (c). Anything that would need enumeration stops and is put to the owner.

**Rule for G3-A** (first match):
1. **NATIVE-E:** a candidate meets (a)–(d) and all controls.
2. **PARTIAL-E:** a candidate meets (a) and (c) and all controls, and the result note names exactly which of (b) and (d) fails.
3. **NEEDS-IMPORT:** every candidate examined needs a forbidden input.
4. **NONE-IN-CLASS:** for the stated class, a proof that no candidate meets (a) and (c).
5. **OPEN.**

Labels 4 and 5 are stated for the class examined only (Code Review Rules, "Bridge and no-go scope").

### G3-B. Gravitational coupling (priority; uses A's output)

- **B1. What geometry is, natively.** From records on `main`, state which geometric quantities OI already defines without import: the causal cone of the update, the site-count-to-distance relation, the clock rate set by the update, and the partition boundary. For each, state whether it is native, supplied, or depends on an unowned LAT-EXP input (C-DRIFT, SL, Q-L3, the metric functional). This step decides nothing about LAT-EXP.
- **B2. Native stress and flux.** If G3-A ends at label 1 or 2, derive whether its candidate yields a local stress/flux map from the same (S, φ): the first missing input of G3-CF.
- **B3. Response of geometry to energy.** Ask whether the update makes any native geometric quantity from B1 depend on the local candidate energy. In particular, ask whether the clock rate or the effective causal speed depends on it. That is the source-conditioned clock-rate map that UNIFY-1B names. The weak-field limit is compared with the Newtonian potential only as a check, with G a stated calibration, not an input.

**Rule for G3-B** (first match):
1. **NATIVE-COUPLING:** a native geometric quantity depends on the candidate energy through a derived local law, and the weak-field comparison is stated.
2. **FORM-ONLY:** a dependence exists, but its coefficient or sign needs an unowned input; the input is named.
3. **NEEDS-IMPORT:** as for G3-A.
4. **NONE-IN-CLASS:** for the stated class, a proof that no native geometric quantity of B1 depends on the candidate energy.
5. **BLOCKED-BY-A:** G3-A ended at label 3, 4 or 5.
6. **OPEN.**

### G3-C. Vacuum-energy decoupling (conditional)

Runs only if G3-B ends at label 1 or 2.

- **C1.** For the coupling of G3-B, decide whether a constant offset of the emergent energy (Ω_eff → Ω_eff + C·I, the C of GR:354) enters the response. The answer must be derived from the coupling law, not chosen (K-C3), and must pass K-REL.

**Rule for G3-C** (first match):
1. **DECOUPLES:** the response depends only on differences of the candidate energy, by the coupling law itself, and K-REL holds.
2. **COUPLES:** a constant offset enters the response.
3. **ZERO-CHOICE:** the result depends on a choice of λ that nothing derived fixes. This is the G-REF situation again; the result note states whether the candidate changes anything relative to G-REF.
4. **OPEN.**

## 6. Questions for the owner (not acted on)

- **Site creation (LAT-EXP (iv), H-GROW).** It is the one recorded route on which λN stops being a pure zero choice (`grav-phys-873-20261130/CHECKPOINT-S4.md:66, :79`). Investigating it would add a premise. It is outside this plan and listed only so that the choice is visible.
- **GR:342.** Its sentence on a native source that "would obtain a local conserved source" collides with λN being the only such quantity in the tested classes (`g3-scope-873-20261130/REPORT.md:423`). It is recorded, not corrected; manuscript changes are not authorized.
- **Computation.** Where A3 or B3 would need enumeration, the stage stops and the computation is put to the owner.

## 7. Invariant → checkpoint

| Property asserted of the execution | Checkpoint that measures it |
| --- | --- |
| No forbidden input (§3) is used | Each stage's review checks §3 line by line |
| Every candidate passes the controls of §4 | Each stage's result note carries a control table; the review checks it |
| Labels follow the rules of §5 as frozen | Review of each result note |
| No premise is adopted and no manuscript changes | Diff of each checkpoint: only files in this directory |
| Stage 0 removes duplicated questions | Stage 0's confirmed list, reviewed before G3-A starts |

## 8. Budget and stop rules

- One writer (Claude) and one independent non-author review per stage result. The plan gets one review before acceptance.
- A stage stops on NEEDS-IMPORT, on a need for computation, or on a need for a new premise, and reports to the owner.
- A route closed by a stage is recorded with the same care as a route opened (§A.29).
- Productivity test (§A.31), fixed now: a stage is a gem only if it yields a fact strictly stronger than a restatement of §1, and that fact either constrains a candidate or exposes a hidden assumption.

## 9. Evidence layer

Model-written paper derivation and literature reading, with independent model review. No computation, Lean build or manuscript change. Nothing produced is an established claim (§A.46 item 1) until independently verified.
