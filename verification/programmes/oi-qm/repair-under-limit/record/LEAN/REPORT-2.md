# LEAN, stage 2: law KICK keeps the limit
All three points are proved (label LEAN: no sorry, no native_decide, standard axioms only). Files Kick.lean, Swap.lean, Known.lean; 130 of 200 s used in all.

## 1. Kick.lean: the gap is closed for the digit part of KICK
**The law in the file.** Pairs (x,p) in slots, tokens with one digit each. Contacts: gate on two pairs (BUILD's B1, any two amounts), turn, shift, "show". Showing pair i with a fresh token: x becomes a fact and stays, p and the token's digit change places, the token is used. A used token does nothing, for ever. `contacts_undone`: every contact can be undone.
**Plans.** Any finite decision tree: every next contact, amount and token may depend in any way on all facts so far. Nothing is asked of a plan; it may try used tokens. Who meets whom is free.
**Start.** Any finite field, q values. n message pairs, any number of other pairs and tokens. Known: the x of every other pair (any values). Open and evenly counted: the message, the p of every other pair, all token digits. The pairs may be spread over the slots by ANY pairing-keeping code C.
- `asked_compatible`: along every branch the shown digits, taken back to the start, are compatible with each other. Reason in one line: every shown digit ends in the x place of a used token, in one pairing-keeping picture of the whole. This works with the real exchange, not with the bare contact I warned about.
- `run_eq_iff`: the history tells exactly the values of those digits, no more, though all contacts depend on facts.
- **`kick_after_history`**: after every history of facts, any guess of the message is right in at most the fraction q^-n of the starts that fit.
- **`kick_names`**: any rule from facts to messages is right in at most the fraction q^-n of all starts. Rule and plan may be made with the known x in view.
- Not needed: that shown digits are compatible with the known x of the helpers. (It fails, by hand: a gate can show x + p of a helper.)
- `control_token`: one plan (probe shown, gate, probe shown, turn, record shown) shows 0, x, p - d, where d is the digit of the FIRST token. d known: both digits are facts. d open: p stays hidden. `control_token_returns`: a second exchange with the same token brings the partner back.

## 2. Swap.lean: the repair is the spy (OPP Theorems 1 and 2, any types)
- `content_is_fact`: if for every good block the facts of the repair name the difference between what stands in place i and the right content, and the right content there is known, then one rule names the foreign content from the facts. No digits, no linearity, no one-to-one law needed. Control: facts that name only the place aren't enough.
- `block_is_fact`: one known cell going round the places l, each time exchanged for the cell taken out: if a good block is fixed by its cells at l, the shown differences fix the whole block (contents in any group).

## 3. Known.lean: the price of known digits
- `known_price`: X known supply digits, Y any compatible part of X: dim K_M <= n + (dim X - dim Y). `price_reached`: n = 1, X a fully known pair: K_M has dimension 2 = n + 1. This is about dimensions, for one branch.

## Only modelled or not proved
- By hand: the list of contacts, tokens useless after one use, all open digits even and independent. Places, flights, counters as numbers, further facts and pushes are left out; facts are the list of shown values, and any computing with them is allowed.
- A disturber is a shift in the plan. If its amounts are unknown but independent of the open digits, the bound holds for each choice of amounts, so also on average; that last step is by hand.
- That the five-cell code is a pairing-keeping C with known x = S is known, not checked here. Not in Lean: that a cycle repairs, that late answers are exact (BUILD's tests), RAIL, OPP's Theorem 3(b), statements in bits, its corollary on H(k), the use of `known_price` for whole plans.
