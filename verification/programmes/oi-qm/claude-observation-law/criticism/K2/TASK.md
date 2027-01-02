# Task: fresh critic
Only this folder and `../run.sh` may be used. No web, no GitHub, no sub-agents, no other folders. Budget 260 processor seconds in total, for three returns; about 90 for this first one, 20 minutes. Programs: `../run.sh K2 <seconds, at most 60> <command>` (python3 with numpy, sympy; lean).
1. Read ONLY `STATEMENTS.md`. For each statement write in `FIRST.md`, before opening `returns/`: true / false / needs a further assumption, your own proof sketch or counterexample, hidden assumptions. Attack hardest W1, W3, W4, W6, W7. Write your own small programs.
   Then `sha256sum FIRST.md > FIRST.sha`.
2. Read `returns/I3`. Find gaps in proofs, unsuitable controls, claims stronger than the evidence. Do the Lean files state what is claimed? Which parts are known from the literature on lattice gases and lattice Boltzmann models (from memory; say so)?
   How does the node rule compare fairly with the released rule: size of the cell state, extra assumptions, unwanted conserved quantities, supplied order? Is "recorder" justified?
3. Name the strongest surviving statement, its strongest counterexample, and the single most decisive next test.
4. `REPORT.md`: numbered findings FALSE / OVERCLAIM / GAP / KNOWN / OK with exact place, reason and corrected wording. Say what you did not check. End your turn with a summary of at most 25 lines. You will then get two more returns.
