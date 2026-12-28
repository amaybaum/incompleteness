# Proofs, direction 6

**Class C_n** (n ≥ 1, dimension d, m complex numbers per cell, ring or torus of L cells). One tick F is a finite product of
- linear layers: unitary, finite reach, same in every cell; symbol U_j(k), U(k) = product;
- nonlinear layers G: disjoint blocks B of bounded size, laid out periodically; on each block a one-to-one, volume-keeping, norm-keeping map that leaves Σ_{x∈B} x^α ψ_x unchanged for every multi-index |α| < n (each component separately).

M_B = span of polynomials of degree < n on B; P_B = projection onto its complement (per component). Write s for the M_B part, d = P_Bψ. Then G_B(s,d) = (s, g_s(d)). Example in any d: B = n+1 cells on a line along an axis, w = normalised n-th difference, δ = ⟨w,ψ⟩ ∈ C^m → any norm- and volume-keeping map of C^m. (Σ w_x x^α = 0 for |α| < n because the cells lie on a line.) Rotations between components, that is exchange between kinds, are included.
Noise μ: density ∝ exp(−N/ν), ν the mean of |ψ|² per number. Stationary for each layer.

Free wave: v(k) eigenvector, U(k)-frequency ω(k); φ_k(t) = v(k)†ψ_k(t)/√ν with unit variance; R = ⟨φ_k(t)φ_k(0)*⟩; loss E = 1 − Re(e^{iωt}R) = ½⟨|φ_k(t) − e^{−iωt}φ_k(0)|²⟩.

## T0. k = 0
Σ_x ψ_x is unchanged by every G, so (Fψ)_0 = U(0)ψ_0 exactly, for every state, not only on average. So the k = 0 wave keeps frequency ω(0) (its mass) and size for ever. For n ≥ 2 and in infinite space, Σ xψ_x likewise follows the free rule. ∎

## T1. Bound without any mixing assumption
Let p_j(k) = L^{-1} Σ_B ‖P_B(e^{ikx} ⊗ v_j)‖² for nonlinear layer j, v_j the unit vector carried there by the linear layers, ε(k) = 2Σ_j √p_j. Then p_j ≤ C|k|^{2n}, with C depending only on blocks, and
 **E(t) ≤ ½ t² ε², |e^{iωt}R − 1| ≤ (3/2) t² ε² (t ≥ 1).**
Any coupling strength, any masses.
*Proof.*
(1) e^{ikx} = e^{ikX}(Taylor polynomial of degree < n around X + O(|k|^n)). So ‖P_B(...)‖ = O(|k|^n).
(2) Given s, g_s keeps volume and |d|. (The map (s,d) → (s,g_s(d)) has the Jacobian of g_s.) So it keeps the uniform measure on spheres. Hence ⟨g_s(d) | s,|d|⟩ = 0, as ⟨d⟩ = 0. The change η_B = g_s(d) − d has mean zero, ⟨η_B s†⟩ = 0, and blocks are independent. d and g_s(d) both have covariance ν·1. So for a unit wave e: ⟨|⟨e,Gψ − ψ⟩|²⟩/ν ≤ 4p_j.
(3) Let A be composition with F, unitary on L²(μ). By (2), Aφ = e^{−iω}φ + ρ, ‖ρ‖ ≤ ε. (Each layer keeps μ, so layer errors add.) Then A^tφ − e^{−iωt}φ = Σ_{s<t} e^{−iω(t−1−s)}A^sρ has norm ≤ tε. The first bound follows.
(4) One-tick mean: with (2), a single layer gives |⟨e,Gψ⟩-correlation − 1| = |⟨P e,(T−1)P e⟩| ≤ 2p_j, T the response of g; cross terms of two layers ≤ 4√(p_ip_j). So |⟨φ,ρ⟩| ≤ ε². For s > 0, ⟨φ,A^sρ⟩ = ⟨A^{−s}φ,ρ⟩, and ‖A^{−s}φ − e^{iωs}φ‖ ≤ sε. Sum: |e^{iωt}R − 1| ≤ tε² + ½t²ε². ∎
For the line-block example in one dimension: ε² = 4(n+1)(2−2cos k)^n / binom(2n,n).

