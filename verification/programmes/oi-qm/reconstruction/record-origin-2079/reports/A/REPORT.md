# Report A: can the observer really undo a record?
**Short answer.** e can't be had from what an observer needs: a world with working observers has everything else in principle 2 and no undoing. e shrinks to one statement: "no difference between two states of the pair fades when the contact is repeated". That is still e in other words. The inverse itself needs no assumption. f follows from e under either of two premises, and not without. An observer who keeps the answer can't have undone the record.

## Results (proofs in PROOFS.md)
| | Statement, with hypotheses | Proposed label | Checked by |
|---|---|---|---|
| T1 | Any contact, repeated for ever: a limit P=P² exists, the contact is one-to-one on the survivors P(Ω), its inverse there is a limit of repetitions. g onto ⇔ nothing fades. Survivors contain all products only if nothing was lost (when nothing is hidden) | Theorem; "nothing fades" is a **reformulation** of e | paper; "nothing fades ⇒ onto" in Lean, even for non-linear laws |
| T2 | Measure-and-note world: cell of ANY strictly convex centrally symmetric shape, dimension ≥2, unlinked pairs. 1, 2a–d, 3, 5 hold, e fails | **counterexample** | paper, exact example x⁴+y⁴≤1 |
| T3 | Undo test. Hypotheses: 1, 3, nothing hidden in the pair, ONE procedure after which e_a, e_b say yes for a finite spanning list of sharp starts. Then g is onto and exactly undone | reformulation of e, but a finite test from inside | Lean, in the frame |
| T4 | g onto ⇒ g^{-1} is within 2π/N of g^{n−1}, n ≤ N^⌈d/2⌉, d = parameters of the pair. With "limits of laws are laws" the inverse is a law | second half of e **derived** | paper |
| T5a | e + principle 5 (one direction) + local readings of R fix states of pair+R ⇒ f | derived, but see circularity | paper |
| T5b | e + "nothing covert" for pairs and limits of repetitions ⇒ f; hidden numbers allowed | f from a **weaker, plain assumption** | paper |
| T5c | World with a–e, 1, 3, exact quantum pairs, a number that only three cells together show; the contact erases it: f fails | **counterexample** | paper |
| T6 | If every sharp cell comes back, no other system knows anything about it (principle 1 only). With failure ≤ε, round cells: difference ≤8√ε for an outside system of any size | theorem | exact part in Lean; bound on paper; order √ε shown right by exact example |
| T7 | An undoable contact isn't a chance mixture of different laws | theorem | paper |

**UNEXPECTED.**
1. In T2 the survivors of the contact are exactly two classical bits with a one-to-one record. The full world has d without e; its survivors have e without d (and lose principle 1). So "a world of survivors" gives e for free but may lose the quantum side. It doesn't meet the frame in general.
2. T6 needs neither principle 3 nor nothing-hidden. For any cell body the exact exception is the classical part: the finest splitting into a direct sum. A classical bit can be copied and restored.
3. e can only be tested on records nobody remembers.

**The three kinds of law.** Reversible: e holds on paper, and T4 makes it achievable if the same recorder returns and no trace is left outside. Irreversible: e holds only for contacts where nothing fades; otherwise only for survivors. Random: e says this contact has no chance in it (T7).
**Copying into a large environment** (expected strongest counterexample) works, and T6 covers every size: the lasting copy, not the size, forbids undoing.

## Observer test
T2: she reads the recorder, copies the answer to fresh recorders, predicts later answers to the same question with certainty, and goes on with fresh cells. T5c: as in ordinary quantum theory; the erased number shows only in joint readings of three cells.

## Attack on my own results
- T3 and T5a use "nothing hidden". Round 2 derived that from principle 2, so using it to explain e or f is **circular** unless it is assumed separately. T3 is false without it (world given). T5b avoids it.
- T5b's premise is stronger than principle 4 of the frame (half turns of one cell). I haven't shown that principle 4 as it stands gives f. T5c breaks the premise by design.
- T2: principles 4 and 6 are stated through inverse contacts, so they can't be tested literally there. For balls with free turns they hold in the natural reading. That irreversible contacts allow round cells of every dimension was known from round 2 (result table); the survivors and the d/e exchange are the addition.
- T4 needs "limits of laws are laws" for exactness, and the count is astronomically large for a generic pair. For the usual flip contact it is one repetition.
- The five tests for "nothing fades": 1 yes; 2 testable, but no reason from being inside; 3 **fails** (equivalent to e); 4 yes; 5 yes (T2). So e is **open** as a physical derivation, and T2 shows that no reason valid in the measure-and-note world can supply it.

## Failed routes
Survivors as a new world meeting the frame: refuted by copying trits (no product survives) and by T2. Testing undoing start by start: empty, since one can prepare anew.

## From memory already published (not looked up)
Limit projection of repeated maps and one-to-one action on its image (Jacobs–de Leeuw–Glicksberg; peripheral part of quantum channels); recurrence; "no information without disturbance" for general theories with the direct-sum exception (Barrett; Chiribella–D'Ariano–Perinotti; others); quantum information–disturbance bounds. T1, T4, T6 are applications to this frame, not new mathematics.

## Lean (und.lean, nofade.lean; axioms propext, Classical.choice, Quot.sound)
`no_lasting_copy` (T6 exact, for a, b, c independent; the direct-sum exception and error bound are not covered), `undo_test` (T3), `back_by_questions`, `undo_from_starts`; `onto_of_nothing_fades` (one direction of T1(iii), with a uniform constant). The rest of T1, and T2, T4, T5, T7, aren't in Lean.

## Most valuable next step
Find a plain principle that fails in the measure-and-note world, e.g. "a difference that leaves no trace anywhere can't disappear", and check whether it says more than e (for a pair with nothing outside it is just "nothing fades", so it must get its content from larger systems). Second: does principle 4 as it stands, with states that no reading separates counted as equal, already give f?
