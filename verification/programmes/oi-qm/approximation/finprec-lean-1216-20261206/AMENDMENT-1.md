# FINPREC-LEAN-1 (#1216): amendment 1, registration of T2c (draft)

- **Amends:** `PLAN.md` in this directory (r2a, accepted at `e2a00f81`). `PLAN.md` §3 provides
  that T2c is registered by an amendment reviewed for that change alone before its proof is
  attempted. This file is that amendment.
- **Status:** draft, awaiting independent review. No T2c proof is attempted before the review
  accepts it. It changes nothing else in `PLAN.md`: definitions, decision rule (§5), stops (§6)
  and the labels already printed in `RESULT.md` stand.
- **Authorization:** the plan's (owner `amaybaum`, #914 comment 7453478218, items 2 and 3). This
  amendment adds no premise and no new kind of work.
- **Names.** `gateLaw`, `realizedLaw`, `horizon_gap`, `forward_dense`, `realizedLaw_add_mul_orderOf`,
  `tracks_of_approx`, `coin_le_half`, `exact_of_not_irrational` and `counter_exact` are those of
  `FinPrecHorizon.lean` at `1cdd491e`. New statements go in the same file. Mathlib names confirmed
  in the thread's environment: `Real.exists_int_int_abs_mul_sub_le`, `Liouville` (definition:
  `∀ n : ℕ, ∃ a b : ℤ, 1 < b ∧ x ≠ a / b ∧ |x - a / b| < 1 / (b : ℝ) ^ n`), `Liouville.irrational`,
  `liouville_liouvilleNumber`. The file gains two imports,
  `Mathlib.NumberTheory.Transcendental.Liouville.LiouvilleNumber` and
  `Mathlib.NumberTheory.DiophantineApproximation.Basic` (for
  `Real.exists_int_int_abs_mul_sub_le`). With the first import, the five
  statements below (three registered, two controls) were elaborated with `sorry` bodies against
  the file at `1cdd491e`, to check that they are well-formed; no proof was attempted.
  The independent confirmation review re-elaborated them with both imports against the file at
  `11c63947`; only `sorry` warnings resulted.

***

## 1. Question

`N*(K, ε)` is the least carrier of a finite step-local realization, one bijection per gate step,
whose law is within `ε` of `gateLaw θ` at every `k ≤ K`. `RESULT.md` fixes `N*(K, 0) = K + 1` for
irrational `θ/π`, and T1b gives `N*(K, 1/2) = 1`. T2c asks, for `0 < ε < 1/2`:

- whether `N*(K, ε)` is unbounded in `K` (forced growth);
- how fast it can grow at most, and how that depends on the Diophantine type of `θ/π`;
- whether a lower rate holds that separates Diophantine types.

## 2. Registered statements

T2c-unb is stated for arbitrary real `μ`, `ξ`, with no validity condition; the upper bounds
construct valid laws. Carriers are `Fin n`; any finite carrier of cardinality `n` is equivalent
to `Fin n`.

```lean
/-- T2c-unb (registered): at every accuracy below `1/2`, a bounded carrier fails at some
horizon, whatever its weights and response. -/
theorem carrier_unbounded {θ : ℝ} (hθ : Irrational (θ / Real.pi)) {ε : ℝ} (hε : ε < 1 / 2)
    (N : ℕ) : ∃ K : ℕ, ∀ (n : ℕ), n ≤ N → ∀ (g : Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
      ∃ k ≤ K, ε < |realizedLaw g μ ξ k - gateLaw θ k|

/-- T2c-ba (registered): for `θ/π` badly approximable with constant `c`, a cycle of at most
`√(πK/(cε)) + 1` states tracks within `ε` to horizon `K`, with a valid law. -/
theorem tracks_badly_approximable {θ c ε : ℝ} (hc : 0 < c)
    (hba : ∀ (p : ℤ) (q : ℕ), 0 < q → c / (q : ℝ) ^ 2 ≤ |θ / Real.pi - p / q|)
    (hε : 0 < ε) (K : ℕ) :
    ∃ (n : ℕ) (g : Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
      (n : ℝ) ≤ Real.sqrt (Real.pi * K / (c * ε)) + 1 ∧
      (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧ (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧
      ∀ k ≤ K, |realizedLaw g μ ξ k - gateLaw θ k| ≤ ε

/-- T2c-liou (registered): for `θ/π` a Liouville number, at every accuracy and every power
`s > 0`, arbitrarily late horizons `K` are tracked by at most `K ^ s` states, with a valid law. -/
theorem tracks_liouville {θ : ℝ} (hθ : Liouville (θ / Real.pi)) {ε s : ℝ} (hε : 0 < ε)
    (hs : 0 < s) (M : ℕ) :
    ∃ K : ℕ, M ≤ K ∧ ∃ (n : ℕ) (g : Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
      (n : ℝ) ≤ (K : ℝ) ^ s ∧
      (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧ (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧
      ∀ k ≤ K, |realizedLaw g μ ξ k - gateLaw θ k| ≤ ε
```

