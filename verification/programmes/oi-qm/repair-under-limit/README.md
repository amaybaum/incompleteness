# Repairing a protected record under a limit on extraction

WIP / UNVERIFIED. Research draft, not for merging. Issue: #2104. Related: #2105, #2106.

**Result:** [`REPORT.md`](REPORT.md). A hand-written one-to-one law can repair a protected record and keep the limit on extraction. The price is an either-or: block identity in the law, or supplies carrying digits that nobody knows.

| File | Content |
|-----------------------------|--------------------------------------------------------------------|
| [`PLAN.md`](PLAN.md) | plan, stop rules and forecast, fixed before the start |
| [`NOTE.md`](NOTE.md), `SEALED-NOTE.sha` | coordinator's note, checksum published before the start, opened after the first reports. Its section C was incomplete: token digits must be unknown too |
| `record/BUILD` | the two laws, the law of motion (`move.py`), the row of blocks (`chain.py`) |
| `record/OPP` | why it can't be free, the either-or, hidden repair |
| `record/LEAN` | certified: `Kick.lean` (limit), `Swap.lean`, `Known.lean`, `Limit.lean`, `Combined.lean`. `REPORT-3.md` describes an unfinished state, completed in `record/MAIN` |
| `record/MAIN` | certified: `Cycle.lean` (repair and late answer). `ind.py`: second program for the law of motion. `Join-DRAFT.lean`: NOT accepted by Lean |
| `record/CRIT`, `record/READ` | critic and reader |

The reports in `record/` are kept as written. Where the critic corrected them, `REPORT.md` section 8 holds the corrected wording. The Lean files need Lean 4.33.0 and Mathlib v4.33.0; continuous integration doesn't build them. In the programs, local paths were replaced by `$ROUND` and `$BASE`. In `record/CRIT/m.py`, line 15, two spaces were added around the matrix product sign, because the repository's scanner took it for an address; the program is otherwise as run.
