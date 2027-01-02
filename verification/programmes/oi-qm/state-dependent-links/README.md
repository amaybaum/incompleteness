# State-dependent links: exclusive questions, Bell values above 2 and no signals

Research draft of 30 December 2026. Not adopted, no change to manuscripts or premises. Issue #2104, guiding draft #2125.

| File | Content |
|---|---|
| `REPORT.md` | results, obstacles, decision table, recommendation |
| `PLAN.md` | definitions, earlier answers and decision rule, fixed before the calculations |
| `record/BUILD` | construction: `FIRST.md` (sealed before any exchange), `REPORT-2.md` (independent checks) |
| `record/OBST` | obstruction: `FIRST.md` (sealed before any exchange), `REPORT-2.md`, `NotesAndLinks.lean` |
| `record/MAIN` | coordinator: `Balance.lean`, `Noise.lean`, `Pairs.lean`, world with a noisy region (`well.py`), sealed expectations (`NOTE.md`; checksum in `PLAN.md`) |
| `record/CRIT` | fresh critic |

Unsuccessful worlds and the attacks that broke them are kept in the records. Where a participant's report differs from `REPORT.md`, the report holds. The Lean files need Lean 4.33 with Mathlib and aren't part of the automatic checks. #2117 was read up to `991f11d55b09f2f7485af066e7bbaa9a1e3471b9` and not changed.
