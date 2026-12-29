# LEAN, N13: two pairs asked jointly
All five expectations of SHEET.md came out. File `TwoPairs.lean`, output `TwoPairs.out`: no errors, only propext, Classical.choice, Quot.sound; no sorry, no native_decide. 139 of 190 processor seconds (60 lost in one slow first run).

**Results (all LEAN; "no question on both sides" has mean 1, `c 0 0 = 1` in the file, is assumed, |c| <= 1 is not)**
1. *Two equal pairs* (`equal_pairs`, `limit`): if the 16 chances are >= 0, then xx²+xp²+px²+pp² <= 1 + YY² - Y1² - 1Y² <= 2, so |S| <= 2 sqrt 2. The task's extra condition |YY| <= 1 isn't needed: it follows from the 16 chances (`YY_le`).
2. *Two different pairs* c, c' (`two_pairs`): |sum of the four c·c'| <= 1 + YY·YY' - Y1·Y1' - 1Y·1Y', and YY·YY' <= 1.
3. *One quantum pair is enough* (`limit_from_quantum_partner`): a pair that can be asked jointly with ONE quantum pair (xx=xp=px=-pp=1/sqrt 2, YY=1) has |S| <= 2 sqrt 2. Two equal pairs aren't needed then.
4. *The formula is forced* (`chance_unique`, `chance_means`): these 16 numbers are the only ones with the means m(P,Q) = c(P,Q)·c'(P,Q). `means_multiply`: for independent pairs the mean of a product question is the product of the means.
5. *Additive sign* (`additive_limit`): YY = +s t for {xx,pp} and for {xp,px} gives |S| <= 2 with ONE pair already.

**Controls (LEAN)**
- Quantum: passes all 16 and reaches exactly 2 sqrt 2 (`control_quantum`).
- Value 4 (`control_four`, `tab_one_pair`): passes all 15 joint questions of one pair (9 with one question per half, 6 with two parities), but two such pairs asked jointly give one chance of -1/8.
- Family xx=xp=px=r, pp=-r, YY=1, so S=4r (`tab_passes`): two pairs pass EXACTLY if |S·S'| <= 8. So a pair with 4 passes next to a pair with 2. "Can be joined with some pair" is therefore not enough; the partner must be equal or quantum.
- Additive: the table with all results 1 reaches 2; the value 4 fails (`control_additive`). The same table (all results fixed in advance) breaks the twisted rule for one pair.
- Where the sign comes from (`quantum_sign`): if Z X = -X Z and Y = i X Z, then (XX)(ZZ) = -YY and (XZ)(ZX) = +YY. The quantum rule is used here and nowhere else.

**Put in by hand**
- a. The twisted sign, the same on both sides. This proof needs it because it uses one plan only. The limit 2.83 itself doesn't need it (REPORT-2, REPORT-4; pointed out by OPP). The sign decides whether more than 2 is possible: with the additive sign the limit is 2. Nothing here explains the sign.
- b. The parities xx and pp of two cells CAN be asked together, on both sides, and chances of the four results exist (>= 0).
- c. The parity asked jointly has the same mean as the parity calculated from two single questions.
- d. The two pairs are independent, and in 1 they are equal.
- c and d justify "the means multiply" for P Q with P, Q not 1; for 1 the mean is 1·1.

**Not shown**
- That a contact world must have a to d. Nor that passing makes a pair quantum: only S is bounded, and only this test was examined.
- By hand, not in Lean: for the additive sign the bound on the four squares is false (all results 1: the sum is 4), so the twisted sign is really used in the proof of 1.
- Whether three or more pairs restrict more: not examined. For S they can't, since the quantum pair already reaches the limit and is quantum for any number of pairs (QUOTED knowledge, not proved here).

**Reading.** What gives 2.83 is the joint asking of parities of two equal independent pairs, with chances >= 0. No-signal statements don't occur in the proof. The idea that joining pairs limits S is known from the literature on joint measurements and swapping; I claim no novelty and couldn't check it without the web.
