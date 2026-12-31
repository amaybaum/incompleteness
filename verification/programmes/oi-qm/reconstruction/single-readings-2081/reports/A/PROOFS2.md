# A, second task: principle 4 isn't needed next to NUR (complete paper proof, no classification)
**Hypotheses.** (H) of PROOFS.md: 1, 3, 5; for every sharp question a contact with b, c, e, f. (NUR). And two entries of the frame:
- **(Count)** Two states of a group that no reading of single cells tells apart, after any laws and with any further cells, are the same state.
- **(Undo)** Laws are made of one-cell laws and of contacts of two cells, and EVERY contact of two cells in the world can be undone (recording or not). One-cell laws and discarding needn't be undoable.
**Theorem 4.** Then LT holds for every group of cells. (Then principle 4 holds too, since a law on linked cells is fixed by what it does to products.)

## What is already there (no principle 4)
From Theorem 1: d for all questions, all half turns S_a, all turns of planes, m odd, so m >= 3. From Theorem 2, (i) to (iii), for a pair: its space is T + H; S_a of either cell acts on T as on the cell and is −1 on H.
Let T = span(c*c) + T0, with T0 = V1 + V2 + V12: numbers of cell 1 (n*c), of cell 2 (c*n), correlations (n*n'). Let G = closed group of ALL undoable laws of the pair. It keeps the body, so it is compact and keeps a scalar product. G0 = its connected part.
- The turns (products of two half turns, on each cell) lie in G0 and do nothing to H: (−1)(−1) = 1.
- s = the m perpendicular half turns of cell 1 in sequence: **s = +1 on T, −1 on H**, s in G. So T and H are perpendicular (c*c too).
- Under the turns V1, V2, V12 are irreducible, pairwise different, and stay irreducible over the complex numbers (m >= 3). So they are perpendicular to each other.
**Sign lemma.** Take a*b with a, b sharp: parts (a, b, ab). No state has the visible parts (−a, b, ab), (a, −b, ab), (a, b, −ab) or (−a, −b, −ab): one of the four pairs of answers would have the chance (1 − 3)/4 = −1/2.

## Step 1. G0 doesn't mix T and H
Let X be a generator of G0. s keeps G0, so Y = (X − sXs)/2 is a generator too. Y exchanges T and H only: Y = C − C^T, with C: T -> H. (Every law in G fixes c*c, see the note.) So C(c*c) = 0 and C lives on T0.
The set of these C is a linear space, and it is kept by C -> C t for all turns t, because turns do nothing to H. By the three properties above it is a sum of V_i (x) H_i. If it isn't 0, it contains some C = "unit vector v of one type V_i -> unit vector η of H, everything perpendicular to v -> 0", **for every v in V_i.**
exp(xY) then turns the plane (v, η) and leaves the rest alone. Choose v along the part a, b or ab of a*b, and x = 180 degrees: exactly this part changes its sign, and nothing hidden appears. That is a state excluded by the sign lemma. So C = 0. QED

*Note.* Every law in G fixes the mean point of the pair's body. This point has no part in T0 (turns) and none in H (s = −1), so it is c*c.

## Step 2. T0 is irreducible under G0
A part kept by G0 is kept by the turns, so it is a sum of some of V1, V2, V12. Take the contact of Theorem 1, step 1: a*y -> a*y, a'*y -> a'*Jy, blank start w. For a turn t the laws g(1 x t)g^-1 and g(t x 1)g^-1 lie in G0.
- g(1 x t)g^-1: a*y -> a*ty, a'*y -> a'*JtJy. So c*y gets the correlation (a − c)*(t − JtJ)y/2. It isn't 0 for some t, because J is neither 1 nor −1. So V2 brings V12 with it.
- g(t x 1)g^-1: x*w -> ux*w, x*w' -> (S_a u S_a)x*w', with u = BtB^-1. So n*c gets the correlation (u − S_a u S_a)n*(w − c)/2, not 0 for some t. So V1 brings V12 with it.
- The perpendicular complement of a kept part is kept. If neither is 0 or all, one of them lacks V12, contains V1 or V2, and so contains V12: contradiction. QED

## Step 3. Every undoable pair law keeps T and H
Let h be in G. By step 1 T0 and H are kept by G0. No part of H is equivalent to T0 as a G0-space, because turns move T0 and leave H alone. h G0 h^-1 = G0, so hT0 is again kept by G0 and irreducible; it is perpendicular to c*c.
- hT0 equivalent to T0: then its projection to H is 0, so hT0 = T0.
- Otherwise its projection to T0 is 0, so hT0 lies in H. Then the law h^-1 s h is −1 on T0. It carries a*b to a state with visible parts (−a, −b, −ab): excluded by the sign lemma.
So hT0 = T0. h keeps the scalar product and c*c, so hH = H. QED
**So what is hidden in a pair never becomes visible, and what is visible never becomes hidden.**

## Step 4. Any number of cells
Take a group of cells and a law on it. *Contact of cells i, j:* by 5, given any results of single-cell readings on all the others, the pair i, j changes by the pair law h. By step 3 its visible part afterwards depends only on its visible part before. So all joint single-cell readings afterwards are fixed by the joint single-cell readings before. *One-cell law, undoable or not:* the same, by 5. *Fresh cells:* added as a product; the joint readings are products. *Limits, mixing, discarding:* clear.
So two states with the same joint single-cell readings keep them the same after all laws and with all further cells. By (Count) they are one state. That is LT. QED

## Short proof for blank-start contacts alone
For a contact with b, e and a blank start (V w = w) steps 1 to 3 can be replaced by six lines, without a scalar product or representation theory. Let Q = g^-1 s g. It fixes a*y and a'*y for all y. For sharp y the chance of e_y on cell 2 after Q is 1 at a and a', so for all x; by 3, Q(x*y) = A(x)*y. By bilinearity and m >= 2, A doesn't depend on y. For y = w: g(x*w) is a product, s fixes it, so Q(x*w) = x*w: A = 1. So s = 1 on gT, that is gT = T.
Then k = g^-1 s g s is 1 on T and 1 on (whole space)/T, so (k − 1)(k − 1) = 0 and k^j = 1 + j(k − 1). The body is bounded, so k = 1: g commutes with s, and gH = H. QED
**Consequence.** If the world's contacts are all of this kind (they and one-cell laws generate everything), Theorem 4 needs only this.

## NUR, weakest form used
"There is ONE sharp question b0 such that no contact for b0, made of the given recording contacts (repeated, undone, limits; the recorder half-turned in between), records perfectly from every start."
- Step 1 of Theorem 1 uses only repetitions g1^k and their limits. T1 of B2 (with K1's repair) carries the blank start from b0 to all other questions, with one returned helper. Step 3 uses products of at most m limits of repetitions, turned by half turns.
- For the bare contacts alone NUR is too weak (real bits with the controlled reflection).
- Without exact limits: "no such contact comes arbitrarily close to it".
- With the version for all questions T1 isn't needed.

## What the entry (Undo) does
Contacts that can't be undone aren't covered. **Pairs only, no full world:** take quantum pairs with an idle number h, |h| <= smallest eigenvalue of the density matrix (B, round 2); half turns send h to −h; undoable contacts leave h alone up to sign. h = 0 when a cell is sharp. Add two contacts that can't be undone: k stores a visible number, (rho, h) -> (1/4, <ZZ>/4); k' shows it, (rho, h) -> (1/4 + h ZZ, 0). Both keep the body (chk5.py: eigenvalues 0 and 1/2 at h = +-1/4). Then h matters, (Count) doesn't remove it, and LT fails for the pair. Whether this extends to n cells with principle 5 I didn't check. So "every contact can be undone" is probably needed when principle 4 is dropped.

## Quoted results
Closed subgroups of the matrices are Lie groups; invariant scalar products; SO(m), m >= 3, acts irreducibly on R^m, also over the complex numbers, hence also the product of two copies on n (x) n'. All textbook. **Not used:** result 18, statement 2.11, the classification of Masanes, Mueller, Perez-Garcia and Augusiak, principle 6, roundness. (The step from LT to quantum bits still quotes results 39 and 40.)
