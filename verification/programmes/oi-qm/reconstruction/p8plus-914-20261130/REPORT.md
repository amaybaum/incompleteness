# P8⁺ under #914: the one-sided separating condition for the native LCA at T, report

**Standing.**
- Execution of the bounded unit P8⁺ against PLAN.md and EVIDENCE.md rev 1.1 beside this report (commit `2e97dee5`). It is a model-written paper derivation awaiting independent non-author review. Nothing here is kernel-checked, computed or adopted, and it changes no manuscript.
- Authority: owner `amaybaum`, #914 c.7280723092 (recorded 2026-11-30T14:01:42Z), which lists lane 2 as "P8⁺ (planning, then execution after independent acceptance, as for P8)". The plan was accepted with nits at rev 1, and rev 1.1 applies them. Writer: Claude (#914 c.7280910024).
- The owner's definitions govern (#914 c.7280910024, quoted in EVIDENCE Standing): PROVED "Establishes the sufficient condition for Haar convergence"; REFUTED "Rejects P8 without necessarily rejecting Haar convergence"; INCONCLUSIVE "Leaves the question unresolved"; "Any independently established convergence or non-convergence result should be reported separately."
- Base: `main` at `c5f36e50`. Paper-only: no computation, enumeration, simulation or Lean. E-ENUM stays unauthorized and is not needed (§8).
- Pivato–Yassawi II (PY II) is quoted from the arXiv full text (arXiv:math/0108083), pp. 8–10, read on 2026-11-30.
- Evidence labels on every step: [EA] exact algebra; [PD] paper derivation; [O] literature; [C] conjecture.

## 0. Verdict

**REFUTED-P8⁺** (PLAN §6, rule 3(a)), for every `K ≥ 1`.

Let `V_R := {e_1, e_2, e_3, e_1 + e_2, e_1 − e_2, e_1 + e_3, e_1 − e_3}`. Each element lies in `H`: its first nonzero coordinate is `+1`. Theorem R⁺ (§4): for every `N ≥ 1`, `F^N` at T has no nonempty `V_R`-separating set. Hence, for every `K ≥ 1`, with `V_K = V_R` and `R_K = 0`, the set `{j : F^{Kj}` has no `V_R`-separating set of size `> 0}` contains every `j ≥ 1`. It has density 1, and so positive upper density. `J⁺_K(V_R; 0) ⊂ {0}` for every `K`. This is the explicit failure for every `K` that PLAN §2 requires.

Consequence, PLAN §2, rule 3(a), verbatim: "P8⁺ is rejected. Diffusivity of `F` at T and convergence to Haar are not rejected; failure of a sufficient condition is not non-convergence. A3 stays undecided (row B), and RECFORM-2's Q-B and SF-3 stay conditional on diffusivity, which stays undecided unless the separate slot decides it."

**Separate slot (§7): empty.** No convergence or non-convergence result is established, and none is reported. Diffusivity of `F` at T is undecided.

**Scope.**
- The refuted statement is P8⁺ as fixed in PLAN §1, for `F` and every power. By Lemma S it covers every lexicographic order built from any order and any signs of the coordinates.
- It does not cover a proof of diffusivity through Proposition 8's mechanism that chooses `u₀ ∈ U` by another rule (§6.4). Any corner or orthant rule inherits Lemma Dg and the mod 4 corollary, since `E⁺` lies in the closed positive orthant, so such a route needs `K ≡ 0 (mod 4)` [PD].

## 1. Controls (run first)

| ID | Result | Evidence | Detail |
|---|---|---|---|
| Reused: C-EX10, C-G, C-HAND, C-AUT, C-SPLIT, C-H12 | Green in P8 (P8 REPORT §1), same objects; not re-run (§A.41) | Citation | PLAN §4 |
| C-EX10⁺ | Green | [EA] + [O] | §1.1 |
| C-G⁺ | Green | [EA] | §1.2 |
| C-R | Green | [EA] | §1.3 |
| C-A | Green | [EA] | §1.3 |
| C-W3 | Green | [EA] | §1.4 |

No control failed. Rule 1 (VOID) does not fire.

### 1.1 C-EX10⁺ (positive control)

**Shift convention.** PY II Example 10 [O] gives the local map `f: 𝒜^{0,1} → 𝒜` with `f((x0, y0), (x1, y1)) = (y0, x0 + y1)`. So `(F a)_n = f(a_n, a_{n+1})`, which is the convention `(σ^u a)_n = a_{n+u}` fixed in PLAN §1. PY's separating condition [O], "∀v ∈ V, f^{[2j]}_{(2w−v)} = 0", is the test `g_{w−v} = 0` of PLAN §1 at the site `2w`.

