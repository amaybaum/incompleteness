# AOP-KIN under #914: physical principles selecting quantum kinematics without presupposing Hilbert space (plan)

## Status

- **Revision.** rev0, for independent non-author plan review.
- **Authorization of this plan.** Planning only. Record: [#914 c.7282543616](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7282543616), posted 2026-11-30T15:10:01Z, quoting the owner (`amaybaum`, coordinating session, 2026-11-30T15:08:10Z) verbatim:
  - "AOP-KIN | Investigate physical principles selecting quantum kinematics without presupposing Hilbert space."
  - "Every proposed physical posit must satisfy the amended §A.29 requirements, including independent physical motivation, preservation of established results, independent predictions and rejection criteria."
  - "Planning is explicitly authorized for all five new investigations. Execution and premise adoption require separate approval."

  The record names the accountable Issue (#914) and the writer ("Writer for all: Claude").
- **What executing it would need** (§A.45 rule 3): a separate recorded owner execution approval naming the execution writer and a free lane under the owner's execution cap; independent non-author acceptance of this exact committed plan; no conflicting writer on the unit's files. Until all hold, nothing in §§4–8 starts.
- **Files and branch.** `verification/programmes/oi-qm/reconstruction/aop-kin-914-20261130/` (PLAN.md, EVIDENCE.md, later REPORT.md), on `research/aop-kin-914-20261130`, branched from the drafting snapshot `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`, with one guiding draft PR linked to #914 (§A.43). The directory is the programme directory of the OI ↔ QM reconstruction track, beside BSM-1, LAW-LIFT and the K-chain rounds (§A.36).
- **Evidence.** EVIDENCE.md (same directory). `Main:n` is a line of `papers/Main.md` at `D`; kernel identifiers are cited by name at `D` and not rebuilt.
- **Register.** No physical premise is adopted, proposed for adoption or used as a premise of a result. Every principle below is a candidate under test (§A.29, "Introduce, then challenge"). A candidate that OI does not supply and that would have to be posited is returned to the owner as a §A.29 dossier (§7); the unit stops there for that candidate.

## Goal link (§A.47)

- **Item served.** #914 (Foundational), endpoint F2's extension clause ("a principle stated in OI's own terms that sources the nonclassical operations, valid measurements and compatible transformations"), and the open kinematics clause of Main's characterization (Main:364, :574: complex matrix kinematics "taken as given", "a derivation of that kinematics from operational premises is open"). Rows touched: 4–7 (the K chain's premises), 8–9 (dense control and phases from the stated access), 12 (the observer lift), 16 (composites) and 18 (completion). Through #1641 it serves the question OI-AOP-1 left: why incomplete observation should yield quantum structure rather than an arbitrary probabilistic theory.
- **What the work would decide.** For each candidate on a closed list: its physical level, empirical level and independence from the target (§A.29); what kinematic class it selects, alone and with named co-premises, inside OI's setting; whether OI's interface supplies it, from records on `main`, or whether it would have to be posited; and the first-match outcome of §6. The link names no expected outcome and is not revised once results are in.

## Scope and boundaries

- **Excluded actions.** No change to `papers/`, `book/`, Lean modules, the census registry, tools or workflows. No CI dispatch, merge, Issue creation or board mutation. No computation beyond hand-checkable algebra; no Lean build; no script.
- **Not duplicated.** OI-AOP-1 (#1641, PR #1665) asked which condition separates quantum non-additivity from classical incomplete access. AOP-KIN asks a different question: which physically motivated principle selects quantum kinematics among probabilistic theories, and whether OI supplies it. It does not re-score OI-AOP-1's closed list. Its noncontextuality-family conditions (M-GNC, C-D1, M-KS, M-LG) are classicality criteria, not kinematic selectors, and stay out of this list. OI-AOP-1 scored C-E, C-F and C-D2 as DOES-NOT-DISTINGUISH without reaching their justification (its rule 1); AOP-KIN scores the physical justification of the corresponding principles, which OI-AOP-1 did not reach.
- **Neighbouring units.** Site factorization (Main:738 item (viii)) is FACT-PHYS's question and is taken here at its stated status. Linearity A5 (item (vii)) is A5-PHYS's. The probability law (μ) and the Born exponent (#914 row 1e) are BSM-1/BSM-2's and are not addressed. Nothing is written to those units' branches or files.
- **Native status** is read from records on `main` at `D`. No native construction is attempted.

## Distinctions kept throughout

- **Three support levels (§A.29).** Mathematical (consistent and productive), physical (independently motivated, or a plausible mechanism) and empirical (observation, including observed confirmation of distinctive predictions). Producing quantum kinematics is not physical justification; an independent prediction is not empirical confirmation; mathematical consistency is not physical justification.
- **Order of work (owner, #914 c.7278823197).** Physical meaning, then physical motivation, then mathematical formulation, then derivation, then independent testing, then assumption reduction. Each candidate is stated physically before its mathematical representation, and its motivation is scored before any selection argument is read.
- **Selection is operational.** A principle selects the kinematics of the observer's operational theory. OI-AOP-1's node 0 (a Beltrametti–Bugajski classical model reproducing single-system quantum statistics exactly) shows that quantum operational kinematics is compatible with a classical ontic model. No finding here is a finding about ontology.
- **Representation is not selection.** A structure present only in a representation the observer may construct above the induced law (Arc D's padding theorem, PROGRAMME §3.12) is REPRESENTED-ONLY, not selected (guard G-REP, §4).

***

## 1. The target (fixed)

Quantum kinematics is split into four features. Each is stated in the vocabulary of generalized probabilistic theories (GPTs): normalized states in a finite-dimensional real vector space, effects as affine functionals, reversible transformations as affine automorphisms of the state space, and composites as systems of the same kind. $N$ is the maximal number of perfectly distinguishable states, $K$ the dimension of the unnormalized state space.

| ID | Feature | Quantum value | Countervalues used as controls |
|---|---|---|---|
| KF-C | Field: the elementary state space is the self-adjoint part of a matrix algebra over a field | complex: the qubit is the 3-ball | classical (segment), real (2-ball), quaternionic (5-ball), non-Jordan bodies (square) |
| KF-T | Composition: composite dimension and local tomography | $K_{AB}=K_AK_B$, with the composite state space strictly between the minimal and maximal tensor products | real QM ($K_{AB}>K_AK_B$), boxworld (maximal tensor product), classical (minimal) |
| KF-R | Continuous reversible transformations, transitive on pure states, for elementary systems and composites | holds | classical and boxworld fail |
| KF-D | Dimension relations | $K=N^2$; Bloch-ball dimension 3 | $K=N$ (classical), $K=N(N+1)/2$ (real), $K=N(2N-1)$ (quaternionic) |

The Born exponent, the measurement postulates and the probability law are not targets. Hilbert space, complex amplitudes and the trace rule occur only in the definitions of the control theories of §5 (tagged "comparator").

## 2. OI's setting and the levels at which a feature can be selected

**Framework premises (FP).** The GPT framework carries premises of its own. Each is read for its OI status at execution and enters every selection as a named premise:

- FP-1 convexity: mixing preparations by an independent random choice gives the convex combination of statistics;
- FP-2 finite dimension of each system's state space;
- FP-3 composition: two systems form a system of the same theory, with product preparations and product effects;
- FP-4 no-restriction: every mathematically valid effect is physically available;
- FP-5 causality: later choices do not affect earlier statistics.

Two readings at `D` are recorded in EVIDENCE §3 and not decided here: FP-2 holds at every fixed finite interface (Lemma 1, Main:48), while whether a completion beyond a fixed carrier retains finite dimension is open (Main:364); FP-4 is not supplied (Main:574 imposes no such rule). FP-4 is a known mathematically convenient premise (Masanes–Müller's "all measurements allowed"; OI-AOP-1's control A-3).

**Levels (Λ).** Every selection claim names its level. A result at one level is not reported at another.

- **Λ-F, fixed finite interface.** The induced operational theory of a fixed accessible interface with finite menus. Every finite table of statistics has a finite classical realization (Main:558 equivalence; Main:570 classical-dimension proposition and its remark), so at Λ-F no feature of the continuum quantum theory can be selected exactly. A selection claim for KF-C, KF-R or KF-D at Λ-F is a failed control (K-FIN, §5).
- **Λ-C, completion.** The operational theory obtained as a closure or limit over finite stages (#914 row 18). This is the level at which KF-C, KF-R and KF-D can be selected. Every Λ-C selection states the completion it uses and whether that completion retains finite dimension.
- **Λ-L, observer lift.** A representation the observer may construct above the induced law: the fixed-basis unitary representation $Q_{\rm fb}$, the wave-operator lift (row 12, L3), or a complex structure on a real lift (COMPLEX-CARRIER-1). A feature found only at Λ-L is REPRESENTED-ONLY.
- **Λ-S, substratum posit.** A Layer-0 addition. A principle that can act only here is POSIT-NEEDED (§7).

Feature targets: KF-C, KF-R and KF-D at Λ-C; KF-T at Λ-C for composite interfaces of two disjoint visible regions (Main:664), with site factorization taken as given.

**OI facts entering every selection** (read at `D`, each with its layer; EVIDENCE §2):
- O-1: finite visible capacity per interface (Lemma 1, Main:48).
- O-2: the finite-horizon equivalence $S\iff D\iff Q_{\rm fb}$ and universal classical realizability of finite tables (Main:558; kernel `finite_horizon_equivalence`).
- O-3: the classical-dimension obstruction (Main:570).
- O-4: the stated access generates `permTheory`, with no quarter phase and no dense control (`permTheory_phase_ceiling`, `permTheory_dense_ceiling`; #914 rows 8, 9); full reversible control is not supplied by the substratum's stated interventions (`substratumGen_not_control`).
- O-5: the five-condition characterization within complex matrix kinematics taken as given (`exactAll_iff_physical_general`, `five_way_minimality`, `oi_alone_not_qm`), and the coherent-completion classification up to unitary gauge and one global transpose (`sameData_unitary_or_transpose`).
- O-6: kinematic locality (graph causal cones), which does not by itself give local tomography (Main:220, :664).
- O-7: reversible dilation of every finite law and the canonical predictive quotient, a substratum-level existence ingredient toward purification and not the operational axiom (Main:634–636).
- O-8: the adopted Bell branch, ontic parameter dependence with operational no-signalling (Main:420, :574).
- O-9: the K chain's conditional results: a boundary-transitive body is a ball (TRB-1); a composite interface with local tomography as its one premise field (COMP-1); a native gate on two identical balls gives $d\in\{1,3\}$, and $d=3$ when entangling (`dim_of_nativeGate`, `three_of_nativeGate`; relative form `three_of_nativeGateOf`), with every premise unsourced (#914 row 4, status C).

## 3. Candidate principles (closed list; physical statement first)

The list is fixed at plan acceptance. A further principle found during execution is recorded as a lead and does not change the outcome. For each candidate the table gives: the physical statement; its usual mathematical representation; the features it bears on; the OI reading to be checked (§4 Q4); and the source.

| ID | Physical statement | Mathematical representation | Features | OI reading to check | Source |
|---|---|---|---|---|---|
| PK-LOC | The state of a composite is fixed by the joint statistics of experiments performed separately on its parts | local tomography, $K_{AB}=K_AK_B$ | KF-T, KF-C | O-6; #914 row 5 open; COMP-1 takes it as a premise | Hardy 2001; Barrett 2007; Masanes–Müller 2011 |
| PK-CONT | Physical change is continuous and loses no information: any pure state can be turned into any other by a continuous path of reversible operations | continuous transitive reversible group on pure states | KF-R, KF-D | O-4; #914 rows 6, 8, 9; REV (Main:738 item (iii)) | Hardy 2001 (axiom 5); Masanes–Müller 2011 |
| PK-PUR | Irreversibility is ignorance of an environment: every mixed state is the marginal of a pure state of a larger system, unique up to reversible operations on the environment | purification | KF-T, KF-R | O-7 (existence ingredient; uniqueness open) | Chiribella et al. 2011 |
| PK-INFO | An elementary system carries bounded information: one binary alternative, with information about complementary alternatives not jointly maximal | information unit / one-bit elementary system | KF-D, KF-C | O-1; E3 not read (§9) | Brukner–Zeilinger; Dakić–Brukner 2009; Masanes et al. 2013; Höhn 2017 |
| PK-SUBS | A system restricted to fewer distinguishable alternatives behaves as a system with that many alternatives | subspace axiom / equivalence of subspaces | KF-D | none located; read at execution | Hardy 2001 (axiom 3); Masanes–Müller 2011 |
| PK-ENT | Systems interact reversibly, and interaction can produce correlations not reducible to ignorance about each part | existence of an entangling reversible gate | KF-C, KF-D | (C1) native (Main:74); O-9 premise `NativeGate` unsourced | Dakić–Brukner 2009; Masanes–Müller 2011; DIM-1 |
| PK-BIT | Reversible computation is universal on bits: any pair of perfectly distinguishable pure states can be reversibly mapped to any other such pair | bit symmetry (implying self-duality under further conditions) | KF-C, KF-D | substratum is a reversible update; induced reversible group O-4 | Müller–Ududec 2012; Barnum–Wilce |
| PK-SPACE | Directions in physical space can be encoded in an elementary system, and the rotations of space act on it reversibly | rotation group of space acting transitively on the elementary pure states | KF-D, KF-C | spatial isotropy E4 (Main:738 item (vi)); cubic lattice (item (x)) | Müller–Masanes 2013 |
| PK-REL | Relativity of simultaneity holds for the arms of an interferometer | Lorentz action on the interferometric state space | KF-C, KF-D | OG-1 Lorentz test (`lorentz_of_available`) is a cone inequality and is not this principle; read at execution | Garner, Müller and Dahlsten 2017 |
| PK-NET | Independently prepared, causally separated sources produce uncorrelated systems, described by the theory's product rule | source independence in networks | KF-C, KF-T | O-8; preparation independence (OI-AOP-1 M-PI, provenance) | Renou et al. 2021; Chen et al. 2022; Li et al. 2022 |
| PK-SYM | A linear reversible dynamics that conserves a positive energy fixes a unique compatible notion of phase | unique complex structure commuting with the dynamics and tamed by the symplectic form | KF-C | COMPLEX-CARRIER-1 (on `main`, preserved, unverified; conditional on linearity, positivity, the bridge premise H-PF; owner: not to be promoted to an unconditional derivation) | COMPLEX-CARRIER-1 REPORT-r2; Stueckelberg 1960 |

**Vocabulary guard.** A candidate's physical statement uses no Hilbert space, complex amplitude, density operator, unitary, trace rule or tensor product of Hilbert spaces. Words with a GPT-generic meaning ("entangling", "pure", "reversible") are read in that meaning only. A candidate whose statement cannot be read without quantum vocabulary fails I-1 (§4).

## 4. Per-candidate questions and scoring (fixed before any candidate is scored)

For each candidate the REPORT answers Q0–Q5, in that order, each with its support layer (kernel at `D`; paper on `main` with its record's status; published theorem; paper derivation here; conjecture) and its Λ tag.

**Q0 Physical meaning.** The property of reality the candidate describes, stated without its mathematical representation, as in §3.

**Q1 Independence (scored before Q2–Q4 are read).** Adapted from BSM-2's test (provenance):
- I-1: the motivation names no target as a reason: complex numbers, tensor products, Hilbert space, unitarity, quantum statistics, interference, Born weights, or reproduction of quantum mechanics.
- I-2: its content is stated in a source on `main`, or in literature whose claim is not about OI's targets, with a location; or it is a physical property statable without reference to the selection outcome.
- I-3: its content is the one fixed in §3, before any selection result is read.
- I-4: it does not fix a feature's value by reference to which value yields quantum mechanics.
- I-5: it does not rest on mathematical naturalness, simplicity or symmetry for their own sake. Simplicity axioms of the kind of Hardy's axiom 2 fail I-5.
- I-6: it is not stated by its own source as equivalent to the postulate it motivates (inherited from OI-AOP-1 A-5; re-read from the source text).

Score, first that applies: **NOT-INDEPENDENT** (fails any of I-1 to I-6); **NOT-SELECTING** (Q2 is SEL-NONE on every feature); **INDEPENDENT-UNLINKED** (independent and selecting, with no derivation in OI variables); **LINKED** (independent and selecting, with a derivation in OI variables on `main`, or produced in this unit and reviewed).

**Q2 Selection.** On each feature, at its target level, what class does the candidate select, alone and with co-premises?
- **SEL-Q:** the feature takes its quantum value and no countervalue of §1.
- **SEL-W(X):** a class X strictly containing the quantum value and excluding at least one countervalue; X is named.
- **SEL-NONE:** no countervalue is excluded.
- **SEL-NOTQ:** the quantum value is excluded.
- **UNDETERMINED:** a located argument is not checked within the bound of §9.

Co-premise accounting: a selection that uses a published theorem lists every premise of that theorem. Each premise is a candidate of §3, a framework premise FP-1 to FP-5, or an OI fact O-1 to O-9; anything else is a co-premise outside the list, named, and the selection is reported as "SEL-Q modulo X" and does not count as SEL-Q in §6. Mathematical naturalness is not a co-premise.

**Q3 Physical level.** Per candidate: **SUPPORTED** iff Q1 is LINKED and states a mechanism; **PROVISIONAL** iff Q1 is INDEPENDENT-UNLINKED; **ABSENT** otherwise. The absence of a derivation after the bounded search of §9 is ABSENT, not UNDETERMINED (this answers OI-AOP-1's lead L3); UNDETERMINED is reserved for a located derivation not yet checked. A physical level is never raised by a mathematical result.

**Q3e Empirical level.** **OBSERVED** iff an observation confirms a prediction of the candidate that distinguishes it from at least one countervalue theory, and the observation's analysis does not assume the quantum value of the feature in question; **CONSISTENT** iff observations agree with it and no distinctive confirmation is cited; **OPEN** otherwise. A confirmation whose analysis is stated within Hilbert-space quantum theory (for example real versus complex Hilbert-space QM) is OBSERVED only relative to that comparison, and the REPORT states the comparison class.

**Q4 OI supply.** Read from records on `main`:
- **NATIVE-K:** a kernel theorem at `D` gives the principle for OI's induced theory at its level.
- **NATIVE-P:** a paper proof on `main`, with its review standing stated.
- **NATIVE-COND:** as either, conditional on a named hypothesis, carried into the conclusion.
- **REC-UNVERIFIED:** supported only by a record on `main` whose verification is incomplete (§A.46 item 4); not usable as an established premise (§A.46 item 7).
- **NOT-SUPPLIED:** a record on `main` shows the present architecture fails it (for example O-4).
- **OPEN:** not placed.
- **POSIT-NEEDED:** it could hold only by a Layer-0 or interface addition (§7).

**Q5 Level check.** For any SEL-Q or SEL-W, the level at which the selection holds: Λ-C, or Λ-L only (then **G-REP**: the feature is REPRESENTED-ONLY for OI), or Λ-F (then K-FIN fails, §5).

**Pressure test (§A.31).** Every favourable branch (Q1 INDEPENDENT, Q3 SUPPORTED, Q4 NATIVE-*, or Q2 SEL-Q) is pressure-tested before it is accepted:
1. its motivation is re-read for an imported target or quantum vocabulary;
2. the cited theorem is re-read for unlisted co-premises (FP-4 especially);
3. the level is re-checked: finite stage versus completion (O-3), completion versus lift (G-REP);
4. a native reading is checked against O-4: a principle that needs dense reversible control is NOT-SUPPLIED for the present access whatever the substratum's reversibility;
5. a native reading resting on COMPLEX-CARRIER-1 or another unverified record is at most REC-UNVERIFIED, and is not promoted to an unconditional derivation from the substratum (owner, #1169 c.7187418279);
6. for composite features, the result is checked for dependence on the composition rule (OI-AOP-1's R-PROD/R-FREE finding, provenance), and on O-8;
7. a principle satisfied by node 0's classical member on the continuum menu is recorded as not bearing on the classical/quantum ontic question (Distinctions).

## 5. Controls (answers known independently of this unit; evaluated and recorded before any candidate is scored)

**Theory controls.** For each principle, the satisfaction cells marked here are fixed from the literature (EVIDENCE §5; each record to be confirmed at execution). Cells not marked are read at execution and are not controls. A marked cell that the confirmed source contradicts is a failed control: the verdict for every candidate using that cell is void, and rule 1 of §6 fires. A marked cell is never re-fitted.

| Principle | Classical | Boxworld | Real QM | Complex QM | Quaternionic QM | Spekkens toy |
|---|---|---|---|---|---|---|
| PK-LOC | SAT | SAT | FAIL | SAT | FAIL | — |
| PK-CONT | FAIL | FAIL | SAT | SAT | SAT (single system) | FAIL |
| PK-PUR | FAIL | FAIL | SAT | SAT | — | SAT |
| PK-ENT | FAIL | FAIL | SAT | SAT | — | — |
| PK-NET | — | — | FAIL | SAT | — | — |
| PK-REL | — | — | FAIL | SAT | SAT | — |

Known joint answers, also controls:
- **K-MM.** Finiteness, PK-LOC, PK-SUBS, PK-CONT and FP-4 select finite-dimensional complex QM (Masanes–Müller 2011). Hardy 2001's five axioms select it with his simplicity axiom; without continuity, classical probability (Hardy, as recorded in OI-AOP-1 EVIDENCE §5).
- **K-DIM (kernel).** On DIM-1's carrier, the $d=3$ gate satisfies every hypothesis, and the classical gate of two intervals satisfies every hypothesis except the entangling clause (`three_of_nativeGate`, `not_entangling_one`).
- **K-BALL (kernel).** A compact convex body boundary-transitive under body-preserving affine automorphisms is an ellipsoid (TRB-1).
- **K-FIN (Main:570).** No fixed finite carrier reproduces even a qubit's continuum theory exactly; any SEL-Q claimed at Λ-F fails this control.
- **K-REP (padding theorem, PROGRAMME §3.12).** A structure exhibited by padding a representation is present in a representation of every representable family; any SEL-Q resting on Λ-L presence alone fails this control.
- **K-SYM (on `main`, paper, unverified).** COMPLEX-CARRIER-1: on the torus, a complex structure commuting with the update and tamed by the symplectic form exists iff the energy is positive definite, and is then unique; at the null point $\alpha=1/d$ it fails. Used as a reading control for PK-SYM's mathematical cell only.

**Independence controls.**
- **X-TGT** "The kinematics is the one that reproduces the observed interference statistics": must score NOT-INDEPENDENT (I-1).
- **X-HIL** "States are rays of a complex Hilbert space": must fail the vocabulary guard and score NOT-INDEPENDENT.
- **X-EQ** CDP's motivating sentence for purification (frozen in OI-AOP-1's A-5 from arXiv:1011.6451v3): must score NOT-INDEPENDENT through I-6, matching OI-AOP-1's reading. A different reading is a failed control.
- **X-SIMP** Hardy's simplicity axiom ("$K$ takes the minimum value consistent with the other axioms"): must score NOT-INDEPENDENT through I-5.
- **J-MIX (positive calibration)** "A preparation chosen by an independent random device yields the corresponding mixture of statistics" (FP-1): must score Q1 INDEPENDENT-UNLINKED or better (observation of relative frequencies supports it whatever theory explains them) and Q2 SEL-NONE on every feature, so its Q1 score is NOT-SELECTING. It shows that the test can be passed and that passing is not credited as selection. If it cannot pass I-1 to I-6, the test is defective and the unit stops.

Each control's REPORT row carries the known answer, the obtained answer and PASS/FAIL. A control whose answer can only be reproduced by restating it is vacuous and recorded as failed.

## 6. Outcomes (first match, fixed in advance)

A **set** $\Sigma$ is a set of candidates. It *selects QM kinematics* iff, together with FP premises and OI facts O-1 to O-9 (each named with its status), it gives SEL-Q on all four features at Λ-C, with no co-premise outside the list.

1. **INCONCLUSIVE at a control.** Any control of §5 fails or is vacuous. No candidate verdict is printed.
2. **QM-SELECTED-JUSTIFIED.** Some $\Sigma$ selects QM kinematics and every member has Q1 LINKED or INDEPENDENT-UNLINKED with Q3 SUPPORTED. The outcome line states, for each member, its Q4 supply. Sub-labels: **NATIVE** if every member and every FP premise used is NATIVE-K, NATIVE-P or NATIVE-COND (conditions named); otherwise **POSIT-NEEDED**, with each such member returned to the owner as a §7 dossier and nothing adopted. Reading: "a physically justified principle set selects QM kinematics in OI" holds only under NATIVE.
3. **QM-SELECTED-PROVISIONAL.** Rule 2 fails, and some $\Sigma$ selects QM kinematics with every member independent and at least PROVISIONAL. The members at PROVISIONAL are named; the outcome is a selection by provisionally motivated principles, not a justified selection.
4. **WIDER-CLASS-ONLY.** No $\Sigma$ of independent candidates selects QM kinematics, and the joint selection of all independent candidates at PROVISIONAL or better is SEL-W on some feature. The REPORT names the class selected per feature and the countervalue theories it still contains.
5. **NO-JUSTIFIED-PRINCIPLE.** Every candidate is NOT-INDEPENDENT, NOT-SELECTING or at physical level ABSENT.
6. **INCONCLUSIVE.** Otherwise. The REPORT names the first candidate, in the order of §8, whose UNDETERMINED answer could move the outcome to an earlier rule, and the step at which it stopped.

**Undetermined answers.** Rules 4 and 5 fire only if no UNDETERMINED answer, resolved favourably, could yield an earlier rule. Otherwise rule 6 fires.

**Informative outputs, always reported:**
- the per-candidate table (Q0–Q5);
- the justified closure: the class selected per feature by all candidates at SUPPORTED together, even when it is not QM;
- the native closure: the same for candidates with Q4 NATIVE-*;
- the gap list: for each feature, the weakest link between the justified closure and the quantum value.

**Expected outcome.** Not known. Disclosed in advance: the literature already fixes many Q2 cells (K-MM, the table of §5), so the selection column carries little new content; the open parts are Q1, Q3 and Q4. O-4 makes NOT-SUPPLIED the likely Q4 for PK-CONT under the present access, and PK-SYM's supply is at most REC-UNVERIFIED and Λ-L unless the bridge premise H-PF is met. This statement does not enter the rule.

## 7. §A.29 dossier for any POSIT-NEEDED candidate (fixed now; adopts nothing)

The owner's record requires each proposed posit to carry independent physical motivation, preservation of established results, independent predictions and rejection criteria. For each candidate whose Q4 is POSIT-NEEDED and whose Q3 is PROVISIONAL or SUPPORTED, the REPORT writes one dossier:

1. **Physical property** (Q0) and the level Λ-S or interface at which it would enter.
2. **Independent motivation** (Q1, Q3, Q3e as scored).
3. **Results preserved, named in advance as controls.** No dossier statement may contradict: O-2 and O-3; the five-condition characterization and its independence (O-5); `permTheory_phase_ceiling`, `permTheory_dense_ceiling`, `frozen_sourcing_verdict` and Route B for the present access (a candidate posit must name the premise it changes); `c4r_implies_pIndivisible`; the K-chain kernel theorems as conditional results; the canonical predictive quotient (Main:634); BSM-1 label (ii) (not touched); OI-AOP-1's node 0 and classes (provenance, P-AOP1). A contradiction is a failed control for that dossier.
4. **Independent prediction or postdiction** beyond the kinematics it was chosen to select, with what would count as its failure. A candidate whose only consequence is the target feature has none, and the dossier says so.
5. **Rejection criteria.** The candidate is rejected if: it fails I-1 to I-6 on re-reading; it can be adjusted to fit any kinematics (a free parameter selecting the ball dimension, the field or the composite cone); it contradicts a preserved result; or its prediction fails.

A dossier is a report to the owner. It is not a proposal for adoption and starts no work (§A.50 item 6).

## 8. Method and order (depth-first, §A.12 and §A.31)

**Productivity test (fixed).** The unit is a gem iff, for at least one candidate, it yields a Q1, Q3 or Q4 classification strictly stronger than the restatement in EVIDENCE §4, and that classification constrains a #914 row (4–9, 12, 16, 18) or exposes a hidden assumption. Otherwise it is coherence-only and propagates nothing.

**Order.**
0. Controls of §5, recorded before any candidate.
1. **PK-CONT**, then **PK-LOC**: the two principles on which every reconstruction cited depends, and on which O-4 and O-6 bear directly.
2. **PK-ENT** and **PK-SPACE**: the routes to the Bloch-ball dimension 3, with DIM-1 as the kernel anchor.
3. **PK-SYM**, then **PK-NET**, then **PK-REL**: the routes to the complex field.
4. **PK-PUR**, **PK-BIT**, **PK-INFO**, **PK-SUBS**.
5. Sets: the smallest sets of independent candidates whose joint selection is SEL-Q on all four features, built only from cells recorded in steps 1–4.

For each candidate: the literature check against EVIDENCE §5, plus at most one further confirmed source; a trace of each OI-side reading to its record on `main` (§A.19), with layer and conditions; Q0–Q5; the pressure test where it applies; a §A.42 item 8 entry for every reference.

## 9. Stop conditions

- No recorded owner execution approval with writer and lane, or no independent acceptance of this exact plan: nothing in §§4–8 starts.
- A control fails or is vacuous: stop and report rule 1.
- J-MIX cannot pass the independence test: stop; the test is defective.
- A step would adopt a candidate, or need a new physical premise or a Layer-0 revision to continue: stop for that candidate, write its §7 dossier if Q3 permits, continue with the others.
- A step would need a reading of E3 (for example, PK-INFO read as a count of a physical region): mark it "E3 open input; decision N", choose no reading, and record the answer as UNDETERMINED at "E3".
- A step would need computation beyond hand-checkable algebra, a Lean build or a new tool: stop, record it as needing separate authorization.
- A verdict is found to rest on P-AOP1, or OI-AOP-1's result is withdrawn or changed: stop and report (EVIDENCE §1).
- Another writer is active on the unit's files, or the owner's execution cap would be exceeded: stop.
- A provenance anomaly: sweep, then halt (§A.26).
- **Bound.** One REPORT. A candidate whose literature check cannot be completed from EVIDENCE §5 plus one further confirmed source is answered at "literature": ABSENT for Q3 if no derivation was located, UNDETERMINED for Q2 if a located argument was not checked.

## 10. Invariant → checkpoint table (§A.41)

| # | Invariant | Checkpoint |
|---|---|---|
| I1 | Only the unit's files change | `git diff --name-only $(git merge-base main HEAD) HEAD` lists only paths under the unit directory; the reviewer re-runs it at the exact head |
| I2 | No manuscript, Lean, tool or workflow change | same diff |
| I3 | Plan frozen before scoring | REPORT cites the accepted PLAN commit and blob; the blob is unchanged at the REPORT head, and the acceptance precedes the first REPORT commit |
| I4 | No premise adopted | REPORT's premise ledger lists every premise with its source and status; no entry is marked adopted; every dossier says "not proposed for adoption" |
| I5 | Controls before verdicts | the control table precedes every candidate row, with known answer, obtained answer and PASS/FAIL; on a FAIL no candidate verdict is printed |
| I6 | Independence scored before selection | each candidate row shows Q1 before Q2–Q4 and cites §3's fixed statement; the reviewer checks that no Q1 reason cites a Q2 result |
| I7 | Quantum vocabulary only in comparators | each use of Hilbert space, amplitudes, unitaries or the trace rule is tagged "comparator" or belongs to a control theory; none is a premise of a Q1, Q3 or Q4 answer |
| I8 | Levels kept apart | every SEL-Q and SEL-W carries its Λ tag; the reviewer checks K-FIN and G-REP on each |
| I9 | Co-premises listed | each selection lists the premises of the theorem it uses; any outside the list is named and the cell is "modulo" |
| I10 | Off-`main` references traced | a §A.42 item 8 table covers every commit, branch, PR, Issue and comment cited; the reviewer checks it against a grep for 40-hex ids, `#[0-9]+` and URLs |
| I11 | Closed list and source bound | the candidate set equals §3's; each row lists at most one source beyond EVIDENCE §5, with a confirmed record |
| I12 | Outcome generated by rule | the reviewer re-derives each Q1 score, physical level and the outcome from §§4 and 6 |
| I13 | P-AOP1 never support | every OI-AOP-1 reference is classed provenance or named-conditional in the trace table; no verdict cites it as support |
| I14 | No computation | the diff adds no script or data file; every number has a hand derivation or a cited source |

## 11. Deliverables and review sequence

1. Independent non-author review of this PLAN and EVIDENCE at their exact commit on the guiding draft PR; revisions before acceptance; no change after acceptance.
2. A recorded owner execution approval naming the writer and lane.
3. REPORT.md: the control table; one row per candidate (Q0–Q5, pressure test, Λ tags); the sets of step 5; the outcome under §6; the informative outputs; dossiers under §7 where they apply; a premise ledger; the §A.42 item 8 table; leads.
4. Independent non-author review of the REPORT at its exact commit.
5. Any landing on `main` is a separate owner decision (§A.45 rule 7; §A.46 item 8).

## 12. What this plan and its execution do not establish

- A derivation of complex matrix kinematics from OI, or that any candidate holds in nature except where an observation is cited.
- The adoption, or a proposal for adoption, of any candidate; a §7 dossier is a report.
- That a selection at Λ-L is a selection by OI.
- Any statement about ontology, including whether quantum kinematics needs a nonclassical ontic model.
- An impossibility result beyond the closed list, the GPT framework premises as stated and OI's records at `D`. NO-JUSTIFIED-PRINCIPLE is not a no-go.
- Anything about the Born exponent, the probability law, site factorization or linearity A5.
- Any reading of E3.
- Any change of correctness (§A.23), authorization, priority or manuscript.

The §A.42 item 8 trace of this plan's references is EVIDENCE §6.
