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
20 l < 19 K_pair, where K_pair is the number of adjacent-pair values (q^4 governing, q^2 secondary), has
adjacent-pair TV > 1/20 by the support bound and is not tabulated. Numerically: l >= 16 at q = 2 and l >= 244 at
q = 4 (governing); l >= 4 at q = 2 and l >= 16 at q = 4 (secondary). The secondary reading is the same rule on
current values, in Z/q at one site and (Z/q)^2 at an adjacent pair.

## Instances and cells (section 9)

- d = 1, q = 2, L = 5 to 8: LIN, S4, S1. R_q (the duplicate of S1), S2, S3 and X-NL (n = 1) are degenerate.
- d = 1, q = 4, L = 5, 6: LIN (alpha = 1 and alpha = 3 = 3^-1 mod 4), S4, R_q, S1, S3, X-NL. S2 is degenerate.
- d = 2, L = 3, q = 2: LIN, S4, S1, S2. S3 and X-NL are degenerate; R_q is omitted.
- d = 3, L = 2, q = 2: R_q, S1, S2. LIN, S3, S4 and X-NL are degenerate. No cell of this instance is compared
  with LIN. Here R_q and S2 are the same map, so the 33 cells hold 32 distinct maps; the R_q cell at this
  instance carries the MS3 flag and adds no independent datum.
- States are encoded as integers in base q: current slice in digits 0 to N-1, previous slice in digits N to
  2N-1. Neighbours are the 2d sites i +/- e_j, read as a multiset. At d = 2 each formula is read over the four
  neighbours. For LIN, S4, S1 and S2 these four-neighbour forms are the literal reading recorded at OP-2; the
  owner's OP-2 resolution omitted R_q at d = 2 and left this reading in place.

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

- K-LIN-C1's count of 19,440 states depends on E alone. Only the 2,160 cycles and the conservation of E test the
  step. The independent review checked that a mutated step, F(u) + v, fails both (1,630 cycles, conservation
  broken).
- The K-DEG entry for LIN at d = 3, L = 2, q = 2 compares LIN with itself; only its phi^2 = id check is
  substantive.
- No plan control covers the nonlinear drives at non-degenerate parameters. They are covered by the internal
  direct-TV check above and by the independent review's recomputation of 18 cells with a different encoding,
  which matched this record exactly.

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
the governing conditions (i) and (ii). The smallest worst-cycle TV under the governing rule is 3/56 (about 0.054),
for S1 at d = 3, L = 2, q = 2; S1 at d = 1, L = 6, q = 2 attains the same value.

