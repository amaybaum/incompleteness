# Rival worlds: which assumption excludes which world

28 December 2026. No new world was looked for; all worlds come from earlier rounds.

**The theorem** (see `ACCOUNT.md`). Common ground, two facts and two rules give: readings of single cells are enough for every group, and n cells are n quantum bits. The names below are used in all texts of this round.
- **Cell, sharp, recorder.** A *cell* is the smallest system. A *sharp* state is a boundary state of a cell; for a cell this is the same as fully known. A *contact* lets a cell and a second cell, the *recorder*, act on each other.
- **Exact questions:** every sharp state has its own yes/no question and one opposite state, and a cell isn't a classical bit.
- **Unlinked:** a sharp cell is linked to nothing.
- **Pair acts as pair:** a contact acts on a linked pair as on a pair alone.
- **Records:** every sharp question has a contact that keeps its chances and records it perfectly from at least one start. **Undoing:** this contact can be undone, also when the cells are linked.
- **Fact 1:** one such contact gives statistics that no mixture of separate cells gives. **Fact 2:** three sharp questions, each leaving the other two near 50:50 (error below 1/4).
- **Two rules**, together: everything done is made of undoable contacts, changes of single cells and fresh cells; states that no reading of single cells ever tells apart, whatever is done first, are the same.

**Marks.** No mark: proved on paper in an earlier round. Rounds 1 to 4 are earlier stages of this work. *: from this round, confirmed by the critic unless something else is said. The *Bell value* measures the strength of links: at most 2 for separate cells, at most 2√2 in quantum theory.
**"Contact" has two meanings.** † marks worlds with a *limited* list of contacts, those somebody can build there. The computer proof (Lean) counts every law that fits the definition. In that sense † worlds aren't counterexamples: they have all contacts of real or ordinary quantum bits.

## 1. Worlds
| World | What it is | Breaks | Still satisfies | How checked | Source |
|---|---|---|---|---|---|
| Real quantum bits | quantum bits with real numbers only | **fact 2 only** | all else; Bell value 2√2 | paper with critics | Rounds 4, 5 |
| World T, 3 numbers per cell | bits whose sign is replaced by a direction in space; pairs hide a direction | **fact 1 only** | all else | paper with critics; exact computation for 3 cells | Rounds 3, 4, 5 |
| World T, 4 numbers | the same with more directions | **fact 1 only*** | all else | paper with critics; exact for pairs | Rounds 4, 5 |
| World T, 2 numbers | the same in a plane | both facts | all else | paper with critics | Rounds 3, 4 |
| Partly readable bits | quantum bits of which only two of three directions can be read | pair acts as pair, fact 1*, fact 2* | exact questions, unlinked, records, undoing | paper; the failure of "pair acts as pair" exact | Rounds 3, 4 |
| Overwritten tags | real quantum bits with a tag that contacts overwrite | undoing, fact 2*, two rules* | exact questions, unlinked, pair acts as pair, records | paper with critic; exact in part | Round 3 |
| Flagged pairs | quantum bits whose linked pairs may carry a flag that contacts clear | undoing, two rules* | exact questions, unlinked, pair acts as pair, records, fact 2 | paper with critic; exact in part | Round 3 |
| Hidden triples | quantum bits; three cells share a hidden number | undoing when linked, two rules* | exact questions, unlinked, pair acts as pair, records, undoing of a free pair, fact 2 | paper with critic | Round 3 |
| Classical bits | two sharp states only | exact questions, both facts | unlinked, pair acts as pair, undoable records, two rules | known | Rounds 3, 4 |
| Real three-state systems | real quantum systems with three distinguishable states | exact questions, in several clauses | unlinked, pair acts as pair, records, undoing, both facts*; two rules not checked | paper, second reader | Round 4 |
| Idle sign | quantum bits; a pair may carry a sign that no law touches | unlinked, two rules* | exact questions, pair acts as pair, records, undoing, both facts | paper, one author | Round 4 |
| One-question bits † | real bits, one contact for one question | records for every question, fact 2 | exact questions, unlinked, pair acts as pair, fact 1 | paper, one author | Round 4 |
| Contacts that do nothing † | real bits | records, fact 1*, fact 2, two rules* | exact questions, unlinked, pair acts as pair | paper, one author | Round 4 |
| Round cells without links | three numbers; only mixtures of separate cells | undoing, fact 1 | exact questions, unlinked, pair acts as pair, records, fact 2, two rules | paper, one author | Round 4 |
| Copying cells | a record is "read and copy" | undoing, fact 1* (formally) | exact questions, unlinked, pair acts as pair, records, two rules | paper; critic only read it | Round 3 |
| Leaking quantum bits † | each contact disturbs a little | undoing, by any small amount | all else; the states **are** those of quantum bits | paper with critic | Round 3 |
| Smooth cell x⁴+y⁴+z⁴ ≤ 1 | a cell that isn't round | undoing | exact questions, unlinked, pair acts as pair, records, fact 2*. Two rules: **open**, the critic couldn't check them. Fact 1: not examined | paper with critic | Round 3 |

