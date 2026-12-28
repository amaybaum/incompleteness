# Proofs, direction 3

Common setting (S). A finite set X of total states, a one-to-one law F, uniform weight on a set (shell) kept by F. Visible readout M: X→{1..m}. S(i)=ln #{x: M(x)=i}. The readouts are even under time reversal, so #(i→j)=#(j→i).

## Q1. What rates see
**(a)** ln(P_ij/P_ji)=S(j)−S(i) for every connected pair. *Proof.* P_ij=N_ij/N_i and N_ij=N_ji. ∎ So rate ratios give differences of S along the exchange graph and nothing more; each connected component keeps one free constant.

**(b) Silent layer.** Let π: X'→X be onto, F' one-to-one on X', πF'=Fπ, readouts M∘π. Then the number of states above x is constant along each orbit of F. *Proof.* F' maps the fibre over x one-to-one into the fibre over F(x). Going round the finite cycle, all sizes are equal. ∎
If the fibre size is the same number z for the whole shell, every visible law at any number of times is unchanged, and S'(i)=S(i)+ln z. *Proof.* The uniform weight on X' projects to the uniform weight on X. ∎ (If fibre sizes differ between orbits, only the weights of the orbits change.)

**(c) Consequence for a moving boundary.** Suppose 2^{N(x)} extra states sit above x, N the boundary's link count. If N changes along one orbit, no one-to-one law F' over F exists. So entropy that grows with the boundary can't be silent. It must be taken from other variables, and then (a) sees it.

**(d) Link bits.** Put a fair bit on *every* link of the world, copied to both end cells, frozen. The fibre size is constant, so (b) applies, whatever the boundary does. The information shared across any cut rises by ln2 × (crossing links). So shared information and S differ by an amount that rates never see.

## Q2. One slope for all places
Add: a kept energy e(visible)+E_H(hidden), coupling neglected; the hidden macrostate has no other kept label. Ω(E)=number of hidden states with E_H=E.
**(a)** For an exchange of energy ε at any place x of the boundary, the ratio is Ω(E+ε)/Ω(E). It doesn't contain x, the normal, the shape, or the form of E_H. ∎ So temperature is one number, for every law of the class. No first law is used.
**(b)** Let A(E) be the mean of *any* area functional over the hidden states at E. Then dS/dA=S'(E)/A'(E). It has no place label. ∎
**(c)** For two different local changes x,y (areas compared before resettling): (dS/dA)_x/(dS/dA)_y=(dE/dA)_x/(dE/dA)_y, as dS=βdE for both. ∎ So the entropy density of change is direction-independent iff the energy price is.
**(d) Several labels.** Let S(E,Q), A(E,Q) be smooth, κ≠0, and supply dE=Kκ dA+ΣΦdQ. Let slow work keep S: dS=0 when dE=ΣΦdQ. Then dS=βKκ dA, so S=f(A) locally, f'=βKκ. *Proof.* dS and dA have the same kernel. ∎
**(e)** If also β=g(κ), and A and κ vary independently on an open connected set of labels, then S=ηA+const and β=η/(Kκ), η one constant. *Proof.* f'(A)=Kκg(κ). The left side depends on A only, the right side on κ only. ∎
With one label only (uncharged round family) A and κ are tied together, and (e) says nothing.
*GR's symbols:* K=c²/8πG, β=τ_K/a_*, τ_K=2πc/κ give η=c³/(4G a_*).

## Q3. Obstruction for held shapes
Hypotheses: hidden energy E=U+E_b(X), entropy S=S_U(U)+s_b(X). X=RΩ, Ω a smooth body with positive curvature, R→∞; X can be held in any such shape from outside, work booked. s_b is translation-invariant and local: finite range, or per-cell influence o(r⁻³) in the sense of D/P3–P4. g is any constant Riemannian metric on space, A_g its area.

**Claim.** S=ηA_g+const+o(R²) for all U and X forces η=0. The same holds for E_b=μA_g: μ=0.

*Proof, finite range.* S may not depend on U at fixed X, so s_b carries it all. The density s(n) is linear on finitely many open cones covering almost all normals (record 10). Choose a patch of ∂Ω with normals inside one cone, C, and a smooth bump small enough to keep them in C. For a linear density v·n, the flux of a constant vector through two patches with the same edge is the same. So Δs_b=o(R²). But the first variation of A_g is −∫H_g φ with H_g≠0 (positive curvature), so ΔA_g is of order R². Hence η=0. ∎
*Fast fading.* The shape determines the density only up to a linear function of n (closed surfaces). Second differences along (1,e,0) kill linear functions. D/P4 gives |second difference at step 1/4D| ≤4T(D)=o(D⁻²), while √(nᵀMn) is strictly convex across directions and gives ≥const·D⁻². If s(n)−η|n|_M is not linear, some bump detects it. ∎
*Necessary condition:* per-cell influence not o(r⁻³), either on s_b or on the energy.
*Not covered:* rough boundaries with massless ripples; energies that use more variables than the shape, when these fade slowly.

**Prices.** On such a boundary the first-order price dE_b/dA_g is 0 at almost every place. The whole energy change sits where the normal crosses a kink direction.

**Same data, other area.** If "area" is *defined* as N and E_b=J·N, then dE_b=J dN for all shapes and places, exactly. So the obstruction needs an independent area. The price J then doesn't fall with size.

## Q4. A worked faceted case
E_b=J·N (nearest-neighbour links), number of hidden cells fixed, no entropy in the shape. N ≥ surface area of a polycube, equal to it. Among convex bodies of given volume the cube minimises ∫(|n₁|+|n₂|+|n₃|)dA (Wulff's theorem, textbook). For any box N=Euclidean area, so moving whole faces has price J for every face. Cut a corner by a staircase with legs L: ΔN=0 at leading order; the smoothed area changes by (√3/2−3/2)L²=−0.634L². So a neutral change alters the area.

## Q5. Long-range energy
Lattice field, value 1 on the cells of RΩ, zero far away. Field energy = C/2, C the capacity. As R→∞, C/R tends to the Euclidean capacity of Ω for every orientation. *Reason (textbook):* lattice-harmonic functions converge to harmonic ones, and smooth bodies are regular for the boundary problem; the lattice Laplacian's second-order part is a multiple of the Euclidean one by cubic symmetry. So no tuning is needed.
*Price on a slightly deformed sphere.* r=1+ζY_l: |∇u|=1+(l−1)ζY_l, H=2+(l−1)(l+2)ζY_l. The first-order price ∝|∇u|²/H is uniform iff 4(l−1)=(l−1)(l+2), so l=1 or l=2. For l≥3 it isn't uniform. l=2 is undecided at first order.
