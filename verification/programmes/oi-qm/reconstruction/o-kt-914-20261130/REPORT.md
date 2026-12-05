# O-KT under #914: K∞-Trans as a dimension seam — result report

**Unit.** Paper-only, executed under the plan accepted at exact commit `c0c58e9518b9b4865032493a0a29be981b6f7cbc` (re-review ACCEPT-WITH-NITS). The decision rule was applied as committed; nit N1 was not applied. Writer: Claude. Kernel read at `main` `f076f4c2`, `verification/lean-mathlib/OIBridge/`. No Lean was built and nothing was computed beyond hand-checkable algebra. This text answers the independent result review's text findings. Its verdicts and outcome are those of the reviewed version.

**Goal link (§A.47).** As in the plan: F2(b) Sufficiency, through the K∞ seams (O-KT, row 6).

**Conventions.** `𝒦_d`, `G_D := words (range D.flow ∪ {D.J})` and "Trans" (= `BoundaryTransitive Ω G_D`) are as in the plan. In `ℝ⁴ = ℝ² × ℝ²`, coordinates are ordered `(p₁, p₂, q₁, q₂)`, which are Lean indices `0, 1, 2, 3`. So `e₃ = (0, 0, 1, 0)` is Lean index `2` (N4). Support layers are marked as follows:
- **[K]** kernel-proved at `f076f4c2`; the modules cited contain no `sorry`;
- **[P]** proved on paper here;
- **[O]** open.

## 0. Common lemma (L0): normal form of a drive

Let `Ω ∈ 𝒦_d` and `D : ElementaryDrivability Ω`.

- **(a) Automorphisms [P from K].** Each `flow t` satisfies `flow t '' Ω = Ω`. It maps `Ω` into `Ω` (`flow_preserves`), and `flow (−t)` is its inverse (`flow_add`, `flow_zero`) and also maps `Ω` into `Ω`. Likewise `J '' Ω = Ω` (`J_preserves`, `J_symm_preserves`).
- **(b) Orthogonal frame [P from K].** By `invariant_inner_product` (`InvariantInnerProduct.lean:336`) **[K]**, every `g` with `g '' Ω = Ω` fixes `c = centroid Ω` and preserves the positive-definite form given by `invMatrix Ω`.
  - Conjugate everything by `x ↦ T(x − c)`, where `TᵀT = invMatrix Ω`.
  - Every field of `ElementaryDrivability`, `IsBoundaryState` and `BoundaryTransitive` is invariant under conjugation by an affine bijection. The algebraic fields are stated with affine combinations, membership and composition. `flow_continuous` survives because an affine bijection of `Fin d → ℝ` is a homeomorphism.
  - From now on, `c = 0` and the form is Euclidean. Every element of `Aut(Ω)` is then a linear map in `O(d)`.
- **(c) One-parameter subgroup [P].** `t ↦ flow t` is a homomorphism by `flow_add`. It maps `ℝ → O(d)`, and its linear part `flow t v − flow t 0` is continuous by `flow_continuous`.
  - Its image is connected, so it lies in `SO(d)`.
  - A continuous homomorphism `ℝ → O(d)` is smooth: apply the closed-subgroup theorem to its graph, a closed subgroup of `ℝ × O(d)`. So `flow t = exp(tA)` for some `A ∈ 𝔰𝔬(d)`.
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

**VERIFIED. [K] at `d = 4`; [P, with K] for every `d ≥ 4`.**

**Kernel support at `d = 4`.** `TransSeparation.lean` (round KTRANS-SEP-1) proves the following:
- `omega4Drive : ElementaryDrivability omega4` (`:373`), on `omega4 = {(x, s) ∈ ℝ³ × ℝ : ‖x‖⁴ + s⁴ ≤ 1}`;
- `not_boundaryTransitive_omega4` (`:504`) and `kinfTrans_separation` (`:517`): no `PreservesBody` family on `omega4` is boundary transitive. With `preservesBody_driveWords`, this covers `G_D` of `omega4Drive`.

The paper witnesses below are independent of it and cover every `d ≥ 4`.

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

**Premise scope.** In this section's witnesses, `x*` is a boundary state strictly between two distinct states, so each violates `RelStrictConvex` (`KInfFoundations.lean:144`). These witnesses therefore do not show Trans to be separate within the K∞ package. D3′ and, at `d = 4`, the kernel's `omega4` do so for the premises they state.

