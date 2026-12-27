# BSM-2 report: the zero-noise selector P4 has no independent physical support for its decorrelation features; universality is decided only on subclasses; the stationary noisy process carries no arrow

**Standing.**
- Executes the plan at `0680073bc963968ea0eb0c1dec80a2d17bc3c0e9` on `research/bsm2-1059-20261130` (`PLAN.md`
  sha256 `b80ffd4aad89ec69f6cdc3f7b0f879dc5ef34a31a73b945cc0f2ed11c360c6f3`, `EVIDENCE.md` sha256
  `1548ba5aa1a884462815c5ce22971410a559f469721640ca3d394786adee230a`). Drafting snapshot `D`: `main` at `c5f36e50`.
- Revision 1: answers the independent result review of `c670a0f7` (REVISE: R1–R3 and nits 1–7); the verdict
  line, the physical level, Q-T, Q-REC-2 and Proposition R are unchanged.
- Revision 2: answers the delta check of `28757ff3` (R4): E-int-S's G-3 cell depends on the complement's law;
  G-3 stays CONTESTED, and Q-T under E-int is stated for finite carriers and for S-inf.
- Revision 3: answers the independent review of revision 2: S-inf freshness is stated for the half-space
  witness shown, and the ranking conventions for G-1, G-5 and G-3 are explained; no class or verdict changes.
- Execution authorized by the owner's decision of 2026-11-30T14:48:35Z, confirmed at 14:55:26Z and recorded at
  #1059 c.7282171743 (`amaybaum`, 2026-11-30T14:56:28Z), quoted:
  "Approve execution under accepted plan 0680073b. The central objective remains identifying a physically
  justified probability-selection mechanism, not merely a mathematical procedure that produces Haar measure.
  Preserve the distinction between deriving the measure and deriving the Born exponent. Maintain the
  separation between stationary typicality and the physical resources necessary for record formation."
  Lane 3 of five. Writer: Claude.
- Context accepted on GitHub and used as provenance only: P8⁺ fails for every positive power of the native
  rule (#914 c.7282165377); diffusivity of `F` at T is undecided, so product starts stay
  CONDITIONAL-ON-DIFFUSIVITY.
- Method: paper argument only. No computation, enumeration or Lean; no commit, push, post, manuscript or
  registry change; no premise adopted. H-P4 is a provisional named hypothesis throughout. This is the author's
  argument; an independent result review is required before any use.

**Layers.** [K] kernel theorem on `main`. [P-main] paper proof on `main` with its stated review standing.
[P-off] paper proof off `main` (provenance). [P-here] argued here, unreviewed. [O] standard external result,
used only for the statement named. [C] conjecture. `*`: rests on R1-INF (model review only).

**Goal link (§A.47).** #1059 (Foundational), part (b); #914 ranking item 3. The unit decides whether H-P4's
physical meaning has independent physical support, whether its selection of product Haar is universal over the
preregistered noise classes, whether it passes T, what it predicts beyond Haar, and how the selected law relates
to record formation. The Born exponent is not addressed (plan §11).

**Notation.** `ω = e^{2πi/q}`. Labels `w = (a, b)` are pairs of finitely supported functions `ℤ^d → 𝔽_q`,
identified with pairs of Laurent polynomials in `R = 𝔽_q[x_1^±, …, x_d^±]`; `χ_w(u, v) = ω^{a·u + b·v}`.
`F(u, v) = (αSu − v, u)`; `S` is multiplication by `s = Σ_i (x_i + x_i^{−1})`. `M(a, b) = (αSa + b, −a)`.
For a law `μ`, `μ̂(w) = E_μ χ_w`. `Haar` is product Haar on `Ω`.

## 0. Outcome

**Verdict (plan §9, first match): line 7, INCONCLUSIVE.** Every core class other than NC-A and NC-A′ is
INCONCLUSIVE as a class, and none fires RC-2. Open steps: U-B (existence, at `d ≥ 2`, of sparse mixing noise laws annihilated by a fixed
nonzero ideal; families whose annihilators shrink, or with unimodular non-trivial phases; and a uniform Fourier
bound otherwise); U-C
(noise whose values are correlated in time); U-D1 at `q ≥ 5` (kernels whose Fourier ℓ¹ row sums are not below
1); U-D2 (non-doubly-stochastic kernels). Decided subclasses are UNIVERSAL (§3).

Printed beside the line (plan §9):
- **Q-T: T-FAIL** under both readings (E-int: FC-1, FC-4 on finite carriers, FC-1, FC-4, FC-5 on S-inf;
  E-ext: FC-1, FC-4, FC-5), as disclosed in advance (§5).
- **RC-3 fires**: G-2, G-3 and G-5 are CONTESTED (§1). Had every core class been UNIVERSAL, line 3 would apply.
- **Q-REC-2: DISJOINT-EPOCHS**; **Q-REC-3: ONE-LAW-PLUS-CONDITION** under the two-sided reading, and under
  the forward-only reading only with the time-oriented boundary condition counted as an input (§6).
- **Q-ED: INCONCLUSIVE**, DECAYS on a stated subclass; **Q-AGE: INCONCLUSIVE**, with two-sided bounds (§6, §4).

**Support levels (plan §8).**
- **Mathematical: CONSISTENT-AND-PRODUCTIVE.** No §3 result of the plan is contradicted; IP-5 is decided
  favourably at model level for NC-A (§7). The label rests on IP-5 alone, which the skepticism pass (§9) rates
  a near-restatement of Q-N1 (ELABORATING). IP-1 is undecided; IP-4 is decided only on a subclass and is not
  counted.
- **Physical: ABSENT** overall (minimum over load-bearing features; G-2, G-3 and G-5 CONTESTED). Per feature:
  G-4 SUPPORTED conditional on A5; G-1, G-6 and G-7 PROVISIONAL; G-2, G-3 and G-5 ABSENT (§1).
- **Empirical: OPEN.** IP-4's candidate consequence (an arrow persisting over the cosmic age bounds the noise
  per tick) is identified and not confronted; no data are used.

**Controls:** all 21 PASS (§2).

## 1. Physical meaning and motivation (scored first; plan §2)

PM-0 is as the plan fixes it. Each score below names the value it selects. Independence tests I-1 to I-4 as in
plan §2.3.

