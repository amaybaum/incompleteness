# K1, verdict on the third assignment
**Overall: `three_conditions` is CONFIRMED.** It removes my earlier objection to 2.11: whole statement in Lean, no quoted classification, every row of cells including one and two. My "n >= 3" no longer applies: rows of three exist in every world of the frame. One scope correction (`Notes`), and "three conditions" is a bundling, not a count.

## 3a. Does it say what is claimed? Yes, with one correction
Recompiled from a copy in K1: no sorry, three standard axioms. Blank and Flat are byte-identical to B's and E's files.
- Conclusion: for every n (n+1 cells) an injective linear map; the states are *exactly* the matrices that are positive with trace 1; trace rule for joint readings of single cells; reading matrices between 0 and 1; e_a has the matrix of a. As claimed. It speaks of states and one-cell readings, not of which laws can be carried out.
- **`Plain`**: b, c, e, f and, inside `Contact`, principle 5 (`natural`). Must be named, and the docstring does so. No d, no 3, 4, 6. Requirement a is the quantifier over all sharp a.
- **`Full`** contains 3 and d as fields, but `three_conditions` fills them from `Notes.unlinked` and `Plain.record`. Nothing smuggled.
- **`Regroup`** has two parts: brackets, and `relabel` (the cells of a row may be exchanged without changing the body of states). The second is a real, if mild, assumption about like cells: say it. It also supplies the exchange I missed in 2.5/2.10: **with `Regroup`, my H5 objection becomes "name `Regroup`"**.
- **The frame** contains no-signalling, a state after each result, finitely many numbers, closed convex bodies, independent preparation.

**`Notes` is stronger than its text (found and machine-checked, end of K1/FewCopy.lean).** It quantifies over *all* systems of the world, with readings made of single-CELL readings only. If the world has a system s that isn't made of cells, its only local reading is "ignore it", and `Notes` then forces s to have exactly one state. So as stated the theorem doesn't apply to a world that contains anything besides these cells (a three-level atom, say).
Repair, no new mathematics: apply it to the part of the world made of cells, i.e. the bracketings of `cell`; all entries of the frame, contacts and `Regroup` restrict to them. Either say so in the docstring, or restrict `Notes` to such systems and prove the restriction. For systems made of cells `Notes` means what is intended: all groups of any size, not only pairs.

## 3b. Is `three_hold` a real control? Yes, for consistency only
One and the same world QW has `Exact`, `Notes`, a `Plain` contact for every sharp state, and `Regroup`. So the hypotheses are jointly satisfiable and the theorem isn't empty. It doesn't show that any hypothesis is needed. The countercontrols of 3d are on paper; the note must say so.

## 3c. The new step, own proof on paper: correct
Suppose L(x x w) = x x w and L(x x w') = x' x w' for all x. Fix a sharp x, let A(s) = recorder part of L(x x s) given "yes" of e_x. A(w) = w, A(w') = 0, so A(s) + A(s') = w for every s. w is extreme, so A(s) = m(s) w with m affine, 0 <= m <= 1, m(w) = 1, m(w') = 0. On a ball such an m is 1/2 at right angles to w. So for sharp y at right angles A(y) = w/2. The same with x' in place of x gives w'/2. Mean: given "yes" of e_x, L(c x y) leaves c/2, for every x and every such y. The same holds for y'. So L(c x y) and L(c x y') agree in all joint readings; by `Notes` they are equal, and L is one-to-one: y = y'. Contradiction.
`not_two`: in the disc the half turns about axes 45 degrees apart, one after the other and twice, make the full reversal, so the controlled law would be such an L. Correct.
Control: real bits have exactly this L (controlled J), and there `Notes` fails. The proof uses `Notes` at that point, so it doesn't prove too much. The lemma holds for balls of every dimension: "no controlled complete reversal under LT".
Principle 6 as a conclusion: a quarter turn done twice is the half turn. Correct.

## 3d. Independence
| Fails | World | Other two hold? | Observers |
|---|---|---|---|
| 1 | classical bits, all permutations | Yes: simplices, so `Notes`; CNOT for both sharp states; ext = g x id. **But `Plain X a` can't even be typed there**, because `Exact` contains `not_segment`. Say: "1 without 'not a segment'" | yes |
| `Notes` | real bits, all orthogonal laws | Yes. K = disc, `Exact` holds. For every sharp a the controlled reflection abs(a)(a) x 1 + abs(a')(a') x Z is a `Plain` contact: r = + is sent to + or -, own inverse, works linked. (1+YxY)/4 and (1-YxY)/4 agree in all joint one-cell readings, so exactly `Notes` fails. It even has d | yes |
| records | K-max with a flat-free centre-symmetric body, e.g. x^4+y^4+z^4 <= 1 | Yes: 1 and `Notes` by construction. That not every a has a `Plain` contact follows from the theorem itself (K is not a ball). The world must contain only systems made of cells, see 3a | yes, with contacts that can't be undone |

All three are independent, on paper. **Inside the bundle "records" (UNEXPECTED but easy)**, all with 1 and `Notes`, in K-max:
- without **b** only: the plain exchange of the two cells, g(x x y) = y x x. It has a, c, e, f and 5: the recorder perfectly takes over the answer, but the cell is replaced. So b is not idle.
- without **c** only: the contact that does nothing.
- without **e** (and so f): E's "read and write" contact.
- **a**: one recordable question isn't enough (result 38, not rechecked by me).
- **f and 5 separately: open.** I have no world with e but not f here.
So the list is honestly: exact questions; LT; a, b, c, e, f with 5; frame with exchangeable cells.

## 3e. Wording
> **Theorem (Lean).** Consider a world made of cells of one kind, described by finitely many numbers, in which reading one part doesn't influence another and cells can be prepared independently and listed in any order. Suppose: (1) every state in the boundary of a cell's body has an exact yes/no question that singles it out, with exactly one opposite state and a common centre, and a cell isn't a classical bit; (2) joint readings of single cells fix the state of every group of cells; (3) for every such question there is a contact with a second cell that keeps the statistics of the question, records it perfectly from one sharp starting state, and can be undone, also when the cells are linked to others, where it acts on the pair as it would on the pair alone. Then the states of any number of cells are exactly the density matrices of that many quantum bits, and joint readings of single cells follow the trace rule. The hypotheses are consistent. That no hidden links exist, that a recorder can stay blank, and that a half turn is something done twice are conclusions.

> **Not explained:** why an observer inside the world should find these three conditions to hold, in particular why records can be undone and why notes on single cells should miss nothing.

Say also: conditions of kind (2) and one-to-one laws are standard in reconstructions of quantum theory (Hardy; Dakic and Brukner; Masanes and Müller, from memory). (2) was in Round 1 and is strictly stronger than d. The six-principle theorem is not replaced: it doesn't assume (2). Neither list is weaker than the other in general wording; the new one trades 3, 4, 6 and d for (2).

**Label:** sufficiency theorem with a traded assumption. Not a physical derivation. **Not checked:** the proofs of `dim_le_three` and `exists_controlled` line by line (the compiler accepts them); QW's own definition.
