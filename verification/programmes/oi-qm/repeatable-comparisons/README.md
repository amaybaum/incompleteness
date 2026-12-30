# Comparisons that repeat without showing the separate digits

Research draft of 30 December 2026. Not adopted, no change to manuscripts or premises. Issue #2104, guiding draft #2126.

| File | Content |
|---|---|
| `REPORT.md` | theorem, mechanism, weak points, verdict table, recommendation |
| `PLAN.md` | definitions, test and decision rule, fixed before the calculations |
| `record/BUILD` | construction: `FIRST.md` (sealed before any exchange), `REPORT-2.md`, `Clean.lean` |
| `record/OBST` | obstruction: `FIRST.md` (sealed before any exchange), `REPORT-2.md`, `Need.lean`, `Span.lean` (general theorem) |
| `record/MAIN` | coordinator: `OnlyDigits.lean`, `flag.py`, `coin.py`, checks, sealed expectations (`NOTE.md`; checksum in `PLAN.md`) |
| `record/CRIT` | fresh critic |

Unsuccessful worlds and the attacks that broke them are kept in the records. Where a participant's report differs from `REPORT.md`, the report holds. The Lean files need Lean 4.33 with Mathlib and aren't part of the automatic checks.
