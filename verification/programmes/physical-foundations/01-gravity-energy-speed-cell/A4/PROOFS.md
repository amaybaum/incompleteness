# A4: proofs
Own derivations unless marked. Scripts: `k.py`, `k2.py`, `k3.py`; Lean: `A4.lean`, `A4.out`.
α_a = g_a²/4π. C_a(s) = charge factor (Casimir) of species s under force a. Speeds are long-wave limits, relative to the common tree cone. δ_s = relative shift of species s.

## T1. Factorisation: where a coupling becomes a speed shift
**Class 𝒞.** (H1) Without interaction all matter species of one field type (scalar, or fermion) have the same wave operator K, with one cone. (H2) They interact only through link fields A^a, by U = exp(iΣ_a A^aT^a), T^a in the species' representation. (H3) To leading order the link fields have mean zero and covariance δ^{ab} g_a² P_μν, with one shape P for all forces. (H4) Order g² is kept. (H5) A mass term, if one arises, is tuned away.
**Statement.** Every species of type t has the correction Σ_s(p) = [Σ_a g_a²C_a(s)] σ_t(p), with σ_t the same for all species of that type. Hence **δ_s = κ_t X_s, X_s = Σ_a α_aC_a(s)**.
*Proof.* At order g² the operator K[U] contributes one term with two link fields at one link, and one with two single link fields joined by K⁻¹. In both, the matrices T^a and T^b stand next to each other (K⁻¹ is the unit matrix in the index). Averaging gives Σ_a g_a²P T^aT^a, and T^aT^a summed over one force is C_a(s)·1 by Schur. The rest involves only K and P. ∎
**Remarks.** (i) Nothing quantum is used: any averaging rule with (H3) will do. In a classical ensemble the back-reaction term has the same matrices if the links' response is also δ^{ab}g_a²(common shape) and the start variance of matter is the same for all species. (ii) P may itself be induced; the forces need only share its shape. (iii) κ_t is a pure number. It contains no lattice spacing, no σ and no coupling.
**The breaking term.** Write σ_t = Aω²+B|k|²+… near the cone ω² = c²k². A multiple of ω²−c²k² only changes normalisation. κ_t measures the rest: κ_t ∝ −(A + B/c²) (SPEED/FINAL section 4). This rest is a symmetric traceless tensor with a time axis, "space against time".

## T2. Four-way symmetry removes it
If a symmetry of K and P exchanges the (rescaled) time axis with a space axis, then the second-derivative tensor of σ_t is a multiple of the metric, so κ_t = 0 for **all** couplings and charges. *Proof.* A symmetric rank-two tensor fixed by all permutations and sign changes of four axes is a multiple of the unit tensor. ∎ This is the control case "unequal couplings, one speed".

## T3. Closed form and sign of κ for charged scalars
**Setting.** Euclidean Z⁴, weights w₁=w₂=w₃=1, w₀=ξ² (ξ = space step/time step; tree speed 1). K(k)=Σ_ν w_ν k̂_ν², k̂²=2−2cos k. Scalar action Σw_μ|φ(x+μ)−U_μφ(x)|². Link action with the same step ratio, Feynman gauge: ⟨A_μA_μ⟩ = g²/(w_μK), g² = 4πξα. ∫ = zone average.
Put T_ν = ∫ w_νk̂_ν²/K², T_s for a space axis, T_t for time, I = ∫1/K = 3T_s+T_t.
**Theorem.** κ_S = −πξ [ T_s(1−3/ξ²) + T_t(1+1/ξ²) ].
**Corollary.** κ_S = 0 for ξ = 1 and **κ_S < 0 for every ξ² ≥ 3.** At OI's ratio ξ²=3: κ_S = −(4π/√3)·T_t = −4√3π∫k̂₀²/K² = −0.2895.
*Proof of the corollary.* ξ=1: T_s=T_t. ξ²≥3: both terms are ≥ 0 and T_t > 0, since its integrand is positive. ∎
*Proof of the theorem.*
1. The two-link term gives +g²I cos p_μ in every direction. The other gives −g²Σ_μ w_μ∫ (2−2cos(p_μ+k_μ))/(K(k)K(k−p)).
2. Write 1/K = ∫₀^∞e^{−sK}ds for both factors, total time u = s+t, t = ux. In direction ν the exponent is 2w_ν[s cos k+t cos(k−p)] = 2w_νR cos(k−φ), Re^{iφ}=s+te^{ip}. So R = u − ux(1−x)p²/2+…, φ = xp+…. The integrals are Bessel functions I₀, I₁.
3. Let z_ν=2w_νu, g_ν=e^{−z}I₀(z), r_ν=I₁(z_ν)/I₀(z_ν), G=Πg_ν, S=Σw_μ(1−r_μ). Averages over x: x(1−x)→1/6, (1+x)²→7/3. The p_ν²-coefficient of the integral, divided by w_ν, is
 J_ν/w_ν = ∫u du G [ (13/6)r_ν + (u w_ν/3)(1−r_ν²) − (u r_ν/3)S ].
