# COMPOSE-868: result note, stage 2

Result note of the #868 quantum composition thread, stage 2 (Lean results for the plan's targets
T1–T4 and its controls). Branch `research/compose-lean-868-20261206`. The Lean modules this note
describes are those committed together with it, on top of `421518297931cc89bb6cace46bc4137431966d96`.
The plan is `PLAN.md` in this directory, as accepted at `d97dd5d6`. Accountable Issue: #868.

Authority. The owner's decision (#914 comment 7453478218, `amaybaum`, 2026-12-06T07:09:40Z)
authorizes "#868 — Quantum composition" and requires preserving "the #868 physical construction
block". It adopts the coordinating session's qualification that "#868's physical construction block
is kept, and its thread is limited to conditional mathematical results, labelled as such." The
owner's thread description is quoted verbatim at #914 comment 7453648060 (`amaybaum`,
2026-12-06T07:24:09Z): "investigate the mathematical structure of joint systems, joint-test validity
and composition. Preserve the existing physical construction block; distinguish conditional
mathematical results from physically sourced operations."

Review. An independent non-author result review of `42151829` returned ACCEPT WITH NITS. Its
wording nits are applied in the modules committed with this note, and its two optional lemmas are
added (`corr_eq_outcomes`, `robustlyValid_iff_minBody_of_simplexBody`). The review is posted on the
guiding pull request #1795 (comment 7454210878), with the confirmation review of the applied nits
(comment 7454211172); #868 comment 7454215833 links the pull request.

***

## 1. Labels

Labels are from the plan's fixed set (PROVED / COUNTEREXAMPLE / OPEN / PLAN-DEFECT).

| Target | Label |
|---|---|
| T1a, LHV decomposition for a simplex second factor, no local tomography | PROVED |
| T1b, body = minimal body under local tomography | PROVED |
| T1c, minimal body = maximal body in the coordinate model | PROVED |
| T1c corollary, joint-test validity fixed by the factors (simplex second factor, coordinate model) | PROVED |
| T1d, CHSH at most 2 | PROVED |
| T1e, T1a–d for `IsSimplexBody` as second factor | PROVED |
| T1e, T1a–d for `IsSimplexBody` as first factor | PROVED |
| T2a, diagonal tables are joint states of the ball pair | PROVED |
| T2b, diagonal sign tables are outside the convex hull of products | PROVED |
| T2b′, `ball3MinComposite.Ω ⊂ ball3MaxComposite.Ω` | PROVED |
| T2c, a third locally tomographic body strictly between | PROVED |
| T3a, two Euclidean balls, `d, d' ≥ 2`: minimal body ≠ maximal body | PROVED |
| T3, general non-simplex factors | OPEN |
| T4, robust joint-test validity ⟺ effect on the maximal body | PROVED (bookkeeping) |
| Padding control | PASS |
| CHSH countercontrol | PASS |

T3 is OPEN. The remaining gap is `minBody ≠ maxBody` in the coordinate model for every pair of
nonempty compact convex bodies neither of which satisfies `IsSimplexBody`; only the Euclidean-ball
case with `d, d' ≥ 2` (T3a) is proved. The full statement is the theorem of
Aubrun–Lami–Palazuelos–Plávala (GAFA 31 (2021) 181–205), an external result and not an OI result.

## 2. Theorem index

Files: `lean/ClassicalComposition.lean` (C) and `lean/BallPairBodies.lean` (B), namespace
`OIBridge.Compose868`.

