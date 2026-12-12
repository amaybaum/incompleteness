# STOCH-LIFT interim result: the one-sided QO-4 closure check (#914)

**Status.** Interim record of Stage 2 (Lean-driven discovery) under the accepted plan `PLAN.md` (r4). It is model-written by the designated writer. One independent non-author result review returned REVISE, with blocking findings F1–F4 and six nits; all are applied here, in the reviewer's wording where it gave one. Its confirmation review returned CONFIRMED WITH NITS, with two wording nits, applied here in its exact wording. Nothing here is established beyond the kernel-checked statements and the exact finite computations named below. Steps marked [W] are the writer's paper derivations. Every model-instance statement is A5-scoped: it concerns the binary cubic rule, which is additive over 𝔽₂, under product Haar measure. No premise is adopted.

**Goal link (§A.47).** #914, row 12 (L3), as in `PLAN.md`. The record decides, for character record algebras of the A5 test model, whether past records escape the record-correlated linear-lift bound (plan §3, QO-4).

***

## 1. Record sets: the writer's fixed readings

Plan §3 names R1-past, R2-past and R3′-past without defining them. The writer fixed these readings; they are the writer's choices, not the plan's:

- **R1-past:** the bits u(s)_j for j ∈ 2ℤ³ and s ≤ 0. The checkerboard sublattice D₃ behaves the same way.
- **R2-past:** the bits u(s)_j for all j ∈ ℤ³ and even s ≤ 0.
- **R3′-past:** the parities of the 2×2×2 blocks n + {0,1}³ with n ∈ 2ℤ³, at ticks s ≤ 0.

Labels follow the LIFT report. A label is a pair w ∈ R², with R = 𝔽₂[z₁^{±1}, z₂^{±1}, z₃^{±1}]. The step U acts on labels by A(a,b) = (pa+b, a), with inverse A⁻¹(a,b) = (b, pb+a), where p = Σ_k (z_k + z_k⁻¹) (LIFT writes −a in the second slot; the two agree over 𝔽₂). The bit u(s)_j has label z^j A^s e₁.

## 2. Closure check

| Candidate | Label group G | A⁻¹G ⊆ G | AG ⊆ G | Law terms visible on the target's orbit |
|-|-|-|-|-|
| R1-past | S², with S = R′ ⊕ pR′ and R′ = 𝔽₂[z^{±2}] | yes | yes | U + U⁻¹ only. For n ∉ 2ℤ³, z^n G ∩ G = 0 [W] |
| R2-past | R ⊕ pR | no (G is closed under A^{±2}) | no (A²G ⊆ G) | −⅓ Σ T_{±e_k} only. The target's orbit meets G at even times only. Orbits through pR² see the full law, since pR² is closed under A^{±1} and every z^n (A(pa,pb) = (p(pa+b), pa)) [W] |
| R3′-past | q S², with q = Π_k (1 + z_k) | yes | yes | U + U⁻¹ only (as R1, since multiplication by q is injective) [W] |

**Certificates (exact 𝔽₂ computation, `calc/closure.py`).**
- R1 and R3′ satisfy the operator identity A = A⁻³ + p²A⁻¹, with p² = Σ_k (z_k² + z_k⁻²) supported on 2ℤ³. Hence u(1)₀ = u(−3)₀ + Σ_{±2e_k} u(−1); equivalently u(1) = P²u(−1) + u(−3), since p² has no constant term over 𝔽₂. This is verified on 20 random labels and at e₁.
- R2 satisfies A²e₁ = (p²+1)e₁ + (0,p) and A²(0,p) = p²e₁ + (0,p). Since Ae₁ = (p,1) and 1 ∉ pR, R2-past is not closed under A.

**Reading.** None of the three candidates meets plan §3's testability condition for the whole wave law. In R1-past and R3′-past the spatial terms map the target orbit's records out of G in both directions; in R2-past the time terms do. On each, δ_O tests only the visible part L′ of the law, which is supported in a finite-index subgroup Γ_𝓡 (R1, R3′: ⟨U, T_{2e_k}⟩; R2: ⟨U², T_{e_k}⟩), and the invisible terms go untested. The plan's two-sided argument applies to L′.

The visible symbols have null zero sets with nondegenerate zeros: 2cos ω for R1 and R3′, and ⅔ Σ cos k_j for R2. The latter has no critical points on its zero set. So δ_O = 0 forces the target-orbit component of f to vanish, and RB holds [W]. No escape is found for any candidate, for the visible part L′ of the law only.

**General form.** Let G be a character record algebra that is equivariant under a finite-index sublattice Λ′ and closed under U^{−m}. Then G is closed under U^{m}. Proof: R² is free of finite rank over 𝔽₂[Λ′] [W], and Cayley–Hamilton applies (`mem_of_symm_invariant`, §3).

Under plan §3's testability condition (each term closed in at least one direction), the same lemma applied to z_k makes G invariant under all of Γ. Then 𝓡 is a factor, δ_O = δ (Part II(c)), and LIFT and A-LIFT apply.

Consequently, for character record algebras of the A5 model that are equivariant under a finite-index sublattice, the plan's one-sided QO-4 class (testability for every term) contains only Γ-invariant algebras. For those, δ_O = δ and the full bound applies. The one-sided escape route of plan §3 is therefore empty for this class, and the plan's statement that one-sided closure can make δ_O < δ is realized only outside it (for example, the single-site past, which is not cocompact).

**Exact controls (`calc/cert.py`).** This is an 𝔽₂ certificate search for A e₁ in the 𝔽₂[mℤ^d]-span of the labels A^{−k} e₁; every certificate found is re-verified exactly. Certificates were found for:
- m = 3, 2 and 5 at d = 1;
- m = 3 at d = 2.

For 3ℤ³, a small box held no certificate. That is a limit of the box, not a counterexample; the lemma covers this case.

For a single site (no spatial shifts), no certificate exists up to depth 12. This agrees with the degree argument [W]: the single-site past algebra is closed under A⁻¹ and not under A.

## 3. Lean statements (kernel-checked)

Four files (`lean/PastClosure.lean`, `lean/OneSided.lean`, `lean/FiniteVolume.lean`, `lean/FiniteCarrier.lean`) check standalone with `lake env lean` against Mathlib v4.33.0, with no `sorry`. Their axioms are `propext`, `Classical.choice` and `Quot.sound`.

**`lean/PastClosure.lean`**
- `StochLift.invariant_of_testable`: if, for each term, G is closed under φ_i or under φ_i⁻¹, then it is closed under both, for every term.
- `StochLift.closure_span_law_mem` (P2): if the label set is closed under every term's label action, the law maps the closed record subspace (closed span of the record characters) into itself.
- `StochLift.rb_correlation_bound` (P4, M1 core, Part I(b)): RB(C) in dual form gives ⟪b,Z⟫² ≤ 2C‖Z‖‖LZ‖ for every Z, including ⟪b,Z⟫ = 0 when LZ = 0.
- `StochLift.principal_oneSided`: the principal theorem in abstract form (§7.1). P3 is its first step (the projection fixes L F, by P2 and `Submodule.starProjection_eq_self_iff`).
- `StochLift.aeval_mem_of_invariant`: a submodule closed under an endomorphism g is closed under every polynomial in g.
- `StochLift.mem_of_symm_invariant`: let M be a free module of finite rank over a commutative ring, φ a linear automorphism of M, and G a submodule. If φ⁻¹G ⊆ G, then φG ⊆ G.
- `StochLift.mem_of_symm_invariant_finite`, `StochLift.invariant_of_testable_finite`, `StochLift.principal_oneSided_finite` and `StochLift.finiteness_needed` (§9.2).

