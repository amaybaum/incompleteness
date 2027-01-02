# Critic K1 on direction 22 (special starts)

| Claim | Verdict |
|---|---|
| Theorem 1(a), Theorem 2, examples | CORRECT, every q ≥ 2, d ≥ 2 |
| Theorem 1(b), "no cone" | CHANGED STATEMENT |
| Theorem 4 (groups, prime q) | CORRECT |
| Extension by Pivato's theorem | **UNDECIDED** |
| Section 3, "no long waves at all" | **WRONG for local readouts**, right for the field x |
| Section 4, q^(−2b) | CORRECT |
| Verdict | Too strong |

## 1. Closed groups
The proof of (a) is right. Two repairs to (b):
- If nothing slides, ω isn't linear in κ: it is unrestricted (short memory).
- Flat pieces can meet the cone in curves: period-4 states give ω = π/2 for all κ. That circle has no weight.

> *For a closed group of states unchanged by rule and shifts, with its even count: correlations of local readouts either vanish after a finite time or come from exact sliding. On an exact cone ω = c|κ| they have weight only on finitely many rays and points, for each window size.*

Larger windows allow more rays. So an *approximate* cone, put in by the start, isn't excluded (Example 3).

## 2. Independent far regions
Theorem 4 holds. But as I remember Pivato's theorem, the rule's coefficients come from a commutative ring. Written for (p, y), the basic rule has 2×2 matrix coefficients that don't commute. The usual sparse form of F^(p^k) is missing as well. **So don't use the theorem without checking.** Non-group distributions stay open, even with independent far regions.

## 3. Unwrapped starts
Theorem 5 concerns x only. *Counterexample for readouts:* d = 3, x = (−1)^{n₂} f(n₁ − t), f random 0 or 1, with a random overall sign. Nothing wraps for q ≥ 5, and the distribution is unchanged. Then x² = f² slides along axis 1 with ω = κ₁, down to κ = 0. That is a long wave, in one direction.

> *In unwrapped, unchanged starts the field x has no spectrum near κ = 0. Quantities such as x² can have it. Whether they can show one speed in all directions is open.*

## 4. The verdict
"No known route left" may stand only as "we know of no example". Also open: non-group distributions, squares of the field in unwrapped starts, composite q, approximate cones for large windows. "A different basic rule looks more promising" is a judgement; label it so.

> *Even starts forget; closed groups only slide; both are proved. No start is known that gives observers light-like waves in all directions from the basic rule. That none exists isn't proved.*

**For the owner:** *Every special start we could fully analyse either forgets or merely slides along like a fixed pattern; none gives light, but some kinds of start remain unexamined.*

**Biggest gap:** distributions that aren't even counts on a group.
