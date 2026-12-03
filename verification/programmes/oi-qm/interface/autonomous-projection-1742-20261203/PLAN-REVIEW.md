# Plan review: autonomous projected dynamics (#1742)

The plan was reviewed by an independent reviewer who did not write it. The review applied the
owner's plan-review checklist: test sensitivity, discriminability, non-predetermination and
satisfiability of validity conditions. It also checked the plan against the scope approved at
#914 comment 7369522074.

| Round | Plan commit | PLAN.md SHA-256 | Verdict |
|---|---|---|---|
| 1 | `181150d3` | `cd062df2eecce5df562cc15db7763ab35ab06b33c7938b38ef18502a202b5308` | revise (10 required fixes) |
| 2 | `1e0f9b8b` | `211a388e337f1babfcc6a97c7aefa643ab881cf36d7eb1f9b2dfa370c7188c01` | accept with nits (fixes A-C) |
| 3 | `9250b2ad` | `d76aac7b5081c1e3e764268d79090d112511305ce0c01dc60c46b785609bb88b` | accept |

Round 1 found the following:
- H1 and H2 were not stated.
- The search of `main` missed a proof on `main` of the deterministic case (A1-DS §3.3), as well
  as four kernel modules.
- A reading disclosed in advance overstated a finite-horizon construction as an all-time result.
- An open rule for `holds narrowed`.
- Two controls were credited with tests they cannot perform.
- The object of (AS) and (b2) was undefined.
- Readings that could already be made were missing from the disclosure list.
- The §A.41 table was missing.

Round 2 found the following:
- The plan did not name the step where finiteness enters, nor the paper steps outside the
  kernel.
- It relied on an unreviewed record (S16).
- The H1 verdict, now predictable from R1, was not disclosed.
- H1's third sentence had no verdict.

All findings were applied and confirmed. The writer also stated that the first clause of the
recorded form belongs to #1741.

Round 3 confirmed the fixes and the reviser's added (a2) witness. The witness is the coordinate-0
readout of the two-sided shift under the uniform Bernoulli measure. It is elementary, and it
removes the dependence on S16.

The accepted plan is PLAN.md with SHA-256
`d76aac7b5081c1e3e764268d79090d112511305ce0c01dc60c46b785609bb88b`. Execution follows from it under
the existing authorization.

## Result review

The same independent non-author reviewer reviewed the result against the accepted plan. The
reviewer re-derived every proof by hand, one direction at a time, and found no disputed proof, so
E1 was not run.

| Round | Result commit | RESULT.md SHA-256 | Verdict |
|---|---|---|---|
| 1 | `333cedc0` | `a96d758c2c57fdaef944595201e6c7b280559df7c9ad17735b7d4f7dc76b35fa` | accept with nits (4 wording fixes) |
| 2 | `82beaeb0` | `83fd9cdf76f2275304a19447532d32644bf71f8175555ca0098d1b0245142d55` | accept |

Round 1 required four fixes:
- narrow the (a1) remark for maps that are not injective;
- apply S7 within its stated scope;
- remove an unproved chain of model-size inequalities from the open question, which is stated in
  its precise form only;
- disclose that the measure deciding the (c3) refutation was added at execution.

No verdict changed. The accepted result is RESULT.md with SHA-256
`83fd9cdf76f2275304a19447532d32644bf71f8175555ca0098d1b0245142d55`. Every label marked `proved` is
a paper proof in RESULT.md that this review re-derived; it is not kernel-checked.
