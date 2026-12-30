# Exclusive questions

Research draft of 30 December 2026. Not adopted, no change to manuscripts or premises. Issue #2104, guiding draft #2123.

**Question.** Can OI's own laws produce two questions that genuinely exclude each other and still interact reciprocally?

**Answer.** No genuine incompatibility was found. On a large lattice, with all starts allowed, both laws let instruments read a site's value now and before together. If the start fixes at most one digit of each cell outside the record, the additive law forbids that two separate observers both have the pair; one large observer can still have it, unlike in quantum mechanics. The law keeps this premise but can't create it. Under the rounded law the same premise fails for two-valued digits.

| File | Content |
|---|---|
| `REPORT.md` | report with outcomes, limits, recommendation |
| `PLAN.md` | tests, laws and tasks, fixed before the search |
| `AMENDMENT.md` | change of the decisive test during the round, with reasons |
| `record/TEST` | definitions with controls; which starts OI's papers name; what the law can do with knowledge |
| `record/BUILD` | search for a construction; scarcity, room, joined worlds |
| `record/NOGO` | search for an impossibility proof; rounded law; links that depend on the state |
| `record/LEAN` | Lean files `Worlds`, `Reads`, `Exclude`, `Overlap`, `Kept`, `Looks`, `Breaks`, `Give`, `OneCell`, and three reports |
| `record/CRIT` | fresh critic |
| `record/MAIN` | coordinator: own derivations, repeat checks, sealed forecasts (`NOTE.md`; checksum in `PLAN.md`) |

The participants' reports are kept as they were delivered. Where they differ from `REPORT.md`, the report holds; the critic's objections explain why. The Lean files need Lean 4.33 with Mathlib and aren't part of the automatic checks. `overlap.py` finds the certificate that `mk.py` turned into `Overlap.lean`.
