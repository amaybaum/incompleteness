# LEAN (I4) — Supply.lean, standing supply under the basic rule

**Errors in THEOREMS.md:** none found that breaks a statement. Three remarks:
1. T5 needs the third cell to be disjoint from both memories. "Third cell" suggests it; the proof uses it. It is now a written hypothesis.
2. T3 (2): the count already works for N = 5 in d = 2 (6 * 51^2 = 15606 < 125^2 = 15625, m = 25). "N >= 6" is sufficient, not sharp.
3. F acts there on *states*. What a quantity becomes when it is read later is the transposed map. I use this map (`back`) and prove the link:
   `val_pow`: u read at time t = `back^t u` read now. Paper: `back` is F^-1 after the exchange (a,b) -> (b,-a), so N-step sum and test agree.

| Statement | Theorem in Lean | Scope |
|---|---|---|
| pairing kept, all times | `w_pow` | any commutative ring, any d |
| T3 (1): F^N + F^-N = sum of the 2d shifts by N cells | `back_pow_add` | q = p prime, N = p^k, any d |
| T3 (1): test for 0..N gives all integers s | `finite_test` | same |
| T3 (1): K half known, contains u, kept by rule and N-shifts | `standing_supply` | same |
| K known now fixes K at every time, both directions | `known_forever` | any commutative ring |
| something stays unknown | `something_unknown` | any half-known K with a non-zero member |
| T4, explicit u, all times and even shifts | `example_known_forever` | q = 2, d = 2, N = 2 |
| T1 for runs | `zero_slice` | any abelian group, d >= 2 |
| T1 for quantities: two states, same current values, different u at t | `box_not_known` | any commutative ring (all ZMod q), d >= 2, W <= 2t-2 |
| T5 | `two_memories` | any commutative ring, any d, three disjoint sets of cells |
| T3 (2) with the inequality (N+1)(2m+1)^d < (mN)^d | `exists_of_count` | p prime, any d |
| T3 (2), every prime, every d >= 2, every N = p^k >= 6 | `exists_standing_supply` | full existence, by Chevalley-Warning |
| N = 5, q = 5, d = 2 | `exists_five` | example below the bound 6 |

**Not in Lean:** T1 for d = 1; T2; the bound N >= 4 for d >= 3 (only through `exists_of_count` with a suitable m); composite q;
the word "uniform" (no probability here: "not known" means two allowed states differ); the shape of the u that exists.
**Check:** 14 `#print axioms`: only propext, Classical.choice, Quot.sound. No `sorry`, no `native_decide`. 837 lines. One harmless style warning.
**Compile:** from this folder `../../run.sh I4 60 lean --setup setup.json Supply.lean` (22 s). `setup.json` points Lean to the compiled BasicRuleFronts;
no shared folder was changed. This round: 13 runs, 7 stopped with errors (2 for the import path, 5 repairs to the file), 6 clean. 131.3 of 200 s used in all.
