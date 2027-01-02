# Proofs, direction 18 (unreviewed). Notation of D13/PROOFS.md.

## 1. Rules with one function per link
Whole numbers, d ≥ 2. Rule (a): x″_n = g(x_n) + Σ_{m∈N(n)} G(x_n,x_m) − x_before. In state form y'_n = g(y_n) + ΣG(y_n,y_m) − p_n, p' = y. One-to-one, TFT = F⁻¹.
**(H)** For every b, u ↦ G(b,u) takes every whole number. E: real densities of one finite range.
**Theorem 1.** If a non-constant E is kept, then either G(b,u) = ε(b)u + β(b) with ε(b) = ±1 for every b, or E = Σ e_n(p_n,y_n) with no coupling between cells. In the second case E is unbounded below.
**Corollary.** Let the empty state be kept. No kept E satisfies E(c) ≥ κ·(number of non-empty cells), κ > 0, for all finite states.

*Proof, part A: Q contains a vector that isn't 0, ±e_i.* D13 section 2 with these changes. A change of y_a now also changes y'_a, and a change of y_m also y'_m. The new pairs have vectors Δ+e1, Δ+e1−f, Δ+e1+f (f a unit vector), all with ℓ ≥ ℓ(Δ) > ℓ(δ): they don't count among y's, nor beyond Δ. N[a] ∩ N[m] = ∅ as λ(a−m) ≥ 3. Step 1 of D13: the extra image y'_{k−e1} is at distance δ+e1 from n, harmless; the steps G(b,s')−G(b,s) with b = p'_k generate Z. So
 (T) A(c')[p'_a: u→u'; y'_k: w→w'] = A(c)[p_n: R+G(b,u) → R+G(b,u'); y_m: v→v'], b = y_n, R free of u.
Sideways variation: y_q also changes y'_q, irrelevant since ℓ(q−k) > ℓ(Δ)−1. J ≥ 1 is excluded as before. J = 0: R moves by all differences of G(b,·) while the left side stays. With k(x) = A(c)[p_n: 0→x; …], k(x+γ) − k(x) is independent of x for generating γ: k(x) = φ(c)x, for every state c. Then φ(c')(u'−u) = φ(c)(G(b,u')−G(b,u)). Take φ(c) ≠ 0. It doesn't depend on y_n = b, since Δ ∉ D_yy. So G(b,·) is affine for every b; by (H) its slope is ±1. ∎A

*Part B: Q ⊂ {0,±e_i}.* Then D_yy ⊂ {0} and E = ΣW_{nm}(p_n,y_m) + ΣW_nn(p_n,y_n) + ΣU + ΣV, W normalised. Fix a cell m and b = y_m. H = g(b) + ΣG(b,y_n), G̃(y) = G(b,y)−G(b,0), h = ΣG̃(y_n), V_b(v) = V(v)+W_mm(b,v). Terms with p_m:
 V_b(H−p) − V_b(H) + Σ_n[W_{nm}(y_n,H−p) − W_{nm}(y_n,H)] = u(p) + Σ_nW_{mn}(p,y_n).
Change y_a, y_c with opposite changes of G(b,·) (possible by (H)); a third neighbour moves H through Z. As in D13 4c: W_{nm}(y,v) = G̃(y)a(v) + v b_n(y), a the same for all n, a(0)=a(1)=0. Terms without p: per cell V_b(H) + h a(H) + HΣb_n(y_n) must have no mixed difference between opposite neighbours: with changes g_1,g_2 of G̃ and β_1,β_2 of b's: D_{g1,g2}[V_b+ha](H) + g_2β_1 + g_1β_2 = 0 for all H. So V_b + ha is quadratic and b_n = τ_nG̃ + const. Hence W_{nm}(y,v) = G̃(y)f_{nm}(v), f = a + τ_nv. The second v-difference of ΣW_{nm}(y_n,·) depends on (H; b) only, so W_{mn}(p,y)+W_{nm}(y,p) = ζ(p)G̃(y). The same seen from n (the rule is the same at n) gives f_{nm} = c_{nm}G̃: W_{nm}(y,v) = c_{nm}G̃(y)G̃(v).
Suppose some c_{nm} ≠ 0 and G̃ is not linear. Then all τ_n and c_{nm} at m agree, f = cG̃, and V_b = quadratic − hf. Insert: quadratic(H−p) − quadratic(H) + p f(H−p) = u(p) + c*G̃(p)h. With p = 1: f is affine in H, a contradiction. So G(b,·) is linear plus constant, for every b, with slope ±1 by (H).
If all c vanish: E = Σe_n(p_n,y_n) and e(b,H−p) − e(p,b) = const for all H ∈ Z: e(b,·) is affine for each b. If all slopes are 0, E is constant; otherwise it is unbounded below. ∎

