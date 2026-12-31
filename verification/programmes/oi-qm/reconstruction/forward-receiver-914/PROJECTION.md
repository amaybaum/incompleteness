# What survives a free exterior?

[Window fixed before inversion](ADMISSION.md) · [Rule and complete histories](REPLAY.md) · [Computation](projection.py) · [Implications](projection.json) · [Input traces](leaves.tsv)

**Goal link (§A.47).** Does protecting the apparatus at release contradict what a local reader needs, or only particular values chosen to realize that behaviour? Hold both channels together. The results below concern arbitrary finite exterior completions for each sign, with the same vacancy.

## Full table · a forward contradiction on four slots

Use the 188 lags and 243 currents of W in [history.json](history.json). In either full-table sign just four of them suffice for this test. Put P = (2,2,5) in the common coordinates. Its coordinate sum is 9. The three neighbours with sum 8 have the following currents on slice 8.

| Site | (1,2,5) | (2,1,5) | (2,2,4) |
|---|---:|---:|---:|
| Current | 32767 | 32767 | 0 |

Each is three steps from at least one A, so its lag enters the cut-9 inputs for 13. P itself is four steps from either A. W fixes its current at 9 to zero. These entries come from the [full table][full]. The slots impose extra data. In both examples the matching actuator has current −2x at 13, yet the small example lacks these two large lags.

If the release agrees with vacancy off the source, P has current zero at 7. The three neighbours with sum 10 also have current zero at 8. These four equalities follow from the forward bound in [REPLAY.md](REPLAY.md). In particular the three outward inputs lie **outside** W and cannot simply be filled with the example's entries. Now apply the actual forward equation at P.

$$
y_9(P)=\rho\big(G(32767+32767)-0\big)=21845.
$$

This contradicts the specified zero for **both** signs. No inverse uniqueness is needed here. Any extension retaining that forward row and the same reach and vacancy facts has this conflict. If the rule changes, even just the way the two large currents combine, check those dependencies afresh. The contradiction uses no detector, silence or sign-symmetry assumption beyond the stated vacancy and source constraint.

### A separate obstruction in the same input trace

Even without a source bound, the full W values alone violate earlier actuator silence. For the matching A at slice 5 the inverse uses only the lag slice within odd distances 1 or 3 of A and the current slice at even distances 0 or 2. All 63 slots are among the inputs to A at 13. A lag first returns locally after one forward step, and face detours have even excess length. These are statements about paths before cancellations.

On the matching channel let k = 0 for positive and 1 for negative. The inverse rows for the six neighbours of A give

| Site | B | S | X | V = A+u | N | M |
|---|---:|---:|---:|---:|---:|---:|
| Sum on slice 7 | −x | −2x | −x | −21845−k | 0 | 0 |
| Subtracted slice 8 | 0 | 0 | 0 | 0 | 0 | 0 |
| Current on slice 6 | 0 | −x | 0 | −7282 | 0 | 0 |

For example at V the nonzero inputs are C with −32766−k and A+2u with 10921. At N the two E terms cancel. The [side rows][sides] and the complete replay give these sums. With A at 7 blank this forces

$$
y_5(A)=\rho\big(G(-7282-x)-0\big)
=\begin{cases}-2428 & x=+1,\\ -2427 & x=-1.\end{cases}
$$

Check forward with the required blank at 5 and this same row at 6. The current at 7 would be −2428 or −2427, respectively, contradicting zero. A nonblank value at 5 violates silence even if no new start occurs then. This second argument first uses the inverse when inferring the earlier face values from W. The direct conflict at P is independent of that inference.

## Small example · where the implication stops

Every out-of-reach difference on either sign has at least one exterior input to its inverse still within source reach. For instance, in the matching frame the last such difference is at p = (3,−1,3), slice 3. The complete example has −2x there, where release requires zero. To reconstruct this current the three outward neighbours at 4 must agree with vacancy. None of the three inward currents at 4 or the subtracted value at p at 5 is fixed by the completed propagation. One unresolved chain reaches the lag at (6,−1,3) for positive, or (−2,3,3) for negative, in **common** coordinates. These are possible inputs, with no assertion of influence.

