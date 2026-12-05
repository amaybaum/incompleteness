# G3-A, A2(ii) and A2(iii) on C-RND (#873)

**Status.** Drafting writer's result, for one independent non-author review. Paper-only. Model-written derivation [W]: not independently reviewed, not kernel-checked, no computation run. Plan and Stage 0: `programmes/gravity/g3-abc-873-20261205/PLAN.md`, `STAGE0.md` at `02429650`. Base `main` `63a7fc63`. Paths are under `verification/` unless they start with `papers/`.

**Goal link (§A.47).** #873: decides, on C-RND, whether approximate balance (A2(ii)) or an exactly conserved additive real E (A2(iii), Q-P3's primary question) supplies a G3-A candidate.

**Object.** Q: `x' = G(S x̂) − p mod q`, `G(s) = ⌊(s+1)/3⌋`, `x̂` the representatives 0…q−1 (SM:294, SM:298), on all periodic configurations of ℤ³ (G3-W1's tori). RZ: the same rule over ℤ. `L(p,y) = (y, Ay − p)`, `A = S/3`, is the real linear rule. Write `Fc = Lc + (0, e(c))` with `e_n = G((Sy)_n) − (Sy)_n/3 ∈ {0, −1/3, +1/3}` for `(Sy)_n ≡ 0, 1, 2 mod 3`. Densities have a fixed finite range on every torus (ENERGY-INV `PLAN.md` §2.2). Two facts used throughout [W]: `G(s + 6a) = G(s) + 2a`, so Q equals `a +` RZ on configurations whose values and images stay in `[a − B, a + B] ⊂ [0, q−1]` (cf. G3-W1 Lemma 1, re-derived here). And a configuration on a torus of side L lifts to side kL with k^d times its total, and F commutes with the lift.

***

## 1. A2(ii), approximate balance

**1.1 The linear energy has an exact local balance with a rounding source** [W]. Let `ε_n = u_n² + v_n² − u_n(Av)_n` for the state `(u,v) = (x_{t−1}, x_t)` and `x' = x_{t+1}`. Substituting `(Av)_n = x'_n + u_n − e_n` gives, at every site,

  `ε_n(v,x') − ε_n(u,v) = −Σ_{m∼n} J_{n→m} + σ_n`, with `J_{n→m} = (1/3)(v_n x'_m − x'_n v_m)` and `σ_n = e_n (x_{t+1} − x_{t−1})_n`.

J is antisymmetric with range 1, so on any region V the change of E_lin is the boundary flux plus `Σ_{n∈V} σ_n`. On Q this holds wherever no representative wraps. For e ≡ 0 it is the exact balance of the linear rule.

**1.2 Witness** [W, hand-computed]. On the axis plane wave of period 2 at background a, start from `p = y = (a, a+1)`. Q passes through the states `(p;y) = (0,1;0,1) → (0,1;1,0) → (1,0;1,0) → (1,0;0,1)` and back, relative to a. So it is a cycle of period 4 with values in {a, a+1}: η = 2/q, and no alphabet crossing, in space or in time. Along the cycle `σ = ±1/3` at every site, with sign alternating each step. So `ΔE_lin = ±N/3` per step on the whole torus, and `±|V|/3 + O(|∂V|)` on boxes. Check against the direct values: E per 2-site cell is 2/3, 4/3, 2/3, 4/3. On a torus of side 18m, this cycle's mode at θ = π/2 pairs with a mode of a right-moving body-diagonal plane wave of period 9 at θ = 4π/9. The body-diagonal wave is exactly d'Alembert there (G3-W1 Lemma 2; directly: `S y ≡ 0 mod 3`), has values in {a, a+1}, and the pair has |Δθ| = π/18. So the witness lies in the support of an S_g pair (STAGE0 §5), on arbitrarily large tori.

**1.3 Reduction by lifting** [W]. The bound is uniform over the class's tori and applies with V the whole torus (PLAN §5). The class is closed under k-fold lifting, and lifting keeps η, alphabet crossings and eigenphases. If a slowly varying configuration c on a torus of N sites has `ΔΦ(c) ≠ 0`, its lift has whole-torus error `k^d|ΔΦ(c)|`, which is not o(k^d N). **So the bound holds exactly when the total is conserved, without error, on every slowly varying configuration.** A2(ii) on C-RND is therefore exact conservation restricted to the F-invariant set Σ of slowly varying cycles. PLAN §5's "the exit is not reduced to exact conservation" holds only in the sense that Σ is not all states. This is a hidden assumption, recorded as assumption-watch marker AW-AB-1: the whole-torus clause combined with lift-closed tori removes the approximation.

**1.4 What Σ is depends on two quantifiers that PLAN §5 and STAGE0 do not fix.** At fixed q, η is discrete, with step 2/q (STAGE0 §5, *Scope*).
- **Reading C-some** (some η₀, or E-g's "for every κ there is η₀", at fixed q). Here η₀ < 2/q is allowed, so Σ is the spatially uniform cycles `(a,b) ↦ (b, 2b − a)`. Then the bound asks only that h be constant on uniform drift orbits. A domain-wall counter `h = 1[y_n ≠ y_{n+e_1}]` meets E-a, E-b, E-c in this form, E-d and E-e, and it is not an energy. Under this reading the exit does not discriminate, and no candidate is accepted under it (PLAN §4.2's rule for defective criteria, applied by analogy). If temporal crossings count, Σ is the fixed points and S_g is empty, the vacuous case of STAGE0 §5.
- **Reading C-every** (every η₀ ≤ 1, or q unbounded in the class). Σ contains the 1.2 cycle, so **E_lin fails A2(ii)**. Whether any nontrivial density is conserved on Σ is open. Theorem R (§2) does not transfer, because its configurations need not have cycles inside Σ.
- **Reading S** (states are S_g's eigenvectors, evaluated by expectation as STAGE0 fixes). Every configuration function has a stationary expectation in an eigenvector (STAGE0's own proof), so every density passes with zero current. The exit is defective.

**A2(ii) label on C-RND: OPEN.** No candidate is accepted. Under C-some and S the criterion is defective. Under C-every E_lin is excluded and the general question is undecided. Choosing the reading is a change to a frozen parameter, which needs an owner decision (STAGE0 §6). Deciding C-every needs computation, which is gated. That computation: for a stated density class and range, solve the exact conservation equations on explicitly constructed slowly varying cycles (small-period patterns whose RZ orbit stays in a window of radius < q/2, found by orbit enumeration at small amplitude), with G3-W1-style rank certificates and independent controls.

***

## 2. A2(iii), a real additive conserved E (Q-P3's primary question)

**Theorem R** [W]. Let G be a torus with every side ≥ 3, and let Φ be a real polynomial on ℤ^{2N} with `Φ∘F = Φ` for RZ on G. Then Φ is constant.

*Proof.*
- (i) If y ∈ 3ℤ^N, then `G(Sy) = Sy/3`, so `F(3c) = L(3c)`. Conservation gives `Φ(3Lc) = Φ(3c)` for all c ∈ ℤ^{2N}. A polynomial that vanishes on ℤ^{2N} is zero, so `Φ∘L = Φ` on ℝ^{2N}.
- (ii) Fix c₀. On `c = c₀ + 3z`, e(c) = e₀ is constant, because e depends on `S(y mod 3)`. By (i), `Φ(Lc₀ + 3Lz + (0,e₀)) = Φ(Lc₀ + 3Lz)` for all z ∈ ℤ^{2N}. L is invertible, so `Φ(w + (0,e₀)) = Φ(w)` for all real w. A polynomial periodic along t is constant along ℝt, so Φ is invariant under translation by the real span U_G of the achievable `(0, e₀)`.
- (iii) U_G = {0}×ℝ^N. Let N(m) be the indicator of the six neighbours of m; then `Sδ_m ≡ N(m)`, so N(m) ∈ U_G. For m′ = m + e₁ + e₂, N(m) ∩ N(m′) = {m+e₁, m+e₂} when every side is ≥ 3. `S(δ_m + δ_{m′})` has entry 2 on the overlap, whose rounding vector is `−(1/3)(N(m) + N(m′) − 3·1_overlap)`. So `δ_{m+e₁} + δ_{m+e₂} ∈ U_G`, and likewise for the pairs (e₁,e₃) and (e₂,e₃). Combining the three sums gives every δ.
- (iv) So `Φ(p,y) = φ(p)`. Then `Φ∘L = Φ` reads `φ(y) = φ(p)` for all p and y, so φ is constant. □

**Corollaries** [W].
- (a) Let a density (translation-invariant, or a Γ′-periodic family) of any finite range be a real polynomial of any degree in its window values, and let it be conserved by RZ on all periodic configurations. Then its total is λN on every torus: on sides ≥ 3 by Theorem R, and on smaller sides by lifting. No current is assumed. The statement is about totals. That such a density is a constant plus a coboundary would need the d = 3 zero-sum lemma, which is not proved here.
- (b) Transfer to Q. Suppose a Q-density agrees, on values in `[a − B, a + B]` with `B ≥ 6D + 5` and `B ≤ a ≤ q − 1 − B`, with a polynomial of total degree ≤ D, and it is conserved by Q on a torus with sides ≥ 3. Then its total is λN on every configuration in that window. Steps (i) and (ii) need conservation only on the grid `c ∈ {0,…,D}^{2N}` (and its 3-translates), whose configurations and images lie in `[−3D−2, 6D+5]`. A polynomial of degree ≤ D that vanishes on `{0,…,D}^M` is zero. For q = 2^16 this allows D ≤ 5460.
- *Countercontrols.* The proof uses e ≠ 0 in step (iii). For L itself (e ≡ 0) it stops at (i), consistent with E_lin and the real Q_B, P_C being conserved by L. On body-diagonal waves `Sy ≡ 0 mod 3`, so sector invariants (G3-W1 P1) are untouched, consistent with their existence. Theorem R implies 1.2's non-conservation of E_lin, and also G3-W1's control C1.

**Comparison with G3-W1's 47 classes** (`programmes/gravity/drafts/g3-w1-20261120/RESULT.md` §0, §3, §4; WIP/UNVERIFIED, used as a consistency check only, K-A2). Corollary (a)'s class 𝒫 is all polynomial densities, of any degree and any finite range, in 3D.
- *Contains* 3D-RZ:P3(2) and P3(3), the star polynomials of degree ≤ 3. Theorem R gives a paper proof of their exclusion, independent of the computation and consistent with it.
- *Not contained:* 3D-RZ:P3r(2) and G2, whose coefficients depend on residues mod 3, and G3, whose densities are functions of the values mod μ.
- *Incomparable with* G1. G1 covers 3D densities, polynomial or not, whose restriction to axis and face-diagonal plane waves is polynomial with D ≤ 4 and extent ≤ 4, and it concludes triviality on those plane waves only. 𝒫 requires a 3D polynomial and concludes triviality everywhere.
- So 𝒫 is strictly larger than G3-W1's polynomial 3D classes, and incomparable with its residue and mod-μ classes. Its window transfer (b) covers degrees up to about B/6, where G3-W1's Lemma 6 covers its classes on B ≤ 18.
- This record makes no claim about G3-HCOUNT §2.2.

**Not excluded:**
- quasi-polynomial densities (residue-dependent coefficients). For μ coprime to 3, step (i) extends and gives `P_{L̃κ}∘L = P_κ`, but step (ii) then links different cosets rather than giving translation invariance. Undecided;
- Q-densities that are not polynomial on a window of radius ≥ 6D + 5. Every Q-density is a polynomial of degree ≤ q − 1 in each variable, so (b) does not reach the general class;
- non-translation-invariant densities other than Γ′-periodic families;
- AW-EI-1's quasi-local, sector and non-additive exits (A3's).

