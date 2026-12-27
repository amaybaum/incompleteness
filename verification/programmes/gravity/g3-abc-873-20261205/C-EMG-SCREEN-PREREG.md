# C-EMG physical-content screen: preregistration (#873)

**Status.** Draft, not frozen. For independent review. Freezing it needs the owner's separate approval (§A.50 item 5). Paper only. No candidate is examined in this record, no premise is adopted, and no criterion, label or verdict of the existing records changes.

**Owner decision** (`amaybaum`, 2026-12-05, recorded verbatim at #1783 comment 7443138984), item 5: "Approve a separate physical-status cap on C-EMG until SEL is discharged, and prepare a preregistered physical-content screen. Preserve previous verdicts under their original criteria." The owner's instruction for the screen, as relayed to the writer: "Introduce a narrowly defined physical-content screen, fixed before testing candidates. An emergent quantity agreeing with emergent energy by construction does not independently explain physical energy. It must possess physical content beyond its mathematical definition."

**Goal link (§A.47).** #873, G3-A on C-EMG: fixes, before any candidate is examined, the test a C-EMG candidate must pass before any physical-energy content is claimed for it. It decides no candidate and no label.

**Records.** `PLAN.md` rev4, `STAGE0.md`, `A1-RESULT.md`, `A2v-A3-RESULT.md` and `CRITERIA-REV1.md` (with its C-EMG physical-status cap) in `verification/programmes/gravity/g3-abc-873-20261205/`.

***

## 1. Role and limits

- **Scope.** The screen applies to C-EMG candidates only. It is a gate on physical status only, outside K-TRIV and outside 𝒬 (`CRITERIA-REV1.md` §1, §5(b)). It removes no element of 𝒬, changes no G3-A, G3-B or G3-C label and never discharges SEL, by exclusion or otherwise.
- **What passing gives.** Passing is necessary before any physical-energy content is claimed for a C-EMG candidate. It is not sufficient.
- **What passing does not give.** It does not lift the C-EMG physical-status cap, which holds until SEL is discharged (`CRITERIA-REV1.md` §1). It is not evidence of correspondence: on C-EMG, E-g holds by construction (STAGE0 §5).
- **What a failure does.** It records that the candidate's physical-energy content is not established. Nothing else changes.

## 2. Definitions (fixed now)

- **Declared composite.** A family, indexed by the torus side L, of visible systems split into two parts V₁, V₂, each a region of the partition, coupled by the native dynamics of (S, φ), with |∂V₁| (crossing unoriented edges, with multiplicity) growing more slowly than |V₁|. Alternatively, the visible system V together with an independently specified probe P that has its own native evolution, coupled to V. The family, the preparation class 𝒫 and the evaluation interval [0, T] (T may range over a stated set) are fixed before the test.
- **Restriction rule.** C must be defined on each part by the same rule, from that part's data only. If no such rule exists without a premise, the tests below are UNTESTABLE, with the premise named.
- **Defining data D_def(C|V₁).** The configuration variables, with their times, within the range of C's definition on V₁ at the evaluation times, together with every non-configuration datum that definition reads: transition data and eigenphases, `a_*`, any lift or branch, and any premise named for C. The result lists it before any test.
- **Bound.** A constant c independent of the state, of L and of T. All bounds below are c·|∂V₁|.
- **Non-vacuity (NV).** For every constant c′, 𝒫 contains preparations, at some L and T, with |ΔC(V₁)| > c′·|∂V₁| over [0, T]. NV is fixed with the composite and checked before the tests. Without it, PC-1 and PC-2 hold for any quantity whose part changes are bounded by the boundary, with the zero record function. For a quantity with a bounded local current, the one-step ΔC(V₁) is O(|∂V₁|); since c is independent of T, NV can hold only over an unbounded set of intervals T, along which the net transport across the cut grows.

## 3. Tests

- **PC-1, exchange balance.** For every preparation in 𝒫 and every T, |ΔC(V₁) + ΔC(V₂)| ≤ c·|∂V₁| over [0, T].
  - The balance must be derived from the dynamics: an identity or a theorem about the coupled evolution.
  - Conservation of the total C(V) because C(V) is a function of the visible evolution U_V does not count: any such function commutes with U_V.
- **PC-2, independent record.** There is a record procedure R, specified before the test, that reads configuration (record) variables only: those of the probe, or those of V₂ beyond the range of C on V₁, at stated times, which may be later than T. R never reads transition data, eigenphases, `a_*`, a lift or a branch of any part, V₂ and the probe included. R determines ΔC(V₁) up to the bound: there is a function g of R's records with |ΔC(V₁) − g(R)| ≤ c·|∂V₁| on 𝒫. With c = 0 this is ker R ⊆ ker ΔC(V₁) (GR-PROJECTION, "Common structure").
- **PC-3, non-circularity audit.** The derivations used in NV, PC-1 and PC-2 do not use:
  - C's agreement with `a_*` Ω_eff;
  - E-g;
  - any premise adopted to define C, on V or on its parts.

  The result lists every input of these derivations and checks each against this list.

## 4. Decision rule (first match, per candidate)

1. **VOID:** a control of §5 fails its required outcome. No candidate verdict is issued.
2. **UNTESTABLE-PC:** a test needs a premise or a PLAN §3 item. The premise or item is named. This does not count as a pass. For a control evaluated with named premises granted (K-BC′), this rule does not apply to those premises; PC-3 records them.
3. **FAIL-PC:** NV, PC-1, PC-2 or PC-3 fails. Every failing test is named.
4. **PASS-PC:** NV and all three tests pass.
5. **OPEN:** undecided on paper. Anything needing enumeration stops and goes to the owner (PLAN §6).

A verdict is stated for the declared composite, 𝒫 and the interval set only. It carries the C-EMG cap and SEL's status. A control result evaluates NV, PC-1, PC-2 and PC-3 each, not only the first that fails.

## 5. Controls (fixed now, run before any candidate)

| Control | Object | Required outcome | Derivation the control result must contain |
| --- | --- | --- | --- |
| K-BC (negative) | C_bc = `a_*` Ω_eff under any lift, and any function of it, with no premise granted | Not PASS-PC (UNTESTABLE-PC or FAIL-PC) | Either that the restriction rule needs P-LIFT and P-LOCBR (`A2v-A3-RESULT.md` §1), so the parts' values are undefined without a premise, or the derivation of the test it fails |
| K-BC′ (negative) | C_bc as in K-BC, with P-LIFT and P-LOCBR granted to define its parts | FAIL-PC, with PC-3 failing | That every derivation of PC-1 for C_bc evaluates C_bc on the parts, so uses the granted premises (PC-3, third item). Separately, PC-2's outcome: whether any R reading configuration variables only, outside D_def(C_bc\|V₁), determines ΔC_bc(V₁) up to the bound; g = −ΔC_bc(V₂) is not available, since C_bc(V₂) reads V₂'s transition data and eigenphases. The control result derives this outcome or records it as open |
| K-ORB (negative) | A cycle period or orbit indicator of the visible evolution | Not PASS-PC (UNTESTABLE-PC or FAIL-PC) | Either that no rule defines it on each part from that part's data without a premise, or the derivation of the test it fails |
| K-NV (negative) | C(V_k) = λ·\|V_k\| for a fixed λ ≠ 0, on any composite | FAIL-PC, with NV failing | ΔC(V₁) = 0 for every preparation, so NV fails; PC-1, PC-2 (g = 0) and PC-3 then hold, which shows NV is what excludes it |
| K-MAG (negative, synthetic, outside C-EMG) | Q2R current-slice magnetization M(V_k) = Σ_{i∈V_k} b_i on the half-torus family | FAIL-PC, with PC-1 failing and NV holding | The preparation a ≡ +1, b ≡ −1: S_i(b) = −2d ≠ 0, so f ≡ 1, w = a and one step gives b′ ≡ +1. Then ΔM(V₁) = 2\|V₁\| and ΔM(V₁) + ΔM(V₂) = 2N, both unbounded relative to \|∂V₁\| along the family |
| K-POS (positive, synthetic, outside C-EMG) | Q2R bond-based regional total E_B(V_k) = −Σ over unoriented edges with both endpoints in V_k of (a_i b_j + a_j b_i), on a torus family split by a cut | PASS-PC, with c = 4 | PC-1: E is conserved (NE:53) and E = E_B(V₁) + E_B(V₂) + X, where X sums the crossing-edge terms, each of absolute value at most 2 (NE:55). Hence \|ΔE_B(V₁) + ΔE_B(V₂)\| = \|X(T) − X(0)\| ≤ 4 per crossing edge, for every T. PC-2: R reads V₂'s configuration at 0 and T, outside D_def(E_B\|V₁) = {(a_i, b_i): i ∈ V₁} at 0 and T, and g = −ΔE_B(V₂) meets the same bound. NV: a preparation family on which \|ΔE_B(V₁)\|/\|∂V₁\| is unbounded, derived. The family includes d = 1 (NE:61), which lies outside the C-Q2R class (d = 2, 3), has an affine drive and further conserved totals, and is used only as the NV family of this synthetic control. The route is: f_i = b_{i−1}b_{i+1}, so the mover fields p_i = a_i b_{i−1} and q_i = a_i b_{i+1} satisfy p′_i = p_{i−1} and q′_i = q_{i+1}, and the bond term on {i, i+1} is −(q_i + p_{i+1}). On an even ring halved by two cuts (\|∂V₁\| = 2), take q ≡ +1 and a contiguous block of m right-movers p = −1, m divisible by 4 (so each parity class carries an even number, as p_i = b_{i−1}b_{i+1} requires), ending at V₁'s right cut. After m ticks the block lies in V₂ and ΔE_B(V₁) = −2m, of order L. The control result re-derives this. PC-3: the inputs are NE:53 and NE:55 only; no eigenphase, `a_*`, E-g or premise enters |

**Discrimination.** Each condition has a control it must fail and that the others do not fail first:

| Condition | Control that must fail it | Its other conditions |
| --- | --- | --- |
| NV | K-NV | PC-1, PC-2, PC-3 hold |
| PC-1 | K-MAG | NV, PC-3 hold |
| PC-3 | K-BC′ | Its NV and PC-1 status is recorded by the control result. Its PC-3 failure shows that the rule 2 clause for granted premises works as written; since any premise-defined C fails PC-3 by definition, it does not show PC-3 separating cases |
| PC-2 | K-BC′, where its result derives the PC-2 failure | Otherwise no control isolates PC-2 (see below) |

K-POS passes all four. Among quantities defined from configuration variables alone by a part-local rule, PC-1 with g = −ΔC(V₂) implies PC-2, since R may then read C(V₂)'s configuration variables; PC-2 can therefore fail only for a quantity whose parts read non-configuration data, which is K-BC′'s case. If the control result neither derives K-BC′'s PC-2 failure nor exhibits another control that holds NV, PC-1 and PC-3 and fails PC-2, PC-2 is recorded as not shown to discriminate, and the owner decides whether to keep it before the freeze.

K-POS and K-MAG are controls of the screen's logic, not C-EMG candidates. They confer nothing on Q2R, which stays a comparative model failing E-g. If a negative control passes, or K-POS fails, including for want of a derived NV family, the screen is defective and stays unfrozen.

## 6. Freeze and order

- The tests, definitions, decision rule and controls are fixed by this record once the owner approves its freeze. They are not revised after any candidate is examined (STAGE0 §6).
- Before freezing, the controls are derived on paper in a separate result and independently reviewed.
- Candidates are examined only after the freeze. Each candidate's composite family, preparation class, interval set and NV derivation are declared before its tests.

## 7. Invariant → checkpoint (§A.41)

| Property asserted | Checkpoint |
| --- | --- |
| Fixed before any candidate | The freeze commit precedes every candidate record; checked by review |
| Controls behave as required, and each condition discriminates | Control result, reviewed before the freeze |
| D_def(C\|V₁), the NV declaration and the input lists are complete | Listed in each candidate result; checked by review |
| No SEL discharge, cap lift, 𝒬 change or label change through the screen | Review of each candidate result against §1 |