The release lag at the matching H gives a second way to locate the freedom. Its inverse has 1159 distinct cut-9 inputs. Of those, 782 remain undetermined on each sign after W, the forward bound, required values and all whole-row implications below. The known ones agree with the supplied state. Any successful completion must change at least one of the remaining inputs to replace the initial H lag x by zero. No single such change is certified to work. Neither sign nor their joint feasibility is decided.

## Necessary conditions alone

In each sign impose the blank initial H pairs, prescribed H and inward pairs over cuts 7–9, common clock pairs and blank B,A through 9. Test zero H drives at 7 and 8 when their inputs are known. Fix the five non-H parents into each B at 9 and the five non-B parents into each A at 10 to vacancy. Require blank A at 10. The bridge and actuator equations then give respectively x at 10 and 11 in the matching channel. The other channel must stay blank through 13. On the matching channel leave later values unassigned unless forced. Apply the same release bound. This step imposes no parity restriction, chosen compensator, prescribed W, isolation or extra current agreement.

Both implications stall. For example in the matching bridge equation at 7 the inputs H and R are both −x. With A at 7 and B at 6 and 8 blank, [the side-sum condition][lag] requires

$$
C_7+E_7+F_7\in\{x,2x,3x\}.
$$

The three individual terms remain undetermined. In particular C at 9 is fixed to zero, yet the inverse for C at 7 contains the unfixed slice-8 site B+2u. This equation has several free operands. Sharing sites across equations, including the shared actuator neighbours, does not let the tested whole-row implications fix these sides. The full-table contradiction uses two particular large lag values. The side condition provides no such prescription. No completion or general exclusion follows.

## Exact scope and reproduction

Use the [coupling-graph locality argument][cone] with site and slot as the vertex. In forward time the current copies into the next lag. Each new current uses all six current neighbours and its own lag. Reversing the direction exchanges the two outer times. The dependency set of a current before slice 8 consists recursively of the six neighbours one slice later and the same site two slices later, stopping at 8 or 9. This is a union of possible inputs, without any test for effective influence. For each earlier conflict [leaves.tsv](leaves.tsv) gives its site, slice, reason, expected and actual values. R marks failure of the reach bound and M a required value. The last four columns give counts and first leaves outside W, then the same after excluding protected leaves, ordered by slice and coordinates. A dash denotes no free leaf. The full table has one direct conflict per sign with no missing leaf under W alone, and 17 per sign with the reach bound included. These counts concern the complete example's disagreements whose inverse inputs are fixed.

The propagation uses 67253 site-time points. Take the union over examples and signs of the observation stencils back to release, and inverse stencils to cut 9 from the earlier observations and all changed release entries. The geometry of this finite set is reused when removing W. The release values from the examples are **never** imposed. Seed only the required values, vacancy outside reach and, in the W comparison, the chosen window. With both outer times in range, evaluate each equation in either direction when all seven operands are assigned. Check agreement on repeat derivations. Stop at a checked contradiction or after a complete pass adds nothing. No solving for a missing face, branching, search, or inference from assumed blank exterior. This is an incomplete implication test.

[projection.json](projection.json) lists each implication in derivation order as (target slice, site, step, value). For step +1 read all faces one slice later and subtract the value two later. Step −1 reads earlier. In the path records each row gives the target slice and site with operands ordered +1,−1,+2,−2,+3,−3 by coordinate axis, then the subtracted value. Null means unknown. The small windows each yield 284 additional values. With only necessary conditions the seven-operand rule yields no additional value beyond the seeds. A forward contradiction is stored as the input row, its prediction and the required current.

After [the complete replay](REPLAY.md), from the same directory run

```sh
timeout -s KILL 25s prlimit --as=469762048 --cpu=25 --fsize=4194304 --core=0 -- python3 -B projection.py scratch
cmp scratch/projection.json projection.json
cmp scratch/leaves.tsv leaves.tsv
```

Expect exit 0 and byte equality. The cache must match the original whole-history digests. This stage starts no additional history.

[full]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/quiet-receiver-914/CURRENTS.md#L7-L57
[sides]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/quiet-receiver-914/CURRENTS.md#L58-L92
[lag]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/quiet-receiver-914/RESULT.md#L50-L76
[cone]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/lean-mathlib/OIBridge/RegionTower.lean#L248-L307
