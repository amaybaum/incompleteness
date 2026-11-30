# P8 under #914: diffusivity of the native LCA at T, report

**Standing.**
- Execution of the bounded unit P8 against PLAN.md and EVIDENCE.md rev 1.1 beside this report. It is a model-written paper derivation awaiting independent non-author review. Nothing here is kernel-checked, computed or adopted, and it changes no manuscript.
- Authority: owner `amaybaum`, #914 c.7280089613 (2026-11-30T13:36:30Z), quoted verbatim: "P8 — Proceed following independent acceptance." and "Complete the three preregistration corrections and proceed with execution after independent acceptance." Rev 1 was accepted with nits at `9c9fa618`, and rev 1.1 applies those nits.
- The owner's distinction is kept, as quoted in PLAN Standing: proving P8, refuting P8, and establishing convergence or non-convergence independently of P8 are three different things. "Refuting a sufficient condition does not refute the conclusion it would have established."
- Base: `main` at `c0278589`. The unit is paper-only: no computation, enumeration, simulation or Lean. E-ENUM stays unauthorized and is not needed (§8).
- Evidence labels on every step:
  - [EA] exact algebra;
  - [PD] paper derivation;
  - [O] literature, quoted from the arXiv full text of Pivato–Yassawi II (arXiv:math/0108083), §4, pp. 8–10;
  - [C] conjecture.

## 0. Verdict

**REFUTED-P8** (PLAN §6, rule 4), for the literal statement fixed in PLAN §1 (all finite `V ⊂ ℤ³ ∖ {0}`), for `F` and for every power `F^K`. The route that PLAN §1(a) permits, P8⁺ with PY's `u₀` step reproduced (§7.3), is sufficient for diffusivity and is undecided, so on that route the investigation is inconclusive.

The verdict keeps the owner's three-way distinction (#914 c.7280089613): it rejects literal P8 only, and it does not reject Haar convergence. "Refuting a sufficient condition does not refute the conclusion it would have established." No convergence or non-convergence result is established, and none is reported.

Take `V = E := {±e_1, ±e_2, ±e_3}` and `R = 0`. For every `N ≥ 1`, `F^N` has no nonempty `E`-separating set (Theorem R, §3). So `J(E;0) ⊂ {0}`, and its complement has density 1. This is an explicit construction, as §2 of the plan requires.

The refutation is stronger than the plan's REFUTED-P8 form anticipated. Since `(F^K)^j = F^{Kj}` with `Kj ≥ 1`, P8 also fails for every power `F^K` (`K ≥ 1`). Reduction (b) therefore cannot rescue P8 as fixed in PLAN §1.

