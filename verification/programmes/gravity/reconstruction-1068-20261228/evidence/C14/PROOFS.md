# Proof for second check 14 (one author, unreviewed; nothing was run)
Notation: D15, C10, D19. a = c² = 1/3. General relativity's equations (lapse 1, shift 0, minimal scalar) are imported.

**S0 (error).** For long waves ½T_C10 = ½c⁴(∂_ix∂_jx − x∂_i∂_jx), and δ_ij n̈ = ½c²δ_ij(ẋ² + c²x Lap x), n = (a/4)x². The sum is T_min + G, G_ij = −(c⁴/4)(∂_i∂_j − δ_ij Lap)x², as K2 says. G has zero divergence but the same order as T_min; h·G enters the next order.

**S1 (repaired source, exact).** n_t = (a/4)x_t²;
 ρ = ½ρ_C10 + Lap n, P_i = ½P_C10,i + D_i(n_{t+1} − n_t),
 **T_ij = ½T_C10,ij + δ_ij(n_{t+1} − 2n_t + n_{t−1}) + a(D_iD_j − δ_ij Lap)n_t.**
Places fit (corners for i = j, squares else). If x_{t+1} + x_{t−1} = Ax_t + X_t with any X, then exactly
 ρ_{t+1} − ρ_t = D·P + ½(x_{t+1}X_t − x_tX_{t+1}),
 P_i(t+½) − P_i(t−½) = D_jT_ij + F_i, F_i = (a/2)[x_t(n+i)X_t(n) − x_t(n)X_t(n+i)].
(C10 Q1 with the force kept; the n-terms are identities, whatever the law.) For long waves ρ, P, T are now those of the minimal scalar. ∎

**S2 (rule).** One copy is u_t = (x_t, x_{t+1}, h_t, p_t); p_t belongs to t+½. For given kicks X, Y, Z the *kicked step* is
 x_{t+2} = Ax_{t+1} − x_t + X(t+1), h_{t+1} = h_t + 2p_t − δ tr p_t + Y(t+½), p_{t+1} = p_t − inc(h_{t+1}/6) + T(t+1) + Z(t+1).
*Kicks.* X is D19 R1's terms ½ tr p ẋ + c²[½∂_i(tr h)∂_ix − ∂_i(h_ij∂_jx)]. Y and Z are the terms h·p, and h·h, p·p, h·∂x∂x, h·ẋ² of the canonical equations for h and p. ε⁴ parts only, in D15's units (matter strength 2c²).
*Placing.* Each factor sits at its natural place (∂ → D; ẋ(t) → ½(x_{t+1} − x_{t−1})). It is moved to the target place and time by the symmetric average over the nearest places and ticks. Times needed are supplied by M₀^{±1}, the kicked step with zero kicks.
*Two copies u, ũ.* First step u with kicks computed from ũ_t; then step ũ with kicks computed from the new u_{t+1}. Each half is one-to-one, as the kicks don't depend on the copy being moved; so is the whole. Finite reach both ways. No linearised M₀ is needed: this replaces "2M₀N". ∎

**S3 (starts).** Infinite net, x a smooth lump of width ~1/k, ũ₀ = u₀. Tensor waves of order ε² may be added. The constraints at ε² and ε⁴ have the form s(h) = given, D_ip_ij = given. They are solved by h = δψ, p = D_iw_j + D_jw_i. The given parts are finite lumps at ε² and fall like 1/r⁴ at ε⁴, so the net's Green function gives a solution. ∎

**S4 (copies agree).** x at ε and h, p at ε² follow M₀ in both copies, from equal starts: equal for ever. The kicks at ε³, ε⁴ depend on these only, so they are equal in both copies, and so are x at ε³, h and p at ε⁴. ∎ (Beyond ε⁴ nothing is claimed.)

**S5 (defect).** Let Q(t) at corners and Q_j(t+½) at edges be the ε⁴ products in the two kinds of constraint, placed as in S2: 𝒮 = s(h) − 2ρ − Q, 𝒱_j = D_ip_ij − P_j − Q_j. At ε² both stay exactly zero. At ε⁴, by S1 and D15 P1, exactly:
 𝒱_j(t+1) − 𝒱_j(t) = E_j := D_iZ_ij − F_j − [Q_j(t+3/2) − Q_j(t+½)],
 𝒮(t+1) − 𝒮(t) − 2D_j𝒱_j(t) = E := s(Y) − (x_{t+1}X_t − x_tX_{t+1}) − [Q(t+1) − Q(t)] + 2D_jQ_j.
The unknown ε³ and ε⁴ fields have dropped out. E and E_j contain only M₀'s orbit.

