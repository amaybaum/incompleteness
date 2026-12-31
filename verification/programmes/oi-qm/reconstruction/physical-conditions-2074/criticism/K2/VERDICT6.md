# VERDICT6 K2 (own proofs OWN6.md; own program chk8.py; A4.lean recompiled, clean; own addition A4cover.lean)
| No. | Verdict | Reason / corrected wording | Layer | Known? (memory) |
|---|---|---|---|---|
| K2.37 | CONFIRMED WITH CHANGE | True for the listed operations: yy and both local turns commute, the correlation block stays a b^T with |a|,|b|<=1. **But add "without records on further cells".** See below. | paper; the 4 numbers computed | graph states known; this use don't know |
| K2.38 | CONFIRMED | y x and x y close on the 9 local statistics plus y y (own program); real symmetric 4x4: 10=9+1. | paper + computed | yes (real quantum theory) |
| K2.39 | CONFIRMED | Count reproved: 36=27+9; per pair two relative signs, 2^6=64. Scale 1: A4's reason holds (all numbers are linked by pair laws, so have equal length in the invariant inner product; needs a bounded group). Own program with own derivation of the signs: quantum choice min probability 0 (-4e-16), **all 63** others negative (weakest found -0.02). | paper + computed + Lean | bilocal tomography yes; the 63 don't know |

## K2.37: the contact does violate Bell once a third cell is read
Cells 1-3-2 all start with z=+1. Contact y tensor y for the quarter-pi time on 1-3 and on 3-2. Then read cell 3 in the plane (z). For each of the two results (probability 1/2) cells 1,2 have correlation block with singular values 1,1, so CHSH = **2sqrt2** (computed for both results: blocks diag(1,1) and diag(1,-1); chk9.py). Only the same contact, in-plane readings and a spare cell are used.
So A4's W5 sentence "'exactly one' can't be dropped, not even for Bell violation" is too strong. Correct: "with k=4 no violation arises from the two cells ALONE; with a spare cell and a heralding record it does." Consistent with A4's own remark that reading a partner leaves a cell with a third number: that is the same effect.

## K2.39: a gap in the Lean statement, closed
A4's theorem says that a list of 63 witnesses is negative. The list has only 14 different entries, and Lean didn't say that they cover the 63 sign patterns. My `every_wrong_pattern_fails` (A4cover.lean) proves: each of the 64 patterns except the quantum one has a witness using exactly its signs, with negative probability.
Still on paper only: that exactly these 64 choices remain; that the pair groups generate SO(8) (quoted).

## Weak points
- "Acts as a local motion also on links" is an extra locality premise; without it the relative factors aren't fixed to signs.
- "All pair laws on every pair" and "36 numbers suffice" are strong counting premises. The result is uniqueness GIVEN real-qubit pairs.
## Labels
K2.37: counterexample (limited to two cells). K2.38: representation. K2.39: uniqueness, conditional. Enforcement: none shown.
Sections 0, 1 and W6 of A4 weren't on the sheet and were NOT checked.
