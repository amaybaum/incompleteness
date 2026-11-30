# A3-READ: which hypotheses of Pivato–Yassawi and Kari–Taati the native rule meets (rev 1)

**Standing.**
- Stage 1 of RECFORM-1 (plan §5), reading only.
- Plan: `verification/programmes/oi-qm/reconstruction/recform-914-20261130/PLAN.md` at `679c20a1` on branch `research/recform-914-20261130` (the accepted plan at `4b400a70` with three wording fixes). Sources on `main` are cited at `73341899`.
- Authorization: owner `amaybaum`, 2026-11-30, #914 comment 7276608775: "Approved: execute #1662 at `4b400a70` with the three non-blocking wording fixes. Maintain the execution cap of three and keep G3 queued."
- Rev 1 applies the nits of the independent review of rev 0 at `24dbc8ea`; the routing is unchanged.
- Status: a model-written reading, awaiting independent non-author review.
  - No proof is attempted.
  - Each MET-BY-CITATION entry is a written substitution of at most half a page.
  - Nothing here establishes anything on `main`.
- Literature confirmed online on 2026-11-30: the arXiv full texts of Pivato–Yassawi I (arXiv:math/0108082), Pivato–Yassawi II (arXiv:math/0108083), Kari–Taati (arXiv:1311.2319) and Taati (arXiv:2105.00725) were retrieved and read at the passages cited. For PY I these are the harmonic-mixing definition, Props. 5–6 and Theorem 12. Theorem numbers are those of the arXiv versions; the journal versions were not compared.

## 1. The native rule as a first-order LCA

At tuple `(q, α, d)` the state at a site `n` is the pair `(X_n, Y_n) = (x(t−1)_n, x(t)_n)`. So the alphabet is `𝒜 = (ℤ/q)²`, and the configuration space is `𝒜^{ℤ^d}`. The rule `φ(X, Y) = (Y, AY − X)` with `A = α Σ_j (T_j + T_j⁻¹)` (`papers/SM.md:296`, `:298`) is, in Pivato–Yassawi's notation `F = Σ_u f_u ∘ σ^u` (II, §2.2), the LCA with the following coefficients acting on the column `(X, Y)`:
- `f_0 = [[0, 1], [−1, 0]]`;
- `f_{±e_j} = [[0, 0], [0, α]]` for `j = 1, …, d`;
- `f_u = 0` otherwise.

Its local map `𝒜^U → 𝒜`, with `U = {0, ±e_j}`, is `(X_0, Y_0, Y_{±e_j}) ↦ (Y_0, α Σ Y_{±e_j} − X_0)`, a group homomorphism. At T and G (`q = 2`, `α = 1`):
- `f_0 = [[0,1],[1,0]]`, an automorphism of `(ℤ/2)²`;
- `f_{±e_j} = [[0,0],[0,1]]` (`= E₂₂`), which is singular.

**Coefficients of `F^N` at `q = 2`, `α = 1`** (exact algebra, used only to state the step in §3).
- Write `M = [[0, 1], [1, Δ]]` with `Δ = Σ_j (T_j + T_j⁻¹)`. Cayley–Hamilton in characteristic 2 gives `M² = ΔM + I`.
- Define `s_0 = 0`, `s_1 = 1`, `s_{n+1} = Δ s_n + s_{n−1}`. Then `M^N = [[s_{N−1}, s_N], [s_N, s_{N+1}]]`. It holds at `N = 1`, and right multiplication by `M` gives `[[s_N, s_{N−1} + Δ s_N], [s_{N+1}, s_N + Δ s_{N+1}]]`.
- `s_n` contains only monomials whose lattice degree has the parity of `n − 1`. So the coefficient of `F^N` at a site `m` is:
  - diagonal, `diag(s_{N−1}(m), s_{N+1}(m))`, when `|m|_1 ≡ N (mod 2)`;
  - antidiagonal with entry `s_N(m)` otherwise.
