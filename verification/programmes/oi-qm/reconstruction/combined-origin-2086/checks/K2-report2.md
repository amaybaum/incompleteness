# Second critic: finitely many states and errors
28 December 2026. Paper; exact program `k2b.py`. From the bare claims I got only the noise value of the three-cell sum (3/2); the rest is a line-by-line check.

| Claim | Verdict |
|---|---|
| ε ≥ (√(1+s)−1)², ε ≥ ¾·16^(−S) | right; "per decision" is wrong |
| ε ≥ 1/(12S), three numbers | right |
| 2⌈log₂H⌉ decisions per cell | right as a count |
| Three cells: 7/3 against 2, 3/5 | right, exact |
| "S sharp states" is physical | not in general; a better premise works |

**E1.** Every line holds, including the counts, s = ½·4^(−h) and both prefactors.
*Changes:*
1. **"Sharp" must mean corner (extreme state).** Elsewhere in this work it means *boundary* state; a polygon has infinitely many of those.
2. ε is the error of a final chance, after two preparations of about 2h decisions each, given success (chance at least ¼). It isn't the error of one decision. If errors add up, one decision must be wrong by about ε/(32h) at least.
3. The bound is tiny: 6·10^(−8) for six states, 2·10^(−4) for three. In the laboratory only E2 helps: six states give 1/72.

**Is the premise physical?** Finitely many hidden states don't imply finitely many corners. If every mixture of N hidden states can be prepared, S ≤ N. With restricted preparation there may be more: a toy cell has four hidden states and six sharp ones, and a disc fits among the distributions over three hidden states.
**Better: the proof never uses that the v_k are allowed states.** Let k run through the N hidden states of the cell, p_i(k) be their chances, and q_i(k) the chance of the answer in state k. Hence

> *A cell with N hidden states, whose answers depend only on its own hidden state and that of an independently prepared second cell, has ε ≥ ¾·16^(−N), however preparation is restricted.*

It doesn't carry over to the half-space count or to E2, because hidden states needn't fit into m numbers. In exact form this is close to a known result of Hardy (2004: infinitely many hidden states for one quantum bit). From memory; cite it before calling E1 new.

**E2.** Recomputed: 18.37 and 23.37, so 18.4, 23.4 and 1/(12S) stand. The coordinates are invertible for ε ≤ 1/(8m). Both rates are right. Testing finitely many directions costs some of the constant.

**The three-cell test.** Weight 3/8, means (2/3, −2/3, 1/3), chances 5/6, 5/6, 2/3, sum 7/3. The toy limit 2 and error 1/9 follow. Visibility: 3/5 for the kept cell, 1/2 for white noise on all three. The two-question version is right too.
*Search, now exact:* all 1,080 toy starts and 60 joint toy readings give at most 5/3 with one decision and 1 without.
*Changes:* call it the smallest test *with a decision about a record*. Say that the three questions must be checked to be the toy cell's own axes; a cell with six corners elsewhere isn't excluded.

**Not checked:** published work.
