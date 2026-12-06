# STOCH-LIFT interim result: the one-sided QO-4 closure check (#914)

**Status.** Interim record of Stage 2 (Lean-driven discovery) under the accepted plan `PLAN.md` (r4). It is model-written by the designated writer and has had no independent result review. Nothing here is established beyond the kernel-checked statements and the exact finite computations named below. Steps marked [W] are the writer's paper derivations. Every model-instance statement is A5-scoped: it concerns the binary cubic rule, which is additive over 𝔽₂, under product Haar measure. No premise is adopted.

**Goal link (§A.47).** #914, row 12 (L3), as in `PLAN.md`. The record decides, for character record algebras of the A5 test model, whether past records escape the record-correlated linear-lift bound (plan §3, QO-4).

***

## 1. Record sets: the writer's fixed readings

Plan §3 names R1-past, R2-past and R3′-past without defining them. The writer fixed these readings; they are the writer's choices, not the plan's:

- **R1-past:** the bits u(s)_j for j ∈ 2ℤ³ and s ≤ 0. The checkerboard sublattice D₃ behaves the same way.
- **R2-past:** the bits u(s)_j for all j ∈ ℤ³ and even s ≤ 0.
- **R3′-past:** the parities of the 2×2×2 blocks n + {0,1}³ with n ∈ 2ℤ³, at ticks s ≤ 0.

Labels follow the LIFT report. A label is a pair w ∈ R², with R = 𝔽₂[z₁^{±1}, z₂^{±1}, z₃^{±1}]. The step U acts on labels by A(a,b) = (pa+b, a), with inverse A⁻¹(a,b) = (b, pb+a), where p = Σ_k (z_k + z_k⁻¹). The bit u(s)_j has label z^j A^s e₁.

## 2. Closure check

| Candidate | Label group G | A⁻¹G ⊆ G | AG ⊆ G | Law terms visible on the target's orbit |
|-|-|-|-|-|
| R1-past | S², with S = R′ ⊕ pR′ and R′ = 𝔽₂[z^{±2}] | yes | yes | U + U⁻¹ only. For n ∉ 2ℤ³, z^n G ∩ G = 0 [W] |
| R2-past | R ⊕ pR | no (G is closed under A^{±2}) | no (A²G ⊆ G) | −⅓ Σ T_{±e_k} only. The target's orbit meets G at even times only; orbits inside pR² see the full law [W] |
| R3′-past | q S², with q = Π_k (1 + z_k) | yes | yes | U + U⁻¹ only (as R1, since multiplication by q is injective) [W] |

**Certificates (exact 𝔽₂ computation, `calc/closure.py`).**
- R1 and R3′ satisfy the operator identity A = A⁻³ + p²A⁻¹, with p² = Σ_k (z_k² + z_k⁻²) supported on 2ℤ³. Hence u(1)₀ = u(−3)₀ + u(−1)₀ + Σ_{±2e_k} u(−1). This is verified on 20 random labels and at e₁.
- R2 satisfies A²e₁ = (p²+1)e₁ + (0,p) and A²(0,p) = p²e₁ + (0,p). Since Ae₁ = (p,1) and 1 ∉ pR, R2-past is not closed under A.

**Reading.** Each of the three candidates is two-sided in the sense of plan §3: for a subgroup Γ_𝓡 of finite index (R1, R3′: ⟨U, T_{2e_k}⟩; R2: ⟨U², T_{e_k}⟩). The law's other terms are invisible on the target's orbit.

The visible symbols have null zero sets with nondegenerate zeros: 2cos ω for R1 and R3′, and ⅔ Σ cos k_j for R2. The latter has no critical points on its zero set. So δ_O = 0 forces the target-orbit component of f to vanish, and RB holds [W]. No escape is found for any candidate.

**General form.** Let G be a character record algebra that is equivariant under a finite-index sublattice Λ′ and closed under U^{−m}. Then G is closed under U^{m}. Proof: R² is free of finite rank over 𝔽₂[Λ′] [W], and Cayley–Hamilton applies (`mem_of_symm_invariant`, §3).

Under plan §3's testability condition (each term closed in at least one direction), the same lemma applied to z_k makes G invariant under all of Γ. Then 𝓡 is a factor, δ_O = δ (Part II(c)), and LIFT and A-LIFT apply.

**Exact controls (`calc/cert.py`).** This is an 𝔽₂ certificate search for A e₁ in the 𝔽₂[mℤ^d]-span of the labels A^{−k} e₁; every certificate found is re-verified exactly. Certificates were found for:
- m = 3, 2 and 5 at d = 1;
- m = 3 at d = 2.

