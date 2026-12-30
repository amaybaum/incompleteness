# Vacuum stability: record

Start with `REPORT.md`. It states the corrected results. The first reports in `record/` are unchanged and contain statements that were narrowed later; `REPORT.md` section 7 lists them.

| Path | What it is |
|---|---|
| `PLAN.md` | the question and the brief |
| `record/V1/` | growth of errors, glider and six errors: `Gun.lean`, `check.py` |
| `record/V2/` | sealed rods, copies, necessary conditions for repair: `Rod.lean`, `Logic.lean`, `Noise.lean`, `check.py` |
| `record/V3/` | repair device and budget: `Repair.lean`, `Glider.lean`, `Budget.lean`, `Noise.lean`, `check.py` |
| `record/V4/` | the opponent, and the first self-clearing pattern: `REPORT.md`, `check.py`, `rod55.txt` |
| `record/W1/` | proof that the line clears itself: `Line.lean`, `NOTE.md` |
| `record/W2/` | the striped background and single, double and triple errors: `Stripe.lean`, `check.py` |
| `record/MAIN/` | the coordinator's own tests and theorem: `rod2.py`, `rod2.txt`, `stripes.py`, `Stripes.lean` (many errors at once) |

Lean: `Gun.lean`, `Rod.lean` and `Stripe.lean` need core Lean 4.37.1 only; the others use Lean 4.33.0 with Mathlib. `Stripes.lean` imports `Line.lean`, which must be compiled first. No file contains `sorry` or `native_decide`; the axioms are propext, Classical.choice and Quot.sound. Each `check.py` needs numpy and g++, runs in about a minute or less and ends "all as expected". The files are not part of the automatic checks. Paths to local tools were shortened in the programs; the search programs need a SAT solver called `cadical`. Working names such as "N28" in the first reports refer to earlier notes on the same rule.
