# K1 on S1 (special starts)

**Verdict.** Theorem A is correct, along all times and for every q. I reworked it line by line and found no gap that matters. Theorem B is false as written but easily repaired, and the headline has a wrong quantifier. I close two further gaps (PROOFS.md).

| Claim | Verdict |
|---|---|
| **A**: N(T) tends to infinity, all T, all q, d >= 2 | **CORRECT.** |
| **A'**: rate log T/log log T | **CORRECT**; holds for all q, not only primes |
| **Cor. 1**: windows tend to the even count | **CORRECT**, for fixed s |
| **Headline**: every independent start, "unless *each* cell's pair is confined" | **CORRECT AFTER A CHANGE** |
| Gibbs starts, "translation invariant or not" | **CORRECT AFTER A CHANGE**: energies must be bounded uniformly in the cell |
| **Cor. 2**: no waves at any wave number | **CORRECT**, but only between the *start* and T |
| **Cor. 3**: invariant laws | **CORRECT** |
| **C**: exceptional times | **CORRECT** for odd primes; "complete list" is too strong |
| **B**: never-wrapping starts | **CORRECT AFTER A CHANGE** |
| **B2**: independent parts | **CORRECT** |
| **D**: formation | **CORRECT**, but narrower than it sounds |
| **Example E** | **CORRECT**, but flattering |

## Corrected statements

- **Headline.** "...every start with independent cells whose pair laws stay *uniformly* away from cosets of proper subgroups." Counterexample to the original: all cells 0 except one random cell. For q = 3 a two-cell window then has at most 9 of its 81 contents, for ever. Starts mixing confined and free cells aren't decided.
- **B.** Mixing must be required of the *state* (both slices), not of one slice at one time. Counterexample: x_t(n) = (h(n1-t) - h(n1+t)) c(n2), c = (1,0,-1,0) repeated. It is an exact bounded solution with x_0 = 0 everywhere, yet x isn't 0.
- **C.** The times with at most K active cells have the form T + s = q^m t with t <= t_K, up to finitely many. t_K exists but isn't computed. Composite q and q = 2 are open for this list.
- **D.** It excludes effects on one *compact window*. For prime q, one starting value can be read exactly from 2d distant cells after q^m ticks and one cell after 2q^m. That is an echo, not a wave.
- **Example E.** Of the 16 equally strong basic components only 2 lie on the cone; 7/8 of the basic strength moves at other speeds (0.48 to 1.58 where 1.3 was wanted). It refutes a general no-go. It isn't a candidate for light.

## New

1. **Two late moments.** For the same starts, local quantities at T0 and T0+s tend to their even-count correlation *uniformly in the distance and in s*. *Proved on paper.* Open: their sum over all distances.
2. **Shift-invariant start plus independent noise.** The whole wave-number spectrum of the correlation between start and T tends to zero in total strength, even if the start has long-range order. *Proved on paper.*

## Calculations (own program, 7.7 processor seconds, two sealed sheets)

- S1's 80, 400, 2000 reproduced.
- Minimum per block grows for q = 2, 3, 4, 5, 6, 9 and three characters each.
- Two late moments, q = 3: the minimum over all distances and all s up to 27 is 1, 12, 84, 536 at T = 1, 3, 9, 27 (dip: 120 at T = 24). Control with the start in the middle: 4, as predicted.
- D: the effect vanishes from T = 2, 4, 4 on for widths 2, 3, 4, within the bound 3W/2.

## OI's papers

No contradiction. SM section 4.2 leaves the stationary law open. Corollary 3 narrows this for the *basic* rule on the infinite net: no Gibbs law of finite range with bounded energies on both slices is unchanged, except the even count. The rounded rule is untouched.

## Criteria

Met: 9 and 10. Missed: 1, 4, 7, 8. By hand only: 2. Without noise only: 3. Missed for compact windows: 5. Open: 6.

## Second round?

**No.** What remains are noise-free, long-range ordered starts, which must carry the answer themselves. Worth doing: Theorem A in Lean, and a reader for my two additions.