**`lean/FiniteCarrier.lean`**
- `StochLift.not_RB_of_kernel`, `StochLift.finite_not_RB`, `StochLift.starProjection_comm` and `StochLift.factor_exact_escape` (§9.2).

**`lean/FiniteVolume.lean`**
- `StochLift.finite_forwardClosed_invariant` (B1): on a finite carrier, a σ-algebra closed under images by a bijection F is closed under preimages (§8.2).

**`lean/OneSided.lean`**
- `StochLift.lawCoeff σ a f y := ∑ i, a i * f ((σ i).symm y)`: the label coefficients of L f.
- `StochLift.RecordEscape σ a G β`: there is a finitely supported f : Λ →₀ ℝ with support in G, `lawCoeff σ a f y = 0` for all y ∈ G, and f β ≠ 0. This is the one-sided question in finite Walsh form.
- `StochLift.eq_zero_of_pastClosed` and `StochLift.not_recordEscape_of_pastClosed`.
  - Hypotheses: a grading τ with τ(σ_i w) = τ w + d_i; a unique least-shift term i₀ with a i₀ ≠ 0; G closed under σ i₀.
  - Conclusion: every such f is 0, so `RecordEscape` fails.
- `StochLift.inner_walsh`, `StochLift.inner_law_walsh`, `StochLift.lawCoeff_eq_zero_of_perp` and `StochLift.walsh_eq_zero_of_pastClosed`: the Hilbert-space form.
  - Hypotheses: characters orthonormal (taken as a hypothesis, standing in for Haar measure), and W_i(χ w) = χ(σ_i w).
  - Conclusion: if L F is orthogonal to a record subspace containing the record characters, the coefficients of L F vanish on G. Under past closure, F = 0.
- `StochLift.perp_of_lawCoeff_eq_zero` (converse, same hypotheses): if the coefficients of L F vanish on G, then L F is orthogonal to the closed span of the record characters, so P L F = 0. With it, the coefficient form of `RecordEscape` reads as δ_O = 0 for the record subspace equal to that closed span.
- `StochLift.wave_not_recordEscape`. In orbit coordinates ℤ × ℤ³ with the wave law's eight translation terms (`waveShift`, `waveCoeff`), every record set closed under (t,n) ↦ (t−1,n) has no finite Walsh polynomial escape (exact δ_O = 0). This includes finite-region record sets. Infinite (ℓ²) fields are not covered.
- `StochLift.window_recordEscape M`.
  - Setting: the single-site window {(t,0) : −2M ≤ t ≤ 0} of even depth 2M.
  - Field: `altField M`, that is Σ_{m ≤ M} (−1)^m χ(u(−2m)₀).
  - Result (kernel): the coefficients of L f vanish on the window and the target coefficient is 1. With the record subspace equal to the closed span of the window's characters (`perp_of_lawCoeff_eq_zero`), and the [W] identification of the window on the orbit, this gives δ_O = 0. P U f ≠ 0, so the instance is not vacuous in plan §3's sense.
  - Role: counterexample CE7. Dropping past closure, so that the records have finite depth, admits an exact record-correlated escape.
- `StochLift.path_kernel_zero` and `StochLift.window_odd_not_recordEscape M`: on the single-site window of odd depth 2M+1, every finite Walsh polynomial whose law coefficients vanish on the window (δ_O = 0) is zero, so no finite Walsh polynomial escape exists.
- `StochLift.window2_recordEscape`. On the record set `window2` = {(t,n) : n ∈ 2ℤ³, t even or t = −1}, for the field `f2` = χ(u(0)₀) − χ(u(−2)₀), the coefficients of L f2 vanish on the record set and the target coefficient is 1; with `perp_of_lawCoeff_eq_zero` and the identification of the record set (§5: [W], checked exactly on t ∈ [−200, 200]), this gives δ_O = 0. Role: counterexample CE8 (§5).

**Not formalized [W].**
- The identification of an orbit sector with ℓ²(ℤ × ℤ³). This uses label freeness from the LIFT report.
- The record sets on the orbit: the single-site set E = {t ≤ 0} × {0}, by a symmetry and degree argument.
- The freeness of R² over 𝔽₂[Λ′]. It enters `mem_of_symm_invariant` as the hypotheses `Module.Free` and `Module.Finite`; no instance is formalized. Finite generation of 𝔽₂[ℤ³]² over 𝔽₂[Λ′], which `principal_oneSided_finite` needs in place of freeness, is likewise not formalized.
- The approximate statements of §4.

## 4. Paper steps beyond finite support [W]

- **Cocompact past-closed character algebras.** The record set on an orbit is periodic, and the compressed law is a periodic matrix multiplier M(θ). If det M vanished identically, clearing denominators would give a finitely supported kernel element, which `wave_not_recordEscape` excludes. So the zero set of det M is null, there is no ℓ² kernel, and c → 0 as δ_O → 0 at bounded norm. By §2's general form, these record sets are also closed under U, so the multiplier is that of a two-sided time-invariant set.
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
- δ_O = 0 (coefficient form kernel-checked in `window2_recordEscape`, read as δ_O = 0 through `perp_of_lawCoeff_eq_zero`; the record-set identification is [W], with the exact check above);
- c = 1 and ‖f‖² = 2;
- P U f ≠ 0, so it is not vacuous in plan §3's sense;
- equivariance under 2ℤ³.

The bits u(0)₀ and u(−2)₀ are independent fair bits (their labels are independent). So a Borel decoder that sends f = 0 to a fixed sign recovers b with probability ¾. Under the plan's zero-threshold convention, where a zero scalar fails, the probability is ½, and p_½(f/2) = ½.

**Status under plan §5.** The window meets admissibility (i): f and the records are equivariant under 2ℤ³. It fails the set-level testability condition fixed in plan §3 and §5, since neither U𝓡 ⊆ 𝓡 nor U⁻¹𝓡 ⊆ 𝓡. It is therefore not POSITIVE and is recorded as **CE8**: cocompact spatial equivariance without testability admits an exact record-correlated escape.

Whether δ_O is computable from the window's own stationary record statistics is open. The one-tick stationarity reduction does not settle it: the pairings ⟨g, Lf2⟩ for records g that use all three ticks require statistics over four consecutive ticks, which the window does not hold. An observer that retains its earlier windows has past-closed records, and the escape is then excluded (§2, `wave_not_recordEscape`).

The escape uses one law test only, at tick −1. The defect sits at (1,0) and (−3,0), and at the odd sites (0,±e_k) and (−2,±e_k). All of these are outside the record set; ‖Lf2‖² = 10/3.

## 6. Open cases

- Record algebras not spanned by characters (nonlinear records), even when equivariant and closed under U⁻¹.
- Finite record regions over the infinite past, in ℓ²: only the single-site case is done.
- Whether any of this holds for a rule outside A5. RB is not known for any nonlinear rule.
- O-SK (plan §3), unchanged.

