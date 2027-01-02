# Proofs, direction 17 (one author, unreviewed; textbook tools, novelty not claimed)
Units: spacing 1, k_B=1. u_i=ln w_i, r=ln ρ, U=Σu_i. ε_i=2−2cos k_i, s=Σε_i, ⟨·⟩=mean over the zone, G₀=⟨1/s⟩=0.252731 (Watson).

## P0. Dictionary
Long waves of ½ρφ̇²−½Σw_i(∂_iφ)² read √−g|g⁰⁰|=ρ, √−g g^{ii}=w_i. Static metric with rate N=eⁿ and space metric γ: put ĝ=N²γ. Then w_i=√ĝ ĝ^{ii}, √ĝ=Πw_i, ρ=√ĝ e^{−4n}. With γ=e^{−2n}ĝ in d=3, R(γ)=e^{2n}[R̂+4Δ̂n−2|∇̂n|²], so
 ∫N√γ R(γ) = ∫√ĝ [R̂ − 2|∇̂n|²] (up to edge terms). (1)
The Einstein energy of a static metric is −1/(16πG) times (1). Newton's potential n sits only in the second term.

## P1. Heat is blind to site weights (exact)
**Theorem 1.** H=Σp_x²/2ρ_x+V(φ;w), any net, any number of kinds, any V (interactions allowed) that doesn't contain ρ, Gibbs state at temperature T. Then F[w,ρ]=F_V[w]−(T/2)Σ_x ln ρ_x+const.
*Proof.* The momentum integral is Π(2πTρ_x)^{1/2}. ∎
At fixed ĝ (fixed w), n=−(1/4)(ln ρ−U). So F has n only in the term 2TΣn_x: **no gradient of n in any order.** If the two-derivative part of F were −c∫√ĝ[R̂−2|∇̂n|²], comparison at fixed w gives c=0. ∎ (Not a net effect: true whenever the number of momenta per place is fixed and V is free of ρ.)
**Limit of Theorem 1.** A mass or self-interaction that reads the same metric is √−g·U(φ) with √−g=√(ρΠw_i). It contains ρ, so the theorem doesn't cover it. Continuum estimate, small mass m, flat ĝ: K=−Δ+m²e^{2n}, δK=2m²n, ∫d³k/(2π)³ 1/((k²+m²)((k+q)²+m²))=(1/8πm)(1−q²/12m²+…). This second-order term gives
 F₂ ∋ −(T m³/8π)|n_q|² + (T m/96π) q²|n_q|²; (1a)
the δ²K part, 2m²n², adds only more terms without derivatives. So a gradient term appears, with the sign of 1/G>0, namely 1/G=Tm/12. But: (i) terms without derivatives accompany it and win for waves longer than 1/m; (ii) for shorter waves the expansion in q fails; (iii) the heat kernel's R̂ term is +(Tm/48π)∫√ĝ e^n R̂, which has the sign of G<0. The two don't form (1). Argued on paper after the run; no program.

