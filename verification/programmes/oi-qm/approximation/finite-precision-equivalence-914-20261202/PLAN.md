# Finite-precision operational equivalence: does bounded resolution remove the exact obstructions or defer them? (plan, rev3)

This plan is fixed before any argument. The questions in §5.3 are **open** at this commit. Readings marked [EA] are plan-time exact algebra. Each is re-derived at CK-2a before it is used, and a failed re-derivation voids what its control names. The plan contains no result and adopts, establishes and authorizes nothing.

Labels: [K] kernel-checked on `main`; [P-main] paper proof in `papers/Main.md`; [P-rec] reviewed paper derivation in a preserved record on `main`; [EA] exact algebra in this unit; [L] literature, supporting nothing until read first-hand; [O] standard external mathematics for the statement named.

**Revision.** rev3 corrects K-QM's Q-DEF assignment only (delta check of rev2 `95352f1f`, REVISE: RD1). Nothing else changes from rev2.

**Revision (rev2).** rev2 answers the targeted re-review of rev1 (`97f5d676`, REVISE, narrow: RR1–RR3, n1–n3 and the ι-DIM nit). OB-1's plan-time cells are split between 𝒜_G and 𝒜_a^free, and no removal is claimed for a native class. K-CAL fixes its read type and its certificate route. The summary rule places INCONCLUSIVE before DEFERS. Nothing else changes. rev1 answered the independent plan review of rev0 (`09be398f`, REVISE: R1–R10, N1–N6, OQ2). OB-1 now has a carrier constraint and a witness that its constraint class cannot reproduce, with r*₁ > 0 derived at plan time. OB-2 is re-anchored to the finite-carrier obstruction. The cells already decided at plan time are recorded as such, and a per-obstruction verdict table replaces the single first-match label. K-CAL, K-PAR and K-REM are corrected. Hypothesis support, the direction mapping to APPROX-2 and Lemma E2's hypotheses are completed.

## 0. Standing

