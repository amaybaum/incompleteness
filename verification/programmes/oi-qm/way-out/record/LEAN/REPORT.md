# LEAN, round N9: good stirrings exist (exponential version)
Whole.lean (all, imports N8's KickBase) and Stir.lean (the same without KICK): rc=0, no `sorry`, no `native_decide`, only propext, Classical.choice, Quot.sound. 67 of 180 s.
## Results (LEAN), in the order of the card
**a) First choice** (all one-to-one maps of a finite set X)
- `products`: for any f ≥ 0 the mean over all one-to-one maps of a product of values is at most the product of the means. So drawing without putting back is no lumpier than with.
- `few_bad`: numbers c between -1 and 1 with sum 0: at most the share exp(-y²/(2|X|)) of the maps gives a sum ≥ y over any fixed set. This is the exponential count (Hoeffding), not the second moment.
- `one_for_all`: a family smaller than exp(y²/(2|X|)) has one map that passes every test.
**b) One tick, then T ticks** (V = states of window and outside, Q = store states, window included)
- `next_stirring`, `good_stirrings`: if 2·|A|·V·(V!)^T·exp(-(d/V)²Q/2) < 1, there are T stirrings, chosen one after the other, d-good for EVERY one-to-one plan and EVERY known start of the outside. Plans may be made knowing all stirrings.
**c) Joined with Frame**
- `protection_exists`: Q·ε² ≥ 2T²V²((VT+2) ln V + 1) is enough for a total difference ≤ ε at every tick up to T.
- `protection_in_bits`: outside with window m bits, store N bits, 2^τ ticks, error 2^-e, m ≤ 2^l: **N ≥ 3m + 3τ + 2e + l + 3** is enough. Example in the file: m=41, 2^20 ticks, error 1/128: 206 hidden bits. Life at least about 2^((N-3m-2e)/3).
- `one_law_with_clock`: one unchanging one-to-one step on store and clock (T positions) does it too.
- `limit_survives`: any guess right with chance g in the ideal world is right with at most g + ε.
**Beyond the card: the premise of N8 is gone**
- `ideal_counts`: the ideal world is the world of fresh digits, each used once.
- `ideal_limit`: in the ideal world KICK's contacts keep the limit, at any time.
- **`whole`, `whole_in_bits`**: n records open in both digits, other cells with x known and p open, memory of fixed size in a known state, store uniform and hidden. There are stirrings such that every reversible plan with KICK's contacts names all n records from its memory after T ticks with chance at most q^(-n) + ε. Same condition; m counts window, all cells, facts and steering.
  Example: one record, five more cells, 4 facts, 4 steering states (19 bits): 139 hidden bits, 1,048,576 ticks, chance ≤ 1/2 + 1/128.
- `control_no_stirring`: same rules, store = window alone, not stirred: both digits with chance 1 after three ticks.
## What a plan may do in `whole`
At each tick: any gates, turns, shifts, chosen from the steering part of the memory; exactly one contact; one fact place gets x added; then any one-to-one change of the whole memory. All may depend on the tick.
## Not proved
- Only EXISTENCE: arbitrary tables, one per tick (or one table with a clock). Nothing on simple, local or clockless rules, and no example of a good stirring.
- N > 3m is enough; that it is needed isn't shown. A plan that keeps all T facts has m > T, so for diaries this gives linear life only, as it must.
- Erasing, clean digits brought in, waste sent off (Theorems B and C) aren't covered: plans are one-to-one.
- Two contacts without a stirring between, contacts with the rest of the store, noise on the clock or on facts: not covered. Copying p by other means isn't among the contacts.
- The start of the outside is known except for the record and the p's; the store is exactly uniform and independent of it. All this is written in by hand, like KICK itself.
- "Chance" is a count over equally likely starts. `whole` speaks of all n records at once and on average over histories, not of each single history (Join does that, for fresh tokens).
- Repair isn't in `whole`: gates that repair are allowed plans, but nothing says that repair goes on; clean digits run out (N8, Order.lean).
