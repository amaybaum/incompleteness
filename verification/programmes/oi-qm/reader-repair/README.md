# Reader repair under the rounded rule

Research draft for #2116, guiding draft #2130. No change to manuscripts or premises. Verdict: not found, not ruled out.

- `PLAN.md`: definitions, verdict rule and limits, fixed before any calculation.
- `REPORT.md`: the report.
- `record/MAIN/`: solver programs (`rounds.py`, `sym.py` to `sym4.py` contain an error: some flips at tick 1 are also tested with only three ticks for repair, so their "impossible" answers hold only under a stricter demand; `sym5.py` is corrected), found designs (`*.json`), two separate checkers (`check.py`, `check2.cpp`), first supply tests, `Unseen.lean` (work cells are needed).
- `record/OPP/`: the opponent's sealed first findings, `A.lean`, search program.
- `record/CRIT/`: the critic's reports, `fix.py` and three designs found with the correction.
- `record/ledger.txt`: processor time per run.

Rebuild a check: `python3 j2t.py y_siMM2_2x2x1_4_2_0-3_4.json 3 | ./check2` after compiling `check2.cpp`.