Routes, fixed now and not binding on the statements:

- T2c-unb. For `n ≤ N`, `orderOf g` divides `n!`, which divides `N!`; take the single period
  `P = N!`. `forward_dense` applied to `2Pθ` gives `j₁, j₂` with `gateLaw θ (j₁P) > 1 - δ` and
  `gateLaw θ (j₂P) < δ`, where `δ = (1/2 - ε)`. Take `K = P·max(j₁, j₂)`. Since `orderOf g`
  divides `P`, `realizedLaw_add_mul_orderOf` makes the realized law take one value on
  `{0, j₁P, j₂P}`, and no value lies within `ε` of both a number above `1 - δ` and a number
  below `δ`.
- T2c-ba. `Real.exists_int_int_abs_mul_sub_le` with `n = Q` gives `0 < q ≤ Q` and
  `|q·θ/π - p| ≤ 1/(Q + 1)`; the hypothesis gives `|q·θ/π - p| ≥ c/q`, so `q ≥ c(Q + 1)`.
  `tracks_of_approx` then gives error at most `πK/(c(Q + 1)²)`. Take
  `Q = max 1 ⌈√(πK/(cε))⌉₊`.
- T2c-liou. Choose `m` with `2^{ms - 1} ≥ (2π/ε)^s` and `ε·2^m/π ≥ M + 2`; the Liouville property
  at `m` gives `b ≥ 2` and `a` with `|θ/π - a/b| < b^{-m}`. Take `K = ⌊ε b^m / π⌋₊`, `n = b`, and
  `tracks_of_approx` with `q = b`, `p = a`.

**T2c-rate (question, not registered for the kernel).** Is there, for some `θ` with `θ/π`
badly approximable and some `ε` in `(0, 1/2)`, an explicit unbounded `f` with
`N*(K, ε) ≥ f(K)`, over valid laws or over all real `μ`, `ξ`; in particular a power `K^s`? This
is investigated on paper only. Any statement it finds is committed as a new proposition by a
further amendment, reviewed for that change alone, before it is labelled (`PLAN.md` §5).
The paper investigation is bounded to about one working session; it then reports OPEN with the
gap stated, and no kernel attempt is made before a further amendment registers a statement.

## 3. Controls

All green before any T2c verdict is printed:

| Control | Statement | What it shows |
| --- | --- | --- |
| C7 | `exact_of_not_irrational` (T1c, proved) | For rational `θ/π` a bounded carrier works at every horizon, so irrationality is load-bearing in T2c-unb |
| C8 | `coin_le_half` (T1b, proved) | At `ε = 1/2` one state works at every horizon, so the threshold `ε < 1/2` in T2c-unb is sharp |
| C4 | `counter_exact` (T1e, proved) | Finiteness is load-bearing in T2c-unb |
| C9 | `sqrt_two_badly_approximable`, below | The hypothesis of T2c-ba is inhabited, so T2c-ba is not vacuous |
| C10 | `liouville_inhabited`, below | The hypothesis of T2c-liou is inhabited, so T2c-liou is not vacuous |

