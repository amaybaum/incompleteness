# A lasting observer with errors, and what it must export

**Status: work in progress.** Finished: U2, U3, U4 and the opponents V1 and V2. Still running: U1 (logic and memory) and U5 (errors in a closed world, final escape). An overall assessment follows. Research record. No premise, manuscript or status change. A1 stays retired.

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

## State after the first opponents

Tags: [Lean] machine-checked, [proof] on paper, [finite] exact calculation, [numerical] simulation. Assumption of all results on export: every cell of a finite observer suffers independent, unbiased, unforeseen errors at rate d, and the outside is free of errors. The rounded rule itself makes no errors.

**Repeated AND** (`record/U2`). The gate of #2145 forms the AND of two endless streams of any content, for every even spacing from 4 ticks, without the isolation hypothesis [Lean `and_all_words`]. The same holds for the endless reader [Lean `read_all_words`]. Errors in the gate itself are not covered.

**Export of entropy** (`record/U3`). With two values per cell the outside must take up at least d(2−d)·J0 per tick for knowledge J0, apart from one amount n ln 2 [Lean `entropy_export_cells`].

**Export of information** (`record/U3`, `U4`, `V2`).
- The outside must hold information, at the same rate, about damaged past states of the observer that the observer itself no longer has [Lean `past_states_outside`]. This is an amount, not a method of reading.
- It need not hold anything about the repaired states, nor about the retained message for a very long time [finite, proof].
- No bounded observer keeps a bit for ever that the outside lacks. The time scale is 1/ω, where ω is twice the probability that most cells are flipped at once [Lean `private_total` in `Sharp.lean`]. Perfect copies with majority reach it [finite].

**Permanent loss.** It does not follow from the two points above. An unlimited archive without errors that can be read back is a counterexample. What follows is a limit of capacity. The observer chooses what it keeps [Lean `summary_kept`].

**Surface limit** (`area/Area.lean`, `record/V1`). An observer has n cells and b neighbour cells outside. For given border values its law is reversible. Then the knowledge inside is at most

(1−d)^t · 2n ln 2 + κ/(1−κ) · 2b ln 2, with κ = (1−d)², t even, two values per cell,

whatever the outside is or does [Lean for a finite outside, proof for any]. The raw rounded rule on any finite world is an instance [Lean `rounded_surface_two`]. For general laws the constant cannot be improved [proof]; a simple pipe reaches 81 %. Whether the rounded rule can come close is open: with a perfect helper at the border only thin layers lasted [numerical]. Errors that prefer some values add a volume term [Lean `area_biased`]. For small d such errors cannot come from ignorance of the outside alone: they are an added assumption.

**Main gap.** All of this compares an observer with errors with an outside without errors. If errors strike everywhere under a reversible law, nothing lasts, inside or outside. Where the difference would come from is not explained.

## Running the checks

`lean.sh` builds all Lean files. Each `check.py` in `record/` ends with `all as expected`. `record/from-2145` holds unchanged copies of six Lean files of #2145 that are needed for the build. The reports in `record/` are the workers' own. Where they differ from this page, this page holds. Some of them name helper scripts that `lean.sh` replaces. The files are not part of the automatic checks.