## P2. Uniform term
F₀/T per cell=½[f(u)−r], f=⟨ln Σe^{u_i}ε_i⟩.
**Theorem 2.** f is convex, and strictly convex in every direction except (1,1,1), where f(u+s)=f(u)+s. Second derivative at equal weights: ∂²f/∂u_i∂u_j = G₀(δ_ij−1/3).
*Proof.* Log of a sum of exponentials: the second derivative along v is the variance of v under probabilities e^{u_i}ε_i/Σ; zero for almost all k only if all v_i are equal. (Same for any finite set of neighbours with positive weights, along changes of ln w that aren't common to all.) Value: ⟨∂/∂k₁(sin k₁/s)⟩=0 gives G₀−1/6−(2/3)G₀+½⟨ε₁²/s²⟩=0, using sin²=ε−ε²/4, ⟨ε₁/s²⟩=G₀/3. So ⟨ε₁²/s²⟩=1/3−2G₀/3; the rest from Σ_j⟨ε_iε_j/s²⟩=1/3. ∎
Coordinate freedom would need a function of √ĝ=Πw_i only (uniform stretches x_i→λ_ix_i of fixed volume change nothing). f isn't: every volume-keeping stretch costs (T/4)G₀|u|²+… per cell, a term **without derivatives**.
*Several kinds:* F₀=ΣT/2[f(u^a)−r^a]: still strictly convex in each shape. In ln of each speed it's linear: no term pulls two speeds together.
*Flat family:* w→λw, ρ→λρ leaves F₀ unchanged, for massless waves. With r and U free, F₀ is linear and has no resting point. A fixed mass term μ in V spoils it: slope −½⟨μ/(ws+μ)⟩.

## P3. Two-derivative term on the flat family (exact)
w on link xy = √(λ_xλ_y), ρ=λ. K=√λ(K₀+V)√λ, V_x=Σ_y(√(λ_y/λ_x)−1). ln det K−Σln λ = ln det(K₀+V) = G₀ΣV_x−…, ΣV_x=Σ_links[2cosh(½δ ln λ)−2]≥0, V~½Δln λ, and its second-order term is −(T/4)|V_q|²⟨1/(s_k s_{k+q})⟩ with ⟨…⟩≈1/(8|q|), so O(|q|³). So
 **F=(T/8)G₀ ∫|∇ln λ|²+O(|q|³), positive.** (2)
This changes g to λ×(flat metric): a conformal scalar. For that family R(ĝ), ĝ=λ²δ, gives +2λ|∇ln λ|², so (2) read as ±curvature has the sign opposite to −R̂/(16πG) with G>0; and at fixed w/ρ, n=½ln λ, so (1) gives √ĝ[R̂−2|∇n|²]=(3/2)λ|∇ln λ|²: same conclusion.
Waves see only V~½Δln λ: their speed doesn't change.

## P4. General second order
F₂/T=¼Σ_q M_ij(q)u_iu_j*, M_ij=δ_ij/3−⟨V_iV_j/(s_ks_{k+q})⟩, V_i=4sin(k_i/2)sin((k_i+q_i)/2), u at link middles. M(0)=G₀(δ−1/3). For q along 3, M=M(0)+q²b+O(|q|³), computed (r.py): b₁₁=b₂₂=0.0097, b₃₃=0.0267, b₁₂=0.0037, b₁₃=0.0183. Curvature √ĝR̂ needs (0, ½, ¼, ¼)×const (from 2Σ_k∂_kγ_i∂_kγ_j, i,j≠k, γ_i=(U−u_i)/2). Best multiple 0.0535, misfit 46%.
*Caution:* since M(0)≠0, a redefinition u_i→u_i+α∂_i²u_i shifts b by αM(0). So only the entry on (1,1,1) is free of convention: Σb_ij=G₀/2, which is (2).
Controls: Σb=0.12641 (exact 0.12637); the |q|³ part of the sum is −0.0316 fitted against −1/32=−0.03125 from P3 (found after the run); direct ln det on 8³: 0.132317 against 0.132324.
*Tail (argued):* the first non-analytic term is |q|³, so two far defects in supplied weights attract or repel like T/r⁶.

## P5. Time
Uniform shear, slow against wave periods: each wave keeps E/ω, so E₂=(T/4)(1/3−p/2)|u|², p=1/3−G₀; at rest in equilibrium F₂=(T/4)(1/3−p)|u|². Numbers 0.2930 against 0.2527. So M(ω,q) has different limits for ω≫q and ω≪q at order zero: the response isn't given by a local action Σ(A u̇²−B|∇u|²−…); between the limits waves absorb energy (Landau damping, textbook).

## P6. Zero-point variant (input F4)
Massless waves, uniform weights: E₀=½ħ⟨√(Σw_iε_i/ρ)⟩ ∝ ρ^{−1/2}. A covariant volume term is √−g=√(ρΠw_i) ∝ ρ^{+1/2}. **Never equal**, for any net and kinds. Shear second derivative at w=ρ=1: 0.178ħ>0 (Cauchy–Schwarz gives ≥¼⟨Σu²ε/√s⟩). Here ρ does get gradient terms, not computed.
