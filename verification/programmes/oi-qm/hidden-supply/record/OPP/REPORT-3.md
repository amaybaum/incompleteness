# OPP card 3: trying to break CA2
CA2: two rows a,b of n=N/2 bits on rings, (a,b) -> (b, a+f(b)), f_i = b(i-1) + (b_i OR b(i+1)); window = a_0. Life = first tick with advantage 1/4 or 1/2 in guessing the hidden window digit. Store uniform, observers know the law.
## Results first
1. **Not broken in constant or linear time, but it has a weak spot: left alone it repeats early.** Mean cycle seen from a random state: 7, 14, 28, 59, 152, 304 ticks for N=6..16, about 2^(N/2) (ALL CASES); a random map has about 2^(N-1). Fits the second-order form (it runs backwards when the rows are exchanged).
2. **Best plan found is the simplest: copy the window digit, touch nothing, wait.** One clean digit and a clock.
| first tick with advantage | N=6 | 8 | 10 | 12 | 14 |
|---|---|---|---|---|---|
| CA2, 1/4 | 4 | 6 | 64 | 312 | none up to 6000 (best .24) |
| RAND, 1/4, each draw (some draws by waiting only) | 2, 2 | 20, 60, 92, 98, 207 | 126, 299, 407, 698 | 1415, 3084 | none up to 6000 (best .13, .08) |
| CA2, 1/2 | 18 | 180 | 1440 | none up to 6000 | none |
| RAND, 1/2 | 18, 43 | 143, 165, 207, 294, 336 | 564, 662, 698, one none | 3084, one none | none |
At 1/4, CA2 is shorter-lived than RAND from N=8 on, by 2 to 35 times, depending on the draw. At 1/2 it isn't (N=8, 10). At N=16, waiting up to 3000 ticks gives .14 against .02 and .03. **Growth looks exponential (about 5 times per 2 digits at N=10, 12), but from very few sizes: GUESS, not shown.**
3. **A sure stretch at the start (PROVED, any memory, any plan, even endless clean digits): the first N/4 or so window digits are perfectly unpredictable.** *Proof:* going back in time, output t contains cell -(t-1) of the start with weight 1, through the left neighbour. All earlier outputs, and all that observers do at the window, depend only on cells nearer by, until left and right light fronts meet round the ring: 2(t-1) < n. Measured without contacts: first dependent output 3,5,5,7,7,9,9,11,11 for N=4..20 (ALL CASES), so about N/2.
4. This is only linear, and it is the only lifetime bound proved here for CA2.

## Exact and searched
- **Exact optimum**, 1 clean bit, all one-to-one maps of (bit, window) per tick. CA2 N=4: 0, .5, .5, .5, .75, 1, 1 at ticks 1..7; N=6: 0, 0, 0, .375, .375 at ticks 1..5. RAND N=4: 0, .5, .5, .63, .75, .75, .88; N=6 (two draws) .375 and .44 at tick 5.
- **Search beyond** (one tick at a time improved exactly, random starts): agrees with the exact values for N=6. It MISSED the waiting plan at N=8 and 10 and stayed flat (.14 at N=10). Started from waiting it hardly improved it. So the lives above are upper values: **better plans may exist and shorten them.**
- 2 clean bits: life at 1/2 is 5 ticks (N=6) and 57 (N=8) for CA2; RAND 4 and 41. One more bit helps a lot at small N; larger N not run.
- **KICK's own contact** (fact c, x known, p unknown, exchange or no contact), N=6: 1/4 at tick 9 (CA2) and 4 (RAND); 1/2 not found up to about 340 ticks. In the wide class above, 1/2 came at tick 18. Search only.
- CONTROL linear store: advantage 1 at tick 4, 6, 10 for N=4, 6, 8 (wide class), at tick 11 with KICK's contact (N=6).

## Other weak spots looked at
- **Light cone:** a digit put in flips output 2 always, but added to a neighbour cell nobody knows; so its correlation with outputs 1..24 is at noise level (.01 to .03) for rows of 8 and 32 (sampled, 20,000 starts), up to .35 for rows of 4.
- **Short cycles:** states in cycles of at most N ticks: 25%, 11%, 4%, 9%, 1.5%, 1.2% for N=6..16. Uneven, so some sizes are worse than others.
- **Turning it round** needs both rows exchanged everywhere; one window can't do that (paper). Observers with the whole store could undo everything.
- **Defence against waiting:** it needs an untouched window. If the machine itself uses the window all the time with other unknown digits, this plan fails; not tested.
- Not done: conserved quantities (no search made), several neighbouring windows, cell exchange with a CA2 store.

## Corrections to card 2 (made in REPORT-2.md)
- "Always clean removes one digit and then nothing, for every store" was wrong: I had looked at LIN only. True for LIN and NLF; TOF, CA2 and RAND go on emptying slowly. The pouring lives in its table are unaffected.
- "CA2 no better than RAND" was too kind: its biases are 1.3 to 2.1 times those of the one random draw.
SHEET-5.md hashed in steps. P14, P17, P18, P19, P21 held (P14 roughly); P15 open; P16 not compared; P20 only at 1/4. Programs plan.cpp, plan2.cpp, wait.py, weak.py, fresh.py. Card 3: 45.2 s; one exact batch used 19.6 s against its 14 s limit.
