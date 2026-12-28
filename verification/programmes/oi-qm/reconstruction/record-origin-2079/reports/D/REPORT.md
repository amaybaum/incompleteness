# D: worlds with working observers that break principle 2
Proofs in PROOFS.md, exact checks in check.py, check2.py, quat.py, triple.py, Lean in Helper.lean. "Fails" always refers to the contacts AVAILABLE in the world. Caution: the Lean frame has no list of available laws. There every symmetry of the pair body with a linked version is a contact. So real bits (CNOT is a symmetry) and Q_eps don't break principle 2 in the Lean sense; T_D's laws were checked only as a list; E and F do break it there (P2, P5).

## 1. The worlds (+ met, - not met, 0 empty)
| World | a | b | c | d | e | f | 1 | 3 | 4 | 5 | 6 | Observers |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| **A** quantum bits, contacts only for one axis (CZ, turns about z) | - | + | + | + | + | + | + | + | + | + | + | yes, records of one question |
| A' the same, contacts for three axes only | - | + | + | + | + | + | + | + | + | + | + | yes |
| **B** ball cells (D odd), no links, only turns and exchange of two cells ("handing over") | + | - | + | - | + | + | + | + | + | + | + | yes: the answer moves into the memory, the cell is then in the known start state |
| **C** quantum bits, one axis, recorder turned by 120 degrees | - | + | - | + | + | + | + | + | + | + | + | yes: one recorder is right with 0.933, three with 0.996 |
| **T_3** three vectors, two cells | + | + | + | - | + | 0 | + | + | + | 0 | + | weak: one recorder per cell |
| **R** real bits, pair laws of determinant 1 | + | + | + | - (two cells) | + | + | + | + | + | + | - | yes |
| Classical bits, one-to-one | + | + | + | - | + | + | - | + | 0 | + | 0 | yes |
| **E** ball cells (D odd), no links, copying | + | + | + | + | - | - | + | + | + | + | + | yes, lasting records |
| **Q_eps** quantum bits, contact dephases with chance eps | + | + | + | + | - | - | + | + | + | + | + | yes |
| **F** quantum pairs, one extra number from three cells on | + | + | + | + | + | - | + | + | - (+ if only three cells exist) | + | + | yes, as in quantum theory |

4 and 6 are read for the half turn as a free one-cell turn wherever the recording contact doesn't supply it (B, T_3, E, Q_eps).
Observer test in two lines: the recorder's reading depends on the cell; it stays when left alone; since b holds, it predicts the next answer to the same question; fresh cells allow the next observation. B predicts from the memory cell. T_3 has only one recorder.
**E in numbers.** x x y -> e_w(y) x x w + e_w'(y)[e_a(x) a x w' + e_a'(x) a' x w]. Start w: nothing happens. Start w': perfect record. Directions t in T_a are erased with start w', so nothing can undo it. Works for every cell shape with principle 1, if one gives up 4, 6 and turning.

## 2. Answers to the task
- **Only e (with f): yes.** E and Q_eps. f fails because it presupposes e. Label: counterexample.
- **Only d: yes for two cells, even with three numbers per cell and free turning (T_3). For arbitrarily many cells: open.** The known real-bit world breaks 6 as well. Label: counterexample with stated limit.
- **Closest to quantum theory: Q_eps.** Same states, same turns, any eps>0. Observers can never exclude it by finitely many tests. So e in its exact form isn't testable from inside.
- **Most like everyday life: E**, or Q_eps with eps=1. Records last, spread, and nobody can undo them.
- **f isn't a separate physical fact.** It is principle 4 said for pairs. If nothing is hidden, it follows from e and 5.
- **c:** quantum bits with all turns and limits of laws can't lack c once some undoable contact creates links (published classification, results 23, 40). That's why C must also break a.

## 3. UNEXPECTED
1. **A helper cell repairs d in the real world (P4, Lean for the identity).** Five contacts, none of which has a blank start, make a contact WITH a sharp blank start on cells 1 and 2. The third cell comes back unchanged, whatever its state. So "real bits show that d is independent" holds only for single two-cell contacts. As soon as a third cell may help, the world meets a to f and fails only 6. The same five steps do nothing for classical bits.
   General form: b is always a sharp blank start of the composed contact. It also records if the remaining effect B on the cell carries a sharp state to its opposite. For the classical bit B is trivial. This is the first place where d drops out of the classical bit for a reason. Candidate label: weaker assumption. Not a derivation, since "B isn't trivial" is assumed.
2. **T_3:** the recorder can be reversed in ALL directions with three numbers per cell. So "the two answers differ by a pure rotation" in target B2 is a real assumption. I found it inside the pair of quaternionic quantum theory: its controlled reversal has the same effect on products (quat.py); that T_3 sits inside it is supported by counting (28=1+27 numbers), not checked exactly. That whole pair violates 3; the small world T_3 doesn't.
3. **P1:** if every sharp start is reversed, information must go into hidden numbers, at least D-1 of them. With nothing hidden, such a recorder is impossible for D>=2. Exact theorem from 1, 3, b, e. No roundness, no turning. In real bits D-1=1 and there is exactly one hidden number.
4. **P2:** if cells can't be linked, no record can be undone (1, 3, b, c, e contradict each other). So e and c together already force links between cells.

## 4. Attack on my own results
- T_3 lives on two cells. With one common vector C for many cells a contact also reverses the third cell, against 5. I have no version with a third cell and no proof that none exists. Its hidden vector was put in by hand.
- T_3's records are perfect, but it has no Bell violation: it is a world of classical vectors with an unknown common one.
- P4 abstract: assumes the contact does nothing for answer b (not only a turn of the recorder), the double reversal is the identity on states, and "nothing covert" for pairs.
- P1 covers only recorders reversed in every direction, not mixtures such as "one axis reversed, the plane turned by 90 degrees". There the contact used twice leaves the reversed axis blank and turns the plane by 180 degrees.
- F uses a hidden number chosen for the purpose, readable only globally; not all its states come from products by laws. Q_eps's body is all density matrices, slightly more than its laws reach exactly.
- C, F, Q_eps, A assume quantum theory for the pair.

## 5. Failed or not done
Only c or only b broken with all laws composable: not found. B breaks d too; the simple quantum version of "only b" (CNOT, then a turn of the cell) works only if composing with a turn is forbidden. No non-quantum version of A was worked out.

## 6. From memory as published
Quaternionic pairs and their trouble with a third cell; preserving of product states by one-to-one laws without links; double contact as doubly controlled gate (the P4 circuit is the standard doubly controlled construction, only its use here is new to me); universal reversal of a quantum bit isn't a quantum law.

## 7. Most valuable next step
Decide: do 1, 3, 5, b, c, e, f with THREE cells force B to be nontrivial? If yes, d follows with a helper, the classical bit drops out at principle 1 (D-1=0), and principle 2 loses its strangest clause. Test case: can T_3 have a third cell? Next: make "a third cell may help" explicit in the wording of principle 2.
