# Physical conditions for quantum theory, round 1

Research records for issue #2074 and draft pull request #2075, 27 December 2026. **Research results: not adopted premises, not manuscript text, not a governed round.**

**Goal link (§A.47)** · [#2074](https://github.com/amaybaum/incompleteness/issues/2074), for #1973 M1 to M4.

**Question.** Under which independently justified physical conditions do observers inside a world recover quantum mechanics?

Start with `ASSESSMENT.md`. Where a report and `CORRECTIONS.md` disagree, `CORRECTIONS.md` is right.

| Path | Content |
|---|---|
| `ASSESSMENT.md` | Results, their standing, negative results, gaps, recommendations |
| `CORRECTIONS.md` | Errors and overstatements found in the reports |
| `LITERATURE.md` | Works seen in three short searches |
| `plan/` | Common brief, tasks, coordinator's expectations, checksums (`SEAL.txt`) |
| `first-returns/` | Five investigators' independent reports, made before they saw each other's work |
| `second-returns/`, `third-returns/`, `later-returns/` | Follow-up reports, unchanged |
| `criticism/` | Two critics: sheets with bare statements, their own proofs, their verdicts |
| `coordinator-R1/` | The coordinator's theorem about waiting |
| `replay/` | The coordinator's own recalculations; `run_all.sh` reruns all Lean files and programs, `run_all.out` is its last output |
| `final-reading/` | Two reports of a reader who had taken no part, their tasks, and the drafts they read |

**Rerun:** `LEAN=/path/to/lean bash replay/run_all.sh`. It needs Lean 4.33.0 (Mathlib isn't used) and Python 3 with sympy and numpy, and takes about a minute.

Local paths were removed from the published tasks and from `criticism/K2/chk9.py`. For these files the checksums in `plan/SEAL.txt` belong to the originals.
