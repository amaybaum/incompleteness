# BLOCK-TYP (#1049, lane 3): result record

**Standing.** Execution of the plan in `PLAN.md` (posted on #1049, comment 7462160767; the file is the
posted text without its preamble and footer, sha256 `976e6baf1503c581d61333fcbb17783a5531159f2fca5a56731c9a88659e70dd`).
Paper analysis with exact control checks. The plan's one independent non-author review (verdict
REVISE, wording only) is summarized on #1049 with this record's results; its fixes are applied here. Nothing is adopted; no manuscript, ledger, registry or CI change.

- **Authority.** Owner `amaybaum`, recorded on #1049 (comment 7462265088, 2026-12-06T18:11:18Z) and on #914, quoted: "Run the
  plan as posted on #1049: paper analysis with both controls, Lean only for a closed lemma, on a research
  branch, one independent review; optional numerical step excluded; no merge, no premise change."
- **Goal link (§A.47).** As in plan §1: #1049 (Foundational), comment 7306540086. The unit decides, for
  R_q under block trace-out at fixed q, whether typical microstates track a wave law in trajectory.
- **Base.** `main` at `2f8544bbd283031068d58b85402967915ad7ea9e`. Records cited: `EL-PLAN.md`,
  `EL-RESULT.md` and `EL-Q4-RESULT.md` in
  `verification/programmes/substratum/emergent-lin-1049-20261201/`.
- **Rule studied.** R_q at q = 2^16 about c = q/2, in its integer form RZ, y(t+1) = G(S(t)) − y(t−1),
  S_i = Σ_{j∼i} y_j, G(s) = ⌊(s+1)/3⌋, inside the window. R_q carries flag MS3 (EL-PLAN §4, ROUND row).
  No result here meets the owner criterion's clause "without microscopic linearity".
