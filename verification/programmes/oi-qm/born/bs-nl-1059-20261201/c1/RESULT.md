# BS-NL C1 cycle census (#1059, part (b), Q4c): controls and census status

**Plan.** `verification/programmes/oi-qm/born/bs-nl-1059-20261201/BS-PLAN.md`, blob
`5e9f0723edf98c37f086bec6bcb811d9f7fd0cc4`, sections 7 to 10 and 14. Computation C1 approved by the owner for
local execution on 2026-12-05. C2 is outside this record.

**Status.** The VOID-set controls K-LIN-C1 and K-DEG pass. The census cells were not computed: the plan does
not fix two points that change the computation (OP-1, OP-2 below), and section 14 stops the unit at such a
point. No Q4c label is assigned.

## Instances (section 9)

- d = 1, q = 2, L in {5, 6, 7, 8}; d = 1, q = 4, L in {5, 6}; d = 2, L = 3, q = 2; d = 3, L = 2, q = 2;
  K-LIN-C1: d = 1, L = 5, q = 3.
- Members: LIN (alpha in {1, 3^-1 mod 4} at q = 4, alpha = 1 at q = 2), S4, R_q, S1, S2, S3; X-NL at q = 4
  only. Degenerate instances run only as K-DEG.
- State encoding: integer index, base-q digits, current slice in digits 0 to N-1, previous slice in digits N to
  2N-1. Neighbours are the 2d sites i +/- e_j, read as a multiset.

## Controls (section 8)

| Control | Known answer | Measured | Outcome |
|-|-|-|-|
| K-LIN-C1 | LIN, d = 1, L = 5, q = 3, alpha = 1: shell E = 1 has 19,440 states in 2,160 cycles (SM:296) | 19,440 states, 2,160 cycles; E conserved mod 3 on every state; traversal census agrees with the labelled census | PASS |
| K-DEG | each degenerate instance reproduces the linear map it equals | 24 instances; the step map equals the reference on every state, and cycle-length multisets, longest cycles and their invariance agree | PASS |

K-DEG instances, each compared on every state:
- X-NL at n = 1 and S3 at q = 2 against LIN (alpha = 1), at d = 1 (L = 5 to 8), d = 2 (L = 3) and d = 3 (L = 2).
- S2 at d = 1 against LIN (alpha = 1), at q = 2 (L = 5 to 8) and q = 4 (L = 5, 6).
- R_q at d = 1, q = 2 against S1, at L = 5 to 8.
- d = 3, L = 2, q = 2: phi^2 = id for LIN and for S3; S4 against the once-read neighbour sum.

At d = 2 the degenerate members are read over the four neighbours, as their formulas are written over the
neighbours. A comparison of S1 with LIN at d = 1, L = 5, q = 2 returns unequal maps, so the K-DEG comparison
can fail. Both controls are green, so the VOID rule of section 7 does not fire on them.

## Open points (stop under section 14)

- **OP-1, the Q4c marginal rule.** Plan text: "TYPICAL: cycles whose one-site and adjacent-pair empirical
  marginals lie within total variation 0.05 of uniform hold at least 0.99 of phase space." Not fixed: whether
  the site variable is the (current, previous) pair in (Z/q)^2 or the current value in Z/q; whether a cycle's
  marginal is taken at every site and every adjacent pair or averaged over sites and pairs; at d >= 2, whether
  adjacent pairs run along every axis. Each choice can change a TYPICAL label.
- **OP-2, R_q at d = 2.** Plan text: "The d = 1 analogs, which only the computations of §9 use, are fixed
  here." Section 3 fixes R_q at d = 3 (divisor 3) and d = 1 (divisor 2); section 9 lists the instance d = 2,
  L = 3, q = 2 with R_q among the members. No d = 2 form of R_q is fixed.

## Labels

None. The [EC] table of Q4b-at-instance and Q4c labels is produced only after OP-1 and OP-2 are fixed by
the owner, and then at the listed instances only. Such labels never carry POS and never support a class
statement (section 6, Q4c; section 9).

## Resources

All instances ran locally in subprocesses limited to 4 GiB of address space and to the remaining CPU budget
of 7,200 s. Two runs of the controls used 143.6 CPU s in total; the largest instance (d = 1, L = 6, q = 4,
2^24 states) peaked at 1.72 GB resident.

## Regeneration

```sh
python3 c1_census.py --controls OUTDIR   # writes OUTDIR/controls.json and OUTDIR/cpu_ledger.json
python3 c1_census.py --census OUTDIR     # writes OUTDIR/census.json; refuses while OP-1 or OP-2 is open
```

Requires Python 3 and NumPy.
