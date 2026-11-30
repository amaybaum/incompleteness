# COMPLEX-PHYS under #1217: a physical principle selecting complex structure (plan)

## Status

- **Revision.** rev0, for independent plan review. Planning only.
- **Authorization of this plan.** #914 comment 7284869131, posted 2026-11-30T16:33:47Z from the account `amaybaum`, quoting the owner (`amaybaum`, coordinating session, 2026-11-30): "Approve lightweight planning for all three units, with AOP-KIN-2 and OI-INTERFACE-2 combined into one investigation." and "Planning is authorized immediately. Execution and premise adoption require separate approval." Its row 3 reads: COMPLEX-PHYS, "Identify a physically justified principle selecting complex structure.", accountable Issue #1217.
- **Further owner text, recorded at #914 comment 7285179493** (posted after drafting by the coordinating session, quoting the owner):
  - "Build on #1217 and investigate whether complex structure follows from physically meaningful properties such as reversible oscillations, composition, phase relationships or energy."
  - "Distinguish mathematical availability from physical selection. Address the null-mode obstruction explicitly."
  - "Coordinate it with AOP-KIN to avoid duplicating the same mathematical work."

  The plan is written to this text.
- **What executing it needs** (§A.45 rule 3, §A.50):
  - a separate recorded owner execution approval naming the writer and a lane;
  - an independent non-author acceptance of this exact committed plan;
  - no conflicting writer on the unit's files.

  Nothing in §§5–10 starts before all three hold.
- **Files and branch (proposed).** `verification/programmes/oi-qm/reconstruction/complex-phys-1217-20261130/` (PLAN.md, EVIDENCE.md, later REPORT.md) on `research/complex-phys-1217-20261130`. It branches from the drafting snapshot `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3` (§A.36). The coordinating session commits the files and opens the guiding draft PR linked to #1217 (§A.43).
- **Register.** No premise is adopted, proposed for adoption or used as a premise of a result. Every candidate principle is a named provisional hypothesis under test (§A.29, "Introduce, then challenge"). `Main:n` and `SM:n` are lines at `D`.

## Goal link (§A.47)

- **Item served.** #1217 (Foundational), and the open question it records (NQ1 of #1211):
  - a complex structure on the real lift must "cover the null modes, or exclude them on independent grounds";
  - "a complex structure that is mathematically available is not one derived from OI".

  Through #914 the unit bears on KF-C (the field of the elementary state space) and on Main's open kinematics clause (Main:364, :574).
- **What the work would decide.** For each of the five named candidate principles, the unit decides:
  - whether, stated without the target, it selects complex structure over the real and quaternionic alternatives;
  - at which level, on which carrier, and modulo which premises;
  - what it does on the null sector.

  It then fixes the first-match outcome of §8. No expected outcome is named, and the link is not revised once results are in.

## Scope and coordination

- **Excluded actions.**
  - No change to `papers/`, `book/`, Lean, the census registry, tools or workflows.
  - No CI dispatch, merge, Issue creation or board change.
  - Exact hand algebra and source reading only; no script unless the owner approves one (OQ-4).
