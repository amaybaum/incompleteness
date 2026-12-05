# Independent result review: EMERGENT-LIN (#1049), EL-RESULT.md at `d0e5b8bd`

**Reviewer.** Independent, non-author agent. I reviewed the plan (`EL-REVIEW.md`) and wrote none of
the result.
- **Object.** `verification/programmes/substratum/emergent-lin-1049-20261201/` at `d0e5b8bd` on
  `research/emergent-lin-1049-20261201`: `EL-RESULT.md`, `c1_regime.py` and `c1_output.txt`. The
  plan executed is draft 1.1 at `f072db0f`.
- **Scope of the commit.** The branch adds only these files and the plan and audit, under the
  unit's directory. Nothing outside it changes.
- **Method.** Read-only, except one permitted replay of C1. No GitHub writes. `AGENTS.md` was read
  from `main`.
- **Replay.** `python3 -I c1_regime.py` (stdlib only; 3 min 30 s on 4 cores) reproduced
  `c1_output.txt` byte for byte. Both the committed and the replayed output have SHA-256
  `d9656fd07d1fa02b0509668a9482cd7587559b72aee4f5a924a92c43da05de01`. The script's SHA-256,
  `a508f717…`, matches the record.

## Verdict: ACCEPT WITH NITS

Every rendered verdict follows the plan's fixed rules. The hand-checked derivations are correct.
The C1 controls that bear on verdicts genuinely pass. The KA-1b failure voids nothing. Stopping Q4
was the right call.

Two points need stating in the record before it is used:
- the consequence of C1's profile instantiation for what "ℓ" means on a torus of side 32 (E1);
- the proposed Q4 fix, which holds at K = 1 but needs one more condition for K ≥ 2 (E2).

The rest are nits.

## 1. Hand checks of the verdicts

- **Q1, Theorem 1: correct.**
  - Two box states that differ by one readout unit at site k give φ(t+1) − φ′(t+1) = hLe_k ∈ hℤ,
    so ℓ_ik ∈ ℤ.
  - Centre-freedom gives ℓ_ii = 0, and the nearest-neighbour range gives ℓ_ik = 0 for non-neighbours.
  - O_h transitivity on the neighbours, together with translation invariance of L, gives a single
    value a. So on the box the rule is integer-affine in readout coordinates.
  - L̂(0) = 2d·a ≠ 2 for d ≥ 2.
  - The edge case (coarser increments g allow a ∈ (1/g)ℤ) is correctly put outside the theorem.
  - NEGATIVE-SCOPED with H-READ carried is the rule's output. Nit: the box about a stationary
    background is H-WIN's preparation, so carry H-WIN too.
- **Q2-F, Lemma 2: correct.**
  - Take g = (3/(4A)) sin x₁, which is admissible. Its rounding takes values in {−1, 0, 1}.
  - At the last 0-site before the step up, the axial neighbours are 0 and 1 and the transverse
    neighbours are 0, so Σ = 1 and |D| ≥ 1/3.
  - η ≥ ℓ²/(3A) ≥ 2ℓ²/(3q) in the window.
  - The witness is a sub-unit-amplitude member of the class. That is legitimate under the plan's
    supremum definition, and C1 shows δ = 1/3 at full amplitude on P1, P2 and P4 as well.
  - Correctly labelled elaborating.
- **Q2-R, Theorem 5: correct.**
  - ⌊(s+1)/3⌋ − s/3 ∈ {0, ±1/3}, so η = ℓ²/(3A) exactly on 𝒫_smooth inside the window.
  - Lemma 3 (Duhamel): e(0) = e(1) = 0 and e(t) = Σ_{s=1}^{t−1} U_{t−1−s}(L/2) D(s). I checked
    t = 2, 3 by hand. |U_n(cos ω)| ≤ n + 1 with L̂ ∈ [−2, 2], and Σ(t − s) = t(t−1)/2. So
    τ(T) ≤ δ_abs T(T−1)/(2A) = T(T−1)/(6A).
  - The region bounds (ℓ² ≤ 0.3A, T(T−1) ≤ 0.6A) follow.
  - The class-level window extent is honestly named as a gap. REGIME-PROVED is stated "in the form
    stated", with that gap. Acceptable.
  - Theorem 6 (H-ARCH): T(T−1) ≤ 3ℓ² + √3ℓ for T = ⌈ℓ√3⌉. Correct.