Necessary length bounds (TV ≥ 1 − l/M for l < M, the code's 20l < 19K_pair): l ≥ 4 (one site) and l ≥ 16 (adjacent pair) at q = 2, and l ≥ 16 and l ≥ 244 at q = 4; for current values, l ≥ 2 and 4 at q = 2, and 4 and 16 at q = 4. These bounds are necessary, not sufficient. (a) No cell is excluded by system size: every instance has at least 1,024 states. (b) In 13 cells the dynamics produces no cycle long enough for the adjacent-pair test, which is a dynamical result (table). (c) In the other 20 cells, cycles holding the listed mass of phase space meet the length bound and still fail the marginal test. At d = 3, L = 2 the class obstruction stated below applies in addition. Every original NOT-TYPICAL label stands. C1 tests individual cycles only: the uniform law is invariant on the finite carrier, and its marginals are exactly uniform at every instance, so no C1 label bears on ensemble uniformity.

| cells | longest vs adjacent-pair bound | governing cause; (c) mass | secondary cause; (c) mass |
|-|-|-|-|
| d=1 q=2 LIN, L=5/6/7/8 | 10/6/14/8 vs 16 | (b) | (c): 0.996 / 0.981 / 0.9998 / 0.989 |
| d=1 q=2 S4, L=5/6/7/8 | 22/30/77/80 vs 16 | (c): 0.186 / 0.242 / 0.420 / 0.418 | (c): 0.879 / 0.932 / 0.946 / 0.962 |
| d=1 q=2 S1, L=5/6/7/8 | 50/126/112/280 vs 16 | (c): 0.361 / 0.791 / 0.649 / 0.978 | (c): 0.801 / 0.690 / 0.901 / 0.667 |
| d=1 q=4 L=5: LIN α=1 and α=3 | 20 vs 244 | (b) | (c): 0.500 |
| d=1 q=4 L=5: S4 | 180 vs 244 | (b) | (c): 0.708 |
| d=1 q=4 L=5: R_q, S1, S3, X-NL | 8110 / 6460 / 3140 / 4500 vs 244 | (c): 0.871 / 0.843 / 0.449 / 0.686 | (c): 0.806 / 0.953 / 0.827 / 0.680 |
| d=1 q=4 L=6: LIN α=1 and α=3 | 12 vs 244 | (b) | (b): 12 < 16 |
| d=1 q=4 L=6: S4 | 60 vs 244 | (b) | (c): 0.571 |
| d=1 q=4 L=6: R_q, S1, S3, X-NL | 19170 / 9114 / 1368 / 756 vs 244 | (c): 0.785 / 0.726 / 0.296 / 0.202 | (c): 0.984 / 0.993 / 0.964 / 0.903 |
| d=2 L=3: LIN | 6 vs 16 | (b) | (c): 0.965 |
| d=2 L=3: S4, S1, S2 | 552 / 72 / 68 vs 16 | (c): 0.948 / 0.457 / 0.288 | (c): 0.877 / 0.9999 / 0.9998 |
| d=3 L=2: R_q, S2 | 12 vs 16 | (b), plus the class obstruction | (c): 0.984, plus the obstruction |
| d=3 L=2: S1 | 84 vs 16 | (c): 0.428, plus the obstruction | (c): 0.672, plus the obstruction |

The (c) masses are the independent reviewer's: the mass in cycles at or above the length bound minus the passing
mass, to three decimals.

Under the secondary reading, the cycles that pass cover at most 2725/8192 of phase space (S1, d = 1, L = 8,
q = 2), so every cell is also NOT-TYPICAL there. At d = 3, L = 2, q = 2, R_q and S2 give identical outputs. With
each neighbour read twice, both reduce to the same function of the number k of ones among the three distinct
neighbours: 0 for k = 0 or 3, and 1 for k = 1 or 2. This instance is not compared with LIN.

At d = 3, L = 2, q = 2, TYPICAL is unattainable for every map that commutes with the unit translations, under both readings. The 724 states fixed by some unit translation form a φ-invariant set of mass 724/65536 > 1/100. On it, the adjacent-pair marginal along the fixing axis is supported on the diagonal, so its TV is at least 3/4 (at least 1/2 for current values). NOT-TYPICAL at this instance is therefore not a finding about R_q, S1 or S2.

Independent reviewer evidence (exhaustive finite for the radius-1 class; sampled elsewhere; not a proof): At the other instances TYPICAL is not excluded by size: uniform random permutations of phase space reach it at d = 1, q = 2, L = 7 and 8; at d = 2; and at d = 1, q = 4, L = 5. But no radius-1 rule of 𝒞 at d = 1, q = 2 reaches it (exhaustive, L = 5 to 8; largest governing mass 0.22). No sampled local rule of 𝒞 at the other instances reaches it either (40 tables at d = 1, q = 4, L = 5; 3 at L = 6; 40 at d = 2; 20 at d = 3). At these sizes NOT-TYPICAL does not separate the members from generic local rules of 𝒞, and the 62 SAME comparisons with LIN carry no information.

## Comparison with LIN and section 7

At each instance that has a LIN cell, each nonlinear member's Q4b-at-instance and governing Q4c labels are
compared with each LIN cell. That gives 62 comparisons, all SAME, so no [EC] cell discriminates. Section 7 is
applied unchanged. Q4c cells cannot carry POS or POS-COND, and Q5 alone can give RELOCATES. The rule reads the
paper cells of `BS-PAPER-RESULT.md` on `main`, where no eligible selecting cell and no RELOCATES cell is
recorded. Rule 5 therefore fires on the paper Q5 cells, and the C1 cells add nothing. The generated verdict:
DIFFERS, from the paper cells only (Q5, M6, DEEP-DEPENDENT at t = 1 for R_q, X-NL and S1 to S3, where LIN is
CLOSED). No [EC] cell differs from LIN at its instance.

Independent reviewer evidence (exhaustive finite for the radius-1 class; sampled elsewhere; not a proof): At the other instances TYPICAL is not excluded by size: uniform random permutations of phase space reach it at d = 1, q = 2, L = 7 and 8; at d = 2; and at d = 1, q = 4, L = 5. But no radius-1 rule of 𝒞 at d = 1, q = 2 reaches it (exhaustive, L = 5 to 8; largest governing mass 0.22). No sampled local rule of 𝒞 at the other instances reaches it either (40 tables at d = 1, q = 4, L = 5; 3 at L = 6; 40 at d = 2; 20 at d = 3). At these sizes NOT-TYPICAL does not separate the members from generic local rules of 𝒞, and the 62 SAME comparisons with LIN carry no information.

## Limits

These are exact statements at the listed instances only. They carry no POS and support no class statement.
They say nothing about other L, q, d, or about larger tori. NON-UNIQUE at an instance is not the paper Q4b label,
and NOT-TYPICAL does not exclude typicality at other sizes.

At d = 3, L = 2, q = 2, TYPICAL is unattainable for every map that commutes with the unit translations, under both readings. The 724 states fixed by some unit translation form a φ-invariant set of mass 724/65536 > 1/100. On it, the adjacent-pair marginal along the fixing axis is supported on the diagonal, so its TV is at least 3/4 (at least 1/2 for current values). NOT-TYPICAL at this instance is therefore not a finding about R_q, S1 or S2.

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