- Over `𝔽₂` the coefficient is an automorphism exactly when `s_{N−1}(m) = s_{N+1}(m) = 1` in the first case, and when `s_N(m) = 1` in the second.

This is the same structure as Pivato–Yassawi II's Example 10 (II, pp. 9–10).

## 2. Definitions and theorems read (verbatim where quoted)

- **Harmonically mixing** (I, §3; II, §2.1): "The measure µ is called harmonically mixing if, for all ε > 0, there is some R > 0 so that, for all χ ∈ Â^M, rank[χ] ≥ R ⟹ |µ̂[χ]| < ε." Paper I adds: "this definition does not require µ to be stationary."
- **Bernoulli measures** (I, Prop. 6; II, Prop. 1.3): "H contains all Bernoulli measures β^{⊗M}, where β is a measure on A such that, for any subgroup G ⊂ A, the support of µ extends over more than one coset of G."
- **Diffusive** (II, §2.3; the footnote reads "In [6], this was called diffusion in density"): "F is called diffusive if, for every nontrivial χ ∈ Â^M, there is some subset J_χ ⊂ ℕ of density 1 so that lim_{j→∞, j∈J_χ} rank[χ ∘ F^j] = ∞."
- **Convergence** (II, Theorem 3; I, Theorem 12.2): "Let A be a finite abelian group, and M a countable monoid. Suppose that F : A^M ⟲ is an LCA, and that µ is a harmonically mixing measure on A^M. If F is diffusive, then there is a set J ⊂ ℕ of Cesàro density 1 so that wk*-lim_{j→∞, j∈J} F^j µ = Haar. Thus, wk*-lim_{N→∞} (1/N) Σ_{n=1}^{N} F^n µ = Haar."
- **Sufficient conditions for diffusion.**
  - II, Lemma 4: `F = ⊕_j F[j]` on `⊕_j A_j^M` is diffusive iff each `F[j]` is.
  - II, Theorem 2: "Let p be a prime number, and A = ℤ/p. Let D ≥ 1. Then any nontrivial LCA on A^{(ℤ^D)} is diffusive."
  - II, Lemma 5: "Let M = ℤ^D. Let A = ℤ/q, where q = p^r … If f_u ∈ [0…q) are relatively prime to p for at least two u ∈ U, then F is diffusive."
  - II, Theorem 6: for `A = ℤ/n`, "for each prime divisor p of n, at least two coefficients of F are relatively prime to p."
  - II, Proposition 8: "Let M = ℤ^D. An LCA F : A^M ⟲ is diffusive if, for every finite subset V ⊂ M not containing zero, and every R ∈ ℕ, there is a set J(V;R) ⊂ ℕ of density 1 so that, for all j ∈ J(V;R) there is a V-separating set W_j ⊂ M for F^j with card[W_j] > R." Here "W ⊂ M is called V-separating for G if, for every w ∈ W, g_w ∈ Aut(A), but for all v ∈ V, g_{(w−v)} = 0." Its section treats `A = (ℤ/q)^J` with matrix coefficients.
  - II, Theorem 9: "If G : A^{(ℤ^D)} ⟲ is a commuting automorphism LCA with two or more nontrivial coefficients, then G is diffusive." A commuting automorphism LCA is one with "{f_u} ⊂ Aut(A) … a commuting collection of automorphisms."
  - II, Example 10: `A = (ℤ/p)²`, `M = ℤ`, local map `((x_0, x_1), (y_0, y_1)) ↦ (y_0, x_0 + y_1)`, shown diffusive by Proposition 8 and Lucas' theorem.
