# Rival worlds: which assumption excludes which world

28 December 2026. Round 5. No new world was looked for; all worlds come from Rounds 3 and 4.

**The theorem.** Common ground, two facts and two rules give: readings of single cells are enough for every group, and n cells are n quantum bits.
- **P1** exact questions: every sharp (fully known) state of a cell has its own yes/no question and one opposite state. **P3** a sharp cell is linked to nothing. **P5** a contact acts on a linked pair as on a pair alone.
- **Record** every sharp question has a contact that keeps its chances and records it perfectly from at least one start. **Undo** this contact can be undone, also when the cells are linked.
- **Fact 1** one such contact gives statistics that no mixture of separate cells gives. **Fact 2** three sharp questions, each leaving the other two near 50:50 (error below 1/4).
- **Counting** the two rules together: everything done is made of undoable contacts, changes of single cells and fresh cells; states that no reading of single cells ever tells apart, whatever is done first, are the same.

**Marks.** No mark: proved in Round 3 or 4. *: new in Round 5; confirmed by the critic, 28 December 2026, unless something else is said.
**"Contact" has two meanings.** † marks worlds with a *limited* list of contacts, those somebody can build there. The Lean theorem counts every law that fits the definition. In that sense † worlds aren't counterexamples: they have all contacts of real or ordinary quantum bits.

## 1. Worlds
| World | What it is | Breaks | Still satisfies | How checked | Source |
|---|---|---|---|---|---|
| Real quantum bits | quantum bits with real numbers only | **fact 2 only** | all else; Bell value 2√2 | paper with critics | Rounds 4, 5 |
| World T, 3 numbers per cell | bits whose sign is replaced by a direction in space; pairs hide a direction | **fact 1 only** | all else | paper with critics; exact computation for 3 cells | Rounds 3, 4, 5 |
| World T, 4 numbers | the same with more directions | **fact 1 only*** | all else | paper with critics; exact for pairs | Rounds 4, 5 |
| World T, 2 numbers | the same in a plane | both facts | all else | paper with critics | Rounds 3, 4 |
| World Y | quantum bits of which only two of three directions can be read | P5, fact 1*, fact 2* | P1, P3, Record, Undo | paper; failure of P5 exact | Rounds 3, 4 |
| World R | real quantum bits with a tag that contacts overwrite | Undo, fact 2*, Counting* | P1, P3, P5, Record | paper with critic; exact in part | Round 3 |
| World H | quantum bits whose linked pairs may carry a flag that contacts clear | Undo, Counting* | P1, P3, P5, Record, fact 2 | paper with critic; exact in part | Round 3 |
| World F | quantum bits; three cells share a hidden number | Undo when linked, Counting* | P1, P3, P5, Record, undoing of a free pair, fact 2 | paper with critic | Round 3 |
| Classical bits | two sharp states only | P1, both facts | P3, P5, undoable records, Counting | known | Rounds 3, 4 |
| Real three-state systems | real quantum systems with three distinguishable states | P1, in several clauses | P3, P5, Record, Undo, both facts*; Counting not checked | paper, second reader | Round 4 |
| Idle hidden sign | quantum bits; a pair may carry a sign that no law touches | P3, Counting* | P1, P5, Record, Undo, both facts | paper, one author | Round 4 |
| One-question bits † | real bits, one contact for one question | Record for every question, fact 2 | P1, P3, P5, fact 1 | paper, one author | Round 4 |
| Contacts that do nothing † | real bits | Record, fact 1*, fact 2, Counting* | P1, P3, P5 | paper, one author | Round 4 |
| Round cells without links | three numbers; only mixtures of separate cells | Undo, fact 1 | P1, P3, P5, Record, fact 2, Counting | paper, one author | Round 4 |
| Copying cells | a record is "read and copy" | Undo, fact 1* (formally) | P1, P3, P5, Record, Counting | paper; critic only read it | Round 3 |
| Leaking quantum bits † | each contact disturbs a little | Undo, by any small amount | all else; the states **are** those of quantum bits | paper with critic | Round 3 |
| Smooth cell x⁴+y⁴+z⁴ ≤ 1 | a cell that isn't round | Undo | P1, P3, P5, Record, fact 2*. Counting: **open** for the critic. Fact 1: not examined | paper with critic | Round 3 |

**Reasons for the marked entries**
- *World Y.* Its cell is a disc. Of three lines in a disc two are within 60°, so fact 2 fails. For every unmixed pair the visible statistics are a mixture of two products (critic, 28 December 2026), so fact 1 fails.
- *H, F, R, idle sign.* The flag, number, tag or sign shows only in a special joint reading. Two states that differ in it are never told apart by contacts and single cells, yet they are different. This holds only if that joint reading exists in the world. Without it, H and F are quantum bits and R is real quantum bits.
- *Real three-state systems.* Three real unit vectors with squared overlaps 1/2 exist (determinant (√2−1)/2 > 0). A contact between two such systems makes a linked, fully known pair from separate ones.
- Fact 1 speaks of an undoable record. So it fails formally in H, F, R and for copying cells, which have none. In H, F and R the statistics themselves are strong enough.
- *Smooth cell.* According to its description in Round 3, single-cell readings are enough there, which would give Counting. The critic couldn't check this.

## 2. Hypotheses
Step 1: a blank start for every recorder. Step 2: exactly three numbers. Step 3: single-cell readings are enough. Step 4: n quantum bits. Step 3 is proved in Lean from the results of steps 1 and 2, P1, P3, P5 and Counting.

| Hypothesis | Where it is used | A world that breaks only this one |
|---|---|---|
| P1 as a whole | everywhere | real three-state systems, with the reservation about Counting. None for a single clause |
| "A cell isn't a classical bit" (in P1) | steps 1 to 3 | none possible: fact 2 implies it* |
| P3 | from a certain answer to a product, in every step | **none known**; the idle sign also breaks Counting |
| P5, given results on the other cells | steps 1 and 3 | **none known**; Y also breaks both facts |
| P5 with linked cells left unread | step 1 | **none known**, never examined |
| The record keeps the chances | everywhere | **none known**, never examined |
| The record is perfect | step 1 | **none known** |
| Every sharp question has a record | steps 1 and 2 | **none known**; one-question bits also break fact 2 |
| Undo, free pair | steps 1 to 3 | **none known**. H and R break Counting, copying cells and round cells without links break fact 1. Smooth cell: open |
| Undo, linked cells | steps 1 and 3 | **none known**; F also breaks Counting |
| Fact 1 | step 1 | **world T with 3 or 4 numbers** |
| Fact 2 | step 2: at least three numbers | **real quantum bits** |
| Counting | step 3, at the end | **none known** as a full world; an example with pairs only exists (Round 4) |
| Only groups of cells | step 4 | quantum bits plus other systems; only the statement about those systems fails |
| Order and brackets don't matter; finitely many numbers; limits count as states | throughout | **none known**, never examined |

## 3. Where the evidence is weaker than it looks
1. **Only the two facts are known to be needed**, each by one world, and P1 as a whole with a reservation. For all other assumptions we don't know whether the theorem needs them.
2. Rounds 3 and 4 used H, F and R to show that undoing doesn't follow from the rest. That is right, but all three break Counting too. They don't show that undoing is needed *in this theorem*.
3. World Y breaks P5, but also both facts. It doesn't show that P5 is needed beside them.
4. **No rival world is checked in Lean.** Lean does prove that quantum bits meet all hypotheses together, so the theorem isn't empty.
5. Idle sign, one-question bits, contacts that do nothing and round cells without links rest on one author; for copying cells the critic only read the text.
