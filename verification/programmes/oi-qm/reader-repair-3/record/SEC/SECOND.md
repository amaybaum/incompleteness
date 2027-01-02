# SEC, second part (law and names as in FIRST.md; U = cells on which A and B differ at some tick)
## 1. The design design_for_sec.json, checked with my own code (tubechk.py)
- **Outside.** Walls continued to an endless medium: each side line outwards, the four corner quadrants with phase 0. Then every wall and outer cell sees 2, 3 or 4 ones at every tick and flips every time. 4 of the 16 choices of corner phases work, so the walls are carried by their own neighbours. With A or B inside, no cell outside the 3x3 tube ever differs from the medium.
- **Return.** Medium, content 0 and content 1 all return exactly after 4 ticks. A and B differ from the medium in 8 and 11 cells at each tick. A and B differ in the same 17 cells at every tick.
- **Single flips, 17 cells x 4 ticks x 2 contents = 136 cases** ("leaves" by the exact test of leave.py: pulses repeat, shifted by 4 cells per 4 ticks, for ever):

| Flipped cell | content 0 | content 1 |
|---|---|---|
| **(1,1,0), the store** | leaves, 4 of 4 | leaves, 4 of 4 |
| (1,0,-1) | leaves, 4 of 4 | stays |
| (1,0,0) | stays | leaves, 4 of 4 |
| the 14 others | stay | stay |

  Afterwards: where it leaves, all 17 cells are right for good, at the latest from tick 10 after the round start of the flip (wrong at tick 8 in 3 cases). Store cell flipped: right for good from tick 6, 8, 8, 10 (content 0) and 3, 5, 5, 7 (content 1).
  Where it stays, 1 to 9 cells near the store stay changed or keep changing, seen up to tick 296. In 5 of the 30 non-leaving pairs of cell and content the rest also sends out pulses without end (about 85 to 107 changed cells at tick 296); in the others only a few cells are changed. No case fills space.
- So the declared single cell (1,1,0) is right for ever after any flip of itself, for both contents. The value sits also in 16 other cells, and a flip of any of them destroys at least one content. A single cell can't hold the value alone: one flip would turn A into B.
- **Condition 4 (exchange) must fail (proof from the table).** Store cell of A with everything outside from B is B with the store cell flipped. That flip leaves, so the store ends with B's value. The 16 outside cells bring the value back.
## 2. T=4: can every flip of every cell of U leave, for both contents?
**Neither proved nor refuted.** What I have:
1. *Your top-end lemma is right (proof).* p above q not changed by D, open to q in both contents: n(p) goes 1<>5 or 4<>2 (1<>2 and 4<>5 would change p). Since q itself gives 1, the side neighbours give a net change of 3.
2. *Corner rule (proof).* Let q be the largest cell of U in the order z, x, y, at a tick where A and B differ in q. Its edge up is closed in both contents. Its edge to q+x is open in at most one content (only q+x-z can also differ next to it, and with two differing neighbours a cell is open to one of them in A and to the other in B). Same for all 48 orders of axes and signs. So the corner flip must first go inwards, or sideways in one content only.
3. *U inside one column (small check).* Relaxed question: side neighbours of the column aren't affected and their counts are free with period 4, no dynamics demanded of them. No solution for U in h neighbouring cells of a column, if damage must be gone from the store and 1 cell above and below at the last two ticks before K: h=1, 2 (K=10), 3 (K=18), 4 (K=12), 5 (K=12). With B an image of A (shift by 2 ticks, reversal of 0/1, reflection): h = 3 and 5 for all six kinds, further ones up to h = 6, 7, 8, 9, 11 for single kinds. Because the question is relaxed, this excludes such columns in every medium where damage stays in the column. One content alone is possible. Not covered: damage that leaves sideways, longer times.
4. *U inside two neighbouring columns (small check, same relaxation, two_d.py), B an image of A:* no solution for height h=2 (three kinds, K=9), h=3 (reversal + 2 ticks, K=10), h=4 (point reflection + reversal, K=11; the same + 2 ticks, K=10). Without symmetry h=2 gave no answer in 38 s.
5. *Guess:* the many quick "impossible" answers point to a general reason, but I have none. The contradiction needs flips of both contents and of inner cells (for h=3: top cell in A, middle cell in B), so an argument about the outermost cell alone won't do. The answers in 3 and 4 have no proof files.
Processor time about 550 of 700 s.
