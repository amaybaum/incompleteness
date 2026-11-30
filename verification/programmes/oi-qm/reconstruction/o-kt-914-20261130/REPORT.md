# O-KT under #914: K∞-Trans as a dimension seam — result report

**Unit.** Paper-only, executed under the plan accepted at exact commit `c0c58e9518b9b4865032493a0a29be981b6f7cbc` (re-review ACCEPT-WITH-NITS). The decision rule was applied as committed; nit N1 was not applied. Writer: Claude. Kernel read at `main` `f076f4c2`, `verification/lean-mathlib/OIBridge/`. No Lean was built and nothing was computed beyond hand-checkable algebra. The result is unreviewed until the independent result review.

**Goal link (§A.47).** As in the plan: F2(b) Sufficiency, through the K∞ seams (O-KT, row 6).

**Conventions.** `𝒦_d`, `G_D := words (range D.flow ∪ {D.J})` and "Trans" (= `BoundaryTransitive Ω G_D`) are as in the plan. In `ℝ⁴ = ℝ² × ℝ²`, coordinates are ordered `(p₁, p₂, q₁, q₂)`, which are Lean indices `0, 1, 2, 3`. So `e₃ = (0, 0, 1, 0)` is Lean index `2` (N4). Support layers are marked as follows:
- **[K]** kernel-proved at `f076f4c2`; the modules cited contain no `sorry`;
- **[P]** proved on paper here;
- **[O]** open.

## 0. Common lemma (L0): normal form of a drive

Let `Ω ∈ 𝒦_d` and `D : ElementaryDrivability Ω`.

- **(a) Automorphisms [P from K].** Each `flow t` satisfies `flow t '' Ω = Ω`. It maps `Ω` into `Ω` (`flow_preserves`), and `flow (−t)` is its inverse (`flow_add`, `flow_zero`) and also maps `Ω` into `Ω`. Likewise `J '' Ω = Ω` (`J_preserves`, `J_symm_preserves`).
- **(b) Orthogonal frame [K].** By `invariant_inner_product` (`InvariantInnerProduct.lean:336`), every `g` with `g '' Ω = Ω` fixes `c = centroid Ω` and preserves the positive-definite form given by `invMatrix Ω`.
  - Conjugate everything by `x ↦ T(x − c)`, where `TᵀT = invMatrix Ω`. Every field of `ElementaryDrivability`, `IsBoundaryState` and `BoundaryTransitive` is invariant under conjugation by an affine bijection: each is stated with affine combinations, membership and composition only.
  - From now on, `c = 0` and the form is Euclidean. Every element of `Aut(Ω)` is then a linear map in `O(d)`.
- **(c) One-parameter subgroup [P].** `t ↦ flow t` is a continuous homomorphism `ℝ → O(d)`, with continuous linear part `flow t v − flow t 0`.
  - Its image is connected, so it lies in `SO(d)`.
  - By the closed-subgroup theorem (von Neumann–Cartan), `flow t = exp(tA)` for some `A ∈ 𝔰𝔬(d)`.
  - `N_moves` gives `flow t₀ ≠ id` on `Ω`, so `A ≠ 0`.
- **(d) Interior points are not boundary states [P].** If `x ∈ int Ω`, then for every `y ∈ Ω`, `x + ε(x − y) ∈ Ω` for small `ε`. If `Ω = B_R`, its boundary states are exactly the sphere `S_R`: take `y = 0`.

## 1. The statements

### D1 (∀): `∀ d ≤ 2, ∀ Ω ∈ 𝒦_d, IsEmpty (ElementaryDrivability Ω)`

**VERIFIED [P, from K].**

