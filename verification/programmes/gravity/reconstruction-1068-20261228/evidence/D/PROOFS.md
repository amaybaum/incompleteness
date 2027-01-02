# Proofs, packet D

Units: lattice spacing 1. η is the density per Euclidean area. I use the same letter for its extension with η(λn)=λη(n), λ>0. "Isotropic" means η(n)=η₀|n|, η₀>0. Densities are averaged over the lattice offset of the plane.

## P1. Range floor
**Claim.** Let a count be Σₓ f(pattern of Ω in x+B), f any real function, f(empty)=f(full)=0. Let W be the largest sup-norm of a difference u−v, u,v∈B. (For weighted links, W is the largest |v|_∞.) Let δ=(max η−min η)/(max η+min η) over unit normals, η>0. Then δ ≥ tan²(¼ arctan(1/W)) ≈ 1/(16W²).

**Proof.** Take n=(1,e,0). The pattern changes only at offsets n·v, so η(n)=Σₖ(tₖ₊₁−tₖ)fₖ with tₖ the ordered n·v (record 10, class P). Order changes only where n·(u−v)=0, that is a+be=0 with integers |a|,|b|≤W. For 0<e<1/W this needs a=b=0, and then the two offsets agree for all e and add nothing. So η is linear in e on [0,1/W]. (It is continuous, since an interval that changes order has length zero there.) On unit normals at angle t to the axis, η=a cos(t−t₀) for t in an arc of length θ=arctan(1/W). On an arc of length θ the ratio max/min of such a function is at least 1/cos(θ/2). So δ ≥ (1−cos(θ/2))/(1+cos(θ/2)) = tan²(θ/4). ∎

## P2. Response of a finite-range count
**Claim.** Let n₀ be any normal. Take a flat patch with normal n₀ and the bump λh, h smooth, zero at the edge. Size goes to infinity at fixed λ. For all small λ the leading change is δN = λ·g(h), g not depending on λ. The area change is δA = (λ²/2)∫|∇h|² + O(λ⁴). So δN/δA tends to 0 or to ±∞ as λ→0, never to η₀≠0.

**Proof.** η is linear on finitely many cones that meet at 0. Near n₀ only the cones containing n₀ matter. So η(n₀+q)=η(n₀)+G(q) with G homogeneous of degree one, for |q|<r(n₀), r>0. The normal of the bumped patch, per base area, is n₀−λ∇h. So δN=∫G(−λ∇h)=λ∫G(−∇h). ∎ At an axis normal, r is |q₁|+|q₂|<1/W.
This holds for any W. A count with tiny δ has the same defect at slopes below 1/W.

## P3. Boundary information is a local count
Let σ be a translation-invariant random field, finite alphabet. Order Z³ lexicographically. "Past" is the set of earlier cells. In a finite box, for a cut into Ω and Ω^c,

I(Ω:Ω^c) = H(Ω)+H(Ω^c)−H(all) = Σₓ I(σₓ ; past on the other side | past on x's own side).

*Proof.* Chain rule for each of the three entropies, in the same order. ∎ No energy function or Markov property is used.

Define ε(D)= sup over P ⊂ past∩Λ_D of I(σ₀ ; past outside Λ_D | σ_P). Λ_D is the box |v|_∞≤D.
- A cell whose box Λ_r misses the plane contributes at most ε(r).
- Replace each term by g_D = H(σₓ|own-side past in Λ_D) − H(σₓ|past in Λ_D). This reads the pattern in Λ_D only and vanishes on empty and full patterns. The error per cell is at most ε(D), since conditioning on more lowers both entropies by at most ε(D).
- So for n=(1,e,0), 0≤e≤1, the density is a range-D pattern density plus an error of at most T(D)=C[(D+1)ε(D)+Σ_{r≥D}ε(r)], C a fixed number. If Σε(r)<∞ the density exists.
- A cell at distance d from the box edge and r from the plane changes by at most min(ε(d),ε(r)). So edge effects cost at most a constant × (edge length) × Σ_d[dε(d)+Σ_{r>d}ε(r)], which is finite if ε(r)=o(r⁻³).

## P4. Necessary condition for isotropy
**Claim.** Suppose η(1,e,0)=η₀√(1+e²)+o(e²) as e→0+. Then T(D) ≥ (1−o(1)) η₀/(64D²). In particular, if ε(r)=o(r⁻³), isotropy is impossible.

**Proof.** By P1, the range-D part is linear on [0,E], E=1/(2D). A linear function has zero second difference. So |η(1,0)−2η(1,E/2)+η(1,E)| ≤ 4T(D). The left side is η₀E²/4+o(E²)=η₀/(16D²)+o(D⁻²). If ε(r)=o(r⁻³), then T(D)=o(D⁻²). Contradiction. ∎
Only the expansion near one axis is used. So local area response for small tilts at an axis plane is excluded as well, not only the constant density.

**Where the hypothesis holds.** Finite-range Gibbs states in Dobrushin's uniqueness region: single-site influence matrix C, sup row sum α<1. Fixing the spins of P removes rows and columns, so α does not grow. The spins outside Λ_D change the law of σ₀ in total variation by at most Σ_{y∉Λ_D}(Σₖ Cᵏ)₀ᵧ ≤ α^{D/r₀}/(1−α), r₀ the range. This stays true after averaging over unfixed spins. For a finite alphabet, conditional information is at most a constant × (TV)·log(1/TV). So ε(D) falls exponentially. ∎ (Dobrushin's comparison theorem is textbook.)

