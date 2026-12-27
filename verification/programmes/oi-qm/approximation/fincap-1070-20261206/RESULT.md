# FINCAP-1 (#1070, #1500): results for finite test families and for carriers

- **Accountable Issue:** #1070 (KINF-V4). Plan: `PLAN.md` in this directory, r1a: r1 independently
  accepted at `db5dfae2` with two nits, which r1a applies at `da7c24cb`.
- **Scope of this note:** §3.1 of the plan, the file `FinCapCone.lean` (sections 1 to 4), and
  §3.2, the file `FinCapOrbit.lean` (sections 5 to 9), under the owner's confirmation below.
  #1037's U0 is not discharged and its U1 is not executed.
- **Owner confirmation for `FinCapOrbit.lean`.** Owner decision (`amaybaum`, coordinating session,
  2026-12-06, about 10:42Z; recorded at #914 comment 7456204567): "I explicitly authorize Lean-driven research under #1500 in
  `FinCapOrbit.lean`, within the independently accepted FINCAP-1 plan on #1802. This includes the
  weighted aperiodicity bound, its registered controls and supporting mathematical lemmas. The
  earlier paper-only restriction is superseded for this bounded research unit only. Do not resume
  the held PR-U1–U3 work, reopen other completed rounds or adopt new premises. ... Preserve all
  existing scientific classifications, resource limits and landing gates. Apply
  minimum-sufficient verification."
- **Kernel files:** `FinCapCone.lean` in this directory, namespace `OIBridge.FinCapCone`, import
  `OIBridge.DenseOrbit`; `FinCapOrbit.lean`, namespace `OIBridge.FinCapOrbit`, import
  `OIBridge.DiscreteCompletion`. Both are checked against the OIBridge modules of `main` at `D` =
  `e91285aafa24ddecfa2e4f5f12196f55fd9e5fde` (toolchain `leanprover/lean4:v4.33.0`); its OIBridge
  sources are identical to those of `4a2c1d9b`, from which the modules were built.
- **Recipe (§A.42 item 1).** From `verification/lean-mathlib/` at a commit containing this
  directory, with the OIBridge modules built:
  `lake env lean ../programmes/oi-qm/approximation/fincap-1070-20261206/FinCapCone.lean` and
  `lake env lean ../programmes/oi-qm/approximation/fincap-1070-20261206/FinCapOrbit.lean`.
  Expected for each file: exit status 0, no error or warning, and ten `#print axioms` lines, each
  `depends on axioms: [propext, Classical.choice, Quot.sound]`.
- **Status:** research record on the branch. Nothing here is adopted, promoted or proposed for the
  manuscripts, and no premise is introduced. V4′ keeps its status as an unsourced hypothesis.

***

## 1. Labels

Decision rule of `PLAN.md` §5. Every statement below is stated in the file exactly as registered.
All controls are PROVED in the final file (K-AX); each target's verdict is printed over them.

| Item | Role | Lean name | Label |
| --- | --- | --- | --- |
| C-A1 | CC | `bit_cone_finite` | PROVED |
| C-A1 | CC | `eball_one_halfspaces` | PROVED |
| C-A2 | C, existing | `EffectSpace.maxConeOf_sharpFamily`, `DenseOrbit.countable_seedOrbit_cone` | re-checked, axioms as below |
| C-A3 | C | `v4_hyps_jointly` | PROVED |
| T-A1core | T | `eball_ne_halfspaces` | PROVED |
| T-A1 | T | `finite_avail_cone_ne` | PROVED |
| T-A1c | T | `avail_infinite_of_cone_eq` | PROVED |
| T-A1c | T | `avail_infinite_of_V4` | PROVED |
| T-A1c | T | `seedOrbit_infinite` | PROVED |

No statement is OPEN or REFUTED, and no amendment was made. Output class: CONFIRMING, fixed in
advance by §5. T-A1core, T-A1 and `avail_infinite_of_cone_eq` are the kernel form of classical
non-polyhedrality of the ball, and of S2 row I-12 of the AOP-INTERFACE-2 record for `maxConeOf`;
they do not formalize that record's S1(c) equivalence. The V4 forms of T-A1c,
`avail_infinite_of_V4` and `seedOrbit_infinite`, rest only on the infinitude of `sharpFamily d`.

## 2. Axioms

Each of the ten lines printed by the recipe reads `depends on axioms: [propext, Classical.choice,
Quot.sound]`:

- `OIBridge.FinCapCone.eball_ne_halfspaces`
- `OIBridge.FinCapCone.finite_avail_cone_ne`
- `OIBridge.FinCapCone.avail_infinite_of_cone_eq`
- `OIBridge.FinCapCone.avail_infinite_of_V4`
- `OIBridge.FinCapCone.seedOrbit_infinite`
- `OIBridge.FinCapCone.bit_cone_finite`
- `OIBridge.FinCapCone.eball_one_halfspaces`
- `OIBridge.EffectSpace.maxConeOf_sharpFamily`
- `OIBridge.DenseOrbit.countable_seedOrbit_cone`
- `OIBridge.FinCapCone.v4_hyps_jointly`

The file contains no `sorry`, `admit` or `native_decide`.

## 3. What is established

For `d ≥ 2`:

- **T-A1core.** No finite set of affine functionals on `Fin d → ℝ` has `eball d` as the set of
  points where all of them are nonnegative.
- **T-A1.** For every finite family `A` of affine tests, `maxConeOf A ≠ maxCone (eball d)`.
  No `EffectsOn` hypothesis is used.
- **T-A1c.** A family whose product-test cone equals that of the ball is infinite. Under the four
  hypotheses of `sharpFamily_subset_avail` (body preservation, a sharp seed, boundary
  transitivity and V4′), the available family is infinite, and so is the seed orbit.

Controls:

- **C-A1.** At `d = 1` the two sharp effects `sharpEff (fun _ => 1)` and `sharpEff (fun _ => -1)`
  give the ball's product-test cone, and two half-spaces cut out `eball 1`. The hypothesis
  `2 ≤ d` of T-A1 and T-A1core cannot be dropped.
- **C-A2.** The infinite sharp family, and the countable seed orbit of the axis test
  `sharpEff (axisVec _)` under `ratRefl 3` (the identity and the reflections orthogonal to
  rational vectors) at `d = 3`, attain the cone equality.
- **C-A3.** At every `d ≥ 2` the hypotheses of `avail_infinite_of_V4` hold together, with
  `EffectsOn (eball d) avail` as well, witnessed by `fullAut d`, `sharpEff (axisVec _)` and
  `sharpUnitFamily d`. T-A1c is not vacuous.

Proof routes. T-A1core: if the half-spaces cut out the ball, each unit vector `p` is a zero of
some member `a` that is negative somewhere, since otherwise `(1 + t) p` would satisfy every
condition for small `t > 0`. Such an `a` vanishes at no second unit vector `q`: it would vanish at
the midpoint, which lies strictly inside the ball, and moving from there toward a point where `a`
is negative leaves `a` negative while staying in the ball. This injects the unit sphere, which is
infinite for `d ≥ 2`, into the finite family. T-A1 restricts to the slice `x ↦ prodState x 0`,
which lies in `maxConeOf A` exactly when `0 ≤ f 0 * e x` for all `e, f ∈ A` and in
`maxCone (eball d)` exactly when `x ∈ eball d`, the forward direction tested by the unit effect
and `sharpEff (-x / ‖x‖)`. T-A1c's V4 forms use only `sharpFamily_subset_avail` (for
`avail_infinite_of_V4`) or `sharpFamily_subset_seedOrbit` (for `seedOrbit_infinite`), the
infinitude of the unit sphere (`usphere_infinite`) and the injectivity of `sharpEff`.

