# Direction 5: rounding and energy for a finite alphabet

## Result
**Theorem** *(proved on paper; unreviewed).* Rule x' = ⌊(S x+1)/3⌋ − x_before mod q on Z^d, any d ≥ 1. Let E be a sum of real densities of one finite window, at most **w cells along one axis** and of any finite size along the others. The densities may be any functions and differ from cell to cell. If E is conserved and q ≥ Q(w), then E is constant.

Q(w) = 6 for w ≤ 3. For w ≥ 4: Q(w) = (j+1)·3^j + 4, with j = ⌊(w−2)/2⌋.

| w up to | 3 | 5 | 7 | 9 | 11 | 13 | 15 | 17 | **19** | 21 |
|---|---|---|---|---|---|---|---|---|---|---|
| q at least | 6 | 10 | 31 | 112 | 409 | 1,462 | 5,107 | 17,500 | **59,053** | 196,834 |

**So q = 2^16 covers all windows up to 19 cells along one axis.** This replaces Theorem 1b. *Level:* impossibility for a stated class.

## How the gap was closed
1. **Carry the far-left change forward**, not backward. Then it doesn't grow. Only the near step, the tip, must stay a step of one; free cells ahead of it ensure that.
2. **Swallow it.** A free cell steers the rounding residue beside the left change. If the left step hasn't wrapped, one of two neighbouring values swallows it. Each stage costs a factor 3 in steering range: hence the bound on q.
3. **Go round the wraps.** A wrap on the left is split into unit steps. Each time, the tip's own past wrap moves one step further back. After j steps it's out of reach, and the mirror image of point 2 applies.

**Check of points 1 and 2 on the real rule** (d = 1, random surroundings, sheet sealed first). D = distance of the pair; "failed" = no control value worked.

| q, D | trials | swallowed | wrapped (point 3) | failed |
|---|---|---|---|---|
| 6, D=2 | 3,000 | 3,000 | 0 | 0 |
| 10, D=3 and 4 | 6,000 | 5,790 | 210 | 0 |
| 31, D=5 and 6 | 4,000 | 3,947 | 53 | 0 |
| 112, D=7 and 8 | 2,000 | 1,991 | 9 | 0 |
| 65,536, D=17 and 18 | 300 | 300 | 0 | 0 |
| *control, q below the bound:* 6, D=5 | 3,000 | 2,734 | 207 | 59 |
| *control:* 10, D=7 | 3,000 | 2,831 | 147 | 22 |

Two further controls failed too (6, D=7: 17; 31, D=9: 2). So the method can fail below the bound; that doesn't mean an energy exists there. Point 3 is proved on paper only.

## Time-dependent quantities
The critic's extension is **correct**, with two additions: all E_t need one common window, and for one-sided time the argument must be run at late times.
**Statement:** if E_{t+1}∘F = E_t for all t ≥ 0, then every E_t is constant. This holds for whole numbers (c ≥ 3, any abelian group), and mod q for real values if q ≥ Q(w). So nothing alternates in sign, and nothing is kept only by F^k (mod q: if q ≥ Q(w+2k−2)).
The critic's counterexample at q = 4 lies below the bound 6.

## What remains possible for an energy of the finite rule
For q = 2^16 an exact, real, additive energy would need windows of at least 20 cells along *every* axis; whether such a one exists is open. Otherwise only approximate, non-additive or infinite-range quantities remain, ones valid only for special starts, ones with values modulo a number, or operators that aren't functions of the configuration.

## Not reached
- **All w for one fixed q.** The steering range shrinks by 3 per stage. Neither proof nor counterexample found; q = 5 is open too.
- *Tried:* counting histories from random starts (just fails to decide) and a contraction estimate for mean squares (fails, since the left side contracts too).
- The bound is probably not sharp, above all for d ≥ 2.

*Strongest objection:* the double bookkeeping (lags of influence, first wraps) needs a second reader.
**First for the critic:** section 4 of `PROOFS.md`: does the changed cell p_{m+e1} really stay out of the first j−1 backward maps? Then the count of runs in Lemma N.
Processor time: 5.6 s.
