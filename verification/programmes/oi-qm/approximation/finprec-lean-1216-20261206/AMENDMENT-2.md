# FINPREC-LEAN-1 (#1216): amendment 2, registration of T2c-rate (draft)

- **Amends:** `PLAN.md` (r2a, accepted at `e2a00f81`) as amended by `AMENDMENT-1.md` (accepted
  with nits at `11c63947`, nit applied at `a59bed52`). `AMENDMENT-1.md` §4 fixes the form of the
  power lower rate that qualifies for productivity and requires its exact statement to be
  registered by a further amendment before any proof. This file is that amendment.
- **Status:** draft, awaiting independent review, together with the T2c results at `bc9fcce8`. No
  proof of the statements below is attempted before that review accepts both.
- **Unchanged:** every statement registered in `PLAN.md` and `AMENDMENT-1.md`, their labels in
  `RESULT.md`, the decision rule (`PLAN.md` §5), the stops (`PLAN.md` §6) and the productivity rule
  (`AMENDMENT-1.md` §4). The range `1/4 ≤ ε < 1/2` stays open and is not registered here.
- **Authorization:** the plan's (owner `amaybaum`, #914 comment 7453478218, items 2 and 3). No
  premise is added and no new kind of work.
- **Source:** the paper derivation in `RESULT.md` §6.3 (bounded investigation under
  `AMENDMENT-1.md` §2), not independently reviewed. Its claim is registered here unchanged in
  content.
- **Well-formedness:** the three statements below were elaborated with `sorry` bodies against
  `FinPrecHorizon.lean` at `bc9fcce8`, with its three imports; the only diagnostics were three
  `declaration uses 'sorry'` warnings. That check file is not committed. The independent review
  re-elaborated them at `b49e8005`; only `sorry` warnings resulted.

***

## 1. Registered statements

The class and the notation are those of `RESULT.md` §1: `realizedLaw` and `gateLaw` as in
`FinPrecHorizon.lean`, carriers `Fin n`, one bijection per gate step, and a valid law (`μ ≥ 0`,
`∑ μ = 1`, `0 ≤ ξ ≤ 1`).

```lean
/-- T2c-rate (registered): for `θ/π` badly approximable with constant `c` and `ε < 1/4`, every
finite step-local realization with a valid law tracking within `ε` to horizon `K` satisfies
`n² ≥ 2c((1/4 - ε)(K + 1) - E)`, with `E = 1/(2|sin θ|) + 1/(4|sin 2θ|)`. -/
theorem carrier_lower_rate {θ c ε : ℝ} (hc : 0 < c)
    (hba : ∀ (p : ℤ) (q : ℕ), 0 < q → c / (q : ℝ) ^ 2 ≤ |θ / Real.pi - p / q|)
    (hε : ε < 1 / 4) (K n : ℕ) (g : Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ)
    (hμ : ∀ i, 0 ≤ μ i) (hμ1 : ∑ i, μ i = 1) (hξ : ∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1)
    (h : ∀ k ≤ K, |realizedLaw g μ ξ k - gateLaw θ k| ≤ ε) :
    2 * c * ((1 / 4 - ε) * (K + 1)
        - (1 / (2 * |Real.sin θ|) + 1 / (4 * |Real.sin (2 * θ)|))) ≤ (n : ℝ) ^ 2

/-- T2c-rate-√2 (registered): the form fixed in `AMENDMENT-1.md` §4, at `θ = π√2`, with
`s = 1/2`, for every `ε ∈ (0, 1/4)`. -/
theorem carrier_lower_sqrt_two {ε : ℝ} (hε0 : 0 < ε) (hε : ε < 1 / 4) :
    ∃ (c₀ : ℝ) (K₀ : ℕ), 0 < c₀ ∧ ∀ K : ℕ, K₀ ≤ K →
      ∀ (n : ℕ) (g : Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
        (∀ i, 0 ≤ μ i) → ∑ i, μ i = 1 → (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) →
        (∀ k ≤ K, |realizedLaw g μ ξ k - gateLaw (Real.pi * Real.sqrt 2) k| ≤ ε) →
        c₀ * (K : ℝ) ^ ((1 : ℝ) / 2) ≤ n

/-- C11 (registered control): at `θ = π√2` and every `ε ∈ (0, 1/4)`, every horizon `K` has a valid
realization within `ε` on at most `√(4πK/ε) + 1` states, so the hypotheses of
`carrier_lower_sqrt_two` are met at every `K` and its exponent `1/2` cannot be raised. -/
theorem sqrt_two_tracked {ε : ℝ} (hε0 : 0 < ε) (hε : ε < 1 / 4) (K : ℕ) :
    ∃ (n : ℕ) (g : Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
      (n : ℝ) ≤ Real.sqrt (4 * Real.pi * K / ε) + 1 ∧
      (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧ (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧
      ∀ k ≤ K, |realizedLaw g μ ξ k - gateLaw (Real.pi * Real.sqrt 2) k| ≤ ε
```