Not established: any statement about the physical availability of tests to an embedded observer,
any derivation of V4′, and any approximate form of K1.

## 4. Checkpoints

| Checkpoint | Result |
| --- | --- |
| K-REG | `FinCapCone.lean` was first committed at `6573f8494840c55f700906221a34d24d5d7bf4ca`, with every §3.1 statement of r1a verbatim and `sorry` bodies, before any proof. The statement-line comparison against §3.1 is empty at that commit. |
| K-DIFF | At `cbe02579`, the comparison of the file's statement lines (the registered block, proof bodies removed) against §3.1 is empty, and so is the comparison against the K-REG commit. `PLAN.md` is unchanged between the two commits. |
| K-AX | The recipe exits with status 0 and no warning; all ten axiom lines are as in §2; `grep` finds no `sorry`, `admit` or `native_decide`. |
| K-COPY | Not applicable to this file: `FinCapCone.lean` copies no FINPREC material. |
| K-SCOPE | `git diff --stat D..HEAD` lists only `PLAN.md`, `FinCapCone.lean` and this note, all in this directory. |
| K-BUD | One writer session of Lean work, against a cap of two for T-A1core with T-A1 and T-A1c; no helper agent and no CI dispatch. |

The statement-line comparison removes each registered declaration's proof body after `:= by` and
compares the remaining lines of the registered block with the §3.1 block, blank lines ignored; a
one-line change to a hypothesis makes it non-empty.

