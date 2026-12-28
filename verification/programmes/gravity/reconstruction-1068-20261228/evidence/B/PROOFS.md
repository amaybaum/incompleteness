# Proofs, stream B

## 0. Setting
Z^d, d ≥ 1. State c = (p,y): p_n, y_n are the values at times t−1, t. F(p,y) = (y, G(Sy) − p), (Sy)_n = sum over the 2d neighbours. F is a bijection. T(p,y) = (y,p) gives TFT = F⁻¹.
Rounded class: G(s) = ⌊(s+r)/c⌋, integers c ≥ 3, r. (OI: c = 3, r = 1, d = 3.) Used: G rises by 0 or 1 per unit step; G(s+c) = G(s)+1; a unit step from s is "flat" unless s lies in one crossing class X mod c.
E: a formal sum Σ h_n of densities of one bounded range. h_n is any function of the values in its window, with values in any abelian group 𝒜. No translation invariance, no polynomial form. "Conserved": E(Fc)−E(Fc') = E(c)−E(c') whenever c, c' differ at finitely many places. Differences are finite sums.
Mixed difference of two changes: E(both) − E(first) − E(second) + E(neither). It is additive when a change is split into steps, and changes sign when the base is swapped.
D_yy: all vectors n−m for which some mixed difference in y_n, y_m is non-zero (n = m means the second difference in y_n). Likewise D_pp, D_py (p_n, y_m), D_yp (y_n, p_m). All finite.
ℓ: a generic linear function, ℓ(e1) = 1 > ℓ(e2) > … > 0, injective on the relevant vectors. ℓ is at most 1 on a unit vector, with equality only at e1.
A = mixed difference of (p_n, y_m) and B = of (y_n, p_m) at n−m = Δ, where Δ maximises ℓ on D_py ∪ D_yp. δ maximises ℓ on D_yy. D_yy is symmetric, so ℓ(δ) ≥ 0.

A change of p_n alone becomes under F a change of y_n alone (opposite sign). So **D_pp = D_yy**. A change of y_n becomes the same change of p_n and changes of y_j, j ∈ N(n), by the changes of G(Sy)_j.

## 1. Theorem 1 (integer rule): E conserved ⇒ E constant

**Step 1. If D_yy ≠ ∅ then ℓ(Δ) ≥ ℓ(δ)+1.** Take a state Fc with a non-zero mixed unit difference in (y_n,y_k), n−k = δ. Pre-images: change p_n, and change y_{k−e1} by ±c. After F: y_n; and y_k, p_{k−e1}, and y_j with j ∈ N(k−e1), j ≠ k. These j have ℓ(n−j) > ℓ(δ), so they don't interact with y_n. If D_yp lacked δ+e1, the total would be the non-zero yy term, so the old difference in (p_n, y_{k−e1}) would be non-zero, and D_py would contain δ+e1. ∎

By replacing E by E∘T (also conserved, same D_yy) assume A ≢ 0.

**Step 2, case Δ = e1.** Then δ = 0. Take p_{n+e1}: a → a+1 and p_{n−e1}: b → b+c. A at (p_{n+e1}, y_n) doesn't depend on p_{n−e1}: that needs 2e1 ∈ D_pp. So choose b with a+b+(other neighbours of n) not in class X. The same then holds for b+c. Pre-images: y_{n+e1}, y_{n−e1}, distance 2e1 ∉ D_yy, mixed difference 0. After F the first change leaves y_n fixed; the second raises it by 1. All other pairs are farther apart than Δ, or are yy pairs at different sites, and give 0. So A(a→a+1; u→u+1) = 0 for every a and every u = y_n. Hence A ≡ 0, a contradiction.

