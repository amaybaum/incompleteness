# OPP N9 card 4: attacking the Nisan store (STORE-2.md)
1. **The proof holds, constants included, for the class it states.** No union over plans is needed: the statement averages over the key for each fixed plan, and a plan can't depend on the hidden key. Checked line by line (paper):
   - The affine family a y + b (with a = 0 allowed) makes h(z1), h(z2) uniform and independent.
   - Chebyshev even gives 1/(4 d^2 M).
   - Pairs of stretches: fewer than 2^k. P_cc' differs from P_c P_c' by at most W^2 d per row.
   - E_(j+1) <= 2E_j + W^2 d. With d = 2^-(k+2s+e): E_k/2 = eps/2, bad share 2^(3k+7s+2e-m) <= eps/8. So m = 347 and N = 8,675 are right, and so are 2^(N/(14s)) and 2^sqrt(N/6).
   - Only block-end states count, so s = R + b is right if R includes all of the outside.
2. **Returned digits do no harm.** The window gets v + g, and observers know what they put in. Skipped contacts only add two g-digits before a reading. Each g-digit still enters the outside once, in order: a read-once program (PROVED).
3. **The store dies at once when its clock fails (ALL KEYS sampled, 200,000 keys, m=8, k=3):**
   - Clock runs out and wraps: tick T+1 = tick 1, so one held bit predicts it in 100% of keys. Life is exactly T, never more.
   - Clock steps back by one: a held last digit predicts the repeat in 100% (control: 50%). Observers may read the clock, so they see it happen.
   - So every clock fault leaks about one digit to observers with memory b. The clock must be noise-free and out of reach, a perfect counter of log2 T digits. That is the N7 counter in a new place.
4. **Key faults: not covered by the proof.** It needs a key that NEVER changes. After a flip, the stream joins two different Nisan outputs, which the lemma doesn't treat. A flip in a_j shifts later blocks by e*y, which depends on the key. Small test: one flipped a_1 bit gives the largest pair bias .0080 against .0092 without a fault (noise about .007). No attack found; open.
5. **Inside work:** up to k field multiplications per block, about k m^2 bit operations: about 1.4 million per block of 347 ticks at the example size, so about 4,000 per tick.
   - Reversible, with about 2m clean work digits that must come back clean.
   - A fault there leaves key-dependent garbage. Inside the store it changes later outputs in a key-dependent way, which is not covered. Within reach, it is a direct leak.
   - In a local law the key is spread over about N sites, so one block also needs about N^(1/d) ticks of travel.
6. **Against random tables (Theorem D, unchecked):**
   - Size for R=40, 10^6 ticks: 8,675 against 119 hidden digits (73 times more).
   - Life: quasi-polynomial in N (at most 2^sqrt(N/6)), not exponential.
   - Ratio: N about 14 s log2 T, not about s.
   - What the Nisan store gains: a short, explicit law (a few field operations and a clock instead of a table of size T q^N), and a standard proof that can be checked.
   - What both share: a perfect clock, a key that never changes, and observers who can't read inside.
   - So the Nisan store is the honest explicit choice today. It needs about log2(T) times more hidden digits than the memory it guards, plus a perfect clock and perfect internal work.
Program nis2.py, sheet SHEET-4.md hashed first; Q1, Q2 held, Q3 only weak evidence. One crash (tick beyond T) fixed. 3.3 s.