4. G′ = −2SG and r_ν′ = 2w_ν(1−r_ν/z_ν−r_ν²). Integrate the last term by parts. The boundary term is the same for all ν, because r→1. The terms with 1−r² cancel, and **J_ν/w_ν = const + 2∫u G r_ν du**.
5. So with Z_ν the coefficient of p_ν² divided by w_ν: Z_s−Z_t = −g²{ (I/2)(1−1/ξ²) + 2∫uG(r_s−r_t)du }.
6. T_ν = ∫G z_ν(1−r_ν)du. Hence 2∫uG(r_s−r_t)du = T_t/ξ² − T_s. Integrating (uG)′ gives I = 3T_s+T_t.
7. δc/c = (Z_s−Z_t)/2. Insert I. ∎
*Infrared.* Single integrals diverge logarithmically; a common cut-off factor e^{−m²u} changes only the direction-independent constant as m→0. The difference converges (r_s−r_t ~ 1/u, G ~ 1/u²).
*Checks (computed).* Step 3 against a direct four-dimensional sum with mass: 0.013674 / 0.013671 and 0.022124 / 0.022117. Values: ξ²=3: −0.2895 (LIVT P12: −0.288); ξ²=50: −0.4644 (−0.465).
*Fermions (computed, `k3.py`, `k4.py`).* Same steps for the naive fermion, D=Σw_ν sin²k_ν, a_ν=w_ν sin²k_ν/D, c_ν=(1+cos k_ν)/2: z_ν/g² = −I/(2w_ν) + (1/2w_ν)∫a_ν/K − 2∫a_ν(2c_ν−Σc)/K², κ_F = 4πξ(z_s−z_t). ξ²=3: −0.7948, −0.7977, −0.7991 for mass² 0.08, 0.04, 0.02; limit −0.800(1). ξ=1: 0. No sign proof.
*Not proved:* the sign for 1<ξ²<3 (computed: negative at 1.2 and 2). For ξ<1 it is positive at 1/3 *(computed)*.
**Real time, full step.** Put 1/ξ² = −1/3 formally. The bracket becomes (2/3)(3T_s+T_t): only the sum I is left. This is the form of R-SOF P6 *(recorded, proved there)*: κ = −(2π/3√3)I₀, I₀ = zone average of 1/(2 sin ω) > 0. My value: −0.6993. So the class includes the quantised normalised wave rule of SM §4.1 with a charged scalar.

## T4. Gauge choice and field size do not matter (control)
A change of gauge parameter adds a pure-gauge Gaussian part to the link field. It multiplies the matter two-point function in position space by 1+λg²(Δ(x)−Δ(0)). In K this adds a multiple of K(p) plus a term K(p)²·(…). Both vanish, or only rescale, on the cone. So the **normalisation** changes and the **speed** does not. Rescaling a field multiplies both kinetic coefficients (`normalisation`, Lean). ∎