- **`d = 0`.** `Ω` is a singleton. `not_drivable_singleton` applies **[K]**.
- **`d = 1`.** By L0(b), `Aut(Ω) ⊆ O(1) = {±1}`, so every orbit has at most two points. The sets in B5's hypothesis are orbits of maps `g` with `g(Ω) ⊆ Ω` and `g⁻¹(Ω) ⊆ Ω`, that is, `g '' Ω = Ω`. So B5 `isEmpty_drivability_of_finite_orbits` (`OrbitNormalization.lean:124`) gives the claim. C3 gives the same result independently.
- **`d = 2`.** By L0(c), `flow t = R(ωt)` with `ω ≠ 0`. A continuous nontrivial homomorphism `ℝ → SO(2)` is onto, so the flow's image is all of `SO(2)`.
  - By L0(b), `J ∈ O(2)`, and `J R(θ) J⁻¹ = R(det J · θ)`.
  - So for every `t` there is an `s` with `J ∘ flow t ∘ J⁻¹ = flow s` on all of `V`, which is the negation of `J_off_axis`. Contradiction.
  - The disk shape of `Ω` is not needed.
- **Where compactness enters.** Only through L0(b). C4 shows that this step is load-bearing.

### D2 (∀): `∀ Ω ∈ 𝒦_3, ∀ D, BoundaryTransitive Ω G_D`, and `Ω` is a `Q`-ball

**VERIFIED [P, from K].** The steps are ordered so that the ball is not obtained from `eq_qBall_of_boundaryTransitive`.

1. **The flow.** By L0(c), a nonzero `A ∈ 𝔰𝔬(3)` is `ω[u]_×` for a unit `u`. So `flow t = R_ℓ(ωt)` is a rotation about `ℓ = ℝu`, and its image is the whole circle `SO(2)_ℓ`.
2. **`J` moves the axis.** By L0(b), `J ∈ O(3)` and `J R_ℓ(θ) J⁻¹ = R_{Jℓ}(±θ)`.
   - If `Jℓ = ℓ`, this is a member of the flow, and `J_off_axis` fails.
   - So `m := Jℓ ≠ ℓ`, and `R_m(θ) ∈ G_D` for every `θ`.
   - Let `α ∈ (0, π/2]` be the angle between `ℓ` and `m`, with unit vectors `u ∈ ℓ` and `v ∈ m` at angle `α`.
3. **Transitivity on each sphere `S_r`, `r > 0`.**
   - *Reach on a circle.* On the circle `{y ∈ S_r : ∠(y, v) = β}`, the spherical cosine law gives `cos ∠(y, u) = cos α cos β + sin α sin β cos φ`. So `∠(y, u)` takes every value in `[|α − β|, min(α + β, 2π − α − β)]`; the circle is connected.
   - *Reducing the angle.* Take `x ∈ S_r` with `γ = ∠(x, u)`.
     - If `γ > 2α`: rotate about `ℓ`, keeping `γ`, to the point with `∠(·, v) = γ − α`, which is the minimum on its circle. Then rotate about `m` to the point with `∠(·, u) = γ − 2α`.
     - If `γ ≤ 2α`: `α` lies in the range `[|γ − α|, min(γ + α, 2π − γ − α)]`, using `γ ≤ π ≤ 2π − 2α`. So rotate about `ℓ` to `∠(·, v) = α`, then rotate about `m` to `∠(·, u) = 0`, that is, to `ru`.
   - *Conclusion.* After at most `⌈π/2α⌉ + 1` double steps, `x` is carried to `ru` by a finite word. `G_D` is a subgroup (`words` is `Subgroup.closure`), so any two points of `S_r` are related.
4. **Ball.** By `preservesBody_driveWords` **[K]**, `Ω` is `G_D`-invariant, so it is a union of spheres `S_r`.
   - Let `R = max_Ω |x| > 0`; the maximum exists by compactness and is positive by the interior.
   - Then `S_R ⊆ Ω`, so `B_R = conv S_R ⊆ Ω ⊆ B_R`, and `Ω = B_R`. In the original coordinates this is the `Q`-ball about the centroid.
5. **Trans.** By L0(d), the boundary states are `S_R`, and step 3 makes `G_D` transitive on them.

