# K2, verdict 5: A's joined result (A/PROOFS3.md, with D/PROOFS2.md sections 1, 2)
Not a blind check this time: A's text was open before I wrote OWN5.md. Each step was redone by hand; chk5.py is mine. No Lean.

| | Verdict | Label |
|---|---|---|
| 5.1 | CONFIRMED WITH CHANGE (helper and frame named) | theorem: a blank recorder from one observed kind of link |
| 5.2 | CONFIRMED WITH CHANGE (as in verdict 4) | weaker, testable assumptions; sufficiency |
| 5.3 | CONFIRMED, exact bound added | |
| 5.4 | CONFIRMED | counterexample |

## Corrected wording
**5.1** > Principles 1 (more than one state is enough), 3, 5; for every sharp question a contact with b, c, e, f, in either role for any two cells; sequences, limits, fresh cells. If ONE of these contacts, applied to ONE fresh sharp cell and its perfect start, leaves a pair whose joint single-cell statistics no mixture of products gives, then every sharp question has an undoable law of the pair with b, c, d, e, f, with helper cells that come back unlinked and unchanged; and a cell has two or three numbers.
**5.2** > If moreover three sharp questions of one cell leave each other at 50:50, every contact of two cells in the world can be undone, and all observation is by laws, fresh cells and single-cell readings (what these never tell apart counts as the same), then a cell has three numbers and single-cell readings fix every state of every group.
**5.3** > It is enough that |e_i(x_j) - 1/2| < 1/4 for all three pairs of sharp questions. 1/4 itself isn't enough: three lines at 60 degrees in a real quantum bit. (Two numbers: two of three lines are within 60 degrees, so |cos| >= 1/2 and the deviation is |cos|/2 >= 1/4.)
 This holds for exactly sharp states and questions of one unlinked cell. If the states only have length at least 1-d (centre 0, sharp 1), the bound is (1-d)/4.
**5.4** > In world T with D >= 3 the law "contact, turn about a, contact" leaves all joint single-cell statistics of every state of the pair unchanged, but one further contact shows it. The counting rule speaks of all later laws, so it doesn't remove such a law.

## Points pressed
- **Linked recorder.** Undoing U with a fresh cell in a applies exactly the inverse of what the first contact did, also when linked: E = 1. Right.
- **Odd repetition.** The reversal R on (recorder, one further cell) is -1 on visible directions, so its order part M is even; exponents tending to 1 on the connected and the odd part are odd. The extension converges along a subsequence. In the word the recorder is linked only to the helper, so one further cell is enough. Right. This truly removes "reversing twice does nothing".
- **Word.** -R2^-1 h(n) = h(Bn), so B has 2-power order on N_b: right. A suitable power reverses a direction of N_b and keeps b.
- **B = 1.** k = g^-1(n*v) is kept by R2 and its visible part is reversed: 0. It covers inverses, since the inverse of a universal contact is universal. Right.
- **One contact, one question.** Enough. u g gives the recorder back in r for a and a', so g(x*r) = u^-1(B1(x)*r), visible part a mixture of products. It needs Theorem C for the contact of F1 itself: right, this is where step 0 is used.
- **Returned helper.** First only for a fresh recorder; that is enough for all half turns; then X + S_b X = 2 D_b X gives the return for every pair state. No circle.
- **m <= 3 (D).** Two independent blank directions give g(n*c) = B(n)*(w-c) = B2(n)*(w2-c), so 0, against one-to-one. J tJt^-1 has m-2 blank directions and a perfect start. Short and right. UNEXPECTED: it replaces the quoted classification for the number 3.
- **Theorem 7.** Theorem 4 used "every recorder can fail" only for d and odd m >= 3. Right.

## Which rival falls where
World T (three numbers): F1; everything else of 5.2 holds. Real quantum bits: F2; everything else holds. World Y: 5. Classical bits: F1. So neither fact can be dropped. Whether Undo for ALL contacts can be dropped: open.

## Six tests
1 passes (F1 needs "no mixture of products", that is a Bell test). 2 passes in the weaker sense: an observer inside can confirm both facts with finitely many runs, free choice of readings and one cell assumed; that they must hold has no reason. 3 passes against 1, 3, 5 and the contacts: no equivalence is shown there; given Undo and Count too, equivalent to LT with more than one state, as any successful condition is. 4 passes. 5 passes: T; real bits. 6 passes together, each fact excludes one rival.
**Label: weaker assumptions that experiments confirm. LT is derived from two observed facts plus the frame; it isn't explained from being an observer.** This is stronger than "every recorder can fail" (verdict 4): F1 and F2 can be confirmed, that one only refuted.

## Most serious objection
The exact part of the hypotheses is not observed: undoing without any loss for every question, principle 3, limits. Only F2 (and F1, by its gap) is shown to tolerate errors; no error bound for the conclusion LT is given.
Known? Bell violation excluding T-like models and three complementary questions excluding the real plane are standard. The theorem I don't know from the literature. m <= 3 by this short argument: not known to me.
