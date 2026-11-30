# A5-PHYS (#1049): is there an independent physical reason for linearity of the substratum update? Report, r0

**Standing: WIP / UNVERIFIED. Model-written paper derivation awaiting independent non-author result review.** Source reading and hand algebra; one disclosed search computation (§2.3 and §14), whose only use is a table that can be checked by inspection. No Lean build; no manuscript, premise or registry change. Nothing is adopted. A5 remains a posit (Main:738 (vii)).

- **Plan.** PLAN.md and EVIDENCE.md revision r3.3 in this directory (PLAN sha256 `ccf2fb6840c4c056f0a4f27fffb0dba1d978d1fc9c2c8342da16ae176e4fc525`, EVIDENCE sha256 `b92497419f29578333c0bff1a63a77be9e2f584b4af909f81d43d3e392796c31`). r3.3 is a minimal diff on r3.2 at `952d5ef1`. Sources are cited at `main` `c5f36e50`; `Main:n`, `SM:n`, `Sub:n` are lines there.
- **Authorization.** Owner `amaybaum`: execution approved under the plan after the amendment implementing the Q-O9 ruling (#1049 comment 7282173659) and the rulings of 2026-11-30T15:02:41Z (#1049 comment 7282352470), as relayed: "Proceed with the independent re-review and begin execution once accepted." Owner: "The objective is to identify the physically justified dynamics, not to defend A5."
- **Labels.** [K] kernel on `main`; [P] manuscript at the base; [P-main] research record on `main` at its stated standing; [W, EC] as UNIV-1 labels its results; [P-here] argued here, unreviewed; [O] external, cited from memory and to be checked before use.

**Goal link (§A.47).** #1049 (Foundational), as in PLAN: whether a physical premise forces linearity of the substratum update, forces only a weaker property, or forces nothing; and whether a weaker or alternative assumption is preferable by PLAN §5.

## 0. Outcome

- **First match: D1, INCONCLUSIVE** (PLAN §6), between outcome 2 (strongest resolution of the open nodes) and outcome 3 (weakest). D2 (outcome 1) fails under every resolution.
- **No independent physical justification of fundamental linearity was identified.** Every reading that forces `LIN_*` does so only through a clause naming a group operation or a distinguished state, and is flagged `TARGET-CITING` (§2). The strongest unflagged forced property is `AFF_*` (PM1(1b-ii), PM5(5b)).
- **A5's own route to M-8 fails under the preregistered bridge rule at d = 3.**
  - Under W0's declared extension (the integer lift), every member of the corpus's form α Σ_{j∼i} x_j − x(t−1) (SM:224, Sub:159), the maintained branch included, has an exponentially unstable real lift at d ≥ 2.
  - It therefore does not reproduce isotropic propagation (§5.1) [P-here]. These members are rejected.
  - The class is not EXCLUDED: multi-component members with integer matrix couplings are undecided (node N-a).
- **The one rule on record that reproduces M-8 under the bridge rule is nonlinear.**
  - The rounded rule R_q (SM:294), about the mid-alphabet background, has as its leading-order lift the d = 3 wave equation with α = 1/3 and speed 1/√3 (§5.4) [P-here].
  - Its provenance as a rounding of the linear rule raises the mirror flag MS3 (§7), so it does not count for D3. The same provenance concern applies to A5 itself.
- **Kinds of linearity.**
  - Fundamental: not supported.
  - Effective (O-law): holds for every candidate (M-1).
  - Approximate (O-lift): the kind the observations support (F1–F4), and the only kind any candidate on record delivers at d = 3 under the bridge rule (§9).
- **Productivity:** gem (PLAN §10 route (1)). Correctness bands unchanged (§A.23).

## 1. Controls (run first; all green)

| Control | Known answer | Result | Support |
|---|---|---|---|
| K1 | S1 satisfies PM1(1a), PM2(2a), (2c), PM3(3a); S1 ∈ `AFF_V` \ `LIN_*^site` | S1 is affine (base-point independent), reversible, time-symmetric, and the iterate of one map. It has no fixed point (SM:240), while every relabelling of an additive map fixes the image of 0: green | [P]; [P-here] |
| K2 | Q reversible and in `G` \ `AFF_*` at q = 2^16 | second-order form ([K] `a2_every_substratum`); UNIV-1 Prop. 1.4: green at its layer | [K]; [W, EC A4] |
| K3 | `hexSubstratum` not `LIN_V` | [K] `hexSubstratum_not_A5`: green. It witnesses nothing about `AFF_V` or `AFF_*` | [K] |
| K4 | permutation operators are linear and unitary | Main:272 (any bijection): green | [P] |
| K5 | the linear wave rule satisfies every reading | PM1(1b-i)–(1b-iii) and (1c-i)–(1c-iii) with ★ = + and vacuum 0; PM2, PM4 by bijectivity; PM5(5b) because its permutation unitary is Clifford (§2.4); PM6 trivially: green | [K] `waveSubstratum_A5`; [P-here] |
| K6 | a relabelling of φ is the same dynamics; φ′ ∈ `LIN_*` with witness τ | Run at q = 3: the pair alphabet has 9 elements and \|AGL(2, 3)\| = 432 < 9!, so a non-affine τ exists. φ′ = τ^Λ φ (τ^Λ)⁻¹ is conjugate to φ and additive in τ-coordinates by construction: green. At q = 2 the control is vacuous: \|AGL(2, 2)\| = 24 = 4!, so every bijection of the pair alphabet onto (ℤ/2)² is affine | [P-here] |
| K7 | target-citing check | run per reading (§2) | — |
| K8 | reproduce PM1(1a) → `AFF_V`; PM2(2a) → `NOTHING` at q = 2^16; PM2(2c) → `NOTHING`; PM3(3a) → `NOTHING` | A5-LA C1, N2; K2; A5-LA N5 (y(t) = x(−t) satisfies the same second-order rule for every F); Main:738 (xvi): green | [P]; [P-main] |

D0 does not fire.

## 2. Physical motivations (PLAN §3)

### 2.1 Verdict table

Second-order-class verdicts are conditional on (xiii). Support levels are mathematical / physical / empirical, by the written tests of PLAN §3.2.

| Reading | Second-order class | First-order class | Flags | Support (math / phys / emp) |
|---|---|---|---|---|
| PM1(1a) base-point independence in V | `FORCES AFF_V` [P] | not defined without a group | `REPRESENTATIONAL` (K6: the verdict uses V's subtraction) | productive / none (warrant open, Sub:100) / compatible |
| PM1(1b-i) site-wise quasigroup homomorphism | `UNDETERMINED` (N-1b): at most `G`; at least `LIN_*`, and all of `AFF_*` at odd pair order (§2.2) | `NOTHING` relative to `AFF_*`: witness §2.3 | none | consistent / none / compatible |
| PM1(1b-ii) plus mediality | `FORCES AFF_*`; equal to `AFF_*` at odd pair order (§2.2) | `FORCES AFF_*` | none | consistent / none (no source states the interchange law independently of linearity) / compatible |
| PM1(1b-iii) plus associativity | `FORCES OTHER(GRP_*)`: φ is an automorphism of G^Λ for a finite group G; `GRP_* ⊇ LIN_*`, equal when G is abelian | same | `TARGET-CITING` (K7(i): an associative quasigroup is a group operation on states; without it the verdict falls to (1b-i), which admits S1) | consistent / none / compatible |
| PM1(1c-i) loop with vacuum | at most `G` (N-1c) | `NOTHING` relative to `AFF_*`: the §2.3 witness is a loop | `TARGET-CITING` (distinguished state) | consistent / none / compatible |
| PM1(1c-ii) medial loop | `FORCES LIN_*` (a medial loop is an abelian group) | `FORCES LIN_*` | `TARGET-CITING` (K7(i): without the vacuum the verdict is (1b-ii)'s `AFF_*`; the vacuum is a fixed point, A5-LA N6, LINAFF RC) | consistent / none / compatible |
| PM1(1c-iii) loop, associative | `FORCES OTHER(GRP_*)` | same | `TARGET-CITING` | consistent / none / compatible |
| PM2(2a) bijectivity, second-order form | `NOTHING` at q = 2^16 (K2) and at every odd q ≥ 3 (§2.5) [P-here]; even q ≠ 2^16 `UNDETERMINED` | — | none | productive / independently motivated (information conservation, Main:738 (iii)) / compatible |
| PM2(2c) time reversal | `NOTHING` | — | none | productive / independently motivated / compatible |
| PM3(3a) composition in time | `NOTHING` | `NOTHING` | none | productive / independently motivated (time-translation invariance) / compatible |
| PM3(3b), (3c); PM8 | `STATE-ONLY` (effective linearity at O-law, automatic) | same | none | — / independently motivated [O] / QNL compatible |
| PM4(4a) locality, homogeneity, invertibility | as PM2(2a) | `NOTHING` relative to `AFF_*`: witness §2.3 [P-here] | none | productive / independently motivated / compatible |
| PM5(5a) | `NOTHING` | `NOTHING` | none | — |
| PM5(5b) Clifford quantization | `FORCES AFF_V` for the Weyl system over V; `AFF_*` over a relabelled Weyl system (§2.4) | `FORCES AFF_*` (Weyl system on the cell) | `REPRESENTATIONAL` for the V version; K7(ii): Clifford (Gaussian, free) dynamics is linearity restated | consistent / none / compatible at O-rule only because no bridge is stated; F2–F4 show interacting observed fields |
| PM6(6a) leading-order linearization at the lift | `STATE-ONLY` (approximate linearity at O-lift) | same | none | consistent / plausible mechanism / distinctive consequence observed at O-lift: departures from linear response at high field strength or energy (F2, F4; from memory), which exact linearity at the lift would forbid |
| PM6(6b) small amplitude on ℤ/q | `NOTHING`. ℤ/q has no order compatible with addition [O], so any small parameter is a declared choice (H-bridge) | — | `REPRESENTATIONAL` | — |

No reading reaches `FORCES LIN_V` or `FORCES LIN_*` without a flag. D2 fails.

### 2.2 PM1(1b) on the second-order class [P-here]

- **Lower bound.**
  - If φ ∈ `LIN_*` (witness τ, group H), ★ = + on H satisfies (★1)–(★4) and is medial and associative.
  - If φ ∈ `AFF_*` with \|H\| odd, x ★ y = 2x − y is a medial quasigroup (2 is invertible), and φ(2x − y) = 2φ(x) − φ(y) for φ = L + e.
  - So at odd pair-alphabet order (odd q) every `AFF_*` rule satisfies (1b-ii), S1 included (q = 5).
- **Upper bound for (1b-ii).**
  - By Toyoda's theorem [O], a medial quasigroup is x ★ y = αx + βy + c over an abelian group H.
  - With a ★ b = 0, x + y = (x/b) ★ (a\y), because (x/b) ★ (a\y) = x + y − (a ★ b).
  - A homomorphism φ therefore satisfies φ(x + y) = φ(x) + φ(y) − φ(0), so φ − φ(0) is additive.
  - The site-wise structure on (pair alphabet)^Λ is medial with Toyoda group H^Λ, with the same τ at every site. Hence (1b-ii) ⊆ `AFF_*`.
- **(1b-iii).** A finite associative quasigroup is a group [O]. A bijective homomorphism of G^Λ fixes the identity and is a group automorphism. For abelian G this is `LIN_*`.
- **(1b-i).** No upper bound below `G` was found on the second-order class (node N-1b). Every resolution of N-1b lies below `FORCES LIN_*`, so N-1b does not affect the first match.

### 2.3 First-order witness for PM1(1b-i), (1c-i) and PM4(4a) [P-here]

The table below is a loop of order 5 with identity 0. Its automorphism is α = (2 3 4), i.e. 0 ↦ 0, 1 ↦ 1, 2 ↦ 3, 3 ↦ 4, 4 ↦ 2. It was found by a search computation (§14, disclosed cross-check). The reader can check by inspection that rows and columns are permutations, and that α(x ★ y) = α(x) ★ α(y) for all 25 pairs.

| ★ | 0 | 1 | 2 | 3 | 4 |
|---|---|---|---|---|---|
| 0 | 0 | 1 | 2 | 3 | 4 |
| 1 | 1 | 0 | 3 | 4 | 2 |
| 2 | 2 | 3 | 4 | 0 | 1 |
| 3 | 3 | 4 | 1 | 2 | 0 |
| 4 | 4 | 2 | 0 | 1 | 3 |

On a ring, φ(x)_i = α(x_{i+1}) is local, translation-commuting and invertible, and it is a site-wise ★-homomorphism.

It is not in `AFF_*`:
- The only abelian group of order 5 is ℤ/5. Suppose τ conjugated φ to an affine map L y + e.
- Changing one input site by δ then changes one output site by an amount independent of the other values. So β = τατ⁻¹ would satisfy "β(u + δ) − β(u) is independent of u", i.e. β ∈ AGL(1, 5).
- Non-identity elements of AGL(1, 5) are 5-cycles or fix exactly one point, while β fixes two.

The search found no quasigroup of order 5 with a transposition automorphism, which is why a 3-cycle is used. The witness is non-interacting (each output reads one input). It closes the "first-order `G` \ `AFF_*`" rung of PLAN §2 as a separation, not as a physical model.

### 2.4 PM5(5b) [P-here]

- For a bijection φ of V^n and the Weyl system over V, U_φ X(a) U_φ† = Σ_y |φ(y + a)⟩⟨φ(y)|, a permutation matrix.
- If U_φ is Clifford, this equals a phase times X(b) Z(c). A permutation matrix with 0/1 entries forces c = 0 and phase 1, so φ(y + a) = φ(y) + b(a) for all y: φ is affine.
- If φ is affine, U_φ maps X(a) to X(L a) and Z(c) to a phase times Z(L^{−T} c), so it is Clifford.
- Hence (5b) ⟺ `AFF_V` for the Weyl system over V, and `AFF_*` over a relabelled Weyl system. Clifford (Gaussian) dynamics is the free, affine case by definition, which K7(ii) records as the target restated.

### 2.5 PM2(2a) at odd q [P-here]

- **Construction.** Take a two-site ring, so both neighbours of a site are the other site. Let F_1(v) = h(v_2) and F_2(v) = h(v_1), with h = 2g, g(0) = 1, g(1) = 0, g(u) = 0 otherwise, and q odd ≥ 3.
- **Fixed points.** Fixed points of φ(u, v) = (v, F(v) − u) are (v, v) with F(v) = 2v, i.e. v_1 = g(g(v_1)) and v_2 = g(v_1). There are exactly two.
- **Why it is not affine.** An affine bijection of a finite abelian group of order q⁴ has either no fixed point or a coset of a subgroup, whose size divides q⁴, which is odd. Conjugation by site-wise bijections, site-dependent or not, preserves the count.
- **Conclusion.** φ is reversible and not in `AFF_*`, nor in its site-dependent version. The lattice is degenerate (N = 2, d = 1); the witness serves the separation only.

## 3. Observation anchors (Q-OBS)

| Anchor | Kind of linearity | Finding |
|---|---|---|
| T1, T4, T5 | fundamental | tension with `LIN_V` (T1, T4, T5) and `AFF_V` (T1, T4), under POSIT-MIN's hypotheses. These are not contradictions: each uses an open posit or interface reading [P-main] |
| F1 | approximate, O-lift | supports approximate linearity; does not bear on O-rule (no bridge, SM:232) |
| F2–F4 | O-lift | exclude exact effective linearity of the observed interacting fields; compatible with approximate linearity. In standard physics F2 arises through coupling to charged matter, not through nonlinearity of the free field [O] |
| QNL | effective, O-law | automatic for every bijection |
| MC | none | M-11 gate (§5.2) |

No anchor forces A5's content through a stated bridge, so §5(a1) holds for every weakening.

## 4. Declared extensions (fixed before each candidate's test)

| Candidate | Extension F̃ (one formula per class) | Background | Small parameter |
|---|---|---|---|
| W0 | integer lift: coefficients replaced by representatives in {0, …, q − 1} (plan) | any (the lift is linear) | inverse wavelength |
| W1f, W1 | the same integer lift of the linear part, with the representative of b | as W0 | as W0 |
| W4, W3, X1 | state lift x̃ ↦ rep(φ(x̃ mod q)), rep into {0, …, q − 1}, applying each member's own rule | uniform state c = ⌊q/2⌋ in both slices | ε = 1/A for deviations of amplitude A about the background, and inverse wavelength |

**Disclosure.**
- The mid-alphabet background was chosen knowing UNIV-1's marker AW-UNIV-1: Q's vacuum at 0 is explosive, and its mid-alphabet background is exactly RZ.
- W1f and W1 were declared with W0's formula while W0's result was already known.
- Both extensions reduce to the rule mod q on the declared representatives. Neither is the wave form or a linear update at the lift (h3).

## 5. Candidates through (h1)–(h3) (PLAN §4, §5)

### 5.1 M-8 for the linear part (W0, W1f, W1) [P-here]

- **The instability.**
  - The integer lift of x(t+1) = a Σ_{j∼i} x_j(t) − x(t−1) has Fourier modes with λ + λ⁻¹ = 2a Σ_{j=1}^{d} cos k_j.
  - Real-lift stability for all k requires 2d\|a\| ≤ 2.
  - For d = 3 and integer a ≠ 0, at k = 0 λ + λ⁻¹ = 6a, so \|λ\| ≥ 3 + 2√2 when \|a\| = 1: exponential growth at the longest wavelengths.
  - a = 0 gives x(t+1) = −x(t−1), with no propagation.
- **Why it applies to every scalar-coupled member.**
  - Every α ∈ ℤ/q has an integer representative, nonzero when α ≠ 0 (α ≡ 3⁻¹ mod 2^16 is 43691).
  - An offset b does not change the linear part.
- **Verdict.** For every scalar-coupled member at d ≥ 2, the declared lift does not reproduce M-8. This covers coupling α·I on any carrier: the form of SM:224 and Sub:159, and the maintained branch M = μI₆. These members are rejected under (h2). The state-lift extension of §4 does not change this: at coefficient 43691 the deviation dynamics wraps mod q.

The corpus places α = 1/d at the observer level and records the bridge as unproved (SM:232). This finding sharpens that record: under the preregistered bridge rule the linear substratum rule does not supply α = 1/d. Positing α = 1/d at the lift is an import barred by (h3).

**Not decided (node N-a).** Whether a linear member with K > 1 components and integer matrix couplings has a stable isotropic massless mode at d = 3. Eigenvalues of integer matrices are algebraic integers, which rules out a scalar 1/3 but not effective isotropy from mixing. Hence W0, W1f and W1 are not EXCLUDED as classes.

### 5.2 M-1, M-10, M-11 and W0's test

- **M-1** holds for every candidate by citation (Main §2.3, §3.4; [K] identifiers).
- **M-10.**
  - The corpus route (Sub:163, SM Theorem 5) runs on the six-link carrier under H-link, H-cust, the charged action and A6.
  - For W0, its maintained member is already rejected at M-8.
  - For surviving members (N-a) and for every other candidate, no derivation of su(3) ⊕ su(2) ⊕ u(1) is on record (node N-c).
  - Whether any of W0's hypotheses is equivalent to the observed algebra (W0/M-10) was not decided; it does not affect the first match.
- **M-11.**
  - W0's account (SM §6) is not contradicted: three fitted parameters reproduce three targets by construction, giving credit 0, plus one computed ambient value.
  - Every other candidate gives no account and passes trivially.
  - The credit does not enter D2–D4.
- **W0's test (PLAN §5).**
  - (b1): in tension with T1, T4 and T5, not contradicted.
  - (b2): M-8 is not reproduced by its scalar members (§5.1), and none of its recorded consequences (UNIV-1 Theorem L; NR-1 Theorem 3.3; Main:370; SM:294 invariants) is a prediction confirmed by a raw or direct observation. W0 fails (b2).
  - Consequently (b4) holds for every content-adding candidate.

### 5.3 W1f and W1

- **W1f.** Its translation (A5-LA B0.2) carries each member to a W0 member, so it inherits §5.1; N-a applies.
- **W1.** Same linear part, so N-a applies; W1/M-10 (singlet U(1), A5-LA D3, D16) is open.
- Neither is preferable at present, and neither is EXCLUDED.

### 5.4 W4, W3, X1: the rounded rule [P-here]

**Deviation dynamics.** Take R_q (SM:294): x(t+1) = ⌊(Σ_nn x(t) + 1)/3⌋ − x(t−1) mod q on representatives. Write x = c + y about c = q/2 (q even, as for Q).
- For \|y\| small against q, the deviation obeys exactly y(t+1) = ⌊(Σ_nn y(t) + 1)/3⌋ − y(t−1). This is UNIV-1 Lemma 2.1 [W, EC D1], one direction; the floor shifts by the integer 2c.
- Write ⌊(s + 1)/3⌋ = s/3 + r(s), with r ∈ {0, −1/3, +1/3} according to s mod 3, mean 0 over residues.

**Leading order.** With y = A η:

η(t+1) = (1/3) Σ_nn η(t) − η(t−1) + O(1/A).

- The leading-order rule has λ + λ⁻¹ = (2/3) Σ_j cos k_j ∈ [−2, 2]: stable, and massless at k = 0.
- Its dispersion is ω² = \|k\|²/3 + O(k⁴): isotropic propagation at speed 1/√3 at long wavelength, the speed Main:426 quotes for the isotropic lift.
- Over times short against A, the rounding term is a bounded perturbation.

**Status for M-8.** R_q reproduces M-8's observed content as approximate linearity. This holds under H-bridge, the declared extension and background, and the named hypothesis H-R ("the update is R_q"). H-R states neither the observed content nor "the linear members" (h3). R_q at q = 2^16 is not in `AFF_*` (UNIV-1 Prop. 1.4), so it is a member of both X1 and W4.

**Remaining nodes.**
- N-b: for W4 and X1 as classes, M-8 is not derivable for every member, and no class-wide obstruction is shown. Other members stay open: a non-affine rule, not constructed from the linear formula, reproducing M-8.
- N-c: R_q is scalar, and no six-link rounded rule is stated, so M-10 is open for it.
- N-d: no prediction beyond T4 (for X1) or beyond T1, T4, T5 (for W3) is derived.
- W3's lift posit is not credited (h3), so for M it reduces to W4.

### 5.5 Summary of candidate status

| Candidate | M-1 | M-8 | M-10 | M-11 | Status |
|---|---|---|---|---|---|
| W0 (`LIN_V`) | holds | scalar members rejected; N-a | N-c (maintained member rejected at M-8) | passes (credit 0) | not preferable; not EXCLUDED |
| W1f (`AFF_V^fix`) | holds | as W0 | N-c | passes | ADMISSIBLE-WITH-COSTS pending N-a, N-c |
| W1 (`AFF_V`) | holds | as W0 | N-c; W1/M-10 | passes | ADMISSIBLE-WITH-COSTS pending N-a, N-c |
| W4 (`G`) | holds | R_q under H-R (MS3 flag, §7); N-b | N-c | passes trivially | ADMISSIBLE-WITH-COSTS pending N-b, N-c |
| W3 (`LIFT`) | holds | as W4 | N-c | passes trivially | as W4, plus N-d |
| X1 (`G` \ `AFF_*`) | holds | as W4 | N-c | passes trivially | as W4, plus N-d |

## 6. Decision (PLAN §6, applied once)

- **Open nodes.**
  - N-a: integer-coupled multi-component linear members, at M-8.
  - N-b: non-affine rules not built from the linear formula, at M-8.
  - N-c: M-10 for any surviving member.
  - N-d: predictions for W3 and X1.
  - N-1b and N-1c (the PM1 upper bounds) do not affect the first match.
- **Strongest resolution.** N-a or N-b positive, with N-c positive (and N-d for X1 or W3), gives a candidate meeting §5 whose mirror pass need not raise a flag: D3, outcome 2.
- **Weakest resolution.** D2 fails (no unflagged `FORCES LIN_*`) and no candidate meets §5: D4, outcome 3.
- **Applying the rule.** D0: no. D2 fails under every resolution. The resolutions give different first matches, so the first match is **D1, INCONCLUSIVE**, naming N-a, N-b, N-c and N-d.

Reported in every outcome: PM verdicts and flags (§2.1); W0's test (§5.2); every candidate (§5.5); the kinds of linearity (§9); and that no independent physical justification of A5 was identified.

## 7. Skepticism passes (PLAN §8)

**Branches that would keep A5.** PM1(1b-iii) and (1c-ii) reach `FORCES LIN_*` at their strongest.
- MS1: both are relabelling-invariant (★ is existential on the dynamics' own alphabet).
- MS2: both import a group operation or a distinguished state (K7(i)).
- MS3: a superposition principle stated with an identity and associativity is linearity restated.
- MS4: (1c-ii) excludes S1 only through S1's missing fixed point, the relocation LINAFF recorded.
- MS5: the weaker readings (1b-i) and (1b-ii) give `AFF_*` or less, which is what is reported.

No branch survives to D2.

**Mirror pass on the M-8 success of R_q (§5.4).**
- MS1: the success depends on the ordered representatives (the declared extension). W0's integer lift carries the same dependence, so this is recorded and is not a flag peculiar to R_q.
- MS2: no group operation or zero is imported at the lift.
- MS3: R_q was introduced as a rounding of the linear wave rule (SM:294, way out (i)), so its leading-order wave form is inherited from the linear formula by construction. **Flag raised**; under D3 that member does not count.
  - The same provenance holds for A5: Sub:159 adopts A5 to select the wave equation. Had W0 reproduced M-8, MS3 would apply to it equally.
  - On the record, M-8's explanatory consequence is obtained only from rules constructed around the wave form.
- MS4, MS5: no further finding.

**Pressure test of §5.1 (unfavourable to A5).**
- The rejection uses only the declared integer lift, d = 3, and the integrality of representatives.
- The alternative state-lift extension gives the same verdict, and amplitude and background do not enter a linear lift.
- It does not cover multi-component integer couplings (N-a).
- It is a statement under the preregistered bridge rule, not about any bridge the corpus might later prove (SM:232).

## 8. Assumption-watch marker

**AW-A5PHYS-1.** Any statement that the substratum's linear rule "gives" the wave equation with α = 1/d at d = 3 passes through an observer-level normalization. No admissible real extension of a scalar-coupled linear ℤ/q rule supplies that normalization (§5.1). Citations of SM:224 or Sub:159 for observed propagation therefore carry SM:232 as a condition.

## 9. Kinds of linearity

- **Fundamental linearity:** not supported. No unflagged reading forces `LIN_*`, and the linear class's scalar members fail M-8 under the bridge rule at d = 3.
- **Fundamentally affine (W1), or linear up to a site-wise translation (W1f):** not supported; same as W0.
- **Effective linearity (O-law):** holds for every candidate (M-1; Main:272), and carries no information about O-rule.
- **Approximate linearity (O-lift):** supported by F1 and compatible with F2–F4. On the record it is delivered at d = 3 only by the nonlinear rounded rule, whose provenance is flagged.

## 10. Productivity and passes

- **Gem by route (1):** readings of PLAN §3.3 received O-rule verdicts with K6 and K7 run (§2).
- **NEW:**
  - the M-8 failure of scalar-coupled linear members under the bridge rule at d = 3 (§5.1), and the marker AW-A5PHYS-1;
  - the leading-order wave lift of R_q with speed 1/√3 (§5.4);
  - the first-order and odd-q separations (§2.3, §2.5).
- **ELABORATING:** (1b-ii) ⟺ `AFF_*` at odd order; (5b) ⟺ affine.
- **CONFIRMING:** §3.1's known verdicts.
- **Passes:**

  | Pass | Content | Finding |
  |---|---|---|
  | 1 | controls | — |
  | 2 | PM1 | — |
  | 3 | PM2, PM4, PM5, PM6 | — |
  | 4 | candidates | NEW |
  | 5 | mirror and pressure tests | — |
  | 6–8 | re-checks of the rule | no NEW |

  The stop rule is met.

## 11. Does not establish

- That A5 is false, or that it should be kept, restricted or dropped (an owner decision, §A.50 item 6; POSIT-MIN D1).
- That no linear rule reproduces M-8 (N-a), or that a nonlinear rule reproduces M-10 or M-11.
- That R_q, or any nonlinear rule, is the physical substratum.
- The SM:232 bridge; Q1, Q2; Q4b, Q4c; #1059's law selection; any result of P8, RECFORM-1 or RECFORM-2.

## 12. Verification status and remediation (§A.46 item 4)

| Claim class | Status | Missing | Accountable Issue | Resolves it |
|---|---|---|---|---|
| §2.2–§2.5, §5.1, §5.4 hand algebra | partially verified (author only) | independent result review; exact finite checks under separate authorization | #1049 | a recorded independent review |
| Toyoda's theorem, finite associative quasigroups, order facts on ℤ/q | [O], from memory | check against a source | #1049 | citation check |
| §2.3 table | checkable by inspection; found by computation | independent check | #1049 | review |
| Field anchors F1–F4, MC | [O], from memory | source check | #1049 | citation check |
| Decision D1 | follows by the fixed rule | as above | #1049 | as above |

## 13. Off-`main` references (§A.42 item 8)

As EVIDENCE §8. This report adds no support off `main`: PLAN and EVIDENCE r3.3 land in this directory with it, and plan reviews and the relayed owner comments are provenance.

## 14. Computation disclosure

One search was run as a cross-check to find the §2.3 witness: a backtracking search for Latin squares of orders 5–7 invariant under a given permutation. Its only use is the displayed table, which is verified by inspection. No other computation was run.
