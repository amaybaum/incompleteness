# Proofs, direction 19 (one author, unreviewed; general relativity's vertex is imported)
Notation as in D15, C10. Strength: x ~ ε, h and p ~ ε². c² = 1/3 (cells per tick, squared) for matter and tensor. D̄ = centred difference, bar = centred average (net or time).

**R0 (minimal source, exact).** C10's source is twice the density of a scalar field with the extra coupling ¼Rx². Halve it and add n_t = (a/4)x_t²: ρ = ½ρ_C10 + Lap n, P_i = ½P_C10 + D_i(n_{t+1}−n_t), T_ij = ½T_C10 + δ_ij(n_{t+1}−2n_t+n_{t−1}). Then ρ' − ρ = D·P and P' − P = D·T stay exact and T symmetric. For long waves ρ = ½ẋ² + ½c²|∂x|², P = c²ẋ∂x, T_ij = c⁴∂_ix∂_jx + δ_ij½c²(ẋ² − c²|∂x|²) + a double curl. ∎ Let **M₀** be C10's rule with this T (exact linear constraints, one-to-one, finite reach).

**R1 (leading-order coupling, lapse 1, shift 0; continuum).** q_ij = δ_ij + h_ij. The equations are the canonical ones of
 𝓗 = Σ [ (π^ijπ_ij − ½π²)/√q − √q R(q) + π_x²/(2√q) + ½√q q^ij∂_ix∂_jx ] (units c = 1, suitable strength).
