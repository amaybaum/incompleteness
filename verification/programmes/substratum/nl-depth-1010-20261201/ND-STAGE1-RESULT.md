# NL-DEPTH (#1010): Stage 1 result (paper work)

## 0. Standing

- **What this is.** The Stage 1 execution record of `ND-PLAN.md` draft 2.1 (PR #1699 at `6a5ae457`, byte-identical to the
  reviewed draft). It is model-written, and the independent result review (plan §8, Stage 4) is still outstanding. It adopts no premise
  and edits no manuscript.
- **Authorization.** `amaybaum`, #1010 comment 7311650916 (2026-12-01T12:47:27Z), quoted: "Execute NL-DEPTH Stage 1. Defer
  Stage 2 computations, including assessment of Lemma RED." and "No new universal physical premise is adopted."
- **What was done.** Paper derivations only, following plan §8 Stage 1, items 1–6. No script was run, and no Stage 2
  computation was made. The only arithmetic was the evaluation of three numerical constants quoted below
  (log₂(3 + 2√2), log₂((3 + √5)/2), and one bound at m = 4). Lemma RED is neither proved nor used. No bound below relies on
  its coarse/deep independence argument.
- **Sources.** Read on `main` at `29e3f44b1e624b66fa7e289b5e11afb80cd2019d`. `main` has since moved to `2bfc5671`, and
  `git diff` shows no change to any path cited here. No EMERGENT-LIN result exists yet: PR #1698 holds only its audit,
  plan and review.
- **Layer tags.** [P-here] paper derivation in this record, not yet independently reviewed; [P-main] or [EA-main] on
  `main` with its own status; [EC-main] exhaustive computation on `main`.
- **Prior.** Unless stated otherwise, every statement is under the plan's reference prior, which is not adopted (plan §3):
  Haar measure on (ℝ/ℤ)^S for L-amp, and uniform measure on finite truncations. δ = 1/16. Each conclusion carries this
  prior.

## 1. Headline (labels from plan §7)

| Target | N1 (L-dig) | N2 (d = 3, L-amp) | N3 (R_q) | Per target |
|-|-|-|-|-|
| EL (Q2a, attribution) | control | COEXISTS by the attribution rule if EMERGENT-LIN finds linearity; otherwise nothing to attribute | INCONCLUSIVE (EMERGENT-LIN records not yet available) | INCONCLUSIVE |
| MEM (Q3) | ABSENT (M_k = 0, proved) | INCONCLUSIVE (α = 1, integer stencil; Haar. NCR proved; M_k > 0 and TV access not shown on paper) | INCONCLUSIVE (Stage 2 deferred) | INCONCLUSIVE |
| COH (Q4) | ABSENT | ABSENT | ABSENT | NEGATIVE-SCOPED, forced by the plan's readout (§5); it neither supports nor counts against level interaction; see finding F-COH |
| PROT (Q5) | control (τ = ∞) | (α = 1, integer stencil; Haar) Q5a ABSENT for m ≥ 6 (protection horizon only linear in the depth gap; for m ≤ 5 only its lower bound is proved); Q5b INCONCLUSIVE | INCONCLUSIVE (no limit dynamics; Q5b has no candidate form) | INCONCLUSIVE |

The MODEL-ONLY members, Z0 and N2-1D, are reported in §3–§6. N2-1D has a protection horizon exponential in the depth
gap, labelled COEXISTS (MODEL-ONLY). Its level-preserving control protects for all time.

Unit verdict at the Stage 1 checkpoint is the four labels: EL INCONCLUSIVE, MEM INCONCLUSIVE, COH NEGATIVE-SCOPED (for the
Q4 readout only; forced by the (xiii) copy structure, so it neither supports nor counts against level interaction), PROT INCONCLUSIVE. EXPLAINS was reached for no pair.

