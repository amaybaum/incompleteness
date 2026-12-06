# FINPREC-LEAN-1 (#1216): result

- **Accountable Issue:** #1216 (OI-QM-APPROX-1). Plan: `PLAN.md` in this directory (r2a, accepted),
  whose registered statements were committed to the branch in `PLAN.md` at `e2a00f81` before any
  proof was attempted; `FinPrecHorizon.lean` (commit `1cdd491e`) states them verbatim. T2c is
  registered by `AMENDMENT-1.md` (accepted with nits at `11c63947`, nit applied at `a59bed52`);
  its statements and controls are proved, verbatim, at `d3323433`.
- **Kernel file:** `FinPrecHorizon.lean` in this directory. Imports: `OIBridge.DiscreteCompletion`,
  `Mathlib.NumberTheory.Transcendental.Liouville.LiouvilleNumber`,
  `Mathlib.NumberTheory.DiophantineApproximation.Basic`.
  Checked against the OIBridge modules of `main` at `D` = `4a2c1d9bbffd72e13936fa194c1f607e90854a0e`
  (toolchain `leanprover/lean4:v4.33.0`).
- **Recipe (§A.42 item 1).** From `verification/lean-mathlib/` at a commit containing this
  directory, with the OIBridge modules built: `lake env lean <this directory>/FinPrecHorizon.lean`.
  Expected: exit status 0, no error or warning, and nineteen `#print axioms` lines, each
  `depends on axioms: [propext, Classical.choice, Quot.sound]`.
- **Status:** research record on the branch. Nothing here is adopted, promoted or proposed for the
  manuscripts, and no premise is introduced.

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
overall outcome is BORDERLINE pending T2c.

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

### 6.3 T2c-rate: paper investigation (not registered, not kernel-checked)

Bounded to about one working session under `AMENDMENT-1.md` §2. Outcome: a paper derivation of a
power lower bound with `s = 1/2` for `ε < 1/4`; for `1/4 ≤ ε < 1/2` the question stays open. No
kernel attempt was made. The derivation was checked on paper by an independent review; it is not
kernel-checked.

*Claim (paper).* Let `θ/π` satisfy `c/q² ≤ |θ/π - p/q|` for all `p` and `q > 0`, let `ε < 1/4`, and
let `g : Equiv.Perm (Fin n)` with a valid law (`μ ≥ 0`, `∑ μ = 1`, `0 ≤ ξ ≤ 1`) satisfy
`|realizedLaw g μ ξ k - gateLaw θ k| ≤ ε` for every `k ≤ K`. Then

`n² ≥ 2c · ((1/4 - ε)(K + 1) - E)`, with `E = 1/(2|sin θ|) + 1/(4|sin 2θ|)`.

*Derivation.* Write `w = e^{-2iθ}`, `a_k` for the realized law and `b_k = 1/2 + cos(2kθ)/2` for
the benchmark, and set `S_x = (1/(K + 1)) ∑_{k ≤ K} x_k wᵏ`.

1. *Benchmark.* `b_k wᵏ = wᵏ/2 + 1/4 + w^{2k}/4`, and `|∑_{k ≤ K} e^{ikx}| ≤ 1/|sin(x/2)|`, so
   `|S_b - 1/4| ≤ E/(K + 1)`. Both sines are nonzero because `θ/π` is irrational.
2. *Tracking.* `|S_a - S_b| ≤ (1/(K + 1)) ∑_{k ≤ K} |a_k - b_k| ≤ ε`.
3. *Realization.* Group the states by the cycles of `g`. A cycle `j` of length `l_j` carrying
   weight `W_j` (the sum of `μ` on it) contributes `f_j(k) = ∑_{c ∈ cycle j} μ_c ξ((gᵏ) c)`, which
   is `l_j`-periodic with `0 ≤ f_j ≤ W_j`. Splitting `k = r + t l_j`,
   `|∑_{k ≤ K} f_j(k) wᵏ| ≤ ∑_{r < l_j} f_j(r) · |∑_t w^{t l_j}| ≤ l_j W_j / |sin(l_j θ)|`.
4. *Diophantine input.* `|sin(πx)| ≥ 2‖x‖` and `‖l θ/π‖ ≥ c/l`, so `|sin(l_j θ)| ≥ 2c/l_j`, and
   cycle `j` contributes at most `W_j l_j² / (2c(K + 1)) ≤ W_j n² / (2c(K + 1))` to `|S_a|`.
   Summing, `|S_a| ≤ n² / (2c(K + 1))`.
5. Combining 1–4: `1/4 - ε - E/(K + 1) ≤ n²/(2c(K + 1))`.

At `θ = π√2` (C9, `c = 1/4`) and any `ε < 1/4`, this gives `n ≥ c₀ √K` for all `K ≥ K₀`, with
`c₀ = √((1/4 - ε)/4)` and `K₀ = 2E/(1/4 - ε)`. With T2c-ba, `N*(K, ε) = Θ(√K)` over valid laws
for badly approximable gates at `ε < 1/4`, at paper level for the lower side.

*Where the method stops.* The Fourier average `S` detects only the `1/4` amplitude of the
`e^{2ikθ}` component of the benchmark, so the bound is empty for `ε ≥ 1/4`. Whether a power lower
rate holds for `1/4 ≤ ε < 1/2` is open; T2c-unb gives only unboundedness there.

### 6.4 Productivity (§A.31)

Under the rule fixed in `AMENDMENT-1.md` §4, T2c is a gem iff T2c-unb is PROVED and a power lower
rate of the fixed form is PROVED. T2c-unb is PROVED. The power lower rate has a paper derivation
(§6.3) in the qualifying form: an explicit badly approximable `θ = π√2`, every permutation, a valid
law, `s = 1/2`, any `ε ∈ (0, 1/4)`. It is not registered and not kernel-checked, so the second leg
is not met as of this record. Under that rule, T2c is not a gem as of this record.
A kernel statement of §6.3's claim, registered by a further amendment
reviewed for that change alone, would decide it. Output class, from the independent result review:
T2c-unb, T2c-ba and T2c-liou are CONFIRMING; the §6.3 lower rate, not kernel-checked, would be
ELABORATING if proved. Nothing is NEW. The overall outcome stays BORDERLINE pending the rate
registered in `AMENDMENT-2.md`.

## 7. Open items

| Item | State |
| --- | --- |
| T2c-rate, `ε < 1/4`: the power lower bound of §6.3 | Paper derivation, not reviewed. Kernel statement to be registered by a further amendment before any proof |
| T2c-rate, `1/4 ≤ ε < 1/2`: any power lower bound | Open; §6.3's method gives nothing there |
| Q3: the same statements for row-stochastic step maps | Open; not registered. The kernel lacks the peripheral-spectrum fact for finite stochastic matrices |
