# FINCAP-1: finite observational capacity (plan, r0)

- **Accountable Issue:** #1070 (KINF-V4). Linked: #1037 (OI-CARD, sub-unit U1), #1500 (OIQM-UNBOUNDED,
  link O2). #872 is linked from #1500 as a pointer only; it gets no target of its own here.
- **Status:** draft, awaiting independent review. Nothing has been proved, computed or committed in
  Lean for this plan. No premise is introduced, adopted or changed.
- **Drafting snapshot `D`:** `main` at `e91285aafa24ddecfa2e4f5f12196f55fd9e5fde`. That commit contains
  the merged FINPREC-LEAN-1 record. Every module and identifier cited below was checked to exist
  at `D`.
- **Authorization.** Owner decision (`amaybaum`, 2026-12-06T10:00Z, #914 comment 7455557074):
  "Finite observational capacity, coordinating #1070, #1037 and #1500 without duplicating existing
  work. ... Prepare short bounded research plans, using existing Lean groundwork. I authorize
  Lean-driven discovery within those scopes following independent plan acceptance." Lean work
  starts only after this plan has been independently accepted, and only within §3 and §7.
- **Goal link (§A.47).** This plan serves the OI-QM programme (#914, #1169) on three items, and
  for each one it would decide a question:
  - for #1070, whether any finite available family can meet K1's exact cone condition
    `maxConeOf avail = maxCone (eball d)`, which fixes what V4′ must at least supply;
  - for #1500 O2, whether an exact realization of an irrational gate can be an increasing union of
    finite invariant pieces, which is the truncation picture behind a single scalable model;
  - for #1037 U1, what the all-time law of an irrational gate refutes: carrier cardinality, or the
    weight the carrier places on finite orbits.

  The link names no outcome, and it is not revised once results are in.

## 1. Question

How far can an observer with finite resources determine an exact operational structure? The plan
asks this in two places where the kernel already holds the exact structure:

- **Test families (#1070).** The kernel derives K1, the product-test cone of the ball, from an
  available family that contains the whole seed orbit (`maxConeOf_avail_eq`, which takes V4′ as a
  hypothesis). Could finitely many tests already give it?
- **Carriers (#1500, #1037).** FINPREC-LEAN-1 settled finite carriers for one irrational gate. A
  finite carrier fails to track uniformly at every accuracy below `1/2` (`horizon_gap`). An exact
  realization to horizon `K` needs `K + 1` states (`card_ge_succ_of_exact_to_horizon`), and
  tracking within `ε < 1/4` needs about `√K` states (`carrier_lower_rate`). An infinite counter is
  exact (`counter_exact`). The open question is which infinite carriers can be exact, and in
  particular whether they can be unions of finite pieces.

Three kinds of result are kept apart throughout:

- **Mathematical discovery:** kernel theorems about the stated classes.
- **Physical applicability:** whether an embedded observer with finite capacity, ledger item (xv)
  of `papers/Main.md`, is in fact limited to these classes. This plan does not settle that.
- **Foundational derivation:** whether V4′, or an infinite carrier, follows from OI's premises.
  This plan derives neither. It states only what each of them must supply at minimum.

**A correction to the input framing (recorded, not registered).** The reassessment's candidate for
#1500 said that finite truncations "track only to horizon O(√size)". That has the direction
reversed. FINPREC's law `N*(K, ε) = Θ(√K)` means a piece of size `n` tracks to horizon of order
`n²` at fixed `ε ∈ (0, 1/4)`, for badly approximable gates, and to horizon at most `n - 1` exactly.

The single-gate truncation statement is also not new. If a finite set `P` is `g`-invariant, the
restriction of `g` to `P` is a finite step-local realization, so `card_ge_succ_of_exact_to_horizon`
and `carrier_lower_rate` apply to it word for word. It is a one-line corollary of FINPREC,
classified CONFIRMING, and it gets no kernel statement here.

The question that remains open is the one T-B1 and T-B2 below register: can the exact model
itself be a union of such pieces?

## 2. Groundwork reused (at `D`)

| Use | Module | Identifiers |
| --- | --- | --- |
| Cones | `OIBridge/EffectSpace.lean` | `maxConeOf` (:411), `maxConeOf_anti`, `maxConeOf_fullEffects`, `maxConeOf_sharpFamily` (:549), `maxConeOf_avail_eq` (:572), `sharpEff`, `sharpEff_isEffectOn`, `sharpFamily`, `axisFamily` (:811), `EffectsOn` |
| Cone, state | `OIBridge/CompositeDimension.lean`, `OIBridge/TransitiveBody.lean` | `maxCone` (:186), `prodState`, `prodEffVal`, `ehom_dot`; `eball` (:518) |
| Slice identity | `OIBridge/K2Guard.lean` | `prodEffVal_prodState` (:156), `prodState_mem_maxCone` |
| Orbit, V4′ | `OIBridge/OrbitGeneration.lean`, `OIBridge/DenseOrbit.lean`, `OIBridge/OrbitNormalization.lean` | `SeedOrbitAvailable`, `seedOrbit`, `seedOrbitAvailable_self`, `isEffectOn_seedTransport`; `maxConeOf_avail_eq_of_dense` (:243), `countable_seedOrbit_cone` (:403); `seedOrbitAvailable_tr` |
| Existing finite-family control | `OIBridge/K1Bridge.lean` | `cone_eq_fails_axis` (:157) |
| Effects | `OIBridge/KInfFoundations.lean`, `OIBridge/CompositeInterface.lean` | `IsEffectOn`, `fullEffects`; `unitEff` |
| Gate benchmark | `OIBridge/StateMixingCoupling.lean` | `rot` |
| FINPREC | `verification/programmes/oi-qm/approximation/finprec-lean-1216-20261206/FinPrecHorizon.lean` | `gateLaw`, `gateLaw_eq_half`, `zNode`, `circ_pow`, `periodic_cos_sum` (:950), `sin_ge_of_dist`, `sin_mul_ge_of_ba`, `counter_exact`, `exact_of_not_irrational`, `exact_to_horizon_table`, `horizon_gap`, `coin_le_half` |

`FinPrecHorizon.lean` is a record file, not a library module, so it cannot be imported.

- The #1500 file copies `gateLaw` and the lemmas it needs (`gateLaw_eq`, `gateLaw_eq_half`,
  `zNode`, `circ_pow`, `periodic_cos_sum`, `sin_ge_of_dist`, `sin_mul_ge_of_ba`) with their proofs,
  under their FINPREC names, and each copy cites its source line.
- Checkpoint K-COPY (§8) compares the copied statements and definitions with FINPREC's text at
  `D`.
- The FINPREC record is not edited.

**Paper precedent.** The AOP-INTERFACE-2 record on `main`
(`verification/programmes/oi-qm/reconstruction/aop-interface-2-914-20261130/`, S1 item (c) and
S2 row I-12) already argues on paper that a finite family gives a polyhedral cone different from
the ball's. That claim is model-reviewed, and its preservation note names "a reviewed kernel
formalization of the exact statements" as the evidence that would resolve its verification gap.
T-A1 is that formalization for `maxConeOf`, by a different route (§4).

## 3. Registered statements

Two Lean files sit in this directory:

- `FinCapCone.lean`, namespace `OIBridge.FinCapCone`, for #1070;
- `FinCapOrbit.lean`, namespace `OIBridge.FinCapOrbit`, for #1500 and #1037.

Roles are marked **T** (target), **C** (control: it must hold, and a verdict is printed only over
it) or **CC** (countercontrol: it shows that a target hypothesis is needed). No equivalence is
registered, so §A.34's two-direction rule does not come into play.

### 3.1 #1070: finite test families (`FinCapCone.lean`)

```lean
-- T-A1core (T): the closed ball is not cut out by finitely many affine half-spaces, d ≥ 2.
theorem eball_ne_halfspaces {d : ℕ} (hd : 2 ≤ d) (F : Finset ((Fin d → ℝ) →ᵃ[ℝ] ℝ)) :
    {x : Fin d → ℝ | ∀ a ∈ F, 0 ≤ a x} ≠ eball d

-- T-A1 (T): no finite family of tests gives the ball's product-test cone, d ≥ 2.
theorem finite_avail_cone_ne {d : ℕ} (hd : 2 ≤ d) {A : Set ((Fin d → ℝ) →ᵃ[ℝ] ℝ)}
    (hA : A.Finite) : maxConeOf A ≠ maxCone (eball d)

-- T-A1c (T, corollaries): exact K1 needs infinitely many available tests.
theorem avail_infinite_of_cone_eq {d : ℕ} (hd : 2 ≤ d) {A : Set ((Fin d → ℝ) →ᵃ[ℝ] ℝ)}
    (h : maxConeOf A = maxCone (eball d)) : A.Infinite
theorem avail_infinite_of_V4 {d : ℕ} (hd : 2 ≤ d) {G : Set ((Fin d → ℝ) ≃ᵃ[ℝ] (Fin d → ℝ))}
    {r : (Fin d → ℝ) →ᵃ[ℝ] ℝ} {avail : Set ((Fin d → ℝ) →ᵃ[ℝ] ℝ)}
    (hG : PreservesBody (eball d) G) (hP1 : SharpSeed (eball d) r)
    (hK : BoundaryTransitive (eball d) G) (hV4 : SeedOrbitAvailable G r avail)
    (hE : EffectsOn (eball d) avail) : avail.Infinite
theorem seedOrbit_infinite {d : ℕ} (hd : 2 ≤ d) {G : Set ((Fin d → ℝ) ≃ᵃ[ℝ] (Fin d → ℝ))}
    {r : (Fin d → ℝ) →ᵃ[ℝ] ℝ} (hG : PreservesBody (eball d) G) (hP1 : SharpSeed (eball d) r)
    (hK : BoundaryTransitive (eball d) G) : (seedOrbit G r).Infinite

-- C-A1 (CC): at d = 1 two tests suffice, so `2 ≤ d` is load-bearing in T-A1 and T-A1core.
theorem bit_cone_finite :
    maxConeOf ({sharpEff ![1], sharpEff ![-1]} : Set ((Fin 1 → ℝ) →ᵃ[ℝ] ℝ)) = maxCone (eball 1)
theorem eball_one_halfspaces :
    ∃ F : Finset ((Fin 1 → ℝ) →ᵃ[ℝ] ℝ), {x : Fin 1 → ℝ | ∀ a ∈ F, 0 ≤ a x} = eball 1

-- C-A2 (C, existing): an infinite family, and a countable one, attain equality.
--   `maxConeOf_sharpFamily` (EffectSpace:549), `countable_seedOrbit_cone` (DenseOrbit:403),
--   re-checked by `#print axioms` in this file.

-- C-A3 (C): T-A1 reproduces the existing finite-family fact by its own route.
theorem axis_instance : maxConeOf axisFamily ≠ maxCone (eball 3)   -- proved from T-A1 only

-- T-A2 (T, secondary, d = 2): a quantified margin. A finite family of n effects accepts a
-- product vector whose first factor lies outside the disk by a fixed amount.
theorem finite_avail_margin {A : Set ((Fin 2 → ℝ) →ᵃ[ℝ] ℝ)} (hA : A.Finite)
    (hE : EffectsOn (eball 2) A) :
    ∃ x : Fin 2 → ℝ, prodState x 0 ∈ maxConeOf A ∧
      1 + (Real.pi / (A.ncard + 1)) ^ 2 ≤ ∑ j, x j ^ 2

-- C-A4 (C, secondary): the regular n-gon family has margin at most sec²(π/n), so T-A2's
-- exponent is attained.
theorem polygon_margin (n : ℕ) (hn : 3 ≤ n) (x : Fin 2 → ℝ)
    (hx : prodState x 0 ∈ maxConeOf (insert (unitEff 2) (polyFamily n))) :
    ∑ j, x j ^ 2 ≤ 1 / Real.cos (Real.pi / n) ^ 2
```

`polyFamily n` is new: it is the set of `sharpEff` at the unit vectors with angles `2πk/n`. T-A2
and C-A4 together are what would allow the statement "the margin is of order `n⁻²`". That
sentence is printed only if both hold.

T-A2 measures the margin on one slice only: product vectors whose second factor is the centre.
Nothing is claimed for any other metric on cones.

### 3.2 #1500 and #1037: carriers that are unions of finite pieces (`FinCapOrbit.lean`)

New definitions:

```lean
noncomputable def realizedLawT {C : Type*} (g : Equiv.Perm C) (μ ξ : C → ℝ) (k : ℕ) : ℝ :=
  ∑' c, μ c * ξ ((g ^ k) c)
def FiniteOrbit {C : Type*} (g : Equiv.Perm C) (c : C) : Prop := ∃ l : ℕ, 0 < l ∧ (g ^ l) c = c
```

A valid law is `μ ≥ 0`, `Summable μ`, `∑' c, μ c = 1` and `0 ≤ ξ ≤ 1`. The carrier `C` is any
type: there is no `Fintype` or `Countable` hypothesis, and `μ` has countable support because it is
summable.

```lean
-- T-B1 (T, main): uniform ε-tracking of an irrational gate puts weight ≥ 1/4 - ε on infinite orbits.
theorem aperiodic_mass_bound {C : Type*} (g : Equiv.Perm C) (μ ξ : C → ℝ)
    (hμ : ∀ c, 0 ≤ μ c) (hs : Summable μ) (hμ1 : ∑' c, μ c = 1)
    (hξ : ∀ c, 0 ≤ ξ c ∧ ξ c ≤ 1) {θ : ℝ} (hθ : Irrational (θ / Real.pi)) {ε : ℝ}
    (h : ∀ k, |realizedLawT g μ ξ k - gateLaw θ k| ≤ ε) :
    1 / 4 - ε ≤ ∑' c, {c | ¬ FiniteOrbit g c}.indicator μ c

-- T-B1c (T, corollary): carriers whose weight lies on finite orbits, of any cardinality, fail.
theorem locallyFinite_no_uniform {C : Type*} (g : Equiv.Perm C) (μ ξ : C → ℝ)
    (hμ : ∀ c, 0 ≤ μ c) (hs : Summable μ) (hμ1 : ∑' c, μ c = 1)
    (hξ : ∀ c, 0 ≤ ξ c ∧ ξ c ≤ 1) (hfin : ∀ c, 0 < μ c → FiniteOrbit g c)
    {θ : ℝ} (hθ : Irrational (θ / Real.pi)) {ε : ℝ} (hε : ε < 1 / 4) :
    ¬ ∀ k, |realizedLawT g μ ξ k - gateLaw θ k| ≤ ε

-- T-B2 (T, corollary for #1500): no exact or uniformly ε-close (ε < 1/4) model is an increasing
-- union of finite g-invariant pieces.
theorem no_invariant_tower {C : Type*} (g : Equiv.Perm C) (P : ℕ → Finset C)
    (hinv : ∀ n, ∀ c ∈ P n, g c ∈ P n) (hcov : ∀ c, ∃ n, c ∈ P n) (μ ξ : C → ℝ)
    (hμ : ∀ c, 0 ≤ μ c) (hs : Summable μ) (hμ1 : ∑' c, μ c = 1)
    (hξ : ∀ c, 0 ≤ ξ c ∧ ξ c ≤ 1) {θ : ℝ} (hθ : Irrational (θ / Real.pi)) {ε : ℝ}
    (hε : ε < 1 / 4) : ¬ ∀ k, |realizedLawT g μ ξ k - gateLaw θ k| ≤ ε

-- T-B3 (T, secondary): FINPREC's rate with a mass term. For badly approximable θ, if the
-- finite-orbit points have periods ≤ L, tracking within ε to horizon K forces
--   2c((1/4 - ε - m)(K + 1) - E) ≤ L²,   m the weight on infinite orbits,
-- with E = 1/(2|sin θ|) + 1/(4|sin 2θ|) as in `carrier_lower_rate`.
theorem lower_rate_mass {C : Type*} (g : Equiv.Perm C) (μ ξ : C → ℝ)
    (hμ : ∀ c, 0 ≤ μ c) (hs : Summable μ) (hμ1 : ∑' c, μ c = 1)
    (hξ : ∀ c, 0 ≤ ξ c ∧ ξ c ≤ 1) {θ c₀ ε : ℝ} (hc : 0 < c₀)
    (hba : ∀ (p : ℤ) (q : ℕ), 0 < q → c₀ / (q : ℝ) ^ 2 ≤ |θ / Real.pi - p / q|)
    (L K : ℕ) (hL : ∀ c, FiniteOrbit g c → ∃ l, 0 < l ∧ l ≤ L ∧ (g ^ l) c = c)
    (h : ∀ k ≤ K, |realizedLawT g μ ξ k - gateLaw θ k| ≤ ε) :
    2 * c₀ * ((1 / 4 - ε - ∑' c, {c | ¬ FiniteOrbit g c}.indicator μ c) * (K + 1)
      - (1 / (2 * |Real.sin θ|) + 1 / (4 * |Real.sin (2 * θ)|))) ≤ (L : ℝ) ^ 2

-- C-B1 (CC): infinite orbits are needed. The counter on ℤ is exact, with all its weight on
-- an infinite orbit.
theorem counter_exactT (θ : ℝ) (k : ℕ) :
    realizedLawT (Equiv.addRight (1 : ℤ)) (Pi.single 0 1) (fun n : ℤ => Real.cos (n * θ) ^ 2) k
      = gateLaw θ k
theorem counter_aperiodic : ∀ n : ℤ, ¬ FiniteOrbit (Equiv.addRight (1 : ℤ)) n

-- C-B2 (CC): irrationality is needed. At θ = π/2 a two-state cycle is exact, and every orbit
-- is finite.
theorem rational_exactT : ∃ (g : Equiv.Perm (Fin 2)) (μ ξ : Fin 2 → ℝ), (∀ i, 0 ≤ μ i) ∧
    ∑' i, μ i = 1 ∧ (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧ (∀ i, FiniteOrbit g i) ∧
    ∀ k, realizedLawT g μ ξ k = gateLaw (Real.pi / 2) k

-- C-B3 (C): on a finite carrier, realizedLawT is FINPREC's sum, and every orbit is finite.
theorem realizedLawT_fintype {C : Type*} [Fintype C] (g : Equiv.Perm C) (μ ξ : C → ℝ) (k : ℕ) :
    realizedLawT g μ ξ k = ∑ c, μ c * ξ ((g ^ k) c)
theorem finiteOrbit_of_finite {C : Type*} [Finite C] (g : Equiv.Perm C) (c : C) : FiniteOrbit g c

-- C-B4 (C): the 1/4 threshold is consistent with the fair coin, a finite realization with
-- uniform error 1/2 (FINPREC `coin_le_half`), which T-B1c does not exclude.
theorem coin_consistent (θ : ℝ) : ∀ k, |(1 / 2 : ℝ) - gateLaw θ k| ≤ 1 / 2
```

**#1037 (U1) reading, no extra kernel statement.** Three facts are combined, each with its own
support:

1. Every finite-horizon prefix is realized exactly by a finite carrier
   (`exact_to_horizon_table`, FINPREC, cited).
2. Finite data at horizon `K` exclude carriers of fewer than about `√K` states, for badly
   approximable gates at `ε < 1/4` (`carrier_lower_rate`, cited). T-B3 extends this to weight on
   orbits of period at most `L`.
3. The all-time law excludes every carrier, of any cardinality, whose weight lies on finite orbits
   (T-B1c).

Read together, the observable discriminates the weight on periodic orbits, not the number of
carrier states. The undecidability item of #1037 is not registered here (§6).

## 4. Proof routes (planning sketches, not claims)

**T-A1core.** Suppose the half-spaces cut out the ball. Take a point `p` of the unit sphere:

1. If every `a ∈ F` had `a p > 0`, then by finiteness `(1 + t) p` would satisfy all of them for
   small `t > 0`, yet it lies outside the ball.
2. So some `a ∈ F` has `a p = 0` and `a ((1 + t) p) < 0` for arbitrarily small `t`. Its linear
   part is then nonzero, and an affine map that is nonnegative on the ball vanishes at exactly one
   point of the sphere.
3. That gives an injection from the sphere into `F`. The sphere is infinite for `d ≥ 2`: the
   points `(cos s, sin s, 0, …)` are distinct.

**T-A1.** Use the slice `x ↦ prodState x 0`, with `prodEffVal_prodState`:

1. `prodState x 0 ∈ maxCone (eball d)` holds iff `x ∈ eball d`. The forward direction tests with
   the unit effect and `sharpEff (-x/‖x‖)`; the reverse is `prodState_mem_maxCone`.
2. `prodState x 0 ∈ maxConeOf A` holds iff `0 ≤ e x * f 0` for all `e, f ∈ A`. That is a finite
   set of affine half-space conditions, so T-A1core applies.

This route avoids the bipolar argument of AOP-INTERFACE-2 S1(c).

**T-A1c.** Combine T-A1 with `maxConeOf_avail_eq`, applied to `avail` and to `seedOrbit G r`
through `seedOrbitAvailable_self` and `isEffectOn_seedTransport`.

**T-A2.** The `n` nonconstant constraints `a + v·x ≥ 0` have `|v| ≤ a`. Among `n + 1` equally
spaced directions, one direction `u` is at angle at least `π/(n + 1)` from every `-v/|v|`. Then
`x = sec(π/(n + 1)) u` satisfies all the constraints, and `sec² = 1 + tan² ≥ 1 + (π/(n + 1))²`.
Small `n` is handled directly.

**T-B1.** Average `a_k cos(2kθ)` over `k < N`:

1. On each finite orbit of period `l`, `periodic_cos_sum` bounds the partial sum by
   `l / |sin(lθ)|`, which is finite since `θ/π` is irrational. Truncate `μ` to a finite set
   carrying all but `η` of the periodic weight, so the periodic part of the average tends to `0`.
2. The aperiodic part is at most `m` in absolute value.
3. The benchmark average tends to `1/4`, using `gateLaw_eq_half` and FINPREC's step 2.
4. Tracking moves the average by at most `ε`.

This is the elementary form of the fact that a limit-periodic sequence has its Bohr spectrum in
the roots of unity.

**T-B2.** Each point of a finite invariant set has a finite orbit, by pigeonhole on the iterates.

**T-B3.** This is `carrier_lower_rate`'s route, using `tsum` and a mass split.

## 5. Decision rule and productivity

**Labels.** Each statement gets one label, taken from the outcome:

- **PROVED:** the file checks with no `sorry`, `admit` or `native_decide`, and its `#print axioms`
  line shows a subset of `propext`, `Classical.choice`, `Quot.sound`.
- **REFUTED:** a kernel-checked counterexample to the statement as registered.
- **OPEN:** neither, by the stop point of §7, with the gap named.

**Order of checks.** A target's verdict is printed only after its controls are PROVED.

- T-A1 needs C-A1 and C-A3, with C-A2 re-checked. If C-A1 or C-A3 fails, T-A1's verdict is void
  and execution stops.
- T-B1 needs C-B1, C-B2, C-B3 and C-B4.
- T-A2's rate sentence needs C-A4.

**Restatement.** A statement may be reformulated only by an amendment that is independently
reviewed before any proof of the new form. A REFUTED statement stays registered as REFUTED.

**Productivity (§A.31), fixed in advance.**

- **The gem test.** The plan counts as a gem iff T-B1 is PROVED over green controls. T-B1 is
  strictly stronger than the obvious restatement of FINPREC, which covers only finite carriers and
  only shows by example (T1e) that an infinite carrier can succeed. T-B1 bounds from below the
  weight that any carrier must put on infinite orbits. It also constrains #1500 through T-B2: an
  exhausting tower of finite invariant pieces is excluded. And it exposes the hidden assumption of
  the truncation framing, namely that such towers exist for exact models.
- **CONFIRMING in advance:**
  - T-A1, T-A1core and T-A1c: the kernel form of a paper result on `main`, from classical
    non-polyhedrality of the ball;
  - T-A2 with C-A4: classical planar geometry of circumscribed polygons.

  These count toward #1070 and toward AOP-INTERFACE-2's remediation, not toward the gem test.
- **Classification by review.** T-B1 and T-B3 get their output class (NEW, ELABORATING,
  CONFIRMING) from the independent result review after §9's literature check, not from this plan.
  The standard harmonic-analysis background makes ELABORATING the likely ceiling, and the plan
  claims no novelty.

## 6. Scope

**Model classes.**

- #1070: affine test families on `eball d` and the product-test cones `maxConeOf`, `maxCone`.
- #1500 and #1037: one gate, `rot θ` read in a fixed basis, realized step-locally by a single
  bijection on an arbitrary carrier with a valid summable law.

**Not covered:** stochastic or non-invertible step maps, schedules, several gates, the dense pair,
measure-theoretic carriers with non-atomic `μ`, and adaptive or intermediate reads. The dense pair
is excluded because it is paused by owner decision.

**Ledger items concerned.**

- (xv), finite capacity, is the physical motive for finite families and finite pieces.
- (xvi), composition, is the motive for step-locality: one map, iterated.

Both keep their status. No posit is adopted, weakened or strengthened. V4′ stays an unsourced
hypothesis: T-A1c shows only that whatever sources it must supply infinitely many tests.

**Not claimed.**

- No claim that observers are limited to finite families or finite pieces.
- No claim that an infinite carrier, or a carrier with infinite orbits, exists in OI.
- No claim about the A1 retirement.
- No physical approximate-K1 statement beyond the slice margin of T-A2.

**Dropped.** #1037 item (c), undecidability of PPer for the visible laws of reversible local rules,
is dropped from this plan.

- A kernel reduction from the undecidability of periodicity for reversible one-dimensional
  cellular automata (Kari and Ollinger, MFCS 2008) would need a computability encoding and an
  argument linking global periodicity to the PPer property of a visible law. The second step is
  itself open.
- Neither fits the budget, and #1037's sub-unit U2 already owns the first-hand sourcing of that
  theorem on paper. Duplicating it here is excluded.

**Pointers, not targets.** #872's countable-carrier recurrence countercontrol, and the
periodic-torus tower of #1500's record (section 3A), are pointers. T-B2 applies to such towers,
and the result note states how.

## 7. Resources and stop conditions

**Budget.**

- One designated writer session, with at most two helper agents, within §A.40.
- No CI dispatch beyond the automatic runs on the thread's own pull request.
- No Mathlib or OIBridge rebuild beyond what `lake env lean` needs.

**Caps,** counted in writer sessions of Lean work:

| Work | Cap |
| --- | --- |
| T-A1core with T-A1 | 2 |
| T-B1 with T-B1c and T-B2 | 2 |
| T-A2 with C-A4 | 1 |
| T-B3 | 1 |
| Controls | inside their target's cap |
| Total | 5 |

**Order:** C-B3, C-A1, C-A3, then T-A1core, T-A1, T-A1c, then C-B1, C-B2, C-B4, then T-B1, T-B1c,
T-B2, then T-A2 with C-A4, then T-B3. The secondary items start only once both main targets are
labelled.

**Stops.**

- If T-A1 or T-B1 is not PROVED within its cap, it is labelled OPEN with the gap named, and work on
  that branch stops. Further work needs an amendment and a new owner decision.
- A failed control voids its target's verdict and stops that branch.
- Any provenance anomaly (§A.26), any step outside §3, or any change to a FINPREC or other frozen
  file stops all work, and the owner is told.

## 8. Invariant to checkpoint (§A.41)

| Property asserted of the execution | Checkpoint |
| --- | --- |
| Statements are frozen before proof | K-REG: the two `.lean` files are first committed with every §3 statement verbatim and `sorry` bodies, before any proof; a later diff of each statement line against this plan is empty |
| No statement is weakened during proof | K-DIFF: at the result commit, the statements in the files are compared against §3, line by line |
| Kernel validity | K-AX: the recipe of §10 exits with status 0, and every `#print axioms` line is a subset of the three allowed axioms; `grep` finds no `sorry`, `admit` or `native_decide` |
| Controls precede verdicts | K-ORD: the result note lists the commit at which each control was first PROVED, before the commit of its target |
| Copied FINPREC material is faithful | K-COPY: each copied definition and statement is textually identical to its counterpart in FINPREC's file at `D`, apart from the namespace, by a diff recorded in the result note |
| No other thread's file changes | K-SCOPE: `git diff --stat D..HEAD` lists only files in this directory |
| Budget is respected | K-BUD: the result note states the sessions used per cap of §7 |

## 9. Literature

Queries were run at drafting. Each result is recorded for the reviewer, who repeats the checks
before classifying outputs.

- **"Limit-periodic sequence Bohr spectrum roots of unity".** This returned background only:
  limit-periodic sequences are Bohr almost periodic, and the limit-periodic operator literature,
  such as Damanik and Fillman's survey. No source stated T-B1's weighted form. The underlying fact
  is standard harmonic analysis: a limit-periodic sequence has its Fourier–Bohr spectrum in the
  roots of unity, while `cos(2kθ)` has the frequency `e^{2iθ}`. T-B1 is a quantitative version for
  bijections with a valid law.
- **"Kari Ollinger periodicity reversible cellular automata undecidable".** This confirmed that
  periodicity is undecidable for reversible 1D cellular automata (MFCS 2008). That is the reason
  for the drop in §6.
- **"Approximation of disk by circumscribed polygon, Fejes Tóth".** This confirmed that polytope
  approximation of the ball is a classical line of work. T-A2 and C-A4 are therefore classified
  CONFIRMING in advance.
- **Corpus.** `grep` at `D` found the AOP-INTERFACE-2 paper argument and the kernel control
  `cone_eq_fails_axis`. It found no kernel statement for general finite `A`, and no statement
  about carriers with infinite orbits beyond `counter_exact`.

**Avoiding formalized duplicates.** Nothing is formalized that the kernel at `D` already holds.
Statements that only restate classical mathematics are labelled CONFIRMING in advance and kept
secondary. The only targets counted as productive (T-B1, T-B2) are about OI's own realization
class.

## 10. Recipe

From `verification/lean-mathlib/` at a commit that contains this directory, with the OIBridge
modules built (`lake exe cache get && lake build`, toolchain `leanprover/lean4:v4.33.0` as for
FINPREC):

```sh
lake env lean ../programmes/oi-qm/approximation/fincap-1070-20261206/FinCapCone.lean
lake env lean ../programmes/oi-qm/approximation/fincap-1070-20261206/FinCapOrbit.lean
```

**Expected:**

- exit status 0 for each file, with no error;
- one `#print axioms` line for every registered statement and every re-checked existing control;
- each of those lines lists a subset of `[propext, Classical.choice, Quot.sound]`;
- no `sorry`, `admit` or `native_decide` in either file.
