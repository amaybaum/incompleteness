# Hand check of PROOFS.md section 1 (done before any Lean)
No gap that breaks Theorem 1. Step by step:
- Step 0 (D_pp = D_yy, finiteness, E∘T): correct.
- Step 1: correct. If δ+e1 is in neither D_py nor D_yp, then y_n and y_{n-δ} don't interact.
- Step 2: correct, but not needed (see below).
- Step 3: law (T) is correct. Slip: n−k = Δ−e1, so the pre-images are at distance Δ+e1, not Δ+2e1. Harmless: Δ+e1 > δ.
- Step 4: correct. Only order is used: the influence of p_j after r−1 steps reaches sites ≤ j+(r−1)e1.
- Step 5: correct for c ≥ 3, but the long residue construction is not needed.
Simplifications found (used in the Lean proof):
1. Take τ = c·b in (T). Then G(s+cb) = G(s)+b exactly, so the second change is a pure translation after F. No "mixing", no disjointness, no separate case Δ = e1.
2. Once D_yy = D_pp = ∅, (T) holds for the leading Δ of D_py ∪ D_yp whatever its sign. One choice of p_{n−2e1} makes the step flat. So D_py = D_yp = ∅ at once. The bilinear step isn't needed.
3. The linear rest: change y_{n−2e1}; among the sites N(n) this alters S only at n−e1. Compare a flat and a crossing step: β_{n−e1} = 0. Done.
4. Only c ≥ 2 and "G monotone, G(s+c) = G(s)+1" are used, so the result is stronger than claimed. c = 1 is the unrounded rule, where it fails.
5. Z^d enters only through a translation-invariant total order whose largest neighbour e1 dominates (lexicographic order).
