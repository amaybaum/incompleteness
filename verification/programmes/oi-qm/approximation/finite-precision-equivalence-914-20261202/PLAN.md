# Finite-precision operational equivalence: does bounded resolution remove the exact obstructions or defer them? (plan, rev0)

This plan is fixed before any argument. Every question below is **open** at this commit. Readings marked [EA] are plan-time exact algebra, re-derived at CK-2a before they are used. It contains no result and adopts, establishes and authorizes nothing.

Labels: [K] kernel-checked on `main`; [P-main] paper proof in `papers/Main.md`; [P-rec] reviewed paper derivation in a preserved record on `main`; [EA] exact algebra in this unit; [L] literature, supporting nothing until read first-hand; [O] standard external mathematics for the statement named.

## 0. Standing

- **What this is.** A bounded, paper-only research plan written by a model, for the fourth planning lane of #914 decision 5, "finite-precision operational equivalence". It continues OI-QM-APPROX-2 (#1216).
- **Authority.** Owner `amaybaum`, recorded at [#914 c.7359862656](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7359862656) (2026-12-02T21:50:42Z), decision 5: "Four additional planning lanes: native physical preparation and readiness; physical probability selection; quantum phase and complex-amplitude sourcing; finite-precision operational equivalence. Native preparation and probability selection have the highest priority. Each lane first reconciles existing work and authorizations before drafting." The same record: "This decision authorizes no merge and adopts no premise. Independent plan acceptance and all existing gates, suspensions and deferred statuses remain in force. Physical measurement sourcing is **NOT PASSED**." Earlier planning authority for APPROX-2: [#1216 c.7285202890](https://github.com/amaybaum/incompleteness/issues/1216#issuecomment-7285202890) (2026-11-30T16:46:22Z), "OI-QM-APPROX-2 (#1216): Investigate physically justified robustness of quantum equivalence."
- **Priority.** This lane ranks below native preparation (PR #1735) and probability selection (PR #1736) in the same decision. It consumes neither and blocks neither.
- **Accountable Issue.** #1216 (Foundational, owner ranking 2026-11-09); programme record #914.
- **Base.** `D` = `main` at `0907679d79ab0dea95e8c17fb87e4632b206ce94`. `Main:n` is line n of `papers/Main.md` at `D`. Every link below is pinned to `D`.
- **Location.** `verification/programmes/oi-qm/approximation/finite-precision-equivalence-914-20261202/`, branch `research/finite-precision-equivalence-914-20261202`.
- **Rules.** AGENTS.md at `D`: §A.29 (including "Introduce, then challenge"), §A.12, §A.19, §A.22, §A.24, §A.31, §A.32–§A.34, §A.41, §A.42 item 8, §A.46, §A.47, §A.50 items 2 and 6, and the Code Review Rules.
- **Writer.** The writer is designated at execution approval.

## Goal link (§A.47)

- **Item served.** #1216 Level B ("one reusable mechanism and rule family approximates a whole specified class of experiments, including adaptive measurement and composition") and #914's OI–QM reconstruction target.
- **What the work decides.** For three exact obstructions on `main`, each with a fixed witness family, it decides whether physically bounded resolution removes the obstruction, defers it to a finite horizon, removes it only by making the quantum target classical, or leaves it in force. Each obstruction is decided separately for coverage and soundness, and for uniformity in sequence length.
- **No outcome is expected.** A route closed by controlled argument serves the goal as fully as one opened.

***

## 1. Reconciliation (read-only, at `D`)

### 1.1 Prior APPROX-2 work

A prior OI-QM-APPROX-2 plan exists on `main` and was executed: [`approximation/approx2-robustness-1216-20261130/`](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/approximation/approx2-robustness-1216-20261130/PRESERVATION.md). Its plan rev1.1 (`c89853f3`) was independently accepted. The owner accepted the result at `4d8a7126` (recorded at #914 c.7288246026, 2026-11-30T18:42:26Z), and it is preserved on `main` under §A.46 item 8. This plan does not reopen, amend or re-execute it. It starts from APPROX-2's stated open steps and its accepted verdict.

| APPROX-2 finding (CK-4 r1.1) | Layer | Used here as |
|---|---|---|
| Verdict ONE-DIRECTION (A): coverage at I-2 holds at every accuracy and is stable, as a representation from supplied data; no candidate principle is load-bearing | model-reviewed paper result | the coverage baseline for type-(G) realizations (§3) |
| (B) soundness under stated access (a) is excluded: INTERFACE-DRIFT and, under unit 2's structure rules, M_C ≥ 1/368 | [P-rec] | obstruction OB-1, whose structure-rule condition Q1 tries to remove |
| F-NOISE-B: under its noise model and R-TICK (II), U_δ fails for every δ < 2(1 − ν_max) | [EA], noise-model scoped | not re-derived; consumed only as a scoped comparison |
| Q-ENT case (i): capacity at least linear in the number of noised ticks, under hypotheses (a)–(d) | [EA], model-reviewed | comparison for OB-2's noiseless horizon bound; not used as a premise |
| Open: achievability of (A) in case (i); R-TICK (II′); η_c fault tolerance; A2; the off-diagonal P-prior cell; structure rule (c) for T_R | open | none is targeted here except as noted in Q1 (rule (c) is bypassed, not supplied) |

APPROX-2 asked which candidate principles supply soundness at fixed physical constants. It did not ask whether bounded resolution changes what equivalence requires: it fixed the target and the δ-net metric, and kept read resolution with AOP-INTERFACE-2 (its HR-RES was dropped). That question is this lane's content.

### 1.2 Other work on `main` and on open branches

| Item | Status at `D` | Relation |
|---|---|---|
| [Main:608](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L608), adaptive diamond telescoping | [P-main] | composition law of §3.3; reused |
| [Main:610](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L610), uniform continuum realization; [Main:614](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L614), finite-test density | [P-main]; fixed-point bound at finite b open (#945) | removal at fixed horizon for type-(G) realizations; control K-REM |
| [Main:560](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L560), S ⇔ D ⇔ Q_fb | [K] `finite_horizon_equivalence` | soundness of fixed-basis records (Q2-S) |
| [Main:500](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L500), no uniform finite realization; [Main:572](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L572), classical-dimension obstruction | [P-main]; unbounded-dimension half imported [55] | obstruction OB-3 (control) |
| [Main:570](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L570), comb-dimension obstruction as the horizon grows; all-horizons fixed-representation question open | [P-main]; open | obstruction OB-2 |
| δ-record [N-ceil](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/approximation/delta-sourcing-o5-20261130/REPORT.md#L216-L239): T_R ⊂ 𝒞_diag, U_δ fails for δ < 1/2 | [P-rec], conditional on H-obs for the physical observer | obstruction OB-1 |
| [Unit 2 Theorem 8](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/approximation/unit2/REPORT-r3.md#L240) (m, K ≥ 2, full level set) | [P-rec] | the structure-rule route Q1 replaces with a direct bound |
| [Theorem S](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/approximation/soundness-dimension-20261130/REPORT.md), soundness from V ∧ I, dimension-free | [P-rec], model-reviewed | cited for soundness cells only; conclusions through it carry its status |
| [Lemma E2](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/intervene-substate-results-20261113/NEW-RESULTS.md#L347-L404), single-POVM lemma: common encoding and H-IND give joint measurability | paper result at its record's status | second route to OB-1's constraint class |
| [Purification covering bound](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/hobs-operational-purification-914-20261202/1-GEOMETRY.md): k marginals ε-cover a segment only if 2kε ≥ d(ω₀, ω₁) | paper result at its record's status | an instance of removal with resource scaling; cited, not re-proved |
| #914 Lane 4 (c.7320868888, c.7321057312): source-first robustness comparison on the QX-4a menu | blocked until a qualifying native interface | not executed or substituted here; W₁ below is a mathematical witness family, not the QX-4a comparison |
| Approximate LIFT, PR #1636 (`2d905c85`, off `main`) | completed, unlanded | provenance only; a scoped robust-readout obstruction for one decoder |
| Sibling lanes: detection–erasure (PR #1733), H-Bell (PR #1734), native readiness (PR #1735), probability selection (PR #1736) | plans or executions in progress | none supplies an input. H-Bell owns the §3.3 Bell ceiling, which is excluded here. PR #1736's prior selection would fix μ_H, which OB-2 treats as arbitrary |

No open pull request or branch carries an APPROX-2 successor (`git ls-remote` at drafting: `research/approx-1216-next-20261130`, `research/approx2-1216-20261130` and `research/approximate-lift-914-20261128` only; all accounted for above). The §A.19 search at drafting covered `papers/`, `book/` and `verification/` for "APPROX", "finite precision", "finite resolution", "operational equivalence", "epsilon", "diamond norm", "approximate", "joint measurab", "unsharp", "noise-robust", "Mazurek", "Clifton", "Appleby" and "N-ceil". No record on `main` classifies an exact obstruction by whether finite resolution removes or defers it. Q0 repeats the search before any cell is decided.

***

## 2. Question and decision rule

**Question.** Fix a finite-dimensional quantum target and the physically motivated resolution limits of §4. For each obstruction OB-1, OB-2 and OB-3 (§5), and each direction, does bounded resolution:
- remove the obstruction;
- defer it to a finite horizon;
- remove it only where the quantum target's resolution envelope itself contains a theory satisfying the obstruction's classical constraint; or
- leave it in force?

**Decision rule (preregistered; no numbers are expected).** For each (obstruction, direction, criterion) the cell label is the first match in §7, computed from the definitions of §3 and §5 with thresholds stated as functions of (r, ε, w, c). The verdict text is generated from the cells. No resolution value is chosen. Where a label depends on which side of a threshold the physical resolution lies, the cell prints the threshold and the dependence, and does not decide it.

***

## 3. Definitions (fixed now)

### 3.1 Target and complete experiments

- **Nominal menu.** M = (𝒫, 𝓘): finitely many preparations ρ_i and finitely many instruments I_j with at most m outcomes on ℂ^d, d fixed. Transformations are one-outcome instruments. Composite targets take d = d_A·d_B with local instruments I_a ⊗ I_b ([Main:586](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L586), clause (4)). A finite menu is H-RES-S (§4). A continuum target enters through an r_S-net, at the cost Main:610 states.
- **Complete experiment.** An adaptive protocol π of horizon K: at each step a menu element is chosen as a function of earlier outcomes and of the observer's randomization. P^T_π is the law of the complete outcome record under theory T. Repetitions, statistics and omitted intermediate reads are longer or different protocols, not a separate resource. In an embedded world all repetitions form one history.
- **Realization classes.** 𝒜_a: the native observer theory T_R under stated access (a), as in the δ-record's R-dyn reading. 𝒜_G: finite reversible deterministic realizations of Main:578 and Main:610 with supplied quantum data. These are representations, and a result for 𝒜_G derives no quantum structure. Extensions (b) and (c) of AOP-INTERFACE-2 enter only as conditional cells at their recorded standing. No supply question about them is asked.

### 3.2 Metric and composition

- **Complete-history distance.** D_K(T, T′) = sup over protocols π with horizon at most K of TV(P^T_π, P^{T′}_π). It bounds the advantage of any test on the complete record of one run, including every statistic computed from repetitions.
- **Observer-limited distance (used only with H-RES-O).** D_K^w(T, T′): the same supremum, over protocols whose settings and final verdict are computed by a sequential observer with at most w internal states, of TV between the laws of its final state. D_K^w ≤ D_K.
- **Composition.** By Main:608, replacing every instrument I_t by I′_t moves the complete-record law by at most Σ_{t≤K} max_a ‖I_t^a − I′_t^a‖_⋄. A per-operation error r therefore contributes at most K·r. Control K-COH tests that the bound is attained to within a constant by coherent errors, so linear growth is the generic case and not a proof artifact.
- **Uniformity.** D_∞ = sup_K D_K. *Uniform* means D_∞ ≤ ε with one realization and one calibration (§3.3) for every K. Otherwise the cell prints the largest horizon K_max(ε, r, c, w) at which ε is met, with c the hidden capacity log|C_H|.

### 3.3 Resolution envelopes

- **Consistent-calibration envelope.** E_r(M) is the set of quantum theories with menus M′ = (ρ′_i, I′_j) satisfying ½‖ρ′_i − ρ_i‖₁ ≤ r_P and ‖I′_j − I_j‖_⋄ ≤ r_I, read smearing r_M included in r_I for measuring instruments. **One M′ is used in every protocol and at every horizon** (H-CAL). Every member of E_r(M) is a quantum theory, so the envelope never admits a non-quantum target.
- **Per-protocol envelope.** E_r^pp(M): the same, except that M′ may be chosen separately for each protocol π and horizon K. It is used only to diagnose fitting (§5, HIDDEN-BY-CALIBRATION).

### 3.4 Operational ε-equivalence at resolution r (two directions, §A.34)

- **(C) Coverage at (r, ε, K).** There are R ∈ 𝒜, a fixed realization map ι from M to R's operations, and M′ ∈ E_r(M), such that D_K(R∘ι, Q_{M′}) ≤ ε.
- **(S) Soundness at (r, ε, K).** For R's whole native menu N_R under the stated access, there is one quantum assignment Q_{N′}, of a fixed dimension d′ and used in every protocol, such that D_K(R, Q_{N′}) ≤ ε.
- **Equivalence** is (C) and (S) with the same R. Each direction carries its own status. Proving one direction is never reported as equivalence. An extension, uniqueness, density or closure theorem is not counted as a converse.
- **Criteria decided separately.**
  - **CR-EX:** existence at each fixed horizon K.
  - **CR-UN:** uniformity in K with fixed R and fixed calibration.
  - **CR-RH:** remove or defer (§5).

***

## 4. Named resolution hypotheses (§A.29: property first, three support levels; none adopted)

None of these alters the substratum or the posit ledger (Main:740), so the Layer-0 test is not triggered. A node that needs a ledger change stops and is put to the owner (§A.50 items 2 and 6). No resolution value is posited. Every result is a function of the parameters.

| Id | Physical property (stated first) | Form | Mathematical | Physical | Empirical |
|---|---|---|---|---|---|
| H-RES-P | An embedded preparation is a finite interaction with an apparatus whose own microstate the observer does not control, so the observer knows the prepared state only to a nonzero tolerance | r_P > 0, fixed per device, unknown | consistent | PARTIAL: motivated by finite capacity (xv) and the hidden-sector trace-out; no derivation on `main`; (xv) bounds the observer only (#914 c.7280802292) | finite preparation fidelities are observed (raw/direct, §A.24); no value sourced here |
| H-RES-I | Each embedded interaction realizes its intended operation only to a tolerance | r_I > 0 per operation, in diamond norm | consistent | PARTIAL, as H-RES-P | as H-RES-P |
| H-RES-M | A read resolves outcomes only to a tolerance: smeared or unsharp effects | included in r_I | consistent | PARTIAL; read resolution is also IM-FIN's in AOP-INTERFACE-2, consumed at its standing | as H-RES-P |
| H-RES-S | An embedded experimenter selects among finitely many distinguishable settings | finite nominal menu, an r_S-net | consistent | PARTIAL: Lemma 1 (Main:48) for the visible sector | OPEN |
| H-CAL | A device used in several experiments is one physical object with one unknown deviation, unchanged across the experiment family | one M′ for all protocols and horizons | consistent | PARTIAL: device identity over the family; drift and history-dependent deviation are excluded from scope | self-consistency across long gate sequences in device characterization [L] |
| H-RES-O | The observer's conclusions are records in a finite visible sector, so every test it can run is computed with finitely many states | tests are width-w sequential automata (D^w) | consistent | PARTIAL: rests on (xv) and Lemma 1, stipulated; a uniform bound is open (CAP-PHYS) | OPEN |

**H-CAL is the anti-fitting guard.** Without it a per-protocol choice of deviations would accept theories that no single apparatus could realize (control K-CAL). Relaxing it enlarges the envelope toward fitting and is outside this plan.

**Physical measurement sourcing remains NOT PASSED.** This plan sources no preparation, interaction, read or observer. It does not decide on which side of any derived threshold physical apparatus lies. That comparison would be a separate §A.24 empirical step, not authorized here.

***

## 5. Obstructions, witnesses and the remove/defer classification

### 5.1 Obstructions in scope (fixed now; order of execution, depth-first)

| Id | Exact obstruction on `main` | Constraint class 𝒦_O | Witness family W_O | Directions with content |
|---|---|---|---|---|
| OB-1 | Native T_R under (a) lies in 𝒞_diag: U_δ fails for δ < 1/2 (N-ceil); under unit 2's structure rules, M_C ≥ 1/368. Lemma E2 gives joint measurability under its hypotheses | theories whose instruments are jointly diagonal in one basis (𝒞_diag); for E2, jointly measurable reads | single qubit: Z± and X± preparations; sharp Z and X Lüders reads; sequences of at most three reads, including Z→X→Z and the omitted-middle Z→Z | (C) has content; (S) is per-family exact (δ-record N3), with history-level (S) recorded at its standing and not targeted |
| OB-2 | Main:570: no fixed representation hosts generic combs as the horizon grows; the all-horizons fixed-representation question is open. Plan-time readings K-ENT and K-PAR (§6) | theories realized by one fixed finite reversible carrier with a fixed prior | repeated preparation of X+ followed by a Z read, horizon K; adaptive variants | (C) has content; (S) for fixed-basis records is exact at each horizon by Main:560 (Q2-S checks uniformity) |
| OB-3 (control) | Main:500 and Main:572: no fixed finite carrier carries the whole instrument continuum, or reproduces all qubit prepare-and-measure behaviour exactly | N-state nonnegative factorizations | single-shot qubit prepare-and-measure, all preparations and effects | (C) for 𝒜_G; known answer from Main:610 |

The §3.3 Bell ceiling (H-Bell, PR #1734), FP-4 and operation availability (AOP-INTERFACE-2), the finite-b register bound (#945, #1307) and the noise floor (APPROX-2) are excluded.

### 5.2 Classification (fixed now)

For an obstruction O with realization class 𝒜_O, witness family W_O and capacity bound c, write

g_O(r, K; c) = inf_{R ∈ 𝒜_O, cap ≤ c} inf_{M′ ∈ E_r(M)} sup_{π ∈ W_O, |π| ≤ K} TV(P^R_π, P^{Q_{M′}}_π),

g_O^pp for the same quantity with E_r^pp, and r*_O = inf{ r : E_r(M) contains a theory in 𝒦_O on W_O } for the **classicalization threshold**.

- **PERSISTS at (r, ε):** g_O(r, K_O; c) > ε at the obstruction's own base horizon K_O, for every finite c.
- **TARGET-CLASSICALIZED:** some form of removal below holds only for r ≥ r*_O. The cell is then recorded as removal through target classicalization. It does not count as preserving quantum operational equivalence. The #914 Lane 4 record states the guard: "Do not weaken the quantum comparison target merely to obtain a positive result."
- **REMOVED (uniform) at (r, ε), r < r*_O:** some R with finite c has sup_K g ≤ ε.
- **REMOVED-AT-FIXED-HORIZON at (r, ε), r < r*_O:** for every K, g_O(r, K; c(K)) ≤ ε, with c(K, ε, r) printed.
- **HIDDEN-BY-HORIZON:** for each finite c, ε is met only for K ≤ K_max(ε, r, c) < ∞ (or K_max(ε, r, c, w) under D^w). It is printed with the fixed-horizon cell whenever c(K) → ∞.
- **HIDDEN-BY-CALIBRATION:** g_O^pp ≤ ε < g_O. Agreement holds only by fitting deviations per protocol.
- **OPEN:** none of the above is decided within budget. The cell prints its first unsupported link (§8).

The classification is a partition of the (r, ε) plane for each obstruction and direction, with r*_O, K_max and c(K) as derived quantities.

### 5.3 Questions (fixed now)

| Id | Question | Status |
|---|---|---|
| Q0 | Re-derive §1 at `D`; repeat the §A.19 search for prior statements of obstruction margins, of the entropy horizon bound and of the recurrence parity test; record any differences | open |
| Q-DEF | Do the definitions of §3 and §5 give the known answers of every control in §6? | open |
| Q1-C | OB-1, coverage by 𝒜_a: compute r*_1 on W₁ under consistent calibration. Derive a complete-history lower bound on g_1(r, K) for 𝒞_diag theories **directly on W₁, without unit 2's structure rules** (rule (c) is bypassed, not supplied). Does the bound's margin over r*_1 grow, stay or shrink with sequence length? | open |
| Q1-E2 | Does Lemma E2's joint-measurability class give the same r*_1 as 𝒞_diag on W₁, or a different threshold? Its hypotheses (common encoding, H-IND) are carried into the cell | open |
| Q1-ext | Under extensions (b) or (c), at their recorded standing only: does any cell of Q1-C change? | open, conditional |
| Q2a | OB-2 under D_K: re-derive K-ENT, a lower bound on c for any fixed deterministic finite R ε-covering a target family of positive entropy rate. Does any r < r*_2 (the envelope's threshold for containing a theory with deterministic outcomes) change it? | open |
| Q2b | OB-2 under D_K^w (H-RES-O): bracket K_max(ε, c, w). Upper bound: K-PAR and any sharper test. Lower bound: a reversible finite-carrier implementation of a space-bounded pseudorandom generator [L, Nisan 1992], confirmed first-hand, with its capacity cost | open |
| Q2-S | OB-2, soundness: is one fixed quantum system, the permutation unitary U_φ in a fixed basis, exact for every horizon (Main:560), so that (S) is uniform for fixed-basis records? Checked against the kernel statement, not assumed | open |
| Q-TRANS | Does one lemma decide both OB-1 and OB-2? Candidate: if O has a witness functional with Lipschitz modulus L in D (or D^w), and the target keeps margin Δ_O(r) > 0 over E_r(M), then O is PERSISTS or HIDDEN-* at every ε < Δ_O(r)/L, and removal is possible only at r ≥ r*_O. Classified under §A.31 (NEW / POSITIVE / ELABORATING / CONFIRMING / BORDERLINE) | open |

**Order.** Q0; Q-DEF with the controls; Q1-C, Q1-E2, Q1-ext; Q2a, Q2b, Q2-S; Q-TRANS. The branches run depth-first: each node closes with a recorded check and verdict before the next opens. A branch favourable to the framework is pressure-tested at its sources' standing before it is accepted (§A.31).

***

## 6. Controls (known answers, each able to fail; evaluated at CK-2a before any Q1 cell)

| Id | Object | Known answer | A failure voids |
|---|---|---|---|
| K-QM | Exact QM with any M′ ∈ E_r(M) | D_∞ = 0 to its own envelope; classified REMOVED (uniform) against itself. The definitions must not reject quantum theory | every cell |
| K-COH | Qubit rotation by θ + η instead of θ, K times, then a read along the optimal axis | The final pure states have trace distance \|sin Kη\|, so D_K grows linearly in K while Kη is small and reaches order one at K of order 1/η [EA]; the telescoping bound of Main:608 is attained to within a constant | §3.2 composition and every CR-UN cell |
| CC-COH (countercontrol) | Classical two-state Markov chain whose tick flips with probability p = sin²θ, matched to a qubit rotation R(θ) followed by a Z read | At K = 1, with a read every tick, the laws are equal: TV = 0. Omitting intermediate reads, the quantum probability is sin²(Kθ) and the classical one is (1 − cos^K 2θ)/2, so at Kθ = π/2 TV ≥ 1/2 [EA]. The definitions must classify it as HIDDEN-BY-HORIZON with K_max of order 1/θ, never as uniformly ε-equivalent for ε < 1/2. This is the non-quantum theory that is ε-close at short sequences and diverges at long ones | every CR-UN and CR-RH cell |
| K-CAL (anti-fitting) | Local hidden-variable model of the two-qubit singlet at the CHSH settings | Each single setting pair's correlation is reproduced exactly by some local model, so g^pp = 0 at r = 0. Under H-CAL the envelope's CHSH value stays above 2 for r below a threshold computed at CK-2a from Main:608, while local models give at most 2 [EA, O]. Must classify as HIDDEN-BY-CALIBRATION below that threshold | H-CAL and every CR-RH cell |
| K-REM | OB-3 for 𝒜_G | PERSISTS at r = ε = 0 for every fixed N (Main:572); REMOVED-AT-FIXED-HORIZON for ε > 0, with capacity growing in K and 1/ε (Main:610), conditional on Main:610's exact-arithmetic hypotheses and supplied data [P-main] | the classification machinery |
| K-ENT | Fixed deterministic finite R with |C| = |C_V|·|C_H| states, any fixed prior, against X+ preparations read in Z, horizon K | The record law has at most |C| support points, so D_K ≥ 1 − |C|·2^{−K} [EA]. Must classify as HIDDEN-BY-HORIZON in D_K, with K_max ≤ log₂|C| + log₂(1/(1 − ε)) | Q2a |
| K-PAR | The same carrier with an embedded one-bit parity register (w = 2) initialized to 0, the protocol and the register evolving under φ (Main:594) | At K = ord(φ), φ^K is the identity, so the parity record is 0 with probability 1, while QM gives a fair parity: D_K^2 ≥ 1/2 [EA]. Must classify OB-2 as not uniform under D^w for every w ≥ 2 | Q2b |
| K-DIAG | T_R under (a) | lies in 𝒞_diag; U_δ fails for δ < 1/2 [P-rec] | Q1-C |

A failed control is first checked against its source. A wrong expected answer is a disclosed plan defect and still voids what it names. No expected answer is amended after CK-2a.

***

## 7. Outcome classes (first match, generated from the cells)

1. **VOID.** A control fails or is vacuous; CK-1 or CK-2a is missing; a resolution value or threshold is fixed after a cell it decides.
2. **CIRCULAR.** Quantum structure enters a hypothesis's statement or motivation; a per-protocol calibration is presented as consistent; a type-(G) representation is presented as a derivation.
3. **REMOVES.** At least one of OB-1 and OB-2 is REMOVED (uniform) at some r < r*_O, in some direction. The hypotheses of §4 that are load-bearing are printed, and the result is at most provisional while any of them is below SUPPORTED physically.
4. **DEFERS.** No in-scope obstruction is removed uniformly, and at least one is HIDDEN-BY-HORIZON with K_max printed, under D or D^w.
5. **CLASSICALIZES-ONLY.** Every removal found holds only at r ≥ r*_O (TARGET-CLASSICALIZED).
6. **PERSISTS.** OB-1 and OB-2 are each PERSISTS, in every direction with content, for r < r*_O.
7. **MIXED.** Cells differ across obstructions. The per-obstruction table is printed and no single label is drawn.
8. **INCONCLUSIVE.** A deciding cell is OPEN after the budget. Its first unsupported link is printed, with mathematical and physical gaps kept apart.

**Scoped negatives.** Every negative is stated for the realization class (𝒜_a or 𝒜_G), the access extension, the witness family, the metric (D or D^w) and the resolution model it was proved for. No negative is turned into impossibility for every observer-level extension. A negative never extends to protective or error-correcting mechanisms outside its hypotheses.

**Printed beside the label.** r*_O, K_max and c(K) where derived; which directions have content; capacity scaling in (ε, K, d, m, w); the support levels of every load-bearing hypothesis; and **PROVISIONAL-ON-INPUTS** wherever a deciding link rests on an off-`main` input.

***

## 8. First-unsupported-link reporting

Every cell names the first link of its chain that lacks support, with its layer: kernel, exact algebra, exhaustive finite computation (not used here), paper derivation, numerical evidence (not used here) or conjecture. A physical gap (a hypothesis of §4 below SUPPORTED, or sourcing) is reported separately from a mathematical gap. A cell takes its weakest link and carries every link's hypotheses, and no more.

## 9. Import and circularity flags

- **IMP-1.** Quantum norms, instruments and Lüders rules appear only on the target side (E_r(M), D_K). The native side is described by T_R's own families.
- **IMP-2.** No threshold, resolution or witness is chosen by matching a quantum value.
- **IMP-3.** Results for 𝒜_G use supplied quantum data. They are representations and are printed as such (Main:576, Main:614).
- **IMP-4.** Conclusions through N-ceil carry H-obs; through Theorem S, its model-reviewed status; through Lemma E2, common encoding and H-IND.
- **Assumption-watch.** Hidden assumptions found are recorded as markers for cross-propagation, not as local fixes.

***

## 10. Invariant → checkpoint (§A.41)

| Invariant | Checkpoint (committed before the next stage) |
|---|---|
| Definitions, obstructions, witness families, hypotheses, classification and control expectations fixed before argument | CK-1: the accepted plan commit; execution starts from it |
| Controls evaluated, and §3/§5 shown to give their known answers, before any Q1 cell | CK-2a |
| Q0 re-derived; Q1-C, Q1-E2 and Q1-ext decided with input standings | CK-2b |
| Q2a, Q2b, Q2-S and Q-TRANS decided after CK-2b | CK-3 |
| Verdict generated from the cells, naming the rule that fired | CK-4 |
| No input upgraded; every off-`main` reference traced | each checkpoint's input table, in §A.42 item 8 classes |

A missing CK-1 or CK-2a fires rule 1.

## 11. Proportionality, review and limits

- **Paper-only.** Reading, exact algebra and paper derivation. No computation, enumeration, Lean build, manuscript, census, registry or Issue edit, and no premise adopted. A node that needs computation stops OPEN and names the computation.
- **Literature.** At most four sources read first-hand: the finite-precision Kochen–Specker exchange (Clifton and Kent 2000; Appleby 2005), one on the noise robustness of qubit incompatibility (Busch 1986, or Busch, Lahti and Werner 2014), and Nisan 1992. Until read, each is [L] and supports nothing.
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

## 12. §A.42 item 8 trace (plan time)

| Reference | Used for | Class |
|---|---|---|
| #914 c.7359862656 | authority, lane, restrictions | provenance |
| #1216 c.7285202890 | APPROX-2 planning authority | provenance |
| #914 c.7320868888, c.7321057312 | Lane 4 guard against weakening the target; QX-4a block | provenance |
| #914 c.7280802292 | (xv) bounds the observer only | provenance |
| #914 c.7288246026 | APPROX-2 acceptance | provenance; the result itself is on `main` |
| PRs #1733–#1736 | sibling scope boundaries | provenance; no content used |
| PR #1636 (`2d905c85`) | Approximate LIFT | provenance; no content used |
| Every `main` record linked in §1.2 | obstructions, reused lemmas, controls | support on `main` at `D` |

Execution re-traces every reference before landing.

## 13. Owner questions

- **OQ1, placement.** APPROX-2 and its units live under `verification/programmes/oi-qm/approximation/`. This plan is at the location the drafting instruction named, under `reconstruction/`. Should it move to `approximation/` before review (§A.36)? Default: keep it, since #914 decision 5 is a reconstruction lane.
- **OQ2, scope of H-CAL.** Confirm that deviations that drift or depend on history stay out of scope. Default: excluded, because they enlarge the envelope toward fitting (K-CAL).

## 14. What this plan does not do

It sources no physical resolution and does not decide whether physical apparatus lies above or below any threshold. Physical measurement sourcing remains NOT PASSED. It does not weaken the quantum target: every envelope member is a quantum theory, and removal by classicalization is labelled as such. It derives no quantum structure from bare OI, adopts no hypothesis, posit or extension input, executes no blocked comparison, and edits no manuscript.
