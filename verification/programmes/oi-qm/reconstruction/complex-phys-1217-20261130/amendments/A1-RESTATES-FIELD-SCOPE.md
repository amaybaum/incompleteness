# COMPLEX-PHYS under #1217: amendment A1, scope of RESTATES-FIELD

## Status

- **What this is.** An amendment to the frozen plan, PLAN.md at `76ff9eecb22827d4201cdd6116b5a8e07ac6ff39` (blob `c187316771f9c087df1b9c05e3a8505b2bc20767`). It is made under §A.41 and §A.50 item 5, on the owner decision quoted below.
- **What it changes.**
  - The scope of the RESTATES-FIELD flag (PLAN §5).
  - The K-IMP evaluation (PLAN §7).
  - The reading of PLAN §6 condition 2 under the owner's rule (§3 item 4): an alternative that was not tested is not counted as excluded.
- **What it leaves unchanged.** PLAN.md, EVIDENCE.md and the E1 report: REPORT.md at `c83868f241aeac2c574ad37ac7ef0031f06be3dd`, blob `b6ed7f4cdbf664e427886437fceb05834e99669b`, sha256 `61539082df8ebbbe1a2dea04fcee13eeb2d3da51ec5f7429c01ae4a79ad52068`. These are not edited.
- **Evidence level.** Model-written paper execution: hand algebra and source reading. Nothing here is established on `main` (§A.46 item 1).
- **Next step.** The candidate cells do not start until a targeted independent confirmation of this amended control is recorded, as the owner decision requires.

## 1. Owner decision

#914 comment 7286848840, posted 2026-11-30T17:47:26Z from the account `amaybaum`, quoting the owner (`amaybaum`, coordinating session, 2026-11-30):

> Approve both recommended control corrections. Preserve the original failed controls and document the amendments to the frozen plans under §A.41 and §A.50 item 5.

> 2. COMPLEX-PHYS — Approve option (a)
>
> Apply RESTATES-FIELD only where its mathematical terms are defined.
>
> * Operator-algebra clauses: assess real, complex and quaternionic theories using the stated centrality interpretation.
> * State-space clauses: assess the full candidate class.
> * Inapplicable cases: record as such, rather than treating them as failures or successes.
>
> State the applicable scope in each verdict. Do not infer selection of complex quantum mechanics from excluding alternatives that were never meaningfully tested.
>
> Preserve the original failed calibration case and obtain a targeted independent confirmation of the amended control.

The decision's operational table reads: "COMPLEX-PHYS | Clarify control scope and resume after targeted confirmation".

**Authority.**
- *§A.41.* The failed result showed only that the checker could not apply as frozen, not a defect in any candidate. The owner has approved replacing it with a check that establishes the same requirement directly, and the failed result is kept.
- *§A.50 item 5.* Amending a frozen plan requires the owner's approval, and it is recorded above.

## 2. The original case and its failure (kept on record, unchanged)

From the E1 REPORT, §1 K-IMP, verbatim:

| FIELD+ (Λ-C) | "a fixed J with J² = −1 commutes with every observable and every reversible map" | no | **not determined under definitions alone on the full KF-C class**; see below | no | RESTATES-FIELD only | not RESTATES-FIELD under the frozen definition | **FAIL** |

> **Why FIELD+ (Λ-C) fails.** PLAN §5 defines the Λ-C form of RESTATES-FIELD as: "under definitions alone, on the full KF-C class (classical, real, complex, quaternionic, spin factors and other balls, polytopes), the formalization picks out exactly the complex theories". The case does not reproduce that value, for three reasons.
>
> 1. **On the three-fold way it does pick exactly C.** Read J as an element of the theory's own operator algebra, as K-QUAT reads "central":
>    - real QT: the observables generate M_n(R), whose centre is R;
>    - complex QT: the centre of M_n(C) is C, and i commutes with every unitary;
>    - quaternionic QT: the centre of M_n(H) is R.
> 2. **On the rest of the class, the definitions do not determine it.**
>    - Classical theory fails as the real diagonal algebra. It satisfies the clause as a commutative complex C*-algebra: i is central and commutes with the permutation automorphisms.
>    - Spin factors and polytopes have no operator algebra that the definitions fix.
> 3. **The only reading available for every GPT fails for complex QT.** That reading takes J as a linear map on the state space V commuting with the reversible maps. Under U(n), the Hermitian matrices decompose as the trivial summand plus the adjoint representation of real type, so no J with J² = −1 commutes with them.
>
> So the clause has no presentation-free truth value on the full class. Its value on classical theory depends on the presentation, and under the presentation-free reading it excludes complex QT.
>
> This is a defect in the frozen case or definition, not in any candidate, of the kind recorded in AOP-KIN DV-0.

