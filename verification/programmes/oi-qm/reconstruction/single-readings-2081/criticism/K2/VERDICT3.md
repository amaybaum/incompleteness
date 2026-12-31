# K2, verdict 3: C's second result
OWN3.md first (same idea for 3.1 with twins g(x*y), g(x'*y), and for "PD gives principle 4"). Then Theorem 8 steps 0 to 4, Theorem 1, 3, 9, Corollary 10 line by line. word.py rerun; own check chk2.py (twins alike and different in T for D = 2, 3). No Lean for Theorem 8, Theorem 1 and the word.

| | Verdict | Label |
|---|---|---|
| 3.1 | CONFIRMED WITH CHANGE (count of helpers) | weaker assumption; PD excludes T, not real bits |
| 3.2 | CONFIRMED WITH CHANGE (frame of the last step) | sufficiency; LT split into two weaker parts |
| 3.3 | CONFIRMED | counterexamples: neither part can be dropped |

## Corrected wording
**3.1** > H0 and PD for pairs: every sharp question has a contact with b, c, d, e, f that uses at most one returned helper besides the fresh cells that undo U (these come back too). The return is shown when the recorder is fresh; the cell may be linked to anything.
**3.2** > H0, PD for n cells for every n, and "for one sharp a, reversing everything at right angles to a is one procedure on a free cell done twice" give LT, and in a world made of these cells (cells can be regrouped) n quantum bits.
**3.3** > World T with odd D >= 3 and all proper turns has everything except PD, which fails already for pairs. Real quantum bits have everything except the halving.

## Points attacked
- **Step 1.** E_j = 1: correct, and even without PD if U is undone by a fresh cell in a. R_j R_j = 1: it keeps every joint reading by 5, is one-to-one on the pair body by 3 and f, so PD gives it. It doesn't depend on a. Correct.
- **Step 2.** F gives back b*y and b'*y: recomputed. One B for all y needs m >= 2. B maps N_b to itself since F keeps e_b. B B = 1 follows.
- **Step 3.** "e_b yes and e_y yes" is 0 at a and a' type states and at least 0, so 0 everywhere; the chance of e_y is then exactly 1 - e_b(x) or e_b(x). t(c) hidden: the e_y and u span all readings. t(v): R2 R3 (n*v) = n*v, so R2 keeps t(v); its visible part is reversed by R2, so 0. x*y is fully known by 1 and 3, g keeps that. Contradiction to PD(2). Correct; stronger: one single question b is enough.
- **Theorem 9.** Only w, w', r, r' with fresh recorder are used, w = b = z. W's own undoing on linked pairs isn't needed; the last step uses the ORIGINAL two-cell contacts. Theorem 1 steps 1 to 7 stand with W in place of g. The halving without d is the half turn 2D - 1 of W. Correct.
- **Not circular.** Neither roundness, d, 4, nor LT is used before it is proved. PD in real quantum bits: proof by polynomials correct.
- **Corollary 10** (PD for pairs is enough if differences no test ever shows don't count): correct.

## What it is worth
- PD is LT for unmixed states only. Weaker: real quantum bits have it. The halving is weaker: T with odd D has it. But given 1, the contacts and regrouping, LT is equivalent to "3, PD and halving" together. So this is a true division of labour, not a cheaper total price and not an explanation.
- Tests: 1 PD needs the idea "fully known", halving is plainer; 2 fails (observers can refute PD on pairs, being inside doesn't give it); 3 passes for each part; 4, 5 pass; 6 each part excludes one rival: half an explanation at best.
- 3.2 is the best theorem of the round so far: d, 4 and LT are conclusions. It is better than 2.2, which needs NC, a square for every question and m odd.
- Next: Lean for Lemma L, step 3 and the word; and a reason for PD.
- Known? PD in real quantum theory may be known; Theorem 8 I don't know from the literature.