Hypotheses and constants:

- `c > 0` is the bad-approximability constant, in the form T2c-ba uses:
  `c/q² ≤ |θ/π − p/q|` for every `p : ℤ` and `q > 0`. With `q = 1` it forces `c ≤ 1/2`, and it
  forces `θ/π` irrational, so `sin θ` and `sin 2θ` are nonzero.
- `ε < 1/4` is the range where the route below gives a bound. For `ε < 0` the tracking hypothesis
  fails at `k = 0` and the statement holds vacuously.
- `E = 1/(2|sin θ|) + 1/(4|sin 2θ|)` bounds the benchmark's oscillating terms; it is written out in
  the statement.
- `carrier_lower_sqrt_two` is the form `AMENDMENT-1.md` §4 fixed. It names an explicit badly
  approximable `θ = π√2`, takes every `ε ∈ (0, 1/4)`, quantifies over every permutation of `Fin n`
  with a valid law, and has `s = 1/2`. A route through `carrier_lower_rate` and C9 is expected to
  give `c₀ = √((1/4 − ε)/4)` and `K₀ = ⌈2E/(1/4 − ε)⌉₊` at `θ = π√2`, but the statement fixes
  neither.

## 2. Control

| Control | Statement | What it shows |
| --- | --- | --- |
| C11 | `sqrt_two_tracked` | At `θ = π√2` and every `ε ∈ (0, 1/4)` the tracking hypothesis of `carrier_lower_sqrt_two` is met at every horizon, so that statement is not vacuous. Its bound `√(4πK/ε) + 1` also shows the exponent `1/2` cannot be raised |

C11's route: `tracks_badly_approximable` with `c = 1/4`, whose hypothesis is C9
(`sqrt_two_badly_approximable`), and `π K / ((1/4) ε) = 4πK/ε`. C9 also shows that
`carrier_lower_rate`'s hypothesis is inhabited.

## 3. Proof route (fixed now, not binding on the statements)

A real-valued form of `RESULT.md` §6.3, with the test sequence `cos(2kθ)` in place of `e^{-2ikθ}`.

1. *Geometric sums.* For `x` with `sin(x/2) ≠ 0` and every phase `φ`,
   `|∑_{t < T} cos(x t + φ)| ≤ 1/|sin(x/2)|`, from the telescoping identity
   `2 sin(x/2) cos(xt + φ) = sin(x(t + 1/2) + φ) − sin(x(t − 1/2) + φ)`.
2. *Benchmark.* `gateLaw θ k · cos(2kθ) = cos(2kθ)/2 + 1/4 + cos(4kθ)/4` (`gateLaw_eq_half`), so
   `|∑_{k ≤ K} gateLaw θ k · cos(2kθ) − (K + 1)/4| ≤ E` by step 1.
3. *Tracking.* `|∑_{k ≤ K} (realizedLaw − gateLaw)(k) · cos(2kθ)| ≤ ε (K + 1)`.
4. *Realization, state by state.* `∑_k realizedLaw g μ ξ k · cos(2kθ) = ∑_c μ c · ∑_k ξ((gᵏ) c) cos(2kθ)`.
   For each state `c`, pigeonhole on `0..n` gives a period `1 ≤ l ≤ n` with `(gˡ) c = c`. Splitting
   `k = r + t l` and applying step 1 with `x = 2lθ` gives
   `|∑_{k ≤ K} ξ((gᵏ) c) cos(2kθ)| ≤ l / |sin(lθ)|`, using `0 ≤ ξ ≤ 1`. No cycle decomposition is
   needed.
