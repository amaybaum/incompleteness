# ROOTED-INF under #1007: what carrier finiteness contributes to the one-time rooted family, report

**Standing.** Paper-only argument under the plan committed at `3f7eb7016051a730c22f6c0d7ae12a8a2e51944d` on `research/substate1-1007-20261130` (`PLAN.md` sha256 `7e0b3290c2fb8d6e8fa26a1fa2258342825810a97334c04ac2c8f22241c5fbcb`, `EVIDENCE.md` sha256 `ed641e42ac35822f2bd3708f2882b9adde881161408b00eb492dd54583429908`), accepted after an independent plan review (REVISE at `b9bb9a7f`, ACCEPT-WITH-NITS at `e2c01b02`, nits applied in rev 2). Authorization: owner `amaybaum`, #1007 c.7273092244 (2026-11-30T08:35:19Z). Writer: Claude. Base `main` `bfb66ac3`. Method: hand-checkable algebra only; no computation of any kind, no example found by search, no Lean, manuscript, census or registry change, no premise adopted. The plan's objects, hypotheses H-fin, H-ns, H-ip, statements, witnesses W1, W4, W6, controls C1–C5 and decision rule are used unchanged. This is the author's argument; an independent result review is required before any use. Revision r1: applies the five non-blocking nits of the result review of `0040aabe` (ACCEPT-WITH-NITS); no proof, control or verdict changes.

**Goal link (§A.47).** Item served: #1007 (Foundational), its preregistered control "P-indivisibility: the finite-recurrence route must be replaced or dropped", and the open item of A1-10 row F16 ("No asserted universal infinite-carrier all-time classification"). The unit decides (i) exactly which one-time rooted families `(Γ_t)` an infinite hidden carrier realizes when nothing beyond bijectivity of the update and a root-independent prior is imposed, and (ii) which finite-carrier constraints a measure-class hypothesis (H-ns) or an exact-law hypothesis (H-ip) restores on infinite carriers. Mathematical possibility only; physical selection of carrier, prior or update and operational realization are not addressed.

**Support layers.** [K] kernel theorem on `main`; [P-main] paper record on `main` with model review; [P-here] argued in this report; [O] standard external result, with hypotheses:
- [O-LS] Lusin–Souslin: a Borel injection between standard Borel spaces has Borel image and Borel inverse.
- [O-Rand] Randomization (Kallenberg, *Foundations of Modern Probability*): for a Borel probability `P` on a standard Borel space there is a Borel `g : [0,1] → S` with `g_*λ = P`.
- [O-Prod] A countable product of Borel probabilities on finite sets is a Borel probability on the (compact metrizable) product.
- [O-TV] For row-stochastic `Λ`, `d(pΛ, qΛ) ≤ d(p, q)` in total variation (the contraction cited at Main:121 and used in its overlap-and-return theorem, Main:145–147, kernel `pIndivisible_of_identity_return_of_overlap`).

**Notation (plan §1).** `V = ℤ/n`, `n ≥ 2`; realization `(H, ρ, φ)`; `X^a_t = π_V φ^t(a, h)`, `h ~ ρ`; `Γ_t(a, b) = ρ{h : π_V φ^t(a, h) = b}`; `m_ρ = c ⊗ ρ`; `P_σ(a, b) = [b = σa]`; row distance is total variation `d`.

## 0. Outcome

All controls C1–C5 reproduce their known answers (§1). The plan's rule (§4) gives **PERIODICITY-EXACT** (line 5), with all four qualifiers in their VERIFIED form.

