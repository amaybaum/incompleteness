# A3-READ: which hypotheses of Pivato–Yassawi and Kari–Taati the native rule meets

**Standing.**
- Stage 1 of RECFORM-1 (plan §5), reading only. Plan: `verification/programmes/oi-qm/reconstruction/recform-914-20261130/PLAN.md` at `679c20a1` on branch `research/recform-914-20261130` (the accepted plan at `4b400a70` with three wording fixes). Sources on `main` are cited at `73341899`.
- Authorization: owner `amaybaum`, 2026-11-30, #914 comment 7276608775: "Approved: execute #1662 at `4b400a70` with the three non-blocking wording fixes. Maintain the execution cap of three and keep G3 queued."
- Status: a model-written reading, awaiting independent non-author review. No proof is attempted. Each MET-BY-CITATION entry is a written substitution of at most half a page. Nothing here establishes anything on `main`.
- Literature confirmed online on 2026-11-30: the arXiv full texts of Pivato–Yassawi I (arXiv:math/0108082), Pivato–Yassawi II (arXiv:math/0108083), Kari–Taati (arXiv:1311.2319) and Taati (arXiv:2105.00725) were retrieved and read at the passages cited. Theorem numbers are those of the arXiv versions. The journal versions were not compared.

## 1. The native rule as a first-order LCA

At tuple `(q, α, d)` the state at a site `n` is the pair `(X_n, Y_n) = (x(t−1)_n, x(t)_n)`, so the alphabet is `𝒜 = (ℤ/q)²` and the configuration space is `𝒜^{ℤ^d}`. The rule `φ(X, Y) = (Y, AY − X)` with `A = α Σ_j (T_j + T_j⁻¹)` (`papers/SM.md:296`, `:298`) is, in Pivato–Yassawi's notation `F = Σ_u f_u ∘ σ^u` (II, §2.2), the LCA with coefficients acting on the column `(X, Y)`:
- `f_0 = [[0, 1], [−1, 0]]`;
- `f_{±e_j} = [[0, 0], [0, α]]` for `j = 1, …, d`;
- `f_u = 0` otherwise.

Its local map `𝒜^{U} → 𝒜`, `U = {0, ±e_j}`, is `(X_0, Y_0, Y_{±e_j}) ↦ (Y_0, α Σ Y_{±e_j} − X_0)`, a group homomorphism. At T and G (`q = 2`, `α = 1`): `f_0 = [[0,1],[1,0]]`, an automorphism of `(ℤ/2)²`, and `f_{±e_j} = [[0,0],[0,1]]`, which has determinant 0 and is not an automorphism.

**Coefficients of `F^N` at `q = 2`, `α = 1`** (exact algebra, used only to state the step in §3). Write `M = [[0, 1], [1, Δ]]` with `Δ = Σ_j (T_j + T_j⁻¹)`. Cayley–Hamilton in characteristic 2 gives `M² = ΔM + I`. Define `s_0 = 0`, `s_1 = 1`, `s_{n+1} = Δ s_n + s_{n−1}`. Then `M^N = [[s_{N−1}, s_N], [s_N, s_{N+1}]]` (true at `N = 1`; multiplying by `M` on the right gives `[[s_N, s_{N−1} + Δ s_N], [s_{N+1}, s_N + Δ s_{N+1}]]`). Since `s_n` contains only monomials whose lattice degree has the parity of `n − 1`, the coefficient of `F^N` at a site `m` is diagonal, `diag(s_{N−1}(m), s_{N+1}(m))`, when `|m|_1 ≡ N (mod 2)`, and antidiagonal with entry `s_N(m)` otherwise. Over `𝔽₂` it is an automorphism exactly when `s_{N−1}(m) = s_{N+1}(m) = 1` in the first case, and when `s_N(m) = 1` in the second. This is the same structure as Pivato–Yassawi II's Example 10 (II, pp. 9–10).

## 2. Definitions and theorems read (verbatim where quoted)

