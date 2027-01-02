# Proofs, direction 14 (one author, unreviewed)
Rule on Z^d, whole numbers, no wrap: x(t+1) = G(Sx(t)) − x(t−1), G(s) = ⌊(s+1)/3⌋, S = sum over the 2d neighbours. State (x,y) = (x(t),x(t−1)). ε = G(Sx) − Sx/3 ∈ {−1/3,0,1/3}; it depends only on Sx mod 3. M = S/3, symbol s(k) (d = 3: s = 2·mean of cos k_i, |s| ≤ 2). E = Σ(x² + y² − x My). Energy statements are for d = 3; section 1 for all d ≥ 1.

## 1. Residues are exactly white
**White start of depth T.** x_n(0) = 3^T X_n + Σ_{i<T}3^i a_{n,i}; x_n(−1) = 3^T Y_n + Σ_{i<T}3^i b_{n,i}. All digits a, b ∈ {0,1,2} are independent and evenly spread; X, Y are arbitrary (for instance a given wave), or random with finite variance and independent of the digits.

**Theorem 1.** For t = 0,…,T−1 and all cells n the residues ε_n(t) are independent and evenly spread on {−1/3,0,1/3}, in space *and* time. Moreover E[ε_n(t) x_j(t)] = E[ε_n(t) x_j(t−1)] = 0 for all n, j.

*Proof.* (i) *Digits.* Claim: digit j of x(t) equals S^t a_{·,t+j} + (function of a_i, b_i with i < t+j) mod 3, for t+j < T, t ≥ 0. True at t = 0. Step: digit j+1 of Sx(t) is S(digit j+1 of x(t)) plus carries from lower digits. Digit j of G(s) is digit j+1 of s+1, that is digit j+1 of s plus a carry. Subtracting x(t−1) brings in a_i with i < t+j and b_i with i < t+1+j. So the claim holds at t+1.
(ii) Hence Sx(t) mod 3 = S^{t+1}a_{·,t} + function of lower digits.
(iii) *Independence of rows.* Laurent polynomials in d variables over F_3 have no zero divisors, and S ≠ 0 mod 3. For cells n in a finite set and coefficients c_n not all 0, (Σc_n z^n)·S^{t+1} ≠ 0. So finitely many values of S^{t+1}a_{·,t} are independent and evenly spread, given all lower digits, all b, X, Y. ε(s), s < t, depends only on lower digits. Going through t gives the first claim.
(iv) *One cell given.* The same holds if in addition the whole number x_j(0) is given, for one cell j. Otherwise (Σc_n z^n)S^{t+1} would be a monomial, hence a unit, so S would be a unit; but S has 2d ≥ 2 terms.
(v) x(t) and x(t−1) are finite linear combinations of x_i(0), x_i(−1) and ε_m(s), s < t. By (iii), (iv) ε_n(t) has mean zero given each of these. ∎

(vi) *Two cells given, d ≥ 2:* the same. The Newton polytope of (Σc_n z^n)S^{t+1} is a sum with a d-dimensional cross-polytope, so it has at least 3 corners, all with non-zero coefficients. In d = 1 this fails: (z − 1/z)(z + 1/z) = z² − z⁻².

*Limits.* Depth T needs values spread over 3^T. On a finite torus with d = 3, S sends constants to 0 mod 3, so exact joint independence fails there (one relation per tick at least).
*Check:* all 9⁶ starts, d = 1, T = 2, with y = 0: the 81 outcomes of four residues (two cells, two ticks) occur 6,561 times each; all covariances with x_j are 0.

## 2. All near-energies
**Lemma 2.** A translation-invariant quadratic quantity of finite window W (cells per axis) is kept by the unrounded rule exactly if it is Q_{w,κ} = Σ_k w(k)E_k + (momentum-like part) = ⟨x,Tx⟩ + ⟨y,Ty⟩ − ⟨x,TMy⟩ + ⟨x,Ay⟩, T even with symbol w, A odd. w has degree at most W−2 per axis.
*Proof.* Per wave the step is [[s,−1],[1,0]] with two different eigenvalues except on a null set. Invariant Hermitian forms are then a real two-parameter family, spanned by E_k and i(x̄y − xȳ). The x² entry is w; the xy entry has even part −ws/2, whose degree is one higher than that of w and at most W−1. ∎

**Theorem 3 (exact source).** The local balance of Q has the source (x′_n − y_n)(Tε)_n + ε_n(Ax)_n, up to the divergence of a finite-range flux. From a white start its mean is **(2/27)·w̄ at every cell and tick t < T**, w̄ = mean of w over all waves = weight T_0 of a cell with itself.
*Proof.* ⟨x′,Tx′⟩ − ⟨y,Ty⟩ − ⟨x′,TMx⟩ + ⟨x,TMy⟩ = ⟨x′−y, T(x′+y−Mx)⟩ = ⟨x′−y,Tε⟩. For A: ⟨x′,Ax⟩ − ⟨x,Ay⟩ = ⟨ε,Ax⟩, since MA is odd. A translation-invariant bilinear density with zero total is a divergence. x′ − y = Mx − 2y + ε. By Theorem 1 only T_0·E[ε²] = 2T_0/27 stays. ∎

