# BS-NL C1 cycle census (#1059, part (b), Q4c)

**Plan.** `verification/programmes/oi-qm/born/bs-nl-1059-20261201/BS-PLAN.md`, blob
`5e9f0723edf98c37f086bec6bcb811d9f7fd0cc4`, sections 7 to 10 and 14. Computation C1 approved by the owner for
local execution on 2026-12-05. C2 is outside this record.

**Owner resolution of the two points the plan left open** (#1059 comment 7445531577, `amaybaum`, 2026-12-05):
"- OP-1: adopt the strict full-carrier-pair reading at every site and adjacent pair along every axis. Report
the current-value-only reading as a secondary, non-governing result." and "- OP-2: select option (a), omitting
the undefined two-dimensional R_q case."

**Q4c rule as executed.** A cycle counts toward TYPICAL iff (i) at every site its empirical marginal of the
carrier pair (previous, current) in (Z/q)^2 and (ii) at every adjacent pair of sites along every axis its
empirical marginal of the joint carrier pairs in (Z/q)^4 are each within total variation 1/20 of uniform
(TV <= 1/20). The instance is TYPICAL iff such cycles cover at least 99/100 of phase space. Marginals are taken
over the cycle's states, each weighted equally. Every comparison is in exact integer and rational arithmetic:
for a cycle of length l and counts n_x on K values, TV <= 1/20 iff 10 sum_x |K n_x - l| <= K l. A cycle with
20 l < 19 K has TV > 1/20 by the support bound and is not tabulated. The secondary reading is the same rule on
current values, in Z/q at one site and (Z/q)^2 at an adjacent pair.

## Instances and cells (section 9)

- d = 1, q = 2, L = 5 to 8: LIN, S4, S1. R_q (the duplicate of S1), S2, S3 and X-NL (n = 1) are degenerate.
- d = 1, q = 4, L = 5, 6: LIN (alpha = 1 and alpha = 3 = 3^-1 mod 4), S4, R_q, S1, S3, X-NL. S2 is degenerate.
- d = 2, L = 3, q = 2: LIN, S4, S1, S2. S3 and X-NL are degenerate; R_q is omitted.
- d = 3, L = 2, q = 2: R_q, S1, S2. LIN, S3, S4 and X-NL are degenerate. No cell of this instance is compared
  with LIN.
- States are encoded as integers in base q: current slice in digits 0 to N-1, previous slice in digits N to
  2N-1. Neighbours are the 2d sites i +/- e_j, read as a multiset. At d = 2 each formula is read over the four
  neighbours.

## Controls (section 8), run before the census

| Control | Known answer | Measured | Outcome |
|-|-|-|-|
| K-LIN-C1 | LIN, d = 1, L = 5, q = 3, alpha = 1: shell E = 1 has 19,440 states in 2,160 cycles (SM:296) | 19,440 states, 2,160 cycles; E conserved mod 3 on every state; a traversal census agrees | PASS |
| K-DEG | each degenerate instance reproduces the linear map it equals | 24 instances: the step map equals the reference on every state; cycle multisets, longest cycles and invariance agree; phi^2 = id for LIN and S3 at d = 3, L = 2 | PASS |

The census runs only when the controls record carries the digest of the same script and both controls pass.
A comparison of S1 with LIN at d = 1, L = 5, q = 2 returns unequal maps, so the K-DEG comparison can fail. As an
implementation check, the vectorized TV values were recomputed with exact fractions by walking cycles directly
(the three longest tabulated cycles in each reading, and a longest cycle where none is tabulated) at every
instance with at most 2^20 states; all agree. The six instances with 2^24 states have no such check.

## Labels, [EC] at the listed instances only

Q4b at instance is UNIQUE or NON-UNIQUE by the number of longest cycles. The invariance column gives how many
longest cycles each map sends to themselves: under every unit translation, and under R(u, v) = (v, u).

| d | L | q | member | cycles | longest length | longest cycles | largest-cycle fraction | longest invariant under all translations / R | Q4b at instance | Q4c (governing) | Q4c (secondary), typical mass |
|-|-|-|-|-|-|-|-|-|-|-|-|
| 1 | 5 | 2 | LIN (α = 1) | 156 | 10 | 51 | 5/512 | 6 / 15 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 0 |
| 1 | 5 | 2 | S4 | 194 | 22 | 5 | 11/512 | 0 / 5 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 0 |
| 1 | 5 | 2 | S1 | 76 | 50 | 4 | 25/512 | 4 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 25/128 |
| 1 | 6 | 2 | LIN (α = 1) | 700 | 6 | 670 | 3/2048 | 20 / 138 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 0 |
| 1 | 6 | 2 | S4 | 610 | 30 | 21 | 15/2048 | 0 / 21 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 0 |
| 1 | 6 | 2 | S1 | 160 | 126 | 6 | 63/2048 | 0 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 315/1024 |
| 1 | 7 | 2 | LIN (α = 1) | 1758 | 14 | 585 | 7/8192 | 18 / 63 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 0 |
| 1 | 7 | 2 | S4 | 2126 | 77 | 2 | 77/16384 | 2 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 0 |
| 1 | 7 | 2 | S1 | 648 | 112 | 16 | 7/1024 | 16 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 203/2048 |
| 1 | 8 | 2 | LIN (α = 1) | 8230 | 8 | 8160 | 1/8192 | 72 / 600 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 91/8192 |
| 1 | 8 | 2 | S4 | 7872 | 80 | 32 | 5/4096 | 0 / 32 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 0 |
| 1 | 8 | 2 | S1 | 1584 | 280 | 16 | 35/8192 | 0 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 2725/8192 |
| 1 | 5 | 4 | LIN (α = 1) | 104864 | 20 | 26214 | 5/262144 | 204 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 0 |
| 1 | 5 | 4 | LIN (α = 3) | 78752 | 20 | 26214 | 5/262144 | 204 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 0 |
| 1 | 5 | 4 | S4 | 60198 | 180 | 84 | 45/262144 | 84 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 0 |
| 1 | 5 | 4 | R_q | 2792 | 8110 | 2 | 4055/524288 | 2 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 99575/524288 |
| 1 | 5 | 4 | S1 | 4264 | 6460 | 2 | 1615/262144 | 2 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 20135/524288 |
| 1 | 5 | 4 | S3 | 20594 | 3140 | 8 | 785/262144 | 8 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 29935/262144 |
| 1 | 5 | 4 | X-NL | 6224 | 4500 | 8 | 1125/262144 | 8 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 5095/16384 |
| 1 | 6 | 4 | LIN (α = 1) | 1748024 | 12 | 1048560 | 3/4194304 | 40 / 1020 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 0 |
| 1 | 6 | 4 | LIN (α = 3) | 1748024 | 12 | 1048560 | 3/4194304 | 40 / 1020 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 0 |
| 1 | 6 | 4 | S4 | 1109316 | 60 | 48768 | 15/4194304 | 0 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 0 |
| 1 | 6 | 4 | R_q | 64240 | 19170 | 12 | 9585/8388608 | 0 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 2835/262144 |
| 1 | 6 | 4 | S1 | 85004 | 9114 | 6 | 4557/8388608 | 0 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 0 |
| 1 | 6 | 4 | S3 | 335936 | 1368 | 576 | 171/2097152 | 0 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 0 |
| 1 | 6 | 4 | X-NL | 345892 | 756 | 960 | 189/4194304 | 0 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 3363/524288 |
| 2 | 3 | 2 | LIN (α = 1) | 45408 | 6 | 42160 | 3/131072 | 4 / 7440 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 0 |
| 2 | 3 | 2 | S4 | 5458 | 552 | 12 | 69/32768 | 0 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 3987/32768 |
| 2 | 3 | 2 | S1 | 23146 | 72 | 72 | 9/32768 | 0 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 0 |
| 2 | 3 | 2 | S2 | 34524 | 68 | 72 | 17/65536 | 0 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 0 |
| 3 | 2 | 2 | R_q | 6382 | 12 | 4896 | 3/16384 | 0 / 264 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 123/8192 |
| 3 | 2 | 2 | S1 | 4156 | 84 | 96 | 21/16384 | 0 / 0 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 671/2048 |
| 3 | 2 | 2 | S2 | 6382 | 12 | 4896 | 3/16384 | 0 / 264 | NON-UNIQUE | NOT-TYPICAL | NOT-TYPICAL, 123/8192 |

Every cell is NON-UNIQUE at its instance and NOT-TYPICAL under the governing rule. No cycle at any instance meets
the governing conditions (i) and (ii); in 13 of the 33 cells, every cycle fails the support bound for adjacent pairs.
Under the secondary reading, the cycles that pass cover at most 2725/8192 of phase space (S1, d = 1, L = 8,
q = 2), so every cell is also NOT-TYPICAL there. At d = 3, L = 2, q = 2, R_q and S2 give identical outputs. With
each neighbour read twice, both reduce to the same function of the number k of ones among the three distinct
neighbours: 0 for k = 0 or 3, and 1 for k = 1 or 2. This instance is not compared with LIN.

## Comparison with LIN and section 7

At each instance that has a LIN cell, each nonlinear member's Q4b-at-instance and governing Q4c labels are
compared with each LIN cell. That gives 62 comparisons, all SAME, so no [EC] cell discriminates. Section 7 is
applied unchanged. Q4c cells cannot carry POS or POS-COND, and Q5 alone can give RELOCATES. The rule reads the
paper cells of `BS-PAPER-RESULT.md` on `main`, where no eligible selecting cell and no RELOCATES cell is
recorded. Rule 5 therefore fires on the paper Q5 cells, and the C1 cells add nothing. The generated verdict:
DIFFERS, from the paper cells only (Q5, M6, DEEP-DEPENDENT at t = 1 for R_q, X-NL and S1 to S3, where LIN is
CLOSED). No [EC] cell differs from LIN at its instance.

## Limits

These are exact statements at the listed instances only. They carry no POS and support no class statement.
They say nothing about other L, q, d, or about larger tori. NON-UNIQUE at an instance is not the paper Q4b label,
and NOT-TYPICAL does not exclude typicality at other sizes.

## Resources

Every instance ran locally in its own subprocess, limited to 4 GiB of address space and to the remaining
CPU budget of 7,200 s. The total over all runs (four runs of the controls, two of the census, and development checks)
is 761.2 CPU s. The highest peak was 1.75 GB resident, for S1 at d = 1, L = 6, q = 4.

## Regeneration

```sh
python3 c1_census.py --controls OUTDIR   # writes OUTDIR/controls.json; must be green
python3 c1_census.py --census OUTDIR     # writes OUTDIR/census.json; refuses unless the controls record matches
```

Requires Python 3 and NumPy.
