# A lasting observer with errors, and what it must export

**Status: finished, for owner assessment.** The result is in `REPORT.md`. Five lines and four opponents. Research record. No premise, manuscript or status change. A1 stays retired.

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
| U5 (added) | Errors in a closed world without randomness; whether signals can return | Exact statements, tested on the raw rule |

Separate opponents review the results. Counterexamples and negative results are kept.

Opponents: V1 (surface limit), V2 (U3 and U4), V3 (U5), V4 (U1). U2 is a Lean theorem, confirmed by a separate earlier program (`record/OWN/andlong.py`).

## Running the checks

`lean.sh` builds all Lean files. Each `check.py` in `record/` ends with `all as expected`. `record/from-2145` holds unchanged copies of six Lean files of #2145 that are needed for the build. `record/V4/check.py` compiles C++ programs and needs a minute. The reports in `record/` are the workers' own. Where they differ from `REPORT.md`, `REPORT.md` holds. `record/U1/REPORT.md` in particular is corrected by `record/V4/REPORT.md`. Some of them name helper scripts that `lean.sh` replaces. The files are not part of the automatic checks.
