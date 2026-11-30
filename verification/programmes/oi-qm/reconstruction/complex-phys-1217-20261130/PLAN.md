# COMPLEX-PHYS under #1217: a physical principle selecting complex structure (plan)

## Status

- **Revision.** rev1, a minimal diff on rev0 at `58543b59` (PR #1683), applying the independent plan review's REVISE (R1–R9 and nits) as relayed by the coordinating session. Planning only.
- **Authorization of this plan.** #914 comment 7284869131, posted 2026-11-30T16:33:47Z from the account `amaybaum`, quoting the owner (`amaybaum`, coordinating session, 2026-11-30): "Approve lightweight planning for all three units, with AOP-KIN-2 and OI-INTERFACE-2 combined into one investigation." and "Planning is authorized immediately. Execution and premise adoption require separate approval." Its row 3 reads: COMPLEX-PHYS, "Identify a physically justified principle selecting complex structure.", accountable Issue #1217.
- **Owner scope text,** #914 comment 7285179493, posted 2026-11-30T16:45:27Z from the account `amaybaum`, quoting the owner:
  - "Build on #1217 and investigate whether complex structure follows from physically meaningful properties such as reversible oscillations, composition, phase relationships or energy."
  - "Distinguish mathematical availability from physical selection. Address the null-mode obstruction explicitly."
  - "Coordinate it with AOP-KIN to avoid duplicating the same mathematical work."
- **What executing it needs** (§A.45 rule 3, §A.50): a recorded owner execution approval naming the writer and a lane; an independent non-author acceptance of this exact committed plan; no conflicting writer on the unit's files. Nothing in §§5–10 starts before all three hold.
- **Files and branch.** `verification/programmes/oi-qm/reconstruction/complex-phys-1217-20261130/` (PLAN.md, EVIDENCE.md, later REPORT.md) on `research/complex-phys-1217-20261130` (PR #1683), from the drafting snapshot `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3` (§A.36, §A.43).
- **Register.** No premise is adopted, proposed for adoption or used as a premise of a result. Every candidate is a named provisional hypothesis under test (§A.29, "Introduce, then challenge"). `Main:n` and `SM:n` are lines at `D`.
- **Distinctions.**
  - *Availability is not selection.* A structure that exists, even uniquely, given the dynamics is available. A principle selects it only under §6.
  - *Three support levels (§A.29).* Mathematical (Q2), physical (Q3) and empirical (Q3e); none is inferred from another.
  - *Representation is not selection for OI.* Every Λ-L outcome label carries REPRESENTED-ONLY (AOP-KIN Q5).
  - *Order of work (owner, #914 comment 7278823197).* Physical property, motivation, formalization, derivation, independent test, assumption reduction. §4 is frozen before any cell is read.
- **Not done here.**
  - No premise, manuscript, posit or status change.
  - COMPLEX-CARRIER-1 is not re-proved, AOP-KIN is not re-scored, FP-4's physics is not scored, and H-ZM is not re-sourced.
  - A selection, if found, is a selection of a description at a named level. It is neither a derivation of quantum mechanics from OI nor a claim about ontology.

## Goal link (§A.47)

- **Item served.** #1217 (Foundational), and the open question it records (NQ1 of #1211):
  - a complex structure on the real lift must "cover the null modes, or exclude them on independent grounds";
  - "a complex structure that is mathematically available is not one derived from OI".

  Through #914 the unit bears on KF-C and on Main's open kinematics clause (Main:364, :574).
- **What the work would decide.** For each of the four named candidate principles:
  - whether, stated without the target, it selects complex structure over the real and quaternionic alternatives;
  - at which level, on which carrier, and modulo which premises;
  - what it does on the null sector.

  The work then fixes the first-match outcome of §8. No expected outcome is named, and the link is not revised once results are in.

## Scope and coordination

- **Excluded actions.**
  - No change to `papers/`, `book/`, Lean, the census registry, tools or workflows.
  - No CI dispatch, merge, Issue creation or board change.
  - Hand algebra and source reading only (OQ-4).
- **Not duplicated.**
  - **AOP-KIN** (#914; r1 at `442fca84`). Its scoring scheme (Q0–Q5, I-1 to I-6, SEL vocabulary, levels Λ-F, Λ-C, Λ-L, Λ-S; PLAN §§2 and 4, blob `7ddbfc4d`) and its scored cells (EVIDENCE §2) are reused by quotation and not re-scored. This unit adds only:
    - the quaternionic and Λ-L cells those rows lack;
    - lead L3;
    - the null sector.
  - **AOP-INTERFACE-2** (#914) owns FP-4 and the physical operations. FP-4 enters here only as a member of a modulo set, at AOP-KIN's score.
  - **OI-QM-BRIDGE-2** (#1211) integrates. This unit's results go to #1211 as a record only.
  - **COMPLEX-CARRIER-1, unit C and F-SLICE-HZM** (on `main`). Their theorems and H-ZM verdicts are inputs (EVIDENCE §1).
  - **A5-PHYS** (#1049; rev1.1 at `5990f8fa`). Its kinds-of-linearity verdict is an input (§3).

***

## 1. Questions (fixed)

- **Q-AV, mathematical availability.** On which carrier, and under which conditions, does a complex structure compatible with the dynamics exist, and when is it unique?
  - At Λ-L the answer is COMPLEX-CARRIER-1 (EVIDENCE §1), taken as input at its stated status.
  - Two nodes are added:
    - **AV-H:** the right-H structures (I, J, K) commuting with F on one elliptic frequency. Their existence is expected iff the complex multiplicity m is even, which holds for six components. The node also records the symmetry group they leave (§2).
    - **AV-C:** the Λ-C analogue. For a continuous one-parameter group e^{tA} of a real-QT system: the polar part of the generator A on (ker A)^⊥, and what plays the role of the null sector.
- **Q-SEL, physical selection.** For each candidate of §4, stated without the target: does it exclude the real and quaternionic alternatives of §2 on its carrier at its level? Each candidate is tested alone, and in sets of at most three candidates with co-premises.
- **Q-NULL, the null-mode obstruction.** For each carrier on which a candidate's cell is SEL-C or SEL-W, with the null sectors as recorded in EVIDENCE §1: does the candidate itself remove or handle the null sector? Each answer takes one label:
  - **ABSENT:** no null sector on that carrier at that level.
  - **HANDLED:** the candidate's own clauses fix the description on the null sector, as stated.
  - **REMOVED:** the candidate's own clauses exclude the null sector as unphysical.
  - **RESTATES-H-ZM:** the handling or removal is equivalent to H-ZM's content.
  - **BLOCKED:** none of these.
  - **UNDETERMINED.**

## 2. Levels, carriers and alternatives

- **Levels.** AOP-KIN's Λ-F, Λ-C, Λ-L and Λ-S. By K-POLY and O-4 (`permTheory`: no quarter phase), no continuous phase structure exists at Λ-F, so Λ-F claims are out of scope.
- **Carriers at Λ-L.**
  - T = (Z/L)^d and Z^d, six components per site, with F(u, v) = (v, Av − u) (COMPLEX-CARRIER-1 §1).
  - M = μ I_6 with μ = 1 componentwise is an assumption: no six-link rule is stated (A5-PHYS N-c).
  - A result on one carrier is not transferred to the other.
- **Alternatives at Λ-C.** Real, complex and quaternionic QT of equal N (the three-fold way) decide. The other KF-C countervalues are reported (OQ-2).
- **Alternatives at Λ-L.**
  - *Why a separate object is needed.* J_F is a function of F, hence central in F's commutant. On one elliptic frequency of complex multiplicity m, that commutant is M_m(C) = {X ⊗ 1 + Y ⊗ j} (j = J_F on one mode). No clause on (F, ω, E) can therefore separate descriptions.
  - *The defining object.* A description is fixed by its **admitted symmetry group G on the field index**, inside the ω-preserving commutant of F:
    - **R-desc:** the field read as real through its components; G_R = {X ⊗ 1 : X ∈ O(m)}.
    - **C-desc:** the J_F-linear field Φ (COMPLEX-CARRIER-1 §4); G_C = the unitary elements of M_m(C), ≅ U(m).
    - **H-desc:** a right-H structure (I, J, K) ⊂ M_m(C), which exists iff m is even; G_H = the elements of G_C commuting with I, J and K.
  - *Acceptance, on K-OSC's R⁴ (m = 2).* With I = diag(1, −1) ⊗ j, J = ε ⊗ 1 and K = σ_x ⊗ j (ε the quarter turn, σ_x the swap), G_R ≅ O(2), G_C ≅ U(2) and G_H = {cos t + J_F sin t} ≅ U(1). All three are non-empty and differ.

## 3. Linearity dependence

- **What A5-PHYS rev1.1 found** (§9, unreviewed):
  - fundamental linearity: not supported;
  - approximate linearity at the lift (O-lift): supported by observation, and delivered at d = 3, under its bridge rule, on record only by R_q about the mid-alphabet background, under the MS3 flag;
  - effective linearity of the law: automatic.
- **Consequence for every Λ-L result.**
  - It is stated for the **leading-order linear lift**.
  - It carries LIN (approximate), LIFT and H-bridge in its modulo set.
  - Any operational reading adds H-PF, and any interacting statement adds H-PF-int.
  - No Λ-L result is reported as fundamental.
- **Q-NULL on T is forced by observation.** Any lift reproducing M-8 is massless, a(0) = 2, which is the parabolic point αμ = 1/d. So Q-NULL on T is forced by observed physics, not by the choice of R_q (whose α = 1/3 at d = 3 is an instance). It is read there first.
- **Λ-C cells.** They use FP-1's operational affinity, which is not A5. A Λ-C cell using a lift's linear dynamics says so and carries LIN.

## 4. Candidates (closed list; provisional hypotheses)

Each candidate is frozen with: its property; its formalization; its level and carrier; its relation to AOP-KIN (scores in EVIDENCE §2, not restated); its flag risk (§5); and its §A.29 dossier (motivation, preserved results, independent prediction, rejection criteria).

**Preserved results common to all candidates,** stated in advance as controls:
- COMPLEX-CARRIER-1's Theorems 1 and 1Z and Propositions 2–6;
- the H-ZM verdicts of unit C and F-SLICE-HZM;
- AOP-KIN's reused cells;
- Main's posit ledger (Main:738), unchanged.

**CX-OSC: reversible oscillation.**
- *Property.* The free observer-level field evolves reversibly, conserves its symplectic form, and every mode oscillates with bounded amplitude and positive conserved energy.
- *Formalization.* On the leading-order linear lift, two clauses. Level Λ-L; carriers T and Z.
  - (i) F preserves ω, and E = ½ω((F − F⁻¹)·, ·) is positive definite on the carrier.
  - (ii) Symmetry completeness: every ω-preserving map commuting with F is an admitted symmetry of the description.
- *Applicability.*
  - On T at αμ = 1/d, E is only semidefinite and the drift mode grows (COMPLEX-CARRIER-1 Proposition 4), so CX-OSC is **INAPPLICABLE(T, αμ = 1/d)** (§6).
  - On Z it applies for abs(αμ) ≤ 1/d.
- *AOP-KIN.* Same mathematics as PK-SYM for clause (i). New here: the three-way cells of §2, and Q3 for (i)'s positivity and for (ii).
- *Flag risk.*
  - IMPORT: PK-SYM's "notion of phase".
  - RESTATES-FIELD: (ii) may be the field restated.
- *Motivation.*
  - For (i): observed propagation without runaway or drift (A5-PHYS §5.1); Liouville; the positive-frequency construction (Ashtekar–Magnon, [O]).
  - For (ii): every symmetry of the laws and of the conserved structure is physically realizable (the Wigner–Noether reading).
- *Independent prediction.* None located. The bound abs(αμ) ≤ 1/d is clause (i) restated through Theorem 1.
- *Rejection.* Clause (i) holds identically for R-desc, C-desc and H-desc (K-OSC (c)). If (ii) is flagged RESTATES-FIELD, or its Q3 is ABSENT-AT-BOUND, CX-OSC reduces to (i): it is SEL-NONE and rejected as a selector.

**CX-COMP: local tomography and composition.**
- *Property.* A composite's state is fixed by local experiments on its parts, with correlated records. Two systems form a system of the same theory.
- *Formalization.* PK-LOC (K_AB = K_A K_B) with FP-3. Level Λ-C.
- *AOP-KIN.* PK-LOC and FP-3 are reused in full. New here: the quaternionic cells of PK-LOC and of FP-3's same-theory clause.
- *Flag risk.* IMPORT, if a new source's motivation uses "tensor product".
- *Motivation.* As frozen in AOP-KIN.
- *Independent prediction.*
  - E-NET: independent-source network correlations distinguish real from complex QT, and are observed, within the stated class.
  - Whether any observation distinguishes the quaternionic case is read at execution.
- *Rejection.*
  - If the quaternionic cell is not confirmed within the bound, the value is SEL-W(C, H) and no more.
  - If the composite rule presupposes a Hilbert-space tensor product, the flag is IMPORT.

**CX-PHASE: phase relationships.**
- *Property.* Relative phases between alternatives vary continuously, are observed only as relative shifts, and successive shifts compose independently of order.
- *Formalization.* For a complete measurement b, the group P_b of reversible transformations leaving every outcome probability of b unchanged is connected, acts nontrivially on non-extreme states, and is abelian.
  - Level Λ-C.
  - Λ-L reading: the flow e^{tJ} on the lift (SM:809's real-to-complex step; SM:811's U(1) reading).
- *Flag risk.*
  - IMPORT, if "phase" is a complex argument.
  - RESTATES-FIELD, judged on the full KF-C class (§5).
- *Motivation.* Fringe position versus delay in interferometry: continuous shifts with path difference, and commuting successive delays. Stated without amplitudes.
- *Independent prediction.* None known at drafting; one is located within the bound, or recorded as none.
  - The commutativity of successive phase shifters (Peres 1979, [O]), tested by neutron interferometry (Kaiser et al. 1984, [O]), bears on the abelian clause itself. It counts as Q3e, not as an independent prediction.
- *Rejection.* Any flag, or an abelian clause supported only by complex arithmetic.

**CX-EOBS: observability of energy.**
- *Property.* What generates a continuous reversible time evolution is itself an observable conserved quantity, and each observable generates such an evolution (the Hamilton–Noether duality).
- *Formalization.*
  - Λ-C: Barnum–Müller–Ududec's energy observability added to their three single-system postulates, with Alfsen–Shultz's dynamical correspondence ([O]) as the algebraic form. Execution checks whether classical theory survives the BMU statement, or is excluded only by an irreducibility or non-triviality clause.
  - Λ-L reading: the interpolating Hamiltonian H(x) = ½ω(Θx, x), with Θ = log F on the branch θ ∈ (0, π). That branch choice is itself the positive-frequency choice, and is flag-checked as such.
- *AOP-KIN.* Lead L3, not scored there.
  - The three postulates are co-premises.
  - "No higher-order interference" shares X-HOI's statement (flagged I-1 for its Sorkin motivation); BMU's own motivation is read.
- *Flag risk.*
  - RESTATES-FIELD, if "observable" or "generator" is defined through a complex *-algebra, or through the branch choice.
  - Node N-OE: does the Λ-L reading coincide with CX-OSC?
- *Motivation.* Noether's theorem and Hamiltonian mechanics.
- *Independent prediction.* Candidate: a measurable generator for every continuous symmetry. Whether it distinguishes C from R or H is decided at execution. A consequence that classical mechanics shares does not count.
- *Rejection.*
  - Co-premises that are not eligible go into M.
  - The candidate fails the hard-to-vary test if an equally motivated weakening admits R or H (for example "generators are observables up to a central element").

**Co-premises.** Scored Q1, Q3, Q3e and Q4 with AOP-KIN's scheme. AOP-KIN's scores are reused where it scored the premise. New co-premises are frozen at E1 (§12), before any cell.

## 5. Scoring

- **Per candidate.** Q0–Q5 as AOP-KIN PLAN §4, with KF-C replaced by a three-way cell. For each description (Λ-L, §2) or theory (Λ-C), the cell records the value of §6 with its mathematical level (M-K, M-PUB, M-HERE, M-UND). Reused cells carry "AOP-KIN §n".
- **Flags.** Decided before Q2. Each flag is calibrated by one positive and one negative K-IMP case that trips no other flag.
  - **IMPORT** (I-1 style): the statement, formalization or motivation names complex numbers, complex phases, Hilbert space, unitarity, interference statistics, the Born rule or reproduction of QM. "Phase" read operationally (shift versus delay) is not an import.
  - **RESTATES-FIELD:** under definitions alone, on the full KF-C class (classical, real, complex, quaternionic, spin factors and other balls, polytopes), the formalization picks out exactly the complex theories, and its motivation supports nothing beyond that.
    - CX-PHASE has content on this class: ball state spaces give P_b = SO(d − 1), connected, and abelian and nontrivial only at d = 3; polytopes fail connectedness.
  - **RESTATES-H-ZM:** the Q-NULL handling or removal is equivalent to H-ZM's content.

  A flagged candidate is not eligible; its cells are still reported.
- **Q-NULL** is answered per carrier for every SEL-C or SEL-W cell.

## 6. Decision rule for "selects" (fixed)

**Conditions.** P selects complex structure at level Λ, on carrier X (Λ-L) or class (Λ-C), iff:
1. P's formalization holds for C (C-desc, or complex QT).
2. It fails for R and for H, each failure exhibited as a named clause of P that the alternative violates.
   - Every clause that is a property of (F, ω, E) holds identically for any description carried by the same F (K-OSC (c)), so such a clause cannot exhibit a failure.
3. The complex structure it yields is unique up to the stated equivalence:
   - at Λ-C, unitary gauge and one global transpose (O-5);
   - on T, exactly J_F given the taming orientation, or ±J_F if P does not fix it;
   - on Z, J_F in the bounded case, and up to restriction in the closed case.
4. The exclusion uses only P and listed co-premises; every other premise used is listed in M ("modulo M").

**Values.**
- **INAPPLICABLE(X):** the dynamics itself violates the formalization on X. It is decided first, on the whole carrier.
- **SEL-NOTC:** condition 1 fails.
- **SEL-NONE:** condition 1 holds and no alternative fails.
- **SEL-W(X):** condition 1 holds and exactly one alternative fails; X names the survivors.
- **SEL-C-NONUNIQUE:** conditions 1 and 2 hold, and 3 fails.
- **SEL-C:** conditions 1–3 hold, "modulo M" per condition 4.
- **UNDETERMINED.**

On T at αμ = 1/d, Q2 cells are read on V_rest and Q-NULL on V_null. Compatibility with complex structure is never reported as selection.

## 7. Controls (known answers; evaluated and recorded before any candidate cell)

Theory cells come from exact algebra or from a source confirmed against its text. A cell that cannot be confirmed is unmarked, not failed. A failed control voids the verdicts it names.

| ID | Input | Expected | Source | Voids |
|---|---|---|---|---|
| K-OSC | mode form, two components: F(u, v) = (v, 2cos θ v − u), u, v ∈ R², θ ∈ (0, π); ω = u·v′ − v·u′; E = abs(u)² + abs(v)² − 2cos θ u·v | (a) E positive definite; the unique tamed commuting J is J_F(u, v) = ((v − cos θ u)/sin θ, (cos θ v − u)/sin θ), with ω(J_F x, x) = E(x)/sin θ; (b) J_F(1 − 2P), with P the projection onto one component, commutes with F, squares to −1 and is not tamed; (c) every clause on (F, ω, E) holds identically for R-desc, C-desc and H-desc; the three G's are as in §2 | exact algebra; COMPLEX-CARRIER-1 §2.3 | every Λ-L Q2 cell |
| K-RLOC | two rebits | K_A = K_B = 3, K_AB = 10 ≠ 9: local tomography fails; complex: 16 = 4·4, holds | exact algebra; Hardy–Wootters | every PK-LOC and CX-COMP R cell |
| K-QUAT | quaternionic QT, N = 2 | K = 6 ≠ N²; Bloch ball of dimension 5; Sp(2) transitive on pure states (AOP-KIN cell); the centre of M_n(H) is R, so no complex structure is central | exact algebra; AOP-KIN control cell | every Λ-C H cell |
| K-NULL | one parabolic mode a = 2: f = [[0, 1], [−1, 2]], ω standard, E = [[1, −1], [−1, 1]]; and f ⊗ I₂ | E semidefinite with kernel (1, 1); one component: no complex structure commutes with f; two components: commuting untamed ones exist, no tamed one | exact algebra; COMPLEX-CARRIER-1 Proposition 3(a), (c) | every Q-NULL verdict |
| K-IMP | IMPORT+: "the kinematics is the one that reproduces the observed interference statistics"; IMPORT−: CX-PHASE's fringe-versus-delay motivation; FIELD+: "a fixed J with J² = −1 commutes with every observable and every reversible map"; FIELD−: PK-LOC with its frozen motivation; HZM+: "the E-null static subspace L_0 (the constant mode, and for even L the staggered mode) is gauge and is quotiented"; HZM−: "stationary states on V_null satisfy w = 0" (Proposition 4's constraint, without the quotient); FP-1 with its frozen motivation | IMPORT only; no flag; RESTATES-FIELD only; no flag; RESTATES-H-ZM only; no flag; no flag | rule; AOP-KIN X-TGT, J-MIX | the flag test: any miss or extra flag stops the unit |
| K-REUSE | every reused AOP-KIN cell | identical to the reviewed AOP-KIN revision; any cell changed in that review is re-evaluated | transcription | each misquoted cell |

**Reading check (not a control).** COMPLEX-CARRIER-1 Theorem 1: a tamed commuting J exists iff E is positive definite, and is then unique. A disagreement is a finding about that record.

## 8. Outcomes (first match, fixed in advance)

**Eligibility.** P is **eligible at least L**, for L ∈ {PARTIAL, SUPPORTED} with SUPPORTED > PARTIAL, iff:
- Q1 is INDEPENDENT;
- it carries no flag;
- the Q3 of its selecting clause is at least L (AOP-KIN DV-5 clause-level reading; the whole-principle reading is reported beside it).

**Range.** Rules 2–6 range only over P that is a CX candidate, or a set in which a CX candidate is a decisive member (removing it changes the value).

1. **VOID.** K-OSC, K-NULL or K-IMP fails, or a failed control voids a cell the outcome would use. The control is named, and no verdict is printed.
2. **COMPLEX-EXCLUDED(P).** Fired by a table row (below). Rules 3–6 are still evaluated and reported.
3. **COMPLEX-SELECTED(P, Λ-C, class).** Fired by a table row. Λ-L cells cannot fire it (§3).
4. **SELECTED-MODULO(P, Λ, X, M).** Fired by a table row. At Λ-L the label reads SELECTED-MODULO, REPRESENTED-ONLY.
5. **NULL-MODE-BLOCKED(P, X).** Fired by a table row. The carrier on which it is not blocked, if any, is named with its hypothesis. At Λ-L the label carries REPRESENTED-ONLY.
6. **AVAILABLE-NOT-SELECTED.** No cell fires rules 2–5. The output lists, per candidate, which alternatives survive.
7. **INCONCLUSIVE.** Rules 2–6 fire only if no UNDETERMINED value, flag, Q3 or Q-NULL, resolved either way, would change the first match. Otherwise rule 7 fires, naming that cell.

**Per-cell table.** The outcome is the lowest rule any cell fires; if none fires, rule 6; both subject to rule 7's gating.

| Value | Eligibility | Q-NULL on X | Fires |
|---|---|---|---|
| any, cell voided by a failed control | any | any | 1 |
| UNDETERMINED value, flag, Q3 or Q-NULL | — | — | gating (7) |
| INAPPLICABLE(X) | any | any | none on X |
| any | not eligible at least PARTIAL | any | none (reported) |
| SEL-NOTC, M empty | at least PARTIAL | any | 2 |
| SEL-NOTC, M non-empty; SEL-NONE; SEL-W; SEL-C-NONUNIQUE | at least PARTIAL | any | none (reported) |
| SEL-C, Λ-C, M empty, no carrier hypothesis | at least SUPPORTED | ABSENT, HANDLED or REMOVED | 3 |
| SEL-C, any other case (Λ-L, M non-empty, or only PARTIAL) | at least PARTIAL | ABSENT, HANDLED or REMOVED; carrier hypotheses (for example H-top for ABSENT on Z) in M | 4 |
| SEL-C | at least PARTIAL | BLOCKED or RESTATES-H-ZM | 5 |

**Dry run (reachability; no expected outcome).**
- Rule 2: an eligible cell whose formalization fails for C, for example an abelian clause violated by C.
- Rule 3: CX-COMP SEL-C at Λ-C, with its H cell failing, M empty, clauses SUPPORTED and Q-NULL ABSENT.
- Rule 4: CX-EOBS SEL-C at Λ-C with BMU's postulates in M, or any Λ-L SEL-C on Z with H-top in M.
- Rule 5: a Λ-L SEL-C cell on T read on V_rest, with Q-NULL BLOCKED on V_null.
- Rule 6: every cell SEL-W, SEL-NONE or flagged.
- Rule 7: one UNDETERMINED Q3 whose two resolutions give rules 4 and 6.

**Always reported.**
- The per-candidate table: Q0–Q5, flags, three-way cells, and Q-NULL per carrier.
- AV-H and AV-C.
- The justified closure, and the gap list per alternative.
- The E-NET comparison.
- **B0**, AOP-KIN's Σ_MM, mapped as SEL-Q on KF-C ⇒ SEL-C at Λ-C, modulo {FP-4}. B0 fires no rule.

**Disclosed in advance (does not enter the rule).**
- By K-OSC (c), CX-OSC can exclude R-desc or H-desc only through clause (ii).
- CX-OSC is INAPPLICABLE on T at αμ = 1/d.

## 9. Order of work, bound and stopping

1. Controls (§7) and the co-premise freeze, committed as E1 before any cell.
2. Q-AV: reading of the inputs, then AV-H and AV-C.
3. Q-SEL in the order CX-OSC, CX-COMP, CX-PHASE, CX-EOBS: applicability, flags, Q1, the three-way cells, Q3, Q3e, Q4, Q5.
4. Sets of at most three candidates with co-premises, from published theorems in EVIDENCE §4 or hand derivation.
5. Q-NULL for every SEL-C or SEL-W cell, per carrier, at αμ = 1/d first.
6. Pressure tests (§10), outcome (§8), productivity test (§11).

**Bound.** EVIDENCE §4 plus at most one further confirmed source per candidate. An [O] source is confirmed against its text before use, or not used.

**Stop** when the outcome is fixed and three consecutive pressure passes give no NEW finding (§A.31), or at the bound.

## 10. Pressure tests (§A.31)

These apply to every SEL-C, every SEL-W against R or H, every Q3 SUPPORTED, and every Q-NULL HANDLED or REMOVED.
1. **Import.** Is there a target in the statement or motivation, or a reason chosen because it yields C?
2. **Real and quaternionic countercheck.** Does an equally motivated variant admit R or H? If so, the candidate fails the hard-to-vary test (§A.29).
3. **Hidden hypotheses.** List every hypothesis of the theorem used: BMU's postulates, Alfsen–Shultz's JB-algebra setting, and FP-4 especially.
4. **Level.** Λ-L versus Λ-C; Λ-F is excluded.
5. **Linearity.** Is LIN carried (§3)? Does the result hold at the massless point a(0) = 2?
6. **Null sector.** Is a handling H-ZM restated? Does it conflict with unit C or F-SLICE-HZM?
7. **Carrier transfer.** No T result is reported on Z, or the reverse.

## 11. Productivity test (§A.31)

The unit is a **gem** iff it yields a fact strictly stronger than the baseline of EVIDENCE §3, and that fact constrains a claim or exposes a hidden assumption. Examples:
- a candidate's three-way cell with its modulo set;
- an exclusion of H-desc at Λ-L by a candidate clause;
- a proof that a candidate cannot exclude R on a stated carrier;
- a Q-NULL answer for a named candidate.

A result restating availability, B0, or the drafting observations of EVIDENCE §5 is a non-gem. Findings are classified NEW, POSITIVE, ELABORATING, CONFIRMING or BORDERLINE.

## 12. Invariants and checkpoints

**Stage checkpoints.** Each is committed or recorded by the coordinating session, with its SHA on PR #1683:
- **P0:** plan.
- **R1:** plan review.
- **A2:** owner execution approval.
- **E1:** REPORT.md with the controls and the co-premise freeze only.
- **E2:** full REPORT.md.
- **R3:** result review.
- **O4:** owner decision on preservation.

| Invariant | Measured at | How |
|---|---|---|
| Plan precedes execution | E1, E2 | P0 is an ancestor of E1; the PLAN.md blob at E1 and E2 equals the blob accepted at R1 |
| Controls before cells | E1, E2 | E1 contains no candidate cell; E2's control table equals E1's |
| Reuse, not redo | E1 | K-REUSE against the reviewed AOP-KIN revision |
| Diff confined to the unit | E2 | the diff of E2 against `D` touches only the unit directory |

## 13. §A.42 item 8 trace (planned)

| Reference | Use | Class |
|---|---|---|
| #914 c.7284869131, c.7285179493, c.7278823197 | authorization; scope; method | provenance |
| #1217 body and #1211 NQ1, as quoted in the Goal link | goal | provenance |
| AOP-KIN r1 at `442fca84`, PLAN blob `7ddbfc4d` (PR #1678) | reused scheme and cells; B0 | support off `main`: a gap, closed by AOP-KIN's reviewed revision landing no later than this REPORT, or by narrowing every cell that uses it; reused cells are REC-UNVERIFIED inputs until then (§A.46 item 7) |
| A5-PHYS rev1.1 at `5990f8fa` | §3 | support off `main`: the same treatment |
| COMPLEX-CARRIER-1 REPORT-r2 and PRESERVATION.md; #1169 c.7187418279 | Q-AV, Q-NULL, K-OSC, K-NULL; the owner's restriction | support on `main`; partially verified, model-reviewed |
| Unit C REPORT-r3 and PRESERVATION.md; F-SLICE-HZM REPORT-r5 and PRESERVATION.md | H-ZM status | support on `main`, at their stated status |
| Main and SM lines at `D` | inputs | support on `main` |
| External literature (EVIDENCE §4) | Q1–Q3e; cells | external published support, confirmed before use |

## 14. Owner questions (defaults as relayed after review)

- **OQ-1.** Resolved: #914 comment 7285179493.
- **OQ-2.** The three-fold way {R, C, H} decides; RESTATES-FIELD is judged on the KF-C class.
- **OQ-3.** A Λ-L selection is an acceptable answer at a named level, capped at rule 4 and labelled REPRESENTED-ONLY.
- **OQ-4.** Hand algebra only.
- **OQ-5.** Bound: EVIDENCE §4 plus one confirmed source per candidate.
- **OQ-6.** The unit may execute, but does not land before AOP-KIN and A5-PHYS; K-REUSE is re-run against their reviewed revisions.