**S6 (size).** Give weight 1 to each D, to p and to a time difference of x; weight 0 to h and x. By M₀'s law all ticks needed can be written through data centred at the defect's own time: at t+½ for E, (½(x_t+x_{t+1}), x_{t+1}−x_t, ½(h_t+h_{t+1}), p_t); at the full tick t for E_j, (x_t, ½(x_{t+1}−x_{t−1}), h_t, ½(p_t+p_{t−1})). Both sets are exact and centred.
- *Lowest weight.* X, Y·D², Z, Q, Q_j have weight ≥ 2. (Y itself: h·p, weight 1, and s adds 2.)
- *Parity.* Rule, places and averages are unchanged by time reversal about the target time (p and ẋ change sign) and by point reflection about the target place (each D changes sign). E is odd in time and even in space: an odd number of p, ẋ and an even number of D. E_j is even in time and odd in space. **So both contain odd weights only: 3, 5, 7, …** This is the statement "centring forbids relative order k", for all terms at once.
- *Weight 3.* Here D → ∂, averages → 1, and M₀ → the linearised equations with source T_min (this is where S1's repair is needed). What remains is the ε⁴ part of Dirac's identities ∂_t𝓗_j = 0 and ∂_t𝓗 = ∂_i(q^ij𝓗_j). It is zero. The one extra term, ∂_i(h_ij𝓗_j) with 𝓗_j at ε², is replaced on the net by the centred D_i(h_ij𝒱_j), which vanishes exactly.

So only weight ≥ 5 is left. ∎

**S7 (bound).** Let U(t) be a number such that |D^m h|, |D^m p|/k and the products of two factors D^m x, D^m ẋ/k are at most Ck^mU(t) (powers added) up to tick t, for the finitely many m needed. M₀'s linear part commutes with D. So D^m of the free wave x, and of h driven by T, obey the same laws with starts and sources smaller by k^m: if this smoothness holds at the start, it lasts, with U(t) growing at most like a power of t. Hence
 **|E_j|, |E| ≤ C k²·k³U(t)² per tick,** |𝒱(t)| ≤ Σ|E_j|, |𝒮(t)| ≤ Σ|E| + 2ΣΣ|D_jE_j|. ∎
C depends on the vertex and the smoothness, not on k, t or strength. The statement concerns coefficients of the expansion in ε, not finite strength.

**S8 (second correction, after K2; replaces the lists of Z and Q in S2 and S5).**
*The gap is real.* With x_{t+1} + x_{t−1} = Ax_t + X one has x_{t+1}x_{t−1} = ¼(Ax_t+X)² − ẋ², ẋ = ½(x_{t+1} − x_{t−1}), and x_{t+1}² + x_{t−1}² = ½(Ax_t+X)² + 2ẋ². So, up to higher weight, ρ = ρ_min − ½xX and T_ij = T_min,ij + ½c²δ_ij xX. S6's weight-3 step used ρ_min and T_min also with X present; that was wrong.
*Repair.* **Z_ij = Z_ij(S2) − ½c²δ_ij xX, Q = Q(S5) + xX**, both at corners, at the full tick of X.
*Cancellation at weight 3.* F_j = c²X∂_jx − ½c²∂_j(xX), while Einstein's identity needs c²X∂_jx. The rest +½c²∂_j(xX) in E_j is cancelled by D_iZ_ij. In E: x_{t+1}X_t − x_tX_{t+1} → 2ẋX − ∂_t(xX), needed 2ẋX. The rest +∂_t(xX) is cancelled by −[Q(t+1) − Q(t)].
*Weight and parity.* X has weight 2, is even in time and space, and sits at the corner of x; so xX has the parity of the other terms of Z_ii and Q. S6's parity step is untouched, and only weight ≥ 5 remains.
*Linear constraints.* xX is of order ε⁴; nothing at ε² changes. S5's identities hold for any Z and Q.
*One-to-one.* In Z the product xX is computed from the other copy, like all kicks. T(t+1) uses x_{t+2}, already known when p moves.
*Other places with the acceleration of x.*
- n_t: none. n_{t+1} − 2n_t + n_{t−1}: yes, included above.
- P_i, with n_{t+1} − n_t: a function of x_t, x_{t+1} only; none.
- G's counterterm: x_t only; none.
- Kicks X, Y, Z and Q, Q_j otherwise: use ẋ and h, p on M₀'s orbit, where the force is zero at this order; none. The h–h terms contain no x.
- Linear tensor parts: s(h) and D·p contain no time difference, and Y, Z enter S5 explicitly; none.
- Starts: ρ₀ contains x_{−1} = Ax₀ − x₁ + X(0). The terms with X are finite lumps of order ε⁴ added to the given part; S3 still solves them. ∎
