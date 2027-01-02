# LEAN card 2: |S·S'| <= 8 without a sign rule
`NoSign.lean`, `NoSign.out`: no errors, standard axioms, no sorry, no native_decide. 26 processor seconds. The proof idea is REUSE's (section 3). SHEET-2 (hashed, written after reading REUSE's proof, so no blind forecast) came out.

**LEAN**
- `product_limit`: for ANY tables c, c': chances >= 0 with sum 1 in the four plans, the 16 means c·c', and no signals give |S·S'| <= 8. No rule for YY is assumed. `equal_limit`: two equal pairs have |S| <= 2 sqrt 2.
- `control_reached`: every pair of tables xx=xp=px=r, pp=-r (S=4r) with |S·S'| <= 8 meets all premises, with every one-sided chance exactly 1/4. So 8 is reached: by quantum with quantum (`control_quantum`) and by 4 with 2 (`control_four_two`). The premises aren't contradictory.
- `four_four_fails`: for 4 with 4 no chances at all meet the premises.

**Is "no signals" really used? Yes, but only in one place:** the mean of the PRODUCT of one side's two parities must not depend on the other side's plan. `control_signal`: drop it, keep everything else, and 4 with 4 is possible, though every single parity stays a fair coin. The signal is then complete: Alice's product is +1 or -1 according to Bob's plan.
This differs from card 1, where no-signal isn't mentioned: there the fixed sign rule and the 16 one-table chances already contain it.

**Which premise fails for S = 4 (equal pairs)?** No single one by itself. The set can't be met together: with the 16 means and no signals some chance is negative.
**The joint question is needed** (`control_single`): if each half is asked only one question, two pairs with any tables (also 4 and 4) have chances >= 0, the right means and no signals.

**By hand:** joint asking of (xx,pp) and of (xp,px) on both sides; the parity asked jointly has the same mean as from single questions; independent pairs. Whether contacts that kick back force these is not proved here.