- **Q3, Theorem 9: correct for all three members.**
  - On the axis wave, the transverse neighbours equal the centre. At monotone sites the neighbours
    sort as y₋, y_i ×4, y₊.
    - j = 1: F = y₊ + y₋, so D = (2/3)Δ₁y.
    - j = 2, 3: F = 2y_i, so D = −(1/3)Δ₁y.
  - Δ₁y = −4A cos(n/ℓ) sin²(1/(2ℓ)) + ρ, with |ρ| ≤ 2. Near n/ℓ ≈ π/3 this gives
    η ≥ c_j(1/2 − 2ℓ²/A).
  - The case split is right:
    - ℓ²/A ≥ 1/10: Lemma 2's floor gives η ≥ 1/30;
    - ℓ²/A < 1/10: η ≥ 0.3c_j ≥ 1/10 − O(1/ℓ);
    - A/ℓ < 4: Lemma 2's floor gives η > ℓ/12.
  - So η is bounded below along every family, and NOT-EMERGENT is the rule's output. The contrast
    with R_q (η → 0 under H-ARCH) is what makes the class result meaningful, and it is carried.
- **Q5a, Lemma 11: correct for the action used.**
  - O_h acting by permutation on the six directions has three orbitals (same, opposite, adjacent).
    So the commutant is spanned by I, Q and Adj, with integer coefficients for an integer coupling.
  - 6 = A1 ⊕ E ⊕ T1. Q = +1 on A1 and E and −1 on T1. Adj = 4, −2, 0 on A1, E, T1.
  - The eigenvalues are therefore α + γ + 4β, α + γ − 2β and α − γ. A1 = 2 forces E = 2 − 6β, so
    β = 0.
  - Nit: plan §4 names "the signed-permutation representation of the six-link carrier"; the lemma
    uses the unsigned permutation action. That is the action giving (3,2,1) at SM:56 and :114. Record
    the choice as a deviation and note that a signed action has a different commutant. INCONCLUSIVE,
    with the scoped obstruction, is correct.
- **Q5b member: correct.**
  - F_i = αΣx_j + (q/2)Σψ(x_j), with α ≡ 3⁻¹ (mod q).
  - On a torus of side ≥ 3 each site is a neighbour of exactly six sites, so
    ΣF = 6αΣx + 3qΣψ ≡ 2Σx.
  - With ψ = [v = 1], F(0) = 0, and v ↦ (q/2)[v = 1] fails additivity at 1 = 3 + (−2) for q ≥ 8. So
    F is neither additive nor affine.
  - DECIDED-ADMITS-NONLINEAR for even q with 3 ∤ q, and OPEN for odd q, is the rule's output. The
    scoped consequence ("does not select linearity at q = 2^16") is correctly limited.
- **Q4a, the 3 ∤ m bound (Proposition 10): correct.**
  - |E ω^ρ| = 1/m for m ≢ 0 (mod 3), so |E ω^S| = m⁻⁶.
  - |P₂ − P₁| ≤ (2/√3)|E ω^S|, so |E r| ≤ (2/(3√3))m⁻⁶.
  - It is stated as a result, not a verdict. Correct.
- **Hypotheses carried:** stated per verdict in §1, and consistent with plan §3, apart from the Q1
  nit above.

## 2. C1 controls

- **The controls that bear on verdicts pass genuinely.** These are PC-1 (REAL: δ = τ = 0), Lemma
  3's bound as a pipeline control, KA-1 (δ ∈ {0, 1/3} in window cells, no R_q wrap), SC-1 (S2 on
  the axis waves η > 1/10), the Theorem 9 instance and the Lemma 4 instance (five frozen cells).
- **KA-1b's failure voids nothing.** It was the writer's per-instance expectation, not a plan
  control. Its failure comes from a wrong expectation, not from a pipeline defect: on P3,
  Σ = 3(y₊ + y₋), so the rounding is exact. The plan's KA-1 is the class-level value δ_abs = 1/3,
  which is reproduced on P1, P2 and P4. The disclosure, and leaving the script unchanged, are right.
- **E3 (minor).** PC-3 and NC-1 to NC-3 pass, but every cell of LIN, S1, X-NL and S4 wraps at their
  recorded background c = 0, so η > 1/10 follows from the wrap. They do not test η's
  discrimination. No verdict rests on them: their known answers are decided on paper (§7 of the
  result), and SC-1 is the discriminating control. Say this in §10.2.
- **The two instantiation choices are acceptable as choices, but one consequence must be stated
  (E1).**
  - The backgrounds (c = q/2 for R_q and T_os; recorded backgrounds otherwise) follow the plan's
    "at its recorded background".
  - The profiles use the largest admissible coefficient a = c₀⁻³, with c₀ = 2πℓ/32.
  - On a torus of side 32 with ℓ ≥ 8, 𝒫_smooth's derivative bound cannot hold a unit-amplitude wave:
    the lattice wavelength is 32 for both ℓ = 8 and ℓ = 16 (k = 2π/32, `c1_regime.py:53–68`).
  - The two ℓ values therefore run the same lattice waveform at amplitude factors (2/π)³ ≈ 0.26 and
    π⁻³ ≈ 0.032. C1's ℓ-dependence (η = ℓ²/(3A)) comes from the normalization, not from wavelength,
    and its cells give no instance support for wavelength scaling.
  - This is a plan-level sizing inconsistency, which my F10 check of the plan's C1 did not catch.
    It does not affect any verdict, since C1 is instance support only. State it in §10.1 next to
    instantiation 1.