## 5. `FinCapOrbit.lean`: labels

Decision rule of `PLAN.md` §5. Every statement below is stated in the file exactly as registered
in §3.2. The controls C-B1 to C-B4 are PROVED in the final file (K-AX), and the verdicts of T-B1,
T-B1c and T-B2 are printed over them.

| Item | Role | Lean name | Label |
| --- | --- | --- | --- |
| C-B1 | CC | `counter_exactT` | PROVED |
| C-B1 | CC | `counter_aperiodic` | PROVED |
| C-B2 | CC | `rational_exactT` | PROVED |
| C-B3 | C | `realizedLawT_fintype` | PROVED |
| C-B3 | C | `finiteOrbit_of_finite` | PROVED |
| C-B4 | CC | `mixture_sharp` | PROVED |
| T-B1 | T | `aperiodic_mass_bound` | PROVED |
| T-B1c | T | `locallyFinite_no_uniform` | PROVED |
| T-B2 | T | `no_invariant_tower` | PROVED |
| T-B3 | T, optional | `lower_rate_mass` | PROVED |

No statement is OPEN or REFUTED, and no amendment was made. T-B3 was undertaken after T-B1, T-B1c
and T-B2 were labelled, within its own cap (§9, K-BUD). The output class of T-B1 and T-B3 is left
to the independent result review after the literature check of plan §9; by plan §5 the ceiling is
ELABORATING, and no novelty is claimed.

## 6. `FinCapOrbit.lean`: axioms

Each of the ten lines printed by the recipe reads `depends on axioms: [propext, Classical.choice,
Quot.sound]`:

- `OIBridge.FinCapOrbit.aperiodic_mass_bound`
- `OIBridge.FinCapOrbit.locallyFinite_no_uniform`
- `OIBridge.FinCapOrbit.no_invariant_tower`
- `OIBridge.FinCapOrbit.lower_rate_mass`
- `OIBridge.FinCapOrbit.counter_exactT`
- `OIBridge.FinCapOrbit.counter_aperiodic`
- `OIBridge.FinCapOrbit.rational_exactT`
- `OIBridge.FinCapOrbit.realizedLawT_fintype`
- `OIBridge.FinCapOrbit.finiteOrbit_of_finite`
- `OIBridge.FinCapOrbit.mixture_sharp`

The file contains no `sorry`, `admit` or `native_decide`.

## 7. `FinCapOrbit.lean`: what is established

Setting: a bijection `g` of an arbitrary carrier `C`, with no cardinality hypothesis, a valid law
(`μ ≥ 0`, summable, total weight `1`, response `0 ≤ ξ ≤ 1`), its realized law
`realizedLawT g μ ξ k = ∑' c, μ c ξ ((g ^ k) c)`, and the benchmark `gateLaw θ k = cos² (k θ)` of
the gate `rot θ` with `θ / π` irrational. Write `m` for the weight `μ` places on points whose
orbit under `g` is infinite.