**The site test reproduces PY's equivalences (2) and (3)** [EA + O]. PY write `F^N = Σ_{m=0}^{N} f^{[N]}_m σ^m`, with `f^{[N]}_m = [[φ^{(N−2)}_m, φ^{(N−1)}_m], [φ^{(N−1)}_m, φ^{(N)}_m]]` and `φ^{(N)}_m = binom((N+m)/2, m)` mod `p` for `m ≡ N (mod 2)`, and 0 otherwise. Applied at `N = 2j` with `p = 2`, the tests of PLAN §1 give the following.
- At the site `m = 2w` (`m ≡ N`, diagonal), the automorphism test is `φ^{(2j)}_{2w} ≠ 0 ≠ φ^{(2j−2)}_{2w}`. By Lucas, these are `binom(j+w, 2w)` and `binom(j+w−1, 2w)`, which is (2): "2w ≪ j + w and 2w ≪ j + w − 1".
- At `2w − v` with even `v = 2u` (diagonal), the whole-zero test is `φ^{(2j)}_{2w−2u} = 0 = φ^{(2j−2)}_{2w−2u}`. That is `binom(j+w−u, 2w−2u)` and `binom(j+w−u−1, 2w−2u)` both even: the first two clauses of (3).
- At `2w − v` with odd `v = 2u + 1` (antidiagonal), the whole-zero test is `φ^{(2j−1)}_{2w−2u−1} = binom(j+w−u−1, 2w−2u−1)` even: the third clause of (3).

So the site test agrees with PY's (2) and (3).

**Literature remark, not a discrepancy of the unit.** PY quantify (3) over "u ∈ (0...V]". For odd `v = 2u + 1 ∈ (0 … 2V]` the range is `u ∈ [0 … V−1]`, so as printed (3) omits `v = 1` and includes `v = 2V + 1`. The site test above uses the range `u ∈ [0 … V−1]`, which the instance below exercises at `u = 0`. Under PLAN §4 this is a literature finding, and the unit continues.

**One explicit instance** [EA]. Take `p = 2`, `V = 1`, so PY's `V = (0 … 2] = {1, 2}`, and `j = 4`, `w = 2` (site `4` of `F^8`).
- Automorphism: `φ^{(8)}_4 = binom(6, 4) = 15` and `φ^{(6)}_4 = binom(5, 4) = 5`, both odd.
- `v = 2`: `φ^{(8)}_2 = binom(5, 2) = 10` and `φ^{(6)}_2 = binom(4, 2) = 6`, both even.
- `v = 1`: `φ^{(7)}_3 = binom(5, 3) = 10`, even.

So `{4}` is `{1, 2}`-separating for `F^8`. This agrees with (2) and (3) by Lucas: `4 = 100₂ ≪ 6 = 110₂` and `4 ≪ 5 = 101₂`; `2 = 010₂ ≪̸ 5` and `2 ≪̸ 4`; `3 = 011₂ ≪̸ 5`.

**Lemma U on PY's sets.** For a nontrivial `χ` on Example 10 with support `U ⊂ ℤ`, `u₀ = min U` gives `V = (U − u₀) ∖ {0} ⊂ (0, ∞)`. Lemma U (§2.2) then turns PY's density-one families of separating sets for `F²` into diffusivity of `F²` and of `F`, which is PY's conclusion. No discrepancy arises.

**Whether Theorem R⁺'s mechanism specializes to Example 10** (reported, not voided). It does not. Step 1 of §4 needs `−e_1 + 2z ∈ S_{N∓1}`, that is `E + 2S = S_{2·}` with `−e_1 ∈ E`. In Example 10, `E = {1}` and `S_{2k} = 1 + 2S_k`, so the step fails. This agrees with P8 REPORT §7.2, whose case (a) needed `v = −1`.

### 1.2 C-G⁺ (countercontrol)

[EA] At G (`d = 1`, `Δ = T + T^{−1}`), with `V = {1}`, every automorphism site `w` has `g^{(N)}_{w−1} ≠ 0` for every `N ≥ 1` (P8 REPORT §1.2). So P8⁺ fails at G.
- Theorem R⁺ holds verbatim for `d = 1`: there, `V_R = {e_1} = {1}`, and steps (3b) and (4b) are vacuous. Its conclusion at G is the known answer.
- No argument in this report proves P8⁺, at T or at G, so the VOID criterion ("an argument of the report would also prove P8⁺ at G") is not met.
- The step of L4⁺ that fails at G is the existence of any separating site. At T it fails too, for `V_R` (§4). The distinguishing property the plan required of a proof, `d ≥ 2`, does not separate T from G for this question.

### 1.3 C-R and C-A (countercontrols)

[EA] The report constructs no separating site for any `V ⊇ E⁺`. In particular it yields no `E`-separating site, consistent with Theorem R (C-R). It uses no odd-`N` antidiagonal site (C-A): Step 1 of §4 re-derives that such sites fail for `v = e_1`.

