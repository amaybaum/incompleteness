# AOP-KIN under #914: report

## Status

- **Evidence level.** A model-written paper execution of the accepted plan, awaiting independent non-author review. No computation, no Lean build, no script. Every number and algebraic step is by hand or cited. Kernel results are cited by name at `D` and not rebuilt. Nothing here is established on `main` (§A.46 item 1).
- **Plan executed.** PLAN.md and EVIDENCE.md at `44070291298c6d1078ea9b99040a2b588ef2f875` on `research/aop-kin-914-20261130` (plan rev1.1; PLAN sha256 `697738b0…becb7`, EVIDENCE sha256 `414847af…6925`). These are the head of the guiding draft PR #1678. The plan is applied as frozen; "PLAN §n" refers to that blob.
- **Pin.** `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. At execution `main` was still at `D`. `Main:n` is a line of `papers/Main.md` at `D`.
- **Execution authorization.** [#914 c.7283685716](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7283685716), posted 2026-11-30T15:50:36Z, quotes the owner (`amaybaum`, coordinating session, 2026-11-30): "Confirmed. Increase the execution cap from five to eight lanes and authorize all five new investigations, with the STRING-2 qualification below." It also quotes: "All previously stated scientific qualifications and procedural deviations remain recorded. No physical premise is adopted through these acceptances." The record lists "AOP-KIN under plan `44070291` (lane 3)". The coordinating session named the plan writer as execution writer, with an independent non-author reviewer to follow.
- **Register.** No premise is adopted or proposed for adoption. Every principle and co-premise is a hypothesis under test (§A.29). The dossier in §7 is a report to the owner. FACT-PHYS, A5-PHYS, BSM-1/BSM-2 and E3 were not read or used beyond what the plan cites.

## Goal link (§A.47)

The unit serves #914 (Foundational): endpoint F2's extension clause, and Main's open kinematics clause (Main:364, :574). It touches rows 4–9, 12, 16 and 18. For the plan's closed list it decides each premise's independence, physical and empirical levels, selection and OI supply, and then the first-match outcome. The link is as frozen in PLAN.

## Deviations and readings (disclosed)

- **DV-1. Failed theory-cell control (PK-REL, real QM).** The frozen cell was taken from memory and is contradicted by the confirmed source. Garner, Müller and Dahlsten, Theorems 1 and 2, list the real qubit ($d=2$) and the classical bit ($d=1$) among the cases relativity of simultaneity allows. Under PLAN §5 the cell fails, and PK-REL's Q2 row is void (§2, §3.7).
- **DV-2. Failed procedure control (K-BALL).** The expected output was frozen in PLAN, and the obtained output differs. Transitivity on pure states, which is PK-CONT's representation, does not give boundary transitivity, which TRB-1 needs. The complex qutrit is a counterexample. Under PLAN §5 this voids PK-CONT's Q2 (§2).
  - **Reading R-V.** Applying rule 1 here needs a reading. I read the void as covering PK-CONT's own Q2 row and its SELECTING/NOT-SELECTING summary. It does not cover the joint selection of a set whose published theorem does not pass through TRB-1, such as Masanes–Müller.
  - **If the reviewer rejects R-V,** rule 1 fires instead: **INCONCLUSIVE-AT-CONTROL at K-BALL**.
- **DV-3. One cell unmarked.** No source within the bound confirms the boxworld PK-PUR cell, so it is unmarked rather than failed, as PLAN §5 provides.
- **DV-4. Records not confirmed and not used.** Stueckelberg (1960), Barnum–Wilce (no specific record) and Wootters (1990). The real-QM local-tomography cell is confirmed through Hardy and Wootters (2012) and Barrett (2007) instead. The journal reference of Chen et al. (2022) was not confirmed; the arXiv record was.
- **DV-5. Clause-level Q3.** PLAN §3 fixes separate clause scoring only for PK-PUR. Where a frozen motivation supports one clause of a principle and not another (PK-CONT, PK-ENT, PK-SPACE), the candidate's Q3 is the weakest clause. This follows AGENTS.md audit-method Steps 2–3 ("the claim takes its weakest link"). Each clause's score is shown.
- **DV-6. A framework premise outside §3.** The Masanes–Müller framework uses no-signalling between subsystems. No premise of §3 states it, so it enters the co-premise accounting as a premise outside §3 and is not scored.
- **DV-7. Premises not scored.** FP-5 and CP-BIT are used by no set (PLAN §4 scores only co-premises a set uses).
- **DV-8. Records-on-`main` checks.** I1 and I2 (PLAN §10) are for the reviewer once this file is committed. No git or GitHub write was made in execution.

## 1. Literature confirmation (PLAN §5, EVIDENCE §5)

All arXiv records were retrieved from arXiv on 2026-11-30: titles, authors, abstracts and, where a statement is used, the full text. Journal references come from the arXiv record or Crossref. "[R]" records were re-confirmed here, not taken from OI-AOP-1.

| Source | Confirmed | Statement used, located |
|---|---|---|
| Hardy, quant-ph/0101012v4 [R] | arXiv | Axioms 1–5. Axiom 2: "$K$ takes the minimum value consistent with the axioms". Axiom 3's motivation: "any collection of distinguishable states should be on an equal footing". Axiom 4's motivation: pure subsystems factorize, and "we do not expect there to be more entanglement than necessary". Axiom 5's motivation: "there are generally no discontinuities in physics". Classical continuum mechanics violates the axioms only through Axiom 3. Dropping "continuous" gives classical probability |
| Chiribella, D'Ariano, Perinotti, arXiv:1011.6451v3 [R] | arXiv | Introduction: "The purification principle expresses a law of conservation of information, stating that at least in principle, irreversibility can always be reduced to the lack of control over an environment. More precisely, the purification principle is equivalent to the statement that every irreversible process can be simulated in an essentially unique way by a reversible interaction of the system with an environment, which is initially in a pure state". "While the previous axioms were also satisfied by classical probability theory, the purification axiom introduces … the genuinely quantum features" |
| Masanes, Müller, arXiv:1004.1483v4 [R] | arXiv; NJP 13, 063001 | Requirements 1–5. Requirement 5: "All effects on S2 are outcome probabilities of possible measurements", with consequences stated and no motivation. Framework: "This and no-signaling … imply" the tensor-product representation. Continuity "can be justified by the continuity of time evolution". The requirements give classical probability theory or QT; continuity gives QT |
| Barrett, quant-ph/0508211v3 [R] | arXiv; PRA 75, 032304 | Assumption 5 (global state): satisfied by quantum and classical theory, not by real-Hilbert-space QT. Boxworld is defined within the framework. Assumption 4 is motivated as "part of what it means to talk about separate systems" and "independently motivated by special relativity". "It is slightly more difficult to regard the global state assumption as independently compelling" |
| Hardy, Wootters, arXiv:1005.4870 | arXiv; DOI 10.1007/s10701-011-9616-6 | Real-vector-space QT is "not locally tomographic" but is bilocally tomographic |
| Gross, Müller, Colbeck, Dahlsten, arXiv:0910.1840 | arXiv; PRL 104, 080402 | Boxworld reversible dynamics are generated by local operations and permutations; "no analogues of entangling unitary operations exist" |
| Dakić, Brukner, arXiv:0911.0695 | arXiv; *Deep Beauty* (2011) 365–392 | Three axioms plus continuity give QT. Axiom 1 contains a mixture-of-two-basis-states clause and is motivated as "a natural assumption … preserves the full symmetry". The total inversion is assumed physical (§VI A). No-signalling is assumed implicitly |
| Müller, Masanes, arXiv:1206.0630 | arXiv; NJP 15, 053040 | Postulates 1 (encoding) and 2 (minimality) for direction bits, plus composition and continuous reversible interaction, give $d=3$ and two-qubit QT |
| Garner, Müller, Dahlsten, arXiv:1412.7112 | arXiv; Proc. R. Soc. A 473, 20170596 | Theorem 1 (A1, A2, A3*): $d\in\{1,2,3\}$. Theorem 2 (A1, A2, A3): $d\in\{1,2,3,5\}$ |
| Müller, Ududec, arXiv:1110.3516 | arXiv; PRL 108, 130401 | Bit symmetry implies self-duality, with effects defined as the whole dual cone. "Classical probability theory is bit-symmetric as well" |
| Barnum, Müller, Ududec, arXiv:1403.4147 | arXiv; NJP 16, 123029 | Three single-system postulates leave real, complex, quaternionic and octonionic ($n=3$) QT and balls of every dimension. Adding observability of energy gives complex QT |
| Brukner, Zeilinger, quant-ph/0005084 | arXiv | Information summed over mutually complementary observations; "N bits … for N qubits" |
| Sorkin, gr-qc/9401003 | arXiv | Hierarchy of sum rules; quantum probabilities as squares of amplitudes "derived in a natural manner" |
| Renou et al., arXiv:2101.10873 | arXiv; Nature 600, 625 | Real and complex QT differ in network scenarios with independent sources |
| Chen et al., arXiv:2103.08123; Li et al., arXiv:2111.15128 | arXiv; Li et al. PRL 128, 040402 | Experiments beyond the real-QT bound |
| Landauer, IBM J. Res. Dev. 5, 183 (1961); Bennett, physics/0210005 | Crossref; arXiv, SHPMP 34, 501 | Logically irreversible operations must be accompanied by entropy increase "in non-information bearing degrees of freedom … or its environment" |
| Janotta, Hinrichsen, arXiv:1402.6562; Plávala, arXiv:2103.07469 | arXiv | No-restriction hypothesis: "in general there is no reason why the preparations in our current toolbox should fully determine the range of possible measurements" (Janotta and Hinrichsen §3) |
| Spekkens, quant-ph/0401052 [R]; Disilvestro, Markham, arXiv:1608.09012v2 [R] | arXiv | Toy purifications exist, and are equivalent up to permutations of the reference systems |
| Harrigan, Spekkens, arXiv:0706.2661 [R]; Beltrametti, Bugajski, J. Phys. A 28, 3329 [R] | arXiv; Crossref | Ontological-models framework; classical extension of QM |
| Baez, arXiv:1101.5690 | arXiv | Real, complex and quaternionic QT as the three-fold way |

No source beyond EVIDENCE §5 was used for any premise (bound: §5 plus at most one).

## 2. Controls (evaluated before any premise is scored; PLAN §5)

**Theory cells.** Procedure: apply §3's representation to the theory's state space, as the cited source treats it.

| Cell | Expected | Obtained | Support | Result |
|---|---|---|---|---|
| PK-LOC: classical, boxworld, real, complex | SAT, SAT, FAIL, SAT | Same | Barrett Assumption 5 and remark; Hardy–Wootters abstract | PASS |
| PK-CONT: classical, boxworld, real, complex, quaternionic (single system), Spekkens | FAIL, FAIL, SAT, SAT, SAT, FAIL | Same | Hardy abstract. Boxworld and Spekkens: polytope state spaces, so a finite automorphism group (K-POLY argument). Real, complex, quaternionic: $O(n)$, $U(n)$, $Sp(n)$ are transitive on unit vectors, hence on pure states, with a connected identity component | PASS |
| PK-ENT: classical, boxworld, real, complex | FAIL, FAIL, SAT, SAT | Classical: a reversible map of a simplex permutes its vertices, so product point masses go to point masses, which are product. Boxworld: Gross et al. Real and complex: CNOT·(H⊗1) with real H gives $(|00\rangle+|11\rangle)/\sqrt2$ (comparator) | exact algebra; published | PASS |
| PK-SPACE ($N=2$): classical, real, complex, quaternionic, Spekkens | FAIL, FAIL, SAT, FAIL, FAIL | See §3.4 (exact algebra) | exact algebra | PASS |
| PK-PUR: classical, real, complex, Spekkens | FAIL, SAT, SAT, SAT | Classical: pure composite states are point masses with pure marginals, so a mixed state has no purification. Real: write a vector of $\mathbb R^n\otimes\mathbb R^m$ as an $n\times m$ matrix $\Psi$ with $\Psi\Psi^T=\rho$; real polar decomposition gives $\Phi=\Psi O$ with $O$ real orthogonal (comparator). Complex: CDP. Spekkens: Disilvestro–Markham | exact algebra; published | PASS |
| PK-PUR: boxworld | FAIL | not confirmable within the bound | — | unmarked (DV-3) |
| PK-REL: real, complex, quaternionic | FAIL, SAT, SAT | real **SAT** (Theorems 1, 2: $d=2$ allowed); complex SAT; quaternionic SAT (Theorem 2) | Garner et al. | **FAIL** (real cell) → PK-REL Q2 void (DV-1) |
| CP-BIT: classical, real, complex, quaternionic | SAT ×4 | Classical: Müller–Ududec text. Real, complex, quaternionic: the unitary groups are transitive on orthonormal pairs | published; exact algebra | PASS |

**Procedure controls.**

| ID | Expected | Obtained | Result |
|---|---|---|---|
| K-DIM | SEL-W($d\in\{1,3\}$) at M-K. The classical gate `cnot1Fun` satisfies every hypothesis except `Entangling` (`not_entangling_one`) | DIM-1 result note (lines 20, 41, 48 at `D`); `dim_of_nativeGate`, `three_of_nativeGate`; `dim_of_ctrlGate`, `three_of_ctrlGate` | PASS |
| K-BALL | SEL-W(ellipsoids of dimension $\ge2$) for PK-CONT's representation on a compact convex body with interior | TRB-1 needs boundary transitivity. PK-CONT gives transitivity on **pure** states only. The complex qutrit (comparator): $SU(3)$ is compact, connected and transitive on pure states, yet the body is not an ellipsoid (it has non-pure boundary points of rank 2). Obtained: SEL-W(bodies with a compact connected group transitive on extreme points). This excludes polytopes and the segment, and contains non-ellipsoids | **FAIL** → PK-CONT's Q2 void (DV-2) |
| K-POLY | Fails for any finite preparation set | Under FP-1 the state space is a polytope. An affine automorphism permutes its finitely many vertices and is fixed by its action on an affinely spanning subset, so the group is finite. No continuous transitive action on more than one pure state | PASS |
| K-REP | REPRESENTED-ONLY, scoped to non-monomiality and relative-phase content | PROGRAMME:108, §3.12 | PASS |
| K-SYM (reading check; voids nothing) | A tamed commuting complex structure exists iff the energy is positive definite, and is then unique | COMPLEX-CARRIER-1 REPORT-r2, summary table row (i) | agrees |
| X-TGT | NOT-INDEPENDENT (I-1) | It names interference statistics as the reason | PASS |
| X-HIL | NOT-INDEPENDENT (I-1) | Hilbert-space vocabulary | PASS |
| X-EQ | NOT-INDEPENDENT (I-6), from the source's own statement | The sentence is followed by "More precisely, the purification principle is equivalent to the statement that …" | PASS |
| X-SIMP | NOT-INDEPENDENT (I-5) | "K takes the minimum value consistent with the axioms" | PASS |
| X-BZ | NOT-INDEPENDENT (I-4) | A complete set of mutually complementary measurements of an $N$-level system has $N+1$ members, giving $(N+1)(N-1)+1=N^2$ parameters, the quantum value of KF-D(a). The motivation is framed as "a new measure of information in quantum mechanics" | PASS |
| X-HOI | NOT-INDEPENDENT (I-1) | Motivated by the quadratic Born form (Sorkin) | PASS |
| J-MIX | Q1 INDEPENDENT; Q2 SEL-NONE; NOT-SELECTING; Q3 SUPPORTED | I-1 to I-6 hold: Hardy Axiom 1, observed relative frequencies; Barrett Assumption 2's coin-toss mixture. Every theory of §1, classical and boxworld included, is convex. Relative frequencies are observed whatever theory explains them | PASS |

**Control summary.** Two controls fail: K-BALL, and the PK-REL real-QM cell. Each voids only the verdict it names (PLAN §5), and §5 below states whether the outcome uses either.

## 3. Premise records

Columns: Q0 meaning (as frozen); Q1; Q2 per feature with mathematical level and any "modulo"; Q3 physical level (from the frozen motivation and any stated mechanism only); Q3e; Q4; Q5 level.

### 3.1 PK-CONT

- **Q1: INDEPENDENT.**
  - I-1: the reasons given are continuity of physics and not extracting information; no target is named.
  - I-2: Hardy, "The continuity axiom" section.
  - I-4, I-5, I-6: none applies.
- **Q2: VOID** (K-BALL, DV-2). The obtained analysis is recorded for review only: PK-CONT is KF-R by statement, and alone it excludes classical, boxworld, Spekkens and every polytope on KF-C.
- **Q3: PARTIAL** (weakest clause, DV-5).
  - Continuity and reversibility clause: **SUPPORTED**. Hardy names a physical principle with confirmed consequences ("there are generally no discontinuities in physics"), and Masanes–Müller cite the continuity of time evolution.
  - Transitivity clause: **PARTIAL**. Hardy: "Given the intuition that pure states represent definite states … we expect to be able to transform … any pure state to any other".
  - **Pressure test (§A.31).** The continuity support is also satisfied by classical continuum mechanics. Hardy states that classical continuum theory fails his axioms only through Axiom 3, the subspace axiom. So the physical support reaches PK-CONT's selecting content only together with CP-SUBS's closure of a finite-capacity system. The SUPPORTED clause does not carry the selection by itself.
- **Q3e: CONSISTENT.**
- **Q4: NOT-SUPPLIED** for the present access: O-4 (`permTheory_dense_ceiling`, `substratumGen_not_control`), and a finite native symmetry. At Λ-C it is OPEN (#914 row 6).
- **Q5:** Λ-C only (K-POLY).

### 3.2 PK-LOC

- **Q1: INDEPENDENT.** It is stated as an assumption in Barrett (Assumption 5) and Hardy (Axiom 4); no target is named.
- **Q2 (M-PUB):**
  - KF-T: SEL-W(locally tomographic theories). Excludes real QM; classical (minimal) and boxworld (maximal) remain.
  - KF-C: SEL-W. Excludes real QM; classical and boxworld remain.
  - KF-R, KF-D: SEL-NONE.
- **Q3: PARTIAL.**
  - The frozen motivation (local experiments suffice) is a restatement of the principle.
  - Barrett: "It is slightly more difficult to regard the global state assumption as independently compelling."
  - Hardy derives $K=K_AK_B$ from two motivating assumptions. One is "we do not expect there to be more entanglement than necessary", a minimality reason of the kind I-5 bars, though not in the frozen motivation.
  - No mechanism is stated.
- **Q3e: OBSERVED relative to Hilbert-space QM with the tensor-product rule for independent sources** (E-NET). Within that class the network experiments favour the locally tomographic complex theory over the real one. Outside it: CONSISTENT.
- **Q4: OPEN** (O-6; #914 row 5 open; COMP-1 takes it as a premise field), relative to (viii).
- **Q5:** Λ-F possible for KF-T (PLAN §2).

### 3.3 PK-ENT

- **Q1: INDEPENDENT.** Interaction and reversibility rest on (C1) (Main:74) and REV. "Non-product" is read in its GPT sense, and no item of I-1's list is named.
- **Q2:**
  - KF-C: SEL-W. Excludes classical and boxworld (cells); real QM remains. Published and exact algebra.
  - KF-D(b): SEL-Q at M-K, **modulo** {ball (`eball d`, outside §3, since K-BALL shows PK-CONT does not supply it), CP-NOT, CP-FRAME, CP-RELC, FP-4 (`maxCone` over all affine effects)}, with PK-LOC encoded in `W d`. `three_of_ctrlGate` removes `relT` from the list.
  - **Alternative to FP-4 (read from the K1-BRIDGE docstring at `D`).** In the relative form `three_of_nativeGateOf`, `maxCone` is replaced by `maxConeOf avail`, equal to it under OG-1's four hypotheses: body preservation, K∞-Seed, K∞-Trans and K∞-V4. FP-4 can therefore be traded for those four, which are also outside §3.
  - Summary: SELECTING.
- **Q3: PARTIAL** (DV-5).
  - Interaction and reversibility clause: **SUPPORTED**. (C1) is anchored in observed non-Markovian dynamics (Main:74), and REV has an empirical motivation (Main:738 (iii)).
  - Non-product clause: **PARTIAL**. In Dakić–Brukner, entanglement is a consequence of their Axiom 1, not a separately motivated premise.
- **Q3e: CONSISTENT.**
- **Q4: OPEN.** (C1) is native, but `NativeGate` and `Entangling` on an induced body are unsourced (#914 row 4, status C).
- **Q5:** Λ-C.

### 3.4 PK-SPACE

- **Q1: INDEPENDENT.**
  - I-2: Müller–Masanes, Postulates 1–2.
  - I-4: the dimension 3 enters as the observed spatial dimension, not as the qubit value. Müller–Masanes introduce the qubit/space coincidence as the question to explain, which the pressure test notes.
- **Q2 (exact algebra, M-HERE), with $N=2$ and a continuous homomorphism $\rho$ from the rotation group into the reversible group:**
  - (a) If the pure-state set is finite (classical, Spekkens, polytopes), the connected image acts trivially, so the action is not transitive.
  - (b) Real qubit (pure states a circle): the image lies in the identity component of $O(2)$, which is abelian. The rotation group of 3-space is perfect, so $\rho$ is trivial and the action is not transitive.
  - (c) Complex qubit: the adjoint action on the 2-sphere is transitive.
  - (d) Pure states $S^{k}$ with $k\ge4$ (quaternionic $k=4$, and larger balls): orbits of a 3-dimensional group have dimension $\le3$, so the action is not transitive.
  - (e) $S^3$ ($d=4$ ball): a transitive action would make $S^3$ a quotient of the rotation group by a finite subgroup $H$. Its fundamental group would then have order $2|H|\ge2$, but $S^3$ is simply connected. Not transitive.
  - Hence: **KF-C and KF-D(b): SEL-Q modulo {ball premise}** (outside §3). Without the ball premise, UNDETERMINED within the bound. KF-T, KF-D(a), KF-R: SEL-NONE.
- **Q3: PARTIAL** (DV-5).
  - Covariance clause: **SUPPORTED**. Spatial isotropy is observed (E4) and named in the frozen motivation.
  - Transitivity-on-pure-states clause: **PARTIAL**. It rests on Müller–Masanes's minimality postulate, which states no support beyond the target.
- **Q3e: CONSISTENT.**
- **Q4: NOT-SUPPLIED** for the present access (O-4; finite native cubic symmetry). OPEN at Λ-C (E4 is an empirical input).
- **Q5:** Λ-C or Λ-S only (N8).

### 3.5 PK-SYM

- **Q1: INDEPENDENT.** Energy positivity and a conserved symplectic structure are physical properties statable without the outcome. Stueckelberg is unconfirmed and not used (DV-4).
- **Q2:** a complex structure on the real-lift phase space (K-SYM reading), at **Λ-L**. Its identification with an operational carrier needs H-PF, which is outside §3. Q5: REPRESENTED-ONLY, so SEL-NONE for OI.
- **Q3: PARTIAL.** The motivation is stated. Neither COMPLEX-CARRIER-1 nor any confirmed source in the bound names physical support for positivity of the energy. Its mathematical precondition there is $|\alpha\mu|<1/d$.
- **Q3e: OPEN.**
- **Q4: REC-UNVERIFIED** (A5, positivity, H-PF). It is not promoted (#1169 c.7187418279).

### 3.6 PK-PUR

- **Q1: INDEPENDENT.** Bennett states that logically irreversible operations must be accompanied by entropy increase in non-information-bearing degrees of freedom. This is not stated as equivalent to purification, so I-6 holds; the motivation is distinct from X-EQ.
- **Q2 (M-PUB and exact algebra):**
  - KF-C: SEL-W (excludes classical; real QM remains).
  - KF-T: SEL-W (excludes classical; real QM and the Spekkens toy theory remain).
  - KF-R: SEL-W (excludes classical; the Spekkens toy theory remains).
- **Q3, scored per clause (PLAN §3):**
  - Existence of a pure joint state: **PARTIAL**. The motivation reaches a *reversible dilation into unobserved degrees of freedom*, and classical theory has one (Liouville with coarse-graining; and in OI, O-2). It does not reach purity of the joint state, which is what excludes classical theory.
  - Uniqueness up to reversible operations on the environment: **ABSENT-AT-BOUND**.
  - Candidate: **ABSENT-AT-BOUND**, so not eligible.
- **Q3e: CONSISTENT.**
- **Q4: OPEN.** O-2 and O-7 natively supply a reversible classical dilation and the canonical predictive quotient, which is the part the motivation supports. Purity and uniqueness are open (Main:636).

### 3.7 PK-REL

- **Q1: INDEPENDENT** (special relativity; Garner et al.).
- **Q2: VOID** (DV-1). For review only, the source gives: SEL-W($d\in\{1,2,3\}$) under A1, A2 and A3*, and $\{1,2,3,5\}$ under A3. A1–A3 lie outside §3.
- **Q3: SUPPORTED**, for the relativity principle as stated.
- **Q3e: CONSISTENT.**
- **Q4: OPEN.**

### 3.8 Co-premises used by a set

| ID | Q1 | Q3 | Q3e | Q4 |
|---|---|---|---|---|
| FP-1 | INDEPENDENT (J-MIX) | SUPPORTED | CONSISTENT | OPEN (#914 row 20) |
| FP-2 | INDEPENDENT | PARTIAL. Lemma 1 rests on the definition's finite-capacity clause (Main:42, :48), with no physical support named. For its Λ-C use (finite dimension of a completion) the motivation does not reach | CONSISTENT | NATIVE-P at Λ-F; OPEN at Λ-C (Main:364) |
| FP-3 | INDEPENDENT | SUPPORTED. Barrett: commuting local operations are "part of what it means to talk about separate systems" and are "independently motivated by special relativity" | CONSISTENT | OPEN (relative to (viii)) |
| FP-4 | **NOT-INDEPENDENT** (I-5). The only ground in the source is mathematical well-definedness ("all mathematically well-defined measurements") | **ABSENT-AT-BOUND**. Masanes–Müller give consequences, not motivation. Janotta–Hinrichsen: "in general there is no reason why the preparations … should fully determine the range of possible measurements" | OPEN | OPEN |
| CP-SUBS | INDEPENDENT (Hardy Axiom 3; Masanes–Müller's electron-level example) | PARTIAL | CONSISTENT | OPEN |
| CP-NOT, CP-FRAME, CP-RELC | INDEPENDENT (kernel statements on `main`) | ABSENT-AT-BOUND (the source states the hypotheses only) | OPEN | OPEN (#914 row 4) |

## 4. Sets (PLAN §8 step 6)

- **$\Sigma_{\rm MM}$ = {PK-LOC, CP-SUBS, PK-CONT, FP-1, FP-2, FP-3, FP-4}.** Three members count toward the cap.
  - Masanes–Müller (M-PUB): Requirements 1–5 give classical probability theory or QT, and continuity of the reversible group gives QT.
  - Accounting: Requirement 1 is FP-2; 2 is PK-LOC; 3 is CP-SUBS; 4 with continuity is PK-CONT; 5 is FP-4 (on capacity-2 systems); the framework is FP-1 and FP-3, plus **no-signalling between subsystems, which is outside §3** (DV-6).
  - Joint Q2: **SEL-Q on KF-C, KF-T, KF-R and KF-D at Λ-C**, modulo M = {FP-4, no-signalling}. The theorem does not use TRB-1, so K-BALL's void does not reach it (R-V).
- **$\Sigma_{\rm DB}$** (Dakić–Brukner: information capacity, locality, continuous reversibility). The co-premises outside §3 include the mixture-of-two-basis-states clause, the total inversion and no-signalling. Modulo those.
- **DIM-1 route.** It reaches KF-D(b) only (§3.3), so it is not a full set.
- **PK-SPACE.** It reaches KF-C and KF-D(b) only, modulo the ball premise.
- **No set selects QM kinematics on all four features without "modulo".** Every located full selection uses FP-4 or a premise outside §3.

## 5. Outcome (first match, PLAN §6)

1. **Rule 1.** K-BALL voids PK-CONT's own Q2. The PK-REL cell voids PK-REL's Q2. The outcome below uses neither (reading R-V, DV-2). It uses $\Sigma_{\rm MM}$'s joint selection and the members' Q1, Q3 and Q4. Does not fire under R-V.
2. **Rule 2.** No set of members eligible at PARTIAL gives SEL-NOTQ. Every scored principle is satisfied by complex QM. Does not fire.
3. **Rules 3–5.** Each needs a set that selects QM without "modulo". None exists (§4). Do not fire.
4. **Rule 6 fires.** $\Sigma_{\rm MM}$ is SEL-Q on all four features only modulo M:
   - FP-4: Q1 NOT-INDEPENDENT, Q3 ABSENT-AT-BOUND, Q4 OPEN;
   - no-signalling between subsystems: outside §3, not scored.

   The other members are eligible at PARTIAL (PK-LOC, CP-SUBS, PK-CONT, FP-2) or at SUPPORTED (FP-1, FP-3). No UNDETERMINED answer, resolved favourably, could reach rules 2–5. That would need an eligible replacement for FP-4 or for no-signalling in a published or kernel theorem within the bound, and none was located.

**Verdict line.** **QM-SELECTED-MODULO** (bound: EVIDENCE §5 plus one confirmed source per premise; reading R-V). Masanes–Müller's set selects finite-dimensional complex quantum kinematics at Λ-C. It does so only modulo the no-restriction premise, which has no physical motivation within the bound, and modulo no-signalling between subsystems, which lies outside the list. This is the restatement disclosed in PLAN §6, now with each premise scored. **It is not a derivation of quantum kinematics from OI and not a no-go** for principles outside the list, sources outside the bound or extended architectures. Under the alternative to R-V, the verdict is INCONCLUSIVE-AT-CONTROL at K-BALL.

**Answer to the owner's question** ("physical principles selecting quantum kinematics without presupposing Hilbert space") [scored within the list and bound]:
- The best-motivated premises select nothing (FP-1, FP-3), or have void selections (PK-REL; and PK-CONT's own row, by K-BALL). Within the scored record, the support for PK-CONT's continuity clause reaches selection only through the subspace closure CP-SUBS, which is PARTIAL.
- The premises that do the selecting are at most PARTIAL: transitivity (PK-CONT), local tomography (PK-LOC, conceded by Barrett as not independently compelling), subspace equivalence (CP-SUBS), and the non-product clause (PK-ENT). The decisive closure, no-restriction (FP-4), is NOT-INDEPENDENT.
- OI supplies none of the selecting premises at Λ-C from records on `main`:
  - PK-CONT and PK-SPACE are NOT-SUPPLIED for the present access.
  - PK-SYM acts only at Λ-L (REC-UNVERIFIED).
  - For PK-PUR, OI natively supplies exactly the part its motivation supports (a reversible classical dilation, O-2 and O-7), and not the part that selects (purity and uniqueness).

## 6. Informative outputs (PLAN §6)

- **Justified closure** (members eligible at SUPPORTED: FP-1 and FP-3; PK-REL's selection void): **SEL-NONE on every feature.**
- **Native closure** (Q4 NATIVE-*: FP-2 at Λ-F only): SEL-NONE.
- **Gap list** (weakest member between the justified closure and the quantum value):
  - KF-C: FP-4 (in $\Sigma_{\rm MM}$); without it, PK-LOC (PARTIAL).
  - KF-T: PK-LOC (PARTIAL).
  - KF-R: PK-CONT (transitivity clause PARTIAL; Q4 NOT-SUPPLIED).
  - KF-D: FP-4 and CP-SUBS; for (b) through PK-SPACE, the ball premise outside §3.
- **E-NET** (comparison class: Hilbert-space QM with the product rule for independent sources). Renou et al. 2021, with the experiments of Chen et al. and Li et al. 2022, favour complex over real QT. This is Q3e evidence for KF-C within that class only.

## 7. §A.29 dossier: PK-CONT (Q4 NOT-SUPPLIED; member of $\Sigma_{\rm MM}$)

1. **Physical property.** Any pure state of a finite-capacity system can be turned into any other by a continuous path of reversible operations. It would enter at the observer interface or at Λ-S. It changes the premise that the stated access generates `permTheory` (O-4): it requires access that supplies a continuous transitive reversible group. #914 rows 8 and 9 show the present access does not.
2. **Motivation.** As scored in §3.1: Q1 INDEPENDENT; Q3 PARTIAL (continuity SUPPORTED, transitivity PARTIAL); Q3e CONSISTENT.
3. **Preserved results.** The candidate as posited at an extended interface must leave unchanged O-2, O-3, O-5, Route B, `c4r_implies_pIndivisible`, the K-chain theorems as conditional results, Main:634 and BSM-1 label (ii). The `permTheory` ceilings and `frozen_sourcing_verdict` stay true for the present access, and the posit names the access it changes. No statement here contradicts these.
4. **Independent prediction.** None located within the bound beyond the target features. Hardy's computer argument (a classical description of a finite-memory device is approximate if transformations are continuous) is a reinterpretation, not a test. The dossier records that its only consequences located are the target features.
5. **Rejection criteria.** As in PLAN §7. In addition, the posit is rejected if its access can be tuned to give any compact group, which would select any ball dimension or field.

Not proposed for adoption (§A.50 item 6).

## 8. Productivity test (PLAN §8)

**Gem (NEW)**, on the following grounds; each is a Q1, Q3 or Q4 classification stronger than EVIDENCE §4:
- **FP-4 is load-bearing and unmotivated.** It is a premise of the Masanes–Müller path and of DIM-1 through `maxCone` over all affine effects, and it scores NOT-INDEPENDENT. The K1-BRIDGE relative form trades it for OG-1's four hypotheses, so FP-4 or K∞-Trans and its companions carry the selection in the kernel route. This constrains #914 row 4.
- **Assumption-watch marker.** For an embedded observer with incomplete access, a restricted effect set is not excluded by any record on `main`. Whether OI's induced theories satisfy no-restriction is OPEN and is a precondition of every located full selection.
- **K-BALL exposes a hidden gap.** Hardy/Masanes–Müller continuity, which is transitivity on pure states, is strictly weaker than the boundary transitivity (K∞-R) that TRB-1 consumes. The K chain's ball is therefore not supplied by a continuity principle alone. This constrains #914 row 6.
- **PK-PUR splits cleanly.** The physically motivated part (reversible dilation) is classical and OI-native (O-2, O-7). The selecting part (purity and uniqueness) has no motivation within the bound.
- **PK-LOC.** Its standard sources concede, or rest on a minimality reason for, local tomography's justification (#914 row 5).

## 9. Premise ledger (PLAN §10 I3)

| Premise | Source | Status here |
|---|---|---|
| Plan rev1.1, controls, rules | PLAN at `44070291` | governing |
| PK-CONT, PK-LOC, PK-ENT, PK-SPACE, PK-SYM, PK-PUR, PK-REL | PLAN §3 | under test; not adopted |
| FP-1 to FP-4, CP-SUBS, CP-NOT, CP-FRAME, CP-RELC | PLAN §3 | scored; not adopted |
| No-signalling between subsystems | Masanes–Müller framework | outside §3; not scored; not adopted |
| Ball premise | DIM-1 `eball d` | outside §3; not adopted |
| H-PF | COMPLEX-CARRIER-1 | named bridge premise; not adopted |
| R-V | this report, DV-2 | reading of PLAN §5/§6, for the reviewer |
| P-AOP1 | OI-AOP-1 at `354be70e` | used only for scope (EVIDENCE §1); supports no verdict |
| Published theorems | §1 | external support, statements confirmed |
| Kernel identifiers | `main` at `D` | cited, not rebuilt |

## 10. §A.42 item 8 trace

| Reference | Location | Use | Class |
|---|---|---|---|
| #914 c.7283685716 | Issue comment | execution authorization (quoted) | provenance |
| #914 c.7282543616, c.7278823197 | Issue comments | planning authorization; method | provenance |
| PR #1678, `44070291` | off `main` (unit branch) | the plan executed | support off `main`; lands with this report in the same unit |
| #1169 c.7187418279 | quoted in COMPLEX-CARRIER-1 PRESERVATION.md on `main` | PK-SYM restriction | support on `main` |
| OI-AOP-1: #1641, PR #1665, `354be70e` | off `main` | P-AOP1, scope only | provenance; no verdict rests on it |
| `D` = `dac20314`; Main lines; kernel identifiers; K-chain result notes; PROGRAMME §3.12; COMPLEX-CARRIER-1 | `main` | O-1 to O-9; K-DIM, K-POLY, K-REP, K-SYM | support on `main` (COMPLEX-CARRIER-1 at REC-UNVERIFIED) |
| arXiv and Crossref records of §1 | external | Q1–Q3e, control cells, $\Sigma_{\rm MM}$ | external published support |

## 11. Leads (not added to the list; no outcome effect)

- **L1.** Observed Bell-inequality violations could support PK-ENT's non-product clause. They lie outside its frozen motivation (I-3), so a successor would have to freeze them.
- **L2.** Measured spin-direction statistics on the 2-sphere could be Q3e evidence for PK-SPACE, if the analysis can be stated without Hilbert space.
- **L3.** Barnum, Müller and Ududec: observability of energy, added to three single-system postulates, gives complex QT, relating the field to Hamiltonian dynamics. This is a candidate physical route to KF-C not on this list.
- **L4.** No-signalling between subsystems should enter a successor's co-premise register.
- **L5.** A successor could test whether OI's induced theories satisfy no-restriction (FP-4) at a stated interface. Every located full selection depends on it.

## 12. Checkpoints (PLAN §10)

- **I2.** PLAN blob unchanged; this report cites `44070291`.
- **I3.** Ledger above; nothing adopted.
- **I4.** §2 precedes §3.
- **I5.** Q3 reasons cite motivations and mechanisms only.
- **I6.** Comparator uses are tagged.
- **I7.** Λ tags given; K-POLY and K-REP applied.
- **I8.** Trace in §10.
- **I9.** The premise set is as in §3. The only additions, the ball premise and no-signalling, are named as outside §3.
- **I10.** No script or data file.
- **I1.** For the reviewer at the committed head (DV-8).

## 13. What this report does not establish

- A derivation of quantum kinematics from OI, or that any premise holds in nature beyond the observations cited.
- The adoption of any premise, R-V, the ball premise, no-signalling or H-PF.
- That a selection at Λ-L is a selection by OI, or anything about ontology.
- A no-go beyond the list, the bound, and the co-premises as scored.
- Anything about the Born exponent, the probability law, site factorization, linearity A5 or E3.
- Any change of correctness (§A.23), authorization or manuscript.
