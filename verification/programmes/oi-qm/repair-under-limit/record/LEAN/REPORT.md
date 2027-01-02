# LEAN: combined readings and the limit
All three statements are proved (label LEAN: Lean 4.33 + Mathlib, no sorry, no native_decide, standard axioms only). Any field K, also with 2 = 0.
Rebuild: `../run.sh LEAN 60 lean Combined.lean`, `... Limit.lean`. Digits are vectors, a state gives every digit a value.

## Two findings first
1. **w(L,X) = 0 is not needed** in Statement 2. A message digit m = l + x has l = m - x, so the supply part of l is itself a known digit.
2. **The bare contact v -> v - w(S,v)c doesn't guarantee that later readings are compatible**, so Statement 2 can't be applied to it as it stands. `control_bare_contact`: two cells, S = x1, c = p1 + x2, w(S,c) = 1. Afterwards p1 and p2 are compatible, but they show -x2 and p2 of the old state: both digits of cell 2. `control_bare_contact_one_cell`: the same with a plain reading S = x1, c = p1, as soon as COMBINED readings follow: p1+x2 and x1+p2 are compatible afterwards and show x2 and x1+p2; with x1 that is three of four digits. General formula: `later_defect`. Reason: the bare contact treats the emptied place as a fully known digit.
   Repair, proved: an exact exchange of the pair (S,c) with a token's pair (g,f) keeps the pairing (`exchange_keeps`, `exchange_moves`). The place of c then holds the token's f. If f is not known, Statement 2 applies; if g and f are both known, the limit fails (control below).

## Statement 1 (Combined.lean)
- `injective_iff`: for any S, c the contact loses nothing iff w(S,c) is not 1. `lost_iff`: if it is 1, exactly the multiples of c are lost. The card's sign is right.
- `seen_from`: for digits on U, the part on U of the whole contact is the contact with S_U, c_U.
- `keepsAll_iff`, in terms of states: "known are all digits outside U; after the contact all digits on U are read" fixes the whole old state iff w(S_U,c_U) is not 1.
- `no_free_lunch`: S touches two cells i, j (perhaps more), c is anything. For one of {i}, {j}, {i,j} the reading takes something from the set (S_U not 0) AND nothing is lost there. The clause "S_U not 0" is added: without it the card's conclusion can hold trivially, for a set that isn't read at all.
- `control_one_cell`: a reading inside one cell always loses its partner.
- Start condition to keep in mind: "nothing is lost on U" needs ALL digits outside U known, both of each pair. The limit below excludes just that. So the two statements don't clash; insiders gain only if they own fully known pairs.

## Statement 2 (Limit.lean)
- `known_compatible`: L compatible, X compatible, then the known message digits K_M are compatible. `known_half`: w nondegenerate on M, dim M = 2n, then dim K_M <= n. Alternating isn't needed for these two; A may have any dimension.
- `pulled_back`: readings that are compatible where they stand are compatible at the start, if the run keeps the pairing.
- Controls: `control_known_pair`: read x+x' and p-p' (compatible); supply pair fully known: K_M is everything. `control_reached`: with x' alone known one of the two digits is known. `cell_ok`: the usual pair meets the hypotheses.

## Statement 3 (Limit.lean)
Plan = decision tree: each shown value may choose the next digit. Finite field with q values; known supply digits have fixed values x0; every branch asks compatible digits.
- `after_history`: after any history any guess of the whole message is right for at most a fraction q^-n of the states that fit.
- `names`: any rule from histories to messages (it may depend on x0) names, averaged over the unknown part of the supplies, at most q^n of the q^(2n) messages.
- **The card's wording "number of histories <= q^n" is false** for one fixed state of the supplies: x+x', p-p' give q^2 different histories (`control_histories`). The count must be of messages named, not of histories.

## Written in by hand / not proved
Assumed: digits and readings are linear; compatibility of each branch's readings; a linear pairing-keeping run behind each branch. Not proved: that a particular law (contacts, damage, repair, tokens) gives such plans; nothing on repair itself. Messages and unknown supplies are counted evenly. For n > 1 no example that reaches the bound is given.