*Matter:* ẍ = c²Lap x + ½ tr p · ẋ + c²[½∂_i(tr h)∂_ix − ∂_i(h_ij∂_jx)]. (With h' = h + 2p − δ tr p one has (tr h)˙ = −tr p.)
*Forces:* ρ̇ = ∂·P − kρ − k_ijS^ij, Ṗ_j = ∇^iS_ij − kP_j, with k_ij = ½ḣ_ij, S the stress. There is no force ρ∂ψ in this gauge; it appears as change of the lengths. With lapse 1 + n the force −ρ∂_jn is added.
*h–h terms:* the quadratic parts of (ππ − ½π²)/√q and of √q R, and their derivatives; also h × T in p'.
*Identity (Dirac, known):* for any data ∂_t𝓗_i = 0, ∂_t𝓗 = ∂_i(q^ij𝓗_j). Being graded in ε, it holds separately at order ε⁴, once the constraints hold at ε².

**R2 (transfer).** Replace each derivative by D or D̄ and each product by centred averages at the staggered places; times are centred by the free rule M₀^{±1}. Let N(u) be the resulting terms of order ε³ (in x) and ε⁴ (in h, p). *Rule:*
 **u_{t+1} = M₀²(u_{t−1}) + 2·M₀N(u_t)** ("M₀N": the kick, centred between t−1 and t+1; two copies of the state per cell).
*One-to-one for any N:* u_{t−1} = M₀^{−2}(u_{t+1} − 2M₀N(u_t)); finite reach both ways. ∎ (This doubling makes any force reversible, so one-to-one alone forbids nothing.)
Constraints: 𝒮 = s(h) − 2ρ(x) − Q(h,p,x), 𝒱_j = D_ip_ij − P_j − Q_j(h,p,x), Q's the centred ε⁴ parts of 𝓗, 𝓗_j.

**R3 (theorem, order ε⁴).** *Let the start be smooth: each D costs at most a factor k; the constraints hold at ε² and ε⁴; both copies start on the same orbit through ε². Let U(t) bound the size (h,p/k and x², amplitude) at tick t. Then per tick |false 𝒱| and |false 𝒮| ≤ C k²·(k³U(t)²), k³U² being the size of the single terms in the law.*
*Proof.* (a) The part of the constraints linear in the ε⁴ fields propagates exactly (D15 P1). (b) x at order ε³ enters ρ only through x_{t+1}N_t − x_tN_{t+1} (C10 Q3), an exact identity. (c) So the defect is a local polynomial in the ε fields of x and the ε² fields of h, p. These follow M₀ exactly, in both copies. (d) Each term has the continuum's symbol times 1 + O(k²): centring forbids a relative order k, and ω² = c²k² + O(k⁴) for both laws. (e) The leading symbols sum to zero by R1's identity, as both speeds are equal. (f) x stays smooth, being free; h, driven by a smooth T under a translation-invariant linear rule, does too. ∎
*Adding up:* the false 𝒱 grows at most as Σ_t, the false 𝒮 as Σ_tΣ_t with one more D. No instability enters at this order.
*Scope:* order ε⁴ only. Where U(t) becomes of order 1, or a packet's deflection does, the expansion ends.

**R4 (equal speeds are needed).** The constraint and the generator of the ticks are the same 𝓗. Let matter have speed c_m, the tensor c_g. Then ∂_t𝓗 = c_g²∂·(tensor part of 𝓗_i) + c_m²∂·(ẋ∂x part). 𝓗_i, which moves matter and tensor alike, has a fixed relative weight. So a rest (c_m² − c_g²)∂·(ẋ∂x) of relative order k⁰ remains. Rescaling matter's 𝓗 by λ gives it the speed λc_m and the same condition. ∎ Free sources needed no common speed; matter that feels h universally does.

**R5 (gauge).** On the net, for *any* lapse n (corners) and shift u_i (edges): h' += D_iu_j + D_ju_i and p' += D_iD_jn − δ_ij Lap n leave all four linear constraints exactly alone, as s(Du+Du) = 0 and D_i(D_iD_jn − δ_ijLap n) = 0. n and u may be local functions of the state or obey wave laws of their own. ∎ With lapse 1, shift 0 (D15's rule) resting matter gives h ~ κρt²: h is of order 1 after a free-fall time ~ R/(c√ψ), ψ the potential, *before* T_g ~ R/(cψ). So this gauge can't carry the expansion to T_g. The harmonic choice (n, u with wave laws) turns all components into waves *(known in the continuum; on the net argued)*. Then h stays of order ψ and the expansion reaches t ~ T_g.

**R6 (relative k⁴).** *Source.* For every law x' + x₋ = Σ_n a_n(S^n + S^{−n})x + bx: sin W sin w = Σ_n a_n sin(K·n) sin(q·n), and sin(K·n) = Σ_i c_ni(K) sin K_i with trigonometric polynomials c_ni. So ρ ~ sin²w, P_i ~ sin w Σ_n a_nc_ni sin(q·n), T_ij ~ Σ_{n,m} a_na_mc_nic_mj sin(q·n) sin(q·m): exact, local, symmetric. ∎ (Halves combine to whole places, since sin(q·n) sin(K·n) = ½[cos k₂·n − cos k₁·n].)
*Rule (argued).* D → (9/8)Δ₁ − (1/24)Δ₃, four-point averages; the exact linear constraints survive, as all differences commute. Matter: x' + x₋ = 2x + c²Lx + (c⁴/12)L²x, giving ω² = c²k² + O(k⁶); likewise inside the tensor's f. Ticks: u_{t+1} = u_{t−3} + (4/3)(2N_t − N_{t−1} + 2N_{t−2}) in the frame moving with M₀: reversible, one order pair better. This law is no longer OI's: OI's own ω² = c²k² + (c⁴k⁴ − c²Σk_i⁴)/12 already misses at relative k². By C10 Q5 (conditional) no fixed reach is exact.

**Test** (`v.py`, 0.34 s). Fields depending on z, q = diag(A,A,B), full non-linear 𝓗 on the net, matter coupled both ways, ticks continuous, lapse 1; arbitrary smooth data. Defect of the identity R1 relative to its terms, sides 16, 32, 64, 128:
| | ratios for 𝓗 | ratios for 𝓗_z |
|---|---|---|
| two-point | 3.71, 3.80, 3.95 | 3.86, 3.90, 3.98 |
| four-point | 13.5, 15.1, 15.8 | 13.4, 14.1, 15.6 |
| matter speed × 1.2 | 0.96, 0.99, 0.98 | 3.97, 3.86, 3.95 |
Failed side prediction: at a tenth of the amplitude the relative defect should fall tenfold; 𝓗_z: 9.4, 𝓗: 111 (its quadratic part seems to cancel in this reduction; not explained).
Not tested: three dimensions, travelling tensor waves with the vertex, the rule R2 with its ticks, long runs.
