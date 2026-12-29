# The limit inside OI's own linear world (coordinator, 17:05 UTC)
**File:** `InWorld.lean` (LEAN, rc 0, no gaps, standard axioms).
1. `wave_keeps`: one tick of the wave law (now, before) -> (sum over neighbours - before, now) keeps the pairing if couplings are mutual. Any q. Control: a one-way coupling doesn't.
2. `at_most_half`: a world whose steps are linear and keep the pairing; about everything except the records only mutually unpaired digits are known at the start (first digits, never both of a cell). Then at any time all notes together (first digits of different cells) fix at most half of the digits of the records.
3. `facts_at_most_half`, `facts_in_cells`: the same **without assuming what observers can read**. Divide the rest of the world once into blocks (for example single cells). A fact is a digit fixed by one block and also by a second block; both digits of every cell may be used. All facts together are at most half, at any time.
   *Corrected after LEAN/REPORT-2.md:* the first version of this note let every fact choose its own two places. That is false (`LEAN/grid.py`: four cells in a square, x along the rows, p along the columns). `facts_in_cells` was added and proves the corrected form.
4. `no_decision`: AND of two digits isn't linear or affine. So in such a world nothing can depend on a fact in the way a decision does.
Controls: a helper known in both digits breaks 2.
Ideas from N6 (Theorem J) and OPP/REPORT-2.md; the form in 3 (facts = two separate places) is mine.
**The history is one fixed linear map:** plans that react to facts aren't covered (they aren't possible in such a world, item 4).
**What is by hand:** linearity; mutual couplings; no cell is known in both digits at the start; one digit pair per cell.
**What this isn't:** quantum mechanics (no interference, no Bell violation). A classical world with a limit.