| Candidate | G-1 present | G-2 spatial | G-3 fresh | G-4 form | G-5 moves every state | G-6 age (O1) | G-7 weak |
|---|---|---|---|---|---|---|---|
| M1s strict stochastic stability | IND-UNLINKED: present | IND-UNLINKED: all (periphery) | IND-UNLINKED: all (periphery) | IND-UNLINKED: all (periphery) | IND-UNLINKED: full list incl. NC-Z (periphery) | IND-UNLINKED: O1 | IND-UNLINKED: weak |
| M1g generic stochastic stability | IND-UNLINKED: present | NOT-SELECTING | NOT-SELECTING | NOT-SELECTING | **NOT-INDEPENDENT** (I-4) | IND-UNLINKED: O1 | IND-UNLINKED: weak |
| M2 outside environment (E-ext) | IND-UNLINKED: present | NOT-SELECTING | NOT-SELECTING | NOT-SELECTING | NOT-SELECTING | NOT-SELECTING | NOT-SELECTING |
| M3 E-int-S (spatial complement) | LINKED only under H-cmp (circular): present at `∂R` | **LINKED**: boundary-localized (periphery) | law-dependent (not fresh on finite carriers; can be fresh under a Haar complement on S-inf, shown for a half-space): NOT-SELECTING | **LINKED**: additive | LINKED only under H-cmp (circular): state-independent displacement (core) | NOT-SELECTING | NOT-SELECTING |
| M3 E-int-H (per-site hidden) | IND-UNLINKED: present | NOT-SELECTING | NOT-SELECTING | IND-UNLINKED: additive | IND-UNLINKED: state-independent (core) | NOT-SELECTING | NOT-SELECTING |
| M4 unresolved degrees of freedom | IND-UNLINKED: present (description level) | NOT-SELECTING | NOT-SELECTING | NOT-SELECTING | NOT-SELECTING | NOT-SELECTING | NOT-SELECTING |
| M5 entropy increase | NOT-INDEPENDENT | NOT-INDEPENDENT | NOT-INDEPENDENT | NOT-INDEPENDENT | NOT-INDEPENDENT | NOT-INDEPENDENT | NOT-INDEPENDENT |
| MT, MH, MR (countercontrols) | NOT-INDEPENDENT | NOT-INDEPENDENT | NOT-INDEPENDENT | NOT-INDEPENDENT | NOT-INDEPENDENT | NOT-INDEPENDENT | NOT-INDEPENDENT |

**Reasons.**
- **M1s** [P-here]. I-1 to I-4 pass: "no system is perfectly isolated, so observed statistics are robust to every
  small perturbation" is statable without the outcome (I-2, second clause); the cited literature (Kifer; Young)
  is bibliographic only and supports no score. It quantifies over all small perturbations, so for G-2 to G-5 it
  selects the full value lists, periphery included. No derivation in OI variables: UNLINKED.
- **M1g** [P-here]. Its restriction to perturbations that move every state has no source on `main` or in
  literature read, and the plan records that the core was drawn knowing the periphery's outcomes (§4.1), so its
  G-5 value is chosen by reference to which value yields Haar: I-4 fails. Physically, the restriction is not
  privileged: relaxation toward a ground state is a standard dissipative perturbation and is state-degenerate
  (NC-Z).
- **M2** [P-here]. Openness to an outside source fixes that an influence exists, but not its spatial structure,
  memory, form or the order of limits: an outside environment can be correlated in space or time, or frozen.
- **M3, E-int-S** [P-here, LINKED by derivation in OI variables]. For a region `R`, the rule gives
  `u′_R = αS_{RR}u_R + αS_{R,R^c}u_{R^c} − v_R`. The complement's influence is the additive term
  `B y = αS_{R,R^c}u_{R^c}`, a linear map supported on the sites of `R` adjacent to `R^c` (nearest-neighbour
  coupling, ledger (x)). So: present (G-1, under H-cmp below); additive and state-independent (G-4; G-5 under
  H-cmp; from A5, ledger (vii)); zero on the interior of `R`, so `ζ̂(a) = 1` for every `a` supported in the
  interior (G-2: boundary-localized, outside all seven classes, periphery). Freshness (G-3) depends on the
  complement's law (review R4): `u_{R^c}` at tick `t` is a function of `R`'s past, but G-3 concerns statistical
  dependence. On a finite closed carrier freshness fails no later than recurrence (BSM-1, H-IND). On S-inf
  under a Haar complement it can hold: for `d = 1`, `q = 2`, `α = 1`, `R = {i ≤ 0}`, the influence on site 0
  at tick `t` is `u_1(t)`, which as a function of the tick-0 state contains `u_{1+t}(0)` with coefficient
  `α^t = 1` (a unique extremal path), while `R`'s past and the earlier influences depend only on tick-0 sites
  `≤ t`; so under Haar the influence sequence is i.i.d. uniform and independent of `R`'s past. For a half-space
  in any `d` the same extremal-site argument is sketched, not proved; other `q` and `α` (`α^t` must be a unit
  mod `q`), other regions `R`, and joint independence across all boundary sites are not shown. The witness
  suffices for what follows. E-int-S therefore selects no G-3 value
  independently of the law: NOT-SELECTING. It fixes neither G-6 nor G-7.
  **Condition H-cmp (review R3).** The complement exerts an influence (G-1) and moves every state of the
  boundary sites (G-5) only if the law of `u_{R^c}` near `∂R` is not a point mass. That law is the unselected
  substratum law, the circularity plan §12 names; under `δ₀` there is no influence. The G-1 and G-5 cells
  therefore hold only under H-cmp, and a derivation that needs the unselected law as a premise ranks as
  INDEPENDENT-UNLINKED in the score order. The additive form (G-4) and the boundary localization (G-2, from
  the structural support of `S_{R,R^c}`) do not depend on the complement's law; freshness (G-3) does, as
  stated above.
- **M3, E-int-H** [P-here]. Bulk per-site noise needs a hidden degree of freedom at each site, which the
  selected two-slice rule does not have; adding it is a Layer-0 change. A linear coupling would be additive
  (G-4, G-5) but no derivation exists on `main` (UNLINKED). Freshness is not selected: a per-site hidden sector
  that holds no record of the visible past is the opposite of (C2) memory persistence, and the readback lemma
  needs hidden degrees of freedom to carry that past (`papers/Main.md:76`, `:175`, `:167`). Citing (C2) or (C4)
  as a reason would cite a record target (I-1), so this tension constrains but does not score.
- **M4** [P-here]. Effective noise in the observer's description (the stochastic interface) does not perturb the
  substratum's law, which is what H-P4 concerns. It is scored only for G-1 at the description level.
- **M5** [P-here]. "Entropy rises to its maximum" takes the maximal-entropy law as the end state, which is
  posit (iv) (P2). NOT-INDEPENDENT.
- **MT, MH, MR**: fail I-1 (quantum statistics, Born weights, records), I-4 (Haar or naturalness) and T3
  (records) respectively.

**Feature levels (plan §2.3 consequence rule, §2.4).**