## T2. With forgetting
Let c(s) = ⟨ρ, e^{iωs}A^sρ⟩, |c(0)| ≤ ε². If Σ_s|c(s)| ≤ Kε² with K independent of k and L, then **E(t) ≤ ½(1+2K) t ε²**: fading at most of order k^{2n} per tick. By the memory expansion the frequency shift is then also O(k^{2n}). *Proof.* ‖Σ_{s<t}e^{iωs}A^sρ‖² ≤ t Σ_{|s|<t}|c(s)|. ∎ The frequency-shift statement is argued only.
Mode-coupling estimate (argued): slowest tails of c(s) come from (long wave) × (N density), ∼ s^{−d/2−n}, summable for all d,n ≥ 1.

## T3. Orders
Kinetic time of a massive wave: phase (ω(k)−ω(0))t ∼ k²t/(2m*) ∼ 1, so t ∼ 1/k². Crossing time of a fast wave: t ∼ 1/k.

| | loss and shift at t ∼ 1/k² | at t ∼ 1/k |
|---|---|---|
| T1 (no assumption) | k^{2n−4}: vanishes for n ≥ 3 | k^{2n−2}: vanishes for n ≥ 2 |
| T2 (forgetting) | k^{2n−2}: vanishes for n ≥ 2 | k^{2n−1}: vanishes for n ≥ 1 |

So **for n ≥ 3, mass, inertial mass and limiting speed are those of the linear part, with no assumption about mixing; for n = 2 under T2.** The bounds are uniform in m. For n = 1: if the shift is Ak² and the free curvature c²/(2m), then δ(1/m*) = 2A; relative change 2Am/c², small when the mass is small in cells.

## T4. Unfading long waves are free (converse, order one)
F: any one-to-one rule of finite reach, same in every cell, with a stationary product noise of mean zero and covariance ν·1 per cell. No difference structure and no phase symmetry assumed. R_k = one-tick correlation matrix. **If the k = 0 waves of all m components keep full strength in one tick (R_0 unitary), then Σψ_x follows a linear rule exactly, and for all k ‖(F^tψ)_k − Ω_k^tψ_k‖ ≤ C|k|t in the noise, Ω_k unitary.**
*Proof.* D_k = 1 − R_kR_k† is the covariance of the part of (Fψ)_k not linear in ψ_k (divided by ν). It is ≥ 0. By finite reach and independence it is a trigonometric polynomial, the same for all large rings. D_0 = 0, so the first-order term vanishes and D_k = O(k²). D_0 = 0 also says (Fψ)_0 = R_0ψ_0 almost surely. Take Ω_k from the polar form R_k = (1−D_k)^{1/2}Ω_k; the total one-tick error has norm O(|k|). Sum over ticks as in T1. ∎
So "bare long waves don't fade" implies "the interaction is invisible to long waves for t ≪ 1/|k|". The bound says nothing at t ∼ 1/k², where inertia shows. Not covered: a dressed wave, a nonlinear quantity Ψ with overlap 0 < Z < 1 with ψ_k. By D2 P4(d) it needs its own kept |Ψ_k|².

## T5. No force at long wavelength
C_n, any start of finite N, no noise. χ a smooth test function, ψ(t) = F^tψ. Then |⟨χ,ψ(t)⟩ − ⟨U^{−t}χ,ψ(0)⟩| ≤ 2 Σ_{layers,s} ‖Pχ_s‖ ‖ψ‖ ≤ C t ‖∇^nχ‖ ‖ψ‖. *Proof.* ‖Gψ−ψ‖ ≤ 2‖Pψ‖ and Gψ − ψ lies in the range of P; linear layers commute with shifts, so U^{−s}χ is as smooth as χ. ∎
For a start f of width ℓ take χ = U^tf: ‖F^tf − U^tf‖² ≤ 2Ctℓ^{−n}‖f‖². So any packet, or any number of overlapping packets of all kinds, at any amplitude, is free for t ≪ ℓ^n. For n ≥ 3 this covers the whole kinetic time ℓ²: no force changes the motion then. Conversion between kinds obeys the same bound.

## T6. A rounded candidate (arithmetic only)
x′_x = 2x_x − y_x + Σ_neighbours r(x_z − x_x), y′ = x, r(u) = u/3 rounded with r(−u) = −r(u), whole numbers. One-to-one (y is recovered from x′ and x). Bond terms cancel in pairs, so Σ(x′ − x) = Σ(x − y): kept. x → x + integer constant is a symmetry. The rule isn't of the form ⌊(Sx + r)/c⌋ − y. No stationary noise or energy is known for it.