For 3ℤ³, a small box held no certificate. That is a limit of the box, not a counterexample; the lemma covers this case.

For a single site (no spatial shifts), no certificate exists up to depth 12. This agrees with the degree argument [W]: the single-site past algebra is closed under A⁻¹ and not under A.

## 3. Lean statements (kernel-checked)

Two files check standalone with `lake env lean` against Mathlib v4.33.0, with no `sorry`. Their axioms are `propext`, `Classical.choice` and `Quot.sound`.

**`lean/PastClosure.lean`**
- `StochLift.aeval_mem_of_invariant`: a submodule closed under an endomorphism g is closed under every polynomial in g.
- `StochLift.mem_of_symm_invariant`: let M be a free module of finite rank over a commutative ring, φ a linear automorphism of M, and G a submodule. If φ⁻¹G ⊆ G, then φG ⊆ G.

**`lean/OneSided.lean`**
- `StochLift.lawCoeff σ a f y := ∑ i, a i * f ((σ i).symm y)`: the label coefficients of L f.
- `StochLift.RecordEscape σ a G β`: there is a finitely supported f : Λ →₀ ℝ with support in G, `lawCoeff σ a f y = 0` for all y ∈ G, and f β ≠ 0. This is the one-sided question in finite Walsh form.
- `StochLift.eq_zero_of_pastClosed` and `StochLift.not_recordEscape_of_pastClosed`.
  - Hypotheses: a grading τ with τ(σ_i w) = τ w + d_i; a unique least-shift term i₀ with a i₀ ≠ 0; G closed under σ i₀.
  - Conclusion: every such f is 0, so `RecordEscape` fails.
- `StochLift.inner_walsh`, `StochLift.inner_law_walsh`, `StochLift.lawCoeff_eq_zero_of_perp` and `StochLift.walsh_eq_zero_of_pastClosed`: the Hilbert-space form.
  - Hypotheses: characters orthonormal (taken as a hypothesis, standing in for Haar measure), and W_i(χ w) = χ(σ_i w).
  - Conclusion: if L F is orthogonal to a record subspace containing the record characters, the coefficients of L F vanish on G. Under past closure, F = 0.
- `StochLift.wave_not_recordEscape`. In orbit coordinates ℤ × ℤ³ with the wave law's eight translation terms (`waveShift`, `waveCoeff`), every record set closed under (t,n) ↦ (t−1,n) has no escape. This includes finite-region record sets.
- `StochLift.window_recordEscape M`.
  - Setting: the single-site window {(t,0) : −2M ≤ t ≤ 0} of even depth 2M.
  - Field: `altField M`, that is Σ_{m ≤ M} (−1)^m χ(u(−2m)₀).
  - Result: δ_O = 0 and coefficient 1 on the target label. P U f ≠ 0, so the instance is not vacuous in plan §3's sense.
  - Role: counterexample CE7. Dropping past closure, so that the records have finite depth, admits an exact record-correlated escape.
- `StochLift.path_kernel_zero` and `StochLift.window_odd_not_recordEscape M`: on the single-site window of odd depth 2M+1, every finite Walsh polynomial with δ_O = 0 vanishes, so no escape exists.
- `StochLift.window2_recordEscape`. On the record set `window2` = {(t,n) : n ∈ 2ℤ³, t even or t = −1}, the field `f2` = χ(u(0)₀) − χ(u(−2)₀) has δ_O = 0 and coefficient 1 on the target label (§5).

**Not formalized [W].**
- The identification of an orbit sector with ℓ²(ℤ × ℤ³). This uses label freeness from the LIFT report.
- The record sets on the orbit: the single-site set E = {t ≤ 0} × {0}, by a symmetry and degree argument.
- The freeness of R² over 𝔽₂[Λ′].
- The approximate statements of §4.

## 4. Paper steps beyond finite support [W]

- **Cocompact past-closed character algebras.** The record set on an orbit is periodic, and the compressed law is a periodic matrix multiplier M(θ). If det M vanished identically, clearing denominators would give a finitely supported kernel element, which `wave_not_recordEscape` excludes. So the zero set of det M is null, there is no ℓ² kernel, and c → 0 as δ_O → 0 at bounded norm.
- **Single site, infinite past.** The compressed law is the free half-line Jacobi matrix. Its spectral density at 0 is at most 1/π, so RB holds with C = 1.
- **Single-site window of depth K.** The compressed law is the path adjacency on K+1 vertices.
  - Even K: it has a one-dimensional kernel, and the largest correlation at δ_O = 0 is (K/2+1)^{−1/2}.
  - Odd K: it has no kernel.

