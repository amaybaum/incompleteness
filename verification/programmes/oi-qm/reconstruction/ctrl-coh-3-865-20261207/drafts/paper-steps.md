# CTRL-COH-3: paper steps (draft)

Draft, preserved as a checkpoint by owner decision (`amaybaum`, #914 comment 7491298943). It
states no verdict. Each section states its review status: an independent non-author review of
head `88072e51` reviewed sections 3, 4, 5 and 6, and the fixes it gave for sections 5 and 6 are
applied; section 7 is an unreviewed draft. Section numbers anticipate the result record. H-SEL is a unit-local hypothesis, not a premise of the framework. Tags: [W] paper
derivation, [K] kernel-checked step.

## 3. Paper steps [W]

Independently reviewed: not established (review finding D3).

Notation: `X = F_q^ℤ` (for the second-order rules, `X = (F_q^ℤ)²`, previous and current
layer; readouts and interventions act on the current layer), `π` the uniform product law, `Λ`
the record region, `T0` the finite test set of events on `Λ` at the empty word. A realized map is
a word in `φ` and the interventions; `Mov g = {x : gx ≠ x}`.

**3.1 B0 on the infinite carrier (under H-SEL).** A procedure of `P_R`, in the coin form of
`law_mix` (a finite family of branches, each an available word `g_i` applied to the seed and a
selection event `B_i`), prepares `μ = Σ_i v_i (g_i)_*(1_{B_i} π) / Σ_i v_i π(B_i)`, and H-SEL
states `Σ_i v_i π(B_i) ≥ q^{−R} Σ_i v_i`. Every word preserves `π`, so
`dμ/dπ = Σ_i v_i 1_{B_i} ∘ g_i^{−1} / Σ_i v_i π(B_i) ≤ q^R`. Pushforward, conditioning and
mixture keep this form (`law_push`, `law_cond`, `law_mix`, `budget_mix` in finite form; the
same algebra holds for measures). The set `{μ : μ(C) ≤ q^R π(C) for every cylinder C}` is
closed under convergence of cylinder probabilities, and the bound on cylinders extends to every
Borel set by outer regularity. Hence every `μ ∈ P_R` has `dμ/dπ ≤ q^R` and no atoms, and the
same holds for every weak limit that is a law on `X`.

**3.2 B2.** (→) For `μ ∈ P_R` and any event `T`, `|μ(g^{−1}T) − μ(T)| ≤ μ(Mov g) ≤ q^R π(Mov g)`
(3.1 and `rare_action_bound`). (←) Two findings.
- *It fails in general.* For the shift observer with `Λ = {0}`, let `g` exchange cells 1 and 2.
  Every test reads one cell `y_n` (`n ≥ 0`) of the state through a permutation of `F_q`, and
  under every law of `P_R` and of `P_R^seq` the cells `y_n`, `n ≥ 1`, are i.i.d. uniform and
  independent of `y_0` (their contents have never been at `Λ`, §3.6). So every test has the same
  probability before and after `g`: `d_R(g, id) = 0` and `d^seq(g, id) = 0`, while
  `π(Mov g) = (q−1)/q` and `d_pt(g, id) = 1`. The operational topology of `d_R` is strictly
  coarser than the uniform topology, and `g` is operationally the identity.
- *It holds when the record region covers the window.* If `g` is finitary with window
  `W ⊆ Λ` and conditioning on any event of the record is admitted, then
  `d_R(g, id) ≥ (1 − q^{−R}) π(Mov g)` for `R ≤ |Λ|`, and `≥ π(Mov g)` for `R ≥ |Λ|`. Proof:
  for `n = q^{|Λ|}`, `σ` the permutation of `F_q^Λ` induced by `g`, `m` its number of moved
  points and `a = max(1, n q^{−R})`, the average of `|σA \ A|` over `a`-subsets `A` is
  `m (a/n)(n − a)/(n − 1)`; so some `A` with `π(A) = a/n ≥ q^{−R}` has
  `|σA \ A|/|A| ≥ (m/n)(n − a)/(n − 1)`. Preparing `π|A` and testing `A^c` gives the bound.

**3.3 B3.** `dpt_isolated` is stated for an arbitrary carrier and arbitrary tests, so it holds
for `F_q^ℤ` and every named rule directly: `d_pt(g, id) ∈ {0, 1}` for every map `g`, with `1`
exactly when some point mass and some test distinguish `g` from the identity. With point masses
admitted the identity is isolated, whatever the rule.

**3.4 B4, envelope (mathematical, not shown native).**
- *X1 under H-SEL.* `g_k` (increment cell 0 when cells `1, …, k` are 0) is a finitary bijection
  with inverse `g_k^{q−1}`; `π(Mov g_k) = q^{−k}`, so `d_R(g_k, id) ≤ q^{R−k} → 0` (3.2(→));
  prepared on `x_0 = 0` (selection probability `1/q ≥ q^{−R}`), the test `x_0 = 0` changes by
  `q^{−k} > 0`, so every `g_k` is operationally distinct (kernel finite forms `gk_mov_card`,
  `gk_distance_le`, `gk_distinct`). This uses only `Λ ∋ 0`, so it holds for every named rule.
- *X2 under H-SEL.* Identify `x` with `t(x) = Σ_{i ≥ 0} x_{c_i} q^{−i−1} ∈ [0, 1)` for an
  enumeration `c_0 = 0, c_1, c_2, …` of distinct cells (π-a.e. a bijection onto Lebesgue
  measure on the digits), and let `ρ_θ` add `θ` mod 1, leaving every other cell unchanged. For
  `θ = j q^{−m}`, `ρ_θ` changes only the cells `c_0, …, c_{m−1}` (carry discarded), so it is a
  finitary permutation. A finite test set `𝒯` reads finitely many cells (locality of words);
  if those lie among `c_0, …, c_{K−1}` and the other cells read are not moved, then for
  `|θ − θ'| < q^{−K}`, `ρ_θ x` and `ρ_θ' x` differ on a read cell only when a multiple of
  `q^{−K}` lies between `t(x) + θ` and `t(x) + θ'` (mod 1), an event of probability at most
  `q^K |θ − θ'|`. Hence `d_{R,𝒯}(ρ_θ, ρ_θ') ≤ q^{R+K} |θ − θ'|` (3.1). So `θ ↦ ρ_θ` is
  continuous for every `d_{R,𝒯}`, every `ρ_θ` is a limit of finitary `ρ_{θ_k}` (`θ_k` q-adic),
  and the image is a group (a homomorphic image of the circle), connected, with more than one
  element: `ρ_{1/q}` increments cell 0 and is operationally distinct (prepared on `x_0 = 0`,
  test `x_0 = 0`, change 1). X2 holds for the closure of the finitary maps.
- *Without H-SEL (`P_R^seq`), site-permutation observers.* For the shift (`Λ ⊆ {0, 1}`), the
  cells read by tests are `y_n`, `n ≥ 0`; for BP-swap they are the cells whose contents reach
  `Λ` in the future (`0, −2, −4, …`, and `1, 3, 5, …` when `1 ∈ Λ`). Under every law of
  `P_R^seq` these cells, outside `Λ`, carry contents that have never been at `Λ` and were never
  intervened on, so they are i.i.d. uniform and independent of the `Λ` cells (§3.6); the law of
  the observable cells has density at most `q^{|Λ|}` relative to `π`. Choosing `c_0, c_1, …` among
  the observable cells, the two bounds above hold in `P_R^seq` with `q^R` replaced by `q^{|Λ|}`;
  for `g_k`, `d^seq(g_k, id) ≤` the probability that the unread cells among `1, …, k` are all 0,
  at most `q^{−⌈k/2⌉+1}`, which tends to 0. X1 and X2 hold in `P_R^seq` for these observers.
- *Without H-SEL, second-order observers.* Past readouts are linear (for `l + r`) or nonlinear
  functions of cells near `Λ`, and the law of the current cells read by later tests is not
  bounded relative to `π`; neither bound is established. Open.

**3.5 B1.** For `P_R^box` and finitely many cylinder tests, the tests factor through a finite
partition into atoms `a`, and `K_𝒯` is the linear image of the polytope
`{ν on atoms : 0 ≤ ν(a) ≤ q^R π(a), Σ ν(a) = 1}`, so it is a polytope and every group of affine
bijections of it is finite (CTRL-COH, `polytope_group_finite`, kernel-checked there). For
`𝒯 = T0` and the generated class, `K_T0(P_R)` is the box simplex
`{ν on F_q^Λ : ν ≤ q^{R−|Λ|}}`: `⊆` by 3.1, and `⊇` because the uniform laws on sets of size
`max(1, q^{|Λ|−R})`, its vertices, are prepared by one readout (computed: every case, every `R`,
all vertices reached, every computed marginal inside the box). Whether a realized map induces a
map of `K_T0` was not computed (§9). B1 does not bear on X1.

**3.6 Unread contents (used in 3.2, 3.4, 4 and 7).** For a site-permutation rule (shift, BP-swap)
interventions act only at `Λ`, and a content moves along its orbit without interacting. A content
that has never been at `Λ` was never read and never changed, so under every law of `P_R` and of
`P_R^seq` (and of their weak closures, on the tests) the contents not yet at `Λ` are i.i.d.
uniform and independent of everything read.

## 4. B5a: the affine obstruction [W; counting step K]

Independently reviewed: valid.

**Statement.** Let `φ` be one of the affine named rules: the shift or BP-swap (`q = 2, 3`, every
single-cell permutation of `F_q` is affine), or the second-order rule `F = l + r` over `F_2`
(Main's displayed rule; the interventions are translations of `F_2`). Let `Λ ⊆ {0, 1}`. Every
realized map `g` either acts as the identity on every test, or `d_{R,T0}(g, id) ≥ (q−1)/q` for
every `R ≥ 1`. The bound uses only the preparations `π|{y_j = a}` (one record cell, selection
probability `1/q`), which lie in `P_R` for `R ≥ 1` and in `P_R^seq`; it therefore holds in both
classes, and with point masses admitted.

**Proof.** `g` is affine. If `g` has φ-count 0 it is a product of permutations at the cells of
`Λ`; if one of them, at `j`, moves a symbol `a`, prepare `y_j = a` and test `y_j = a`: the
distance is 1. Otherwise `g` is the identity map. Let the φ-count be `n ≥ 1`, `j ∈ Λ`, and
`D(y) = (gy)_j − y_j`, an affine function of finitely many cells.
- Shift and BP-swap: the linear part of `g` is a signed site permutation, so `(gy)_j = ±y_s + c`
  where `s` is the cell whose content reaches `j` after `n` steps; contents move (by 1, or by 2),
  so `s ≠ j`. `D` has the nonzero coefficient `±1` at `s ≠ j`.
- `F = l + r`: in phase-space form `T(p, c) = (c, Ac − p)` with `A = s + s^{−1}`, and
  `T^n(p, c) = (·, P_{n+1}(A)c − P_n(A)p)` with `P_0 = 0`, `P_1 = 1`,
  `P_{k+1} = A P_k − P_{k−1}`. `P_n(A)` is a polynomial of degree `n − 1` in `A` with leading
  coefficient 1, so as a Laurent polynomial in `s` it has the term `s^{n−1}` and is nonzero.
  Interventions are translations and do not change the linear part. So the current value at `j`
  after `g` has a nonzero coefficient on some previous-layer cell, and `D` has a nonzero
  coefficient at a cell other than the current cell `j`.

Under `π|{y_j = a}`, `affine_cond_count` gives `Pr(D = 0) ≤ 1/q` (in fact `= 1/q`), so the test
`y_j = a` has probability 1 before `g` and at most `1/q` after it, for every `a`. Hence
`d_{R,T0}(g, id) ≥ (q−1)/q`. ∎

**Consequences.** X1 is refuted for the class of realized maps of these rules: the finite test
set `T0` and `ε = (q−1)/q` bound every operationally distinct realized map away from the
identity. On the approximate axis, every realized response function on `T0` other than the
identity's lies at sup-distance at least `ε` from it, so the identity's response function is
isolated in their closure (a closure point within `ε/2` is a limit of points eventually equal
to it). Both conclusions hold for every `R ≥ 1` and in both classes.

## 5. B5b: non-affine rules R1 (`F = l ∨ r`) and R2 (`F = l ∧ r`), q = 2 [W; (i) K]

Independently reviewed: valid with fixes, applied.

- **(i)** `wordsAt_finite`: with the finite intervention group, each φ-count carries finitely
  many realized maps. Each operationally distinct map is distinguished by one test, so for a
  finite set `S` of them a finite `𝒯` bounds all of `S` away from the identity; a sequence
  witnessing X1 has unbounded φ-count.
- **(ii)** If `(X, π, φ)` is mixing, then for `A = {y_j = a}` and `T = A`,
  `|π(A ∩ φ^{−n}A)/π(A) − 1| → 1 − 1/q`, so the powers `φ^n` stay at `d_{R,T0} ≥ (q−1)/q − o(1)`.
  This covers powers of `φ` only (words without interleaved interventions). Poincaré recurrence
  alone gives nothing here. Mixing of R1 and R2 under `π` is not established in this record
  (neither from the literature, which was not checked, nor by proof), so this item yields no
  label.
- **Parity (new).** For a second-order rule whose `F` reads `l` and `r` only (R1, R2, `l + r`),
  the value at space-time point `(t, i)` depends only on `(t−1, i±1)` and `(t−2, i)`, all with the
  parity of `t + i`. In state coordinates let `A = {c_i : i even} ∪ {p_i : i odd}` and `B` the complementary
  coordinates; `π = π_A ⊗ π_B`. One step maps `(a, b)` to `(f(b), f'(a))`, and each intervention
  acts on the one coordinate `c_j` of `Λ`, inside `A` or `B`. So a realized word `g` of odd
  φ-count has the form `g(a, b) = (G_1(b), G_2(a))`. Since `g` preserves `π`,
  `(G_1)_*π_B = π_A` and `(G_2)_*π_A = π_B`. Prepared on `π|{c_j = a}` with `c_j ∈ A` (the case
  `c_j ∈ B` is symmetric), `(gy)_{c_j}` is a coordinate of `G_1(y_B)`, which is uniform and
  independent of the conditioning on `y_A`: `Pr((gy)_j = a) = 1/q`. Hence `d_{R,T0}(g, id) ≥ (q−1)/q` for every realized word of odd
  φ-count, in both classes. X1 for R1 or R2 needs words of even φ-count tending to infinity;
  for them neither label is established. Finite evidence: §8.
- **(iii)** Neither mixing nor rigidity of R1, R2 along words of even φ-count is established;
  the labels stay OPEN.

## 6. Seed challenge (preregistered, plan §1)

Independently reviewed: valid with fixes, applied (the B5a re-derivation; the B0 and B2
re-derivation in this section was not reviewed).

Rerun with the Bernoulli seeds of weights `{1/3, 2/3}` (`q = 2`) and `(2/3, 1/6, 1/6)`
(`q = 3`; the weight `1/3` is the uniform law for `q = 3`), for the rules that preserve them
(shift, BP-swap; `l + r`, R1, R2 do not).
- **B0 and B2 are not established in their stated form.** Single-cell interventions do not
  preserve the seed (a flip exchanges the weights), so densities relative to the seed are not
  bounded: flipping `k` contents as they pass `Λ` multiplies the density by up to `2^k`. Re-derived
  form: a prepared law `μ = w_*(ν|B)` with `ν(B) ≥ q^{−R}` gives each `N`-cell cylinder mass at
  most `q^R (2/3)^N`, so there are still no atoms; and
  `d_R(g, id) ≤ q^R sup_w (w_*ν)(Mov g)`, which for `g_k` is at most `q^R (2/3)^k → 0` (B4 X1
  persists, with a seed-dependent constant).
- **B5a, re-derived.** Let `h` be the symbol of weight 2/3; `π|{y_j = h}` has selection
  probability `2/3 ≥ q^{−R}` for `R ≥ 1`. For φ-count `n ≥ 1`, `(gy)_j = σ(y_s)` with `σ` a fixed
  permutation and `s ≠ j`; under `π|{y_j = h}` the content `y_s` has the seed law and is
  independent of `y_j`, so `Pr((gy)_j = h) ≤ 2/3` and the test `y_j = h` changes by at least
  `1/3`. For φ-count 0, if `g` moves a symbol `a` at `j`, prepare `π|{y_j = h}` followed by the
  intervention exchanging `h` and `a` (pushforward by an available word), and test `y_j = a`: the
  change is 1. Hence `d_{R,T0}(g, id) ≥ 1/3` for every operationally distinct realized map, in
  `P_R` (`R ≥ 1`) and `P_R^seq`.

## 7. B0′: the sequential class `P_R^seq`, without H-SEL

Unreviewed draft.

`P_R^seq` admits at most `R` record cells per readout and unboundedly many readouts. Since a
readout of `|Λ|` cells is `|Λ|` consecutive one-cell readouts, `P_R^seq` does not depend on
`R ≥ 1`.
- **Shift, BP-swap.** The closure contains laws singular to `π`: reading the same cell at every
  step and keeping only the outcome 0 fixes a half-line of contents (shift) or the contents that
  passed `Λ` (BP-swap), with probability `q^{−k}` after `k` readouts. It contains no point mass:
  the tests that read unread contents (3.6) have probability `|S|/q` for every law of the class,
  while a point mass gives 0 or 1.
- **`l + r`, q = 2.** The readout at `j ∈ Λ` after `m + n` steps (`n ≥ 1`) depends on the initial
  current cells at distance `m + n` with coefficient 1 (the leading term of `P_{m+n+1}(A)`),
  which no readout up to time `m` involves; with interventions (translations) it is uniform
  and independent of all earlier readouts. So every test containing a native step has
  probability `|S|/2` under every law of `P_R^seq` and of `P_R`: no point mass lies in the
  closure. Whether the closure contains laws singular to `π` is not established.
- **R1, R2.** Not established.

Finite records alone (`P_R^seq`) therefore do not produce point-mass preparations for the shift,
BP-swap and `l + r` observers; the rule, not the budget, excludes them there. No named rule was
found for which point masses lie in the closure of `P_R^seq`.
