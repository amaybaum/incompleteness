# SHEET-3 (before the programs): noise on everything except the clock
Tick = one contact step (4 gates + 1 exchange with the register per check, 20 ticks per cycle). Noise e per tick on each block cell, on the stream cell in the block, on each register digit.
Expected: old look-up fails: a p-change of the stream cell after its 2nd contact makes a two-cell error; life ~1/e. All other single faults harmless.
Idea: with q=3 the code has 81 signs, only 41 used by single shifts. If the 8 possible two-cell errors have own signs, a larger look-up is enough and no flag cell is needed (for q=2, 16 signs all used: flags needed).
Then: ALL single faults harmless, life ~1/e^2. Refuted if any single fault survives or life*e^2 keeps falling. Controls: old look-up; no agreement.
