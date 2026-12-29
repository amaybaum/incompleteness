# REUSE, card 3: finite world, store against all the rest, no way out
**Verdict: the coordinator's claim is true for the LIMIT, with one more premise: every new fact is made at the store's window, nowhere else.** The window then does the work of the closed mark. The claim is false for the honest record and for repair: anyone can spoil them, and repair lasts only as long as the clean stock.
**True sentence.** "Let a finite world be a store (key never touched, window moved by a new table of the key each tick) and a rest of R digits, everything counted. If N >= R + 2b + 3 log T + log(R+b) + 2 log(1/eps) + const, suitable tables exist such that for T ticks nobody in the rest names all 2n digits of n records from facts with chance above q^(-n) + eps. This holds for any gates, turns, shifts and forgetting, wherever things sit and whatever is caught." (LEAN: `whole`, with slightly worse constants.) T grows like q^((N-R)/3).
## 1. Where the partner digit goes
- In Lean's model there is **no used helper cell.** Showing a cell means: c += x, p changes places with the window digit. The partner digit goes into the store itself, and the next stir mixes it in. Nobody can catch it.
- **Exact cycle** for one check (helper h = (0,p), p unknown): gates h with the record, x_h += S and record p-side -= p_h; stir; show h at the window, c = S; stir; shift h by -c. Now h = (0, fresh digit): ready again. All 256 starts, 1,536 readings: 0 faults (ALL CASES, 4-bit key).
- So **the mask of card 2 isn't needed here**, nor its fresh public digits: the show is the mask. Closing time: one tick, until the stir. The rule must forbid a second contact before it.
- **Where the claim fails:** N7/N8's law can also show a cell against a token *outside* the store. The token then carries the old p in the rest, and whoever catches it opens the record. Counting it in R doesn't help: R bounds memory, but here two facts suffice. Such contacts must not exist, or need closed marks again.
- Test, 3,000 random hostile plans of 25 contacts, every fact kept (CALCULATED): window stirred, every window digit fresh: both digits **0** times. CONTROL shown against an outside cell: 2,768. CONTROL window not stirred: 2,530.
## 2. Limit and closed record are two things
- **Limit:** a theorem for every plan. Hostile observers may touch h between kick and show: showing its p gives the kick, but then its x (the check) goes into the store. For one chosen record, taking the others as known: both digits with chance at most 1/q + eps (from `whole` by averaging).
- It speaks of facts. Whoever holds the pair itself still has everything in it.
- **Honest record: no protection.** One turn and one show put x into the store for good; one gate or shift damages it. Access must be kept away by hand. The store guards against knowing too much, not against damage.
## 3. How long repair lasts
- **The store never cleans (PROVED, ideal world):** window fresh and independent, tick one-to-one, so the entropy of the rest can't fall. It hands out unknown digits, never known ones. In the real store this holds up to the error eps. Helpers' unknown p is thus renewed free of charge; the fact place for c is not.
- Clean stock F, noise bringing h digits of entropy per tick: **repair lasts at most F/h ticks.** For a random single shift (q=3) one repair costs at least 3.36 digits (N8): at most F/3.36 repairs.
- F is part of R and N must exceed R. So less than half of the world can be clean stock: at most W/(2h) ticks. **Protection exponential in N-R, repair linear in the size.** After that the limit still holds, but there is no honest record left.
- **Waste on purpose:** a hostile observer burns one clean digit per tick (show a cell with unknown x onto it), all F in F ticks, and can also occupy the window, which serves one contact per tick. The law gives no defence; separate stocks and access by hand only.
## 4. Tiny real store, exact count over all starts (average over 6 or 20 random tables)
Attack: show the record (x known), then one reading per tick, keep m. Chance to name p as well (1/2 = nothing):
| key | m=1 | 4 | 8 | 10 | 13 | 16 |
|---|---|---|---|---|---|---|
| 1 bit (control) | .78 | .98 | 1.00 | 1.00 | 1.00 | 1.00 |
| 8 bits | .53 | .57 | .77 | .90 | .98 | 1.00 |
| 11 bits | .51 | .52 | .60 | .70 | .90 | .99 |
It breaks when about as many digits are kept as the key has. One attack only, not the best one.
## 5. By hand, and open
- By hand: KICK, the window as only place for facts, one contact per tick, the clock (T states) and T different tables, both unreachable; store uniform and independent of the rest; noise. When the clock comes round, tables repeat and the guarantee ends.
- Open: a simple local rule for the tables; far-apart observers sharing one window (travel time makes contacts rarer); repair and noise inside one theorem with the store. In a finite world everything returns in the end; only "for T ticks" is true.
- whole.py, out3.txt, SHEET-3 hashed first, all four expectations met; 14.0 of 110 s.