**Pressure test (§A.31; the result favours the framework).**
- Continuity of the linear part comes from joint continuity.
- `SO(3)` rather than `O(3)` comes from connectedness.
- That every angle `θ` is reached comes from `ω ≠ 0` (`N_moves`).
- `J` is linear in the frame because it fixes the centroid.
- Exact reach, not density, holds because each step uses an exact rotation angle.
- The hypotheses actually used are `N_moves` and `J_off_axis`. C2 and C5 confirm that dropping `J`, or choosing an axis-fixing `J`, breaks steps 2–3.

### D3 (∀∃, Drive alone): `∀ d ≥ 4, ∃ Ω ∈ 𝒦_d, ∃ D, ¬ BoundaryTransitive Ω G_D`

**VERIFIED [P, with K].**

**The witness in `d = 4`.** `Ω₄ = {|p| + |q| ≤ 1}`: closed and bounded, convex because `|p| + |q|` is a norm, and `0 ∈ int Ω₄`.
- `flow t = R(t) ⊕ id`. It is linear and continuous in `(t, x)`. `flow_zero` and `flow_add` hold, and the flow preserves `|p|`.
- `t₀ = π` gives `p ↦ −p`, which is involutive and moves `e₁ ∈ Ω₄`.
- `J(p, q) = (q, p)`, with `J = J⁻¹`, preserving `Ω₄`.
- `J_off_axis` holds at `t = π/2` with `x = e₃` for every `s`: `J flow(π/2) J⁻¹ e₃ = J flow(π/2) e₁ = J e₂ = e₄`, while `flow s e₃ = e₃`.

**Non-transitivity.** Take `x* = (½, 0, ½, 0)`.
- It is a boundary state, with `y = 0`: `(1 + ε) x*` has `|p| + |q| = 1 + ε`.
- It is not extreme: it is the midpoint of `e₁` and `e₃`.
- `not_boundaryTransitive_of_nonextreme_boundary` (`TransitiveBody.lean:301`) **[K]**, with `PreservesBody` from `preservesBody_driveWords` **[K]**, gives `¬ Trans`.

**The lift to `d > 4`.** `Ω_d = Ω₄ × [−1, 1]^{d−4}`, with flow and `J` extended by the identity. The body is compact and convex, with `0` interior.
- Every field carries over, with `x = (e₃, 0)` and the moved point `(e₁, 0)`.
- `(x*, 0)` is a boundary state (the first factor leaves `Ω₄` along `(1 + ε)`), and it is the midpoint of `(e₁, 0)` and `(e₃, 0)`. The same kernel theorem applies.

**Premise scope.** `x*` is a boundary state strictly between two distinct states, so every witness violates `RelStrictConvex` (`KInfFoundations.lean:144`). D3 does not show Trans to be separate within the K∞ package.

### D3′ (∀∃, Drive ∧ `RelStrictConvex`)

**VERIFIED [P, with K].** The plan's refutation semantics, read for D3′ (N2): D3′ would be refuted by a proof that, for some `d ≥ 4`, every drive on every strictly convex `Ω ∈ 𝒦_d` is transitive. A verifying witness for every `d ≥ 4` was found instead.

**The body.** `Ω′_d = {F ≤ 1}`, with `F = |p|⁴ + |q|⁴ + |w|⁴` and `w ∈ ℝ^{d−4}` (no `w` when `d = 4`).
- It is compact, and `0` is interior.
- **Strict convexity of `F`.** For `v ≠ v′` and `a, b > 0` with `a + b = 1`, `|av + bv′|² < a|v|² + b|v′|²`. Squaring, `t ↦ t²` is increasing and convex on `t ≥ 0`, so `|av + bv′|⁴ < a|v|⁴ + b|v′|⁴`. A block that does not differ satisfies `≤`. So `F(ax + by) < aF(x) + bF(y) ≤ 1`.
- **`RelStrictConvex`.** Points with `F < 1` are interior, hence not boundary states (L0(d)). So `RelStrictConvex Ω′_d` holds, and the boundary states are exactly `{F = 1}`.

**The drive.** The same flow and `J` as in D3, acting as the identity on `w`, preserve `F`. All fields check as in D3; `F(e₁) = F(e₃) = 1`.