| Statement | Verdict | Layer | Provenance label (plan) |
|---|---|---|---|
| T1⇒ | VERIFIED | [P-here] with [O-Rand] ([O-LS] not needed: the inverse is explicit, §2.1) | near-standard; new only in this combination (Egri et al. Prop. 16 via Main:564; Werndl 2009; Main `S_imp_D`; GLUE) |
| T1⇐ | VERIFIED | [P-here] | fact |
| T1c | VERIFIED | [P-here] | fact |
| T2⇐ | VERIFIED | [P-here]; finite case [K] `rootedMap_zero`, `rootedMap_isRowStochastic` | fact |
| T2⇒SB | VERIFIED | [P-here] | corollary of T1⇒; also proved directly (§2.4) |
| T2⇒C | VERIFIED | [P-here] | new |
| T2-fin | cited | [K] `finiteRootedRealizable_iff_pper` | prior |
| T2-pre | cited | [P-main] A1-10 §6 item 6 | prior |
| T3 | VERIFIED | [P-here], re-deriving O-P2G Lemma 2b [P-main] | new, elementary |
| T3b | VERIFIED | [P-here] | new (corpus-relative; not searched externally) |
| T4 | VERIFIED | [P-here] | new |
| T5 | VERIFIED | [P-here] on [K] `rootedMap_periodic`, `isPermMatrix_of_stochastic_inverse` | mostly an assembly |
| T6a | VERIFIED | [P-here] | fact |
| T6b | VERIFIED | [P-here] with [O-TV] | new |
| Converse of T3/T3b | not scored | — | open |

## 1. Controls

