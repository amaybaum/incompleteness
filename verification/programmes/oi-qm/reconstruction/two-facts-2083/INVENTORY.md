# Every assumption of the theorem

28 December 2026. Round 5. Read line by line from the Lean definitions; code names are given so that each line can be found there.

**The theorem** (see `ACCOUNT.md`). Common ground, two facts whose statistics experiments can show, and two rules give: single-cell readings are enough for every group, and n cells are n quantum bits. A *cell* is the smallest system. A *sharp* state is a boundary state of a cell; for a cell this is the same as fully known. A *contact* lets two cells act on each other; the second, the *recorder*, may afterwards show an answer about the first. A *blank* start of the recorder is one from which it records nothing. *World T* consists of bits whose sign is replaced by a direction in space; `RIVALS.md` describes it and the other rival worlds. Rounds 1 to 4 are earlier stages of this work.

**Labels, one for each line:** EXP supported by experiment, up to errors; IDEAL idealisation; CONV convention; **WHY** needs a physical reason. The labels are a judgement of the author of this list, confirmed or changed as printed here by the critic, 28 December 2026.
**Last column:** what a hidden world with a one-to-one law on its states would give. "No" means: not by itself. Nothing here is a derivation.

## A. The frame
| Assumption | In plain words | Label and reason | What would refute it | Follows from others? | Hidden world |
|---|---|---|---|---|---|
| `Sys`, `cell`, `comp` | like cells and groups of them | CONV: what the theorem speaks of | – | no | no: likeness is extra |
| `finite` | finitely many numbers fix a state | IDEAL | never testable exactly | no | yes, if it has finitely many states; see note 1 |
| `Ω_convex`, linear `val` | chance may choose the state | CONV: how states and chances are defined | – | no | yes: ignorance of the hidden state mixes |
| `Ω_compact`, `Ω_span`, `Ω_unit` | limits count as states; no superfluous numbers | CONV | – | no | – |
| `prod`, linear in both parts | **preparations that look alike for one cell are alike beside any other cell** | **WHY**: "alike" must hold in every company | a companion that tells them apart | no | no: preparations may differ in hidden parts |
| `Read`, `compl`, `one`, `joint` | yes/no readings; any joint readings may exist | CONV | – | no | – |
| `condR`, `condL` give states | after a result the rest is in a possible state | CONV: such states are counted in | – | no | yes |
| `condR_compl`, `val_joint'` | reading one part doesn't disturb the other; order doesn't matter | EXP: no signals are seen | a signal | no | no: needs a law without influence between the parts |
| `mid`, `Labels` | order and brackets don't matter; only groups of cells | CONV | – | no | yes, if it treats cells alike |

## B. The cell
| Assumption | In plain words | Label and reason | What would refute it | Follows from others? | Hidden world |
|---|---|---|---|---|---|
| `not_segment` | not a classical bit | EXP, through fact 2 | – | **yes, from fact 2**: with only two sharp states two of the three questions coincide, and the error is 1/2. Superfluous for the full theorem | no |
| `yes`, `yes_only`, for every sharp state | it has a question that only it answers with a certain "yes" | IDEAL: certainty, and infinitely many states | certainty can only be approached | no | no: hidden certainty isn't visible certainty |
| `opp_sharp`, `no`, `no_only`, one centre | one opposite state, one common centre | IDEAL: it fixes what a smallest cell is | a third state told apart from both | from the rest if blank starts are given (Round 3, paper; not rechecked by the critic) | no |

## C. Links and contacts
| Assumption | In plain words | Label and reason | What would refute it | Follows from others? | Hidden world |
|---|---|---|---|---|---|
| `Unlinked` | a sharp cell is linked to nothing | **WHY** | only a special joint reading; note 2 | from the conclusion, that single-cell readings are enough (Lean) | **no**: a hidden link may remain |
| `keeps` | the contact keeps the chances of the question, for linked pairs too | IDEAL | repeated reading; errors | no | no |
| `rec_yes`, `rec_no` | perfect record from one start | IDEAL: real gates come close | an error that can't be reduced | no | partly: a one-to-one law can copy onto a ready recorder; readiness is extra |
| "for every sharp state" | all questions can be recorded | IDEAL: from a sample to all | a question without a record | no | no |
| `g` one-to-one | a record of a free pair can be undone | **WHY** | a loss that can't be reduced | from "contacts add no uncertainty", given the rest (Round 3, Lean; not rechecked by the critic) | the whole can be undone, **not** the visible part |
| `ext` one-to-one | the same when the cells are linked to others | **WHY**; stronger than the line above | the same, with linked cells | from undoing, `natural` and the conclusion (Round 3, paper) | no |
| `natural` | given any result on the other cells, the contact acts as on a pair alone | **WHY**: "no influence at a distance", and also "the rest is in an ordinary state" | an effect that depends on a distant result | no | no |
| `Coherent.part` | the same with linked cells left unread | **WHY**; stronger than `natural` | only joint statistics could show it | from `natural`, if single-cell readings are enough | no |
| `Coherent.move` | names of the other cells don't matter | CONV | – | no | yes, if it treats cells alike |