- **Hypotheses carried.** H-WIN, H-READ (EL-PLAN §3; H-READ's physical source has not passed, A1-08)
  and H-TYP_w (plan §5), where each statement names them. No premise of the framework is used beyond the
  (xiii) update form.
- **Order.** Step 0 (literature), Step 1, Step 2 under its precondition. Step 3 not run (excluded by
  the owner). Lean: no closed lemma of the kind the plan names emerged (§7).
- **Layers.** [exact] exact rational computation in `comp/`; [paper] derivation in this record;
  [EA] external result cited, not re-proved; [num] floating-point check, illustrative only. No
  statement here is kernel-checked.

## 1. Summary

| Item | Statement | Layer | Hypotheses |
|-|-|-|-|
| Corollary (Q) | For every rule and microstate, D_I(t) ∈ b^{−3}ℤ − s_I; with \|Δ_B n_I\| < 3b²/2, \|D_I\| ≥ \|s_I\|; on prepared block sums, η^RMS(1) ≥ (a − c/(2b³A))/(3 RMS g_1); per-step η^RMS → 0 with b²/ℓ → 0 needs A ≫ ℓ^{1/2}, so q_n → ∞ | paper; instances exact | H-READ (R-BLOCK) |
| Corollary (W) | Residue-patterned microstates: block mean of D exactly 1/3 for every b | paper; exact for b = 2–5 | H-WIN, H-READ; R_q |
| Lemma 1 | Exact site and block Duhamel decompositions | paper; exact instance | none (R_q in window) |
| Lemma 2 | First-step mean defect under μ_w: E D_I(1) = (b−1)Δ_B n_I(1)/(3b⁵) + b^{−3}Σ_{i∈B_I} E r(S_i(1)) | paper; [num] instance | H-TYP_w |
| Theorem 3 | Under μ_w, τ(T) ≥ κ/(2A) with probability → 1 for every T ≥ 2; κ > 0 for every w ≥ 1, each fixed A ∈ [1, A*], nonconstant profile | paper; w = 1 elementary, w ≥ 2 uses [EA] | H-WIN, H-READ, H-TYP_w; R_q, MS3 kept |
| Control (a) | Independent-residual surrogate: E RMS² of the block error ≥ c_a v T/b, probability ≥ 1/12 of half of it | paper; machinery exact | surrogate only |
| Control (b) | G′(s) = ⌊s/3⌋ under μ_w: first-step mean residual strictly negative; τ does not tend to 0 | paper; exact | H-TYP_w |
| (T), rule §6 | Positive branch refuted by Theorem 3. Negative branch in its stated form (RMS ≥ cA at the horizon, from non-cancellation over time) not proved. Outcome: **undecided, for R_q**, gap G1 | — | as above |

## 2. Step 0: literature

| Item | Checked | Use |
|-|-|-|
| P. Diaconis and D. Freedman, "Conditional limit theorems for exponential families and finite versions of de Finetti's theorem", J. Theoret. Probab. 1 (1988) 381–410 | existence and main statement (the law of k coordinates given the sum of n merges in variation with the matching exponential-family product) checked from the bibliographic record and abstract; full text not read | [EA] for Theorem 3 at w ≥ 2 |
| Sampling without replacement against with replacement: variation distance at most n(n−1)/(2N) (Diaconis and Freedman 1980, finite exchangeable sequences) | standard bound, not re-read | Theorem 3 at w = 1 |
| F. Vivaldi, "Periodicity and transport from round-off errors", Exp. Math. 3 (1994) 303–315 | abstract read: round-off in a linear symplectic planar map gives random-walk transport with quasi-periodically modulated step, below the period | context only: for a rounded linear map in that setting, round-off residuals accumulate diffusively rather than cancel; no statement here rests on it |
| Dithered quantization (Schuchman 1964; Gray and Stockham 1993) | as cited in EL-RESULT §2 | the mod-3 uniformity condition of §5 is the dither condition for G |
| UNIV-1 RESULT (`verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md`) §(b) and EL-AUDIT F7 on `main` | read | the linear-wave energy is not conserved by RZ, and no local real conserved density was found for R_q at the windows tested; no local conservation law is available to force cancellation (§6.3) |

## 3. Step 1: corollaries (Q) and (W)

Notation (plan §2; EL-PLAN §§2.2–2.6). Torus (ℤ/L)³, L = Mb. Block sums n_I(t) = Σ_{i∈B_I} y_i(t),
φ_I = n_I/b³, block law L_B = 2 + Δ_B/(3b²) (EL-RESULT §8.3), Δ_B the block-lattice Laplacian,
D_I(t) = φ_I(t+1) − (L_Bφ(t))_I + φ_I(t−1). Prepared block sums n_I(s) = ⌊b³A g_s(x_I/ℓ) + 1/2⌋, x_I
the block centre; write N = b³A and ε = b/ℓ, so n_I = N g_s(εI) + e_I with |e_I| ≤ 1/2.

**Corollary (Q) [paper].** For every rule and every microstate, with s_I = Δ_B n_I(t)/(3b⁵):

1. D_I(t) ∈ b^{−3}ℤ − s_I.
2. If |Δ_B n_I(t)| < 3b²/2, then |D_I(t)| ≥ |s_I|.
3. At t = 1 on prepared block sums, with b ≥ 3 and Nε² Σ_j‖∂_j²g_1‖_∞ + 6 < 3b²/2 (for 𝒫_smooth,
   b³A/ℓ² < 1/2 − 2/b² suffices):
   η^RMS(1) ≥ (a_ε − c_ε/(2N)) / (3 RMS_ε(g_1)),
   with a_ε = ⟨Σ_j (g_1(εI + εe_j) − g_1(εI))²⟩/ε², c_ε = ⟨|Δ_B g_1|⟩/ε² and RMS_ε the root mean
   square over block points (⟨·⟩ the mean over blocks). As ε → 0 these tend to the torus means of
   |∇g_1|², |Δg_1| and g_1², so for N = b³A ≥ c/a (a profile constant) η^RMS(1) ≥ a/(6 RMS g_1) − o(1).

*Proof.* (1) n(t±1), n(t) are integers, and D_I = (n_I(t+1) − 2n_I(t) + n_I(t−1))/b³ − s_I. (2) Under
the condition |s_I| < 1/(2b³), so 0 is the nearest point of b^{−3}ℤ to s_I. (3) The condition gives
|Δ_B n_I| ≤ NΣ_j‖∂_j²g_1‖ε² + 6 < 3b²/2 at every block (mean-value form of the second difference;
twelve rounding errors of at most 1/2). By (2), RMS(D(1)) ≥ RMS(Δ_B n)/(3b⁵), and since ℓ²/A = b⁵/(Nε²),
η^RMS(1) ≥ RMS(Δ_B n)/(3Nε²). Summation by parts on the block torus gives
Σ_I (Δ_B n)_I g_I = Σ_I n_I (Δ_B g)_I = −N Σ_bonds (g_I − g_J)² + Σ_I e_I (Δ_B g)_I, so
|Σ_I (Δ_B n)_I g_I| ≥ M³ε²(N a_ε − c_ε/2). Cauchy–Schwarz gives RMS(Δ_B n) ≥ ε²(N a_ε − c_ε/2)/RMS_ε(g_1). □

*Consequence.* Along families with b → ∞, A ≥ 1 and a fixed nonconstant g_1, N = b³A ≥ b³ exceeds the
profile constant, so per-step η^RMS → 0 needs b³A/ℓ² ≥ 1/2 − 2/b² eventually; with b²/ℓ → 0 this
forces A ≥ cℓ²/b³ ≫ ℓ^{1/2}, and since A < q/2, q_n → ∞. This holds for every rule: only the integrality
of block sums is used. Instance checks: C1 (exact membership and |D_I| ≥ |s_I| on 35 qualifying blocks
under random integer rules) and C1b ([num], the bound on four profile instances).

**Corollary (W) [paper; exact instances].** Let y_i ≡ 2 (mod 3) where i₁ ≡ 0 (mod 3) and y_i ≡ 0
otherwise, on a torus whose first side is a multiple of 3, inside the window. Then S_i ≡ 2 (mod 3) at
every site, so r(S_i) = +1/3 everywhere, for every b. Summing D over blocks, the fluxes telescope and
Σ_I Δ_B n_I = 0 (L̂_B(0) = 2), so the block mean of D is the site mean of r, exactly 1/3; RMS(D) and
sup|D| are at least 1/3, and η^RMS ≥ ℓ²/(3A). Check C2: mean exactly 1/3 at b = 2, 3, 4, 5.

## 4. Step 1: the scaling split of the Duhamel sum

**Lemma 1 (exact decompositions) [paper; check C6 exact].** Let r(s)_i = r(S_i(s)), r(σ) = G(σ) − σ/3,
L = (1/3)Σ_nn on sites, and U_n the Chebyshev polynomials of the second kind evaluated at L/2. Inside
the window:

- site level: y(t) = y^lin(t) + Σ_{s=1}^{t−1} U_{t−1−s}(L/2) r(s), with y^lin the real linear
  evolution of the initial pair;
- block level: e(t) = φ(t) − φ^lin(t) = Σ_{s=1}^{t−1} U_{t−1−s}(L_B/2) D(s) (EL Lemma 3), and
  D_I(s) = (F_I(s) − Δ_B n_I(s)/b²)/(3b³) + R_I(s)/b³, with F_I = Σ_{i∈B_I} Δ_lat y_i the boundary
  flux and R_I = Σ_{i∈B_I} r(S_i).

Hence e(t) = [P y^lin(t) − φ^lin(t)] + P Σ_s U_{t−1−s}(L/2) r(s), P the block average.

Under μ_w write each initial slice as Jφ + ζ, J the block-constant lift. μ_w is a product over blocks
and slices, and within a block uniform on a permutation-invariant set, so ζ has mean zero and
covariance v(I − Π) inside each block (Π the block projection, v ≤ (w + 1)²).

| Part | Origin | Forced scaling at fixed q (A < q/2 bounded), horizon T = ⌈ℓ√3⌉ |
|-|-|-|
| Quantization s and the step-1 staircase flux | profile-correlated, deterministic given the block sums | (Q) bounds the per-step part below by c·A/ℓ²; absolute size o(1), harmless at t = 2; over the horizon it cancels only if integer block accelerations occur on a fraction ≈ b³A/ℓ² of steps in the right places |
| Linear part P y^lin − φ^lin | deterministic for Jφ, mean zero for ζ | for Jφ, step one gives (b−1)Δ_Bφ/(3b⁴) ≈ bA/ℓ² per step, b times P7's smooth value; P7 covers smooth data only (gap G2). For ζ, an order estimate O(w²/b) in mean square [paper, sketch] |
| Mean residual, E r(S(s)) | profile-correlated through the law | absolute: must be o(1) at t = 2 (since e(2) = D(1)); a profile-scale part of persistent sign accumulates ≍ β̄ℓ², so its time average must be o(ℓ^{−2}) |
| Fluctuating residual, r − E r | block averages of residuals | independent residuals give E RMS² ≥ c_a v T/b (control (a)); τ → 0 at fixed q then needs b ≫ ℓ/A², against b²/ℓ → 0. A positive result needs cancellation beyond the central limit on the dispersion shell (§6.2) |

## 5. Step 2: first-step obstruction under μ_w

**Precondition (EL-Q4 §§5.1–5.2).** The argument uses μ_w only at the two initial slices; no law is
assumed at later steps. D(1) is a function of slice 1 alone, since the block sums n(0), n(1) are fixed
by μ_w.

**Lemma 2 [paper; check C3d, num].** Under μ_w, inside the window,
E D_I(1) = (b − 1)Δ_B n_I(1)/(3b⁵) + b^{−3} Σ_{i∈B_I} E r(S_i(1)).

*Proof.* n_I(2) − 2n_I(1) + n_I(0) = F_I(1)/3 + R_I(1) (Lemma 1). By exchangeability within blocks,
E y_j(1) = n_J(1)/b³, so E F_I(1) = Σ_{J∼I} b²(n_J − n_I)/b³ = Δ_B n_I(1)/b. □

The first term is at most bAΣ_j‖∂_j²g_1‖/(3ℓ²) + 2/b⁴ → 0. The mean of μ_w is a staircase, whose face
fluxes are b times those of a smooth field; this is the origin of the factor b − 1.

**The residue bias.** For non-integer φ_I = m + f, the integers within w of φ_I are m − w + 1, …, m + w
(2w values). For an interior site (all six neighbours in B_I, a fraction ≥ (1 − 2/b)³ of the block),
the six neighbour values are a 6-coordinate marginal of the uniform law on these values with block sum
n_I(1). As b → ∞ this marginal tends to the product of the tilted law p_v ∝ e^{λv} on that set with mean
φ_I. With ω = e^{2πi/3} and r(σ) = −(2/(3√3)) Im ω^σ, E ω^{S} → (ω^m h_w(f))⁶ = h_w(f)⁶, so

  β_w(f) := lim E r(S_i(1)) = −(2/(3√3)) Im h_w(f)⁶,  h_w(f) = E_λ ω^{v−m}.

- *w = 1 [paper; exact].* The law is uniform on k-subsets, k = n_I − b³m, so the neighbour count is
  hypergeometric, within variation distance 15/b³ + 3/b³ of Binomial(6, f). The limit is the
  degree-5 polynomial
  β_1(f) = f(1 − f)(2f − 1)(3f − 1)(3f − 2)
  (check C3e: identity at 98 points, hence exact), with zeros 0, 1/3, 1/2, 2/3, 1 and ∫₀¹β_1² df = 1/462
  (root mean square 0.0465). Finite-b hypergeometric values converge to it (C3b: −0.0147 at b = 3,
  −0.02925 at b = 16, limit −0.02930 at f = 1/4).
- *w ≥ 2 [paper with EA].* Convergence of the marginal is the Diaconis–Freedman theorem (equivalently, the local limit theorem
for span-1 lattice sums), uniform for
  means in a compact subset of (−w + 1, w), which contains [0, 1]. β_w is real-analytic in the tilt λ on
  ℝ and not identically zero: as λ → −∞, h_w ≈ ω^{−w+1}(1 − δ + δω) with δ ≈ e^{λ}, so
  β_w ≈ −2δ ≠ 0 (C4 [num]: β ≈ −6.69 × 10⁻⁴ at λ = −8 for w = 1, …, 6, against −2e^{−8} = −6.71 × 10⁻⁴).
  Its zeros in f ∈ (0, 1) are therefore isolated. β_w(1 − f) = −β_w(f) (reflection v ↦ 1 − v). Its size
  falls fast with w: at f = 0.1, about 9 × 10⁻², 3 × 10⁻⁴, 2 × 10⁻⁸, 2 × 10⁻⁶, 3 × 10⁻⁷, 1 × 10⁻¹² for
  w = 1, …, 6 (C4 [num]); it is smallest for 3 ∣ w, where the untilted law is uniform mod 3.
- At integer φ_I the set has 2w + 1 symmetric points, the untilted law gives a real h and β = 0; set
  β_w(0) := 0.

**Theorem 3 (first-step floor) [paper].** Let d = 3, w ≥ 1 an integer, g_1 a nonconstant C² profile
of period Λ, the torus side L_n = Λℓ_n a multiple of b_n, and each fixed A ∈ [1, A*] with 3(A* + w) ≤ q/2 − 1
(so the first update stays inside the window). Put

  κ² = Λ^{−3} ∫_U β_w(frac(A g_1(x)))² dx,  U = {x : ∇g_1(x) ≠ 0}.

Then κ > 0, and along every sequence b_n, ℓ_n → ∞ with b_n/ℓ_n → 0 (in particular with b²/ℓ → 0),
μ_w(RMS e(2) ≥ κ/2) → 1. Hence μ_w(τ(T) ≥ κ/(2A)) → 1 for every T ≥ 2, including T = ⌈ℓ√3⌉, and
τ(⌈ℓ√3⌉) does not tend to 0 in μ_w-probability.

*Proof.*
1. e(2) = D(1) (block Duhamel with e(0) = e(1) = 0); τ(T) ≥ RMS e(2)/A for T ≥ 2.
2. *κ > 0.* U is open and nonempty. On U, A g_1 is a submersion, so the preimage of the countable zero
   set of β_w∘frac has measure zero, and the integrand is positive almost everywhere on U.
3. *Means.* By Lemma 2 and the bias limits, uniformly over blocks,
   E D_I(1) = b^{−3}Σ_{i∈B_I} E r(S_i(1)) + o(1) = β_w(f_I) + o(1) up to boundary sites (fraction O(1/b),
   each contributing at most 1/3). For a compact K ⊂ U, the function x ↦ β_w(frac(Ag_1(x))) is
   continuous on K off a null set, so its sampled mean square over the blocks in K tends to its integral
   over K. Taking K exhausting U, liminf RMS(E D(1)) ≥ κ.
4. *Concentration.* D_I(1) depends on slice 1 in B_I and its six face neighbours, so D_I and D_J are
   independent unless |I − J|₁ ≤ 2 (at most 25 such J), and |D_I| ≤ C_D = 4(A + w) + 1. With
   a_I = E D_I(1)/RMS(E D(1)), RMS D(1) ≥ ⟨a D(1)⟩ (Cauchy–Schwarz, ⟨a²⟩ = 1), E⟨a D(1)⟩ = RMS(E D(1)) and
   Var⟨a D(1)⟩ ≤ 25 C_D²/M³ with M³ = (Λℓ/b)³ → ∞. Chebyshev gives the claim. □

For A_n varying in [1, A*], pass to a convergent subsequence A_n → A; β_w(frac(A_n g_1)) →
β_w(frac(A g_1)) almost everywhere on U, so the bound holds with min_{[1,A*]} κ > 0.

*Size.* For w = 1 and A g_1 sweeping many integers on U, κ ≈ (|U|/Λ³)^{1/2} × 0.0465, so the floor is
about 0.02/A; at A near q/6 with q = 2^16 that is of order 10⁻⁶. The floor is positive for every
w ≥ 1; it is far smaller for w ≥ 2 than for w = 1 and smallest for 3 ∣ w (C4; not monotone: β_4
exceeds β_3). It is an absolute block error of order β, independent of b and ℓ;
it gives τ ≥ c/A because A is bounded at fixed q.

**What carries it.** Theorem 3 is carried by H-TYP_w: the deviation bound is centred on the block value,
the allowed set has an even number of integers, and the block-sum constraint tilts the site law so that
the neighbour sum is not uniform mod 3. It is not a statement about R_q's dynamics beyond one update,
and it says nothing about laws whose neighbour sums are uniform mod 3 at the first step.

## 6. Step 2: the decisive form (cancellation over time)

### 6.1 Controls

**Control (a), known answer [paper; machinery exact, C6, C7].** Surrogate: in Lemma 1 replace r(s)_i
by independent residuals with the marginal of r under uniform residues (mean 0, variance v = 2/27,
fourth moment 1.5v²). Then exactly

  E RMS(P e(t))² = v Σ_{n=0}^{t−2} V^{−1} Σ_k |K̂(k)|² U_n(cos ω_k)²,

K̂ the block-average kernel, cos ω_k = (1/3)Σ_j cos k_j. C7 evaluates the left side in exact rationals
by impulse propagation (b = 2, 3, 4, L = 12) and the Fourier side in floating point (0.16332 both, at
b = 2, t = 14). Lower bound: on π/(2b) ≤ |k| ≤ π/b, |K̂|² ≥ (2/π)⁶, sin ω ≥ 0.26|k| and
1/sin²ω ≥ 3/|k|²; Σ_{m=1}^{N} sin²(mω) ≥ N/2 − 1/(2 sin ω) ≥ N/4 for N ≥ 4.9b. In the large-torus limit
(lattice average → integral, L/b → ∞),

  E RMS(P e(T))² ≥ c_a v (T − 1)/b,  c_a = 3(2/π)⁶/(16π) ≈ 4.0 × 10⁻³.

Each block value is a linear form in independent variables with fourth moment ≤ 3 × (variance)², so the
mean square X satisfies E X² ≤ 3(E X)², and Paley–Zygmund gives P(X ≥ E X/2) ≥ 1/12. With
T = ⌈ℓ√3⌉ and b ≤ ℓ^{1/2}, T/b ≥ √3 ℓ^{1/2} → ∞: the surrogate's τ does not tend to 0 at fixed q, and
τ → 0 would need A²b ≫ ℓ. This is the central-limit accumulation of Step 1's scaling. Green.

**Control (b), rule side [paper; exact, C5].** G′(s) = ⌊s/3⌋ has residual −(s mod 3)/3 ≤ 0, zero only
at s ≡ 0. Under μ_w its first-step mean residual is −(1/3)(P(S ≡ 1) + 2P(S ≡ 2)) < 0 (C5: −0.22 to
−0.36 for w = 1 at f = 1/8 to 3/4), and the proof of Theorem 3 with G′ in place of G gives τ ≥ c′/A with
probability → 1. G′ does not give τ → 0 under μ_w. Green.

Both controls are green; the verdict lines in §8 print over them. Neither control discriminates the
source of Theorem 3's floor: control (b) guards a positive against a measure that carries it, and
control (a) concerns accumulation at the horizon. The source is located by a preparation-side
countercontrol: under H-DITHER(m, uniform) with 3 ∣ m the first-step mean residual vanishes exactly by
Hermite's identity (EL-PLAN §3, H-DITHER row), so the floor is absent when the first-step neighbour sums
are uniform mod 3; it is a property of μ_w's tilt, not of R_q beyond one update.

### 6.2 What a positive result would need

By Lemma 1, the fluctuating residual contribution has E|P e_r(t)|² = Σ_{s,s′} ⟨P U_{t−1−s} C(s, s′) U_{t−1−s′} P^T⟩,
C the space-time covariance of r(S(·)) under the law pushed forward by R_q. For a law stationary in
time, the propagator selects the spectral density of r on the dispersion shell, frequency ω(k), at
|k| ≲ 1/b: the white surrogate gives ≍ T/b there. A positive (T) at fixed q therefore needs both

- an initial law whose first-step neighbour sums are uniform mod 3 on average over blocks to o(1)
  (excluded for μ_w by Theorem 3), and
- a pushed-forward residual field whose weight on the dispersion shell at |k| ≲ 1/b is o(b/ℓ), that is
  cancellation beyond the central limit.

### 6.3 What the corpus and this unit supply toward the second condition

- *Conservation.* Summing Lemma 1 over sites, n_tot(t+1) − 2n_tot(t) + n_tot(t−1) = Σ_i r(S_i(t)): the
  only exact identity found constrains the k = 0 mode alone. RZ does not conserve the linear-wave energy
  (UNIV-1 RESULT, `verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md` item (b)), and no local real conserved density was found for R_q at the windows tested
  (EL-AUDIT F7). No mechanism forcing low-k cancellation is available.
- *Mod-3 structure.* The residue of G(σ) depends on σ mod 9 (G(0) = 0, G(3) = 1), so y mod 3 does not
  evolve autonomously, and the residues of S are not governed by a closed mod-3 dynamics. Corollary (W)
  shows that residues can align at a single step.
- *Literature.* For a rounded planar linear map, round-off transport is diffusive below the period
  (Vivaldi 1994), which is central-limit accumulation, not cancellation. This is an analogy only.

None of these decides the second condition for R_q. That is gap G1.

## 7. §A.31 pass, Lean, and preserved results

**Adversarial pass.** No branch favourable to the framework arose, so the plan's §A.31 obligation does
not apply. The negative was pressure-tested in the same way:
1. *Is the floor an artefact of the definition of τ?* τ is a supremum over t ≤ T (EL-PLAN §2.6), and
   e(2) = D(1) is part of it. The obstruction is real for (T) as posed. It is not a statement at the
   horizon.
2. *Is it an artefact of μ_w?* Yes, and §5 says so. A law with the same coarse record and exactly
   uniform residues mod 3 is not excluded by Theorem 3.
3. *Could the staircase flux term cancel the bias?* No: it is O(bA/ℓ²) → 0, while β is independent of
   b and ℓ.
4. *Window.* The theorem assumes the first update stays in the window (3(A + w) ≤ q/2 − 1); families
   with larger A are not covered.

**Gem classification (§A.31).** NEW: the preregistered H-TYP_w has a structural property not
characterized before, namely the parity of the allowed set and the tilt it forces, which makes the first-step residual biased. In particular μ_w is not an H-DITHER law in EL-PLAN's
sense (independent uniform residuals given the coarse record): the block-sum constraint tilts and couples
the site deviations, so its placement in that family in plan §5 does not carry H-DITHER's one-step
mean-linearity. Assumption-watch marker for H-DITHER-type laws on block readouts: check
uniformity of the neighbour sum mod 3 at the first step before any trajectory question; at fixed q any
O(1) absolute block error gives τ ≥ c/A ≥ 2c/q.

**Lean (§A.47 item 5).** The plan makes a closed cancellation lemma from Step 2 the Lean target. None
emerged. (Q) and (W) are below the bar the plan sets; Theorem 3 rests on probabilistic limits
(hypergeometric and Diaconis–Freedman convergence, Riemann sums) whose formalization would exceed the
result it protects (§A.41). The one exact algebraic fact, the factorization of β_1, is settled exactly by
C3e. No Lean file is added.

**Preserved results (plan §4).** No contradiction: Theorem 1 and the exact block-law corollary concern
exact laws; Lemmas 2–4 and Theorems 5, 6 and 9 concern the site readout or H-ARCH; EL-Q4's R-MEAN
negative is a different readout; P7 concerns smooth data; PC, KA and NC controls are untouched.

## 8. Verdict (plan §6, for R_q)

- **(T) positive, for R_q: not established; refuted under H-TYP_w.** Theorem 3: for every w ≥ 1, each fixed A ∈ [1, A*] with 3(A* + w) ≤ q/2 − 1 and every nonconstant C² profile, τ(⌈ℓ√3⌉) ≥ κ/(2A) > 0 with
  μ_w-probability → 1 along every family with b/ℓ → 0. Hypotheses: H-WIN, H-READ (R-BLOCK), H-TYP_w;
  MS3 kept.
- **(T) negative, for R_q, in the form §6 states: not established.** The proved lower bound is attained
  at t = 2, from a measure-borne first-step bias; a lower bound at T = ⌈ℓ√3⌉ from a component that does
  not cancel over time is not proved.
- **Outcome under the rule: undecided, for R_q,** with named gap G1. Theorem 3 settles the question (T) as posed: τ(⌈ℓ√3⌉) does not tend to 0 in
  μ_w-probability. That is not the rule's negative branch. The branch's form (RMS ≥ cA at T = ⌈ℓ√3⌉
  from a component of the block defects that does not cancel over time) and its consequence (a growing
  alphabet is necessary at trajectory level) are not established: the proved bound is attained at t = 2
  and is carried by the preparation law (§5). The outcome is undecided, for R_q, with gap G1; the owner
  may decide whether the rule should be amended for future units.
- **Owner criterion.** Not met in either direction: R_q is MS3-flagged, so no outcome here derives
  amplitude mixing without microscopic linearity. The contribution is on the necessary-condition side:
  per-step block laws need q_n → ∞ for every rule under block-sum readouts (Q), and under H-TYP_w the
  trajectory law for R_q fails at fixed q already at t = 2, from a residue bias of the preparation law
  (Theorem 3); this says nothing about R_q's dynamics beyond one update or about preparation laws with
  mod-3-uniform first-step neighbour sums.

**Named gaps.**
- G1: whether, for a preparation law with mod-3-uniform first-step neighbour sums, the residual field
  pushed forward by R_q has o(b/ℓ) weight on the dispersion shell at |k| ≲ 1/b (cancellation beyond the
  central limit), or central-limit accumulation, which would make (T) fail at the horizon too.
- G2: P7's linear-part estimate for block-constant lifts (staircase data) rather than smooth data; needed
  only for a positive.
- The low-curvature regime of (Q) (b³A below the profile constant) is not needed along families with
  b → ∞ and A ≥ 1, and is not treated.

## 9. Record

| File | Content | SHA-256 |
|-|-|-|
| `PLAN.md` | plan as posted | `976e6baf1503c581d61333fcbb17783a5531159f2fca5a56731c9a88659e70dd` |
| `comp/checks.py` | controls C1–C7 (standard library, seeded) | `dbf4b9dac487907c9ec3f33f38fe8267c816dbc0bb0013fd5bcae84e13893fd0` |
| `comp/checks_output.txt` | its output | `0b4ea3bce5acff7ebf5fb7a69eb9b94ae4dcf51f51de4a21af83816b944597e7` |

Replay: `python3 -I checks.py > checks_output.txt` in `comp/` (about five seconds); two runs gave
byte-identical output, ending `ALL CONTROLS GREEN`. Lines marked [num] are floating point and support
no exact claim. Step 3 was not run. Off-`main` references: the plan and authority comments on #1049 and
#914 (provenance); no claim rests on off-`main` content.