| Target | Lean identifier | File |
|---|---|---|
| T1a | `exists_lhv_of_simplex` (barycentric form `exists_lhv_of_bary`) | C |
| T1b | `body_eq_minBody_of_simplex` (`body_eq_minBody_of_bary`) | C |
| T1c | `minBody_eq_maxBody_of_simplex` | C |
| T1c corollary | `robustlyValid_iff_minBody_of_simplexBody` | C |
| T1d | `chsh_le_two_of_simplex` (`chsh_le_two_of_bary`); correlation `corr`, `corr_eq_outcomes` | C |
| T1e, second factor | `exists_lhv_of_simplexBody`, `body_eq_minBody_of_simplexBody`, `minBody_eq_maxBody_of_simplexBody`, `chsh_le_two_of_simplexBody` | C |
| T1e, first factor | `exists_lhv_of_simplexBody_left`, `body_eq_minBody_of_simplexBody_left`, `minBody_eq_maxBody_of_simplexBody_left`, `chsh_le_two_of_simplexBody_left`; swap `preSwap`, `compSwap` | C |
| T2a | `diagM_mem_jointStates`, `diagM_mem_maxBody` | B |
| T2b | `diagM_not_mem_convexHull_products`, `diagM_not_mem_minBody` | B |
| T2b′ | `diagM_one_separates`, `ball3Min_ssubset_ball3Max` | B |
| T2c (i) | `prodState_mem_Q3` | B |
| T2c (ii) | `Q3_subset_maxCone` | B |
| T2c (iii) | `convex_ΩQ` | B |
| T2c (iv) and the composite | `quantumComposite` (its field `lt` is (iv)) | B |
| T2c witnesses and chain | `singlet_mem_Q3`, `diagM_one_not_mem_Q3`, `three_bodies` | B |
| T3a | `eball_minBody_ne_maxBody` | B |
| T4 | `robustlyValid_iff` | C |
| Padding control | `padded_body_ne_minBody` | C |
| CHSH countercontrol | `chsh_countercontrol` | B |

T1e for the second factor takes `IsSimplexBody ΩB` in T1b–d. T1a takes an explicit affinely
independent `v` with `ΩB = convexHull ℝ (range v)`, because its conclusion names the points `v k`.
The first-factor versions require the other factor to be compact and convex, as the second-factor
versions do.

## 3. Axiom output

`#print axioms` output of the two modules, with Lean's line wrapping joined; no line reports
`sorryAx`:

```
== ClassicalComposition
'OIBridge.Compose868.robustlyValid_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.robustlyValid_iff_minBody_of_simplexBody' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.corr_eq_outcomes' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.exists_lhv_of_simplex' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.body_eq_minBody_of_simplex' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.minBody_eq_maxBody_of_simplex' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.chsh_le_two_of_simplex' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.exists_lhv_of_simplexBody' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.body_eq_minBody_of_simplexBody' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.minBody_eq_maxBody_of_simplexBody' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.chsh_le_two_of_simplexBody' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.exists_lhv_of_simplexBody_left' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.body_eq_minBody_of_simplexBody_left' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.minBody_eq_maxBody_of_simplexBody_left' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.chsh_le_two_of_simplexBody_left' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.padded_body_ne_minBody' depends on axioms: [propext, Classical.choice, Quot.sound]
== BallPairBodies
'OIBridge.Compose868.eball_minBody_ne_maxBody' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.chsh_countercontrol' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.prodState_mem_Q3' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.Q3_subset_maxCone' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.convex_ΩQ' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.singlet_mem_Q3' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.diagM_one_not_mem_Q3' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.three_bodies' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.diagM_mem_jointStates' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.diagM_not_mem_convexHull_products' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.diagM_mem_maxBody' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.diagM_not_mem_minBody' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.diagM_one_separates' depends on axioms: [propext, Classical.choice, Quot.sound]
'OIBridge.Compose868.ball3Min_ssubset_ball3Max' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## 4. Recipe

The two modules are not part of the `verification/lean-mathlib` package, so continuous integration
does not check them. They are checked from `main`, once this record is on it, with the commands
below. Run from the repository root; the second command runs in the same shell, after the first.

```
cd verification/lean-mathlib && lake exe cache get && lake build OIBridge.CompositeInterface OIBridge.CompositeDimension OIBridge.EqvK2Converse && lake env lean ../programmes/oi-qm/reconstruction/compose-868-20261206/lean/ClassicalComposition.lean
lake env lean ../programmes/oi-qm/reconstruction/compose-868-20261206/lean/BallPairBodies.lean
```

Expected output: no errors, and exactly the axiom lines of §3 (up to Lean's line wrapping). The
results above were obtained with toolchain v4.33.0 against `OIBridge` at `main`
`4a2c1d9bbffd72e13936fa194c1f607e90854a0e`.

The `corr = corrM` check. `corrM e f ω` (B) is definitionally `corr P e f ω` (C) for
`P = ball3MaxComposite.toPreComposite` and for `P = quantumComposite.toPreComposite` (checked by
`rfl` in a single file concatenating both modules). To rerun it, write one file with the import
lines of both modules followed by the remaining text of `ClassicalComposition.lean`, then of
`BallPairBodies.lean`, then:

```lean
namespace OIBridge
namespace Compose868
open CompositeInterface CompositeInterface.Model
example (e f : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) (ω : Carrier 3 3) :
    corr ball3MaxComposite.toPreComposite e f ω = corrM e f ω := rfl