### D3′ (∀∃, Drive ∧ `RelStrictConvex`)

**VERIFIED. [K] at `d = 4`; [P] for `d > 4`; the body below is an additional [P] witness in every `d ≥ 4`.**

The plan's refutation semantics, read for D3′ (N2): D3′ would be refuted by a proof that, for some `d ≥ 4`, every drive on every strictly convex `Ω ∈ 𝒦_d` is transitive. A verifying witness for every `d ≥ 4` was found instead.

**Kernel support at `d = 4`.**
- `kinfTrans_separation` (`TransSeparation.lean:517`) gives `omega4` as compact, convex, with interior, drivable (`omega4Drive`, `:373`), with sharp seed `seed4`, `RelStrictConvex`, and centrally symmetric.
- It also gives that no body-preserving family is boundary transitive (`not_boundaryTransitive_omega4`, `:504`) or has a dense boundary orbit (`not_denseBoundaryOrbit_omega4`, `:509`).
- `singletonFaces_omega4` (`:211`), a separate theorem, gives `SingletonFaces omega4 avail` for every effect family.
- With `preservesBody_driveWords`, this is the D3′ statement at `d = 4`.

**The paper body.** `Ω′_d = {F ≤ 1}`, with `F = |p|⁴ + |q|⁴ + |w|⁴` and `w ∈ ℝ^{d−4}` (no `w` when `d = 4`).
- It is compact, and `0` is interior.
- **Strict convexity of `F`.** For `v ≠ v′` and `a, b > 0` with `a + b = 1`, `|av + bv′|² < a|v|² + b|v′|²`. Squaring, `t ↦ t²` is increasing and convex on `t ≥ 0`, so `|av + bv′|⁴ < a|v|⁴ + b|v′|⁴`. A block that does not differ satisfies `≤`. So `F(ax + by) < aF(x) + bF(y) ≤ 1`.
- **`RelStrictConvex`.** Points with `F < 1` are interior, hence not boundary states (L0(d)). So `RelStrictConvex Ω′_d` holds, and the boundary states are exactly `{F = 1}`.

**The drive.** The same flow and `J` as in D3, acting as the identity on `w`, preserve `F`. All fields check as in D3; `F(e₁) = F(e₃) = 1`.

**Non-transitivity.** The unordered pair `{|p|, |q|}` and `|w|` are preserved by both generators and their inverses, so by all of `G_D`. The boundary states `(1, 0, 0, 0, 0…)` and `(2^{−1/4}, 0, 2^{−1/4}, 0, 0…)` have different invariants, so no element of `G_D` relates them.

**Scope.** At `d = 4` the kernel witness also carries a sharp seed, central symmetry and `SingletonFaces` for every effect family. Supporting-effect completeness of the full effects on `omega4` is not proved there. For `d > 4` the witness is the paper body, relative to Drive ∧ `RelStrictConvex` only, not to the rest of `KInf1`.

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
- **`IsNot` check [P].** In the `eball` frame, the drive's `N = flow t₀` is linear and orthogonal. It is involutive on `V`, not just on `Ω`, because a linear map equal to `id` on a set with interior is `id`. It is `≠ id`. So it has a unit `−1`-eigenvector `z`, and `IsNot (eball d) z N` (`CompositeDimension.lean:210`) holds: the drive supplies `IsNot`.
- **Not supplied by Drive.** `EffectsOn`, `SharpSeed`, `SeedOrbitAvailable`, `NativeGateOf` and `EntanglingOf`.

**The search.** Scope as preregistered.
- **`OIBridge/`.** I grepped for theorems concluding `d = 3`, `d = 1 ∨ d = 3` or their negation. The hits:
  - selectors in `CompositeDimension`, `RelcSelectBlock`, `K1Bridge`, `K2Guard` and `DenseOrbit`;
  - an arithmetic count in `NativeGateBall`;
  - a no-go control, `RelcSelectC5.relT_not_dimension_selecting` (`:393`): without the control relation the selector fails;
  - `GaugeDimension` (`g = 0 ↔ d = 3`), the coupling dimension in spatial `d`, not the carrier dimension.
  - Also read: `TransSeparation` (see D3 and D3′).
