# Independent review: NL-DEPTH (#1010) Stage 1 result

## Scope

- **Object.** `verification/programmes/substratum/nl-depth-1010-20261201/ND-STAGE1-RESULT.md` at
  `978e30a7`, on branch `research/nl-depth-1010-20261201`. The plan is `ND-PLAN.md` draft 2.1 at
  `6a5ae457`, and its review is `ND-REVIEW.md`. Corpus references are to `main` `29e3f44b`.
- **Reviewer.** A non-author session, which wrote none of these files. Work was read-only, with no
  computation and no GitHub writes. The rules applied are `main`'s AGENTS.md: §A.19, §A.29, §A.31,
  §A.34 and the Code Review Rules.
- **Authorization quoted.** #1010 comment 7311650916 (`amaybaum`, 2026-12-01T12:47:27Z): "Execute
  NL-DEPTH Stage 1. Defer Stage 2 computations, including assessment of Lemma RED." The quotation
  is exact.

## Verdict: ACCEPT WITH NITS

One correction is required (finding 1). It concerns a growth coefficient overstated in two lines.
No label changes.

**What holds:**

- every label follows the plan's §7 first-match rules;
- EXPLAINS is reached nowhere;
- Lemmas U and L are correct by hand;
- the d = 3 rate, the ring rate and the single-site control rates are correct;
- the protection labels are correctly scoped;
- F-COH and F-PROT are both correct;
- Lemma RED is unused.

## 1. Labels against plan §7

| Target | Pair labels | Rule check |
|-|-|-|
| EL | INCONCLUSIVE | The EMERGENT-LIN records do not exist, so Q2a cannot be answered. The attribution rule fixes N2 and N2-1D to COEXISTS once EMERGENT-LIN reports linearity. That cell states a conditional rule, not a label. |
| MEM | N1 ABSENT; N2 INCONCLUSIVE; N3 INCONCLUSIVE | N1: M_k = 0 is proved (the level-preserving coarse factor is deterministic). N2: NCR is proved, but neither M_k > 0 nor total-variation access is shown, so the open gaps are named. Per target: INCONCLUSIVE. |
| COH | all ABSENT | Proposition C shows the channel is entanglement-breaking (EB), so E1 fails, and the per-target label NEGATIVE-SCOPED follows formally. See finding 3 on N1 and N2. |
| PROT | N2 Q5a ABSENT for m ≥ 6, INCONCLUSIVE for m ≤ 5; Q5b INCONCLUSIVE; N2-1D COEXISTS (MODEL-ONLY); N3 INCONCLUSIVE | For N2, E1 ("faster than linear in n − m") fails by the two-sided linear law. For N2-1D, E1 holds (exponential) and E2 fails (the control has τ = ∞), so COEXISTS. Per target: INCONCLUSIVE. |

EXPLAINS appears in no row. The controls are reported green, and I found none that fails.

## 2. Hand checks

### Lemma U (upper bound, all m)

- **Displacement.** |z_i| < ‖a‖₁·2^{−n} holds deterministically.
- **Boundary event.** A change of cell needs y_i within |z_i| of one of the 2^m cell boundaries. Since
  y = φ^t x is Haar-distributed (an automorphism preserves Haar), P(dist < ε) ≤ 2^m·2ε.
- **Union bound.** Summing over R gives P ≤ 2^{m+1−n}Σ‖a‖₁.
- **Depth bound.** P ≤ 2^{−4} for n ≥ m + 5 + log₂Σ‖a‖₁, and the bound decreases in n, so the
  monotone clause of the definition of d^μ holds.

No independence between y and z is needed. **Correct.**

### Lemma L (lower bound, m ≥ 4)

1. **Moments of Δ.** Δ is triangular on (−h, h). EΔ² = h²/6 and EΔ⁴ = h⁴/15 (from
   ∫x⁴(h − |x|)/h² dx), and h⁴/15 < 3(h²/6)² = h⁴/12. The Δ_j are independent because the Haar
   product prior is a product, so E z⁴ ≤ 3s⁴.
2. **Probability of a large displacement.** Paley–Zygmund at θ = 1/4 gives (9/16)/3 = 3/16. Markov
   on z² bounds the wrap-around term by s²/(1 − 2^{−m})².
3. **Cell change.** A circle displacement of at least 2^{−m}, which is the cell width, always changes
   the cell.
4. **Choice of level.** With n₀ = m − 1 + ⌊ℓ⌋ and ℓ = log₂(‖a‖₂/√6),
   s² = 2^{2(ℓ − ⌊ℓ⌋) + 2 − 2m} ∈ [2^{2−2m}, 2^{4−2m}). So s/2 ≥ 2^{−m}.
5. **Margin.** At m = 4 the bound is 0.1875 − 0.0625/0.8789 = 0.1875 − 0.0711 = 0.1164 > 1/16.

