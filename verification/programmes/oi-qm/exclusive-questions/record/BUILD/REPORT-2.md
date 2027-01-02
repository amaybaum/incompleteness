# BUILD, second task: scarcity, room, joined worlds
WIP / UNVERIFIED. "Fact", "joint fact" as in the first report (two regions without common cells, one moment). M = number of all outside starts.

| Question | Answer |
|---|---|
| Exclusion by scarcity | **Yes, T5 for both laws, without pairing** (additive: PROVED on the lattice; rounded: ALL CASES in small worlds). But it is a **budget, not a property of x and p**: it also "excludes" two unrelated questions about distant cells, and a second instrument lifts it |
| Room | **Yes: T5 with all starts allowed**, exact examples for both laws. Same nature: capacity |
| Joined worlds | x and p then really influence each other, and the contact is one interaction. The class of starts is still put in by hand |

## 1. Scarcity
**Theorem (PROVED, from NOGO's counting).** Let the outside be uniform on a set of more than M/q² starts (or a mixture of such). Then under any reversible law x and p of a cell are never a joint fact. The same holds for *any* two questions whose pair has q² equally frequent values. More exactly: a fact with frequencies p_i needs at most M/(Σ√p_i)² starts.
**Each question alone, additive cubic lattice.**
- *x, every q, one known digit (PROVED).* After 1 step r shows x (before) without any knowledge; e1 shows x + o, with o = (five other neighbours of e1, now) - before(e1). Only the one sum o must be known.
- *p, odd q, one known digit (PROVED, checked for q = 3, 5, 7, 9).* Run 2 steps back: p = [five times before(r)] - [six neighbours now] + [cells at distance 2]. Give r and four neighbours to region A, the other two neighbours to B, each distance-2 cell to one side. The parts contain p with weights -1 and 2, no x, and add up to p. So both need the same single outside sum. *q = 2:* after 5 steps, second place (-2,-1,0); q = 4: after 9 steps (exact). Other even q: unresolved.

**Small worlds, ALL CASES** (largest set of outside starts under which the question is a fact; all regions, whole recurrence):
| World, q, law | M | x | p | pair | limits M/q, M/q² |
|---|---|---|---|---|---|
| 4x1x1, 2, additive | 64 | 32 | 32 | 4 | 32, 16 |
| 3x1x1, 3, additive | 81 | 27 | 27 | 9 | 27, 9 |
| 2x2x1 and 4x1x1, 2, **rounded** | 64 | 24 | 24 | 4 | 32, 16 |
| 3x1x1, 2, rounded | 16 | 4 | 4 | 2 | 8, 4: no window |

So the rounded law has T5 of this kind with 24 of 64 starts: between one and two digits of knowledge. Exactly **one** digit isn't enough for it in these worlds. *Rounded, infinite cubic lattice:* x works for every q >= 2 in the window (q >= 3: one known sum of three "before" digits plus suitable neighbours, share above 1/q²; q = 2: share 0.447 > 1/4, exact). p there: unresolved.

**Judgement.**
- *What it is:* a budget. "x of cell 1" and "x of a cell far away" exclude each other in just the same way. With two known digits x and p of one cell go together.
- *Not robust:* the class isn't closed under "two instruments on separate places". By TEST's rule it only shows that one had one instrument. I would sort it as **T5 by the letter, conditional on a budget for the whole world**, not as genuine exclusion.
- *N records, D known digits:* any joint fact has at most D digits, x's and p's in any mixture. No pair is special. With half-known cells (pairing) every record gives one digit, however many helpers there are. That is the difference.
- *T6:* yes, if the starts are at least M/q (one digit at most): a finer fact than x would need fewer (PROVED, same two regions). Between one and two digits: no guarantee.
- *Reciprocity:* the share of starts never changes under a reversible law, so T5 survives any contact, linked cells included. But only one answer in all can become a fact.
- *OI:* uniform counting gives no known digit at all. A visible site shows both values (Main 288-292), so an observer who sees two sites already has four. **OI contradicts this budget** for any observer with a visible patch; it supplies no such rule.

## 2. Room (all starts allowed)
**Bound (PROVED).** N cells, R of them record. Even a fully known outside is 1 of q^(2(N-R)) starts, so a fact about the record has at most 2(N-R) digits. Hence: whole record a fact only if **R <= N/2**; all "now" digits together only if **R <= 2N/3**; anything at all only if **R < N**. For R > N/2 two questions of a digits each, together 2a > 2(N-R) >= a, exclude each other under every reversible law and every start, if each is reachable.
**Reachable: yes.** *Additive* ring of 4, q = 3, three record cells, one known cell: after 3 steps (x1, p1) is a fact, with other regions (x2, p2), or (x3, p3). Any two together never. All rings of 3 to 6 cells, q = 2, 3, 5: always several different two-digit facts at the limit. *Rounded* 3x1x1, q = 2, two record cells: two questions with three values each are facts for some start; together they have five values with Σ√p = 2.07 > 2, so never.
**All now-digits against all before-digits in the window N/2 < R <= 2N/3:** no example (rings of 3 and 6, additive, limited steps): unresolved. Again the excluded pairs are not special ones. The examples even concern *whole different cells*. It is capacity.
**The 3-cell case of the first report** (R = 1, N = 3) lies far below the bound: the pair would need 2 of 4 digits. There the law itself is the reason: x becomes a fact only from now2 = now3, before2 ≠ before3; p only from the mirror image. This is a peculiarity of the rounding in a tiny world; no general principle found.

## 3. Worlds joined (additive)
**Own-value term w** (next = neighbours + w·own - before). One tick over the link r-s, notation of the first report: **X_s' = X_s + X_r + w·P_s, P_r' = P_r + P_s + w·X_r, X_r' = X_r, P_s' = P_s** (PROVED). The link does the same as before; each cell also turns its own digits into each other. So at once the digit that carries p contains x, and at the next tick each transfer feeds the other. **This is one interaction in the full sense.** On odd rings the same happens without w, after one trip round.
**T2.** The known digit before(e1), used to read x, enters the later value of the cell that carries p (now of r after 2 steps): changing it changes that distribution. With separate worlds it never does. But a *known* digit only causes a known shift. The disturbance that destroys p as a fact comes from the *unknown* partner digit now(e1), one tick over the same link, and that happens with separate worlds, too. Joining the worlds makes the influence real; the exclusion still comes from class H.
**Class H, ALL its now/before choices** (rings 5 and 6; w = 0, 1; q = 2, 3; ring 4, w = 1, q = 3; 9 to 12 steps): with w = 1 every start gives x and p as facts, at different moments or in crossing regions, and **never as a joint fact**. Control, all known: joint (checked for w = 0).
**Two warnings.** (a) One start can make x a fact, let it vanish, and later make p a fact. Exclusion holds at each moment. If one cell keeps x, p stays closed. (b) Crossing regions do occur under the lattice law: ring of 5, all "now" known, after 3 steps x and p are both facts, in different pairs of regions. This answers NOGO's open point for a ring; for the cubic lattice it stays open.
**Price** (TEST's table): own value drops A4, center independence, and with it the massless reading (Substratum 98, SM 221, 299-301). Odd side lengths: not found as a permitted change; they break the two-colour structure used for the gauge part, and the joining takes a trip round the world. The pairing theorem holds in both; neither supplies class H.
