# COMPOSE-868: when the composite interface determines joint states and joint tests

Bounded plan, #868 quantum composition thread, stage 1, revision r2; designated thread writer on
`research/compose-lean-868-20261206`; read pin `main` at `4a2c1d9bbffd72e13936fa194c1f607e90854a0e`.
Status: accepted after independent review (REVISE, then CONFIRMED WITH NITS, nits applied).

Authority. The owner's decision (#914 comment 7453478218, `amaybaum`, 2026-12-06T07:09:40Z)
authorizes "#868 — Quantum composition" and requires preserving "the #868 physical construction
block". It adopts the coordinating session's qualification that "#868's physical construction block
is kept, and its thread is limited to conditional mathematical results, labelled as such." The
owner's thread description, written in the proposal that this approval adopted, is quoted verbatim
at #914 comment 7453648060 (`amaybaum`, 2026-12-06T07:24:09Z): "investigate the mathematical
structure of joint systems, joint-test validity and composition. Preserve the existing physical
construction block; distinguish conditional mathematical results from physically sourced
operations." The same comment quotes the owner on #868: "The proposed Lean investigation should
address the mathematical obligations without silently lifting that block."

***

## 1. The question

The weak composite interface of round COMP-1 (`OIBridge/CompositeInterface.lean`) states the
joint-system clauses that every #868 source assessment has had to assume: product data (product
states and a product-effect pairing), a convex joint body containing the product states, validity
of every product test on that body, normalization, and local tomography. None of these clauses is
physically sourced; the native pair update, preparer and executing observer-interface map remain
blocked (#868 planning block). The question here is purely mathematical:

> **Q.** Given the product data, for which factor bodies `ΩA`, `ΩB` do the interface clauses
> determine the joint body, and with it the set of valid joint tests, and for which do they leave
> it undetermined?

Equivalently: when does every locally tomographic body over given product data equal its minimal
body (convex hull of products), and when do distinct admissible bodies exist? No independence of
the carrier or of the product data is claimed.

Why it matters for #868: where the clauses do not determine the joint body, the choice of body,
and with it the validity of every non-product joint test, is additional structure that a physical
pair construction must supply. The plan does not supply it; it locates where it is needed.

## 2. What the corpus already contains (§A.19)

Searched at the read pin (`papers/`, `book/`, `verification/`, both Lean trees) for composition,
joint, tensor, pair, Bell, tomography, no-signalling, simplex, separable, entangl, minBody,
maxBody, Namioka, Aubrun and "minimal/maximal tensor".

| Source | Content | Relation to Q |
|---|---|---|
| `OIBridge/CompositeInterface.lean` (COMP-1) | `ProductData`, `PreComposite`, `Composite` (field `lt`), `LocallyTomographic`, `minBody`, `maxBody`; laws L1–L11 incl. `margA_mem`, `condA_mem`, `eff_condA`, `minBody_subset`, `subset_maxBody`, `isEffectOn_maxBody`; coordinate model `Model.modelData`, `Model.modelData_ext`, `minComposite`, `maxComposite`; instances `bitComposite` (the minimal composite on `simplex 2`), `ball3MinComposite`, `ball3MaxComposite`; padding control `paddedPre`, `no_composite_over_paddedPre` | Supplies the interface and the bounds `minBody ⊆ Ω ⊆ maxBody`. Neither equality for a classical factor nor strictness for the ball pair is proved: the only relation between the ball bodies is `ball3Min_subset_ball3Max`. |
| `OIBridge/CompositeDimension.lean` (DIM-1) | `W d`, `hom`, `prodState`, `prodEffVal`, `ehom`, `maxCone`, `jointStates`, `Entangling` | Ball-pair carrier and maximal cone used by the pair theorems. |
| `OIBridge/EqvK2Schema.lean` | `Q3` (PSD dictionary image), `dict_prodState`, `posSemidef_dict_of_pure`, `Q3_subset_of_pure`, `subset_Q3_of_pure_dual`, `Q3_selfDual` | Quantum pair cone and its duality. |
| `OIBridge/EqvK2MaxCone.lean` | `pairCone_eq_Q3_iff_block_maxCone`: for a convex cone `K` containing the products of `eball 3` and contained in `maxCone (eball 3)`, `K = Q3 ↔ BlockInvariant K`. `pairCone_eq_Q3_of_drive_maxCone`: under the same premises plus CNOT and rotation/cyclic invariance, `K = Q3`. `KTokenMaxCone.lean`: the k-token analogue | Dynamical selection among admissible cones; static determination is not addressed. |
| `OIBridge/CompositeSoundness.lean`, `CompositionalIndependence.lean`, `MonoidalCompletion.lean`, `ImplementationLocality.lean`; `Separability.lean`, `PartialTranspose.lean` | Ancilla/composite soundness and independence of compositional principles; separability ⟹ PPT, positive-not-CP transpose | Operation-level composition and quantum-side comparators; not the joint body over fixed factors. |
| `oi-qm-ext-1/composition-source-map.md` | Assumption map; screened-local CHSH ceiling (§5.1); PR box under no-signalling (§5.2) | Bell source context; its ceiling is a separate, Main-side result and is not re-derived here. |
| `oi-qm-ext-1/prepared-pair-source.md`, `pair-operation-source.md`, `preparation-loading.md` | Source gate stops at the pair update/preparer and executing interface map | The block this plan preserves. |
| `aop-kin-914-20261130/PLAN.md`, `REPORT.md` | KF-T target: quantum composite strictly between minimal and maximal; PK-ENT: reversible maps of a simplex keep products | Target statement and a different (dynamical) classical fact; no kernel proof of either strictness or classical uniqueness. |
| Main §§3.3–3.4 | Screened-local Bell ceiling; finite representation | Not used; nothing here is input to or output from Main. |

Literature (comparison only; no kernel claim rests on it). Namioka and Phelps, *Tensor products
of compact convex sets*, Pacific J. Math. 31 (1969) 469–480: minimal and maximal tensor products
coincide when one factor is a simplex. Aubrun, Lami, Palazuelos and Plávala, *Entangleability of
cones*, Geom. Funct. Anal. 31 (2021) 181–205 (arXiv:1911.09663, abstract checked 2026-12-06): for
finite-dimensional proper cones they coincide exactly when one cone is generated by a linearly
independent set. Primary texts are read in full before stage 2 closes.

The mathematics of T1 and T2 is classical (the Namioka–Phelps direction; the textbook Bell and
partial-transpose tables). No corpus result answers Q. The non-redundant content is confined to
the kernel and the interface: the classical direction on OI's interface, with an arbitrary carrier
and local tomography as an explicit field; a decomposition that needs no local tomography; and
exact witnesses separating `ball3MinComposite.Ω`, a `Q3` body and `ball3MaxComposite.Ω`, the
static complement of `pairCone_eq_Q3_iff_block_maxCone`.

## 3. Targets and first Lean propositions

All targets are conditional mathematics on the COMP-1 interface. No target asserts that any OI
construction realizes the interface.

*Simplex body.* `IsSimplexBody (Ω : Set (Fin d → ℝ)) : Prop := ∃ (n : ℕ) (v : Fin n → Fin d → ℝ),
AffineIndependent ℝ v ∧ Ω = convexHull ℝ (Set.range v)`. T1a–d are first proved for
`ΩB = simplex N`; T1e generalizes them to every `ΩB` with `IsSimplexBody ΩB`; T3 is stated with the
same predicate.

### T1 — classical factor: the interface determines the composite (sufficiency)

**T1a (first proposition; local-hidden-variable decomposition).** For a compact convex `ΩA` and
the simplex `simplex N` as second factor, every state of every pre-composite reproduces, on all
product tests, a mixture of products of states of `ΩA` with vertices of the simplex. No local
tomography is used. Exact signature:

```lean
import OIBridge.CompositeInterface

namespace OIBridge.Compose868
open Set KInfFoundations CompositeInterface

theorem exists_lhv_of_simplex {dA N : ℕ} {ΩA : Set (Fin dA → ℝ)}
    {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (hcA : IsCompact ΩA) (hconvA : Convex ℝ ΩA)
    (P : PreComposite ΩA (simplex N) V) {ω : V} (hω : ω ∈ P.Ω) :
    ∃ (p : Fin N → ℝ) (x : Fin N → Fin dA → ℝ),
      p ∈ simplex N ∧ (∀ k, x k ∈ ΩA) ∧
      ∀ (e : (Fin dA → ℝ) →ᵃ[ℝ] ℝ) (f : (Fin N → ℝ) →ᵃ[ℝ] ℝ),
        IsEffectOn ΩA e → IsEffectOn (simplex N) f →
        P.prodEff e f ω = ∑ k, p k * (e (x k) * f (Pi.single k 1))
```

Proof route (to be tried, not presumed): `p k := P.prodEff (unitEff dA) (coord k) ω`; an affine
functional vanishing on the factor body pairs to zero on `P.Ω` against every effect (it and its
negative are effects); hence `f` may be replaced by `∑ k, f (Pi.single k 1) • coord k` and the unit
by `∑ k, coord k`; `x k := P.condA (coord k) ω` where `p k ≠ 0` (`condA_mem`, `eff_condA`) and
`x k := P.margA ω` where `p k = 0` (`margA_mem`, L4), those terms vanishing by
`0 ≤ prodEff e δ ≤ prodEff 1 δ = 0`. No nonemptiness hypothesis is needed.

**T1b (uniqueness under local tomography).** Given the product data, every locally tomographic
body equals the minimal body of that data. Draft signature:

```lean
theorem body_eq_minBody_of_simplex {dA N : ℕ} {ΩA : Set (Fin dA → ℝ)}
    {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (hcA : IsCompact ΩA) (hconvA : Convex ℝ ΩA) (C : Composite ΩA (simplex N) V) :
    C.Ω = C.toProductData.minBody ΩA (simplex N)
```

Route: `lt` against `∑ k, p k • prodState (x k) (Pi.single k 1) ∈ minBody` (`Convex.sum_mem`);
`minBody_subset` for the reverse inclusion.

**T1c (coordinate model).** `(Model.modelData dA N).minBody ΩA (simplex N) =
(Model.modelData dA N).maxBody ΩA (simplex N)` for compact convex `ΩA`, via T1b on `maxComposite`.
Corollary: for this product data, every effect on the minimal body is an effect on every
composite body, so joint-test validity is fixed by the factors.

**T1d (CHSH corollary).** A two-outcome test on a factor is an effect `e` with complement
`unitEff − e`. The correlation of `e` and `f` at `ω` is
`P.prodEff (2 • e - unitEff dA) (2 • f - unitEff N) ω`. For effects `e i` on `ΩA` and `f j` on
`simplex N`, `i j : Fin 2`, the CHSH combination `E 0 0 + E 0 1 + E 1 0 - E 1 1` has absolute value
at most 2 at every `ω ∈ P.Ω`, from T1a and the pointwise bound. The simplex factor is a
mathematical case hypothesis; T1d is not a statement about screened-local completions of Main
§3.3, and no formal map between the two is claimed (bridge/no-go scope).

**T1e (simplex bodies).** T1a–d for every `ΩB` with `IsSimplexBody ΩB`, and their mirror images
for every `ΩA` with `IsSimplexBody ΩA` (by the symmetric proof or a factor-swap lemma for
pre-composites), either directly (the
barycentric coordinate functionals of an affinely independent family, extended to an affine basis
of the chart, replace `coord k`) or by a transport lemma along an affine equivalence of factor
charts; COMP-1 is chart-level, so the transfer is a lemma, not a remark.

### T2 — ball pair: the interface does not determine the composite (exact witnesses)

On `W 3` with `TransitiveBody.eball 3`, with the diagonal tables
`diagW s := fun μ ν => if μ = ν then s μ else 0` for `s : Fin 4 → ℝ`, `s 0 = 1`, `s j = ±1`:

- **T2a.** `diagW s ∈ jointStates (eball 3)`: product-test positivity reduces to
  `e₀ f₀ + ∑ sⱼ aⱼ bⱼ ≥ e₀ f₀ - |a||b| ≥ 0`, with `|a| ≤ e₀`, `|b| ≤ f₀` for effects on the ball.
- **T2b.** `diagW s ∉ convexHull ℝ (image2 prodState (eball 3) (eball 3))`: the linear functional
  `ω ↦ ω 0 0 - ∑ⱼ sⱼ ω j j` is `1 - ∑ sⱼ xⱼ yⱼ ≥ 0` on products (proved without square roots from
  `2 ∑ sⱼ xⱼ yⱼ ≤ |x|² + |y|² ≤ 2`) and equals `-2` on the witness.
- **T2b′ (interface form).** `diagW (fun _ => 1) ∈ ball3MaxComposite.Ω ∧
  diagW (fun _ => 1) ∉ ball3MinComposite.Ω`, hence `ball3MinComposite.Ω ⊂ ball3MaxComposite.Ω`.
  Proved directly on `Model.modelData 3 3`, or from T2a–b through the adapters
  `TransitiveBody.eball_three : eball 3 = ball3`, `Model.hom = CompositeDimension.hom` and
  `Model.coeff = ehom` (both expected definitional) and `pEff = prodEffVal` (by `Finset.sum_congr`
  and `ring`).
- **T2c (three admissible bodies).** The normalized body `ΩQ := {ω | ω ∈ Q3 ∧ ω 0 0 = 1}` over
  `Model.modelData 3 3` is a `Composite ball3 ball3 (Carrier 3 3)` (local tomography by (iv)), and
  `ball3MinComposite.Ω ⊂ ΩQ ⊂ ball3MaxComposite.Ω`. Sub-obligations:
  - (i) `∀ x ∈ eball 3, ∀ y ∈ eball 3, prodState x y ∈ Q3`, as a Kronecker product of the PSD
    matrices `tokMat (hom x)`. If Mathlib v4.33.0 has no Kronecker PSD lemma, fallback: pure
    products as rank-one `vecMulVec` (each Bloch vector of norm at most one is a two-point mixture
    of unit vectors), then `dict` of each pure product is `vecMulVec z (star z)` for a product vector
    `z` (via `dict_prodState`, `tokMat_hom_bloch`), which is PSD, and `Q3` is closed under
    nonnegative combinations (`dict_add`, `dict_smul`, `PosSemidef.add`, `PosSemidef.smul`); the
    same fallback serves the effect tables in (ii). Or a direct quadratic-form proof on
    `Fin 2 × Fin 2`.
  - (ii) `Q3 ⊆ maxCone (eball 3)`: the effect tables `ehom e ⊗ ehom f` lie in `Q3`, then
    `Q3_selfDual`; `prodEff_effect` on `ΩQ` follows from `ΩQ ⊆ maxBody` and `isEffectOn_maxBody`.
  - (iii) `ΩQ` is convex (from `dict_add`, `dict_smul` and closure of PSD under convex combinations).
  - (iv) local tomography of the `ΩQ` composite as in `minComposite`/`maxComposite`:
    `prodEff_eq_of_eff_eq` with `boundedAffine_of_isCompact ball3_isCompact`, then `modelData_ext`.

  Witnesses, with exact certificates (in `EqvK2Schema`'s dictionary convention,
  `diagW s ∈ Q3 ⟺ s₁s₂s₃ = -1`): `diagW (1,-1,-1,-1) ∈ Q3 \ minBody`, PSD as the rank-one form
  `vecMulVec v (star v)` with `v ∝ (0,1,-1,0)`, separated by `ω 0 0 + ω 1 1 + ω 2 2 + ω 3 3`
  (`1 + x·y ≥ 0` on products, `-2` on the witness); `diagW (fun _ => 1) ∈ maxBody \ Q3`, where
  `x = (0,1,-1,0)` in the order `00,01,10,11` gives `star x ⬝ᵥ (dict (diagW 1) *ᵥ x) = -1`.

T2 is the countercontrol for T1: the simplex hypothesis cannot be dropped. Read together with
`pairCone_eq_Q3_iff_block_maxCone`, it says that for the ball pair the static interface clauses
leave the joint body open, and the existing kernel selects `Q3` among admissible cones exactly by
block invariance (sufficiently, by gate invariance).

### T3 — general non-simplex factors (open; stretch)

Statement: for nonempty compact convex `ΩA`, `ΩB` with `¬ IsSimplexBody ΩA ∧ ¬ IsSimplexBody ΩB`,
`minBody ≠ maxBody` in the coordinate model. No spanning hypothesis is assumed: functionals
vanishing on a factor pair to zero on `maxBody`, as in T1a; if a proof needs spanning, it is
recorded as a hypothesis. This is the cone theorem of Aubrun–Lami–Palazuelos–Plávala transported to
OI's interface; it is **open in this thread**. The stage-2 attempt is limited to two Euclidean balls
`eball d`, `eball d'` with `d, d' ≥ 2` (T3a), generalizing T2a–b′. The full statement is attempted
only if T1–T2 and T3a close early; otherwise it is reported open, with the literature status stated
as external, not as an OI result.

The display "given the product data, the interface determines the composite iff one factor is a
simplex body" is permitted only when T1e (both factor positions) and T3 are both PROVED for the same `IsSimplexBody`
predicate. Until then each direction is reported alone, for the class it is proved on (§A.34).

### T4 — joint-test validity (optional; bookkeeping core)

For `C : Composite ΩA ΩB (Carrier dA dB)` with `C.toProductData = Model.modelData dA dB`, a joint
test is *robustly valid* when it is an effect on `C.Ω` for every such `C`. Robustly valid ⟺ effect on
`(Model.modelData dA dB).maxBody ΩA ΩB` (by `subset_maxBody` and `maxComposite`; one line each, so
recorded as bookkeeping, not a result). Over arbitrary product data on the same carrier the
equivalence fails as written and is not claimed. The characterization of effects on `maxBody` as
the closed cone generated by product effects (bipolar) is optional and is reported open if not
reached.

## 4. Hypotheses and their status

| Hypothesis | Where | Status |
|---|---|---|
| COMP-1 fields: product data, convex body with products, product-test validity, normalization | T1–T4 | Mathematical premises of the interface; physically **open** (not sourced: #868 block) |
| Local tomography (`lt`) | T1b–c, T1e, T2b′, T2c, T4 | Mathematical premise; physically **open**; T1a and T1d do not use it; the padding control shows it is independent |
| `ΩA` compact and convex | T1 | Mathematical; stated on the theorem |
| Second factor is `simplex N`, or `IsSimplexBody ΩB` | T1, T1e | Mathematical case hypothesis. Whether any OI wing's accessible body is a simplex is physically **open**; no identification with a configuration-level interface or a screened-local completion is asserted |
| Factor bodies are `eball 3` / `ball3` | T2 | Mathematical case hypothesis; the single-system body being the ball is **posited** elsewhere in the corpus, not here |
| Block or gate invariance | not used | Cited only to place T2 beside `pairCone_eq_Q3_iff_block_maxCone`; not assumed by any target |

No physical premise, pair update, preparer, source law or observer-interface map is introduced or
assumed, and no result here is presented as physically sourced. The plan lifts no block, keeps the
screened-local ceiling as stated where it is derived, edits no frozen record, changes no manuscript
and makes no GitHub write.

## 5. Outcome labels and decision rule (fixed in advance)

Labels per target: **PROVED** (kernel-checked, `#print axioms` showing only the standard axioms),
**COUNTEREXAMPLE** (kernel-checked refutation of the stated proposition), **OPEN** (neither, with
the precise remaining gap), **PLAN-DEFECT** (the statement is ill-posed as written; reformulated
with the change recorded and reviewed).

Rules:
1. T1a first. If PROVED, continue with T1b–e. If a counterexample appears, record it and identify
   the hypothesis it exploits; any reformulation carries the PLAN-DEFECT label and its own review
   before continuing.
2. T2a–b′ next; T2c after them. A failed membership or exclusion is reported as such; the witness
   is not replaced by a fitted one without recording the failure.
3. The thread verdict is generated from the labels: classical sufficiency is reported for
   `simplex N` only if T1b is PROVED, and for simplex bodies only if T1e is PROVED; non-uniqueness
   of the composite body for the ball pair only if T2b′ is PROVED; the general converse is OPEN
   unless T3 is PROVED.
4. Numerical evaluation is not evidence for any target. Only exact finite arithmetic in the kernel
   counts (`norm_num`, `decide`, explicit sums over `Fin`).

Controls. `bitComposite`: T1 holds for bit and bit. Padding:
`(paddedPre bitComposite.toPreComposite).Ω ≠ (paddedPre bitComposite.toPreComposite).toProductData.minBody (simplex 2) (simplex 2)`
(products sit at height 0 and `(ω, 1)` is in the body), so T1b's conclusion fails without `lt`
while T1a holds.
- CHSH countercontrol for T1d: on `diagW (fun _ => 1) ∈ ball3MaxComposite.Ω`, the effects
  `(1 + a·x)/2` with `a₀ = e₁`, `a₁ = e₂`, `b₀ = (3/5, 4/5, 0)`, `b₁ = (4/5, -3/5, 0)` give
  correlations `aᵢ·bⱼ` and `S = 14/5 > 2`, exact by `norm_num`; the singlet table gives the same
  value in `ΩQ` up to sign.
- The separating functionals of T2b and T2c are checked nonnegative on every product before use;
  T2 itself is the countercontrol to the simplex hypothesis.

## 6. Files and scope

New Lean modules, own directory only: `ClassicalComposition.lean` (T1, T4) and
`BallPairBodies.lean` (T2, T3a) under `verification/programmes/oi-qm/reconstruction/compose-868-20261206/`, importing `OIBridge.CompositeInterface`,
`OIBridge.CompositeDimension` and `OIBridge.EqvK2Schema`. Each is checked with `lake env lean`
against the shared environment; no build, update or clean there. Mathlib API needed is that already
used on `main` (`convexHull_min`, `Convex.sum_mem`, `AffineMap.decomp`, `Fin.sum_univ_four`,
`Matrix.PosSemidef` constructors and accessors, `Matrix.vecMulVec`), plus possibly a Kronecker PSD
lemma with the fallback of T2c (i). A result note follows stage 2. No change to `OIBridge`,
`verification/lean`, papers, book, frozen records (#1060's H-Bell record included) or any Issue
text. Any shared definition that turns out to be needed is requested from the coordinator with
exact text.

## 7. Stops

- The Lean environment is not ready: no Lean work; the plan waits.
- A target needs a physical premise, pair update, preparer or observer-interface map: stop and
  report; nothing is assumed. A target needs an `OIBridge` change: stop on it and request it.
- T3 beyond T3a, or T4's bipolar step, exceeds a bounded effort (about 1500 lines or two working
  sessions): stop with OPEN.
- Evidence conflicting with the planning record of #868, or an unexplained file in the work area
  (§A.26): halt and report. Resource limits of §A.40 apply throughout.

## 8. Goal link

Item served: #868 (tier High, provisional), feeding the OI–QM reconstruction (#914 KF-T row;
#1169). The work decides, for which classes of factor bodies, whether the interface clauses given
the product data fix the joint state space and valid joint tests, or whether additional structure,
such as a physically sourced pair dynamics, is required. It does not decide whether OI supplies it.

## 9. §A.42 item 8 trace

| Reference | Kind | Claim it attaches to | Classification |
|---|---|---|---|
| #914 comment 7453478218 | owner decision | authorization of this thread | provenance (quoted above with author and time) |
| #914 comment 7453648060 | owner record | the thread description quoted above | provenance (quoted above with author and time) |
| #868 body and comments | Issue | the block preserved; the question's context | provenance |
| #1060 frozen H-Bell record | Issue/record | none; not edited, not used | provenance |
| #1173 (merged as `dc0b333a`) | pull request | none; landed papers are read from `main` | provenance |
| `oi-qm-ext-1/*.md` on `main` | records | context of §2 only | support on `main` (context, not premises) |
| `OIBridge` modules named in §2 on `main` at the read pin | kernel | definitions and lemmas reused by T1–T4 | support on `main` |
| Namioka–Phelps 1969; Aubrun–Lami–Palazuelos–Plávala 2021 | external literature | comparison and status of T1 and T3 only | provenance; no kernel claim rests on them |

No content off `main` supports any target. If stage 2 lands evidence, the Lean modules and result
note land with it, and this trace is repeated before landing.
