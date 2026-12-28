# C: how much of principle 2 is needed? (no critic has checked anything here)

## Main result: a weaker principle 2 is enough
**(W)** For the sharp questions e_a in some patch of the boundary, however small, there is an affine one-to-one contact such that
- a cell for which e_a is certain comes out in one definite sharp state, whatever the recorder's start (replaces b);
- SOME start of the recorder makes SOME difference between a and a' (replaces c);
- some sharp start makes none (d, unchanged).

**Theorem 1.** 1, 3, (W) => K is a ball; two contacts give a symmetry that leaves only the line a-a' fixed, and these take every sharp state to every other, up to limits. Not used: roundness, turning, 4, 5, 6, f.
**Theorem 2.** With composition, limits and 5 for one-cell laws: b on products and the PERFECT record come back. In even d the record is already perfect for some start; in odd d it needs a finite sequence of contacts and turns (uses the published list of groups transitive on spheres).
**Corollary.** "One of these symmetries is a procedure done twice" gives odd d as before. In the paper theorem, principle 2 can be replaced by (W) + f. It doesn't transfer to the Lean statement as it stands (no limits there).
Lean: the three algebraic cores of Theorem 1 (`Axis.lean`, `Round.lean`), not the theorem as a whole.
Label proposed: **weaker assumption** (not a derivation: d and e are still put in). Gain for the observer: "some difference" can be confirmed by finite statistics, a perfect record can't. This also answers C4 for c: any strength other than zero will do. No tolerance is proved for d, e or b.

## C1. Table
| | Status | Reason |
|---|---|---|
| a | Independent; but a patch is enough | Quantum bits with contacts from the finite Clifford group only: records for three axes, 1, 3, 4, 5 hold. Observers measure and store along these axes |
| b | From a, c, d, e no; but obtainable by correcting | One contact: CNOT followed by a turn of the cell has c, d, e, f, not b. Swap of the cells has c, e, f, not b, d. (W) + laws give b on products. "The record is right" for one start r isn't enough: quantum 00->00, 10->11, 01->10, 11->01 (cell, recorder) is right for r=0 and wrong for r=1. Not found: a WORLD with a, c-f in which no contact has b |
| c | Not from a, b, d, e, f (do nothing: any K). From (c-) + rest + laws: **yes** (Theorem 2). For one single contact: no (recorder turned by 120 degrees) | World: K = l^4 disc, unlinked pairs, only "do nothing" can be undone; records come from "measure and prepare", so observers work |
| d | Not from a, b, c, e, f in general: real quantum bits (Round 2, their dimension is even). Odd d without extra assumptions: not studied here | |
| e | Independent | "Measure e_a; on 'no' flip the recorder by V": K = l^4 disc, V(x,y) = (-x,y), w = (0,1), r = (1,0), pairs unlinked. a, b, c, d hold, 1 and 3 hold, K isn't round. Observers have perfect lasting records. 4 and 6 have no content here (no half turns) |
| f | Follows from e and 5 if joint local readings fix states (inverse is a contact, both extensions are then determined). With hidden numbers: open | |

## C2. How many questions?
- **UNEXPECTED (Theorem 5): one question can be enough for "round".** d = 3 with joint local readings, or d = 2; 1 for all boundary states, 3, 5; one contact with b, c, d, e; a mild condition (R) on the curvature of K at a (for d = 2 it seems removable, sketch). Then positivity of joint probabilities forces a ball. So three perpendicular questions don't fail by themselves: toy bits escape only because their other boundary states have no question. It gives the shape, not the turns. This needs a critic most.
- By turning alone: perfect records need at least d questions. For d >= 3 it is enough that the axes span, don't split at right angles, and ONE angle isn't 0, 36, 45, 60, 72 or 90 degrees. **The irrational angle in result 39 isn't needed** for d >= 3; the new condition can be tested with finite accuracy. For d = 2 it is needed.
- Imperfect records can do with fewer: for d = 3 two questions, with the exact exceptions in PROOFS (Theorem 3).
- Finite families give turns only up to limits: exact procedures for all turns are lost, the shape of K isn't.

## C3. One contact and one-cell laws
Exact condition: the closed group of T_a and the laws moves every direction to every other. For d = 3 ONE one-cell law in general position is enough. Partly a gain (one discrete law instead of free turning), partly another price: that law is a symmetry assumed by hand.

## Attack on my own result
- d with a SHARP start and e do the work in Theorem 1: Step 1 needs both. Nothing here explains them.
- Principle 1 for all boundary states is used in full, also for the patch and for Theorem 5.
- The classical bit drops out at dim K >= 2 (the independent second direction in Step 2).
- Theorem 2 needs limits of laws, spare sharp cells, and a group list for odd d.

## Failures
- "T_a isn't the identity" isn't enough: {|u|^4+|v|^4 <= 1}, u, v in R^2, has a nontrivial symmetry fixing each boundary point. The fixed-line statement is needed.
- I looked for a non-round l^p cell with three perpendicular contacts as a counterexample; probabilities became negative for every p other than 2. That led to Theorem 5.
- (R) couldn't be removed for d = 3; b from "the record is right" fails; no tolerance version of d, e.

## From memory, already published
Transitive groups on spheres (Montgomery-Samelson, Borel); finite reflection groups (Coxeter); infinite irreducible reflection groups are dense in O(d) (Eaton-Perlman); invariant polynomials separate orbits. "Information needs disturbance" is a familiar theme; I don't know Theorem 1 or 5 from the literature, not searched.

## Next step
Critics: Theorem 1 Step 2, then Theorem 5 (normal form and (**)). Then join the three Lean cores to Theorem 1 (all a) in the frame.
Files: BFS.md, PROOFS.md, perp.py, Axis.lean, Round.lean.
