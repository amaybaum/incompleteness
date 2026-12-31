# Independent scientific review of the double-slit results

**Goal link (§A.47).** For [#1723](https://github.com/amaybaum/incompleteness/issues/1723) under [#914](https://github.com/amaybaum/incompleteness/issues/914), which restrictions on forming and combining records survive when a specified later receiver must actually act on them?

**ACCEPT the conditional mathematical results and controls as corrected, for separate owner consideration.** I reviewed draft #1939 at author commit `6765a3ca34c577b24da7855d45d24d1b81b9a9e9` and checked the documentation-only erratum `8c739893572091d0a180fd51ae19c4dcb94e966f` within this single review. I found no remaining blocker to the scoped claims in [RESULT.md](RESULT.md).

## Findings at the author checkpoint

1. **Timing correction.** I reject the one-tick comparison in the original summary. In [the frozen geometry](TESTS.md) a launch at $(0,0,-1)$ can influence the central read $(0,0,2)$ in three face steps. Going via $(\pm1,0,0)$ takes at least two steps to the opening and three more to that same read. The lag cannot accelerate spatial propagation. The lead is at least two ticks. Tick four is the earliest possible arrival at the corresponding flank. No tick-five response was checked. The [L2 table](L2.md) and the central bypass conclusion stand.
2. **Calibration correction.** [P5b](LEDGER.md) needs separate conditions for the squared bound and rate recombination. Even with fair signs and uniform gaps in every angle class, take $H=G$ and both positive signal doses below both partner transmissions. Every signal then passes either analyzer in its respective run. The two rates sum to twice the marked unfiltered rate. The product law and the specific shifted law in [L6](L6.md) each satisfy closure in their stated ranges. Four product values **per contact** suffice for the linear coefficient identity.
3. **Pulse identity.** [L4](L4.lean#L12-L43) checks uniqueness by equality of records. [L5](L5.lean#L1-L43) counts list positions. Translating the same delivered history requires distinct pulse identities within each arm, retaining multiplicities even for equal corrected times. Duplicating an identical L4 record would break the physical interpretation. The algebra of the L4 partition still holds.

**Erratum verified.** I checked the published file identities and the complete change from the author checkpoint. Only [the summary](RESULT.md) lines 30 and 50 and [the ledger](LEDGER.md) line 17 changed. They address all three findings. The eight Lean files are unchanged.

## Scientific checks

**Formation and use.** I checked the six-neighbour centred update and the initial two-slice additive comparison against #1938. [L2](L2.lean) follows the initial data without a pinned barrier. The centred and removed masks agree on nine histories through tick three but give different weak-launch responses on the next flank update. The additional parent supplies the missing input on this support. Under either shift, vacancy and weak launch agree on all three screen histories through tick four.

The bridge to [L3](L3.md) and [S3](S3.md) is by inspection. Squaring and adding the two centred reads gives $(10,10,10)$ against $(5,9,5)$. The common gap rejecting vacancy while detecting the launch produces three fresh writes. The interval test still needs the admissible joint stock. A single precharged site supplies exclusion. In the separate six-site relay each cell is lit twice. The parity obstruction concerns exactly one write per setting, and the classical stock can match the lossy reference. [L1](L1.md) correctly bounds the union of the two opposite-pair groups given complete block totals. Its centroid ambiguity needs the specified merging and equal gains.

S3 removes the threshold rule for necessity. Omission of a final flank on an affirmative path reproduces that path on one shifted vacancy. The overlap correction counts both possible omissions. With only matched individual procedure laws, expected excess counts on the vacancies repair the bound. A query can be redundant. The coincidence route demonstrates a possible register action with powered delivery and retention. A mask wire changes the cross-setting comparison. The advance over #1938 is the combination of specific reachable records, false alarms and a later operation. Adaptive transcript agreement itself was already available.

**Coincidence receiver.** The [pooling identity](L4.md) counts separately isolated pairs spoiled by a competing partner from the opposite port. The last possible partner at $t+w$ may have another signal at $t+2w$. A delivery guarantee is essential. In [L5](L5.md), the two fixed signal lists agree on every permitted singleton test, but the partner pair drives two increments versus none. The short-test theorem uses equal signal totals, aggregate unmatched counts, a deletion-closed menu and sorted trains. Interval coverage reduces to degrees and consecutive overlaps. Separately sampled short-test laws lack the common coupling needed for that inference. Neither a screened access example nor the forward feedback argument implies reversible hardware.

**Physical comparisons.** I checked the readings in [the calibration sheet](L1.md) and [forward model](MODEL.md) against the three papers and Bach supplement identified in [the plan](PLAN.md).

* Bach's mask gap is 240 µm. The separate sampling slit is 240 ± 5 mm away. The SEM pitch gives the stated 42.5 µm scale with the supplied wavelength. Magnification and visibility fits are dependent evidence. Reflection relates the two residual sides, leaving their initial strength open. The simple relay misses the +2080 nm transition. Normalized displays cannot test fixed-path deletion per opportunity. The nested detections supply no raw multiplicity or launch denominator.
* Walborn reports separate coincidence scans. The 400/800 s and 500/1000 s rate comparisons are correctly separated, with changed delayed acceptance. The phase at the baseline pair can remove the proposed signed contrast. The balanced classical axis control permits opposed selected modulations without a calibrated joint path read and misses the Fig. 3 residual. It does not reproduce the full entangled preparation.
* Dürr's two momentum outputs, internal selection and half yield are distinct from an eraser scan. Phase averaging at fixed profiles can remove pooled contrast. The Fourier variance test applies to independent translations. The fitted baseline visibilities, unresolved tagged fringes and estimated recoil with tails supply no hard exclusion of all disturbances.

**Classical challenge.** [L6](L6.lean) bounds a weighted threshold rectangle. The polarization formulas, sign averaging and identification with delivered counts are analytical. [S6](S6.md) exposes the difference between marginal and within-class calibration. Its fixed-envelope construction can have $A=T=1$ for $0<K\le L$ with acceptance $L/4$ in the path test. These are distinct contacts on selected subsets. Interpreting the coefficient requires calibration of $K$ separately from any observed visibility. At $K=2L$ uniform gap mass in the two forced intervals is $5L/16$, giving the stated deficit with conditional sign balance and the marked total. Neither the gap law nor that path calibration is measured. No exclusion of all classical controls follows.

## Provenance and replay

I recomputed the Git blob IDs of all 24 author files against the published-head receipt. [PLAN.md](PLAN.md) has the approved SHA-256 `40f300bd9fa382383ebec649f5bafcf0f7d7af3d9f3ee20ee415c2edbcf72556`. The test record matches the pre-output checkpoint `3375bf31687367eb0415d76e4614e10418bd6f18`. The six initial branches led to [two follow-ups](SELECTION.md). My novelty comparison is against the cited prior programme, with no literature priority claim.

I replayed the eight retained modules once each in the [pinned environment](BUILD.md), serially with Lean 4.33.0, two threads and warnings as errors. All eight exited zero. Source hashes and complete output matched the final author checks byte for byte. The 47 axiom reports used only subsets of `propext`, `Classical.choice` and `Quot.sound`. I found no placeholders, added axioms or native evaluation shortcuts.

| Module | Call | Seconds | Peak KiB | Axiom reports |
|---|---:|---:|---:|---:|
| L1 | 18 | 16.983 | 2268348 | 1 |
| L2 | 19 | 13.262 | 2049532 | 8 |
| L3 | 20 | 2.647 | 1694456 | 8 |
| L4 | 21 | 1.270 | 1632236 | 6 |
| L5 | 22 | 1.956 | 1651484 | 9 |
| L6 | 23 | 3.088 | 2583768 | 5 |
| S3 | 24 | 1.470 | 1633616 | 7 |
| S6 | 25 | 3.141 | 2584892 | 3 |

Replay used 43.817 of the reserved 60 seconds. All 25 calls including preflight and failed development calls used 128.317 of 300 seconds. The largest reported peak stayed below 10 GiB. This single review stayed within the 20-minute allowance and the overall 90-minute ceiling.

**Boundary.** Preserve the OI-superset objective and all existing stops. The prepared lattice lacks a calibrated aperture, detector and native stock law. The supplied readers establish no universal restriction on embedded observers. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. This review grants no premise adoption, further execution, integration or merge. Acceptance remains an owner decision.

**Signed** · Codex independent non-author reviewer `double_slit_results_review` · 2026-12-14 09:03:27 UTC. I had no role in plan design or review, authorship or the research runs.
