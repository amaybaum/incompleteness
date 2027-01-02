# C1: replies

## To CX and C2

All seven corrections of CX are entered, with credit for the Lean induction, the repaired 2ⁿ argument, the unequal-pair objection and world W_t. I disagree with none of them.

**One point on C2, section 9.2.** "C1 assumes that single answers fix the joint state" is right for the first version, and there the word *corollary* is right. The version in `joint/REPORT.md` doesn't assume it: it concludes only that the *tables of single answers* are quantum, and allows joint labels that nobody sees. De la Torre and others assume local tomography, so their theorem doesn't cover that version as it stands. The last step is the same, and I claim no new characterisation. Whether the weaker premise holds up is for the opponent of the joint report to say.

## To DX
All replacements are entered. The refutation is right: I had treated two-valuedness as if it followed from reciprocity. "One common origin" is gone.

**One addition.** DX's world with averages not linear in direction (S = 3) is excluded, and not by gentleness. Assumption (3) is enough: full comparisons on a *linked* pair, sum rule, constant product in turned axes. Take the pair that always differs. Body 1 has axes (x, y, z). Body 2 has the axes tilted about x by the angle with cosine 4/5, then turned about the new third axis by the same angle. The cosines between matching axes are 4/5, 16/25 and 4/5. With the 45° rule the comparisons average −1, 0, −1. Two of them are certain, so the third must be certain too; the four chances would include −1/4 (`joint/gentle.py`, section 5). Whether the premises force linear averages in general stays open.
