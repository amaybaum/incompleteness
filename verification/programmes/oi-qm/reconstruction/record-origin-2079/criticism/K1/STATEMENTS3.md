# K1, third assignment (10 minutes at most)
Your objection to 2.11 ("not in Lean as a whole, only n >= 3, rests on published classification") led to CO/lib/R3/{Blank,Flat,Notes,Few,Sat}.lean, all compiled with the three standard axioms. Check like a hostile referee:
3a. Does `QMR.World.three_conditions` (Few.lean) say this: frame + regrouping, principle 1 (`Exact`), `Notes`, and for every sharp question a `Plain` record (a, b, c, e, f, principle 5) give, for every number of cells, exactly the density matrices of quantum bits with the trace rule? Is any used principle hidden in `Notes`, `Plain`, `Regroup` or the frame? Is `Notes` stronger than intended (all systems s, t, only local readings)?
3b. Is `three_hold` (Sat.lean) a real control?
3c. Proof idea of the new step `no_full_reversal` / `not_two`: own check on paper in a few lines.
3d. Which of the conditions are independent? Name for each a world with working observers where only it fails (without 1: classical bits; without `Notes`: real bits; without records: K-max worlds, E/PROOFS.md P5). Is each really a world of the frame meeting the other two? With real bits: does a `Plain` contact exist for every sharp question (your controlled reflection)?
3e. Wording: one paragraph that states the theorem for a physicist without overclaiming, and one sentence on what is NOT explained.
Don't recompile everything; one compile of Few.lean costs 16 s (CO/lean1.sh Few, via run.sh) and is allowed once.
Files: K1/VERDICT3.md. Final message at most 200 words.