### 1.4 C-W3 (positive instance)

[EA] At `N = 3` with `V = {e_1}`:
- `g_{±e_2} = diag(s_2(±e_2), s_4(±e_2)) = diag(1, 1)`. Here `E ⊂ S_4`, since `−e = e + 2(−e) ∈ E + 2E` (C-HAND).
- `g_{±e_2 − e_1} = antidiag(s_3(±e_2 − e_1))`, with `s_3(±e_2 − e_1) = 0`, since `S_3 = {0} ⊔ 2E`.

The same holds for `±e_3` by symmetry. The site test accepts `W = {±e_2, ±e_3}`. These sites fail for `v = e_2` and `v = e_3` (Step 1 of §4), which are not in `{e_1}`.

## 2. Lemmas S and U (written first, PLAN §3)

### 2.1 Lemma S. PROVED [EA]

- `Δ` is invariant under `T_j ↦ T_j^{−1}` and under permutations of the variables. The recursion for `s_n` is preserved, so each `s_n` and each `g^{(N)}` is invariant under every signed permutation `γ` of the coordinates: `g^{(N)}_{γm} = g^{(N)}_m`. In particular `g^{(N)}_{−m} = g^{(N)}_m`.
- Hence `W` is `V`-separating for `F^N` iff `γW` is `γV`-separating.
- A lexicographic order built from another coordinate order and other signs has positive half-space `γH` for some signed permutation `γ`. So P8⁺(F^K) for `γH` is equivalent to P8⁺(F^K) for `H`.
- The other shift convention replaces `g_m` by `g_{−m}`, which is the case `γ = −1`.

### 2.2 Lemma U. PROVED [PD, a reproduction of PY II's proof of Proposition 8 and of its remark on powers, [O] p. 9]

*Statement.* If P8⁺(F^K) holds for some `K ≥ 1`, then `F` is diffusive.

**(U1) Rank bound.**
- A nontrivial character of `𝒜^{ℤ³}` is `χ(a) = Π_{u ∈ U} χ_u(a_u)`, with `U` finite and nonempty and each `χ_u` a nontrivial character of `𝒜` [O, standard].
- With `(F^N a)_n = Σ_m g_m a_{n+m}`, write `χ ∘ F^N(a) = Π_u Π_m χ_u(g_m a_{u+m}) = Π_x ψ_x(a_x)`, where `ψ_x = Π_{u ∈ U} χ_u ∘ g_{x−u}`. So `rank[χ ∘ F^N] = card{x : ψ_x ≠ 1}`.
- Let `u₀` be the lexicographic minimum of `U`. The order is total and translation-invariant, so `V := (U − u₀) ∖ {0} ⊂ H`.
- Let `W` be `V`-separating for `F^N`. For `w ∈ W` and `x = u₀ + w`, each `u ≠ u₀` gives `g_{x−u} = g_{w−(u−u₀)} = 0`, so `ψ_x = χ_{u₀} ∘ g_w`. That character is nontrivial, because `g_w` is bijective.
- Distinct `w` give distinct `x`. Hence `rank[χ ∘ F^N] ≥ card W`.

**(U2) One density-one set.**
- Fix `χ` and its `V`, and let `r(j) = rank[χ ∘ F^{Kj}]`. By (U1), `B_R := {j : r(j) ≤ R}` is contained in `ℕ ∖ J⁺_K(V;R)`, so it has density 0. Also `B_R ⊂ B_{R+1}`.
- Choose `X_1 < X_2 < …` such that `#(B_R ∩ [0, X)) ≤ X/R` for all `X ≥ X_R`. Let `B = ∪_R (B_R ∩ [X_R, X_{R+1}))`.
- For `X ∈ [X_R, X_{R+1})`: `B ∩ [0, X) ⊂ [0, X_1) ∪ B_R`, so `#(B ∩ [0, X)) ≤ X_1 + X/R`. Hence `B` has density 0.
- On `J := ℕ ∖ B`, a `j ∈ [X_R, X_{R+1})` has `r(j) > R`. So `r(j) → ∞` along `J`.

**(U3) From `F^K` to `F`.**
- `det M = −1 = 1` is a unit of `R`, and `M^{−1} = [[Δ, 1], [1, 0]]`. So `F` is an invertible LCA, and for `0 ≤ r < K`, `χ_r := χ ∘ F^r` is a nontrivial character.
- `F^{Kj+r} = F^r ∘ F^{Kj}`, so `χ ∘ F^{Kj+r} = χ_r ∘ F^{Kj}`. (U2) applied to each `χ_r` gives density-one sets `J_r` with rank tending to infinity.
- `J := ∪_{r<K} (K J_r + r)` has density 1 in `ℕ`, and `rank[χ ∘ F^n] → ∞` along it. ∎

