# Reader repair, second round (research record)

Research draft for #2116, 30 December 2026. Not for merging, no change to manuscripts or premises. Follows #2130, which stays unchanged.

**Start with `REPORT.md`.** Verdict by the plan's rule: partial.

- `PLAN.md`: conditions and verdict rule, fixed at 12:35:45 UTC before the first calculation of the round, first published here at 12:57 UTC, when calculations had begun.
- `record/MAIN`: first search programs (`lazy*.py` any surroundings, `cry.py` and `cry2.py` crystals, `loc.py` local patterns in a known crystal), simulators (`oracle*.cpp`, `orac*.cpp`), follow-up programs (`long*.cpp`, `far*.cpp`, `rate.cpp`, `medium.cpp`), the exact checks `forever.py` and `endless.py`, the Lean file `Travel.lean`, and all designs as `.json`. `answers.txt` lists every answer, `firstwrong.txt` the first failing rounds.
- `record/SEC`: the second, independently written programs, proof checker and proofs on paper.
- `record/CRIT`: the critic's reading.
- `record/ledger.txt`: metered processor time.

Not to be used: `MAIN/core.py` (its conclusions contradicted known designs). `MAIN/second.py` gave wrong zeros before its control was added; the stored version is the corrected one. The programs expect the folder `record` as working directory; the package `python-sat` isn't included.