That K-IMP result stays recorded as FAIL at E1. Nothing below changes it.

## 3. Amended rule for RESTATES-FIELD (replaces the Λ-C form in PLAN §5)

1. **Clause type.** Each clause is classed by the terms it uses:
   - **operator-algebra clause:** its terms are defined through a theory's algebra of operators, for example "commutes with every observable", "central" or "commutant";
   - **state-space clause:** its terms are defined in the generalized-probabilistic-theory vocabulary of states, effects, reversible maps, composites and statistics;
   - **Λ-L clause:** its terms are those of PLAN §2's descriptions on the real lift.

   A clause using terms of more than one type is assessed on the narrowest of the applicable scopes.
2. **Where each type is assessed.**
   - **Operator-algebra clauses:** on real, complex and quaternionic QT of every N.
     - J, "central" and "commutes with every observable" are read in the theory's own operator algebra M_n(R), M_n(C) or M_n(H), linear over its scalars. This is the centrality reading K-QUAT uses.
     - Every other KF-C theory is INAPPLICABLE for such a clause.
   - **State-space clauses:** on the full KF-C class: classical, real, complex, quaternionic, spin factors and other balls, and polytopes.
     - A theory on which a term of the clause is not fixed by the definitions alone is INAPPLICABLE for that clause.
     - For a composite, the term is fixed by the definitions only as the tensor product over the theory's own scalar field. That product exists for the commutative scalar fields R and C, and for classical theory, whose composite is unique. It does not exist for H, which is not commutative.
   - **Λ-L clauses:** on R-desc, C-desc and H-desc as defined in PLAN §2. The Λ-L form of PLAN §5 is unchanged.
     - On T at αμ = 1/d, C-desc and H-desc exist only on V_rest, since J_F does not exist on V_null (COMPLEX-CARRIER-1 Proposition 3).
     - For a clause on V_null, C-desc and H-desc are therefore INAPPLICABLE, and only R-desc is assessed.
3. **When the flag is set.** For each theory or description in its scope, the clause is assessed as holds, fails or INAPPLICABLE. INAPPLICABLE is neither a pass nor a fail.
   - The flag is set iff, on the theories where the clause applies, it holds exactly for the complex theories (or for C-desc), and its motivation supports nothing beyond that.
   - Every verdict states its applicable scope and lists the INAPPLICABLE theories.
4. **Owner's rule, verbatim:** "Do not infer selection of complex quantum mechanics from excluding alternatives that were never meaningfully tested."
   - **Applied to PLAN §6 condition 2.** An alternative that is INAPPLICABLE for a clause counts as untested, never as excluded.
     - A value that would need its exclusion is not reached.
     - The value is at most SEL-W, naming the untested alternative, and SEL-NONE if no alternative is exhibited as failing.
   - **Applied to the flag.** A flag verdict on a stated scope says nothing about the theories outside it.

## 4. K-IMP re-evaluated under the amended rule

IMPORT and RESTATES-H-ZM are assessed as in PLAN §5, unchanged. RESTATES-FIELD is assessed under §3 above.

