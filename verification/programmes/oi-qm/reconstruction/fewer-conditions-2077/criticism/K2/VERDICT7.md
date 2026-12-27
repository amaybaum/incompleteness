# K2 verdict, sheet 7
OWN7.md was fixed first (sha256 4692868f...), then B/REPORT3, PROOFS3, B3.lean, R9/PROOF.md. K1's OWN8/VERDICT8 not read. Nothing could be refuted as a theorem; one loophole had to be closed in the wording of 2.23.

| No. | Verdict | Reason / exact change | Layer | Known? (memory) |
|---|---|---|---|---|
| 2.23 | **CONFIRMED WITH CHANGE** | det(L)^2 = det S_a = (-1)^(d-1), so d is odd. Holds for irreversible h and for limits; one single question a is enough. **Add "nothing is kept between the two steps".** With one kept partner the real cell has a square root: V = P x 1 + P' x J, real, determinant +1, V^2 = Z x 1 (checked). B covers fresh helpers only | paper, exact check | the determinant argument for complex numbers: Aaronson; contained in Hardy's continuity axiom. As a selector in this list: don't know |
| 2.24 | **CONFIRMED** | Same proof as mine: (1+S'_b)(1+S_a)=0 on hidden numbers, then the odd product twice. Commuting of the contacts isn't needed. Write: contacts exist for both cells; "off" leaves the WHOLE linked pair unchanged (own premise, doesn't follow from N1); pairs selected by partner results are allowed pairs. CU => C1p, not back | paper; **Lean `no_hidden` covers the step from (1) and N1 to "none"**, (1) is a hypothesis | don't know |
| 2.25 (1.28) | **CONFIRMED** | Own proof agrees. R9 step 4 has a small hole: the premise speaks only of a and a', yet "f=yes means the cell is in a" is used for every x. Fill: P(f=no, e_a=yes) is >=0, affine in x and 0 at a and a', so 0 at the inner point c, so 0 everywhere. g^-1, with a partner prepared in z, must count as an available contact | paper | don't know |

Two savings can't both be taken as they stand: Rec' uses CU for cell+partner, 2.24 drops CU but uses the old Rec with "whole linked pair unchanged".
But CU + Rec' + HALF saves elsewhere: on hidden numbers B'=-B, so B'B^-1=-1 without any premise about linked "off" (needs CU for a sharp partner beside a pair). Then only N1 is used, not the general (N), and d odd leads straight to the classification of Masanes et al.; **round 1's T18 isn't needed.**

## Judge
- **HALF.** For a ball it is exactly "d odd", so it is the dimension choice in another form; for a complete list this must be said. It equals round 1's T19 in content. It is weaker than continuity of one-cell motion (which implies it) and says something about procedures. It was found with the real bit in view.
- **Three questions** says "d>=3". It is a finite test on one cell, with a sharpness check; but it leaves even d>=4 to T18 and the general (N).
- Recommendation: use HALF in the theorem, mention the three questions as the laboratory test. Don't list both.
- Testing HALF: exhibit h with h∘h = S_a. A positive finding, one question suffices. The tester must make sure that no partner is kept.

## Recommended list and exact wording (10 lines)
1. **Exact questions.** Every boundary state of a cell is the only certain "yes" of one yes/no question and has a unique opposite; fair mixtures of opposites are all the same state.
2. **Records.** Each such question can be recorded in a like cell by a contact that can be undone and never changes the statistics of the answer; one sharp start state of the recording cell gives a perfect record, one gives none.
3. **A sharp cell is linked to nothing.**
4. **Nothing covert.** A sequence of half turns that does nothing to a free cell does nothing to a linked one.
5. **A pair stays a pair.** At every time, whatever is read elsewhere, a pair is in an ordinary pair state and its laws act on it in the ordinary way.
6. **Halving.** The half turn of a cell is some procedure done twice, with nothing kept in between.
7. Then three or more cells, connected by such contacts, are exactly complex quantum bits: density matrices, trace rule for the available readings, all unitary laws up to limits. Roundness, turning, three parameters, continuous laws and local tomography are results. Without 6, and with 4 for all laws, only n real bits remain beside them.
8. Frame, also assumed: finite dimension, affine probabilities, like cells, fresh partners, only one- and two-cell laws, no influence on cells not touched, all states made from products.
9. Conditional uniqueness theorem; it uses the classification of Masanes, Mueller, Perez-Garcia and Augusiak, and Lean covers algebraic steps only.
10. None of 1-6 is derived from the observer being inside, and no law is shown to enforce them.

## Most serious objection
Six principles plus a frame aren't "fewer" than Hardy's five or Masanes-Mueller's; they are of another kind: about recording, not about symmetry or tomography. The claim to make is "different, single-experiment premises", not "fewest". Principle 6 fixes the dimension by parity, 1 and 2 carry the geometry.
Lean: B3.lean recompiled, clean (propext, Quot.sound), no sorry. Program: k2g.py.
Labels: 2.23 uniqueness (selector), conditional; 2.24 sufficiency; 2.25 sufficiency.
