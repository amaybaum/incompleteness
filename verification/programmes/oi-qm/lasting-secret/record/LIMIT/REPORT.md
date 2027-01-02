# LIMIT: how long can the secret last? (theory, first return)

**Class throughout.** Finite number N of hidden states, one-to-one acts, any start chances mu. "Signal of size e" = largest change of a chance on one side by the other side's choice. A **clean note** copies a shown digit and leaves everything else as it was. h = digits of spread in the start (entropy), h <= log2 N.

## Results
| # | Statement | Label |
|---|---|---|
| 1 | What breaks the secret is not the *number* of notes. One clean note and one undoing are enough. S <= 2 + 2e + 2(d0+d1) | PROVED; 60,000 random worlds |
| 2 | Notes that are kept use up the start: T noted runs need h >= T((S-2)/2 - e). When nothing unknown is left: e >= (S-2)/2 | PROVED |
| 3 | Without outside notes there need be no end: simple contacts have a finite world that is right for ever | PROVED; ALL CASES 1-3 cells |
| 4 | Decisions that may be undone: every finite world gives a wrong chance, exactly after at most N+3 double acts | PROVED |
| 5 | A wrong chance is not yet a signal. A world with 8 states has S = 4 and never signals, as long as nobody has a clean note | PROVED; plans up to 12 acts |

**In short:** notes, not acts, limit secrecy. Acts limit the exact quantum chances, and only when decisions can be undone. Statement 5 is bad news for an explanation: long secrecy is cheaper for S = 4 than for quantum mechanics.

## 1. One clean note is enough
Two questions per side. B asks 0, notes the answer, undoes the act, asks 1. Let d_x be the chance (A chose x) that the noting changed the second answer, and e the signal in "are B's two digits equal?".
**Proof.** With B's two digits r0, r1' on one record: E[s0(r0+r1')] + E[s1(r0-r1')] <= 2P0(equal) + 2P1(unequal) <= 2+2e. Replacing r1' by r1 costs at most 2 d_x in one term each.
- So "never a signal" and S > 2 force d0+d1 >= (S-2)/2: 0.25 for S = 2.5; 0.41 for 2.83; 1 for S = 4. **Noting must disturb the hidden part.** Which acts allow this is the real question to a law.
- Notes needed: one per question except the last. If only the act but not its undoing is available: repeat it (its order minus 1) times; no results of these repeats are needed.
- The Lean theorem's "free" therefore means "clean". Outside memory is one case of it. If notes are cells, the premise becomes: some copying act changes nothing but the note cell.
- Test: 1,496 worlds with S > 2, no violation, 1,060 exactly at the limit. Control: with clean notes statement 5's world signals with size 1.

## 2. Kept notes use up the start
Premises: every run has average value S whatever happened before, A answers first in each run, A's choices are independent of the hidden start, T answers of B are kept (cells or outside).
**Proof.** If B's answer to 0 is known in advance except for a chance q, then S <= 2+4q+2e (replace the answer by its likely value; then use 1). An answer with rest chance q carries at least 2q digits. So each run adds at least (S-2)/2 - e digits to a record that is fixed by the hidden start.
- **Longest life with kept notes: T <= h / ((S-2)/2 - e).** For e = 0: 4h runs at S = 2.5; 2.41h at 2.83; h at S = 4. This also holds for worlds that aren't quantum.
- It is tight: a fraction (S-2)/2 of runs, fixed beforehand, with S = 4 and a fresh digit each, the rest with S = 2 (S then is the average over runs).
- For exact quantum chances: h >= digits of the record. Asking x and p in turn with every answer kept costs one digit per answer.
- Test: 1,066 cases with S > 2, no violation. My first test program (a.py, third part) let A's chances depend on B's question and showed 41 violations; the premise "A first" is needed. Repaired in c.py.

## 3. The three classes, notes are cells of the same world, digits compared at one time
**(a) Simple contacts only (turns, phases, pairing and copying contacts).** Hidden: the picture (which simple quantum state), the shown digits, and unused coins, together 2^n possibilities per picture.
- Every act maps the allowed set one-to-one onto the next one, and shown digits of untouched cells stay. Reason: for given digits of the other cells, both sides have equally many possibilities.
- **Finite and right for unlimited T.** N = (number of pictures) x 2^n: 12, 240, 8,640 for 1, 2, 3 cells; digits about n(n-1)/2 at leading order, the same as the lower limit of 1802.07744 (QUOTED). No fault in 24 / 1,440 / 103,680 transitions (ALL CASES). Control: one undoable decision added gives 463 faults and no end of pictures (stopped above 400).
- The nine-question game can be played, undone and repeated without limit. Kept answers are limited by the cells for notes, not by the hidden part.
- Price: the coins are common property; a turn uses the picture of *all* cells at once. The last round's world wore out because it had local helpers, not because of finiteness.