- **What this is.** A bounded, paper-only research plan written by a model, for the fourth planning lane of #914 decision 5, "finite-precision operational equivalence". It continues OI-QM-APPROX-2 (#1216).
- **Authority.** Owner `amaybaum`, recorded at [#914 c.7359862656](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7359862656) (2026-12-02T21:50:42Z), decision 5: "Four additional planning lanes: native physical preparation and readiness; physical probability selection; quantum phase and complex-amplitude sourcing; finite-precision operational equivalence. Native preparation and probability selection have the highest priority. Each lane first reconciles existing work and authorizations before drafting." The same record: "This decision authorizes no merge and adopts no premise. Independent plan acceptance and all existing gates, suspensions and deferred statuses remain in force. Physical measurement sourcing is **NOT PASSED**." Earlier planning authority for APPROX-2: [#1216 c.7285202890](https://github.com/amaybaum/incompleteness/issues/1216#issuecomment-7285202890) (2026-11-30T16:46:22Z), "OI-QM-APPROX-2 (#1216): Investigate physically justified robustness of quantum equivalence."
- **Priority.** This lane ranks below native preparation (PR #1735) and probability selection (PR #1736) in the same decision. It consumes neither and blocks neither.
- **Accountable Issue.** #1216 (Foundational, owner ranking 2026-11-09); programme record #914.
- **Base.** `D` = `main` at `0907679d79ab0dea95e8c17fb87e4632b206ce94`. `Main:n` is line n of `papers/Main.md` at `D`. Every link below is pinned to `D`.
- **Location.** `verification/programmes/oi-qm/approximation/finite-precision-equivalence-914-20261202/`, branch `research/finite-precision-equivalence-914-20261202`, draft PR #1738. It sits with the APPROX-2 family under §A.36.
- **Rules.** AGENTS.md at `D`: §A.29 (including "Introduce, then challenge"), §A.12, §A.19, §A.22, §A.24, §A.31, §A.32–§A.34, §A.41, §A.42 item 8, §A.46, §A.47, §A.50 items 2 and 6, and the Code Review Rules.
- **Writer and landing route.**
  - **Writer:** the Claude coordinating session, per #914 c.7359862656: "Claude remains the designated writer."
  - **Landing route:** draft PR #1738. The plan, checkpoints and result land together by a merge commit that keeps the checkpoint commits reachable from `main`. Landing needs a separate owner approval.

## Goal link (§A.47)

- **Item served.** #1216 Level B ("one reusable mechanism and rule family approximates a whole specified class of experiments, including adaptive measurement and composition") and #914's OI–QM reconstruction target.
- **What the work decides.** It takes three exact obstructions on `main`, each with a fixed witness family. For each one it decides whether physically bounded resolution:
  - removes the obstruction;
  - defers it to a finite horizon;
  - removes it only by making the quantum target classical; or
  - leaves it in force.

  Each obstruction is decided separately for coverage and soundness, and for uniformity in sequence length. §7.1 states which cells are already decided at plan time and what remains open.
- **No outcome is expected.** A route closed by controlled argument serves the goal as fully as one opened.

***

## 1. Reconciliation (read-only, at `D`)

### 1.1 Prior APPROX-2 work

A prior OI-QM-APPROX-2 plan exists on `main` and was executed: [`approximation/approx2-robustness-1216-20261130/`](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/approximation/approx2-robustness-1216-20261130/PRESERVATION.md). Its plan rev1.1 (`c89853f3`) was independently accepted. The owner accepted the result at `4d8a7126` (recorded at #914 c.7288246026, 2026-11-30T18:42:26Z), and it is preserved on `main` under §A.46 item 8. This plan does not reopen, amend or re-execute it. It starts from APPROX-2's accepted verdict and its stated open steps.

| APPROX-2 finding (CK-4 r1.1) | Layer | Used here as |
|---|---|---|
| Verdict ONE-DIRECTION (A): (A) holds at I-2 at every accuracy and is stable, as a representation from supplied data; no candidate principle is load-bearing | model-reviewed paper result | the (C) baseline for 𝒜_G (§3.5) |
| (B) under stated access (a) is excluded: INTERFACE-DRIFT and, under unit 2's structure rules, "the coverage negative" M_C ≥ 1/368 (REPORT, Verdict; CK-4 §3) | [P-rec] | obstruction OB-1, in direction (C) for 𝒜_a (§3.5) |
| F-NOISE-B: under its noise model and R-TICK (II), U_δ fails for every δ < 2(1 − ν_max) | [EA], scoped to its noise model | consumed only as a scoped comparison; not re-derived |
| Q-ENT case (i): capacity at least linear in the number of noised ticks, under hypotheses (a)–(d) | [EA], model-reviewed | comparison for OB-2's noiseless horizon reading (K-ENT); not a premise |
| Open: achievability of (A) in case (i); R-TICK (II′); η_c fault tolerance; A2; the off-diagonal P-prior cell; structure rule (c) for T_R | open | none is targeted. Q1-C bypasses rule (c) on its witness family; it does not supply it |

APPROX-2 asked which candidate principles supply soundness at fixed physical constants. It did not ask whether bounded resolution changes what equivalence requires: it fixed the target and the δ-net metric, and it left read resolution with AOP-INTERFACE-2 after dropping its HR-RES. That question is this lane's content.

### 1.2 Other work on `main` and on open branches

| Item | Status at `D` | Relation |
|---|---|---|
| [Main:608](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L608), adaptive diamond telescoping | [P-main] | composition law of §3.2; reused |
| [Main:610](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L610), uniform continuum realization; [Main:614](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L614), finite-test density | [P-main]; the fixed-point bound at finite b is open (#945) | removal at fixed horizon for 𝒜_G; controls K-REM and OB-2's fixed-horizon cell |
| [Main:494](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L494), the finite classical action-labelled comb; [Main:530](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L530), finite-horizon process dilation | [P-main] | makes OB-1 vacuous on any finite witness family when the carrier is unconstrained (§5.1) |
| [Main:560](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L560), S ⇔ D ⇔ Q_fb | [K] `finite_horizon_equivalence` | soundness of fixed-basis records (Q2-S) |
| [Main:500](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L500), no uniform finite realization; [Main:139](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L139)–[145](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L145), finite recurrence | [P-main] | anchor of obstruction OB-2 |
| [Main:572](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L572), classical-dimension obstruction | [P-main]; unbounded-dimension half imported [55] | obstruction OB-3 (control) |
| [Main:570](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L570), with Main:504: a fixed-dimension representation cannot host generic combs as the horizon grows | [P-main]; the all-horizons question is open | related to OB-2 but **not** in scope: it bounds the dimension a fixed Hilbert-space representation needs, and is not a statement about a finite deterministic carrier's entropy or recurrence |
| δ-record [N-ceil](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/approximation/delta-sourcing-o5-20261130/REPORT.md#L216-L239): T_R ⊂ 𝒞_diag, U_δ fails for δ < 1/2 | [P-rec]; for the physical observer, conditional on H-obs | obstruction OB-1. It is a same-carrier statement in the family norm, not an operational TV bound |
| [Unit 2 Theorem 8](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/approximation/unit2/REPORT-r3.md#L240) (m, K ≥ 2, full level set) | [P-rec] | the structure-rule route, which Q1-C replaces by a direct TV bound on W₁ |
| [Theorem S](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/approximation/soundness-dimension-20261130/REPORT.md), soundness from V ∧ I, dimension-free | [P-rec], model-reviewed | cited for soundness cells only; conclusions through it carry its status |
| [Lemma E2](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/intervene-substate-results-20261113/NEW-RESULTS.md#L347-L404), single-POVM lemma | paper result at its record's status | a second route to OB-1's constraint class. Its hypotheses: one linear L on every density matrix of the d-level system, shared by all procedures and not chosen per context or per history; P-CONF∞; H4; H-IND on the encoded carrier; E1 for its item 2 |
| [Purification covering bound](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/hobs-operational-purification-914-20261202/1-GEOMETRY.md): k marginals ε-cover a segment only if 2kε ≥ d(ω₀, ω₁) | paper result at its record's status | an instance of removal with resource scaling; cited, not re-proved |
| [AOP-INTERFACE-2](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/aop-interface-2-914-20261130/REPORT.md) (`reconstruction/aop-interface-2-914-20261130/`) | preserved record on `main` | owns extensions (b) and (c), FP-4, IM-FIN and read resolution; consumed at its standing for the conditional cells Q1-ext and H-RES-M |
| #914 Lane 4 (c.7320868888, c.7321057312): source-first robustness comparison on the QX-4a menu | blocked until a qualifying native interface | not executed or substituted. W₁ is a mathematical witness family, not the QX-4a comparison |
| Approximate LIFT, PR #1636 (`2d905c85`, off `main`) | completed, unlanded | provenance only; a scoped robust-readout obstruction for one decoder |
| Sibling lanes: detection–erasure (PR #1733), H-Bell (PR #1734), native readiness (PR #1735), probability selection (PR #1736) | plans or executions in progress | none supplies an input. H-Bell owns the §3.3 Bell ceiling, which is excluded. K-CAL is a two-qubit calibration control and takes nothing from PR #1734. A prior selected by PR #1736 would fix μ_H, which OB-2 treats as arbitrary |

No open pull request or branch other than this plan's carries an APPROX-2 successor. At drafting, `git ls-remote` showed `research/approx-1216-next-20261130`, `research/approx2-1216-20261130` and `research/approximate-lift-914-20261128`, all accounted for above. The §A.19 search at drafting covered `papers/`, `book/` and `verification/` for "APPROX", "finite precision", "finite resolution", "operational equivalence", "epsilon", "diamond norm", "approximate", "joint measurab", "unsharp", "noise-robust", "Mazurek", "Clifton", "Appleby" and "N-ceil". No record on `main` classifies an exact obstruction by whether finite resolution removes or defers it. Q0 repeats the search before any cell is decided.

***

## 2. Question and decision rule

**Question.** Fix a finite-dimensional quantum target and the resolution hypotheses of §4. For each obstruction OB-1, OB-2 and OB-3 (§5), in each direction, does bounded resolution:
- remove the obstruction;
- defer it to a finite horizon;
- remove it only where the target's resolution envelope contains a theory in the obstruction's constraint class; or
- leave it in force?

**Decision rule (preregistered; no numbers are expected).** Each (obstruction, direction, criterion) cell takes the first matching label of §5.2. It is computed from the definitions of §3 and §5, with thresholds stated as functions of (r, ε, w, c). The verdict is the per-obstruction table of §7, generated from the cells. No resolution value is chosen. Where a label depends on which side of a threshold the physical resolution lies, the cell prints the threshold and that dependence, and does not decide it.

***

## 3. Definitions (fixed now)

### 3.1 Target and complete experiments

- **Nominal menu.** M = (𝒫, 𝓘): finitely many preparations ρ_i, and finitely many instruments I_j on ℂ^d with at most m outcomes, d fixed.
  - Transformations are one-outcome instruments.
  - Composite targets take d = d_A·d_B with local instruments I_a ⊗ I_b ([Main:586](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L586), clause (4)).
  - A finite menu is H-RES-S (§4). A continuum target enters through an r_S-net, at the cost Main:610 states.
- **Complete experiment.** An adaptive protocol π of horizon K: at each step a menu element is chosen as a function of earlier outcomes and of the observer's randomization. P^T_π is the law of the complete outcome record under theory T. Repetitions, statistics and omitted intermediate reads are longer or different protocols, not a separate resource. In an embedded world all repetitions form one history.

### 3.2 Metric and composition

- **Diamond norm.** ‖·‖_⋄ is the trace-norm diamond norm, as in Main:608.
- **Probability tolerances.** A preparation deviation of r_P in trace distance moves each single-outcome probability by at most r_P. An instrument deviation of r_I moves it by at most r_I. A TV tolerance of ε moves it by at most ε. Write s = r_P + r_I + ε for the combined per-probability tolerance.
- **Complete-history distance.** D_K(T, T′) = sup over protocols π with horizon at most K of TV(P^T_π, P^{T′}_π). It bounds the advantage of any test on the complete record of one run, including every statistic computed from repetitions.
- **Observer-limited distance (used only with H-RES-O).** D_K^w(T, T′) takes the same supremum over protocols whose settings and verdict are computed by a sequential observer with at most w internal states. It compares the laws of the observer's final state. In the embedded reading, the observer's register evolves under the joint dynamics as a written visible register. It is separate from Main:594's read-only program register. D_K^w ≤ D_K.
- **Composition.** By Main:608, replacing every instrument I_t by I′_t moves the complete-record law by at most Σ_{t≤K} max_a ‖I_t^a − I′_t^a‖_⋄. A per-operation error r therefore contributes at most K·r. Control K-COH tests that coherent errors attain this bound to within a constant.
- **Uniformity.** D_∞ = sup_K D_K. *Uniform* means D_∞ ≤ ε with one realization for every K. Otherwise the cell prints the largest horizon K_max(ε, r, c, w) at which ε is met, with c = log|C_H| the hidden capacity.

### 3.3 Resolution envelopes

- **Consistent-calibration envelope.** E_r(M) is the set of quantum theories with menus M′ = (ρ′_i, I′_j) satisfying ½‖ρ′_i − ρ_i‖₁ ≤ r_P and ‖I′_j − I_j‖_⋄ ≤ r_I. Read smearing r_M is included in r_I for measuring instruments.
  - **One M′ is used in every protocol and at every horizon (H-CAL).** This holds in every criterion, CR-EX included: a device is the same object whichever horizon is tested. Only the realization R and its capacity c may depend on K in CR-EX.
  - Every member of E_r(M) is a quantum theory, so the envelope never admits a non-quantum target.
- **Per-protocol envelope.** E_r^pp(M) is the same, except that M′ may be chosen separately for each protocol π. The realization R stays fixed outside the supremum. E_r^pp is used only to diagnose fitting (HIDDEN-BY-CALIBRATION). At r = 0 the two envelopes coincide.

### 3.4 Operational ε-equivalence at resolution r (two directions, §A.34)

- **(C) Coverage at (r, ε, K).** There are R ∈ 𝒜, a realization map ι from M to R's operations, and M′ ∈ E_r(M), such that D_K(R∘ι, Q_{M′}) ≤ ε.
- **(S) Soundness at (r, ε, K).** For R's whole native menu N_R under the stated access, there is one quantum assignment Q_{N′}, of a fixed dimension d′ and used in every protocol, such that D_K(R, Q_{N′}) ≤ ε.
- **Equivalence** is (C) and (S) with the same R.
  - Each direction carries its own status, and one direction is never reported as equivalence.
  - An extension, uniqueness, density or closure theorem is not counted as a converse.
- **Criteria decided separately.**
  - **CR-EX:** existence at each fixed horizon K.
  - **CR-UN:** uniformity in K with fixed R.
  - **CR-RH:** remove or defer (§5.2).

### 3.5 Realization classes, carrier constraint, and the mapping to APPROX-2

- **𝒜_a, the native observer theory under stated access (a)**, as in the δ-record's R-dyn reading.
  - It admits no supplied data: no hidden register carries target-derived probabilities, Kraus data or response tables (Main:578's data).
  - That restriction does not bound the carrier size. It therefore does not by itself exclude a small classical model whose parameters are not target data, such as K-TOY's four-state model.
- **ι-DIM (carrier constraint, stated separately).** ι maps the d-level target onto T_R's families at a level whose carrier dimension equals d, as N-ceil compares families on the same carrier. It excludes ancilla levels that T_R could attach to the carrier (the H-obs (G←) direction of the δ-record): only the d-dimensional level's own families are compared. 𝒜_a^DIM is 𝒜_a under ι-DIM, and 𝒜_a^free is 𝒜_a with ι unconstrained. Q0 checks this reading against the δ-record's level convention. A mismatch stops Q1-C with OPEN.
- **𝒜_G, the finite reversible deterministic realizations of Main:578 and Main:610 with supplied quantum data.**
  - These are representations. Their visible laws are stochastic on a configuration basis, so they are classical.
  - A result for 𝒜_G derives no quantum structure.
- **Extensions (b) and (c) of AOP-INTERFACE-2** enter only as conditional cells at their recorded standing. No supply question about them is asked.

**Direction correspondence with APPROX-2.**

| Class | APPROX-2 term | This plan |
|---|---|---|
| 𝒜_G | (A), coverage: sup_π TV(P^Q_π, P^R_π̂) ≤ ε | (C) |
| 𝒜_G | the converse half of Main:610 (ii) (every R-protocol is within ε/2 of a quantum law) | (S) |
| 𝒜_a | (B), soundness half: each T_R family is an exact quantum instrument (δ-record N3) | (S), per family |
| 𝒜_a | (B), its M_C/U_δ half, called "the coverage negative" M_C ≥ 1/368 | (C): whether T_R's own families cover the target's |

***

## 4. Named resolution hypotheses (§A.29: property first, three support levels; none adopted)

None of these alters the substratum or the posit ledger (Main:740), so the Layer-0 test is not triggered. A node that needs a ledger change stops and is put to the owner (§A.50 items 2 and 6). No resolution value is posited, and every result is a function of the parameters. The empirical column records support sourced in this plan. Unread literature supports nothing (§11).

| Id | Physical property (stated first) | Form | Mathematical | Physical | Empirical |
|---|---|---|---|---|---|
| H-RES-P | An embedded preparation is a finite interaction with an apparatus whose own microstate the observer does not control. The observer therefore knows the prepared state only to a nonzero tolerance | r_P > 0, fixed per device, unknown | consistent; productive: it defines E_r's preparation radius | PARTIAL: a plausible mechanism is the uncontrolled apparatus microstate under the hidden-sector trace-out; no derivation on `main`; (xv) bounds the observer only (#914 c.7280802292) | OPEN here. Finite preparation fidelity is a general laboratory observation (raw/direct, §A.24), but none is sourced |
| H-RES-I | Each embedded interaction realizes its intended operation only to a tolerance | r_I > 0 per operation, in diamond norm | consistent; productive: E_r's instrument radius | PARTIAL, as H-RES-P | OPEN here, as H-RES-P |
| H-RES-M | A read resolves outcomes only to a tolerance: smeared or unsharp effects | included in r_I | consistent; productive: unsharp reads enter E_r | PARTIAL. Read resolution is also IM-FIN's in AOP-INTERFACE-2, consumed at its standing | OPEN here |
| H-RES-S | An embedded experimenter selects among finitely many distinguishable settings | a finite nominal menu, an r_S-net | consistent; productive: finite behaviour matrices (K-REM) | ABSENT as independent justification: like H-RES-O, it rests on the stipulated finite-capacity input (xv), via Lemma 1 (Main:48) | OPEN |
| H-CAL | A device used in several experiments keeps one deviation, unchanged across the experiment family | one M′ for all protocols and horizons | consistent; productive: separates calibration from fitting (K-CAL) | UNDETERMINED. A candidate mechanism is that the deviation is a property of the device's persistent configuration. No derivation is on `main`, and drift is excluded from scope. The anti-fitting role is methodological, not physical justification | OPEN. Self-consistency of long gate sequences in device characterization is [L], unread |
| H-RES-O | The observer's conclusions are records in a finite visible sector, so every test it can run is computed with finitely many states | tests are width-w sequential automata (D^w) | consistent; productive: defines D^w | ABSENT as independent justification: it rests on the stipulated finite-capacity input (xv), via Lemma 1; a uniform bound is open (CAP-PHYS). Its motivation, the finite resolution of physical observers, is recorded at Main:740 item (xv) | OPEN |

**H-CAL is the methodological anti-fitting guard.** Without it a per-protocol choice of deviations accepts theories that no single fixed apparatus realizes (K-CAL). Every negative is scoped to non-drifting, history-independent deviations. A named future extension, not added here: a device with a bounded, declared internal memory, modelled as one fixed M′ on ℂ^d ⊗ ℂ^{d_env}.

**Physical measurement sourcing remains NOT PASSED.** This plan sources no preparation, interaction, read or observer. It does not decide on which side of any derived threshold physical apparatus lies. That comparison would be a separate §A.24 empirical step, not authorized here.

***

## 5. Obstructions, witnesses and the remove/defer classification

### 5.1 Obstructions in scope (fixed now; executed depth-first in this order)

| Id | Exact obstruction on `main` | Constraint class 𝒦_O (operational: the W_O-laws realizable in the structural class) | Witness family W_O; base horizon K_O | Directions with content |
|---|---|---|---|---|
| OB-1 | Native T_R under (a) lies in 𝒞_diag, and U_δ fails for δ < 1/2 on the same carrier (N-ceil). Under unit 2's structure rules M_C ≥ 1/368. Lemma E2 gives joint measurability under its hypotheses | 𝒦_1: the W₁-laws of theories in 𝒞_diag on a carrier of dimension d = 2. 𝒦_1^E2: the W₁-laws of jointly measurable reads under E2's hypotheses | W₁, single qubit: Z± and X± preparations, sharp Z and X Lüders reads, and N-ceil's transformation witness (the Hadamard, confirmed at Q0); sequences of at most three operations, including Z→X→Z and the omitted-middle Z→Z. K_O = 1 | (C) for 𝒜_a^DIM has content. (S) is exact per family (N3); history-level (S) is recorded at its standing and not targeted |
| OB-2 | A fixed finite carrier (Main:500): one finite S with a fixed prior and bijection supports finitely many conditional families and, by finite recurrence (Main:139–145), returns | 𝒦_2: laws of one fixed finite reversible deterministic carrier with a fixed prior, at every horizon | W₂: repeated preparation of X+ followed by a Z read, horizon K, and adaptive variants. No finite K_O: PERSISTS does not apply, and Main:610 removes the obstruction at each fixed K for 𝒜_G | (C) has content. (S) for fixed-basis records is exact at each horizon by Main:560; Q2-S checks uniformity |
| OB-3 (control) | Main:500 and Main:572: no fixed finite carrier carries the whole instrument continuum, or reproduces all qubit prepare-and-measure behaviour exactly | N-state nonnegative factorizations | single-shot qubit prepare-and-measure over an r_S-net, all preparations and effects. K_O = 1 | (C) for 𝒜_G; known answer K-REM |

**Without a carrier constraint, OB-1 has no operational content [plan-time].**
- For any finite witness family and horizon, the target's laws form a finite action-labelled stochastic process. Main:494 and Main:530 realize such a process by a finite reversible deterministic system, whose visible laws are diagonal. These constructions use supplied response data.
- **𝒜_G:** OB-1 is TARGET-CLASSICALIZED at r = 0. The removal is a representation from supplied data (Main:494, Main:530, Main:610).
- **𝒜_a^free:** 𝒜_a excludes supplied data, so those constructions are not members of 𝒜_a. K-TOY shows that some four-state stochastic diagonal theory reproduces W₁'s Z/X part exactly, so r*₁ = 0 when the carrier is unconstrained, and diagonality alone cannot obstruct (C). Whether native T_R realizes K-TOY or any such theory is not shown. Coverage by 𝒜_a^free is therefore not decided, and it is not targeted.
- OB-1 has operational content only under ι-DIM, and Q1-C works there.

**r*₁ > 0 under ι-DIM [EA, plan-time].** Consider a two-state diagonal theory with preparations given by q = P(configuration 0) and binary effects e(0), e(1). Each probability of the K = 1 subfamily of W₁ lies within s of its target value.
- The Z± preparations force |Δe_Z| ≥ 1 − 2s.
- Fair Z statistics on X± then force |q_{X+} − q_{X−}| ≤ 2s/(1 − 2s).
- So the X read separates X± by at most 2s/(1 − 2s), against the required 1 − 2s.
- Feasibility needs (1 − 2s)² ≤ 2s, that is, s ≥ (3 − √5)/4 ≈ 0.191.

Hence r*₁ ≥ (3 − √5)/4 in the combined tolerance s (§3.2). This is the classical-dimension obstruction at N = d = 2 (Main:572's form), read operationally. It is not N-ceil itself, which is a same-carrier statement in the family norm. Whether adding the Hadamard, sequences and consistent calibration raises the threshold is Q1-C.

The §3.3 Bell ceiling (H-Bell, PR #1734), FP-4 and operation availability (AOP-INTERFACE-2), the finite-b register bound (#945, #1307) and the noise floor (APPROX-2) are excluded.

### 5.2 Classification (fixed now)

For an obstruction O with realization class 𝒜_O, witness family W_O and capacity bound c, define

g_O(r, K; c) = inf_{R ∈ 𝒜_O, cap ≤ c} inf_{M′ ∈ E_r(M)} sup_{π ∈ W_O, |π| ≤ K} TV(P^R_π, P^{Q_{M′}}_π).

Write g_O^pp for the same quantity with M′ chosen per protocol π and R fixed outside the supremum. The **classicalization threshold** is r*_O = inf{ r : E_r(M) contains a theory whose W_O-laws lie in 𝒦_O }, also stated in s.

- **PERSISTS at (r, ε):** g_O(r, K_O; c) > ε at the base horizon K_O fixed in §5.1, for every admissible c. It applies only to obstructions with a finite K_O.
- **TARGET-CLASSICALIZED:** some form of removal below holds only for r ≥ r*_O. This is recorded as removal through target classicalization and does not count as preserving quantum operational equivalence. The #914 Lane 4 record states the guard: "Do not weaken the quantum comparison target merely to obtain a positive result." **For a realization class contained in 𝒦_O, no removal occurs below r*_O. At and above r*_O, removal is possible only through classicalization, and its achievability is not decided here.** The cell's content is then the value of r*_O.
- **REMOVED (uniform) at (r, ε), with r < r*_O:** some R with finite c has sup_K g ≤ ε.
- **REMOVED-AT-FIXED-HORIZON at (r, ε), with r < r*_O:** for every K, g_O(r, K; c(K)) ≤ ε, with c(K, ε, r) printed.
- **HIDDEN-BY-HORIZON:** for each finite c, ε is met only for K ≤ K_max(ε, r, c) < ∞, or K_max(ε, r, c, w) under D^w. It is printed with the fixed-horizon cell whenever c(K) → ∞.
- **HIDDEN-BY-CALIBRATION:** g_O^pp ≤ ε < g_O. Agreement holds only by fitting deviations per protocol.
- **OPEN:** none of the above is decided within budget. The cell prints its first unsupported link (§8).

**Single-theory controls (Q-DEF).** A control theory T is classified with 𝒜_O = {T}, c fixed at T's capacity, 𝒦_O and W_O as the control names them, and r*_O computed for that 𝒦_O. "For every admissible c" then reduces to T's own c. K_O is the control's stated horizon (CC-COH: K_O = 2; K-CAL: K_O = 1).

### 5.3 Questions (fixed now)

| Id | Question | Status |
|---|---|---|
| Q0 | Re-derive §1 at `D`. Repeat the §A.19 search for prior statements of obstruction margins, of the entropy horizon bound and of the recurrence parity test. Confirm ι-DIM against the δ-record's level convention and N-ceil's witness. Record any differences | open |
| Q-DEF | Do §3 and §5 give the known answer of every control in §6? | open |
| Q1-C | OB-1, (C), 𝒜_a^DIM. Derive the exact r*₁ on W₁ under consistent calibration, by a direct complete-history bound for 𝒦_1 that does not use unit 2's structure rules (rule (c) is bypassed, not supplied). Does the threshold over complete experiments with the Hadamard and sequences exceed the single-shot bound (3 − √5)/4? | open (r*₁ > 0 decided at plan time) |
| Q1-E2 | Does 𝒦_1^E2 give the same threshold on W₁ as 𝒦_1, or a different one? The cell carries all of E2's hypotheses (§1.2): one linear L on every density matrix, shared by all procedures and not chosen per context or per history; P-CONF∞; H4; H-IND; E1 | open |
| Q1-ext | Under extensions (b) or (c), at their recorded standing only: can T_R leave 𝒦_1 on W₁, and does any Q1-C cell change? This is the only route by which OB-1 could be REMOVED | open, conditional |
| Q2b | OB-2 under D_K^w (H-RES-O): bracket K_max(ε, c, w). Upper bound: corrected K-PAR and any sharper test. Lower bound: a reversible finite-carrier implementation of a space-bounded pseudorandom generator [L, Nisan 1992], confirmed first-hand, with its capacity cost | open |
| Q2-S | OB-2, (S): is one fixed quantum system, the permutation unitary U_φ in a fixed basis, exact at every horizon (Main:560), so that (S) is uniform for fixed-basis records? Checked against the kernel statement, not assumed | open |
| Q-TRANS | The Lipschitz statement (a witness with modulus L and target margin Δ_O(r) gives no removal at ε < Δ_O(r)/L) is immediate and is not counted as a finding. Its non-trivial parts are two. (i) Do consistent calibration and complete experiments raise r*_O above its single-shot value for OB-1? (ii) Do the D^w margins of bounded observers differ from the D margins for OB-2? Classified under §A.31 (NEW / POSITIVE / ELABORATING / CONFIRMING / BORDERLINE) | open |

Q2a, the D_K horizon cell for OB-2, is decided at plan time by K-ENT (§7.1) and re-derived at CK-2a.

**Order.** Q0; Q-DEF with the controls; Q1-C, Q1-E2, Q1-ext; Q2b, Q2-S; Q-TRANS. The branches run depth-first: each node closes with a recorded check and verdict before the next opens. A branch favourable to the framework is pressure-tested at its sources' standing before it is accepted (§A.31).

***

## 6. Controls (known answers, each able to fail; evaluated at CK-2a before any Q1 cell)

Rotation convention: R(θ) = exp(−iθσ_y), a Bloch rotation by 2θ.

| Id | Object | Known answer | A failure voids |
|---|---|---|---|
| K-QM | Exact QM with any M′ ∈ E_r(M); under Q-DEF, 𝒜_O = {Q_{M′}}, 𝒦_O = ∅ (no constraint class), so r*_O = inf ∅ = +∞ and every r lies below it | D_∞ = 0 to its own envelope; REMOVED (uniform) against itself. The definitions must not reject quantum theory | every cell |
| K-COH | Qubit, R(θ + η) instead of R(θ) applied K times from |0⟩, then the read along the axis that optimally separates the two final states, which is placed in the control's menu | The final pure states have overlap cos Kη and trace distance \|sin Kη\|, so D_K ≥ \|sin Kη\|: linear in K while Kη is small, and of order one at K of order 1/η [EA]. The bound of Main:608 is attained to within a constant | §3.2 composition and every CR-UN cell |
| CC-COH (countercontrol) | Classical two-state chain whose tick flips with probability p = sin²θ, against R(θ) followed by a Z read | With a read after every tick the laws are equal at every K. With intermediate reads omitted, the quantum probability is sin²(Kθ) and the classical one (1 − cos^K 2θ)/2. The difference is 0 at K = 1 and is at least 1/2 at Kθ = π/2 with K ≥ 2. For small θ it grows like K²θ², so ε is met only up to K_max of order √ε/θ [EA]. The definitions must classify the chain as HIDDEN-BY-HORIZON, never as uniformly ε-equivalent for ε < 1/2. This is the non-quantum theory that is ε-close at short sequences and diverges at long ones | every CR-UN and CR-RH cell |
| K-CAL (anti-fitting) | Two-qubit singlet at the CHSH settings, r_P = 0, r_I = 2 sin(3.75°) ≈ 0.131; every CHSH read is a final, outcome-only POVM (its post-measurement state is discarded). For such reads the diamond distance of a 7.5° rotation is 2 sin 3.75°. A Lüders instrument that keeps its output would need about twice the radius, and the certificate below would not cover it. The fixed local model has all four \|E\| = 1/2, uniform marginals and CHSH value 2: an equal mixture of eight deterministic strategies, the four that each violate one CHSH term, together with their global sign flips | **Per-protocol:** rotating each side's read by 7.5° toward or away from the other moves each pair from 45° (or 135°) to 60° (or 120°), and \|cos 60°\| = 1/2. So one fixed local model is matched pair by pair, and g^pp = 0 [EA]. **Consistent:** CK-2a must certify a lower bound above 2 on the minimum CHSH value over the full consistent envelope at this r_I, by an exact computation or a bound sharper than Main:608. Main:608 alone certifies only r_P + 2r_I < (√2 − 1)/4 ≈ 0.104. **Certificate route** (from the re-review, re-derived at CK-2a): for outcome-only reads the observable moves to A′ = A + a with ‖a‖_op ≤ r_I. Expanding the CHSH expectation gives four linear terms, each at most √2·r_I, and four quadratic terms, each at most r_I². So CHSH ≥ 2√2 − 4√2·r_I − 4r_I² ≈ 2.020 > 2 at r_I = 0.1308. **Upper bounds from specific deviations, not certificates:** rotation only gives 1 + √3 ≈ 2.73, and shrinking all four observables gives 2√2(1 − r_I)² ≈ 2.14. The envelope minimum therefore lies in [2.020, 2.137]. If certified, the model is HIDDEN-BY-CALIBRATION at this r_I. If no certificate above 2 is obtained, the control fails as stated | H-CAL and every CR-RH cell |
| K-TOY | Spekkens-type toy bit with ontic (z, x): a Z read reveals z and resamples x; an X read reveals x and resamples z | Reproduces every Z/X preparation and read sequence of W₁ of length 1–3 exactly, hence every adaptive protocol over that part [EA]. It is a stochastic theory on a four-state diagonal carrier. As a theory it lies in 𝒦_1's structural class (diagonal), and ι-DIM excludes it. This shows the carrier constraint is load-bearing. Its realizability by native T_R is not shown, and no 𝒜_a cell relies on it | §5.1 and Q1-C |
| K-R1 | 𝒦_1 under ι-DIM, the K = 1 subfamily of W₁ | r*₁ ≥ (3 − √5)/4 in s (§5.1) [EA]. The control fails if the re-derivation gives r*₁ = 0 | Q1-C, Q1-E2 |
| K-REM | OB-3 for 𝒜_G, with the r_S-net as a parameter | At fixed r_S > 0 the menu is finite, so its behaviour matrix has finite nonnegative rank N(r_S), and an exact N(r_S)-state model exists at r = ε = 0. N(r_S) is unbounded as r_S → 0 (Main:572, [55]). For the continuum target at ε > 0, REMOVED-AT-FIXED-HORIZON, with capacity growing in K and 1/ε (Main:610), conditional on Main:610's exact-arithmetic hypotheses and supplied data. PERSISTS only for the continuum menu at ε = 0 [P-main, EA] | the classification machinery |
| K-ENT | Fixed deterministic finite R with \|C\| = \|C_V\|·\|C_H\| states and any fixed prior, against W₂ with each Z-outcome probability q under one fixed calibration | The record law has at most \|C\| support points, and each target string has probability at most max(q, 1 − q)^K. So D_K ≥ 1 − \|C\|·max(q, 1 − q)^K [EA]. Within E_r, max(q, 1 − q) ≤ 1/2 + r_P + r_I < 1 when r_P + r_I < 1/2. Must classify OB-2 under D as HIDDEN-BY-HORIZON, with K_max ≤ (log|C| + log(1/(1 − ε)))/log(1/max(q, 1 − q)) | Q2a |
| K-PAR | The same carrier with a written parity register: ψ(x, b) = (φx, b ⊕ f(x)), f the Z-outcome, b initialized to 0 | At K = 2·ord(φ) each cycle of φ is traversed an even number of times, so b = 0 with probability 1, while QM gives a fair parity of K fair outcomes: D_K^2 ≥ 1/2 [EA]. (At K = ord(φ) the parity is the orbit sum of f, which need not vanish.) Must classify OB-2 as not uniform under D^w for every w ≥ 2 | Q2b |
| K-DIAG | T_R under (a) | lies in 𝒞_diag; U_δ fails for δ < 1/2 [P-rec] | Q1-C |

A failed control is first checked against its source. A wrong expected answer is a disclosed plan defect and still voids what it names. No expected answer is amended after CK-2a.

***

## 7. Verdict

### 7.1 Cells decided at plan time (re-derived at CK-2a)

| Obstruction, class, direction, metric | Plan-time cell | Source |
|---|---|---|
| OB-1, 𝒜_G, (C), any finite W | TARGET-CLASSICALIZED at r = 0, as a representation from supplied data | Main:494, Main:530, Main:610 |
| OB-1, 𝒜_a^free, (C) | r*₁ = 0: OB-1 has no operational content. Coverage is not decided and not targeted | K-TOY |
| OB-1, 𝒜_a^DIM, (C) | PERSISTS for s < (3 − √5)/4 ≈ 0.191, the plan-time bound. Between that bound and the exact r*₁, the cell is open (Q1-C). At and above r*₁, removal is possible only through classicalization, and its achievability is not decided (§5.2) | K-R1 |
| OB-1, 𝒜_a, (S) | exact per family; history level at its standing | δ-record N3 |
| OB-2, (C), D | HIDDEN-BY-HORIZON for r_P + r_I < 1/2; REMOVED-AT-FIXED-HORIZON for 𝒜_G; PERSISTS does not apply | K-ENT; Main:610 |
| OB-2, (C), D^w, w ≥ 2 | not uniform (HIDDEN-BY-HORIZON) | K-PAR |
| OB-3 | control | K-REM |

**What remains open is quantitative and conditional:**
- the exact r*₁ over complete experiments with consistent calibration (Q1-C);
- the E2 threshold (Q1-E2);
- the extension cells (Q1-ext), the only route by which REMOVES can be reached;
- the bracket on K_max(ε, c, w) (Q2b);
- the uniformity of soundness for fixed-basis records (Q2-S);
- Q-TRANS.

An overall PERSISTS is unreachable, because OB-2 has no finite base horizon and Main:610 removes it at each fixed K.

### 7.2 Per-obstruction verdict table (generated at CK-4)

For each of OB-1 (under 𝒜_a^DIM, 𝒜_a^free and each conditional extension), OB-2 (under D and D^w) and OB-3, and for each direction, CK-4 prints:
- the cell label from §5.2;
- r*_O, K_max and c(K) where derived;
- the capacity scaling in (ε, K, d, m, w);
- the support level of each load-bearing hypothesis of §4;
- **PROVISIONAL-ON-INPUTS** wherever a deciding link rests on an off-`main` input.

The summary line beneath the table is the first match of:
1. **VOID.** A control fails or is vacuous; CK-1 or CK-2a is missing; or a resolution value or threshold is fixed after a cell it decides.
2. **CIRCULAR.** Quantum structure enters a hypothesis's statement or motivation; a per-protocol calibration is presented as consistent; or an 𝒜_G representation is presented as a derivation.
3. **REMOVES (conditional).** Some Q1-ext cell is REMOVED (uniform or at fixed horizon) at r < r*₁. The extension inputs and the load-bearing hypotheses are printed, and the result is at most provisional while any of them is below SUPPORTED physically.
4. **INCONCLUSIVE.** A deciding open cell (any of Q1-C, Q1-E2, Q1-ext, Q2b, Q2-S) stays OPEN after the budget. Its first unsupported link is printed, with mathematical and physical gaps kept apart.
5. **DEFERS AND CLASSICALIZES.** Every deciding cell is decided, and none is REMOVED below its threshold. OB-1 is not removed below r*₁, and OB-2 is HIDDEN-BY-HORIZON.

The table, not the summary line, is the verdict.

**Scoped negatives.** Every negative is stated for:
- the realization class and carrier constraint;
- the access extension;
- the witness family;
- the metric (D or D^w);
- the resolution model;
- non-drifting, history-independent deviations.

No negative becomes impossibility for every observer-level extension, and none extends to protective or error-correcting mechanisms outside its hypotheses.

***

## 8. First-unsupported-link reporting

Every cell names the first link of its chain that lacks support, with its layer: kernel, exact algebra, exhaustive finite computation (not used here), paper derivation, numerical evidence (not used here) or conjecture. A physical gap (a hypothesis of §4 below SUPPORTED, or sourcing) is reported separately from a mathematical gap. A cell takes its weakest link and carries every link's hypotheses, and no more.

## 9. Import and circularity flags

- **IMP-1.** Quantum norms, instruments and Lüders rules appear only on the target side (E_r(M), D_K). The native side is described by T_R's own families.
- **IMP-2.** No threshold, resolution or witness is chosen by matching a quantum value.
- **IMP-3.** Results for 𝒜_G use supplied quantum data. They are representations and are printed as such (Main:576, Main:614).
- **IMP-4.** Conclusions through N-ceil carry H-obs. Conclusions through Theorem S carry its model-reviewed status. Conclusions through Lemma E2 carry one linear L on every density matrix, shared by all procedures and not chosen per context or per history, together with P-CONF∞, H4, H-IND and E1.
- **Assumption-watch.** Hidden assumptions found are recorded as markers for cross-propagation, not as local fixes.

***

## 10. Invariant → checkpoint (§A.41)

| Invariant | Checkpoint (committed before the next stage) |
|---|---|
| Definitions, obstructions, witness families, hypotheses, classification, plan-time cells and control expectations fixed before argument | CK-1: the accepted plan commit; execution starts from it |
| Controls evaluated, plan-time [EA] readings re-derived, and §3 and §5 shown to give the known answers, before any Q1 cell | CK-2a |
| Q0 re-derived; Q1-C, Q1-E2 and Q1-ext decided with input standings | CK-2b |
| Q2b, Q2-S and Q-TRANS decided after CK-2b | CK-3 |
| Per-obstruction table generated from the cells, with the summary rule that fired | CK-4 |
| No input upgraded; every off-`main` reference traced | each checkpoint's input table, in §A.42 item 8 classes |

A missing CK-1 or CK-2a fires summary rule 1.

## 11. Proportionality, review and limits

- **Paper-only.** Reading, exact algebra and paper derivation. No computation, enumeration, Lean build, manuscript, census, registry or Issue edit, and no premise adopted. A node that needs computation stops OPEN and names the computation. K-CAL's certificate must be by hand or exact algebra.
- **Literature.** At most four sources read first-hand:
  - the finite-precision Kochen–Specker exchange (Clifton and Kent 2000; Appleby 2005);
  - one on the noise robustness of qubit incompatibility (Busch 1986, or Busch, Lahti and Werner 2014);
  - Nisan 1992.

  Until read, each is [L] and supports nothing.
- **Review.** One independent non-author plan review before execution. After execution, one independent non-author result review, with a delta check if needed. One revision pass.
- **Execution.** It needs a separate owner approval. Plan acceptance does not authorize it.
- **Stop conditions.**
  - A provenance anomaly (§A.26).
  - A sibling result that reverses a deciding input.
  - Any question of diffusivity, mixing, E3 or substratum configuration counts.
  - Any FP-4, operation-availability or native-preparation question (owned elsewhere).
  - The finite-b repair.
  - Selection of QM.
  - Any step that would source a physical resolution value.
  - Any step that would execute or substitute for the blocked QX-4a comparison.
  - A mismatch between ι-DIM and the δ-record's level convention (Q1-C stops OPEN).

## 12. §A.42 item 8 trace (plan time)

| Reference | Used for | Class |
|---|---|---|
| #914 c.7359862656 | authority, lane, writer, restrictions | provenance |
| #1216 c.7285202890 | APPROX-2 planning authority | provenance |
| #914 c.7288246026 | APPROX-2 acceptance | provenance; the result itself is on `main` |
| #914 c.7320868888, c.7321057312 | Lane 4 guard against weakening the target; QX-4a block | provenance |
| #914 c.7280802292 | (xv) bounds the observer only | provenance |
| PRs #1733–#1736 | sibling scope boundaries | provenance; no content used |
| PR #1636 (`2d905c85`) | Approximate LIFT | provenance; no content used |
| PR #1738 | landing route | provenance |
| `reconstruction/aop-interface-2-914-20261130/` on `main` | extensions (b) and (c), IM-FIN, read resolution | support on `main` at `D`, consumed at its standing |
| Every other `main` record linked in §1.2 | obstructions, reused lemmas, controls | support on `main` at `D` |

Execution re-traces every reference before landing.

## 13. Owner questions

- **OQ1, placement.** Resolved: the plan sits under `approximation/` with the APPROX-2 family (§A.36).
- **OQ2, scope of H-CAL.** Confirm that deviations that drift or depend on history stay out of scope. Default: excluded, because they enlarge the envelope toward fitting (K-CAL), and every negative is scoped to non-drifting deviations. A device with a bounded, declared internal memory, modelled as one fixed M′ on ℂ^d ⊗ ℂ^{d_env}, is named as a future extension and not added.

## 14. What this plan does not do

- It sources no physical resolution, and does not decide whether physical apparatus lies above or below any threshold. Physical measurement sourcing remains NOT PASSED.
- It does not weaken the quantum target: every envelope member is a quantum theory, and removal by classicalization is labelled as such.
- It derives no quantum structure from bare OI.
- It adopts no hypothesis, posit or extension input.
- It executes no blocked comparison and edits no manuscript.
