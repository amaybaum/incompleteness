# LEAN, N16: two additions to REPORT-2.md (which stays unchanged)
Both files: no gaps, no sorry, no native_decide, only the usual axioms. 336 of 370 processor seconds used in all.

## Section 2 is now LEAN: `Three.lean`
- `two_laws`: take the exchange of questions from `classify`, any of its 16 sign choices and either kind of turn (32 candidates). If eight explicit chances on three alike cells aren't negative, only two candidates are left: all signs plus with a turn that leaves y (ordinary), or minus only at p1x2 <-> y1y2 with a turn that reverses y (quantum). Each test has three acts.
- `survivors`: both pass these eight tests. `control`: the formula gives certainty for the start questions and even chances for others.
- **Still by hand:** the step from the matrices of `classify` (two cells) to signed questions on three cells; that is, a contact leaves a third cell alone and works alike between any two cells, in both directions.
- **Still a program result:** the two survivors never give a negative chance on three cells, for any word (135 and 1,080 reachable tables, complete).

## The premises of `classify` aren't empty: `Control.lean`
- `ordinary`: ordinary digits meet all premises. The acts are all rearrangements of the 16 pairs of definite digits; a start is a mixture of definite digits, so no chance is negative; the flips and the copy are among them, y isn't erased.
- The definitions are copied word for word from `Classify.lean`.
- That the quantum rule meets the premises, too, is known on paper; not in Lean.

## Where the chain stands
L + Z1 + alike cells -> (paper, LAW steps 2 to 4) -> flips are acts, y isn't erased -> (LEAN) one question to one question, four free signs -> (by hand: third cell as bystander) -> (LEAN) ordinary or quantum.
Between these two nothing here decides.
