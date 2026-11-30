# COMPLEX-PHYS under #1217: report, checkpoint E1 (controls and co-premise freeze)

## Status

- **Checkpoint.** E1 of the frozen plan (PLAN §12). It contains the §7 controls, evaluated, and the co-premise freeze (PLAN §4, "Co-premises"). It contains no candidate cell.
- **Evidence level.** Model-written paper execution. Hand algebra and source reading only. No computation, script or Lean build. Nothing here is established on `main` (§A.46 item 1).
- **Plan executed.** PLAN.md and EVIDENCE.md at `76ff9eecb22827d4201cdd6116b5a8e07ac6ff39` on `research/complex-phys-1217-20261130` (PR #1683).
  - PLAN.md: blob `c187316771f9c087df1b9c05e3a8505b2bc20767`, sha256 `a6108f7857c7bdc23a1f8890bd770010415b43bbbc16524cd0683d21c56fe87a`.
  - EVIDENCE.md: blob `2f1096541b7123856a0ef54c83e04970c76e0802`, sha256 `8609f497e90dd6aeeca32e84279229efac7a580f0e02cea5efd39d1de1aa8889`.
  - "PLAN §n" refers to that blob.
- **Pins.**
  - `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`; `main` was still at `D` at E1.
  - AOP-KIN: `442fca84dbba22b142744d4e9301a6b4c3053b93`, still the head of `research/aop-kin-914-20261130`.
  - A5-PHYS: `5990f8fa27616e2d2675bfdc1553d502354bcbe7`, still the head of `research/a5-phys-1049-20261130`.
- **Execution authorization.** #914 comment 7286622061, posted 2026-11-30T17:38:24Z from the account `amaybaum`, quoting the owner (`amaybaum`, coordinating session, 2026-11-30):
  - "Confirmed. Approve execution of all six investigations at the independently accepted commits." Its table lists "4 | COMPLEX-PHYS | 76ff9eec".
  - "Accept all remaining owner-question defaults specified in the plans."
  - "The other five units remain paper-only."
  - "COMPLEX-PHYS: Preserve its existing landing dependencies."
  - "The anticipated limitations of SUBSTATE-1, GRAV-PHYS and COMPLEX-PHYS are acceptable, provided the investigations produce meaningful new results rather than merely repeat known limitations."
  - "An unreachable favourable verdict within a bounded plan must not be interpreted as a general physical impossibility."
  - "Commit required checkpoints before proceeding to subsequent stages."

  The coordinating session named the plan writer as execution writer.
- **Landing dependency.** This unit does not land before AOP-KIN's and A5-PHYS's accepted records are on `main` (PLAN OQ-6).
- **Register.** No premise is adopted, proposed for adoption or used as a premise of a result (§A.29, §A.50 item 6).

## 1. Controls (PLAN §7)

The source of each answer is exact algebra done here, or a statement confirmed against its text. Notation follows PLAN §2:
- j is J_F on one mode;
- X ⊗ 1 acts on the field (component) index;
- ε = [[0, −1], [1, 0]];
- σ_x = [[0, 1], [1, 0]];
- D = diag(1, −1).

### K-OSC (voids every Λ-L Q2 cell)

**Input.** F(u, v) = (v, 2c v − u) with u, v ∈ R², c = cos θ, s = sin θ, θ ∈ (0, π). The forms are ω(x, x′) = u·v′ − v·u′ and E = abs(u)² + abs(v)² − 2c u·v.

**(a) Expected:** E is positive definite, and the unique tamed commuting J is J_F, with ω(J_F x, x) = E(x)/s.
- *Positivity.* Per component, E has matrix [[1, −c], [−c, 1]], with eigenvalues 1 ± c > 0 since abs(c) < 1.
- *J_F commutes with F and squares to −1.* Per component, f = [[0, 1], [−1, 2c]] and J_F = s⁻¹[[−c, 1], [−1, c]].
  - f J_F = J_F f = s⁻¹[[−1, c], [−c, 2c² − 1]].
  - J_F² = s⁻²(c² − 1) I = −I.
- *Taming.* J_F x = ((v − c u)/s, (c v − u)/s), so ω(J_F x, x) = [(v − c u)·v − (c v − u)·u]/s = E(x)/s > 0.
- *Uniqueness, checked independently of COMPLEX-CARRIER-1:*
  - A J commuting with F lies in F's commutant {X ⊗ 1 + Y ⊗ j}, where j is central.
  - Set S = −j J. Since j is central, S² = j² J² = 1, and S is complex-linear, so S is diagonalizable with eigenvalues ±1.
  - g(x, y) = ω(j x, y) = s⁻¹[u·u′ + v·v′ − c(u·v′ + v·u′)] is symmetric and positive definite.
  - For x in the −1 eigenspace of S, ω(J x, x) = ω(j S x, x) = −g(x, x) < 0, so taming forces S = 1, that is J = J_F.
- **PASS.**

**(b) Expected:** J_F(1 − 2P), with P the projection onto one component, commutes with F, squares to −1 and is not tamed.
- J′ = J_F(1 − 2P) = (−D) ⊗ j, which commutes with F = 1 ⊗ f, and J′² = D² ⊗ j² = −1.
- For x supported on the first component, ω(J′x, x) = −E(x)/s < 0.
- **PASS.**

**(c) Expected:** every clause on (F, ω, E) holds identically for R-desc, C-desc and H-desc, and the three groups G are as in PLAN §2.
- **The clause statement.** By PLAN §2 the three descriptions share F, ω and E and differ only in G. A property of (F, ω, E) therefore has one truth value for all three.
- **G_R = {X ⊗ 1 : X ∈ O(2)}.** Each element commutes with F, and ω(Xu, Xv′) − ω-terms reduce to u·v′ − v·u′ for orthogonal X.
- **G_C = the ω-preserving elements of the commutant.** A complex-linear A preserving ω also preserves g, since g(Ax, Ay) = ω(jAx, Ay) = ω(Ajx, Ay) = g(x, y). So G_C ≅ U(2).
- **G_H.**
  - *The quaternion structure.* With I = D ⊗ j and J = ε ⊗ 1:
    - I² = −1 and J² = −1;
    - D ε = −σ_x, so I J = −σ_x ⊗ j = K, and K² = −1;
    - ε D = σ_x, so J I = σ_x ⊗ j = −K;
    - I, J and K all commute with F.
  - *The centralizer.* Let A = X ⊗ 1 + Y ⊗ j.
    - A commutes with J iff X and Y commute with ε, i.e. X = a + bε and Y = c′ + dε.
    - A commutes with I iff X and Y commute with D, which forces b = d = 0.
    - So A = a + c′ j, and A ∈ G_C iff a² + c′² = 1, because ω(j x, x′) + ω(x, j x′) = g(x, x′) − g(x′, x) = 0.
  - So G_H = {cos t + J_F sin t} ≅ U(1).
- **The three groups are distinct.**
  - D ⊗ 1 lies in G_R but not in G_H.
  - J_F lies in G_H but not in G_R.
  - Dimensions are 1 (two components), 4 and 1 (connected).
- **PASS.**

### K-RLOC (voids every PK-LOC and CX-COMP R cell)

**Expected:** K_A = K_B = 3 and K_AB = 10 ≠ 9, so local tomography fails for rebits; for complex qubits 16 = 4·4, so it holds.
- *Real.* Real symmetric 2×2 matrices have dimension 3, and real symmetric 4×4 matrices have dimension 10.
  - Products of local symmetric matrices span a subspace of dimension at most 9.
  - The real symmetric matrix (iσ_y) ⊗ (iσ_y) lies outside that span: it is a product of antisymmetric factors.
- *Complex.* Complex Hermitian 2×2 matrices have dimension 4, Hermitian 4×4 matrices have dimension 16, and Hermitian products span them.
- *Source.* Hardy–Wootters, arXiv:1005.4870, abstract: real-vector-space QT is "not locally tomographic" (confirmed in AOP-KIN r1 §1).
- **PASS.**

### K-QUAT (voids every Λ-C H cell)

**Expected:** K = 6 ≠ N²; Bloch ball of dimension 5; Sp(2) transitive on pure states; the centre of M_n(H) is R.
- *Dimension.* Quaternionic Hermitian 2×2 matrices have 2 real diagonal entries and 1 quaternionic off-diagonal entry, so K = 6 = N(2N − 1) for N = 2, and 6 ≠ 4.
- *Bloch ball.* Trace-one states form a 5-dimensional affine set, so the Bloch ball has dimension 5.
- *Transitivity.* Sp(2) is transitive on unit vectors of H², hence on pure states. This is AOP-KIN's PK-CONT cell "quaternionic (single system) SAT", quoted in §2 below.
- *Centre.* A central element of M_n(H) commutes with the matrix units, so it is λI with λ ∈ H. It must also commute with qI for every q ∈ H, so λ lies in the centre of H, which is R. A real scalar cannot square to −1.
- **PASS.**

### K-NULL (voids every Q-NULL verdict)

**Input.** f = [[0, 1], [−1, 2]], ω standard, E = [[1, −1], [−1, 1]]; and f ⊗ I₂.
- *E.* E(u, v) = (u − v)², which is semidefinite with kernel (1, 1).
- *One component: no commuting complex structure.*
  - f = I + N with N = [[−1, 1], [−1, 1]], N² = 0, N ≠ 0.
  - The commutant of N in M₂(R) is {xI + yN}.
  - (xI + yN)² = x² I + 2xy N, which cannot equal −I over R.
- *Two components: untamed ones exist.* 1 ⊗ ε squares to −1 and commutes with f ⊗ 1.
- *Two components: no tamed one exists.*
  - Every J commuting with f ⊗ 1 has the form 1 ⊗ X + N ⊗ Y.
  - Such a J maps L = ker N ⊗ R² into itself.
  - ω vanishes on L, since ω((e, e), (e′, e′)) = e·e′ − e·e′ = 0.
  - So ω(Jx, x) = 0 for every x ∈ L, which contradicts taming.

  This matches COMPLEX-CARRIER-1 Proposition 3(a) and (c).
- **PASS.**

### K-IMP (the flag test; any miss or extra flag stops the unit)

The three flags are applied exactly as defined in PLAN §5.

| Case | Statement | IMPORT | RESTATES-FIELD | RESTATES-H-ZM | Expected | Obtained | Result |
|---|---|---|---|---|---|---|---|
| IMPORT+ | "the kinematics is the one that reproduces the observed interference statistics" | yes: names interference statistics | no: under definitions alone it fixes no theory, since which statistics are observed is data | no | IMPORT only | IMPORT only | PASS |
| IMPORT− | FP-1, with its frozen motivation (relative frequencies of randomized preparations; Hardy 2001, axiom 1) | no | no: every KF-C theory is convex | no | no flag | no flag | PASS |
| FIELD+ (Λ-C) | "a fixed J with J² = −1 commutes with every observable and every reversible map" | no | **not determined under definitions alone on the full KF-C class**; see below | no | RESTATES-FIELD only | not RESTATES-FIELD under the frozen definition | **FAIL** |
| FIELD+ (Λ-L) | "G is the full ω-preserving commutant of F" | no | yes: under PLAN §2 the ω-preserving commutant on one elliptic frequency is G_C (K-OSC (c)); G_R ≅ O(m) and G_H ≅ U(m/2) are proper subgroups; the statement carries no motivation | no | RESTATES-FIELD only | RESTATES-FIELD only | PASS |
| FIELD− | PK-LOC, with its frozen motivation | no (AOP-KIN Q1 INDEPENDENT) | no: classical theory also satisfies it (AOP-KIN cell, §2) | no | no flag | no flag | PASS |
| HZM+ | "the E-null static subspace L_0 (the constant mode, and for even L the staggered mode) is gauge and is quotiented" | no | no | yes: this is H-ZM's content (COMPLEX-CARRIER-1 Proposition 5) | RESTATES-H-ZM only | RESTATES-H-ZM only | PASS |
| HZM− | "stationary states on V_null satisfy w = 0" | no | no | no: the constraint is one of Proposition 5's two operations; without the quotient of L_0, J still cannot act there | no flag | no flag | PASS |

**Why FIELD+ (Λ-C) fails.** PLAN §5 defines the Λ-C form of RESTATES-FIELD as: "under definitions alone, on the full KF-C class (classical, real, complex, quaternionic, spin factors and other balls, polytopes), the formalization picks out exactly the complex theories". The case does not reproduce that value, for three reasons.

1. **On the three-fold way it does pick exactly C.** Read J as an element of the theory's own operator algebra, as K-QUAT reads "central":
   - real QT: the observables generate M_n(R), whose centre is R;
   - complex QT: the centre of M_n(C) is C, and i commutes with every unitary;
   - quaternionic QT: the centre of M_n(H) is R.
2. **On the rest of the class, the definitions do not determine it.**
   - Classical theory fails as the real diagonal algebra. It satisfies the clause as a commutative complex C*-algebra: i is central and commutes with the permutation automorphisms.
   - Spin factors and polytopes have no operator algebra that the definitions fix.
3. **The only reading available for every GPT fails for complex QT.** That reading takes J as a linear map on the state space V commuting with the reversible maps. Under U(n), the Hermitian matrices decompose as the trivial summand plus the adjoint representation of real type, so no J with J² = −1 commutes with them.

So the clause has no presentation-free truth value on the full class. Its value on classical theory depends on the presentation, and under the presentation-free reading it excludes complex QT.

This is a defect in the frozen case or definition, not in any candidate, of the kind recorded in AOP-KIN DV-0.

### K-REUSE (voids each misquoted cell)

Every AOP-KIN cell this unit reuses is quoted verbatim in §2 below from `442fca84`. Each quotation was compared with the source text there. **PASS.**

Finding: EVIDENCE §2 of the frozen plan abbreviates the PK-LOC row, dropping two qualifiers present in the source:
- Q3e: "with the tensor-product rule for independent sources";
- Q4: "relative to (viii)".

This report uses the verbatim text. EVIDENCE is frozen and is not edited. K-REUSE is re-run on what lands if AOP-KIN lands with changes.

### Reading check (not a control)

COMPLEX-CARRIER-1 REPORT-r2, Theorem 1: a complex structure commuting with F and tamed by ω exists iff E is positive definite, and it is then unique. This agrees with K-OSC (a), which re-derives the m = 2 case independently.

### Control summary

| Control | Result |
|---|---|
| K-OSC | PASS |
| K-RLOC | PASS |
| K-QUAT | PASS |
| K-NULL | PASS |
| K-IMP | **FAIL** (case FIELD+ (Λ-C)); the other six cases PASS |
| K-REUSE | PASS |

## 2. Co-premise freeze (PLAN §4, "Co-premises")

The statements, motivations and sources below are fixed before any cell. Scores (Q1, Q3, Q3e, Q4) are not given here.

### Reused from AOP-KIN, verbatim at `442fca84`

They are scored as AOP-KIN scored them; the scores are reused at execution and not re-scored.

**Co-premise scores (AOP-KIN REPORT §3.8):**

| ID | Q1 | Q3 | Q3e | Q4 |
|---|---|---|---|---|
| FP-1 | INDEPENDENT (J-MIX) | SUPPORTED | CONSISTENT | OPEN (#914 row 20) |
| FP-2 | INDEPENDENT | PARTIAL. Lemma 1 rests on the definition's finite-capacity clause (Main:42, :48), and no physical support is named. For its Λ-C use (finite dimension of a completion) the motivation does not reach | CONSISTENT | NATIVE-P at Λ-F; OPEN at Λ-C (Main:364) |
| FP-3 | INDEPENDENT | PARTIAL (DV-5). Clause "product preparations and product effects, with local operations acting on their own factor": SUPPORTED (Barrett: "part of what it means to talk about separate systems", "independently motivated by special relativity"). Clause "the composite is a system of the same theory": PARTIAL (stated as part of the framework, with no support named) | CONSISTENT | OPEN (relative to (viii)) |
| FP-4 | NOT-INDEPENDENT (I-5). The only ground in the source is mathematical well-definedness: "all mathematically well-defined measurements are allowed by the theory" (Masanes–Müller, Introduction, item 5; Requirement 5, §III) | ABSENT-AT-BOUND. Masanes–Müller state consequences, not motivation. Janotta–Hinrichsen: "in general there is no reason why the preparations … should fully determine the range of possible measurements" | OPEN | OPEN |
| FP-5 | INDEPENDENT. Chiribella et al., Axiom 1, located; "loosely speaking … no-signalling from the future" is a gloss on the axiom, not an equivalence with a postulate it motivates (I-6) | PARTIAL. "A very basic requirement" that "could be considered as part of the framework"; no support beyond the target and no mechanism named | CONSISTENT | NATIVE-P for temporal causality: the constructed intervention dilation reproduces comb statistics P(X_{k+1} ∣ X_{≤k}, A_{≤k}) (Main:364). The derived no-signalling between spatial subsystems (DV-6) is OPEN: Main:420 states that operational no-signalling "is an additional requirement on the averaged outcomes, not a consequence of that dependence" |
| CP-SUBS | INDEPENDENT (Hardy Axiom 3; Masanes–Müller's electron-level example) | PARTIAL | CONSISTENT | OPEN |

**Candidate-related cells reused (AOP-KIN REPORT §§2, 3):**
- **PK-LOC (§3.2).**
  - KF-T: "SEL-W(locally tomographic theories). Excludes real QM; classical (minimal) and boxworld (maximal) remain."
  - KF-C: "SEL-W. Excludes real QM; classical and boxworld remain."
  - "Q3: PARTIAL."
  - "Q3e: OBSERVED relative to Hilbert-space QM with the tensor-product rule for independent sources (E-NET). Within that class the network experiments favour the locally tomographic complex theory over the real one. Outside it: CONSISTENT."
  - "Q4: OPEN (O-6; #914 row 5 open; COMP-1 takes it as a premise field), relative to (viii)."
  - Theory cells: classical, boxworld, real, complex = SAT, SAT, FAIL, SAT (PASS).
- **PK-CONT (§2, theory cells).** Classical, boxworld, real, complex, quaternionic (single system), Spekkens = FAIL, FAIL, SAT, SAT, SAT, FAIL (PASS). "Real, complex, quaternionic: O(n), U(n), Sp(n) are transitive on unit vectors, hence on pure states, with a connected identity component."
- **PK-ENT (§3.3).** KF-C: "SEL-W. Excludes classical and boxworld (cells); real QM remains."
- **PK-SYM (§3.5).**
  - Q1 INDEPENDENT.
  - Q2: "a complex structure on the real-lift phase space (K-SYM reading), at Λ-L … Q5: REPRESENTED-ONLY, so SEL-NONE for OI."
  - Q3 PARTIAL; Q3e OPEN.
  - "Q4: REC-UNVERIFIED (conditional on A5, positivity and H-PF). Not promoted (#1169 c.7187418279)."
- **Σ_MM (§4).** "SEL-Q on KF-C, KF-T, KF-R and KF-D at Λ-C, modulo M = {FP-4}" (B0; reported only, PLAN §8).
- **Controls used in K-IMP (§2).**
  - X-TGT: NOT-INDEPENDENT (I-1), "It names interference statistics as the reason", PASS.
  - X-HOI: NOT-INDEPENDENT (I-1), "Motivated by the quadratic Born form (Sorkin)", PASS.
  - J-MIX: "Q1 INDEPENDENT; Q2 SEL-NONE; NOT-SELECTING; Q3 SUPPORTED", PASS.

### New co-premises (CX-EOBS)

Source: Barnum, Müller, Ududec, arXiv:1403.4147v4 (NJP 16, 123029 (2014)). The text was confirmed against the arXiv full text, §I.

| ID | Statement (verbatim) | Motivation (verbatim, same source) |
|---|---|---|
| BMU-1 | "Classical Decomposability: Every state of a physical system can be represented as a probabilistic mixture of perfectly distinguishable states of maximal knowledge ("pure states")." | "An important part of the physical significance of this postulate is that it appears likely to be needed for an information theory and probably a statistical mechanics that share desirable and physically fundamental properties with those supported by quantum theory." |
| BMU-2 | "Strong Symmetry: Every set of perfectly distinguishable pure states of a given size can be reversibly transformed to any other such set of the same size." | "Postulate 2 expresses a fundamental symmetry: given any integer n, all n-level systems are informationally equivalent. That is, we can transmit (not necessarily copy) the state of any n-level system to any other system without losing information, at least in principle." |
| BMU-3 | "No Higher-Order Interference: The interference pattern between mutually exclusive "paths" in an experiment is exactly the sum of the patterns which would be observed in all two-path subexperiments, corrected for overlaps." | "…is based on the notion of multi-slit interference introduced by Rafael Sorkin [4]. This is a manifestly physical assumption which is currently under experimental investigation [5, 6]." |

**CX-EOBS's own formalization,** quoted for the record (it is the candidate, not a co-premise): "Observability of Energy: There is non-trivial continuous reversible time evolution, and the generator of every such evolution can be associated to an observable ("energy") which is a conserved quantity." The source's motivation: "The association of energy with a conserved physical quantity is an important principle of both quantum and classical theory, exhibited for example in the Lagrangian formulation of classical mechanics in the guise of Noether's theorem; this provides some motivation for our energy observability postulate."

### Named hypotheses carried in M (not co-premises; PLAN §3)

- **Λ-L conditions.** LIN (approximate linearity at the lift; A5-PHYS rev1.1 §9), LIFT and H-bridge on every Λ-L cell.
- **Operational and interacting readings.** H-PF for any operational reading, and H-PF-int for any interacting statement.
- **Carrier hypotheses.** H-top for a Z-carrier answer, and H-ZM wherever it is used.

Each keeps its status as recorded on `main` or in the accepted record; none is adopted.

No other co-premise is admitted after this freeze.

## 3. Consequence of the failed control

**Under the frozen plan, the unit stops at E1.**
- PLAN §7 states that K-IMP's flag test stops the unit on any miss.
- PLAN §8 rule 1 fires: "K-OSC, K-NULL or K-IMP fails … The control is named, and no verdict is printed."
- The control is **K-IMP, case FIELD+ (Λ-C)**. No candidate cell has been computed.

**The failure is in the frozen case, not in any candidate.** The case's expected value presupposes an operator presentation that the KF-C class does not fix (§1). Under §A.41, the owner may approve a replacement check that establishes the same requirement directly, and the failed result is kept. Any change to the frozen plan needs the owner's approval (§A.50 item 5).

Two replacements would give the case a value fixed by definitions. Neither is applied here:
- restrict the Λ-C RESTATES-FIELD judgement to the three-fold way, using K-QUAT's centrality reading, under which the case gives RESTATES-FIELD;
- or replace the case with a statement whose value on every KF-C theory follows from the GPT definitions alone.

The other controls passed and stand as recorded. They are re-used unchanged if the unit resumes.

## 4. §A.42 item 8 trace (E1)

| Reference | Use here | Class |
|---|---|---|
| #914 c.7286622061 | execution authorization (quoted) | provenance |
| PLAN.md and EVIDENCE.md at `76ff9eec` (PR #1683) | the plan executed | support off `main`; lands with this report in the same unit |
| AOP-KIN r1 at `442fca84` (PR #1678) | reused cells of §2; K-IMP cases IMPORT+ and FIELD− | support off `main`: a gap, closed when the accepted revision lands on `main` no later than this report, or by narrowing the cells that use it |
| COMPLEX-CARRIER-1 REPORT-r2 (`main`) | K-OSC, K-NULL, K-IMP HZM cases, reading check | support on `main`; partially verified, model-reviewed |
| arXiv:1403.4147v4; arXiv:1005.4870 | co-premise statements; K-RLOC | external published support, confirmed against the text |

***

# E2: candidate work (PLAN §9 steps 2–6)

## 5. E2 status

- **Checkpoint.** E2 of the frozen plan (PLAN §12): Q-AV, Q-SEL in the frozen order, sets, Q-NULL, pressure tests, outcome and productivity test.
  - §§1–4 above are the E1 record, unchanged.
  - The stop recorded in §3 is resolved by amendment A1 below.
- **Amendment applied.** `amendments/A1-RESTATES-FIELD-SCOPE.md` at `9485a4860bdd20803918108a5fd825219cd8d854` (blob `faaa9342ec371d2d71992b3ebd6a89133071b18c`).
  - The owner approved it at #914 comment 7286848840.
  - A targeted independent confirmation returned CONFIRMED-WITH-NITS, and the nits are applied, as relayed by the coordinating session.
  - Under A1 all seven K-IMP cases pass; the E1 failure stays on record.
  - A1 is applied throughout: every verdict states its scope and lists the INAPPLICABLE theories or descriptions, and an INAPPLICABLE alternative counts as untested, never as excluded (A1 §3 item 4).
- **Evidence level.** Model-written paper execution: hand algebra (M-HERE) and published theorems confirmed against their text (M-PUB). No computation, script or Lean build. Nothing here is established on `main` (§A.46 item 1).
- **Result review.** The independent result review of E2 at `dde8b336008c2e02d18bd84236393730f5e0024f` returned ACCEPT-WITH-NITS (nits 1–7), as relayed by the coordinating session. Only those nits are applied in this revision; §§1–4 and the first match are unchanged.
- **Pins at E2.** `main` still at `D`; AOP-KIN still at `442fca84`; A5-PHYS still at `5990f8fa`.
- **Owner guidance** (#914 comment 7286848840, quoted): "These findings demonstrate the importance of distinguishing mathematical representation, physical availability and physical justification. A mathematical structure may be available within a formal theory without explaining why nature realizes it." Every result below is labelled by which of the three it concerns.
- **Sources used in E2 beyond E1.**
  - Barnum, Müller, Ududec, arXiv:1403.4147v4: Definition 30, Postulate 4, Theorem 23, Theorem 31 and its proof, the statement of Theorem 39, and the §VI text; read in full text.
  - Barnum, Graydon, Wilce, arXiv:1606.09331: abstract, confirmed (CX-COMP's one further source).
  - Peres, Phys. Rev. Lett. 42, 683 (1979) and Kaiser, George, Werner, Phys. Rev. A 29, 2276 (1984): bibliographic records confirmed (Crossref). Their statements could not be read within the bound, so they are **not used**.
  - Ashtekar–Magnon, Alfsen–Shultz, Stueckelberg and Adler: not confirmed; **not used**.

## 6. Q-AV: mathematical availability

### 6.1 Inputs at their status

The inputs are from COMPLEX-CARRIER-1, as recorded in EVIDENCE §1: Theorem 1 on T, Theorem 1Z on Z, Proposition 2, and Propositions 3–6. That record is on `main`, partially verified and model-reviewed, and conditional on LIN and LIFT. K-OSC (a) re-derives uniqueness for m = 2 independently.

Availability at Λ-L is therefore:
- a tamed complex structure commuting with F exists iff E is positive definite, and it is then J_F;
- on T at αμ = 1/d it fails on V_null;
- on Z it exists, and is bounded on K (H-top).

### 6.2 Node AV-H (right-H structures on the lift) [M-HERE]

Setting: one elliptic frequency eigenspace W ⊗ R², with W the A-eigenspace of real dimension m. F's commutant there is M_m(C) = {X ⊗ 1 + Y ⊗ j}, and J_F = 1 ⊗ j is central (EVIDENCE §5).

1. **Existence.**
   - A right-H structure (I, J, K) commuting with F lies in M_m(C). So I, J, K and J_F generate a unital image of H ⊗_R C ≅ M_2(C) in M_m(C). C^m is then an M_2(C)-module, so m = 2n is even.
   - Conversely, for m = 2n, M_m(C) ≅ M_2(C) ⊗ M_n(C) contains H ⊗ 1, via the quaternion units i σ_z, i σ_y, i σ_x with i = J_F.
   - So **a right-H structure commuting with F exists on a frequency eigenspace iff its multiplicity is even.**
2. **On the carrier.**
   - Distinct eigenvalues a of A give distinct θ (a = 2 cos θ), so F's commutant on V_rest is the direct sum of the M_{m_a}(C).
   - With M = I_6, m_a = 6 × (spatial multiplicity of a), which is even. So H-desc exists on V_rest on T.
   - On Z the same holds fibrewise in the spectral representation; this is at derivation level and not written out in detail.
3. **Symmetry group.** For an h-unitary choice of (I, J, K), G_H is the unitary part of the centralizer of M_2(C) in M_2(C) ⊗ M_n(C), that is of 1 ⊗ M_n(C). So **G_H ≅ U(n)**, as stated in PLAN §2.
4. **No tamed member.** No right-H structure commuting with F has I tamed (EVIDENCE §5, one-line proof).
5. **Dynamics inside G_H (used in §7).**
   - On each elliptic frequency, F = cos θ + J_F sin θ, and the principal-branch generator is Θ = log F = θ(A) J_F.
   - Both commute with I, J and K, since J_F is central in M_m(C) and θ(A) is scalar on the eigenspace. Both are h-unitary. So **F ∈ G_H and e^{tΘ} ∈ G_H for every t**.
   - Neither lies in G_R when sin θ ≠ 0, since F = (cos θ) 1 ⊗ 1 + (sin θ) 1 ⊗ j is not of the form X ⊗ 1.

### 6.3 Node AV-C (the Λ-C analogue) [M-HERE]

Let e^{tA} be a continuous one-parameter group of reversible maps of R-, C- or H-QT, read on the theory's own vector space (O(N), U(N), Sp(N)), with A skew-adjoint.

1. **Availability in all three theories.**
   - On (ker A)^⊥, |A| = (−A²)^{1/2} is invertible and commutes with A.
   - J_dyn = A |A|^{−1} satisfies J_dyn² = −1, commutes with A and with e^{tA}, and is linear over the theory's scalars.
   - It is the unique such J with −J A positive definite on (ker A)^⊥, by the argument of K-OSC (a) with g replaced by |A|.
   - **So every three-fold-way theory with a non-trivial continuous evolution carries a dynamics-defined complex structure off ker A.**
   - In R- and H-QT it is not central (their centres are R; K-QUAT), so it does not make the theory complex.
2. **The Λ-C null sector.** J_dyn is undefined on ker A. In real QT of odd N, every antisymmetric A is singular, so **ker A ≠ 0 for every continuous evolution**: the obstruction is unavoidable there.
3. **Relation to the central structure in complex QT.**
   - With e^{tA} = e^{−i(H − c)t}, A = −i(H − c) and J_dyn = −i sgn(H − c) on (ker(H − c))^⊥.
   - It agrees (up to sign) with the central i exactly when H − c is semidefinite, that is, when c ≤ min spec H or c ≥ max spec H. Two cases:
     - c at an end of the spectrum: ker A is the ground (or top) eigenspace, a null sector on which J_dyn is undefined; this is the Λ-C analogue of the massless point;
     - c strictly beyond the end: ker A = 0, and J_dyn = ∓i on the whole space.
   - **The positive-frequency choice at Λ-C is the agreement of the dynamics-defined complex structure with the central one.** At Λ-L it is the taming orientation of Theorem 1.
4. **Reading.**
   - A dynamics-defined complex structure is undefined on ker A (at Λ-L, on V_null), and ker A is non-zero for every evolution of odd-N real QT. It can be zero: in even-N real QT with non-degenerate A, or in complex QT with H − c invertible. A central complex structure has no such sector.
   - OI's lift supplies only the dynamics-defined kind (COMPLEX-CARRIER-1).
   - This is recorded as assumption-watch marker **AW-CPHYS-1** (§12).

## 7. Q-SEL (frozen order: CX-OSC, CX-COMP, CX-PHASE, CX-EOBS)

**Notation.**
- Three-way cells give, per alternative, holds / fails / INAPPLICABLE, then the PLAN §6 value.
- Q1, Q3, Q3e, Q4 and Q5 use AOP-KIN's scheme (EVIDENCE §2).
- Every Λ-L cell carries LIN (approximate), LIFT and H-bridge (PLAN §3) and is REPRESENTED-ONLY (Q5).

### 7.1 CX-OSC (reversible oscillation)

- **Applicability.**
  - INAPPLICABLE(T, αμ = 1/d): E is only semidefinite and the drift mode grows (COMPLEX-CARRIER-1 Proposition 4).
  - Applicable on T for abs(αμ) < 1/d, and on Z for abs(αμ) ≤ 1/d: E is positive definite on l², since ±2 are not eigenvalues of A there (Theorem 1Z).
  - The observed massless point a(0) = 2 (PLAN §3) is therefore exactly where CX-OSC is INAPPLICABLE on every finite torus.
- **Flags.**
  - IMPORT: no. The property and formalization name none of the listed terms. Of the frozen motivation, the positive-frequency construction (Ashtekar–Magnon, [O]) was not confirmed and is not used.
  - RESTATES-FIELD (Λ-L form): no; the clause holds for R-desc, C-desc and H-desc alike (K-OSC (c)).
  - RESTATES-H-ZM: not applicable (no null handling).
  - Scope: R-, C- and H-desc where applicable; INAPPLICABLE on T at αμ = 1/d.
- **Q1.** INDEPENDENT: I-1 to I-6 hold for the motivation used. This agrees with AOP-KIN's PK-SYM Q1.
- **Three-way cell (Λ-L).**
  - Condition 1 holds for C-desc.
  - By K-OSC (c) the clause, a property of (F, ω, E), holds for R-desc and H-desc as well, so no alternative fails.
  - **Value: SEL-NONE**, scope T (abs(αμ) < 1/d) and Z (abs(αμ) ≤ 1/d), all three descriptions; INAPPLICABLE on T at αμ = 1/d. M-HERE.
- **Verdict.** As disclosed in advance (PLAN §8): **CX-OSC is SEL-NONE by K-OSC (c) and rejected as a selector** (frozen rejection criterion). Reversible oscillation makes the complex structure J_F *available* (Theorem 1); it does not *select* it over a real or quaternionic description of the same dynamics.
- **Q3 (reported).**
  - Clause "no runaway" (E ≥ 0 away from the parabolic points): SUPPORTED by the observation of bounded long-wavelength propagation. A5-PHYS §5.1 ties instability to abs(αμ) > 1/d.
  - Clause "positive definite" (no drift at k = 0): PARTIAL; no observation of the absence of uniform drift was located beyond H-ZM's gauge reading.
  - Weakest clause: PARTIAL.
- **Q3e.** CONSISTENT. **Q4.** REC-UNVERIFIED (as PK-SYM: conditional on A5, positivity and H-PF). **Q5.** Λ-L, REPRESENTED-ONLY.

### 7.2 CX-COMP (local tomography and composition)

- **Flags.**
  - IMPORT: no. AOP-KIN scored Q1 INDEPENDENT for PK-LOC and FP-3, and no new source changes the motivation.
  - RESTATES-FIELD (Λ-C, state-space clause): no; on the theories where it applies, classical theory and boxworld also satisfy local tomography (AOP-KIN cells).
  - RESTATES-H-ZM: not applicable.
- **Q1.** INDEPENDENT (reused: PK-LOC, FP-3).
- **Reading of the clause.**
  - PK-LOC fixes K_AB = K_A K_B, and FP-3's same-theory clause requires the composite to be a system of the same theory.
  - The clause is existential over the theory's systems, whose dimensions K(N) are fixed by the definitions. So it is meaningfully tested on R and H without fixing a form of the composite.
  - A1 §3 item 4 is respected: no alternative is excluded untested.
- **Three-way cell (Λ-C, three-fold way, two-qubit composite) [M-HERE, exact].**
  - Complex: K(N) = N²; K_A K_B = 4 · 4 = 16 = K(4). **Holds** (C^2 ⊗ C^2).
  - Real: K(N) = N(N + 1)/2 ∈ {1, 3, 6, 10, 15, …}; K_A K_B = 3 · 3 = 9 is not of that form. **Fails**: no real system can be a locally tomographic composite of two rebits.
  - Quaternionic: K(N) = N(2N − 1) ∈ {1, 6, 15, 28, 45, …}; K_A K_B = 6 · 6 = 36 is not of that form (2N² − N − 36 = 0 gives N = 4.5). **Fails**: no quaternionic system can be a locally tomographic composite of two quaternionic qubits.
  - Uniqueness (condition 3): the surviving theory is complex QT, unique up to unitary gauge and one global transpose (O-5).
  - **Factor reading SF.** The count assumes that a same-theory composite is a single factor, the state space of one M_N(K).
    - If direct sums (superselection sectors) are admitted, then 9 = 6 + 3 (real N = 3 and N = 2) and 36 = 28 + 6 + 1 + 1 (quaternionic N = 4, N = 2 and two N = 1), and the count excludes neither R nor H.
    - KF-C fixes the field of the *elementary* state space ("the state space of a matrix algebra over a field"); it does not fix that a composite is a single factor, so SF is not derived from it.
    - SF ("a same-theory composite is the state space of a single matrix algebra M_N(K)") lies outside the freeze and enters M, as RT does for CX-PHASE.
    - Whether direct-sum composites satisfy the other clauses (product preparations and effects, local tomography) was not checked; nothing is claimed about it.
  - **Value: SEL-C at Λ-C on the three-fold way, modulo M = {SF}**, scope R, C, H; none INAPPLICABLE.
- **FP-3 lead (recorded as instructed).**
  - Read FP-3 with N_AB = N_A N_B, the product of the parts' capacities. Then the quaternionic composite of two qubits has N_AB = 4 and K_AB = K(4) = 28 < 36 = K_A K_B, so product preparations alone cannot be accommodated.
  - That reading adds a premise outside the freeze (N_AB = N_A N_B) and is not used. The cell above is decided without it, by PK-LOC with FP-3's same-theory clause.
- **Where the H exclusion rests.**
  - It rests on FP-3's same-theory clause, which AOP-KIN scored PARTIAL ("stated as part of the framework, with no support named").
  - Barnum, Graydon and Wilce (arXiv:1606.09331, abstract, confirmed) construct composites unifying real, complex and quaternionic quantum theory. Those composites need neither tomographic locality nor purity preservation, and in them "the information capacity … of a composite is greater than the product of the capacities of its constituents".
  - Dropping PK-LOC therefore admits composites of quaternionic systems. The H exclusion needs both PK-LOC and the same-theory clause.
- **Full KF-C class (reported, not deciding; OQ-2).**
  - It holds for classical theory and boxworld (AOP-KIN cells).
  - For spin factors other than the real and complex qubits, and for other polytopes, it is not determined by the definitions (no composite is fixed).
  - So on the full class the value is SEL-W(classical, complex, boxworld, …), with those theories untested.
- **Co-premises used.** FP-1 (the state space is a vector space and K its dimension), FP-2 (finite K) and FP-3. Set Σ_COMP = {PK-LOC, FP-3, FP-1, FP-2}; M = {SF}.
- **Q3.** PK-LOC PARTIAL; FP-3 PARTIAL, including the load-bearing same-theory clause; FP-1 SUPPORTED; FP-2 PARTIAL (Λ-C use). The set is eligible at least PARTIAL, not SUPPORTED.
- **Q3e.** PK-LOC: OBSERVED relative to Hilbert-space QM with the tensor-product rule for independent sources (E-NET; real versus complex only). For H: OPEN, with no confirmed observation within the bound.
- **Q4.** OPEN relative to (viii) (PK-LOC, FP-3); FP-2 OPEN at Λ-C.
- **Q5.** Λ-C. Not Λ-F: R-, C- and H-QT have continuous state spaces (K-POLY).

### 7.3 CX-PHASE (phase relationships)

- **Flags.**
  - IMPORT (PLAN §5): no. P_b is defined operationally, as the reversible maps preserving outcome probabilities, and the motivation reads phase as shift versus delay, which PLAN §5 excludes from IMPORT.
  - RESTATES-FIELD (Λ-C, state-space clause): no. On the full class (below) the clause has content, since deciding it takes a computation, not a definition, and the motivation is an observation.
- **Q1: NOT-INDEPENDENT (I-1).**
  - AOP-KIN's I-1, reused as written (EVIDENCE §2), bars a motivation that names, among others, "interference" as its reason.
  - CX-PHASE's frozen motivation is interferometric fringe position versus delay. The PLAN §5 carve-out applies to the IMPORT flag only, not to Q1.
  - This is the skeptical reading of a favourable branch (§A.31). The alternative reading, with I-1 satisfied because the fringes are classical-wave observations, is reported in §10 and does not change the outcome.
- **Three-way cell (Λ-C, three-fold way, N ≥ 2) [M-HERE, exact].** Here b is a complete projective measurement in a basis (e_k).
  - Complex, reversible maps ρ ↦ UρU*, U ∈ U(N): preserving every outcome probability forces U e_k = e^{iφ_k} e_k. So P_b ≅ U(1)^N / U(1) ≅ U(1)^{N−1}: connected, abelian, and non-trivial on non-extreme states. **Holds.**
  - Real, O ∈ O(N): O = diag(±1), so P_b is finite and its identity component is trivial. **Fails** (not both connected and non-trivial).
  - Quaternionic, U ∈ Sp(N): U = diag(q_k) with unit quaternions q_k, so P_b ≅ Sp(1)^N / {±1}: connected and non-trivial, but **not abelian**. **Fails.**
  - **Hidden hypothesis RT.**
    - The complex cell holds only if the reversible maps of complex QT are the unitary conjugations.
    - The global transpose is an affine automorphism of the single-system state space, induced by complex conjugation in the basis of b. If it is admitted, it preserves every outcome probability of b, and P_b ≅ U(1)^{N−1} ⋊ Z_2 is neither connected nor abelian: the complex cell fails.
    - RT states that the reversible maps of complex QT exclude the antiunitary ones. It could be justified by complete positivity on composites, or by reachability from the identity. It lies outside the freeze and enters M.
  - **Value: SEL-C at Λ-C on the three-fold way, modulo M = {RT}**; scope R, C, H; none INAPPLICABLE.
- **Full KF-C class (reported).**
  - Balls of dimension d with reversible group SO(d): P_b ≅ SO(d − 1), which is connected, and abelian and non-trivial only at d = 3. With O(d), the same RT issue arises at d = 3.
  - Classical theory: P_b is trivial, so it fails. Polytopes: finite groups, so they fail.
  - So, modulo RT, the clause picks exactly the complex theories on the full class.
- **Λ-L reading.** The frozen reading is "the flow e^{tJ} on the lift", read on §2's objects as "the phase flow e^{tJ_F} is an admitted symmetry".
  - By §6.2 item 5, it fails for R-desc and holds for C-desc and H-desc.
  - **Value: SEL-W(C, H)** on V_rest (T, abs(αμ) ≤ 1/d) and on Z (with H-top, for boundedness of the flow). On V_null, C-desc and H-desc are INAPPLICABLE. REPRESENTED-ONLY.
  - **Scope of the R-desc failure.** It holds only because PLAN §2 defines G_R as the internal field-index symmetries {X ⊗ 1}, which by definition exclude F and its flow. A real description that admits its own time evolution as a symmetry is not excluded. The cell concerns representation, not physical selection.
- **Q3.** PARTIAL: a motivation is stated, but no source naming the observation was confirmed within the bound (the statements of Peres and of Kaiser et al. were not read).
- **Q3e.** OPEN within the bound.
- **Q4.** NOT-SUPPLIED for the present access, since there is no continuous phase group (K-POLY, O-4). The open finding of #914 c.7286848840 on `permTheory` versus `substratumClass` concerns a quarter phase, not a continuous group. OPEN at Λ-C.
- **Q5.** Λ-C; the Λ-L reading is REPRESENTED-ONLY.
- **Eligibility.** Not eligible (Q1). Its cells are reported and fire no rule.

### 7.4 CX-EOBS (observability of energy)

- **Formal content (BMU, confirmed).**
  - Definition 30: "an energy observable assignment is an injective linear map φ : g_A → A* such that the observable φ(X) is conserved under the time evolution generated by X, but not under all time evolutions unless X = φ(X) = 0". Energy is observable if g_A ≠ {0} and such a φ exists.
  - Postulate 4: "Energy is observable on every system."
- **Flags.**
  - IMPORT: no. Definition 30 names none of the listed terms, and the frozen motivation is Noether's theorem and Hamiltonian mechanics.
  - RESTATES-FIELD (Λ-C, state-space clause; full KF-C class): **not flagged.**
    - The clause picks exactly the complex theories on the full class (below).
    - But its motivation supports more than that equivalence: the generator–observable correspondence of classical Hamiltonian mechanics and Noether's theorem, which BMU name.
    - This verdict rests on the motivation clause of the flag (§10).
- **Q1.** INDEPENDENT.
  - I-1: the frozen motivation names no target. BMU's §VI begins from the quantum Hamiltonian as an example, but the motivation given for the postulate is Noether's theorem and classical mechanics, which is the frozen one.
  - I-2: stated in BMU. I-3: as frozen.
  - I-4, I-5, I-6 hold. BMU relate Definition 30 to Alfsen–Shultz's dynamical correspondence but state no equivalence with the motivating principle.
- **Three-way cell (Λ-C, three-fold way)** [complex and real: M-PUB, BMU Theorem 31 proof and Theorem 39; quaternionic: M-HERE].
  - Complex: holds. Take X = −i[H, ·] with H traceless. Then φ(X) = tr(H ·) is linear and injective, conserved under X, not conserved under all evolutions unless H = 0, and not the normalization (exact; BMU Theorem 31).
  - Real: fails.
    - N = 2 (the 2-ball): g = so(2), and φ(X) ∘ X = 0 forces φ(X) to be a multiple of the normalization (BMU, main text).
    - N ≥ 3: "Theorem 39. Energy is not observable on any N-level real quantum mechanics state space."
  - Quaternionic: fails [M-HERE: this report's dimension count, following the method of BMU's proof].
    - N = 2 (the 5-ball, group ⊇ SO(5)): dim so(5) = 10 > 6 = dim A, so no injective linear φ exists.
    - N ≥ 3: g ⊇ sp(N), and dim sp(N) = N(2N + 1) > N(2N − 1) = dim A.
  - Uniqueness: complex QT (BMU Theorem 31: all SU(N) conjugations are reversible). The global transpose does not affect the cell, since Definition 30 depends only on the Lie algebra g_A.
  - **Value: SEL-C at Λ-C on the three-fold way**; scope R, C, H; none INAPPLICABLE.
- **Postulates 1–3.**
  - They hold for R-, C- and H-QT (BMU Theorem 23, "if" direction), so they do no excluding work on the deciding class. They serve only to reduce a general GPT to the Jordan list, and are therefore not members of the deciding set.
  - Their scores, against the freeze of E1 §2:
    - BMU-1: Q1 NOT-INDEPENDENT (I-1: its motivation is that information theory and statistical mechanics "share desirable … properties with those supported by quantum theory"); Q3 PARTIAL.
    - BMU-2: Q1 INDEPENDENT; Q3 PARTIAL.
    - BMU-3: Q1 NOT-INDEPENDENT (I-1: "based on the notion of multi-slit interference"); Q3 PARTIAL.
    - All three: Q3e CONSISTENT, Q4 OPEN.
- **Full KF-C class (reported).** On the enumerated KF-C class the cells follow directly, without BMU-1 to BMU-3:
  - Classical theory fails only through "g_A ≠ {0}": in finite dimension classical reversible dynamics is a discrete group, which BMU call "an artifact of our finite-dimensional setting".
  - Spin factors with reversible group SO(d) fail for d ≥ 4, since dim so(d) = d(d − 1)/2 > d + 1 = dim A; d = 2 fails by BMU's d = 2 argument; d = 3 holds. [M-HERE for the count]
  - Polytopes fail (finite groups, g_A = {0}).
  - "Modulo BMU-1 to BMU-3" (Theorem 23; BMU-1 and BMU-3 NOT-INDEPENDENT) is needed only to extend the statement from the enumerated class to general GPTs, and is meant only for that extension.
- **Load-bearing clauses (pressure, §10).**
  - BMU's exclusions of R and H use the linearity of φ (dimension counting, and the real-case argument through linear combinations of generators) and finite dimension.
  - Linearity is supported by the frozen motivation: in Hamiltonian mechanics the correspondence between generators and observables is linear ("larger values of E correspond to 'faster' time evolution", BMU §VI).
- **Λ-L reading.** The frozen reading is H(x) = ½ω(Θx, x), with Θ = log F on the branch θ ∈ (0, π).
  - H is defined from (F, ω) alone, so it holds identically for R-, C- and H-desc (K-OSC (c)): **SEL-NONE**.
  - INAPPLICABLE(T, αμ = 1/d): the branch θ ∈ (0, π) excludes θ = 0 (V_0) and θ = π (V_π).
  - **Node N-OE resolved.** With g(x, y) = ω(J_F x, y) = E(s(A)^{−1} x, y) (Theorem 1), H(x) = ½ g(θ(A) x, x) = ½ E(θ(A) s(A)^{−1} x, x), and θ/s > 0 on (0, π). So H is positive definite exactly when E is. **At Λ-L the energy-observability reading and CX-OSC have the same content**, and both are SEL-NONE.
- **Co-premises used.** FP-1 (A, A* and the linear structure of Definition 30) and FP-2 (finite dimension, used by the dimension counts and by Theorem 39's setting). Set Σ_EOBS = {CX-EOBS, FP-1, FP-2}; M = ∅.
- **Q3.**
  - CX-EOBS: SUPPORTED.
    - Clause "non-trivial continuous reversible time evolution": supported by the continuity of time evolution (cf. AOP-KIN, PK-CONT continuity clause SUPPORTED).
    - Clause "generator ↔ conserved observable, linear": supported by Noether's theorem and Hamiltonian mechanics, named by BMU, a physical principle with confirmed consequences beyond the target.
  - FP-1 SUPPORTED; FP-2 PARTIAL.
  - **The set is eligible at least PARTIAL, not SUPPORTED**, because of FP-2 (§10 item 3).
  - **Tension, recorded beside the score.** The SUPPORTED score rests on Noether's theorem and Hamiltonian mechanics, yet classical theory, the setting of that support, fails Postulate 4 in finite dimension (full-class cells, above). The support lies in infinite-dimensional classical mechanics, which the finite-dimensional formalization does not contain. Eligibility is unchanged at PARTIAL.
- **Q3e.** CONSISTENT. A candidate distinguishing test, the observed agreement of spectral line frequencies with independently measured energy differences, was not located in a confirmed source within the bound; it is recorded as a lead only (§12).
- **Q4.** NOT-SUPPLIED for the present access: a non-trivial continuous reversible group is required, and the present access supplies none (K-POLY; O-4; on either kernel object named in the open finding of #914 c.7286848840). OPEN at Λ-C.
- **Q5.** Λ-C; the Λ-L reading is REPRESENTED-ONLY.
- **Independent prediction.** None located. "A measurable generator for every continuous symmetry" is the postulate itself, and its consequence for symmetries is shared by classical mechanics, which the frozen dossier excludes.

## 8. Sets (PLAN §9 step 4)

| Set | Level, scope | Value | M | Eligible at least | Decisive CX member |
|---|---|---|---|---|---|
| Σ_COMP = {PK-LOC, FP-3, FP-1, FP-2} | Λ-C; R, C, H | SEL-C | {SF} | PARTIAL (PK-LOC, FP-3, FP-2) | CX-COMP |
| Σ_EOBS = {CX-EOBS, FP-1, FP-2} | Λ-C; R, C, H | SEL-C | ∅ | PARTIAL (FP-2) | CX-EOBS |
| Σ_PHASE = {CX-PHASE, FP-1, FP-2} | Λ-C; R, C, H | SEL-C | {RT} | not eligible (Q1) | CX-PHASE |
| {CX-OSC} | Λ-L | SEL-NONE | LIN, LIFT, H-bridge | PARTIAL | none |
| {CX-PHASE (Λ-L), CX-EOBS (Λ-L), CX-OSC} | Λ-L | SEL-W(C, H) | LIN, LIFT, H-bridge | not eligible (CX-PHASE Q1) | CX-PHASE |

- Unions of the Λ-C sets select nothing beyond their members.
- No Λ-L set reaches SEL-C. By §6.2 item 5, none can through clauses on (F, ω, E) and the dynamics' own flow: such clauses never exclude H-desc. They exclude R-desc only because PLAN §2 defines G_R as internal field-index symmetries {X ⊗ 1}, which exclude F by definition; a real description admitting its own time evolution as a symmetry is not excluded. The Λ-L rows concern representation, not physical selection.
- B0 (AOP-KIN's Σ_MM, SEL-Q on KF-C ⇒ SEL-C at Λ-C modulo {FP-4}) is reported only and fires no rule.

## 9. Q-NULL (PLAN §9 step 5)

| Cell | T at αμ = 1/d | T, abs(αμ) < 1/d | Z | Λ-C |
|---|---|---|---|---|
| CX-OSC (SEL-NONE; reported per A1) | INAPPLICABLE | ABSENT | ABSENT | — |
| CX-COMP (SEL-C) | — | — | — | ABSENT: the clause involves no dynamics |
| CX-PHASE (SEL-C modulo RT; not eligible) | Λ-L reading SEL-W(C, H): BLOCKED on V_null (J_F and its flow do not exist there; C-desc and H-desc INAPPLICABLE) | ABSENT | ABSENT, with H-top (the flow is bounded on K, not on l²) | ABSENT |
| CX-EOBS (SEL-C) | Λ-L reading INAPPLICABLE | ABSENT (Λ-L reading SEL-NONE) | ABSENT (SEL-NONE) | HANDLED: the selected structure is the central i of complex QT, defined on ker A; the dynamics-defined J_dyn of §6.3 is not used |

**Q-NULL result.**
- The Λ-C selections avoid the null-mode obstruction because they select a central complex structure, not a dynamics-defined one (§6.3, AW-CPHYS-1).
- They say nothing about OI's lift. On T at αμ = 1/d, the obstruction of COMPLEX-CARRIER-1 Proposition 3 stands, and no candidate removes or handles it.
- No candidate uses or restates H-ZM.

## 10. Pressure tests (PLAN §10), applied to every favourable answer

| Favourable answer | 1 Import | 2 R/H countercheck | 3 Hidden hypotheses | 4 Linearity | 5 Null sector |
|---|---|---|---|---|---|
| CX-COMP SEL-C | none (AOP-KIN Q1) | weakening "local" to "bilocal" tomography admits real QT (Hardy–Wootters); the frozen motivation ("experiments on separated parts … suffice") fixes the local form, so the variant is less motivated, not equally motivated; dropping PK-LOC or the same-theory clause admits composites of quaternionic systems (BGW) | FP-1, FP-2, FP-3 both clauses; the comparison class (finite N, three-fold way); **SF** (single-factor composite), load-bearing and in M | none (FP-1 operational affinity; no A5) | ABSENT at Λ-C; says nothing about the lift |
| CX-PHASE SEL-C (cell) | I-1 fails (above); alternative reading recorded | real QT has no continuous phase shifter at fixed path probabilities; quaternionic phase shifters do not commute | **RT** (excluding the global transpose) is load-bearing for the complex cell | none | ABSENT at Λ-C; BLOCKED for the Λ-L reading on V_null |
| CX-EOBS SEL-C | none; BMU's prose starts from the quantum Hamiltonian, but the stated motivation is Noether and classical mechanics | dropping linearity of X ↦ φ(X): BMU's R and H exclusions use it, so a non-linear association is not excluded by them; linearity is supported by the same motivation (Hamiltonian mechanics), so the variant is less motivated | **FP-2** (finite dimension): BMU's setting; the classical exclusion is "an artifact" of it; the dimension counts need it | none | HANDLED at Λ-C (central i); nothing about the lift |
| CX-EOBS Q3 SUPPORTED | as above | as above | the four BMU properties (injective, conserved, non-trivial, linear) are each named in BMU §VI with the Hamiltonian-mechanics motivation | none | — |
| CX-EOBS not flagged RESTATES-FIELD | the clause picks exactly complex on the full class; only the motivation clause of the flag prevents the flag | — | — | — | — |

**Alternative Q1 reading for CX-PHASE.** If I-1 is read as satisfied (classical-wave fringes), CX-PHASE becomes eligible at least PARTIAL (Q3 PARTIAL), with M = {RT}: rule 4 at best. The first match (§11) is unchanged.

**Fixed point (§A.31).** Pass 1 produced the findings of §12. Passes 2–4 re-checked, respectively:
- the hidden hypotheses of each favourable cell: CX-COMP and CX-EOBS do not depend on the transpose, since K values and Lie algebras are unaffected by it;
- the level and linearity of every cell: no Λ-C cell uses A5 or the lift, and every Λ-L cell carries LIN, LIFT and H-bridge;
- the BMU quaternionic qubit case: Sp(2)/{±1} ≅ SO(5), and dim 10 > 6.

None produced a NEW finding, and the investigation stopped there.

## 11. Outcome (PLAN §8, first match, under amendment A1)

- **Rule 1.** Does not fire: the E1 controls pass, with K-IMP passing under A1.
- **Rule 2.** Does not fire: no eligible set is SEL-NOTC.
- **Rule 3.** Does not fire: every eligible Λ-C SEL-C set contains a PARTIAL member (FP-2 in both; PK-LOC and FP-3 in Σ_COMP), and Σ_COMP also has M = {SF}.
  - **Disclosure.** FP-2 is scored PARTIAL for its Λ-C use in the reused AOP-KIN scores (E1 §2), and AOP-KIN's scheme scores it as a member of any set that uses it. Rule 3 was therefore unreachable for any finite-dimensional Λ-C set before any cell was scored, although PLAN §8's dry run listed it as reachable via CX-COMP. This is a property of the reused scores fixed in advance, not a choice made after the outcome.
- **Rule 4 fires.**
  - **SELECTED-MODULO(Σ_EOBS, Λ-C, three-fold way, M = ∅).**
    - Observability of energy (BMU Definition 30) selects complex quantum theory over real and quaternionic quantum theory of every finite N, by a published theorem (M-PUB).
    - The set is eligible at PARTIAL through FP-2 (finite dimension at Λ-C, PARTIAL); CX-EOBS itself is Q3 SUPPORTED.
    - Q-NULL HANDLED. Q4 NOT-SUPPLIED for the present access, OPEN at Λ-C.
  - **SELECTED-MODULO(Σ_COMP, Λ-C, three-fold way, M = {SF}).**
    - Local tomography with same-theory composition selects complex QT over real and quaternionic QT already at two qubits, by exact counting (M-HERE), provided a same-theory composite is a single factor (SF).
    - The set is eligible at PARTIAL through PK-LOC, FP-3's same-theory clause and FP-2.
    - Q-NULL ABSENT. Q4 OPEN.
  - **On the full KF-C class:**
    - Σ_EOBS excludes everything but complex QT on the enumerated class; classical theory is excluded only through finite dimension. Extending this to general GPTs is modulo BMU-1 to BMU-3.
    - Σ_COMP leaves classical theory and boxworld, and leaves other theories untested.
- **Gating (rule 7).** The remaining undetermined items (CX-PHASE's Q1 reading; the full-class cells for spin factors and polytopes under CX-COMP) do not change the first match, resolved either way.
- **Verdict line.** **SELECTED-MODULO** at Λ-C (two sets; three-fold way), under amendment A1.
  - **Mathematical representation:** at Λ-L the complex structure J_F is available (Theorem 1), but no frozen candidate selects it. No clause built from the dynamics alone excludes H-desc. Clauses admitting the dynamics' own flow exclude R-desc only as PLAN §2 defines it (internal field-index symmetries {X ⊗ 1}, which exclude F by definition); a real description admitting its own time evolution as a symmetry is not excluded.
  - **Physical justification:** the strongest is observability of energy (Q3 SUPPORTED). It rests on the linearity of the generator–observable correspondence and on finite dimension (PARTIAL). Local tomography and same-theory composition are PARTIAL.
  - **Physical availability in OI:** neither selecting principle is supplied by the present access (CX-EOBS NOT-SUPPLIED; CX-COMP OPEN). Both are OPEN at Λ-C.
  - **Not a derivation of complex quantum mechanics from OI, and not a no-go** for principles outside the list, sources outside the bound, or extended interfaces. The null-mode obstruction on OI's lift is untouched.

## 12. Productivity test (PLAN §11) and findings

**Gem**, on the grounds marked NEW; each is stronger than the baseline of EVIDENCE §3.

- **NEW: Λ-L cannot separate C from H through the dynamics (§6.2 item 5).**
  - F and its flow lie in G_H, so every clause built from (F, ω, E) and the dynamics' own flow holds for H-desc.
  - Excluding H-desc at Λ-L needs admitted symmetries beyond the dynamics. In its full form ("G is the whole ω-preserving commutant") that is FIELD+ (Λ-L), which is RESTATES-FIELD; as a principle it is the symmetry-completeness hypothesis noted for AOP-INTERFACE-2 (PLAN Scope).
  - Assumption-watch marker **AW-CPHYS-2**: a Λ-L selection of the complex over the quaternionic description is a no-restriction premise of FP-4 type.
- **NEW: dynamics-defined versus central complex structure (§6.3).**
  - Every R-, C- and H-QT with a non-trivial continuous evolution carries a dynamics-defined J off ker A.
  - That J is undefined on ker A, which is non-zero for every evolution of odd-N real QT. In complex QT it coincides with the central i exactly when H − c is semidefinite; with c at a spectral end, ker A is the ground (or top) eigenspace.
  - OI's lift supplies only the dynamics-defined kind, and the null-mode obstruction is a property of that kind. Marker **AW-CPHYS-1**.
- **NEW: CX-COMP's quaternionic cell by exact counting (§7.2).**
  - No quaternionic system has K = 36 and no real system has K = 9. So local tomography with same-theory composition excludes H and R at two qubits, without fixing the composite's form, under the single-factor reading SF (in M; with direct sums admitted the count excludes neither).
  - The H exclusion rides on FP-3's same-theory clause (PARTIAL).
  - The coordinator's FP-3 lead (K_AB = 28 < 36 under N_AB = N_A N_B) is recorded and not used.
- **NEW: CX-PHASE depends on excluding the transpose (§7.3).** The phase-group principle selects C only modulo RT; with the global transpose admitted, complex QT fails it.
- **ELABORATING: N-OE (§7.4).** The Λ-L energy reading equals ½E(θ(A)s(A)^{−1}·, ·): it has the same positivity content as CX-OSC and the same INAPPLICABLE point.
- **ELABORATING: AV-H (§6.2).** Right-H structures exist iff the multiplicity is even, and G_H ≅ U(n).
- **CONFIRMING: CX-EOBS (§7.4).** BMU's theorem was confirmed against the text and scored, and its load-bearing clauses (linearity, finite dimension) were located.
- **CX-OSC.** SEL-NONE, as disclosed, and INAPPLICABLE exactly at the observed massless point on every finite torus (ELABORATING EVIDENCE §5).
- **Leads (not scored).**
  - L-1: the agreement of spectral line frequencies with independently measured energy differences, as a possible Q3e test of CX-EOBS.
  - L-2: Peres's commuting-phase test and Kaiser et al.'s neutron-interferometric search, as Q3e for CX-PHASE's abelian clause, if their statements are confirmed.
  - L-3: whether OI's induced theories at Λ-C admit a non-trivial continuous reversible group, which is CX-EOBS's precondition (#914 rows 6, 8, 9).
- **Correctness and consistency (§A.23).** All results are on the consistency axis; correctness bands are unchanged.

## 13. What this report does not establish

- A derivation of complex quantum mechanics, or of a complex structure, from OI's substratum or interface; or that any candidate holds in nature.
- The adoption of any candidate, co-premise, RT, H-top, H-PF or H-ZM (§A.50 item 6).
- That a Λ-C selection is a selection for OI's lift, or anything about the null modes of that lift.
- A no-go for principles outside the list, sources outside the bound, infinite-dimensional settings or extended interfaces. An unreachable favourable verdict within this bounded plan is not a physical impossibility (owner, #914 c.7286622061).
- Any manuscript, posit, status or authorization change.

## 14. §A.42 item 8 trace (E2)

| Reference | Use | Class |
|---|---|---|
| #914 c.7286622061, c.7286848840 | authorization; amendment A1 and owner guidance (quoted) | provenance |
| PLAN.md, EVIDENCE.md at `76ff9eec`; A1 at `9485a486` (PR #1683) | the plan and amendment executed | support off `main`; lands with this report in the same unit |
| AOP-KIN r1 at `442fca84` | reused scheme and scores (PK-LOC, PK-CONT, PK-SYM, FP-1 to FP-5, CP-SUBS, I-1 list, E-NET) | support off `main`: a gap, closed when the accepted revision lands on `main` no later than this report, or by narrowing the cells that use it |
| A5-PHYS rev1.1 at `5990f8fa` | LIN status carried on Λ-L cells; §5.1 instability (CX-OSC Q3) | support off `main`: the same treatment |
| COMPLEX-CARRIER-1 REPORT-r2 (`main`) | Q-AV inputs; Λ-L cells; Q-NULL | support on `main`; partially verified, model-reviewed |
| arXiv:1403.4147v4 | CX-EOBS cell, co-premise scores | external published support, confirmed against the full text |
| arXiv:1606.09331 | CX-COMP pressure test | external published support, abstract confirmed |
| Peres 1979; Kaiser, George, Werner 1984 | leads only | bibliographic records confirmed; statements not used |
