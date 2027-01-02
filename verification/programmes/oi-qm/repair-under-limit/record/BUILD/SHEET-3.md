# SHEET-3 (before the programs of card 3). A row of blocks on one line, one observer
Idea: ONE stream of probes serves all blocks (each block's carrier makes them as new). Observer = questioner + adder riding behind the last probes; a faster messenger takes the answer from the adder to the questioner.
Changes: row 7 acts only for 0<=m<5 (a carrier passes foreign blocks); NEW row 8 messenger/adder and messenger/questioner exchange facts. Triple version: three adders, questioner turns by majority, row 8 writes the majority; row 9 = noise on facts.
Expected: C1 20 blocks, several random arrangements, shifts per block >=94 ticks apart: 0 wrong. C2 back exactly. C3 record digits that are facts: 0 before, exactly k after k questions.
C4 changing only block 1 changes later questions. C5 one copy changed per block: 0 wrong with three copies, wrong with one copy.
Controls that must break: shifts 30 apart; a shift in the last ticks before the question; row 7 without its window; no messengers.
Refuted if any of C1-C5 fails or a control does not break.
