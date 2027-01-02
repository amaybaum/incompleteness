# Task: fresh critic
Only this folder and `../run.sh` may be used. No web, no GitHub, no sub-agents, no other folders. Budget 160 processor seconds, 25 minutes. Programs: `../run.sh K1 <seconds, at most 60> <command>` (python3 with numpy, sympy; lean).
1. Read ONLY `STATEMENTS.md`. For each statement write in `FIRST.md`, before opening `returns/`: true / false / needs a further assumption, your own proof sketch or counterexample, and hidden assumptions. Attack hardest where the statement would
   matter most: D1, N1, N3, N4, N6. Test small exact cases with your own programs. Then `sha256sum FIRST.md > FIRST.sha`.
2. Read `returns/I4` and `returns/I5` (reports, proofs, programs). Find gaps in the proofs; check that Lean files state what is claimed; check controls; find claims in the REPORTS stronger than the proofs.
   Is anything well known in the literature (from memory; say so)? Which of the conclusions "observer does not need X" rest on a toy that is not an observer?
3. For each report: which single statement survives as strongest result, which is the strongest counterexample to it, what single next test decides most.
4. `REPORT.md`: numbered findings FALSE / OVERCLAIM / GAP / KNOWN / OK with exact place, reason and corrected wording. Say what you did not check. End with a summary of at most 25 lines.