## P5. Long-distance order cannot force isotropy
**Claim.** Let μ be any state with boundary density η_μ. Let ν be this state: every link carries one fair random bit, and both end cells hold a copy. ν is independent of μ. Then η_{μ⊗ν}=η_μ+ln2·(|n₁|+|n₂|+|n₃|). So at most one of μ, μ⊗ν is isotropic.
**Proof.** Information adds over independent systems. For ν, the two sides share exactly the bits of crossing links. ∎ All correlations of ν end at distance 1. So no premise about long distances (critical point, universality class, decay law) that survives an added short-range sector can imply isotropy of static boundary information.

## P6. Carriers that wander
Independent carriers, mean ρ per cell, stationary. Steps are independent, bounded, mean zero, with covariance matrix C>0, and the walk is aperiodic (its characteristic function has modulus 1 only at 2πZ³). S_t is the displacement.

**Claim.** Carriers that go from inside to outside a plane in t steps, per area: (ρ/2)E|n·S_t| = ρ√(t nᵀCn/2π)·(1+O(1/t)), uniformly in n.

**Proof.** The number of start cells x with n·x≤s<n·(x+v), per area and averaged over s, is (n·v)₊. Its mean is ½E|n·S_t|. Use E|X|=(2/π)∫₀^∞(1−Re φ_X(u))u⁻²du with φ_X(u)=φ(un)ᵗ. For u<c, log φ(un)=−u²nᵀCn/2+O(u³), where the cubic term is imaginary; it enters the real part only as t²u⁶ and the u⁴ term as tu⁴. Both give O(t^{−1/2}) after integration. For u>c, |φ(un)|ᵗ ≤ exp(−c′t·dist(un,2πZ³)²). A line meets boundedly many lattice neighbourhoods per unit length, so each unit interval gives O(t^{−1/2}), and u⁻² sums them. The main term is √(2t nᵀCn/π), so the relative error is O(1/t). ∎

**Which area.** Let g=C⁻¹ as a metric. Its area element on the plane is (det C)^{−1/2}√(nᵀCn) dA. So the exchange is a constant × area **in the metric that the spread defines**, for every C. Cubic symmetry only makes that metric a multiple of the lattice's Euclidean one, because a symmetric 2-tensor with cubic symmetry is a multiple of the identity.

**Response.** For a surface with normals within the uniform bound, area gain ~e²/2 and error O(1/t): the relative error of δN/δA is O(1/(te²)). It is small only for slopes e≫t^{−1/2}. At an axis plane and e below 1/(reach of S_t), E|n·S_t| rises by e·E[|X₂|;X₁=0] → e/π: too large and linear.

**Floor.** The tail of S_t beyond √(K t log t) is a negative power of t. P1 then gives δ ≥ c/(t log t). So O(1/t) is optimal up to the logarithm.

## P7. Fluctuating boundaries with an algebraic crystal shape
**Claim.** Let τ(n)=max{n·κ: κ on the closed convex surface K}, where K is a part of {κ: P(e^{κ₁},e^{κ₂},e^{κ₃})=0}, P a nonzero Laurent polynomial. Then τ is not constant on unit normals.
**Proof.** A constant τ=μ>0 makes K the sphere |κ|=μ. P(e^κ) is then zero on a real open piece of the complex quadric κ·κ=μ², which is smooth and connected, hence on all of it. Fix generic κ₁,κ₂. The points (κ₁+2πiN, κ₂, κ₃⁽ᴺ⁾) with κ₃⁽ᴺ⁾=√(μ²−κ₂²−(κ₁+2πiN)²)=2πN−iκ₁+O(1/N) are on the quadric. The first two exponentials don't change. |e^{κ₃}| grows without bound. So P(z₁,z₂,·) has infinitely many zeros and vanishes for generic z₁,z₂. So P=0. Contradiction. ∎
Example: decay rate of the free field, Σcosh κⱼ=3+m²/2. Axis: m(1−m²/24). Diagonal: m(1−m²/72). The spread falls as m²/72, and vanishes only at the critical point.

## P8. Cells or links
**Link rule.** Each cell has one component per link and sends it across that link. A plane is crossed by |n₁|+|n₂|+|n₃| components per area.
**Sum rule.** s′(y)=Σ_neighbours s(x) − (previous s(y)), values in a prime field with q elements, inside state uniform and independent of the outside.
**Claim.** The information that the outside receives in one step is ln q·max|nⱼ| per area.
**Proof.** It is ln q × rank of the block "outer cell reads inner cell". Let n₁≥n₂≥n₃>0. Outer cells that read inside satisfy s<n·y≤s+n₁: density n₁. Each reads y−e₁ and perhaps y−e₂, y−e₃. Take a linear order L with L(e₁)<L(e₂)<L(e₃). Then y−e₁ is the L-largest entry of row y, and y↦y−e₁ is injective. So the rows are triangular and independent. ∎
On the body diagonal: √3 for links, 1/√3 for cells.

## P9. Count of flattened and shifted bodies
A convex body Ω meets the lattice lines of direction eⱼ in segments. Each line with an inside site has two crossing links. So links = 2Σⱼ(lines hit) = 2Σⱼ(projected area on eⱼ) + lower order, for smooth strictly convex bodies. Shifted spheres: 6πR². Spheroid (R,R,R/2), short axis 001: 4πR². Short axis 111: 3√2πR².
