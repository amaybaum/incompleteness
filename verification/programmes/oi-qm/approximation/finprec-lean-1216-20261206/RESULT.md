# FINPREC-LEAN-1 (#1216): result

- **Accountable Issue:** #1216 (OI-QM-APPROX-1). Plan: `PLAN.md` in this directory (r2a, accepted),
  whose registered statements were committed to the branch in `PLAN.md` at `e2a00f81` before any
  proof was attempted; `FinPrecHorizon.lean` (commit `1cdd491e`) states them verbatim.
- **Kernel file:** `FinPrecHorizon.lean` in this directory, `import OIBridge.DiscreteCompletion`.
  Checked against the OIBridge modules of `main` at `D` = `4a2c1d9bbffd72e13936fa194c1f607e90854a0e`
  (toolchain `leanprover/lean4:v4.33.0`).
- **Recipe (§A.42 item 1).** From `verification/lean-mathlib/` at a commit containing this
  directory, with the OIBridge modules built: `lake env lean <this directory>/FinPrecHorizon.lean`.
  Expected: exit status 0, no error or warning, and fourteen `#print axioms` lines, each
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
growth that a Level-B class must declare. That growth at `ε > 0` is T2c, which is open. The restriction loses the adaptive,
intermediate-read and composition content of Level B, and the results say nothing about infinite
carriers (T1e), scheduled protocols (T1f) or stochastic step maps or non-invertible step maps.

Comparison with Main:588 (clause (5), capacity, at `D`): clause (5) bounds the label count of the
general construction above by `(K+1)·log₂|V_reach| + K·log₂ G` bits at accuracy set by the grid
`G`. T2-exact+ is an exact (`ε = 0`) lower bound for one gate: `log₂(K + 1)` bits, below the
`Ω(K)`-bit floor clause (5) states on memory-chain families. It does not strengthen that floor,
at `ε = 0` or at `ε > 0`.

At `ε > 0` the carrier law is not settled here. T2a bounds it above through rational
approximations of `θ/π`; the error bound grows with `K`, so the resulting growth depends on the
Diophantine type of `θ/π`. The ε-dependent law (T2c) and the stochastic case (Q3) were not
registered and were not attempted.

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

## 6. Open items

| Item | State |
| --- | --- |
| T2c: `N*(K, ε)` for `ε > 0` and its dependence on the Diophantine type of `θ/π` | Open. Proposed for registration in `AMENDMENT-1.md` (draft, under review); no proof is attempted before that review |
| Q3: the same statements for row-stochastic step maps | Open; not registered. The kernel lacks the peripheral-spectrum fact for finite stochastic matrices |
