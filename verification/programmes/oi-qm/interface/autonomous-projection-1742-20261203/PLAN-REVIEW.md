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