**Reasons for the marked entries**
- *Partly readable bits.* Their cell is a disc. Of three lines in a disc two are within 60°, so fact 2 fails. For every unmixed pair the visible statistics are a mixture of two products (critic, 28 December 2026), so fact 1 fails.
- *Flagged pairs, hidden triples, overwritten tags, idle sign.* The flag, number, tag or sign shows only in a special joint reading. Two states that differ in it are never told apart by contacts and single cells, yet they are different. This holds only if that joint reading exists in the world. Without it, flagged pairs and hidden triples are quantum bits, and overwritten tags are real quantum bits.
- *Real three-state systems.* Three real unit vectors with squared overlaps 1/2 exist (determinant (√2−1)/2 > 0). A contact between two such systems makes a linked, fully known pair from separate ones.
- Fact 1 speaks of an undoable record. So it fails formally for flagged pairs, hidden triples, overwritten tags and copying cells, which have none. In the first three the statistics themselves are strong enough.
- *Smooth cell.* According to its earlier description, single-cell readings are enough there, which would give the two rules. The critic couldn't check this.

## 2. Hypotheses
Step 1: every question has a record with a blank start, one from which nothing is recorded. Step 2: exactly three numbers. Step 3: single-cell readings are enough. Step 4: n quantum bits. All steps are proved in Lean.

| Hypothesis | Where it is used | A world that breaks only this one |
|---|---|---|
| Exact questions as a whole | everywhere | real three-state systems, with the reservation about the two rules. None for a single clause |
| "A cell isn't a classical bit" (in exact questions) | steps 1 to 3 | none possible: fact 2 implies it* |
| Unlinked | from a certain answer to a product, in every step | **none known**; the idle sign also breaks the rules |
| Pair acts as pair, given results on the other cells | steps 1 and 3 | **none known**; partly readable bits also break both facts |
| The same with linked cells left unread | step 1 | **none known**, never examined |
| The record keeps the chances | everywhere | **none known**, never examined |
| The record is perfect | step 1 | **none known** |
| Every sharp question has a record | steps 1 and 2 | **none known**; one-question bits also break fact 2 |
| Undoing, free pair | steps 1 to 3 | **none known**. Flagged pairs and overwritten tags break the rules, copying cells and round cells without links break fact 1. Smooth cell: open |
| Undoing, linked cells | steps 1 and 3 | **none known**; hidden triples also break the rules |
| Fact 1 | step 1 | **world T with 3 or 4 numbers** |
| Fact 2 | step 2: at least three numbers | **real quantum bits** |
| Two rules | step 3, at the end | **none known** as a full world; an example with pairs only exists (section 6 of `ROBUSTNESS.md`) |
| Only groups of cells | step 4 | quantum bits plus other systems; only the statement about those systems fails |
| Order and brackets don't matter; finitely many numbers; limits count as states | throughout | **none known**, never examined |

## 3. Where the evidence is weaker than it looks
1. **Only the two facts are known to be needed**, each by one world, and exact questions as a whole with a reservation. For all other assumptions we don't know whether the theorem needs them.
2. Earlier rounds used flagged pairs, hidden triples and overwritten tags to show that undoing doesn't follow from the rest. That is right, but all three break the rules too. They don't show that undoing is needed *in this theorem*.
3. Partly readable bits break "pair acts as pair", but also both facts. They don't show that it is needed beside them.
4. **No rival world is checked in Lean.** Lean does prove that quantum bits meet all hypotheses together, so the theorem isn't empty.
5. Idle sign, one-question bits, contacts that do nothing and round cells without links rest on one author; for copying cells the critic only read the text.
