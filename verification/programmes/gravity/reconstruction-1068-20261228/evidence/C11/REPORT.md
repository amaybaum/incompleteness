# Reading of C9: Lemma A, Theorem B

**Both results CORRECT; two steps need repair (given here).** No programs.

## Lemma A
- **(1)** Correct. Digit a_{t+e−1} doesn't touch x(t−1) mod 3^e.
- **(2)** Correct for h = 1. *The general h is wrong:* for e = 1, c = 0, h = ψ̄ uses only digits ≤ t−1, and the mean is 1. It isn’t needed: the new h, expanded in characters, is absorbed into c₃.
- **Digits used** have index ≥ t−D, not t−D+1 (last case e = 1, c = 0). ε(s), s < t−D, still doesn't contain them.

## Theorem B
- **No recent residue:** correct; two given cells need d ≥ 2.
- **One recent residue:** *gap.* Lemma A is used at t−D with depth 2D. It frees only residues older than t−3D. Those from t−3D to t−D remain.
  *Repair:* count them as "two residues". Such means are fixed numbers: since x(−1) is random too, one tick sends the even measure mod 3^{k+1} to the even one mod 3^k.
- The range then holds, even up to t ≤ T−D.

> **Statement.** d ≥ 2, white start with x(0) **and** x(−1) spread. If all averages of p vanish, then for 3D+1 ≤ t ≤ T−D, E g_n(t) = constant + a fixed linear expression in the unrounded mean contents.

With x(−1) fixed, this proof needs t ≥ 7D+1.

## Consequence
Correct in d = 3, if
- the averaged quadratic part is kept by the unrounded rule;
- the given wave has mean 0 in **both** starting slices.

Positivity and scaling survive averaging.

## Scatter example
The identity is exact. "About 1/D" is argued: it needs nearly uncorrelated ticks.

**Limits:** whole numbers, infinite net, noise of width 3^T, mean only. Nothing for weak noise or long times.