- **T-B1.** If the realized law is within `ε` of the benchmark at every `k`, then
  `m ≥ 1 - 2ε`.
- **T-B1c.** If every point of positive weight lies on a finite orbit, no `ε < 1/2` is attained
  uniformly, whatever the cardinality of the carrier.
- **T-B2.** If the carrier is covered by finite `g`-invariant sets, nested or not, no exact model
  and no model uniformly within `ε < 1/2` exists on it.
- **T-B3.** If `θ / π` is badly approximable with constant `c₀`, and every point on a finite
  orbit has a period at most `L`, then tracking within `ε` up to horizon `K` forces
  `2c₀((1/4 - ε - m)(K + 1) - E) ≤ L²`, with `E = 1/(2|sin θ|) + 1/(4|sin 2θ|)`.

Controls:

- **C-B1.** The counter on `ℤ`, started at `0` with response `cos²(nθ)`, is exact at every `θ`,
  and every orbit of `n ↦ n + 1` is infinite. Infinite orbits cannot be dropped from T-B1.
- **C-B2.** At `θ = π/2` the two-state swap with weight and response on the first state is exact,
  and both orbits are finite. Irrationality cannot be dropped from T-B1c and T-B2.
- **C-B3.** On a finite carrier `realizedLawT` is FINPREC's finite sum, and every orbit is finite.
- **C-B4.** For every `θ` and `0 ≤ m ≤ 1`, the counter with weight `m` together with a fixed point
  of weight `1 - m` and response `1/2` is a valid law whose uniform error is at most `(1 - m)/2`,
  equal to `(1 - m)/2` at `k = 0`, and whose weight on infinite orbits is `m`.

Since C-B4 is PROVED, T-B1's constant and T-B1c's threshold are sharp: at irrational `θ / π`
and `ε = (1 - m)/2`, the mixture of C-B4 attains `m = 1 - 2ε`, and at `m = 0` it is FINPREC's fair
coin with error exactly `1/2`.

Proof routes:

- **T-B1** follows plan §4. For `δ > 0`, a finite set `s` carries all but `δ/4` of the weight on
  finite orbits (`exists_finset_near`), and its points of finite orbit share a period `P`
  (`exists_common_period`). The partial law over `s` is `P`-periodic. It bounds the realized law
  from below, and from above up to `m + δ/4`. Along `P j`, `benchmark_near` gives one index with
  the benchmark within `δ/8` of `1` and one with it within `δ/8` of `0`. Tracking then gives
  `1 - 2ε < m + δ` for every `δ > 0`.
- **T-B1c** applies T-B1 with `m = 0`.
- **T-B2** shows by pigeonhole on the iterates inside a finite invariant piece that every orbit
  is finite, then applies T-B1c.
- **T-B3** follows `carrier_lower_rate`, splitting the averaged sum over points: on finite orbits
  each point contributes at most `L²/(2c₀)` (`periodic_cos_sum`, `sin_mul_ge_of_ba`), and on
  infinite orbits at most `K + 1`.

**#1037 (U1) reading.** With `exact_to_horizon_table` and `carrier_lower_rate` (FINPREC, cited),
T-B1c and T-B1 give the reading of plan §3.2. Finite data at a finite horizon constrain the number
of carrier states, but the all-time law constrains the weight on periodic orbits: it excludes
every carrier, of any cardinality, whose weight lies on finite orbits, at every `ε < 1/2`. T-B3
gives the finite-horizon form with weight on infinite orbits.

**Pointers (plan §6).** A sequence of finite pieces, such as periodic tori, each invariant under
the one step map `g` and together covering the carrier, satisfies the hypotheses `hinv` and
`hcov` of T-B2. T-B2 then excludes an exact model on their union, and any model uniformly within
`ε < 1/2`. If the pieces are not invariant under a single bijection of the union, T-B2 does not
apply to them. T-B1 applies to every countable carrier with a valid law; whether #872's
countable-carrier recurrence countercontrol meets its hypotheses is not examined here.