## 7. Principal target (adopted by the owner, #914 comment 7454308805)

**Adoption.** Owner `amaybaum`, given to the coordinating session at 2026-12-06T08:20Z and recorded verbatim at #914 comment 7454308805: "My previous conditional approval stands. Adopt the past-record theorem as the principal research target once the revised result passes independent review. Retain the elementary core as its abstract layer. Continue investigating the necessity of the hypotheses and possible generalizations beyond A5." The condition (passage of independent review) was met at `ffff6b9f`.

The target consists of:
- **Headline (A5-scoped, character record algebras; abstract form kernel-checked as `principal_oneSided`, model reading conditional on the [W] instance of §7.1).** A record label group equivariant under a finite-index sublattice and closed in one direction under each law term is Γ-invariant. Hence δ_O = δ (Part II(c)), and Part I's bound applies, conditional on RB as in M1, with the Haar constant as a hypothesis. The stronger form `principal_oneSided_finite` needs only finite generation of the label module. Finite generation cannot be dropped from its closure step (`finiteness_needed`, over ℚ; the same example violates the headline's conclusion on ℓ²(ℤ) [W]). For the binary cubic rule, finite generation is a paper derivation, not formalized. On every finite carrier whose law terms share a fixed configuration x₀, RB(C) fails for every C and every target with b(x₀) ≠ 0 (`finite_not_RB`, §9.2). As an exact hypothesis, H-RB therefore has no instance on such carriers. A finite-volume use of the bound would need a volume-dependent replacement, which is not stated here.
- **Supplement without cocompactness.** No finite Walsh polynomial escape for any past-closed record set (`wave_not_recordEscape`). ℓ² versions are [W].
- **Necessity.** CE7 (finite depth, single site) and CE8 (depth-2 window on 2ℤ³, failing testability) show that past closure and testability are needed. The odd-depth no-escape result is a control.

Its limit: it is A5-scoped at the headline and covers character record algebras only (§6); M1 is A5-free but conditional on RB.

### 7.1 Registered statement of the headline

The statement below is proved in `lean/PastClosure.lean` (`StochLift.principal_oneSided`; the inner-product space E is declared as a section variable, otherwise the statement is as registered). Its model reading is conditional on the [W] instance: that 𝔽₂[ℤ³]² is free of finite rank over 𝔽₂[Λ′] and that the law terms act 𝔽₂[Λ′]-linearly on labels. The bound is conditional on RB. `principal_oneSided_finite` (§9.2) proves the same statement with `[Module.Free R M]` removed, so its model reading needs only finite generation of 𝔽₂[ℤ³]² over 𝔽₂[Λ′] (a paper derivation, not formalized) and the linear action.

```lean
theorem principal_oneSided
    {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    {ι : Type*} [Fintype ι] (φ : ι → M ≃ₗ[R] M) (a : ι → ℝ) (G : Submodule R M)
    (htest : ∀ i, (∀ x ∈ G, φ i x ∈ G) ∨ (∀ x ∈ G, (φ i).symm x ∈ G))
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    (χ : M → E) (W : ι → E →L[ℝ] E) (hW : ∀ i w, W i (χ w) = χ (φ i w))
    (C : ℝ) (b : E)
    (hRB : ∀ lam : ℝ, 0 < lam → ∀ Z : E,
      ⟪b, Z⟫_ℝ ^ 2 ≤ C / lam * (‖∑ i, a i • W i Z‖ ^ 2 + lam ^ 2 * ‖Z‖ ^ 2)) :
    let K := (Submodule.span ℝ (χ '' (G : Set M))).topologicalClosure
    ∀ F ∈ K, K.starProjection (∑ i, a i • W i F) = ∑ i, a i • W i F ∧
      ⟪b, F⟫_ℝ ^ 2 ≤ 2 * C * ‖F‖ * ‖K.starProjection (∑ i, a i • W i F)‖
```

**Hypotheses, named, with their status in the A5 model.**

| Hypothesis | Content | Status in the model |
|-|-|-|
| H-FREE | finite generation, `Module.Finite R M`, with M the label module 𝔽₂[ℤ³]² and R = 𝔽₂[Λ′] for a finite-index Λ′ (`principal_oneSided_finite`; `principal_oneSided` also assumes `Module.Free R M`). Cannot be dropped from the closure step: `finiteness_needed` (abstract, over ℚ); within the model class, necessity is cocompactness (§8.1 N1, [W]) | true, standard (coset basis); a paper derivation, not formalized [W]; enters as typeclass hypotheses |
| H-LIN (A5) | each law term acts on labels by an R-linear automorphism φ_i (A, z^{±e_k}) | true for the binary cubic rule [W]; this is where A5 enters |
| H-REC | G is an R-submodule: the record algebra is spanned by characters and equivariant under Λ′ | definition of the class |
| H-TEST | each term closes G in at least one direction (plan §3 testability, in label form) | the class condition; CE8 shows it is needed |
| H-INT | W_i(χ_w) = χ_{φ_i w}, with W_i continuous | true for the Koopman operators [LIFT REPORT] |
| H-RB | RB(C) for b and L = Σ a_i W_i | hypothesis; C = 96/π² for Haar is a paper result (A-LIFT, LAW Q1b), not formalized |

No orthonormality hypothesis appears. The factor conclusion (δ_O = δ) uses only H-FREE, H-LIN, H-REC, H-TEST and H-INT, so it holds for any invariant law on the carrier. Haar measure enters only through the constant in H-RB.

**Lemma map.**

| Piece | Supplies | Status |
|-|-|-|
| P1 `invariant_of_testable` (`lean/PastClosure.lean`) | H-TEST ⇒ G closed under every φ_i and φ_i⁻¹ | proved (direct assembly of `mem_of_symm_invariant`) |
| P2 `closure_span_law_mem` | G invariant ⇒ L maps the closed record subspace K into itself | proved |
| P3 (first conjunct) | L F ∈ K ⇒ P(LF) = LF, so δ_O = δ (Part II(c)) | proved, inside `principal_oneSided` |
| P4 `rb_correlation_bound` (M1 core, Part I(b)) | RB(C) ⇒ ⟪b,Z⟫² ≤ 2C‖Z‖‖LZ‖ | proved |
| instance of H-FREE and H-LIN for 𝔽₂[ℤ³]² | the model | [W]; not formalized |

```lean
theorem closure_span_law_mem {Λ ι E : Type*} [Fintype ι] [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] (χ : Λ → E) (σ : ι → Λ → Λ) (W : ι → E →L[ℝ] E)
    (hW : ∀ i w, W i (χ w) = χ (σ i w)) (G : Set Λ) (hG : ∀ i, ∀ x ∈ G, σ i x ∈ G) (a : ι → ℝ) :
    ∀ F ∈ (Submodule.span ℝ (χ '' G)).topologicalClosure,
      ∑ i, a i • W i F ∈ (Submodule.span ℝ (χ '' G)).topologicalClosure

theorem rb_correlation_bound {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (L : E →L[ℝ] E) (b : E) (C : ℝ)
    (hRB : ∀ lam : ℝ, 0 < lam → ∀ Z : E, ⟪b, Z⟫_ℝ ^ 2 ≤ C / lam * (‖L Z‖ ^ 2 + lam ^ 2 * ‖Z‖ ^ 2)) :
    ∀ Z : E, ⟪b, Z⟫_ℝ ^ 2 ≤ 2 * C * ‖Z‖ * ‖L Z‖
```

