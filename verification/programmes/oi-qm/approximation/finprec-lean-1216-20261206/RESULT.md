# FINPREC-LEAN-1 (#1216): result

- **Accountable Issue:** #1216 (OI-QM-APPROX-1). Plan: `PLAN.md` in this directory (r2a, accepted),
  whose registered statements were committed to the branch in `PLAN.md` at `e2a00f81` before any
  proof was attempted; `FinPrecHorizon.lean` (commit `1cdd491e`) states them verbatim. T2c is
  registered by `AMENDMENT-1.md` (accepted with nits at `11c63947`, nit applied at `a59bed52`);
  its statements and controls are proved, verbatim, at `d3323433`. T2c-rate is registered by
  `AMENDMENT-2.md` (accepted with nits; nits applied at `3d8f1b65`); its statements are proved,
  verbatim, at `20277f80`. Sequences of gates are registered by `AMENDMENT-3.md`, independently
  reviewed (ACCEPT WITH NITS on re-review of `f2e9c4fc`, recorded on #1798, comment 7454669517)
  and frozen at `f2e9c4fce4bbdb09d7c7e4f706bb28048c2313cb` (§8); its kernel-feasible statements
  are proved, verbatim, after that freeze.
- **Kernel file:** `FinPrecHorizon.lean` in this directory. Imports: `OIBridge.DiscreteCompletion`,
  `Mathlib.NumberTheory.Transcendental.Liouville.LiouvilleNumber`,
  `Mathlib.NumberTheory.DiophantineApproximation.Basic`.
  Checked against the OIBridge modules of `main` at `D` = `4a2c1d9bbffd72e13936fa194c1f607e90854a0e`
  (toolchain `leanprover/lean4:v4.33.0`).
- **Recipe (§A.42 item 1).** From `verification/lean-mathlib/` at a commit containing this
  directory, with the OIBridge modules built: `lake env lean <this directory>/FinPrecHorizon.lean`.
  Expected: exit status 0, no error or warning, and thirty-two `#print axioms` lines, each
  `depends on axioms: [propext, Classical.choice, Quot.sound]`.
- **Status:** research record, landed on `main` by #1799 (merge `e91285aafa24ddecfa2e4f5f12196f55fd9e5fde`). Its results are stated in
  Computation §4.7 with this record as their support; no premise is introduced.

***

## 1. Setting

`gateLaw θ k = ‖((rot θ) ^ k) 0 0‖ ^ 2`, the Born weight of outcome `0` after `k` applications of the
kernel's rotation. A finite step-local realization is a finite carrier `C`, one bijection `g`
applied once per gate step, a weight `μ` and a response `ξ`, with
`realizedLaw g μ ξ k = ∑ c, μ c * ξ ((g ^ k) c)`. The lower bounds (T1a, T2) put no sign or
normalization condition on `μ`, `ξ`; the constructions (T1c, T2-table, T2a, T1f) produce valid
laws: `μ` a probability vector and `ξ` valued in `[0, 1]`. The irrational hypothesis is
inhabited, for example at `θ = 1`, since `π` is irrational (`irrational_hyp_inhabited`, an
unregistered control).

## 2. Labels

Decision rule of `PLAN.md` §5: PROVED means the file checks, with no `sorry`, and `#print axioms`
shows at most `propext`, `Classical.choice`, `Quot.sound`. Every registered statement below is
stated in the file exactly as registered.

| Item | Lean name | Label |
| --- | --- | --- |
| C3 | `gateLaw_eq` | PROVED |
| T1a | `horizon_gap` | PROVED |
| T1b (C2) | `coin_le_half` | PROVED |
| T1c | `exact_of_not_irrational` | PROVED |
| T1d | `uniform_iff` | PROVED (`→` from `horizon_gap`, `←` from `exact_of_not_irrational`) |
| T1e (C4) | `counter_exact` | PROVED |
| T1f (C5) | `compiled_tracks` | PROVED |
| T2-exact | `card_ge_of_exact_to_horizon` | PROVED |
| T2-sharp | `card_ge_of_exact_to_horizon'` | PROVED |
| T2-exact+ | `card_ge_succ_of_exact_to_horizon` | PROVED |
| T2-table (C6) | `exact_to_horizon_table` | PROVED |
| T2a | `tracks_of_approx` | PROVED |
| C1 | `control_C1` (T1c at `θ = π/2`) | PROVED |
| Non-vacuity (unregistered) | `irrational_hyp_inhabited` | PROVED |

All six controls are green. No statement was reformulated and none was found in discovery.

## 3. Statements

T1d, as a dichotomy: for every `θ`, either `θ/π` is rational and some finite step-local
realization reproduces the gate exactly at every horizon (T1c), or every finite step-local
realization has error above `1/2 - η` at arbitrarily late horizons, for every `η > 0` (T1a). The
constant `1/2` is attained by the fair coin at every horizon (T1b).

```lean
theorem horizon_gap {C : Type*} [Fintype C] (g : Equiv.Perm C) (μ ξ : C → ℝ)
    {θ : ℝ} (hθ : Irrational (θ / Real.pi)) {η : ℝ} (hη : 0 < η) (k₀ : ℕ) :
    ∃ k : ℕ, k₀ ≤ k ∧ 1 / 2 - η < |realizedLaw g μ ξ k - gateLaw θ k|

theorem uniform_iff (θ : ℝ) :
    (∃ (n : ℕ) (g : Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ) (ε : ℝ), ε < 1 / 2 ∧
        ∀ k, |realizedLaw g μ ξ k - gateLaw θ k| ≤ ε) ↔ ¬ Irrational (θ / Real.pi)
```

T2, the exact carrier law. For `θ/π` irrational, an exact finite step-local realization to
horizon `K` needs `K + 1` states, and a `(K + 1)`-cycle with a table response attains it:

```lean
theorem card_ge_succ_of_exact_to_horizon {C : Type*} [Fintype C] (g : Equiv.Perm C)
    (μ ξ : C → ℝ) {θ : ℝ} (hθ : Irrational (θ / Real.pi)) (K : ℕ)
    (h : ∀ k ≤ K, realizedLaw g μ ξ k = gateLaw θ k) : K + 1 ≤ Fintype.card C

theorem exact_to_horizon_table (θ : ℝ) (K : ℕ) :
    ∃ (g : Equiv.Perm (Fin (K + 1))) (μ ξ : Fin (K + 1) → ℝ), (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧
      (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧ ∀ k ≤ K, realizedLaw g μ ξ k = gateLaw θ k
```

So `N*(K, 0) = K + 1` for irrational `θ/π`, whether or not `μ`, `ξ` are required to form a valid
law. T2-exact (`K ≤ card C + 1`) and T2-sharp (`K ≤ card C`) are the weaker registered forms and
follow from the same core. For rational `θ/π` with denominator `q`, T1c gives exactness at every
horizon with `q` states.

T2a, the approximate upper bound: for every `K`, `q > 0` and `p : ℤ`, a `q`-cycle with a valid law
satisfies `|realizedLaw g μ ξ k - gateLaw θ k| ≤ K * |θ - p * π / q|` for all `k ≤ K`.

Countercontrols. T1e: the unbounded counter `Equiv.addRight 1` on `ℤ` with response
`n ↦ cos² (n θ)` is exact at every `k`, so finiteness is load-bearing in T1a and T2. T1f: for every
`ε > 0`, some finite cycle with a valid law and a schedule `s : ℕ → ℕ` satisfies
`|realizedLaw g μ ξ (s k) - gateLaw θ k| ≤ ε` for every `k`, so step-locality is load-bearing.

## 4. Proof routes

- T1a: the realized law is periodic with period `orderOf g`; along one residue class it is
  constant, while the benchmark there is `1/2 + cos(2rθ + j·2Pθ)/2`, which comes within any `δ` of
  `1` and of `0` at arbitrarily late `j` by the kernel's `dense_angles`.
- T2 core (`modes_of_exact`): over `ℂ`, with `P` the permutation matrix of `g` and `χ` its
  characteristic polynomial of degree `N = card C`, Cayley–Hamilton gives
  `∑ᵢ χᵢ a_{k+i} = 0` for the realized law `a`. The benchmark is
  `1/2 + zᵏ/4 + wᵏ/4` with `z = e^{2iθ}`, `w = e^{-2iθ}`, so exactness on `0..K` gives
  `χ(1)/2 + zᵏχ(z)/4 + wᵏχ(w)/4 = 0` for every `k ≤ K - N`. A root of `χ` is an eigenvalue of `P`,
  hence a root of unity of order dividing `orderOf g`; `z` is not one when `θ/π` is irrational.
- T2-exact: the equations at `k = 0, 1, 2` give `(z - w)(z - 1)χ(z) = 0`.
- T2-sharp: `χ(1) = 0`, since `P` fixes the all-ones vector; the equations at `k = 0, 1` give
  `(z - w)χ(z) = 0`.
- T2-exact+: one equation (`k = 0`) suffices. From `P Pᵀ = 1` and `z w = 1`,
  `z·1 - P = (-z) • (P (w·1 - Pᵀ))`, hence `χ(z) = (-z)^N det P · χ(w)` (`charpoly_reflect`). With
  `χ(1) = 0` the `k = 0` equation is `χ(z) + χ(w) = 0`. If `χ(w) = 0` then `χ(z) = 0`; otherwise
  `(-z)^N det P = -1`, and `(det P)² = 1` gives `z^{2N} = 1`. Both contradict irrationality. This
  route differs from the paper route the plan named (the cycle-root count); the statement is
  unchanged. For `μ` a point mass the bound is immediate (an orbit of period `p ≤ K` gives
  `a_p = a_0 = 1 ≠ cos²(pθ)`); the theorem covers arbitrary real `μ`, `ξ`, mixtures of orbits
  included.
- T2a: the cycle reproduces `gateLaw (pπ/q)` exactly, and `cos²` is `1`-Lipschitz.
- T1f: a `q`-cycle carries `cos²(iπ/q)`; the schedule picks the residue of `⌊kθq/π⌋` mod `q`, and
  `cos²` has period `π`, so the error is at most `π/q`.

## 5. Scope and reading

The class is finite carriers with one fixed bijection per gate applied once per step, one gate and
one read in a fixed basis. A Level-B class of #1216 that contains a gate with `θ/π` irrational,
realized step-locally with one fixed bijection per gate, inherits T1a by restriction: no such
realization is uniform in the horizon at any accuracy below `1/2`, so its resources must depend on
the horizon. Level B permits this dependence when it is declared, and T1a does not refute Level B.
T2-exact+ applies to exact (`ε = 0`) step-local realizations to horizon `K`: they need `K + 1`
carrier states (`log₂(K + 1)` bits). Level B asks only for approximation, so T2-exact+ fixes no
growth that a Level-B class must declare. That growth at `ε > 0` is T2c, which is open. The
restriction loses the adaptive, intermediate-read and composition content of Level B, and the
results say nothing about infinite carriers (T1e), scheduled protocols (T1f), stochastic step maps
or non-invertible step maps.

Comparison with Main:588 (clause (5), capacity, at `D`): clause (5) bounds the label count of the
general construction above by `(K+1)·log₂|V_reach| + K·log₂ G` bits at accuracy set by the grid
`G`. T2-exact+ is an exact (`ε = 0`) lower bound for one gate: `log₂(K + 1)` bits, below the
`Ω(K)`-bit floor clause (5) states on memory-chain families. It does not strengthen that floor,
at `ε = 0` or at `ε > 0`.

The carrier law at `ε > 0` is T2c, §6. The stochastic case (Q3) was not registered and was not
attempted.

**Productivity (§A.31).** Under the test fixed in `PLAN.md` §5, T2 is not a gem. T2-exact is
PROVED, and T2-exact+ fixes the exact law `N*(K, 0) = K + 1`, which is sharp and has no
counterpart on `main` at `D`. But an `ε = 0` bound fixes no growth that Level B, an approximation
level, must declare, and the load-bearing hypotheses it shows (finiteness, step-locality) were
stated before any proof. The outcome is borderline: T1 is confirming (a kernel proof of the
deterministic case of apparatus-1 §5.3, with its `ε`-form), and T2-exact+ is elaborating (a sharp
constant from a standard linear-recurrence argument together with the reciprocal symmetry of a
permutation's characteristic polynomial). The second leg of the test is met only if T2c shows
`ε`-dependent growth that Level B must declare.

**Classification (§A.31 output classes), from the independent result review.** T2-exact+ is
ELABORATING. T1a–T1f, T2-exact, T2-sharp, T2-table and T2a are CONFIRMING. Nothing is NEW. The
outcome for T1 and T2 is BORDERLINE; the outcome for T2c is in §6.4.

## 6. T2c: the carrier law at `ε > 0` (amendment 1)

### 6.1 Labels

Decision rule of `PLAN.md` §5, as `AMENDMENT-1.md` §4 applies it. Every statement is stated in
the file exactly as registered in `AMENDMENT-1.md`.

| Item | Lean name | Label |
| --- | --- | --- |
| T2c-unb | `carrier_unbounded` | PROVED |
| T2c-ba | `tracks_badly_approximable` | PROVED |
| T2c-liou | `tracks_liouville` | PROVED |
| C9 | `sqrt_two_badly_approximable` | PROVED |
| C10 | `liouville_inhabited` | PROVED |
| C7, C8, C4 | `exact_of_not_irrational`, `coin_le_half`, `counter_exact` | PROVED (§2) |

All five T2c controls are green. Axiom output: the five new theorems, like the fourteen of §2,
each print `depends on axioms: [propext, Classical.choice, Quot.sound]`. No statement was
reformulated.

### 6.2 Statements, as proved

- **T2c-unb.** For irrational `θ/π`, every `ε < 1/2` and every `N`, there is a horizon `K` such
  that every realization on `Fin n` with `n ≤ N`, with arbitrary real `μ`, `ξ`, has error above
  `ε` at some `k ≤ K`. Route: the single period `P = N!`, which every `orderOf g` divides, and
  `benchmark_near` at `P`.
- **T2c-ba.** If `c/q² ≤ |θ/π - p/q|` for all `p` and `q > 0`, then a cycle of
  `n ≤ √(πK/(cε)) + 1` states with a valid law tracks within `ε` to horizon `K`. Route:
  `Real.exists_int_int_abs_mul_sub_le` and `tracks_of_approx`.
- **T2c-liou.** If `θ/π` is a Liouville number, then for every `ε > 0`, `s > 0` and `M` there is
  `K ≥ M` tracked within `ε` by a valid cycle of `n ≤ K^s` states. Route: the Liouville property
  at exponent `⌈1/s⌉₊ + L`, with `2^L > (π/ε)(M + 2)`, and `tracks_of_approx`. This route differs
  from the sketch in `AMENDMENT-1.md` §2; the statement is unchanged.
- **C9:** `θ = π√2` satisfies T2c-ba's hypothesis with `c = 1/4`. **C10:** `θ = π · liouvilleNumber 2`
  satisfies T2c-liou's hypothesis.

For Level B (`AMENDMENT-1.md` §5): a Level-B class that contains a gate with `θ/π` irrational,
realized step-locally with one bijection per gate on a finite carrier, must declare carrier growth
that is unbounded in `K` at every accuracy `ε < 1/2`; horizon dependence of the weights or response
alone does not suffice. The proven upper bounds on `N*(K, ε)` differ by the Diophantine type of
`θ/π`: `√(πK/(cε)) + 1` for badly approximable gates, below the exact law `K + 1` once
`K > π/(cε)`, and below every power of `K` along a sequence of horizons for Liouville gates.

### 6.3 T2c-rate: a power lower rate over valid laws (amendment 2)

The bounded paper investigation under `AMENDMENT-1.md` §2 produced the claim below. The independent
review checked it on paper, `AMENDMENT-2.md` registered it, and it is now kernel-checked.

| Item | Lean name | Label |
| --- | --- | --- |
| C11 | `sqrt_two_tracked` | PROVED |
| T2c-rate | `carrier_lower_rate` | PROVED |
| T2c-rate at `θ = π√2` | `carrier_lower_sqrt_two` | PROVED |

C11 was proved first, so the verdict on `carrier_lower_sqrt_two` is printed over a green control.
The three theorems, like the nineteen above, each print
`depends on axioms: [propext, Classical.choice, Quot.sound]`. No statement was reformulated.

*Statement.* Let `θ/π` satisfy `c/q² ≤ |θ/π - p/q|` for all `p` and `q > 0`, let `ε < 1/4`, and
let `g : Equiv.Perm (Fin n)` with a valid law (`μ ≥ 0`, `∑ μ = 1`, `0 ≤ ξ ≤ 1`) satisfy
`|realizedLaw g μ ξ k - gateLaw θ k| ≤ ε` for every `k ≤ K`. Then

`n² ≥ 2c · ((1/4 - ε)(K + 1) - E)`, with `E = 1/(2|sin θ|) + 1/(4|sin 2θ|)`.

At `θ = π√2` (C9, `c = 1/4`) and every `ε ∈ (0, 1/4)`, `n ≥ c₀ K^{1/2}` for all `K ≥ K₀`, with
`c₀ = √((1/4 - ε)/4)` and `K₀ = ⌈2E/(1/4 - ε)⌉₊`. C11 gives a valid realization within `ε` on at
most `√(4πK/ε) + 1` states at every `K`. Together with T2c-ba, `N*(K, ε) = Θ(√K)` as `K → ∞`, over
valid laws, for badly approximable gates at fixed `ε ∈ (0, 1/4)`.

*Kernel route.* The route registered in `AMENDMENT-2.md` §3, test sequence `cos(2kθ)`:

1. `periodic_cos_sum`: for a sequence `s` with `|s| ≤ 1` and `s(k + l) = s(k)`,
   `|∑_{k < N} s_k cos(k·2θ)| · |sin(lθ)| ≤ l`. It is proved over `ℂ` with `z = e^{2iθ}` (the
   file's `zNode`): `(1 - z^l) ∑_{k<N} s_k zᵏ` equals a difference of two sums of `l` terms each,
   and `|1 - z^l| = 2|sin(lθ)|`.
2. The benchmark: `gateLaw θ k · cos(2kθ) = cos(2kθ)/2 + 1/4 + cos(4kθ)/4`, and step 1 with
   `s = 1`, `l = 1` at `θ` and at `2θ` bounds the oscillating sums by `E`.
3. Tracking moves the sum by at most `ε(K + 1)`.
4. Each state `c` has a return time `1 ≤ l ≤ n` (`exists_return`, by pigeonhole), so
   `k ↦ ξ((gᵏ) c)` is `l`-periodic and step 1 applies.
5. `sin_ge_of_dist` (Jordan's inequality, through `Real.mul_le_sin`) and the hypothesis give
   `|sin(lθ)| ≥ 2c/l` (`sin_mul_ge_of_ba`), so each state contributes at most `n²/(2c)`, and
   `∑ μ = 1` bounds the realized sum by `n²/(2c)`.

*Hypotheses not used.* The proofs of `carrier_lower_rate` and `sqrt_two_tracked` do not use
`ε < 1/4`, and the proof of `carrier_lower_sqrt_two` does not use `0 < ε`. For `ε ≥ 1/4` the bound
of `carrier_lower_rate` is negative for every `K` and says nothing; the hypothesis marks the
informative range. The statements are kept as registered.

*Where the method stops.* The test sequence detects only the `1/4` amplitude of the `cos(2kθ)`
component of the benchmark, so the bound is empty for `ε ≥ 1/4`. Whether a power lower rate holds
for `1/4 ≤ ε < 1/2` is open; T2c-unb gives only unboundedness there.

For Level B (`AMENDMENT-2.md` §5): a Level-B class containing a badly approximable gate, realized
step-locally with valid laws at accuracy `ε ∈ (0, 1/4)`, must declare carrier growth of at least
order `√K`. With T2c-ba, `N*(K, ε)` over valid laws is of order `√K` for such gates. With T2c-liou,
gates of different Diophantine type differ in `N*(K, ε)` over valid laws itself, at
`ε ∈ (0, 1/4)`: at `θ = π√2` it is at least `c₀ √K` for all `K ≥ K₀`, while for a Liouville gate
and each `s > 0` there is a sequence of horizons, depending on `s` and `ε`, along which it is at
most `K^s`. Taking `s < 1/2`, the two differ at infinitely many horizons; a difference at every `K`
is not shown. The reading registered in `AMENDMENT-2.md` §5 holds on this range, `ε ∈ (0, 1/4)`.
At `ε = 0` the upper side fails, since `N*(K, 0) = K + 1`.

### 6.4 Productivity (§A.31)

Under the rule fixed in `AMENDMENT-1.md` §4, T2c is a gem iff T2c-unb is PROVED and a power lower
rate of the fixed form is PROVED; by `AMENDMENT-2.md` §5, the fixed form is
`carrier_lower_sqrt_two`, with C11 green. T2c-unb is PROVED, and `carrier_lower_sqrt_two` is
PROVED with C11 green. Under that rule, T2c is a gem.

Output classes, from the independent result review: T2c-unb, T2c-ba, T2c-liou and C11 are
CONFIRMING; `carrier_lower_rate` and `carrier_lower_sqrt_two` are ELABORATING (a standard
exponential-sum and Diophantine argument applied to this class; sharp in exponent by C11). Nothing
is NEW. Overall, T2c is a gem under the preregistered rule, with output class ELABORATING.

Literature, as checked by the independent result review: one web search, for lower bounds on the
speed of approximation of an irrational rotation by periodic transformations at badly approximable
angles. It returned the Katok–Stepin framework of cyclic approximation by periodic transformations
(Iwanik 1993, Acta Univ. Carolinae 34), papers on Birkhoff-average and Wasserstein rates for badly
approximable rotations, and arXiv:2608.11763, which was not read. None stated a lower bound of the
form proved here. A grep of the corpus at `D` for Katok, periodic approximation and badly
approximable found nothing. The literature statement rests on that one search only.

## 7. Open items

| Item | State |
| --- | --- |
| T2c-rate, `1/4 ≤ ε < 1/2`: any power lower bound | Open; §6.3's method gives nothing there |
| Q3: the same statements for row-stochastic step maps | Open; not registered. The kernel lacks the peripheral-spectrum fact for finite stochastic matrices |
| Dense pair, `densePair (π√2) (π√2)`: fixed forms S and W | Open; §8.4 |
| Regime (i): an upper construction for a general periodic schedule | Open; not registered |

## 8. Sequences of gates (amendment 3)

### 8.1 Freeze and authorization

`AMENDMENT-3.md` was frozen at `f2e9c4fce4bbdb09d7c7e4f706bb28048c2313cb` by the owner's decision
(`amaybaum`, given at 2026-12-06T09:12Z): "I authorize freezing and executing the independently
reviewed AMENDMENT-3 at `f2e9c4fce4bbdb09d7c7e4f706bb28048c2313cb`. Preserve the registered theorem
statements, productivity criteria, resource limits and decision rules. Prioritize discovering
whether the algebraic structure of a gate set determines minimum carrier growth beyond the
single-gate case. Respect the distinction between the kernel-authorized work and the bounded
paper-only investigation of the dense pair." The decision is recorded on #914, comment 7455080431.

### 8.2 Labels

Decision rule of `PLAN.md` §5, as `AMENDMENT-3.md` §2.4, §3.4 and §4 apply it. Every statement is
stated in `FinPrecHorizon.lean` exactly as registered in `AMENDMENT-3.md`, with the registered
definitions; no statement was reformulated.

| Item | Lean name | Label |
| --- | --- | --- |
| C12 | `word_single` | PROVED |
| C13 | `flipPair_noncomm` | PROVED |
| C14 | `flipPair_hlaw` | PROVED |
| C15 | `S_excl_W` | PROVED |
| T3-red | `word_rep` | PROVED |
| T3i-unb | `schedule_unbounded` | PROVED |
| T3i-rate | `schedule_lower_rate` | PROVED |
| T3ii-unb | `words_unbounded` | PROVED |
| T3ii-flip-low | `flipPair_lower` | PROVED |
| T3ii-flip-up | `flipPair_tracks` | PROVED |
| S | `dense_faster` | OPEN (paper only; not attempted in the kernel, §8.4) |
| W | `dense_survives` | OPEN (paper only; not attempted in the kernel, §8.4) |

All four controls are green. The ten new theorems, like the twenty-two above, each print
`depends on axioms: [propext, Classical.choice, Quot.sound]`.

### 8.3 Kernel routes

- **Ordered products.** `foldMul f w`, the product `f aₙ * ⋯ * f a₁`, is `wordMat` and `wordPerm`
  by definition. In any monoid it satisfies `foldMul f (v ++ w) = foldMul f w * foldMul f v`,
  `foldMul f (List.replicate k a) = f a ^ k`, `foldMul f (repWord v m) = foldMul f v ^ m`, and it
  commutes with monoid homomorphisms. C12, `word_rep` and C14 follow; C14 uses `gateLaw_eq_half`.
- **C13.** The `(0, 0)` entries of the two products are `-sin θ` and `sin θ`.
- **`schedule_unbounded`.** The proof of T2c-unb applied to the bijection `wordPerm g v`, with
  `benchmark_near` at the period `N!`, at targets `cos = 1` and `cos = -1` within `(b - ε)/b`.
- **`schedule_lower_rate`.** The proof of `carrier_lower_rate` for `wordPerm g v`, with the
  benchmark sum `a ∑ cos(2mθ) + b((M + 1)/2 + ∑ cos(4mθ)/2)`, whose oscillating sums
  `periodic_cos_sum` bounds by `1/|sin θ|` and `1/|sin 2θ|`.
- **`words_unbounded`.** `schedule_unbounded` with `w = repWord v m`, of length `m · |v|`.
- **`flipPair_lower`.** `carrier_lower_sqrt_two` applied to the bijection of `true`, through C12.
- **`flipPair_tracks`.** The dihedral construction of `AMENDMENT-3.md` §3.2 on `ZMod q × Bool`:
  `flip_normal` puts every word in the form `flip2^e · rot(tθ)` with `|t| ≤ |w|` and the carrier
  state `(±t mod q, e)`; `cos_sq_zmod` makes the response depend only on `t mod q`; the error is at
  most `K · |θ - pπ/q|`. The Dirichlet step of T2c-ba (`ba_approx`, the arithmetic of
  `tracks_badly_approximable`) bounds it by `ε` with `q ≤ √(πK/(cε)) + 1`, and the realization is
  carried to `Fin (2q)` along `Fintype.equivFin` (`wordRealized_transfer`).
- **C15.** With `s = (1/2 + s₀)/2`, `K^{s₀ - s} → ∞`, so for large `K` S gives
  `c₀ K^{s₀} ≥ 2 K^s`, while W gives a realization on at most `K^s` states.

The independent review of `AMENDMENT-3.md` proved C12, C13, C14, `word_rep` and C15 in a scratch
copy. Those files were not used; the proofs here were written on this thread's own trail, and
the approach of C15 (comparing powers along large `K`) is the one that review sketched.

### 8.4 The dense pair: the bounded paper session

The paper session found no route to S or W that could be registered. By `AMENDMENT-3.md` §4 both
stay OPEN, with these gaps.

- **The correlation method, along the word families tried, yields only `√K` (paper
  observation).** The lower bounds of §6.3 and §8.3 correlate the realized law with a test sequence
  along a word family in which one exponent varies. Along any such family the realized sequence is
  periodic in that exponent, with a period at most `n` that depends on the carrier state. Words
  with several varying exponents (`R^{k₂} P^{k₁} R^{k₀}`) give a sum over each exponent bounded by
  `n²/c` separately, so the total bound is again `n² ≳ K`. Along these families a faster rate needs
  a different mechanism.
- **Geometric carriers (heuristic, not established).** For a carrier whose states are points of
  the Bloch sphere and whose bijections approximate the two rotations within `δ`, a set that is
  nearly invariant under both generators is nearly invariant under all short words. If the
  generators were efficiently universal (a spectral gap), the set would be nearly invariant under
  every rotation, so `δ` could not be much below `N^{-1/2}`, and errors that add over `K` steps
  would suggest `N` of order `K²/ε²` for such carriers. A spectral gap is known for algebraic
  entries, not for the transcendental entries of this pair, and nothing here bounds carriers that
  are not geometric. This is not a lower bound for the class of `AMENDMENT-3.md` §1.
- **Where W would need structure (paper observation).** The single-gate and dihedral
  constructions reach `√K` because a finite subgroup of the rotation group (cyclic or dihedral)
  acts exactly and only the angle is approximated, with per-step error of order `N^{-2}`. The finite
  subgroups of the rotation group are cyclic, dihedral or one of the three polyhedral groups, and
  none contains elements arbitrarily close to both gates of `densePair (π√2) (π√2)`, so W cannot be
  reached by this route. Every carrier's bijections do generate a finite permutation group acting
  exactly, and finite quotients of the free group act exactly on all words of length at most `K`
  (the tree bound of `AMENDMENT-3.md` §4); a W construction would have to come from such an action
  that is not built on a finite subgroup of the rotation group.
- **Status of S and W.** Mutually exclusive (C15) but not exhaustive. W, if proved, gives
  single-gate scaling only up to factors below every power, not necessarily `Θ(√K)`, with the paper
  lower bound of `AMENDMENT-3.md` §4; that matching lower bound of order `√K` for the dense pair is
  paper only, and no kernel statement covers it. No further
  amendment is drafted.

### 8.5 Verdicts and productivity

Generated by the rules frozen in `AMENDMENT-3.md`:

- **Regime (i).** `word_rep`, `schedule_unbounded` and `schedule_lower_rate` are PROVED with C12 and
  C14 green. Periodic schedules of any gate set whose period law satisfies `hlaw` inherit the
  single-gate laws at period multiples, with `ε < b` for unboundedness and `ε < b/2` for the rate.
- **Regime (ii), solvable pair.** `flipPair_lower` and `flipPair_tracks` are PROVED with C13
  green. Single-gate scaling `Θ(√K)` survives for a noncommuting but virtually abelian gate pair,
  over valid laws, at `ε ∈ (0, 1/4)`, `θ = π√2`: noncommutativity of the gates is not sufficient for
  faster growth. `words_unbounded` is PROVED: regime (ii) is unbounded for any gate set containing
  an irrationally oscillating word.
- **Dense pair.** S and W are OPEN.
- **Productivity (`AMENDMENT-3.md` §5).** The investigation is a gem iff S or W, as committed, is
  PROVED in the kernel. Neither is, so the multi-gate extension is not a gem. The solvable-pair
  survival is the counterexample the owner named as a valuable outcome, recorded as such; it is not
  the gem.

An independent non-author result review of `01bb5d21` gave ACCEPT WITH NITS (PR #1799, comment
7455133499). Its output classes: C12–C15 and the schedule results (`word_rep`,
`schedule_unbounded`, `schedule_lower_rate`, `words_unbounded`) CONFIRMING; the solvable-pair
`Θ(√K)` (`flipPair_lower`, `flipPair_tracks`) ELABORATING; the dense-pair session of §8.4
BORDERLINE. Nothing is NEW; overall, the extension is not a gem.

Every conclusion is conditional on the carrier model of §1 with one fixed bijection per
gate, and is a mathematical result about that model; physical applicability and foundational
derivation are not addressed (`AMENDMENT-3.md` §7).