Lemma U is not used by the verdict (rule 3(a)). Its status is recorded for link 1 and for rule 3(b).

## 3. The doubling lemma, and O1, O2 and the hand checks re-derived

**Conventions.** As in P8 REPORT §2: `R = 𝔽₂[T_j^{±1}]`, `S_n = supp s_n`, `S_n` lies in the parity class `n − 1` (L0), `E = −E`, and `x ≡ y` means congruence mod `2ℤ³`.

### 3.1 Lemma D (doubling). PROVED [EA]

For `k ≥ 1` and `x ∈ ℤ³`:
- **(i)** If `x` has at least two odd coordinates, then `g^{(2k)}_x = 0`.
- **(ii)** `g^{(2k)}_{2y} = 0` iff `g^{(k)}_y = 0`, and `g^{(2k)}_{2y} ∈ Aut(𝒜)` iff `g^{(k)}_y ∈ Aut(𝒜)`.
- **(iii)** If `x = e_i + 2y`, then `g^{(2k)}_x = antidiag(t, t)` with `t = s_k(y) + s_k(y + e_i)`. At most one of the two terms is nonzero. So `g^{(2k)}_x ≠ 0` iff `g^{(2k)}_x ∈ Aut(𝒜)` iff `{y, y + e_i} ∩ S_k ≠ ∅`.

*Proof.*
- By L1, `s_{2k} = Δ s_k²`, `s_{2k−1} = s_{k−1}² + s_k²` and `s_{2k+1} = s_k² + s_{k+1}²`. By L2, `s_{2k±1}` are supported in `2ℤ³`, and `s_{2k}` in `∪_i (e_i + 2ℤ³)`. This gives (i).
- (ii) `2y` has even parity, so `g^{(2k)}_{2y} = diag(s_{k−1}(y) + s_k(y), s_k(y) + s_{k+1}(y))`.
  - If `|y|_1 ≡ k − 1`, then `s_{k±1}(y) = 0`. The matrix is `diag(s_k(y), s_k(y))`, while `g^{(k)}_y = antidiag(s_k(y), s_k(y))`.
  - If `|y|_1 ≡ k`, then `s_k(y) = 0`, and the matrix equals `g^{(k)}_y = diag(s_{k−1}(y), s_{k+1}(y))`.

  In both cases the matrix is zero, or invertible, exactly when `g^{(k)}_y` is.
- (iii) `x` has odd parity, so the coefficient is antidiagonal with entry `s_{2k}(x) = Σ_{e ∈ E} s_k²(x − e)`. `x − e ∈ 2ℤ³` only for `e = ±e_i`, with `(x − e_i)/2 = y` and `(x + e_i)/2 = y + e_i`. These have opposite parities, and `S_k` lies in one class. ∎

Lemma D restates L3′ in a form that compares `F^{2k}` with `F^k` directly.

### 3.2 O1 re-derived [EA]: odd `N`, `V ⊇ E⁺`

Let `N = 2k + 1`.
- **Antidiagonal sites, case (a).** `w ∈ S_{2k+1} = 2S_k ⊔ 2S_{k+1}`, so `w = 2z`. Then `w − e_1 = −e_1 + 2z ∈ E + 2S_k = S_{2k}` or `E + 2S_{k+1} = S_{2k+2}`. Since `|w − e_1|_1 ≡ N`, a diagonal entry is nonzero. For `k = 0`: `w = 0`, and `−e_1 ∈ S_2`.
- **Diagonal sites, case (b).** For `k = 0`, `S_0 = ∅` and there are none. For `k ≥ 1`, `w ∈ S_{2k} ∩ S_{2k+2}`, so `w = e + 2m = e″ + 2m″` with `m ∈ S_k` and `m″ ∈ S_{k+1}`.
  - `e − e″ ∈ 2ℤ³` forces `e″ = ±e`. `e″ = e` would give `m = m″`, against parity. So `e″ = −e` and `m″ = m + e`.
  - Then `w − e = 2m ∈ S_{2k+1}` and `w + e = 2m″ ∈ S_{2k+1}`. Both are antidiagonal positions, both nonzero, and one of `±e` is in `E⁺`.

So for `V ⊇ E⁺`, no odd `N` has a separating site. This is the reviewer's derivation, confirmed.

### 3.3 O2 re-derived [EA]: even `N = 2k`, `V ⊇ E⁺`

**Lemma Dg (no diagonal sites). PROVED [EA].** For every `n ≥ 1`, no diagonal automorphism site of `F^n` is `E⁺`-separating.