## 8. Next targets (registered; approved in the proposed order; N1 deferred)

### 8.1 Necessity of hypotheses not covered by CE7 and CE8

CE7 covers past closure (finite depth) and CE8 covers testability. H-RB is covered by the plan's CE2. H-REC's character restriction and H-LIN are the subject of §8.2. The one uncovered hypothesis is H-FREE: the finite index of Λ′, or cocompactness. Its abstract form is covered by `finiteness_needed` (§9.2); the model form is N1.

**N1 (cocompactness is needed for two-sidedness).** Single-site past records: labels in 𝔽₂[p]², with p ↦ X. G is the 𝔽₂-span of the labels A^{−k}e₁; this is a ZMod 2-submodule, not a module over a ring over which the labels are free of finite rank. G is closed under A⁻¹, and the claim is that A e₁ = (X, 1) ∉ G, by a degree argument [W].

```lean
noncomputable def Ainv : (Polynomial (ZMod 2) × Polynomial (ZMod 2)) →ₗ[ZMod 2]
    (Polynomial (ZMod 2) × Polynomial (ZMod 2)) where
  toFun w := (w.2, Polynomial.X * w.2 + w.1)
  map_add' := by intro x y; ext <;> simp [mul_add] <;> abel
  map_smul' := by intro c x; ext <;> simp

theorem singleSite_not_twoSided :
    let G := Submodule.span (ZMod 2) (Set.range fun k : ℕ => (Ainv ^ k) (1, 0))
    (Polynomial.X, 1) ∉ G
```

Reading: without H-FREE the factor conclusion (δ_O = δ) fails. No escape still holds for finite Walsh polynomials (`wave_not_recordEscape`) and, at the single site, in ℓ² [W, §4]. So cocompactness is needed for the headline but not for no-escape. N1 confirms a [W] step and does not create a new result.

### 8.2 Beyond A5

**B1 (finite volume, any bijective rule, any record algebra).** On a finite carrier, for any bijection F (linear or not) and any record σ-algebra closed under F in one direction, the σ-algebra is closed in both directions. Applied to each law term, plan §3 testability then makes every record algebra a factor, so δ_O = δ. This holds for every reversible rule on a finite torus, without A5, without characters and without Haar measure.

```lean
theorem finite_forwardClosed_invariant {X : Type*} [Finite X] (F : X ≃ X) (m : MeasurableSpace X)
    (h : ∀ A : Set X, m.MeasurableSet' A → m.MeasurableSet' (F '' A)) :
    ∀ A : Set X, m.MeasurableSet' A → m.MeasurableSet' (F ⁻¹' A)
```

Proved (`lean/FiniteVolume.lean`): A ↦ F '' A is an injection of the finite family of record sets into itself, hence a bijection. The lemma proves images ⇒ preimages; the converse is the same lemma applied to `F.symm`. The result is elementary and confirming. Its consequence holds for finite volume only. On a finite carrier, for any reversible rule, any record σ-algebra meeting plan §3's testability is invariant under every law term, hence a factor, and δ_O = δ. Whether an escape exists is then the question b ⊥ ker L, the finite-dimensional form of RB (plan §4). For every rule whose law terms share a fixed configuration x₀ and every target with b(x₀) ≠ 0, b is not orthogonal to ker L, and every factor record subspace containing b holds an exact escape (`finite_not_RB`, `factor_exact_escape`, §9.2). The binary cubic and majority rules share the all-zero configuration. Nothing follows for infinite volume, where §8.2 B2 is the open case.

**B2 (infinite volume beyond A5; open).** Let F be a reversible nonlinear rule over 𝔽₂ in the second-order form u(t+1) = f(u(t) on neighbours) + u(t−1), with f non-additive, on ℤ³. Let the record algebra be generated by the bits on a finite-index sublattice Λ′ at all ticks ≤ 0. Question: is it closed under U (two-sided), as in the A5 case?
- **Positive (closed).** This would carry the headline beyond A5 for sublattice bit records.
- **Negative (not closed).** A cocompact, past-closed record algebra that is not a factor would reopen plan §3's one-sided route beyond A5. It is the first candidate class in which δ_O < δ is possible under testability.

The Lean form is registered as a light-cone statement: the future bit u(1)₀ is a function of the recorded bits in some bounded past window. Two-sidedness for all sublattice bits follows from this by translation and induction [W]. For a fixed f and window, locality reduces it to a finite check.

```lean
abbrev Cfg := (Fin 3 → ℤ) → Bool
def nb : Fin 6 → (Fin 3 → ℤ) :=
  ![Pi.single 0 1, Pi.single 1 1, Pi.single 2 1, Pi.single 0 (-1), Pi.single 1 (-1), Pi.single 2 (-1)]
/-- Second-order rule `u(t+1) = f(u(t) on neighbours) xor u(t-1)`; the same formula runs it backward. -/
def step (f : (Fin 6 → Bool) → Bool) (u w : Cfg) : Cfg :=
  fun j => xor (f fun d => u (j + nb d)) (w j)
/-- `(u(-k), u(-k-1))` from `(u(0), u(-1)) = (x, y)`. -/
def pastSeq (f : (Fin 6 → Bool) → Bool) (x y : Cfg) : ℕ → Cfg × Cfg
  | 0 => (x, y)
  | k + 1 => ((pastSeq f x y k).2, step f (pastSeq f x y k).2 (pastSeq f x y k).1)
/-- The future bit `u(1)₀` is a function of the recorded bits on `sub` within radius `ρ`, at
ticks `-D..0`. -/
def FutureBitDetermined (f : (Fin 6 → Bool) → Bool) (sub : (Fin 3 → ℤ) → Prop) (ρ D : ℕ) : Prop :=
  ∀ x y x' y' : Cfg,
    (∀ k ≤ D, ∀ j, sub j → (∀ i, |j i| ≤ ρ) → (pastSeq f x y k).1 j = (pastSeq f x' y' k).1 j) →
    step f x y 0 = step f x' y' 0
/-- B2: are sublattice past records two-sided for the rule `f`? -/
def SublatticePastTwoSided (f : (Fin 6 → Bool) → Bool) (sub : (Fin 3 → ℤ) → Prop) : Prop :=
  ∃ ρ D, FutureBitDetermined f sub ρ D
```

Target: decide `SublatticePastTwoSided f (fun j => ∀ i, Even (j i))` for a named non-additive symmetric f (for example majority of the six neighbours), proving it, or proving its negation. For additive f (f = parity) it holds by the A5 certificate of §2, with ρ = 2 and D = 3; this is the control. The definitions above typecheck.

The exact computation for majority f was approved by the owner through the coordinating session. A negative answer needs a proof for every window, which is a paper or Lean argument, not a computation.