5. *Diophantine input.* `|sin(πx)| ≥ 2 · dist(x, ℤ)` (Jordan's inequality, `Real.mul_le_sin`),
   and the hypothesis at `q = l` gives `dist(lθ/π, ℤ) ≥ c/l`, so `|sin(lθ)| ≥ 2c/l` and
   each state contributes at most `μ c · l²/(2c) ≤ μ c · n²/(2c)`. Summing with `∑ μ = 1`, the
   realized sum is at most `n²/(2c)` in absolute value.
6. Steps 2–5 give `(K + 1)/4 − E − ε(K + 1) ≤ n²/(2c)`, which is the statement.

`carrier_lower_sqrt_two` follows from `carrier_lower_rate` at `θ = π√2`, `c = 1/4` (C9), with
`n² ≥ ((1/4 − ε)K)/4` once `K ≥ 2E/(1/4 − ε)` and `Real.sqrt_le_sqrt`.

## 4. Budget, stops and labels

- Labels as in `PLAN.md` §5 (PROVED, REFUTED, OPEN), for the statements as committed here. A
  statement is reformulated only by weakening it, recorded beside the original. A form found during
  an attempt is a new proposition, reported as found in discovery, and is not labelled under this
  amendment.
- Budget: about two working sessions for `carrier_lower_rate`, and about one session each for
  `carrier_lower_sqrt_two` and C11, then OPEN with the gap stated.
- Stops: those of `PLAN.md` §6. In addition, if step 4 or step 5 of the route fails on paper during
  the kernel attempt, the attempt stops and the failure is reported. The statement is not edited
  to fit.
- `1/4 ≤ ε < 1/2` is not attempted.

## 5. What each outcome decides

The scope is that of `RESULT.md` §5: one gate, one read in a fixed basis, a finite carrier with one
bijection per gate step, and here a valid law.

- **PROVED (`carrier_lower_rate` and `carrier_lower_sqrt_two`).** `carrier_lower_sqrt_two` PROVED,
  with C11 green, meets the second leg of the productivity test of `AMENDMENT-1.md` §4, together
  with T2c-unb. A Level-B class containing a
  badly approximable gate, realized step-locally with valid laws at accuracy `ε < 1/4`, must
  declare carrier growth of at least order `√K`. With T2c-ba, `N*(K, ε)` over valid laws is of
  order `√K` for such gates. With T2c-liou, gates of different Diophantine type differ in
  `N*(K, ε)` over valid laws itself, at `ε < 1/4`: at
  `θ = π√2` it is at least `c₀ √K`, while for a Liouville gate, along a sequence of horizons, it is
  at most `K^s` for every `s > 0`. The output class is assigned by the independent result review.
- **REFUTED.** A kernel-checked counterexample to a statement as written: the paper derivation in
  `RESULT.md` §6.3 is wrong in the refuted part, the second productivity leg is not met, and the
  claim is withdrawn from `RESULT.md` §6.3 where it is stated.
- **OPEN.** Nothing is decided for Level B. `RESULT.md` §6.3 stays a paper derivation, not
  kernel-checked, and the second productivity leg stays unmet.
- **C11 PROVED** is a precondition of reporting `carrier_lower_sqrt_two` as PROVED; if C11 fails,
  no verdict on it is printed.

## 6. Goal link (§A.47)

Serves #1216, ranked foundational by the owner. It decides whether the carrier growth a Level-B
class must declare at fixed accuracy has a power lower rate for some gate, and so whether
`N*(K, ε)` itself depends on the Diophantine type of the gate angle. It does not presuppose the
answer.

## 7. §A.42 item 8 trace

No reference to content off `main` is added beyond those traced in `PLAN.md` §8. Results will rest
on `FinPrecHorizon.lean` in this directory.
