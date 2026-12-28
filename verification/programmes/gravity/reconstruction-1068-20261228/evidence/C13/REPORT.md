# Second check 13 (B): six link numbers and OI's unrounded wave law

Processor time 31 of 45 s; four sealed sheets.

## 1. Construction: CORRECT, with the link bookkeeping
Number i at cell n becomes b_i = v − a_i. It crosses link i and becomes the number of the **opposite** end: a₋ᵢ(n+i, t+1) = b_i(n,t). Then v(t+1) = S(v)/3 − v(t−1) *(by hand; error 4·10⁻¹⁶)*. **K2's wording "moves one cell in its direction", keeping its label, fails** (error 3).
- **Starts:** v now is ⅓ of the near-end numbers, v before ⅓ of the far-end ones. For finite starts, Σ v(now) over even cells must equal Σ v(before) over odd cells, and vice versa: no steady uniform growth.
- **Other modes:** four of six have v = 0; two stand still, two alternate in sign.
- **Energy:** not OI's known one. Without standing modes, per wave number: Σa² = 1.5·E_OI/sin²ω. Unrounded, both are kept; with whole numbers only Σa² is.

## 2. Lifetime: qualitatively yes, the square law no
Box 32×8×8 (32×4×4 for 40), wavelength 32, noise 0.5. Σa² stayed exact with length-keeping maps. Ticks until the coherent share falls to 1/e:

| Strength of a per cell | 5 | 10 | 20 | 40 |
|---|---|---|---|---|
| nearest equal-length vector (**not one-to-one**) | 45 | 137 | 358 | 1,010 |
| K2's 1.7·strength² | 42 | 170 | 680 | 2,720 |
| one-to-one table below, cut-off search | 17 | 25; longer search 34 | – | – |

- Growth is about **|a|^1.5**. *Reason (counting):* equal-length vectors thin out on the sphere. Squared error ~ |a|^0.4 (0.88 to 2.37 from 5 to 80), so |a|^1.6 is expected.
- Extrapolated to 16 bits: some 10⁷ ticks, not 10⁹.
- *Failed sealed predictions:* lifetime ∝ |a|²; special gaps for smooth waves.
- One-to-one runs: up to 3 % unmatched cells, left unturned.
- *Controls:* unrounded law only as formula. Plain rounding: Σa² rose 97 % in 56 ticks (strength 5).

## 3. Speed and extra modes
- Nearest map, strength ≥ 10: OI's speed within about 0.1 %. One-to-one table: 1 to 7 % slower while it dies.
- Lost energy becomes noise, two thirds in the standing modes.

## 4. An explicit one-to-one table: yes
1. Let Σa = 3m + r; for r = 0 use b = m − a, for r = −1 change all signs.
2. For r = 1 link a and b of equal length and equal sum through d = a + b − m(1,…,1); the error is |d − ⅓|.
3. Order all d by length and pair greedily; self-pairs allowed.
4. This is an involution, computable by finite recursion, and keeps Σa and Σa² (6,000 trials with cut-off, no violation).
5. It lacks cubic symmetry and leaves some large errors.

## Statement I would sign
> *Six whole numbers per cell, reflected by a fixed table within vectors of equal length and passed across the links, form a local, one-to-one law with exact energy Σa² ≥ 0. Ever stronger waves follow OI's unrounded law ever better over any fixed time.*

The second sentence needs a suitable table (Theorem 2); unproved for the greedy one.

## For the owner
*A changed rule can keep an exact energy and imitate OI's smooth waves for a while, longer for stronger ones; but they decay into noise, and nothing in OI selects this rule.*