| Control | Known answer | Result |
|---|---|---|
| C1(a) | finite carrier, bijection, shared prior: rooted family periodic with `Γ_L = I` | Cited [K] `rootedMap_periodic`. **Green** |
| C1(b) | finite full-support separation (arc-b `result.md:113-121`) | Re-derived: if `ρ(h) > 0` for every `h`, `a ≠ a′` and `Γ_t(a, j) = Γ_t(a′, j) = 1`, then `π_V φ^t(a, h) = π_V φ^t(a′, h) = j` for **every** `h`, so the injection `φ^t` maps the `2|H|` states of `{a, a′} × H` into the `|H|` states of `{j} × H`: impossible for `|H| ≥ 1`. **Green** |
| C1(c) | swap `φ(x, h) = (h, x)` on `{0,1}²`, uniform prior: `Γ_1 = J/2`, `Γ_2 = I`, not P-divisible on `{0,1,2}` | `φ(a, h) = (h, a)`: `X_1 = h` uniform, `Γ_1 = J/2`; `φ² = id`: `Γ_2 = I`. For any `Λ`, `(J/2)Λ` has two equal rows, so it is not `I`. **Green** (direct computation, not through T5) |
| C2 VOID-bearing parts | (i) Bernoulli shift (`Γ_t = J/2`, A1-10 C−1), C−2 and REC-1 Prop. 3.3 are not PPer; (ii) `(I, swap, J/2, J/2, …)` has positive columns; (iii) W1 violates H-ns | (i) PPer with period `M` gives `Γ_M = Γ_0 = I`; C−1 has `Γ_M = J/2 ≠ I` for `M ≥ 1`; C−2 has `Γ_n ≠ I` for every `n ≥ 1` (`PREMISE-LADDER.md:139`); the rotation has `Γ_t ≠ I` for every `t ≥ 1` (REC-1 Prop. 3.3). (ii) `I` and `swap` have one entry 1 in each column; `J/2` is positive. (iii) `m_ρ` is carried by `{m = 0, k = 0}`; `φ` sends clock `k` to `k + 1`, so `φ_*m_ρ({k = 1}) = m_ρ({k = 0}) = n > 0 = m_ρ({k = 1})`: `φ_*m_ρ` is not `≪ m_ρ`. **Green** |
| C2, W1 part (scored under T2⇒C) | W1 realizes `(I, swap, J/2, …)` | The family is RS; T2⇒C (§2.5) realizes every RS family (here `f_1(a, ·) ≡ a + 1`, `f_t(a, ·)` fair for `t ≥ 2`). Holds |
| C3 | under H-ip(u) every `Γ_t` is doubly stochastic (R1-INF Lemma 8, [P-main], #1431 c.7025386849, c.7025429258), so no deterministic collision; W4 violates H-ip(u) | Lemma 8 restated: `Σ_a Γ_t(a, b) = n (u⊗ρ)(π_V∘φ^t = b) = n (u⊗ρ)(π_V = b) = 1`; a collision `Γ_t(a, b) = Γ_t(a′, b) = 1` gives column sum `≥ 2`. W4: `(c⊗λ)(φ^{−1}({0} × A)) = λ(2A ∩ [0,1)) + λ((2A − 1) ∩ [0,1)) = 2λ(A)` for Borel `A ⊆ [0,1)`, so the push-forward has density 2 on `{0} × H` and `u⊗λ` is not invariant. **Green** |
| C4 | swap with prior `δ_0`: a zero column | `φ(a, 0) = (0, a)`: `X_1 = 0` from both roots, column 1 of `Γ_1` is zero, while under the uniform prior (C1(c)) no column is zero. **Green** |
| C5 | W6 with i.i.d. Bernoulli(1/2): `Γ_t = J/2` for `t ≥ 1` (A1-10 C−1) | By §2.10, `X_t = a ⊕ N_0 ⊕ N_t`; for `t ≥ 1`, `N_0 ⊕ N_t` is a fair bit, so `Γ_t(a, ·)` is uniform. **Green** |

No control failed; rule line 1 (VOID) is not matched.

## 2. Statements

### 2.1 T1⇒ (∀ families `(P_a)` with `P_a(X_0 = a) = 1`: a realization with `P^R_a = P_a`) [P-here]

*Path map.* `V^ℕ` is compact metrizable, hence standard Borel. By [O-Rand] take Borel `g_a : [0,1] → V^ℕ` with `(g_a)_*λ = P_a`. Put `f(a, u) := g_a(u)` if `g_a(u)_0 = a`, and `f(a, u) := (a, a, a, …)` otherwise. The modified set `{u : g_a(u)_0 ≠ a}` is Borel and λ-null since `P_a(X_0 = a) = 1`, so `f(a, ·)_*λ = P_a` and `f(a, u)_0 = a` for every `u`. Write `f_t(a, u) := f(a, u)_t` (Borel in `u`).

*W1.* `H = V × ℤ × [0,1]` (points `(m, k, u)`), `ρ = δ_{m=0} ⊗ δ_{k=0} ⊗ λ`. For each `k, u` define `B_{k,u}` on `V × V`:
- `k = 0`: `(x, m) ↦ (m + f_1(x + m, u), x + m)`. It is a bijection with inverse `(x′, m′) ↦ (m′ − m, m)` where `m = x′ − f_1(m′, u)`: from the second component `x + m = m′`, then the first gives `x′ = m + f_1(m′, u)`.
- `k ≥ 1`: `(x, m) ↦ (x + f_{k+1}(m, u) − f_k(m, u), m)`, a translation in `x` for each `m`.
- `k ≤ −1`: the identity.

`φ(x, m, k, u) := (B_{k,u}(x, m), k + 1, u)`, with inverse `(x′, m′, k′, u) ↦ (B_{k′−1,u}^{−1}(x′, m′), k′ − 1, u)`. On each set `{k} × V × V × [0,1]` the map is built from finitely many Borel functions of `u` on the finite set `V × V`, so `φ` and its inverse are Borel (countable union of Borel pieces).

*Induction.* For every `u` and `t ≥ 1`, `φ^t(a, 0, 0, u) = (f_t(a, u), a, t, u)`. At `t = 1`: `B_{0,u}(a, 0) = (0 + f_1(a, u), a)`. From `t` to `t + 1` (`k = t ≥ 1`): `B_{t,u}(f_t(a, u), a) = (f_{t+1}(a, u), a)`. At `t = 0` the visible coordinate is `a = f_0(a, u)`. Hence `(X^a_t)_t = f(a, u)` with `u ~ λ`, and `P^R_a = P_a`. **VERIFIED.**

### 2.2 T1⇐ [P-here]
`X^a_0 = π_V(a, h) = a`. **VERIFIED.**

### 2.3 T1c [P-here]
If `H` is countable, `ρ = Σ_h ρ(h) δ_h`, so `P^R_a = Σ_h ρ(h) δ_{(π_V φ^t(a, h))_t}` is purely atomic. The fair i.i.d. family gives each path probability at most `2^{−t}` for every `t`, hence 0: it has no atoms and no countable-carrier realization; it is realized on a standard Borel carrier by T1⇒. **VERIFIED.**

### 2.4 T2⇐ and T2⇒SB [P-here]
*T2⇐.* `Γ_0(a, b) = ρ{h : a = b} = [a = b]`; entries are nonnegative and `Σ_b Γ_t(a, b) = ρ(H) = 1`. **VERIFIED.**

*T2⇒SB.* As a corollary of T1⇒ with `P_a = δ_a ⊗ ⊗_{t≥1} Γ_t(a, ·)` ([O-Prod]). Directly, without [O-Rand]: W1 with `U = [0,1]` and quantile maps. Fix an order `v_1, …, v_n` of `V`; set `f_t(a, u) := v_j` for the least `j` with `u < Σ_{i≤j} Γ_t(a, v_i)` (and `v_n` if none), `f_0(a, u) := a`. Each `f_t(a, ·)` is a Borel step function with `λ{f_t(a, ·) = b} = Γ_t(a, b)`. The induction of §2.1 uses only the `f_t`, not a path law, so `Γ^R_t = Γ_t` for every `t`. **VERIFIED.**

### 2.5 T2⇒C [P-here]
`U = ℕ^{n−1}`, `ν = δ^{⊗(n−1)}` with `δ(j) = 2^{−j−1}`. For `c ∈ [0,1]` fix a binary expansion `c = Σ_j d_j 2^{−j−1}` and put `A(c) = {j : d_j = 1}` (`A(1) = ℕ`); then `δ(A(c)) = c`.

For a probability vector `π` on `(v_1, …, v_n)`, put `r_j = 1 − Σ_{i<j} π_i` and `c_j = π_j / r_j` if `r_j > 0`, else `c_j = 0` (`j ≤ n − 1`). Set `F_π(u) := v_j` for the least `j ≤ n − 1` with `u_j ∈ A(c_j)`, else `v_n`. By independence of the coordinates, `ν(F_π = v_j) = Π_{i<j}(1 − c_i) c_j` and `ν(F_π = v_n) = Π_{i<n}(1 − c_i)`. While `r_i > 0`, `1 − c_i = r_{i+1}/r_i`, so the product telescopes to `r_j` (`r_1 = 1`), giving `π_j` and `r_n = π_n`. If `r_{i_0} = 0` for a first `i_0` (necessarily `i_0 ≥ 2`), then `π_i = 0` for `i ≥ i_0`, and the factor `1 − c_{i_0−1} = r_{i_0}/r_{i_0−1} = 0` makes every later probability zero, while the terms for `j ≤ i_0` are as before (the term `j = i_0` equals `r_{i_0} c_{i_0} = 0`).

Set `f_t(a, ·) := F_{Γ_t(a,·)}` for `t ≥ 1`, `f_0(a, ·) := a`. W1 on the countable discrete `H = V × ℤ × ℕ^{n−1}` with `ρ = δ_{m=0} ⊗ δ_{k=0} ⊗ ν` is a bijection (§2.1), measurable trivially, and by the §2.1 induction `Γ^R_t(a, b) = ν{f_t(a, ·) = b} = Γ_t(a, b)`. **VERIFIED.**

*T2-fin, T2-pre: cited.* Finite carrier ⇔ PPer [K]; padding by `([0,1], λ, id)` leaves every `Γ_t` unchanged and gives an uncountable carrier; every finite prefix of an RS family is a prefix of a PPer family [P-main].

### 2.6 T3 [P-here]
Under H-ns, `φ^t_* m_ρ ~ m_ρ` for every `t ≥ 0` (re-deriving O-P2G Lemma 2b), by induction. (≪) If `m(A) = 0` then `φ_*m(A) = 0`, i.e. `m(φ^{−1}A) = 0`, so by hypothesis `φ^t_*m(φ^{−1}A) = 0`, i.e. `φ^{t+1}_*m(A) = 0`. (≫) If `φ^{t+1}_*m(A) = φ^t_*m(φ^{−1}A) = 0`, then by hypothesis `m(φ^{−1}A) = 0`, i.e. `φ_*m(A) = 0`, so `m(A) = 0`.

Column sums: `Σ_a Γ_t(a, b) = m_ρ(φ^{−t}({b} × H)) = φ^t_*m_ρ({b} × H) > 0`, since `m_ρ({b} × H) = 1` and `m_ρ ≪ φ^t_*m_ρ`. For `|V| = 2`, `Γ_t(a, b) = Γ_t(a′, b) = 1` with `a ≠ a′` would make the other column sum zero. **VERIFIED.**

### 2.7 T3b [P-here]
Let `Γ_s = P_σ`, `s ≥ 1`. Put `E := {y : π_V φ^s(y) ≠ σ π_V(y)}`, Borel. `Γ_s = P_σ` says `ρ(E_a) = 0` for every root `a`, so `m_ρ(E) = 0`. For `t ≥ 0`, `ρ{h : φ^t(a, h) ∈ E} ≤ m_ρ(φ^{−t}E) = φ^t_*m_ρ(E) = 0`, using `φ^t_*m_ρ ≪ m_ρ`, which follows from `φ_*m_ρ ≪ m_ρ` by the (≪) induction of §2.6 (the only direction used). Off that null set `π_V φ^{t+s}(a, h) = σ(π_V φ^t(a, h))`, so `Γ_{t+s}(a, b) = Γ_t(a, σ^{−1}b) = Σ_c Γ_t(a, c)[b = σc] = (Γ_t P_σ)(a, b)`. Iterating, `Γ_{t+ks} = Γ_t P_σ^k`; with `M = s · ord σ ≥ 1`, `Γ_{t+M} = Γ_t`, and with T2⇐ this is PPer(Γ).

Consistency: in C2's family `Γ_1 = swap` would force `Γ_2 = Γ_1 · swap = I ≠ J/2`, so it has no H-ns realization; W1 realizes it and violates H-ns (C2), as it must. In C1(c), `Γ_2 = I = P_id` gives period 2, consistent. **VERIFIED.**

*§A.31.* Favourable reading: "a measure-class hypothesis restores periodicity". It holds only when an exact permutation time exists; the H-ip-invariant examples C−1, the rotation and W6 under `ρ` have no `s ≥ 1` with `Γ_s` a permutation, and T3b says nothing about them and supplies no `Γ_n = I`.

### 2.8 T4 (every `|V| ≥ 3`) [P-here]
W4 maps `V × [0,1)` onto the disjoint pieces `{0} × [0, 1/2)`, `{0} × [1/2, 1)`, `{1} × [0,1)`, `{2} × [0,1)` and `{v} × [0,1)` (`v ≥ 3`), each by an affine bijection; it is a Borel bijection with Borel inverse. For `ρ′ = gλ` with `g > 0` λ-a.e., the push-forward of `c ⊗ ρ′` has, relative to `c ⊗ λ`, density `2g(2y)` (`y < 1/2`) and `2g(2y − 1)` (`y ≥ 1/2`) on `{0} × H`, `g(y/2)/2` on `{1} × H`, `g((y+1)/2)/2` on `{2} × H`, and `g` on `{v} × H`; all are positive a.e., so `φ_*(c ⊗ ρ′) ~ c ⊗ λ ~ c ⊗ ρ′`: H-ns holds. `π_V φ(0, h) = π_V φ(1, h) = 0` for every `h`, so `Γ′_1(0, 0) = Γ′_1(1, 0) = 1`. Lebesgue measure has topological full support. Column sums of `Γ′_1` are `2`, `ρ′[0, 1/2)`, `ρ′[1/2, 1)` and `1` for each `v ≥ 3`, all positive, consistent with T3. **VERIFIED.**

### 2.9 T5 (finite `H`, `ρ′ ~ ρ`) [P-here on K]
On finite `H`, `ρ′ ~ ρ` means `supp ρ′ = supp ρ`. `Γ_t(a, b) = ρ(E_{tab})` is zero iff `E_{tab} ∩ supp ρ = ∅`, so the zero patterns agree. A row-stochastic matrix is a permutation matrix iff each row has exactly one nonzero entry, in distinct columns: a zero-pattern property.

(⇐) If every `Γ_t` is a permutation, for `s < t` the matrix `Λ = Γ_s^{−1}Γ_t = Γ_s^{T}Γ_t` is stochastic and `Γ_s Λ = Γ_t`. (⇒) Suppose all-time P-divisible and some `Γ_s`, `s ≥ 1`, not a permutation. By [K] `rootedMap_periodic` (any prior: the `RootedRealization` fields require only a nonnegative prior summing to 1, with no full-support condition, `RootedClassification.lean:332-335`) some `L ≥ 1` has `Γ_L = Γ_0 = I`; take `N = kL > s`. P-divisibility on `{0, …, N}` gives stochastic `Λ` with `Γ_s Λ = I`, and [K] `isPermMatrix_of_stochastic_inverse` makes `Γ_s` a permutation: contradiction.

So: all-time P-divisible under `ρ` ⇒ every `Γ_t` a permutation under `ρ` ⇒ (zero patterns) every `Γ′_t` a permutation ⇒ all-time P-divisible under `ρ′`; the converse chain is the same with `ρ, ρ′` exchanged. **VERIFIED.**

### 2.10 T6a and T6b [P-here]
*T6a.* `ρ(E) = 0 ⇔ ρ′(E) = 0`, so every `Γ_t` and `Γ′_t` have the same zero pattern. A row-stochastic matrix with diagonal zero pattern equals `I`, so `Γ_n = I ⇔ Γ′_n = I`; permutation status is a zero-pattern property (§2.9); the overlap `Γ_s(a, x) > 0, Γ_s(b, x) > 0` is a positivity condition. **VERIFIED.**

*T6b (W6).* `H = {0,1}^ℤ` is compact metrizable; `φ(x, N) = (x ⊕ N_0 ⊕ N_1, σN)` is continuous with continuous inverse `(x′, N′) ↦ (x′ ⊕ N′_{−1} ⊕ N′_0, σ^{−1}N′)`. The quantity `m := x ⊕ N_0` is conserved (`x′ ⊕ N′_0 = x ⊕ N_0 ⊕ N_1 ⊕ N_1`), so `X_t = m ⊕ N_t` and, from root `a`, `X_t = a ⊕ N_0 ⊕ N_t` for `t ≥ 1`. Thus `Γ_t` is the binary symmetric matrix with crossover `q_t = P(N_0 ≠ N_t)` and row distance `|1 − 2q_t|`.
- Under `ρ` (i.i.d. Bernoulli(1/4)): `q_t = 2 · (1/4)(3/4) = 3/8` for every `t ≥ 1`, so `Γ_t = Γ_1` for `t ≥ 1`; all-time P-divisible with `Λ_{0,t} = Γ_t`, `Λ_{s,t} = I` for `1 ≤ s < t`. H-ip(u): `σ` preserves `ρ` and, for fixed `N`, `x ↦ x ⊕ N_0 ⊕ N_1` preserves `u`, so `(u⊗ρ)(φ^{−1}A) = ∫ u(A_{σN}) ρ(dN) = ∫ u(A_{N′}) (σ_*ρ)(dN′) = (u⊗ρ)(A)`.
- Under `ρ′` (coordinate 1 Bernoulli(2/5)): `dρ′/dρ = g(N_1)` with `g(1) = 8/5`, `g(0) = 4/5`, so `ρ′ ~ ρ`. H-ns: `c⊗ρ′ ~ c⊗ρ = φ_*(c⊗ρ)`, and push-forward preserves equivalence, so `φ_*(c⊗ρ′) ~ φ_*(c⊗ρ) = c⊗ρ ~ c⊗ρ′`. `q′_1 = (1/4)(3/5) + (3/4)(2/5) = 9/20`, row distance `1/10`; `q′_2 = 3/8` (coordinates 0 and 2 unchanged), row distance `1/4`. By [O-TV] no stochastic `Λ` has `Γ′_2 = Γ′_1Λ`, since that would require `1/4 ≤ 1/10`; the family is not P-divisible on `{0, 1, 2}`. **VERIFIED.**

*§A.31.* T6a's favourable reading ("the exact overlap-and-return route survives on infinite carriers") transfers only conditions that already hold exactly; C2's rotation keeps `Γ_t ≠ I` for every `t ≥ 1` under every prior equivalent to Lebesgue: its `Γ_t`, `t ≥ 1`, are strictly positive (REC-1 Prop. 3.3), and by T6a the zero pattern, hence strict positivity, is the same under every equivalent prior.

## 3. Decision rule applied (plan §4, first match)

1. VOID: C1–C5 all green; not matched.
2. RS-PROPER: T2⇒SB VERIFIED; not matched.
3. RS-NOT-NECESSARY: T2⇐ VERIFIED; not matched.
4. GAP: neither T2⇐ nor T2⇒SB is GAP; not matched.
5. **PERIODICITY-EXACT:**

> At a finite interface with a hidden prior shared by every root and a Borel bijection, and with no further condition on prior or update, a one-time rooted family `(Γ_t)` is realizable on some standard Borel carrier if and only if `Γ_0 = I` and every `Γ_t` is row-stochastic; on a finite carrier if and only if in addition it is periodic [K]. In this setting the content of carrier finiteness visible in the one-time rooted family is periodicity, which no finite prefix decides. The statement does not cover H-ns, H-ip, full-support conditions, locality, translation invariance, the native update, or multi-time laws.

Qualifiers (each over VERIFIED statements only):
- **Countable carriers** (T2⇒C): the same class is realized on countable carriers.
- **Process laws** (T1⇒; T1c as a fact): every root-indexed family of all-time process laws is realized on a standard Borel carrier; countable carriers realize only purely atomic process laws (T1c).
- **Measure class** (T3, T3b, T4): under H-ns every column of every `Γ_t` is positive, and one permutation time `s ≥ 1` forces periodicity with period `s · ord σ`; for every `|V| ≥ 3` neither H-ns nor topological full support excludes two roots sent deterministically to one value, which H-ip(u) excludes (C3); for `|V| = 2` H-ns excludes it. Whether these constraints characterize the H-ns class is open.
- **P-divisibility** (T5, T6a, T6b): on finite carriers all-time P-divisibility of the rooted family depends only on the prior's measure class (its support); on infinite carriers the hypotheses of the exact overlap-and-return theorem depend only on the prior's measure class, while all-time P-divisibility does not, even under H-ns with one member satisfying H-ip(u).

## 4. Novelty record

- **Internal (§A.19):** scope, patterns and times in `EVIDENCE.md` §5 (2026-11-30, 08:38–08:47 UTC, rev 1 addition for T3b at 08:56 UTC; `papers/`, `book/`, `verification/` at `bfb66ac3`, and the O-ACC successor at `9a5b82ce`). Prior corpus, cited: finite classification, finite separation, prefix extension, Lemma 8, the non-periodic infinite controls, the stationary-law realization (GLUE). Not found on `main`: the rooted-class characterization on infinite carriers (T2⇒SB/T2⇒C), column positivity and permutation rigidity under a nonsingular update (T3, T3b), the infinite-carrier failure of the separation under the measure class (T4), and the class-dependence of rooted P-divisibility (T5 as an assembly, T6b).
- **External** (`EVIDENCE.md` §6, bibliographic records only): nearest prior for T1⇒ is Werndl 2009 (an observationally equivalent deterministic system exists) and Egri et al. Prop. 16 as cited at Main:564 (finitely many times, not reversible). No source found states T2⇒C or T3, T4–T6b; T3b was not searched externally. All "new" labels are relative to the corpus.

## 5. Deviations

- T2⇒SB is proved both as the corollary of T1⇒ named in the plan and directly by quantile maps on W1 (§2.4), so that its verdict does not rest on [O-Rand]. This is consistent with the plan's "scored on its own" and changes no statement or verdict.
- T4's push-forward densities are written relative to `c ⊗ λ`; equivalence to `c ⊗ ρ′` follows from `g > 0` a.e. This is a choice of reference measure, not a change of hypothesis.
- No other deviation; no computation, search, Lean or new premise was used.

## 6. What the unit does not establish

- Nothing about nature's carrier cardinality, prior or update; no physical selection, operational realization or measure selection. A1 is not reinstated or refuted as physics.
- Every witness uses a prior chosen with knowledge of the target (W1: point masses on register and clock; W6: one adjusted coordinate); no physical reading of such priors is adopted (assumption-watch AW-HAAR, #914 c.7270573248, provenance only).
- No characterization of the class realized under H-ns (the converse of T3/T3b is open) or under H-ip(p) (for example positive-definiteness constraints on `diag(p) Γ_t`).
- Nothing for multi-time laws beyond T1⇒/T1c, and nothing on countable carriers beyond atomicity.
- Nothing about the native OI update, A4, the gauge sector, horizon entropy, recurrence for the selected update (NR-1), or P-indivisibility on accessible windows.
- No statement on whether all-time P-divisibility is class-invariant among H-ip laws.
- No Lean, manuscript, census or registry change. This is an author's paper argument awaiting independent result review; nothing here is established on `main` (§A.46), and merging needs a separate owner decision.
