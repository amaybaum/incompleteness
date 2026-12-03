# Plan reviews: finite-precision operational equivalence

One independent non-author review of the exact plan file is required before execution (PLAN §11). Execution needs a separate owner approval.

| Plan | Exact SHA-256 | Independent reviewer | Verdict |
|---|---|---|---|
| PLAN.md rev0 (`09be398f`) | `4efdb6a0d2655c7b755a1c4b160ec3fcc29d3c9e15b435e75cf31e8adf201a0d` | independent non-author agent session | revise (R1–R10, nits N1–N7) |
| PLAN.md rev1 (`97f5d676`) | `c3bb108d475a1f49f56f99509a25e4d145683cfded60d062a23ae42867bca13f` | independent non-author agent session | revise (RR1–RR3, nits n1–n3) |
| PLAN.md rev2 (the commit adding this row) | `26f7f24eccf762396df0452284b78d4089552117033500eed020e3b664c5862e` | independent non-author agent session | revise (RD1) |
| PLAN.md rev3 (`f6ffd117`) | `370539dcf1b03f56bc3543af7671ab1ba10ccbd2e84f712ff822997c1b6602b3` | independent non-author agent session | accept |

## Acceptance record

PLAN.md rev3 (`f6ffd117a385818427485d72ba74c5ac2eef906d`, SHA-256 `370539dcf1b03f56bc3543af7671ab1ba10ccbd2e84f712ff822997c1b6602b3`) is accepted by an independent non-author agent session. The review covered rev0 `09be398f` (revise, R1–R10), rev1 `97f5d676` (revise, RR1–RR3), rev2 `95352f1f` (revise, RD1) and a byte check of the RD1 change at `f6ffd117`. The plan is paper-only. The reviewer re-checked the plan-time exact readings: r*₁ ≥ (3−√5)/4 under ι-DIM; K-ENT; K-PAR at K = 2·ord(φ); CC-COH; K-COH; K-TOY's exact reproduction of W₁'s Z/X part; and the K-CAL certificate CHSH ≥ 2√2 − 4√2·r_I − 4r_I² ≈ 2.020 for outcome-only reads; and verified the corpus citations at `0907679d`. Acceptance authorizes no execution, which needs separate owner approval. It adopts no premise or hypothesis, sources no resolution value, and leaves physical measurement sourcing NOT PASSED. It is evidence of review, not independent mathematical verification.

## Independent result review

An independent non-author agent session reviewed [RESULT.md](RESULT.md), which executes [PLAN.md](PLAN.md) revision 3 (SHA-256 `370539dc…`, unchanged). The first review, of the result at `68fd3445`, was revise on two findings:

- F1: the exact Q1-E2 value assumed fixed preparations, which the plan's class definition leaves free.
- F2: the Q2-S uniformity-in-K cell was not marked void.

The executor's revision `403cb67a` and the authorization-time commit `a3494669` were then checked as a delta. The re-check covered RESULT.md at `a3494669` (SHA-256 `d60f978a8df3a19abdde78b494a7aafadeeebe3f800853a97ba5516342fe42bc`). Verdict: accept.

**Summary label.** The summary label VOID under PLAN §7.2 rule 1 is confirmed. It comes from plan defect D1: under §5.2's first-match order, PERSISTS pre-empts the HIDDEN-BY labels that K-CAL and CC-COH require. D1 is disclosed and not repaired, and D2 and D3 are disclosed alongside it. The reviewer records that D1 and D2 were missed at plan review.

**Results the reviewer checked.** These stand whatever the label rule:

- the Q1-C threshold of 1/4, exact in both directions;
- the composition bound 22r_I + 9ε < 1/4;
- the preparation-axis threshold √2/4;
- the Q1-E2 single-shot value in [(2−√2)/8, 0.1376], with (2−√2)/4 exactly for fixed preparations;
- the K-CAL certificate CHSH > 2.0193;
- the passive Q2b bracket max{K : K ln 2 + ln K ≤ c} ≤ K_max < 2·3^{|C_V|e^c/3};
- Q2-S, uniform for passive fixed-basis records. It is labelled void (D1) and supported at [K] for each K, plus a [PD] reading of the proof term.

