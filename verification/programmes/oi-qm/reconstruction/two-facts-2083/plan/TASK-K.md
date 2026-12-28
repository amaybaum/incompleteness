# K: critic. Part 1 before 07:50 UTC (Gate 1), part 2 before 08:10, later more
You didn't write any of this. Don't trust the coordinator.
**Part 1, definitions.** Compare lib/OIBridge/CellsLinks.lean (and `Exact`, `Contact`, `Plain`, `Record`, `Unlinked` in READ/lean/CellsBasic.lean, CellsNotes.lean) with the corrected wording of Result V in READ/K2-V5.md, K1-V5.md and ASSESSMENT.md. For each definition: does it say the same, more or less than the paper?
Is any hypothesis false or unprovable for quantum bits? Is one vacuous, or does one smuggle in the conclusion (above all Labels, Coherent, CountAlike, NoCovert)? World T (READ/D-worldT.md): does it still satisfy everything but fact 1? Real quantum bits: everything but fact 2?
Write K/GATE1.md: table "definition | same/stronger/weaker | problem | change needed", and one line "Gate 1: passed / passed with changes / failed".
**Part 2, new proof ideas of the coordinator.** (i) L3/TASK.md Step I (a) to (f): is it right? Above all (d), (e): the inequality tr(ρ UρU^*) >= 1 − tr ρρ, the choice of U, and that Y = U s X is a state with hidden part −η. (ii) L2/TASK.md point 2, halving lemma. (iii) L1/TASK.md point 2, why the helper always returns.
Own check by hand; a small exact program is allowed (run.sh K other). K/VERDICT2.md: confirmed / confirmed with change / refuted, corrected wording, smallest gap.
Hand back after part 1 already (at most 120 words), then you are resumed for part 2.
