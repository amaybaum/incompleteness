# Round 5: common brief (28 December 2026; ends 09:20 UTC)
Goal: check Result V of Round 4 in Lean, and write up Rounds 1 to 4. Plan: READ/PLAN.md. No search for new explanations.
**Result V.** Common ground + strong links + three balanced questions + two rules => single-cell readings are enough => n quantum bits.
Exact statements: lib/OIBridge/CellsLinks.lean (definitions; fixed after Gate 1, change only through the coordinator). Paper proofs: READ/A3.md (Theorems 5 to 7), A2.md (Theorem 4), D2.md (section 1),
B1-recorders.md (Theorem C), B2-helper.md (T1, T2), K-helper.md (helper returns), THEOREM.md. Verdicts of critics K1-V5, K2-V5, K2-V4 override the authors. Lean files so far: READ/lean/Cells*.lean.
Words: cell K, sharp state a, opposite a' = X.opp a, centre c, m = number of parameters of a cell, V0 = directions. Contact g of a cell (first) and recorder (second): g(a*y)=a*Uy, g(a'*y)=a'*U'y.
Universal = the answer a' reverses every start. Blank = a start w with the same end for a and a'. Visible = seen in joint readings of single cells; hidden = zero in all of them.
Files: A CellsHelper + CellsLimits; B CellsDim; C CellsCounting; control CellsLinksModel. At most 3,500 new lines together.
## Rules
- Write Lean files only in Q5/lib/OIBridge/<your module>.lean (nobody else writes in it) and notes in your own folder Q5/<name>. Compile only with `Q5/lean.sh <name> <Module> [seconds <= 60]`.
  Other programs: `Q5/run.sh <name> other <seconds> <command>`. Processor time is shared (1,350 s Lean): compile rarely, read carefully before; split a file if one compile takes > 25 s; use `sorry` only while working.
- Lean 4.33 with a recent Mathlib. Existing lemmas are worth looking up first: `grep -n "theorem" READ/lean/Cells*.lean`. Style: short lemmas, docstrings in plain words, no `sorry`, no axioms at the end, finish the file with `#print axioms` for the main theorems.
- No web, no git, no GitHub, no agents, no transcripts. Nothing about #2061, #2064, #2067, #2076.
- A false statement or gap in the paper proof is an important result: report it at once, with the smallest example.
- British spelling, plain words. Hand back at most 200 words: what is proved (names), what is open as an exact statement.