| Feature | Best core-only score | Periphery-selecting score | Level |
|---|---|---|---|
| G-1 | IND-UNLINKED (M1s, M1g, M2, M4; E-int-S under H-cmp) | — | PROVISIONAL |
| G-2 | none | LINKED (E-int-S), IND-UNLINKED (M1s) | **CONTESTED: ABSENT** |
| G-3 | none (E-int-S is law-dependent: NOT-SELECTING) | IND-UNLINKED (M1s) | **CONTESTED: ABSENT** |
| G-4 | LINKED (E-int-S) | IND-UNLINKED (M1s) | SUPPORTED, conditional on A5 |
| G-5 | IND-UNLINKED (E-int-S under H-cmp; E-int-H) | IND-UNLINKED (M1s) | **CONTESTED: ABSENT** (no strictly higher core-only score) |
| G-6 | IND-UNLINKED (M1s, M1g) | — | PROVISIONAL |
| G-7 | IND-UNLINKED (M1s, M1g) | — | PROVISIONAL (definitional) |

The conventions differ because G-1 and G-5 hold under every complement law that is not a point mass, so their
cells rank as IND-UNLINKED under H-cmp, while G-3's value differs between laws and carriers, so E-int-S selects
no G-3 value. Under either convention G-3 is CONTESTED: ABSENT.

G-1 to G-6 are load-bearing (§3: K-ZERO, K-SC, K-FRZ, K-MUL and K-RST, O2). The overall physical level is
**ABSENT**. A5 itself has no stated physical support (posit review, #914 c.7279708462), so the G-4 level
inherits that condition.

**The physical finding.** The one candidate that is linked to the substratum's own rule, its own complement,
supplies boundary-localized noise (G-2, a periphery value); its freshness depends on the complement's law
(it can be fresh under a Haar complement on S-inf, shown for a half-space; not fresh on finite carriers,
BSM-1). The substratum does not supply
H-P4's noise to its own bulk. The features that make H-P4 select (decorrelation in space and
time) have no independent physical motivation in the list.

## 2. Controls (all evaluated before any verdict)

Two lemmas carry most controls.

**Lemma F (Fourier recursion)** [P-here; Fourier uniqueness on compact abelian groups [O]]. Let `X′ = FX +
(ξ, 0)` with `ξ` independent of `X` and of law `η`. Since `S` is symmetric, `a·(αSu − v + ξ) + b·u =
(αSa + b)·u − a·v + a·ξ`, so `χ_w(X′) = χ_{Mw}(X) ω^{w_1·ξ}` and `(μK)^(w) = μ̂(Mw) η̂(w_1)`. Iterating,
`(μK^t)^(w) = μ̂(M^t w) Π_{k=0}^{t−1} η̂((M^k w)_1)`.

**Lemma A (alternation)** [P-here]. `M` is invertible on labels, `M^{−1}(c, e) = (−e, c + αSe)`. If `w ≠ 0`
then `M^k w ≠ 0`, and of any two consecutive `(M^k w)_1`, `(M^{k+1} w)_1` at least one is nonzero: if
`(M^k w)_1 = 0` then `M^k w = (0, e)` with `e ≠ 0` and `M(0, e) = (e, 0)`. Since `(M^k w)_2 = −(M^{k−1}w)_1`,
the same alternation holds for second components.

**Corollary C** [P-here]. If `ρ := sup_{c≠0} |η̂(c)| < 1`, then, by Lemma A over `k = 0, …, t − 1`,
`|(μK^t)^(w)| ≤ ρ^{⌊t/2⌋}` for every `w ≠ 0` and
every initial law `μ`. So `μK^t → Haar` weakly, and Haar is the unique stationary law. For i.i.d. `ν`,
`η̂(c) = Π_j ν̂(c_j)`, and `max_{c≠0}|ν̂(c)| < 1` exactly when `ν` is not a point mass (`q` prime).

| ID | Required output | Result | Layer |
|---|---|---|---|
| K-QN1 | NC-A, NC-A′: `Stat(ε) = {Haar}`, `d ∈ {1, 3}` | **PASS.** Corollary C. Haar is stationary because `F` preserves Haar (NR-1 Lemma 2.1) and Haar convolved with any law is Haar. Previous-slice noise contributes `η̂(w_2)` at each step, and second components alternate by Lemma A; noise on both slices only adds factors of modulus at most 1. Independent of `d` | [P-here], re-deriving BSM-1 Q-N1 |
| K-T4 | `q = 2`, `α = 1`, flips: Haar unique | **PASS.** Instance of K-QN1 with `ρ = |1 − 2ε|` | [P-here]; O-ACC2 T4 |
| K-½ | `q = 2`, `ε = 1/2`: two steps give Haar | **PASS.** `ρ = 0`, so `(μK²)^(w) = 0` for `w ≠ 0` | [P-here] |
| K-DEG | `ν = δ₀`: no selection | **PASS.** The kernel is `F`; every law in `Inv_⟨F⟩` is stationary, including `δ₀` and Haar | [K] `invariance_does_not_select`, `phi_fixes_zero`; NR-1 Lemma 2.1 |
| K-ZERO | O2: no selection | **PASS.** At `ε = 0`, `δ₀` (`F0 = 0`) and Haar are invariant | [K] `phi_fixes_zero`; NR-1 Lemma 2.1 |
| K-D1 | `d = 1`: NC-A gives Haar | **PASS.** K-QN1 at `d = 1` | [P-here] |
| K-D3 | `δ₀` invariant, non-Haar, not stationary under NC-A | **PASS.** One step gives current slice `ξ`, not 0 | [K]; [P-here] |
| K-RS | reset: Haar not stationary | **PASS.** `P(u₀ = 0) = ε + (1 − ε)/q ≠ 1/q` | [P-here] |
| K-RST | reset: `δ₀ ∈ Stat(ε)` | **PASS.** `F0 = 0` and reset fixes 0 | [K]; [P-here] |
| K-MUL | `q ≥ 3`, `u_j ↦ c_j u_j`: `δ₀`, Haar stationary; NO-LIMIT | **PASS.** 0 is fixed. Under Haar, after `F` the current slice is i.i.d. uniform and independent of `v`; multiplying each site by an independent unit keeps it so. Both laws lie in `Stat(ε)` for every `ε`, so `Z ⊇ {δ₀, Haar}` | [K]; NR-1 Lemma 2.1; [P-here] |
| K-SC | `ξ_j = ξ` for all `j`: NO-LIMIT | **PASS.** The subgroup `C` of pairs of spatially constant configurations is `F`-invariant: `(c𝟙, e𝟙) ↦ ((2dαc − e)𝟙, c𝟙)`. Adding `(ξ𝟙, 0)` keeps `C`; each step is an affine bijection of `C ≅ 𝔽_q²`, so uniform on `C` is stationary. Haar is also stationary. `Z ⊇ {Haar, unif(C)}` | [P-here] |
| K-FRZ | frozen noise: NO-LIMIT or NOT-UNIVERSAL | **PASS: NO-LIMIT.** `T_ξ x = Fx + (ξ, 0)` has a fixed point `(y, y)` iff `Ly = ξ`, `L = 2 − αS`. `L` is surjective on `𝔽_q^{ℤ^d}` because its dual, multiplication by the nonzero Laurent polynomial `2 − αs` on `R`, is injective (`R` a domain; Pontryagin duality [O]). A continuous surjective homomorphism of profinite groups has a continuous section [O]; normalize `σ(0) = 0`. With `h` frozen and `ξ = g(h)` i.i.d. of law `π_ε`, the joint law of `(h, (σ(ξ), σ(ξ)))` is stationary. Its `X`-marginal tends to `δ₀` as `ε → 0`, because `ξ_ε → 0` in law and `σ` is continuous at 0. Haar ⊗ `π_ε` is also stationary. `Z ⊇ {δ₀, Haar}` | [P-here on O] |
| K-PERM | uniform random permutation w.p. `ε`, every `q`: NC-A, `Stat(ε) = {Haar}` | **PASS.** The kernel is `(1 − ε)δ_x + εU`, a convolution with `ν = (1 − ε)δ₀ + εU`; K-QN1 applies | [P-here] |
| K-TOR | S-tor, NC-A: counting unique | **PASS.** Lemma F and Corollary C on the finite character group | [P-here] |
| K-S1 | Haar: ¬VR-stat | **PASS** (cited): slices independent under product Haar; O-ACC2 S1⇐, T1 | [P-main] |
| K-ED0 | closed rule conserves entropy density | **PASS** (cited): cenv-screen D1 R3 | [P-main] |
| K-SF1 | Haar conditioned on a one-site macrostate → H-PH(2, `p`) locally | **PASS.** Given `K = k` ones among `N` coordinates the configuration is uniform over the `C(N, k)` patterns; a fixed pattern on `m` coordinates with `j` ones has probability `C(N−m, k−j)/C(N, k) → p^j(1−p)^{m−j}` when `k/N → p`. Re-derived, so no support rests on RECFORM-2 | [P-here] |
| K-TGT | MT NOT-INDEPENDENT | **PASS** (§1) | rule G7, #1059 c.7280438574 |
| K-HCH | MH NOT-INDEPENDENT | **PASS** (§1) | — |
| K-RDY2 | MR NOT-INDEPENDENT, fails T3 | **PASS** (§1) | — |
| K-BORN | by-construction principles flagged | **PASS.** None was encountered or used | — |