- **`verification/lean/`.** `OI_Structural_Core.lean` has lattice-`d = 3` hits only, and no carrier-dimension theorem appears in its six `.lean` files. `native_gate_ball_probe.py` and `ktrans_sep1_probe.py` mention carrier `d = 3` as controls, not theorems; the other `.py` hits are lattice dimensions.
- **Papers.** Every `d = 3` derivation in `papers/` concerns the spatial lattice rank (SM §3.2, E5–E7), not the carrier dimension.
- **#914 rows 4–7.** Row 4 is K1 (`three_of_nativeGateOf`, with Trans), row 5 is K2, row 6 is K∞ and row 7 is Kₙ, which has no witness.

**The routes found.**
- **(i) K1 relative.** `dim_of_nativeGateOf`, `three_of_nativeGateOf` (`K1Bridge.lean:138`) and `K2Guard.three_of_nativeGateOf_of_two_le` (`:253`) all take Trans (`hK`).
- **(ii) Trans-free [K].** `DenseOrbit.lean` (KTRANS-DENSE-1) replaces Trans with `DenseBoundaryOrbit`.
  - `exists_affine_image_eq_eball_of_dense` (`:174`) normalizes the body.
  - `dim_of_nativeGateOf_dense` (`:299`), `three_of_nativeGateOf_dense` (`:307`) and `three_of_nativeGateOf_of_two_le_dense` (`:317`) give the dimension from `EffectsOn`, `PreservesBody`, `SharpSeed`, `DenseBoundaryOrbit`, `SeedOrbitAvailable`, `IsNot` and `NativeGateOf`, together with `EntanglingOf` or `2 ≤ d` for `d = 3`.
  - The selectors are stated on `eball d`. To start from a general `Ω`, the kernel has separate transport lemmas: `isBoundaryState_tr` (`OrbitNormalization.lean:229`), `sharpSeed_tr` (`:242`), `preservesBody_tr` (`:248`) and `seedOrbitAvailable_tr` (`:285`).
  - Only the transport of `DenseBoundaryOrbit` has no kernel lemma. It is an elementary paper step: an affine homeomorphism carries boundary states and orbit closures.
  - **Strictness.** `DenseBoundaryOrbit` is strictly weaker than Trans:
    - Trans implies it (`denseBoundaryOrbit_of_boundaryTransitive`, `:57`);
    - the rational reflections have a dense boundary orbit (`denseBoundaryOrbit_ratRefl`, `:359`);
    - and they are not boundary transitive at `d = 3` (`not_boundaryTransitive_ratRefl`, `:398`).

    It is defined for every `d`, so it is not a premise fixed only through `d = 3`.
- **(iii) Absolute DIM-1.** `CompositeDimension.three_of_nativeGate` (`:2748`), `RelcSelectBlock.three_of_ctrlGate` (`:753`) and `K2Guard.three_of_nativeGate_of_two_le` (`:234`) have no Trans hypothesis, but they posit the carrier `eball d`.

**Reading.** The rule returns ROUTE because route (ii) exists.
- It removes exact Trans, not every orbit-type premise.
- `DenseBoundaryOrbit` is itself unsourced, and the unit adopts it as nothing. Drive does not supply it: at `d = 4`, `not_denseBoundaryOrbit_omega4` (`TransSeparation.lean:509`) excludes it on a drivable, relatively strictly convex body.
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
- **The choice of `J` matters.** `ktrans_sep1_probe.py` checks drive fields on the Euclidean 4-ball with `omega4Drive`'s flow and `J`. That `J` permutes only the first three coordinates and fixes `e₄`, so its words lie in `O(3) × {1}` and are not transitive on `S³`. The instance here uses the four-cycle.
- **Consistency.** This is consistent with the kernel's `boundaryTransitive_ball4` (`OrbitNormalization.lean:735`), which concerns all of `isom4` and is implied by this instance. It does not independently confirm the drive-level claim. It is also consistent with D5: K1's remaining premises do the dimension selection, Trans does not.

## 2. Controls