- **Harmonically mixing** (I, §3; II, §2.1): "The measure µ is called harmonically mixing if, for all ε > 0, there is some R > 0 so that, for all χ ∈ Â^M, rank[χ] ≥ R ⟹ |µ̂[χ]| < ε." Paper I adds: "this definition does not require µ to be stationary."
- **Bernoulli measures** (I, Prop. 6; II, Prop. 1.3): "H contains all Bernoulli measures β^{⊗M}, where β is a measure on A such that, for any subgroup G ⊂ A, the support of µ extends over more than one coset of G."
- **Diffusive** (II, §2.3, footnote: "In [6], this was called diffusion in density"): "F is called diffusive if, for every nontrivial χ ∈ Â^M, there is some subset J_χ ⊂ ℕ of density 1 so that lim_{j→∞, j∈J_χ} rank[χ ∘ F^j] = ∞."
- **Convergence** (II, Theorem 3; I, Theorem 12.2): "Let A be a finite abelian group, and M a countable monoid. Suppose that F : A^M ⟲ is an LCA, and that µ is a harmonically mixing measure on A^M. If F is diffusive, then there is a set J ⊂ ℕ of Cesàro density 1 so that wk*-lim_{j→∞, j∈J} F^j µ = Haar. Thus, wk*-lim_{N→∞} (1/N) Σ_{n=1}^{N} F^n µ = Haar."
- **Sufficient conditions for diffusion.**
  - II, Theorem 2: "Let p be a prime number, and A = ℤ/p. Let D ≥ 1. Then any nontrivial LCA on A^{(ℤ^D)} is diffusive."
  - II, Lemma 5: "Let M = ℤ^D. Let A = ℤ/q, where q = p^r … If f_u ∈ [0…q) are relatively prime to p for at least two u ∈ U, then F is diffusive."
  - II, Theorem 6: for `A = ℤ/n`, "for each prime divisor p of n, at least two coefficients of F are relatively prime to p."
  - II, Proposition 8: "Let M = ℤ^D. An LCA F : A^M ⟲ is diffusive if, for every finite subset V ⊂ M not containing zero, and every R ∈ ℕ, there is a set J(V;R) ⊂ ℕ of density 1 so that, for all j ∈ J(V;R) there is a V-separating set W_j ⊂ M for F^j with card[W_j] > R." Here "W ⊂ M is called V-separating for G if, for every w ∈ W, g_w ∈ Aut(A), but for all v ∈ V, g_{(w−v)} = 0." Section 4 reduces a general finite abelian `A` to `(ℤ/p^r)^J` and works with `J × J` matrix coefficients.
  - II, Theorem 9: "If G : A^{(ℤ^D)} ⟲ is a commuting automorphism LCA with two or more nontrivial coefficients, then G is diffusive", where a commuting automorphism LCA has "{f_u} ⊂ Aut(A) … a commuting collection of automorphisms."
  - II, Example 10: `A = (ℤ/p)²`, `M = ℤ`, local map `((x_0, x_1), (y_0, y_1)) ↦ (y_0, x_0 + y_1)`; shown diffusive by Proposition 8 and Lucas' theorem.
- **Kari–Taati** (arXiv:1311.2319). Theorem 41: "Let Φ : X → X be a surjective cellular automaton over a strongly irreducible shift of finite type (X, σ), and let f ∈ SV(X) be an observable with summable variations. The following conditions are equivalent: a) Φ conserves f. b) Φ maps the set E_f(X, σ) of equilibrium measures for f onto itself. c) There exist a measure in E_f(X, σ) whose Φ-image is also in E_f(X, σ)." Theorem 42: "Let Φ … be a surjective cellular automaton over a strongly irreducible shift of finite type (X, σ). Let f ∈ C(X) be an observable and e ∈ ℝ. If Φ conserves f, then Φ maps E_{⟨f⟩=e}(X, σ) onto itself."

## 3. Hypothesis table

Routing uses T `= (2, 1, 3)` only. G `= (2, 1, 1)` and `d = 2` at `(2, 1)` are diagnostics and route nothing.

| # | Hypothesis | T | `d = 2` (diagnostic) | G (diagnostic) |
|---|---|---|---|---|
| H1 | `F` is an LCA on `A^M`, `A` finite abelian, `M` a countable monoid (II, Thm 3) | MET-BY-CITATION (S1) | MET-BY-CITATION (S1) | MET-BY-CITATION (S1) |
| H2 | Bernoulli start `β^{⊗ℤ^d}`, `β = Bern(p) ⊗ Bern(p)` on `(ℤ/2)²`, `p ∈ (0,1) ∖ {1/2}`, is harmonically mixing (I, Prop. 6; II, Prop. 1.3) | MET-BY-CITATION (S2) | MET-BY-CITATION (S2) | MET-BY-CITATION (S2) |
| H3a | Diffusive via II Thm 2, Lemma 5 or Thm 6 | NOT-MET: these require "A = ℤ/p", "A = ℤ/q, where q = p^r", "A = ℤ/n"; `(ℤ/2)²` is not cyclic | NOT-MET, same clause | NOT-MET, same clause |
| H3b | Diffusive via II Thm 9 | NOT-MET: requires "{f_u} ⊂ Aut(A)"; `f_{±e_j} = [[0,0],[0,1]]` is singular | NOT-MET, same clause | NOT-MET, same clause |
| H3c | Diffusive via II Example 10 | NOT-MET: Example 10 is the CA with local map `(y_0, x_0 + y_1)` on `M = ℤ`; the native rule is not that CA | NOT-MET, same | NOT-MET: the native G rule is `(Y_0, X_0 + Y_{−1} + Y_{+1})`, not that CA |
| H3d | Diffusive via II Prop. 8 | STEP-NEEDED (P8 below) | STEP-NEEDED (P8 at `d = 2`) | NOT-MET: the definition's clause "lim rank[χ ∘ F^j] = ∞" fails (S3) |
| H4 | Kari–Taati Thms 41, 42 hypotheses: `Φ` surjective CA over a strongly irreducible SFT | MET-BY-CITATION (S4) | MET-BY-CITATION (S4) | MET-BY-CITATION (S4) |
| H5 | The native rule conserves a nontrivial real-valued additive quantity | STEP-NEEDED (KT below) | STEP-NEEDED (KT) | Met on `main`: R1-INF Prop. 6 (mover densities), re-derived in O-ACC2 G0 |

