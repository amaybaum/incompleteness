# LEAN, N11 task 3: smallest cases of the exclusion
**Result: in the cases examined, one decision contact added to KICK's contacts opens the record completely, for every start. Without it no plan does.** File `Exclude.lean`, output `Exclude.out`: rc 0, no `sorry`, no `native_decide`, standard axioms only. About 37 of 170 s. Expectations written first (`SHEET.md`, `SHEET.sha`); E1-E3 all held.
## World (KICK's own definitions, from KickBase)
Cell = (x,p) mod q. Contacts: gate, turn, shift, plus ONE extra kind that may act on any different cells. A show makes x a fact and exchanges p with the unknown digit of a fresh token; a spent token does nothing. Start: record with both digits open; every helper has a known x and an open p; token digits open. `Opens` = one plan and one way to read its facts give both digits of the record right for EVERY start.
Sign chosen: x stay, p_i -= dS/dx_i.
## Checked by the kernel (LEAN)
1. **Three-cell contact, S = x_a x_b x_c, every prime q** (`triple_opens`): with q+1 helpers and 2 shows, one fixed plan has as its facts exactly [x, p] of the record.
   How: products with x are chained through helpers until one holds x^q, then the chain is undone. The kick left on the record's p is q * x^(q-1) * (unknown digit) = 0 mod q, and x^q = x. So the record comes back untouched, with a readable copy of x. Turn and show it: p.
2. **Guarded contact, S = f(controls) * x_a * x_b, q = 2** (`guarded_opens`): opened for EVERY number n of controls and EVERY guard f that isn't constant, with n+1 helpers and 3 shows. Special cases: `copies_all_one` (all controls 1, n >= 1), `copies_all_equal` (all controls agree, n >= 2).
   How: a guard that isn't constant changes somewhere under ONE flip. The other n-1 controls are helpers set to that place; the flipped control is a helper turned so that its unknown digit controls. Facts: x, p+b+ax, b+ax (a, b unknown); the last two add up to p.
   So the cost of faking the copies is one known helper per copy, and always three shows.
3. **Control** (`pairing_never_opens`, `pairing_keeps_limit`): with gate, turn, shift and shows alone no plan does it, also none that reacts to facts; any finite field, any number of helpers and tokens. Taken from N8's `kick_after_history`.
4. **Side by side** (`border_of_decision`): bits, one record, three helpers, two tokens: without the three-cell contact never, with it yes.
5. `one_cell_no_decision`: all 24 rearrangements of one cell of bits are affine. A decision with bits needs at least two cells.
## By hand (premises, not derived)
- Observers can use the extra contact on the record and on their helpers, at will and with cells of their choice. In 2 they also choose what the controls hold. Both attacks rest on this.
- The law can't tell a control that is a fact from one that isn't. A rule "only facts may steer" would stop attack 2; this file doesn't say how a law could enforce it.
- dS/dx for a control bit means: f with control 1 minus f with control 0.
- The form of a show, and the fresh unknown tokens.
## Not proved
- Class C as a whole. Only the two forms above are covered: three-cell product (all primes) and guarded pairing (bits, all n, all f). Guards for q > 2 are not covered.
- Item 4 of the card: an arbitrary non-affine rearrangement of TWO cells of bits. Not attempted in Lean.
- Nothing about contacts that aren't available everywhere, or about cells that hold no pair.
Nothing here says that OI or quantum mechanics is derived or refuted.