## T5. The force carrier, from charged scalar loops
**Statement.** One charged scalar contributes to the (μν) part of the squared field strength Z_μν = (w_μw_ν/3)∫uG r_μr_ν du. With elementary light at tree cone 1: δ_light = 2πα Σq²·ΔZ, **ΔZ = (ξ/3)∫uG r_s(r_s−r_t)du < 0 for every ξ>1**, 0 at ξ=1, > 0 for ξ<1.
*Proof.* The p_ν²-part (ν≠μ) of the loop is −w_μ²∫4sin²k_μ/(K K). With ∫4sin²k e^{z cos k} = 4I₁(z)/z and the coefficient −(z_ν/12)r_ν from T3 step 2 one gets Z_μν. r is strictly increasing: r = ⟨cos θ⟩ for the weight e^{z cos θ}, and dr/dz is the variance of cos θ. ∎
ξ²=3: ΔZ = −0.00122 (LIVT P4: −0.0012), so κ_light = −0.00764 per charge squared. A scalar of charge 1 has −0.2895. Equality would need Σq² = 37.90 *(computed)*, not a whole number. With real-time full step matter shifts light by zero (R-SOF P7, recorded); charged matter is then slower than light for every α > 0.

## T6. When can the matter shifts agree? (κ ≠ 0)
**(a)** For all couplings iff all C_a agree (`protected_iff`; FLD4).
**(b) No help from couplings [new].** If C_a(s) ≥ C_a(s′) for all a, one strictly, then no positive couplings give equality (`ordered_never`). Charged against neutral is such a pair. So is **u against d**: δ_u−δ_d = κα_Y/3, whatever α₃ and α₂ are (`u_d_iff`).
**(c) General list.** Positive couplings that equalise all species exist iff no real combination of the difference vectors C(s)−C(s′) has all components ≥ 0 and one > 0. *(Stiemke's alternative, known.)*
**(d) Higher orders.** At α_Y=0, without Yukawa couplings, an exact symmetry exchanges u and d. So if the shifts have an expansion, δ_u−δ_d = α_Y[κ/3 + O(α)]. Higher orders cancel it only if the O(α) constant is near 13 (κ=−0.80, α≈0.02). *(The symmetry step is proved for one lattice form for both species; regularity of the expansion is assumed.)* ∎
**(e) Equal couplings are not enough.** With α₃=α₂=α₁=α (hypercharge weight 3/5): X/α = 21/10, 8/5, 7/5, 9/10, 3/5 for Q, u, d, L, e. All five differ (`equal_couplings`). Equality returns only if the species fill **one** irreducible multiplet of a larger group and its extra force fields act with the same coupling. SU(5) isn't enough: 12/5 for (d,L), 18/5 for (Q,u,e). The 16 of Spin(10) is enough, with a neutral extra member. The 35 of SU(6) holds Q, L, u, not d and e (ONE).
**(f)** Equal Casimirs do not require a symmetry: SU(3) labels (0,8) and (4,5), sizes 45 and 165, have the same value *(both have (p+1)²+(p+1)(q+1)+(q+1)² = 91)*. Equality then holds at this order only.

## T7. One speed can always be tuned, in exactly one way
Let species s have an own bare speed b_s (allowed: LIVT P2), and physical speed c_s = b_s+αf_s(b,α), f Lipschitz in b with constant L, αL<1. Then for every common target v there is exactly one b with all c_s = v. *Proof.* b ↦ v−αf(b,α) is a contraction. ∎ So one-speed laws form a graph: N−1 conditions, for N species, on N−1 extra numbers. "Impossible" is false; "one law in a set of codimension N−1" is true.
**One number instead of N−1.** By T1, κ_t=0 equalises all matter of type t at once, for all couplings and charges, at this order. So conditions count per field type and order, not per species. The order α² then has its own constants.

## T8. Differences only
A factor common to all species, even depending on place and time, is a change of units of time and cancels in every δ_s−δ_s′ (`common`). For a "charge" proportional to energy the shift is common in this sense. Charge factors that are only proportional, C(s′)=λC(s), give δ_s′=λδ_s: equal only for λ=1.