*Proof*, by strong induction on `n`.
- **`n` odd.** §3.2, case (b).
- **`n = 2k`.** A diagonal site has `w ∈ S_{2k−1} ∩ S_{2k+1} ⊂ 2ℤ³`, so `w = 2z`, and `g^{(k)}_z` is an automorphism by D(ii). For `v = e_i`, `w − e_i = e_i + 2(z − e_i)`. By D(iii) its coefficient vanishes iff `z ∉ S_k` and `z − e_i ∉ S_k`.
  - If `z` is an antidiagonal site of `F^k`, then `z ∈ S_k` and the site fails. This is the binding half of case (d).
  - Otherwise `z` is a diagonal site of `F^k`. Its condition `z − e_i ∉ S_k` for every `i` says `g^{(k)}_{z−e_i} = 0`, since `z − e_i` has antidiagonal parity at level `k`. So `z` is a diagonal `E⁺`-separating site of `F^k`, against the induction hypothesis. ∎

**Antidiagonal sites, case (c).** `w ∈ S_{2k}` has odd parity, and by D(iii) `w ≡ e_i` for a unique `i`. Exactly one of `y` and `y + e_i` (with `w = e_i + 2y`) lies in `S_k`; call it `m`, so `w = ε + 2m` with `ε ∈ {±e_i}` and `m ∈ S_k`.
- If `ε = e_i`, then `w − e_i = 2m`, and `g^{(2k)}_{2m} ≠ 0` by D(ii), since `m ∈ S_k`. So `ε = −e_i ∈ −E⁺`.
- `w − e_i = 2(m − e_i)` vanishes iff `g^{(k)}_{m−e_i} = 0`, that is, `m − e_i ∉ S_{k−1} ∪ S_{k+1}`. This is the reviewer's condition `m + e ∉ S_{k−1} ∪ S_{k+1}`.
- For `j ≠ i`, `w − e_j` has two odd coordinates, so its coefficient vanishes (D(i)).

**Corollary (the mod 4 observation). PROVED [EA].** `E⁺`-separating sites of `F^N` exist only for `N ≡ 0 (mod 4)`.
- Odd `N` are excluded by §3.2.
- For `N = 2k` with `k` odd, every site is antidiagonal (Lemma Dg), with `m ∈ S_k = 2S_{(k−1)/2} ⊔ 2S_{(k+1)/2}`. Then `m − e_i ∈ E + 2S_{(k∓1)/2} = S_{k∓1}`, which is nonzero.

This proves, for every `N`, the finite-range observation disclosed in PLAN §10.

### 3.4 Hand checks of PLAN §10 re-checked [EA]

- **`N = 3`.** No `E⁺`-separating site (§3.2). Confirmed.
- **`N = 4`, `w = −e_1 + 2e_2`.**
  - Automorphism: `w = e_1 + 2(e_2 − e_1)`, and `e_2 ∈ S_2`, by D(iii).
  - `v = e_1`: `w − e_1 = 2(e_2 − e_1)`, and `g^{(2)}_{e_2−e_1} = diag(s_1, s_3)(e_2 − e_1) = 0`.
  - `v = e_2, e_3`: two odd coordinates, so zero.

  It is `E⁺`-separating: confirmed, a case (c) site with `m = e_2`. It is not `V_R`-separating: `w − (e_1 + e_2) = −2e_1 + e_2 = e_2 + 2(−e_1)`, with `−e_1 ∈ S_2`, so the coefficient is nonzero by D(iii).

## 4. Theorem R⁺ and the refutation

### Theorem R⁺. PROVED [EA + PD]

For every `N ≥ 1`, `F^N` at T has no nonempty `V_R`-separating set, where `V_R = {e_1, e_2, e_3, e_1 ± e_2, e_1 ± e_3} ⊂ H`.

*Proof.*

**Step 1 (odd `N`).** §3.2, since `E⁺ ⊂ V_R`.

**Step 2 (even `N`, diagonal sites).** Lemma Dg, since `E⁺ ⊂ V_R`.

**Step 3 (even `N = 2k`, antidiagonal sites).** By §3.3, `w = −e_i + 2m` with `m ∈ S_k`.
- **(3b) Axis.** If `i ∈ {2, 3}`, take `v = e_1 − e_i ∈ V_R`. Then `w − v = −e_1 + 2m = e_1 + 2(m − e_1)`, and the pair `{m − e_1, m}` meets `S_k` at `m`. So the coefficient is nonzero by D(iii). Hence `i = 1`, and `w = −e_1 + 2m`.
- **(3c) Conditions on `m`.**
  - `v = e_1`: `w − e_1 = 2(m − e_1)` vanishes iff `g^{(k)}_{m−e_1} = 0` (D(ii)).
  - `v = e_1 + σe_j`, with `j ∈ {2, 3}` and `σ = ±1`: `w − v = −2e_1 − σe_j + 2m ≡ e_j`. Its pair under D(iii) is `{m − e_1, m − e_1 − σe_j}`. `m − e_1` has parity `k`, so it is never in `S_k`, and the coefficient vanishes iff `m − e_1 − σe_j ∉ S_k`.
  - The two signs of `σ` give the two vectors `m − e_1 ± e_j`.

