# CRIT, card 2: attack on BUILD's world
## Results first
1. **The world's core claims hold.** A law rebuilt from the report's text agrees with exact quantum amplitudes: every contact on 1-3 cells (18,180 cases, 0 wrong), 150 random plans, game 9/9 in three orders of asking.
2. **"This one term makes the reversal" is wrong.** With the sign term removed, BUILD's own program still shows the three-cell reversal exactly as before (chances 0,1,1,1; ALL CASES). The law without the term isn't "ordinary digits": it is a hybrid that breaks the contact rule (copy-add-undo in 1, turned contact in 5 of 300 random tests). So its 8/9 is a poor control and "one choice between two laws" isn't shown by it.
3. **The true comparison law** also drops the carry 1+1=2 in the phases. Then nothing is reversed (three cells sum even; column three stays even), and the contact rule holds (0 of 300 broken each). The reversal thus sits in the whole phase arithmetic, not in one place.
4. **A new signal, simpler than those reported.** BUILD says a used turner's second use "only undoes the first". That fails if the far side acts in between: turn, far side turns, turn back with the same turner. The digit is then 0 in 8 of 8 cases instead of 4 of 8 (BUILD's program, ALL CASES; CONTROL with a fresh turner: even). BUILD tested the far digit, not the user's own. **So nobody may undo their own turn with the turner that made it.**
5. **Grades: dynamics middle (lower end), origin of the reversal weakest.** Same as BUILD's own, for stronger reasons.
## 1. Reproduction: where the text wasn't enough
- Pairing contact "links and phases rewritten accordingly", "exchange marks", which neighbours change phase in an odd turn, the form of the numbering: I had to work these out *from the quantum formula*. That itself shows what is written in.
- **The numbering isn't cosmetic.** Without it chances are still right, but the law isn't one-to-one: 68 instead of 60 pictures for 2 cells, 512 collisions in 6,528 cases; BUILD's version 0 (ALL CASES, 1-3 cells). It fixes only bookkeeping, not chances. A law may use a list of cell names, but it must be named as part of the law.
- My rules follow by substitution for any number of cells, so exactness isn't limited to 3 cells. They change links only up to two links away from a touched cell (PROVED for my version without numbering; for BUILD's, sampled there).
## 2. My tests on BUILD
| Test | Verdict |
|---|---|
| T1 sign additive | done wrongly there (results 2, 3) |
| T2 y | y enters through the phase cell, whose four-step count is quantum (twice isn't nothing) |
| T3 other table | passes: no game table in the law. What is written in is the formula for all simple contacts |
| T4 who knows "undetermined" | the mark free/tied plus cells two links away, read at once at any distance |
| T5 choice of entry, renumbering | chances unchanged (60 plans on 3 cells; two versions agree) |
| T6 links from contacts | passes, pairs made from blanks |
| T7 local rules | links are the graph form of the quantum state: written in |
| T8 decisions | twice = nothing; decide, then turn the decider: signal |
| T9 mixed start | game far below 8/9 (mean 0.14, CALCULATED), as proved. Fixed coins signal (theirs) |
| T11 order | game fine in all orders; hidden digits need an order (section 4) |
| T10, T12, T13 | three values: not done. Three separate notes per side: passes. All ten squares follow from exactness |
## 3. Signals
**Class for which "no signals" is shown (PROVED, paper).** Plans of any length and adaptive, on both sides, made of turns, phase cells and pairing contacts, if (1) all cells start blank and coins are even and independent; (2) every turn, *also one that undoes*, has a turner of its own, never used before; (3) every decision reads a cell that from then on is never turned and never added to (it may be read again).
*Proof.* Start: shown digits evenly spread over the allowed patterns. Each contact keeps this, with a fresh coin. At a decision the digit b stays fixed for ever. For each b the links are those of "contact made b times", and the cases with digit b are the share quantum mechanics gives to result b. Repeat for the next decision. So all chances are those of quantum mechanics with recorded results, where the far side can't matter. [] BUILD had only samples for (3).
**Each condition is needed as a class** (exact, all coins, plans up to 4 or 5 acts, far turn at every moment):
| Plans | with signal |
|---|---|
| decider later turned or changed | 8 of 440 |
| decider left alone | 0 of 90 |
| copy decides, copy left alone; decider turned freely | 0 of 422 |
| the copy itself turned later | 4 of 126 (largest 1/2) |
| own turner used once / twice / three times | 0 of 100 / 53 of 101 / 14 of 49 |
**Defect or ban?** Both signals come from allowed touches in allowed arrangements, so they are defects of the law, not of the observer. **The permanent copy is a ban on plans, not a cure:** nothing in the law keeps the copy from being touched again, and on a closed ring it returns. It also replaces "decide" by "ask, then decide". Quantum mechanics lets a cell decide without a trace and be turned later; this law doesn't. So "arbitrary adaptive plans" is **not** fulfilled; fulfilled is "arbitrary adaptive plans with permanent notes and endless fresh turners". A law that obeyed this by itself would have to supply fresh coins and carry copies away.
## 4. Self-running, or a hidden table?
- No clock, no outside schedule, links only by touches: true (read in the program).
- **Global order: yes.** In one step the touches are carried out place after place, starting at place 0, each on links already changed by the last. So within a single step news can run through any chain of links in that order. This marks one place of the ring.
- **Global table: half.** An entry exists for every pair of cells, however far apart; reading is limited to two links, but distance in space plays no part. Without a bound on links per cell this is a table with local reading rules, not links in space.
- The experiment sits in the starting places; choices during the run come only from notes.
## 5. Limits and failures
Forecasts F1-F4, F6, F7 right. F5 wrong: twice already signals. In my first return, T1 said "set the sign additive": that must mean *all* carries. Contact-rule tests are samples (300 plans, 3 cells). Nothing in Lean; the proof in section 3 wasn't checked by anyone else. No verdict on OI or quantum mechanics.
Files: SHEET-4.md (hashed before), w.py, w2.py, r1.py-r7.py, r2lib.py; 13.6 of 120 processor seconds in all. The additive law, r5.py and r7.py came after the first runs, without forecast.
