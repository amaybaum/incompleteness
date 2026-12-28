# K2, third verdict: D's world T
| | Verdict | Reason |
|---|---|---|
| (i) bodies, conditionals | CONFIRMED | Hull of a compact set; E = its span; products bilinear in the numbers. I rederived the conditional formula: prod_f n·z splits as claimed; both sides are affine in each c_v, equal at c = ±1, so for |c| <= 1 a mixture of configurations. Repeating it covers readings of several cells, unread cells and mixtures |
| (ii) principle 3 | CONFIRMED | A sharp average forces n_(e_i) = ±a and n_v = ±z in every part, with product of signs +1. Negative signs come in pairs {u,v}; the line through them has its third label outside cell i. Works for a cell at any position in any system |
| (iii) contacts, 5, f | CONFIRMED | Linear permutation of the number blocks, own inverse. Labels touching a third cell are exchanged among themselves and contracted with z, never with the direction read there, so the conditional pair state moves by the pair contact |
| (iv) regrouping, exchange | CONFIRMED | Permutation of the n bits; the construction treats all cells alike |
| (v) "no built law has c and d, with any helpers" | **REFUTED as worded, CONFIRMED WITH CHANGE** | see A |
| (vi) further symmetries as frame contacts | CLOSED in favour of T, stronger than claimed | see B |
| 4.2 | CONFIRMED WITH CHANGE | see C |

## A. Refutation of (v) as worded
Exact example (chk3.py), D=3: record a of cell 1 in cell 2, then question b of cell 2 in helper 3 (any sharp start). The law on the three cells is reversible and keeps e_a. Start b of the recorder records perfectly. Start y perpendicular to b (sharp): the recorder ends in the centre for a and for a'. That is c and d in the letter.
D's sentence "a sharp recorder never reaches the centre" needs b and e for the PAIR by itself, with 1 and 3. (Without a helper: record a, then let cell 2 control cell 1 with question b; c and letter-d hold, but b fails.)
**UNEXPECTED, general.** The trick works in every world. Hypotheses: 1, 3; a contact with b, c, e for a, with perfect start r; b0 := U(r); a contact with b, c, e for b0; a fresh cell. Do the first, then record b0 of the recorder in the fresh cell (started in its perfect start). The recorder then ends in D_b0(Uy) or D_b0(U'y).
- Start r still records, since b0 and b0' are kept.
- These two agree if e_b0(Uy) = e_b0(U'y): one linear condition on directions y, so with at least 2 numbers a SHARP y satisfies it. For the classical bit there is none.
So d in the letter, with e only for the whole of three cells, follows from the rest and is worthless: the recorder is blank because it is blurred, and its information is in the link with the helper. **d has content only for a contact that is undone on the pair itself** (as in the Lean frame). Any statement "with helpers" must say: helper returned, unlinked, in a state that doesn't depend on the pair.
**Corrected (v):** "No law built from contacts and turns, with helpers returned unlinked and unchanged, so that it acts one-to-one on the pair, has b, c and d." Proof: D's parity argument; b, e, 1, 3 then give a sharp recorder afterwards.

## B. All symmetries of the pair body (own proof, any D >= 2)
Numbers A⊗C, B⊗C, A⊗B. Listed symmetries G = O(D)^3 with the permutations of A, B, C. G acts irreducibly on the 3D² directions (three inequivalent blocks, permuted), so the scalar product kept by the full symmetry group is the standard one. All (A,B,C) lie on one sphere, so they are exactly the extreme states, and every symmetry of the body is an isometry of X = (S^(D-1))^3/±, metric 2(dA²+dB²+dC²).
- D >= 3: lift to the universal cover; isometries of a product of three equal spheres are O(D)^3 with permutations (known).
- D = 2: a flat torus; an isometry must permute the 12 characters ±α±β, ±α±γ, ±β±γ (roots of A3), whose symmetry group has order 48 = signed permutations = the listed ones.
So nothing else exists. Exact check modulo a prime: symmetry algebra has dimension 3 (D=2) and 9 (D=3), the turns alone.
Under any such symmetry the sign of A moves to ONE vector, so the recorder is reversed for every start or for none. With b, e, 1, 3 it ends sharp, so c excludes d. **Hence T has no `Record` in the Lean sense for ANY question, though for every question it has a `Contact` with everything except d.** Principle 2 truly fails there, and only by d.

## C. Corrected wording of 4.2
> "d doesn't follow from principles 1, 3, 5 and a, b, c, e, f for all sharp questions, for any number of parameters and of cells: world T meets these and has no contact, even in the wide sense of the Lean frame, with b, c, d and e together. Every proof of d must therefore use some premise that is false in T. 'Joint readings of single cells fix the state' is one such premise; a contact that works both ways is another."

"Something that excludes hidden pair directions" is too narrow: a premise false in T needn't mention hidden numbers. Principles 4 and 6 are formulated in Lean through the blank start, so there they can't be tested in T; for the free half turn they hold (6 for odd D). Say this, don't say "independent of all other principles" without it.

## Labels and remaining weak points
World T: **counterexample** (limits/necessity), passes the observer test: like cells, lasting records, certain prediction, fresh cells. Not local-tomographic; I believe D's "no Bell violation" (signs and directions are a classical model) but didn't check it.
Layer: paper, read and rederived; D's program covers three cells, mine sections A and B. No Lean. The frame `World` for T hasn't been written out formally. Principle 4 in wider readings (whole procedures with helpers) not examined. Known from memory: isometries of product spaces, root systems; T itself I don't know from the literature.