**Scope of the question.** `FutureBitDetermined` quantifies over every configuration, not over Haar-almost every one. A negative answer is topological: it does not by itself give δ_O < δ under Haar measure, which needs the failure on a set of positive measure. By compactness of {0,1}^{ℤ³} and continuity of the rule, determinacy of u(1)₀ by the whole sublattice past is equivalent to `SublatticePastTwoSided` for some finite (ρ, D) [W].

**Paper analysis (majority f, at least 4 of 6; records on 2ℤ³).** Write g_j(t) for the indicator that at least four neighbours of j are set at tick t. The records at an even site j give g_j(t) = u(t+1)_j xor u(t−1)_j for −D+1 ≤ t ≤ −1, and u(1)₀ = g_0(0) xor u(−1)₀ with u(−1)₀ recorded. So the question is whether the recorded bits on the window, which determine g on even sites at ticks −D+1…−1, fix g_0(0). The neighbours of an even site are face sites (one odd coordinate); a face site has two even and four edge neighbours, an edge site four face and two body neighbours, a body site six edge neighbours. While every even bit is 0, a face site is triggered only by all four of its edge neighbours. When no site is triggered at two consecutive ticks, the history has period 2 for all time; so an escape needs activity in the past, which may sit on the unrecorded sites inside the window.

**Exact finite computation (`calc/b2_majority.py`).** Both witnesses below are compared with the all-zero history, whose records vanish and whose u(1)₀ is 0. Their records vanish on all of 2ℤ³, so each refutes `FutureBitDetermined` for every radius at its depth. Controls: the all-zero history gives u(1)₀ = 0, and the simulator reverses exactly over 20 ticks.

| Witness | u(0), u(−1) | Records on 2ℤ³ zero at ticks | u(1)₀ |
|-|-|-|-|
| B4 | the six face sites ±e_k; the twelve edge sites ±e_a ± e_b | 0 … −4 (nonzero at −5) | 1 |
| B12 | 15 and 12 sites in {−1,0,1}³ off 2ℤ³, listed in the script | 0 … −12 (nonzero at −13) | 1 |

B4 was found by hand from the class structure above; B12 by a random search over odd-sublattice seeds. Since `FutureBitDetermined` at (ρ, D) implies it at every larger radius and depth, B12 gives the negation at every depth D ≤ 12 and every radius.

A survey of 1500 random odd-sublattice seeds in boxes of radius at most 3 (`--survey 7 1500 120`) gave 1128 that set an even bit within 120 ticks, 369 whose pair of consecutive configurations repeats first, and 3 that did neither within 120 ticks; these three stay in {−2,…,2}³ with no even bit set over the 120 ticks, and one of them is periodic with least period 120, so it never sets an even bit. Bounded odd-sublattice activity invisible to the records exists (the oscillator `OSC120` in the script, checked exactly: least period 120, no even bit in the period, support in {−2,…,2}³, some site triggered). A seed in the "repeat" class is itself a record-invisible periodic history for all time, since the pair map is a bijection; the survey does not record whether any site is triggered in it. Flipping one odd bit of u(0) within radius 3 of that oscillator, at each of 30 of its phases, gave no case in which an even bit is set at tick 1 and the records vanish on more than ticks 0 … −10 (exploratory scripts, not committed). These are statements about the cases computed only.

**Registered theorem (finite depth; not yet proved).** The statement typechecks with the definitions above.

```lean
/-- Majority of the six neighbours: at least four of them are set. -/
def maj (v : Fin 6 → Bool) : Bool := decide (4 ≤ (Finset.univ.filter fun d => v d = true).card)
theorem majority_not_determined_depth12 (ρ : ℕ) :
    ¬ FutureBitDetermined maj (fun j => ∀ i, Even (j i)) ρ 12
```

The intended proof evaluates the B12 witness pair, whose evolution involves finitely many sites over 13 ticks. It settles finite depth only. It does show that the additive control's window (ρ = 2, D = 3) does not carry over to majority f, nor does any window of depth at most 12. `SublatticePastTwoSided maj (fun j => ∀ i, Even (j i))` is open: the computation leaves both answers possible, and no witness family for unbounded depth is known; by a periodicity argument [W], a zero-comparator witness for the full past must have unbounded backward support, so bounded oscillators cannot supply one.

**Zero-comparator reduction [W].** A history with u(1)₀ = 1 and no even bit set at any tick t ≤ 0, compared with the all-zero history, refutes `FutureBitDetermined maj even ρ D` for every (ρ, D), so it gives `¬ SublatticePastTwoSided maj even`. It is a sufficient condition only: a negative answer could also come from two nonzero histories. Such a history exists iff zero-comparator witnesses B_D (records zero on the window of radius D at ticks 0…−D, u(1)₀ = 1) exist for every D. For the converse take a limit point in the compact space of pairs (u(0), u(−1)) of a sequence of B_D; each condition is closed (it involves finitely many sites) and the condition at D′ ≥ D implies the one at D, so the limit meets all of them. B4 and B12 are finite stages of this family.

**Bounded-support obstruction [W].** No such full-past witness has bounded backward support. If supp u(t) ⊆ B for all t ≤ 1, with B finite, the pair states s_t = (u(t), u(t−1)) for t ≤ 1 take finitely many values, so s_{t₁} = s_{t₂} for some t₁ < t₂ ≤ 1. The pair map is a bijection, so s_{t+P} = s_t for all t with P = t₂ − t₁. Then u(1) = u(1−P) with 1−P ≤ 0, and u(1−P)₀ = 1 is a nonzero record, a contradiction. So a finite-support witness spreads to infinity in the past.

### 8.3 Which is most likely to give a new result

**B2.**
- For A5 the answer is fixed by Cayley–Hamilton over the label module.
- For a non-additive f the labels do not form a module, and no corpus result decides the question either way.
- Both outcomes are substantive. A positive answer removes A5 from the headline for sublattice records. A negative answer exhibits the first admissible one-sided record class. Since the question is posed for every configuration, a negative answer bears on δ_O < δ under Haar measure only if the failure holds on a set of positive measure.

B1 is a cheap, sound, A5-free reduction but elementary. N1 is confirming.

**Proposed order:**
1. P2–P4, completing the principal statement.
2. B1, if approved, as the A5-free finite-volume reduction.
3. B2: paper analysis, then the exact light-cone computation if approved.

### 8.4 Registered next question: time-reversed glider search for B2 (not run)

The kernel proof of `majority_not_determined_depth12` is deferred (coordinator decision on review 3); the statement stays registered and unproved, with the exact computation as its evidence. The question registered here asks for a zero-comparator witness for the full past (§8.2) in certificate form. Nothing is run before approval.

**Reformulation [W].** Reverse time, v(s) = u(1−s); the rule is unchanged. A full-past witness is a history with:
- v(1) and v(2) zero on 2ℤ³;
- at least four of the six face sites ±e_k of the origin set in v(1), so v(0)₀ = 1;
- no bit on 2ℤ³ set in v(s) for every s ≥ 1.

While the even bits vanish, the odd-sublattice dynamics is autonomous, since a face site's even neighbours are 0.

