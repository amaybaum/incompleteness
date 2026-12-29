# LEAN, card 2
All four points are done. Linear, Flat, Diary, Exchange: rc=0, no `sorry`, no `native_decide`, only standard axioms. I read STAND.md and the reports of BUILD and OPP, nothing else there.
## Checked by the kernel (LEAN)
**Linear.lean** (any field, any store of dimension N, law may change in time, one-to-one or not)
- `linear_store_breaks`: some digit among the first N+1 is a combination of the earlier ones plus known digits. Coefficients fixed by the law; true for every start and every feeding, also feeding steered by facts. `known_part`: the known digits need only what was fed in before.
- `steady_store`: if the law stays the same, EVERY digit from the (N+1)-st on is known from the first N (Cayley-Hamilton).
- `probe_open`: KICK's attack itself. One probe, shown and turned again and again, is a pair known in both digits after at most N+2 contacts (OPP's Theorem 1, first half, now for any field and also for laws that aren't one-to-one; the law is the same at every step here).
- `reached`: a ring of N digits hands out N free digits. The bound N+1 can't be improved for all linear stores.
**Flat.lean** (store uniform, outside in one known state, any one-to-one steps on both together)
- `flat`: every joint state has chance 0 or 1/|S|. `still_possible`: store states that go with outside state m = |S| times the chance of m. `any_plan`: both at every time, for any plan.
- `small_outside`: on average at least |S|/|M| store states still fit, that is q^(N-R), at any time.
- `thrown_away`: if at most k joint states become one, no chance is above k/|S|. Control: a change that isn't one-to-one can be lumpy at once.
**Diary.lean** (uses Drain; any world, any law, any plan, one-to-one is NOT needed)
- `diary_bound`: if the limit 1/L holds at every history, the diary has at most |starts|/L contents. `diary_digits`: with q^(N+2n) starts, more than q^(N+n) contents break it at some history.
- `readings_until_broken`: along ONE history: m evenly uncertain answers, all kept, limit still true there: m ≤ N+n.
- `reached`: one pair, one hidden bit: 4 = q^(N+n) contents and the limit holds.
**Exchange.lean** (OPP's exception, every field, any pool of cells)
- `facts_blind`: adding one amount to all p changes no fact, for any exchanges, any shifts, any plan; the kicks may be any function of the facts, even known.
- `one_digit_hidden`: all x known, all p open at the start: a guess of any cell's p is right in at most 1/q of the fitting starts, for ever.
## Not proved, or by hand
- BUILD's Theorem A itself: the random-mixing step (Hoeffding, counting plans) isn't in Lean. Flat.lean is only its first step: it says how much of the store stays open, not that the NEXT digit stays open. Without mixing that is false (`probe_open`).
- Diary: limit as a share at each history, as in Join. BUILD's version is with average entropy; neither contains the other. "Unpredictable" must mean share at most 1/q; with small doubts see `any_doubt` in Drain.
- OPP's last two contacts (from the open probe to both digits of the record: N+4) aren't in Lean.
- Exchange: a check is modelled as "fact = S k, then kick"; that KICK's gate pass does this is in CycleBase only for its clean probes. If one cell is read alone, the argument ends (`control_single` shows only that such a reading notices the change).
- Flat assumes that nothing outside is open at the start. Open partner digits of the block must be counted as store or averaged over.
