# One apparatus across a beam splitter, an interferometer and a local eraser

**Goal link (§A.47).** Under [#914](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7699913104) with [#1723](https://github.com/amaybaum/incompleteness/issues/1723#issuecomment-7688625361), what necessary restrictions govern the distinctions an observer can acquire, retain, combine and use as earlier observations change its physical capabilities?

[Common model and proof](MODEL.md) · [Evidence, assumptions and removal tests](LEDGER.md) · [Lean record](BUILD.md) · [Plan](PLAN.md) · [Fixed tests](TESTS.md) · [Selection](SELECTION.md)

## Answer

**One conditional classical apparatus can give the ideal fresh-packet statistics on the specified finite menu.** It has a cost. The preparation coordinates the two detectors before the optical choice. The supplied weights encode the desired single-site power response. The incoming fields carry both current arm settings. With these resources, identical local threshold rules can give a single localized edge, a phase fringe, suppression by path tags and recovery under a local projection. Nothing chooses a winner after detection. The first scored event is a modeled edge. Microscopic capture and the physical origin of the weights remain open.

**The same detector history makes a different prediction on reuse.** Under the ideal direct and bright calibrations, full retention and no rearming, a second balanced packet writes at the opposite site with probability one under the preparation law. Independently routed exclusive packets with the same disarming give silence on half of the second offers. Looking only at the registered side among successful second offers would hide this difference.

**No experimental common fit is established.** Grangier, Roger and Aspect report a gated anticorrelation and separate scans. Pearson and Jackson report pulse coincidences and local projection. Neither reports the synchronized early responses, preparation stock, reset records or independent two-command interventions needed to identify the proposed mechanism. The Pearson–Jackson erratum text remained unavailable. All inferences sensitive to that correction are withheld. [The ledger](LEDGER.md) preserves the denominators, loss accounts, printed uncertainty and instrument differences.

## A preparation fixed before the settings

Use one balanced transfer followed by local integration of delivered squared field. Write $L$ for the positive balanced dose per site after self-load and $2L$ for the full incident dose in this calibration. The clean isolated detector writes on its first inclusive threshold crossing and stays disarmed through the block. Every exposure, including one with no registered pulse, updates its state.

On fresh starts, exactly one response to $(L,L)$, equally divided between the sites, together with unit response to each bright control, forces half the starts in each orientation of a low and high gap. Low means at most $L$, high means above $L$ through $2L$. Marginal calibration of the two sites alone cannot secure this. Independent gaps with those same marginals give a quarter each of blanks, left only, right only and doubles.

The [explicit construction](MODEL.md) pairs gaps in opposite order at finer doses. It prescribes cumulative mass proportional to dose at the chosen cuts. Neither held-out double rate, raw sign labels nor action rates set those weights. For delivered doses $(u,v)$ on the two primary contacts the fresh edge probabilities on the menu in order $00,10,01,11$ are

$$
\left(1-\frac{u+v}{2L},\frac u{2L},\frac v{2L},0\right).
$$

These are per clean offer. Carry the remaining histories and their actual weights separately. Power, delivery and timely one-for-one service are needed to transfer this table to increments. The menu makes no claim about exclusion at unsampled inclusive ties.

| Fresh setting | Port B rate | Port B′ rate | What controls the result |
|---|---:|---:|---|
| Direct | $1/2$ | $1/2$ | Jointly prepared gaps |
| Closed, unmarked | $(1-\cos\delta)/2$ | $(1+\cos\delta)/2$ | Two delivered phases, $\delta=\phi_0-\phi_1$ |
| Either arm blocked | $1/4$ | $1/4$ | Half the incident power rejected |
| Both path tags unread | $1/2$ | $1/2$ | Orthogonal polarizations and matched response |
| Complementary projection at B only | $\eta(1-\cos\delta)/4$ | $1/2$ | Pass-axis efficiency $\eta$ and explicit rejection |
| Vacancy, no other drives | 0 | 0 | Both gaps positive |

The local projection changes what reaches B. B′ is a different spatial port and remains flat. A separate added contact can resolve the complementary sign at B, with another supplied joint preparation. An unaccessed orthogonal path copy would prevent the modeled recovery. No remote erasure or reconstruction of an earlier particle path follows.

## What the six comparisons decide

| Evidence | Conditional conclusion | Limit of attribution |
|---|---|---|
| [L1 · Optics](L1.md) | Separate single-arm powers can be consistent with different requirements on shared and distinct rejected modes. A sharp joint completion test includes the missing phase constraints. | Native production, delivery and actual reject supports remain unknown. |
| [L2 · Origin](L2.md) | Even with full and background two-site edge tables, partner-only doubles can vary. With compatible tables and armwise union their sharp interval is $[\max(0,b_{00}+f_{11}-1),f_{11}]$. | $b$ denotes background and $f$ full. Two separately silent contributions can cross threshold together. Union can fail. A counted coincidence alone cannot establish origin. |
| [L3 · One scan law](L3.md) | A direct split and two attenuated flanks can force middle double mass $1/3$ in a calibration where comparing any two programs permits zero. | Changing only the association of readiness between sites at the middle defeats the inference. No retuning is used in the common test. |
| [L4 · Sign changes](L4.md) | A physical lead exchange after commitment can identify the raw signed change. With a sign-blind counter the same readings allow a reversal or no reversal. A separate calibrated tap separates the example. | Requires a calibrated, stable service law. A software label supplies no new physical action. |
| [L5 · Fresh settings](L5.md) | For the new independent arm commands, rates $(0,r,r,0)$ at one powered receiver require at least fraction $r$ of starts outside the class having access to at most one command. Arbitrary previous memory is allowed. | This is sharp for abstract binary response mixtures with free route weights. A timely classical field or an added classical lead can escape that class. Brida et al. tested a different switching protocol. |
| [L6 · Reuse](L6.md) | Separate bright rates and the direct table bound the withheld two fresh second-slot writes. One synchronized bright sequence can force a double or leave the range unchanged depending on calibration. | Gaps, retention, no rearming, timing and isolation through both slots must be justified. Two writes need not be two captures. |

## Two selected discoveries

**[S5 · The cost of a known loss of readiness](S5.md).** Let $A$ be the mass left after excluding starts certified unable to increment receiver 0 through the deadline under any of the four fresh assignments. Keep those blocked starts in the original denominator. For each command corner $i$ with adjacent corners $j,k$, the exceptional mass must also be at least $p_j+p_k-p_i-A$, and every $p_i\le A$. Together with L5 this is sharp even when blocking and the routes can be correlated arbitrarily. For $(0,1/2,1/2,1/2)$ with first-only and second-only route masses each $1/4$, the minimum rises from $1/4$ to $1/2$ if half the starts are certified blocked. Silence observed separately at each command is insufficient. For $(0,r,r,0)$ the free-route minimum stays $r$ when $r\le A$. Larger $r$ is impossible. Earlier disarming can supply such a block only if there is no other timely path to service.

**[S6 · The cost of one common history](S6.md).** Let $t$ be the double rate at the attenuated middle and $x$ the two fresh writes on the second balanced exposure. With unrestricted gap pairs and a common direct table the two separate ranges combine freely. Exclude a gap at most $m$ paired with one above $2L$ in either order, where $m<L$ is the middle dose. In the stated example both separate ranges remain $[0,1/4]$, yet **$x\le t$** is required. Another calibration passes each component test and admits no common stock under that same restriction, even before measuring either withheld response. No evidence from the optical papers establishes this bound on readiness mismatch.

## Disposition

The [kernel checks](BUILD.md) concern finite completion, feasible histories, access and response ranges. The joint optical construction, device interpretation, numerical examples and comparison with publications are analytical. The supplied quantum reference permits the target. The common classical witness uses the same field, polarization, timing and detector resources granted to this model. It lies outside the specific common-intensity coincidence law tested by Grangier, Roger and Aspect. Earlier shared loading can inhibit competing edges under its own timing conditions. Serial routing already chooses an address. The prior resonance argument supplies no new probability law.

The result separates **retained information**, **a fresh physical input** and **an action that can still be performed**. The missing links are independent selection of joint preparation and response weights, identification of capture, and physical calibration from carrier to subsequent action. No specifically quantum distinction, universal limitation on embedded observers or derivation of the Born rule is established. The central #1723 question and OI-superset objective are unchanged.

This concludes the authorized scientific comparisons. No physical premise is adopted. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Claude remains suspended. No successor, merge or stronger publication is authorized here.