**Non-transitivity.** The unordered pair `{|p|, |q|}` and `|w|` are preserved by both generators and their inverses, so by all of `G_D`. The boundary states `(1, 0, 0, 0, 0…)` and `(2^{−1/4}, 0, 2^{−1/4}, 0, 0…)` have different invariants, so no element of `G_D` relates them.

**Scope.** Relative to Drive ∧ `RelStrictConvex` only. It is not relative to the rest of `KInf1` (`SingletonFaces`, effects).

### D4 (∀): every polytope `Ω ∈ 𝒦_d` (`d ≥ 1`) has no drive

**VERIFIED [P, with K core].**
- Let `Ω = conv(P)` with `P` finite. Its extreme-point set `E ⊆ P` is finite, and `conv E = Ω` (Minkowski). `E` affinely spans `V`, because `Ω` has interior.
- An affine bijection `g` with `g '' Ω = Ω` permutes `E` and is determined by its values on `E`. So `Aut(Ω)` embeds in `Sym(E)`, it is finite, and every orbit is finite.
- B5 **[K]** then gives `IsEmpty (ElementaryDrivability Ω)`.
- The only new content is the finite-automorphism step. The paper checks: the square `conv{(±1, ±1)}` and the octahedron `conv{±eᵢ}` are polytopes in `𝒦₂` and `𝒦₃`, with automorphism groups of orders 8 and 48. Both are covered.

### D5 (circularity audit)

**Verdict: ROUTE.**

**The mapping (R6) [K and P].** Let `Ω ∈ 𝒦_d` carry Drive ∧ Trans.
- `exists_affine_image_eq_eball` (`TransitiveBody.lean:602`) **[K]**, with `preservesBody_driveWords`, carries `Ω` onto `eball d`.
- `hypotheses_tr` (`OrbitNormalization.lean:295`) **[K]** carries `PreservesBody`, `SharpSeed`, Trans and `SeedOrbitAvailable` along with the conjugated `G_D`.
- `dim_of_nativeGateOf` (`K1Bridge.lean:128`) **[K]** then gives `d ∈ {1, 3}`, and D1 excludes `d = 1`.
- **`IsNot` check [P].** In the `eball` frame, the drive's `N = flow t₀` is linear and orthogonal. It is involutive on `V`, not just on `Ω`, because a linear map equal to `id` on a set with interior is `id`. It is `≠ id`. So it has a unit `−1`-eigenvector `z`, and `IsNot (eball d) z N` holds: the drive supplies `IsNot`.
- **Not supplied by Drive.** `EffectsOn`, `SharpSeed`, `SeedOrbitAvailable`, `NativeGateOf` and `EntanglingOf`.

**The search.** Scope as preregistered.
- **`OIBridge/`.** I grepped for theorems concluding `d = 3` or `d = 1 ∨ d = 3`. The hits are in `CompositeDimension`, `RelcSelectBlock`, `K1Bridge`, `K2Guard`, `DenseOrbit` and `NativeGateBall` (an arithmetic count).
- **`verification/lean/`.** Its six `.lean` files hold no carrier-dimension theorem; its `d = 3` hits are lattice dimensions in `.py` probes.
- **Papers.** Every `d = 3` derivation in `papers/` concerns the spatial lattice rank (SM §3.2, E5–E7), not the carrier dimension.
- **#914 rows 4–7.** Row 4 is K1 (`three_of_nativeGateOf`, with Trans), row 5 is K2, row 6 is K∞ and row 7 is Kₙ, which has no witness.