Two trivial nits were not applied: the degenerate case α+β = 0, and the wrapping of one line.

**Scope.** Every negative is scoped to deviations that neither drift nor depend on history. No premise is adopted and no resolution value is sourced. Physical measurement sourcing remains NOT PASSED. This review is evidence of review, not independent mathematical verification.

## Independent review of the repair plan

An independent non-author agent session reviewed [02-REPAIR-PLAN.md](02-REPAIR-PLAN.md), the plan correcting defects D1–D3 of PLAN.md revision 3. Its first review, at `83a859d8`, was revise on four findings:

- R1: keep rev3's finite-K_O restriction on PERSISTS;
- R2: make the removal rows partition;
- R3: state the carrier reading of 𝒦_1 for the 𝒜_G and 𝒜_a^free cells;
- R4: define the label of the soundness cell C8.

The delta check of `0b02eddb` (SHA-256 `f6b3acfd545d27a4940c5ac7608d98adb3cc4e0f7b2e21e0af8df7afdd3a7c97`) accepted it. The review included the owner-required checks of test sensitivity, discriminability, non-predetermination and satisfiability of validity conditions.

**Scope is unchanged** from PLAN.md revision 3 (`370539dc…`). No question, class, witness family, envelope, hypothesis, control or known answer is added or altered. The owner's condition for execution without further approval (#914 comment 7367335921, `amaybaum`, 2026-12-03T04:09Z) is therefore met.

Two self-check errata are to be recorded at RK-1. Neither changes any rule, rerun cell or control expectation:

- E1: the K-ENT sensitivity flip holds at r_P ≥ 1/√2 with r_I = 0, not at r_P + r_I ≥ ½.
- E2: K-REM on a finite net is TARGET-CLASSICALIZED at fixed horizon, not uniform. That row is therefore exercised.

The acceptance authorizes no merge and adopts no premise. Physical measurement sourcing remains NOT PASSED. This review is evidence of review, not independent mathematical verification.

## Independent result review of the repair execution

An independent non-author agent session reviewed [03-REPAIR-RESULT.md](03-REPAIR-RESULT.md), the execution of the accepted repair plan [02-REPAIR-PLAN.md](02-REPAIR-PLAN.md) (`0b02eddb`, SHA-256 `f6b3acfd…`). The executor's commits are RK-1 `ca9bb952`, RK-2 `f53e5767` and the revision `0057c970`. The designated writer's corrections are `da9c5064` and `a6751217`.

The review went through three rounds:

- REVISE at `f53e5767`, on two findings:
  - R1, C6 at ε = 0;
  - R2, the r = 0 scope of the continuum K-REM labels.
- REVISE at `0057c970`, on two findings:
  - Q1, placement of a note inside the controls table;
  - Q2, the range of the r > 0 label.
- ACCEPT on the byte check of 03-REPAIR-RESULT.md at `a6751217` (SHA-256 `f3e819da605dd1e554d23b96c60c2296af330eb3a8a80f9e25ab8223bc2fe6e9`).

What the review confirmed:

- RK-1 was committed before any cell was relabelled.
- Every control is green under the repaired rule, and every verdict prints over green controls.
- Each cell label follows the accepted rule from carried results, reused unaltered. The extension of C1 is a reading of RESULT §3's stated scope.
- The summary is INCONCLUSIVE, as stated in advance.
- The verdict-level first unsupported link is the Q1-C r-form frontier off the preparation axis.
- Scope is unchanged from PLAN.md revision 3.

The acceptance authorizes no merge, adopts no premise and changes no manuscript. Physical measurement sourcing remains NOT PASSED. This review is evidence of review, not independent mathematical verification.
