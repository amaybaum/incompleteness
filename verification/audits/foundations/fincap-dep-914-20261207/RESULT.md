# FINCAP-DEP result (#914): dependency analysis of posit (xv)

Recommendation only. Posit (xv), the manuscripts, the posit ledger, the kernel and the census registry are unchanged.

## STATUS

WIP / UNVERIFIED. No verdict is printed: the controls of plan §8 have not been run.

Done:
- `comp/trace_hits.py`: 292 hit paragraphs in 55 files at base `3bc7a92607d793196d4be94d2a38f09d34bff0d4`; the 76 FULL hits equal chapter hit paragraphs.
- `rows.json`: 48 rows and the assignment of all 292 hit paragraphs (S 56, Mi 118, W0 41, N-use 77).
- `TRACE.md`: per-file assignment, HOM identifiers, §A.14 check, W0 comparison findings, T3 mapping.
- `comp/dep_decide.py`: controls K, T1-T5, HOM, MUT, DEC and P, and the §7 rule. At this checkpoint T1, T3, T4, HOM, MUT, DEC and P are green. K waits for `comp/kernel_axioms.out`. T2 has not yet been re-run after a fix to `rows.json`. T5 waits for the reviewer.

Next:
1. Run `comp/kernel_axioms.lean` and commit its output.
2. Re-run `dep_decide.py`.
3. Complete this file: outcome over green controls only, rows summary, owner inputs and questions, digests.
4. Independent review: T5 sample, classes, pressure tests.