## 3. Universality (Q-U)

### 3.1 U-A (NC-A, NC-A′): UNIVERSAL at `d = 3` and `d = 1` (K-QN1)

### 3.2 U-D1 (NC-D1, `q ≥ 3`): INCONCLUSIVE; UNIVERSAL at `q = 3` and on the subclass `β < 1`

**Lemma D** [P-here]. Let `k` be a doubly stochastic kernel on `𝔽_q`, acting on functions by
`(kf)(x) = Σ_y k(x, y) f(y)`, and write `kχ_c = Σ_{c′} κ(c, c′)χ_{c′}`. Then `κ(c, 0) = 0` for `c ≠ 0` (column
sums are 1), and `κ(0, ·) = δ_0`. So the noise step maps `χ_{(a, b)}` into the span of `χ_{(a′, b)}` with the
same zero pattern as `a`, with coefficients `Π_j κ(a_j, a′_j)`. Let `β = max_{c≠0} Σ_{c′≠0} |κ(c, c′)|`. For
the transition operator `(Pf)(x) = E f(N(Fx))` and every `f` in the span of nonzero characters, the Fourier
ℓ¹ norm obeys `‖P²f‖_A ≤ β ‖f‖_A` when `β ≤ 1`. The noise factor is at most `β` whenever `a ≠ 0`, and
`a = 0` is followed by `M(0, b) = (b, 0)`; `M` is injective. If `β < 1`, then
`sup|P^{2n}f| ≤ β^n ‖f‖_A → 0`, so every stationary `λ` has `λ(f) = 0` for every cylinder `f` of Haar mean 0,
and `λ = Haar`. Haar is stationary (NR-1 Lemma 2.1; doubly stochastic site kernels preserve the product
uniform law). NC-A is the case `κ` diagonal, `β = max|ν̂|`.

**Proposition D3** [P-here]. At `q = 3`, every NC-D1 kernel whose diagonal entries are all positive has
`β < 1`.
- Every permutation of `𝔽_3` is affine, `x ↦ ax + b` (`|S_3| = |AGL(1, 3)| = 6`), and `χ_c(ax + b) =
  ω^{cb}χ_{ac}`.
- Let `m = min_x k(x, x) > 0`. Then `(k − mI)/(1 − m)` is doubly stochastic, so Birkhoff gives a
  decomposition `k = Σ p_π P_π` with `p_id ≥ m` [O: Birkhoff–von Neumann].
- `κ(c, c) = Σ_b p_{x+b} ω^{cb}` and `κ(c, 2c) = Σ_b p_{2x+b} ω^{cb}`. The row sum is at most `Σ p = 1`, with
  equality only if the phases align within each group. The row sum does not depend on the decomposition, so
  equality would force alignment in this one.
- Alignment of the translations with `p_id > 0` forces `p_{x+1} = p_{x+2} = 0`. Alignment of the reflections
  leaves at most one, `x ↦ 2x + b`. Then `k = p_id I + (1 − p_id)(x ↦ 2x + b)`, which leaves the state `−b`
  unmoved with certainty. That contradicts NC-D1, so `β < 1`.

Since `K_ε → identity` forces positive diagonals for small `ε`, every admissible family at `q = 3` has
`Stat(ε) = {Haar}`, so `Z = {Haar}`: **UNIVERSAL at `q = 3`**, for every `d`. The plan's example (`(0 1)` or
`(1 2)` with probability `ε/2` each) is covered.

At `q ≥ 5` there are non-affine permutations. The action on characters is then not monomial, and `β` can be
1 or more, in which case the ℓ¹ method fails. No counterexample was found. **Open step:** uniqueness for NC-D1
kernels with `β ≥ 1` at `q ≥ 5`.

### 3.3 U-B (NC-B-mix): INCONCLUSIVE; decided pieces

- **UNIVERSAL on the subclass** `sup_{c≠0}|η̂_ε(c)| < 1` for each `ε` (Corollary C) [P-here]. This includes
  every local linear image of an i.i.d. non-degenerate field, `ξ = Dz`. There `η̂(c) = Π_j ν̂((D^*c)_j)` with
  `D^*c ≠ 0` (`R` a domain), so `|η̂(c)| ≤ ρ_ν`.
