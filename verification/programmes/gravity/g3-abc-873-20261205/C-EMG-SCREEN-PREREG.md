# C-EMG physical-content screen: preregistration (#873)

**Status.** Draft, not frozen. For independent review. Freezing it needs the owner's separate approval (§A.50 item 5). Paper only. No candidate is examined in this record, no premise is adopted, and no criterion, label or verdict of the existing records changes.

**Owner decision** (`amaybaum`, 2026-12-05, recorded verbatim at #1783 comment 7443138984), item 5: "Approve a separate physical-status cap on C-EMG until SEL is discharged, and prepare a preregistered physical-content screen. Preserve previous verdicts under their original criteria." The owner's instruction for the screen, as relayed to the writer: "Introduce a narrowly defined physical-content screen, fixed before testing candidates. An emergent quantity agreeing with emergent energy by construction does not independently explain physical energy. It must possess physical content beyond its mathematical definition."

**Goal link (§A.47).** #873, G3-A on C-EMG: fixes, before any candidate is examined, the test a C-EMG candidate must pass before any physical-energy content is claimed for it. It decides no candidate and no label.

**Records.** `PLAN.md` rev4, `STAGE0.md`, `A1-RESULT.md`, `A2v-A3-RESULT.md` and `CRITERIA-REV1.md` (with its C-EMG physical-status cap) in `verification/programmes/gravity/g3-abc-873-20261205/`.

***

## 1. Role and limits

- **Scope.** The screen applies to C-EMG candidates only. Once frozen, it is an addition to K-TRIV for C-EMG (`CRITERIA-REV1.md` §5(b)).
- **What passing gives.** Passing is necessary before any physical-energy content is claimed for a C-EMG candidate. It is not sufficient.
- **What passing does not give.** It does not discharge SEL, by exclusion or otherwise. It does not lift the C-EMG physical-status cap, which holds until SEL is discharged (`CRITERIA-REV1.md` §1). It is not evidence of correspondence: on C-EMG, E-g holds by construction (STAGE0 §5).
- **What a failure does.** A screen failure changes no G3-A label. It records that the candidate's physical-energy content is not established.

## 2. Definitions (fixed now)

- **Defining data D_def(C).** Everything C's definition reads: the visible evolution's transition data and eigenphases, `a_*`, any lift or branch, and any premise named for C. The result lists it before any test.
- **Declared composite.** A visible system split into two parts V₁, V₂, each a region of the partition, coupled by the native dynamics of (S, φ). Alternatively, the visible system V together with an independently specified probe P that has its own native evolution. The composite and its preparation class 𝒫 are fixed before the test.
- **Restriction rule.** C must be defined on each part by the same rule, from that part's data only. If no such rule exists without a premise, the tests below are UNTESTABLE, with the premise named.

## 3. Tests

- **PC-1, exchange balance.** For every preparation in 𝒫, over the coupled evolution, ΔC(V₁) + ΔC(V₂) is zero, up to a boundary term bounded by c·|∂V₁| with c independent of the state.
  - The balance must be derived from the dynamics: an identity or a theorem about the coupled evolution.
  - Conservation of the total C(V) because C(V) is a function of the visible evolution U_V does not count: any such function commutes with U_V.
- **PC-2, independent record.** There is a record procedure R, specified before the test, whose records read only data outside D_def(C), such as the other part's or the probe's configurations. Its records determine ΔC(V₁) on 𝒫, in the sense ker R ⊆ ker ΔC(V₁) (GR-PROJECTION, "Common structure").
- **PC-3, non-circularity audit.** The derivations used in PC-1 and PC-2 do not use:
  - C's agreement with `a_*` Ω_eff;
  - E-g;
  - any premise adopted to define C.

  The result lists every input of both derivations and checks each against this list.

## 4. Decision rule (first match, per candidate)

1. **VOID:** a control of §5 fails. No candidate verdict is issued.
2. **UNTESTABLE-PC:** a test needs a premise or a PLAN §3 item. The premise or item is named. This does not count as a pass.
3. **FAIL-PC:** PC-1, PC-2 or PC-3 fails. The failing test is named.
4. **PASS-PC:** all three pass.
5. **OPEN:** undecided on paper. Anything needing enumeration stops and goes to the owner (PLAN §6).

A verdict is stated for the declared composite and 𝒫 only. It carries the C-EMG cap and SEL's status.

## 5. Controls (fixed now, run before any candidate)

| Control | Object | Required outcome | Expected reason |
| --- | --- | --- | --- |
| K-BC (negative) | C_bc = `a_*` Ω_eff under any lift, and any function of it | Not PASS-PC (FAIL-PC or UNTESTABLE-PC) | PC-1: its total is conserved because it is a function of U_V. Its parts' values need a lift and a locality-selected branch, P-LIFT and P-LOCBR (`A2v-A3-RESULT.md` §1). PC-2: its only records are the transition data in D_def |
| K-ORB (negative) | A cycle period or orbit indicator of the visible evolution | Not PASS-PC | Conservation by construction; no restriction rule to parts; no exchange |
| K-POS (positive, synthetic, outside C-EMG) | The Q2R bond total on a torus split by a cut into V₁ and V₂, with its configuration-defined density | PASS-PC | PC-1 by the identity of NE:53-55: ΔE(V₁) = −flux across the cut = −ΔE(V₂), up to at most 2 per crossing edge. PC-2 by V₂'s configuration records. PC-3: no eigenphase, `a_*` or E-g enters |

K-POS shows that the screen can be passed. It is a control of the screen's logic, not a C-EMG candidate. It confers nothing on Q2R, which stays a comparative model failing E-g. If K-BC or K-ORB passes, or K-POS fails, the screen is defective and stays unfrozen.

## 6. Freeze and order

- The tests, definitions, decision rule and controls are fixed by this record once the owner approves its freeze. They are not revised after any candidate is examined (STAGE0 §6).
- Before freezing, the controls are re-derived on paper in a separate result and independently reviewed.
- Candidates are examined only after the freeze. Each candidate's composite and preparation class are declared before its tests.

## 7. Invariant → checkpoint (§A.41)

| Property asserted | Checkpoint |
| --- | --- |
| Fixed before any candidate | The freeze commit precedes every candidate record; checked by review |
| Controls behave as required | Control result, reviewed before the freeze |
| D_def and the input lists are complete | Listed in each candidate result; checked by review |
| No SEL discharge, cap lift or label change through the screen | Review of each candidate result against §1 |
