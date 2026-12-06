# FINCAP-1: finite observational capacity (plan, r1a)

- **Accountable Issue:** #1070 (KINF-V4). Linked: #1037 (OI-CARD, sub-unit U1), #1500 (OIQM-UNBOUNDED,
  link O2). #872 is linked from #1500 as a pointer only; it gets no target of its own here.
- **Status:** independently reviewed: REVISE on r0, then ACCEPT on the r1 delta at `db5dfae2` with
  two nits, which r1a applies (§3.1, `avail_infinite_of_V4`; §4, T-B1 route). No premise is
  introduced, adopted or changed.
- **Drafting snapshot `D`:** `main` at `e91285aafa24ddecfa2e4f5f12196f55fd9e5fde`. That commit contains
  the merged FINPREC-LEAN-1 record. Every module and identifier cited below was checked to exist
  at `D`.
- **Authorization.** Owner decision (`amaybaum`, 2026-12-06T10:00Z, #914 comment 7455557074):
  "Finite observational capacity, coordinating #1070, #1037 and #1500 without duplicating existing
  work. ... Prepare short bounded research plans, using existing Lean groundwork. I authorize
  Lean-driven discovery within those scopes following independent plan acceptance." Lean work
  starts only after this plan has been independently accepted, and only within §3 and §7.
  - **`FinCapCone.lean` (#1070).** Covered by that decision once the plan is accepted.
  - **`FinCapOrbit.lean` (#1500 O2, #1037 U1).** Lean work on this file is authorized by the
    owner's decision of 2026-12-06, about 10:42Z (`amaybaum`), quoted in this directory's
    `RESULT.md`. #1500's planning block reads "No computation,
    Lean, manuscript edit, merge or dispatch" and "no successor round authorized; PR-U1–U3 held",
    and the same decision preserves "all existing premise statuses, deferrals, suspensions and
    physical sourcing requirements". This plan does not decide between those readings.
  - **Hosting.** The plan is hosted under #1070. It is not a successor round of #1500's record,
    and it writes nothing in #1500's record or branches.
  - **#1037.** #1037 orders U0 (definitions, quantifiers and source freeze, paper-only) before U1,
    and U1 requires "independent mathematical review before proposing any Lean work". This plan
    neither executes U1 nor discharges U0. Its §3.2 reading is offered to U1 as input. The
    independent review of this plan is the mathematical review of the §3.2 statements; whether that
    review, with U0's items not marked complete in #1037, suffices for Lean work touching U1 is
    part of the owner's confirmation above.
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

**A correction to the input framing (recorded, not registered).** The portfolio reassessment's
candidate for #1500 (#914 comment 7455560593) said that finite truncations "track only to horizon
O(√size)". That has the direction
reversed. FINPREC's law `N*(K, ε) = Θ(√K)` means a piece of size `n` tracks to horizon of order
`n²` at fixed `ε ∈ (0, 1/4)`, for badly approximable gates, and to horizon at most `n - 1` exactly.

The single-gate truncation statement is also not new. If a finite set `P` is `g`-invariant and the
law `μ` is supported on `P`, the restriction of `g` to `P` is a finite step-local realization, so
`card_ge_succ_of_exact_to_horizon` and `carrier_lower_rate` apply to it word for word. It is a
one-line corollary of FINPREC, classified CONFIRMING, and it gets no kernel statement here.

The qualitative all-time fact is also known. A uniform limit of periodic sequences has its Bohr
spectrum in the roots of unity, while `cos²(kθ)` carries the frequency `2θ`; Main §3.4's
consolidation remark states the finite-carrier case. The question T-B1 and T-B2 below register is
quantitative: how much weight must an exact or `ε`-close model place on infinite orbits, and can
it be a union of finite invariant pieces?

## 2. Groundwork reused (at `D`)

| Use | Module | Identifiers |
| --- | --- | --- |
| Cones | `OIBridge/EffectSpace.lean` | `maxConeOf` (:411), `maxConeOf_anti`, `maxConeOf_fullEffects`, `maxConeOf_sharpFamily` (:549), `maxConeOf_avail_eq` (:572), `sharpEff`, `sharpEff_isEffectOn`, `sharpFamily`, `axisFamily` (:811), `EffectsOn` |
| V4 witnesses | `OIBridge/EffectSpace.lean` | `fullAut` (:227), `preservesBody_fullAut` (:230), `boundaryTransitive_fullAut` (:337), `sharpEff_sharpSeed` (:118), `sharpFamily_subset_avail` (:374), `sharpFamily_subset_seedOrbit`, `not_fullEffects_of_orbit` (:762) |
| Cone, state | `OIBridge/CompositeDimension.lean`, `OIBridge/TransitiveBody.lean` | `maxCone` (:186), `prodState`, `prodEffVal`, `ehom_dot`; `eball` (:518) |
| Slice identity | `OIBridge/K2Guard.lean` | `prodEffVal_prodState` (:156), `prodState_mem_maxCone` |
| Orbit, V4′ | `OIBridge/OrbitGeneration.lean`, `OIBridge/DenseOrbit.lean`, `OIBridge/OrbitNormalization.lean` | `SeedOrbitAvailable`, `seedOrbit`, `seedOrbitAvailable_self`, `isEffectOn_seedTransport`; `maxConeOf_avail_eq_of_dense` (:243), `countable_seedOrbit_cone` (:403); `seedOrbitAvailable_tr` |
| Existing finite-family control | `OIBridge/K1Bridge.lean` | `cone_eq_fails_axis` (:157) |
| Effects | `OIBridge/KInfFoundations.lean`, `OIBridge/CompositeInterface.lean` | `IsEffectOn`, `fullEffects`; `unitEff` |
| Gate benchmark | `OIBridge/StateMixingCoupling.lean` | `rot` |
| FINPREC | `verification/programmes/oi-qm/approximation/finprec-lean-1216-20261206/FinPrecHorizon.lean` | `gateLaw` (:21), `gateLaw_eq` (:29), `gateLaw_eq_half` (:36), `benchmark_near` (:158), `forward_dense`, `zNode`, `circ_pow`, `periodic_cos_sum` (:950), `sin_ge_of_dist`, `sin_mul_ge_of_ba`, `counter_exact`, `exact_of_not_irrational`, `exact_to_horizon_table`, `horizon_gap` (:180), `coin_le_half` |

`FinPrecHorizon.lean` is a record file, not a library module, so it cannot be imported.

- The #1500 file copies, with their proofs and under their FINPREC names, `gateLaw`, `gateLaw_eq`,
  `gateLaw_eq_half`, and `benchmark_near` with its dependencies (`exists_pos_return`,
  `exists_nat_step`, `step_pos`, `forward_dense`). Only if the optional T-B3 is undertaken does it
  also copy `zNode`, `circ_pow`, `periodic_cos_sum`, `sin_ge_of_dist` and `sin_mul_ge_of_ba`. Each
  copy cites its source line.
- Checkpoint K-COPY (§8) checks that the copied `gateLaw`, the definition that carries the claims'
  meaning, is textually identical to FINPREC's at `D`. Copied lemmas are re-checked by the kernel.
- The FINPREC record is not edited.

**Paper precedent.** The AOP-INTERFACE-2 record on `main`
(`verification/programmes/oi-qm/reconstruction/aop-interface-2-914-20261130/`, S1 item (c) and
S2 row I-12) already argues on paper that a finite family gives a polyhedral cone different from
the ball's. That claim is model-reviewed, and its preservation note names "a reviewed kernel
formalization of the exact statements" as the evidence that would resolve its verification gap.
T-A1 formalizes the finite-family fact of S2 row I-12 for `maxConeOf`, by a different route (§4),
which is one ingredient of that remediation row. It does not formalize S1(c)'s equivalence. T-A1
needs no `EffectsOn` hypothesis.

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
    (hK : BoundaryTransitive (eball d) G) (hV4 : SeedOrbitAvailable G r avail) : avail.Infinite
theorem seedOrbit_infinite {d : ℕ} (hd : 2 ≤ d) {G : Set ((Fin d → ℝ) ≃ᵃ[ℝ] (Fin d → ℝ))}
    {r : (Fin d → ℝ) →ᵃ[ℝ] ℝ} (hG : PreservesBody (eball d) G) (hP1 : SharpSeed (eball d) r)
    (hK : BoundaryTransitive (eball d) G) : (seedOrbit G r).Infinite

-- C-A1 (CC): at d = 1 two tests suffice, so `2 ≤ d` is load-bearing in T-A1 and T-A1core.
theorem bit_cone_finite :
    maxConeOf ({sharpEff (fun _ => 1), sharpEff (fun _ => -1)} : Set ((Fin 1 → ℝ) →ᵃ[ℝ] ℝ))
      = maxCone (eball 1)
theorem eball_one_halfspaces :
    ∃ F : Finset ((Fin 1 → ℝ) →ᵃ[ℝ] ℝ), {x : Fin 1 → ℝ | ∀ a ∈ F, 0 ≤ a x} = eball 1

-- C-A2 (C, existing): an infinite family, and a countable one, attain equality.
--   `maxConeOf_sharpFamily` (EffectSpace:549), `countable_seedOrbit_cone` (DenseOrbit:403),
--   re-checked by `#print axioms` in this file.

-- C-A3 (C, non-vacuity of T-A1c): the hypotheses of `avail_infinite_of_V4` hold together at
-- every d ≥ 2, with `fullAut d`, the seed `sharpEff (axisVec _)` and `sharpUnitFamily d`
-- (from `not_fullEffects_of_orbit`, EffectSpace:762).
theorem v4_hyps_jointly {d : ℕ} (hd : 2 ≤ d) :
    ∃ (G : Set ((Fin d → ℝ) ≃ᵃ[ℝ] (Fin d → ℝ))) (r : (Fin d → ℝ) →ᵃ[ℝ] ℝ)
      (avail : Set ((Fin d → ℝ) →ᵃ[ℝ] ℝ)),
      PreservesBody (eball d) G ∧ SharpSeed (eball d) r ∧ BoundaryTransitive (eball d) G ∧
        SeedOrbitAvailable G r avail ∧ EffectsOn (eball d) avail
```

The axis family instance (`maxConeOf axisFamily ≠ maxCone (eball 3)`) is a corollary of T-A1 at
`d = 3`, since `axisFamily` is finite, and is already the second conjunct of `cone_eq_fails_axis`
(K1Bridge:157). It cannot fail unless T-A1 does, so it is not a control and is not registered.

The two V4 forms of T-A1c, `avail_infinite_of_V4` and `seedOrbit_infinite`, follow from
`sharpFamily_subset_avail` alone, since `sharpFamily d` is infinite for `d ≥ 2`. They do not need
T-A1 or `maxConeOf_avail_eq`, so `avail_infinite_of_V4` carries no `EffectsOn` hypothesis (r1a
drops the unused `hE` of r1). C-A3 keeps its `EffectsOn` conjunct: the V4 hypotheses are then
jointly satisfiable together with the effect condition of `maxConeOf_avail_eq`.

**Deferred, not registered.** A quantified margin at `d = 2` is set aside: it is classical planar
geometry (circumscribed polygons), it concerns one slice only, and #1070's question needs only
T-A1. Registering it needs a reviewed amendment. For reference, the deferred statements are:

```lean
-- The regular n-gon family: `sharpEff` at the unit vectors with angles 2πk/n.
noncomputable def polyFamily (n : ℕ) : Set ((Fin 2 → ℝ) →ᵃ[ℝ] ℝ) :=
  Set.range fun k : Fin n => sharpEff (fun i : Fin 2 =>
    if i = 0 then Real.cos (2 * Real.pi * k / n) else Real.sin (2 * Real.pi * k / n))

-- A finite family of n effects accepts a product vector whose first factor lies outside the
-- disk by a fixed amount.
theorem finite_avail_margin {A : Set ((Fin 2 → ℝ) →ᵃ[ℝ] ℝ)} (hA : A.Finite)
    (hE : EffectsOn (eball 2) A) :
    ∃ x : Fin 2 → ℝ, prodState x 0 ∈ maxConeOf A ∧
      1 + (Real.pi / (A.ncard + 1)) ^ 2 ≤ ∑ j, x j ^ 2

-- Sharpness companion: the regular n-gon family has margin at most sec²(π/n).
theorem polygon_margin (n : ℕ) (hn : 3 ≤ n) (x : Fin 2 → ℝ)
    (hx : prodState x 0 ∈ maxConeOf (insert (unitEff 2) (polyFamily n))) :
    ∑ j, x j ^ 2 ≤ 1 / Real.cos (Real.pi / n) ^ 2
```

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
-- T-B1 (T, main): uniform ε-tracking of an irrational gate puts weight ≥ 1 - 2ε on infinite
-- orbits. Sharp: C-B4 attains equality. Vacuous for ε ≥ 1/2.
theorem aperiodic_mass_bound {C : Type*} (g : Equiv.Perm C) (μ ξ : C → ℝ)
    (hμ : ∀ c, 0 ≤ μ c) (hs : Summable μ) (hμ1 : ∑' c, μ c = 1)
    (hξ : ∀ c, 0 ≤ ξ c ∧ ξ c ≤ 1) {θ : ℝ} (hθ : Irrational (θ / Real.pi)) {ε : ℝ}
    (h : ∀ k, |realizedLawT g μ ξ k - gateLaw θ k| ≤ ε) :
    1 - 2 * ε ≤ ∑' c, {c | ¬ FiniteOrbit g c}.indicator μ c

-- T-B1c (T, corollary): carriers whose weight lies on finite orbits, of any cardinality, fail at
-- every ε < 1/2. The threshold is sharp: the fair coin (C-B4 at m = 0) has error 1/2.
theorem locallyFinite_no_uniform {C : Type*} (g : Equiv.Perm C) (μ ξ : C → ℝ)
    (hμ : ∀ c, 0 ≤ μ c) (hs : Summable μ) (hμ1 : ∑' c, μ c = 1)
    (hξ : ∀ c, 0 ≤ ξ c ∧ ξ c ≤ 1) (hfin : ∀ c, 0 < μ c → FiniteOrbit g c)
    {θ : ℝ} (hθ : Irrational (θ / Real.pi)) {ε : ℝ} (hε : ε < 1 / 2) :
    ¬ ∀ k, |realizedLawT g μ ξ k - gateLaw θ k| ≤ ε

-- T-B2 (T, corollary for #1500): no exact or uniformly ε-close (ε < 1/2) model lives on a
-- carrier covered by finite g-invariant pieces, nested or not. The hypotheses hinv and hcov are
-- equivalent to every orbit being finite, so T-B2 is a two-line corollary of T-B1c.
theorem no_invariant_tower {C : Type*} (g : Equiv.Perm C) (P : ℕ → Finset C)
    (hinv : ∀ n, ∀ c ∈ P n, g c ∈ P n) (hcov : ∀ c, ∃ n, c ∈ P n) (μ ξ : C → ℝ)
    (hμ : ∀ c, 0 ≤ μ c) (hs : Summable μ) (hμ1 : ∑' c, μ c = 1)
    (hξ : ∀ c, 0 ≤ ξ c ∧ ξ c ≤ 1) {θ : ℝ} (hθ : Irrational (θ / Real.pi)) {ε : ℝ}
    (hε : ε < 1 / 2) : ¬ ∀ k, |realizedLawT g μ ξ k - gateLaw θ k| ≤ ε

-- T-B3 (T, optional): FINPREC's rate with a mass term. For badly approximable θ, if the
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

-- C-B4 (CC, sharpness of T-B1 and of T-B1c's threshold): the counter with weight m plus a
-- fixed point with weight 1 - m and response 1/2. Its law is valid, its uniform error is exactly
-- (1 - m)/2, attained at k = 0, and its weight on infinite orbits is m, so T-B1 holds with
-- equality at ε = (1 - m)/2. At m = 0 it is FINPREC's fair coin (`coin_le_half`).
def mixPerm : Equiv.Perm (Option ℤ) := Equiv.optionCongr (Equiv.addRight (1 : ℤ))
noncomputable def mixLaw (m : ℝ) (c : Option ℤ) : ℝ := Option.elim c (1 - m) (Pi.single 0 m)
noncomputable def mixResp (θ : ℝ) (c : Option ℤ) : ℝ :=
  Option.elim c (1 / 2) (fun n : ℤ => Real.cos (n * θ) ^ 2)
theorem mixture_sharp (θ : ℝ) {m : ℝ} (hm0 : 0 ≤ m) (hm1 : m ≤ 1) :
    (∀ c, 0 ≤ mixLaw m c) ∧ Summable (mixLaw m) ∧ ∑' c, mixLaw m c = 1 ∧
    (∀ c, 0 ≤ mixResp θ c ∧ mixResp θ c ≤ 1) ∧
    (∀ k, |realizedLawT mixPerm (mixLaw m) (mixResp θ) k - gateLaw θ k| ≤ (1 - m) / 2) ∧
    |realizedLawT mixPerm (mixLaw m) (mixResp θ) 0 - gateLaw θ 0| = (1 - m) / 2 ∧
    ∑' c, {c | ¬ FiniteOrbit mixPerm c}.indicator (mixLaw m) c = m
```

**#1037 (U1) reading, no extra kernel statement.** Three facts are combined, each with its own
support:

1. Every finite-horizon prefix is realized exactly by a finite carrier
   (`exact_to_horizon_table`, FINPREC, cited).
2. Finite data at horizon `K` exclude carriers of fewer than about `√K` states, for badly
   approximable gates at `ε < 1/4` (`carrier_lower_rate`, cited). The optional T-B3 extends this
   to weight on orbits of period at most `L`.
3. The all-time law excludes every carrier, of any cardinality, whose weight lies on finite orbits
   (T-B1c, at every `ε < 1/2`), and requires weight at least `1 - 2ε` on infinite orbits (T-B1).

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

**T-A1c.** `avail_infinite_of_cone_eq` is T-A1 by contraposition. The V4 forms use
`sharpFamily_subset_avail` (for `seedOrbit G r`, through `seedOrbitAvailable_self`, that is
`sharpFamily_subset_seedOrbit`) and the infinitude of `sharpFamily d` for `d ≥ 2`, which holds
because `b ↦ sharpEff b` is injective on the unit sphere and the sphere is infinite.

**C-A3.** Instantiate `not_fullEffects_of_orbit` at `0 < d`.

**T-B1.** This is FINPREC's argument for `horizon_gap`, with a truncation. Let `m` be the weight
on infinite orbits and fix `δ, η > 0`.

1. Truncate the periodic weight to a finite set `S` of points on finite orbits carrying all but
   `δ` of it. The partial law `k ↦ ∑_{c ∈ S} μ c ξ((g^k) c)` is `P`-periodic, with `P` a common
   period of the points of `S`. Write `v₀` for its value at `k₀`.
2. Along `k₀ + P j`, `benchmark_near` (with `gateLaw_eq_half`) gives a `j` with the gate within
   `η` of `1` and another with the gate within `η` of `0`.
3. The aperiodic part lies in `[0, m]` and the periodic tail in `[0, δ]`. Tracking then gives
   `v₀ + δ + m ≥ 1 - η - ε` and `v₀ ≤ η + ε`, so `m ≥ 1 - 2ε - 2η - δ`. Let `δ, η → 0`.

**T-B1c.** Under `hfin` the infinite-orbit weight is `0`, so T-B1 gives `1 - 2ε ≤ 0`.

**T-B2.** Each point of a finite invariant set has a finite orbit, by pigeonhole on the iterates,
so T-B1c applies.

**C-B4.** The counter part contributes `m · gateLaw θ k` (as in `counter_exact`) and the fixed
point `(1 - m)/2`, so the error is `(1 - m) |1/2 - gateLaw θ k|`, which is at most `(1 - m)/2`
and equals it at `k = 0`. Points `some n` lie on infinite orbits and `none` is fixed.

**T-B3 (optional).** This is `carrier_lower_rate`'s averaging route, using `tsum` and a mass split.
Average `a_k cos(2kθ)` over `k ≤ K`:

1. On each finite orbit of period `l ≤ L`, `periodic_cos_sum` and `sin_mul_ge_of_ba` bound the
   partial sum by `l / |sin(lθ)| ≤ L²/(2c₀)`.
2. The aperiodic part is at most `m(K + 1)` in absolute value.
3. The benchmark sum is about `(K + 1)/4`, with the error term `E` of `carrier_lower_rate`, using
   `gateLaw_eq_half`.
4. Tracking moves the sum by at most `ε(K + 1)`.

## 5. Decision rule and productivity

**Labels.** Each statement gets one label, taken from the outcome:

- **PROVED:** the file checks with no `sorry`, `admit` or `native_decide`, and its `#print axioms`
  line shows a subset of `propext`, `Classical.choice`, `Quot.sound`.
- **REFUTED:** a kernel-checked counterexample to the statement as registered.
- **OPEN:** neither, by the stop point of §7, with the gap named.

**Order of checks.** A target's verdict is printed only after its controls are PROVED.

- T-A1 and T-A1core need C-A1, with C-A2 re-checked. If C-A1 fails, their verdicts are void and
  execution stops.
- T-A1c needs C-A3. If C-A3 fails, T-A1c's verdict is void.
- T-B1, T-B1c and T-B2 need C-B1, C-B2, C-B3 and C-B4. The sentence that T-B1's constant and
  T-B1c's threshold are sharp is printed only if C-B4 is PROVED.

All controls must be PROVED in the final files; K-AX (§8) checks this.

**Restatement.** A statement may be reformulated only by an amendment that is independently
reviewed before any proof of the new form. A REFUTED statement stays registered as REFUTED.

**Productivity (§A.31), fixed in advance.**

- **The obvious restatement.** `horizon_gap` applied to a finite invariant truncation: a carrier
  whose law is supported on one finite invariant set fails uniform tracking at every `ε < 1/2`.
  The qualitative all-time fact (a limit-periodic sequence has its Bohr spectrum in the roots of
  unity; Main §3.4 for finite carriers) is known.
- **The gem test.** T-B1 is a candidate gem only in its sharp form: PROVED over green controls,
  with C-B4 attaining equality. It would go beyond the restatement in two respects. It applies to
  laws spread over infinitely many finite orbits of unbounded period, which no single finite
  invariant piece carries, and to laws with weight on infinite orbits. And it fixes the exact
  trade-off `m ≥ 1 - 2ε` between that weight and the uniform error, with no slack. It constrains
  #1500 through T-B2 for exact models and for models within `ε < 1/2`, and only for those.
  Whether this is strictly stronger than the restatement or a routine extension of it is decided
  by the independent result review, not by this plan.
- **CONFIRMING in advance:** T-A1, T-A1core and T-A1c, the kernel form of a paper result on `main`
  from classical non-polyhedrality of the ball. They count toward #1070 and toward
  AOP-INTERFACE-2's remediation, not toward the gem test.
- **Classification by review.** T-B1 and T-B3 get their output class (NEW, ELABORATING,
  CONFIRMING) from the independent result review after §9's literature check, not from this plan.
  Since the qualitative content is known, ELABORATING is the ceiling, and the plan claims no
  novelty.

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
- No physical approximate-K1 statement.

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
| T-A1core with T-A1 and T-A1c | 2 |
| T-B1 with T-B1c and T-B2 | 1 |
| T-B3 (optional) | 1 |
| Controls | inside their target's cap |
| Total | 4 (3 without T-B3) |

**Order:** C-A1, C-A3, then T-A1core, T-A1, T-A1c, then C-B3, C-B1, C-B2, C-B4, then T-B1, T-B1c,
T-B2, then, optionally, T-B3. T-B3 starts only once both main targets are labelled. Work on
`FinCapOrbit.lean` starts only after the owner's confirmation in the header.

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
| Copied FINPREC material is faithful | K-COPY: the copied `gateLaw` line is textually identical to FINPREC's at `D`, by the diff command of §10; copied lemmas are re-checked by the kernel under K-AX |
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
  approximation of the ball is a classical line of work. The deferred margin statements of §3.1
  would therefore be CONFIRMING.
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

K-COPY, from the repository root (`D` as in the header):

```sh
diff <(git show e91285aafa24ddecfa2e4f5f12196f55fd9e5fde:verification/programmes/oi-qm/approximation/finprec-lean-1216-20261206/FinPrecHorizon.lean | grep '^noncomputable def gateLaw ') \
     <(grep '^noncomputable def gateLaw ' verification/programmes/oi-qm/approximation/fincap-1070-20261206/FinCapOrbit.lean)
```

**Expected:** no output and exit status 0.