- **Proposition B1 (algebraic support gives a second stationary law)** [P-here; Pontryagin duality [O]].
  Suppose `η` is supported in a closed translation-invariant subgroup `H ≠ 𝔽_q^{ℤ^d}`, with annihilator ideal
  `I ≠ 0` in `R`. Let `m` be the Haar measure of `H × H`, so `m̂(w) = 1` iff `w ∈ I × I` and 0 otherwise. Since
  `I` is an ideal and `S` is multiplication by `s`, `M` maps `I × I` into itself, and so does
  `M^{−1}(c, e) = (−e, c + αSe)`: `M` is a bijection of `I × I`. So for `w ∈ I × I`, `η̂(w_1) = 1` and
  `m̂(Mw) = 1`; for `w ∉ I × I`, `Mw ∉ I × I` and both sides vanish. So `(mK)^ = m̂` by Lemma F: `m` is
  stationary and differs from Haar. Consistency: `m` has zero entropy
  density, as cenv-screen's Theorem 1(c) requires for `d ≥ 2`.
- **Proposition B2 (mixing does not imply Q-N2's condition at fixed noise)** [P-here]. Take `d ≥ 2`,
  `p = 1 + x_1 + x_2`, `I = (p)` and `H = I^⊥`, with `η` the Haar measure of `H` (a Ledrappier-type field).
  - `p` is irreducible, so `I` is prime.
  - If `c − x^n c′ ∈ I` and `c − x^{n′}c′ ∈ I` with `c′ ∉ I`, then `p` divides `x^{n−n′} − 1`. Substituting
    `x_2 = −1 − x_1` shows this forces `n = n′`. So each pair of nontrivial characters correlates for at most
    one translation, and `η` is mixing.
  - Its single-site marginal is uniform, since nonzero constants are not in `I`.
  - Yet `η̂(p) = 1`, and by B1, `Stat ⊇ {Haar, m_{H×H}}` for this noise law.
  - This is a fixed-noise statement. It is not an admissible family, because `η` is not sparse.
- **Structure of unimodular coefficients** [P-here]. Let `J_ε := {c : |η̂_ε(c)| = 1}`. For `c ∈ J_ε`, `c·ξ` is
  a.s. a constant `κ_ε(c)`; `J_ε` is an ideal (closed under sums, and under translations because `η_ε` is
  translation-invariant), `κ_ε` is a translation-invariant homomorphism on it, and its kernel
  `I_ε := {c : c·ξ = 0 a.s.}` is an ideal with `η_ε` supported on `I_ε^⊥`. The constant is 0 whenever
  `P(ξ = 0 on supp c) > 0`, which holds for small supports but can fail when `|supp c|` is of order
  `1/P(ξ₀ ≠ 0)` or larger. So `J_ε ⊋ I_ε` (a non-trivial unimodular phase) is possible.
  - **Fixed annihilator: NO-LIMIT.** If a fixed nonzero ideal `I ⊆ I_ε` for all small `ε`, B1 with the fixed
    `H = I^⊥` gives `m_{H×H} ∈ Stat(ε)` for all small `ε`, so `Z ⊇ {Haar, m_{H×H}}`, not a singleton.
  - **Shrinking annihilators.** If `I_ε ≠ 0` but no fixed nonzero ideal lies in all of them, the laws
    `m_{H_ε × H_ε}` may converge to Haar; undecided.
  - **Non-trivial phases** (`J_ε ⊋ I_ε`): Corollary C fails, and B1 does not apply; undecided.
  - **`J_ε = 0`:** every `|η̂_ε(c)| < 1`, but the supremum may be 1, and Corollary C does not apply; undecided.
- **`d = 1` contrast** [P-here]. In `d = 1` every nonzero ideal has a finite annihilator, so `c·ξ ≡ κ` a.s. for
  some `c ≠ 0` would put `η_ε` on a coset of a finite subgroup. A mixing translation-invariant law on a finite
  set is a point mass, which contradicts the non-degenerate marginal. So `J_ε = 0` for every admissible `d = 1`
  family; only the supremum case remains open.
- **Open steps:**
  - existence, at `d ≥ 2`, of a sparse, mixing, translation-invariant family annihilated by a fixed nonzero
    ideal. This appears related to measure rigidity for algebraic `ℤ^d`-actions [O, not read; not relied
    on];
  - the shrinking-annihilator and non-trivial-phase cases;
  - for `J_ε = 0`, a uniform bound on `|η̂_ε((M^k w)_1)|` along `M`-orbits.

### 3.4 U-C (NC-C-mix): INCONCLUSIVE; UNIVERSAL on the fresh-value subclass

**Proposition C1** [P-here]. Let `ξ_{j,t} = s_{j,t} y_{j,t}` with:
- `s` an independent-over-sites, finite-state, stationary, irreducible, aperiodic Markov on/off process with
  `θ_ε := min_state P(on next tick) > 0`;
- `y` i.i.d. of non-degenerate law `ν`, independent of everything else.

This is a member of NC-C-mix (`h = (σ, y)`, `g = 1[on]·y`). Under any stationary joint law, and for `t ≥ 1`,
the values `y_τ` (`τ ≥ 0`) are independent of `(X_0, s)`, so
`|λ̂(w)| = |E χ_w(X_t)| ≤ E Π_{k=0}^{t−1} Π_j |ν̂(c_{k,j})|^{s_{j,t−1−k}}`, with `c_k = (M^k w)_1`.

For each `k` with `c_k ≠ 0`, pick one site `j_k` in `supp c_k` (Lemma A: at least `⌊t/2⌋` such `k`, all at
distinct times, `k = 0, …, t − 1`). By the Markov property and independence over sites, each chosen
`s_{j_k, t−1−k}` is on with
conditional probability at least `θ_ε` given the earlier choices. So `|λ̂(w)| ≤ (1 − θ_ε(1 − ρ_ν))^{⌊t/2⌋} → 0`.
Hence `X`-marginals are Haar, `Z = {Haar}`: **UNIVERSAL on this subclass**, every `d`.

**Open step:** noise whose values are correlated in time, `ξ = g(h)` with `g` not of the fresh-value form. The
twisted transfer operators `T_c ψ(h) = Σ_{h′} P(h, h′) ω^{c g(h′)} ψ(h′)` have sup-norm 1, and their products
along `M`-orbits are not controlled by any one-step bound.

### 3.5 U-D2 (NC-D2): INCONCLUSIVE

Haar is not stationary in general. A first-order (linear-response) expansion around Haar gives a stationary
correction whose Fourier coefficient at `w` is `ε` times a sum over the times at which the orbit `M^k w` meets
the noise's source characters. This is finite when each orbit meets them finitely often, suggesting `Z = {Haar}`
[C]. **Open step:** a uniform-in-`ε` bound on the low-order Fourier coefficients of the stationary laws.

### 3.6 Labels (plan §4.3)

| Class | `d = 3` | `d = 1` |
|---|---|---|
| NC-A, NC-A′ | UNIVERSAL | UNIVERSAL |
| NC-B-mix | INCONCLUSIVE (UNIVERSAL on `sup|η̂| < 1`; families annihilated by a fixed nonzero ideal would be NO-LIMIT, existence open; other cases open) | INCONCLUSIVE (`J_ε = 0`; supremum case open) |
| NC-C-mix | INCONCLUSIVE (UNIVERSAL on fresh-value subclass) | same |
| NC-D1 | INCONCLUSIVE (UNIVERSAL at `q = 3` and on `β < 1`) | same |
| NC-D2 | INCONCLUSIVE | INCONCLUSIVE |
| NC-B-gen, NC-C-gen | NO-LIMIT (K-SC, K-FRZ) | NO-LIMIT |
| NC-Z | NOT-UNIVERSAL at every `q` (K-RST); NO-LIMIT at `q ≥ 3` (K-MUL) | same |

## 4. Order of limits and Q-AGE

O2 gives no selection (K-ZERO). **Q-AGE** for NC-A with `ν_ε = (1 − ε)δ₀ + εν̃`, started from the
`F`-invariant laws `½Haar + ½δ₀` and K-stag at `(2, 1, 3)` [P-here]:
- **Exact recursion.** For an `F`-invariant start `μ̂(Mw) = μ̂(w)`, so
  `μ̂_t(w) = μ̂_0(w) Π_{k=0}^{t−1} Π_j ν̂_ε(c_{k,j})`, with `c_k = (M^k w)_1`.
- **Lower bound on the approach time.** Since `|ν̂_ε(c)| ≥ 1 − 2ε` and `n_k := |supp c_k|` grows at most like
  `C(k + r)^d` (light cone), the time to reach accuracy `δ` on `χ_w` (with `μ̂_0(w) ≠ 0`) is at least
  `c · (ε^{−1} log(1/δ))^{1/(d+1)}`.
- **Upper bound.** Since `|ν̂_ε(c)| ≤ 1 − ε(1 − ρ_{ν̃})` for `c ≠ 0`, Lemma A gives at most `C log(1/δ)/ε`.

Which bound is sharp depends on the growth of `Σ_{k<t} n_k`, which is not decided. `M` has no periodic orbits
on nonzero labels, because `αs` is not constant, but that does not bound `n_k` from below. **Label: INCONCLUSIVE,
with these bounds.** Product starts (H-PH) are CONDITIONAL-ON-DIFFUSIVITY and are not argued.

## 5. Q-T (plan §5)

- T1 and T3 pass for H-P4: no target is its criterion, and it is not "the law under which records occur".
- T2, by free choice:
  - FC-2 (`ν`) and FC-3 (slice) pass (K-QN1).
  - FC-4: the verdict differs between i.i.d. and general spatial dependence (K-SC). Under E-int the §1
    derivation (E-int-S) fixes boundary-localized noise, but it is a [P-here] derivation, not a record on
    `main`. **Fails** under both readings.
  - FC-5: the verdict differs between fresh and frozen noise (K-FRZ).
    - Under E-int on finite carriers, the record (BSM-1's finite-carrier failure of H-IND) fixes the value
      to non-fresh, where no selection is established.
    - Under E-int on S-inf, no record fixes it; freshness depends on the complement's law (§1). **Fails.**
    - Under E-ext, no record fixes it. **Fails.**
  - FC-1: the verdict differs between NC-A and NC-Z.
    - Under E-int, A5 (ledger (vii), on `main`) with the rule's coupling gives "additive", but that coupling
      form is the [P-here] derivation of §1, not a record on `main`; it is treated like FC-4.
    - Under E-ext, FC-1 is free. **Fails** under both readings.

**Q-T = T-FAIL**: under E-int on finite carriers, T-FAIL(FC-1, FC-4), with FC-5 fixed by record to a
non-selecting value; under E-int on S-inf, T-FAIL(FC-1, FC-4, FC-5); under E-ext, T-FAIL(FC-1, FC-4, FC-5).
This matches §4.5's disclosure.

## 6. Typicality and records (Q-REC), and Q-ED

- **Q-REC-1** [P-main]. Under Haar, records are null: O-ACC2 S1⇐ and T1.
- **Q-REC-2: DISJOINT-EPOCHS** [P-here].
  - (a) A window at tick `t` depends on finitely many noise variables `N(t, W)`. So the total-variation
    distance between its laws at `ε` and at 0 is at most `1 − (1 − P(ξ₀ ≠ 0))^{N(t,W)} → 0`. Finite-horizon
    properties stated by strict inequalities therefore persist for small `ε`.
  - (b) By Corollary C, for every start and every window, the window law approaches the uniform law within
    `q^{2|W|} ρ_ε^{⌊t/2⌋}`. So window mutual information, and with it any previous-slice record signal of
    fixed strength `γ` (VR-stat needs dependent slices, O-ACC2 S1⇐ and S1⇒), vanishes for
    `t ≳ C log(q^{2|W|}/γ)/(1 − ρ_ε)`, which is of order `log/ε`.
  - (c) Lower bound. The window at tick `t` depends on at most `C(t + r)^{d+1}` noise variables (light cone),
    so by (a) an `ε = 0` record property of strength `γ` that holds up to tick `t` survives at `ε > 0` while
    `C(t + r)^{d+1} P(ξ₀ ≠ 0) ≲ γ`, that is, for `t ≲ c (γ/ε)^{1/(d+1)}`. The record time scale therefore lies
    between order `ε^{−1/(d+1)}` (if the `ε = 0` record lasts that long) and order `log/ε`.
  - Record-bearing structure and the H-P4 law therefore never hold at one epoch.
  - CONFLICT was checked first and does not fire.
    - Its first clause needs the observed epoch's persistent arrow as data in OI variables. That needs an
      identification of the observed coarse-grained entropy with the substratum's entropy density, which is
      not on `main` (recorded as needed, not adopted).
    - Its second clause concerns record criteria destroyed at every `ε > 0`. It does not fire for any record
      criterion stated by strict inequalities on finite windows at finite horizon. Whether RECFORM's criteria
      are all of this form is a statement about records off `main`, so the label is stated for that class of
      criteria.
  - Answer to the plan's question: G-6 can hold at the observed epoch only if that epoch carries no persistent
    deficit of the substratum density. With the identification premise above, the persistence of the observed
    arrow would put the observed epoch outside H-P4's regime.
- **Q-REC-3: ONE-LAW-PLUS-CONDITION (two-sided); with a named input (forward-only)** [P-here].
  - **Proposition R (time-reversal symmetry of the stationary P4 process).** Consider NC-A in stationarity
    under Haar.
    - `(X_t, ξ_t)` has law Haar ⊗ `ν^{⊗}`. The shear `(x, ξ) ↦ (Fx + (ξ, 0), ξ)` preserves it, so `ξ_t` is
      independent of `X_{t+1}`. By the Markov property, `ξ_t` is independent of the whole future.
    - Set `Y_t = R X_{−t}` with `R(u, v) = (v, u)`. From `RF^{−1}R = F` and `F(0, ξ) = (−ξ, 0)`:
      `Y_{t+1} = RF^{−1}(X_{−t} − (ξ_{−t−1}, 0)) = F(Y_t − (0, ξ_{−t−1})) = FY_t + (ξ_{−t−1}, 0)`.
    - The noise `ξ_{−t−1}` is independent of `(Y_s)_{s≤t}`, and `Y_0` is Haar.
    - So `(Y_t)` has exactly the law of the forward process: the stationary noisy process is invariant in law
      under time reversal composed with `R`.
  - **Two-sided reading.** Conditioning the stationary process on a one-site macrostate event in a box at tick
    0 gives the local law H-PH(2, `p`) at tick 0 (K-SF1, as §4.5 disclosed). By Proposition R and the Markov
    property, the law relaxes toward Haar identically toward the future and the past. This is the fluctuation
    reading: one law plus a conditioning event.
  - **Forward-only reading.** A deficit that decays only toward the future requires a time-oriented boundary
    condition at the initial tick, the past-hypothesis input of `papers/Substratum.md:58`. ONE-LAW-PLUS-CONDITION
    holds only with that input counted.
  - TWO-LAWS-NEEDED: no obstruction was found.
  - The reformulation relocates the posit to the selection of the conditioning event or boundary. It does not
    explain it.
- **Q-ED: INCONCLUSIVE; DECAYS on the subclass `δ(k_ε) < 1`** [P-here on O].
  - **Two-step form.** Two ticks give `X_{t+2} = GX_t + L(ξ_t, ξ_{t+1})`, with `G = F²`,
    `L(z_1, z_2) = (αSz_1 + z_2, z_1)` and `L^{−1}(n_1, n_2) = (n_2, n_1 − αSn_2)`. Both are local, so
    `X_{t+2} = L(L^{−1}GX_t + Z)` with `Z` i.i.d. `ν_ε` on every coordinate.
  - `F`, `L` and `L^{−1}` are sliding-block bijections with sliding-block inverses, so they preserve entropy
    density (E13 for `F`; [O] in general).
  - Window relative entropy to Haar contracts under the product channel by `η_KL(k_ν) ≤ δ(k_ν) =
    max_c TV(ν, ν(· − c))` [O: Dobrushin bound; tensorization of the strong data-processing constant].
  - Hence the deficit density satisfies `d(μ_{t+2}) ≤ δ(k_ν) d(μ_t)`: strict decay for every
    translation-invariant non-Haar law when `δ < 1`.
  - **Lifetime.** For `ν_ε = (1 − ε)δ₀ + εν̃` with `ν̃(c) + ν̃(−c) > 0` for all `c ≠ 0` (every non-degenerate
    `ν̃` at `q = 2, 3`), `1 − δ ≥ cε`. One tick lowers the deficit by at most `H(ν_ε) = O(ε log(1/ε))`. So the
    lifetime lies between `c_1/(ε log(1/ε))` and `c_2 log(·)/ε`.
  - **Open step:** families with `δ(k_ε) = 1`, which exist at `q ≥ 5` (shifted supports disjoint).
  - **Arrow.** By Proposition R the stationary process has no arrow. The decay is forward only for a
    non-stationary start, that is, given a boundary condition. The plan's attribution of the arrow to G-3 is
    corrected below (§10, NEW-1).

## 7. Predictions, rejection and the E-ext cost

| ID | Outcome |
|---|---|
| IP-1 (robustness) | Undecided over the core; decided on the subclasses of §3 |
| IP-2 | Postdiction holds: at `d = 3`, NC-A excludes `δ₀` (K-D3) and every invariant non-Haar law (uniqueness); the comparison with P2 over `Inv_⟨F⟩` (`m_H`, R1-INF Prop. 9 `*`) is context |
| IP-3 | Postdiction holds (K-TOR; BSM-1 Q-E (e1), cited) |
| IP-4 | Strictness and lifetime of order `1/ε` up to logarithms, decided only on `δ < 1`; candidate empirical consequence identified (an arrow persisting over the cosmic age bounds `ε` per tick), not confronted. With Proposition R, the arrow is the boundary condition's, not the noise's |
| IP-5 | **Decided favourably at model level for NC-A**: stationary records are null, and record-bearing structure lasts at most of order `log/ε` ticks, and at least of order `ε^{−1/(d+1)}` when the `ε = 0` record lasts that long (§6, Q-REC-2 (b), (c)) |

**Rejection criteria.**
- RC-1 does not fire (K-QN1 passes).
- RC-2: no admissible core witness. B2 is a fixed-noise, non-sparse law.
- RC-3: **fires** (G-2, G-3 and G-5 CONTESTED).
- RC-4: does not fire.
- RC-5: nothing flagged.
- No variant V-1 to V-7 was used.

**Cost under E-ext** [P-here].
- Per-tick external noise makes the evolution a random composition, so ledger (xvi) is retracted under E-ext.
- For NC-A and NC-D1, each step can be realized as a bijection: a translation after `F`, or a permutation
  after `F`. Doubly stochastic kernels are exactly the mixtures of permutations [O: Birkhoff], though the
  decomposition is not unique. So per-tick bijectivity and permutation unitarity survive for a choice of
  realization.
- For NC-D2 and NC-Z, no step need be a bijection, and both are lost.
- The finite-carrier recurrence step, which iterates one map, does not survive the random composition, and the
  falsifiability statement's "deterministic bijection" does not hold for the substratum alone.
- The readback lemmas are unchanged as lemmas. Their hypothesis (C2) meets the freshness tension of §1.

## 8. Decision-rule application

- Line 1: no control failed.
- Line 2: no core class has a RC-2 witness.
- Lines 3–5 need every core class UNIVERSAL: not met.
- Line 6 needs some core class other than NC-A and NC-A′ UNIVERSAL as a class: not met, since only subclasses
  are decided.
- **Line 7 fires: INCONCLUSIVE**, with the open steps of §0.

## 9. Skepticism pass on favourable branches (§A.31)

- **UNIVERSAL subclasses.** Every proof here uses additivity or doubly stochastic structure together with
  Fourier damping along `M`-orbits: one source again, the carrier's group structure (BSM-1 §9). At `q = 3`
  universality rests on `S_3` being affine, a small-alphabet fact.
- **SUPPORTED for G-4.** It comes only from E-int-S, which is conditional on A5 (no physical support) and is
  the very candidate that makes G-2 periphery. Its G-1 and G-5 cells additionally need H-cmp, a
  non-degenerate complement law, which is the unselected law itself, and its G-3 value depends on that law
  (§1). None of this supports H-P4's
  selecting features.
- **IP-5 favourable.** Its content is Corollary C applied to non-stationary starts plus O-ACC2 S1. It is close
  to a restatement of Q-N1 (ELABORATING), and it says records are transient, not that any form.
- **ONE-LAW-PLUS-CONDITION.** A relocation. The two-sided reading predicts a deficit rising toward the past
  from the conditioning tick, the Boltzmann-fluctuation problem. The forward-only reading imports the
  past-hypothesis input.
- **DECAYS (subclass).** The forward direction is the boundary condition's (Proposition R). The noise supplies
  only the rate.
- **DISJOINT-EPOCHS.** H-P4 does not describe the epoch where records could exist; compatibility by separation
  is not support for H-P4 there.

## 10. Productivity test and findings (§A.31)

The unit is a **gem**. It yields facts strictly stronger than BSM-1's Q-N1, Q-N2 and T-INCONCLUSIVE, and it
both constrains H-P4 (T-FAIL settled; decided subclasses; NO-LIMIT controls) and exposes hidden assumptions.
- **NEW-1 (assumption-watch; new to the corpus).** The stationary P4 process is time-reversal invariant up to
  `R` (Proposition R). Reversibility up to an involution of a stationary chain whose rule has a time-reversal
  symmetry is a standard fact; what is new for the corpus is its consequence here.
  Freshness holds toward the future as well as the past in stationarity, so the noise does not supply an arrow.
  Every arrow in the H-P4 picture comes from a non-stationary boundary condition, as for the closed rule
  (`papers/Substratum.md:58`). This corrects the plan's attribution of the arrow to G-3. It bears on H-PH, on
  posit (xiv)'s cross-thread marker (G5), and on any proposal that noise explains the thermodynamic arrow.
- **NEW-2.** Noise supported on a proper closed translation-invariant subgroup leaves the Haar measure of
  `H × H` stationary (B1). Mixing does not exclude this at `d ≥ 2` (B2, Ledrappier type), and it is impossible
  at `d = 1`. Universality of P4 therefore turns on the noise satisfying no linear constraint, a property no
  listed motivation supplies.
- **ELABORATING.** The substratum's own complement supplies only boundary-localized additive noise, whose
  freshness depends on the complement's law (can be fresh under a Haar complement on S-inf, shown for a
  half-space; not fresh on finite
  carriers, BSM-1) (§1, M3), so it cannot supply H-P4's bulk noise.
- **POSITIVE.**
  - NC-D1 is UNIVERSAL at `q = 3`, and on `β < 1` at every `q` (Lemma D).
  - Fresh-value Markov noise is UNIVERSAL (C1).
  - Doubly stochastic noise is exactly random bijective noise, so per-realization reversibility survives for
    NC-A and NC-D1.
- **Recorded, not scored** (the motivation list is frozen): a reversibility-type motivation ("perturbations
  are random bijections", in the spirit of ledger (iii)/REV) would select doubly stochastic kernels (Birkhoff),
  excluding NC-Z and NC-D2 by a reason that does not mention Haar. It does not address G-2 or G-3. It is a
  candidate for a later unit, not adopted.
- **Fixed point.** Three further passes over §3–§6 (orbit growth, `q ≥ 5` permutations, value-correlated
  Markov noise) yielded no new NEW finding.

## 11. Invariants and checkpoints (plan §14)

| Invariant | Status |
|---|---|
| Plan accepted before argument | Held: execution follows acceptance at `0680073b` and the authorization record |
| PM scored before §4 arguments | **Not met; the deviation stands.** The report was committed in one commit (`c670a0f7`), so commit order cannot evidence that §1 preceded the mathematics. §1 precedes it in the text, and no score was changed after a mathematical outcome. The revision of §1's G-1 and G-5 cells answers review R3 |
| Controls before verdict; verdict from §9 | Held (§2, §8) |
| No computation, enumeration, Lean; no out-of-directory change | Held |
| No premise adopted; H-P4 provisional | Held |
| Diffusivity not entered | Held; product starts CONDITIONAL-ON-DIFFUSIVITY |
| No assumption added to recover or exclude Haar | Held. Premises used: the plan's objects; [O] statements listed in §12. Premises needed and not adopted: H-cmp (§1, a non-degenerate complement law); the identification of observed coarse-grained entropy with substratum entropy density (Q-REC-2); the time-oriented boundary condition (Q-REC-3, forward-only) |
| Q-C not addressed | Held |
| No target-citing motivation | Held (K-TGT, K-HCH, K-RDY2) |
| Rule and classes not widened | Held. The reversibility motivation of §10 is recorded, not scored |
| Off-`main` support | §12 |
| Size | About 11 pages |

## 12. Off-`main` references (§A.42 item 8) and external inputs

| Reference | Claim | Classification |
|---|---|---|
| RECFORM-2 at `6796a9c3` | SF-1 | Re-derived (K-SF1); provenance only |
| RECFORM-1 at `9ee5726e` and RECFORM-2 record criteria | CONFLICT clause 2 | Gap avoided by narrowing: the label is stated for criteria given by strict finite-window inequalities |
| #914 c.7282165377 (P8⁺) | CONDITIONAL-ON-DIFFUSIVITY labels | Provenance |
| #1059 c.7282171743 | Authorization | Provenance of authority |
| BSM-1, O-ACC2, NR-1, cenv-screen, R1-INF, `papers/Main.md`, `papers/Substratum.md`, kernel declarations | Controls and cited cells | Support on `main` (R1-INF context only, `*`) |
| [O] | Fourier uniqueness and Pontryagin duality on compact abelian groups; continuous sections for profinite groups; Birkhoff–von Neumann; Dobrushin bound and tensorization of the strong data-processing constant; entropy density preserved by bijective sliding-block codes | Standard statements, used as named; none read for this unit |

## 13. What this report does not establish

- That any law is physical, or that H-P4 is adopted. Every Haar selection here is H-P, conditional on H-P4 and
  on the subclass's hypotheses.
- That no physical motivation exists outside the frozen list.
- Universality on any full core class other than NC-A and NC-A′, or impossibility of it.
- That a record forms or that none forms.
- An explanation of the low-entropy boundary condition.
- Anything about the Born exponent, mechanism (b), diffusivity of `F` or A3's identity.
- A change to (xvi), A5, posit (iv) or any Main result. The E-ext cost is stated, not incurred.
- Any manuscript change.

## 14. Stop

Every component is decided or INCONCLUSIVE with its step named. No step needed a new physical premise or a
computation; three premises found needed are recorded, not adopted. The report is within the size limit.
