# K2, second task: do the central Lean files say what is claimed? (20 minutes; 170 s in total, 62 used)
Files: ../LEAN/Protect.lean, ../LEAN/Scarce.lean, ../LEAN/RuleQ.lean, ../LEAN/Matter.lean, ../LEAN/Asks.lean, ../LEAN/Capture.lean; claims: ../LEAN/REPORT.md; origin: ../S1/REPORT.md (wind law), ../S2/REPAIR.md (Theorem S), ../W1/REPORT.md (rule Q). Write LEAN-CRITIC.md (at most 60 lines).
1. Recompile Protect, Scarce, RuleQ yourself (../run.sh K2 60 lean File.lean on copies in your folder); look at the axioms printed.
2. For each main theorem write its meaning in plain words from the CODE, not from the comments; compare with REPORT.md. Hidden assumptions? Vacuous or trivially true parts? Are "every plan", "every memory rule", "late question", "uniform record" real? Is the law the same at every place, local, finite per cell - in which theorem? Do the controls use the same definitions?
3. `one_law` and `local_law`: exactly what is the strongest quotable sentence each supports? Write both sentences.
4. Mutate one hypothesis or definition in a copy (for instance the exchange with the wind) and show that the proof or the control notices.
