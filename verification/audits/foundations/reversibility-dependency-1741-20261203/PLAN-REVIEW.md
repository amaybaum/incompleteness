# Plan review: reversibility dependency audit (#1741)

The plan was reviewed independently by a reviewer who did not write it, against the owner's
plan-review checklist (test sensitivity, discriminability, non-predetermination, satisfiability of
validity conditions) and the scope approved at #914 comment 7369522074.

| Round | Plan commit | PLAN.md SHA-256 | Verdict |
|---|---|---|---|
| 1 | `bcf97b87` | `92ca48d1d0f0272b908134a2f0e42b0b95a75ab19f0a47645fd41a94c0e21a4e` | revise (11 required fixes) |
| 2 | `ee148f47` | `0709ff5e86193c89bd134a02dbcf19d4108804efa3875d4a34f9a148dac0c4c7` | revise (4 one-line fixes) |
| 3 | `0a1b343f` | `0747934d26e80e536060f926ce0757357c76948ca97ab9a73f493e0a1173ad69` | accept with nits |

Round 1 found:
- R15 cited at the wrong line;
- a conclusion stated in advance that was false in general (finiteness alone already excludes
  targets that are not eventually periodic);
- conditions in the W-list that are not implied by bijectivity;
- an overstated necessity class;
- missing outcome classes;
- an unstated object of the hypotheses;
- a missing support row (§A.42 item 8);
- evidence-layer and scan-control gaps;
- a missing §A.41 table.

Round 2 found:
- a necessity prong that could not be met on a finite carrier;
- an incorrect example for class (e): every permutation of a finite set is conjugate to its
  inverse by an involution;
- no controls for (c′) and (e);
- a duplicated label (d).

All were applied and confirmed. The remaining optional nit, naming the reindexing lemmas in C1's
pattern list, is applied in the accepting commit. The accepted plan is PLAN.md with SHA-256
`96f80a68e9a2d35bff4dc3620019d4b673704bfa0c44d4e6746f101d1e781d1f`; execution follows from it under the existing authorization.

## Result review

The independent non-author reviewer who reviewed the plan also reviewed the result against the
accepted plan. The reviewer re-ran the embedded C1 scan read-only and matched its output digest.
The reviewer also checked the controls, every (b), (e) and (d1) row, the physical-necessity tags,
each "statement stronger than its proof" flag against its source at D, and the eventually-periodic
sketch.

| Round | Result commit | RESULT.md SHA-256 | Verdict |
|---|---|---|---|
| 1 | `0e86fe47` | `17b34cc7f1d9894f42b2f87aab6a791da89b26316ddb3bc7d0742daadf5fed1a` | revise (5 in-place fixes) |
| 2 | `ba746da3` | `07a3d96dbbc4622054782ff321b03e20055be3dc4e23d05b420a064778f62fa6` | accept with nits |

Round 1 required five fixes:
- fibrewise injectivity is a stated hypothesis of Main:338, not an off-menu condition;
- the physical-necessity tags of R20a and R20b were inconsistent;
- two role-tag counts were wrong, and one table row did not render;
- the H7 kernel attribution was wrong;
- one construction was unsupported for stochastic targets and is replaced by citations.

Round 2 added two optional nits on §11 open items. Both are applied in the accepting commit. The
accepted result is RESULT.md with SHA-256 `d6e3ae72a5329489b7e578f2bdf24c3fc88e43961545d816ccf8fdb32591a622`.

Every weakening classified on reading is a paper derivation. Kernel statements remain bijective.
Each proposal that bears on the manuscripts (§4, §8) is for owner decision, and none is applied.
