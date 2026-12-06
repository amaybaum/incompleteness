# FINCAP-1 (#1070): result for finite test families

- **Accountable Issue:** #1070 (KINF-V4). Plan: `PLAN.md` in this directory, r1a: r1 independently
  accepted at `db5dfae2` with two nits, which r1a applies at `da7c24cb`.
- **Scope of this note:** §3.1 of the plan, the file `FinCapCone.lean`. The §3.2 group
  (`FinCapOrbit.lean`: T-B1, T-B1c, T-B2, T-B3 and the controls C-B1 to C-B4) is covered by the
  owner's confirmation below. #1037's U0 is not discharged and its U1 is not executed.
- **Owner confirmation for `FinCapOrbit.lean`.** Owner decision (`amaybaum`, coordinating session,
  2026-12-06, about 10:42Z): "I explicitly authorize Lean-driven research under #1500 in
  `FinCapOrbit.lean`, within the independently accepted FINCAP-1 plan on #1802. This includes the
  weighted aperiodicity bound, its registered controls and supporting mathematical lemmas. The
  earlier paper-only restriction is superseded for this bounded research unit only. Do not resume
  the held PR-U1–U3 work, reopen other completed rounds or adopt new premises. ... Preserve all
  existing scientific classifications, resource limits and landing gates. Apply
  minimum-sufficient verification."
- **Kernel file:** `FinCapCone.lean` in this directory, namespace `OIBridge.FinCapCone`. Import:
  `OIBridge.DenseOrbit`. Checked against the OIBridge modules of `main` at `D` =
  `e91285aafa24ddecfa2e4f5f12196f55fd9e5fde` (toolchain `leanprover/lean4:v4.33.0`); its OIBridge
  sources are identical to those of `4a2c1d9b`, from which the modules were built.
- **Recipe (§A.42 item 1).** From `verification/lean-mathlib/` at a commit containing this
  directory, with the OIBridge modules built:
  `lake env lean ../programmes/oi-qm/approximation/fincap-1070-20261206/FinCapCone.lean`.
  Expected: exit status 0, no error or warning, and ten `#print axioms` lines, each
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

## 5. Open questions for the owner

- **Library registration.** The plan places `FinCapCone.lean` in this directory and checks it with
  `lake env lean`, as for `FinPrecHorizon.lean`; it does not add it to the OIBridge library. It
  is therefore not an `OIBridge` module, and the Lean-manuscript census registry (§A.35) carries
  no entry for it, as it carries none for `FinPrecHorizon.lean`. Whether the T-A1 group should
  later move into the library, which would require a census disposition, is not decided here.