- **Kari–Taati** (arXiv:1311.2319).
  - Theorem 41: "Let Φ : X → X be a surjective cellular automaton over a strongly irreducible shift of finite type (X, σ), and let f ∈ SV(X) be an observable with summable variations. The following conditions are equivalent: a) Φ conserves f. b) Φ maps the set E_f(X, σ) of equilibrium measures for f onto itself. c) There exist a measure in E_f(X, σ) whose Φ-image is also in E_f(X, σ)."
  - Theorem 42: "Let Φ … be a surjective cellular automaton over a strongly irreducible shift of finite type (X, σ). Let f ∈ C(X) be an observable and e ∈ ℝ. If Φ conserves f, then Φ maps E_{⟨f⟩=e}(X, σ) onto itself."

## 3. Hypothesis table

Routing uses T `= (2, 1, 3)` only. G `= (2, 1, 1)` and `d = 2` at `(2, 1)` are diagnostics and route nothing.

| # | Hypothesis | T | `d = 2` (diagnostic) | G (diagnostic) |
|---|---|---|---|---|
| H1 | `F` is an LCA on `A^M`, `A` finite abelian, `M` a countable monoid (II, Thm 3) | MET-BY-CITATION (S1) | MET-BY-CITATION (S1) | MET-BY-CITATION (S1) |
| H2 | Bernoulli start `β^{⊗ℤ^d}`, `β = Bern(p) ⊗ Bern(p)` on `(ℤ/2)²`, `p ∈ (0,1) ∖ {1/2}`, harmonically mixing (I, Prop. 6; II, Prop. 1.3) | MET-BY-CITATION (S2) | MET-BY-CITATION (S2) | MET-BY-CITATION (S2) |
| H3a | Diffusive via II Thm 2, Lemma 5 or Thm 6, directly or after a Lemma 4 splitting | NOT-MET (S5) | NOT-MET (S5) | NOT-MET (S5) |
| H3b | Diffusive via II Thm 9 | NOT-MET: requires "{f_u} ⊂ Aut(A)"; `f_{±e_j} = E₂₂` is singular | NOT-MET, same clause | NOT-MET, same clause |
| H3c | Diffusive via II Example 10 | NOT-MET: Example 10 is the CA with local map `(y_0, x_0 + y_1)` on `M = ℤ`; the native rule is not that CA | NOT-MET, same | NOT-MET: the native G rule is `(Y_0, X_0 + Y_{−1} + Y_{+1})`, not that CA |
| H3d | Diffusive via II Prop. 8 | STEP-NEEDED (P8 below) | STEP-NEEDED (P8 at `d = 2`) | NOT-MET by substitution (S3). The quoted clause "lim rank[χ ∘ F^j] = ∞" fails, but this is visible only after G0's mover substitution, so a stricter reading classes it STEP-NEEDED. Diagnostic only |
| H4 | Kari–Taati Thms 41, 42 hypotheses: `Φ` a surjective CA over a strongly irreducible SFT | MET-BY-CITATION (S4) | MET-BY-CITATION (S4) | MET-BY-CITATION (S4) |
| H5 | The native rule conserves a nontrivial real-valued additive quantity | STEP-NEEDED (KT below) | STEP-NEEDED (KT) | MET-BY-CITATION: R1-INF Prop. 6(b) (`verification/audits/foundations/r1-inf-20261119/RESULT.md:212-227`), re-derived in O-ACC2 G0. The mover densities are real-valued additive conserved quantities of range 2 |