**The routes found.**
- **(i) K1 relative.** `dim_of_nativeGateOf`, `three_of_nativeGateOf` and `K2Guard.three_of_nativeGateOf_of_two_le` all take Trans (`hK`).
- **(ii) Trans-free [K].** `DenseOrbit.lean` (KTRANS-DENSE-1) replaces Trans with `DenseBoundaryOrbit`.
  - `exists_affine_image_eq_eball_of_dense` (`:174`) normalizes the body.
  - `three_of_nativeGateOf_dense` (`:307`) and `three_of_nativeGateOf_of_two_le_dense` (`:317`) give `d = 3` from `EffectsOn`, `PreservesBody`, `SharpSeed`, `DenseBoundaryOrbit`, `SeedOrbitAvailable`, `IsNot` and `NativeGateOf`, together with `EntanglingOf` or `2 ≤ d`.
  - The selectors are stated on `eball d`. Transporting `DenseBoundaryOrbit`, `SharpSeed` and `SeedOrbitAvailable` from a general `Ω` is an elementary paper step: an affine homeomorphism preserves boundary states and orbit closures. There is no kernel lemma for it; `hypotheses_tr` bundles Trans.
  - `DenseBoundaryOrbit` is strictly weaker than Trans: `denseBoundaryOrbit_of_boundaryTransitive`; `not_boundaryTransitive_ratRefl` at `d = 3`. It is defined for every `d`, so it is not a premise fixed only through `d = 3`.
- **(iii) Absolute DIM-1.** `CompositeDimension.three_of_nativeGate` and `RelcSelectBlock.three_of_ctrlGate` have no Trans hypothesis, but they posit the carrier `eball d`.

**Reading.** The rule returns ROUTE because route (ii) exists.
- It removes exact Trans, not every orbit-type premise.
- `DenseBoundaryOrbit` is itself unsourced, and the unit adopts it as nothing.
- The literal loop "K1 needs Trans; D2 supplies Trans only at `d = 3`" is circular. Route (ii) is the named way around it.
- Composing route (ii), for `G = G_D`, with D2 would return Trans from `DenseBoundaryOrbit`. This is an observation and is not scored.

### D6 (∀, converse): `∀ d ≥ 4, ∀ Ω ∈ 𝒦_d, ∀ D, ¬ BoundaryTransitive Ω G_D`

**REFUTED [P] by one instance.** Take `Ω = eball 4`, with coordinates `x₁…x₄` = Lean indices `0…3`.

**The drive.**
- `flow t = R₁₂(t)`, with `t₀ = π`. It is involutive and moves `e₁`.
- `J` is the cyclic shift `J eᵢ = e_{i+1 mod 4}`. It is orthogonal, so it and `J⁻¹` preserve the ball.
- `J_off_axis` at `t = π/2`, `x = e₃`: `J R₁₂(π/2) J⁻¹ e₃ = J R₁₂(π/2) e₂ = J(−e₁) = −e₂`, while `flow s e₃ = e₃`.

**Trans.** `G_D ∋ J R₁₂(θ) J⁻¹ = R₂₃(±θ)` and `J² R₁₂(θ) J⁻² = R₃₄(±θ)`, for every `θ`.
- For `x ∈ S³`, apply, in order: an `R₃₄` taking `(x₃, x₄)` to `(ρ, 0)`; an `R₂₃` taking `(x₂, ρ)` to `(ρ′, 0)`; an `R₁₂` taking `(x₁, ρ′)` to `(1, 0)`. This exact finite word carries `x` to `e₁`.
- The boundary states are `S³` (L0(d)). So Trans holds, and Drive ∧ Trans does not fix `d = 3`.
- The cyclic `J` on `Fin d` gives the same result for every `d ≥ 4`; this is a remark, not needed for the refutation.
- **Consistency.** This agrees with the kernel's `boundaryTransitive_ball4` under `isom4`, and with D5: K1's remaining premises do the dimension selection, Trans does not.

## 2. Controls