Not established: that an embedded observer is limited to such carriers, that an infinite carrier
or a carrier with infinite orbits exists in OI, any statement for stochastic or non-invertible
step maps, several gates or non-atomic laws, and any physical form of these bounds.

## 8. `FinCapOrbit.lean`: copied material

The benchmark and its lemmas are copied from
`../finprec-lean-1216-20261206/FinPrecHorizon.lean` at `D`, with their proofs and under their
FINPREC names, each citing its source line: `gateLaw` (:21), `gateLaw_eq` (:29),
`gateLaw_eq_half` (:36), `gateLaw_nonneg` (:40), `gateLaw_le_one` (:43), `exists_pos_return`
(:62), `exists_nat_step` (:111), `step_pos` (:121), `forward_dense` (:135), `benchmark_near`
(:158), and, for T-B3, `circ_pow` (:337), `zNode` (:344), `periodic_cos_sum` (:950),
`sin_ge_of_dist` (:1026) and `sin_mul_ge_of_ba` (:1053). `gateLaw_nonneg` and `gateLaw_le_one`
are supporting lemmas beyond the list of plan §2. The FINPREC record is not edited.

## 9. `FinCapOrbit.lean`: checkpoints

| Checkpoint | Result |
| --- | --- |
| K-REG | `FinCapOrbit.lean` was first committed at `9daafd574fd984b8b7bd357d1781e5b6cad15e79`, with every §3.2 statement of r1a verbatim and `sorry` bodies, before any proof. The statement-line comparison against §3.2 is empty at that commit. |
| K-DIFF | At `60352adeeaea9ebbcdc5a9702a7003ae61f83666`, the comparison of the file's statement lines (the two definitions and the registered block, proof bodies removed) against §3.2 is empty. `PLAN.md` is unchanged between the K-REG commit and that commit. |
| K-AX | The recipe exits with status 0 and no error or warning; all ten axiom lines are as in §6; `grep` finds no `sorry`, `admit` or `native_decide`. |
| K-COPY | The diff command of plan §10 prints nothing and exits with status 0. Every copied declaration is also textually identical to its source lines at `D`; the copied lemmas are re-checked by the kernel under K-AX. |
| K-SCOPE | `git diff --stat D..HEAD` lists only `PLAN.md`, `FinCapCone.lean`, `FinCapOrbit.lean` and this note, all in this directory. |
| K-BUD | One writer session of Lean work for T-B1 with T-B1c and T-B2 and their controls, against a cap of one, and the same session for the optional T-B3, against a cap of one; no helper agent and no CI dispatch. |

The statement-line comparison is the one described under section 4, applied to §3.2; changing one
hypothesis of T-B3 makes it non-empty.

**Memory.** The plan carries no memory limit. Measured with the recipe's environment, the import
of `OIBridge.DiscreteCompletion` alone peaks at about 3.17 GiB resident (3,317,228 KiB), and
checking `FinCapOrbit.lean` peaks at about 3.33 GiB (3,486,832 KiB), about 0.16 GiB above that
baseline, in about 14 s.

## 10. Open questions for the owner

- **Library registration.** The plan places `FinCapCone.lean` in this directory and checks it with
  `lake env lean`, as for `FinPrecHorizon.lean`; it does not add it to the OIBridge library. It
  is therefore not an `OIBridge` module, and the Lean-manuscript census registry (§A.35) carries
  no entry for it, as it carries none for `FinPrecHorizon.lean`. The owner ruled (`amaybaum`,
  2026-12-06, about 10:42Z, #914 comment 7456204567, item 4): "Do not move `FinCapCone.lean` into
  the shared library yet. Reconsider integration when a substantive research dependency requires
  it." Open: when that reconsideration falls due, and the placement of `FinCapOrbit.lean`, which
  the ruling does not name.