**Substitutions.**
- **S1.** The local map of §1 is `𝒜^U → 𝒜`, with `𝒜 = (ℤ/2)²` finite abelian and `U = {0, ±e_j}` finite. It is the sum of the homomorphisms `f_u ∘ (projection to site u)`, so it is a homomorphism. `M = ℤ^d` is a countable group, hence a countable monoid.
- **S2.** `β` gives probability `(1−p)², p(1−p), p(1−p), p²` to `00, 01, 10, 11`, all positive for `p ∈ (0, 1)`, so its support is all of `𝒜`. A proper subgroup `G` of `𝒜` has at least two cosets, and each meets the support. Read with `G = 𝒜`, the quoted condition would be unsatisfiable by any measure, so "subgroup" is read as proper subgroup. Paper I's Prop. 5 argument gives the bound directly: the nontrivial characters of `𝒜` have `|β̂| ∈ {|1−2p|, (1−2p)²}`, so `|µ̂[χ]| ≤ |1−2p|^{rank χ}`.
- **S3 (G).** This re-derives O-ACC2 G0 (`verification/programmes/oi-qm/reconstruction/o-acc2-914-20261130/REPORT.md:133-145`).
  - With current `c` and previous `p`, the mover `a_z = c_z + p_{z+1}` satisfies `a′_z = a_{z−1}` under one step.
  - The character `χ = (−1)^{Y_0 + X_1} = (−1)^{a_0}` is nontrivial, and `χ ∘ F^N = (−1)^{Y_{−N} + X_{−N+1}}` has rank 2 for every `N`.
  - So `F` at G is not diffusive in the quoted sense, and Proposition 8, a sufficient condition for diffusion, cannot be met.
  - *Remark beyond the reading scope; exact algebra; used by no routing.* Under the Bernoulli start, `E_{µ_N}(−1)^{a_0} = (1−2p)²` for every `N`. So every weak* limit point of the Cesàro averages at G has a nonzero Fourier coefficient and is not Haar. Existence of the limit and its identity are not decided (N9 below).
- **S4.** `𝒜^{ℤ^d}` is a full shift, which is a strongly irreducible shift of finite type (R1-INF Prop. 6(c), `RESULT.md:227-229`). `φ` is bijective with inverse `(X′, Y′) ↦ (AX′ − Y′, X′)`, which is also a CA, so `φ` is surjective.
- **S5.** Theorem 2, Lemma 5 and Theorem 6 require "A = ℤ/p", "A = ℤ/q, where q = p^r" and "A = ℤ/n" respectively; `(ℤ/2)²` is not cyclic. Lemma 4 could reduce the rule to cyclic factors only if some basis split `F` into a direct sum, which needs a line invariant under every coefficient. But the coefficients generate all of `M₂(𝔽₂)`:
  - `f_0 E₂₂ = [[0,1],[0,0]]`;
  - `E₂₂ f_0 = [[0,0],[1,0]]`;
  - `f_0 E₂₂ f_0 = [[1,0],[0,0]]`;
  - together with `E₂₂`, these are all four matrix units.
  
  So no line is invariant, and no splitting exists.

**Steps needed (not attempted).**
- **P8 (T, the routing step).** For every finite `V ⊂ ℤ³ ∖ {0}` and `R ∈ ℕ`, exhibit a density-one set of `N` for which `F^N` has a `V`-separating set of size greater than `R`.
  - That is: sites `w` whose coefficient `g_w` is an automorphism, meaning `s_N(w) = 1` when `|w|_1 ≢ N` and `s_{N−1}(w) = s_{N+1}(w) = 1` when `|w|_1 ≡ N`.
  - In addition, the whole coefficient `g_{w−v}` must be the zero matrix for every `v ∈ V`.
  - Here `s_n = Σ_k binom(n−1−k, k) Δ^{n−1−2k}` mod 2 (Fibonacci polynomials), and `Δ^j` carries the multinomial coefficients mod 2 of `(Σ_j T_j + T_j⁻¹)^j`.
  - The proof would need Lucas-type control of the support of `s_n(Δ)` mod 2 in three dimensions, as Example 10 has for its one-dimensional rule.
  - If P8 holds, II Theorem 3 with H1 and H2 gives Cesàro convergence to Haar at every `p`: routing row C.
