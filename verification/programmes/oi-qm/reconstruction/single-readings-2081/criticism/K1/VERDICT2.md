# K1, second verdict: C's rule PD
| | Verdict | Layer | Known (memory)? |
|---|---|---|---|
| 2.1 | CONFIRMED, shorter and sharper | paper (C's proof read line by line, no gap) + own second proof in **Lean** (PD.lean, no sorry, standard axioms) | not to me |
| 2.2 | CONFIRMED | paper, my proof is the same as C's (Q^2 = R^2 gives Q = +-R) | the special case looks like folklore |
| 2.3 | CONFIRMED | paper; C's exact check read, not rerun | - |
| 2.4 | CONFIRMED, with the hypothesis "every affine function with values in [0,1] is a reading" | paper | standard tool (longest chord) |
| 2.5 | CONFIRMED WITH CHANGE | paper | standard growth argument |

## 2.1, corrected and sharpened
"In every world with principles 1, 2 (a to f), 3 and 5, PD gives principle 4. **Principle 6 isn't needed for this.** With principle 6 all six principles hold, so single-cell readings fix the state of every row of cells, and the cells are quantum bits."
- Lean: `covert_of_PD`, `six_of_PD`. PD is stated there for a cell beside any system R, compared by one-cell readings. LT for rows is then Round 2's `local_fixed`; other brackets: VERDICT1.
- Proof in three lines. Let S be a sequence of half turns that does nothing to a free cell. By 5, S x and x agree in all single-cell readings. S is a symmetry of the states of the linked cell (each half turn is two undoable contacts with a blank partner), so it sends fully known states to fully known ones. By PD S x = x, and fully known states span.
- C's route by hidden numbers is also right (steps 2 to 7 checked). d and f are used in both.

## 2.5, corrected
"Let N(n) be the count of numbers for n cells, total probability included; states that no joint reading separates count as equal. LT for all n <=> the n-th root of N(n) doesn't rise above N(1) for long rows." N(n)/n grows in every world. The clause on unseparated states is needed (my OWN2 left it out).

## Is PD principle 4 in other words?
**As a rule, no. As a replacement in the theorem, nearly.**
| | PD | principle 4 | NC | LT |
|---|---|---|---|---|
| Real quantum bits | true | true | true (reversible laws) | false |
| T, D >= 3 odd, free turns | false | true for free turns; the Lean form can't be stated (no d) | false | false |
| T, D = 2, proper turns only | **false** | as above | **true** | false |
| Discs with two extra pair states (OWN2; no contacts) | true | - | false for one symmetry of the pair | false |
- PD speaks of states, 4 and NC of procedures. NC doesn't give PD (T, D = 2). PD gives NC for undoable laws that keep single-cell statistics; not for every symmetry.
- **Given 1, 2, 3, 5: PD => 4.** So PD is at least as strong as the principle it replaces. **Given also 6: PD <=> 4 <=> LT.** So the six principles don't become weaker. PD is weaker than LT only as a rule by itself.
- Not shown by anyone: a world with 1, 2, 3, 5, 6 in which PD fails. THEOREM.md reports that 4 follows for odd m under two further entries of the frame; there PD would be redundant. **Open.**

## Six tests
1 plain: yes. 2 independent reason: **no**. "Full knowledge of a group leaves no hidden difference" doesn't give it: "fully known" means only "not a mixture". Two such states can differ in a joint reading, and then nothing is hidden from someone who reads the group as a whole; PD demands that the difference also shows to separate readers. T shows that this is a further fact. It can be tested from inside, pair by pair. 3 not equivalent: passes as a rule, fails given 1, 2, 3, 5, 6. 4 not circular: passes, but it is LT restricted to fully known states, so the thing to be explained is partly put in. 5 can fail: T, R. 6 excludes T and R, not real quantum bits; those need 6.
**Label: weaker assumption (than LT); half an explanation at most.** Not a derivation. Compared with principle 4: a restatement about states, equal in strength once the rest is granted.

PS (only perfectly separable fully known states): proof read, CONFIRMED, with the reading hypothesis. Same label.

## Most serious objection
With the blank start assumed, T is already excluded by principle 2, and 6 excludes real quantum bits. PD does no excluding that is shown to be needed. Its gain: a rule about states that is plain, can be tested, holds in real quantum bits, and makes the proof short. PD would matter most WITHOUT the blank start; C's statement 7 leaves exactly that open.

## Wording to use
"Instead of 'single-cell readings fix every state' it is enough to ask this for fully known states, if records with a blank start, undoing and the halving condition are granted. Real quantum bits meet the smaller demand and fail only for mixtures. No independent reason for it is known."
