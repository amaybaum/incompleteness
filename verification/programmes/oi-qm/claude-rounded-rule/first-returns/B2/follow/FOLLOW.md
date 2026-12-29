# B2 follow-up: wide census for exact movers
Processor time 305 of 320 s in total (about 68 s for this part). Sheets F1-F3 hashed before the runs they cover. REPORT.md unchanged.
Labels: [X] exact computation, [S] solver, [N] random sample.

## Corrections to REPORT.md
- The critic is right: his mover (3 cells at its smallest, moves (0,0,2) in 10 ticks) repeats exactly [X]. My solver runs did not include T=10 with 2 cells.
- "0.2 cells per axis per tick is the only speed seen" is **void**: see F below.
- "Two axis movers and diag" was a list for small boxes and periods only. The present list is not complete either.

## Question 1: other speeds, tougher movers
Census: 147000 counted random or mirror-symmetric starts and 49000 pairs in two runs, plus a third run of 16 s whose counts I did not keep (by time about 90000 and 30000); pairs = two movers or mover + resting piece (blocks to 6 wide, |u|<=4, 1-30 placed cells, 40 ticks); cold leftovers and pieces outside hot clouds were run alone up to 60 ticks, any displacement; turned glides count with their full period. [N; every hit X]
59 different movers in the first long run, but most are convoys of independent small ones (split.py). **23 single (bound) movers**, all replayed by a second program [X]. Different under symmetry, sign, phase and time reversal.
- d=(1,1,1) type at 0.2 per axis (speed 0.346): 13. Axis type at 0.2: 9 (2 with period 5, 7 with period 10).
- **One faster: F, (4,4,4) in 16 ticks = 0.25 per axis, speed 0.433 = 0.75 of sound.** 13-22 cells, |u|<=3, energy 18-23. After 8 ticks it is the same with opposite sign, 2 cells further. A start: slice 0: +1 on (2,0,2),(0,2,2),(2,2,0), -1 on (2,2,2), +2 on (1,2,1),(1,1,2),(2,1,1); slice 1: +2 on (1,2,2),(2,1,2),(2,2,1), +1 on (1,1,3),(1,3,1),(3,1,1). Found again by the solver.
- Solver "none" (not proof-checked): axis 2 cells in 6, 8, 12 ticks (4x3x3, |u|<=2); (2,2,0) in 10, 12; (2,2,2) in 6 with |u|<=3; (2,1,1) in 10. Time-out: axis 2 in 14; (1,1,0) in 10. No mover along a face diagonal was seen anywhere.
- **Score near 90 %: none.** Best single mover: diag, 65 % exactly intact (55 % strict); the next 62, 61, 60 (F), 57 %. One convoy of several movers has 69 %, because its box is mostly empty.
- The list is still growing: a second independent run gave 18 single movers, 5 of them new. More movers, also faster or tougher ones, are to be expected outside this range.

## Question 2: score against size (exactly intact, own colour, +-1, box plus one layer)
| class | cells (largest phase) -> score % |
|---|---|
| (1,1,1), 0.2 | 8->65, 10->49, 11->31, 14->28/49/62/52, 15->57, 16->53, 20->61, 22->57/33, 24->44 |
| (1,1,1), 0.25 | 22->60 |
| axis, 0.2 | 17->12, 19->16, 24->20, 25->14, 28->21, 29->7, 41->6, 42->14/12 |
- The score does not change clearly with size (rank correlation with cell number +0.04 for the 11 diagonal movers and -0.2 for the 5 axis movers of the first run).
- The NUMBER of deadly changes grows with size (rank correlation 0.88 and 0.7): 45 of 128 for diag, 95-190 for 14-24 cells, up to 385 for the big axis movers. The percentage stays level only because the box grows too.
- Direction matters more than size: diagonal movers 28-65 %, axis movers 6-21 %.
- The score depends on the phase and box chosen for the test (only one phase was tested per mover), so differences of about 10 points mean little.
- Growing larger is therefore no road to 90 % in this range.

## Question 3: isolated small disturbances in the empty background (one colour, random cells in 3x3x3, 60 ticks, 1500 each) [N]
| cells | 1 | 2 | 3 | 4 | 5 | 6 | 8 | 10 |
|---|---|---|---|---|---|---|---|---|
| ignites, values +-1 | 0 % (proved) | 4 % | 26 % | 54 % | 75 % | 86 % | 96 % | 99 % |
| ignites, values up to 2 | 0 % | 62 % | 88 % | 97 % | 99 % | 99.8 % | 99.9 % | 99.9 % |
- One lone cell: 1, 2 and 4 stay cold, 3 and 5-8 ignite. All 684 pairs of +-1 within distance 3 per axis: 6 ignite [X]. Ignite = more than 150 non-zero cells.
- So a single +-1 beside a body is harmless by itself. My reading (not tested separately): the M2 loss comes from the change touching the body; broken bodies are lumps of 5 or more cells, and those almost always ignite. That is why a damaged mover seldom ends cold.
- 1-4 % of the +-1 lumps with 4-8 cells stay cold and send out a moving piece; pairs with values up to 2: 7.5 %.

## Predictions
Right: more than 10 movers; no score near 90 %; diag best among single ones; ignition above 60 % at 6-8 cells. Wrong: "all at 0.2, perhaps a slower one" (a FASTER one exists); "fewer than 15 single movers" (18, then 23); "score falls with size" (level).

## Consequence and limits
M2 by the frozen rule is still not reached for any single mover tested; exact motion is far more common and varied than REPORT.md says.
Not covered: periods over 60, pieces over 60 cells, |u|>4 at the start, body changes in other phases, hits on the new movers, background at the end of the alphabet.