**Substitutions.**
- **S1.** The local map of §1 is `𝒜^U → 𝒜` with `𝒜 = (ℤ/2)²` finite abelian and `U = {0, ±e_j}` finite; it is the sum of the homomorphisms `f_u ∘ (projection to site u)`, so it is a homomorphism. `M = ℤ^d` is a countable group, hence a countable monoid.
- **S2.** `β` gives probability `(1−p)², p(1−p), p(1−p), p²` to `00, 01, 10, 11`, all positive for `p ∈ (0, 1)`, so its support is all of `𝒜`. A proper subgroup `G` of `𝒜` has at least two cosets, each meeting the support. The quoted condition read with `G = 𝒜` would be unsatisfiable by any measure, so "subgroup" is read as proper subgroup. Paper I's Prop. 5 argument gives the bound directly: the nontrivial characters of `𝒜` have `|β̂| ∈ {|1−2p|, (1−2p)²}`, so `c = |1−2p| < 1` and `|µ̂[χ]| ≤ c^{rank χ}`.
- **S3 (G).** O-ACC2 G0 (`verification/programmes/oi-qm/reconstruction/o-acc2-914-20261130/REPORT.md:133-145`), re-derived: with current `c` and previous `p`, the mover `a_z = c_z + p_{z+1}` satisfies `a′_z = a_{z−1}` under one step. The character `χ = (−1)^{Y_0 + X_1} = (−1)^{a_0}` is nontrivial and `χ ∘ F^N = (−1)^{Y_{−N} + X_{−N+1}}` has rank 2 for every `N`. So `F` at G is not diffusive in the quoted sense, and Proposition 8, a sufficient condition for diffusion, cannot be met. Remark, exact algebra, routes nothing: under the Bernoulli start, `E_{µ_N}(−1)^{a_0} = E(−1)^{x(0)_{−N} + x(−1)_{−N+1}} = (1−2p)²` for every `N`, so every weak* limit point of the Cesàro averages at G has a nonzero Fourier coefficient and is not Haar. Existence of the limit and its identity are not decided; see N9 below.
- **S4.** `𝒜^{ℤ^d}` is a full shift, which is a strongly irreducible shift of finite type (Kari–Taati note this; R1-INF Prop. 6(c), `verification/audits/foundations/r1-inf-20261119/RESULT.md:227-229`). `φ` is bijective with inverse `(X′, Y′) ↦ (AX′ − Y′, X′)`, also a CA, so `φ` is surjective.

