# Ratio 1 is needed (coordinator, 16:29 UTC; checked by the critic, `CRIT/REPORT-3.md`)
**Claim.** Closed store, N hidden digits, ANY law (non-linear, changing, one-to-one or not). Outside starts known. Observers with room for N digits plus a few cells and the clock foretell almost every kick in the long run: over T ticks the expected number of wrong forecasts is at most N ln q, whatever the law. So the share of protected uses is at most (N ln q)/T.
**Proof.**
1. Fix a plan. Everything ever read is a function of the hidden start. So at each tick at most q^N different histories are possible. A history can be kept as its number in the list of possible ones: N digits are enough for ever (not one digit per reading).
2. The update (old number, new digit) -> new number is one-to-one on what can occur, so it needs no erasing: it extends to a one-to-one map of the memory together with the digit's cell.
3. Entropy: the sum over t of H(w_t | history before t) is at most H(start) = N log q. The best forecast is wrong with chance f_t <= H(w_t | history) in natural units, because H >= -ln(max p) >= 1 - max p, averaged over histories. So the sum of f_t is at most N ln q.
4. If a kick is foretold, KICK's control attack opens both digits of the record. (Lean control with tables 0.)
**With Theorem D:** N >= R + small terms protects for a time exponential in the difference; R >= N + small terms fails after about N ln q wrong guesses. So **ratio 1 is a sharp border**, up to terms growing like log T.
**Single records.** `whole` for n >= 2 speaks of all records together. Use it with ONE record and count the others among the cells with x known: a plan stays a plan under renaming, and the tables are good for all plans at once. So the same tables bound each single record: both digits named with chance at most 1/q + eps, even if the x of all others are known.

## After the critic's check
- **Confirmed: ratio 1 is needed** for opening records, for any closed store with a known law, computing not counted. Sharp border: R >= N + 7 opens a chosen record; N >= R + small terms protects.
- **Step 4 above is wrong as written.** Right attack: keep the last window digit w unread in a reader, let it touch the record, show the reader (x_r becomes a fact), turn and show the record (p_r - w becomes a fact). Both digits are named exactly when w is foretold.
- **Missing premise in step 1:** observers hold the window during the attack and feed known digits (one cell can always feed 0).
- **Withdrawn:** "share of protected uses at most (N ln q)/T". Proved is one record at the best tick, or one per block of ticks.
- **Better count:** plurality forecasts make at most N log2 q errors for every start. Lean: `Need.lean`, `few_wrong`, `few_wrong_bits`, with a control that reaches the bound.