**Theorem 4 (mean heating of all near-energies).** Let E′ = Q_{w,κ} + linear part kept by the unrounded rule + Σg_n, with g any finite-window density, |g| ≤ C, and w(0) = 1. From a white start the mean gain per cell in t ≤ T ticks is (2/27)w̄t + θ·2C, |θ| ≤ 1.
(a) If every wave is counted within δ (|w − 1| ≤ δ), then w̄ ≥ 1 − δ.
(b) If Q_{w,κ} is never negative, then **w̄ ≥ (W−1)^{−3}**. Sharp.
(c) w̄ = 0 is possible; then w < 0 on an open set of waves.
*Proof.* Theorem 3; linear parts have source ∝ ε. The sum of g changes by at most 2C per cell. (b) Positivity gives w ≥ 0. With N = W−1 > degree, the average of w over the N³ waves k ∈ (2π/N)Z³ equals w̄, since other coefficients cancel. One term is w(0) = 1, the others are ≥ 0. Equality: w = Π_i |Σ_{j<N}e^{ijk_i}|²/N² (Fejér). (c) w = mean of cos k_i, i.e. T = M/2. ∎
*Why the quadratic part must be kept by the unrounded rule:* scale a start by Λ → ∞. The change of E′ per tick divided by Λ² tends to the change of its quadratic part under the unrounded rule. If that isn't 0, the relative error doesn't vanish even for strong waves.
*Honest limit:* the term 2C is beaten only for t > 27C/w̄, so noise 3^t. For corrections alone the bound 2C holds for every start and time, without noise.

**Theorem 5 (scatter), d = 3.** From a white start the change of Q (A = 0) in the first tick has variance per cell
(2/27)·E[((T(Mx−2y))_0)²] + (2/729)T_0² + (8/729)Σ_{a≠0}T_a².
If the noise has variance σ² per cell, this is at least (8/27)σ²Σ_aT_a² ≥ (8/27)σ²/(2W−3)³. *So no Q with w(0) = 1 is kept in the mean square.*
*Proof.* Write v = Mx − 2y. By (vi) E[ε_nε_m(Tv)_n(Tv)_m] = 0 for n ≠ m, and = (2/27)E[(Tv)_n²] for n = m. The mixed term with three residues vanishes by (iii), (iv) and symmetry. ⟨ε,Tε⟩ is a quadratic form in independent variables: E ε⁴ = 2/243, (2/27)² = 4/729. T and M commute; for independent x, y the noise part of the first term is ≥ 4σ²ΣT_a². Cauchy–Schwarz: 1 = w(0)² = (ΣT_a)² ≤ (2W−3)³ΣT_a². ∎
A wave in X, Y contributes (2/27)|w(k)|²v²: **the same for every Q with w(k) = 1.** This floor can't be removed. Bounded corrections change the accumulated error only by a term that doesn't grow with time.

## 3. Positive quantities can't be blind to noise
**Theorem 6.** Finite torus, any additive (or other) E′ ≥ 0 with E′ = 0 at rest. Let μ give every state of some set B ∋ rest positive probability. If the mean of E′ under μ is 0, as at rest, then E′ = 0 on B. *Proof.* A non-negative quantity of mean 0 vanishes wherever the probability is positive. ∎
So any positive energy has a higher mean in noise than at rest. If rest or a small packet turns into noise, it must rise by (volume) × (that mean).

## 4. A gap for every window (values mod q)
**Theorem 7.** Rule mod q, c = 3, d ≥ 1. W ≤ 2j+3 and (j+1)3^j + 4 ≤ q. There is c(W,q) > 0 such that for every torus with sides L ≥ 2W+3 and every real translation-invariant E′ = Σh_n with window W^d, under the even count of all states:
**⟨(E′∘F − E′)²⟩ ≥ c(W,q)·⟨(E′ − ⟨E′⟩)²⟩.**
*Proof.* Densities form a space of finite dimension that doesn't depend on L. Both sides divided by the number of cells are quadratic forms on it: sums of covariances of densities with windows ≤ W+2 at displacements |m_i| ≤ W+1. Two cells i, j of such windows satisfy |i − j − m| ≤ 2W+2 < L per axis, so no covariance sees the torus: **both forms are the same for all L ≥ 2W+3.** The mean of E′∘F − E′ is 0, as F is one-to-one. If the left form vanishes, E′ is exactly kept on the torus of side 2W+3; by the Lean theorem `torus_no_conserved_quantity` it is constant; so the right form vanishes. A non-negative quadratic form whose null space lies in that of another one bounds it from above on the finite-dimensional quotient. ∎
So the overlap after one tick is at most 1 − c/2, for any world size. q = 2¹⁶: W ≤ 19. c isn't computed.

## 5. Error estimates for a long wave *(argued from sections 2, 3)*
Block of λ³ cells, n periods of λ√3 ticks, wave energy per cell e_w = A²ω² ≈ 13.2A²/λ², heat e_h.
- Q_w: relative scatter (0.14/A)√n·√(1 + (e_h/e_w)·mean(w²)).
- Fejér, N = λ/4 cells: mean(w²) ≈ 19/λ³, so heat matters only for e_h > 0.7λA² (for E: e_h > 13A²/λ²). Mean gain 0.6n/A².
- With self-terms removed, w₀ = (F − F̄)/(1 − F̄): mean gain 0, same scatter.
- At the wrap time 0.25q² with A = q/8: n ≈ 9A²/λ; scatter ≈ 0.4/√λ.
