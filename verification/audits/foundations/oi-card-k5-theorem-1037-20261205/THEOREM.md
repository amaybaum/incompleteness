# OI-CARD (#1037): the K5 finite-fibre theorem

**Standing.** This is a paper-only mathematical record. It restates the reviewed K5 result of Stage 2 as a self-contained theorem with a complete proof, using only that result's reviewed proof and assumptions. It is made under the owner decision (`amaybaum`, 2026-12-05, WP-2 writer session chat; no GitHub comment), quoted: "I authorize: [...] 2. A bounded paper-only development of the K5 result into a standalone mathematical theorem, using its existing reviewed proof and assumptions. Keep mathematical novelty provisional and explicitly acknowledge the literature-access limitations. Use one independent mathematical review of the theorem. No Lean formalization, manuscript integration, new premises or computational experiments are authorized. Keep Stage 3 and the remaining open cells deferred." No computation, enumeration or Lean build was used; no manuscript is changed; no premise is adopted. The record was written by a model; one independent non-author mathematical review returned CONFIRMED WITH CORRECTIONS, applied in this revision (§7).

**Goal link (§A.47).** #1037 (OI-CARD): the conditions under which complete observational knowledge bounds hidden capacity. This record decides only whether the K5 all-horizon cell can be stated and proved as a standalone theorem within its reviewed hypotheses, and which of those hypotheses each step uses.

**Sources** (all at `3d0b7089fd76c82dee576ef806cfb9619e0a4388` unless another commit is named; directory `verification/audits/foundations/oi-card-1037-20261205/`, abbreviated `D/`):
- `D/STAGE2.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:10-15` (selected update; K5a-d), `:38` (argument E), `:40-45` (argument F), `:47-50` (argument G), `:72` (the K5 `ℕ` `κ_car` cell), `:87-94` (pressure test), `:131` (review);
- `D/STAGE1.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:9` (notation, `κ_car`), `:37` (argument C), `:39` (argument D);
- `D/PLAN.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:63-80` (§2 definitions), `:96` (K5 row);
- `D/STAGE4-K5.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:40` (shared attributes of the fibre), `:94-115` (skeptical check and verdict);
- `D/STAGE4-FULLTEXT.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:21-30` (sources and access), `:63-71` (verdict);
- `papers/Main.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:740`, ledger items (viii), (xi), (xiii) (the second-order form and the selected update).

***

## 1. Setting and definitions

Throughout, `d ≥ 1` and `q ≥ 2` are fixed integers, and `G = ℤ/q`. For `i ∈ ℤ^d`, `|i|_1 = Σ_k |i_k|`; `B_r(c) = {i ∈ ℤ^d : |i − c|_1 ≤ r}` for `r ≥ 0`, and `B_{−1}(c) = ∅`. `e_1, …, e_d` are the unit vectors.

**1.1 Lattices.** A *lattice* `Λ` is either `ℤ^d` or a cubic torus `T_L = (ℤ/L)^d` with `L ≥ 1`. On `T_L`, `π_L : ℤ^d → T_L` is reduction mod `L`, and `ē_k = π_L(e_k)`. Anisotropic tori `ℤ/L_1 × … × ℤ/L_d` with unequal sides are not lattices in this sense.

**1.2 The rule.** For `f : Λ → G` define the shifts `(S_k f)(i) = f(i + e_k)` (on `T_L`, `f(i + ē_k)`) and
`D = Σ_{k=1}^d (S_k + S_k^{−1})`, i.e. `(Df)(i) = Σ_{k=1}^d (f(i+e_k) + f(i−e_k))`.
A *trajectory* on `Λ` is a sequence `x(t) : Λ → G`, `t ≥ −1`, with
`x(t+1) = D x(t) − x(t−1)`  (`t ≥ 0`).
It is fixed by the initial pair `(a, b) = (x(0), x(−1))`. This is the second-order form of ledger item (xiii) with `F = D`, the nearest-neighbour sum, taken over `ℤ/q` (`D/STAGE2.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:10`; `papers/Main.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:740`). Its phase-space map `(b, a) ↦ (a, Da − b)` is a bijection with inverse `(a, c) ↦ (Da − c, a)`; the proof below does not use bijectivity.