| Control | Result | Basis |
|---|---|---|
| C1 `boundaryTransitive_ball3Drive` (`OrbitNormalization.lean:667`) | green | `ball3Drive` has `flow = rot3` (axis `e₃`) and `J = cyc3`, which sends `e₃ ↦ e₁`. So D2 applies, and its conclusion matches the kernel theorem on `driveWords3`. The control is a consistency check, not independent of D2. |
| C2 `not_boundaryTransitive_flow` (`OrbitGeneration.lean:620`) | green | Without `J`, the orbits of `range rot3` are circles. D2's steps 2–3 need `J`, and the kernel negative agrees. |
| C3 `not_drivable_singleton`, `not_drivable_Icc` (`KInfFoundations.lean:564, 529`) | green | The singleton is D1 at `d = 0` **[K]**. The `d = 1` transport (N3) is **[P]**: with `ι : ℝ ≃ₗ (Fin 1 → ℝ)`, `t ↦ (fun _ ↦ t)`, conjugation by `ι` and by the affine map `[a, b] → [−1, 1]` sends a drive on `Ω ∈ 𝒦₁` to a drive on `Set.Icc (−1) 1`. So `not_drivable_Icc` gives D1 at `d = 1`, which agrees with the B5 proof. |
| C4 `ℝ²`, rotation flow, `t₀ = π`, `J = diag(2, 1)` | green | Every field holds. `J R(π/2) J⁻¹ = [[0, −2], [½, 0]]` is not orthogonal, so it differs from every `R(s)` at some point. D1's proof fails exactly at L0(b), which needs compactness. |
| C5 `J = diag(1, 1, −1)` on `ball3` | green | `J` commutes with rotations about `e₃`: `J R_z(t) J⁻¹ = R_z(t)` is a flow member, so `J_off_axis` fails. D2 uses `J_off_axis` at step 2. |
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

## 4. Boundaries, contribution and findings

**Novelty search (§A.19).** I searched for prior statements of D3 at `d > 4`, D3′ at `d > 4` and D6, with these patterns: `drivab`, `ElementaryDriv`, `Drive`, `K∞-Trans`, `KTRANS`, `omega4`, `TransSeparation`, `BoundaryTransitive`, `eball 4`, `ball4`, `d ≥ 4`, `d > 4`, `d ≥ 5`, `T-DRIVE3` and `D-52`.

What I searched and what I found:
- **`OIBridge/`.**
  - `ElementaryDrivability` occurs only in `KInfFoundations`, `OrbitGeneration`, `OrbitNormalization` and `TransSeparation`.
  - The only drives the kernel constructs are `ball3Drive` and `omega4Drive`. There is no drive in `d > 4`, and no drive-level boundary transitivity in any `d ≥ 4`. `boundaryTransitive_ball4` is stated for all of `isom4`.
- **`verification/lean/`.** `ktrans_sep1_probe.py`, which concerns `omega4` alone and checks a drive on the 4-ball whose `J` fixes `e₄`; also `kinf2_foundations_probe.py`, `edge_rigidity_probe.py` and `bohr_frequency_probe.py`, none of which constructs a drive in `d ≥ 4`.
- **Other `verification/` records.** `audits/foundations/kinf-seams-audit.md` and the ROADMAP's K∞ entry state that no theorem derives transitivity from `ElementaryDrivability` on a general body. Neither discusses `d > 4`. The round records `round-ktrans-sep-1-omega4/` and `round-ktrans-sep-2-omega4/` and the kinf-1 and kinf-2 round records were also read. The KTRANS-SEP-1 preregistration records that the kernel has no `ElementaryDrivability (eball 4)` theorem, and its `eball 4` countercontrol CX1 is a finite exact check of drive fields, not a transitivity result. None covers `d > 4` or Drive ∧ Trans in `d ≥ 4`.
- **`papers/` and `book/`.** No text on `ElementaryDrivability` or K∞-Drive.
- **#914, body and all 110 comments.** Comment 6563412926 (2026-11-01) lists P-12, "Drive ⇏ Trans; Ω₄", at `TransSeparation:517`. It also lists O-KT, "K∞-Trans as a dimension seam (T-DRIVE3)", graded "CJ (sketch, re-checked on paper)". The sketch's text is not on GitHub or `main`. Nothing in #914 addresses `d > 4`, strictly convex bodies in `d > 4`, or Drive ∧ Trans in `d ≥ 4`.

**Result.** Nothing was found for D3 at `d > 4`, D3′ at `d > 4` or D6. "New" below means only "not found in the searched record", at paper level.

A T-DRIVE3 sketch at grade CJ is recorded in #914, and the plan's Step 0 places T-DRIVE3's statement in an off-repository planning record. Neither text is on GitHub or `main`, so both lie outside the searched record and may overlap with any result here, including D3 at `d > 4`, D3′ at `d > 4` and D6. D1 and D2 are not called new.

**Contribution.**

