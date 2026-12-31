# Cross-check of D/PROOFS2.md by C
Own attempt fixed first (OWN3.md). I didn't read A/PROOFS.md or D/PROOFS.md; where D quotes them I used my own route or Round 3 (READ). Besides D/PROOFS2.md I also opened D's TASK2, REPORT2 and c2.py, which my task doesn't name. No new computation.

| Section | Verdict | Label |
|---|---|---|
| 1. m is 2 or 3 | **CONFIRMED** (same lemma found independently) | theorem from the listed conditions; no explanation |
| 2. F1 + F2 + NC | **CONFIRMED WITH CHANGE** (wording, one hypothesis named) | weaker assumption |
| 3. 5/6 | **CONFIRMED**, quantum theory assumed | consequence of quantum theory |
| 4. Real systems with three states | **CONFIRMED WITH CHANGE**: the conclusion drawn is too specific | counterexample |

## 1. At most three numbers
- *Lemma.* Correct. It uses b, e, m >= 2 and one recording start (for B' = -B). g(n*c) = B(n)*(w-c) = B2(n)*(w2-c) with w2 not on the axis of w forces both to be 0, but B is one-to-one.
- *The contact J with JJ = 1*, quoted by D from A, follows from the lemma itself. V is an orthogonal map with r -> r'. Odd powers and limits remove parts of infinite and odd order. If an eigenvalue of order 4, 8, ... were left, an even power would turn it into -1 and both r and the old blank axis into +1: a contact with two blank axes, forbidden. So JJ = 1 and J is +1 on ONE axis only. This stays a contact of two cells: **no returned helper is needed.** (Starting from T1's law also works, but only with K1's repair, see next point.)
- *A point D passes over.* The m-2 extra blank starts are not blank in the first contact (J reverses them). So between the two contacts the recorder is linked to the cell, and the turns and any helper act on a linked recorder. Turns: their partners end sharp with certainty also then (steps 2, 3 of THEOREM.md), so they are unlinked. A T1 helper: returns by K1's argument X + S_b X. Both hold, the proof stands.
- "Quarter turn of the plane (e, f)": is a product of two half turns. Fine.

## 2. F1, F2, NC
- *F1 in quantum bits:* true, for x at right angles to a and r perfect the pair is maximally linked (correlations 1, -1, 1, Bell 2.83). It is existential (one contact, one x), as it must be.
- *The word u g1:* available: g1 = g followed by a contact with a fresh cell in a run backwards; u = an odd power of g1. V'' = -V, V'' r = r. g''(x*r) = B(x)*r, so g1(x*r) = u^-1(B(x)*r). Correct.
- *The step to "invisible":* T3(i) of B2 needs B = 1 for the words made with u AND with u^-1, for the question of F1. This holds under "no question has d". It also needs that a contact with the control in a does nothing to a linked recorder; that is NC as well, not only "reversing twice". To add.
- *What F1 must say:* "the statistics are those of no mixture of products". Bell value above 2 is sufficient for it.
- *From d to LT:* my own route: d half turns about perpendicular axes return every product and reverse everything hidden; NC, for that law beside any cells, gives LT. So A's theorem isn't needed.
- *Name the hypothesis:* NC is a full assumption here, for groups of all sizes. "Two facts replace NUR" is right, "two facts give LT" is not.
- *Bell experiments:* they show links stronger than chance, by single-cell statistics. They show F1 only if the link was made by a contact that also records perfectly, keeps the statistics and can be undone, from two unlinked cells. Experiments with controlled gates do that, up to errors; those with pair sources don't.
- **Principle 1 is needed here too.** The real three-state systems of section 4 also have NC, F1 and F2 (three real vectors with squared overlaps 1/2 exist: Gram determinant 1 - 3/2 + 1/sqrt 2 > 0), and LT fails.

## 3. 5/6
Checked by hand: M -> correlation -M on the opposite-answers pair, chance (1 + tr M)/4 >= 0, so tr M >= -1; averaged reversal (1 - tr M/3)/2 <= 2/3; total (1 + 2/3)/2 = 5/6; the half turn reaches it. The argument "real bits are a part of quantum bits, so no inequality catches them" is right for inequalities that all quantum procedures obey. "Best score exactly 5/6 in all worlds with (H), (4), NUR" rests on A's theorem, not checked here.

## 4. Real three-state systems
Checked: [w]^t[w] = |w|^2 - w w^t, trace gives 3/2, so w1w1^t + w2w2^t = 1/2: rank 3 against 2, impossible. LT fails (45 numbers against 36). But principle 1 fails there in several clauses at once: boundary states that are mixtures, no own question for them, no single opposite. The world shows that principle 1 as a whole carries weight. It does **not** show that "a single 'no' state" is the clause that does.

## 5. F1 + F2 against "every recorder can fail" (NUR)
| Test | NUR (with principle 4) | F1 + F2 (with NC) |
|---|---|---|
| 1 plain | yes, one sentence | F1 yes; F2 yes |
| 2 independent reason | none; can be refuted, never confirmed | none; but both can be confirmed |
| 3 not equivalent, given the rest | equivalent given the rest | same |
| 4 not circular | ok | F2: given section 1, "three questions 50:50" is "m = 3" in other words. The lower bound is put in by hand; only the upper bound is derived |
| 5 can fail | real bits, T | T (F1), real bits (F2) |
| 6 excludes both | yes, by one condition | yes, but by two separate halves; NC doesn't replace either |
**Weighing.** NUR is the better candidate for an explanation (one plain condition, both rivals). F1 + F2 is the better support (facts that can be observed). Neither has a reason of its own: both "weaker assumption". Not a physical derivation.

## Consequence for my own result. UNEXPECTED
Section 1 improves my Remark 11 (PROOFS2.md): 1, 3, 5, undoable records for every question and PD give d, so **a cell has 2 or 3 numbers without principle 6**; result 42 isn't needed for the count. Then F2 can stand in for principle 6: 1, 3, 5, b, c, e, f, PD, F2 => LT and quantum bits, with neither NC nor F1. The step for two numbers (that such worlds are real quantum bits) isn't shown by this.
