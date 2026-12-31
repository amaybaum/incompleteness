# Readable but uncopyable records

**Research record. Draft, not for merging.** No premise, manuscript or status change. All three lines of work and their opponents have finished. Start with [`REPORT.md`](REPORT.md): it replaces the first reports in `record/` wherever they differ.

Goal link (§A.47): #1210 (which limits on copying follow from the dynamics) and #1973.

## Question

Can the same microscopic dynamics support classical records that can be read and copied, while it puts unavoidable limits on copying other operational states? In particular: do the resource conditions that make sustained observation possible also limit copying?

Quantum no-cloning, the Born rule and restrictions on knowledge are not assumed. The retired premise A1 stays retired.

## Contents

| Path | What it is |
|---|---|
| `REPORT.md` | overall assessment with the corrected statements |
| `control/` | positive control: a classical bit is copied, used, and the world returns at tick 12 |
| `record/A/` | exactly known surroundings: clones, plane reader, thick blocks (`Plane.lean`, `AnyQ.lean`, `Supply.lean`) |
| `record/B/` | partly known surroundings (`HalfKnown.lean`) |
| `record/C/` | cost of copying in reversible dynamics (`Info.lean`, `Budget.lean`, `Half.lean`) |
| `record/X1/` | opponent of B and C (`Types.lean`); section 5 of its report has the corrected wording |
| `record/X2/` | opponent of A (`Sheet.lean`); section 2 of its report has the corrected wording |
| `record/OWN/` | separately written programs for the main devices |

## Plan, fixed before the results

**Kept apart:**
- Reading a record, and physically using the answer.
- Copying the classical answer, and reproducing the complete operational state (both time slices of a region).
- Destructive reading, and reading that preserves the original.
- Exact copying, approximate copying and broadcasting. Broadcasting means that two disjoint parts each determine the same thing at one tick.
- Limits from the dynamics, and limits brought in by the preparation or by assumptions about the apparatus.

**Decision rules:**

| Line | Task | What decides it |
|---|---|---|
| A | Exactly known, quiet surroundings, rounded rule. Can the complete state of a region be copied? | Counterexample: an explicit apparatus, exact for all inputs, with an argument for larger regions. Obstruction: a proof that some readable state is never copied |
| B | Partly known surroundings. Does the restriction of [COPY-1](../copy1-1210-20261206/RESULT.md) survive in the nonlinear rule, and can the dynamics produce such partial knowledge? | Counterexample: one exact finite case with all random values enumerated. Restriction: a proof for a stated class |
| C | General reversible dynamics. What does copying cost, compared with reading and repair? | A theorem with exact hypotheses, a case that attains it and a case for each hypothesis that is needed |

A claim that something cannot be copied has to let the positive control pass. The control was proposed by Alex Maybaum. It is reproduced by a search and by a separately written program on the raw rule.

## Running the checks

Each `check.py` needs numpy, most also g++, and runs in about a minute or less. It ends with `all as expected`. Those in `A` and `X2` call core Lean 4.37.1 as `lean`. `Supply.lean`, `Info.lean` and `Budget.lean` need Lean 4.33.0 with Mathlib, the other Lean files core Lean only. No file contains `sorry` or `native_decide`; the axioms are propext, Classical.choice and Quot.sound. The two complete runs for the 3×3×3 block take minutes and are kept as logs (`record/X2/row6a.log`, `big3.log`). The files are not part of the automatic checks.
