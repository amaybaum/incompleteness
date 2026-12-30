# What a definite world must add for three pairs

Research draft of 30 December 2026. Not adopted, no change to manuscripts or premises. Issue #2104, guiding draft #2129.

| File | Content |
|---|---|
| `REPORT.md` | list of needed premises, five-act theorem, world for four acts, OI's text, recommendation |
| `PLAN.md` | question, candidate premises, test and decision rule, fixed before the calculations |
| `record/BUILD` | construction: `FIRST.md` (sealed before any exchange), `REPORT-2.md`, `world.py` (frozen rule), `FiveActs.lean` (main theorem) |
| `record/NEED` | necessity: `FIRST.md` (sealed before any exchange), `REPORT-2.md`, `Core.lean`, `Adaptive.lean`, `world4.py` |
| `record/MAIN` | coordinator: `Links.lean`, `graph.py`, `five.py`, passages from OI's papers with corrections, sealed expectations (`NOTE.md`; checksum in `PLAN.md`) |
| `record/CRIT` | fresh critic |

Where a participant's report differs from `REPORT.md`, the report holds. The Lean files need Lean 4.33 with Mathlib and aren't part of the automatic checks. Some programs first rebuild their tables (`BUILD/chain.py`, `NEED/lp4.py`).