**A2(iii) label on C-RND: OPEN.** No candidate exists in 𝒫, in G3-W1's classes or elsewhere in the corpus. NONE-IN-CLASS needs exclusion over all finite-range real Q-densities, which Theorem R does not give. That class has about q^{2|W|} unknowns per window, so it is out of reach of enumeration at q = 2^16. A route that is not enumerative (extending (ii) to quasi-polynomials, or using a finite-alphabet analogue of the scaling in (i)) is the next paper step. A computational route is gated. It would be G3-W1-style rank certificates for residue classes mod μ with gcd(μ, 3) = 1, at range ≥ 2, on Q directly.

**Q-P3 (STAGE0 §3 table):** OPEN maps to **none, and Q-P3 stays open on C-RND.** Corollary (a) is not an (X): the fixed map gives (X) only from NONE-IN-CLASS. It is reported as an exclusion for 𝒫 alone. It needs no local-current lemma, because it concerns conserved totals. GRAV-PHYS's Q-P3-dependent labels (`VERDICT-S5.md:50-60`) are unchanged. The "if no real E exists" branch is not entered.

***

## 3. Controls and classification

| Control | Status |
| --- | --- |
| K-TRIV | Orbit functions are not finite-range. SM:292–296's E, Q_B, P_C are not real and are not conserved by Q. Under readings C-some and S, a non-energy (the domain-wall counter) passes, so those readings are flagged defective (§1.4) |
| K-A1 | C-RND is outside class P. Step (i) uses the real linear map, not the mod-q rule. No conflict with MOD-Q-ONLY |
| K-A2 | Consistent. No candidate; P3(2) and P3(3) are reproduced on paper |
| K-A3, K-C1–C3 | Not engaged: no candidate |
| §3 forbidden inputs, premises | None used. No criterion or parameter changed. The readings in §1.4 are reported, not chosen |

**§A.31.** Theorem R: NEW (an obstruction for 𝒫, any degree and range). AW-AB-1 (§1.3) and the dependence of A2(ii) on its reading (§1.4): NEW (hidden assumptions in the fixed bound). 1.1 and 1.2: ELABORATING. Fixed point not reached; one pass.

**Review must check.**
- Theorem R step (iii): the overlap N(m) ∩ N(m+e₁+e₂) for sides 3 and 4, and the centred-lift sign.
- The window bounds in (b).
- The four-state cycle of 1.2 and the S_g pairing at side 18.
- The lifting argument of 1.3 against PLAN §5's wording.
