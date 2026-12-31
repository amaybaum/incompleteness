# Round 3: does being an observer inside the world explain records?

## The answer
**No, not by itself.** Round 2 assumed that records can be undone and that a recorder can stay blank (principle 2). We found worlds whose observers measure, remember, predict and use fresh cells, but in which one of these two fails. So no argument that uses only "there are observers inside" can give principle 2.

Three things did become clearer.

1. **The blank recorder follows from exact questions and the rest of principle 2, if joint readings reveal everything** (Lean). This isn't a saving: the new assumption is stronger than the one it replaces.
2. **Three conditions are enough** for the states and one-cell probabilities of any number of quantum bits (Lean):
   - exact yes/no questions;
   - joint readings of single cells that reveal everything;
   - for each such question, a contact that keeps its statistics, records it perfectly and can be undone, also when the cells are linked.

   Each condition is a bundle. The frame adds that the world is made only of like cells, that these can be listed in any order, and that a contact acts on a linked pair as on a pair alone (principle 5).
3. **Undoing can be stated without mentioning undoing**: a recording contact never turns a fully known state into a mixture. This must also hold beside one further cell and in the limit of many repetitions. Given the other conditions, the two are equivalent (Lean). It is a plainer form of the same condition, not an explanation of it.

What remains unexplained: why an inside observer's contacts should add no uncertainty, although real recording devices usually leak into their surroundings, and why joint readings of single cells should reveal everything.

No statement in this round passed the five tests for a physical derivation. Both critics agree on this.

## Words
- A *cell* is the smallest system. All cells are alike.
- A *mixture* is a state in which chance decides between two different states. A state that isn't a mixture is *fully known*.
- A *sharp* state lies on the boundary of a cell's set of states: some yes/no question about it has a certain answer. The questions that belong to sharp states are the *sharp questions*. A *half turn* about such a question keeps its two certain states and reverses everything at right angles.
- A *contact* lets a cell and a second cell, the *recorder*, act on each other. It makes a *record* if the recorder afterwards shows the answer. A *helper* is a third cell that takes part.
- Two cells are *linked* if their joint state isn't just one state for each.
- *Joint readings reveal everything* if two different states of a group of cells always differ in some comparison of single-cell answers.
- *Real quantum bits* are quantum bits described with real instead of complex numbers.
- The *Bell value* measures the strength of links: at most 2 without links, at most 2.83 in quantum theory.
- *Lean* marks a proof checked by a computer program; *paper* marks a written proof.

**The six principles of Round 2.** 1: every sharp state has an exact yes/no question of its own, with one opposite state. 2: each such question can be recorded (a to f below). 3: a sharp cell is linked to nothing. 4: a sequence of half turns that does nothing to a free cell does nothing to a linked one. 5: a contact acts on a linked pair as on a pair alone. 6: some half turn of a cell is one step done twice.

## The six requirements in principle 2

| | Requirement | Where it stands now |
|---|---|---|
| a | A contact for every sharp question | Assumed. One recordable question fixes the shape of a cell under extra conditions (paper), but this doesn't give the theorem for many cells |
| b | The contact keeps the statistics | Assumed. Without it, exchanging the two cells passes a, c, e and f |
| c | One sharp start gives a perfect record | Assumed. Without it, doing nothing passes the rest |
| d | Another sharp start gives no record | **Follows** if joint readings reveal everything (Lean). It doesn't follow from principles 1, 3, 5 and a, b, c, e, f: world T |
| e | The contact can be undone | Assumed, or replaced by "adds no uncertainty" as defined in point 3. It doesn't follow from principles 1, 3, 5 and a to d: world E |
| f | It can also be undone when the cells are linked to others | Follows from e and principle 5 if joint readings reveal everything (paper). Otherwise it can fail: world F |

## Worlds that show the limits
All are paper constructions; parts of them were checked by exact computation. None is a proposal about nature.

| World | What fails | What holds | Checked by |
|---|---|---|---|
| **T**: bits in which the hidden sign plus or minus is replaced by a direction in a space of 2 or more dimensions; any number of cells | d only, among a to f. Joint readings don't reveal everything | principles 1, 3, 5; a, b, c, e, f; working observers | K2 |
| **E**: records made by reading and copying | e, and so f | principles 1, 3, 5; a to d; working observers | K2 checked a close relative; E itself only read |
| **Leaking quantum bits**: a tiny random disturbance in each contact | e, and so f. For every finite number of tests there is a leak too small to notice | the rest; working observers | K2 |
| **F**: a hidden number shared by three cells | f only, among a to f; also principle 4. Joint readings don't reveal everything | a to e for the isolated pair; principles 1, 3, 5 | K2 |
| **H**: quantum bits whose linked pairs may carry a hidden flag that a contact clears | e, and so f, although contacts add no uncertainty. Joint readings don't reveal everything | principles 1, 3, 5; a to d; working observers. The flags must be there from the start: no contact makes them, and what observers can build there is ordinary quantum theory | K2 |
| **R**: real quantum bits on which each contact leaves a tag that the next contact overwrites | e, and so f, although contacts add no uncertainty. Joint readings don't reveal everything | principles 1, 3, 5; a to d; every state is made from products by the laws. Readings of single cells never show the tags, so an observer there who has no special joint reading finds ordinary real quantum theory | K2 |
| **Smooth but not round cell**, with all links that don't carry signals | e and f; its Bell value is 3.36 | principles 1, 3, 5; a to d | K1 |
| **Classical bits** | principle 1, because a cell with only two fully known states is excluded there; d | undoable records; joint readings reveal everything | known |
| **Real quantum bits** | joint readings don't reveal everything | the other two of the three conditions, and d | known |