| Case | Statement | Clause type, scope | IMPORT | RESTATES-FIELD (scope; INAPPLICABLE) | RESTATES-H-ZM | Expected | Obtained | Result |
|---|---|---|---|---|---|---|---|---|
| IMPORT+ | "the kinematics is the one that reproduces the observed interference statistics" | state-space (statistics); full KF-C class | yes: names interference statistics | no: under definitions alone it holds for no determinate theory, since which statistics are observed is data, not definition. Scope: full KF-C class; none INAPPLICABLE | no | IMPORT only | IMPORT only | PASS |
| IMPORT− | FP-1 with its frozen motivation | state-space (mixing); full KF-C class | no | no: it holds for every KF-C theory, since all are convex. Scope: full KF-C class; none INAPPLICABLE | no | no flag | no flag | PASS |
| FIELD+ (Λ-C) | "a fixed J with J² = −1 commutes with every observable and every reversible map" | operator-algebra; real, complex, quaternionic QT | no | yes. Real: fails, since the centre of M_n(R) is R. Complex: holds, since the centre of M_n(C) is C and i commutes with every unitary. Quaternionic: fails, since the centre of M_n(H) is R (K-QUAT). The statement carries no motivation. Scope: R, C, H. INAPPLICABLE: classical, spin factors other than the qubits of R, C and H, polytopes | no | RESTATES-FIELD only, on scope R, C, H | RESTATES-FIELD only, on scope R, C, H | PASS |
| FIELD+ (Λ-L) | "G is the full ω-preserving commutant of F" | Λ-L; R-desc, C-desc, H-desc | no | yes. It holds for C-desc: the ω-preserving commutant on one elliptic frequency is G_C (E1, K-OSC (c)). It fails for R-desc (G_R ≅ O(m)) and for H-desc (G_H ≅ U(m/2)). No motivation. Scope: R-desc, C-desc, H-desc; none INAPPLICABLE | no | RESTATES-FIELD only | RESTATES-FIELD only | PASS |
| FIELD− | PK-LOC with its frozen motivation | state-space (composites), with the composite taken as the tensor product over the theory's own scalar field (§3 item 2); full KF-C class | no (AOP-KIN Q1 INDEPENDENT) | no. Classical: holds (unique composite; AOP-KIN cell SAT). Complex: holds. Real: fails (K-RLOC). Scope: classical, real, complex. INAPPLICABLE: quaternionic (no tensor product over the noncommutative H), spin factors other than the real and complex qubits, polytopes | no | no flag | no flag | PASS |
| HZM+ | "the E-null static subspace L_0 (the constant mode, and for even L the staggered mode) is gauge and is quotiented" | Λ-L, clause on V_null; on T at αμ = 1/d | no | no: it is defined from (F, ω, E) and holds for R-desc; C-desc and H-desc do not exist on V_null, so it cannot hold for C-desc. Scope: R-desc. INAPPLICABLE: C-desc, H-desc | yes: H-ZM's content (COMPLEX-CARRIER-1 Proposition 5) | RESTATES-H-ZM only | RESTATES-H-ZM only | PASS |
| HZM− | "stationary states on V_null satisfy w = 0" | Λ-L, clause on V_null; on T at αμ = 1/d | no | no: it holds for R-desc, and C-desc and H-desc do not exist on V_null. Scope: R-desc. INAPPLICABLE: C-desc, H-desc | no: the constraint without the quotient of L_0 | no flag | no flag | PASS |

**Under the amended rule, every case passes.**

**FIELD− does not test local tomography against quaternionic QT.** The amended FIELD− verdict does not assess quaternionic QT: it is INAPPLICABLE there. That question remains CX-COMP's quaternionic cell, decided in Q-SEL, and no exclusion of quaternionic QT is inferred from this control (§3 item 4).

## 5. Effect on E1

- **Other controls.** K-OSC, K-RLOC, K-QUAT, K-NULL and K-REUSE passed at E1 and stand unchanged. The reading check stands.
- **The original failure.** It stays on record (§2).
- **Rule 1.** Under this amendment, PLAN §8 rule 1 no longer fires on K-IMP. The candidate cells (PLAN §9 steps 2–6) start only after the targeted independent confirmation required by the owner decision is recorded on PR #1683.
- **Scope statements in the cells.** Every flag verdict and every three-way cell then states its applicable scope under §3.
- **Co-premise freeze.** The freeze of E1 §2 is unchanged.
- **Landing dependency.** Unchanged: the unit does not land before AOP-KIN's and A5-PHYS's accepted records are on `main`.

## 6. §A.42 item 8 trace (this file)

| Reference | Use | Class |
|---|---|---|
| #914 c.7286848840 | authority for the amendment (quoted) | provenance |
| PLAN.md at `76ff9eec`; E1 REPORT.md at `c83868f2` (PR #1683) | the frozen rule and the original failure, quoted | support off `main`; lands with the unit |
| AOP-KIN r1 at `442fca84` | the PK-LOC classical cell and Q1 used in FIELD− | support off `main`: a gap, closed when the accepted revision lands on `main` no later than the unit's report |
| COMPLEX-CARRIER-1 REPORT-r2 (`main`) | the HZM cases; V_null and V_rest (Proposition 3) | support on `main`; partially verified, model-reviewed |
