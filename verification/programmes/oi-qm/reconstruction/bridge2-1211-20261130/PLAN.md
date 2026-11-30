# OI-QM-BRIDGE-2: a conditional reconstruction of quantum mechanics from the substratum. Plan (rev 0)

## Standing

- **What this is.** A bounded, paper-only research plan, model-written. It contains no argument and no result. It adopts, establishes and authorizes nothing.
- **Authorization to plan.** Owner `amaybaum`, recorded at #914 comment 7284869131 (2026-11-30T16:33:47Z), quoted: "Approve lightweight planning for all three units, with AOP-KIN-2 and OI-INTERFACE-2 combined into one investigation." and "Planning is authorized immediately. Execution and premise adoption require separate approval." The record names this unit's objective: "Establish the strongest possible conditional reconstruction of quantum mechanics from the substratum." Its accountable Issue is #1211.
- **Owner's text for this unit (coordinating session, 2026-11-30), quoted:**
  - "This should become the central reconstruction investigation, integrating results from the other research threads."
  - "Distinguish established derivations, provisional physical hypotheses, imported quantum assumptions and unresolved mathematical steps."
  - "Do not require every additional assumption to be eliminated before constructing a useful conditional theory. Establish explanatory power first, then investigate assumption reduction."
  - "Our next major scientific milestone should be a coherent conditional reconstruction of quantum mechanics, with a transparent account of exactly which additional physical assumptions it requires."
