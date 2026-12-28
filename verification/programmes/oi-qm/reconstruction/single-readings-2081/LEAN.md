# What the computer proof covers (round 4)

Files in `verification/lean-mathlib/OIBridge/`, 464 lines together. Every theorem below uses only the standard axioms `propext`, `Classical.choice` and `Quot.sound`. The files build on Rounds 2 and 3.

**First result: the two lists agree** (`CellsLists.lean`)

| Theorem | Content |
|---|---|
| `sep_all` | The six principles and regrouping: single-cell readings fix the state of every group of cells, whatever the brackets |
| `lists_agree` | In a world whose systems are all groups of cells that can be regrouped: the six principles hold exactly when the three conditions of Round 3 hold |

**Second result: two facts in place of the assumption** (`CellsFacts.lean`, control in `CellsFactsModel.lean`)

| Theorem | Content |
|---|---|
| `covert_of_pure` | Principles 1, 2, 3, 5 and `PureSeen` give principle 4 |
| `odd_of_noReversal` | Principles 1, 2, 3, 5 (5 is part of every record) and `NoReversal`: the count of numbers of a cell is odd |
| `notes_of_facts` | In a world made only of cells that can be regrouped, with principles 1, 2, 3, 5 and both facts: single-cell readings are enough |
| `two_facts` | Under the same hypotheses: exactly the states of n quantum bits and the probabilities of all readings made cell by cell |
| `facts_iff` | In a world of cells that can be regrouped, this list and the three conditions are equivalent |
| `facts_hold` | Quantum bits satisfy all the hypotheses |

`PureSeen`: two different extreme states of two groups together never agree in all pairs of readings made of one-cell readings. `NoReversal`: no sequence of the half turns built from the records turns every state of a free cell into its opposite.

**Hypotheses worth knowing**
- Principle 2 with its blank start is a hypothesis here. That it follows from "no recorder works from every fully known start", or from `PureSeen`, is on paper only.
- "Only cells" (`OnlyCells`) and regrouping (`Regroup`) are hypotheses. Without "only cells" the first result is false: add systems with three distinguishable states.
- It isn't known whether `PureSeen` is needed beside the blank start.

**Not covered:** result I (no recorder works from every fully known start, with the two rules), II, III and V, the worlds of type T, all statements about hidden parts, and laws on more than two cells.

The first proof that `PureSeen` gives principle 4 was written by critic K1, as was that of `sep_all`. The coordinator joined them to the rest.
