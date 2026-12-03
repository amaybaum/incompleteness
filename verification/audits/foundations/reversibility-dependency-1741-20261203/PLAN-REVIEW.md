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