So a `V_R`-separating site of `F^{2k}` gives `Ψ(k)`: there is `m ∈ S_k` with
- (Ψ1) `m − e_1 ∉ S_{k−1} ∪ S_{k+1}`, and
- (Ψ2) `m − e_1 ± e_j ∉ S_k` for `j = 2, 3` and both signs.

**Step 4 (descent). Lemma P: `Ψ(k)` implies that `k` is even and `Ψ(k/2)` holds.** Let `m` witness `Ψ(k)`.
- **(4a) `k = 2l + 1` odd.** `m ∈ 2S_l ⊔ 2S_{l+1}`, so `m = 2y` and `m − e_1 = −e_1 + 2y ∈ S_{2l} ∪ S_{2l+2} = S_{k−1} ∪ S_{k+1}`. (Ψ1) fails. For `l = 0`: `m = 0`, and `−e_1 ∈ S_2`.
- **(4b) `k = 2l` with `l ≥ 1`.** By L3′, `m = e′ + 2p` with a unique `e′ ∈ E` and `p ∈ S_l`.
  - *`e′ = e_1`.* Then `m − e_1 = 2p`, and `g^{(2l)}_{2p} ≠ 0` by D(ii). (Ψ1) fails.
  - *`e′ = τe_{i′}` with `i′ ∈ {2, 3}`.* Take `j = i′` and the sign `−τ` in (Ψ2). Then `m − e_1 − τe_{i′} = −e_1 + 2p = e_1 + 2(p − e_1)`, whose pair `{p − e_1, p}` meets `S_l` at `p`. So it lies in `S_{2l}`, and (Ψ2) fails.
  - *`e′ = −e_1`*, so `m = −e_1 + 2p`.
    - (Ψ1) at level `k` reads `g^{(2l)}_{2(p−e_1)} = 0`. By D(ii) that is `g^{(l)}_{p−e_1} = 0`, which is (Ψ1) for `p` at level `l`.
    - (Ψ2) at level `k`: `m − e_1 + σe_j = −2e_1 + σe_j + 2p ≡ e_j`. By D(iii) it lies outside `S_{2l}` iff both points of the pair `{p − e_1, p − e_1 + σe_j}` lie outside `S_l`. In particular `p − e_1 + σe_j ∉ S_l`, which is (Ψ2) for `p` at level `l`.

    So `p ∈ S_l` witnesses `Ψ(l)`. ∎ (Lemma P)

**Step 5.** Let `k = 2^a k₀` with `k₀` odd. Lemma P applied `a` times gives `Ψ(k₀)`, which (4a) excludes. So `Ψ(k)` is false for every `k ≥ 1`, and no even `N` has a `V_R`-separating antidiagonal site. With Steps 1 and 2, no `N ≥ 1` has any `V_R`-separating site. ∎

**What each vector of `V_R` does.**
- `E⁺`: odd `N` (Step 1), diagonal sites (Step 2), and the sign of `ε` (Step 3).
- `e_1 − e_2` and `e_1 − e_3`: confine the axis to 1 (3b).
- `e_1 ± e_2` and `e_1 ± e_3`: (Ψ2).

The one-sidedness of `H` is used visibly. `−e_1` is never needed, and the surviving sign `ε = −e_1` is excluded only through the descent.

**The refutation, for every `K`** [EA]. For `K ≥ 1` and `j ≥ 1`, `N = Kj ≥ 1`, so by Theorem R⁺ `F^{Kj}` has no nonempty `V_R`-separating set. With `R = 0`, `J⁺_K(V_R; 0) ⊂ {0}`. Its complement in `ℕ` has density 1, and P8⁺(F^K) fails. This holds for every `K`, so P8⁺ fails.

**L4⁺ status: REFUTED at `V_R`.** No constrained pattern family exists for `V = V_R` and any `R ≥ 0`. Every cofinal family `V_k ⊂ H` eventually contains `V_R` and inherits the failure.

## 5. Decision rule (PLAN §6, first match)

1. **VOID:** no. Every control is green (§1), and PROVED-P8⁺ and NON-DIFFUSIVE are not both claimed.
2. **PROVED-P8⁺:** no. P8⁺ is false (Theorem R⁺).
3. **REFUTED-P8⁺:** yes, by (a). There is an explicit failure for every `K ≥ 1`, with `V_K = V_R` and `R_K = 0` (§4). (b) does not apply: the slot is empty.

The verdict is REFUTED-P8⁺, with the rule 3(a) consequence quoted in §0.

**Link statuses** (PLAN §2), recorded although only rule 3(a)'s consequence applies:
- Link 1 (Lemma U): PROVED [PD], and unused.
- Links 2 and 3: not reached.

