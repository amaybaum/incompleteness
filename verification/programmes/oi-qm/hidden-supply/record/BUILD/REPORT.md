# BUILD (construction): a hidden store that mixes and hands digits back
## Results first
1. **Unknown digits can be used again; clean digits can't.** These are two different supplies. A finite hidden store of N digits, stirred between contacts, looks like an endless stream of fresh unknown digits to every observer whose whole outside world is small compared with N. No counters are needed.
2. **Lifetime of the limit** (steps until somebody can beat "at most n of 2n digits" by more than a small error):
| observers | lifetime | status |
|---|---|---|
| (h) honest: only repair and ask | without end, already with N=1 | PROVED; 0 wrong in 16,000 repairs |
| (f) finite: they do anything one-to-one with their R digits and the store's window, knowing the whole law and the mixing | **exponential:** at least about q^((N-3R)/3) steps, for a suitable mixing | PROVED (Theorem A), existence only |
| (f') finite, and they also have endless clean digits and an outlet for waste, but the plan isn't tuned to the mixing | **exponential:** about q^((N-R)/3) | PROVED (Theorem B) |
| (a) they keep a diary of everything, or their memory is as big as the store | **linear:** at most N+n digits of facts that nobody could predict; seen: about N readings | bound PROVED for every one-to-one law; time CALCULATED |
| (a') they reach into the store itself | constant (do, copy, undo) | known from N6 |
| any of them, if the mixing is LINEAR (shift registers, rings, linear stirring) | **linear:** at most N+2 contacts, and a memory of a few digits is enough | PROVED |
3. So the simple stores tried so far (rings, delays, linear mixing) can never do better than linear. **The mixing must be non-linear.** The decisive quantity isn't N alone but N against the observers' memory.
4. **What really runs out is cleanliness.** Each repair of a random damage leaves its entropy as facts. Protection may last exponentially long; repairs in a closed world are at most (clean digits)/(entropy of a damage): linear.

## The law
KICK (../../N7/BUILD/REPORT.md) with one change: there are no tokens with counters. A store holds N digits, q values each; b of them lie in a *window*. One tick: (i) the store is stirred by a fixed one-to-one map pi_t; (ii) ONE contact at the window: fact c += x, and p changes places with a window digit. All else as in KICK (gates between pairs, turns, shifts, any one-to-one rule on facts).
**Outside** = everything but the store: R digits, counting blocks, probes, clean cells, waste, all facts and notes of all observers together.
**Start:** store uniform, unknown to all, independent of the outside; the outside as in KICK (S known, no pair known in both digits). **By hand:** the store, its mixing, the window, and that a stirring always lies between two contacts. If observers can contact twice without stirring, or stop it, the limit falls at once.

## Theorem A (tuned plans, closed world; PROVED on paper)
Let A=q^(R+b). There are mixings pi_1..pi_T such that for EVERY plan (any one-to-one map of outside+window at every tick, chosen with full knowledge of the mixings) the outside is, at every tick up to T, within
 eps <= 1/2 * A^1.5 * T^1.5 * sqrt(ln A) * q^(-(N+b)/2)
of what it would be if every window digit were fresh and every returned digit were gone for ever. Hence with KICK's contacts the facts held at any time name all n records with chance at most q^(-n)+eps.
*Proof.* Fix the outside's start m0. The step is one-to-one and only the store is random, so each state (s,m) has probability 0 or q^(-N): **no matter what observers do, the store never gets lumpy.** Draw pi_(t+1) at random. For fixed window content w and m, the probability of (w,m) is a sum over a random q^(N-b)-subset of such numbers; its mean is q^(-b) r(m), which is exactly the ideal world.
 Hoeffding (without replacement): deviation >= x has chance <= 2 exp(-2 x^2 q^(N+b)). Plans: at most A^(AT). Union over plans, starts, ticks and pairs (w,m): x = sqrt(A T ln A / q^(N+b)) is enough (A>=4). An ideal step never enlarges distances, so errors only add: T*A*x, halved. QED (the last sentence: N6 Theorem J in the ideal world; it needs only fresh, unknown, independent digits.)
- *With k digits thrown away (k clean ones brought in) in all:* no state has more than q^(k-N), so N is replaced by N-2k. Same proof.
- *Size (q=2, error 0.01):* outside 40 digits, a million steps: 198 hidden digits are enough; a thousand million steps: 228. Each further 10 digits give 10 times the time.
**Theorem B (endless clean digits and outlet).** For a plan fixed without looking at the mixing, erasing allowed, on average over the mixings: eps <= 1/2 * T^1.5 * q^((R+2b-N)/2).
*Proof.* Let c = sum over store states of (probability)^2. A contact can merge states that differ in the window only; after a random stirring these overlap by chance only: mean c grows per tick by at most (q^b-1)/(q^N-1). So c <= (1+t q^b) q^(-N). The deviation of tick t is at most sqrt(A c) on average (variance, Cauchy-Schwarz). Add up. QED
 So **even emptying on purpose is slow** when stirred: a digit thrown away is mostly still implied by the rest. *Open:* plans tuned to the mixing AND endless clean digits (proved only up to k < N/2).

## Upper bounds
**Diary (PROVED, any one-to-one law, any contacts).** At the start 2n+N digits are unknown. If V is all facts kept, H(U|V) <= 2n+N-H(V). The limit H(U|V) >= n therefore ends at the latest when H(V) = N+n. Each fact nobody could predict costs one hidden digit for good, *if it is kept*. Forgetting it puts the ignorance back. A diary makes R grow, so A and this bound agree: protection ends when the notes get about as big as the hidden part (between N/3 and N: open).
**Linear mixing (PROVED).** s -> Ms, M invertible. The digit put into the window is, by Cayley-Hamilton, a fixed combination of the next N window digits. Observers show and turn one probe again and again: every contact shows the window digit taken at the contact before and puts in a known one. They keep one running sum. After at most N+1 further contacts they have p besides x. QED This includes token rings without counters.

## Tests (store.py, more.py; sheet hashed first; q=2 unless said)
| test | result |
|---|---|
| honest, q=3, store of 1 or 6 digits, no counters, 400 repairs each, 40 blocks | 0 of 80 wrong; 4 clean digits used per repair |
| full diary, N=4..14, five draws each: looks until p is known better than 1/2 bit | shift N; random non-linear N (N<=6: 3 to 6); linear N or a little less |
| linear mixing, N=8..128, one digit of memory | p after at most N looks, 1250 of 1250 right |
| ALL PLANS, memory 1 bit, 4 steps: best advantage in guessing p, random mixing, N=4,5,6,7,8 | .63-.88, .50-.63, .38-.47, .25-.33, .21-.23 |
| CONTROL same, shift register or linear, N=4 | 1.0 at step 4 |
| best plans found by step-by-step search, 1 bit, 128 steps, N=8, 10, 12 | about .22, .12, .06; the same map at every step: similar |
| clean digits poured in for ever: steps until half the hidden bits are gone, N=8, 10, 12, 14 | random stirring 20, 40, 128, 256. CONTROL shift register 5, 6, 7, 8 |
| the same, mean of c times 2^N after 16, 64, 256 steps (N=12); bound 17, 65, 257 | 16.9, 65.7, 231.9 (20 draws) |
The step-by-step search is weak: it overlooked the sure attack on linear mixing for N>=10 (advantage 0 until the last step). So its small numbers support the theorem but don't replace it. My sheet's guess "time like 2^(N/2)" was neither confirmed nor refuted.

## Used up, used again, renewed
- **Used up:** clean digits, always. Hidden digits only when an unpredictable fact is *kept*, or when clean digits are poured into the store.
- **Used again while out of reach:** all hidden digits of the store, about q^(N/3) times (Theorem A).
- **Renewed:** total ignorance never grows. The *outside's* ignorance about the store is refilled by every forgotten note. That is all "renewal" can mean in a closed one-to-one world.

## Least cost per protected repair (five cells, q=3)
- **Hidden digits used up: 0** for honest and for small observers. In circulation: 4 per repair (single reading). At least one unknown digit within any three repairs is needed (N7/OPP), and may be a used one from the store.
- **Clean digits: at least the entropy h of a damage** (PROVED: the block comes back, the step is one-to-one, and swapping dirty facts for store digits can't clean anything, because store digits are uniform). 41 equally likely cases: h = log_3 41 = 3.38. Construction: 4 (8 with double reading). A question with an unknown answer also costs one.

## Are unlimited counters necessary?
**No, against finite observers:** stirring replaces them. **For observers with a complete diary no law helps:** counters don't lift the N+n bound; with unlimited counters the limit holds for ever only because the readings stop when the tokens are spent. A counter of k digits delays a return by q^k meetings, but gives no second use of the token before.

## Limits
- Theorem A shows that good mixings *exist* (almost all random ones). They are arbitrary maps of the whole store and may differ from tick to tick; the list is part of the law. That a simple, local, unchanging rule does as well: GUESS (one fixed random map looked the same for N<=12).
- The bound is weak for small worlds: it needs N > 3R. The block, probes and clean stock count in R. So a closed world that repairs K random damages and keeps all notes needs N of order 3hK: linear again.
- Faults of the store itself don't matter (it is random anyway). Faults in facts or probes: as in N7. Theorems written by one AI participant, not checked by others or in Lean. 21 of 110 s used.