**Certificate (glider form).** Odd data (v(1), v(2)) of finite support, a tick s₀ ≥ 2, a period P ≥ 1 and a translation w ∈ ℤ³ with w ≠ 0, such that:
- (C1) the pair (v(s₀+P), v(s₀+P−1)) is exactly the translate by w of the pair (v(s₀), v(s₀−1));
- (C2) no bit on 2ℤ³ is set in v(s) for 1 ≤ s ≤ s₀+P;
- (C3) for s₀ ≤ s < s₀+P, v(s) has no set bit on 2ℤ³ + w. Later configurations are translates of these by multiples of w, and the translates meet 2ℤ³ only through the classes 0 and w modulo 2ℤ³; (C2) covers the class 0;
- (C4) at least four face sites of the origin are set in v(1).

By (C1), v(s+mP) is the translate of v(s) by mw for s ≥ s₀ − 1 and m ≥ 0. With (C2)–(C3) no even bit is ever set for s ≥ 1, and (C4) gives u(1)₀ = 1. The case w = 0 cannot meet (C2)–(C3) together with (C4), by the bounded-support obstruction of §8.2.

**Search space and bounds.** The space of odd data is unbounded, so the search is a bounded random sample:
- Seeds: `numpy.random.default_rng(seed)` for seed = 0 … 19999.
- Seed data: radius r drawn uniformly from {1, 2, 3}, density d from U(0.15, 0.8). v(1) and v(2) are random on the sites of {−r,…,r}³ off 2ℤ³ at density d. Then four distinct face sites of the origin, drawn uniformly, are set in v(1).
- Evolution: forward in s up to s = 300, on an array cropped to the support with a margin of 2, re-cropped every tick. The run stops at the first even bit set for s ≥ 1, the outcome "trigger".
- Translation detection: at each tick the pair state is reduced to a canonical form (the support shifted to its componentwise minimum), and a canonical form seen before at s′ < s with offset w gives a candidate (s₀, P, w) = (s′, s − s′, offset difference). Candidates with w = 0 are recorded as "periodic".
- Cap: 60 minutes of wall-clock time on one core. If the cap is reached first, the seeds run are reported and the rest are not.

**Verification of a candidate.** An independent checker, which imports nothing from the search, rebuilds the history from (v(1), v(2)) on a fixed box, re-checks (C1)–(C4) and prints the certificate (supports, s₀, P, w).

**Controls.** Each must pass before any verdict is printed.
- Reversibility: the existing 20-tick check.
- Known non-gliders:
  - OSC120 must be classified "periodic" (w = 0) and never as a glider.
  - B12, reversed (v(1) = u(0), v(2) = u(−1)), must give "trigger" at s = 14, since the first nonzero record of B12 is at tick −13.
- Detector, positive control: a synthetic sequence of pairs built as exact translates of one pair must return its w and P.
- Checker, negative control: if one site of a translate is mutated, (C1) must fail.

**Decision rule (fixed before the run).**
- **Found** (a candidate passes the independent checker): `¬ SublatticePastTwoSided maj (fun j => ∀ i, Even (j i))`. B2 is answered negatively, for every configuration, by a finite certificate. A Lean proof is then worth its cost, and it would subsume depth 12.
- **Not found**: no conclusion. This is neither a positive answer nor evidence for one.

In either case a glider says nothing about failure on a set of positive Haar measure, so δ_O < δ under Haar measure is not addressed (§8.2, scope).

The counts of the outcomes "trigger", "periodic" and "none within 300" are reported as computed. Any record-free depth reached is reported as a finite stage only.

**Result of the registered run** (`calc/glider_search.py`, independent checker `calc/glider_check.py`, output `calc/glider_search_out.txt`; finite computation). All four controls and the checker's control passed. All 20000 seeds ran within the cap. Every seed had outcome "trigger" within 300 ticks; there were no "periodic", no candidate and no "none" outcomes. The largest record-free depth reached was ticks 0 … −18; this is a finite stage only. Verdict under the frozen rule: **not found**. This gives no conclusion and is not evidence for a positive answer. `SublatticePastTwoSided maj (fun j => ∀ i, Even (j i))` remains open.

### 8.5 Status of B2: parked (coordinator decision after the registered search)

`SublatticePastTwoSided maj (fun j => ∀ i, Even (j i))` is **open**. The evidence covers finite depth only:
- depth ≤ 12 by exact computation (B12);
- a record-free depth of 18 in the registered search, which is a finite stage only;
- no glider among the 20000 registered seeds.

The remaining step is one of two:
- a witness family of unbounded depth, whose past support is not periodic (§8.2, bounded-support obstruction);
- a positive window argument, which must handle arbitrary comparator pairs.

Any further search needs a new registration.

## 9. Necessity questions Q1 and Q2

These follow the owner's direction quoted in §7: test whether the principal theorem's hypotheses are necessary, and generalize beyond A5. Q1 and Q2 are registered in §9.1 and reported in §9.2.

### Q1. Can H-FREE be weakened to integrality, and is finiteness needed?

**Hypothesis tested.** H-FREE (`Module.Free`, `Module.Finite`; the [W] freeness instance) in `mem_of_symm_invariant` and `principal_oneSided`.

**Paper sketch [W].**
- If M is finitely generated over the commutative ring R, Cayley–Hamilton for finitely generated modules gives a monic q with q(φ) = 0. Write q(φ) = φⁿ + a_{n−1}φ^{n−1} + … + a₀ = 0 and multiply by φ^{−(n−1)}. This gives φ = −a_{n−1} − a_{n−2}φ⁻¹ − … − a₀φ^{−(n−1)}, so φ ∈ R[φ⁻¹].
- Hence every R-submodule closed under φ⁻¹ is closed under φ. The argument needs neither freeness nor a unit determinant.
- Without finite generation the statement fails. Take R a field, M = R[t^{±1}] and φ = multiplication by t. Then G = span{t^k : k ≤ 0} is closed under φ⁻¹ and not under φ. This is the single-site infinite past in label form.

**Positive answer** (`Module.Finite` alone suffices, kernel-checked). The factor conclusion of the headline then holds for every reversible additive cellular automaton whose label module is finitely generated over 𝔽_q[Λ′]. This covers any finite field alphabet, any number of time layers, any finite range and any dimension, with no freeness instance to supply. The [W] freeness step drops out of the model reading, and H-LIN reduces to a finite-generation check.

**Negative answer** (the weakening fails). Freeness, or the unit determinant, carries content beyond integrality, and the kernel would show where.

The counterexample half shows that finite generation, i.e. cocompact equivariance, cannot be dropped.

**Productivity test (fixed in advance).** It is a gem iff both hold:
- the kernel proves `principal_oneSided` with `[Module.Free R M]` removed (only `[Module.Finite R M]` kept);
- the kernel proves the counterexample showing that `Module.Finite` cannot be dropped.

Otherwise it is a non-gem. If only the weakening is proved, it is ELABORATING.

**Cheapest decisive first step.** A kernel lemma `mem_of_symm_invariant'` under `[Module.Finite R M]`, from Mathlib's Cayley–Hamilton for finitely generated modules (`LinearMap.exists_monic_and_aeval_eq_zero`), and the t-shift counterexample.

**Budget.** About two hours of Lean, in a new file. No computation.

**Limit.** It stays within additive rules (A5-type linearity). It removes the freeness hypothesis, not A5.