- **KT (T, `d = 2`).** Whether the rule conserves a nontrivial real-valued additive quantity at `d ≥ 2`. R1-INF leaves this open: "not determined".
  - `papers/SM.md:296` records quadratic invariants `E`, `Q_B`, `P_C` of the exact linear rule. They are sums of local densities **modulo q**.
  - Kari–Taati's conserved quantities are real-valued; whether the mod-2 invariants yield one is part of this step.
  - A positive answer would give non-Haar invariant laws by Theorems 41–42. It would not by itself decide the A3 limits: those theorems concern invariance of equilibrium measures, not the limit of `F^N_* β` from a Bernoulli start.
- **N9 (G, recorded, not attempted).** This is the rev 0 plan review's unverified suggestion.
  - From a Bernoulli(`p`) start, the movers `a_z = c_z + p_{z+1}` and `b_z = c_{z+1} + p_z` are each i.i.d. Bernoulli(`2p(1−p)`) within their field.
  - But `a_z` and `b_{z−1}` share `c_z`, so the two fields are dependent at `t = 0`.
  - A proof would need the decorrelation of the two fields under their counter-shifts, and the uniformity of the fibre coordinates in the limit.
  - If both held, the limit at G would be the Gibbs-probe member `µ_{p′,p′}` with `p′ = 2p(1−p) ≠ 1/2`.

**Bernoulli start under harmonic mixing, as stated (plan §5 item).** Yes, by S2, with "subgroup" read as proper subgroup.

## 4. Routing

**Outcome at T.**
- Of the hypotheses of II Theorem 3, H1 and H2 are MET-BY-CITATION.
- Diffusivity is met by no cited sufficient condition: H3a–H3c are NOT-MET by their stated clauses, and H3d is STEP-NEEDED.
- Kari–Taati's hypotheses are met, but its theorems do not state limits from a Bernoulli start.
- So existence and identity of the A3 limits at T are undecided at every `p ∈ (0,1) ∖ {1/2}`.

**Routing row (plan §5, rows tested in order).** Row A does not match. **Row B matches.** IL-A3 stays removed, R6 is out of scope, and the headline carries "A3 undecided".

**Recommendation to the owner: (b), a named proof step for a separately authorized unit.** The step is P8 at T.
- If P8 is proved, the routing is row C: A3 is null by O-ACC2 S1⇐, 𝒬's last entry closes, and R6 stays out of scope.
- If `F` at T is shown not to be diffusive, these results do not decide A3.
- Recommendation (a) is not available, because H3d is STEP-NEEDED.
- Recommendation (c) would overstate: the results reach the native rule through Proposition 8, whose condition is decidable in principle but is not verified here.

**Diagnostics (route nothing).**
- At G the rule is not diffusive (S3).
- At T no character of bounded rank under `F^N` is known, and none is excluded here.

**C4a (Taati 2021), read for the argument stage.**
- Taati's noise model: "We will assume that the noise distribution q is strictly positive. In particular, P(a + Z = b) = q(b − a) > 0 for every a, b ∈ Σ" (arXiv:2105.00725, §2).
- On the pair alphabet `Σ = (ℤ/2)²`, the plan's noise `N_ε` flips the current slice only. So `a + Z` takes only two of the four values, under any group structure on `Σ`.
- The hypothesis is NOT-MET as stated, and C4a is reported as not applied.

## 5. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
|---|---|---|
| Plan and EVIDENCE at `679c20a1` (branch `research/recform-914-20261130`) | The task, the table's classes and the routing rows | Support off `main`; a gap until the plan lands with or before this reading |
| Independent review of rev 0 at `24dbc8ea` | The rev 1 nits | Provenance; each change re-checked here |
| #914 comment 7276608775 (owner, 2026-11-30) | Authority to execute | Provenance of authority, quoted with author and date |
| Pivato–Yassawi I, II; Kari–Taati 2015; Taati 2021 (arXiv full texts) | Every quoted definition and theorem | External literature, confirmed online; support for the table entries, checkable by any reader |
| Rev 0 plan review's N9 suggestion | The N9 STEP-NEEDED item | Provenance only; recorded, not used |

Everything else cited is on `main` at `73341899`.
