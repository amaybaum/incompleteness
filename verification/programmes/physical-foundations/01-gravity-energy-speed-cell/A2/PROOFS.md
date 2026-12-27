# A2 proofs
Notation: η = σ/ε² entropy per area; S joint entropy of the N boundary modes; σ = S/N; logarithms natural. ħ, c, G as in GR §3.

**P1 (free cells).** Ω = Q^B × X finite, |Q| = q, |B| = N, uniform law. The marginal on Q^B is uniform, so S = N ln q and σ = ln q. A bijection of Ω keeps the uniform law, so this holds at all times. If a mode is a pair of values, replace q by q². σ = 1 would need q = e (or q² = e, or q^m = e): impossible, since e is transcendental. *Recorded* (LIVT P8); pair version own.
*Counterexample without freedom:* allowed set = configurations constant on blocks of m cells; uniform law on it; S = (N/m) ln q, σ = (ln q)/m. No single cell is biased. So small σ does not imply biased cells.

**P2 (price in records).** Let Ω as in P1 and p uniform on E ⊆ Ω with |E| = e^(−R)|Ω|. Then H(p) = ln|Ω| − R. For any bijection φ, the law of φ^t is uniform on φ^t(E), same H. Subadditivity: H(p) ≤ S + ln|X|. Hence S ≥ N ln q − R, i.e. N ≤ (S+R)/ln q, and σ = S/N ≥ ln q · S/(S+R) for S > 0. For any law p, put R = ln|Ω| − H(p) (the "departure" of SM.md:330): the same proof. QED
Check: block example has R = N(1−1/m) ln q plus a non-negative rest; the bound gives σ ≥ (ln q)/m: attained.
Consequence: R ≥ S(ln q/σ − 1). q = 2, σ = 1.4e-6: 4.95e5 · S. *That an observer's records obey R ≤ S is an assumption, not a result.* An energy shell in the whole volume can have R of the order of the number of cells in the volume.

**P3 (σ the same on all horizons).** Assume s_H = s(A), a differentiable function, dE = c²κ dA/(8πG), and the match k_B T = ħκ/(2πc) with 1/(k_B T) = ds/dE. Then 8πG s'(A)/(c²κ) = 2πc/(ħκ), so s'(A) = c³/(4Għ) = 1/(4 l_P²). So ħ is independent of A iff s' is constant iff s = A/(4 l_P²) + const. QED. Write s = σ(A)A/ε² at fixed ε. If σ = σ₀A^γ with γ ≠ 0, then s' ∝ A^γ is not constant; γ = −1 gives s' = 0, no finite temperature.
*Argued application:* if σ comes from a low density of excitations, with entropy per cell ∝ ρ^p, 0 < p ≤ 1, up to logarithms, and ρ ∝ H² ∝ 1/A on de Sitter horizons, then γ = −p. The saturated case (σ = ln q) and a fixed hard constraint have γ = 0.
What it doesn't say: that a universal σ exists for other reasons.

**P4 (bias).** For one mode with its own entropy H(p); H(p) = σ if the modes are independent and alike, H(p) ≥ σ on average otherwise (P1 example). H(p) = Σ p_i ln(1/p_i) ≥ ln(1/p_max). So p_max ≥ e^(−H). The solved values in calc.out use the family (1−d, d/(q−1), …), which has the largest entropy at given p_max; so for given H it has the smallest possible d among laws with p_max ≥ 1/2. QED

**P5 (free data per area).** The boundary holds S/ln q free q-valued data (S = joint entropy). With S = A/(4 l_P²) the area per datum is 4 ln q l_P², for every σ. QED

**P6 (direction).** Count of GR.md:104: η(n) = σ‖n‖₁/ε_lat². ‖n‖₁ = 1 on an axis, √3 on a body diagonal. For σ > 0 the ratio of the two is √3, whatever σ is. A local first-law argument with one G on patches of every direction needs η(n) = 1/(4 l_P²) for all n: impossible with one σ. Allowing σ(n) ∝ 1/‖n‖₁ would repair it; under P1 σ(n) = ln q is fixed, so that repair needs another law. QED
Calibration on another patch: ε_lat² = 4κ_mσ l_P²; average coefficient (1/45)·4κ_mσ = 0.0889, 0.1333, 0.154 times σ for κ_m = 1, 3/2, √3.

**P7 (dimension four).** Let a rule on a lattice contain only dimensionless numbers, in a state fixed in lattice units. Let two massless excitations of the full interacting system have lattice frequencies w_i(θ) with w_i = v_i|θ| + o(|θ|). Physical k = θ/a, Ω = w/τ. The limiting speeds are v_i a/τ; their ratio is v₁/v₂, without a and τ. So at fixed rule δc/c does not depend on σ. If instead the rule is changed with a so that low-energy couplings stay fixed, the dependence runs only through the bare couplings. QED
A dimension-six term w_i = v_i|θ|(1 + d_i θ²) gives d_i a²k² = 6σ d_i (k l_P)²: this part does scale with σ. So the total difference at energy E is (v₁/v₂ − 1) + O(σE²/M_Pl²), and σ → 0 leaves the first term.
*Computed, model of LIVT P5 with κ = −0.80, one-loop running, sign ignored:* 1/α_i(Λ) = 1/α_i(M_Z) + ... as in SM.md:759, L = ln(Λ/M_Pl) = −½ ln 6σ. α₂−α₃ from 9.5e-4 (σ = 1) to 2.1e-3 (σ = 1.4e-6); on a grid for all σ ≤ 1 down to 10⁻⁴⁵ it is never below its value at σ = 1. It vanishes at σ = 2.5e3 (equal SU(2) and SU(3) couplings); there dimension six is 2.5e3 times worse, ln q would have to be 2.5e3, and equal couplings still do not relate gauge and matter fields (LIVT §4).

**P8 (fit).** Thresholds T₂, T₃ relative to U(1), x₂ = 2g₀², x₃ = 3g₀². For A, B > 0 the ratio ln(1+Bx₃)/ln(1+Bx₂) falls strictly from 3/2 to 1 (SM §6.3, item (ii)). So a solution exists iff 1 < T₃/T₂ < 3/2, T₂ > 0. T₂ = 16.14 + 1.157 L, T₃ = 19.07 + 1.767 L. This gives −4.8 < L < 161. Control: σ = 1/6 (Λ = M_Pl) returns δ₀ = 9.93, B = 5.70, A = 8.22, against the recorded 9.91, 5.62, 8.3; the difference is the rounding of 39.4.

**P9 (limits).** −2σ/15 > −1e-3 gives 7.5e-3; axis −σ/3: 3e-3. K = 2σ/15/(2M_Pl²) < (4e22 GeV)^(−2) gives σ < 15 (1.22e19/4e22)² = 1.4e-6. Nuclei: factors A², A⁴ (LIVD P4). Cubic, all 46 events: 1.5e-5 A⁴/X² (LIVD P7). Thresholds ∝ σ^(−1/4) (LIVD P1).
