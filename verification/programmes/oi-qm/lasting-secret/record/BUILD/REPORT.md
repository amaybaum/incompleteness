# BUILD: a world with links that doesn't wear out
## Results first
1. **The wear was not necessary.** There is a finite, one-to-one world in which turns, quarter phases, pairing contacts and copies give the quantum chances **for ever**: no stock is used up, however many acts follow. It needs exactly *n* hidden digits for *n* cells, besides the links. Last round's world wore out because used digits weren't returned.
2. **Turns are free, remembered decisions are not.** A decision whose deciding cell is left alone is right for ever, but that cell is then blocked. To turn it afterwards, its digit must first be copied onto a note that stays untouched. Price: **one cell per decision**.
3. **No finite one-to-one world can be exact for ever if a decision may be made and then forgotten without limit** (PROVED, below).
4. The quantum link rule is written in. This world says how long secrecy lasts, not why the rule holds.

## The world
- **State:** the link picture (one simple quantum state of *n* cells), a shown digit *x* per cell, and a *reserve*. If *k* digits are undecided given the links, the reserve holds the other *n* − *k*. Together always *n* unknown digits.
- **A turn of cell a** does one of three things. (1) The digit becomes undecided: it is **taken from the reserve**. (2) It becomes fixed by the links: the old digit is **returned to the reserve**. (3) Neither: nothing moves.
- **Pairing contacts and copies** carry the reserve along with the cells, as they carry *x*. Quarter phases change only the links.
- **Why it never wears out (PROVED).** For each link picture there are exactly 2^n hidden states, and every shown pattern the links allow occurs equally often. Each act carries these 2^n states one-to-one onto the 2^n states of the next picture. If they are evenly spread at the start, they stay so after any number of acts. Agreement with quantum chances, and so no signals, follows.

| Test (no decisions) | Result | Label |
|---|---|---|
| 1, 2, 3 cells: 12, 240, 8,640 hidden states, every act | one-to-one; no untouched digit changes; undoing restores all; chances right | ALL CASES |
| Turns that take and return a digit | equally many (8,640 each for 3 cells) | ALL CASES |
| 4 random plans of 3,000 acts on 5 cells, all 32 starts, against a state vector | 2,400 comparisons, no difference | CALCULATED |
| CONTROL: ring of 3, 5, 7 coins, one per turn, nothing returned | wrong in 40 of 40 plans each; earliest at turn 4, 6, 8 | CALCULATED |

The control is a simplified form of last round's rule, not its program.

## Above the limit without influence at a distance
- **Game of nine questions: always won** (576 of 576; ALL CASES of questions and hidden starts). No result decides an act here, so this can go on for ever.
- **S = 2.5** with decisions by results (agreements 1, 1/2, 1/2, −1/2), whoever asks first; each side blind to the other's setting (ALL CASES). The plan is from the last round. Deciding cells are kept until undoing.
- **Repeated:** 200 rounds with the same few cells, each round undone exactly in reverse order: every hidden start comes back and S stays 2.5. But the results are gone too, and each round would show the *same* results again. Remembered results need new cells.

## 1. Kept at the cells, or a shared store?
- **At cells and links, no separate store.** Unlinked cells each keep their own digit. Linked cells share: a full pair has only *one* reserve digit, and whichever end turns first takes it.
- **What changes far away in one act:** links and reserve digits of linked cells, at once over any distance. Never a shown digit. For 3 cells a turn changes the reserve at other cells in 3,072 of 25,920 cases. How it is spread over the cells depends on a numbering of the cells, written in.
- **"Take from your own stock, return to your own" fails** (PROVED for this rule): turn end a, then end b of a pair, again and again; a loses one digit each round, b gains one. A cleverer rule with own stocks isn't excluded: unresolved.
- **An order of far acts is needed.** Two turns in the other order end in another hidden state in 72 of 240 cases (2 cells). The chances are the same. Without an order the nine-question game couldn't always be won (PROVED, known argument).

## 2. What a decision costs
| Rule for the deciding cell | Outcome | Label |
|---|---|---|
| never turned or changed again (it may still be copied or decide again) | right for ever; the cell is blocked | PROVED |
| turned later without a trace | wrong in 100 of 100 plans, earliest after 1 decision | CALCULATED |
| first copied onto a note; ring of *M* notes per side | right for *M* decisions; earliest error at number *M* + 1 (M = 1, 2, 3) | PROVED for M; CALCULATED |
| same, far plan changed or left out | not visible with *M* decisions per side (0 of 150, M = 1, 2); visible with *M* + 2 (32 and 20 of 150, up to 0.19) | CALCULATED |

- **Why M is safe:** the decision may be read as made by the note. The note is never touched, so the hidden states with a given note digit stay evenly spread.
- **It is the untouched place that counts, not blankness.** Notes with unknown content do as well (M = 1, 2). Turning notes before a second use doesn't gain anything.
- **Can it be got back?** Yes, by undoing exactly, with nothing kept. **If the result was copied in between, no:** decide, copy the result, un-decide, turn back shows 0 in 8 of 8 cases. Quantum mechanics gives 6 of 8 if the decision left no trace, 4 of 8 if it did (ALL CASES; quantum values on paper). So such a decision isn't a quantum contact; only decisions with a kept trace match.
- **Stirring the store doesn't help here.** With a fixed random stirring of the notes, errors come *earlier* (from decision 2-3) and are larger than in the plain ring: 0.07 against 0.06 for 6 notes. In both, the mean error falls slowly with *M* (0.18 to 0.06 for 1 to 6 notes in the ring; CALCULATED, decisions 9-16). Whether a better stirring gives long, nearly exact secrecy: unresolved.

## 3. Why there is no exact renewal (PROVED, paper)
- Let D be "decide by cell c, trace leaves the observer's reach". In a finite one-to-one world D, internal pointers included, is a rearrangement of finitely many states. So some number N of repetitions of D changes nothing.
- Take a blank cell, turn it, do D N times, turn it back. The world shows 0 for certain. Quantum mechanics with a lost trace gives 0 or 1 evenly. So exactness ends at N repetitions at the latest.
- **Class:** finite, one-to-one, D is one fixed act that can be repeated and isn't a mere renaming for the observer. N can be astronomically large, so this alone gives **no useful lifetime**.
- **If all results stay remembered,** the count is sharp: T even, independent results need T unknown digits at the start (PROVED). This world reaches it: *n* cells, *n* digits, *n* results.
- So what is used up is not unknown digits in general but **room for traces that nobody touches again**.

## Written in by hand
The quantum link rule with its reversal; links act at once; order of far acts; numbering of cells; blank, unlinked start with an evenly spread reserve; every plan, including who decides what; the pointer of each note ring; the ban on touching notes. The program applies decisions, not a cell inside a moving world. No motion in space.

## Not done, and forecasts
- Not checked by a second participant. Link pictures grow without a limit per cell, as before. Only simple contacts; no questions between *x* and *p*. Decisions act within one side.
- *Forecasts (hashed):* all right, except that turning notes doesn't double their use (I gave it 50 %). My first S program gave 1.75: I had misread last round's phase contact; after the repair it gave 2.5.
- Programs: w (world), t1 to t7, t5b. Processor time 69 of 160 seconds.
