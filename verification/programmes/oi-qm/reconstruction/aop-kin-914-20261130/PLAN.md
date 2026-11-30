# AOP-KIN under #914: physical principles selecting quantum kinematics without presupposing Hilbert space (plan)

## Status

- **Revision.** rev1. It revises rev0 at `a2e386c4`, reviewed REVISE (B1–B9, trim, nits N1–N8). The change list is on the guiding draft PR.
- **Authorization of this plan.** Planning only. Record: [#914 c.7282543616](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7282543616), posted 2026-11-30T15:10:01Z, quoting the owner (`amaybaum`, coordinating session, 2026-11-30T15:08:10Z) verbatim:
  - "AOP-KIN | Investigate physical principles selecting quantum kinematics without presupposing Hilbert space."
  - "Every proposed physical posit must satisfy the amended §A.29 requirements, including independent physical motivation, preservation of established results, independent predictions and rejection criteria."
  - "Planning is explicitly authorized for all five new investigations. Execution and premise adoption require separate approval."

  The record names the accountable Issue (#914) and the writer ("Writer for all: Claude").
- **What executing it would need** (§A.45 rule 3): a separate recorded owner execution approval naming the execution writer and a free lane under the owner's execution cap; independent non-author acceptance of this exact committed plan; no conflicting writer on the unit's files. Until all hold, nothing in §§4–8 starts.
- **Files and branch.** `verification/programmes/oi-qm/reconstruction/aop-kin-914-20261130/` (PLAN.md, EVIDENCE.md, later REPORT.md), on `research/aop-kin-914-20261130`, branched from the drafting snapshot `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. The guiding draft PR linked to #914 is opened by the coordinating session (§A.43). The directory is the OI ↔ QM reconstruction track's programme directory, beside BSM-1, LAW-LIFT and the K-chain rounds (§A.36).
- **Evidence.** EVIDENCE.md (same directory). `Main:n` is a line of `papers/Main.md` at `D`; kernel identifiers are cited by name at `D` and not rebuilt.
- **Register.** No physical premise is adopted, proposed for adoption or used as a premise of a result. Every principle and co-premise below is under test (§A.29, "Introduce, then challenge"). A principle that OI does not supply is reported with a §A.29 dossier (§7); nothing is adopted.

## Goal link (§A.47)

- **Item served.** #914 (Foundational), endpoint F2's extension clause ("a principle stated in OI's own terms that sources the nonclassical operations, valid measurements and compatible transformations"), and the open kinematics clause of Main's characterization (Main:364, :574: complex matrix kinematics "taken as given", "a derivation of that kinematics from operational premises is open"). Rows touched: 4–7 (the K chain's premises), 8–9, 12, 16 and 18. Through #1641 it serves the question OI-AOP-1 left: why incomplete observation should yield quantum structure rather than an arbitrary probabilistic theory.
- **What the work would decide.** For each principle and co-premise on a closed list: its independence from the target, its physical and empirical levels (§A.29), what kinematic class it selects alone and jointly inside OI's setting, at what mathematical level, and whether OI's interface supplies it from records on `main`; then the first-match outcome of §6. The link names no expected outcome and is not revised once results are in.

## Scope and boundaries

- **Excluded actions.** No change to `papers/`, `book/`, Lean modules, the census registry, tools or workflows. No CI dispatch, merge, Issue creation or board mutation. No computation beyond hand-checkable algebra; no Lean build; no script.
- **Not duplicated.** OI-AOP-1 (#1641, PR #1665) asked which condition separates quantum non-additivity from classical incomplete access. AOP-KIN asks which physically motivated principle selects quantum kinematics among probabilistic theories, and whether OI supplies it. Its noncontextuality-family conditions (M-GNC, C-D1, M-KS, M-LG) are classicality criteria, not kinematic selectors, and stay out. OI-AOP-1 classed C-E, C-F and C-D2 without reaching their justification; AOP-KIN scores the justification of the corresponding principles.
- **Neighbouring units.**
  - FACT-PHYS (site factorization, Main:738 item (viii)). FP-3 and PK-LOC read (viii) at its stated status. A FACT-PHYS result on `main` before the REPORT is read into their Q4 answers; otherwise each such Q4 answer carries "relative to (viii) at its stated status", and a later FACT-PHYS result is a reason to re-read them, not a change of this unit's outcome.
  - A5-PHYS (linearity, item (vii)). FP-1 makes operational transformations affine on the state space; this is an operational consequence of mixing and is not substratum linearity A5. PK-SYM's mathematics uses A5 and carries it as a condition.
  - BSM-1/BSM-2 (the probability law; the Born exponent, #914 row 1e): not addressed.
  - Nothing is written to those units' branches or files.
- **Native status** is read from records on `main` at `D`. No native construction is attempted.

## Distinctions kept throughout

- **Three support levels (§A.29).** Mathematical (consistent and productive), physical (independently motivated, or a plausible mechanism) and empirical (observation, including observed confirmation of distinctive predictions). Producing quantum kinematics is not physical justification; an independent prediction is not empirical confirmation; mathematical consistency is not physical justification. Q2 carries the mathematical level, Q3 the physical, Q3e the empirical; none is inferred from another.
- **Order of work (owner, #914 c.7278823197).** Physical meaning, physical motivation, mathematical formulation, derivation, independent testing, assumption reduction. Each principle's statement, motivation and source are frozen in §3 before any selection result is read.
- **Selection is operational.** A principle selects the kinematics of the observer's operational theory. A classical ontic model can reproduce quantum operational statistics exactly (Beltrametti–Bugajski, read through Harrigan and Spekkens 2010). No finding here is a finding about ontology.
- **Representation is not selection.** A structure present only in a representation above the induced law is REPRESENTED-ONLY (Q5).

***

## 1. The target (fixed)

Quantum kinematics is split into four features, stated in the vocabulary of generalized probabilistic theories (GPTs): normalized states in a finite-dimensional real vector space, effects as affine functionals, reversible transformations as affine automorphisms of the state space, composites as systems of the same kind. $N$ is the maximal number of perfectly distinguishable states, $K$ the dimension of the unnormalized state space.

| ID | Feature | Quantum value | Countervalues used as controls |
|---|---|---|---|
| KF-C | Field: the elementary state space is the state space of a matrix algebra over a field | complex: the qubit is the 3-ball | classical (segment); real (2-ball); quaternionic (5-ball); other $d$-balls (spin factors, e.g. $d=4$); polytopes (square) |
| KF-T | Composition: composite dimension and local tomography | $K_{AB}=K_AK_B$, composite state space strictly between the minimal and maximal tensor products | real QM ($K_{AB}>K_AK_B$); boxworld (maximal); classical (minimal) |
| KF-R | Continuous reversible transformations, transitive on pure states, for elementary systems and composites | holds | classical and boxworld fail |
| KF-D | Dimension relations, in two parts: (a) $K=N^2$; (b) Bloch-ball dimension 3 | both hold | $K=N$ (classical), $N(N+1)/2$ (real), $N(2N-1)$ (quaternionic); ball dimension $\ne3$ |

The Born exponent, the measurement postulates and the probability law are not targets. Hilbert space, complex amplitudes and the trace rule occur only in the definitions of the control theories of §5 (tagged "comparator").

## 2. OI's setting and the levels at which a feature can be selected

**Levels (Λ).** Every selection claim names its level; a result at one level is not reported at another.

- **Λ-F, fixed finite interface.** The induced operational theory of a fixed accessible interface with a finite set of preparations. Under FP-1 its state space is the convex hull of finitely many points, a polytope, and the affine automorphisms of a polytope permute its vertices, so they form a finite group. Hence at Λ-F the elementary state space is not a ball of dimension $\ge2$ and no continuous transitive reversible group exists: KF-C, KF-R and KF-D(b) cannot hold. KF-T and KF-D(a) can hold at Λ-F, and a polytope theory can be nonclassical (the gbit square). This is distinct from Main:570, which is an ontic nonnegative-rank obstruction for a fixed finite carrier (O-3).
- **Λ-C, completion.** The operational theory obtained as a closure or limit over finite stages (#914 row 18). The target level for all four features. Every Λ-C selection states the completion used and whether it retains finite dimension (FP-2).
- **Λ-L, observer lift.** A representation the observer may construct above the induced law: $Q_{\rm fb}$, the wave-operator lift (row 12, L3), or a complex structure on a real lift (COMPLEX-CARRIER-1).
- **Λ-S, substratum posit.** A Layer-0 addition.

The native lattice symmetry is finite (the cubic group, values in $\mathbb Z/q$; Main:738 item (x)), so any principle needing a continuous group (PK-CONT, PK-SPACE) can act only at Λ-C or Λ-S.

**OI facts entering every selection** (read at `D`; EVIDENCE §2): O-1 finite visible capacity per interface; O-2 the finite-horizon equivalence $S\iff D\iff Q_{\rm fb}$; O-3 the ontic classical-dimension obstruction; O-4 the `permTheory` ceilings (no quarter phase, no dense control) and `substratumGen_not_control`; O-5 the five-condition characterization within complex matrix kinematics taken as given, and the coherent-completion classification up to unitary gauge and one global transpose; O-6 kinematic locality without local tomography; O-7 the canonical predictive quotient as a substratum existence ingredient toward purification; O-8 the Bell branch with ontic parameter dependence; O-9 the K chain's conditional kernel results.

## 3. Principles (closed list) and the co-premise register

**Candidates.** Each row freezes the physical statement, the motivation and its source, and the mathematical representation. I-3 (§4) is checked against the frozen motivation column; a REPORT motivation that differs from it fails I-3.

| ID | Physical statement | Frozen motivation and source | Mathematical representation | Features | OI reading to check |
|---|---|---|---|---|---|
| PK-LOC | The state of a composite is fixed by the joint statistics of experiments performed separately on its parts | Experiments on separated parts with correlated records suffice to characterize the whole (Hardy 2001, axiom 4 and its discussion; Barrett 2007) | local tomography, $K_{AB}=K_AK_B$ | KF-T, KF-C | O-6; #914 row 5 open; COMP-1 takes it as a premise field |
| PK-CONT | Physical change is continuous and loses no information: any pure state can be turned into any other by a continuous path of reversible operations | Continuity of physical evolution in time, and microscopic information conservation (Hardy 2001, axiom 5 and its discussion; Main:738 item (iii), REV) | continuous group of reversible transformations, transitive on pure states | KF-R, KF-C, KF-D | O-4; #914 rows 6, 8, 9; finite native symmetry |
| PK-ENT | Systems interact reversibly, and interaction can produce correlations of a composite pure state that are not a product | Interaction is ubiquitous and microscopically reversible (Main:74, (C1); Main:738 item (iii)); the non-product clause from Dakić and Brukner 2009 | an entangling reversible gate (DIM-1's `Entangling`) | KF-D, KF-C | (C1) native; `NativeGate` unsourced (O-9) |
| PK-SPACE | Directions in physical space can be encoded in an elementary system, and rotations of space act on its pure states reversibly and transitively | Covariance of direction encoding under spatial rotations (Müller and Masanes 2013); spatial isotropy as empirical input (Main:738 item (vi), E4) | a continuous homomorphism from the rotation group of 3-space into the reversible group of the elementary system ($N=2$), transitive on its pure states | KF-D(b), KF-C | E4; cubic native symmetry; Λ-C or Λ-S only |
| PK-SYM | A linear reversible dynamics that conserves a positive energy fixes a unique compatible notion of phase | Energy positivity and a conserved symplectic structure of linear field dynamics (Stueckelberg 1960; COMPLEX-CARRIER-1 REPORT-r2) | unique complex structure commuting with the dynamics and tamed by the symplectic form | KF-C | COMPLEX-CARRIER-1: on `main`, preserved, unverified; conditional on A5, positivity and the bridge premise H-PF; owner: not to be promoted to an unconditional derivation |
| PK-PUR | Every irreversible change of a system is accompanied by information passing into degrees of freedom outside it | Microscopic reversibility with coarse-graining: apparent irreversibility is information moved into unobserved degrees of freedom (Landauer 1961; Bennett 2003; Main:738 item (iii)). Distinct from CDP's sentence frozen as X-EQ. This motivation bears on the existence clause; Q3 is scored separately for the existence clause and the uniqueness clause | purification: every state is the marginal of a pure state of a larger system, unique up to reversible operations on the environment | KF-T, KF-R | O-7: existence ingredient only; uniqueness and purity open |
| PK-REL | Relativity of simultaneity holds for the arms of an interferometer | Special relativity (Garner, Müller and Dahlsten 2017) | Lorentz action on the interferometric state space | KF-C, KF-D(b) | OG-1's `lorentz_of_available` is a cone inequality, not this principle; read at execution |

**Co-premise register.** A joint selection uses premises beyond the candidates. Each premise below that a set $\Sigma$ (§6) uses is scored Q1, Q3, Q3e and Q4 exactly like a candidate (it has no Q2 of its own). Its statement, motivation and source are frozen here.

| ID | Statement | Frozen motivation and source | Note |
|---|---|---|---|
| FP-1 | Mixing by an independent random choice of preparation gives the convex combination of statistics | Relative frequencies of randomized preparations (Hardy 2001, axiom 1) | makes transformations affine |
| FP-2 | Each system's state space is finite-dimensional | Finite capacity of the observer (Main:48) | holds at Λ-F; open at Λ-C (Main:364) |
| FP-3 | Two systems form a system of the same theory, with product preparations and product effects | Independent laboratories can be combined (Barrett 2007) | relative to (viii) |
| FP-4 | Every mathematically valid effect is physically available (no-restriction) | Masanes and Müller 2011, "all measurements allowed"; no physical motivation is stated there beyond generality | mathematically convenient; OI-AOP-1's control A-3; not supplied (Main:574) |
| FP-5 | Later choices do not affect earlier statistics | Causal order of records (Chiribella et al. 2011, causality axiom) | |
| CP-SUBS | A system restricted to fewer distinguishable alternatives behaves as a system with that many | Hardy 2001, axiom 3; Masanes and Müller 2011 | folded from rev0's PK-SUBS |
| CP-BIT | Any pair of perfectly distinguishable pure states can be reversibly mapped to any other such pair | Reversible computation on bits (Müller and Ududec 2012) | folded from rev0's PK-BIT; classical bits satisfy it |
| CP-NOT | An elementary system has a reversible body-preserving involution exchanging two antipodal pure states | DIM-1's `IsNot` | kernel premise |
| CP-FRAME | On the four product corner states the gate acts as the classical controlled-NOT | DIM-1's `NativeGate.frame` | kernel premise |
| CP-RELC | The gate's control relation with the NOT (`relC`) | DIM-1's `NativeGate.relC`; RELC-SELECT-1 drops `relT` | kernel premise |

**Vocabulary guard.** A statement or motivation uses no Hilbert space, complex amplitude, density operator, unitary, trace rule or tensor product of Hilbert spaces. "Entangling", "pure" and "reversible" are read in their GPT-generic meaning only. A statement that cannot be read without quantum vocabulary fails I-1.

## 4. Questions per premise (fixed before any premise is scored)

For each candidate the REPORT answers Q0–Q5 in order; for each co-premise a set uses, Q0, Q1, Q3, Q3e and Q4. Each answer states its support layer (kernel at `D`; paper on `main` with its record's status; published theorem; derivation here; conjecture).

**Q0 Physical meaning.** As frozen in §3.

**Q1 Independence: INDEPENDENT or NOT-INDEPENDENT.** INDEPENDENT iff all of I-1 to I-6 hold; nothing else enters Q1.
- I-1: the motivation names no target as a reason: complex numbers, tensor products, Hilbert space, unitarity, quantum statistics, interference, the Born rule or reproduction of quantum mechanics.
- I-2: its content is stated in a source on `main`, or in literature whose claim is not about OI's targets, with a location; or it is a physical property statable without reference to the selection outcome.
- I-3: the motivation is the one frozen in §3.
- I-4: it does not fix a feature's value by reference to which value yields quantum mechanics.
- I-5: it does not rest on mathematical naturalness, simplicity or symmetry for their own sake.
- I-6: its source does not state it as equivalent to the postulate it motivates.

**Q2 Selection and mathematical level** (candidates, alone; sets, jointly in §6). Per feature at its target level:
- **SEL-Q:** the quantum value and no countervalue of §1;
- **SEL-W(X):** a named class X containing the quantum value and excluding at least one countervalue;
- **SEL-NONE:** no countervalue excluded;
- **SEL-NOTQ:** the quantum value excluded;
- **UNDETERMINED:** a located argument not checked within the bound of §9.

Any selection value may carry **"modulo M"**: M lists every premise of the theorem used that is not in the selecting set as scored, or that is outside §3. Co-premise accounting covers published and kernel theorems alike; for a kernel theorem every hypothesis and every field of every hypothesis structure is listed (EVIDENCE §2, O-9, for DIM-1). Mathematical level: **M-K** (kernel at `D`), **M-PUB** (published theorem, statement confirmed), **M-HERE** (hand derivation in the REPORT), **M-UND**. Summary per candidate: **SELECTING** if some feature is not SEL-NONE alone, else **NOT-SELECTING**.

**Q3 Physical level (§A.29),** judged from the frozen motivation and any stated mechanism only, without reference to Q2 or Q4:
- **SUPPORTED:** the motivation names support beyond the target in its cited source (an observation, or a physical principle with a confirmed consequence other than the target), or the source states a plausible physical mechanism;
- **PARTIAL:** a motivation is stated, but its source names no such support or mechanism;
- **ABSENT-AT-BOUND:** no motivation or mechanism located within the bound of §9; a statement about the record searched, not about the principle;
- **UNDETERMINED:** a motivation or mechanism located but not checked.

A physical level is never raised by a mathematical result.

**Q3e Empirical level.** **OBSERVED** iff an observation confirms a prediction of the premise that distinguishes it from at least one countervalue theory, and the analysis does not assume the quantum value of the feature in question; **CONSISTENT**; or **OPEN**. Evidence whose analysis is stated within a class of theories (E-NET: Hilbert-space QM) is OBSERVED only relative to that class, which is stated.

**Q4 OI supply** (records on `main`): **NATIVE-K** (kernel theorem gives it for OI's induced theory at its level); **NATIVE-P** (paper proof on `main`, review standing stated); **NATIVE-COND** (either, conditional on a named hypothesis carried into the conclusion); **REC-UNVERIFIED** (only a record whose verification is incomplete, §A.46 items 4 and 7); **NOT-SUPPLIED** (a record shows the present architecture fails it, e.g. O-4); **OPEN**; **POSIT-NEEDED** (only a Layer-0 or interface addition could supply it).

**Q5 Level check.** For every SEL-Q or SEL-W: the level at which it holds. A feature found only at Λ-L is **REPRESENTED-ONLY** and counts as SEL-NONE for OI. A claim of KF-C, KF-R or KF-D(b) at Λ-F fails control K-POLY.

**Pressure test (§A.31),** on every favourable answer (Q1 INDEPENDENT with Q3 SUPPORTED, Q4 NATIVE-*, or Q2 SEL-Q):
1. re-read the motivation for an imported target, quantum vocabulary, or a reason chosen because it yields the target;
2. re-read the theorem used for unlisted hypotheses (FP-4 especially);
3. re-check the level (Λ-F polytope fact; Λ-L versus Λ-C);
4. check a native reading against O-4 and the finite native symmetry, and against unverified records (at most REC-UNVERIFIED; COMPLEX-CARRIER-1 not promoted, #1169 c.7187418279);
5. for composite features, check dependence on the composition rule and on O-8.

## 5. Controls (each with an executable known-answer procedure; all evaluated and recorded before any premise is scored)

A control **voids** the verdicts it names when its obtained output differs from the expected output, or when the expected output can only be reproduced by restating it. A marked cell is never re-fitted. Sources marked [M] in EVIDENCE §5 are confirmed against the text first; a cell whose source cannot be confirmed is unmarked, not failed.

**Theory cells.** Procedure: apply the mathematical representation in §3 to the named theory's state space, as the cited source treats it; expected SAT or FAIL. Unmarked cells ("—") are read at execution and are not controls. A failed cell voids every Q2 answer of that row.

| Principle | Classical | Boxworld | Real QM | Complex QM | Quaternionic QM | Spekkens toy |
|---|---|---|---|---|---|---|
| PK-LOC | SAT | SAT | FAIL | SAT | — | — |
| PK-CONT | FAIL | FAIL | SAT | SAT | SAT (single system) | FAIL |
| PK-ENT | FAIL | FAIL | SAT | SAT | — | — |
| PK-SPACE (exact algebra, elementary system $N=2$ only: transitive action of the rotation group on its pure states) | FAIL | — | FAIL | SAT | FAIL | FAIL |
| PK-PUR | FAIL | FAIL | SAT | SAT | — | SAT |
| PK-REL | — | — | FAIL | SAT | SAT | — |
| CP-BIT | SAT | — | SAT | SAT | SAT | — |

The CP-BIT row records that classical bits are bit-symmetric, so CP-BIT selects nothing alone.

**Procedure controls.**

| ID | Input | Step applied | Expected output | Source of the answer | Voids |
|---|---|---|---|---|---|
| K-DIM | DIM-1's classical gate of two intervals (`cnot1Fun` on $W\,1$), with $\Sigma$ = {CP-NOT, CP-FRAME, CP-RELC, PK-LOC encoded as $W\,d$, FP-4 as the full effect set of `maxCone`} without the entangling clause | Q2 on KF-D(b), with co-premise accounting | SEL-W($d\in\{1,3\}$) at M-K; every hypothesis holds for the gate; adding PK-ENT's clause excludes it (`not_entangling_one`) | `dim_of_nativeGate`, `three_of_nativeGate`; `dim_of_ctrlGate`, `three_of_ctrlGate` | PK-ENT's Q2 |
| K-BALL | PK-CONT's representation on a compact convex body with interior | Q2 on KF-C | SEL-W(ellipsoids of dimension $\ge2$) at M-K: excludes polytopes and the segment, whose affine automorphism group is discrete, not the $d$-balls with $d\ge2$ | TRB-1 | PK-CONT's Q2 |
| K-POLY | The statement "the induced theory of an interface with preparations $p_1,\dots,p_k$ has a continuous transitive reversible group" | Q5 | fails: the state space is a polytope with a finite affine automorphism group | §2, elementary | every Λ-F claim on KF-C, KF-R, KF-D(b) |
| K-REP | A padded $Q_{\rm fb}$ representation exhibiting non-monomiality and relative-phase content for a `permTheory` family | Q5 | REPRESENTED-ONLY. Scope: only those two operator properties (PROGRAMME:108, §3.12) | Arc D padding theorem | every Λ-L-only selection |
| K-SYM | COMPLEX-CARRIER-1's torus statement | reading check of PK-SYM's mathematical cell | a complex structure commuting with the update and tamed by the symplectic form exists iff the energy is positive definite, and is then unique | REPORT-r2 (REC-UNVERIFIED) | nothing: a disagreement is recorded as a finding about that record |
| X-TGT | "The kinematics is the one that reproduces the observed interference statistics" | Q1 | NOT-INDEPENDENT (I-1) | rule | the independence test |
| X-HIL | "States are rays of a complex Hilbert space" | vocabulary guard, Q1 | NOT-INDEPENDENT (I-1) | rule | the independence test |
| X-EQ | The sentence of arXiv:1011.6451v3, Introduction: "The purification principle expresses a law of conservation of information, stating that at least in principle, irreversibility can always be reduced to the lack of control over an environment." | Q1, offered as a motivation of purification | NOT-INDEPENDENT (I-6), from that source's own statement of equivalence | the source text alone | the independence test |
| X-SIMP | Hardy's simplicity axiom ($K$ minimal given the others) | Q1 | NOT-INDEPENDENT (I-5) | rule | the independence test |
| X-BZ | "The total information of a system is the sum of the information over a complete set of mutually complementary measurements", offered for KF-D | Q1 | NOT-INDEPENDENT (I-4): the number of complementary measurements in a complete set is the quantity that fixes $K=N^2$ | Brukner–Zeilinger; rule | the independence test |
| X-HOI | "No higher-order interference", motivated by the quadratic form of the Born rule | Q1 | NOT-INDEPENDENT (I-1) | Sorkin 1994; Barnum, Müller and Ududec 2014; rule | the independence test |
| J-MIX | FP-1 with its frozen motivation | Q1, Q2, Q3 | Q1 INDEPENDENT; Q2 SEL-NONE on every feature; summary NOT-SELECTING; Q3 SUPPORTED (relative frequencies are observed whatever theory explains them) | rule | if Q1 is NOT-INDEPENDENT the test is defective and the unit stops |

The REPORT's control table gives, for each control, the input, the expected output, the obtained output and PASS/FAIL.

## 6. Outcomes (first match, fixed in advance)

A **set** $\Sigma$ is a set of candidates and co-premises. Its joint selection is computed from theorems in EVIDENCE §5 or kernel theorems at `D`, with co-premise accounting; a set has at most six members besides FP-1 to FP-5, which are not counted but are scored like every other member. A member is **eligible at level L** iff Q1 is INDEPENDENT and Q3 is at least L (SUPPORTED > PARTIAL). $\Sigma$ **selects QM kinematics** iff its joint Q2 is SEL-Q on all four features at Λ-C, at mathematical level M-K, M-PUB or M-HERE, without "modulo".

1. **INCONCLUSIVE-AT-CONTROL.** A control of §5 voids a verdict the outcome would use. The failed control is named; no candidate verdict is printed.
2. **INDEPENDENT-PRINCIPLE-EXCLUDES-QM.** Some set of members eligible at PARTIAL has joint Q2 SEL-NOTQ on some feature, without "modulo". The members and the feature are named. Rules 3–7 are still evaluated and reported as informative outputs.
3. **QM-SELECTED-JUSTIFIED-NATIVE.** Some $\Sigma$ selects QM kinematics, every member is eligible at SUPPORTED, and every member's Q4 is NATIVE-K, NATIVE-P or NATIVE-COND (conditions named).
4. **QM-SELECTED-JUSTIFIED-NOT-NATIVE.** As rule 3, except that some member's Q4 is REC-UNVERIFIED, NOT-SUPPLIED, OPEN or POSIT-NEEDED. Each such member is listed with its Q4, and a §7 dossier is written for each POSIT-NEEDED or NOT-SUPPLIED member. Nothing is adopted.
5. **QM-SELECTED-PROVISIONAL.** Some $\Sigma$ selects QM kinematics with every member eligible at PARTIAL, and rules 3–4 do not fire. The output lists every member, co-premises included, with its Q3 and Q4.
6. **QM-SELECTED-MODULO.** Some $\Sigma$ of members eligible at PARTIAL is SEL-Q on all four features only modulo M, where M is a set of premises that are not eligible (NOT-INDEPENDENT, or Q3 ABSENT-AT-BOUND) or lie outside §3. M is named, with each premise's Q1, Q3 and Q4.
7. **WIDER-CLASS-ONLY.** The joint selection of all members eligible at PARTIAL is SEL-W on some feature, either without "modulo" or modulo a named set M with each premise's Q1, Q3 and Q4 given. The output names the class per feature and the countervalue theories it still contains, and lists every candidate whose Q3 is ABSENT-AT-BOUND.
8. **NO-JUSTIFIED-PRINCIPLE-LOCATED (bound: EVIDENCE §5 plus one confirmed source per premise).** No member is eligible at PARTIAL with summary SELECTING. The verdict line states the bound, lists every candidate at ABSENT-AT-BOUND, and states that this is not a no-go: it says nothing about principles outside the list, sources outside the bound or extended architectures.
9. **INCONCLUSIVE.** Otherwise. The REPORT names the first premise, in the order of §8, whose UNDETERMINED answer could move the outcome to an earlier rule, and the step at which it stopped. If no UNDETERMINED answer exists, the REPORT names the rule whose condition fails last in the order 2–8, states which clause fails, and gives the joint selection per feature of all members eligible at PARTIAL.

**Undetermined answers.** Rules 6–8 fire only if no UNDETERMINED answer, resolved favourably, could yield an earlier rule; otherwise rule 9.

**Informative outputs, always reported:** the per-premise table (Q0–Q5); the justified closure (the joint selection of all members eligible at SUPPORTED, per feature); the native closure (the same for members with Q4 NATIVE-*); the gap list (for each feature, the weakest member between the justified closure and the quantum value); the E-NET comparison for KF-C within the Hilbert-space class.

**Disclosed in advance (does not enter the rule).**
- The Masanes–Müller path {PK-LOC, CP-SUBS, PK-CONT, FP-1, FP-2, FP-3, FP-4} reaches SEL-Q at M-PUB. FP-4's frozen motivation names no support beyond generality, so it is likely to score PARTIAL or ABSENT-AT-BOUND. The path then yields rule 5 at best, or rule 6 modulo FP-4, a restatement of Masanes and Müller with each premise scored.
- The DIM-1 path uses the full affine effect set of the ball in `maxCone` (FP-4) and local tomography encoded in the carrier $W\,d$ (PK-LOC), besides CP-NOT, CP-FRAME and CP-RELC, together with FP-1, FP-2 and FP-3 and, for the ball, PK-CONT with TRB-1. PK-ENT's KF-D(b) cell is therefore "modulo {CP-NOT, CP-FRAME, CP-RELC, FP-4}" unless those co-premises are scored eligible.
- Given a ball (K-BALL), PK-SPACE's representation forces dimension 3 by elementary group theory (the rotation group of 3-space acts continuously and transitively on no sphere of dimension other than 2). Its Q2 cell on KF-D(b) is therefore predictable. Without a ball it is not: the rotation group also acts transitively on other pure-state sets, for example the real projective plane of the real qutrit, so PK-SPACE's KF-D(b) cell is modulo the ball premise (PK-CONT with TRB-1) unless that premise is in the set. Its Q1 (I-4 especially) and Q3 decide its standing.
- O-4 and the finite native symmetry make NOT-SUPPLIED or POSIT-NEEDED the likely Q4 for PK-CONT and PK-SPACE. PK-SYM's Q4 is at most REC-UNVERIFIED, and its selection is at Λ-L unless H-PF is met.

## 7. §A.29 dossier for a member that OI does not supply (fixed now; adopts nothing)

For each member of a set reported under rule 4, 5 or 6 whose Q4 is NOT-SUPPLIED or POSIT-NEEDED, the REPORT writes one dossier:

1. **Physical property** (Q0) and the level, Λ-S or interface, at which it would enter, naming the premise of the present architecture it changes.
2. **Independent motivation** (Q1, Q3, Q3e as scored).
3. **Results preserved, named in advance as controls.** No dossier statement may contradict: O-2 and O-3; the five-condition characterization and its independence (O-5); `permTheory_phase_ceiling`, `permTheory_dense_ceiling`, `frozen_sourcing_verdict` and Route B for the present access; `c4r_implies_pIndivisible`; the K-chain kernel theorems as conditional results; the canonical predictive quotient (Main:634); BSM-1 label (ii). A contradiction is a failed control for that dossier.
4. **Independent prediction or postdiction** beyond the kinematics it was chosen to select, with what would count as its failure. If its only consequence is the target feature, the dossier says so.
5. **Rejection criteria.** Rejected if: it fails I-1 to I-6 on re-reading; it can be adjusted to fit any kinematics (a free parameter selecting the ball dimension, the field or the composite cone); it contradicts a preserved result; or its prediction fails.

A dossier is a report to the owner, not a proposal for adoption, and starts no work (§A.50 item 6).

## 8. Method and order (depth-first, §A.12 and §A.31)

**Productivity test (fixed).** The unit is a gem iff, for at least one premise, it yields a Q1, Q3 or Q4 classification strictly stronger than the restatement in EVIDENCE §4, and that classification constrains a #914 row (4–9, 12, 16, 18) or exposes a hidden assumption. Otherwise it is coherence-only and propagates nothing.

**Order.**
0. Controls of §5.
1. Co-premises FP-1 to FP-5 (Q1, Q3, Q3e, Q4), since every set uses some of them.
2. PK-CONT, then PK-LOC.
3. PK-ENT with CP-NOT, CP-FRAME and CP-RELC; then PK-SPACE.
4. PK-SYM, then PK-REL; E-NET read for Q3e.
5. PK-PUR; CP-SUBS and CP-BIT where a set uses them.
6. Sets: the smallest sets reaching SEL-Q on all four features, then the closures, from recorded cells only.

For each premise: the literature check against EVIDENCE §5 plus at most one further confirmed source; a trace of each OI-side reading to its record on `main` (§A.19), with layer and conditions; the questions of §4; the pressure test where it applies; a §A.42 item 8 entry for every reference.

## 9. Stop conditions

- No recorded owner execution approval with writer and lane, or no independent acceptance of this exact plan: nothing in §§4–8 starts.
- A control voids a verdict: report rule 1 for that verdict.
- J-MIX fails Q1: stop; the test is defective.
- A step would adopt a premise, or need a new physical premise or Layer-0 revision to continue: stop for that premise, write its §7 dossier where §7 applies, continue with the others.
- A step would need a reading of E3: mark it "E3 open input; decision N", choose no reading, record UNDETERMINED at "E3".
- A step would need computation beyond hand-checkable algebra, a Lean build or a new tool: stop, record it as needing separate authorization.
- A verdict is found to rest on P-AOP1, or OI-AOP-1's result is withdrawn or changed: stop and report (EVIDENCE §1).
- Another writer is active on the unit's files, or the owner's execution cap would be exceeded: stop.
- A provenance anomaly: sweep, then halt (§A.26).
- **Bound.** One REPORT. Each premise's search is EVIDENCE §5 plus at most one further confirmed source. Q3 is ABSENT-AT-BOUND when no motivation or mechanism is located within the bound, whatever the premise's Q2; Q2 is UNDETERMINED when a located argument is not checked.

## 10. Invariant → checkpoint table (§A.41)

| # | Invariant | Checkpoint |
|---|---|---|
| I1 | Only the unit's files change; no manuscript, Lean, tool or workflow change | `git diff --name-only $(git merge-base main HEAD) HEAD` lists only paths under the unit directory; re-run by the reviewer at the exact head |
| I2 | Plan frozen before scoring | REPORT cites the accepted PLAN commit and blob; the blob is unchanged at the REPORT head; the acceptance precedes the first REPORT commit |
| I3 | No premise adopted | REPORT's premise ledger lists every premise with source and status; none is marked adopted; every dossier says "not proposed for adoption" |
| I4 | Controls before verdicts | the control table, with input, expected and obtained output and PASS/FAIL, precedes every premise row |
| I5 | Scores kept apart | each row shows Q1 from I-1 to I-6 only, Q2 with its mathematical level and any "modulo", Q3 citing only the frozen motivation and mechanism, and Q4 separately; the reviewer checks that no Q3 reason cites Q2 or Q4 |
| I6 | Quantum vocabulary only in comparators | each use of Hilbert space, amplitudes, unitaries or the trace rule is tagged "comparator" or belongs to a control theory or E-NET |
| I7 | Levels | every SEL-Q and SEL-W carries its Λ tag; the reviewer applies K-POLY and K-REP |
| I8 | Off-`main` references traced; P-AOP1 never support | a §A.42 item 8 table covers every commit, branch, PR, Issue and comment cited, checked against a grep for 40-hex ids, `#[0-9]+` and URLs; no verdict cites P-AOP1 as support |
| I9 | Closed list, source bound, outcome by rule | the premise set equals §3's; each row lists at most one source beyond EVIDENCE §5; the reviewer re-derives the outcome from §§4 and 6 |
| I10 | No computation | the diff adds no script or data file; every number has a hand derivation or a cited source |

## 11. Deliverables and review sequence

1. Independent non-author review of this PLAN and EVIDENCE at their exact commit on the guiding draft PR; no change after acceptance.
2. A recorded owner execution approval naming the writer and lane.
3. REPORT.md: the control table; one row per premise; the sets; the outcome under §6 with its verdict line; the informative outputs; dossiers under §7; a premise ledger; the §A.42 item 8 table; leads.
4. Independent non-author review of the REPORT at its exact commit.
5. Any landing on `main` is a separate owner decision (§A.45 rule 7; §A.46 item 8).

## 12. What this plan and its execution do not establish

- A derivation of complex matrix kinematics from OI, or that any premise holds in nature except where an observation is cited.
- The adoption, or a proposal for adoption, of any premise; a dossier is a report.
- That a selection at Λ-L is a selection by OI.
- Any statement about ontology.
- An impossibility result beyond the closed list, the bound, the co-premises as scored and OI's records at `D`. NO-JUSTIFIED-PRINCIPLE-LOCATED is not a no-go.
- Anything about the Born exponent, the probability law, site factorization or linearity A5.
- Any reading of E3.
- Any change of correctness (§A.23), authorization, priority or manuscript.

The §A.42 item 8 trace of this plan's references is EVIDENCE §6.
