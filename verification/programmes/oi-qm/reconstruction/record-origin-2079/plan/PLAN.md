# Round 3: why can a record be undone, and why can a recorder stay blank?

**Plan for approval, 28 December 2026.** Nothing in it has been started. It builds on Round 2 (#2077, draft pull request #2078, commit `0b8522989`).

## 1. The question

Principle 2 of the Lean theorem says that every sharp question of a cell can be recorded in a second cell of the same kind. It contains six separate requirements:

| | Requirement | What Rounds 1 and 2 already show |
|---|---|---|
| a | There is a recording contact for **every** sharp question | Finitely many questions in general position are enough for a round cell (result 39). Three perpendicular ones aren't: toy bits pass (result 47) |
| b | The contact keeps the statistics of that question | No separate result so far |
| c | One sharp starting state of the recorder gives a perfect record | No separate result so far |
| d | Another sharp starting state gives **no** record | Doesn't follow from the rest: there is a counterexample with real quantum bits |
| e | The contact can be undone | Doesn't follow from the rest: without it, round cells of every dimension are possible |
| f | It can be undone also when the cells are linked to others | Assumed since a critic found the gap. Whether it follows is open |

**Main question.** Does being an observer inside the world explain a to f, or weaker conditions from which they follow?

**Two remarks that shape the plan.** They come from reading the existing proof, and critics will check them first.

1. **A classical bit meets every one of these requirements except d.** Take a one-to-one world of classical bits. The record is perfect and can be undone. But both sharp starting states of the recorder make a record, so none stays blank. Such a world can contain observers. So d can't follow from facts about inside observers that also hold there. It needs something more, perhaps principle 1, which excludes the classical bit. Round 3 must name it.
2. **A mixed recorder stays blank by itself.** If the recorder starts in the even mixture, then b and e with principles 1 and 3 already imply that it shows no difference afterwards. But by c this also blurs the cell. A **sharp** blank recorder leaves the cell sharp, and that is the real content of d.

## 2. Five investigations

Every investigator may use the frame of the Lean theorem without principle 2, and the published results of Rounds 1 and 2. Extra assumptions are listed for each investigation. Nobody may assume quantum theory, complex numbers or a one-to-one world without saying so.

### A. Can the observer really undo a record?

- **Keep three things apart:** the world's law runs backwards; the contact has an inverse on paper; an observer inside can carry the inverse out.
- **Extra assumptions allowed:** reversible, irreversible or random laws, each treated separately.
- **Targets:**
  - **A1.** If a contact can be repeated for ever and some distinction survives, the contact acts reversibly on what survives. This would extend result 30 to pairs that joint readings of single cells don't fix.
  - **A2.** If a contact has an inverse, repeating the same contact comes as close to the inverse as desired. Then the observer needs no separate undoing device. Give the number of repetitions, and say when the recorder must be isolated.
  - **A3.** Requirement f follows from e and principle 5 if nothing is hidden. If something is hidden, find a world where f fails.
  - **A4.** What the observer loses: if a lasting copy exists elsewhere, the original can't be restored. State this for general cells.
- **Strongest expected counterexample:** ordinary copying into a large environment. Records are perfect and last, everyone can observe and predict, and nobody can undo them.

### B. Why should a sharp recorder stay blank?

- **Extra assumptions allowed, one at a time:** symmetry of the cell, a conserved quantity, a limit on what can be known, or a way of building recorders.
- **Targets:**
  - **B1.** Turn remark 1 into a theorem: no condition that a classical one-to-one world meets can give d for like cells by itself.
  - **B2.** For a round cell with an odd number of parameters: if the effect of the two answers on the recorder differs by a pure rotation, a sharp blank state exists, because such a rotation has an axis. The proof mustn't take roundness from d.
  - **B3.** Find one condition with a physical meaning that gives d, or show that each of the four candidates fails.
- **Strongest expected counterexamples:** a recorder on which the two answers differ by reversing every direction; real quantum bits, where a rotation can do exactly this; classical bits.

### C. How much of principle 2 is needed?

- **Extra assumptions allowed:** the other five principles.
- **Targets:**
  - **C1.** A complete table for a to f: follows from the others, independent (with a world that shows it), or open.
  - **C2.** The smallest family of contacts that is enough: two, three or finitely many questions, without assuming a round cell.
  - **C3.** One contact plus free turning of cells gives all others. Is that a gain, or only a different price?
  - **C4.** If time allows: are almost perfect records enough? An observer can never test exact ones.
- **Strongest expected counterexample:** toy bits, which pass with three perpendicular questions.

### D. Worlds with working observers that break principle 2

- **Targets:** for each of a to f, one explicit world that breaks it and keeps as many other principles as possible.
- **Every world must pass an observer test:** it allows measurement, memory, prediction and continued observation. A world that fails is reported but doesn't count.
- **Starting list:** copying without undoing; classical bits; real quantum bits without a blank state; toy bits; a world where undoing works alone but not when linked.
- **Task against the plan's own hopes:** try to break every positive result from A, B and C.

### E. What else in the framework is already quantum?

- **Audit:** every entry of the Lean frame and principles 1, 3, 4, 5 and 6. Special attention goes to sharp states with exactly one opposite, fresh cells, independent preparation, states given a result elsewhere, regrouping and halving.
- **Targets:**
  - **E1.** For each entry: a world without it, and what it excludes.
  - **E2.** The richest non-quantum world that meets everything except principle 2.
  - **E3.** An answer to your last question: if principle 2 were explained, would an equally large obstacle remain?
- **My expectation, written before the start:** yes. Principle 1 asks for unlimited exact questions, which no hidden world with finitely many states per cell can supply under the conditions of result 48. Principle 6 fixes an odd number of parameters, and nothing about observers has explained that so far.
- **Afterwards:** a literature comparison for all investigations. The others don't see it until their first attempts are fixed.

## 3. When does something count as a physical explanation?

A result counts as a **physical derivation** only if it passes all five tests:

1. **Plain statement.** The condition can be stated without the mathematics of the conclusion: no symmetries of the state space, no quantum words.
2. **Independent reason.** It is something an inside observer can test, or something that follows from being part of the world.
3. **Not a copy.** It isn't equivalent to the requirement it explains, given the rest. If it is, the result is called a **reformulation**.
4. **Not circular.** Its proof uses nothing that was itself derived from principle 2.
5. **It can fail.** An explicit world shows what happens without it. For requirement d, the proof must also say where the classical bit drops out.

Everything else is labelled **weaker assumption**, **reformulation**, **counterexample** or **open**. Critics give the label, not the author.

## 4. Method, people and cost

| Phase | Minutes | Work |
|---|---|---|
| Fix the tasks | 0–7 | Tasks, expectations and tests are fixed by checksum. The two critics check remarks 1 and 2 |
| Breadth | 7–25 | Five investigators work separately and in parallel, each with an own first attempt |
| **Checkpoint 1** | 25 | At most three questions go on. The rest are recorded as they stand |
| Depth | 25–55 | Proofs and counterexamples; D attacks each positive result; literature. As places become free, the critics write their own proofs before they see the authors' |
| **Checkpoint 2** | 55 | Only results that have survived a critic go to Lean, three at most |
| Lean and criticism | 55–75 | Short Lean proofs; the critics give labels and verdicts |
| **Checkpoint 3** | 75 | No new results after this point |
| Report | 75–90 | Final reader, corrections, publication on the draft pull request |

| Resource | Limit | Basis |
|---|---|---|
| Time | 90 minutes | Same as Round 2, which used about 52 |
| Processor time | 600 seconds, Lean included | Same as Round 2, which used about 293 |
| Participants | 9, at most 5 at once | Coordinator, five investigators (A to E), two critics, one final reader |
| GitHub | One issue, one branch, one draft pull request, ordinary automatic checks | Same as Round 2 |

**Lean.** The best candidates are B1, B2, A3 and the logical part of C1. They can build on the existing files. A large formalisation isn't included. The full Lean proof of Round 2 also came after that round's 90 minutes. If a result deserves it, I'll propose it separately.

**Stop early** if remark 1 or 2 is wrong, if a checksum or independence rule is broken, or if nothing survives checkpoint 1. In each case you get a short report.

**Independence.** Nothing from #2061, #2064, #2067 or #2076, their findings or unpublished material is read or used. When earlier project records are searched, these are excluded. The Lean proof and all evidence in #2078 stay as they are.

## 5. What this adds to Round 2

Round 2 showed **what follows** from the six principles. Round 3 asks **why the second one should hold**. The possible outcomes, all useful:

| Outcome | Meaning |
|---|---|
| Undoing and the blank state are both explained | Principles 1 to 3 rest much more on the observer. A large step, and the least likely one |
| Undoing is partly explained, the blank state isn't | The open question shrinks to one precise fact. This is what I expect |
| Neither is explained, with proofs | We know that being inside isn't enough, and which physical fact must be added |
| Another assumption turns out to be just as strong | Work moves there, and principle 2 is no longer the only target |

In every case you get the table for a to f, the list of worlds and the audit of the framework.

**Not part of this round:** merging, manuscript changes, adopting a premise, new infrastructure, or a claim that observational incompleteness implies quantum theory.
