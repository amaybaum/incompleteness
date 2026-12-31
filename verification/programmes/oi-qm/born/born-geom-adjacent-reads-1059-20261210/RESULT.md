# BORN-GEOM preparation equivalence under adjacent-pair reads

**Every archived single-read preparation equivalence survives the adjacent-pair comparison at all 14 keys.** Each of the four full adjacent-pair tables factors exactly through the unit and four single-read marginals at that key. The rank remains four and the archived time advance acts by cyclic permutation of the four pair blocks. This result uses the supplied counting laws and passive trajectory reads. Physical measurement sourcing remains **NOT PASSED**.

## Scope and inputs

The owner authorized the plan at SHA-256 `c70520de58cac33fd8a4bdbfed988aa1e03de81d2dcef034cfa406f0b04fe001`. Preregistration `7c23ed98fb232cb46b5032b6e76979e1925e089c` records the plan and independent plan review. Claude's classification concerns the same six archived single-read fragments and supplies the overlap comparison. The adjacent-pair dependence test below uses their archived inputs directly. [Owner approval](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7586439394) · [Writer activation](https://github.com/amaybaum/incompleteness/issues/1059#issuecomment-7586444883) · [Preregistration](https://github.com/amaybaum/incompleteness/commit/7c23ed98fb232cb46b5032b6e76979e1925e089c) · [Advisory comparison](https://github.com/amaybaum/incompleteness/issues/1059#issuecomment-7585913637)

