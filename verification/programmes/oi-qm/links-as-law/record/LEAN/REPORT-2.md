# LEAN card 2: three alike cells, even start, joined links, kinds of cells
Four new files; no errors, no sorry, no native_decide, only propext, Classical.choice, Quot.sound. About 45 processor seconds for card 2. "Result" is LEAN, "By hand" isn't.

## 5. Three alike cells force the reversal (`Three.lean`)
**Premises**
- (R) Contact rule up to a sign for three two-valued cells. Questions that go together have results that multiply to the combined result, up to a sign. The sign is fixed (not state-dependent), the same in either order, and consistent when three questions that go together two by two are combined.
- (Z, K) For each two of the three cells the law allows a pair whose x, p and y results are opposite with certainty (`Opposite`). The three pairs needn't exist at the same time.

**Result** (`three_alike`). Every pair of the three cells has the reversal.
**Way.** For a pair let a = sum of the signs of xx, pp, yy and of (xx)(pp). An opposite pair has a = 1 (`opposite`). Three-cell formula: a(AB) + a(AC) + a(BC) = reversal (`formula01`, `formula02`, `formula12`, eight uses of the rule for three questions each). So 1 + 1 + 1 = 1.
**Controls**
- `control_one_pair`: ordinary digits, B's answer y carrying the other name. The rule holds, results are definite, AB is opposite and so is BC, but not AC. No reversal. So even **two** of the three pairs aren't enough.
- `control_quantum`: the quantum law meets every premise.
- `ordinary_impossible`: with definite results for all questions the three cells can't be opposite two by two.

**By hand.** Which questions go together. That y is a combined question that obeys the rule. That "opposite" is certain for all three questions. That a real pair with this property exists. (R) carries most of the quantum content, as PRICE says; the theorem doesn't explain (R).

## 1. and 4. Even start and early asking (`Even.lean`)
**Result.** For *any* game, not only the nine questions: if A's acts are one-to-one and leave the start unchanged, the score is at most that of fixed answer sheets (`even_start`). All states equally likely: at most 8 of 9 (`nine_even`). The acts may change anything, also far away.
**Early asking** is the same theorem for an act that hasn't reached B yet: at most 8 of 9 for any start (`nine_early`).
**Control** (`control_blank`). One blank link cell with three values and three even shared digits; A's act adds her row number to the link. 9 of 9, and B's single answer has chance 1/4 for each of four results, whatever A's row. The same machine with an even link: 6 of 9.
**Compared with CRIT 2d:** it is the general form: any start that A's acts leave alone, any game.

## 3. Two links joined: S + S' <= 6, also for correlated links (`Joined.lean`)
**Result** (`sum_six`). Premises:
1. chances are not negative;
2. each link's values depend only on its own two questions;
3. xx and pp of the two near halves can be asked together, and each agrees with separate asking;
4. whether these two joint answers agree doesn't show the far choice.

Then S + S' <= 6. The links may be correlated in any way.
**So** two links with 4 are impossible, and two alike links have at most 3. **4 beside 2 isn't excluded.**
**Controls.** 3 and 3 pass all premises (`control_three`), so 6 can't be lowered. Two links with 4 meet all but premise 4 (`control_four`): then the two joint answers show the far choice with certainty, near side alone (`agreement`).
**Compared with last round:** for independent links S·S' <= 8, so 2.83 for alike ones. Correlation raises the limit from 2.83 to 3 under these premises. Independence is therefore really needed for 2.83 in this argument. (The value 3 was calculated last round; now it is proved to be the exact limit of this one test, not of all conceivable tests.)

## 2. The reversal belongs to the single cell (`Kind.lean`)
**Result.** Any set of cells. The usual square on cells i, j is reversed exactly if the turn of cell i flips an odd number of its answers x, p, y (`reversal_is_flips`). So all cells are of one kind (`one_kind`) and all pairs agree (`one_reversal`). ALT's argument is right.
**Premises.** Answers of separate cells add up without a sign; products are the same in either order; a turn keeps products up to its flips and doesn't flip answers of another cell. The pairing contact isn't needed.
**Controls.** Both kinds occur: quantum (flips y only), ordinary (flips nothing).
**Together with `Two.lean`:** one bit for the whole world, from turns alone; with the pairing contact each pair is completely ordinary or completely quantum.

## Not shown
- That a law with links obeys (R), or why. That is the open point after this card.
- A full classification of questions on three or more cells (CRIT and ALT have it by program for 3 and 4 cells).
- ALT's plan with S = 2.5: not checked.

**Expectations** (SHEET-2.md, hashed before the runs): all came out. Items 3 and 5 were derived on paper before, so they aren't blind. Not expected: two opposite pairs out of three still fit ordinary digits, although that follows at once from "hands".
