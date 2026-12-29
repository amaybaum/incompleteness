# Standing supply under the released rule: proofs
Notation as in `STATEMENTS.md`. F(y,x) = (x, Ax - y). w((a,b),(a',b')) = sum over cells of a b' - b a' (mod q). S_n: shift by n. F keeps w and commutes with S_n. The programs are `st.py` and `sym.py`; `SHEET.md` was written before the runs.

**T1.** See report Q, Theorem S. A second proof for d >= 2: a quantity known at time t and supported in the box is a solution v of the rule whose slice at one start moment is zero. Such a solution is odd in time about that moment. So its support has the same widths at the mirrored time, and the front theorem of SM 4.1.2 gives v = 0.

**T2.** Let P be the ring of Laurent polynomials in d variables over F_q (shifts), E its field of fractions. Quantities form P^2, K is a P-submodule, and "all translates of u and v have w = 0" says that the P-valued form u_0 v_1* - u_1 v_0* vanishes (* inverts the variables). This form on E^2 is non-degenerate, so the span of K over E has dimension at most 1. P is a unique factorization domain, so K lies in P k for one pair k = (k_0,k_1) without common factor. (K = 0: nothing to prove.)
At time t every known quantity is g F^t k with g in P, g not 0. The Newton polytope of a product is the sum of the polytopes, applied to g k_0 and g k_1 separately; so along each axis the width of g F^t k is at least that of F^t k. By the front theorem (d >= 2), if k has widths at most W_k and F^t k has widths at most W along two axes, then 2t <= W_k + W. So no quantity is known in a box of width W once 2t > W + W_k. QED
In d = 1 the front theorem fails, because of the gliders (eigenvectors of F, for instance (1, X) with X the shift by one cell). But the pairing of a glider with its own translates is not zero, so K cannot consist of multiples of one glider. Then k has a part in both gliders, these run apart, and the conclusion of T2 holds in d = 1 as well.

**T3.** Let q be prime, N = q^k.
(1) *A finite test.* On quantities F + F^-1 = A. F and F^-1 commute and q = 0, so F^N + F^-N = A^N = A_N, the sum of the 2d shifts by N cells. Hence F^s = A_N F^(s-N) - F^(s-2N). For s > N both exponents are smaller than s in absolute value. So if w(u, S_{Nn} F^s u) = 0 for all n and 0 <= s <= N, then it is 0 for all n and all s >= 0, and for s < 0 because w(u, S_n F^-s u) = -w(u, S_-n F^s u). Then K = span of all S_{Nn} F^s u is half known, invariant under F and under shifts by N Z^d, and contains u. The start "K known to be zero, the rest uniform" is invariant under the rule.
(2) *Existence.* Look for u in a box of side mN in both slices: 2 (mN)^d unknowns in F_q. For 0 <= s <= N the pairing can differ from zero only if N|n_i| <= mN - 1 + N, so |n_i| <= m: at most (N+1)(2m+1)^d conditions. Each is a quadratic form without constant term. By Chevalley-Warning there is a solution u not 0 if 2 (N+1)(2m+1)^d < 2 (mN)^d, that is (N+1)(2+1/m)^d < N^d. For large m this holds if (N+1) 2^d < N^d: in d = 2 for N >= 5, in d >= 3 for N >= 4. QED

**T4.** q = 2, d = 2, N = 2. Let u = (a, 0), a = X + Y. The pairing with F^s u at shift n is the coefficient at n of a a* U_{s-1}(A) = (X/Y + Y/X) U_{s-1}(A) mod 2, U the polynomials with F^s = U_{s-1} F - U_{s-2}. Modulo 2, A^2 = sum of the shifts by 2 cells. So every power of A, and U_{s-1}(A), has no cell with both coordinates odd. The factor X/Y + Y/X moves an even cell to a cell with both coordinates odd. So the coefficient at every even n is 0. QED

**T5.** 0 = w(u-r, u'-r') = w(u,u') + w(r,r') for known differences u-r, u'-r'; the records r, r' lie in disjoint memories, so w(r,r') = 0. The cell and both memories are taken at the same time and are pairwise disjoint; without this the statement is false.

## Exact calculations
| q, d | N | box | solutions |
|---|---|---|---|
| 2, 1 | 1 | 2 | 0 of 15. The glider x_t(n) - x_{t-1}(n-1) has w = +-1 with its neighbour translate, so it isn't half known with N = 1 |
| 2, 2 | 1 | 3 | 0 (complete, as T2 requires) |
| 2, 2 | 2 | 3 | 232 (complete), smallest: the example of T4 |
| 2, 2 | 4 | 3 | 911 (complete) |
| 2, 3 | 2 | 2, older slice only | 47 (complete), same example |
| 3, 2 | 3 | 2; 3 older slice only | 0; 0 (complete) |
| 3, 2 | 9 | 4, older slice only | found (it passes the test for N = 3 too): a = [[0,0,2,0],[0,2,0,2],[2,0,2,0],[0,2,0,0]] |

Control: for each example all pairs with s <= 3N commute, although only s <= N was imposed.

## What it means and what it doesn't
- Report Q found that the common half-known start (all current values known) empties every box. T2: so does every linear half-known start that is invariant under all translations (q prime). T3: a start with a built-in period can keep a known quantity, with an unknown partner, at the same cells for ever. Point 4 of report Q ("a clash inside R") is therefore a property of the starts it used, not of the rule.
- A quantity known for ever records nothing by itself. It can show an added disturbance without noise: the reading is the known value plus the effect of the disturbance. For N a power of q no single cell is ever known for ever, only a link between cells. One unknown cell near it disturbs a standing quantity about half of the time (critic K1).
- The period and the pattern are put in by hand. Nothing says why a universe should start so. No compact device that uses the supply exists under this rule (it has no compact objects for d >= 2).
- T3 assumes q prime. Composite q, and periods that aren't powers of q, are open.

Corrected after the third report of critic K1 (N >= 5, the conditions of T5, the scope of T2 and the limits of use). `STATEMENTS.md` keeps the wording the critic saw.
