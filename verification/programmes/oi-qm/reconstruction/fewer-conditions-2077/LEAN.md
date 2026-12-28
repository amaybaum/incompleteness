# The six-principle theorem in Lean

The theorem of `THEOREM.md` is proved in Lean 4.33.0 with Mathlib, from the principles to the density matrices. No published theorem is used as an input. The files are `verification/lean-mathlib/OIBridge/Cells*.lean` (31 modules, namespace `OIBridge.Cells`). They depend on the axioms `propext`, `Classical.choice` and `Quot.sound` only.

This is a research result on a draft pull request. The principles are hypotheses. They aren't derived from observational incompleteness, and none is adopted.

## Statement

`World.six_principles` (`CellsStates.lean`): in every world of the frame that satisfies the six principles there is a matrix for each state of n cells in a row, and a matrix for each reading of a cell, such that

- different states have different matrices, and mixtures go to mixtures;
- the matrices of the states are **exactly** the density matrices of n quantum bits;
- a joint reading of the cells has the probability that the trace rule gives;
- the matrix of a reading lies between 0 and 1;
- the exact question of a sharp state has the matrix of that state.

It holds for every n ≥ 1. The proof uses rows of three or more cells, which exist in every world of the frame, and shorter rows follow from longer ones.

**Control.** `Qu.hypotheses_hold` (`CellsModel.lean`): quantum bits satisfy all hypotheses. States are density matrices, parts are read by partial traces, and the recording contact is the controlled flip. So the hypotheses don't contradict each other, and the theorem isn't empty.

## How the hypotheses are written

| Principle or frame entry | In Lean | Remark |
|---|---|---|
| Frame | `World` | Finitely many numbers; closed bounded convex bodies of states; products; readings of one part give a state of the other part; what is read on one part doesn't change the statistics of the other |
| Order of cells | `Regroup` | Brackets can be moved, and the cells of a row can be listed in any order. The page on paper takes this for granted |
| 1 Exact questions | `Exact` | "Sharp" means: in the boundary of the body |
| 2 Records | `Record` | One contact for every sharp state |
| 3 A sharp cell is linked to nothing | `Unlinked` | |
| 4 Nothing covert | `Principles.covert` | Only for sequences of the half turns made of recording contacts |
| 5 A pair stays a pair | `Contact.natural` and `World.condR_mem`, `condL_mem` | For contacts, given any result of one-cell readings elsewhere |
| 6 Halving | `Principles.halving` | Only a linear map of the free cell's body into itself is required, twice the same |

**Not needed in Lean, though the page on paper names them:** limits of laws; that all states come from products by laws and mixing; that contacts link all cells.

## Steps

| Step | Main statements | Modules |
|---|---|---|
| 1 to 4: the cell is a ball | `cell_ball` | `CellsConvex`, `CellsBasic`, `CellsCell`, `CellsTurn`, `CellsBall`, `CellsRound` |
| 5: odd dimension | `odd_of_halving` | `CellsRound` |
| 6: nothing hidden, any number of cells | `local_fixed` | `CellsHidden` |
| 7: three numbers per cell | `dim_eq_three` | `CellsCoord`, `CellsThree` |
| 7: the law of two cells, one table up to a sign | `exists_table` | `CellsChain` to `CellsTable` |
| 8: three cells fix the sign | `exists_final` | `CellsMirror` |
| 8: n cells | `six_principles` | `CellsPauli` to `CellsStates` |
| Control | `hypotheses_hold` | `CellsQu` to `CellsModel` |

Steps 7 and 8 take another way than the page on paper. There the classification of round pairs, Wigner's theorem and the theorem on unitary laws of linked pairs are quoted. In Lean the contact is calculated directly: its table is fixed by its symmetries and by positivity. Every pure state is then reached by looking at the reachable pure state nearest to it.

## What Lean doesn't cover

- **Which laws can be carried out.** The page on paper also says that contacts and half turns reach every unitary law up to limits. The Lean theorem speaks of states and probabilities only.
- The other results of the round (23 to 44 and 46 to 49). Lean has algebraic cores of some of them (`ASSESSMENT.md`, section 8).
- Whether nature, or a world with an observer inside, satisfies the principles.
- Whether the theorem is new. No specialist has read it.