## 6. Skepticism pass (§A.31, PLAN §5)

### 6.1 Direction and hypotheses [EA]

- Every exclusion shows a coefficient nonzero by exhibiting one nonzero entry. That is the correct direction.
- Every step uses only necessary conditions for a site to be separating. Conditions (Ψ1) and (Ψ2) are derived as consequences of separation, and each descent step uses one implication only.
- The automorphism property enters only through membership: `w ∈ S_{2k}`, or `w ∈ S_{N−1} ∩ S_{N+1}`.
- No premise outside L0–L3, L3′ and Lemma D enters, and Lemma D is exact algebra from L1 and L2.
- The single structural property beyond L3 is `E = −E`, used in D(iii) through the pair `{y, y + e_i}`.

### 6.2 Plan requirements

- **The whole coefficient.** Each nonvanishing claim exhibits a nonzero entry. Each vanishing claim used in (3c) and (4b) is derived from the whole coefficient by Lemma D, which handles both diagonal entries at once.
- **Density.** Natural density, for each `(V, R)`. The single `V = V_R` with `R = 0` suffices for a refutation, and the failure holds at every `j ≥ 1`.
- **Reductions.** Only (s), in the scope statement. Neither (a⁺) nor (b) is used by the refutation.
- **Shift convention.** The same in Lemma U and in the site test, and matched to PY (§1.1).
- **Controls.** All green (§1).
- **Every `K`.** Yes. The refutation holds for every `N ≥ 1`.
- **Scope.** The conclusion is stated for T. §4 is valid for every `d ≥ 1`, and at `d = 1` it gives the known answer at G (C-G⁺).

### 6.3 Cross-checks

- The mod 4 corollary (§3.3) agrees with the reviewer's disclosed observation for `N ≤ 32`, which this report uses only as a cross-check.
- The `N = 4` `E⁺`-separating site is killed exactly as §4 says.
- Theorem R⁺ does not overreach to contradict PY's diffusive Example 10. Its first step fails there (§1.1), because Example 10's `E = {1}` is not symmetric.
- **`Ψ(4)` by hand.** By (4b), `m = −e_1 + 2p` with `p ∈ E`. (Ψ1) excludes `p = ±e_1`. For `p = τe_j`, (Ψ2) fails at `−2e_1 + τe_j = τe_j + 2(−e_1) ∈ S_4`. This agrees with the descent `Ψ(4) ⇒ Ψ(2) ⇒ Ψ(1)`, and `Ψ(1)` fails at `−e_1 ∈ S_2`.

### 6.4 What the refutation does not reach

- PY's proof of Proposition 8 lets `u₀ ∈ U` be any point of the character's support. P8⁺ fixes the rule "`u₀` = the lexicographic minimum" (PLAN §1), and by Lemma S every signed-coordinate variant of it.
- A rule that picks `u₀` differently for each `U` (for example, an extreme point of `U` in a direction depending on `U`) gives a different sufficient condition. Theorem R⁺ does not decide it.
- Theorem R⁺ and Theorem R exclude every `u₀` for which `U − u₀` contains `E`, or an image `γV_R` under a signed permutation. Such an image needs two-sided offsets `e_a ± e_b` along both axes other than a distinguished one.
- For a corner point of a box `U` (the offsets lie in a closed orthant), `U − u₀` contains no such set. Whether a corner-type rule satisfies Proposition 8's mechanism is open [C: not examined]. It is recorded here as an open question, not as a claim.
- Two facts bear on it. `E⁺` lies in the closed positive orthant, so any `V ⊇ E⁺` produced by a corner or orthant rule inherits Lemma Dg and the mod 4 corollary: such a route has no separating site at `N ≢ 0 (mod 4)` and needs `K ≡ 0 (mod 4)` [PD]. It is not established that every finite `U` has a `u₀` with `U − u₀` in a closed orthant; that is part of the open question [C]. Neither fact shows that the route works.

### 6.5 §A.31 classification

**NEW.**
- (i) The one-sided form P8⁺ of Proposition 8's hypothesis fails at T for every `N ≥ 1`, with a fixed seven-element `V_R ⊂ H`, by a descent through the doubling Lemma D. This closes the route PLAN §1(a) permitted.
- (ii) For `V ⊇ E⁺`, no diagonal site is ever separating (Lemma Dg), and separating sites exist only at `N ≡ 0 (mod 4)`. This proves the disclosed finite-range observation.

**Assumption-watch marker.** Inherited from P8: a cited theorem's stated hypothesis may exceed what its proof consumes. Refined here: the proof of Proposition 8 consumes a choice of `u₀` for each `U`. Fixing that choice by a half-space rule is itself a hypothesis, and it is the one refuted. The remaining freedom, a choice of `u₀` depending on `U`, is the only part of PY's route left undecided.

