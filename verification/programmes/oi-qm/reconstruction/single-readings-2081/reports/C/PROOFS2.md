# C, second task: the blank start from PD
Words as in PROOFS.md. PD(n): two different fully known states of n cells differ in the joint statistics of single-cell readings. y' = 2c - y. V0 = directions of a cell (total 0). N_b = {n in V0 : e_b(n) = 0}, not 0 because K isn't a segment. *Hidden* = every joint single-cell reading is 0.

**Frame used.** Finitely many numbers; compact convex bodies that span; products; conditional states; fresh cells; contacts can be composed, repeated, and limits taken; any ordered pair of cells i < j may have a contact (no exchange of the two roles is used). No dimension count, no roundness, no half turn before Theorem 9.
**Standing hypotheses H0.** Principles 1, 3, 5; for EVERY sharp question a contact with b, c, e, f.

## Lemma L (what PD does)
PD(n), and s a symmetry of the body of n cells that keeps all joint single-cell statistics. Then s = 1. *Proof.* For fully known x, s x is fully known and alike x, so s x = x; these x span. QED
So PD gives "nothing covert" for one-to-one laws that keep single-cell statistics, and principle 4 for sequences of symmetries. (For a law that is only known to return products, LT-like information is missing: it might make something hidden visible.)

## Theorem 8. H0 + PD(2) => every sharp question has a contact with b, c, d, e, f, with at most one fresh helper that is returned
"Returned" is shown for a fresh recorder, with the cell linked to anything; Theorem 9 uses only that.

**0. Two cases (Theorem C of B1, checked).** For each question a: some contact built from g by correction and repetition (or a limit; choose the repetitions so that the extensions converge too, all symmetry groups being compact) has b, c, d, e, f; or some odd repetition gives a *universal* one: a*y -> a*y, a'*y -> a'*y'.
If at least one question b has d: T1 gives every universal question a the law a*x -> a*x, a'*x -> a'*S_b x with one helper; blank b, record on N_b. T1 needs only H0. Done. **From here all questions are universal.** g_b is the contact for b.

**1. Reversals.** With cell i in a or a' a contact i -> j acts on cell j, also when j is linked to one further cell: by 3 cell i stays unlinked, so this action is a symmetry of the body of the pair (f for the inverse). Call it E_j (cell i in a) and R_j (cell i in a'). By 5, given any reading of the third cell, E_j does nothing to cell j and R_j reverses it. So E_j and R_j R_j keep all joint single-cell statistics. By Lemma L for pairs **E_j = 1 and R_j R_j = 1**, and R_j doesn't depend on a. R_j carries hidden to hidden, and it reverses factor j on products.

**2. The word (B2-helper T2).** Cells 1, 2, 3 (cell, recorder, helper); first to last: C13^a, C12^a, (C23^b)^-1, (C12^a)^-1, C23^b. Cell 1 in a: cells 2, 3 get g E_2^-1 g^-1 E_2 E_3 = 1. Cell 1 in a': they get F = g R_2 g^-1 R_2 R_3, g = g_b. On b*y and b'*y one checks step by step that F gives them back. So the chance of e_y on cell 3 after F(x*y) is affine in x, at most 1, and 1 at b, b', so 1 at c and everywhere; by 3 F(x*y) = B(x)*y, with one B for all y (linear in y). F is one-to-one, so B is a symmetry of K, with B b = b.
For n in N_b put h(n) = g^-1(n*c). F(n*c) = B(n)*c says R_2 h(n) = -h(B n). R_2 R_2 = 1 gives h(n) = h(B B n), and h is one-to-one: **B B = 1 on N_b.** So B = 1, or B n = -n for some n in N_b.