## D. Facts and rules
| Assumption | In plain words | Label and reason | What would refute it | Follows from others? | Hidden world |
|---|---|---|---|---|---|
| `StrongLink` (fact 1) | one contact gives statistics that no mixture of separate cells gives | EXP, **for the statistics only**. That this same contact records perfectly is IDEAL, that it can be undone WHY | no gap above the error in any experiment | no: world T | no. If hidden parts are local and readings are chosen freely, a Bell value above 2 is excluded |
| `ThreeEven` (fact 2) | three sharp questions, each leaving the others at 50:50, error below 1/4 | EXP, if the system is one smallest cell | – | no: real quantum bits | no |
| `Doing` (rule 1) | everything done is made of undoable contacts, changes of single cells and fresh cells | **WHY** (one label with rule 2: note 4) | an effect of another kind that shows what contacts miss | no | suggestive only: the visible contact ignores hidden parts |
| `CountAlike` (rule 2) | states that no single-cell reading ever tells apart are the same | **WHY**: note 3 | a special joint reading | from the conclusion; not the reverse (world T, real quantum bits) | no: hidden differences exist there; leaving them out is our choice |

## E. In place of the two rules
| Assumption | In plain words | Label and reason | What would refute it | Follows from others? | Hidden world |
|---|---|---|---|---|---|
| `NoCovert` ("nothing covert") | a sequence of half turns that does nothing to a free cell does nothing to a linked one. A *half turn* keeps the two certain states of a question and reverses all directions n in which that question shows nothing | **WHY** (critic). With three numbers it gives the conclusion almost at once | a sequence that shows only on linked cells | from the conclusion | no |

## Notes
1. **Tension.** If the hidden states are finitely many and every chance distribution over them can be prepared, the states of a cell form a body with finitely many corners. The theorem's cell is a ball. Such a world can meet the assumptions only approximately.
2. If a cell gives a certain answer, single-cell readings already show no link. `Unlinked` adds one thing: nothing *hidden* remains. This is close to rule 2 but not the same. Flagged pairs, hidden triples and overwritten tags meet `Unlinked` and break the two rules. **No known world breaks `Unlinked` and meets the two rules** (critic).
3. That states alike in *every* test count as the same is a harmless convention. Rule 2 says more: **no joint reading shows what contacts and single cells miss.** That is a claim about the world. If the theorem is read as speaking only of what single cells show after contacts, the rule becomes a convention. The result then says less: nothing about other joint readings.
4. In Lean rule 1 isn't a separate hypothesis but part of the definition used in rule 2. If a world has contacts that can't be undone, rule 2 asks more.
5. A contact is any law that fits the definition, whether or not somebody can build it.
6. **Fact 1 and Bell experiments.** Fact 1 is logically weaker: a Bell value above 2 implies it, but not the reverse, as for some *mixed* linked quantum pairs. For a perfect contact on sharp cells in quantum theory the pair is fully known, and every linked, fully known pair can exceed 2. So the difference matters for real, noisy experiments.

## What is proved about the list
- Quantum bits meet all these assumptions together (Lean). So the theorem isn't empty.
- With three numbers per cell and blank starts, the two rules give that single-cell readings are enough for every group (Lean). An earlier paper proof of this step used the theory of continuous groups; the Lean proof doesn't.
- The whole theorem, for the two rules and also for "nothing covert" in their place, is proved in Lean.
- Which assumptions are needed is known only for the two facts and, with a reservation, for exact questions as a whole.

**Core needing a physical reason:** alike in every company; a sharp cell is unlinked; undoing, free and linked; a contact acts on a linked pair as on a pair alone; the two rules. A hidden one-to-one law gives none of them by itself.