Consequences, quoted from PLAN §2:
- "Consequence for both forms: A3 at T **stays undecided (row B)**."
- "Failure of a sufficient condition is not non-convergence."
- RECFORM-2's Q-B and SF-3, and A3-READ's route to row C, were stated conditional on P8. P8 is false as stated, so those conditionals, as worded, carry no support. Restated, Q-B, SF-3 and row C hold conditional on diffusivity of `F` at T (on this route, P8⁺ with PY's `u₀` step reproduced), which is the strongest valid conditional their routes support, and that condition is undecided.
- A3-READ's named step "P8 at T" is superseded by that weaker target. Frozen records are not edited. The restatement is flagged for propagation on #914 (§A.25). Nothing here refutes Q-B, SF-3 or row C.

**Diffusivity itself is not decided.** REFUTED-DIFFUSIVITY is not shown, so rule 3 does not fire, and no third-kind result arises.

**Scope caveat.** It is central to reading the verdict (§7).
- P8, as fixed, is the literal hypothesis of PY II Proposition 8, quantified over every finite `V`.
- The proof of Proposition 8 uses only `V = U − u₀` for a point `u₀ ∈ U` that may be chosen freely.
- The mechanism of Theorem R also removes every odd `N` from PY's own diffusive Example 10 at `p = 2` with `V = {±1}`.
- The refuted statement is therefore stronger than what PY's proof needs. The weaker one-sided condition P8⁺ (§8) is not decided here.

## 1. Controls (run first)

| ID | Result | Evidence | Detail |
|---|---|---|---|
| C-EX10 | Green | [EA] + [O] | §1.1 |
| C-G | Green; failing step named | [EA] | §1.2 |
| C-HAND | Green | [EA] | §1.3 |
| C-AUT | Green | [EA] | §1.4 |
| C-SPLIT | Green (no splitting) | [EA] + [O] | §1.5 |
| C-H12 | Green (MET-BY-CITATION) | [O] + citation | §1.6 |

No control failed, so rule 1 (VOID) does not fire.

### 1.1 C-EX10

PY II Example 10 [O], quoted: the local map is `f((x0, x1), (y0, y1)) = (y0, x0 + y1)`. It is reformulated as `F^N = Σ_{m=0}^{N} f^{[N]}_m σ^m`, where:
- `f^{[N]}_m = [[ϕ^{(N−2)}_m, ϕ^{(N−1)}_m], [ϕ^{(N−1)}_m, ϕ^{(N)}_m]]`;
- `ϕ^{(N)}_m = binom((N+m)/2, m)` mod `p` if `m ≡ N (mod 2)`, and `0` otherwise.

This is `M = [[0, 1], [1, σ]]`, which is our `M` with `Δ ↦ σ = T` (one variable, one-sided).

L0 with `Δ = T` gives `M^N = [[s_{N−1}, s_N], [s_N, s_{N+1}]]`, where `s_0 = 0`, `s_1 = 1` and `s_{n+1} = T s_n + s_{n−1}` [EA, §2 L0]. Agreement with PY needs `s_{n+1}(m) = ϕ^{(n)}_m` for all `n ≥ −1`.

Claim: `s_n = Σ_{k ≥ 0} binom(n−1−k, k) T^{n−1−2k}` over `ℤ`, hence mod `p` [EA].
- It holds for `n = 0, 1`.
- Induction: the coefficient of `T^{n−2k}` in `T s_n + s_{n−1}` is `binom(n−1−k, k) + binom(n−2−(k−1), k−1)`, which is `binom(n−1−k, k) + binom(n−1−k, k−1) = binom(n−k, k)` by Pascal.
- Setting `m = n − 2k` in `s_{n+1}` gives coefficient `binom(n−k, k) = binom((n+m)/2, (n−m)/2) = binom((n+m)/2, m)` for `m ≡ n`, `0 ≤ m ≤ n`. That is `ϕ^{(n)}_m`.

So L0–L3 specialized to `Δ ↦ σ` agree with PY's coefficients. The VOID criterion is not met.

As a check, L1 at `Δ = T` gives `s_4 = T s_2² = T³`, and the Fibonacci form gives `T³ + 2T ≡ T³`.

Specializing L4 is reported, not voided. Theorem R's mechanism specialized to Example 10 is examined in §7.2. It agrees with PY's V-separating sets, because PY use only even exponents and one-sided `V`, and the one step that fails there is exactly where their sets lie.

### 1.2 C-G (`d = 1`, `Δ = T + T^{−1}`)

[EA] By L3 at `d = 1`, `|S_n| = n`:
- `|S_1| = 1` and `|S_2| = 2|S_1|`;
- `|S_{2n}| = 2|S_n| = 2n`;
- `|S_{2n+1}| = |S_n| + |S_{n+1}| = 2n + 1`.

Also `S_n` lies in the parity class `n − 1` of `[−(n−1), n−1]`, since `deg_T s_n ≤ n − 1`. That class has exactly `n` points, so `S_n` is all of it.

With `V = {±1}`:
- If `|w| ≢ N`, then `w ∈ S_N` gives `|w ± 1| ≤ N` in the parity class of `S_{N+1}`, so `s_{N+1}(w ± 1) = 1`.
- If `|w| ≡ N`, then `w ∈ S_{N−1}` gives `|w ± 1| ≤ N − 1` in the parity class of `S_N`, so `s_N(w ± 1) = 1`.

So no `N ≥ 1` has a `{±1}`-separating site, and P8 is false at G. This agrees with the mover (A3-READ S3).

**The countercontrol.** No argument in this report proves P8, at T or at G, so no overly general proof exists to be caught.

**The step of L4 that fails at G** is the existence of any separating site at all. It fails at G because supports fill whole parity intervals. Theorem R shows the same step fails at T, for a reason that is local rather than volumetric: `E = −E` and the neighbour-filling Lemma N.

The distinguishing property the plan anticipated was the sparsity `|S_{2^k}| = 6^k` against roughly `8^k`, that is `2d < 2^d` for `d ≥ 3`. It does not separate T from G for this question (§7.4).

### 1.3 C-HAND (`d = 3`)

[EA]
- `s_2 = Δ`, so `S_2 = E` (6 points).
- `s_3 = Δ² + 1`. Over `𝔽₂`, `Δ² = Σ_j (T_j² + T_j^{−2})`, since cross terms occur twice. So `S_3 = {0} ⊔ 2E` (7 points), which matches L3: `S_3 = 2S_1 ⊔ 2S_2`.
- `s_4 = Δ s_3 + s_2 = Δ³ + Δ + Δ = Δ³`, which matches L1: `s_4 = Δ s_2²`.
- `S_4 = E + 2E` has 36 points:
  - `3e` (6 points, from `e′ = e`);
  - `−e` (6 points, from `e′ = −e`);
  - `±e_j ± 2e_k` with `j ≠ k` (24 points).
- `s_5 = Δ s_4 + s_3 = Δ⁴ + Δ² + 1`, so `S_5 = {0} ⊔ 2E ⊔ 4E`, which matches `2S_2 ⊔ 2S_3`.
- `s_{2^k} = Δ^{2^k − 1}` for `k ≤ 3`: `s_2 = Δ` and `s_4 = Δ³` as above, and `s_8 = Δ s_4² = Δ⁷` by L1.

### 1.4 C-AUT (`F²`)

[EA] `M² = [[1, Δ], [Δ, 1 + Δ²]]`.
- At `m = 0`: `diag(1, 1)`, an automorphism.
- At `m = ±e_j`: `antidiag(1, 1)`, an automorphism.
- At `m = ±2e_j`: `diag(0, 1)`, neither an automorphism nor zero.
- At `m = ±e_j ± e_k` (`j ≠ k`): `diag(0, 0)`, zero.

This matches PLAN §4. Also, no `E`-separating site exists at `N = 2`:
- `w = 0` has `g_{0−e} = antidiag(1, 1)`;
- `w = e` has `g_{e−e} = g_0 ≠ 0`.

### 1.5 C-SPLIT

[EA] `f_0 E₂₂ = [[0,1],[0,0]] = E₁₂`, `E₂₂ f_0 = [[0,0],[1,0]] = E₂₁`, and `E₁₂ E₂₁ = E₁₁`. So `f_0` and `E₂₂` generate `M₂(𝔽₂)`, as A3-READ S5 states. There is no common invariant subspace, and the route uses no Lemma 4 splitting.

### 1.6 C-H12

H1 (an LCA on a finite abelian alphabet over a countable monoid) and H2 (the Bernoulli start is harmonically mixing) are MET-BY-CITATION in A3-READ S1 and S2. They were re-read there: S1 is exact algebra on the local map, and S2 is PY I Prop. 5/6 with the full-support marginal. Neither is used by the verdict, since L6 is not reached.

## 2. Lemmas L0–L3

**Conventions.** `R = 𝔽₂[T_j^{±1}]`; `E = {±e_j}` is the support of `Δ`; `S_n = supp s_n`. Throughout, `E = −E` (Δ is symmetric). `s(m)` is the coefficient of `T^m`. Because every `s_n` is symmetric under `m ↦ −m`, the choice of sign in matching `T^m` with `σ^m` does not matter.

### L0. PROVED [EA]

- **The matrix.** The rule over `𝔽₂` is `(X, Y) ↦ (Y, X + ΔY)`, so `M = [[0, 1], [1, Δ]]`.
- **Cayley–Hamilton.** `M² = [[1, Δ], [Δ, 1 + Δ²]] = ΔM + I`.
- **Powers.** By induction, `M^N = s_N M + s_{N−1} I`. For `N = 1` this is `M`. For the step, `M^{N+1} = s_N(ΔM + I) + s_{N−1}M = s_{N+1}M + s_N I`. Hence `M^N = [[s_{N−1}, s_N], [s_N, s_{N−1} + Δs_N]] = [[s_{N−1}, s_N], [s_N, s_{N+1}]]`.
- **Parity.** `S_n ⊂ {m : |m|_1 ≡ n − 1}`, by induction, since `Δ` shifts parity by one.
- **Coefficient form.** Hence the coefficient at site `m` is `diag(s_{N−1}(m), s_{N+1}(m))` if `|m|_1 ≡ N`, and `antidiag(s_N(m), s_N(m))` otherwise.
- **Automorphism test.** Over `𝔽₂`, `antidiag(a, a)` is invertible iff `a = 1`, and `diag(a, b)` iff `a = b = 1`.
- **Whole-zero test.** The coefficient is zero iff its entries vanish. That is `s_N(u) = 0` off the parity class of `N`, and `s_{N−1}(u) = s_{N+1}(u) = 0` on it.

This gives PLAN §1's tests unchanged. One direction is used repeatedly: one nonzero entry makes the coefficient nonzero.

### L1. PROVED [EA]

Write `M^n = s_n M + s_{n−1} I`. Then:
- `(M^n)² = s_n² M² + s_{n−1}² I`, because the cross term `2 s_n s_{n−1} M` is zero;
- this equals `Δ s_n² M + (s_n² + s_{n−1}²) I`.

`M^{2n}` is also `s_{2n} M + s_{2n−1} I`. Now `aM + bI = 0` forces `a = 0` (off-diagonal entry) and then `b = 0`. So:
- `s_{2n} = Δ s_n²`;
- `s_{2n−1} = s_n² + s_{n−1}²`, for `n ≥ 1`.

Shifting the index gives `s_{2n+1} = s_n² + s_{n+1}²` for `n ≥ 0`. At `n = 0` this is `s_1 = 0 + 1`, checked directly. Also `s_0 = Δ s_0² = 0`.

### L2. PROVED [EA]

In a commutative ring of characteristic 2, `(a + b)² = a² + b²` and `(T^m)² = T^{2m}`. So `f² = Σ_m f(m) T^{2m}` and `supp f² = 2 supp f`.

### L3. PROVED [EA]

**Even index.** By L1 and L2, `s_{2n} = Σ_{e ∈ E} Σ_{m ∈ S_n} T^{e + 2m}`.
- Suppose `e + 2m = e′ + 2m′` with `e, e′ ∈ E` and `m, m′ ∈ S_n`. Then `e − e′ ∈ 2ℤ^d`. For unit vectors this forces `e = e′` (and then `m = m′`, so there is no collision) or `e′ = −e`.
- If `e′ = −e`, then `m′ = m + e`, which has opposite parity to `m`. That is impossible, since `S_n` lies in one parity class.
- So all the monomials are distinct and nothing cancels: `S_{2n} = E + 2S_n`, with `|S_{2n}| = 2d|S_n|`.

**Odd index.** `S_{2n+1} = 2S_n ⊔ 2S_{n+1}`. `S_n` and `S_{n+1}` have opposite parities, so they are disjoint, and doubling is injective. So `|S_{2n+1}| = |S_n| + |S_{n+1}|`.

**Powers of two.** `s_{2^{k+1}} = Δ(Δ^{2^k − 1})² = Δ^{2^{k+1} − 1}`, and `|S_{2^k}| = (2d)^k`.

**L3′, membership [EA].**
- `x ∈ S_{2k}` iff `x − e ∈ 2S_k` for some `e ∈ E`. When such an `e` exists it is unique, since `e` and `−e` cannot both serve, by the parity argument above.
- `x ∈ S_{2k+1}` iff `x ∈ 2ℤ^d` and `x/2 ∈ S_k ∪ S_{k+1}`.

## 3. L4 and the refutation

### Lemma N (neighbour filling). PROVED [EA + PD]

For `Δ = Σ_j (T_j + T_j^{−1})` with `d ≥ 1`, every `k ≥ 1` and every `z ∈ S_{k−1}`, some `e ∈ E` has `z + e ∈ S_k`.

*Proof*, by strong induction on `k`.
- **`k = 1`.** `S_0 = ∅`, so there is nothing to prove.
- **`k = 2j + 1` with `j ≥ 1`.** By L3′, `z ∈ S_{2j}` gives `z = e + 2m` with `m ∈ S_j`. Then `z + (−e) = 2m ∈ 2S_j ⊂ S_{2j+1} = S_k`, and `−e ∈ E`.
- **`k = 2j` with `j ≥ 1`.** By L3′, `z ∈ S_{2j−1}` gives `z = 2y` with `y ∈ S_{j−1} ⊔ S_j`.
  - If `y ∈ S_j`, then for any `e`, `z + e = e + 2y ∈ E + 2S_j = S_{2j}`.
  - If `y ∈ S_{j−1}`, the induction hypothesis at `j < k` gives `e′` with `y + e′ ∈ S_j`. Then `z + e′ = (−e′) + 2(y + e′) ∈ E + 2S_j = S_{2j}`. This step uses `−e′ ∈ E`. ∎

### Theorem R. PROVED [EA + PD]

For `Δ = Σ_j (T_j + T_j^{−1})` with `d ≥ 1`, and every `N ≥ 1`: if `g^{(N)}_w ∈ Aut(𝒜)`, then some `v ∈ E` has `g^{(N)}_{w−v} ≠ 0`. Hence `F^N` has no nonempty `E`-separating set.

*Proof.* By L0, `|w − v|_1 ≢ |w|_1` for `v ∈ E`, so the coefficient form at `w − v` is the other one from the form at `w`. There are four cases. Each uses only L0, L3 and L3′ (and Lemma N in case (d)).

| Case | `w` is | `v` | `w − v` lies in | The nonzero entry at `w − v` |
|---|---|---|---|---|
| (a) `N = 2k+1`, `|w| ≢ N` | `w ∈ S_N = 2S_k ⊔ 2S_{k+1}`, so `w = 2z` | any `e ∈ E` | `(−e) + 2z ∈ E + 2S_k = S_{N−1}` or `E + 2S_{k+1} = S_{N+1}` | a diagonal entry (`|w − v| ≡ N`) |
| (b) `N = 2k+1`, `|w| ≡ N` | `w ∈ S_{N−1} = E + 2S_k`, so `w = e + 2m` | `e` | `2m ∈ 2S_k ⊂ S_{2k+1} = S_N` | the antidiagonal entry |
| (c) `N = 2k`, `|w| ≢ N` | `w ∈ S_N = E + 2S_k`, so `w = e + 2m` | `e` | `2m ∈ 2S_k ⊂ S_{2k+1} = S_{N+1}` | the diagonal entry `s_{N+1}` |
| (d) `N = 2k`, `|w| ≡ N` | `w ∈ S_{N−1} = 2S_{k−1} ⊔ 2S_k`, so `w = 2z` | if `z ∈ S_k`: any `e`; if `z ∈ S_{k−1}`: `−e′`, with `e′` from Lemma N | `(−e) + 2z ∈ S_N`; or `2z + e′ = (−e′) + 2(z + e′) ∈ S_N` | the antidiagonal entry |

In every case only membership of `w` in one support is used, and that membership is necessary for the automorphism property. `N = 1` falls under (a) and (b) with `k = 0`:
- (a): `w = 0`, and `−e ∈ S_2 = E`;
- (b): `S_0 = ∅`, so there are no diagonal automorphism sites. ∎

**Hand checks [EA].** These are not evidence for the general statement; they test the case analysis.
- `N = 1`: `g_0 = f_0` and `g_{0−e} = E₂₂ ≠ 0`.
- `N = 2`: §1.4.
- `N = 3`:
  - the automorphism sites are `{0} ⊔ 2E` (antidiagonal) and `E ∩ S_4 = E` (diagonal);
  - `w = 0` has `w − e = −e`, with `s_2(−e) = 1`;
  - `w = 2e_1` has `w − e_1 = e_1 ∈ S_2`;
  - `w = e_1` has `w − e_1 = 0 ∈ S_3`.
- `N = 4`:
  - the diagonal automorphism sites are `S_3 ∩ S_5 = {0} ⊔ 2E`, and `0 − e = −e ∈ S_4` and `2e_1 − e_1 = e_1 ∈ S_4`;
  - the antidiagonal automorphism sites are `S_4`; for `w = e + 2e′`, `w − e = 2e′ ∈ S_3 = S_{N−1}`, a nonzero diagonal entry.

**L4 status: REFUTED at `V = E`.** No constrained pattern family as in PLAN §3 exists for `V = E` and any `R ≥ 0`, because no `N ≥ 1` has even one `E`-separating site. L4 holds for no `V ⊇ E`. Every `V ⊇ E` inherits the failure, because a `V`-separating set is `E`-separating.

## 4. L5. PROVED [PD], not used by the verdict

**Statement.** Let `U` be a fixed binary word, of length `ℓ ≥ 1`, which encodes a constrained pattern with fixed relative positions; order constraints with free gaps are implied by a contiguous instance. Let `L` and `r ≥ 1` be fixed. Then the set of `N` whose binary expansion contains at least `r` non-overlapping occurrences of `U` at positions `≥ L`, all below the leading digit of `N`, has natural density 1.

*Proof.*
- **Setup.** Let `N` be uniform on `[0, 2^K)`. Its digits `0 … K−1` are i.i.d. fair bits. Let `j(K) = ⌊√K⌋`.
- **Leading digit.** `P(N < 2^{K−j}) = 2^{−j}`. Outside that event, every position below `K − j` lies below the leading digit.
- **Blocks.** Split `[L, K − j)` into `B = ⌊(K − j − L)/ℓ⌋` disjoint blocks of length `ℓ`. Each block equals `U` independently, with probability `2^{−ℓ}`.
- **Bound below `2^K`.** The exceptional fraction is at most `η_K := 2^{−j} + P(Bin(B, 2^{−ℓ}) < r)`. Since `B → ∞`, `η_K → 0`.
- **All `X`.** For `X ∈ [2^K, 2^{K+1})`, the exceptional count below `X` is at most `η_{K+1} 2^{K+1} ≤ 2η_{K+1} X`. So the exceptional set has density 0. ∎

## 5. L6. Not reached

Its premise, L4, is false at `V = E`. PY II Proposition 8 cannot be applied with P8 as fixed, for `F` or for any power.

## 6. Decision rule (PLAN §6, first match)

1. **VOID:** no; every control is green (§1).
2. **PROVED:** no; P8 is false (Theorem R).
3. **REFUTED-DIFFUSIVITY:** not shown. No character `χ` with `rank[χ ∘ F^N] ≤ R` on a set of positive upper density is exhibited. Theorem R concerns separating sets, not ranks.
4. **REFUTED-P8:** yes, for the literal statement of PLAN §1 (all finite `V`), for `F` and every power. `V = E` and `R = 0` give the explicit density failure `J(E;0) ⊂ {0}`.

The verdict is REFUTED-P8 for the literal statement of PLAN §1, for `F` and every power. On the route PLAN §1(a) permits, P8⁺ with the `u₀` step reproduced, which suffices for diffusivity, the investigation is inconclusive, because P8⁺ is undecided. NON-HAAR-LIMIT-POINTS cannot be attached, since it is only available with REFUTED-DIFFUSIVITY. No convergence or non-convergence result is established.

## 7. Verification pass on the refutation (§A.31)

The plan requires the pass only on PROVED or NON-HAAR-LIMIT-POINTS. It is run here anyway, because the verdict is decisive.

### 7.1 Direction and hypotheses [EA]

- Theorem R shows a coefficient is nonzero by exhibiting one nonzero entry. That is the correct direction.
- It uses only necessary conditions of the automorphism property: membership of `w` in one support.
- No premise outside L0–L3 enters.
- The one structural property used beyond L3 is `E = −E`, in case (a) and in Lemma N.
- The statement is for `d ≥ 1`, and so for T.
- The hand cases `N = 1, 2, 3, 4` at `d = 3` agree (§3).

### 7.2 Cross-check against a rule PY prove diffusive [EA + O]

Example 10 has `E = {1}`, not symmetric. The mechanism specialized there with `V = {±1}` gives the following.
- Cases (a)–(c) go through: (a) with `v = −1`, since `w + 1 = 1 + 2z`; (b) and (c) with `v = 1`. So in Example 10 at `p = 2`, **no odd `N` has a `{±1}`-separating site, and no even `N` has an antidiagonal one.**
- Case (d) needs `−e′ ∈ E`, which fails. At `N = 4`, `w = 0` is `{±1}`-separating: `s_3 = T² + 1`, `s_4 = T³` and `s_5 = T⁴ + T² + 1`.
- PY's construction [O] reads: "it suffices to prove that F² is diffusive. So, fix V = (0 . . . 2V] ⊂ Z". Their sites satisfy "ϕ^{(2j)}_{2w} ≠ 0 ≠ ϕ^{(2j−2)}_{2w}", that is, diagonal sites at even exponents with one-sided `V`. That is exactly where case (d) leaves room.
- So the mechanism agrees with PY's sets, and it does not overreach to contradict a proved diffusive rule.
- It also shows that **the literal P8 fails for Example 10 itself**: the odd `N` have density 1/2.

### 7.3 What PY's proof needs [O + PD]

PY's proof of Proposition 8 [O], quoted: "Fix u0 ∈ U and let V = {u − u0 ; u ∈ U \ {u0}}". The point `u₀` ranges over the support `U` of the character and is free.

Reproducing that step with `u₀ :=` the lexicographic minimum of `U` (PLAN §1(a) permits this, by reproduction only) shows that diffusivity follows from P8⁺ [PD, a reproduction of the quoted step]. P8⁺ is P8 with `V` restricted to finite sets in the lexicographically positive half-space.

PLAN §1(a) permitted this reproduction for PROVED: "the only valid use of a translate is the choice of `u₀` inside PY's proof of Prop. 8 (the lexicographic minimum of `U`), which a proof may invoke only by reproducing that step." The unit stopped at REFUTED under PLAN §8 before deciding P8⁺.

`E` is not one-sided. The refuted P8 is therefore strictly stronger than what PY's argument consumes. This is the decisive caveat on the verdict.

### 7.4 The anticipated distinguishing property

The plan's disclosure (§9) named sparsity, `|S_{2^k}| = 6^k` against roughly `8^k`, as suggestive. Theorem R shows the obstruction is local: every automorphism site has a nonzero neighbour along `E`. Sparsity is irrelevant to it. The disclosure's caution (§A.22) held.

### 7.5 §A.31 classification

**NEW**, for one finding only: the literal hypothesis of Proposition 8 fails at `V = E` for every `N ≥ 1` for this rule, and for every odd `N` in PY's Example 10 at `p = 2` with `V = {±1}`.

The gap between Proposition 8's stated hypothesis and what its proof consumes is not new. PLAN §1(a) anticipated it, by permitting the `u₀` step only by reproduction.

Assumption-watch marker: a cited theorem's stated hypothesis may exceed what its proof consumes. Target the consumed condition, and state it with its reproduction.

## 8. P8⁺, the route PLAN §1(a) permits (not decided)

P8⁺ is the condition a proof could use under PLAN §1(a), by reproducing PY's `u₀` step (§7.3). The unit stopped at REFUTED under PLAN §8 before deciding it. On this route the investigation is inconclusive.

**Statement.** P8⁺: for every finite `V` in the lexicographically positive half-space of `ℤ³` and every `R`, the set of `N` with a `V`-separating set for `F^N` of size `> R` has density 1. It may be combined with reduction (b).

**What is known [EA]:**
- Theorem R as a whole does not apply to P8⁺. Its cases (b), (c) and (d) need `v = e` or `v = −e′` for an `e` determined by `w`, which ranges over both signs.
- Case (a) does bind P8⁺. For odd `N`, every antidiagonal automorphism site `w` has `g_{w−v} ≠ 0` for every single `v ∈ E`, so for any `V` that contains an element of `E`, no odd-`N` antidiagonal site is usable.
- Example: at `N = 3`, `V = {e_1}`, the set `W = {±e_2, ±e_3}` is `V`-separating.
  - `g_{e_2} = diag(s_2(e_2), s_4(e_2)) = diag(1, 1)`.
  - `g_{e_2 − e_1} = antidiag(s_3(e_2 − e_1)) = 0`, since `S_3 = {0} ⊔ 2E`.
  - The other three sites follow by symmetry.

**Status: open.** Deciding it needs its own unit:
- the sufficiency of P8⁺, written as a reproduction of PY's proof;
- a Lucas-type construction for one-sided `V`, which is where L4's pattern route would now be aimed;
- the G countercontrol, which still applies, since P8⁺ must also fail at G (G is not diffusive).

E-ENUM was not needed, because the work did not stall. It stays unauthorized.

## 9. What this report does not establish

- It does not establish that `F` at T is not diffusive, or that A3 limits are non-Haar or fail to exist. Refuting a sufficient condition does not refute the conclusion it would have established.
- It establishes no convergence or non-convergence to Haar.
- It does not decide P8⁺.
- It establishes no physical premise and changes no manuscript, R6, or Kari–Taati's conserved-density question.
- Beyond Theorem R, which holds for every `d ≥ 1`, it establishes nothing at `d = 2`, at G, for `q ≠ 2` or `α ≠ 1`, or for the rounded rule.
- It is a model-written paper derivation, not kernel-checked, awaiting independent review.

## 10. Invariant to checkpoint (PLAN §11), results

| Invariant | Checkpoint | Result |
|---|---|---|
| P8 and the coefficient conditions fixed before any argument | §1 reused unchanged; L0 re-derives the tests | Held |
| Outcomes distinct; failure never read as a negative; P8 kept apart from convergence | §0, §6, §8, §9 | Held: REFUTED-P8 for the literal statement only; on the PLAN §1(a) route the investigation is inconclusive; diffusivity and Haar convergence undecided |
| Whole-coefficient zero, not one entry | L0 tests; Theorem R uses one nonzero entry to show nonzero (correct direction); C-AUT | Held |
| The proof fails at G | C-G | No proof of P8 exists; the separating-site step fails at both G and T (§1.2) |
| Route reproduces Example 10 at `p = 2` (L0–L3) | C-EX10 | Held |
| Reductions limited to (a) inclusion form and (b) | §0, §7.3 | (b) examined, cannot rescue P8; the `u₀` step is used only in §7.3 and §8, by reproduction as PLAN §1(a) permits; P8⁺ undecided |
| No computation or Lean | This report | Held |
| No new physical premise | §9 | Held |
| Consequences by citation only | §0 quotes PLAN §2 | Held |
| Size within budget | About 6 pages; each lemma under 1 page | Held |
| No off-`main` proof imported | §11 | Held: L0–L3 re-derived here |

## 11. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
|---|---|---|
| PLAN.md and EVIDENCE.md rev 1.1 (PR #1675; rev 1 at `9c9fa618`) | Preregistration | Lands with this report |
| A3-READ at `9ee5726e` | C-H12 (S1, S2); C-G's mover (S3); C-SPLIT (S5); §0 restatement of its named step | Support off `main` for C-H12 and C-SPLIT's citation, a gap until it lands. Neither enters the verdict, and C-SPLIT and C-G are re-derived here. Provenance for the P8 statement, which is quoted here from PY directly |
| RECFORM-2 REPORT at `6796a9c3` | §0 restatement of Q-B and SF-3 | Provenance; the restatement uses only the name of their condition and their route (P8, then PY II Theorem 3), as EVIDENCE §2 records it |
| #914 c.7280089613, c.7279706105, c.7277927374 | Authority; outcome distinctions | Provenance of authority |
| Pivato–Yassawi II, arXiv:math/0108083 (§4: Prop. 8 and proof, Example 10) | C-EX10, §7.2, §7.3 | External, quoted from the arXiv full text; support |