In the row on leaking bits, "fails" refers to the contacts available in that world. The Lean frame counts every symmetry of a pair's states as a contact. In that sense this world isn't a counterexample; T, E, F, H and R are. The contacts of the smooth cell can't be undone, so they aren't contacts in the Lean sense either.

The last three rows show that none of the three conditions in point 2 follows from the other two. For classical bits this needs the clause "a cell isn't a classical bit" to be taken out of the first condition.

Principles 4 and 6 are worded in Lean through the blank start, so they can't be tested in world T. We don't claim that d is independent of them.

## What a blank recorder and undoing depend on
- **Where the distinction goes.** A recorder that starts unknown takes a distinction away from the cell. If the distinction can be found by comparing single cells, the contact itself has a blank start. If it can only be found in pairs, one helper gives a blank recorder, under some further conditions (paper, checked by K1; for states made from products). If it is hidden deeper, as in world T, no law built from contacts and turns that returns its helpers unchanged gives one.
- **A helper that isn't returned proves nothing.** If a helper may stay linked to the recorder, the recorder can look blank although the record is only blurred, not absent.
- **A contact that looks the same from both sides** also gives a blank start (Lean file in `coordinator/`). It is an extra assumption: nothing about an inside observer requires it.
- **A lasting copy forbids undoing**, if a cell isn't a classical bit and the copy stays outside the two cells. Lean covers the exact case for three independent states. The case of a single question and a bound for small leaks are on paper.
- **Undoing needs links**, if a cell meets principles 1 and 3: a perfect record that can be undone then needs links between cells (paper). Classical bits don't meet principle 1.

## How much else is assumed
- **Most of principle 1 follows from the rest** (paper, checked by K1). Suppose a cell has more than one state, each boundary state has one exact question, all of principle 2 holds for each of them, principles 3 and 5 hold, and cells can be exchanged. These already make the cell round. That "no" has a single state, that there is a common centre and that a cell isn't a classical bit are then conclusions. The last step, from half turns to a round cell, is known mathematics.
- **Principles 3 and 4 follow** from exact questions if joint readings reveal everything (Lean). Principle 6 and the three numbers that describe a quantum bit are conclusions of the three-condition theorem (Lean).
- **Would another large obstacle remain if principle 2 were explained?** Yes. Every boundary state must have an exact question, and either joint readings must reveal everything or principles 4 and 6 are needed. An investigator's first wording, that no equally large obstacle remains, was rejected by a critic.

## Labels
| Result | Label | Status |
|---|---|---|
| Blank start from joint readings | one assumption traded for another, stronger one; not a derivation | Lean |
| Three conditions give n quantum bits | sufficient conditions, not a derivation. The list is shorter than Round 2's, not weaker: the three conditions imply the six principles (Lean). Whether the six imply that joint readings reveal everything for every system isn't shown | Lean |
| "Adds no uncertainty" gives undoing | weaker by itself; reformulation once the other conditions are granted | Lean; paper proof also reviewed |
| Blank start from "nothing hidden beyond pairs", with a helper | weaker assumption. It can't replace the second condition, since real quantum bits meet it | paper |
| Principle 2 weakened to questions near one direction still gives round cells | weaker assumption for a single contact; equivalent once repetition and limits are allowed | paper |
| Principle 1 shortened | weaker assumption | paper |
| Contacts whose effect never fades under repetition; a test that finds the undoing law; "no recorder works from every start" | reformulations | paper, Lean in part |
| The worlds in the table | counterexamples | paper and exact computation |

## Can the assumption about joint readings be weakened?
- **"Every state is made from separate cells by the laws" isn't enough** to turn "adds no uncertainty" into undoing: world R. That world has two numbers per cell. For cells with three numbers, like quantum bits, the question is open.
- **"A law, or a limit of laws, that gives back every product of sharp cells does nothing at all" is enough** for this step, together with principles 1, 3 and 5 and a contact that keeps the statistics, records perfectly and adds no uncertainty (paper, checked by K2). A product is a joint state with one separate state for each cell. It is weaker than the assumption about joint readings. But the one case of it that the proof uses is undoing itself, and it doesn't lead to quantum bits by itself.
- **Could an observer inside notice?** In world R the observer can't notice that undoing fails, except with a special joint reading. In real quantum theory an observer can notice that single-cell readings miss something. So "leave out what nobody inside can notice" isn't a reason for assuming that joint readings reveal everything.

## Questions left open
1. For cells with three numbers: if every state is made from separate cells by the laws, does "adds no uncertainty" give undoing?
2. If parts that nobody inside can ever notice are left out, does it give undoing in general?
3. Is there a plain reason, from the position of an observer inside, for contacts that add no uncertainty? World E and the leaking bits show that it would have to exclude ordinary copying and leaking.
4. Which plain fact, with a reason from the position of an observer inside, excludes world T, in which every record works from every sharp start?

## Limits and resources
- A checked proof doesn't show that its conditions hold in nature.
- The literature search used 20 general searches. No specialist has checked novelty.
- The Lean statements describe systems with finitely many numbers and a world made only of like cells.
- Used: about 40 of the approved 90 minutes; 485 of the approved 600 seconds of processor time, almost all for Lean; nine participants (coordinator, five investigators, two critics, one final reader), at most five at once. The coordinator regrouped the processor time within the total to 480 seconds for Lean and 120 for the rest.
- Nothing from #2061, #2064, #2067 or #2076 was used. Round 2's evidence (#2078) is unchanged. No premise is adopted, and nothing is proposed for merging.
