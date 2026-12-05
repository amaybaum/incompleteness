# O-KT under #914: K∞-Trans as a dimension seam (T-DRIVE3), brief plan (rev 1)

**Standing.** Paper-only bounded unit for the first ready Supporting item, started under owner decision THREADS (#914 comment 7270338427). Writer: Claude. An independent plan review at this plan's exact commit precedes the argument, and a separate independent review covers the result. No Lean, computation, manuscript or registry change. Drafting base: `main` at `f076f4c2`.

**Goal link (§A.47).** Item served: F2(b) Sufficiency, through the K∞ seams (O-KT, row 6). What the unit decides: whether K∞-Trans is a separate premise, or is fixed by K∞-Drive together with the carrier dimension, and whether that exchange is circular with K1's premises.

**Step 0, the statement.** T-DRIVE3's source statement is held only in the off-repo plan PL-KINF (ASSESSMENT R-c); the writer quotes it if the owner supplies it. Otherwise the statements below are the unit's own, with no claim that they equal PL-KINF's.

**Objects (kernel, `main` at `f076f4c2`, `verification/lean-mathlib/OIBridge/`).**
- `ElementaryDrivability Ω` (`KInfFoundations.lean:264`), "Drive"; `IsBoundaryState` (`:130`).
- `words S := Subgroup.closure S` (`OrbitNormalization.lean:53`); for `D : ElementaryDrivability Ω`, `G_D := words (range D.flow ∪ {D.J})`, with `preservesBody_driveWords` (`:107`).
- `BoundaryTransitive Ω G` (`OrbitGeneration.lean:79`, the kernel's K∞-R), "Trans".
- `TransitiveBody` (`isBoundaryState_of_frontier`, `not_boundaryTransitive_of_nonextreme_boundary` `:301`, `eq_qBall_of_boundaryTransitive` `:457`, `exists_affine_image_eq_eball` `:602`), `InvariantInnerProduct` (compact `Ω`, nonempty interior, `g '' Ω = Ω` ⇒ `g ∈ O(Q)` about the centroid; flow members qualify via `flow (−t)`, `J` via `J_preserves`, `J_symm_preserves`), `K1Bridge`.

**Class.** Throughout, `𝒦_d` is the set of compact convex `Ω ⊆ Fin d → ℝ` with nonempty interior. Every statement and every outcome is relative to `𝒦_d`; without compactness D1 fails (control C4).

**Statements (each direction separate, §A.34).**
- **D1** (∀). `∀ d ≤ 2, ∀ Ω ∈ 𝒦_d, IsEmpty (ElementaryDrivability Ω)`. Proof obligation for `d = 2`: the flow's image is all of `SO(Q)`, so `Ω` is a `Q`-disk, so every automorphism lies in `O(Q)` and normalizes `SO(Q)`, contradicting `J_off_axis`.
- **D2** (∀). `∀ Ω ∈ 𝒦_3, ∀ D, BoundaryTransitive Ω G_D`, hence `Ω` is a `Q`-ball. Order: rotation circle about `ℓ`; `Jℓ ∉ {±ℓ}`; the two circles' generated subgroup is transitive on each `Q`-sphere; `Ω` is a `Q`-ball from that invariance (not from `eq_qBall_of_boundaryTransitive`); then Trans.
- **D3** (∀∃, premise set: Drive alone). `∀ d ≥ 4, ∃ Ω ∈ 𝒦_d, ∃ D, ¬ BoundaryTransitive Ω G_D`. Witness: `Ω_4 = {(p, q) ∈ ℝ² × ℝ² : |p| + |q| ≤ 1}`, flow the rotation of `p`, `t₀ = π`, `J(p, q) = (q, p)`; for `d > 4`, the lifting lemma `Ω_d = Ω_4 × [−1, 1]^{d−4}`, with flow and `J` acting on the first four coordinates. Non-transitivity: the frontier point `x* = (p, q, 0)` with `|p| = |q| = ½` is non-extreme, then `not_boundaryTransitive_of_nonextreme_boundary` with `preservesBody_driveWords`. Proof obligation, not a control: every Drive field of the witness, `J_off_axis` included (`t = π/2`, `x = e₃`), and the lift. `ball3 × [−1, 1]^{d−3}` with `ball3Drive` is an equally valid witness; D3 under Drive alone is near-trivial, and both witnesses have non-extreme boundary states, so both violate `RelStrictConvex` (`relStrictConvex_of_kInf1`). D3 therefore does not show Trans separate within the K∞ package.
- **D3′** (∀∃, premise set: Drive ∧ `RelStrictConvex`). As D3 with `Ω ∈ 𝒦_d` strictly convex. Candidate, to be checked: `{|p|⁴ + |q|⁴ + |w|⁴ ≤ 1}`, `w ∈ ℝ^{d−4}`, same drive; non-transitivity from the invariant unordered pair `{|p|, |q|}` and `|w|`. Not relative to `KInf1`'s other content (`SingletonFaces`, effects).
- **D4** (∀). Every polytope `Ω ∈ 𝒦_d` (`d ≥ 1`) has `IsEmpty (ElementaryDrivability Ω)`. Kernel core: B5 `isEmpty_drivability_of_finite_orbits` (`OrbitNormalization.lean:124`). New step, the only credited content: a polytope with nonempty interior has a finite affine automorphism group, so every orbit is finite. New paper checks: the square and the octahedron.
- **D5** (circularity audit). Map D2 into K1: for `Ω ∈ 𝒦_d` with Drive and Trans, `exists_affine_image_eq_eball` carries `Ω` onto `eball d`, and `hypotheses_tr` carries `PreservesBody`, `SharpSeed`, Trans and `SeedOrbitAvailable` with `G_D` conjugated. Then `dim_of_nativeGateOf` (`K1Bridge.lean:128`), which takes Trans (`hK`) with Seed, V4, `IsNot` and the native gate, gives `d ∈ {1, 3}`, and D1 removes `d = 1`. Whether the drive's `N` supplies K1's `IsNot` is checked, not assumed. Question: is there a route to `d = 3` free of Trans? **Search scope (§A.19)**: all of `verification/lean-mathlib/OIBridge/` and `verification/lean/` at `f076f4c2` (every theorem concluding `d = 3` or `d = 1 ∨ d = 3`), the dimension derivations in `papers/Main.md` and the companion papers, and #914 matrix rows 4–7. **Scale**: CIRCULAR (every route found in scope uses Trans or a premise fixed only through `d = 3`); ROUTE (a named Trans-free route, with its premises and status); GAP (scope not exhausted, or a found route's dependence undecided). CIRCULAR is a claim about that scope only.
- **D6** (∀, the converse). `∀ d ≥ 4, ∀ Ω ∈ 𝒦_d, ∀ D, ¬ BoundaryTransitive Ω G_D`; with D1–D2 this is Drive ∧ Trans ⇒ `d = 3`.

**Verdict semantics.** A ∀ statement is VERIFIED by a complete paper proof and REFUTED by one instance meeting every hypothesis. A ∀∃ statement (D3, D3′) is VERIFIED by a witness for every `d ≥ 4` (an explicit family, or one witness and a proved lift) and REFUTED by a proof that some `d ≥ 4` has every drive transitive. Anything else is GAP, naming the step.

**Controls** (green = reproduced as stated; kernel citations are reproductions, the rest new paper checks).
- C1 `boundaryTransitive_ball3Drive` (`OrbitNormalization.lean:667`): D2's conclusion on `ball3`.
- C2 `not_boundaryTransitive_flow` (`OrbitGeneration.lean:620`): the flow alone is non-transitive, so `J` is load-bearing.
- C3 `not_drivable_singleton`, `not_drivable_Icc` (`KInfFoundations.lean:564, 529`): D1 at `d = 0, 1` agrees with the kernel.
- C4 (new) `Ω = ℝ²`, rotation flow, `t₀ = π`, `J = diag(2, 1)` meets every Drive field; D1's proof names the step using compactness.
- C5 (new) `J(x, y, z) = (x, y, −z)` on `ball3` fails `J_off_axis`; D2's proof names the step using it.

**Decision rule** (first matching line; the outcome always records all seven verdicts).
1. **VOID** if any of C1–C5 is not green, or D4 is not VERIFIED (D4 is the unit's internal control).
2. **NO-SEAM** if D2 is REFUTED: some drivable `Ω ∈ 𝒦_3` is not transitive under `G_D`.
3. **TRANS-FROM-DRIVE** if D3 is REFUTED: in some `d ≥ 4`, Drive implies Trans on `𝒦_d`; Trans is not a separate premise there.
4. **LOW-DIM-DRIVE** if D1 is REFUTED: the instance in `d ≤ 2` is reported; no dimension floor.
5. **GAP** if any of D1, D2, D3 is GAP.
6. **SEAM** otherwise, stated as: on `𝒦_d`, given Drive, `d ≥ 3` (D1); `d = 3` ⇒ Trans and a `Q`-ball (D2); for each `d ≥ 4` some drivable body is not transitive under `G_D` (D3), by a witness violating `RelStrictConvex`. Suffixed by D5 as **-CIRCULAR**, **-ROUTE** or **-D5-GAP**, and qualified by D6 and D3′:
   - D6 VERIFIED: "Trans is equivalent, given Drive, on `𝒦_d`, to `d = 3`"; REFUTED: "Drive ∧ Trans does not fix `d = 3`" (instance reported); GAP: "the converse is open". "Equivalent" appears only under D6 VERIFIED.
   - D3′ VERIFIED: "also separate given `RelStrictConvex`"; REFUTED: "given `RelStrictConvex`, Drive implies Trans in some `d ≥ 4`"; GAP: "open within `RelStrictConvex`".

**Establishes / does not.** At most the outcome above, at paper level, for the kernel's predicates on `𝒦_d`. It sources nothing physically (Drive stays unsourced, O-DRV), and does not touch Kₙ, K2 or the geometric branch. A kernel formalization is a separate, separately authorized unit.

**Report also flags** that #914 matrix row 6 cites `not_boundaryTransitive_flow` as the witness for "Drive ⇏ Trans", but that theorem is flow-level (`range rot3`), not drive-level (`G_D`); a verified D3 would be the first drive-level witness. Correcting the row is planning maintenance outside this unit.

**Stop.** One report, at the first of: all seven statements scored and the rule applied; a control not green (VOID); or a need for a premise outside the objects above.