### Q2. Is H-RB ever satisfiable on a finite carrier?

**Hypothesis tested.** H-RB, against B1's finite-volume reduction, which left b ⊥ ker L open.

**Paper sketch [W].**
- Let the rule fix a translation-invariant configuration x₀, for example the all-zero configuration. Every additive rule does, and so does majority.
- Then 1_{x₀} is invariant under U and all translations, so L 1_{x₀} = (1 + 1 − ⅓·6) 1_{x₀} = 0.
- If b(x₀) ≠ 0, b has a component in ker L. By the finite-dimensional two-direction statement (plan §4), RB(C) then fails for every C. This includes the A5 binary cubic rule on every finite torus.
- For a factor record algebra 𝒜 with b ∈ 𝓡, as in B1: the conditional expectation commutes with U and the translations, so Z = E[1_{x₀} | 𝒜] lies in ker L ∩ 𝓡. Also ⟨b, Z⟩ = ⟨b, 1_{x₀}⟩ = ±2^{−2|T|} ≠ 0, where |T| is the number of torus sites and the carrier holds two ticks.
- This is an exact record-correlated escape with δ_O = δ = 0. Its correlation is c = ⟨b,Z⟩/‖Z‖ ≥ 2^{−|T|}.

So on finite carriers the one-sided route escapes exactly for every such rule, with correlation exponentially small in volume. The content of H-RB is then entirely its uniformity in volume. A grep of the corpus found no statement of this; the §A.19 search is not complete.

**Positive answer** (RB satisfiable on some finite carrier, against the sketch). This would refute the sketch.

**Negative answer** (as sketched). H-RB is unsatisfiable on every finite carrier with an invariant configuration and b(x₀) ≠ 0. B1's open remainder is then decided, negatively, for all such rules. The principal bound applies only in infinite volume. An observer-level statement that uses the bound at finite volume would need a volume-dependent replacement.

**Productivity test (fixed in advance).** It is a gem iff the kernel proves both of the following on a finite carrier, for any bijection with a fixed point x₀ commuting with the translations and any b with b(x₀) ≠ 0:
- RB(C) fails for every C;
- an exact escape exists in every factor record algebra containing b.

A fact strictly stronger than the plan's finite-dimensional equivalence would then be shown, and it constrains B1's remainder. Otherwise it is a non-gem.

**Cheapest decisive first step.** A kernel lemma on a finite type X:
- a bijection F, translations as a group action commuting with F, and a common fixed point x₀;
- L = F + F⁻¹ − ⅓ Σ T as operators on functions X → ℝ with counting measure;
- conclusion: L 1_{x₀} = 0, and ¬RB(C) for b with b(x₀) ≠ 0.

The record-algebra half follows by conditional expectation on a finite σ-algebra.

**Budget.** Two to three hours of Lean. No computation.

**Limit.** It decides finite volume only. Volume-uniform RB beyond A5 stays open, and no 3D torus beyond (ℤ/2)³ is small enough for exact computation of the zero-defect correlation.

### 9.1 Registered kernel statements (Q2 first, then Q1; under the owner's direction of §7)

Authorization relied on: the owner's direction recorded at #914 comment 7454308805 (owner `amaybaum`, given 2026-12-06T08:20Z): "Continue investigating the necessity of the hypotheses and possible generalizations beyond A5." The coordinator approved Q1 and Q2 under it.

Both questions proceed under the productivity tests and limits of §9. The statements below typecheck with `sorry` and are fixed before any proof. A statement that fails is reported with a counterexample and a proposed replacement, and it is not edited. Neither result adopts or retires A5.

**Q2** (new file `lean/FiniteCarrier.lean`).
- `not_RB_of_kernel` is the abstract step. A vector in the kernel of the law with nonzero correlation with b refutes RB(C) for every C.
- `finite_not_RB` is the finite-carrier instance, with these ingredients:
  - inner product: counting measure on a finite X, in `EuclideanSpace ℝ X`;
  - law terms: the permutation operators of bijections σ_i, f ↦ f ∘ σ_i⁻¹, with coefficients summing to zero. The binary cubic law has terms U, U⁻¹ and the six translations, with coefficients 1, 1 and −⅓ (six times).
  - common fixed point: x₀, for example the all-zero configuration;
  - target: b with b(x₀) ≠ 0.

  Uniform probability measure only rescales the inner product, which does not affect the negation.
- `factor_exact_escape` is the record half. K is a record subspace invariant under each law term and its inverse, i.e. a factor, and K contains b. The kernel vector is projected into K, giving an exact escape with δ_O = δ = 0, the same correlation, and no larger norm.

```lean
theorem not_RB_of_kernel {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {ι : Type*} [Fintype ι] (W : ι → E →L[ℝ] E) (a : ι → ℝ) (b v : E)
    (hv : ∑ i, a i • W i v = 0) (hbv : ⟪b, v⟫_ℝ ≠ 0) (C : ℝ) :
    ¬ ∀ lam : ℝ, 0 < lam → ∀ Z : E,
      ⟪b, Z⟫_ℝ ^ 2 ≤ C / lam * (‖∑ i, a i • W i Z‖ ^ 2 + lam ^ 2 * ‖Z‖ ^ 2)
theorem finite_not_RB {X : Type*} [Fintype X] [DecidableEq X] {ι : Type*} [Fintype ι]
    (σ : ι → X ≃ X) (a : ι → ℝ) (ha : ∑ i, a i = 0) (x₀ : X) (hfix : ∀ i, σ i x₀ = x₀)
    (b : EuclideanSpace ℝ X) (hb : b x₀ ≠ 0) (C : ℝ) :
    ¬ ∀ lam : ℝ, 0 < lam → ∀ Z : EuclideanSpace ℝ X,
      ⟪b, Z⟫_ℝ ^ 2 ≤ C / lam *
        (‖∑ i, a i • LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ (σ i) Z‖ ^ 2 + lam ^ 2 * ‖Z‖ ^ 2)
theorem factor_exact_escape {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (K : Submodule ℝ E) [K.HasOrthogonalProjection] {ι : Type*} [Fintype ι]
    (W : ι → E ≃ₗᵢ[ℝ] E) (hK : ∀ i, ∀ x ∈ K, W i x ∈ K) (hK' : ∀ i, ∀ x ∈ K, (W i).symm x ∈ K)
    (a : ι → ℝ) (v b : E) (hv : ∑ i, a i • W i v = 0) (hb : b ∈ K) :
    ∃ Z ∈ K, ∑ i, a i • W i Z = 0 ∧ ⟪b, Z⟫_ℝ = ⟪b, v⟫_ℝ ∧ ‖Z‖ ≤ ‖v‖
```

**Q1** (added to `lean/PastClosure.lean`).
- `mem_of_symm_invariant_finite` is `mem_of_symm_invariant` with `Module.Free` removed.
- `principal_oneSided_finite` is `principal_oneSided` with `[Module.Free R M]` removed and otherwise as registered in §7.1, E bound in place.
- `finiteness_needed` is the counterexample on the infinitely generated module ℤ →₀ ℚ over ℚ, with φ the shift.

