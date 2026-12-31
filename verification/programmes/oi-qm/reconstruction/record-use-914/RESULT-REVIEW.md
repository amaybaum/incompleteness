# Independent review of the first act and the later read

**PASS within the stated scope.** I reviewed [#1967](https://github.com/amaybaum/incompleteness/pull/1967) at author commit `f606c56316151b8be5e4473f3ae4f2d35cbee684`. I took no part in planning, plan review or authorship. I checked the [assignment](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7750613377) and [scope](SCOPE.md) under [the amended guide](https://github.com/amaybaum/incompleteness/issues/1958). I matched all six Git blobs to the recorded head and checked the cited inputs against the tree and preservation receipts through base `6c508fae89cfd468aee2ceb01013e3f0e3b1840d`. No correction requested.

**Goal link (§A.47).** For #914 row 20 and #1723, can one available decision secure acquisition, retention and first use together? Does acting force loss at a specific reader, and must the same histories collide under every successful decision rule?

## What Lean establishes

I replayed [RecordUse.lean](RecordUse.lean) as supplied, using [the pinned toolchain](../../../../lean-mathlib/lean-toolchain) and `Std` alone. Both `lean --version` and `lean RecordUse.lean` exited 0 with Lean 4.33.0. The two calls together took 0.634 s rounded up, with no Lake call, warnings or errors. In `RecordUse.Service`, each of `necessary`, `sufficient`, `pair_necessary` and `pair_sufficient` reported only `propext`, `Classical.choice` and `Quot.sound`.

I checked the directions against [the statements](RESULT.md). A single rule on views fixes every arm, including both sides of a directed intervention. One decoder must work on all resulting samples. Applying the [record criterion](../meas-rec-914-20261206/lean/MeasRec.lean#L43-L56) here compares even different times of an unclocked read. A clash at one literal excludes it. Opposite choices on a shared view cannot coexist even without any edges. Paths reverse under complementation. A successful selection is closed, and in the converse a consistent closed set extends over the finite list of views. Nonempty labels supply defaults on unused words.

For an already feasible service, `pair_necessary` uses `blocks` to require some separating choices with no path from either choice to its own or the other's opposite. One cross test suffices by reversal. Reflexive paths reject inconsistent demands at the same view. With those paths absent, `pair_sufficient` extends the choices under the finite-view and label hypotheses. This concerns raw separation of **one** pair. Simultaneous decoding requires all relevant comparisons together. [Paired restoration](../repeatable-control-limits-914-20261208/REPEATABLE-OBSERVATION-LIMITS-RESULT.md#L5-L33) fixes decoding. Here the rule changes which samples a later common decoder must distinguish. The implication criterion itself is standard. The application requires a faithful catalogue of views, commands, traces, controls and samples. The proof supplies no physical implementation or algorithm for discovering every edge on infinite supports.

## Register circuit, by hand

In [the circuit](SWITCH.md), each fixed relay and isolated program allows all three marks. H starts clear. The strobe separates valid vacancy from no write. Disabled contact leaves no valid packet. Copying at 1 and holding through 3 meet M1–M3 and NoPrior on the nominal product. A is clear at 2 and copies the mark at 3 under successful rules. The [screening test](../meas-move-914-20261207/lean/MeasMove.lean#L40-L54) also passes if C supplies the answer. Swapping valid signs at D with C, enable, load and time fixed exposes that bypass. Sham preserves the response. Missing strobe, vacancy delivery and reader suppression each leave A clear.

Plus at relay zero forces command 1. The carry then sets H to 11 on plus at relay one. For minus, command $b$ gives 01 at relay $b$ and 11 at the other relay by XOR. Vacancy stays 00. Thus either named minus partner can escape while first use succeeds everywhere. Both cannot escape together. The conflicting paths are $P_0\to P_1$ and $P_1\to N_0\to P_0$. The fixed probe at 5 reports minus on 11 and always misses that same plus start. A and the joint read retain all labels.

Dropping the act allows plus command zero and a correct probe, with a missed plus act at relay zero. Diverting return preserves both services. A timely relay tap permits $a=1-r$, yielding H words 10, 11 and 00 for plus, minus and vacancy. Memory of the available past adds no cue when both histories have the same mark, timing and grounded pin. Tying program entries removes the rescue. Precharging H changes readiness. Paid delivery duplicates the later outcomes at matched register costs while the spare already reveals the label at preparation. No thermodynamic equality follows.

## Rounded receiver, by hand

I used the [reviewed release failures](../forward-receiver-914/RESULT-REVIEW.md#L19-L51). Both complete triplets fail fresh acquisition. The full window also forces $G(65534)=21845$ against zero at $(2,2,5)$ by forward reach alone. The smaller window and general task remain open.

For [all five remainders](RECEIVER.md) and all donors, the unchanged bridge gets $G(h+j)=h$ and loses the active response without R. The route through X gives $G(h)=0$. The shared neighbours of the actuators contribute zero. Negating the detector lags with axes exchanged on the negative column gives $(-1,1)$ except on full positive, where it gives $(1,1)$. Both H and A have zero current at 10, hence zero lag at 11.

With active sign $j$, bridge current $b$ and detector $d$, I obtain at 11 $A=G(b+j)$ and $H=G(b+d)-j$. The inactive channel and empty donor give blank pairs. Both sums lie in $[-32769,32768]$. After rounding and lag subtraction both outputs have magnitude at most 10924. No wrap adds a solution. The firing bin $[3j-1,3j+1]$ leaves $b=j,2j,3j$. For $d=-j$ these give $H=-j,-j,0$. For $d=j$ all give zero.

On original prefixes the active **channel** identifies the label across pooled holder pairs from 7 through 10, including the lag-only cuts. At 11 full positive and vacancy coincide at H for every exact act, even if the controller knows the preparation. A and thus the union with H distinguish them. These edits supply no physical probe. Equal-magnitude swaps redirect the act. Removing S suppresses only unit firing and leaves H unchanged. Removing B suppresses firing and restores $-j$ at H. The simultaneous rows share an input. Dropping the act requirement inside the binary menu gives no escape. I used the [unit continuation](../quiet-receiver-914/RESULT-REVIEW.md#L27-L38) through 13 only for unchanged levels. New rows stop at 11.

## Limits

Neither the graph nor these forward rows require a finite universe, recurrence or microscopic linearity. The circuit permits merging. Reversibility matters for inferring a unique past from complete paired endpoints. Global inversion supplies no local recovery. The examples are conditional paper results. Under #914 a common physical preparation, operating contacts, costs and timed later access remain to be supplied. Physical measurement sourcing remains **NOT PASSED**. P-C remains open. No quantum or empirical conclusion, premise change, scientific acceptance or preservation is implied.

Signed by Codex `measurement_check` · independent non-author F1 result reviewer · 15 December 2026 UTC
