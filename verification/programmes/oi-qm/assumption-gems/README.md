# Assumption gems: record

Start with `REPORT.md`. `PLAN.md` was published before the first calculation.

| File | What it shows |
|---|---|
| `record/MAIN/Ceiling.lean` | section 1: `main`, `two`, `eight`, `few` (with errors) |
| `record/MAIN/exact.py`, `world.py` | section 1: exact values by a second route; tables that reach them; the order of acts for the free note |
| `record/MAIN/Cause.lean` | section 2: `common_cause`, `below`, for causes that leave the far answers fair (uses definitions of `OnlyDigits.lean`, #2126) |
| `record/MAIN/reach.py`, `reach230.py` | section 2: exact worlds with 2 + 1/√2 and 2.3 |
| `record/MAIN/kicks*.py`, `dual.py`, `best.py`, `seen*.py` | section 2: the linear programs that led there |
| `record/MAIN/store02.py` | section 3: the coordinator's own check of the store |
| `record/SEC/FIRST.md` | second participant's first report, unchanged; its checksum is in `first.sha.md` |
| `record/SEC/ExitLemma.lean`, `Mean.lean` | section 3 and 4 |
| `record/MAIN/lean_cause.py`, `exact36_13.py` | section 2, last rows: own check of the critic's worlds; exact world with 36/13 where the relation to each far answer is kept |
| `record/MAIN/strong_lp.py` | numerical only, not exact: the same with finer tables, up to 2.8068 (`echo 40 \| python3 strong_lp.py`; needs `strong.py`) |
| `record/MAIN/strong.py`, `strong2.py`, `strong3.py` | searches that led there; random starts in the strict case found nothing usable |
| `record/CRIT/` | the critic's claims sheet and first report, unchanged |

Lean 4.33.0 with Mathlib. The files aren't part of the automatic checks. `ledger.txt` lists the processor time. `CeilingExact.lean` is an earlier, unfinished version and doesn't compile.
