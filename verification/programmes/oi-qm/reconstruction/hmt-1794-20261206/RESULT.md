# Unit HMT (#1794, #1147): result

Plan: `PLAN.md` in this directory, as posted on #1794 (comment 7463409750). Execution approved by the
owner (`amaybaum`, 2026-12-06; #914 comment 7463427755, #1794 comment 7463428408): "Run HMT as posted
on #1794: exact rank computations with the controls, Lean for NC-C if its paper proof closes, on a
research branch, one independent review; no merge, no premise change." Narrowed during execution by
owner decision (`amaybaum`, 2026-12-06T19:49Z; #914 comment 7463729203, #1794 comment 7463729615):
"Keep HMT running, but report only NC-C as a limit on embedded observers. Drop the
readiness-formation framing; Q-CON case (B) is re-judged under existence in MEAS-EXIST."

Status: research record on a branch; one independent non-author review returned REVISE (minor),
and its fixes are applied. No premise is adopted or changed; the posit ledger is untouched.
Information is in units of `log q`.

## 1. Verdict

All 80 controls pass (`comp/hmt_controls.out`), the M-prod numerical controls pass
(`comp/hmt_prod_8_3.out`), and the coverage check's cone-locality control passes at every size
(`comp/hmt_cover.out`). The verdict lines below are read from those outputs and from the enumeration
totals.

- **(N) for M-lin at each decided `(L, q)`.** NC-C, `Red_s(R) ≤ D_cone(R, s)`, holds for every
  translation-invariant subgroup medium `K₀`, every target `T` and holder `R` with `|T|, |R| ≤ 2`, and
  every `s` (`1 ≤ s ≤ qL`, with `M^{qL} = 1` by control G0), at
  `(L, q) ∈ {(2,3), (2,5), (4,3), (4,5), (6,3), (6,5), (8,3), (8,5)}`. Violations found: 0 of
  216, 640, 62 208, 983 040, 4 678 560, 67 737 600 and 167 215 104 cases at the first seven sizes
  (exhaustive exact rank enumeration); at `(8, 5)`, 0 of 6 422 528 cases at the
  configurations not covered by the kernel theorems, the remaining configurations being covered by
  them (section 2).
- **NC-C for every medium law at covered configurations.** For the selected rule, at every
  `(T, R, s)` with `|T|, |R| ≤ 2` that the coverage check classifies as saturated or balanced, NC-C
  holds for every law of the medium, M-prod included and translation invariance not required
  (kernel theorems applied to an exact rank classification). At `L ≤ 6`, `q ∈ {3, 5, 7}`, every
  configuration with `|T|, |R| ≤ 2` is covered, so there NC-C holds for those `|T|, |R|` for every
  medium law, with the target uniform and independent of the medium.
- **(U) for M-prod at `8 ≤ L ≤ 16`.** The configurations not covered, `T` an adjacent pair, `R` an
  adjacent pair, `s` one more than the distance between them (`2(L − 6)` such configurations with `T` containing site 0: 4 at `L = 8`, 8 at 10, 12 at 12, 16 at 14, 20 at 16, for each `q ∈ {3, 5, 7}`; listed in `comp/hmt_cover.out`), are not decided for M-prod; they are checked numerically only, at
  `(8, 3)` for 10 site laws (maximum `Red − D_cone = −1.000`). M-prod at `(8, 5)` and at `L ≥ 10`
  is not run, and above `L = 16` the uncovered set is not computed. NC-C for M-prod generally is
  not proved.

Decided `(L, q, |T|, |R|)`: M-lin, `L ∈ {2, 4, 6, 8}`, `q ∈ {3, 5}`, `|T|, |R| ≤ 2`; every medium
law, `L ∈ {2, 4, 6}`, `q ∈ {3, 5, 7}`, `|T|, |R| ≤ 2`.

Scope (from the plan's decision rule): under the additive selected rule on the ring, a medium of the
decided classes and sizes gives an embedded target no redundant record beyond the departure the
medium carries in the holder's backward cone. For a target uniform and independent of the medium,
with `|T|, |R| ≤ 2`, this limits what an embedded observer region can hold about a target
redundantly; it does not exclude nonlinear rules (the rounded rule of SM §4.2),
correlated targets, infinite carriers or conditioning.

## 2. Statements and their layers

| Statement | Layer | Source |
|---|---|---|
| `nc_c_balanced`: target uniform and independent of the medium law `ρ`; holder readout a function of the target and of the medium on its cone `Z`, each target slice balanced; any readout `C` of the rest. Then `I(R;T) + I(C;T) − H(T) ≤ log |Z| − H(ρ_Z)`. | kernel-checked | `lean/HMTRecord.lean` |
| `nc_c_saturated`: if `(R, C)` is a bijective image of the configuration, the same quantity is at most `log |Z × W| − H(ρ)`. | kernel-checked | `lean/HMTRecord.lean` |
| `red_le_mutInf`, `red_le_global`: `Red ≤ I(R;T)`; for injective `(R, C)`, `Red ≤ log |β| + log |γ| − H`. | kernel-checked | `lean/HMTRecord.lean` |
| `l2_support`, `hmt_pair_ready_point`: injective translation-commuting dynamics, translation-invariant support, one site constant at some time: the support has at most one point; an embedded-target support contains the medium's. | kernel-checked | `lean/HMTRecord.lean` |
| Coverage: for `L ≤ 16` even, `q ∈ {3, 5, 7}`, `|T|, |R| ≤ 2`, `1 ≤ s ≤ qL`, every `(T, R, s)` is saturated (`B_s(R) ∪ T = Λ`) or balanced (R's pair at `s` is an onto affine function of the cone coordinates outside `T`) except the listed adjacent-pair configurations; R's pair at `s` depends only on `B_s(R)`. | exhaustive finite computation (exact ranks) | `comp/hmt_cover.py`, `comp/hmt_cover.out` |
| An onto affine map over `F_q` has equal fibres, so the balanced class meets the hypothesis of `nc_c_balanced`, and the saturated class meets that of `nc_c_saturated` with `W` empty. | mathematical derivation on paper | this record |
| NC-C for M-lin at the decided sizes. | exhaustive finite computation (exact ranks) | `comp/hmt_enum.c`, `comp/hmt_enum_*.out` |
| At the uncovered configurations, under the uniform medium, `I(R;T) = 1 > D_cone = 0` while `Red = −1`: the single-record budget fails there and NC-C holds through the rest's share. | exact rank computation | `comp/hmt_cover.out` |
| At the uncovered configurations at `L = 8`, `q ∈ {3, 5}`: `Red − D_cone ≤ 0` for every coordinate-fixing medium and 400 random subspaces (not translation invariant). | finite computation, sampled | `comp/hmt_cover.out` |
| M-prod at the uncovered configurations at `(8, 3)`, 10 site laws: `max(Red − D_cone) = −1.000`. | numerical evidence | `comp/hmt_prod.py`, `comp/hmt_prod_8_3.out` |
| A local linear bijection of three sites with a medium that is not translation invariant has `Red = log q > D_cone = 0`. | exact computation | control GEN |

The kernel statements are about finite laws and maps; their application to the selected rule
consists of the coverage computation and the paper step above. Read about the substratum, they are
conditional on ledger items (viii), (x), (xi) and (xiii) (the selected rule is the nearest-neighbour
second-order update on the ring), with the embedded-target law of the plan's hypothesis
H-HMT, which is not adopted.

## 3. Controls

| Control | Result |
|---|---|
| G0: simulator against the recurrence; `M^{qL} = 1`; `M^{qL/2}` is the half-turn, at (4,3), (6,3), (6,5), (8,3); `M^{qL} = 1` at every even `L ≤ 16`, `q ∈ {3, 5, 7}` | pass |
| SUB-a: submodules distinct and invariant, semisimple counts `Q + 3`, at all enumerated sizes | pass |
| SUB-b: brute force over all subspaces of each component of dimension at most 6, at (4,3), (4,5), (6,3), (8,3) | pass |
| RED, RED-n: rank formulas equal exact support counting, invariant and non-invariant media | pass |
| CPY: C counters equal a Python recomputation at (2,3), (2,5), (4,3) | pass |
| REV: the review's medium at (8,3), `T = {0}`, `R = {1}`, `s = 1`: `Red = 1`, `δ_loc(2) = 0`, `D_cone = 1` | pass |
| KW: `K_W` at `L ∈ {6, 8}`, `q = 3`: `δ_loc(2) = 0`, no NC-C violation | pass |
| C1 uniform medium (`Red ≤ 0`); C2 vacuum medium (NC-C holds); C3 (`C3fail = 0` in every enumeration) | pass |
| C4, C4b: Q-CON's `P = L` construction reproduced; an invariant subgroup with a free site is the whole group | pass |
| K-maj, X8 countercontrols | pass |
| GEN countercontrol: NC-C violated by a general bijection with a non-invariant medium | pass (violation detected) |
| Coverage cone locality, every size | pass |
| M-prod: point-mass and uniform site laws reproduce the exact values of `K₀ = 0` and `K₀` = everything | pass |
| Exceptional-only enumeration mode: at (8,3) it examines `2 × 62 208` cases and agrees with the full run (0 violations) | pass |

## 4. Lean

`lean/HMTRecord.lean` imports only `OIBridge.FiniteEntropy`; checked with `lean` v4.33.0 against the
prebuilt `verification/lean-mathlib` libraries, without a build. No `sorry`, `admit`,
`native_decide` or added axiom. `#print axioms`: `l2_support` and `hmt_pair_ready_point` depend on
`propext` and `Quot.sound`; `entropy_marg_ge`, `red_le_mutInf`, `red_le_global`, `balanced_pair`,
`entropy_unif_mul`, `entropy_coneLaw`, `nc_c_balanced` and `nc_c_saturated` on `propext`,
`Classical.choice` and `Quot.sound`. The file is a record module, not part of the `OIBridge` library
or the census.

What the formalization exposed:

- NC-C is not a consequence of reversibility and locality. The kernel proofs use balanced target
  slices or saturation, and control GEN shows a local bijection violating NC-C without them. For the
  selected rule these hypotheses hold at every configuration up to `L = 6` and fail only at the
  listed adjacent-pair configurations.
- Where they hold, translation invariance of the medium is not used: the bound holds for every
  medium law. Homogeneity enters only at the uncovered configurations.
- Where they hold, the proof bounds the single record `I(R;T)` by the cone departure; the rest's
  readout is arbitrary. At the uncovered configurations that single-record bound fails (uniform
  medium: `I(R;T) = 1 > D_cone = 0`), so NC-C there depends on the subtraction of `H(T)` against
  the rest's information, and a proof for those configurations needs a different argument.
- `nc_c_balanced` is the monotonicity of departure under a balanced map (`relEnt_marg_le`,
  `cone_budget` of the readiness-budget record on `main`) applied to the pair (target, cone medium);
  `entropy_marg_ge` re-proves that monotonicity in entropy form. At covered configurations NC-C is
  therefore a data-processing bound on the exact light cone of the rule; the new content is the
  coverage classification and the uncovered configurations.

## 5. Plan items dropped by the narrowing

- The readiness-formation framing and its verdicts (P) and (P′), with the slice-readiness and
  linear-copy conditions that separate them.
- NC-H, `Red ≤ δ_loc(2|R|)`, as a verdict for either class, including step 3's paper bound
  `Red ≤ Σ` of the `2|R|` largest coordinate departures for M-prod and the decision rule's report of
  NC-H's status for M-prod.
- The report of slice-ready cases and of the least medium departure per site among violations.

The enumeration still prints its NC-H, readiness and copy counters (in the exceptional-only mode
`δ_loc` and the copy check are not computed, so the NC-H, ready and copy counts in
`hmt_enum_exc_*.out` are not measurements), and REV, KW and C2 still compute `δ_loc` and
readiness; they are measurements of the machinery, and no verdict is drawn from them.

## 6. Open items

- M-prod (and general laws) at the uncovered configurations: a proof, or the numerical check at
  `(8, 5)` and `L ≥ 10`.
- M-lin at `L ≥ 10`: the uncovered configurations are not enumerated.
- Coverage for general even `L`: the computation stops at `L = 16`; the pattern (adjacent pairs at
  gap + 1, `2(L − 6)` configurations for `L ≥ 8`) is not proved.
- `|T|` or `|R|` above 2, and the torus.

## 7. The hidden assumption most likely wrong

That the target is uniform and independent of the medium. Every kernel statement here is about the
law `u_T ⊗ ρ`; an embedded system to be observed is in general correlated with its surroundings,
and `μ_T` discards the medium's correlations through `T` except as hidden keys. With a correlated
target, `Red` is no longer measured against an independent `H(T)` and the bound is not covered by
these results.

With the target's law arbitrary and the hypotheses of `nc_c_balanced` otherwise unchanged, the same
step gives `I(R;T) ≤ D(T, Z) − D(T) = D_cone + I(T; Z)` (paper, not kernel-checked): the assumption
removes exactly the target–cone correlation term.

## 8. Recipe

From this directory, with `python3` (numpy for `hmt_prod.py`) and a C compiler as `cc`:

```
cd comp
python3 hmt_controls.py > hmt_controls.out
python3 hmt_cover.py > hmt_cover.out
python3 hmt_prod.py 8 3 > hmt_prod_8_3.out
for a in "2 3" "2 5" "4 3" "4 5" "6 3" "6 5" "8 3"; do python3 hmt_enum.py $a 4 > hmt_enum_${a// /_}.out; done
HMT_EXC=1 python3 hmt_enum.py 8 3 4 > hmt_enum_exc_8_3.out
HMT_EXC=1 python3 hmt_enum.py 8 5 4 > hmt_enum_exc_8_5.out
```

Expected: the outputs committed here; deterministic apart from floating-point digits in
`hmt_prod_8_3.out`. The `(8, 3)` full enumeration takes about 10 minutes on one core per worker.
The `maxexcess=-99` field of an enumeration total is the value when no violation occurs.

Lean, from `verification/lean-mathlib` with `LEAN_PATH` set to the built `OIBridge` and Mathlib
libraries:

```
lean ../programmes/oi-qm/reconstruction/hmt-1794-20261206/lean/HMTRecord.lean
```