| Result | Contribution |
|---|---|
| D3 at `d = 4` | Previously established and kernel-verified: `TransSeparation.lean` (KTRANS-SEP-1), `omega4Drive` (`:373`), `not_boundaryTransitive_omega4` (`:504`), `kinfTrans_separation` (`:517`). The report's `Ω₄ = {|p| + |q| ≤ 1}` is a second, paper-level witness. |
| D3′ at `d = 4` | Existing kernel support: `kinfTrans_separation`, with `RelStrictConvex`, `SharpSeed` and central symmetry, together with `singletonFaces_omega4` (`:211`). The report's `{|p|⁴ + |q|⁴ ≤ 1}` is an additional paper witness. |
| D3 at `d > 4` | New paper-level extension within the search scope above, by the product lift. It needs no strict convexity. |
| D3′ at `d > 4` | New paper-level extension within the search scope above, by `{|p|⁴ + |q|⁴ + |w|⁴ ≤ 1}`. |
| D6 (refuted) | New paper-level result within the search scope above: a drive on `eball 4` whose words are boundary transitive, so Drive ∧ Trans does not fix `d = 3`. |
| D1, D2 | Paper-level proofs from kernel inputs (`invariant_inner_product`, B5, `preservesBody_driveWords`). D2 supplies at `d = 3` the derivation of transitivity from `ElementaryDrivability` that the ROADMAP and `kinf-seams-audit.md` record as missing on a general body. A prior T-DRIVE3 sketch exists at grade CJ; its text is not on GitHub or `main`, so novelty is not asserted. |
| D4 | Kernel core B5. The only new step is the finite automorphism group of a polytope (paper level). |
| D5 (ROUTE) | An audit of existing kernel routes. It identifies `DenseOrbit`'s selectors as a Trans-free route and adds the paper-level `IsNot` supply and `DenseBoundaryOrbit` transport. |
| SEAM-ROUTE | The consolidated conclusion of this investigation, generated by the committed rule. |
| The report's own constructions | Paper-level arguments: L0, the D1–D4, D3′ and D6 proofs, C3's `d = 1` transport, C4 and C5. |

**Support layers.**
- **[K]:**
  - B5, `invariant_inner_product`, `preservesBody_driveWords`, the non-extreme exclusion, the normalizations and the transport lemmas;
  - K1's and DenseOrbit's selectors;
  - `TransSeparation`'s `omega4` results;
  - C1, C2, and C3 at `d = 0` and on `Set.Icc (−1) 1`.
- **[P], this report:** as listed in the Contribution table.
- **[O]:** the sourcing of Drive (O-DRV), of Trans and of `DenseBoundaryOrbit`; Kₙ and K2.

No new premise is adopted. Nothing here is a manuscript claim, and no kernel formalization is implied; that would be a separate, separately authorized unit.

**Report clause (row 6).** #914 matrix row 6 cites `not_boundaryTransitive_flow` as the witness for "Drive ⇏ Trans".
- That theorem is flow-level (`¬ BoundaryTransitive ball3 (range rot3)`), not drive-level: `ball3Drive`'s words are transitive (C1).
- A drive-level kernel witness already exists at `d = 4`: `TransSeparation.kinfTrans_separation` (`:517`), with `omega4Drive`, `not_boundaryTransitive_omega4`, `not_denseBoundaryOrbit_omega4` (`:509`) and `singletonFaces_omega4`.
- #914 comment 6563412926 lists it as P-12, but the matrix row does not name it. Row 6 should name it.
- The plan's report clause expected D3 to be the first drive-level witness. The search shows it is not. D3 and D3′ add paper witnesses for every `d ≥ 4`, and D3's needs no strict convexity.
- In `d = 3`, D2 shows that Drive ⇒ Trans. So "Drive ⇏ Trans" is false at `d = 3`. It holds for `d ≥ 4`, or for the flow alone.
- Correcting the row is planning maintenance outside this unit.

**Assumption-watch marker (§A.31).** "Trans is a separate premise" depends on the dimension:
- for `d ≤ 2`, Drive is empty;
- for `d = 3`, Trans follows from Drive;
- for `d ≥ 4`, Trans is independent of Drive, even under strict convexity (at `d = 4` also kernel-checked with a sharp seed, central symmetry and singleton faces), and Drive ∧ Trans does not fix `d`.

Any K∞ statement treating Trans uniformly across `d` should carry this split.
