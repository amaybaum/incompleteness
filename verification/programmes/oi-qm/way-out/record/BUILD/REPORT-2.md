# BUILD 2: line-by-line check of CRIT's Theorem D
## Verdict
**Theorem D is right; I found no error in the proof.** Two things around it need correcting: what it says about Theorems A and C, and one missing condition on the clock and the tables.
## The five steps
- **(i) q^(b-N): right.** u is never written, so P(u,v,m) <= P(u) = q^(b-N), whatever map acts on window and outside, erasing included. Needs: the outside starts independent of the *whole* store, and contacts reach only the window.
- **(ii) McDiarmid: right.** Changing one c_t(u) only moves the mass of that u between cells: at most 2P(u) in total. Squares sum to 4 q^(b-N), which gives exactly his exponent. *Independence:* "fix a plan" must mean a list of maps f_1..f_T written down in advance, not one that depends on the tables. Then the state before tick t depends only on c_1..c_(t-1), and c_t is fresh. Plans that know all tables, future ones too, are covered by the union, not by this step. Please say so.
- **(iii) Mean: right.** Variance per cell <= q^(-b) times the sum over (u,v) of P^2 <= q^(-N) r(m); over q^b values of w and q^R of m: q^b·q^(-N/2)·q^(R/2). It holds for every past.
- **(iv) Union: right.** Each f_t is any map of A points into A points: A^A per tick, many-to-one included. An adaptive plan is such a map, because its notes are in m. Dice are averages of plans. Thrown-away digits must be gone for good, else they count in R.
- **(v) Adding: right.** D is measured in the real world at each tick; the ideal step only sees (w,m) and never enlarges distances. The claim is about the outside at *one* time, not about its whole history. That is enough for the half limit.
- **Sizes:** recomputed, all nine figures for D and the two for A and C agree. "const" contains 2 log_q(1/eps), about 13 digits at eps=.01.
## Corrections
1. **Theorem C is not "5R".** The formula in N8/CRIT/REPORT-2 gives N >= 3R + 4b + 5 log T: the 5 belongs to log T. (R=40, T=10^6: 250, which fits 3R.)
2. **Lumpiness explains only part of A's 3R.** One R was my crude estimate, cell by cell without variance. **With Bernstein instead of Hoeffding the *unchanged* store of Theorem A (random permutations, one-to-one plans) already gets 2R** (PROVED here, short):
   K = A T ln A + R ln q + ln(2AT/eta); variance per cell <= q^(-b-N) r(m), largest entry q^(-N); summing the cells gives eps <= (T/2)[ sqrt(2K) q^((R+b-N)/2) + (2/3) K A q^(-N) ], so N >= 2R + 2b + 3 log T + log(R+b) + const.
   Only the step from 2R to R is due to the key store, whose store marginal can't become lumpy.
3. **The tables must never repeat within T; the claim should say this.** Use the same table twice, at ticks t and t+Z: whoever puts in known digits before both reads c_t(u) the first time and foretells the window the second time, with b digits of memory (PROVED, two lines). One fixed table breaks at the second tick. So the law holds T tables of q^(N-b) entries, and clock and tables must be out of reach. Theorem A's *proof* needs fresh maps too, but one fixed random permutation showed no such sudden break in tests up to N=12.
## Fair comparison (q=2, b=1, eps=.01; hidden digits needed; CALCULATED from the formulas)
| R, T | A as written | A with Bernstein | C (erasing) | D (erasing) |
|---|---|---|---|---|
| 40, 10^6 | 198 | 159 | 250 | 119 |
| 80, 10^6 | 319 | 240 | 372 | 160 |
D is stronger in both respects: fewer digits and more plans (erasing). Against C it is like with like. Against A it changes the store, which is allowed, since all these theorems only say "a suitable law exists".
## Corrected statement
"There is a closed store (a key never written, a window shifted by a new table of the key at every tick, tables public, clock out of reach, no table used twice) that for T ticks protects against all plans of a total outside memory R, erasing included, if N >= R + 2b + 3 log_q T + log_q(R+b) + 2 log_q(1/eps) + const. The leading ratio 1 can't be improved for a closed store against all plans: full diaries of about N+n digits win. Existence only; not a simple or local law, and not for one fixed step without a clock."