The coefficient facts that Lemma 3 uses are: the coefficient of `x(t)(i + e_1)` in `x(t+1)(i)` is `1`, a unit of `ℤ/q`; `D` has ℓ1-range 1; and the `x(t−1)` term has ℓ1-range 0.

**1.3 Preparation.** A *site law* is a probability `π` on `G × G`. Its first marginal is `π_a(α) = Σ_β π(α, β)`, with support `S_a = {α : π_a(α) > 0}` and `s = |S_a|`. The *product preparation* with site law `π` is the law `μ_π^Λ` under which the pairs `(a(i), b(i))`, `i ∈ Λ`, are independent, each with law `π`. On `ℤ^d` it is the product measure on `(G × G)^{ℤ^d}` with the product σ-algebra (Kolmogorov extension). K5b requires `s ≥ 2` (`D/STAGE2.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:13`).

**1.4 Window and record.** A *window* is a nonempty finite set `W ⊂ ℤ^d` with `W ⊆ B_w(c)` for some centre `c ∈ ℤ^d` and integer `w ≥ 0` (its ℓ1-radius). The *read* at tick `t ≥ 0` on `Λ` is
`X_t = (x(t)(ι(i)))_{i ∈ W} ∈ G^W`,
with `ι = id` on `ℤ^d` and `ι = π_L` on `T_L`. The *record word through `K`* is `X_{0..K} = (X_0, …, X_K) ∈ (G^W)^{K+1}`.

**1.5 Members and laws.** With `d`, `q` and `W` fixed, a *member* is a pair `R = (Λ, π)` with `Λ` a lattice and `π` a site law with `s ≥ 2`. Under `μ_π^Λ` the record is a random sequence `(X_t)_{t ≥ 0}`. For `K ≥ 0`, `L_K(R)` is the law of `X_{0..K}`, a probability on the finite set `(G^W)^{K+1}`. The *all-horizon law* is the family `L_ℕ(R) = (L_K(R))_{K ≥ 0}`; equivalently (π-λ theorem, cylinder sets) the law of `(X_t)_{t≥0}` on `(G^W)^ℕ`. `W_{K+1}(R)` is the number of words `ω ∈ (G^W)^{K+1}` with `L_K(R)(ω) > 0`. Equal all-horizon laws give equal `W_{K+1}` for every `K`. The *capacity* of a torus member is `κ_car(R) = |(G × G)^{T_L}| = q^{2L^d}` (`D/STAGE1.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:9`).

**1.6 Fibre.** The *class* `K5(d, q, W)` is the set of all members. For a member `R`, its *fibre* is `F(R) = {R' ∈ K5(d, q, W) : L_ℕ(R') = L_ℕ(R)}` (plan §2, `D/PLAN.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:65`). The rule (K5a), `d`, `q` and the window (K5c) are fixed across the class; lattice and site law vary.

**1.7 Flagged readings.** The reviewed record leaves the following implicit. Each is made explicit here from the reviewed scope, and no other hypothesis is used.
- **(R1) Product preparation.** K5b's "a product preparation of both slices ... whose single-site marginal of `a` has support of size `s ≥ 2`" is read as §1.3: the pairs `(a(i), b(i))` are i.i.d. over sites. The reading in which `a` and `b` are in addition independent is the case `π = π_a ⊗ π_b`, and is contained. Site laws that vary from site to site are not covered. The proof does not use independence of `a` and `b`.
- **(R2) Shared attributes of the fibre.** The fibre shares `q`, `d`, `w` and `W`, and its members may carry a different site law `π'` with `s' ≥ 2`, as Stage 4 reads G (`D/STAGE4-K5.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:40`). Fixing one `π` across the class gives a subset of each fibre, so the theorem covers that reading as well.
- **(R3) Window.** `W` is nonempty; this is implicit in "a fixed finite window of ℓ1-radius `w`, read at every tick". The record starts at `t = 0` and is indexed by `W` (`D/STAGE1.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:9`), so it is defined on tori so small that `π_L` identifies window sites.
- **(R4) Small tori.** On `T_L` with `L ≥ 3`, `D` is the nearest-neighbour sum over `2d` distinct neighbours. For `L ∈ {1, 2}` the record does not fix a convention; §1.2 uses the operator `Σ_k (S_k + S_k^{−1})`, counting neighbours with multiplicity. This is the convention under which periodic lifting commutes with the rule (Lemma 2). Lemma 1 does not depend on it, and under any other convention for sides `≤ 2` the explicit bound of (a), part (b) and the Corollary hold unchanged; see Remark 4.

