# Independent review of cumulative accessibility

**Goal link (§A.47).** For #1723 under #914, decide which constraints on using retained observations follow from the tested updates and which depend on the admitted preparations, readers and physical effects.

**ACCEPT** the conditional mathematical results and controls in [RESULT.md](RESULT.md) for a separate owner decision. I reviewed draft #1938 at author commit `50a98834f3c688bbdb5eca863034078b1e519e26`. One source comment needs the narrow reading given below. I found no blocker to the stated results.

## The rounded selection test

[The necessity proof](S2.md) and [the cubic construction](S5.md) use the same [Lean update](L2.lean). Its six centred inputs, integer division and lag subtraction agree with the rule in #1927 at source snapshot `08bbaf52`. The correspondence is by inspection. The new comparison tests a change of request across data backgrounds. The earlier single-source flag test does not give this conclusion.

* **Necessity.** For a fixed pair of answer symbols and each differing coordinate, the three data pairs force changes $0,d,-d$. Even when $d=-d$ modulo 65536, these cannot fit two consecutive residues. Hence the lower endpoint of the allowed pair of residues must vary. This survives cancellation in the incoming sum and lag. Under `Released`, the varying displacement requires a current produced after release, one tick earlier at a neighbour or two earlier at the site. The witness may vary by coordinate and comparison. No unique causal path follows.
* **Attainment.** The blank lag and `disjoint` give the initial separation. The same eight starts retain both marks in the first lag. Each axial pair contributes $k(B-A)$ and the next origin update adds back $A$. This realizes the exact bit at tick two. Combining these checked identities with the general obstruction is a valid paper specialization. The tick-one collision rules out even a decoder of all currents plus the request on this stock. Access to the lag permits a mathematical decoder. The centred predecessor already carries the marks, so this example supplies no fresh acquisition or early versus late request comparison.
* **Scope.** Arbitrary copies, summaries, cooperative storage and returns within the closed evolution remain covered when every starting slot satisfies the separation condition. The exact pattern must be common to both requests, on fixed sites and positive ticks, including any specified silent slots. An extra input, a trial-dependent choice of reader or multiple acceptable patterns requires its own test. [L2](L2.md) shows why. The single-site bound $|A|+|B|\le 3$ even allows different injective codes, but needs fixed integer sum displacement and fixed modular lag displacement. Wrap on data-bearing carriers defeats the integer hypothesis. The parity example uses a prepared XOR and a broader output criterion. The propagated widths 4 and 36 check out. At tick two the paper bound $13+4r$ counts at most four per varying parent plus twelve for the new error and one endpoint.

## Other claims and controls

* [L1](L1.md) gives a growing minimal conflict on one attained family. Every deletion can use a different circuit. Even auxiliary rows preserve the parity obstruction to one common circuit. The in-place compiler and the single-use nonlinear repair strengthen the familiar affine observation. Unfolding a fixed circuit into wires is a sound paper bridge. An odd returned row suffices with the marks. An external scheduler or nonlinear reader changes the allowed operations.
* [L3](L3.md) goes beyond the fixed-region and fixed-lag comparisons in MeasMove and WaveSpan. The parity coordinates give the archived wave equation by substitution. A nonzero winding fixes the shared drift even in another component. On full two-slice support the failure witnesses preserve every queried value and hence the complete attained adaptive branch. The eight-site decoder and the extra visits at times 11 and 12 agree with half-turn refocusing. This settles passive transcript recovery. Physical collection and reuse remain open.
* [L4](L4.md) requires additive matching on both starting slices. With predicted inputs the remainder contrast ranges from $-4$ to $4$ and multiplication by 21845 gives nine distinct residues. The cubic controls attain all nine. A later departure requires a path of departures. Geometry alone is insufficient, as the cancellation control shows. Antipodal equality codes need no mixed departure. This distinguishes the result from both ordinary causal overlap and the selection test.
* [L5](L5.md) establishes a genuine timing comparison for the supplied Boolean actuator. Both records survive, the rotating request is isolated until release and the same law achieves both minima. For any allowed feedback law and common interior start, the older actuator slot cannot orient the two disagreements at first contact after release 2 or 3. The minima are ticks 4 and 5. On the delayed run the helper already writes the answer at 4 and two actuator bits supply its parity code. Release 4 succeeds by 5. Neither a universal action delay nor a storage limit follows.
* [L6](L6.md) derives separation from an involutive contact and injective continuation. With full support, XOR contact and arbitrary local permutations, complete helper restoration is possible exactly for $D^2=1$. Read the comment above [`clean_iff`](L6.lean#L98-L99) narrowly. The theorem fixes XOR. Only necessity in the unscored finite-carrier test extends to arbitrary involutions. An identity contact could never write the requested comparison. For a three-cycle one blank bit can keep the mark, and recoding preserves later choices by conjugation. Discard changes reversibility. Two contacts restore the answer and helpers for finite work, and a third supplies disagreement.

These comparisons address the cited OI results, with no claim of literature priority. The classical implementations supply no quantum separation. No calibrated laws from #1934 or #1937, Bell premises or record-conditioned statistics are transferred here.

## Independent replay

I verified the GitHub draft head and matched all 18 local files to the immutable directory by size and Git blob hash. The [plan](PLAN.md) matches its reviewed SHA-256. I checked all six reports, both follow-ups and the source statements against their controls. I replayed each final source once, serially, using the [pinned environment](BUILD.md), Lean 4.33.0, two threads and warnings as errors. Every exit was zero. Source digests and complete output matched the final author runs byte for byte.

| Source | Call | Seconds | Peak KiB | Axiom reports |
|---|---|---:|---:|---:|
| L1 | 35 | 2.643 | 1648416 | 17 |
| L2 including both follow-ups | 36 | 4.544 | 2628132 | 34 |
| L3 | 37 | 3.121 | 2773352 | 8 |
| L4 | 38 | 4.378 | 1871772 | 28 |
| L5 | 39 | 1.990 | 1651640 | 11 |
| L6 | 40 | 3.003 | 2824248 | 15 |

All 113 reports used subsets of `propext`, `Classical.choice` and `Quot.sound`. I found no placeholders, new axioms or native evaluation shortcuts. Replay used 19.679 of 60 seconds. The 40 calls including author failures used 115.188 of 300 seconds.

**Boundary.** Physical sourcing and any restriction covering all usable effects remain unresolved. Preserve the OI-superset target. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. This review adds no physical premise and reopens no suspended work. Scientific acceptance and merge remain owner decisions.

**Signed** · Codex independent reviewer `independent_access_result_review` · 2026-12-14 07:17:10 UTC. I had no role in plan design, plan review, authorship or execution of the exploration.
