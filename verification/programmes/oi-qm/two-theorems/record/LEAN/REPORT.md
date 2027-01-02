# Machine-checked parts of the two theorems (Lean 4.33 with Mathlib)
All files compile without errors, without `sorry` and without `native_decide`. Every theorem named here depends only on Lean's three usual axioms (propext, Classical.choice, Quot.sound).

## Theorem B: `TheoremB.lean` (complete, 16.5 s)
**`exactly_two`.** Premises:
1. A state of n cells is a table: one real number for each choice of "nothing, X, P or Y" at every cell (`Table n`).
2. New cells can always be brought: independent, with one of X, P, Y definite (either answer) and the other two even (`bring`).
3. The contact is one real 16 x 16 matrix C. It can act on any ordered pair of different cells and leaves the questions put to the other cells alone (`act`).
4. Five of its rows are prescribed (`Rows`): the total stays 1; X1 -> X1, X2 -> X1X2; P2 -> P2, P1 -> P1P2. The other eleven rows are open.
5. No negative chance (`NoNeg`): for every table made by 2 and 3, with any number of cells and contacts, and any two different cells, the chance of any pair of answers to one question at each is at least 0.

Conclusion: C is one of exactly two matrices, `rule 1` (ordinary: P1X2 -> Y1Y2) or `rule (-1)` (quantum: P1X2 -> -Y1Y2). All other entries are fixed and equal in both: X1X2-X2, P1P2-P1, Y1-Y1P2, Y2-X1Y2, Y1X2-P1Y2 are exchanged with sign plus, X1P2 stays.

**Not assumed:** a turn; that the contact can be undone; the rows for X1X2 and P1P2; that a question goes to a question; coins, sorting by answers or limits as acts; that three cells are asked together. Three cells occur in the acts, only two are asked.

**`turn_tied`.** If the turn X <-> P, Y -> eY with e = 1 or -1 is an act as well (and `NoNeg` includes it), then C = `rule e`. Here e = 1 or -1 is a premise.

| Step | Lean name | What it says |
|---|---|---|
| any number of cells -> one pair | `good_of_cells` | every word on a pair, with fresh partners for either of the two cells, can be carried out with enough cells |
| two rows, in part | `inPart` | X1X2 contains X2 with factor 1, P1P2 contains P1 with factor 1 |
| sixteen words | `sixteen` | contact, flips made with fresh partners, contact again; in the signed sum of the 16 inequalities only Y1Y2 is left, so new P1X2 has part +1 or -1 in Y1Y2 |
| no tilt | `flat` | a cell with X (or P) definite and the other even has Y even |
| flips | `flips` | contacts with two fresh partners (P = 1, then P = -1) reverse P and Y exactly; Y is never shrunk |
| averaging | `classify` | the part of C along the exchange of questions has entries 1 or -1 |
| nothing else | `only_pi` | all other entries are 0; an elementary argument with a supremum, no eigenvalues |
| signs | `three_signs` | three words on three cells: C12 C13 C12, C12 C31 C12, C23 C21 C13 C12 (in order of time) |

`Flips.lean` is an earlier version (contact with an inverse, all seven rows prescribed, conclusion with four open signs). `TheoremB.lean` replaces it.

## Theorem A: `Contact.lean` (complete, 3 s)
**`ceiling`.** Premises (`Theory`, `Link`):
1. A's two cells have some set of states; nothing about its shape is assumed. Averages of X1X2, P1P2, X2, P1 are given.
2. X2 and P1, questions to two different cells, can be asked together: a table with no negative entry, total 1 and the right averages.
3. The contact takes states to states, with X2 after = X1X2 before and P1 after = P1P2 before, in average, for every state.
4. Two independent copies of one link: for each question of B, chances of his answers and the state A's cell is then in. In two independent cells the averages of X1X2 and P1P2 are products.
5. No signals (`quiet`): A's table for (X2, P1) after the contact doesn't depend on what B asked at his two cells.

Conclusion: (E(X,0)+E(X,1))^2 + (E(P,0)-E(P,1))^2 <= 4, hence |S| <= 2 sqrt 2. That the two agreements X1X2 and P1P2 can be asked together is **not** a premise; `joint` derives it, for cells linked with a distant B in any way (independence isn't used there).
**`quiet_of_mixtures`.** Premise 5 follows from no signals in a single link, if "side by side", the contact and the table respect mixtures (are linear).

Controls: `shared_ok`: digits meet all premises, with S = 2. `strong_signals`: a link with S = 4, silent in X and in P alone, becomes a signal after one contact between two copies: exactly premise 5 fails.

## Not checked by machine (so far)
- That the two rules themselves meet premise 5 of Theorem B for any number of cells (existence). Only: both pass the five sign tests (`pass`).
- That 2 sqrt 2 is reached under the premises of Theorem A (three tables with these averages exist, checked before; not a full model).
- What removes the ordinary rule; the examples without local tomography.
- That these premises describe a physical system.
