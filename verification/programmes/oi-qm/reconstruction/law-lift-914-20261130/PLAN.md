# LAW-LIFT under #914: is the LIFT obstruction a property of the probability law?

**Standing.** Paper-only bounded unit on [#914, row 12][issue], authorized at [#914 comment 7270647045][owner]. Writer: Claude. Drafting base: `main` at `f076f4c2`.
- This is revision 1. It answers the REVISE review of `8394b0a4`.
- An independent non-author reviewer accepts this exact plan before any argument. The report then gets its own review.
- The unit uses no computation and no Lean, makes no manuscript or registry edit, and adopts no premise.
- F-A and F-B (#914 c.7270573248) are unverified hypotheses under test.

**Goal link (§A.47).** Item served: row 12 / L3, and through it O-PHASE and the row-14 measure fork. The unit decides two things:
- whether the LIFT obstruction is a property of the probability law;
- whether any alternative invariant law admits the lift, is independently justified, is robust, and supplies an available operation outside both invariants.

The owner's five requirements map onto the unit as follows: law dependence (Q1), independent justification (Q3), robustness (Q4), reproducibility (R-E, R-A) and neutrality (outcome rule).

**Two distinctions held throughout.**
- A law that permits a lift, or quantum-like behaviour, is not thereby a physically justified law.
- Finding no independently justified positive within the closed list below does not establish that no such law exists.

## Definitions

**Model.** As in the preserved [LIFT report][lift]:
- `Λ = ℤ³`, `(q, α, d) = (2, 1, 3)`, `X = (𝔽₂^Λ)²`;
- the native tick `F(u,v) = (Pu − v, u)`, and the shifts `τ_n`;
- the target `G(x,y) = (βP_ℝ x − y, x)` with `β = 1/3`;
- the readout `u₀`, with `b = (−1)^{u₀}`;
- `U h = h∘F` and `T_n h = h∘τ_n`;
- `L = U + U⁻¹ − β Σ_k (T_{e_k} + T_{−e_k})`, `m = 2cos ω − 2β Σ_k cos k_k`, `V = {m = 0} ⊂ T⁴`.

**Laws.**
- `Inv` is the set of Borel probabilities on `X` invariant under `F` and every `τ_n`.
- `σ_h` is the joint spectral measure of `h` for `(U, T_{e_1}, T_{e_2}, T_{e_3})`.
- `H_V = {h ∈ L²(μ) : σ_h(V^c) = 0} = ker L`.
- `Alg ⊂ Inv` is the set of Haar laws of closed subgroups `K` with `FK = K` and `τ_n K = K`. Equivalently, it is the set of `A`-invariant submodules `N = K^⊥ ⊂ R²` (LIFT equation (2)). Within `Alg`, `u₀` is either fair or almost surely constant.

**Admissible positive (non-triviality).** A positive requires a law `μ` that is
- ergodic for the joint `ℤ × ℤ³` action, and
- has `E_μ b = 0`.

These conditions exclude constant predictors, ergodic-component bias and degenerate preparations. For example, `0.8δ₀ + 0.2·Haar` is not ergodic, and each of its components is degenerate or negative. A non-ergodic law is judged component by component.

There are two kinds of positive:
- **E-positive.** There is a measurable Φ with LIFT's exact almost-sure intertwining in space and in one tick, finite variance at one site, and a Borel `D` with `D(f) = u₀` μ-almost surely.
- **A-positive.** For every `δ > 0` there is an `f` with `|f| ≤ 1`, `δ(f) = ‖Lf‖_{L²(μ)} ≤ δ`, and `p(f) = μ{bf ≥ 1/2} ≥ 3/4`. This is the [Approximate LIFT][alift] zero-threshold decoder with open margin `1/2`. Because `E b = 0`, the constant-predictor baseline is `1/2`.

A positive is a single law. Sequences of laws are reported as findings only.

**Readout class (interface leg).** `𝓡` is the set of Boolean functions `r` of the current slice on a finite window, in C-ENV's window convention (`cenv-screen-20261127/PLAN.md:115-124`), that are balanced under Haar. Write `b_r = (−1)^r`, and define `p_r` as `p` with `b` replaced by `b_r`.

## Questions

Each question carries its own status: VERIFIED, REFUTED, or INCONCLUSIVE with the open step named. The two directions of every equivalence are separate (§A.34).

- **Q1a⇒.** The current scalar `f` of any E-lift lies in `H_V`.
- **Q1a⇐.** Every real `f ∈ H_V`, with LIFT's kinematics `x_j = T_j f` and `y_j = U⁻¹T_j f`, is an E-lift.
- **Q1b.** For every `μ ∈ Inv` and `λ > 0`, `|E_μ[bf]|² ≤ (λ²‖f‖² + δ²) ∫ dσ_b/(λ² + m²)`. As a consequence, every A-positive needs `σ_b(V) ≥ 1/64`, because `p ≤ (2/3)(1 + σ_b(V)^{1/2})` in the limit.
- **Q1c (law leg).** Is some ergodic, fair law in `Inv` other than full Haar a positive?
- **Q1d (interface leg).** Under full Haar, is every `r ∈ 𝓡` non-positive under E and under A?
- **Q2 (algebraic classification).** For each ergodic, non-degenerate `μ_K`:
  - express `σ_b` as Haar measure on `Γ^⊥`, where `Γ` is the stabilizer of `b`'s label in `R²/N`;
  - classify every coset of a positive-dimensional closed subgroup of `T⁴` contained in `V`; finite `Γ^⊥` is characterized, not enumerated.

  Positivity rule:
  - `σ_b(V) = 1` gives an E-positive, with `f = b`.
  - `σ_b(V) < 1/64` gives not A-positive, by Q1b.
  - For `1/64 ≤ σ_b(V) < 1`, the class is A-positive only if an explicit `f` is exhibited, and not A-positive only if a defect floor is proved. Otherwise it is INCONCLUSIVE.

  Q2 also decides the sub-question **Q2-sum**: is `K_σ + K_{σ′}` with `σ′ ≠ ±σ` a positive? Either outcome is a finding.
- **Q3 (justification).** Apply Q0 to every positive class in Q2's classification and to every exhibited positive in `Inv \ Alg`.
- **Q4 (robustness).** Apply the robustness rule to the same set.
- **Q5 (escape).** Apply the escape rule to the same set.

## Q0: closed list, fixed now

The list and its reasons rest on records on `main` at `f076f4c2`. None of the reasons mentions the lift, the wave target, `V`, `m` or `u₀`. A law passes Q0 only through an entry below, with every free parameter either fixed by the cited record or judged by the tuning test.

| Entry | Source at `f076f4c2` | Physical reason it qualifies |
|---|---|---|
| A1 Full product Haar | `papers/Main.md:56` (Lemma 3: invariant, maximal-entropy measure); `nr1-near-return-20261116/NR-1.md:103`, `:313` | The framework's own measure posit, which in infinite volume is the limit of its finite counting measures |
| A2 Counting law of the cubic torus `(ℤ/L)³`, lifted to `L`-periodic configurations, for each `L` that NR-1 admits | `Main.md:56` (counting measure on a finite representative); `NR-1.md:103`, `:313` | Lemma 3's measure on the framework's finite representative. `L` is not fixed by the record, so the family is judged by the tuning test |
| A3 Cesàro limits of `F^t_*μ₀`, for `μ₀` in: Haar; the Node 10 law on `{u = 0}`; low-entropy Bernoulli product laws | `cenv-screen-20261127/REPORT.md:207-215`, `:241-247`, `:252` | Generated by the native dynamics from recorded preparations, in P2-MIN's sense (G) (`p2-min-20261127/PLAN.md:62`). The Bernoulli parameter is free and is judged by the tuning test. A limit whose existence or identity is unproved yields INCONCLUSIVE, not a pass |

**Exclusions, each for a reason other than its outcome:**
- Invariance alone, because it is necessary but not physical (owner decision).
- A subgroup or law cut out by writer-chosen symmetries, directions, sublattices, cosets or time origins, because the free choice is not fixed by any record (`p2-min-20261127/PLAN.md:63-64`, clause (S)).
- Any law defined through `V`, `m`, `β`, the target, the lift, `u₀` or recoverability, because that is target-dependent.
- P2-MIN's x4–x8 and C-ENV's Lagrangian class, because they are not laws in `Inv`:
  - x4 is a readout;
  - x5 is non-stationary;
  - x6 lives on the real space `Y`;
  - x8 changes the rule;
  - x7 failed P2-MIN's Q0 (`p2-min-20261127/REPORT-r2.md:332`);
  - the C-ENV class is empty (`cenv-screen-20261127/REPORT.md:16`, `:27`).
- Mixtures, because no entry fixes mixing weights. Only ergodic laws are judged.

**Tuning test.** A family with a free parameter passes only if every admissible value yields a positive (P2-MIN `PLAN.md:75-76`).

**Counterfactual check.** Each entry's source predates LAW-LIFT (C-ENV and P2-MIN, 2026-11-27; NR-1 and Main earlier) and names neither K-diag nor K-stag. Deleting both disclosed positives from this plan changes no entry and no exclusion. The exclusions remove, along with them, negatives such as the sector sum in Q2-sum, so they are not tailored to exclude the positives.

**Fixity.** Q0 is fixed at this commit. After the argument it is not extended, relaxed or reinterpreted. A law outside the list fails Q0 however it performs. Widening the list is a separate owner decision and does not change this unit's verdict.

**Q0 controls, with answers fixed now:**
- **Q0+.** Product Haar passes, through A1.
- **Q0−1.** "Haar law on the support of `ker L`" fails, by the third exclusion.
- **Q0−2.** `K_σ` fails, because its direction `σ` and its slice relation are free choices fixed by no record.

## Robustness rule

**Classes that cannot fail, stated now.** For a bounded positive `f`, `|Lf| ≤ 2 + 6β`. The following bounds hold:
- TV perturbation: `δ² ≤ δ₀² + 16ε`;
- target perturbation: `δ_{β′} ≤ δ_β + 6|β′ − β|`;
- short-time noise on a cylinder `f`: defect `O(√(εT))`.

These three classes are reported, but they are not discriminating, and they enter no verdict.

**P-noise.**
- Start from `X₀ ~ μ` and set `X_{t+1} = N_ε(F X_t)`, where `N_ε` flips each current-slice bit independently with probability `ε`.
- `f` is a Borel function defined everywhere. Its cylinder formula, or the version the report names, also serves off `supp μ`.
- `p_T = P(b(X_T) f(X_T) ≥ 1/2)`.
- `δ_T² = (T−1)⁻¹ Σ_{t=1}^{T−1} E|f(X_{t+1}) + f(X_{t−1}) − β Σ_k (f∘τ_{e_k} + f∘τ_{−e_k})(X_t)|²`, with `T ≥ 2`.

**Discriminating class: zero-noise stochastic stability (`εT → ∞`).** A positive `μ` is
- **ROBUST** if `μ` is a weak-* limit, as `ε → 0`, of shift-invariant stationary laws of the `N_ε∘F` chain;
- **FINE-TUNED** if this is proved false;
- **INCONCLUSIVE** if neither is proved.

ROBUST and FINE-TUNED are complementary. Separately, the report states whether the long-run P-noise accuracy `lim_T p_T` stays at or above `3/4`, with the values ABOVE, BELOW, NEITHER (proved to oscillate) or INCONCLUSIVE.

## Q5: executable escape check

- **Carrier and target.** For each finite window `W`, `Θ_W(O) = P_W O P_W` is a finite matrix on `ℂ^{Conf_W}`, where `P_W` is the conditional expectation onto `W`-cylinder functions. This matches L3's finite codomain (`lift-source-audit.md:318-320`).
- **Invariants on `L²(μ)`.** An operator is nonnegativity-preserving if it maps every `h ≥ 0` to a function `≥ 0`. It is ones-fixing if it fixes the ray of `1` (#914 body line 109).
- **Stated access `𝓘_μ`.** The closure under composition and convex combination of `U^{±1}`, `T_n` and the `P_W`. Each generator is positive and unital, so `𝓘_μ` lies inside both invariants.
- **Operators tested.**
  - `J_F` (`complex-carrier-20261126/REPORT-r2.md:85-91`);
  - the transported Laplacian `Σ_k (T_{e_k} + T_{−e_k})`;
  - real-linear combinations of lifted fields transported by Θ;
  - any non-integer-time wave propagator. Defining one needs an interpolation premise, which stops the unit.
- **Verdict.**
  - ESCAPES if the report derives, from `F`, `μ` and the lift alone, an executing process that realizes a tested operator whose `Θ_W` image lies outside an invariant.
  - REPRESENTED-ONLY if every tested operator outside an invariant lacks such a derivation, and the report shows that it is not in `𝓘_μ`.
  - INCONCLUSIVE otherwise.

## Outcome rule (neutral)

The outcome is the tuple
`(Q1a⇒, Q1a⇐, Q1b, Q1c, Q1d, Q2 class table, Q2-sum, Q3, Q4 stability and long-run accuracy, Q5)`,
each with its own status. The verdict is VOID if any control fails. Positive, negative and INCONCLUSIVE values are equally valid deliverables, and the report text is generated from the proofs.

**Stated openly.** If K-diag's direct check survives review, Q1c = LAW-DEPENDENT in every non-VOID outcome. The informative outputs are then Q1d, Q2, Q3, Q4 and Q5.

## Controls (established answers only; each failure is VOID)

| ID | Reference outcome |
|---|---|
| R-E | Reproduces the [LIFT report][lift] at `127b5a65` (on `main`). Under full Haar, every E-lift is constant almost surely and decodes with probability `1/2`. |
| R-A | Reproduces the [Approximate LIFT report][alift] at `96cbc12a`. Under full Haar, `p ≤ min{1, (2/3)(1 + (8√3/π)√δ)}`; `p ≥ 3/4` implies `δ ≥ π²/12288`; the density bound is `96/π³`. The reference is off `main` on PR #1636. Under §A.42 item 8 it is a comparison target that the report re-derives, not support. |
| K-const | `m(0,0) = 2 − 6β = 0`. Constant `f` and degenerate laws are not positives. |
| K-diag (disclosed) | `K_σ = {u_j = g(j·σ), v_j = g(j·σ−1)}` with Haar law (`g` i.i.d. fair). Direct check: `(Pu)_j = g(s+1) + g(s−1)` in `𝔽₂`, so `F` acts as `g ↦ g(·+1)`. With `c_r = (−1)^{g(r)}`, `Lb = (1 − 3β)(c_{+1} + c_{−1}) = 0` at `β = 1/3`. The law is ergodic and has `E b = 0`. Q2 must agree. Its Q3, Q4 and Q5 values are derived, not assumed. |
| K-stag (disclosed) | The uniform law on `{(c, c+1), (c+1, c)}`, where `c_j = j₁ + j₂ + j₃ mod 2`. Direct check: `Pc = 0`, so `F` and every `τ_{±e_k}` swap the two points. Then `Lb = (6β − 2)b = 0`. The law is ergodic, has `E b = 0`, and lies in `Inv \ Alg`. |
| K-β | At `β ≠ 1/3`, K-diag's residual `(1 − 3β)(c_{+1} + c_{−1})` is nonzero. |

The two disclosed positives are controls only. Q2-sum is a question, not a control.

## What outcomes establish and do not

- **LAW-DEPENDENT** establishes that, for this tuple, target, readout and these contracts, the Haar obstruction is not universal over invariant laws. It does not establish that any such law is physical.
- **A positive that passes Q0, is ROBUST and ESCAPES** is a candidate packet for O-IF-SELECT, with the law as the changed premise. It does not establish sourcing, an extension `E` or any part of F2.
- **Failing Q0, FINE-TUNED or REPRESENTED-ONLY** settles that law and contract only.
- **NOT-LAW-DEPENDENT-IN-`Alg`** covers algebraic laws only.
- **No outcome** shows that F-B holds programme-wide, or impossibility beyond the class decided. No outcome changes a kernel status or the frozen-sourcing verdict. Physical measurement sourcing remains NOT PASSED.

## Scope, size and stop

- **Scope.** The fixed tuple, target, readout class and contracts; laws in `Inv`; the classification over `Alg`.
- **Finite-order points.** The finite-order part of `V` is not enumerated; a Conway–Jones-type classification would be INCONCLUSIVE.
- **Size.** Report of at most about 12 pages. A step needing more than about 2 pages of new argument is INCONCLUSIVE, with the step named.
- **Stop.** One report, at the first of:
  - every component decided;
  - a step needing a new physical premise (recorded, not adopted);
  - an INCONCLUSIVE component on which the remaining components depend.

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[owner]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7270647045
[lift]: https://github.com/amaybaum/incompleteness/blob/127b5a65beb4be1690cb3f1010e5fe00065452b5/verification/programmes/oi-qm/reconstruction/lift-914-20261128/REPORT.md
[alift]: https://github.com/amaybaum/incompleteness/blob/96cbc12a9151a8a7d097a5e2eee2caefc5340d0c/verification/programmes/oi-qm/reconstruction/approximate-lift-914-20261128/REPORT.md
