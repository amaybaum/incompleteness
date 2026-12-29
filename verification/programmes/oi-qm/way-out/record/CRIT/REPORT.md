# RATIO (CRIT as investigator, round N9): least ratio of hidden to accessible memory
Programs in $ROUND/N9/CRIT: ex.cpp (exact optimum), as.cpp and er.cpp (plan search), lin.py. Sheet hashed first. 59 of 140 s used.
## Verdict
- **Least ratio: 1**, up to additive terms. A store protects if **N >= R + 2b + 3 log_q T + log_q(R+b) + const** (Theorem D, PROVED on paper by me, nobody else has checked it). It covers plans tuned to the mixing, erasing and endless clean digits.
- **No closed store protects against R >= N + n + 1:** with a full diary, one of the first N+1 readings is likelier than 1/q (N8 Drain, LEAN). Against the store of Theorem D a diary of about N + 2 log N digits breaks it completely.
- **So 3R (Theorem A) and 5R (Theorem C) were artifacts** of a store distribution that can become lumpy; a suitable store forbids it.
- With an extra flow of fresh **public** random digits the ratio can exceed 1 (section 2, from memory).

## 1. Theorem D (the key store)
**Store.** s = (u, v): a key u of N-b digits, never changed by anything, and the window v of b digits. Stirring at tick t: pi_t(u,v) = (u, v + c_t(u)). Here c_1, c_2, ... are independent uniform tables from keys to window values, part of the law, known to all. It is one-to-one, non-linear, and differs from step to step (one fixed map with a clock, as in N8).
**Tick.** Stir, then ANY map, also many-to-one, of window + outside (R digits), chosen knowing all tables.
**Claim.** Let A = q^(R+b). With probability at least 1-eta over the tables, for every plan, every outside start and every tick t <= T, the outside is within
 eps = (T/2) [ q^((R+2b-N)/2) + sqrt(2 q^(b-N) (A T ln A + R ln q + ln(T/eta))) ]
of the world in which every window digit is fresh and every returned digit is gone.
**Proof.**
- (i) u is never touched and starts uniform, independent of the outside. So its probability stays exactly q^(b-N), and every joint state (u,v,m) has probability at most q^(b-N). This is the step the earlier proofs lacked: their store marginal could become lumpy, up to q^(R-N).
- (ii) Fix a plan and the past tables. The deviation at tick t, D = sum over (w,m) of |sum_u P((u, w - c_t(u)), m) - q^(-b) r(m)|, is a function of the independent values c_t(u). Changing one of them moves D by at most 2 q^(b-N). McDiarmid: Pr(D >= E D + delta) <= exp(-delta^2 q^(N-b) / 2).
- (iii) Mean: the variance of each term is at most q^(-b) sum_s P(s,m)^2 <= q^(-N) r(m). Cauchy-Schwarz over at most q^(b+R) cells gives E D <= q^((R+2b-N)/2).
- (iv) Union bound over at most A^(AT) plans, q^R outside starts and T ticks.
- (v) Any map contracts total variation, so the error per tick adds up; halve. QED.
**Consequences.**
- With KICK's contacts the half limit holds as before (N6 Theorem J in the ideal world).
- If k key digits are known at the start, N becomes N-k (better than N-2k).
- **Sizes**, q=2, b=1, eps=.01: R=20 needs 69, 98, 128 hidden digits for 10^3, 10^6, 10^9 steps. R=40 needs 90, 119, 149 (Theorem A: 198 for 10^6; Theorem C: 250). R=80 needs 131, 160, 190.

## 2. Can observers with more than N digits fail? Only with a flow
- **Closed store, known law: no.** This is the diary bound above.
- **With fresh public random digits** (unpredictable before they arrive, seen by all, not hidden), the store is x of N digits, never changed, and the stir is v <- v + <a_t, x> with the fresh vector a_t.
  - Raz (2016) and later work, FROM MEMORY, NOT CHECKED: learning parities with memory below about N^2/25 needs exponentially many samples.
  - If the version for predicting one given parity also holds (to be checked), this store protects against memories R with N < R < about N^2/25.
- **The same store with a_t fixed in the law fails at once.** A subset of the a_t sums to a_1, and a running sum of 1 bit gives p. Control (lin.py): 10,000 of 10,000 right for N = 10, 16, 24, after about N readings.
- So what counts is hidden digits against memory **when the observers know the law in advance**. A flow of unpredictable but public digits changes the measure: observers must then store the flow, not only the readings.

## 3. Cooperating observers
- **PROVED:** Theorem D holds with R = the sum of all memories, whatever they exchange. The proof treats the whole outside as one machine.
- **Better than the sum: not shown.** Time is free, so pooling is limited by the room at the receiving party, not by c digits per step. A party that must evaluate a random function of the pooled diary needs about N digits in one place by a width count (GUESS). But a reversible computation with few spare digits can take exponential time, comparable with the protection time.
- So: the sum is enough for protection; a max-type bound needs a time-memory trade-off for distributed computation (open).

## 4. Small tests (q=2, secret p in the window at start; 1 = sure, 0 = chance)
| | N=6 | N=8 |
|---|---|---|
| exact optimum over ALL plans, 1 bit, 6 steps, key store | .25 / .44 | .17 / .22 |
| same, random permutations | .56 / .59 | .27 / .28 |
Plan search, 2N steps:
- Key store, N=10: memory 4, 5, 6 give .58, .83, 1.00.
- Key store, N=12: memory 6, 7, 8 give .68, .94, 1.00.
- Random permutations: practically the same (N=10, memory 5: .84).
- **These tests can't separate ratio 1 from 1/2 or 1/3.** At N=12 the theorem's overhead log_2(A T ln A) is about 7 digits and dominates.
- The plan search is only a lower bound on what attacks can do. It failed its linear control in N8, and a counting estimate says better plans exist at smaller memory. So "about N/2 breaks it" at small N says nothing about the asymptotic ratio.
- CONTROL that works: linear key store, 1 bit, all starts right (section 2).

## 5. What is by hand, what is open
- By hand: the store model of N8 (window, one contact per tick, stir between contacts), the tables as part of the law, a known clock.
- Open:
  - a SIMPLE or local mixing with ratio 1;
  - whether random permutation stores also reach ratio 1 (a sketch of mine gives them only N > 2R);
  - the sharp additive term;
  - the distributed case;
  - Raz's theorem in the form needed.
- Theorem D is checked by nobody but me (written within a 20-minute card).