***

## 2. Theorem

**Theorem.** Fix `d ≥ 1`, `q ≥ 2` and a window `W ⊆ B_w(c)`.

(a) *Finite fibre over torus sides.* For every torus member `R = (T_L, π)` and every torus member `R' = (T_{L'}, π')` with `L_ℕ(R') = L_ℕ(R)`,
`L' ≤ 2w + 4 L^d log_{s'} q ≤ 2w + 4 L^d log_2 q`,
where `s' ≥ 2` is the support size of `π'`'s first marginal. Hence, for every torus member `R`, the set `{L' : (T_{L'}, π') ∈ F(R) for some site law π'}` is finite.

(b) *The infinite lattice* (an application of standard facts). For every member `R_∞ = (ℤ^d, π)` and every torus member `R`, `L_ℕ(R_∞) ≠ L_ℕ(R)`. So no torus lies in the fibre of a `ℤ^d` member, and no `ℤ^d` member lies in the fibre of a torus member.

**Corollary (upper bound on capacity).** For every torus member `R = (T_L, π)`, every member of `F(R)` is a torus member of side at most `2w + 4L^d log_2 q`, and
`sup_{R' ∈ F(R)} κ_car(R') ≤ q^{2 (2w + 4 L^d log_2 q)^d} < ∞`.

*Proof of the corollary.* By (b) every member of `F(R)` is a torus member, and by (a) its side is at most `2w + 4L^d log_2 q`; `κ_car` is increasing in the side. ∎

The quantifiers are: for all `d, q, W, w, c` as stated; for all torus members `R`; for all torus members `R'` in `F(R)`. The bound depends on `L`, `d`, `q` and `w` only; it does not depend on `π` or `π'`.

***

## 3. Lemmas and proofs

### Lemma 0 (closed form and light cone on `ℤ^d`)

Define integer polynomials `P_{−1} = 0`, `P_0 = 1`, `P_{t+1}(z) = z P_t(z) − P_{t−1}(z)`. Then:
1. `P_t` is monic of degree `t` for `t ≥ 0`;
2. on `ℤ^d`, every trajectory satisfies `x(t) = P_t(D) a − P_{t−1}(D) b` for `t ≥ 0`;
3. write `A_t(i, j)` and `B_t(i, j)` for the matrix entries of `P_t(D)` and `P_{t−1}(D)` (integers, read mod `q`), so `x(t)(i) = Σ_j A_t(i, j) a(j) − Σ_j B_t(i, j) b(j)`, a finite sum. Then `A_t(i, j) = 0` unless `|i − j|_1 ≤ t`, and `B_t(i, j) = 0` unless `|i − j|_1 ≤ t − 1`;
4. `A_t(i, i + t e_1) = 1` for every `i` and `t ≥ 0`.

*Proof.* (1) Induction: `P_0 = 1`, `P_1 = z`, and if `P_t`, `P_{t−1}` are monic of degrees `t`, `t−1`, then `z P_t − P_{t−1}` is monic of degree `t+1`.
(2) Induction on `t ≥ 0`, carrying the two latest values. At `t = 0`: `P_0(D)a − P_{−1}(D)b = a = x(0)`. At `t = 1`: `P_1(D)a − P_0(D)b = Da − b = x(1)`. If the identity holds at `t − 1` and `t` (`t ≥ 1`), then `x(t+1) = D x(t) − x(t−1) = (D P_t − P_{t−1})(D) a − (D P_{t−1} − P_{t−2})(D) b = P_{t+1}(D) a − P_t(D) b`.
(3) On `ℤ^d`, `D` has matrix `D(i, j) = 1` if `|i − j|_1 = 1` and `0` otherwise, so `D^m(i, j)` is the number of nearest-neighbour walks of length `m` from `i` to `j`, which is `0` if `|i − j|_1 > m`, since each step changes `|· − i|_1` by at most 1. `P_t(D)` is a combination of `D^m` with `m ≤ t`, and `P_{t−1}(D)` of `D^m` with `m ≤ t − 1`.
(4) `P_t(D) = D^t + Σ_{m < t} c_m D^m` by (1). For `j = i + t e_1`, `|i − j|_1 = t`, so `D^m(i, j) = 0` for `m < t`. A walk of `t` steps from `i` to `i + t e_1` raises the first coordinate by `t`, and each step raises it by at most 1, so every step is `+e_1`: there is exactly one such walk, and `D^t(i, j) = 1`. ∎

### Lemma 1 (counting upper bound; Stage 1 argument C)

For every torus member `R = (T_L, π)` and every `K ≥ 0`, `W_{K+1}(R) ≤ q^{2L^d}`.

*Proof.* On `T_L` the record word `X_{0..K}` is a deterministic function `Ψ_K` of the initial pair `(a, b) ∈ (G × G)^{T_L}`. If `L_K(R)(ω) > 0`, then `ω = Ψ_K(a, b)` for some `(a, b)` of positive `μ_π^{T_L}`-probability. So the number of positive-probability words is at most the number of initial pairs, `q^{2L^d}`. ∎

This is `D/STAGE1.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:37` specialized to the torus (`W_{K+1} ≤ |supp μ_L| ≤ q^{2L^d}`, `D/STAGE2.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:48`). It uses neither bijectivity nor the product form.

### Lemma 2 (light cone; argument E)

Let `K ≥ 0`, `L > 2(w + K)` and `π` a site law. Then `L_K(T_L, π) = L_K(ℤ^d, π)`. In particular `W_{K+1}(T_L, π) = W_{K+1}(ℤ^d, π)`.

*Proof.* Let `B = B_{w+K}(c)`.

*Step 1 (the record on `ℤ^d` reads only `B`).* For `i ∈ W` and `0 ≤ t ≤ K`, Lemma 0(3) gives that `x(t)(i)` depends only on `a` on `B_t(i)` and `b` on `B_{t−1}(i)`, both contained in `B` since `|i − c|_1 ≤ w`. Hence there is one map `Φ_K : (G × G)^B → (G^W)^{K+1}` (it is `ℤ`-linear, read mod `q`) with `X_{0..K} = Φ_K((a, b)|_B)` on `ℤ^d`.

*Step 2 (periodic lift).* For a torus trajectory with initial pair `(a^L, b^L)`, set `ã = a^L ∘ π_L`, `b̃ = b^L ∘ π_L`. For every `f : T_L → G`, `(D(f ∘ π_L))(i) = Σ_k (f(π_L(i) + ē_k) + f(π_L(i) − ē_k)) = (D f)(π_L(i))`, with `D` on `T_L` as in §1.2 (convention R4). By induction on `t`, the `ℤ^d` trajectory from `(ã, b̃)` is `x̃(t) = x^L(t) ∘ π_L` for all `t ≥ −1`. So the torus read is `X_t = (x^L(t)(π_L(i)))_{i∈W} = (x̃(t)(i))_{i∈W}`, and by Step 1 the torus record word is `Φ_K((ã, b̃)|_B)`.

*Step 3 (same input law).* Two points of `B` differ by a vector `δ` with `|δ|_1 ≤ 2(w + K) < L`, so each `|δ_k| < L`; if `π_L(δ) = 0` then every `δ_k = 0`. So `π_L` is injective on `B`. Under `μ_π^{T_L}` the pairs `(ã(i), b̃(i)) = (a^L(π_L(i)), b^L(π_L(i)))`, `i ∈ B`, are the pairs at `|B|` distinct torus sites, hence i.i.d. with law `π`. Under `μ_π^{ℤ^d}` the pairs `(a(i), b(i))`, `i ∈ B`, are i.i.d. with law `π`. The same map `Φ_K` applied to inputs with the same law gives records with the same law. ∎

This is `D/STAGE2.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:38`. Lemma 2 uses only that the rule has finite range.

### Lemma 3 (permutive injection lower bound; argument F)

For every member `(ℤ^d, π)` with `s ≥ 2` and every `K ≥ 0`, `W_{K+1}(ℤ^d, π) ≥ s^{K+1}`. Consequently, by Lemma 2, `W_{K+1}(T_L, π) ≥ s^{K+1}` whenever `L > 2(w + K)`.

*Proof.* Let `B = B_{w+K}(c)` and `Φ_K` be as in Lemma 2, Step 1. Since `(a, b)|_B` has law `⊗_{i∈B} π` on a finite set, a word `ω` has positive probability if and only if `ω = Φ_K(y)` for some `y ∈ ∏_{i∈B} supp π` (a product of point masses `∏_i π(y_i)` is positive exactly when each factor is). So `W_{K+1} = |Φ_K(∏_{i∈B} supp π)|`.

*Choice of sites.* Let `i* ∈ W` have maximal first coordinate (W is finite and nonempty; any `i* ∈ W` serves; the maximal choice is kept to match argument F). Put `j_t = i* + t e_1` for `0 ≤ t ≤ K`. The `j_t` are distinct, and `|j_t − c|_1 ≤ |i* − c|_1 + t ≤ w + K`, so each `j_t ∈ B`. For `u ≥ 0`, `|j_u − i*|_1 = u`.

*Free values.* For each `α ∈ S_a` fix one `β(α) ∈ G` with `π(α, β(α)) > 0` (it exists because `π_a(α) > 0`). Fix one `y^0 ∈ ∏_{i∈B} supp π` (nonempty). For `α = (α_0, …, α_K) ∈ S_a^{K+1}`, let `y(α)` agree with `y^0` off `{j_0, …, j_K}` and have `y(α)_{j_t} = (α_t, β(α_t))`. Then `y(α) ∈ ∏_{i∈B} supp π`.

*Injectivity.* Let `α ≠ α'` and `t` the least index with `α_t ≠ α'_t`. Write `(a, b)` and `(a', b')` for the inputs `y(α)` and `y(α')`. They differ only at sites `j_u` with `u ≥ t`: for `u < t`, `α_u = α'_u` and so `β(α_u) = β(α'_u)`. By Lemma 0(3), the difference of the reads at site `i*` and tick `t` is
`x(t)(i*) − x'(t)(i*) = Σ_{u ≥ t} [A_t(i*, j_u)(α_u − α'_u) − B_t(i*, j_u)(β(α_u) − β(α'_u))]`.
For `u > t`, `|i* − j_u|_1 = u > t`, so `A_t(i*, j_u) = B_t(i*, j_u) = 0`. For `u = t`, `|i* − j_t|_1 = t > t − 1`, so `B_t(i*, j_t) = 0`, and `A_t(i*, j_t) = 1` by Lemma 0(4). Hence the difference is `α_t − α'_t ≠ 0` in `ℤ/q`, and the words `Φ_K(y(α))`, `Φ_K(y(α'))` differ in the read `X_t` at `i*`.

So `α ↦ Φ_K(y(α))` is injective from `S_a^{K+1}` into the positive-probability words, and `W_{K+1} ≥ s^{K+1}`. The torus statement follows from Lemma 2. ∎

*Relation to the reviewed argument.* This writes out `D/STAGE2.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:40-45`, in its corrected ℓ1-distance form. Its first bullet is Lemma 0(4). Its conditional formulation ("given the past record and every other entry of `X_t`, the entry `X_t(i*)` ... takes at least `s` values") is replaced by the explicit injection above, which reads only the entry `X_t(i*)` at the first differing tick. The facts of its second and third bullets also hold here: for `i ∈ W`, `|j_t − i|_1 ≥ (i*_1 − i_1) + t + Σ_{k≥2} |i*_k − i_k| ≥ t`, with equality only for `i = i*`. The count does not need them. The review's `c ≥ 3` condition belongs to argument H (K6) and is not used.

### Proof of the Theorem (argument G)

*(a).* Let `R = (T_L, π)` and `R' = (T_{L'}, π')` be torus members with `L_ℕ(R') = L_ℕ(R)`, and let `s' ≥ 2` be the support size of `π'_a`. If `⌈L'/2⌉ ≤ w`, then `L' ≤ 2w` and the bound holds. Otherwise set `K = ⌈L'/2⌉ − w − 1 ≥ 0`. Then `2(w + K) = 2⌈L'/2⌉ − 2 ≤ L' − 1 < L'`, so Lemma 3 applies to `R'` at horizon `K`:
`W_{K+1}(R') ≥ s'^{K+1} = s'^{⌈L'/2⌉ − w}`.
Equal all-horizon laws give `W_{K+1}(R') = W_{K+1}(R)`, and Lemma 1 gives `W_{K+1}(R) ≤ q^{2L^d}`. So `s'^{⌈L'/2⌉ − w} ≤ q^{2L^d}`, that is, `⌈L'/2⌉ ≤ w + 2L^d log_{s'} q`, and
`L' ≤ 2⌈L'/2⌉ ≤ 2w + 4L^d log_{s'} q ≤ 2w + 4L^d log_2 q`,
the last step because `s' ≥ 2`. The right-hand side depends on `L, d, q, w` only, so only finitely many sides `L'` occur. ∎

*(b).* Let `R_∞ = (ℤ^d, π)` with support size `s ≥ 2`, and `R = (T_L, π')` a torus member. Choose `K` with `s^{K+1} > q^{2L^d}`. By Lemma 3, `W_{K+1}(R_∞) ≥ s^{K+1} > q^{2L^d} ≥ W_{K+1}(R)` by Lemma 1, so `L_K(R_∞) ≠ L_K(R)` and the all-horizon laws differ. ∎

Part (b) is the combination of an unbounded word count with the counting bound of a finite deterministic system (`D/STAGE2.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:50`). The periodicity of a finite bijection gives a second route (`D/STAGE1.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:39`; `D/STAGE4-K5.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:100`), which is not used here.

### Remarks on the proof

1. **What each hypothesis does.** `s ≥ 2` (for `R'`) drives Lemma 3. The unit coefficient `A_t(i*, i* + t e_1) = 1` comes from the rule's nearest-neighbour coefficient `1` and from `P_t` being monic. Cubic tori are used in Lemma 2, Step 3 (`π_L` injective on an ℓ1-ball of diameter `< L`) and in Step 2 (lifting). The rule being known enters as the fixed rule of the class: Lemma 1 and Lemma 2 compare members that run the same rule.
2. **What is not used.** Bijectivity of the phase-space map, independence of `a` and `b`, knowledge of `π`, and any property of the source preparation `π` beyond its being a probability.
3. **The separating horizon.** The proof separates `L'` from `L` at horizon `K ≈ L'/2 − w`, which grows with `L'`. It gives no fixed-horizon test.
4. **Small tori (R4).** Lemma 2 is applied to `T_{L'}` only with `L' > 2(w + K) ≥ 0`, which includes `L' ∈ {1, 2}` when `w = K = 0`. Under any other convention for sides `≤ 2`, the explicit bound of (a), part (b) and the Corollary hold unchanged: the bound is at least 4, because `s' ≤ q`, and Lemma 1 holds for every deterministic rule.

**Closure.** Every step closed within the reviewed assumptions K5a-d, under readings R1-R4. No gap was found that needed a further hypothesis.

***

## 4. Scope and limitations

- **Finite horizons give no bound.** For each fixed `K`, Lemma 2 shows that `ℤ^d` and every torus of side `L > 2(w + K)`, with the same site law, share `L_K`. At any finite horizon the fibre therefore contains tori of every large side and the `ℤ^d` member, and `κ_car` is unbounded on it (Stage 2's finite-horizon cell, `D/STAGE2.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:69`). The theorem is a statement about the all-horizon law only.
- **Not covered:**
  - other rules, including other second-order rules, rules of other range, and the unknown-rule class K6 (where Stage 2's chain family keeps the law fixed while size grows, `D/STAGE2.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:54`, `:90`);
  - anisotropic or non-cubic tori, and other finite lattices;
  - preparations outside §1.3: site laws varying with the site, correlated sites, and point-mass preparations of `a` (`s = 1`), for which Stage 2 records that no data leaks (`D/STAGE2.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:91`); the identity rule (control C-N, `:27`);
  - other horizons than the full sequence `X_0, X_1, …`, other interfaces than a fixed window read at every tick, and interventions (Stage 3).
- **Possessing the law is not obtaining it.** The hypothesis of (a) is equality of the complete all-horizon laws. An observer with finitely many records, or with records up to a finite horizon, does not possess that law; the theorem says nothing about how, or whether, an observer could obtain it, or with what budget (A1-04's question, not entered).
- **Capacity measured.** The bound is on `κ_car` of the members of the fibre. It is not a statement about `κ_min` or `κ_pred` beyond what Stage 2 records.

***

## 5. Relation to the literature

No priority is claimed. The novelty of (a) is provisional: no source found states it or implies it by specialization (`D/STAGE4-K5.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:105-115`; `D/STAGE4-FULLTEXT.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:63-71`). The literature access was limited:
- Martin, Odlyzko and Wolfram, "Algebraic properties of cellular automata", Commun. Math. Phys. 93 (1984) 219-258, was read in full. It treats orbit structure at a fixed ring or torus size with the full configuration observed, and contains no comparison of window laws across sizes.
- Morris and Ward, "Entropy bounds for endomorphisms commuting with K actions", Israel J. Math. 106 (1998) 1-12, was read at abstract level only; the full text was not reachable.
- Hedlund, "Endomorphisms and automorphisms of the shift dynamical system", Math. Systems Theory 3 (1969) 320-375, was not available.
- Shereshevsky and Afraimovich, "Bipermutative cellular automata are topologically conjugate to the one-sided Bernoulli shift", Random Comput. Dynam. 1 (1992/93) 91-98, was not available; only a secondary account (Boyle and Maass, J. Math. Soc. Japan 52 (2000) 725-740, §7) was read.

A statement of (a) in the unread full texts cannot be excluded. The other sources sampled, in realization theory, hidden Markov identifiability and cellular-automaton identification, were read at abstract or record level (`D/STAGE4-K5.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:44-59`). Other sources were not read in full (`verification/audits/foundations/oi-card-1037-20261205/STAGE4-K5.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:101`), and some adjacent literatures, including observability of linear cellular automata on bounded lattices, were not searched (`:59`).

The ingredients are standard: the counting bound for a finite deterministic system (Lemma 1); the light cone of a finite-range rule and agreement of the torus with the infinite lattice before wraparound (Lemma 2); and the injection of a fresh symbol per tick through an extreme unit coefficient, the mechanism of permutive cellular automata (Lemma 3). Part (b) is an application of standard facts. What may be new is the statement (a) at its scope and the short derivation of Lemma 3 for this second-order `d`-dimensional rule under a product law with support `s`.

***

## 6. Standing and status

- **Goal link.** #1037 (OI-CARD): conditions under which complete observational knowledge bounds hidden capacity. This record states the K5 result as a theorem; it does not change Stage 2's cell or its hypotheses.
- **Status.** Paper proof, model-written; reviewed; not established (§A.46 item 1). The underlying Stage 2 arguments E, F and G have one independent non-author review applied (`D/STAGE2.md@3d0b7089fd76c82dee576ef806cfb9619e0a4388:131`); this restatement has its own review (§7).
- **Deferred.** Stage 3, the remaining open cells of Stage 2 §7, Lean formalization and manuscript integration are not entered.
- **Flagged readings.** R1-R4 (§1.7); the reviewer is asked to check each against the reviewed record.

***

## 7. Review

One independent non-author mathematical review of `d5b0349cb240ab8d2eaa78d1a7d02767a4516cd1` returned CONFIRMED WITH CORRECTIONS: no blocking findings, 3 corrections and 1 landing condition. The reviewer verified every proof step and the constants of (a) by hand, and found readings R1-R4 within the reviewed scope. This revision applies corrections 1-3: the small-tori convention (Remark 4 and R4), the choice of `i*` in Lemma 3, and the literature-coverage limits of §5.

**Landing condition.** The Stage files cited at `3d0b7089fd76c82dee576ef806cfb9619e0a4388` must be reachable from `main` before this record lands. They will be once #1771 merges.
