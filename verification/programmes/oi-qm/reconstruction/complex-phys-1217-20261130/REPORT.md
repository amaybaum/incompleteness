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