- **Base.** `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. `Main:n` is a line of `papers/Main.md` at `D`.
- **Proposed location.** `verification/programmes/oi-qm/reconstruction/bridge2-1211-20261130/`, on the branch `research/bridge2-1211-20261130`.
- **Governing rules.** AGENTS.md §A.29 at `D`, including "introduce, then challenge" and the three support levels (mathematical, physical, empirical). Also §A.19, §A.22, §A.31, §A.34, §A.41, §A.42 item 8, §A.46, §A.47 and the Code Review Rules.
- **Coordination (owner).** BRIDGE-2 integrates conditional results.
  - AOP-INTERFACE-2 (#914) investigates physical operations, preparation, control, measurement and FP-4.
  - COMPLEX-PHYS (#1217) investigates the physical origin of complex structure.
  - This unit does no new work in either scope. It consumes their outcomes as the named open inputs I-FP4 and I-CX (§3).

## Goal link (§A.47)

- **Item served.** #1211 (Foundational): the forward bridge from the substratum to quantum mechanics. Through it, #914 endpoint F2 (OI plus a named extension E implies finite operational QM; extension, sufficiency and necessity all open).
- **What the work would decide.**
  - Which assembly of named assumptions closes the chain from the substratum to each target structure, and at which interface.
  - For each assumption, which of the four categories it falls in.
  - After the reduction stage, which assumptions are eliminable, weakenable, derivable or necessary relative to stated countermodels.
- It does not presuppose that any route closes. It is not revised once results are in.

## 1. Target and interface (fixed now)

**Target structures.** The reconstruction aims at finite-dimensional operational quantum theory, split into eight structures.

| Id | Structure | Content of the target |
|---|---|---|
| T-SS | state space | convex state space; pure states a single orbit of a compact connected group; for N=2 the Bloch ball |
| T-F | field | complex (not real, quaternionic or other) |
| T-C | composition | local tomography; tensor-product composite; entanglement present |
| T-CD | composite dimension | d=3 for the elementary system (the K chain's KF-D) |
| T-U | dynamics | reversible dynamics form the full projective unitary group, and a continuous one-parameter evolution exists |
| T-M | measurement | every effect in the dual cone is available; instruments are the normalized finite Kraus instruments, with noncommuting composition and composites |
| T-B | Born statistics | outcome probabilities across settings are tr(ρE); the quadratic form arises as a consequence, not as a definition |
| T-O | observer-level emergence | the operations of T-M are realized by embedded observer–system interactions of the substratum, on a site factorization the dynamics or the observer selects |

**Interface levels.**
- **I-1, finite-horizon observable law.** A fixed instrument menu, a finite horizon and a fixed basis. This is the level of `finite_horizon_equivalence` (Main:562–566).
- **I-2, finite operational at accuracy ε.** Bounded families of instruments and horizons, to a stated finite accuracy, with one realization. This is the level of the ε-gluing theorem (Main:576–594).
- **I-3, exact operational theory of a completion.** The exact finite-dimensional theory, with every preparation, effect and composite. By the classical-dimension obstruction (Main:570), I-3 lies beyond any fixed finite carrier.

**Claim level.** The reconstruction claims equivalence at **I-3**. Results reached only at I-2 or I-1 are reported with their level and never restated at I-3 (pressure test PT-6). The interface is the observer's operational record: preparations, interventions and readouts that an embedded observer performs on a visible sector (Main's Definition, Main:42).

## 2. Support categories and standing rules (fixed now)

Every link and every assumption receives exactly one category.

- **E — established derivation.**
  - The link has a proof on `main` at its stated layer: a kernel theorem, exact algebra, or a paper proof on `main`.
  - The proof must have the verification standing its record states (§A.46 item 1), and the link's location is cited.
  - A record on `main` that states itself WIP/UNVERIFIED supports only U*.
  - E may be conditional (E|h). The conditions are then carried as named assumptions.
- **H — provisional physical hypothesis.**
  - A named assumption stated from a physical property before its mathematical form, with a dossier.
  - The dossier gives support at the mathematical, physical and empirical levels; the results it preserves (its controls); one independent prediction or postdiction, or a statement that there is none; and its rejection criterion (§A.29).
- **IQ — imported quantum assumption.** An assumption that meets either of two conditions:
  - its statement names target quantum structure (Hilbert space, complex matrix kinematics, unitaries as given, Kraus instruments as given, Born dictionary, tensor-product rule); or
  - its only stated motivation is agreement with QM, or mathematical well-definedness. This covers a reconstruction axiom scored NOT-INDEPENDENT at its source.
- **U — unresolved step.** A needed implication with no proof on `main`.
  - **U*** marks a candidate proof off `main`, or one on `main` at unverified standing. U* counts as U for every outcome rule. It is never upgraded by citation (no upgrading of inputs).

**Gap-filling rule (§A.29, "introduce, then challenge").**
- During construction, a U link whose missing content is a *physical* premise may be closed by introducing a named H, with a full dossier.
- A U link whose missing content is a *mathematical* implication from stated premises is never assumed. It stays U.
- An introduced hypothesis that meets the IQ test is classified IQ, whatever its name.
- No hypothesis is introduced unless its statement, dossier and category are written before the link it closes is evaluated.

**Weakest link.** A link takes the weakest category among the supports it uses, with the order E > H > IQ > U. A route takes its weakest link. Every H and IQ condition is carried into the conclusion (Code Review Rules, "Claim/evidence boundary").

## 3. The reconstruction chain (classification at plan time, from EVIDENCE §2)

These labels are the plan-time reading. Execution re-derives each one (Stage 1) and records any change with its reason.

| # | Link | Plan-time category | Support and location |
|---|---|---|---|
| L1 | Substratum: a deterministic bijection; Axioms 1–2; posits (i)–(xvi) | H (ledger posits) | Main:738. A5 (vii): no independent physical justification of fundamental linearity identified (A5-PHYS, U*). Measure selection (iv) and mixing (v): open (BSM-1 on `main`: constrains, does not select). |
| L2 | Observer with finite capacity (xv) ⇒ finite visible alphabet | E (Lemma 1, Main:48), given H (xv) | CAP-PHYS: no route justifies K-IND(0), L4 INCONCLUSIVE (U*) |
| L3 | Trace-out ⇒ finite laws; S ⇔ D ⇔ Q_fb | E (K) at I-1 | `finite_horizon_equivalence`, Main:562–566. The Born dictionary is part of Q_fb's definition, so the link is not T-B. |
| L4 | Hidden memory: C1–C4 necessity; (C4) ⇔ positive conditional memory | E (proved, Main §3.4; status ledger) | `c4r_implies_pIndivisible` |
| L5 | Operational access: the stated access generates operations outside both invariants | U; kernel negative at bare access | `permTheory_phase_ceiling`, `permTheory_dense_ceiling`, `frozen_sourcing_verdict`; FI-1 (#1211 unit 1, provenance). Needs an extension E (#914 F2). |
| L6 | Preparation, control, measurement realized physically (FP-4 or its replacement) | IQ (FP-4, NOT-INDEPENDENT) or open input **I-FP4** | AOP-KIN (U*): FP-4 ABSENT-AT-BOUND. AOP-INTERFACE-2 owns it. |
| L7 | Convex mixing of preparations (FP-1) | H, physical SUPPORTED | AOP-KIN (U*); J-MIX control |
| L8 | Finite dimension of the completion (FP-2 at I-3) | U at I-3; E at I-1 (Lemma 1) | Main:364; CAP-PHYS (U*) |
| L9 | Composition: product structure (FP-3), local tomography (PK-LOC), site factorization (viii) | H (FP-3, PARTIAL); H (PK-LOC, PARTIAL); H (viii) | FACT-PHYS Lemma A (U*): no relabelling-covariant invariant criterion selects (viii) |
| L10 | No-signalling between subsystems | U* (from FP-5 with FP-3); Main:420 treats it as an additional requirement | AOP-KIN DV-6 |
| L11 | Continuous reversible transitivity (PK-CONT) and boundary transitivity | H (PARTIAL) plus U (boundary) | `not_boundaryTransitive_flow` (Drive ⇏ Trans); `relStrictConvex_of_supporting_singleton` (KINF-2 singleton faces); K-BALL (U*) |
| L12 | Subspace equivalence (CP-SUBS) | H, PARTIAL | AOP-KIN (U*) |
| L13 | Field: complex | IQ in R-CH; within Σ_MM, U* modulo FP-4; open input **I-CX** | COMPLEX-CARRIER-1 on `main` at WIP/UNVERIFIED: J unique given the lift and A5; nonlocal; bridge H-PF. COMPLEX-PHYS owns it. |
| L14 | Composite dimension d=3 | E\|h (K) | `three_of_nativeGate` (premises: carrier `W d` = local tomography, `eball d`, `maxCone` = FP-4, NOT, native gate); `three_of_nativeGateOf` (FP-4 traded for OG-1's four hypotheses) |
| L15 | Pair cone and extension to every finite carrier (K2, Kₙ) | E\|h for K2 (conditional theorem; #914 row 5 open); U for Kₙ (row 7) | `pairCone_eq_Q3_of_drive_maxCone` |
| L16 | Dynamics: the full unitary group and a continuous generator | E at I-1 (a permutation unitary, fixed Ĥ, Main:562); U at I-3; E\|h in the K3 route | `genTheory_qm_of_quantumArchitecture` (C) |
| L17 | Operational completion: the five conditions ⇔ exact Kraus instruments | E (K) given IQ (complex matrix kinematics) | `exactAll_iff_physical_general` (both directions); condition (iv), full reversible control, not supplied (Main:360) |
| L18 | Born statistics across settings | U (#914 row 17c); E\|h inside a reconstruction framework whose effects are affine | Main §3.1 (exponent not selected); BSM-1 on `main`; BSM-2 (U*): P4 physical ABSENT |
| L19 | Composites, Bell, Tsirelson | U (#914 row 16; the finite construction also realizes PR) | Main §3.3; posit (xiv) |
| L20 | Completion beyond a fixed finite carrier (H-∞) and observer-level lift | U (#914 rows 12 and 18; L3 lift underdetermined) | Main:570; LIFT on `main` (`feca0cd4`, exact-contract obstruction) |

**Named open inputs.**
- **I-FP4** (AOP-INTERFACE-2) and **I-CX** (COMPLEX-PHYS) are consumed at the standing their records reach when Stage 2 starts. If they have reached none, their links take the plan-time category above.
- **I-MIX** (MIX-PHYS, E6 MODIFICATION-NEEDED) and **I-A5** (A5-PHYS) bear on L1 only.

## 4. Candidate assemblies and T_cond (fixed now)

**Closed list of assemblies.** Each assembly is a route through L1–L20 with its set of added assumptions.

| Id | Assembly | Source of the closing theorem |
|---|---|---|
| R-MM | Σ_MM = {PK-LOC, CP-SUBS, PK-CONT, FP-1, FP-2, FP-3, FP-5} + FP-4 | Masanes–Müller (published), as scored by AOP-KIN |
| R-K | the K chain: DIM-1 premises; K2; K∞-Drive/Trans; Kₙ; with the FP-4 ↔ OG-1 trade | kernel (K1Bridge, CompositeDimension, EqvK2MaxCone) |
| R-CH | complex matrix kinematics + the five completion conditions | `exactAll_iff_physical_general` |
| R-OI+ | the OI⁺-min repertoire | `qm_of_oiPlusMin`, `oiPlusMin_of_qm` |
| R-BMU | three single-system postulates + observability of energy, with composition | Barnum–Müller–Ududec (published); its field link consumes I-CX |

Every assembly shares L1–L4. Each must add an extension E at L5 (#914 F2) and a completion at L20. Those enter as H or U by §2's gap-filling rule.

**T_cond.** For each assembly, T_cond(R) is the minimal set of named assumptions under which every link of R closes at the highest interface R reaches.
- "Minimal" means that no member can be removed while the existing proofs still close the route. Minimality is checked one member at a time; this is not the reduction stage.
- The unit's T_cond is the T_cond(R) of the strongest R.

**"Strongest" (fixed before any argument).** Compare assemblies lexicographically, in this order:
1. **Reach of interface.** Higher is stronger: closes at I-3 > I-2 > I-1. Among routes that do not close, the one with fewer U links is stronger.
2. **Imports.** Fewer IQ members first, then weaker ones. "Weaker" means that a proof on `main`, or a published theorem, shows B ⇒ A over the stated class, with a separating witness. Unproved comparisons are incomparable and are not counted.
3. **Physical-first.** Among the H members, the count at physical support ABSENT, then PROVISIONAL, then PARTIAL is lexicographically smaller. Ties are broken by the number of H members whose dossier carries an independent prediction or postdiction. Ability to produce the target is not physical support (§A.29).
4. **Explanatory reach.** More target structures T-* reached is stronger. Ties are broken by the count of consequences beyond the target, each with its location. Candidates include d=3 for the composite, derived no-signalling, a Tsirelson-type bound and the C4 hidden-memory sector. A consequence that was an input of the same route does not count.

Remaining ties are reported jointly. The ordering is applied once, to the Stage 2 table, by the rule above.

## 5. Stages

- **Stage 0 (CK-1).** This plan's labels, categories, criterion, rules and control expectations are committed before any classification is revised.
- **Stage 1 (CK-2a): controls.** C-1 to C-7 (§7) are run and committed before any link is re-classified.
- **Stage 1 (CK-2b): the chain.** Every link L1–L20 is re-derived:
  - its location;
  - its category, applying §2;
  - its dossier, for each H;
  - the IQ test, for each assumption;
  - the interface level at which the link holds.
  - Literature is bounded to the sources AOP-KIN §1 confirmed plus at most one further source per link, each confirmed first-hand before use.
- **Stage 2 (CK-2c): assembly.** T_cond(R) for each R. The strongest R is chosen by §4. The outcome is generated by §8.
- **Stage 3 (CK-3): reduction.** §6 is applied to each member of the chosen T_cond, and to the runner-up where the ordering was decided at step 2 or 3.
- **Stage 4 (CK-4).** Verdict, findings and propagation flags. No text is changed.

## 6. Assumption reduction (decision rules fixed now)

For each member a of T_cond, in this order: IQ members, then H at physical ABSENT, PROVISIONAL, PARTIAL and SUPPORTED. The first matching label applies.

1. **DERIVABLE.** A proof (E, or U* with its layer stated) of a from T_cond \ {a} together with E links. If only U* exists, the label is DERIVABLE-CANDIDATE and counts as OPEN for the outcome.
2. **ELIMINABLE.** The route closes at the same interface without a, by a proof that does not use a.
3. **WEAKENABLE.** A named a′ is strictly weaker than a: a ⇒ a′ is proved, and a separating witness shows a′ ⇏ a. The route closes with a′ in place of a. a′ then passes §2's IQ test and receives its own dossier.
4. **NECESSARY-RELATIVE.** A countermodel satisfies T_cond \ {a} and every E link it uses, and fails the target at a named structure. The countermodel comes from published sources, exact algebra or a kernel theorem. The label is relative to the stated class and is not impossibility (Code Review Rules, "Bridge and no-go scope").
5. **OPEN.** Otherwise, with the missing step named.

Further rules:
- "The framework needs a" is never a reason for any label (§A.29).
- A label at rule 1, 2 or 3 that rests on a favourable reading is pressure-tested (PT-3) before it is entered.
- No reduction re-scores physical support.

## 7. Controls (known answers; run first)

| Id | Control | Known answer | A failure voids |
|---|---|---|---|
| C-1 | Standing reproduction: §2 applied to four links whose standing is recorded on `main` | L3 → E (K) at I-1, not T-B. L17 → E (K) given IQ complex matrix kinematics. L5 at bare access → kernel negative (no quarter phase, no dense control). L14 → E\|h, its h including local tomography and `maxCone` | the classification of every link (the outcome is VOID) |
| C-2 | Import detection, positive | X1 "complex matrix kinematics taken as given" → IQ. X2 the Q_fb Born dictionary p=\|U\|² used for T-B → IQ. X3 FP-4 → IQ (NOT-INDEPENDENT at source). X4 a hypothesis "the extension supplies all Kraus instruments" → IQ | the IQ column; the outcome is VOID |
| C-2n | Import detection, negative | FP-1 (mixing; satisfied by classical and boxworld theories) → not IQ. Posit (xvi) composition of the update → not IQ | the IQ column |
| C-3 | Countermodel panel (AOP-KIN §2 cells, confirmed there; re-checked) | Classical bit: satisfies FP-1/2/3/5, PK-LOC and CP-SUBS; fails PK-CONT. Boxworld: PK-LOC SAT; PK-CONT FAIL. Real QM: PK-LOC FAIL. Quaternionic QM: no locally tomographic composite. D×D: pure-state transitive, not boundary transitive. PR box: realized by the finite construction (#914 row 16). Any T_cond claimed to select QM at a structure must exclude every panel member failing that structure. | the assembly verdict naming the structure |
| C-4 | Representation is not derivation | The ε-gluing realization (density register in the hidden sector; Main:576, :594) and the Q_fb construction reproduce quantum statistics. Both are classified REPRESENTED-ONLY and close no T-* link. | the outcome is VOID |
| C-5 | Bare-access route | No route may close at L5 without an extension E. Under the stated access, every route shows U or H at L5 (`frozen_sourcing_verdict`). | the outcome is VOID |
| C-6 | Directional witnesses (§A.34) | `exactAll_iff_physical_general`: necessity `physical_of_exactAll`, sufficiency `exactAll_of_physical_general`. `finite_horizon_equivalence`: `S_imp_D`, `D_imp_Qfb`, `Qfb_imp_S`. `oiPlusMin_of_qm` / `qm_of_oiPlusMin`. Any equivalence the report displays names one witness per direction. | that display |
| C-7 | Assembly control | R-CH must score IQ ≥ 1 (complex matrix kinematics). R-MM must list FP-4 under IQ or I-FP4. Both answers follow from records on `main` and the AOP-KIN scoring. | Stage 2's ordering (the outcome is VOID) |

**Failure handling.** A failed known answer is first checked against its source.
- If the plan's expected value is wrong, the failure is a plan defect. It is disclosed, and it still voids what it names (§A.41).
- No expected value is amended after Stage 1 starts.

## 8. Outcome labels (first match, generated from the Stage 2 table)

1. **VOID.** A control marked "outcome VOID" failed, or CK-1 was not committed before Stage 1.
2. **CIRCULAR.** Pressure test PT-1 or PT-2 fires on a load-bearing link or member that is not classified IQ.
3. **CONDITIONAL-RECONSTRUCTION-CLOSES.** Every link of the strongest route at I-3 is E or H: no IQ, no U, no U*. The label prints T_cond with each H's three support levels.
4. **CLOSES-MODULO-IMPORTED-QM.** Every link at I-3 is E, H or IQ, and at least one is IQ. The label prints the IQ members and their status as open inputs (I-FP4, I-CX) where these apply.
5. **CLOSES-AT-LOWER-INTERFACE.** Rules 3–4 fail at I-3 but hold at I-2 or I-1. The label prints the level, and the first U link at I-3 for each route.
6. **GAP.** Otherwise. The label prints the U links for each route in chain order, separating physical gaps (fillable by a future H) from mathematical gaps.

Further rules:
- **PROVISIONAL-ON-INPUTS** is appended to any label whose deciding link rests on a U*, or on an input record not on `main`.
- Beside the label, the report prints the outcomes of the reduction stage and the target structures reached.
- The label is generated from the measurements; no expected outcome is stated here.

## 9. Pressure tests and circularity flags (§A.31)

- **PT-1 Target quoting.** The IQ test is run on each assumption's statement *and* on its motivation (C-2).
- **PT-2 Representing vs deriving.** "Representing quantum statistics is not deriving them" (AGENTS.md §A.29). Three cases:
  - The permutation unitary of L3, the Q_fb Born dictionary and the gluing density register are representations.
  - A link closed only by exhibiting a representation is REPRESENTED-ONLY.
  - Quantum rules are not inserted to fill a failed derivation. Such a failure is a finding.
- **PT-3 Favourable branch.** Any classification above U that rests on an off-`main` record, or on a favourable reading of a record, is re-read at its source's stated standing. If the source says "awaiting review", the link is U*.
- **PT-4 Available vs derived.** An operation that the corpus can represent is not thereby sourced (FI-1; `obsTheory_rule_independent`).
- **PT-5 Hidden import through the framework.** The generalized-probabilistic framework takes probabilities as affine in states and effects as affine functionals. For L18 this means:
  - The report must state whether T-B follows from that framework together with the kinematics, or whether the framework already contains it.
  - The substratum-level selection of the probability law (BSM-1, BSM-2) is reported separately.
- **PT-6 Interface drift.** A result proved at I-1 or I-2 is not cited for I-3 (Main:570).
- **PT-7 Tsirelson.** No-signalling does not select Tsirelson's bound: the PR box is in the panel (C-3).
- **PT-8 Upstream premises.**
  - Composition (L9) reads site factorization (viii) and A5 (vii) upstream.
  - The field route through COMPLEX-CARRIER-1 rests on the lift and A5.
  - These dependencies are carried as named members, not hidden.
- **PT-9 Self-justified hypotheses.** An introduced H whose only support is that it closes this chain receives physical support ABSENT (§A.29).
- **PT-10 Reach inflation.** Consequences claimed for explanatory reach must not be inputs of the same route.

Assumption-watch markers found here are recorded for cross-propagation (§A.31). They are not local fixes.

## 10. Invariant → checkpoint (§A.41)

| Invariant | Checkpoint that measures it |
|---|---|
| Categories, criterion, reduction rules, outcome labels and control expectations fixed before construction | CK-1: the coordinator commits this plan's accepted text, and Stage 1 starts from that commit |
| Controls evaluated before any link is re-classified | CK-2a: control table committed before the chain table |
| Each H's dossier and each IQ test are written before the link they close is evaluated | CK-2b: chain table and dossiers committed together, before the Stage 2 assembly |
| Strongest route chosen by §4 only | CK-2c: assembly table committed before reduction |
| Reduction uses §6 only, and does not re-score support | CK-3: committed after CK-2c, as a diff that touches no CK-2 label |
| No input upgraded | Each checkpoint's input table lists the standing of every input at commit time |
| Verdict generated from the tables | CK-4: verdict line, with the rule that fired and the inputs that rule used |

Each checkpoint is a separate commit, pushed before the next stage begins. A missing checkpoint is disclosed. If it is CK-1, rule 1 of §8 applies.

## 11. Proportionality, writer, review and limits

- **Paper-only.** Corpus and kernel reading, published sources within the bound, and derivations on paper. No computation, enumeration, Lean build, manuscript, census or Issue edit. No premise adopted.
- **Writer.** Designated by the owner at execution approval.
- **Reviews.**
  - One independent non-author plan review before execution.
  - One independent non-author result review, with a delta check if needed.
  - Nothing beyond these.
- **Budget.** One execution pass and one revision. If construction exceeds that, the unit stops at the furthest checkpoint and reports.
- **Stop conditions.**
  - Any provenance anomaly (§A.26).
  - A sibling result review that reverses an input this unit's deciding link uses.
  - A step outside the paper-only scope.

## 12. Owner questions

- **Q-O1.** #1211's planning block reads "blocked", with unit 2 deferred. Is BRIDGE-2 #1211's unit 2, or a new unit under #1211? The planning-status update is the owner's.
- **Q-O2.** Default claim level I-3, with I-2 and I-1 reported. Should I-2 instead be the primary claim level?
- **Q-O3.** The sibling inputs are off `main` and awaiting or completing result review. Default: execute with them at U*, with PROVISIONAL-ON-INPUTS. The alternative is to wait for their reviews.
- **Q-O4.** R-BMU overlaps COMPLEX-PHYS. Default: keep it as an assembly whose field link consumes I-CX, with no new field analysis here.
- **Q-O5.** FACT-PHYS's formal line is L0 VOID (its checkpoint was not committed). Default: use only its Lemma A, as U*, and not its computed line.

## 13. What this plan does not do

- It does not decide FP-4, the complex structure, the Born exponent, A5 or site factorization.
- It does not edit any manuscript or Issue.
- It does not promote any record off `main`.
- It does not present a conditional reconstruction as emergence from bare OI (#1169 Purpose item 4).
