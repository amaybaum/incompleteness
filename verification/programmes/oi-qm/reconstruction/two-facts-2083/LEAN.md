# What the computer proof covers (round 5)

Files in `verification/lean-mathlib/OIBridge/`, 3,780 lines together. Every theorem below uses only the standard axioms `propext`, `Classical.choice` and `Quot.sound`. The files build on Rounds 2 to 4. The plan allowed 3,500 lines; after shortening, the complete proof is 280 lines longer.

**Main theorems** (`CellsTwo.lean`)

| Theorem | Content |
|---|---|
| `two_facts_rules` | Common ground, both facts and the two rules: the states of n cells are exactly the density matrices of n quantum bits; readings made cell by cell follow the trace rule |
| `notes_of_two_facts` | Under the same hypotheses: single-cell readings fix the state of every group (`notes_covert`: also with "nothing covert") |
| `two_facts_covert` | The same matrices with "nothing covert" (principle 4) in place of the two rules |
| `blank_everywhere` | Common ground and fact 1: every sharp question has an undoable record with a blank start |
| `two_or_three`, `three_numbers` | Common ground and fact 1: two or three numbers. With fact 2: three |

**Control** (`CellsLinksModel.lean`): `links_hold` shows that quantum bits satisfy all hypotheses of both main theorems in one world. So the theorems aren't empty.

**Steps**

| File | Content |
|---|---|
| `CellsLinks.lean` | All new definitions (the frame, exact questions, contacts and "unlinked" are in earlier files, mainly `CellsBasic`). Fixed before the proofs, after a critic had compared them with the paper |
| `CellsDim.lean` | Blank recorders for all questions: at most three numbers; exactly three with fact 2. A recorder that passes one test can't give a strong link |
| `CellsWords.lean` | Repetition and limits of contacts; contacts on several cells; a helper cell returns; one blank recorder serves all questions |
| `CellsCounting.lean` | Every undoable law of a pair keeps hidden numbers hidden (`contact_hidden`); single-cell readings are enough for every group (`sep_of_rules`) |
| `CellsTwo.lean` | Defines what "n quantum bits" means in the conclusion (`AreBits`), written after the first review of the definitions and checked by the critic later. Joins the parts: facts and common ground give the blank recorder, three numbers, single-cell readings and quantum bits |
| `CellsLinksModel.lean` | The control |

**Hypotheses worth knowing**
- The frame `World` from Round 2: finitely many numbers, mixtures, limits, separate preparation, reading one part doesn't disturb the other.
- `Labels`: the systems are exactly the groups of like cells, in any order and with any brackets.
- `Exact` includes "not a classical bit". So "at least two numbers" is assumed, not derived.
- `Common`: exact questions, `Unlinked`, and for **every** sharp question an undoable perfect record that acts on linked cells as on free ones (`Coherent`).
- Rule 1 is part of the definition behind `CountAlike`.
- A "contact" is every fitting symmetry of the frame, not only one that somebody can build.

**Not covered:** which laws exist, or that they are unitary; states after a reading; joint readings not made cell by cell; all rival worlds; everything about small errors.

**Who wrote what.** The definitions and the joining of the parts: coordinator. Three writers proved the parts. The proof of `contact_hidden` replaces the longer paper proof of Round 4. It was found while the Lean proof was being written, and a critic redid it by hand.
