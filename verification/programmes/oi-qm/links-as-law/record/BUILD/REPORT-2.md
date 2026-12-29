# BUILD, card 2: bounded links, long run, the law without sign
## Results first
1. **Bounded links and quantum chances don't go together in this law.** One undecided digit copied onto g+1 notes already needs a cell with g+1 links, whatever graph picture is chosen: g+2 cells and g+2 contacts are enough to break a limit g.
2. **Without the sign the links are superfluous.** The additive law is two definite digits x and p per cell in disguise. So the links do real work only together with the sign.
3. **On a closed ring the chances go wrong after about one meeting too many**, whatever the stock, because old helpers come back.

## 1. Bounded links
| When a contact needs more than g links | One-to-one? | Signals? | Quantum chances? |
|---|---|---|---|
| contact refused | **yes** (PROVED: doing a contact twice leaves the links as they were, so refusing is mutual; ALL CASES 4 cells, g = 1, 2) | **yes**: far contacts change my chances in 19 of 700 plans (g=2), 9 of 700 (g=3), by up to 0.75 (CALCULATED) | no |
| a link dropped (lowest number, not "oldest"; no ages stored) | **no**, states merge (ALL CASES 4 cells) | **yes**: 6 and 3 of 700 (CALCULATED) | no |
| moved to helpers | can be | none if the whole store is read in one step | yes, with a growing store |

CONTROL without limit: 0 of 700. Reason for the signals: the far side can change how many links my cell has, and I can see whether my contact works.
- **Simplest true statement.** A law of this kind (graph picture, turns of single cells, at most g links per cell) *either* gives other than quantum chances from g+2 cells on, *or* stores links in helpers. By counting, n cells then need N cells in all with N(g/2 log2 N + 4) >= n(n-1)/2: for g = 6 about 190 for n = 100 and 11,000 for n = 1,000 (PROVED up to rounding). One turn must add up to n-1 linked digits; with g links per cell this takes a number of link steps growing like log n, so a step of fixed reach isn't enough.
- "Whatever picture": ALL CASES for 3-6 cells; for more cells known (QUOTED from memory: only star and complete graph are equivalent). This is much earlier than the counting limits in PRICE (17, 26, 42) and CRIT (80).
- **When is the limit hit?** Random contacts, median: g=2: 25, 38, 55 contacts for 8, 16, 32 cells; g=3: 34, 47, 74; g=6: 94, 69, 104. Earliest seen: 7.

## 2. Long run
- **Open supply:** two halves prepared and asked 30 times, notes kept: per round 2 notes, 3 turners, about 3 links; 60 notes, 90 turners, 92 links at the end, at most 6 at one cell. Linear growth here; all notes stay linked.
- **Closed ring of 24 places**, two pairs, two notes, 25 random starts each: first wrong chance at step 13 at the earliest, median 21, 19, 17, 15 for 1, 2, 3, 5 turners. More stock doesn't help. In all starts one turner had worked twice or three times.
- **Turners that count** and work only at every 16th meeting: right until step 193, then the same failure in 5, 14, 22 of 25 starts (2, 3, 5 turners); none with one turner within 240 steps. Counting buys time in proportion to the counter, no more.
- I tested wrong chances here, not signals; signals from used turners are shown in REPORT.md.

## 3. The law without sign (CRIT's point 1)
- **Test:** to every link picture belongs the set of digit worlds (x, p per cell) that fit it. Does each contact carry set to set?
- **Additive law: yes, always.** 2 cells 90, 3 cells 1,620 contacts, no exception; also the spread of x agrees (ALL CASES). By induction every plan gives the chances of ordinary digits.
- **Quantum law: no.** The natural matching already fails for 2 cells without phase cells (8 of 96). That *no* assignment by local digits works follows from the game (9/9 against 8/9).
- **Correction to REPORT.md.** My "sign off" switch removed only x*x = x. Without phase cells that is the additive law, so the game result 8/9 stands. With phase cells it was a hybrid (104 of 360 fail): the reversal also sits in the *carry* when two quarter phases add up to a half. Both are one thing: phases are counted modulo 4, not as two separate digits. This is the one bit CRIT asks for, and it is **written in**.

## 4. Two links away
- **PROVED:** a contact changes only links between cells within two links of a touched one; pairing and phase cells within one. Reason: one exchange of marks toggles links between neighbours of the two exchanged cells; each case needs at most one. This is without renumbering. With it: at most two in ALL CASES for 3-5 cells (75,735 pictures for 5).

**Second correction:** "from the third use" in REPORT.md is too kind. A second use is already wrong if anything else happened in between. *Forecasts:* right, except that refusing is one-to-one for phase cells too.
