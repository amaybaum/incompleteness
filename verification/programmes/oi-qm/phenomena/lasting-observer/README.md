# A lasting observer with errors, and what it must export

**Status: work in progress.** The four lines are running. No opponent has reviewed anything here yet. Research record. No premise, manuscript or status change. A1 stays retired.

Goal link (§A.47): #1973 and #1210. This continues #2145, whose noise limit is the starting point. The records of #2143 and #2145 are used as they stand and are not changed.

## Questions

**A. A lasting observer with errors.** Repeated logic, physical connections between gates, majority voting and sustained memory in the unchanged rounded rule. The lifetime of a memory is compared with the noise limit of #2145. The account includes preparation, incoming resources, exported disturbances and errors in the repair apparatus itself.

**B. Necessary export** (highest priority). Does sustained observation under errors necessarily require

1. export of entropy,
2. export of information about the observer's internal state or history,
3. information becoming permanently inaccessible to the observer?

These are three separate propositions. For each one the round looks for the strongest bound and for counterexamples to every step from one to the next. In particular: can the exported disorder be independent of the information that the observer retains?

**C. Literature.** Noise theorems, contraction of entropy, reliable computation with noisy parts, reversible error correction and the thermodynamics of information. The aim is to separate established results, stronger conclusions and possibly original ones.

The search for copying limits from incomplete self-knowledge alone is suspended.

## Lines and what decides them

| Line | Task | What decides it |
|---|---|---|
| U1 | Logic, connections, votes, memory | Yes: a lifetime that grows faster than the logarithm of the size, for at least three sizes with error bars, or a proof. No: a theorem for a stated class. Otherwise the step that was reached |
| U2 | Repeated AND for messages of any length, in Lean and without the isolation hypothesis | Proved only with a Lean theorem without that hypothesis |
| U3 | Necessary export, proofs and bounds | Exact statements, with each assumption named and tested for whether it can be dropped |
| U4 | Necessary export, counterexamples | Explicit models, then devices in the rounded rule |

Separate opponents review the results. Counterexamples and negative results are kept.

## First checkpoint, not yet reviewed

**The literature** ([`LITERATURE.md`](LITERATURE.md)). The noise limit of #2145 is an established result: 1996 for reversible circuits, 2021 for cellular automata, with the same factor. That observers with errors must export entropy is known in substance.

**A surface limit** (`area/Area.lean`, theorems `area`, `area_two`, `record_costs`). An observer has n cells and b neighbour cells outside. Every value written in the observer is replaced by a random one with probability d. Its law is reversible for given values of the neighbours. The outside is arbitrary: free of errors, reacting, with unlimited (finite) memory, and correlated with the observer from the start. After t ticks, t even, and with two values per cell, the knowledge inside is at most

(1−d)^t · 2n ln 2 + (1−d)²/(1−(1−d)²) · 2b ln 2.

The first term dies out. What stays is about b ln 2 / d: the surface divided by the error rate, not the volume. A record with N alternatives that can be read from the observer without error needs ln N of this knowledge. The formula was checked exactly on 60 small systems (`area/area.py`). A pipe through which ordered values flow reaches about 40 % of the limit.

Assumptions that matter: errors that are independent and unbiased on all cells of the observer, a finite outside, and a reversible law. The errors are not a consequence of the rounded rule.