| Control | Result | Basis |
|---|---|---|
| C1 `boundaryTransitive_ball3Drive` (`OrbitNormalization.lean:667`) | green | `ball3Drive` has `flow = rot3` (axis `e₃`) and `J = cyc3`, which sends `e₃ ↦ e₁`. So D2 applies, and its conclusion matches the kernel theorem on `driveWords3`. The control is a consistency check, not independent of D2. |
| C2 `not_boundaryTransitive_flow` (`OrbitGeneration.lean:620`) | green | Without `J`, the orbits of `range rot3` are circles. D2's steps 2–3 need `J`, and the kernel negative agrees. |
| C3 `not_drivable_singleton`, `not_drivable_Icc` (`KInfFoundations.lean:564, 529`) | green | The singleton is D1 at `d = 0`. Transport (N3): with `ι : ℝ ≃ₗ (Fin 1 → ℝ)`, `t ↦ (fun _ ↦ t)`, conjugation by `ι` and by the affine map `[a, b] → [−1, 1]` sends a drive on `Ω ∈ 𝒦₁` to a drive on `Set.Icc (−1) 1`. So `not_drivable_Icc` gives D1 at `d = 1`, which agrees with the B5 proof. |
| C4 `ℝ²`, rotation flow, `t₀ = π`, `J = diag(2, 1)` | green | Every field holds. `J R(π/2) J⁻¹ = [[0, −2], [½, 0]]` is not orthogonal, so it differs from every `R(s)` at some point. D1's proof fails exactly at L0(b), which needs compactness. |
| C5 `J = diag(1, 1, −1)` on `ball3` | green | `J R_z(t) J⁻¹ = R_z(−t)` is a flow member, so `J_off_axis` fails. D2 uses `J_off_axis` at step 2. |
| D4 as internal control | VERIFIED | §1 |

No control failed, so line 1 of the rule does not apply.

## 3. The outcome, generated by the committed rule

| D1 | D2 | D3 | D3′ | D4 | D5 | D6 |
|---|---|---|---|---|---|---|
| VERIFIED | VERIFIED | VERIFIED | VERIFIED | VERIFIED | ROUTE | REFUTED |

The first-match rule runs as follows:
1. Line 1 (VOID) does not fire: C1–C5 are green and D4 is VERIFIED.
2. Line 2 does not fire: D2 is not REFUTED.
3. Line 3 does not fire: D3 is not REFUTED.
4. Line 4 does not fire: D1 is not REFUTED.
5. Line 5 does not fire: none of D1–D3 is GAP.
6. Line 6 fires.

**Outcome: SEAM-ROUTE.** On `𝒦_d`, given Drive:
- `d ≥ 3` (D1);
- `d = 3` ⇒ Trans and a `Q`-ball (D2);
- for each `d ≥ 4`, some drivable body is not transitive under `G_D` (D3), by a witness violating `RelStrictConvex`.

With D6 REFUTED, Drive ∧ Trans does not fix `d = 3`; the instance is `eball 4` with the cyclic `J`. With D3′ VERIFIED, Trans is also separate given `RelStrictConvex`. "Equivalent" is not licensed, because D6 is not VERIFIED.

## 4. Boundaries, findings and what this does not establish

**Support layers.**
- **[K]:** B5, `invariant_inner_product`, `preservesBody_driveWords`, the non-extreme exclusion, the normalizations, K1's and DenseOrbit's selectors, and the controls C1–C3.
- **[P], this report:** L0(a)(c)(d), D1–D4, D3′, D6, C4, C5, the `IsNot` supply and the dense transport.
- **[O]:** the sourcing of Drive (O-DRV), of Trans and of `DenseBoundaryOrbit`; Kₙ and K2.

No new premise is adopted. Nothing here is a manuscript claim, and no kernel formalization is implied; that would be a separate, separately authorized unit.

**Report clause (row 6).** #914 matrix row 6 cites `not_boundaryTransitive_flow` as the witness for "Drive ⇏ Trans". That theorem is flow-level (`¬ BoundaryTransitive ball3 (range rot3)`), not drive-level: `ball3Drive`'s words are transitive (C1). D3 here is the first drive-level witness, at paper level and in `d ≥ 4` only. In `d = 3`, D2 shows that Drive ⇒ Trans. So row 6's "Drive ⇏ Trans" holds only for `d ≥ 4`, or for the flow alone. Correcting the row is planning maintenance outside this unit.

**Assumption-watch marker (§A.31).** "Trans is a separate premise" depends on the dimension:
- for `d ≤ 2`, Drive is empty;
- for `d = 3`, Trans follows from Drive;
- for `d ≥ 4`, Trans is independent of Drive, even under strict convexity, and does not fix `d`.

Any K∞ statement treating Trans uniformly across `d` should carry this split.