*Corollary.* Let G(0,u) = εu+β. Start with y = 1 at one cell, p = 0. On the front |n|₁ = t: own and earlier contents are 0, so x_t(n) = ε Σ x_{t−1}(n−e_i) (sum towards the start), so |x_t(n)| = number of shortest paths > 0. At least C(t+d−1,d−1) non-empty cells: E would grow. ∎
*Not covered:* G(b,·) that isn't onto (clipped or bounded pushes; slopes 2, 3, …; functions constant for some b); non-negative E without the lower bound.
*Leapfrog* p' = p − ΣV'(x_n−x_m), x' = x+p' is (a) with g(b) = 2b, G(b,u) = −V'(b−u). If V' is onto and an E that notices the coupling is kept, V' has slope ±1.

## 2. Real contents: an exact non-linear law of this form
Q(p,y) = K(p²+y²) + γp²y² + μpy, E = ΣQ(p_n,y_n) − Σp_n(Sy)_n. For fixed y, E is quadratic in p_n with coefficient K+γy_n². The other root is
 **x″ = (S − μx)/(K + γx²) − x_before.**
So ΣQ(p,y) − p·Sy = ΣQ(y',y) − y'·Sy = ΣQ(y,y') − y·Sy' (Q and the neighbour relation are symmetric): E is kept exactly, for every d. As p·Sy ≤ d Σ(p²+y²), E ≥ 0 if γ ≥ 0, 2K ≥ 2d+|μ|. K = d, μ = 0: weak long waves cos ω = (1/d)Σcos k_i, speed 1/√d.
*Whole numbers:* this needs 1/(K+γx²) times whole numbers to be whole; with Theorem 1 the slope is ±1, so K = 1, γ = 0, and 2K ≥ 2d fails for d ≥ 2.

## 3. Few quanta can't form a wave
**Lemma.** Any law on whole numbers that keeps E ≥ κ·(number of non-empty cells): a state of energy e has at most e/κ non-empty cells at all times. A wave train with a content of at least 1 in a fixed share of M cells costs at least a share κM.
**Linear laws.** If the law is linear and E bounds |x|², then the start "1 in one cell" keeps |x_t|² ≤ e/κ. So U^t has a bounded number of non-zero coefficients, each bounded. This is the case of D11's theorem 1: finite list of speed vectors, no isotropic wave.
**Fractions.** A whole-number matrix that keeps Σx² has rows of length 1: it is a permutation with signs. The isotropic reflection 1−(2/n)J is whole only for n = 1, 2.

## 4. Strong waves can be coherent
**Theorem 2.** Let O be any orthogonal n×n matrix, n ≥ 5. There is a one-to-one map π of Z^n with |π(v)| = |v| for all v and |π(v) − Ov| ≤ ε(|v|)|v|, ε(r) → 0 for r → ∞.
*Proof.* Λ_N = whole-number vectors with |v|² = N. For n ≥ 5, Λ_N/√N becomes evenly spread on the sphere as N → ∞ (known; from memory: Pommerenke). Fix ε. Cut the sphere into finitely many pieces P_i of size < ε with boundaries of measure 0. The points of Λ_N and of OΛ_N fall into each with the right share, up to o(1). For a set X ⊂ Λ_N let I be the pieces met by OX. The points of Λ_N within 2ε of OX include those in the pieces of I and in a neighbourhood of them. If I isn't everything, this neighbourhood has a measure larger than that of I by a fixed amount (finitely many I). So for large N its count is ≥ |X|: Hall's marriage theorem gives a permutation of Λ_N with |π(v)−Ov| ≤ 2ε√N. Let ε fall slowly with N; choose any permutation on small shells. ∎
**Theorem 3.** Let a linear law on real contents be a finite sequence of on-site orthogonal maps (n ≥ 5 numbers per cell) and shifts of components. Replace each O by its π. The result is one-to-one, local, on whole numbers, keeps Σx² exactly, and keeps the empty state. For any fixed start f of finite support and any fixed t, (state at t from the start [Mf])/M → U^tf as M → ∞.
*Proof.* |π(v)−Ov| ≤ η(r) for |v| ≤ r with η(r)/r → 0. Each step adds at most (number of cells reached)·η(CM); O and shifts keep lengths. Finitely many steps: o(M). ∎
*Example.* Two copies of the Weyl walk e^{−ik_xσ_x}e^{−ik_yσ_y}e^{−ik_zσ_z}: 8 real numbers per cell; each factor is an orthogonal map, whole shifts, and the map back. Speed 1 cell per tick along the axes, round for long waves.
*Limits.* Existence only: π isn't explicit, ε has no computed rate, and symmetry isn't claimed. The limits M → ∞ and t → ∞ needn't commute.

## 5. Fading
*Not forced for every such law:* shifts keep Σx² and fade nowhere (but aren't round); in Theorem 3, for each given k and time T, strong enough waves lose less than any given share up to T. So "exact energy on whole numbers implies a loss c·k² per tick with c fixed" is false in general.
*Argued, not proved:* at fixed strength the shell error passes a share of order ε² of the energy into noise per tick, for every k, also k → 0. Then only sums that are kept exactly have long waves, and these fade like k² or faster in local equilibrium.
