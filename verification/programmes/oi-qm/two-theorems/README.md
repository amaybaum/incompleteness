# Two theorems about reciprocal contacts

Research draft; it changes no manuscript, premise or research status. Guiding pull request: #2122. Issue: #2104.

| File | Content |
|---|---|
| `REPORT.md` | decision package: assessment of both theorems, objections, recommendation |
| `NOTE.md` | self-contained technical note with proofs, limits and references |
| `record/LEAN/Full.lean` | Theorem B in Lean, both directions (`exactly_two_iff`, `turn_iff`) |
| `record/LEAN/Contact.lean`, `Mutual.lean` | Theorem A in Lean |
| `record/LEAN/TheoremB.lean`, `Flips.lean`, `Exists.lean` | earlier or partial versions of `Full.lean` |
| `record/FRESH/` | the fresh reviewer: first review unchanged, second review of the revised note |
| `record/LIT/REPORT.md` | literature: what was read, how far, and how it compares |
| `record/LAW/`, `record/ALT/` | proofs, counterexamples and the independent check |
| `record/MAIN/` | the coordinator's sealed forecasts and hand check |
| `record/ledger.txt` | processor time of every run |

The Lean files were compiled with Lean 4.33 and Mathlib. No `sorry`, no `native_decide`; only the axioms `propext`, `Classical.choice` and `Quot.sound`. They aren't part of the automatic checks of this repository.

Limits of the round: 60 minutes, 900 processor seconds, six participants. Used: about 25 minutes, about 440 processor seconds, six participants. Single runs of `Full.lean` took up to 22 seconds, slightly above the 20 set for one run of that participant.

All participants, the reviewer included, are AI. No human specialist has seen the note.