## 7. Separate slot (PLAN §7)

Empty. No DIFFUSIVE-DIRECT, NON-DIFFUSIVE, NON-HAAR-LIMIT-POINTS or OTHER result is established.
- Theorem R⁺ concerns separating sets, not ranks. It exhibits no character with bounded rank on a set of positive upper density.
- Rule 3(b) therefore does not apply, and the verdict rests on rule 3(a) alone.

## 8. Computation and E-ENUM

None was run. One bounded enumeration was attempted as a disclosed cross-check; the permission system refused it, it did not run, and nothing here rests on it. E-ENUM was not needed: the work did not stall at a combinatorial obstacle, and the refutation is a paper derivation. E-ENUM stays unauthorized.

## 9. What this report does not establish

- It does not establish that `F` at T is not diffusive, or that A3 limits are non-Haar or fail to exist. "Refuting a sufficient condition does not refute the conclusion it would have established" (#914 c.7280089613).
- It establishes no convergence or non-convergence to Haar.
- It does not decide Proposition 8's mechanism under a choice of `u₀` that depends on `U` (§6.4).
- It establishes no physical premise. It changes no manuscript, nothing about R6, and nothing about Kari–Taati's conserved-density question.
- Beyond Theorem R⁺ (valid for every `d ≥ 1`) and Lemma D, it establishes nothing at `d = 2`, at G, for `q ≠ 2` or `α ≠ 1`, or for the rounded rule.
- It is a model-written paper derivation, not kernel-checked, awaiting independent review.

**Planning note.** MIX-PHYS was deferred until P8⁺ reports (#914 c.7280802292). This report meets that condition once it is accepted.

## 10. Invariant to checkpoint (PLAN §12), results

| Invariant | Checkpoint | Result |
|---|---|---|
| P8⁺, `H`, the shift convention and the reductions fixed before any argument | PLAN §1 reused unchanged; convention matched to PY in §1.1 | Held |
| Outcomes distinct; slot kept apart; failure never read as a negative | §0, §5, §7, §9 | Held: REFUTED-P8⁺ by rule 3(a); the slot is empty; diffusivity and Haar convergence are undecided |
| Each consequence link carries its own status | §5 | Held |
| Whole-coefficient zero, not one entry | Lemma D; §6.2 | Held |
| The argument fails at G and uses one-sidedness at T | C-G⁺, C-R; §4, what each vector of `V_R` does | No proof of P8⁺ exists; the separating-site step fails at G and at T; `V_R ⊂ H` is used |
| Positive control | C-EX10⁺ | Green; one literature remark on PY's quantifier range |
| P8 results reused, not re-proved | §1, §3 cite P8 REPORT sections; O1, O2 re-derived as the plan requires | Held |
| No computation or Lean | This report | Held |
| No new physical premise | §9 | Held |
| Size within budget | About 7 pages; each lemma under 2 pages | Held |
| Off-`main` support traced | §11 | Held |

## 11. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
|---|---|---|
| PLAN.md and EVIDENCE.md rev 1.1 at `2e97dee5` (branch `research/p8plus-914-20261130`) | Preregistration | Land with this report |
| P8 PLAN §1 at `ab365e20` | Objects and tests, reused via PLAN §1 | Support off `main`: a gap until #1675 lands; this report lands no earlier |
| P8 REPORT §2 at `91165c7b` (L0–L3, L3′) | Lemma D, §3, §4 | Support off `main`: a gap until #1675 lands |
| P8 REPORT §1 at `91165c7b` (reused controls; §1.2 for C-G⁺) | §1 | Support off `main`: a gap until #1675 lands |
| P8 REPORT §3, §7.2, §8 at `91165c7b` | C-R, C-A, C-W3 known answers; §1.1's comparison | Support off `main` for the known answers: a gap until #1675 lands. Theorem R⁺ does not use Theorem R |
| P8 PLAN §2 at `ab365e20` | The slot forms (§7) and links 2–3 | Provenance here: no link is reached and the slot is empty |
| A3-READ at `9ee5726e`; RECFORM-2 REPORT at `6796a9c3` | Rule 3(a) consequence text | Provenance: the consequence keeps their conditionals as they stand |
| Review of rev 0 at `6c8c2a28` (the reviewer's derivations and finite-range observation) | §3.2, §3.3, §6.3 | Provenance: the derivations are re-derived here; the observation is a cross-check, proved here as the mod 4 corollary |
| #914 c.7280723092, c.7280910024, c.7280089613, c.7280802292 | Authority, outcome definitions, E-ENUM status, MIX-PHYS | Provenance of authority |
| Pivato–Yassawi II, arXiv:math/0108083, pp. 8–10 | C-EX10⁺, Lemma U | External; support |
