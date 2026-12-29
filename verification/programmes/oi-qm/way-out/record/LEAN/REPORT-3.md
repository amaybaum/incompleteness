# LEAN, card 3: an explicit store protects (Nisan's generator as a store)
**The paper proof (STORE-2) is right.** Checked: order of levels, a=0 (allowed: each stretch is compared with its own fresh seed), stretches (2^k - 1 pairs), step 4, constants. One small condition is missing: 2^k·m/b ticks need b to divide m, or leftover bits are thrown away. Then I found a shorter way with better constants, and that is what is in Lean.
**Explicit.lean**: rc=0, no `sorry`, no `native_decide`, only propext, Classical.choice, Quot.sound. (146 of 180 s in all cards.)
## Result
Key: 2k+1 elements of a field E (x and k pairs a, b), uniform, hidden, never changed. Tick t: the window gets the first part of block number t added (`rule`, `block`: one formula, no table, nothing chosen). m = bits of everything outside the key, with the window.
**|E| ≥ 2^(2m + 2k + 2e) is enough for 2^k ticks and error 2^-e** (all differences added up). The card's proof needs 3k + 7s + 3e + 3 for half that sum.
Hidden bits: (2k+1)(2m+2k+2e), and the window. Life for k small against m: about 2^(N/(4m)); never above about 2^(√N/2).
## Checked by the kernel
- `hash_mix`: second moment over (a,b) at most |A||B|/|E|³ (so at most 1/|E|), for all sets A, B.
- `one_level`, `all_levels`: for ANY family of maps on S states and every start, the difference averaged over the key is at most (2^j - 1)δ, if |S|² ≤ δ²|E|.
- `explicit_store`: V²·4^k ≤ ε²|E|: for EVERY plan (any maps, erasing allowed, rule known), every start of the outside, every tick up to 2^k: difference to ever fresh windows ≤ ε.
- `whole_explicit`, `whole_explicit_bits`: with KICK's contacts and a memory of fixed size all n records are named with chance at most q^-n + 2^-e.
- `exists_for_all_sizes`: a field with 2^M elements and a split into one bit and a rest exists for every M ≥ 1.
## Why it is better than the paper version
No bad share of keys and no Chebyshev: averages all the way. Cauchy-Schwarz over the pairs (r,q) costs |S| instead of |S|³. And the error of the second stretch is weighed with FRESH chances, which don't depend on the key, so no maximum over states is needed.
## By hand, and not proved
- In Lean each tick uses one new block and only its first part. Several ticks per block: `all_levels` covers it (any maps), the join with the world isn't written out. By hand, 41 bits outside, 10^6 ticks, half the sum at most 1/128: k=14, |E|=2^122, about 3,540 hidden bits (STORE-2: 8,675; random tables: 119).
- Ratio is NOT 1 here: N grows like 4·m·log2(T). Nothing is shown on its being needed.
- That the rule can be done by small local reversible steps, and what it costs, is by hand (STORE-2). The clock is part of the rule: everybody may know it, nobody may set it.
- The plan can't touch the key. One contact per tick, KICK, uniform key and window: written in. In the KICK theorem resetting a cell isn't covered.
- Nothing new in the generator itself (Nisan 1992, from memory). Whether the averaged form with these constants is known: not checked.