```lean
theorem mem_of_symm_invariant_finite {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    [Module.Finite R M] (φ : M ≃ₗ[R] M) (G : Submodule R M) (h : ∀ x ∈ G, φ.symm x ∈ G) :
    ∀ x ∈ G, φ x ∈ G
theorem principal_oneSided_finite
    {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Module.Finite R M]
    {ι : Type*} [Fintype ι] (φ : ι → M ≃ₗ[R] M) (a : ι → ℝ) (G : Submodule R M)
    (htest : ∀ i, (∀ x ∈ G, φ i x ∈ G) ∨ (∀ x ∈ G, (φ i).symm x ∈ G))
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    (χ : M → E) (W : ι → E →L[ℝ] E) (hW : ∀ i w, W i (χ w) = χ (φ i w))
    (C : ℝ) (b : E)
    (hRB : ∀ lam : ℝ, 0 < lam → ∀ Z : E,
      ⟪b, Z⟫_ℝ ^ 2 ≤ C / lam * (‖∑ i, a i • W i Z‖ ^ 2 + lam ^ 2 * ‖Z‖ ^ 2)) :
    let K := (Submodule.span ℝ (χ '' (G : Set M))).topologicalClosure
    ∀ F ∈ K, K.starProjection (∑ i, a i • W i F) = ∑ i, a i • W i F ∧
      ⟪b, F⟫_ℝ ^ 2 ≤ 2 * C * ‖F‖ * ‖K.starProjection (∑ i, a i • W i F)‖
theorem finiteness_needed :
    ∃ (φ : (ℤ →₀ ℚ) ≃ₗ[ℚ] (ℤ →₀ ℚ)) (G : Submodule ℚ (ℤ →₀ ℚ)),
      (∀ x ∈ G, φ.symm x ∈ G) ∧ ¬ ∀ x ∈ G, φ x ∈ G
```

### 9.2 Results (kernel-checked)

Every registered statement of §9.1 is proved exactly as registered. No `sorry` remains, and each theorem depends only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`).

**Q2 (`lean/FiniteCarrier.lean`).**
- `not_RB_of_kernel`: with Z = v and λ = ⟨b,v⟩²/(2(|C|‖v‖²+1)), the RB inequality would give ⟨b,v⟩² < ⟨b,v⟩².
- `finite_not_RB`: v is the indicator of x₀. Each permutation operator fixes it, so a law with coefficient sum 0 annihilates it, and ⟨b, v⟩ = b(x₀).
- `factor_exact_escape`: the projection onto a subspace invariant under a linear isometry and its inverse commutes with it (`starProjection_comm`). Hence Z = P v has zero law defect, the same correlation and no larger norm.

Consequence: on every finite carrier, RB(C) fails for every C for any target with b(x₀) ≠ 0, whenever the law terms are bijections with a common fixed configuration x₀ and the coefficients sum to zero. The binary cubic rule satisfies these hypotheses (the all-zero configuration, coefficients 1 + 1 − 6·⅓ = 0), and so does the second-order majority rule. In every factor record subspace containing b there is then an exact escape with δ_O = δ = 0. For a ±1 target under the uniform probability measure on a carrier of two ticks over |T| sites, ⟨b, Z⟩ = ±2^{−2|T|} and |⟨b, Z⟩|/‖Z‖ ≥ 2^{−|T|} [W, arithmetic].

For every such rule and target, b is not orthogonal to ker L, so B1's remainder is decided: an exact escape exists. As an exact hypothesis, H-RB has no instance on these carriers. A finite-volume form of the bound would need a volume-dependent replacement (for example, RB for b with its ker L component removed, uniformly in volume), which is not addressed. Volume-uniform RB beyond A5 is not addressed.

Productivity test (§9, Q2): met, so this is a gem. Classification: ELABORATING. PLAN §4 already reduces finite-dimensional RB to b ⊥ ker L and places its volume uniformity in C, and LAW's A2 analysis already uses ker L on torus orbits. The result adds an explicit kernel vector for every rule with a common fixed configuration and an exact escape in every factor, and it closes B1's finite-volume remainder for these rules, including on the cubic-torus counting law.

**Q1 (`lean/PastClosure.lean`, section FiniteGeneration).**
- `mem_of_symm_invariant_finite`: Cayley–Hamilton for finitely generated modules (`LinearMap.exists_monic_and_aeval_eq_zero`). If the monic p has degree 0, the module is trivial. Otherwise, multiplying p(φ) = 0 by φ⁻¹^(n−1) writes φ as a polynomial in φ⁻¹.
- `invariant_of_testable_finite` and `principal_oneSided_finite`: the assembly of §7.1 with `[Module.Free R M]` removed.
- `finiteness_needed`: the shift on ℤ →₀ ℚ, with G the functions vanishing on the positive integers. G is closed under the inverse shift and not under the shift (the delta at 0 moves to 1).

Consequence: H-FREE reduces to finite generation of the label module over the translation ring. Freeness is not used. Finite generation cannot be dropped from the closure step (`finiteness_needed`, an abstract counterexample over ℚ; its lift to the headline's conclusion on ℓ²(ℤ) is [W]). Within the model class it is automatic for finite-index Λ′, and the model-level necessity is cocompactness (§8.1 N1, deferred). For the binary cubic rule, finite generation of 𝔽₂[ℤ³]² over 𝔽₂[Λ′] for finite-index Λ′ is a paper derivation, not formalized; so is the extension of the factor conclusion to other reversible additive rules with finitely generated label modules. A5 is unchanged: the result stays within additive rules.

Productivity test (§9, Q1): met, so this is a gem. Classification: ELABORATING. It removes the freeness hypothesis from the kernel statement and shows that finite generation cannot be dropped from the closure step. In the model, freeness and finite generation follow from the same coset basis, so the model reading gains no scope.

## 10. Stage report (thread paused)

1. **Principal one-sided theorem (A5-scoped).** A record label group that is equivariant under a finite-index sublattice and closed in one direction under each law term is invariant under every law term. Hence δ_O = δ, and Part I's bound applies under RB. It is kernel-checked in abstract form, in its finite-generation form `principal_oneSided_finite`. The model reading is conditional on finite generation of 𝔽₂[ℤ³]² over 𝔽₂[Λ′] and on the linear label action, both paper derivations not formalized (§7, §9.2).
2. **Necessity.**
   - CE7 (finite depth) shows that past closure is needed.
   - CE8 (the depth-2 window on 2ℤ³) shows that testability is needed.
   - `finiteness_needed` shows, at lemma level, that finite generation cannot be dropped from the closure step.
   - The model-level form, cocompactness (N1), is deferred.
3. **Finite volume.** B1 makes every testable record σ-algebra a factor on a finite carrier. Q2 then gives, for every rule whose law terms share a fixed configuration (zero-fixing rules, such as the binary cubic and majority rules), an exact escape and no instance of RB(C). The finite-volume route therefore gives no bound for these rules. Any A5-free result needs infinite volume or a volume-dependent replacement.
4. **B2.** It is open (§8.5).

**Candidate next question (not started).** On the A5 cubic torus of side N, does b − P_{ker L_N} b satisfy RB(C) with C independent of N, and does ‖P_{ker L_N} b‖ → 0? This would decide whether the principal bound has a finite-volume form on the framework's finite representative. It is to be opened as an Issue once GitHub writes resume.