- **Not duplicated.**
  - **AOP-KIN** (#914; r1 at `442fca84`). Its scoring scheme is reused as written: Q0–Q5, I-1 to I-6, the SEL vocabulary, and the levels Λ-F, Λ-C, Λ-L, Λ-S (its PLAN §§2 and 4, blob `7ddbfc4d`).
    - Its scored cells are reused by quotation and not re-scored: PK-LOC, PK-CONT, PK-ENT, PK-SYM, Σ_MM, E-NET and its control cells.
    - This unit adds only the quaternionic and Λ-L cells those rows lack, lead L3 (not scored there), and the null sector.
  - **AOP-INTERFACE-2** (#914) owns FP-4 and the physical operations. FP-4 enters here only as a member of a modulo set, at AOP-KIN's score.
  - **OI-QM-BRIDGE-2** (#1211) integrates. This unit integrates nothing; its results go to #1211 as a record only.
  - **COMPLEX-CARRIER-1, unit C (HZM-ENERGY-SOURCING) and F-SLICE-HZM** (on `main`). Their theorems and H-ZM verdicts are inputs. No availability theorem is re-proved, and H-ZM is not re-sourced.
  - **A5-PHYS** (#1049; rev1.1 at `5990f8fa`). Its kinds-of-linearity verdict is an input (§3).

## Distinctions kept throughout

- **Availability is not selection.** A structure that exists, even uniquely, given the dynamics is *available*. A principle *selects* it only under §6: it excludes the real and the quaternionic alternatives on a stated carrier at a stated level.
- **Three support levels (§A.29).** Mathematical (Q2), physical (Q3) and empirical (Q3e). None is inferred from another.
- **Representation is not selection for OI.** A Λ-L selection is REPRESENTED-ONLY for OI (AOP-KIN Q5) and is reported with that label.
- **Order of work (owner, #914 comment 7278823197).** Physical property first, then motivation, formalization, derivation, independent test and assumption reduction. Every candidate's statement, formalization, motivation and dossier is frozen in §4 before any cell is read.

***

## 1. Questions (fixed)

- **Q-AV, mathematical availability.** On which carrier, and under which conditions, does a complex structure compatible with the dynamics exist, and when is it unique?
  - At Λ-L the answer is COMPLEX-CARRIER-1 (Theorem 1 on T, Theorem 1Z on Z, Proposition 2), taken as input at its stated status.
  - Only two nodes are added:
    - **AV-H:** whether a quaternionic structure (I, J, K) commuting with F, with I tamed by ω, exists on the elliptic sector.
    - **AV-C:** the Λ-C analogue. For a continuous one-parameter group e^{tA} of a real-QT system, what is the polar part of the generator A on (ker A)^⊥, and what plays the role of the null sector?
- **Q-SEL, physical selection.** For each candidate of §4: stated without the target, does it exclude the real and quaternionic alternatives of §2 on its carrier at its level? It is tested alone, and in sets of at most three candidates with co-premises.
- **Q-NULL, the null-mode obstruction.** On each carrier where a candidate selects or would select: what happens on the null sector, and does the candidate itself remove or handle it?
  - **The null sector on each carrier:**
    - T at αμ = 1/d: V_null = V_0 ⊕ V_π, with no tamed commuting J (COMPLEX-CARRIER-1 Proposition 3).
    - Z: no normalizable null modes; J_F is bounded only on K (H-top; Proposition 6).
    - Λ-C: node AV-C.
  - **Each answer takes one of six labels:**
    - **ABSENT:** no null sector on that carrier at that level.
    - **HANDLED:** the candidate's own clauses fix the description on the null sector, as stated.
    - **REMOVED:** the candidate's own clauses exclude the null sector as unphysical.
    - **RESTATES-H-ZM:** the handling or removal is equivalent to H-ZM's content.
    - **BLOCKED:** none of these.
    - **UNDETERMINED.**

## 2. Levels, carriers and alternatives

- **Levels.** AOP-KIN's Λ-F, Λ-C, Λ-L and Λ-S, as defined there. By AOP-KIN control K-POLY and O-4 (`permTheory`: no quarter phase), no continuous phase structure exists at Λ-F, so Λ-F claims are out of scope.
- **Carriers at Λ-L.** T = (Z/L)^d and Z^d, six components per site, with the real lift F(u, v) = (v, Av − u) as in COMPLEX-CARRIER-1 §1. A result on one carrier is not transferred to the other.
- **Alternatives (the comparison class).**
  - **At Λ-C:** real, complex and quaternionic QT of equal N (the three-fold way, Baez). The other KF-C countervalues (classical, spin factors, polytopes) are reported but do not decide (OQ-2).
  - **At Λ-L,** on the real lift of one F over one carrier:
    - **R-desc:** the field read as real, its symmetry being the commutant of F in the symplectic group.
    - **C-desc:** a complex structure J commuting with F, with the J-linear field Φ (COMPLEX-CARRIER-1 §4).
    - **H-desc:** a quaternionic structure (I, J, K) commuting with F, with I tamed.

## 3. Linearity dependence

- **What A5-PHYS rev1.1 found** (§9, unreviewed). Every Λ-L cell uses the linear lift, so these verdicts govern Λ-L results:
  - fundamental linearity: not supported;
  - approximate linearity at the lift (O-lift): supported by observation, and at d = 3 under its bridge rule delivered on record only by the rounded rule R_q about the mid-alphabet background, under its MS3 flag;
  - effective linearity of the law: automatic.
- **Consequence for every Λ-L result.**
  - It is stated for the **leading-order linear lift**.
  - It carries LIN (in its approximate form), LIFT and H-bridge in its modulo set.
  - Any operational reading also carries H-PF, and any statement about the interacting state carries H-PF-int.
  - No Λ-L result is reported as fundamental.
- **The R_q lift sits at the parabolic point.** It has α = 1/3 at d = 3, so αμ = 1/d. It is a scalar member: no six-link rounded rule is stated (A5-PHYS N-c). Q-NULL on T is therefore read at that point first.
- **Λ-C cells** use FP-1's operational affinity, which is not A5 (AOP-KIN scope). A Λ-C cell that uses the linear dynamics of a lift says so and carries LIN.

## 4. Candidates (closed list; provisional hypotheses)

Each candidate is frozen with: its physical property; its formalization; its level and carrier; its relation to AOP-KIN; the flag risk to be checked (§5); and its §A.29 dossier (motivation, preserved results, independent prediction, rejection criteria).

**Preserved results common to all candidates.** These are stated in advance and serve as controls:
- COMPLEX-CARRIER-1's Theorems 1 and 1Z and Propositions 2–6, as proved;
- the H-ZM verdicts of unit C and F-SLICE-HZM (R2 conditional, R3 retained, R1 not claimed, H-ZM not removed);
- AOP-KIN's reused cells;
- Main's posit ledger (Main:738), unchanged, since no candidate is added as a posit.

**CX-OSC: reversible oscillation.**
- *Property.* The free observer-level field evolves reversibly and conserves its symplectic form. Every mode oscillates with bounded amplitude and positive conserved energy.
- *Formalization.* On the leading-order linear lift, F preserves ω, and E = ½ω((F − F⁻¹)·, ·) is positive definite (SM:296; COMPLEX-CARRIER-1 Lemma 0(d)). Level Λ-L; carriers T and Z.
- *AOP-KIN.* This is the same mathematics as PK-SYM, whose scores are reused: Q1 INDEPENDENT; Q2 at Λ-L, REPRESENTED-ONLY; Q3 PARTIAL; Q3e OPEN; Q4 REC-UNVERIFIED. New here:
  - the R-desc and H-desc cells;
  - Q3 for the positivity clause, from sources on the stability of bounded oscillation and on positive-frequency field quantization.
- *Flag risk.*
  - IMPORT: PK-SYM's statement ends "fixes a unique compatible notion of phase".
  - RESTATES-FIELD: "tamed commuting J" may amount to "unitary on a complex space".
- *Motivation.*
  - Observed propagation without runaway or drift: no exponentially growing long-wavelength modes (cf. A5-PHYS §5.1).
  - Liouville conservation.
  - The positive-frequency construction (Ashtekar–Magnon, [O]).
- *Independent prediction.* Candidate: the observer-level bound abs(αμ) ≤ 1/d, which SM:232 leaves open. Execution decides whether it is independent of the target or the precondition restated.
- *Rejection.*
  - If K-OSC (c) shows that R-desc satisfies the formalization and no further clause excludes it, CX-OSC is NOT-SELECTING against R.
  - It is rejected outright if its selection can be tuned to give a family, by choosing ω_B with B indefinite (COMPLEX-CARRIER-1 §2.3).

**CX-COMP: local tomography and composition.**
- *Property.* A composite's state is fixed by local experiments on its parts, with correlated records. Two systems form a system of the same theory.
- *Formalization.* PK-LOC (K_AB = K_A K_B) with FP-3. Level Λ-C.
- *AOP-KIN.* PK-LOC and FP-3 are reused in full. PK-LOC scores: Q1 INDEPENDENT; KF-C SEL-W excluding real QM; Q3 PARTIAL; Q3e OBSERVED relative to the Hilbert-space class (E-NET); Q4 OPEN. New here: the quaternionic cells of PK-LOC and of FP-3's same-theory clause.
- *Flag risk.* IMPORT, if a motivation uses "tensor product". AOP-KIN passed PK-LOC on this; any new source is rechecked.
- *Motivation.* As frozen in AOP-KIN for PK-LOC and FP-3.
- *Independent prediction.* E-NET: network correlations with independent sources distinguish real from complex QT (Renou et al.), and are observed (Chen et al.; Li et al.), within the stated class. Whether any observation distinguishes the quaternionic case is read at execution.
- *Rejection.*
  - If the quaternionic cell is not confirmed within the bound, the selection is SEL-W(C, H) and no more.
  - If the composite rule needed presupposes a Hilbert-space tensor product, the flag is IMPORT.

**CX-PHASE: phase relationships.**
- *Property.* Relative phases between alternatives vary continuously and are observed only as relative shifts. Successive shifts compose independently of their order.
- *Formalization.* For a complete measurement b, let P_b be the group of reversible transformations that leave every outcome probability of b unchanged. P_b is connected, acts nontrivially on non-extreme states, and is abelian.
  - Level Λ-C.
  - Λ-L reading: the flow e^{tJ} on the lift, the "real-to-complex step" of SM:809 and the U(1) reading of SM:811.
- *AOP-KIN.* Not scored there (X-HOI is a different statement); scored here.
- *Flag risk.* High on both flags:
  - IMPORT (I-1, interference), if "phase" is defined as a complex argument;
  - RESTATES-FIELD, if "connected abelian P_b" is the field restated.
- *Motivation.* Interferometry stated operationally (fringe position versus delay), without amplitudes: fringes shift continuously with path-length difference, and successive delays commute.
- *Independent prediction.* None known at drafting. One is located within the bound, or recorded as none.
- *Rejection.* Any flag, or an abelian clause supported only by complex arithmetic.

**CX-EOBS: observability of energy.**
- *Property.* Whatever generates a continuous reversible time evolution is itself an observable conserved quantity, and each observable generates such an evolution. This is the Hamilton–Noether duality of classical mechanics.
- *Formalization.*
  - At Λ-C: Barnum–Müller–Ududec's energy observability, added to their three single-system postulates. The algebraic form is Alfsen–Shultz's dynamical correspondence ([O]).
  - Λ-L reading: E generates F through ω (COMPLEX-CARRIER-1 Lemma 0(d)).
- *AOP-KIN.* Lead L3, not scored there; scored here with AOP-KIN's scheme.
  - The three postulates are scored as co-premises.
  - One of them, "no higher-order interference", shares X-HOI's statement. AOP-KIN flagged X-HOI's Sorkin motivation under I-1; BMU's own motivation is read.
- *Flag risk.*
  - RESTATES-FIELD, if "observable" or "generator" is defined through a complex *-algebra.
  - Node N-OE decides whether the Λ-L reading coincides with CX-OSC.
- *Motivation.* Noether's theorem and Hamiltonian mechanics: conserved quantities generate symmetries, as observed throughout classical and quantum physics.
- *Independent prediction.* Candidate: each observable is paired with a one-parameter symmetry group, for instance a measurable generator for every continuous symmetry. Execution decides whether this distinguishes complex from real or quaternionic theories. A consequence that classical mechanics shares does not count.
- *Rejection.*
  - If the theorem's co-premises are not eligible, the selection is MODULO them.
  - The candidate fails the hard-to-vary test if an equally motivated weakening admits real or quaternionic theories, for example "generators are observables up to a central element".

**CX-CRTE: continuous reversible time evolution.**
- *Property.* Change is continuous and loses no information.
- *Formalization.*
  - PK-CONT's continuous reversible group, transitive on pure states.
  - A stability clause (generator bounded on one side), stated without J if it can be.
  - Level Λ-C.
- *AOP-KIN.* PK-CONT is reused, with its control cells (real, complex, quaternionic all SAT). Its scores:
  - Q1 INDEPENDENT;
  - Q2 VOID through K-BALL;
  - Q3 PARTIAL, with the continuity clause SUPPORTED;
  - Q4 NOT-SUPPLIED for the present access, OPEN at Λ-C.

  New here: node AV-C and the stability clause.
- *Flag risk.* RESTATES-FIELD, if the stability clause needs J to define "positive generator".
- *Motivation.* As frozen in AOP-KIN.
- *Independent prediction.* As in AOP-KIN §7: none located beyond the targets.
- *Rejection.* As in AOP-KIN §7.

**Co-premises.** Each premise a set uses beyond the candidates is scored Q1, Q3, Q3e and Q4 with AOP-KIN's scheme.
- AOP-KIN's scores are reused where it scored the premise (FP-1 to FP-5, CP-SUBS).
- New co-premises are frozen in the REPORT's first commit (§12, E1), before any cell.

## 5. Scoring

- **Per candidate.** Q0–Q5 follow AOP-KIN PLAN §4, with KF-C replaced by a three-way field cell. For each alternative (R, C, H) the cell records SAT or FAIL of the formalization, with its mathematical level (M-K, M-PUB, M-HERE, M-UND). Reused cells carry "AOP-KIN r1 §n" and are not re-scored.
- **Flags.** They are decided before Q2 and calibrated by K-IMP.
  - **IMPORT** (I-1 style): the statement, formalization or motivation names complex numbers, complex phases, Hilbert space, unitarity, interference statistics, the Born rule or reproduction of QM. "Phase" read operationally (shift versus delay) is not an import; "phase" as a complex argument is.
  - **RESTATES-FIELD:** under the definitions alone, with no theorem beyond them, the formalization is equivalent to "the scalars are C", and the motivation supports nothing beyond that equivalence.
  - **RESTATES-H-ZM:** for Q-NULL, the handling or removal is equivalent to H-ZM's content.

  A flagged candidate is not eligible; its cells are still reported.
- **Q-NULL** is answered per carrier for every candidate with a SEL-C or SEL-W cell on that carrier.

## 6. Decision rule for "selects" (fixed)

A candidate or set P **selects complex structure** at level Λ, on carrier X (Λ-L) or class (Λ-C), iff all four of the following hold:
1. P's formalization holds for C (C-desc, or complex QT).
2. It fails for R and for H. Each failure is exhibited as a named clause of P that the alternative violates on the same dynamics or system. A clause that every real description satisfies identically cannot exhibit a failure (K-OSC (c)).
3. The complex structure it yields is unique up to the stated equivalence: unitary gauge and one global transpose at Λ-C (O-5); restriction of J_F on Z.
4. The exclusion uses only P and listed co-premises. Every other premise used is listed in M ("modulo M").

**Values.**
- **SEL-C:** conditions 1–4 hold.
- **SEL-W(X):** condition 1 holds and only some alternatives fail; X names the survivors.
- **SEL-NONE:** condition 1 holds and no alternative fails (compatible or available only).
- **SEL-NOTC:** condition 1 fails.
- **UNDETERMINED.**

Compatibility with complex structure is never reported as selection.

## 7. Controls (known answers; evaluated and recorded before any candidate cell)

Theory cells come from exact algebra or from a source confirmed against its text. A cell that cannot be confirmed is unmarked, not failed. (In AOP-KIN, DV-0, cells supplied from memory failed.) A failed control voids the verdicts it names.

| ID | Input | Expected | Source | Voids |
|---|---|---|---|---|
| K-OSC | two real oscillators of equal frequency θ ∈ (0, π): F = R(θ) ⊕ R(θ) on R⁴, ω standard, matched energy proportional to abs(x)² | (a) a tamed commuting J exists and is unique, J = J_F; (b) untamed commuting complex structures J_F(1 − 2P) exist; (c) R-desc satisfies "reversible, ω-preserving, energy positive", so that clause alone does not fail for R | exact algebra; COMPLEX-CARRIER-1 §2.3 | every Λ-L Q2 cell |
| K-RLOC | two rebits | K_A = K_B = 3 and K_AB = 10 ≠ 9, so local tomography fails; complex: 16 = 4·4, holds | exact algebra; Hardy–Wootters | every PK-LOC and CX-COMP R cell |
| K-QUAT | quaternionic QT, N = 2 | K = 6 (≠ N²); Bloch ball of dimension 5; Sp(2) transitive on pure states (PK-CONT SAT, AOP-KIN cell); the centre of M_n(H) is R, so no complex structure is central | exact algebra; AOP-KIN control cell | every H cell |
| K-NULL | one parabolic mode, a = 2: f = [[0, 1], [−1, 2]], ω standard, E = [[1, −1], [−1, 1]]; and f ⊗ I₂ | E semidefinite with kernel (1, 1); with one component, no complex structure commutes with f; with two components, commuting untamed ones exist and no tamed one does | exact algebra; COMPLEX-CARRIER-1 Proposition 3(a), (c) | every Q-NULL verdict |
| K-IMP | (i) "phases are unit complex numbers"; (ii) "observables are the self-adjoint elements of a complex *-algebra"; (iii) "static uniform shifts of the field are unobservable"; (iv) FP-1 with its frozen motivation | (i) IMPORT; (ii) RESTATES-FIELD; (iii) RESTATES-H-ZM; (iv) no flag | rule; AOP-KIN J-MIX | the flag test: if (iv) is flagged, or any of (i)–(iii) is missed, the unit stops |
| K-SYM | COMPLEX-CARRIER-1 Theorem 1 | reading check: a tamed commuting J exists iff E is positive definite, and is then unique | REPORT-r2 | nothing; a disagreement is a finding |
| K-REUSE | every reused AOP-KIN cell | identical to its text at `442fca84` | transcription | each misquoted cell |

## 8. Outcomes (first match, fixed in advance)

**Eligibility.** A candidate is **eligible** iff its Q1 is INDEPENDENT and it carries no flag. It is eligible at SUPPORTED or at PARTIAL according to the Q3 of its selecting clause, under AOP-KIN's DV-5 clause-level reading; the whole-principle reading is reported beside it.

**B0** is AOP-KIN's Σ_MM verdict: SEL-Q on KF-C at Λ-C, modulo {FP-4}.

1. **VOID.** K-OSC, K-NULL or K-IMP fails, or a failed theory cell voids a cell the outcome would use. The control is named, and no verdict is printed.
2. **COMPLEX-EXCLUDED(P).** An eligible P at PARTIAL is SEL-NOTC without modulo. Rules 3–7 are still evaluated and reported.
3. **COMPLEX-SELECTED(P, Λ, X).** P, eligible at SUPPORTED, is SEL-C at Λ on X without modulo, and Q-NULL on X is ABSENT, HANDLED or REMOVED. Λ-L results carry LIN, LIFT and H-bridge (§3), so they cannot fire this rule.
4. **SELECTED-MODULO(P, Λ, X, M).** P, eligible at PARTIAL, is SEL-C modulo M, and Q-NULL on X is neither BLOCKED nor RESTATES-H-ZM.
   - M lists each premise with its Q1, Q3 and Q4, and each named hypothesis (LIN, LIFT, H-bridge, H-PF, H-top, and any PARTIAL clause).
   - If B0 is the only such set, the label is **SELECTED-MODULO (B0 only)**.
5. **NULL-MODE-BLOCKED(P, X).** P would satisfy rule 3 or 4 off the null sector of X, but Q-NULL on X is BLOCKED or RESTATES-H-ZM. The carrier on which it is not blocked, if any, is named with its hypothesis (for example Z under H-top).
6. **AVAILABLE-NOT-SELECTED.** Q-AV gives an available structure on a stated carrier, and no eligible P reaches SEL-C, even modulo. The output lists, per candidate, which alternatives survive.
7. **INCONCLUSIVE.** Otherwise. The REPORT names the first UNDETERMINED cell, in §9's order, whose favourable resolution could move the outcome to an earlier rule.

**Undetermined answers.** Rules 4–6 fire only if no UNDETERMINED cell, resolved favourably, could give an earlier rule. Otherwise rule 7 fires.

**Always reported.**
- The per-candidate table: Q0–Q5, flags, the three-way cells, and Q-NULL per carrier.
- AV-H and AV-C.
- The justified closure: the joint selection of all candidates eligible at SUPPORTED.
- The gap list: for each alternative, the weakest member between the closure and SEL-C.
- The E-NET comparison, within its class.

**Disclosed in advance (does not enter the rule).**
- B0 exists, so rule 4 is reachable through AOP-KIN alone.
- AOP-KIN's PK-CONT cells give CX-CRTE SAT for R, C and H. CX-CRTE alone is therefore SEL-NONE unless its stability clause adds a failure.
- By K-OSC (c), CX-OSC alone excludes R-desc only through a clause beyond its positivity and symplectic clauses.

## 9. Order of work, bound and stopping

1. Controls (§7) and the co-premise freeze, committed as E1 before any cell.
2. Q-AV: reading of the inputs, then nodes AV-H and AV-C.
3. Q-SEL, in the order CX-OSC, CX-COMP, CX-PHASE, CX-EOBS, CX-CRTE: first the flags, then Q1, the Q2 three-way cells, Q3, Q3e, Q4 and Q5.
4. Sets of at most three candidates with co-premises, computed from published theorems in EVIDENCE §4 or by hand derivation.
5. Q-NULL for every SEL-C or SEL-W cell, per carrier, at αμ = 1/d first.
6. Pressure tests (§10), then the outcome (§8), then the productivity test (§11).

**Bound.** EVIDENCE §4 plus at most one further confirmed source per candidate. An [O] source is confirmed against its text before use, or not used.

**Stop** when the outcome is fixed and three consecutive pressure passes give no NEW finding (§A.31), or at the bound.

## 10. Pressure tests (§A.31)

These apply to every favourable answer: SEL-C, SEL-W against R or H, Q3 SUPPORTED, or Q-NULL HANDLED or REMOVED.
1. **Import.** Re-read the statement and motivation for a target, or for a reason chosen because it yields C.
2. **Real countercheck.** Does R-desc or real QT satisfy an equally motivated variant? If a variant of equal motivation selects R or H, the candidate fails the hard-to-vary test (§A.29).
3. **Hidden hypotheses.** List every hypothesis of the theorem used: BMU's postulates, Alfsen–Shultz's JB-algebra setting, and FP-4 especially.
4. **Level.** Λ-L versus Λ-C. Λ-F is excluded (K-POLY, O-4).
5. **Linearity.** Is LIN carried (§3)? Does the result survive the leading-order lift of R_q (scalar, αμ = 1/d)?
6. **Null sector.** Is a handling H-ZM restated (K-IMP (iii))? Does it conflict with unit C or F-SLICE-HZM?
7. **Carrier transfer.** No T result is reported on Z, or the reverse.

## 11. Productivity test (§A.31)

The unit is a **gem** iff it yields a fact strictly stronger than the baseline of EVIDENCE §3, and that fact either constrains a claim or exposes a hidden assumption. The baseline is COMPLEX-CARRIER-1's availability results, AOP-KIN's reused cells and B0.

Examples of a gem:
- a candidate's three-way cell with its modulo set;
- an exclusion of H at Λ-L;
- a proof that a candidate cannot exclude R on a stated carrier;
- a Q-NULL answer for a named candidate.

A result that restates availability, or B0, is a non-gem. Findings are classified NEW, POSITIVE, ELABORATING, CONFIRMING or BORDERLINE.

## 12. Invariants and checkpoints

**Stage checkpoints.** Each is a commit or record made by the coordinating session, with its SHA recorded on the guiding PR:
- **P0:** PLAN.md and EVIDENCE.md, committed alone.
- **R1:** the plan review verdict on the PR.
- **A2:** the owner's execution approval.
- **E1:** REPORT.md with the controls table and the co-premise freeze only.
- **E2:** the full REPORT.md.
- **R3:** the result review.
- **O4:** the owner's decision on preservation.

| Invariant | Measured at | How |
|---|---|---|
| Plan precedes execution | E1 | P0 is an ancestor of E1; the PLAN.md blob at E1 and E2 equals the blob accepted at R1 |
| Questions, candidates, flags, decision rule and outcomes frozen | E2 | PLAN.md blob unchanged (same check) |
| Controls before cells | E1, E2 | E1 contains no candidate cell; E2's control table equals E1's |
| Reuse, not redo | E1 | K-REUSE: each reused cell quoted with its AOP-KIN section and matched to `442fca84` |
| No premise adopted; no manuscript, Lean, tool or registry change | E2 | the diff of E2 against `D` is confined to the unit directory |
| Every Λ-L cell carries LIN, LIFT and H-bridge; every cell carries Λ and carrier | R3 | reviewer check, cell by cell |
| Exact claims are exact | R3 | each exact claim cites exact algebra or a confirmed source; no floating point |
| Null sector addressed | R3 | a Q-NULL row for every SEL-C or SEL-W cell, per carrier |
| Off-`main` references traced | E2, O4 | the REPORT's trace table (as in §13), re-run before landing |

## 13. §A.42 item 8 trace (planned)

| Reference | Use | Class |
|---|---|---|
| #914 c.7284869131; #914 c.7278823197 | authorization; method | provenance |
| #914 c.7285179493 (owner scope text for this unit) | scope | provenance |
| AOP-KIN r1 at `442fca84`, PLAN blob `7ddbfc4d` (branch `research/aop-kin-914-20261130`, PR #1678) | reused scheme and cells; B0 | support off `main`: a gap, closed by AOP-KIN landing no later than this REPORT, or by narrowing every cell that uses it; the report is unreviewed, so reused cells are REC-UNVERIFIED inputs (§A.46 item 7) |
| A5-PHYS rev1.1 at `5990f8fa` (branch `research/a5-phys-1049-20261130`) | §3 linearity condition | support off `main`: the same treatment; unreviewed |
| COMPLEX-CARRIER-1 REPORT-r2 and PRESERVATION.md; #1169 c.7187418279 | Q-AV, Q-NULL, K-OSC, K-NULL, K-SYM; the owner's restriction | support on `main`; partially verified, model-reviewed |
| F-SLICE-HZM and HZM-ENERGY-SOURCING (unit C) records | H-ZM status for Q-NULL | support on `main`, at their stated status |
| Main and SM lines at `D` | inputs | support on `main` |
| External literature (EVIDENCE §4) | Q1–Q3e; cells | external published support, confirmed before use |

## 14. Owner questions

- **OQ-1.** Resolved before review: the scope text is recorded at #914 comment 7285179493.
- **OQ-2.** Comparison class. Default: the three-fold way {R, C, H} decides, and the other KF-C countervalues are reported only. Alternative: all KF-C countervalues decide.
- **OQ-3.** Is a Λ-L selection an acceptable answer "at a named level", given that it is REPRESENTED-ONLY for OI and carries LIN? Default: yes, capped at rule 4.
- **OQ-4.** Hand algebra only (default), or one exact-arithmetic script for K-OSC, K-NULL and AV-H under a named launch?
- **OQ-5.** Bound. Default, as in AOP-KIN: EVIDENCE §4 plus one confirmed source per candidate.
- **OQ-6.** This unit reuses AOP-KIN's and A5-PHYS's cells. Should it wait for their result reviews before executing? Default: it may execute, but it cannot land before them.

## 15. What this plan does not do

- It adopts no premise, proposes none, and changes no manuscript, posit or status.
- It does not re-prove COMPLEX-CARRIER-1, re-score AOP-KIN, score FP-4's physics, or re-source H-ZM.
- A selection, if found, is a selection of a description at a named level. It is neither a derivation of quantum mechanics from OI nor a claim about ontology.