```lean
/-- C9: `θ = π√2` satisfies T2c-ba's hypothesis with `c = 1/4`. -/
theorem sqrt_two_badly_approximable :
    ∀ (p : ℤ) (q : ℕ), 0 < q →
      (1 / 4 : ℝ) / (q : ℝ) ^ 2 ≤ |Real.pi * Real.sqrt 2 / Real.pi - p / q|

/-- C10: `θ = π · liouvilleNumber 2` satisfies T2c-liou's hypothesis. -/
theorem liouville_inhabited : Liouville (Real.pi * liouvilleNumber 2 / Real.pi)
```

C9's route: `2q² - p² ≠ 0` (irrationality of `√2`), so `|√2 - p/q| · |√2 + p/q| ≥ 1/q²`; when
`0 < p/q < √2 + 1` the second factor is below 4, and otherwise `|√2 - p/q| ≥ 1`.

## 4. Decision rule, stops and productivity (fixed now)

- Labels as in `PLAN.md` §5: PROVED, REFUTED, OPEN, for the statements above as committed.
  A statement is reformulated only by weakening it, recorded beside the original; a form found
  during an attempt is a new proposition and is reported as found in discovery.
- Stops as in `PLAN.md` §6. Bounded effort: about two working sessions per registered statement,
  then OPEN with the gap stated. A literature or `main` source already stating a registered
  statement is recorded, the novelty is re-scoped, and the kernel proof continues.
- **Productivity (§A.31).** T2c is a gem iff T2c-unb is PROVED and, in addition, a power lower
  rate is PROVED: for some explicit `θ` with `θ/π` badly approximable, some `ε ∈ (0, 1/2)` and
  some `s > 0` and `c₀ > 0`, every finite step-local realization (`g` any permutation of `Fin n`,
  not only a cycle) with a valid law that is within `ε` of `gateLaw θ` at every `k ≤ K` has
  `n ≥ c₀ K^s` for all sufficiently large `K`. Its exact statement is registered by a further
  amendment before any proof. A rate slower than every power, or one proved only for single
  cycles, does not qualify. T2c-unb alone shows that growth is forced but gives no rate a Level-B
  class could declare, and it follows the periodicity route of T1a; with T2c-ba and T2c-liou and
  without a rate, the outcome is reported as not a gem.
  The output class (NEW, POSITIVE, ELABORATING, CONFIRMING, BORDERLINE) is assigned by the
  independent result review.

## 5. What each answer decides for Level B

The scope is that of `RESULT.md` §5: one gate with `θ/π` irrational, one read in a fixed basis,
a finite carrier with one bijection per gate step.

- **T2c-unb PROVED.** A Level-B class containing such a gate must declare carrier growth that is
  unbounded in `K` at every accuracy `ε < 1/2`. Horizon dependence of the weights or response
  alone does not suffice. No rate follows.
- **T2c-unb REFUTED.** Some bounded carrier tracks the gate to every horizon within some
  `ε < 1/2`, with horizon-dependent weights and response, and a Level-B class need declare no
  carrier growth at that accuracy.
- **T2c-ba PROVED.** For badly approximable gates the declared growth need be no faster than
  `√(πK/(cε)) + 1`, below the exact law `K + 1` once `K > π/(cε)`; at `ε > 0` and large `K`,
  exactness is not the cost driver.
- **T2c-liou PROVED.** For Liouville gates, along a sequence of horizons, carriers below every
  power of `K` suffice. With T2c-ba, the proven upper bounds on `N*(K, ε)` differ by the
  Diophantine type of `θ/π`; whether `N*(K, ε)` itself does is T2c-rate.
- **Upper bounds are not a separation.** A Diophantine separation of the forced growth needs a
  lower rate for some gate above the Liouville upper bound along the same horizons, which is
  T2c-rate. Without it, only the proven upper bounds are shown to depend on the gate angle, not
  the growth a Level-B class must declare.
- **OPEN outcomes** decide nothing for Level B.

## 6. Goal link (§A.47)

Serves #1216, ranked foundational by the owner. It decides whether the carrier of a finite
step-local Level-B realization of an irrational gate must grow with the horizon at fixed accuracy,
and how its upper growth depends on the gate angle. It does not presuppose the answer.

## 7. §A.42 item 8 trace

No reference to content off `main` is added beyond those traced in `PLAN.md` §8. Results will rest
on `FinPrecHorizon.lean` in this directory.