**Step 3, case Δ ≠ e1: transport law.** Let k = n−Δ+e1. Let c' be any state, σ a change of p_{n+e1} that changes G(Sp')_n by d, τ a change of p_{k−e1} that changes G(Sp')_k by d'. The pre-images are changes of y_{n+e1} and y_{k−e1}, distance Δ+2e1 beyond δ: difference 0. N(n+e1) and N(k−e1) are disjoint: otherwise Δ+e1 ∈ {0, 2e_i, ±e_i±e_j}, and ℓ(Δ+e1) ≥ 2 leaves only Δ = e1. So the changes don't mix. For j ∈ N(n+e1), l ∈ N(k−e1): ℓ(j) ≥ ℓ(n), ℓ(l) ≤ ℓ(k). Hence only three pairs can contribute: (p_{n+e1},y_k), (y_n,p_{k−e1}), (y_n,y_k). Do p_{n+e1} first. The first pair gives A at c'. The other two are taken at c'+σ and are exactly the image of the pair (p_n: −d; y_{k−e1}: τ) at c = F⁻¹(c'+σ). Therefore

 **A(c')[p_{n+e1}: σ; y_k: d'] = − A(F⁻¹(c'+σ))[p_n: −d; y_{k−e1}: τ].** (T)

An extreme pair can only be carried along at one cell per step.

**Step 4. Rounding stops it.** Start from A(c₀)[p_n: σ₀ = ±1; y_m: ±1]. τ always exists since G is onto. Iterate (T): the right change becomes σ_r ∈ {0,±1} at n−r e1, where σ_r = 0 if the step at S_r := (S p^{(r−1)})(n−r e1) is flat. If any σ_r = 0, then A(c₀) = 0. Fix i with 2i > ℓ(δ). Then A(c₀) doesn't depend on p_j, j = n−2i e1, because 2i e1 ∉ D_pp. Vary p_j. p^{(r−1)} is the value r steps back; at a site s it depends on p_j only if |s−j|₁ ≤ r−1. So S_1,…,S_{i−1} don't change. S_i changes only through the site n−(i+1)e1, at distance exactly i−1 from j. The chain j, j+e1, …, j+(i−1)e1 = n−(i+1)e1 lets p_j set that value to any integer, since at each stage one summand runs over all integers and G is onto. Choose it so that S_i is flat for σ_{i−1}. Then A(c₀) = 0. As c₀ was arbitrary, A ≡ 0, a contradiction. So D_yy = ∅ = D_pp.

**Step 5. The bilinear rest.** Now E = Σ B_{nm} p_n y_m + α·p + β·y + const, B_{nm} ∈ 𝒜, finite range. (Single and mixed unit differences are constant.) Conservation, terms with p: α = −β, B antisymmetric. The rest: Σ_m b_m(y) G(Sy)_m + β·G(Sy) = 2β·y with b_m(y) = Σ_n B_{nm} y_n, up to a constant.
Fix a, m. Residues of Sy can be prescribed on any finite set (order the sites by ℓ; y_{l+e1} enters only S_l and earlier ones).
Consider the change y → y+δ_a in a state where S is flat on N(a): it gives Σ_m B_{am}G(Sy)_m = 2β_a (*).
Compare (*) in two states, both flat on N(a), whose G(Sy) differ on the relevant set only at m, by 1.
 m ∉ N(a): add 1 at some k ∈ N(m), with S_m in class X, and all other sites of N(k) ∪ N(a) in class X+1.
 m ∈ N(a): add 2 at k = 2m−a, so N(k) ∩ N(a) = {m}. Take S_m in class X−1, the other sites of N(k) in class X+1, those of N(a) flat. (c ≥ 3 makes X−1 and X+1 flat, and X+1 → X+3 has no crossing.)
So B_{am} = 0. Then β·G(Sy) = 2β·y; y = δ_a added flat gives 2β = 0, and changing one G(Sy)_m gives β_m = 0. E is constant. ∎

**Sharpness.** For G(s) = s, Σ(p²+y²−p·Sy) is conserved. Rounding is what removes the energy. The proof fails at step 4: no step is flat.

## 2. Finite rule, values mod q
**1b.** c = 3, r = 1, q ≥ 6, real-valued E on Z^d, windows with at most 2 cells along one axis, any finite size along the others. E is constant.
*Proof.* Let e1 be that axis, and take ℓ(e2),… so small that ℓ(δ) < 2. Step 1 holds: ±3 fits within 0…q−1 for one sign, and swapping the base covers the other sign. Case Δ = e1: b ∈ {0,1,2}, b+3 ≤ q−1, and a → a+1 without wrap. Case Δ ≠ e1: i = 1. The step p_{n+e1}: a → a+1 without wrap can be made flat by p_{n−e1}, on which A doesn't depend, since 2e1 ∉ D_pp. Then d = 0 and the identity before (T) reads A = 0. Steps without wrap add up to all changes, so A ≡ 0. So D_yy = ∅. A real function on Z/q with zero second differences is constant, so E doesn't depend on y, nor (D_pp = D_yy) on p. ∎
**1c.** d = 3. For every range w and radius b there is K(w,b) such that for q ≥ K a conserved real density of range w has constant total on all finite variations of configurations with values in the central window of radius b. *Proof.* With a central, Q = a + integer rule inside a window (G(s+6a) = G(s)+2a). Run steps 1–4 with D-sets defined on a window. Each run uses finitely many steps and bounded values and removes the leading vector on a smaller window. The D-sets are finite and shrink, so finitely many runs suffice; then step 5 on a finite set of bounded states. ∎ No value of K is computed. Whether 2^16 suffices for w > 2 is not claimed.

## 3. Theorem 2 (source of a flux field)
Any local law. Links carry D (real), D' = D − J with J a finite-range function of the state. At every site, always, div D = ρ, with ρ a finite-range function of matter and D, covariant as a scalar under the lattice symmetries.
Then ρ' − ρ = −div J: ρ is a density with a finite-range current.
Hypothesis U: each scalar density with a finite-range current is κh + λ + div K, K of finite range, h the energy density.
Then div(D−K) = κh + λ. Summed over a region: flux of D through its surface = κ E(region) + λ·volume + a term from cells near the surface. If the empty state has D = 0 and K = 0, λ = −κh_empty: flux = κ(E − E_empty) if the surface lies in empty space up to its flux field (K there of higher order). A change h → h + const changes λ, not the flux.
*Corollary (self-source).* If ρ depends on matter only, then for two states with equal matter, κ·(difference of total energies) = 0. So either κ = 0 or the field carries no energy. If the field carries energy, ρ must contain D: the field is its own source.
*Corollary (rounded rule).* If matter follows the integer rounded rule by itself and ρ depends on matter only, Theorem 1 makes Σρ constant under all finite changes. No localised pattern has a net flux.
*Dropping U.* If there is a second conserved scalar number N with density ν, ρ = κh+μν is allowed for every μ. Flux/energy then differs between kinds with different N/E.

## 4. Theorem 3 (sign)
Z³, Green function g > 0 of −Δ, finite ρ.
(a) Field energy (s/2)Σ|D|², div D = ρ. The curl-free solution is stationary, with energy (s/2)ρgρ. Two distant sources: interaction s ρ₁ρ₂ g(r). For s = +1, sources of one sign repel. For s = −1 they attract, and the energy is unbounded below at fixed ρ: add a divergence-free loop of strength Λ, cost −2Λ² for a plaquette plus terms linear in Λ.
(b) Field energy ½Σ|∇φ|² − Σρφ. Minimum −½ρgρ: like sources attract. No constraint ties ρ to anything: for every local ρ[matter] the joint variational law conserves total energy. So the ratio of source to energy is free, kind by kind. ∎

## 5. Local time steps (B2)
S = Σ_{n,k} h_n^k [½((q_n^{k+1}−q_n^k)/h_n^k)² − V_n(q^k)], h_n^k = t_n^{k+1}−t_n^k, all q and t varied. ∂S/∂h_n^k = −e_n^k, e_n = ½v_n²+V_n. Varying t_n^k: e_n^k = e_n^{k−1}. Every cell keeps its own energy, for every coupling V_n of positions. ∎ Energy can't travel unless the action also contains clock differences between neighbours.

## 6. Constrained starts are needed
If at some time the state outside a region determines the region's energy for all allowed states, and two energies occur, then the allowed set isn't a product (inside)×(outside): in a product, combine one outside state with both insides. ∎
