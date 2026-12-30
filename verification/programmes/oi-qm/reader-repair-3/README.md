# Reader repair, third round (research record)

Research draft for #2116, 30 December 2026. Not for merging, no change to manuscripts or premises. Follows #2133, which stays unchanged.

**Start with `REPORT.md`.** Verdict by the plan's rule: partial.

- `PLAN.md`: conditions and verdict rule, published before the first calculation of the round.
- `record/MAIN`: search programs (`med.py`, `med2.py` whole media and contents; `tube.py` to `tube5.py` contents inside a tube; `two.py` endless stores; `cap.py` ends of a long store), exact follow-up (`leave.py`, `tfollow.py`, `longstore.py`, `when.py`, `sumup.py`, `conseq.py`, `exch.py`), the check of the resting-media steps (`restlaw.py`), the Lean file `Ends.lean`, notes (`LAYER.md`), designs as `.json`, all search answers in `answers.txt`, exact checks in `log_*.txt`.
- The long stores of the report: `record/MAIN/long_V3x2o0_p4e2_c16D4n_col10_1_m*.json`; `m` gives 2m-1 value cells in the middle.
- `record/SEC`: the second participant's proofs (`FIRST.md`, `SECOND.md`, `THIRD.md`) and independent programs.
- `record/CRIT`: the critic's reading.
- `record/ledger.txt`: metered processor time.

Not to be used as repairs: designs named `cap_3x1`, `cap_2x*`, `cap_T*`, `cap_U*`, `thru*`. Their ends reflect the pulses. `cap_mirror.py` is the version of the search that let them pass. Files named `*c8D1*` meet the search condition, but their damage doesn't leave. The programs expect the folder `record` as working directory; the package `python-sat` isn't included. `tubechk`-type checks by SEC contain their own simulator.

`log_conseq.txt` counts only the five middle cells. The report's table counts all 23 value cells, as in `record/CRIT/FIRST.md`. Files written during the work (`LAYER.md`, SEC and CRIT notes) are kept as they were; where they differ, the report holds.
