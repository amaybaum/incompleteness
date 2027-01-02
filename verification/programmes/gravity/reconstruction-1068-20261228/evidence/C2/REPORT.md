# Second check 2: critic K2's own proofs

22.2 s of processor time; sealed sheet, extended once (item 5).

## 1. Positive offset field plus one scalar: CORRECT, with narrower words
- *Positivity.* π = (1−A²)φ̇ + A·∂φ gives h_φ = ½(1−A²)φ̇² + ½|∂φ|² + V. With V ≥ 0, the same form for σ, and κΠ²/2, every term is ≥ 0 for |A| < 1.
- *Self-source.* D1's Theorem 2 covers σ: div Π = h − c(x), and h contains σ's and the offset field's energy.
- *Interaction.* Flux +κm₁m₂/4πr, scalar −g²m₁m₂/4πr. Own static two-shell check, g²/κ = 0, ½, 1, 3 (κ = 0.2): 0.20005, 0.10000, 0.00000, −0.39947. Predicted: 0.2, 0.1, 0, −0.4.
- *Limits.* Ȧ = κΠ, so the law reaches |A| = 1 after about 1/(κ|Π|). As run, massless waves feel only the repelling flux.

**I sign:** "Responding space isn't needed for a local self-sourced law with energy density ≥ 0 while |A| < 1, in which massive bodies attract. The attraction comes from an added scalar of supplied strength. The self-sourced flux itself repels. Stability beyond |A| = 1 and one strength for all kinds aren't shown."

## 2. No boundary from static matter, shell energy: CORRECT
- Δw = Vw with V = κh_m/2 ≥ 0, bounded, w → 1. A negative minimum is impossible; a zero would force w = 0 everywhere. So w > 0 (point masses not covered).
- Shell: b = (κμ/8π)w_L and w_L = 1 − b/L give 1/E = 1/μ + κ/(8πL). Then ∂E/∂μ = w_L² = N, and ∂E/∂L = κE²/(8πL²) → 8π/κ. κ_surface = 2w_L b/L² → 0 as μ → ∞.

**I sign:** "Finite static matter never makes N = 0 here. Along held shells, heat and κ_surface both go to zero; the rest is the holder's work. The first law is neither confirmed nor refuted."

## 3. Matrix M: CORRECT for d ≥ 2 and M invertible
- The static energy is |ρ|²/(2k·M⁻¹k). For M > 0 like repels like in every direction.
- Otherwise some v has v·Mv < 0. Take k ⊥ v, D = v cos(k·x): div D = 0, energy negative for long waves. With several links per cell, take k ⊥ Σvᵢeᵢ.

**I sign:** "For a finite-range quadratic energy of one link field with invertible long-wave matrix, attraction of distant like sources in even one direction implies unstable long waves. Singular matrices stay open."

## 4. Only spheres for the 1/r influence: CORRECT, and simpler than written
- The jump gives |∇u| = H/2 on S. Then ∂ₙP = |∇u|²(4|∇u| − 2H) = 0.
- Identity checked: residue 0, general harmonic u.
- In the metric u⁴δ, div(u²∇P) is u⁶ × the Laplacian of P, and infinity is a smooth point. Integrate: the boundary term is zero, so T = 0. Hopf isn't needed. T = 0 gives ∇²(u⁻²) = 2Pδ, so u = C/|x−a|.

**I sign:** "In flat three-space, with G = 1/(8πK|x−y|) and the same K as for spheres, a smooth compact boundary with connected exterior obeys the relation for all inside points only if it is one sphere." K varying with shape isn't covered.

## 5. The n = 1 generator: CORRECT in substance; "force" is too strong
- With n_j = |d_j|², ∂h/∂n₁ = a·n₂²/(n₁+n₂)². A phase on each d_j: local, one-to-one, canonical; norms and sums kept.
- *Scaling.* h has degree one, so height drops out. The long-wave equation keeps its form under x → λx, t → λ²t; persistence follows if it is well posed *(argued)*.
- *Own lattice (pair phase 1.5, a = 1).* Widths 8, 16, 32, 64, 96: change 0.101, 0.096, 0.096, 0.103, 0.109. Alone: 0.
- *Two cautions.* For pair phase θ < 3a/4 the generator isn't convex; at θ = 0.5 the change fell from 0.080 to 0.055. Shifts of centre and mean momentum fell with width: mostly distortion. Convergence isn't established.

**I sign:** "For n = 1 an interaction exists whose effect after ℓ² ticks shows no decrease up to width 96. So "free" is wrong for n = 1. A lasting net push isn't shown."

## Direction 3: I accept K2's report
All four required changes are right; I withdraw "needn't be a separate assumption". One nuance: 2(i) does exclude place- or direction-dependent temperature on one settled boundary.

### Corrected Answer
- Shared information isn't what exchange rates see. In finite reversible laws with even weight, rates fix entropy differences and leave one constant per connected family. Frozen link bits drop out exactly.
- A fully settled boundary whose hidden states carry only the energy label has one temperature, whatever its shape or direction. This gives neither S = ηA nor one η.
- With the first law supplied for several labels, and slow work keeping S, S is locally a function of A. Then S = ηA + constant holds **if and only if** temperature depends on κ alone (A and κ independent). One universal action a\* and a common density are exchangeable assumptions, not a saving.
- ħ and the slope form of 1/4 need the slope only. The amount A/4, the lattice spacing and the density in line 444 need more.
- No boundary term of finite range, or with fast-fading influence, equals ηA_g + constant on all smooth convex shapes at leading order, for any constant metric, unless η = 0.
- For settled horizons, #1309 becomes the question whether first law and temperature use the same smooth area. For local, unsettled patches it stays open.
