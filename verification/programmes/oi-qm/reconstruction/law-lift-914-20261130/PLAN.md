# LAW-LIFT under #914: is the LIFT obstruction a property of the probability law?

**Standing.** Paper-only bounded unit on [#914, row 12][issue], authorized at [#914 comment 7270647045][owner]. Writer: Claude. Drafting base: `main` at `f076f4c2`.
- This is revision 2. It answers the REVISE review of `8394b0a4` and the targeted re-review of `527f72fe` (N1–N8).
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

**Admissible positive (non-triviality).** Every law is judged as a whole; it need not be ergodic. Let `𝓘` be the σ-algebra of events invariant under `F` and every `τ_n`. Write:
- `p(f) = μ{bf ≥ 1/2}`, the [Approximate LIFT][alift] zero-threshold decoder with open margin `1/2`;
- `p₀(μ) = sup{p(f) : f is 𝓘-measurable, |f| ≤ 1}`, the best predictor built from invariant quantities.

A positive must meet two conditions:
- **Balance.** `E_μ b = 0` for the whole law.
- **Margin.** The success probability is at least `max{3/4, p₀(μ) + 1/4}`.

Together these exclude constant predictors and biased-component shortcuts. For example:
- `0.8δ₀ + 0.2·Haar` has `E b ≠ 0`, so it fails balance.
- A balanced law with biased components has `p₀ > 1/2`, so its margin target rises accordingly.

**Degenerate preparations.** A law is a degenerate preparation if `u₀` is almost surely constant under it.

**Finite-support and zero-entropy laws.** Ergodic laws with finite support or zero entropy density are admitted, with their entropy density reported. Their exclusion would rest on reasons independent of the target, and the record gives such reasons against excluding them:
- Main Lemma 3's own measure on the finite representative (`Main.md:56`, entry A2) is finitely supported in each period.
- By C-ENV Theorem 1(c) (`cenv-screen-20261127/REPORT.md:114`), every invariant algebraic law other than Haar has zero entropy density.

Low entropy is a matter for Q0 to judge, not for the definition of a positive.

**Components.** Judging one ergodic component of an admitted law, instead of the whole law, is a free choice. It falls under the tuning test over that law's components. Each component judged must itself satisfy balance and the margin.

There are two kinds of positive:
- **E-positive.** Balance holds; there is a measurable Φ with LIFT's exact almost-sure intertwining in space and in one tick and finite variance at one site; and there is a Borel `D` with `D(f) = u₀` μ-almost surely, with `u₀` not `𝓘`-measurable.
- **A-positive.** Balance holds, and for every `δ > 0` there is an `f` with `|f| ≤ 1`, `δ(f) = ‖Lf‖_{L²(μ)} ≤ δ`, and `p(f) ≥ max{3/4, p₀(μ) + 1/4}`.

A positive is a single law. Sequences of laws are reported as findings only.

**Readout class (interface leg).** `𝓡` is the set of Boolean functions `r` of the current slice on a finite window, in C-ENV's window convention (`cenv-screen-20261127/PLAN.md:115-124`), that are balanced under Haar. Write `b_r = (−1)^r`, and define `p_r` as `p` with `b` replaced by `b_r`.

## Questions

Each question carries its own status: VERIFIED, REFUTED, or INCONCLUSIVE with the open step named. The two directions of every equivalence are separate (§A.34).

- **Q1a⇒.** The current scalar `f` of any E-lift lies in `H_V`.
- **Q1a⇐.** Every real `f ∈ H_V`, with LIFT's kinematics `x_j = T_j f` and `y_j = U⁻¹T_j f`, is an E-lift.
- **Q1b.** For every `μ ∈ Inv` and `λ > 0`, `|E_μ[bf]|² ≤ (λ²‖f‖² + δ²) ∫ dσ_b/(λ² + m²)`. As a consequence, every A-positive needs `σ_b(V) ≥ 1/64`, because `p ≤ (2/3)(1 + σ_b(V)^{1/2})` in the limit.
- **Q1c (law leg).** Is some law in `Inv` other than full Haar a positive, in the admissible sense above?
- **Q1d (interface leg).** Under full Haar, is every `r ∈ 𝓡` non-positive under E and under A?
- **Q2 (algebraic classification).** For each non-degenerate `μ_K`:
  - express `σ_b` as Haar measure on `Γ^⊥`, where `Γ` is the stabilizer of `b`'s label in `R²/N`;
  - classify every coset of a positive-dimensional closed subgroup of `T⁴` contained in `V`; finite `Γ^⊥` is characterized, not enumerated.

  Positivity rule (A-status):
  - `σ_b(V) = 1` gives an A-positive, with `f = b`, only if `p₀(μ) ≤ 3/4`.
  - `σ_b(V) < 1/64` gives not A-positive, by Q1b.
  - For `1/64 ≤ σ_b(V) < 1`, the class is A-positive only if an explicit `f` is exhibited, and not A-positive only if a defect floor is proved. Otherwise it is INCONCLUSIVE.

  Positivity rule (E-status):
  - `σ_b(V) = 1` gives an E-positive, with `f = b` and the zero-threshold decoder, only if `u₀` is not `𝓘`-measurable (not determined by invariant quantities).
  - For `σ_b(V) < 1`, `b ∉ H_V`. But `u₀ = D(f)` can still hold for a nonlinear `D` and some `f ∈ H_V`. The class is therefore E-positive only if such an `f` and `D` are exhibited.
  - It is not E-positive if the report proves that `H_V ∩ L²₀(μ) = {0}`, or that `u₀` is not measurable for the σ-algebra generated by `H_V`.
  - Otherwise its E-status is INCONCLUSIVE.

  Q2 also decides the sub-question **Q2-sum**: is `K_σ + K_{σ′}` with `σ′ ≠ ±σ` a positive? Either outcome is a finding.
- **Q3 (justification).** Apply Q0 to every positive class in Q2's classification and to every exhibited positive in `Inv \ Alg`.
- **Q4 (robustness).** Apply the robustness rule to the same set.
- **Q5 (escape).** Apply the escape rule to the same set.

## Q0: closed list, fixed now

The list and its reasons rest on records on `main` at `f076f4c2`. None of the reasons mentions the lift, the wave target, `V`, `m` or `u₀`. A law passes Q0 only through an entry below, with every free parameter either fixed by the cited record or judged by the tuning test.

| Entry | Source at `f076f4c2` | Physical reason it qualifies |
|---|---|---|
| A1 Full product Haar | `papers/Main.md:56` (Lemma 3: invariant, maximal-entropy measure); `nr1-near-return-20261116/NR-1.md:103`, `:313` | The framework's own measure posit, which in infinite volume is the limit of its finite counting measures |
| A2 Counting law of the cubic torus `(ℤ/L)³`, lifted to `L`-periodic configurations, for each `L` that NR-1 admits; judged as a whole law | `Main.md:56` (counting measure on a finite representative); `NR-1.md:103`, `:313` | Lemma 3's measure on the framework's finite representative. The counting weights are fixed by Lemma 3. `L` is not fixed by the record, so the family is judged by the tuning test over `L` |
| A3 Cesàro limits of `F^t_*μ₀`, for `μ₀` a low-entropy Bernoulli product law with parameter in `(0,1)` | `papers/Substratum.md:58`, `:407` (the low-entropy boundary condition behind the arrow of time); `cenv-screen-20261127/REPORT.md:241-247`, `:249-252` | A recorded physical role independent of the lift: the low-entropy initial condition. P2-MIN classes this condition as "unselected" (`p2-min-20261127/REPORT-r2.md:193-194`), and A3 inherits that status: a law passing through A3 receives the Q3 value PASSES-A3 (unselected initial condition), reported distinctly from passing through A1 or A2. The Bernoulli parameter is free and is judged by the tuning test. A limit whose existence or identity is unproved yields INCONCLUSIVE, not a pass |

The Node 10 law on `{u = 0}` is not on the list. P2-MIN ruled that it fails Q0 (`p2-min-20261127/REPORT-r2.md:190-196`), and no independent reason for it is recorded. Starting from Haar adds nothing, because its limit is Haar.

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
- Mixtures whose weights no entry fixes. The only fixed weights are A2's counting weights.
- A single ergodic component of an admitted law, unless every component of that law passes the tuning test, because choosing the component is a free choice.

**Tuning test.** A family with a free parameter passes only if every admissible value yields a positive (P2-MIN `PLAN.md:75-76`). The test applies only to the parameters of listed entries and to their components. It does not apply to laws outside the list.

**Counterfactual check (traceability).** Each entry and each exclusion traces either to its own cited physical reason or, unchanged, to a Q0 standard on `main` that predates this unit:
- P2-MIN's clauses (G) and (S) (`PLAN.md:62-64`);
- its tuning test (`:75-76`);
- its rulings on x4–x8 and on Node 10;
- the owner's decision that invariance alone does not suffice.

None of these sources names or uses K-diag or K-stag.

**Fixity.** Q0 is fixed at this commit. After the argument it is not extended, relaxed or reinterpreted. A law outside the list fails Q0 however it performs. Widening the list is a separate owner decision and does not change this unit's verdict.

**Q0 controls, with answers fixed now:**
- **Q0+.** Product Haar passes, through A1.
- **Q0−1.** A law selected by the requirement `b ∈ ker L` fails, by the target-dependence exclusion.
- **Q0−2.** `μ_{K_σ}` fails, because it lies in no entry:
  - it is not A1;
  - it is not A2, since i.i.d. `g` is not periodic;
  - it is not A3, since `μ_{K_σ}` has zero three-dimensional entropy density, while every A3 limit from a Bernoulli parameter in `(0,1)` has density at least `h(μ₀) > 0` (C-ENV R3, `REPORT.md:241-245`).

  This establishes K-diag's Q3 value now.
- **Q0−3.** The K-stag law fails, by rule:
  - It is not A1, and it is not A3, since it has zero entropy density.
  - Its only candidate entries are A2 at each even `L`, of each of which it is one ergodic component. Selecting that component is a free choice.
  - At every even `L`, the tuning test over the components of A2 fails, because the zero configuration is a component of every A2 law and is a degenerate preparation.

  This establishes K-stag's Q3 value now. The A2 law itself is judged as a whole by Q2 and Q3.

## Robustness rule

**Classes that cannot fail, stated now.** For a bounded positive `f`, `|Lf| ≤ 2 + 6β`. The following bounds hold:
- TV perturbation: `δ² ≤ δ₀² + 16ε`;
- target perturbation: `δ_{β′} ≤ δ_β + 6|β′ − β|`;
- short-time noise on a cylinder `f`: defect `O(√(εT))`.

These three classes are reported, but they are not discriminating, and they enter no verdict.

**P-noise.**
- Start from `X₀ ~ μ` and set `X_{t+1} = N_ε(F X_t)`, where `N_ε` flips each current-slice bit independently with probability `ε`.
- Physical reason: this is generic independent single-site noise, the weakest full-support perturbation of the native rule. It does not refer to the positives, `V`, `m`, the lift or `u₀`.
- `f = f*` is fixed in advance as the positive's own lift scalar, either from Q2 or as exhibited. It is a Borel function defined everywhere: its cylinder formula, or the version the report names, also serves off `supp μ`.
- `p_T = P(b(X_T) f*(X_T) ≥ 1/2)`.
- `δ_T² = (T−1)⁻¹ Σ_{t=1}^{T−1} E|f*(X_{t+1}) + f*(X_{t−1}) − β Σ_k (f*∘τ_{e_k} + f*∘τ_{−e_k})(X_t)|²`, with `T ≥ 2`.

**Discriminating class: zero-noise stochastic stability (`εT → ∞`).** A positive `μ` is
- **ROBUST** if `μ` is a weak-* limit, as `ε → 0`, of shift-invariant stationary laws of the `N_ε∘F` chain;
- **FINE-TUNED** if this is proved false;
- **INCONCLUSIVE** if neither is proved.

ROBUST and FINE-TUNED are complementary.

**Disclosed now: the answer is already known.** For a stationary `μ` with Fourier coefficients `μ̂(w) = E_μ χ_w`, the noise gives `μ̂(a,b) = μ̂(A(a,b))·(1−2ε)^{|a|}`. Because `A(0,b) = (b,0)`, the first component of `A^s w` is nonzero at least every second step for `w ≠ 0`. Iterating gives `μ̂(w) = 0` for all `w ≠ 0`. So product Haar is the unique stationary law for every `ε ∈ (0,1)`.

Every positive differs from Haar (R-E, R-A), so every positive is FINE-TUNED, established before the argument; the report writes out the proof. The Q4 wording is bounded to the stated noise: "fine-tuned with respect to i.i.d. symmetric current-slice flips". It extends to other noise only where the report proves the same uniqueness.

**Long-run accuracy, stated jointly.** The report states `lim_T (p_T, δ_T)` for the fixed `f*`. Since the chain converges to Haar, `δ_T → δ_Haar(f*)` for cylinder or continuous `f*`. For other Borel `f*`, the noisy laws are singular to Haar, and this limit is INCONCLUSIVE. The component is the pair, together with whether `p_∞ ≥ 3/4` occurs with `δ_∞` below R-A's floor `π²/12288`. By R-A this cannot occur, which is a consistency check. Accuracy alone is not reported: `f* = b` gives `p_T = 1` trivially.

## Q5: executable escape check

- **Carrier and target.** For each finite window `W`, `Θ_W(O) = P_W O P_W` is a finite matrix on `ℂ^{Conf_W}`, where `P_W` is the conditional expectation onto `W`-cylinder functions. This matches L3's finite codomain (`lift-source-audit.md:318-320`).
- **Invariants on `L²(μ)`.**
  - An operator is nonnegativity-preserving if it maps every `h ≥ 0` to a function `≥ 0`.
  - It is ones-fixing if it fixes the ray of `1` (#914 body line 109). This is tested up to diagonal gauge: an operator escapes ones-fixing only if no unimodular multiplication operator `D` makes `D O D⁻¹` fix the ray of `1`. This follows the PC-F1 caution of the row 12 gate (#914 c.6707509318): moving the literal ones vector in an arbitrary gauge is not a universal test.
- **Stated access `𝓘_μ`.** The closure under composition and convex combination of `U^{±1}`, `T_n` and the `P_W`. Each generator is positive and unital, so `𝓘_μ` lies inside both invariants.
- **Executing process.** An operator in `𝓘_μ`.
- **Disclosed now.** Since `𝓘_μ` lies inside both invariants, ESCAPES cannot occur under the stated access, so Q5 is fixed in advance at INSIDE, REPRESENTED-ONLY or INCONCLUSIVE for every positive. ESCAPES would require enlarging the access, which is a new premise: it is recorded and not adopted. Q5's informative content is the per-operator table of which tested operators have `Θ_W` images outside an invariant.
- **Operators tested.** All are operators on `L²(μ)`.
  - `J_F` (`complex-carrier-20261126/REPORT-r2.md:85-91`), transported to the span of the lifted fields.
  - The transported Laplacian `Σ_k (T_{e_k} + T_{−e_k})`.
  - The orthogonal projection onto the closed span of `{f*∘τ_j}`, and the multiplication operators by `f*∘τ_j`.
  - Any non-integer-time wave propagator. Defining one needs an interpolation premise, so that operator alone is INCONCLUSIVE, with the premise named. The unit does not stop for it, and it is tested last.
- **Verdict per operator.**
  - REPRESENTED-ONLY if its `Θ_W` image lies outside an invariant and the report shows that it is not in `𝓘_μ`.
  - INSIDE if its `Θ_W` image lies inside both invariants.
  - INCONCLUSIVE otherwise.
- **Verdict per positive.** Premise-blocked operators, such as the non-integer-time propagator, are reported but left out of this verdict. Over the remaining operators:
  - INSIDE if every one is INSIDE;
  - REPRESENTED-ONLY if none is INCONCLUSIVE and at least one is REPRESENTED-ONLY;
  - INCONCLUSIVE otherwise.

## Outcome rule (neutral)

The outcome is the tuple
`(Q1a⇒, Q1a⇐, Q1b, Q1c, Q1d, Q2 class table, Q2-sum, Q3, Q4 stability and long-run accuracy, Q5)`,
each with its own status. The verdict is VOID if any control fails. Positive, negative and INCONCLUSIVE values are equally valid deliverables, and the report text is generated from the proofs.

**Labels.**
- LAW-DEPENDENT means Q1c is VERIFIED with an exhibited positive.
- NOT-LAW-DEPENDENT-IN-`Alg` means that Q2 finds no positive class in `Alg`.

**Stated openly.** `μ_{K_σ}` lies in `Alg`, satisfies balance and the margin, and is an E-positive. So if K-diag's direct check survives review, every non-VOID outcome has Q1c = LAW-DEPENDENT, and NOT-LAW-DEPENDENT-IN-`Alg` cannot occur.

Several other values are fixed in advance:
- Q3 for K-diag and for K-stag (Q0−2, Q0−3);
- Q4, which is FINE-TUNED for every positive under the stated noise;
- the long-run pair for K-diag and K-stag, where `f* = b`: `(p_∞, δ_∞) = (1, √(8/3))`;
- Q5, which cannot be ESCAPES.

The informative outputs are Q1d, the Q2 class table, Q2-sum, Q3 for the A2 and A3 laws, the long-run (accuracy, defect) pairs, and the per-operator Q5 table.

## Controls (established answers only; each failure is VOID)

| ID | Reference outcome |
|---|---|
| R-E | Reproduces the [LIFT report][lift] at `127b5a65` (on `main`). Under full Haar, every E-lift is constant almost surely and decodes with probability `1/2`. |
| R-A | Reproduces the [Approximate LIFT report][alift] at `96cbc12a`. Under full Haar, `p ≤ min{1, (2/3)(1 + (8√3/π)√δ)}`; `p ≥ 3/4` implies `δ ≥ π²/12288`; the density bound is `96/π³`. The reference is off `main` on PR #1636. Under §A.42 item 8 it is a comparison target that the report re-derives, not support. |
| K-const | `m(0,0) = 2 − 6β = 0`. Constant `f` and degenerate laws are not positives. |
| K-diag (disclosed) | `K_σ = {u_j = g(j·σ), v_j = g(j·σ−1)}` with Haar law (`g` i.i.d. fair). Direct check: `(Pu)_j = g(s+1) + g(s−1)` in `𝔽₂`, so `F` acts as `g ↦ g(·+1)`. With `c_r = (−1)^{g(r)}`, `Lb = (1 − 3β)(c_{+1} + c_{−1}) = 0` at `β = 1/3`. The law is ergodic and has `E b = 0`. Q2 must agree. Its Q3 value is established by Q0−2, and its Q4 value by the robustness disclosure. Its per-operator Q5 table is derived. |
| K-stag (disclosed) | The uniform law on `{(c, c+1), (c+1, c)}`, where `c_j = j₁ + j₂ + j₃ mod 2`. Direct check: `Pc = 0`, so `F` and every `τ_{±e_k}` swap the two points. Then `Lb = (6β − 2)b = 0`. The law is ergodic, has `E b = 0`, and lies in `Inv \ Alg`. Its Q3 value is established by Q0−3, and its Q4 value by the robustness disclosure. |
| K-β | At `β ≠ 1/3`, K-diag's residual `(1 − 3β)(c_{+1} + c_{−1})` is nonzero. |

The two disclosed positives are controls only. Q2-sum is a question, not a control.

## What outcomes establish and do not

- **LAW-DEPENDENT** establishes that, for this tuple, target, readout and these contracts, the Haar obstruction is not universal over invariant laws. It does not establish that any such law is physical.
- **A positive that passes Q0, is ROBUST and ESCAPES** is a candidate packet for O-IF-SELECT, with the law as the changed premise. Under the stated noise and access it cannot occur in this unit. It does not establish sourcing, an extension `E` or any part of F2.
- **Failing Q0, FINE-TUNED, INSIDE or REPRESENTED-ONLY** settles that law and contract only.
- **NOT-LAW-DEPENDENT-IN-`Alg`** would cover algebraic laws only. It cannot occur in a non-VOID outcome; see the outcome rule.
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