## 3. The diagonal sector

The observation is correct and correctly scoped.
- On fields that depend only on s = n₁ + n₂ + n₃, each site's neighbours are y(s+1) three times and
  y(s−1) three times.
- R_q's rounding, max + min and every symmetric pair then equal y₊ + y₋ = (1/3)Σ. The sector is
  invariant under any translation-invariant rule.
- The record states that it fails N1 (the fields are not freely preparable), that it does not
  contradict Theorem 9 (η is a supremum over a class containing the axis waves), and that it is an
  observation, not an EE verdict. All correct.
- Nit: say "every O_h-symmetric rule whose value on (y₊³, y₋³) is y₊ + y₋". S1 (the maximum) is a
  symmetric rule that is not exact there.

## 4. Q4: the defect and the fix

- **The defect is confirmed.** Under the plan's literal §2.6 reading, φ(t+1) is the conditional
  mean given the realized z(t+1).
  - Given the history up to t, X(t+1) ranges over m consecutive integers as ρ(t−1) varies. So it
    straddles two coarse cells unless it is aligned, and z(t+1) is not determined.
  - φ(t+1) then takes several values, while Lφ(t) − φ(t−1) is fixed. So the literal ME cannot hold
    at ε₁ = 0, against Q4a.
  - Rendering under either reading would change the rule after approval. Stopping and putting it to
    the owner was correct.
  - The record attributes the defect to the writer's R1 edit (draft 1.1), which dropped the outer
    conditional expectation that draft 1 had. That attribution matches the draft-1 text I
    re-reviewed.
- **E2 (moderate; to include in the owner question). The tower-property reading is the right fix at
  K = 1, but is not sufficient for K ≥ 2.**
  - E[φ(t+1) ∣ z≤t] = E[X(t+1) ∣ z≤t]/m. Hermite's identity gives the linear relation with
    E[X(t) ∣ z≤t] and E[X(t−1) ∣ z≤t].
  - φ(t−1) is defined by conditioning on the history up to t − 1 only. At the first step, H-DITHER
    makes ρ(t−1) independent of z(t) given z(t−1), so the two agree and ε₁ = 0.
  - For K ≥ 2 they differ in general, because z(t) carries information about earlier residuals. The
    defect then picks up a smoothing term, E[X(t−1) ∣ z≤t] − E[X(t−1) ∣ z≤t−1], which is not
    rounding error.
  - Recommended reading for the owner: measure ME as E[X(t+1) − L X(t) + X(t−1) ∣ z≤t]/m, with
    every term conditioned on the same coarse history. This equals E[r(S(t)) ∣ z≤t]/m, which is
    exactly the residual-law question Q4b asks.

## 5. Productivity

GEM holds under the fixed rule, mainly on two grounds:
- item (iv), Q5b's explicit nonlinear conserving member at q = 2^16;
- item (ii), Q2-R's explicit finite-q bounds for a rule outside `AFF_*`, and Q2-A under H-ARCH.

Item (i), the integer-affine form, is pre-registered as counting, but it is a short strengthening.
The record already treats item (iii) as thin and does not rely on it. The NOT-EMERGENT class result
(Theorem 9) is a genuine result but is not among the gem items. That is correct under the rule.

## Findings

- **E1 (moderate; disclosure).** State that C1's ℓ ∈ {8, 16} run the same lattice wavelength (32)
  at different amplitude factors, so C1 gives no instance support for wavelength scaling (§2).
- **E2 (moderate; owner question).** Add the K ≥ 2 condition to the proposed Q4 reading: condition
  every term on the same coarse history (§4).
- **E3 (minor).** The negative and LIN controls in C1 pass through the wrap exclusion. Say so (§2).
- **E4 (minor).** Record Lemma 11's use of the unsigned permutation action as a deviation from the
  plan's "signed-permutation" wording, with its scope (§1).
- **E5 (nit).** Carry H-WIN for Q1 (§1).
- **E6 (nit).** The standing says "the coordinator has said no further review will follow" and
  "Independent review: none". Plan §13 requires one result review before any landing request, and
  this is that review. Correct the standing line.
- **E7 (nit).** Narrow the diagonal-sector wording to rules whose value on (y₊³, y₋³) is y₊ + y₋
  (§3).
