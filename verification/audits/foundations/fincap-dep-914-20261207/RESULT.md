# FINCAP-DEP result (#914): dependency analysis of posit (xv)

Recommendation only. Posit (xv), the manuscripts, the posit ledger, the kernel and the census registry are unchanged.

## STATUS

WIP / UNVERIFIED. No verdict is printed: the controls of plan §8 have not been run.

Done:
- `comp/trace_hits.py` (plan §6) at base `3bc7a92607d793196d4be94d2a38f09d34bff0d4`: 292 hit paragraphs in 55 files in scope. All 76 hits in `book/The-Incompleteness-of-Observation-FULL.md` equal chapter or appendix hit paragraphs byte for byte.
- `comp/kernel_axioms.lean`: an axiom report for the Main kernel identifiers the rows cite. It proves no new statement.
- Draft classification of the rows (not yet in `rows.json`). None of the Lean targets L1–L3 of plan §9 is admitted, because each affected row is decided without it: I2 on paper by restriction to the finite support; I10 on paper; I6/I7 by FINCAP-MIN countermodels.

Next:
1. Write `rows.json` (rows and the assignment of every hit paragraph) and `TRACE.md`.
2. Write `comp/dep_decide.py` with controls K, T1–T5 (T5 pending the reviewer), HOM, MUT, DEC and P.
3. Run the controls, then print the plan §7 outcome over green controls only.
4. Complete this file.
