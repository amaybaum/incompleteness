# What is machine-checked

Files: `verification/lean-mathlib/OIBridge/`. All results use only Lean's three standard axioms (`propext`, `Classical.choice`, `Quot.sound`) and contain no `sorry`. The frame (`World`, `Exact`, `Contact`, `Regroup`) is that of Round 2 (#2078) and wasn't changed.

| Result | File | Name | Reviewed by |
|---|---|---|---|
| 1. Assume exact questions, principle 3, and joint readings that tell the states of a pair apart. Then a contact that can be undone, keeps the statistics of its question and records it perfectly from one sharp start has another sharp start from which it records nothing (`blank_of_local`). `blank_of_trace` needs only that what the cell loses shows in some joint reading | `CellsBlank` | `blank_of_local`, `blank_of_trace` | K1 |
| Under the same assumption for a cell and any system, exact questions give principle 3; and principle 4, which is worded for worlds with records, holds automatically | `CellsFlat` | `unlinked_of_exact`, `covert_of_LT` | K1 |
| 2. Exact questions, joint readings that find everything, and an undoable record for every sharp question (with principle 5 and `Regroup`) give exactly the density matrices of `n` quantum bits, with the trace rule, for every `n` | `CellsNotes`, `CellsFew` | `three_conditions` | K1 |
| Control: quantum bits meet these three conditions | `CellsFewModel` | `three_hold` | K1 |
| 3. In result 2 "can be undone" may be replaced by "adds no uncertainty" (also with `Regroup`) | `CellsRepeat`, `CellsClean`, `CellsUndo`, `CellsCleanBits` | `clean_conditions` | K1 (statement), K2 (paper proof) |
| Given the other conditions, "can be undone" and "adds no uncertainty" are equivalent; quantum bits meet the hypotheses of result 3 | `CellsCleanBits` | `clean_iff_plain`, `Plain.clean`, `clean_hold` | `Plain.clean`: K1. The other two were written by K1: checked by Lean, no second reviewer |

**What the conditions say exactly**

- `Exact`: every boundary state of a cell has one yes/no question that is certainly "yes" there and only there; "no" is certain at exactly one other state; all these pairs have a common centre; a cell isn't a classical bit.
- `Notes`: joint readings of single cells tell the states of every system of the world apart. It is meant for a world made only of these cells. A system that isn't made of cells would be forced to have a single state.
- `Plain`: a contact that maps the states of the pair one-to-one onto themselves, keeps the statistics of the question and records it perfectly from one sharp start. It is also available, and can also be undone, when the pair is linked to anything. Given any result of one-cell readings there, it acts on the pair as on the pair alone (principle 5). Nothing about a blank start.
- `Clean`: like `Plain`, but the laws only run forwards, and undoing isn't mentioned. In its place: states of the pair that aren't mixtures stay unmixed under the contact and under every limit of its repetitions (`known`); and states of the pair and one further cell that aren't mixtures stay unmixed under one use of the contact (`known_beside`).
- `Regroup`: brackets don't matter, and the cells of a row can be listed in any order.

**Not in Lean:** the counterexample worlds, the independence of the conditions from each other, the results with helper cells, the weaker forms of principle 1, and all statements about observers. These are paper proofs, partly with exact computer algebra.

**Size.** The approval allowed three short results. These are three results, with two controls. The nine files together have 2,082 lines, which is more than "short" suggests. `CellsNotes` and part of `CellsFew` repeat Round 2's dimension proof with fewer assumptions.

K1 reviewed `clean_conditions` under the earlier name `no_dice`; the statement is unchanged.