**Two findings for the owner.**
- **F-COH (the plan's Q4 readout).** Q4 fixes a readout of one bit of the current slice. Under that readout every rule in
  the second-order (xiii) form gives an entanglement-breaking one-step channel, interacting or not (§5). The ABSENT labels
  therefore say nothing about level interaction. A readout that includes both slices of the visible site, as in Main
  Corollary 1, is the meaningful variant. Changing the readout is an amendment for the owner, and it is not made here.
  A two-slice one-bit readout has a visible alphabet of 4, so its Choi state is 4 ⊗ 4. There the Peres–Horodecki
  criterion decides only the non-EB direction (a negative partial transpose suffices), and an EB negative needs an
  explicit measure-and-prepare decomposition. The amendment should state this, or name a two-valued function of both
  slices for which the 2 ⊗ 2 criterion is exact.
- **F-PROT (E2 for the protection horizon).** By the D-PROT identity, an interacting rule always protects less than its
  level-preserving control. So EXPLAINS is unreachable for Q5a by construction. Only COEXISTS or ABSENT can occur, and
  Q5b (selective protection) is the only route to EXPLAINS on this target. This is recorded, and it changes no label.

## 2. Q0: prerequisites [P-here]

**Q0.1 Compactness lemma (L-dig, L-prod).**
- *Hypotheses.* X = lim← X_n is a compact inverse limit of finite discrete spaces. f : X → A is continuous into a finite
  discrete A.
- *Statement.* f = f_N ∘ p_N for some N.
- *Proof.* This is `ANALYSIS.md`'s argument, checked. Each fibre f⁻¹(a) is clopen and hence compact. It is covered by
  finitely many cylinders p_{n_x}⁻¹(B_x) inside it. N, the maximum depth over the finitely many fibres, works, and f_N is
  defined on p_N(X). ∎
- *Corollary.* If φ is continuous, each finite horizon has a finite depth bound, the maximum over t ≤ K.
- *Applies to.* Every rule that defines a continuous map on the limit: N1, P1 and Z0 on ℤ_p; B1, B2 and FIXED-SCALE-1 on
  L-prod. For ℤ^d with a finite-range rule, φ is continuous in the product topology.
- *Does not apply to.* L-amp, where digit readouts are discontinuous on ℝ/ℤ.

**Q0.2 Channel formula.**
- *Hypotheses.* A permutation φ(i, η) = (V(i, η), H(i, η)) on a finite visible × hidden set, and U its permutation
  unitary.
- *Statement.* Φ(|i⟩⟨i′|) = Tr_H[U(|i⟩⟨i′| ⊗ I/h)U†] = h⁻¹ Σ_η [H(i, η) = H(i′, η)] |V(i, η)⟩⟨V(i′, η)|.
- *Proof.* I/h = h⁻¹ Σ_η |η⟩⟨η|. U maps |i, η⟩ to |V(i, η), H(i, η)⟩, and the partial trace leaves
  ⟨H(i′, η)|H(i, η)⟩. ∎
- *Direction.* Only the forward direction is used: coherence between i and i′ survives only on hidden inputs where the
  hidden outputs coincide.

Lemma RED (plan §8) is not addressed (owner deferral).

## 3. Q1: classification of level interaction

### 3.1 Two general bounds for linear rules on L-amp [P-here]

**Setting.**
- φ is an integer-coefficient linear (xiii) rule on (ℝ/ℤ)^S, with S the coordinates of both slices of the sites in the
  graph cone. It is a continuous group automorphism, so it preserves Haar measure.
- a^{(i)}(t) ∈ ℤ^S is the row of the t-step integer matrix M_t for output coordinate i.
- Resampling the levels ≥ n (n ≥ m) replaces x by x + Δ, with Δ_j = r′_j − r_j, where r_j and r′_j are i.i.d. uniform
  on [0, 2^{−n}).
- Then φ^t(x + Δ) = y + z, with y = φ^t x and z = M_t Δ computed in ℝ^S before reduction mod 1.

**Lemma U (upper bound).**
- *Statement.* P(π_m^R ∘ φ^t changes) ≤ Σ_{i∈R} 2^{m+1−n} ‖a^{(i)}(t)‖₁. Hence
  d^μ_R(m, t; 1/16) ≤ m + 5 + ⌈log₂ Σ_{i∈R} ‖a^{(i)}(t)‖₁⌉.
- *Proof.*
  - |z_i| < ‖a^{(i)}(t)‖₁ 2^{−n} deterministically.
  - If y_i and y_i + z_i lie in different level-m cells, then y_i is within |z_i| of the boundary set 2^{−m}ℤ/ℤ.
  - y is Haar-distributed (invariance), so y_i is uniform, and P(dist(y_i, 2^{−m}ℤ) < ε) ≤ 2^{m+1}ε.
  - Apply a union bound over i ∈ R.
  - The right-hand side decreases in n, so the monotone clause of d^μ holds. ∎
- *Independence.* No independence between y and z is used.

**Lemma L (lower bound).**
- *Hypotheses.* m ≥ 4. Some i ∈ R has ℓ := log₂(‖a^{(i)}(t)‖₂/√6) with ⌊ℓ⌋ ≥ 1.
- *Statement.* d^μ_R(m, t; 1/16) ≥ m + ⌊ℓ⌋.
- *Proof.*
  1. Δ_j is triangular on (−2^{−n}, 2^{−n}), with E Δ² = 2^{−2n}/6 and E Δ⁴ = 2^{−4n}/15 < 3(E Δ²)². Hence
     s² := E z_i² = 2^{−2n}‖a^{(i)}‖₂²/6 and E z_i⁴ ≤ 3s⁴.
  2. Paley–Zygmund on z_i² gives P(z_i² ≥ s²/4) ≥ (3/4)²/3 = 3/16. Chebyshev gives
     P(|z_i| > 1 − 2^{−m}) ≤ s²/(1 − 2^{−m})².
  3. If 2^{−m} ≤ |z_i| ≤ 1 − 2^{−m}, then dist(z_i, ℤ) ≥ 2^{−m}, so the level-m cell of y_i changes, whatever y_i is. No
     law of y_i is used.
  4. Take n₀ = m − 1 + ⌊ℓ⌋ ≥ m. Then s² ∈ [2^{2−2m}, 2^{4−2m}), and
     P(change) ≥ 3/16 − 2^{4−2m}/(1 − 2^{−m})².
  5. At m = 4 this is 3/16 − 0.0711 = 0.1164 > 1/16, and the margin grows with m.
  6. The bound fails at n₀, so d^μ ≥ n₀ + 1. ∎
- *Scope.* For m ≤ 3 only Lemma U is proved, so every growth statement below is a two-sided statement for m ≥ 4 and an
  upper bound for m ≤ 3.

On a finite truncation (2^{−N}ℤ)/ℤ, both lemmas hold with corrections of order 2^{−(N−n)}. These come from the
discreteness of r and of y_i, with P(dist < ε) ≤ 2^m(2ε + 2^{−N}). They are not needed for the classification below,
which is stated on ℝ/ℤ.

### 3.2 Row growth for the listed linear rules [P-here]

| Rule | t-step row | Growth of ‖a‖₁, ‖a‖₂ |
|-|-|-|
| Z0, a = 0 | x(t) = ±x(0) or ±x(−1) | bounded. Readouts change only on the boundary event [2^m x ∈ ℤ], of Haar measure 0, so d^μ = m exactly |
| Z0, a = 1 | φ⁶ = id; entries in {0, ±1} | bounded; d^μ ≤ m + 6 (Lemma U) |
| Z0, a = 2 | x(t) = (t + 1)x(0) − t x(−1) | ‖a‖₁ = 2t + 1, ‖a‖₂ = ((t + 1)² + t²)^{1/2}: logarithmic |
| Z0, a = 3 | x(t) = F_{2t+2} x(0) − F_{2t} x(−1) (Fibonacci) | ~ λ^t with λ = (3 + √5)/2: linear, at log₂ λ ≈ 1.388 bits per step |
| N2-1D on ℤ | impulse response of x(0): ones on {−t, −t+2, …, t}; of x(−1): minus that at t − 1 | ‖a‖₁ = 2t + 1 and ‖a‖₂ = (2t + 1)^{1/2} exactly: logarithmic |
| N2-1D on a ring of L sites | the sum of x(0)-coefficients is U_t(1) = t + 1; Parseval with \|U_t(cos k)\| ≤ t + 1 | (t + 1)/√L ≤ ‖a‖₂ and ‖a‖₁ ≤ √L (2t + 1): log₂ t + O(log L) |
| N2, d = 3, on ℤ³ or a torus | the sum of x(0)-coefficients is U_t(3) (k = 0 mode, x(t+1) = 6x(t) − x(t−1)); support within the radius-t cone; Parseval with sup_{\|c\|≤3} \|U_t(c)\| = U_t(3) | U_t(3)/(2t + 1)^{3/2} ≤ ‖a‖₂ and ‖a‖₁ ≤ 2(2t + 1)^{3/2} U_t(3); U_t(3) ~ λ^{t+1}/(4√2) with λ = 3 + 2√2: linear, at log₂(3 + 2√2) ≈ 2.543 bits per step |

### 3.3 Q1 entries

| Pair | Worst-case d (L-dig, L-prod) or K-SAT (L-amp) | Typical depth d^μ(m, t) | Limit dynamics | Status |
|-|-|-|-|-|
| N1 / L-dig | level-preserving, d = m | = m | on ℤ_2^Λ (NATIVE-PADIC-1) | [EA-main] |
| P1 / L-dig | level-preserving | = m | on ℤ_2^Λ (integer polynomial, continuous) | [EA-main] |
| N2 / L-amp (d = 3, α = 1, integer stencil; Haar prior) | saturates at t = 1 (K-SAT) | m + t·log₂(3 + 2√2) + O(log t): two-sided for m ≥ 4, upper bound for m ≤ 3 | automorphism of (ℝ/ℤ)^{2Λ} | positive entry [P-here] |
| N2-1D / L-amp | saturates (K-SAT) | m + Θ(log₂ t) on ℤ: between ½ log₂ t − O(1) and log₂ t + O(1), with explicit bounds m + ⌊½ log₂((2t + 1)/6)⌋ ≤ d^μ ≤ m + 5 + ⌈log₂(2t + 1)⌉ (lower bound for m ≥ 4; the coefficient of log₂ t is proved only to lie in [½, 1]); m + log₂ t + O(log L) on a ring | yes | positive entry [P-here], MODEL-ONLY |
| N2-1D / L-dig | level-preserving | = m | yes | [EA-main] (F1) |
| N3 / L-dig | not level-preserving (W1) | no infinite-carrier value | none: not a projective system (C3 step 1) | negative entry; C3 step 1 [EA-main], independently reviewed (`A5-S6-REVIEW.md` item 4k, CONFIRM) |
| N3 / L-amp | — | no infinite-carrier value: R_q has no ℝ/ℤ form, since α = 1/3 is not an endomorphism of ℝ/ℤ, and its archimedean limit RZ on ℤ is non-compact, with no reference prior | none on ℝ/ℤ | negative entry [P-here], from C3 step 2 [P-main], independently reviewed (`A5-S6-REVIEW.md` item 4k; its SL sentence corrected by CHECKPOINT-S6-CORRECTIONS C9, not used here) |
| X-NL, S1 / L-dig | not level-preserving (C1, D5) | no infinite-carrier value | none (C3 step 1 covers every member with Π) | [EC-main]; C3 step 1 [EA-main], independently reviewed (item 4k) |
| Z0 / L-dig | level-preserving | = m | yes | [EA-main] (F1) |
| Z0 / L-amp | saturates for a ≠ 0. For a = 0, x(t) = ±(a copy), so the readout changes only on the boundary event, which has positive mass on a truncation; the worst case saturates there as well | a = 0: m; a = 1: bounded; a = 2: logarithmic; a = 3: linear at ≈ 1.388 bits per step | yes | [P-here] |

**K-SAT, proved [P-here].** On (2^{−N}ℤ)/ℤ with m ≥ 1, take one neighbour at 2^{−m} − 2^{−N} and another at 0 or
2^{−N}, all else 0. These two states differ only at level N − 1, and their top m digits at t = 1 differ. This holds for
N2, N2-1D and Z0 with a ≠ 0 (any rule that adds two values, or a value to itself when a ≥ 2). The control reproduces its
known answer and decides nothing.

**Scope finding (α).** The native normalization α = 1/d has no L-amp form. The L-amp member N2 uses α = 1, whose
d = 3 k = 0 mode is hyperbolic. The growth law of N2 is therefore a property of the integer stencil on ℝ/ℤ. It is not a
property of the normalized wave rule of SM §4.1. This is carried into every N2 statement.

## 4. Q2a: effective linearity (attribution only)

- No EMERGENT-LIN result exists at this record (PR #1698: audit, plan and review only). The plan answers Q2a by reading those
  records "once they exist" (§8 item 3). It is therefore open, and no NL-DEPTH linearity measure was computed.
- **Fixed by the attribution rule now.** Any EE, AE or ME that EMERGENT-LIN establishes for N2 or N2-1D, both linear on
  their full carrier, is COEXISTS.
- For N3, the label waits on EMERGENT-LIN's W-2 result and is checked against P1 and N1. The A5-FEAS record on `main`
  ("EL's source in R_q is its linear leading part", C2 §3) is the disclosed expectation and is not a result here.
- **Label.** EL: INCONCLUSIVE at the Stage 1 checkpoint (open entry: EMERGENT-LIN W-2 / Q4).

## 5. Q4: Level-two coherence [P-here]

**Proposition C (one-bit current-slice readouts in the (xiii) form).**
- *Hypotheses.*
  - φ(x_prev, x) = (x, F(x) − x_prev) on any finite truncation, with any F, linear or not.
  - The visible variable i is a function of the current slice x alone (the Q4 readouts: the level-1 bit of x for Z0,
    or of one site's x for N2-1D and N3, on L-dig or L-amp).
  - The hidden variable is everything else.
- *Statement.* The new hidden variable contains the new previous slice, which equals the old x and so determines i. Hence
  H(i, η) ≠ H(i′, η) for i ≠ i′ and every η. By Q0.2, Φ(|i⟩⟨i′|) = 0 for i ≠ i′. Φ is therefore a classical
  measure-and-prepare channel, Φ(ρ) = Σ_i ⟨i|ρ|i⟩ σ_i, which is entanglement-breaking. ∎
- *Controls.*
  - K-COH−: the swap gives H(i, η) = i, so the channel is EB, which reproduces its known answer.
  - K-COH+: Main Corollary 1's readout includes both slices of the visible sites. Its coherence condition C(i − i′) = 0 is
    the instance of Q0.2's coincidence condition, consistent with non-EB for w < κ. Both controls are green.

**Labels.**
- Every candidate and control is ABSENT on Q4's readouts: N1, N2 and N3, as well as P1, Z0 and N2-1D. The plan fixes Q4
  readouts for Z0, N2-1D and N3 only; for N1 and N2 the N2-1D/N3 readout (one site's current-slice level-1 bit) is applied by
  extension, which Proposition C covers because it holds for every current-slice readout. COH is therefore
  NEGATIVE-SCOPED. The scope is the Q4 readouts and Level-two coherence.
- *§A.31.* The result is forced by the copy structure x_prev′ = x of (xiii), not by level interaction. So it neither
  supports nor counts against the hypothesis. It exposes that the Q4 readout has no passing instance (finding F-COH). The
  non-vacuity table's passing example (K-COH+) uses a different readout.
- *Stage 2.* C-COH, as listed, would only reproduce Proposition C.

## 6. Q3 (memory) and Q5 (protection)

**Q3a [P-here, partial].** On a depth-isolated readout, a level-preserving rule has a deterministic visible process: the
level-m factor exists and the readout is all of it. So M_k = 0 for every k.
- This holds for N1, P1, Z0 and N2-1D on L-dig, and for Z0 with a = 0 on L-amp (almost surely).
- Label for N1 (the control, rule-wise): ABSENT.
- For N2, N2-1D and N3 on their interacting structures, M_k > 0 is not shown on paper. A proof needs the joint law of carries
  over successive steps, which Lemmas U and L do not give. This is a named gap. For N2-1D and N3 it is a Stage 2 item, and
  Stage 2 is deferred.

**Q3b [P-here].**
- *NCR holds whenever no M_t (t > 0) is a permutation matrix.*
  - Suppose π_m ∘ φ^t = π_m almost everywhere on the depth-isolated readout.
  - Points near 0 in the cell [0, 2^{−m})^S must map into it without wrap. That forces M_t ≥ 0 entrywise, and by Haar
    invariance M_t⁻¹ ≥ 0.
  - A unimodular nonnegative integer matrix with a nonnegative inverse is a permutation matrix. ∎
  - This covers N2, N2-1D (on ℤ and on rings: parabolic, of infinite order) and Z0 with a = 2, 3.
  - It fails for Z0 with a ∈ {0, 1}, which are of finite order: Γ₄ = I and Γ₆ = I respectively.
- *Unbounded typical depth.* By §3, sup_t d^μ = ∞ for N2 and N2-1D (m ≥ 4).
- *Access at every depth.* Access in the plan's sense (TV > 0.1 for a deep variable D at every depth) is not shown: d^μ > n
  does not by itself bound the total variation for a binary D. This is a named gap.
- *CC-CLASS.* No DEPTH-RESOURCE proof is attempted. The label is CLASSICAL (not excluded).
- **N2 MEM label: INCONCLUSIVE.** N3: INCONCLUSIVE (its infinite carrier does not exist; truncation figures are Stage 2).

**Q5a (PROT-C rate), corollary of §3 [P-here].**
- *Two bounds on τ^μ.*
  - Upper bound at a fixed n (Lemma L′). Single-time change ⊂ history change, so τ^μ(m, n) < t whenever Lemma L's estimate
    holds at level n and time t, that is, whenever s_n²(t) = 2^{−2n}‖a^{(i)}(t)‖₂²/6 lies in
    [2^{2−2m}, (1 − 2^{−m})²/8). Such a t exists when, at the first t where ‖a^{(i)}(t)‖₂ ≥ θ = √6·2^{n−m+1}, the norm exceeds
    θ by a factor ρ whose square is at most the window ratio 2^{2m−5}(1 − 2^{−m})². The recursion gives
    ‖a(t+1)‖₂ ≤ (sum of stencil weights)·‖a(t)‖₂ + ‖a(t−1)‖₂, so ρ ≤ 7 for N2 (needs m ≥ 6) and ρ ≤ 4 for Z0 with a = 3
    (needs m ≥ 5). For N2-1D on ℤ and Z0 with a = 2 the norms are exact and grow by a factor ρ with ρ² ≤ 5 per step (the largest at t = 0 → 1
    for Z0 with a = 2, from 1 to √5; at most 3 for N2-1D), within the m = 4 window ratio of about 7.03 (m ≥ 4).
    The first crossing time is bounded through the lower row bounds of §3.2.
  - A union bound of Lemma U over t ≤ T bounds it from below: τ^μ ≥ max{T : Σ_{t≤T} Σ_{i∈R} 2^{m+1−n}‖a^{(i)}(t)‖₁ ≤ 1/16}.
- *Results by rule.*
  - **N1:** τ^μ = ∞ (control).
  - **N2 (d = 3):** τ^μ = (n − m)/log₂(3 + 2√2) + O(log(n − m)). The lower bound holds for every m and the upper bound for
    m ≥ 6. It is only linear in the depth gap, so the faster-than-linear target is not met. **Q5a: ABSENT for m ≥ 6;
    INCONCLUSIVE for m ≤ 5** (carries α = 1, Haar).
  - **N2-1D on ℤ, |R| = 1:** τ^μ ≥ 2^{(n−m−5)/2} − 1, and τ^μ < 3·4^{n−m+1} for m ≥ 4, which is exponential in n − m. The
    L-dig control has τ^μ = ∞, so E2 fails. **COEXISTS (MODEL-ONLY).**
    - §A.31 favourable-branch check, on paper: the bounds use the exact impulse response, so no hidden assumption enters
      the rate. The exponential horizon is typical-case only (the worst case is 0, K-SAT). It belongs to the
      reduced-dimension analogue. In the native d = 3 rule it is replaced by the linear law above.
    - The planned search for a fast-growth counterexample is a Stage 2 item and is deferred.
  - **Z0:**
    - a = 0: τ^μ = ∞;
    - a = 1: the readout history is periodic with period 6, so τ^μ = ∞ once the first six steps satisfy the bound
      (n ≥ m + 9 by Lemma U over t ≤ 5);
    - a = 2: exponential, as for N2-1D;
    - a = 3: linear (upper bound for m ≥ 5).
- *F-PROT.* EXPLAINS is unreachable for Q5a under E2 (§1).

**Q5b (PROT-H, selective protection).**
- **On L-dig.** For every linear or level-preserving rule, every deep functional is inaccessible. So PROT-D-lev and
  PROT-B-lev hold for all of them, and no functional is accessed: there is no selectivity.
- **On L-amp.** Deep functionals are the least significant digits, x mod 2^{N−n} on the truncation. The conserved forms E,
  Q_B and P_C of SM §4.2's Remark are conserved over ℤ/2^N. Their residues mod 2^{N−n} are functions of the deep digits
  alone, because reduction is a ring homomorphism. So they are conserved deep functionals [P-here].
- **Why conservation is not enough.** Conservation does not imply PROT-B-lev. Lemma Q(iii)'s route transports linear
  functionals through a linear readout and preserves Q*. On L-amp the readout ⌊2^m x⌋ is not a homomorphism, so that route
  has no direct analogue.
- **N3.** No candidate form is on record. SM:292 records no nonconstant polynomial invariant of degree ≤ 2 in the computed
  instances.
- **Labels.** Q5b is INCONCLUSIVE for N2, N2-1D and N3. The named gap is a selectivity argument for a nonlinear (cell)
  readout. M-INACC-1's negatives (model review only) are cited and not extended.
- **PROT per target: INCONCLUSIVE.**

## 7. Controls (Stage 1, paper)

| Control | Result |
|-|-|
| K-LP | reproduced from the `main` records (A5-FEAS C1, F1) |
| K-SAT | proved (§3.3) |
| K-ND | proved in general (§6, Q3a), consistent with NATIVE-PADIC-1 |
| K-B1, K-FS | records on `main`; not recomputed |
| K-COH+, K-COH− | consistent with Q0.2 (§5) |
| K-GRID | an integer matrix maps the grid into itself, and the (xiii) form is bijective on any abelian group |
| K-SYM | not needed by any Stage 1 proof; the negation formula of plan §6 was checked |
| CC-POST | no conditioning anywhere. Every figure is under the product reference prior |
| CC-GAUGE | not invoked |
| CC-CLASS | no DEPTH-RESOURCE proof; every figure CLASSICAL (not excluded) |

All controls are green. The labels are generated from §3–§6 under the plan's first-match rule.

## 8. Productivity (§A.31) and outputs

- **Gems.**
  - *NEW.* The typical-depth growth law of the native integer-stencil rule on ℝ/ℤ is linear at log₂(3 + 2√2) bits per step,
    because the d = 3 k = 0 mode is hyperbolic. This rules out super-linear protection for N2 (readouts with m ≥ 6) and pins the only
    super-linear case to the parabolic 1-D analogue.
  - *NEW.* Finding F-COH exposes that the plan's Q4 readout cannot pass, for any (xiii) rule.
  - *ELABORATING.* Lemmas U and L give two-sided typical-depth bounds for any linear rule from the row norms of M_t,
    without Lemma RED.
- **Non-gems.** K-SAT; the identity behind F-PROT; the Q3a determinism statement.

**Stage 1 checkpoint: open entries, as plan §8 item 6 requires.**
- Q2a (EMERGENT-LIN records).
- Q3a for interacting rules (M_k > 0) and Q3b access at every depth (TV).
- Lemma L for m ≤ 3.
- Q5b's selectivity on L-amp.
- N3 on truncations.

Paper work does not settle every entry, so plan §8 would allow a Stage 2 request: C-Z0 and C-N2-1D (memory), and C-N3.
C-COH is superseded by Proposition C for the Q4 readouts. The owner has deferred Stage 2, and no request is made here.

**For the owner.**
- (1) F-COH: whether to amend Q4 to a two-slice readout, with the 4 ⊗ 4 decision rule stated in §1.
- (2) Whether Q5's E2 should be read as in F-PROT.

Neither is acted on.

## 9. Off-`main` references (§A.42 item 8)

| Reference | Use | Class |
|-|-|-|
| PR #1699 at `6a5ae457` (the plan) | governing text | provenance; the record lands with it if approved |
| #1010 comment 7311650916 | authorization | authorization |
| PR #1698 (EMERGENT-LIN) | checked for the absence of results | provenance |

No result here rests on content off `main` other than the plan it executes.

## 10. Review disposition (independent review, ACCEPT WITH NITS)

| Finding | Disposition | Where | Label change |
|-|-|-|-|
| 1 (required): N2-1D on ℤ overstated as m + log₂ t + O(1) | Restated as m + Θ(log₂ t), between ½ log₂ t − O(1) and log₂ t + O(1), coefficient proved only to lie in [½, 1]; the ring statement and the Q5a horizons are unchanged | §3.3 | none |
| 2: Z0 with a = 2 growth factor | Corrected to ρ² ≤ 5 (t = 0 → 1); still within the m = 4 window, so "m ≥ 4" stands | §6 Q5a | none |
| 3: Q4 readouts for N1 and N2 | Stated as an extension of the N2-1D/N3 readout, covered by Proposition C | §5 | none |
| 4: α scope in the headline | "α = 1, integer stencil; Haar" added to the N2 headline cells and the N2 Q1 row | §1, §3.3 | none |
| 5: C3 status | C3 step 1 [EA-main] and step 2 [P-main], independently reviewed (`A5-S6-REVIEW.md` item 4k), step 2's SL sentence corrected by C9 and not used | §3.3 | none |
| 6: 4 ⊗ 4 Choi state for a two-slice readout | Added to the F-COH amendment proposal | §1, §8 | none |
| 7: COH headline wording | "Neither supports nor counts against level interaction" placed beside the label wherever it is quoted | §1 | none |