**Steps needed (not attempted).**
- **P8 (T, the routing step).** For every finite `V ⊂ ℤ³ ∖ {0}` and `R ∈ ℕ`, exhibit a density-one set of `N` for which `F^N` has a `V`-separating set of size greater than `R`. By §1 this asks for sites `w` with `s_N(w) = 1` (when `|w|_1 ≢ N`) or `s_{N−1}(w) = s_{N+1}(w) = 1` (when `|w|_1 ≡ N`), such that the corresponding entries vanish at every `w − v`, `v ∈ V`. Here `s_n = Σ_k binom(n−1−k, k) Δ^{n−1−2k}` mod 2 (the Fibonacci polynomials, by the recursion), and `Δ^j` has the multinomial coefficients mod 2 of `(Σ_j T_j + T_j⁻¹)^j`. The proof would need a Lucas-type control of the support of `s_n(Δ)` mod 2 in three dimensions, as Example 10 has for its one-dimensional rule. If P8 holds, II Theorem 3 with H1 and H2 gives Cesàro convergence to Haar at every `p`, which is routing row C.
- **KT (T, `d = 2`).** Whether the rule conserves a nontrivial real-valued additive quantity at `d ≥ 2` (R1-INF, open: "not determined"). `papers/SM.md:296` records quadratic invariants `E`, `Q_B`, `P_C` of the exact linear rule that are sums of local densities **modulo q**. A conserved quantity in Kari–Taati's sense is real-valued; whether the mod-2 invariants yield one is part of this step. A positive answer would give, by Theorems 41–42, non-Haar invariant laws; it would not by itself decide the A3 limits. Theorems 41 and 42 concern invariance of equilibrium and Gibbs measures; neither states the limit of `F^N_* β` from a Bernoulli start.
- **N9 (G, recorded, not attempted).** The rev 0 review's unverified suggestion: from a Bernoulli(`p`) start the movers `a_z = c_z + p_{z+1}` and `b_z = c_{z+1} + p_z` are each i.i.d. Bernoulli(`2p(1−p)`) within their field, but `a_z` and `b_{z−1}` share `c_z`, so the two fields are dependent at `t = 0`. A proof would need the decorrelation of the two fields under their counter-shifts and the uniformity of the fibre coordinates in the limit. If both held, the limit at G would be the Gibbs-probe member `µ_{p′,p′}`, `p′ = 2p(1−p) ≠ 1/2`. S3's remark shows only that no limit point is Haar.

**Bernoulli start under harmonic mixing, as stated (plan §5 item).** Yes, by S2: a Bernoulli product law with parameter `p ∈ (0,1) ∖ {1/2}` on both slices is a Bernoulli measure on the pair alphabet with full-support marginal, and it falls under paper II's harmonic-mixing statement (II, Prop. 1.3) with "subgroup" read as proper subgroup.

## 4. Routing

**Outcome at T.** Of the hypotheses of II Theorem 3, H1 and H2 are MET-BY-CITATION. Diffusivity is met by no cited sufficient condition: H3a–H3c are NOT-MET by their stated clauses, and H3d (Proposition 8) is STEP-NEEDED. Kari–Taati's hypotheses are met, but its theorems do not state limits from a Bernoulli start. So existence and identity of the A3 limits at T are undecided at every `p ∈ (0,1) ∖ {1/2}`.

**Routing row (plan §5, rows tested in order).** Row A does not match: non-existence is decided at no `p`. **Row B matches**: existence and identity are undecided at every `p`. IL-A3 stays removed from the list, R6 is out of scope, and the headline carries "A3 undecided".

**Recommendation to the owner: (b), a named proof step for a separately authorized unit.** The step is P8 at T. Its two outcomes route differently:
- If P8 is proved, Theorem 3 gives Cesàro limits equal to product Haar at every `p`. That is row C: A3 is null by O-ACC2 S1⇐, 𝒬's last entry closes, and R6 stays out of scope.
- If `F` at T is shown not diffusive, these results do not decide A3, and a different route is needed.
- Recommendation (a) is not available, because H3d is STEP-NEEDED. Recommendation (c) would overstate: the results reach the native rule through Proposition 8, whose condition is decidable in principle but is not verified here.

**Diagnostics (route nothing).** At G the rule is not diffusive, and no Cesàro limit point from a Bernoulli start is Haar (S3, exact algebra). This agrees with the writer's disclosed expectation at G (plan §8); its sign is favourable to a non-Haar A3 law at G only, and it says nothing about T. At G the rule has mover characters of constant rank; at T no such character is known, and none is excluded here.

**C4a (Taati 2021), read for the argument stage.** Taati's noise model: "We will assume that the noise distribution q is strictly positive. In particular, P(a + Z = b) = q(b − a) > 0 for every a, b ∈ Σ" (arXiv:2105.00725, §2). On the pair alphabet `Σ = (ℤ/2)²`, the plan's noise `N_ε` flips the current slice only, so its noise distribution is supported on `{0} × ℤ/2` and is not strictly positive. The hypothesis is NOT-MET as stated, and C4a is reported as not applied.

## 5. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
|---|---|---|
| Plan and EVIDENCE at `679c20a1` (branch `research/recform-914-20261130`) | The task, the table's classes and the routing rows | Support off `main`: the routing rows are applied from the plan. A gap until the plan lands with or before this reading |
| #914 comment 7276608775 (owner, 2026-11-30) | Authority to execute | Provenance of authority; quoted with author and date |
| Pivato–Yassawi I, II; Kari–Taati 2015; Taati 2021 (arXiv full texts) | Every quoted definition and theorem | External literature, confirmed online; support for the table entries, checkable by any reader |
| Rev 0 review's N9 suggestion | The N9 STEP-NEEDED item | Provenance only; recorded, not used |

Everything else cited is on `main` at `73341899`.
