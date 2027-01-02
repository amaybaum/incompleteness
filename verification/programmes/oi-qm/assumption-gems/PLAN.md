# Which assumptions do our results really need? Gem-finding round: plan, published before any calculation

Research draft for #2104 and #2116, 30 December 2026. Approved by the owner after #2134, which stays open and unchanged. No change to manuscripts or premises. Mode: gem finding, depth first (AGENTS.md A.31).

**Purpose.** The next release may take up results that so far exist only in drafts. Before that, every assumption of these results is put to the test. The round also produces the selection list for release 3.2.5.

**Results under test.**

| Name | Result | Draft |
|---|---|---|
| R1 | A clean note gives the secret away as soon as *S* is above 2 | #2120 |
| R2 | At most two contact rules, ordinary or quantum | #2122 |
| R3 | Two independent pairs: at most one has *S* above 2, if comparisons act only through the compared digits | #2126 |
| R4 | Many pairs with definite digits and true comparisons: mean *S* at most 2 + 2/sqrt(N) | #2125 |
| R5 | Five acts: something must follow A's answer | #2129 |
| R6 | Answers must depend on ever more other halves as groups grow | #2129 |
| R7 | Repair: three cells, damage must travel, resting media can't | #2130, #2133, #2134 |

**Breadth (at most 12 minutes).** For each result: list its assumptions as they stand in the Lean statement or the proof, ask of each "what if this is wrong?", and mark it *needed* (counterexample), *not needed* (proof without it), *hidden* (used, but not named in the report), or *unknown*. Two further questions are on the list:

- Q2: do all premises of #2129 together still allow *S* = 4?
- Q3: there are 128 reversible rules that only count ones among six neighbours. For which of them do the repair results hold?

**Scoring, fixed now.** Each open question gets 0 to 2 points for each of: would the answer change a sentence in the release; can it be settled in this round; would the answer that goes against our expectation teach us something new. The two or three best are followed in depth. Ties go to the release.

**Depth.** Each chosen question is followed to a proof, a counterexample or a named dead end. Counterexamples are checked exactly by a second program. Proofs that matter are checked in Lean. An outcome in OI's favour gets the hardest test.

**What counts as a gem.** The fact is strictly stronger than an obvious restatement of what the drafts already say, **and** it either rules something out or exposes a hidden assumption. Anything else is recorded as "confirmed" or "relabelling". Known results from the literature are named as known and are not gems.

**Stop.** After three passes in a row without a gem, or at a limit.

**Limits.** 60 minutes, 3,000 processor seconds, three participants (one of them a fresh critic), ordinary automatic checks only. No merge, no release, no outside contact.

**Forecast.** At least one hidden assumption in R1 to R7: four in five. At least one assumption that can be dropped: one in two. A gem that changes the picture of the quantum value: one in twenty.