**Correct.** The scope clause (Lemma U only for m ≤ 3) is carried into every growth statement.

### Rates

- **N2, d = 3, coefficient 1.**
  - The k = 0 mode obeys X(t+1) = 6X(t) − X(t−1), so the sum of the x(0)-coefficients is U_t(3).
  - The support lies in a cube of (2t+1)³ sites, which gives ‖a‖₂ ≥ U_t(3)/(2t+1)^{3/2}.
  - Parseval gives ‖a‖₂ ≤ sup_{|c|≤3}|U_t(c)| = U_t(3), since U_t increases for c ≥ 1 and is at most
    t + 1 on [−1, 1].
  - U_t(3) = (λ^{t+1} − λ^{−t−1})/(4√2), with λ = 3 + 2√2 ≈ 5.828 and log₂ λ ≈ 2.543.
  - Hence d^μ = m + t·log₂λ + O(log t), two-sided for m ≥ 4. **Correct.**
- **N2-1D on a ring of L sites.** U_t(1) = t + 1 gives (t+1)/√L ≤ ‖a‖₂, and Parseval with
  |U_t(cos k)| ≤ t + 1 gives ‖a‖₁ ≤ √L(2t+1). Both sides then carry coefficient 1:
  m + log₂ t + O(log L). **Correct.**
- **N2-1D on ℤ.**
  - The impulse response is correct: ones on {−t, −t+2, …, t}, and minus the shifted response for
    x(−1). So ‖a‖₁ = 2t + 1 and ‖a‖₂ = √(2t+1).
  - The explicit two-sided bounds are correct. They differ by a factor 2 in the coefficient of
    log₂ t; see finding 1.
- **Single-site controls.**
  - a = 0: period 4, d^μ = m exactly.
  - a = 1: period 6, entries in {0, ±1}, so d^μ ≤ m + 6.
  - a = 2: x(t) = (t+1)x(0) − t·x(−1), logarithmic.
  - a = 3: x(t) = F_{2t+2}x(0) − F_{2t}x(−1). This satisfies the recurrence through
    F_{2t+4} = 3F_{2t+2} − F_{2t}. Its rate is log₂((3+√5)/2) ≈ 1.388.

  All **correct**.
- **Scope note (α = 1).** The note says the normalized coefficient 1/d does not act on ℝ/ℤ. That
  statement is carried in §3.3 ("Scope finding (α)"), in §6 ("carries α = 1, Haar"), and in §8 as
  "integer-stencil". It is missing from the §1 headline cell (finding 4).

## 3. Protection results

- **ABSENT at d = 3 for m ≥ 6.**
  - *Lower bound.* The union bound of Lemma U over t ≤ T gives τ^μ ≥ (n − m)/log₂λ − O(log).
  - *Upper bound.* It needs a t with s² inside the window [2^{2−2m}, (1 − 2^{−m})²/8) of Lemma L.
    The window ratio is 2^{2m−5}(1 − 2^{−m})².
  - *Crossing.* At the first crossing of θ, both earlier norms are below θ. So
    ρ ≤ 6 + 1 = 7 for N2 and ρ ≤ 3 + 1 = 4 for Z0 with a = 3, with no monotonicity needed.
  - *Threshold check.* ρ² = 49 ≤ 128·(63/64)² ≈ 124 at m = 6, but not at m = 5 (≈ 30). For a = 3,
    ρ² = 16 ≤ 30 at m = 5. So the thresholds m ≥ 6 and m ≥ 5 are right.

  The label is **correct and scoped**.
- **COEXISTS on the 1-D ring (MODEL-ONLY).**
  - The stated horizons are for N2-1D on ℤ with |R| = 1. From below, τ^μ ≥ 2^{(n−m−5)/2} − 1, from
    Σ_{t≤T}(2t+1) = (T+1)². From above, τ^μ < 3·4^{n−m+1}, from (2t+1)/6 ≥ 4^{n−m+1}. Both are
    exponential.
  - The control has τ = ∞, so E2 fails and the label is COEXISTS. MODEL-ONLY is carried.
  - The §A.31 favourable-branch check is done on paper, and the planned counterexample search is
    deferred with Stage 2, as stated.