At each key the eight columns are ordered `(c,t)` with source `c=0,1` and delay `t=0,1,2,3`, grouped by source. The column of \(M\) is \((u,p_0,p_1,p_2,p_3)\), with \(u=1\) on normalized states and \(p_s\) the outcome-zero probability at relative delay \(s\). Normalize each archived ray by its unit evaluation. The nine archived effect evaluations are the unit, four outcomes zero and their complements. The pattern table supplies the bit \(b_s=1\) exactly when the site-0 read at that delay is zero. Hence in pattern-bit ordering `00,01,10,11` the physical outcome pairs are `11,10,01,00`, respectively. Preserve the full multiplicities of the source patterns and use the same denominator at every shift of a given column. [Archive and stored ordering](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/verification/programmes/oi-qm/born/born-geom-1059-20261208/comp/certificates.json#L1) · [Pattern and encoding definition](https://github.com/amaybaum/incompleteness/blob/66c9feb46493aabea27e6ee4cd30a9384965cee7/verification/programmes/oi-qm/born/born-restrict-1059-20261210/RESULT.md#L12-L25) · [Per-key pattern table](https://github.com/amaybaum/incompleteness/blob/66c9feb46493aabea27e6ee4cd30a9384965cee7/verification/programmes/oi-qm/born/born-restrict-1059-20261210/RESULT.md#L122-L143)

## Exact factorization

Write \(z_s\) for the `00` probability in the pattern-bit block at adjacent delays \(s,s+1\), with delay indices modulo four. The two marginals and the unit fix the rest of the block. Its four entries, in the declared order, are

\[
\big(z_s,\ u-p_s-z_s,\ u-p_{s+1}-z_s,\ p_s+p_{s+1}-u+z_s\big).
\]

At the first ten keys in the table below, no pattern has two cyclically adjacent zero bits. Thus \(z_s=0\) for all four delays on every column and every mixture. At the remaining four keys the sole pattern with two cyclically adjacent zero bits is `0000`, occurring once among the four records of source 0 and absent from source 1. The source-0 pattern weights, counted in ones, are \(4,3,3,0\), and both source-1 weights are \(3\). For total column weights \(a_0,a_1\) on the two sources, \(u=a_0+a_1\), \(\sum_i p_i=(5/2)a_0+3a_1\) and \(z_s=a_0/4\). Therefore the same linear expression works at every delay,

\[
z_s=\frac{3u-p_0-p_1-p_2-p_3}{2}.
\]

These block formulas supply an explicit rational matrix \(L\) with \(J=LM\) at each key. Conversely, summing and marginalizing the four blocks gives \(M\) from \(J\). The kernels coincide. The exact elimination independently obtains \(3u/2-p_0-p_2\) for each nonzero `00` row. It agrees with the displayed expression because the alternating pattern counts sum to zero in each source, giving \(p_0+p_2=p_1+p_3\). Joint block multiplication checks all 16 rows of the factorization on all eight columns of each key. Each alignment and certificate uses that key's own pattern multiset. [Exact replay](checks/adjacent-replay.txt) · [Pattern table](https://github.com/amaybaum/incompleteness/blob/66c9feb46493aabea27e6ee4cd30a9384965cee7/verification/programmes/oi-qm/born/born-restrict-1059-20261210/RESULT.md#L122-L143)

| Fragment representative | Key `(rule, prep)` | Source counts `N0,N1` | Rank `M → J` | `00` row at every delay |
| --- | --- | --- | --- | --- |
| `(2,3)` | `(2,3)` | `3,2` | `4 → 4` | `0` |
| `(2,3)` | `(24,5)` | `3,2` | `4 → 4` | `0` |
| `(2,3)` | `(74,3)` | `3,2` | `4 → 4` | `0` |
| `(2,5)` | `(2,5)` | `3,2` | `4 → 4` | `0` |
| `(2,5)` | `(24,3)` | `3,2` | `4 → 4` | `0` |
| `(2,5)` | `(74,5)` | `3,2` | `4 → 4` | `0` |
| `(34,3)` | `(34,3)` | `3,4` | `4 → 4` | `0` |
| `(34,3)` | `(56,5)` | `3,4` | `4 → 4` | `0` |
| `(34,5)` | `(34,5)` | `3,4` | `4 → 4` | `0` |
| `(34,5)` | `(56,3)` | `3,4` | `4 → 4` | `0` |
| `(130,3)` | `(130,3)` | `4,2` | `4 → 4` | `(3u − Σp)/2` |
| `(130,3)` | `(152,5)` | `4,2` | `4 → 4` | `(3u − Σp)/2` |
| `(130,5)` | `(130,5)` | `4,2` | `4 → 4` | `(3u − Σp)/2` |
| `(130,5)` | `(152,3)` | `4,2` | `4 → 4` | `(3u − Σp)/2` |

Advancing a column by one delay rotates its singleton coordinates by one and its joint coordinates by one four-entry block, with the unit fixed. The replay checks these identities against the stored column permutation `(1 2 3 4)(5 6 7 8)` and the archived ray action. Thus the rotation acts on the refined signature span and agrees there with the old time advance under the mutually determining signatures. [Archived action](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/verification/programmes/oi-qm/born/born-geom-1059-20261208/RESULT.md#L12-L28) · [Exact replay](checks/adjacent-replay.txt)

## Controls and replay

The synthetic positive control uses patterns `0100` and `1000`. The first marginal specifies the full mixture, and its first pair block is \((0,1-p_0,p_0,0)\). The synthetic negative control uses the equal mixtures of `0000,1100` and `0100,1000`. Their full singleton signatures are both \((1,1/2,1/2,0,0)\), while the first pair blocks are \((1/2,0,0,1/2)\) and \((0,1/2,1/2,0)\). The `00` gap is \(1/2\). Both controls passed before evaluating the keys. Every archived column passed normalization, complement and singleton alignment, both marginal checks in every pair block, the shift checks and direct multiplication of the rational factorization. [Exact replay](checks/adjacent-replay.txt)

Run `python3 checks/check_adjacent.py certificates.json BORN-RESTRICT-RESULT.md` with the unmodified pinned files above. The check validates their Git blob identities and performs one rational elimination of `[Mᵀ | Jᵀ]` per key. It reports the `00` coefficient rows of \(L\), from which the block formula recovers the other rows. The successful calculation took 0.031 process CPU seconds. An initial local parser bug halted before any control or key was evaluated. The replay uses the corrected multiline parser. [Replay script](checks/check_adjacent.py) · [Replay output](checks/adjacent-replay.txt)

## Evidence boundary

The conclusion is exact for mixtures of the eight supplied counting laws at each key and the fixed cyclic adjacent-record menu. The factorization describes dependence of probabilities on the archived marginals. The study leaves physical preparation, same-update acquisition and retention of both reads with complete failure accounting, and representation questions for the extended menu open. The exact #1871 pattern table at `66c9feb46493aabea27e6ee4cd30a9384965cee7` must reach `main` before or with any dependent landing. [Preparation and read sourcing boundary](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/verification/programmes/oi-qm/reconstruction/prep-extension-914-20261208/RESULT.md#L54-L65) · [Material support](https://github.com/amaybaum/incompleteness/pull/1871)