**3. B = 1 for every b and also for the contacts g_b^-1 is impossible.** (g_b^-1 is universal as well.) Use the word with g^-1 in place of g: F = g^-1 R_2 g R_2 R_3 = 1 on products. Let n be in N_b, y sharp, t(y) = g(n*y).
 - *t(c) is hidden.* Take e_y on the recorder. "e_b yes and e_y yes" after g(x*y') is affine in x, not negative, 0 at b (recorder in y') and at b' (cell says no), so 0 for all x: given e_y the cell is in b', with a chance that depends on e_b(x) only. So t(y') shows nothing on the cell given e_y. The same for t(y) (given e_y the cell is in b). So t(c) = (t(y) + t(y'))/2 shows nothing given e_y, for every sharp y. The e_y separate cell states, so they span all readings: t(c) is hidden.
 - *t(v) is hidden for v in V0.* From F(n*v) = n*v and R_2 R_3 (n*v) = n*v: R_2 t(v) = t(v). By the first point (given e_y or e_y', added) t(y) shows nothing on the cell alone; nothing on the recorder alone, which is in e_b(x) y + (1 - e_b(x)) y'. So the visible part of t(v) lies in V0 x V0, where R_2 is -1. R_2 keeps hidden and visible parts apart. So the visible part is 0.
 - *Contradiction.* Let x = c + s n be the sharp state in direction n, x' = c - s n, y sharp. x*y and x'*y are fully known (a part of a mixture would show x and y, so by 3 it is the product). So g(x*y) and g(x'*y) are fully known; they are different, and their difference 2s t(y) is hidden. Against PD(2).

**4. End.** So for some b (or its inverse contact) B n = -n for an n in N_b. For EVERY question a the word W is a*x -> a*x, a'*x -> a'*B x, helper back in y. b holds (contacts 1 -> j keep e_a, contacts 2 -> 3 don't touch cell 1). Blank: b. Record: the sharp r in direction n, B r = r'. e, f: each letter can be undone, also when linked. *Helper:* recorder fresh in x2, helper fresh in y, cell 1 linked to anything: the chance of e_y at the end is affine in the state of cell 1 and 1 for a and a', so 1; by 3 the helper is linked to nothing. The same for the undone word on (cell, recorder in b or b', helper in y), since B b = b. QED

**Where it fails, as it should.** T: step 3, g(x*y) and g(x'*y) are alike. Classical bits: N_b = 0. World Y: step 1, principle 5. Real quantum bits pass, and there B = -1 on N_b [word.py, exact].

## Theorem 9. H0 + 6 + PD give n quantum bits
6 in a form without d: for one sharp a, the map x -> 2(e_a(x) a + e_a(x') a') - x of a free cell (it reverses what is at right angles to a) is one procedure of a free cell done twice.
*Proof.* Theorem 8 gives for each a a law W with d. Steps 1 to 4 of THEOREM.md and steps 1 to 7 of Theorem 1 use the recorder only fresh, in w, w', r, r' (w = b), and the undone contact only on (state)*w; there the helper returns, also when the cell is linked. So Theorem 1 holds: LT for all n if PD(n) for all n. Then 1, LT, 5 and the ORIGINAL two-cell contacts with b, c, e, f are the hypotheses of `three_conditions` (Lean, Few), which gives n quantum bits (with its frame: a world of cells, regrouping). QED

## Corollary 10. Pairs are enough if silent numbers don't count
*Silent*: 0 in every test made of fresh cells, the available laws and single-cell readings. Hypothesis: states that differ only by something silent count as equal. Then PD(2) is enough in Theorem 9.
*Proof.* Theorem 8 and Theorem 1 for R = one cell use PD(2) only and give LT for pairs. Let z be hidden in n cells. A contact on cells i, j: given single-cell readings on the others, the pair vector is hidden, so 0 by LT for pairs, and stays 0 (5). So z stays hidden under all laws; z times fresh cells is hidden too. So z is silent, z = 0: LT for n. QED
Without that hypothesis PD(n) for n >= 3 is used in step 7 of Theorem 1; whether it is needed: open.

## Remark 11. Without principle 6
H0 + PD still give: K is a ball with d >= 2 numbers. If d is odd, everything goes through and d = 3. So only d even remains besides quantum bits. Real quantum bits (d = 2) occur. That d = 4, 6, ... don't occur would follow from result 42 of Round 2 (principle 4 for all laws; quoted, not checked here; Lemma L gives principle 4 for one-to-one laws only).

## Remark 12. P in place of e and f
Open. In A3 the limit law P = P^2 returns every product and sends fully known states to fully known ones. PD would give P = 1 if P x were alike x. That needs "P doesn't make something hidden visible", which isn't shown (in real quantum bits single contacts do make hidden things visible). World R isn't a counterexample, since it violates PD.
