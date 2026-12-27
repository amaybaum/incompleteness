# A5-PHYS (#1049): is there an independent physical reason for linearity of the substratum update? Report, revision 1.1

**Standing: WIP / UNVERIFIED. Model-written paper derivation awaiting independent non-author result review.** Source reading and hand algebra. One search computation was run in deviation from PLAN §11 (§14); its output is kept only as a table verified by inspection (§2.3). No Lean build; no manuscript, premise or registry change. Nothing is adopted. A5 remains a posit (Main:738 (vii)).

- **Plan.** PLAN.md and EVIDENCE.md revision r3.3 in this directory (PLAN sha256 `ccf2fb6840c4c056f0a4f27fffb0dba1d978d1fc9c2c8342da16ae176e4fc525`, EVIDENCE sha256 `b92497419f29578333c0bff1a63a77be9e2f584b4af909f81d43d3e392796c31`). r3.3 is a minimal diff on r3.2 at `952d5ef1`. Sources are cited at `main` `c5f36e50`; `Main:n`, `SM:n`, `Sub:n` are lines there.
- **Authorization.** Owner `amaybaum`: execution approved under the plan after the amendment implementing the Q-O9 ruling (#1049 comment 7282173659) and the rulings of 2026-11-30T15:02:41Z (#1049 comment 7282352470), as relayed: "Proceed with the independent re-review and begin execution once accepted." Owner: "The objective is to identify the physically justified dynamics, not to defend A5."
- **Labels.** [K] kernel on `main`; [P] manuscript at the base; [P-main] research record on `main` at its stated standing; [W, EC] as UNIV-1 labels its results; [P-here] argued here, unreviewed; [O] external, cited from memory and to be checked before use.

**Revision 1.** Answers the independent result review of r0 at `c36d498a` (REVISE, E1–E6 and a nit): §5.1 gives the M-8 argument for every admissible extension under a stated formalization (E1); the even-q case of PM1(1b) is scoped and D2's failure for those readings is attributed to their physical level (E2); the search computation is recorded as a deviation (E3); the §2.3 witness is placed in `LIN_*^site` (E4); §5.4 states its background conditions and is reclassified (E5); PM6's empirical level is corrected (E6); §7's MS3 sentence on A5 is softened. The first match is unchanged.

**Revision 1.1.** Applies the three nits of the delta check of revision 1 at `3185d86b`: the domain condition (L0) in §5.1, the case α ≡ q/2 in the "no L" clause, and a sentence in §7 on a smooth long-wavelength weakening of (L1) for the maintained α.

**Goal link (§A.47).** #1049 (Foundational), as in PLAN: whether a physical premise forces linearity of the substratum update, forces only a weaker property, or forces nothing; and whether a weaker or alternative assumption is preferable by PLAN §5.

## 0. Outcome

- **First match: D1, INCONCLUSIVE** (PLAN §6), between outcome 2 (strongest resolution of the open nodes) and outcome 3 (weakest). D2 (outcome 1) fails under every resolution.
- **No independent physical justification of fundamental linearity was identified.** Every reading shown to force `LIN_*` does so through a clause naming a group operation or a distinguished state, and is flagged `TARGET-CITING` (§2). On record, the strongest unflagged forced property is `AFF_*` (PM1(1b-ii) at odd q, PM5(5b)). At even q, including q = 2^16, (1b-i) and (1b-ii) may force up to `LIN_*` (node N-1b); D2 still fails for them, because their physical support level is none.
- **A5's own route to M-8 fails under the preregistered bridge rule at d = 3.**
  - Under H-bridge, for every admissible extension whose leading-order description at the uniform background is translation-invariant (formalization (L), §5.1), every scalar-coupled member of the corpus's form α Σ_{j∼i} x_j − x(t−1) (SM:224, Sub:159), affine offsets and the maintained branch included, has a leading-order lift within ε < 1/2 of an integer-coefficient rule, or none at all (α ≡ 3⁻¹ mod 2^16). At d ≥ 2 that lift is either unstable at long wavelength or not massless, so it does not reproduce M-8 (§5.1) [P-here]. These members are rejected under those conditions.
  - The class is not EXCLUDED: multi-component members with integer matrix couplings are undecided (node N-a).
- **About the mid-alphabet background, the rounded rule reproduces M-8 at leading order.**
  - The rounded rule R_q (SM:294), about the background c = q/2, has as its leading-order lift the d = 3 wave equation with α = 1/3 and speed 1/√3 (§5.4) [P-here]. About the background 0 the same rule fails (explosive vacuum, UNIV-1).
  - The background was chosen knowing that outcome (UNIV-1 Node 2), and the result elaborates SM:294 and UNIV-1 Node 2.
  - Its provenance as a rounding of the linear rule raises the mirror flag MS3 (§7), so it does not count for D3. A related provenance question may apply to A5 itself.
- **Kinds of linearity.**
  - Fundamental: not supported.
  - Effective (O-law): holds for every candidate (M-1).
  - Approximate (O-lift): the kind the observations support (F1–F4). On record, at d = 3 under the bridge rule, it is delivered only by R_q about the mid-alphabet background, under the MS3 flag (§9).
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
| PM1(1b-i) site-wise quasigroup homomorphism | `UNDETERMINED` (N-1b): at most `G`; at least `LIN_*`, and all of `AFF_*` at odd q (§2.2) | does not force `AFF_*` (witness §2.3); `UNDETERMINED` relative to `LIN_*^site` | none | consistent / none / compatible |
| PM1(1b-ii) plus mediality | at most `AFF_*`; equal to `AFF_*` at odd q (`FORCES AFF_*`); at even q between `LIN_*` and `AFF_*` (N-1b) (§2.2) | at most `AFF_*`; equal at odd alphabet order | none | consistent / none (no source states the interchange law independently of linearity) / compatible |
| PM1(1b-iii) plus associativity | `FORCES OTHER(GRP_*)`: φ is an automorphism of G^Λ for a finite group G; `GRP_* ⊇ LIN_*`, equal when G is abelian | same | `TARGET-CITING` (K7(i): an associative quasigroup is a group operation on states; without it the verdict falls to (1b-i), which admits S1) | consistent / none / compatible |
| PM1(1c-i) loop with vacuum | at most `G` (N-1c) | does not force `AFF_*` (the §2.3 witness is a loop); `UNDETERMINED` relative to `LIN_*^site` | `TARGET-CITING` (distinguished state) | consistent / none / compatible |
| PM1(1c-ii) medial loop | `FORCES LIN_*` (a medial loop is an abelian group) | `FORCES LIN_*` | `TARGET-CITING` (K7(i): without the vacuum the verdict is (1b-ii)'s `AFF_*`; the vacuum is a fixed point, A5-LA N6, LINAFF RC) | consistent / none / compatible |
| PM1(1c-iii) loop, associative | `FORCES OTHER(GRP_*)` | same | `TARGET-CITING` | consistent / none / compatible |
| PM2(2a) bijectivity, second-order form | `NOTHING` at q = 2^16 (K2) and at every odd q ≥ 3 (§2.5) [P-here]; even q ≠ 2^16 `UNDETERMINED` | — | none | productive / independently motivated (information conservation, Main:738 (iii)) / compatible |
| PM2(2c) time reversal | `NOTHING` | — | none | productive / independently motivated / compatible |
| PM3(3a) composition in time | `NOTHING` | `NOTHING` | none | productive / independently motivated (time-translation invariance) / compatible |
| PM3(3b), (3c); PM8 | `STATE-ONLY` (effective linearity at O-law, automatic) | same | none | — / independently motivated [O] / QNL compatible |
| PM4(4a) locality, homogeneity, invertibility | as PM2(2a) | does not force `AFF_*` (witness §2.3) [P-here]; `UNDETERMINED` relative to `LIN_*^site` | none | productive / independently motivated / compatible |
| PM5(5a) | `NOTHING` | `NOTHING` | none | — |
| PM5(5b) Clifford quantization | `FORCES AFF_V` for the Weyl system over V; `AFF_*` over a relabelled Weyl system (§2.4) | `FORCES AFF_*` (Weyl system on the cell) | `REPRESENTATIONAL` for the V version; K7(ii): Clifford (Gaussian, free) dynamics is linearity restated | consistent / none / compatible at O-rule only because no bridge is stated; F2–F4 show interacting observed fields |
| PM6(6a) leading-order linearization at the lift | `STATE-ONLY` (approximate linearity at O-lift) | same | none | consistent / plausible mechanism / compatible: F2 arises through coupling to charged matter, which an exactly linear free-field lift with interactions also produces, so it does not discriminate; F4 is not argued here |
| PM6(6b) small amplitude on ℤ/q | `NOTHING`. ℤ/q has no order compatible with addition [O], so any small parameter is a declared choice (H-bridge) | — | `REPRESENTATIONAL` | — |

No reading is shown to force `LIN_V` or `LIN_*` without a flag. At even q, (1b-i) and (1b-ii) may force up to `LIN_*` without a flag (N-1b); they cannot meet D2, because their physical level is none (D2 requires "independently motivated"). D2 fails.

### 2.2 PM1(1b) on the second-order class [P-here]

- **Lower bound.**
  - If φ ∈ `LIN_*` (witness τ, group H), ★ = + on H satisfies (★1)–(★4) and is medial and associative.
  - If φ ∈ `AFF_*` with \|H\| odd, x ★ y = 2x − y is a medial quasigroup (2 is invertible), and φ(2x − y) = 2φ(x) − φ(y) for φ = L + e.
  - So at odd pair-alphabet order (odd q) every `AFF_*` rule satisfies (1b-ii), S1 included (q = 5).
  - At even q, including q = 2^16, 2 is not invertible and the lower bound shown is `LIN_*` only. Whether (1b-i) or (1b-ii) admits an affine rule with no fixed point there is open, and is part of N-1b.
- **Upper bound for (1b-ii).**
  - By Toyoda's theorem [O], a medial quasigroup is x ★ y = αx + βy + c over an abelian group H.
  - With a ★ b = 0, x + y = (x/b) ★ (a\y), because (x/b) ★ (a\y) = x + y − (a ★ b).
  - A homomorphism φ therefore satisfies φ(x + y) = φ(x) + φ(y) − φ(0), so φ − φ(0) is additive.
  - The site-wise structure on (pair alphabet)^Λ is medial with Toyoda group H^Λ, with the same τ at every site. Hence (1b-ii) ⊆ `AFF_*`.
- **(1b-iii).** A finite associative quasigroup is a group [O]. A bijective homomorphism of G^Λ fixes the identity and is a group automorphism. For abelian G this is `LIN_*`.
- **(1b-i).** No upper bound below `G` was found on the second-order class (node N-1b, which also holds the even-q question above). At odd q every resolution of N-1b lies below `FORCES LIN_*`. At even q a resolution could reach `FORCES LIN_*` for (1b-i) or (1b-ii); D2 would still fail, because their physical level is none. So N-1b does not affect the first match.

### 2.3 First-order witness for PM1(1b-i), (1c-i) and PM4(4a) [P-here]

The table below is a loop of order 5 with identity 0. Its automorphism is α = (2 3 4), i.e. 0 ↦ 0, 1 ↦ 1, 2 ↦ 3, 3 ↦ 4, 4 ↦ 2. It was found by a search computation run in deviation from PLAN §11 (§14). It is kept only as a table verified by inspection: the independent review checked that it is a Latin square with identity 0, that α is an automorphism for all 25 pairs, and the non-`AFF_*` argument below.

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

The witness is non-interacting (each output reads one input). It lies in `LIN_*^site`: with τ_i = α^i at site i and y_i = α^i(x_i), (τφτ⁻¹)(y)_i = α^i(α(x_{i+1})) = α^{i+1}(x_{i+1}) = y_{i+1}, the pure shift, on ℤ, and on a ring when 3 divides N. It therefore separates the first-order class from `AFF_*` (one τ for every site) only, and it is a first-order witness for the rung "in `LIN_*^site`, not in `LIN_*`". Relative to `LIN_*^site`, PM1(1b-i), PM1(1c-i) and PM4(4a) stay `UNDETERMINED` on the first-order class; D2 is unaffected. It is a separation, not a physical model.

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

**Formalization (L) of "leading-order description" used here** (PLAN §4 leaves it informal; this reading is stated so that it can be reviewed). Fix an admissible extension F̃: integer-valued on the declared representatives and ≡ F (mod q) there (PLAN §4). A real linear map L is a leading-order description of F̃ about the uniform background c at amplitude A (an integer ≥ 1) with relative error ε when:
- (L0) the box {c + y : ‖y‖_∞ ≤ A} lies inside the declared representatives, i.e. A ≤ c_i ≤ q − 1 − A at every site for representatives {0, …, q − 1};
- (L1) for every integer deviation y with ‖y‖_∞ ≤ A, |F̃_i(c + y) − F̃_i(c) − (L y)_i| ≤ εA at every site i;
- (L2) ε < 1/2;
- (L3) |(L y)_i| + εA < q/4 on that box (amplitudes small against q);
- (T) L is translation-invariant, as the rule and the uniform background are.

**Claim.** Let F_i(x) = α Σ_{j∼i} x_j + b (b = 0 for W0), d ≥ 2, and let a be the unique integer ≡ α (mod q) in (−q/2, q/2) when one exists. Under (L0)–(L3) and (T), the row sums satisfy Σ_k |ℓ_{ik} − a·1[k ∼ i]| ≤ ε. Consequently either a ≠ 0 and the k = 0 symbol L̂(0) satisfies |L̂(0)| ≥ 2d|a| − ε > 2, so the leading-order rule x(t+1) = L x(t) − x(t−1) is exponentially unstable at long wavelength; or a = 0 (α ≡ 0) and |L̂(0)| ≤ ε < 2, so the k = 0 mode is not massless. In neither case does the lift reproduce M-8. No L satisfies (L0)–(L3) at any A ≥ 1, and H-bridge supplies no leading-order lift at all, in two cases: when |a|·A ≥ q/4, as for α ≡ 3⁻¹ mod 2^16 (a = −21845); and when q is even and α ≡ q/2, so that no integer ≡ α lies in (−q/2, q/2) and step 2 admits no increment.

**Proof.**
1. Put n(y) = F̃_i(c + y) − F̃_i(c), an integer. Since F is affine over ℤ/q, n(y + e_k) − n(y) ≡ α (mod q) when k ∼ i and ≡ 0 otherwise (center-free: k = i gives 0).
2. By (L1) and (L3), |n(y)| < q/4 on the box, so |n(y + e_k) − n(y)| < q/2. The increment is therefore the unique integer in (−q/2, q/2) with that residue: a for neighbours, 0 otherwise. If α ≡ q/2 (q even), no such integer exists, so no L meets the conditions. (L0) ensures that every state used in steps 1–4 is a declared representative, where F̃ is integer-valued and ≡ F (mod q).
3. The box is connected by unit steps from 0, so n(y) = a Σ_{j∼i} y_j on it.
4. Take y_k = A·sign(ℓ_{ik} − a·1[k ∼ i]) at every site k. Then (L1) gives A Σ_k |ℓ_{ik} − a·1[k ∼ i]| ≤ εA, which is the row-sum bound.
5. By (T), L̂(0) = Σ_k ℓ_{ik}, so |L̂(0) − 2d·a| ≤ ε. If a ≠ 0, |L̂(0)| ≥ 2d − ε > 2 for d ≥ 2, and λ + λ⁻¹ = L̂(0) has a real root of modulus > 1. If a = 0, |L̂(0)| ≤ ε < 2.
6. For y = A e_k, step 3 and the bound of step 2 give |a|A = |n(A e_k)| < q/4, which fails at every A ≥ 1 when |a| ≥ q/4.

The argument uses neither the integer-lift formula nor the one-formula clause; an offset b cancels in step 1. It covers every scalar-coupled member: coupling α·I on any carrier, the form of SM:224 and Sub:159, and the maintained branch M = μI₆, per component. These members are rejected under (h2), with the conditions H-bridge, (L0)–(L3) and (T). W0's background reads "any" in §4 because its lift is linear: for the argument it is any uniform c meeting (L0) (for instance c = ⌊q/2⌋ with A < q/2), and the conclusion does not depend on which. W0's declared integer lift is exactly linear, with coefficient a′, the representative of α in {0, …, q − 1}. The direct computation of r0 applies to it: λ + λ⁻¹ = 2d·a′ at k = 0 with integer a′ ≠ 0, so |λ| > 1 (|λ| = 3 + 2√2 for a′ = 1, d = 3). When |a′| ≥ q/4, as for a′ = 43691, it also lies outside the window (L3).

The corpus places α = 1/d at the observer level and records the bridge as unproved (SM:232). Under H-bridge with (L0)–(L3) and (T), no admissible extension of a scalar-coupled linear or affine ℤ/q rule supplies α = 1/d. Positing α = 1/d at the lift is an import barred by (h3).

**Not decided (node N-a).** For a linear member with K > 1 components and matrix couplings, the same steps show that L lies within ε (row sums) of the integer matrix of coupling representatives. Whether such an integer-matrix symbol has a stable isotropic massless mode at d = 3 is not decided. Hence W0, W1f and W1 are not EXCLUDED as classes. Nor is a leading-order description that is not translation-invariant covered.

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

**Background, stated with its provenance.** The declared background c = q/2 was chosen knowing the outcome: UNIV-1 Node 2 records that Q at c = 2^15 is exactly the integer rule RZ, and that about the background 0 the same rule fails (explosive vacuum, UNIV-1 [W, EC C1, C2]). The result below is therefore conditional on that background, and elaborates SM:294 (which builds R_q as a rounding of the 1/3 rule) and UNIV-1 Node 2.

**Deviation dynamics.** Take R_q (SM:294): x(t+1) = ⌊(Σ_nn x(t) + 1)/3⌋ − x(t−1) mod q on representatives. Write x = c + y about c = q/2 (q even, as for Q).
- For \|y\| small against q, the deviation obeys exactly y(t+1) = ⌊(Σ_nn y(t) + 1)/3⌋ − y(t−1). This is UNIV-1 Lemma 2.1 [W, EC D1], one direction; the floor shifts by the integer 2c.
- Write ⌊(s + 1)/3⌋ = s/3 + r(s), with r ∈ {0, −1/3, +1/3} according to s mod 3, mean 0 over residues.

**Leading order.** With y = A η:

η(t+1) = (1/3) Σ_nn η(t) − η(t−1) + O(1/A).

- The leading-order rule has λ + λ⁻¹ = (2/3) Σ_j cos k_j ∈ [−2, 2]: stable, and massless at k = 0.
- Its dispersion is ω² = \|k\|²/3 + O(k⁴): isotropic propagation at speed 1/√3 at long wavelength, the speed Main:426 quotes for the isotropic lift.
- Over times short against A, the rounding term is a bounded perturbation.

**Status for M-8.** R_q reproduces M-8's observed content as approximate linearity. This holds under H-bridge, the declared extension, the background c = q/2 (not 0), and the named hypothesis H-R ("the update is R_q"). H-R states neither the observed content nor "the linear members" (h3). R_q at q = 2^16 is not in `AFF_*` (UNIV-1 Prop. 1.4), so it is a member of both X1 and W4.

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
- **Weakest resolution.** D2 fails (no reading meets its conditions; the readings that may force `LIN_*` unflagged at even q have physical level none) and no candidate meets §5: D4, outcome 3.
- **Applying the rule.** D0: no. D2 fails under every resolution. The resolutions give different first matches, so the first match is **D1, INCONCLUSIVE**, naming N-a, N-b, N-c and N-d.

Reported in every outcome: PM verdicts and flags (§2.1); W0's test (§5.2); every candidate (§5.5); the kinds of linearity (§9); and that no independent physical justification of A5 was identified.

## 7. Skepticism passes (PLAN §8)

**Branches that would keep A5.** PM1(1b-iii) and (1c-ii) reach `FORCES LIN_*` at their strongest.
- MS1: both are relabelling-invariant (★ is existential on the dynamics' own alphabet).
- MS2: both import a group operation or a distinguished state (K7(i)).
- MS3: a superposition principle stated with an identity and associativity is linearity restated.
- MS4: (1c-ii) excludes S1 only through S1's missing fixed point, the relocation LINAFF recorded.
- MS5: the weaker readings (1b-i) and (1b-ii) give `AFF_*` or less at odd q, which is what is reported; at even q see N-1b (§2.2), where D2 fails on the physical level.

No branch survives to D2.

**Mirror pass on the M-8 success of R_q (§5.4).**
- MS1: the success depends on the ordered representatives (the declared extension). W0's integer lift carries the same dependence, so this is recorded and is not a flag peculiar to R_q.
- MS2: no group operation or zero is imported at the lift.
- MS3: R_q was introduced as a rounding of the linear wave rule (SM:294, way out (i)), so its leading-order wave form is inherited from the linear formula by construction. **Flag raised**; under D3 that member does not count.
  - A related question may apply to A5: Sub:159 adopts A5, and the wave form then follows by a uniqueness theorem, whereas R_q has the coefficient 1/3 built in. Had W0 reproduced M-8, MS3 might apply to it; the two provenances are not the same.
  - On the record, M-8's explanatory consequence is obtained only from rules whose definition or adoption is tied to the wave form.
- MS4, MS5: no further finding.

**Pressure test of §5.1 (unfavourable to A5).**
- The rejection uses H-bridge, the formalization (L0)–(L3), translation invariance (T), d ≥ 2 and the integrality of F̃ on representatives; it does not depend on the extension's formula.
- (L) is this report's reading of "leading-order description"; a reviewer may hold a weaker one (for instance error o(A) without the q/4 window, or a non-translation-invariant L), which §5.1 does not cover in general. For the maintained α ≡ 3⁻¹ mod 2^16 the operative step is 6, not instability, and the conclusion also holds under a smooth long-wavelength weakening of (L1): uniform shifts behave (2dα ≡ 2 mod q), but n(y) ≡ 2y_i + α(Δy)_i, and for (Δy)_i = m with 3 ∤ m every integer ≡ αm (mod q) differs from m/3 by at least q/3, so at any site of a smooth profile where the lattice Laplacian is not divisible by 3 (for instance a quadratic profile with (Δy)_i = 1) the lift differs from the massless wave target 2y_i + (Δy)_i/3 by about q/3.
- It does not cover multi-component matrix couplings (N-a).
- It is a statement under the preregistered bridge rule, not about any bridge the corpus might later prove (SM:232).

## 8. Assumption-watch marker

**AW-A5PHYS-1.** Any statement that the substratum's linear rule "gives" the wave equation with α = 1/d at d = 3 passes through an observer-level normalization. Under H-bridge, the formalization (L) and translation invariance (T), no admissible extension of a scalar-coupled linear or affine ℤ/q rule supplies that normalization (§5.1). Citations of SM:224 or Sub:159 for observed propagation therefore carry SM:232 as a condition.

## 9. Kinds of linearity

- **Fundamental linearity:** not supported. No unflagged reading forces `LIN_*`, and the linear class's scalar members fail M-8 under the bridge rule at d = 3.
- **Fundamentally affine (W1), or linear up to a site-wise translation (W1f):** not supported; same as W0.
- **Effective linearity (O-law):** holds for every candidate (M-1; Main:272), and carries no information about O-rule.
- **Approximate linearity (O-lift):** supported by F1 and compatible with F2–F4. On the record it is delivered at d = 3 only by the nonlinear rounded rule about the mid-alphabet background (not about 0), whose provenance raises the MS3 flag.

## 10. Productivity and passes

- **Gem by route (1):** readings of PLAN §3.3 received O-rule verdicts with K6 and K7 run (§2).
- **NEW:**
  - the M-8 failure of scalar-coupled linear and affine members under H-bridge, (L) and (T) at d ≥ 2, for every admissible extension (§5.1), and the marker AW-A5PHYS-1;
  - the odd-q separation on the second-order class (§2.5), which holds against site-dependent relabellings too;
  - the first-order witness for "in `LIN_*^site`, not in `AFF_*`" (§2.3; found by a computation outside the plan, verified by inspection).
- **ELABORATING:** the leading-order wave lift of R_q with speed 1/√3 about the mid-alphabet background (§5.4; SM:294, UNIV-1 Node 2); (1b-ii) ⟺ `AFF_*` at odd order; (5b) ⟺ affine.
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
| §2.2–§2.5, §5.4 hand algebra | §2.3 table, §2.4, §2.5, K6 orders, the Toyoda step and r0's §5.1 algebra checked by the independent review of r0; the rest author only | independent result review of revision 1 | #1049 | a recorded independent review |
| §5.1 general argument and formalization (L) | author only | review of the argument and of (L) as the reading of "leading-order description" | #1049 | a recorded review, or an owner reading of (L) |
| Toyoda's theorem, finite associative quasigroups, order facts on ℤ/q | [O], from memory | check against a source | #1049 | citation check |
| §2.3 table | verified by inspection in the independent review; found by a computation outside the plan's authority (§14) | none for the table | #1049 | — |
| Field anchors F1–F4, MC | [O], from memory | source check | #1049 | citation check |
| Decision D1 | follows by the fixed rule | as above | #1049 | as above |

## 13. Off-`main` references (§A.42 item 8)

As EVIDENCE §8. This report adds no support off `main`: PLAN and EVIDENCE r3.3 land in this directory with it, and plan reviews and the relayed owner comments are provenance.

## 14. Deviation: computation outside the plan's authority

PLAN §11 authorizes paper-only work, and PLAN §10 says that a node needing computation stops `UNDETERMINED`. One search computation was nevertheless run during execution: a backtracking search for Latin squares of orders 5–7 invariant under a given permutation. It found the §2.3 table. This is a deviation from the plan, not a permitted cross-check, and the owner is being told of it through the coordinating session. The table is kept only as an inspection-verified [P-here] statement, checked in the independent review of r0. Without it, PM1(1b-i), PM1(1c-i) and PM4(4a) on the first-order class would stand `UNDETERMINED` relative to `AFF_*`; no verdict of §6 depends on it. No other computation was run, and none was run for this revision.