## 5. Finite-depth windows on 2ℤ³

The window of depth K on 2ℤ³ records u(s)_j for j ∈ 2ℤ³ and −K ≤ s ≤ 0. Its label group is G_K, the 𝔽₂[z^{±2}]-span of the labels A^{−k}e₁ for 0 ≤ k ≤ K.

Spatial terms are invisible on the target's orbit, since G_K ⊆ S² and z^nS² ∩ S² = 0 for n ∉ 2ℤ³ [W]. So the record set on that orbit is T_K × 2ℤ³, and the compressed law is the path adjacency induced on the time set T_K.

**Method (`calc/window.py`).** Write each entry of 𝔽₂[p] as α(p²) + pβ(p²). Membership over 𝔽₂[z^{±2}] then reduces to membership over the polynomial ring 𝔽₂[s] with s = p² [W: faithful flatness of 𝔽₂[z^{±2}] over 𝔽₂[s]]. The script decides membership exactly by a Hermite basis, scans t over a finite range, and reports a kernel only when the component of the target's tick is finite.

| Depth K | T_K near 0 | Compressed law on the target's component | Escape |
|-|-|-|-|
| 0 | {0} | 0 | vacuous only (every term invisible; plan Part II(d)) |
| 1 | {−1, 0} | an edge | none |
| 2 | 2ℤ ∪ {−1}; component {−2, −1, 0} | path on 3 vertices | **exact**: ‖Π_ker b‖² = 1/2 |
| ≥ 3 | ℤ | full time law | none in the limit: G_K = S², the full R1-past algebra (§2), since A^{−3}e₁ supplies (p,0) |

**Depth 2 [W, with exact check].** G₂ = R′ × S. A^t e₁ = (Q_t, Q_{t−1}), with Q_t ∈ 𝔽₂[p²] for even t and Q_t ∈ p𝔽₂[p²] for odd t, and Q_{−1} = 0. Hence T₂ = 2ℤ ∪ {−1} exactly. `calc/win2check.py` confirms this on [−200, 200].

The field f = (−1)^{u(0)₀} − (−1)^{u(−2)₀} has:
- δ_O = 0 (Lean: `window2_recordEscape`);
- c = 1 and ‖f‖² = 2;
- P U f ≠ 0, so it is not vacuous in plan §3's sense;
- equivariance under 2ℤ³.

The bits u(0)₀ and u(−2)₀ are independent fair bits (their labels are independent). So the decoder sign(f) recovers b with probability ¾, while p_½(f/2) = ½.

**Admissibility (open, for review).** The window meets plan §3's admissibility (i): f and the records are equivariant under the cocompact subgroup 2ℤ³. H7 holds with the spatial subgroup 2ℤ³.

It fails the plan's set-level testability condition, since neither U𝓡 ⊆ 𝓡 nor U⁻¹𝓡 ⊆ 𝓡. Whether δ_O is nonetheless computable from stationary record statistics is not settled here: each pairing needed reduces to correlations of recorded ticks under one tick of stationarity [W, unchecked].

By plan §5 the candidate is therefore not labelled POSITIVE. It is a borderline lead whose admissibility is for the reviewer and the owner.

The escape uses one law test only, at tick −1. The defect sits at ticks 1 and −3, outside the record set.

## 6. Open cases

- Record algebras not spanned by characters (nonlinear records), even when equivariant and closed under U⁻¹.
- Finite record regions over the infinite past, in ℓ²: only the single-site case is done.
- Whether any of this holds for a rule outside A5. RB is not known for any nonlinear rule.
- O-SK (plan §3), unchanged.

## 7. Recommendation (for the owner, with the independent result review)

The writer recommends that the one-sided QO-4 result replace the elementary M1 core as the principal theorem target. It consists of:
- the past-closure lemma;
- the finite-Walsh obstruction for every past-closed record set;
- the finite-depth escapes (single-site, even depth; 2ℤ³, depth 2) and the odd-depth no-escape.

Reasons:
- It answers the past-record question directly.
- Its content is new to the corpus.
- It is largely kernel-checked already.

Its limit: it is A5-scoped, while Part I is A5-free but conditional on RB.

This is a recommendation only. The plan's target is unchanged until the owner decides.