example (e f : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) (ω : Carrier 3 3) :
    corr quantumComposite.toPreComposite e f ω = corrM e f ω := rfl
end Compose868
end OIBridge
```

and check it with `lake env lean` from `verification/lean-mathlib`. Expected output: no errors.
The CHSH countercontrol is therefore a value of the same correlation that T1d bounds: `14/5` at
`diagM (fun _ => 1) ∈ ball3MaxComposite.Ω` and `-14/5` at the singlet table in
`quantumComposite.Ω`, for tests proved to be effects on `ball3`. Since `|corr| ≤ 1` alone permits
CHSH values up to `4`, the simplex hypothesis of T1d is load-bearing.

## 5. Deviations from the plan

All are non-substantive.

- Parametrization. `diagM (s : Fin 3 → ℝ) := if μ = ν then hom s μ else 0` replaces
  `diagW (s : Fin 4 → ℝ)` with `s 0 = 1`; they are the same tables. T2a is proved for `s j ^ 2 ≤ 1`,
  which is stronger than the plan's `s j = ±1`.
- T2c certificates. `singlet_mem_Q3` is proved by a direct quadratic form rather than
  `vecMulVec`. `diagM 1 ∉ Q3` is proved by pairing with the singlet (`Q3_subset_dualW`, value `-2`)
  rather than by the vector `x = (0, 1, -1, 0)`. Both are exact certificates.
- T2c (i). The step uses `Matrix.PosSemidef.kronecker`, so the plan's fallback was not needed.
- Imports. The modules import `OIBridge.EqvK2Converse` and `Mathlib.Analysis.Matrix.Order` in
  place of `OIBridge.EqvK2Schema` (plan §6), and use `MonoidalCompletion.tensorOf`.
- Proof route. T1a–d are proved once for a factor carrying barycentric data (`Bary`) and derived
  for the simplex and for `IsSimplexBody` factors; the simplex theorems keep the plan's names and
  signatures. The first-factor versions go through the factor swap `preSwap`. For `n = 0` an
  `IsSimplexBody` is empty and the T1 statements hold vacuously.

## 6. Classification (§A.31)

No result is NEW.

| Result | Classification | Basis |
|---|---|---|
| T1a (LHV form without local tomography on any pre-composite) | ELABORATING | Known mathematics; the decomposition holds on product tests without `lt`, and the padding control shows that this separation is sharp on the interface. |
| T1b, T1c, T1d (`simplex N`) | CONFIRMING | Namioka–Phelps direction and the classical CHSH bound. |
| T1e (both factor positions) | CONFIRMING | The same, for simplex bodies. |
| T2a | CONFIRMING | Generalizes `phiW_mem_jointStates`. |
| T2b, T2b′ | ELABORATING | First explicit kernel separation, and `ball3MinComposite.Ω ⊂ ball3MaxComposite.Ω` on the interface. |
| T2c (`quantumComposite`, `three_bodies`) | ELABORATING | Kernel-checks the "strictly between minimal and maximal" target for the qubit pair. |
| T3a | ELABORATING | Known externally; first corpus statement. |
| T4 | CONFIRMING | Bookkeeping. |
| Padding control, CHSH countercontrol | controls, PASS | Not classified as findings. |

Corpus comparators (`main` at the read pin):

- DIM-1 `phiW_mem_jointStates`: its `phiW` is the diagonal table with spatial signs `(1, -1, 1)`,
  one instance of T2a.
- DIM-1 `entangling_cnot` and `phiW_not_product`: `phiW` is an extreme joint state and not a
  product, which implies that it lies outside the minimal body; that exclusion is not stated there.
- COMP-1 `ball3Min_subset_ball3Max`: the inclusion only.
- The `aop-kin-914` plan, row KF-T: states the "strictly between minimal and maximal" target, without
  a kernel proof.
- `EqvK2MaxCone.pairCone_eq_Q3_iff_block_maxCone`: dynamical selection among admissible cones; T2c
  supplies the static fact that several exist.

Literature, for comparison only: Namioka–Phelps 1969 and Barnum–Wilce for T1 and T1e (a simplex
factor gives equal minimal and maximal bodies); Aubrun–Lami–Palazuelos–Plávala 2021 for T3, with the
Euclidean-ball (Lorentz-cone) case classical and earlier; separable ⊂ quantum ⊂ maximal for two
qubits (T2c) is textbook.

`ball3` (`eball 3`) is the Bloch ball of the complex qubit. The state space of a rebit is the disk
`eball 2`. T3a at `d = d' = 2` concerns the disk pair in the locally tomographic coordinate model
`modelData 2 2`. It is not real two-rebit quantum theory, whose composite is not locally
tomographic, has carrier dimension 10 rather than 9, and is not a `Composite` over `modelData 2 2`.