**(b) Decisions, deciding cell never touched again.** Also finite and right for unlimited acts (PROVED, sketch): when a cell becomes a deciding cell, the picture is narrowed to its digit and the old picture is stored; this happens at most n times. But *new* runs with S = 2.5 need new deciding cells, so at most n of them. Not run as a program.

**(c) Decisions may be undone.** No exact finite world, see 4.

## 4. Two cells, each deciding about the other
Act A: if cell 1 shows 1, turn cell 2. Act B: the same with the cells exchanged. Both undo themselves. Start: digits 0 and 1. The deciding cell of one act is turned by the other, so class (b) doesn't allow it.
- **Never returns (PROVED).** BA has trace 3/2 + sqrt 2, which satisfies 4t^2 - 12t + 1 = 0, so it isn't an algebraic integer; a step that returns would have one. The chance of the start picture is 1, 0.5, 0.021, 0.005, 0.082, 0.698, ... and never exactly 1 again.
- **Exact limit (PROVED).** Quantum chances after k double acts obey a rule over 5 steps, those of N permuted states a rule over N steps, with one factor in common. If they agree for k = 0..N+3, they agree for ever; but the world's chances repeat. **So some chance is wrong at k <= N+3, at most 2N+6 acts,** for any start chances and any reading.
- **Enough states for T double acts:** T(T+1), a clock times a threshold (paper). So between about T and T^2 states: **the digits needed grow only like log T, the life like 2^h or 2^(h/2).** Best worlds with N = 2..7 stay right to k = 0, 1, 1, 2, 2, 3 (calculated with rounding, all worlds of this size). Control: a step that returns after 4 is right for ever with N = 4, not with N = 3.
- **Nearly right, error e.** About 10 sqrt(T) / e^1.5 states are enough for suitable sizes (replace the angle by a fraction a/M; paper). So life grows at least like N^2 e^3 / 100. But no finite world keeps every error below 1/2 for ever (PROVED: at its own repeat times the quantum chance comes arbitrarily near 0).
- This holds for this one fixed plan. If observers choose freely among all plans of T acts, I have only an exponential number of states as sufficient, and N >= T-3 as necessary. **Gap open.**

## 5. Wrong chance and signal are different things
- A signal is always a wrong chance, because quantum chances never signal. The converse is false: the plan in 4 lies in one laboratory; its first error tells nothing about a far choice.
- **Eight states** (x, y, a, b) with a+b = xy (mod 2). A's act: x flips, and a changes by y. B's act: y flips, and b changes by x. One-to-one; the far shown digit stays. S = 4. In all 8,191 plans up to 12 acts both sides see even chances; proof: every act permutes the evenly filled set.
- **But** B's digit flips under B's own act exactly when A chose 1. One clean note shows it at once (size 1). So secrecy here is only missing memory.
- Therefore "finite, reversible, never a signal in digits read at one time" can't explain the limit 2.83. An explanation must say which notes a law allows. Whether reversible notes in cells (which disturb) can live with S = 4 under unlimited undoing: **unresolved**.

## For the others
- Lean candidates: 1 (inequality with d and e), 2 (single run: S <= 2+4q+2e), 5 (eight states), and "trace 3/2 + sqrt 2 never returns".
- Question to BUILD: who makes sure that a copied digit changes the hidden part by at least (S-2)/2?
- Question to FIT: in OI, is a record made by a clean copy? If observers' records are clean and undoing is possible, S > 2 costs a signal at the first comparison.

## Written in by hand
Quantum pictures in 3 and 4; the common choice of coins; the storage in (b); the order "A first"; which acts can be undone. **Not covered:** signals while light can already have arrived (allowed), bounded reach of acts.

Forecasts (hashed first): all six right in substance; E2 lacked the premise "A first". Processor time 10 of 150 seconds. Programs: a.py, b.py (last part replaced by c.py), c.py.
