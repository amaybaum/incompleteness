# F4 · Independent result review

**PASS for separate scientific consideration of the bounded result.** The direct intervention opens one path. A matched autonomous answer conceals failed delivery. The data support both conclusions and the stated exclusions. No correction or repeat was needed.

**Goal link (§A.47).** As an embedded observer changes through its own observations, what necessary restrictions govern which distinctions it can acquire, retain, combine and use together in subsequent physical actions? Here a port can carry a distinction into its next update. Combining a history of such distinctions would require additional memory and access.

## Reviewed record

I checked all 11 Git blob IDs against the read-back of [#1952](https://github.com/amaybaum/incompleteness/pull/1952) at [`2b66f228304fe3ed40da5566bb106125faebc0b7`](https://github.com/amaybaum/incompleteness/commit/2b66f228304fe3ed40da5566bb106125faebc0b7). The seven files at the protected checkpoint `185e09df0f183bee6e2b5f79dee1ea2ae1e0c765` were unchanged. They are [PLAN.md](PLAN.md), [PLAN-REVIEW.md](PLAN-REVIEW.md), [ADMISSION.md](ADMISSION.md), [ANALYSIS.md](ANALYSIS.md), [Selector.lean](Selector.lean), [Balance.lean](Balance.lean) and [trace.py](trace.py). I also reviewed [BUILD.md](BUILD.md), [finite.txt](finite.txt), [DETAILS.md](DETAILS.md) and [RESULT.md](RESULT.md). The plan SHA-256 matched `42fd7b01ca4cf92ab778d6a89eaca9d469008358a6ad263df8efd268d9db319d` under the [owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7723743821).

## Proof and applicability

* The shrinking interval loses one site on the left and two on the right. The old lag, left current and near selector at the new front all agree. Only the far current can carry the increment across a contact. Iteration proves the selectors and earlier port pairs agree and gives exactly the claimed gated shift. The last lag copies the preceding current.
* The periodic lift is sufficient. A second copy of the changed site cannot occur in $[-k,2k)$ when the circumference exceeds $3k$. The stipulated $4k+1$ minimum suffices. Taking canonical residues makes natural subtraction in the update exact. Periodicity, the residue interpretation and application to real masses are analytical steps. The finite strips and all back edges fit in $[-20,36]$, injective modulo 64.
* Within each pointwise common prefix, closed terms cancel. The signed difference at residue $r$ is $M(h,r)-M(h,r-1)$. Cycling gives necessity and sufficiency. An identical marginal law for the prefix is insufficient, as the swapping example shows. For the four-level rule, parity requires just the two open parity totals to agree. Nonnegative zero sums justify each exclusion and induction over previously excluded starts. Surviving a deletion test alone establishes no feasible law.
* I checked both contacts against the actual lag, left, selector and selected inputs. I checked the cut and every extra prefix coordinate separately. The autonomous comparisons with unverified shifts use direct preimages. The theorem grants no physical access to an arbitrary function of a start.

## Independent finite checks

The clean pass retained all 512 launches, 128 direct and 128 screened histories, six path controls and 28 abstract cases. The inverse, indicator and address checks covered 6,284 updates and 402,176 cells. [audit.py](audit.py) uses only the stored stream and compact tables. I reconstructed the input edits, unchanged control, arrivals and losses, all 1,024 matched toggles, graph cones and bypasses, input laws, contact tests, blockers, 2,048 lag reads and competing updates. Encoding each history as its initial lag and successive currents gave the same two logs. I checked 22,651 evidence entries, including 56,891 atom comparisons with signed counts and both preimages, all 112 program comparisons and 752 menu laws. The 652 deletion entries agree with the printed reasons and fixed points.

| Test | Independent finding |
|---|---|
| Sensitivity and discrimination | Open and sham transmit at two ticks, silent at one. Site 3 blocks. Both late injections are strictly screened at the fixed deadline. Both wings pass the screened first laws. |
| Satisfiability and non-predetermination | The fair mask passes marginal tests and gives 4. Exposing it to Bob reveals a difference. The constant pair passes both tests and gives 2. The prefix and parity controls defeat the stronger inferences without their premises. |
| Direct | Only $z=8,y=1,T=4$ opens, with source mass 1/16. At tick 6 a history has excess 1/16 on the left, with preimage 8 on the left and none on the right. The missing open residues force weight zero on 8 under balance, even for parity. The delayed cut of the same source loses the path. |
| Delivery and removal | Alice passes 48/128 first toggles at each clock, then 44/128 and 48/128 second toggles. Bob passes all. None qualifies for autonomous formation or persistence. All five putative removals have second increments of 2 or 3. |
| First use | Bob's unequal programmed histories number 8/24 and 16/24 in each log. Parity gives 0/24 and 16/24. Alice has none. For A4B202 the changes 1→2 and 2→3 cancel in parity at equal weights. At current 1 the preimages are `48f` and `4f`. At 3 they are `267ace` and `267abce`. Full balance forces both changed weights to vanish. |
| Reuse | At each clock and wing the two extended logs each differ in all 24 comparisons. For either wing alone, each log excludes every normalized common law across all programs. This includes ordinary communication times. The exclusion depends on retaining the specified archive. |

At $z=8,y=1,T=4$ the programmed influence follows 8 → 7 → 6 → 5 → 3 → 2 → 0. Site 4 stays at zero at delivery. Site 3 changes from 0 to 1, switching the address read by site 2. The direct intervention raises site 4 with site 3 fixed. Both yield (1,1) → (1,2) at tick 6. At tick 8 the programmed left, selected and lag differences give $1+3-1=3$ modulo four. The same accounting gives zero for start b. Ordinary opposite arrivals are 8 and 11 at the first clock, 9 and 12 at the second. A4B002 first differs at 7, after commitment and before ordinary arrival. Alice's first differences are at ordinary arrival.

All four setting cells retain all 16 starts. The conditional signed scores at the two clocks are −13/8 and −3/2 direct, −5/4 and −3/2 programmed with later requests zero, 3/2 and 5/4 screened. Each magnitude is below 2, $2\sqrt2$ and 4. Every per-start magnitude is at most 2 here, so common reweighting cannot turn this score into a discriminator. No scheduled pair is absent or nonunique. There is no local failure flag. A discrepancy between alternate runs is unavailable to the local scoring rule.

## Replay receipts

Review opened 2026-12-15 04:57:57 UTC, with a hard stop at 05:22:57 UTC. I copied the two Lean sources byte for byte into a clean review directory and used a fresh object directory. The serial wrapper invoked pinned Lean 4.33.0 with two threads and warnings as errors as in BUILD.md. No Lake call, rebuild or other Lean invocation.

| UTC on 15 December 2026 | Command | Exit | Wall s | Peak KiB |
|---|---|---:|---:|---:|
| 04:58:34 | `python receipts/check.py Selector replay` | 0 | 2.542 | 810732 |
| 04:58:37 | `python receipts/check.py Balance replay` | 0 | 2.445 | 803772 |
| 04:58:54 | `timeout -k 1s 11s python3 -I -B trace.py "$work/finite.raw" > "$work/out"` | 0 | 2.734 | 16640 |
| 04:58:57 | `head -n -1 "$work/out" \| cmp - finite.txt` | 0 | 0.002 | — |
| 05:03:06 | `timeout -k 1s 19s python3 -I -B review/audit.py review/pass/finite.raw record/finite.txt` | 0 | 6.578 | 51044 |

The axiom closures of `through_contact`, `four_site`, `first_arrival` and `port_balance` each consist of `propext`, `Classical.choice` and `Quot.sound`. The reports for `balance` and `delete` contain only `propext` and `Quot.sound`. No placeholders or added axioms. Replay used 4.987 of 120 seconds. The aggregate is 19.262 of 300 seconds including the author probe and three failed development checks.

The first two finite commands ran from `record` with a fresh `work` at `review/pass` relative to the investigation root. The audit ran from that root. With the files together, append `python3 -I -B audit.py "$work/finite.raw" finite.txt` to the finite commands in BUILD.md. Python 3.12.14, one process at a time. The compact bytes matched and the local stream integrity check passed. Process charges were 2.728, 0.004, 6.559 and 0.107 seconds including final integrity checks. Review used 9.398 of 25 seconds, aggregate 12.703 of 60 with the author pass. No failed controls or review commands.

## Physical boundary

At launch subtracting the programs restores common inputs. One tick before each due time and again at the cut after subtracting the intended port edits, the three alternative joint laws each differ from 00. Some residuals cross the assigned wing. The first missing operation is reliable isolated delivery. The actual two-bit lag and its interaction are present. The stated storage costs for full inner histories of 26 or 28 bits and enlarged histories of 208 or 252 bits omit the reader, routing and clock. No such archive, adaptive late intervention, physical law of preparation or complete continuation test is supplied.

All changes lie inside the selector graph. In #1734 the Q packet remains screened on its window. The suspended H-SDC test retains its no-signalling result on the tested records, absorbed setting, forced ceiling and stationary-endpoint disagreement. The present rule addresses the missing update of #1821 for this layout only. The separated laws, common histories and conflicting-cell exclusions needed for #1950 remain open. No Bell separation, physical no-signalling pass, QX-6 activation, general impossibility or premise change follows. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Claude remains suspended. This review grants no scientific acceptance, publication, merge or integration authority.

**Signed** · Codex independent non-author result reviewer `selector_review` · 2026-12-15 05:05:47 UTC
