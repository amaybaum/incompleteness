# CRIT 2, round N8 (c2.py; 28.7 of 130 s used in both cards)
## Results first
1. **My sketch is now a theorem on paper** (written by me, checked by nobody else): plans tuned to the mixing AND endless clean digits with an outlet still give exponential time, about q^((N-3R)/5). The first version of the argument had a gap (starts that met can part again); it is closed below.
2. **"p unknown" is far stronger than "warm".** p must be EXACTLY uniform. If it has any fixed bias and x is clean, observers get both record digits, with certainty in the long run (PROVED, and seen).
3. **"For ever" contradicts BUILD's own noise.** The limit needs spent cells to stay closed. If the mark or count suffers noise like everything else, a cell in reach reopens after about 1/(noise per mark) ticks. So either marks are noise-free, or the waste must be out of reach for ever.
4. The clock remedy works. One fixed one-to-one map, but a huge table, not a simple local rule.

## 1. BUILD-2
- **Order bound: right.** Steps that don't depend on the record keep order given the record; leaving out the waste can't raise it; independent stream cells add j k(d); Han gives the factor 1-eps; both digits of n records are functions of the device, so O >= 2n. Conditions to write down: noise independent, on EVERY pair including the register; stream cells independent of each other and of the device.
- **Full disorder: right**, with noise on all pairs. **Mean life <= eps^(-K): right** for finitely many pairs in the device (all are replaced in one tick with chance eps^K). These bounds are for noise everywhere; the simulation has it in the block only.
- **Limit against full diaries: right under exact conditions:** every p uniform, independent of its own x, of all other cells, of the record and of all that any observer holds or will ever meet (including copies upstream); each cell shown at most once. Spoilt x is harmless then.
- **Bias attack** (KICK's gates only; d=0): gate cell 1 with cells 2..m (x_1 += x_i, p_i -= p_1), turn and show those: the differences are facts, x_1 stays 0. A non-uniform distribution mod a prime isn't changed into itself by any shift, so the differences fix p_1 with error -> 0. That is a probe known in both digits. Both record digits right (chance .333):
| p=0 with chance | 1 cell | 5 | 20 | 80 | 300 |
|---|---|---|---|---|---|
| 1/3 (control) | .335 | .333 | .334 | .336 | .335 |
| .40 | .41 | .45 | .56 | .77 | .97 |
| .50 | .50 | .62 | .85 | .99 | 1.00 |
- **So does unknown p come for free?** Free of ORDER, yes: uniform p has none. Free of assumptions, no: the stream is cold in x and completely hot in p, which one ordinary cool environment isn't (cool means some order in p too). It can be made from a cold and a fully hot cell by exchanging p, if nobody has a copy of the hot one. It is also exactly the "half-known start" of the literature: put in, not derived.

## 2. Theorem C (tuned plans, erasing at every tick)
Q=q^N, A=q^(R+b), T ticks. Tick: random one-to-one map of the store, then ANY map (also many-to-one) of window and outside, chosen knowing all mixings. Put **k = A T ln A + ln(8e Q T A)**, rounded up. Then mixings exist such that for every plan and start of the outside, at every tick, the outside is within **eps = e k T^1.5 q^((R+2b-N)/2)** of the world with fresh window digits (if this is below 1/2). Example q=2, b=1, R=40, eps=.01: 200, 250, 300 hidden digits for 10^3, 10^6, 10^9 steps.
*Proof.* (i) Fix plan and outside start. Call starts linked when their store states have had the same rest (all but the window) after a stirring; take chains. Equal store states imply linked; writing back may part states but not links. Unlinked starts have different states, which a fresh stirring puts into one rest with chance <= q^b/(Q-k) per link. k given starts are all linked by T with chance <= k^(k-2) (T q^b/(Q-k))^(k-1) (trees times ticks).
(ii) Count k-subsets of starts in one store state: some state collects e^2 k T q^b starts with chance <= 2eQ e^(-k). This beats the union over A^(AT) plans, T ticks and all outside starts. So no state ever has more than M = e^2 k T q^b/Q.
(iii) Given that, the next stirring is independent. Bernstein (without replacement), variance <= q^(-b) M r(m), union over the same plans and all (w,m): the error per tick, summed over (w,m), is <= sqrt(2AkM) + (2/3)AkM. Ideal steps don't enlarge distances. Add up, halve. QED. With KICK's contacts the half limit follows as in Theorem A. If k0 store digits are known at the start, replace N by N-k0.
*Check of (i), Q=256, T=5, 20, 40, two kinds of plan:* mean pairs and triples always below the bound (triples at T=40: 84,140 and 4,203 against 828,939).

## 3. One law with a clock
State: store s, clock c in {0..Z-1}, outside. **One step: s -> pi_c(s), c -> c+1 mod Z, then one contact on window and outside.** One unchanging one-to-one map. *Theorem:* for T <= Z, Theorem A (or C) holds word for word; a table pi_0..pi_(Z-1) exists. Clock: log_q Z digits, about (N-3R)/3 (A) or (N-3R)/5 (C). Everybody may read it (plans already know the tick). Nobody, and no noise, may set it back: then the same map is used twice and the proof ends. After Z ticks it says nothing. Price: a table of Z arbitrary maps of the whole store. Simple, local, or without a clock: open.

## 4. Stirring and stream together: what is needed without end?
**Order and an outlet, always** (his bound; a closed world can't). **Unknown digits: not without end** if the outside stays small against N: the store supplies them for exponential time, even when the stream's p is known or biased (Theorem C; the cell counts in R, the waste must never return). For ever, or against full diaries: exactly uniform fresh p without end. So each covers the other's weak side: a uniform stream needs no bound on memory, a store needs no uniform stream. Noise that shifts the store at random does no harm; noise on the clock or on closed marks does.