## 7. Physical scope

- All results are conditional mathematics on the COMP-1 interface.
- The interface fields, local tomography included, are mathematical premises that are physically
  open (not sourced).
- The #868 physical construction block stands.
- No premise, pair update, preparer or observer-interface map is adopted or assumed.
- The simplex and ball factors are mathematical case hypotheses. Nothing identifies the body of an
  OI wing as a simplex or a ball.
- `corr` is the module's own definition of a correlation; the interface defines none, and no
  relation to the correlations of an OI construction is asserted.
- "The simplex factor is a mathematical case hypothesis; T1d is not a statement about screened-local
  completions of Main §3.3, and no formal map between the two is claimed."

## 8. Equivalence display (§A.34)

"Given the product data, the interface determines the composite iff one factor is a simplex body"
is not displayed. Only sufficiency is proved (T1e, both factor positions). The converse is OPEN
(T3), and is proved only for Euclidean balls of dimension at least two (T3a). The biconditionals
that are displayed, `robustlyValid_iff` and `robustlyValid_iff_minBody_of_simplexBody`, are each
proved in both directions within one theorem.

## 9. Verification status and remediation

- Evidence layer: kernel-checked (Lean 4, Mathlib), standard axioms only (§3).
- Review: one independent non-author result review (ACCEPT WITH NITS), posted on the guiding pull
  request #1795 (comment 7454210878), and its confirmation review (comment 7454211172).
- No manuscript, `OIBridge`, census (§A.35) or frozen-record change; the frozen H-Bell record
  (#1060) is not edited or used.
- Continuous integration does not check the modules (§4); the recipe re-establishes them from
  `main`.
- Remaining gap: T3, the general non-simplex converse. Current evidence: T3a only. Missing: a
  kernel proof for all pairs of non-simplex compact convex bodies, or a scoped narrowing. Accountable
  Issue: #868. No work on it is authorized by this note.

## 10. Goal link (§A.47)

Item served: #868 (tier High, provisional), feeding the OI–QM reconstruction (#914 KF-T row; #1169),
unchanged from plan §8. What the work decided: given the product data, for a simplex factor in
either position the interface clauses fix the joint body (the minimal body) and with it joint-test
validity; over the coordinate model's product data, for every pair of Euclidean balls of dimension at least
two they do not, and for the qubit ball pair three distinct locally tomographic bodies exist. Additional structure is therefore needed
to fix the joint body of such a pair. Whether OI supplies it is not decided.

## 11. §A.42 item 8 trace

| Reference | Kind | Claim it attaches to | Classification |
|---|---|---|---|
| #914 comment 7453478218 | owner decision | authorization of this thread | provenance (quoted above with author and time) |
| #914 comment 7453648060 | owner record | the thread description | provenance (quoted above with author and time) |
| #868 body and comments | Issue | the block preserved; accountable Issue | provenance |
| #1060 frozen H-Bell record | Issue/record | none; not edited, not used | provenance |
| result review of `42151829` and its confirmation review | review | review status (§9) | provenance; posted on the guiding pull request #1795 (comments 7454210878 and 7454211172) |
| `421518297931cc89bb6cace46bc4137431966d96` | commit on this branch | the reviewed state; an ancestor of the commit carrying this note | support lands with this note |
| `PLAN.md` at `d97dd5d6` | record in this directory | targets and labels | support, lands with this note |
| `OIBridge` modules on `main` at the read pin | kernel | definitions and lemmas reused by T1–T4 | support on `main` |
| Namioka–Phelps 1969; Barnum–Wilce; Aubrun–Lami–Palazuelos–Plávala 2021 | external literature | comparison and the status of T3 | provenance; no kernel claim rests on them |

This trace is repeated before landing.