- **Selective protection INCONCLUSIVE.**
  - The residues of E, Q_B and P_C mod 2^{N−n} are functions of the deep digits alone, since
    reduction is a ring homomorphism. They are conserved on the truncation.
  - The stated reason for INCONCLUSIVE is accurate. Lemma Q(iii)'s route needs a linear readout,
    and the cell readout ⌊2^m x⌋ is not a homomorphism.
  - The SM:292 citation is checked ("no nonconstant polynomial invariant of degree at most two in
    the computed instances").

## 4. The two findings of the note

- **F-COH: correct.**
  - *The argument.* In (xiii) form, the new previous slice is a copy of the old current slice, and
    it is hidden. Any visible variable that is a function of the current slice alone is therefore
    determined by the new hidden output. So H(i, η) ≠ H(i′, η) for every η and every i ≠ i′, and
    by the channel formula Q0.2 every off-diagonal term is killed. The channel is
    measure-and-prepare, hence EB, independently of F.
  - *The fix.* Reading both slices is the right fix. It matches Main Corollary 1 (`Main:320`, both
    u and v of the visible sites; non-EB iff w < κ) and the plan's own depth-isolated readout
    (§2), which already reads both slices. See finding 6 for what the amendment must carry.
- **F-PROT: correct.**
  - *Why Q5a cannot reach EXPLAINS.* For Q5a the matched control is level-preserving, so it has
    τ^μ = ∞. An interacting rule can therefore never "hold strictly more weakly" on the control, E2
    fails by construction, and EXPLAINS is unreachable.
  - *Why Q5b can.* For Q5b the control protects every deep functional and accesses none, so it has
    no selectivity, and E2 can hold. Q5b is the only route, as the note says.
  - *Owner question.* This is a defect of the plan's design, correctly put to the owner, and the
    note changes no label because of it.

## 5. Dependencies

- **Lemma RED.** It is neither proved nor used, and no bound depends on it. **Confirmed.**
- **A5-FEAS C3.** It is not unreviewed. The note labels C3 "[P-main], unreviewed" in the
  N3 / L-dig row, and the review request assumes the same. But `A5-S6-REVIEW.md` item 4k on `main`
  confirms C3's steps 1, 3 and 4. Step 1 is the [EA] statement that a family with Π is not a
  projective system. It revises only one sentence of step 2, about SL, which the note does not use
  (CHECKPOINT-S6-CORRECTIONS C9). The results resting on C3 are N3/L-dig "no infinite-carrier
  value" and the X-NL/S1 rows (step 1), and N3/L-amp "no ℝ/ℤ form; RZ non-compact" (step 2's RZ
  limit, [P], reviewed). These are labelled as resting on C3, but the label understates C3's status
  (finding 5).

## Findings

**1. (Required correction.) The N2-1D-on-ℤ growth law is overstated.**

- **Where.** §3.3 gives "m + log₂ t + O(1) on ℤ". What is proved is
  m + ⌊½log₂((2t+1)/6)⌋ ≤ d^μ ≤ m + 5 + ⌈log₂(2t+1)⌋. That is Θ(log t), with the coefficient
  between ½ and 1.
- **Why the two bounds differ.** ‖a‖₂ = √(2t+1) while ‖a‖₁ = 2t+1. A Gaussian heuristic suggests
  the true coefficient is ½. Neither value is proved.
- **The fix.** Write "m + Θ(log₂ t): between ½log₂ t − O(1) and log₂ t + O(1) (lower bound for
  m ≥ 4)". The ring's coefficient-1 statement is correct and unaffected. The horizon in Q5a
  (exponential both ways, with different bases) is correct as stated.

**2. (Nit.) Q5a's ratio for Z0 with a = 2.** The note says that for Z0 with a = 2 the row norms
"grow by a factor of at most √3 per step". From t = 0 to t = 1, ‖a‖₂ goes from 1 to √5. ρ² = 5 still
lies within the m = 4 window ratio (≈ 7.03), so the claim "m ≥ 4" stands. Correct the factor.

**3. (Nit.) The plan fixes Q4 readouts only for Z0, N2-1D and N3.** For N1 and N2, the COH pair
labels apply the N2-1D/N3 readout (one site's current-slice level-1 bit) by extension. Proposition C
covers any current-slice readout, so the labels are right. Say that the readout is extended to N1
and N2, because the per-target NEGATIVE-SCOPED counts them.

**4. (Nit.) The α scope is missing from the headline.** In §1, the N2 PROT cell and the N2 Q1 entry
should carry "α = 1 (integer stencil), Haar". §8's gem wording "native integer-stencil rule" is
acceptable.

**5. (Nit.) C3's status is understated.** Relabel the C3 citations as C3 step 1 [EA-main] and step 2
[P-main], independently reviewed in `A5-S6-REVIEW.md` item 4k, with step 2's SL sentence corrected
(C9, not used here).

**6. (Owner information, with F-COH.)** A two-slice one-bit readout has a visible alphabet of 4. The
Choi state is then 4 ⊗ 4, where the plan's D-COH has Peres–Horodecki decide only in the non-EB
direction (a negative partial transpose suffices). An EB negative there needs an explicit
measure-and-prepare decomposition. The proposed amendment should state this, or name a two-valued
function of both slices for which the 2 ⊗ 2 criterion is exact.

**7. (Nit.) Headline wording for COH.** "NEGATIVE-SCOPED, forced by the plan's readout" is right.
Keep the §5 sentence ("neither supports nor counts against") next to the label wherever it is
quoted, so that the label is not read as evidence about level interaction.
