# Independent review: NL-DEPTH (#1010) plan (draft 1) and audit

**Reviewer.** Independent, non-author agent. I wrote none of `ND-AUDIT.md` or `ND-PLAN.md`.
Read-only: source reading on `origin/main` at `29e3f44b1e624b66fa7e289b5e11afb80cd2019d` (the
plans' pin, which is current `main`), `gh api` GET reads, and hand checks. No computation was run.
`AGENTS.md` was read from `main`. The audit states correctly that `main`'s §A.29 has the
physical-first rule and the three support levels.

**Authorization checked.** #1010 comment 7310540086 (`amaybaum`, 2026-12-01T12:01:57Z), which is
automation-written and quotes the owner's confirmation. The plan's quotations match it. The
writer-ownership record, #1010 comment 6632344224 (#1011 closed unmerged, branch kept, obligations
moved to #1010), also matches.

## Verdict: REJECT in the present form (revise and resubmit; targeted changes only)

The audit is accurate and careful. The plan's design is the strongest of the two:
- hypotheses are stated physical-first, with support levels;
- each criterion is given an example where it passes and one where it fails;
- three countercontrols are defined in advance;
- protection is honestly reduced to backflow depth;
- the sizes are small.

One definitional defect makes two of the four targets degenerate (G1), and one disclosed expectation
rests on a fact that holds only at d = 1 (G2). The §A.19 search missed an on-`main` protection
notion (G3), and the effective-linearity part duplicates EMERGENT-LIN (G4; see `OVERLAP.md`). Each
is a local fix. Under §A.41 a re-review can be confined to the diff.

## Spot-checked anchors (all at the pin)

| Anchor | Plan or audit claim | Check |
|-|-|-|
| `recursive-substates/README.md` models A, B1, B2, C | B1 at m ∈ {1, 2, 3, 5, 7}, 256 states; B2 cycle lengths 3–9; C: neither S_W nor S_W² selected | correct |
| `fixed-scale-skew/REPORT.md` | Γ_t = J₄/4; three-record TV 1/2; re-review at `c811e876` author-reported | correct (`c811e876` is not on `main`; cited from the on-`main` record) |
| `native-padic-bridge/` | 9 344 checks; Lean covers coefficient 1; inverse property of `waveUnstep` not proved | correct (`RESULTS.json` "controls": 9344; the module docstring says so) |
| A5-FEAS C1, C2 | 4⁷ ball family, L = 15; R_q 143/1024 and 371/2048; X-NL 1/16; S1 45/512; R_q SL 569; "EL's source in R_q is its linear leading part" | correct |
| A5-DEPENDENCY-AUDIT §4.3 case table | "No native construction on record … SUBSTATE-NL is deferred" | correct |
| `continuous-substates/README.md` items 2, 3 | unipotent non-recurring part of the free **1-D** map; carries flow fine→coarse on ℝ/ℤ and coarse→fine on ℤ_p | correct, and the 1-D restriction matters (G2) |
| `substate1-1014-20261130/RESULT.md` | NG-R; H-HAAR-SHELL and H-ACC rejected; H-DEC PARTIAL; ACCEPT-WITH-NITS at `074cb7db` | correct; the path is `verification/programmes/substratum/substate1-1014-20261130/`, not under `continuous-substates/` as §1.4's context suggests |
| Main:328 ("Coherence preservation is a property of this realization…"), :360 (Levels one–three), :370, :740 | as quoted | correct |
| Sub:100 A5 wording; AM-3 commit `36bd8890` | as quoted; on `main` | correct |
| §4 negative searches | "dither", "sub-resolution", "protection horizon": 0 files; "NL-DEPTH", "EMERGENT-LIN": 0; "SUBSTATE-NL": A5-FEAS only | correct, except "information protection" (G3) |

## Hand checks

- **Q0 channel formula: correct.** Tr_H[U(|i⟩⟨i′| ⊗ I/h)U†] = h⁻¹ Σ_η ⟨H(i′, η)|H(i, η)⟩ |V(i, η)⟩⟨V(i′, η)|.
- **Peres–Horodecki** decides separability exactly for 2 ⊗ 2. That matches the 4 × 4 Choi
  matrices of a one-bit visible register. The PPT-only caveat for larger alphabets is right.
- **Hermite's identity:** Σ_{r=0}^{2} ⌊(s + r)/3⌋ = s. Correct (Hermite with x = s/3, n = 3).
- **D-PROT identity:** τ_R(m, n) = sup{T : d_R(m, t) ≤ n, t ≤ T} follows from the definitions.
  It is honestly labelled an identity and kept out of the gem criteria.
- **Z0 classification:**
  - a = 0, 1 have finite order (4 and 6);
  - a = 2 is parabolic;
  - a = 3 has λ = (3 + √5)/2.
  All correct.
- **Sizes:**
  - C-Z0: (2ⁿ)² ≤ 2²⁰;
  - C-N2: L = 3, n = 4 gives 2^{6n} = 2²⁴, and L = 4, n = 2 gives 2¹⁶;
  - C-N3: L = 9 with t ≤ 4 gives a backward cone of radius 4, which does not wrap (2·4 + 1 = 9).
  All consistent.

## Findings

**G1 (major; definition makes the PROT target, and the depth half of MEM, degenerate on L-amp).
Worst-case backflow depth saturates at t = 1 for every rule with carries.**
- Evidence: D-LI defines d_R(m, t) as the least n such that π_m^R ∘ φ^t *factors through* the
  level-n initial configuration. That is a worst case over all states. On L-amp, the readout of
  x_{i−1} + x_{i+1} mod 1 at the top bit depends on the lowest bit of the truncation through a
  carry chain: x_{i−1} = 0.011…1 and x_{i+1} = 2^{−N} give 0.100…0.
- Hence, for N2 (and Z0 with a ≠ 0 on L-amp, and every additive rule there):
  - d_R(m, 1) = N on the truncation (2^{−N}ℤ)/ℤ, and ∞ on ℝ/ℤ;
  - τ_R(m, n) = 0 for every n < N.
  So Q1's "growth law" and Q5's protection rate are decided trivially at t = 1.
- The disclosed expectations (N2: d − m ~ log₂ t; Z0, a = 3: rate log₂ λ) describe the *typical*
  influence of deep digits, which carry probabilities of order 2^{−(n−m)} times coefficient growth
  govern. They do not describe the worst-case factorization the definition uses.
- The compactness lemma does not rescue this. Digit readouts are not continuous on ℝ/ℤ, which is
  not a profinite limit with these levels.
- Required change: define depth and protection under the pinned prior, for example
  d^μ_R(m, t; δ) = least n such that resampling levels ≥ n changes π_m^R ∘ φ^t with
  μ-probability ≤ δ (δ fixed now), or reuse the access grade's TV criterion. Then:
  - restate Q1, Q3b (unbounded-depth access), Q5 and the non-vacuity table in that measure;
  - keep the worst-case d_R for L-dig, where it is meaningful (N1, NATIVE-PADIC-1);
  - record the t = 1 saturation on L-amp as a known answer.

**G2 (moderate; disclosed expectation and the scope of N2). The unipotence fact holds at d = 1
only. N2 at d = 3 is hyperbolic.**
- Evidence: the SUBSTATE-1 README states unipotence for "the free 1-D wave map" on a ring. N2 is
  listed as "d = 3 and its 1-D ring analogue".
- At d = 3, α = 1, the k = 0 mode obeys x(t + 1) = 6x(t) − x(t − 1), with λ = 3 ± 2√2. The torus
  map has hyperbolic modes (|L̂(k)| > 2 near k = 0), so typical depth grows linearly in t at about
  log₂(3 + 2√2) ≈ 2.54 bits per step, like Z0 with a = 3. A5-PHYS §5.1 records the same instability
  ("|λ| = 3 + 2√2 for a′ = 1, d = 3").
- Q5's "N2: possibly exponential" applies only to the 1-D ring. That is also the only N2 size in
  C-N2.
- Required change:
  - correct the expectation;
  - either drop N2 at d = 3, or settle its typical-depth rate on paper (Stage 1) from the spectral
    form;
  - state that the one candidate for native coexistence of interaction and protection is the 1-D
    ring's parabolic mode.

**G3 (moderate; §A.19 negative claim). "Information protection: undefined in the corpus" missed an
on-`main` protection notion.**
- Evidence: `git grep -i "information protection"` on `main` hits
  `verification/programmes/oi-qm/reconstruction/minacc-1-20261108/DESIGN.md:89`: "can a
  symmetric, state-dependent coupling graph naturally preserve the hidden-information protection of
  QA, even under nonlinear transport?"
- M-INACC-1 defines the criteria PROT-D(Π) and PROT-B (DESIGN.md:429–436) from QA's Lemma Q(iii)
  (`quarter-phase-native-20261107/`). Its result (`RESULT.md`, WIP / UNVERIFIED, model-reviewed)
  gives negative findings: "No class is without an exposure"; "Composites cannot restore
  protection".
- The audit's §1.5 and §4 say the only hits are holographic remarks. That is true of `papers/`
  only, and §4 says `verification/` was searched.
- Required change: read M-INACC-1 and QA Lemma Q. State whether D-PROT should adopt, differ from
  or compare against PROT-D. The M-INACC-1 negatives bear on the "nonlinear transport" half of
  this target. Correct §1.5, §3 and §4.

**G4 (moderate; duplication with EMERGENT-LIN). Q2b and the definition of EL in D-EL.**
- Evidence:
  - Q2b (sub-resolution retention, EL-MEAN, the Hermite dither, K steps) is the same object as
    EMERGENT-LIN Q4a/Q4b (H-DITHER, R-MEAN, mean emergence) and its C2/C3.
  - C-N3's Q2b portion computes it again.
  - D-EL adopts A5-FEAS's B-H/B-LW labels as EL-LO "unless EMERGENT-LIN freezes different
    definitions first", but EMERGENT-LIN's draft already replaces them with η and AE/EE
    (EL-PLAN §2.6: B-H/B-LW "decide nothing here"). The result depends on which plan freezes
    first.
- Also: by ND's own attribution rule, Q2b can never yield EXPLAINS, because the real update is
  linear (COEXISTS). And at C-N3's q = 4, R_q has no linear regime: EL's analysis needs
  A/ℓ² ≫ 1 with A < q/4.
- Required change: move Q2b to EMERGENT-LIN Q4 (ND cites the result), or the reverse, as
  `OVERLAP.md` proposes. Make D-EL adopt EMERGENT-LIN's definitions by reference, not
  conditionally. Drop Q2b from C-N3.

**G5 (minor; non-vacuity).**
- "ΔM_k > 0 fails on N1 against itself" is true of every rule against itself, so it shows nothing
  about the criterion. Use a non-identical level-preserving pair (P1 against N1, or model A
  against N1).
- CC-CLASS: on any finite truncation a bounded register always reproduces the figure. So every
  computed CC-CLASS label is CLASSICAL by construction, and DEPTH-RESOURCE can come only from a
  proof. The plan half-says this. Say it outright, so that a CLASSICAL label from C-items is not
  read as a finding.

**G6 (minor; K-SYM).** Negation commutes with N1, N2 and Z0 on states. On L-amp, the readout
⌊2^m x⌋ maps to −⌈2^m x⌉ (mod 2^m), not to −⌊2^m x⌋. State the readout transform under which the
law is symmetric, so that the sign control is well posed (§A.21).

**G7 (minor; records).**
- Fix the `substate1-1014-20261130` path (see the anchors table).
- Add `c811e876` and #1011 comment 6543745746 to §5's off-`main` table. They are provenance cited
  through on-`main` records.

## Per-check summary

1. **Audit accuracy:** high. Every anchor checked is correct, apart from one path. The negative
   searches reproduce, except "information protection" (G3).
2. **Outcomes and decision rules:** positive, negative and inconclusive outcomes, with labels and
   first-match rows fixed in advance. Q1/Q5 on L-amp are degenerate under the present definition
   (G1).
3. **Hypotheses:** none new. The reference prior and the L-amp carrier are stated physical-first,
   with mathematical, physical and empirical support levels. There is a stop rule for any new
   assumption. Compliant with `main`'s §A.29.
4. **Controls:** known-answer controls, a non-vacuity table and three countercontrols. They can
   fail, apart from G5's two items.
5. (EL-only item; not applicable.)
6. **Claim/evidence and direction:** Q0 is directional. The D-PROT identity is labelled as such.
   NEGATIVE-SCOPED is confined to the listed rules. EXPLAINS on fixtures is MODEL-ONLY, and
   "EXPLAINS, CLASSICAL" is stated as classical. Good.
7. **Proportionality:** four small computations, separately approvable, under one hour, with no new
   tooling. The invariant-to-checkpoint table is light. Good.

***

# Re-review: draft 2 (plan §14 and audit §6 as the disposition)

**Scope.** Under §A.41 this re-review covers only the changes made against G1–G7 and the overlap
note, checked against the draft-1 copies. It uses the same limits as before: read-only, `main` at
`29e3f44b`, no computation. M-INACC-1's DESIGN §4.1 was re-read on `main`.

## Verdict: ACCEPT WITH NITS

G1–G7 and the overlap boundary are resolved in substance. One new defect concerns Stage 2 only (S1):
the computations, as sized, cannot deliver the typical depth. Stage 2 needs the owner's separate
approval in any case, so S1 should be fixed before that request. It does not block approval of
Stage 1, which is paper work. The rest are nits.

## Disposition check

| Finding | Resolved? | Evidence and hand checks |
|-|-|-|
| G1 | yes (definitions) | Worst-case d_R is kept for L-dig and L-prod. K-SAT records the t = 1 saturation on L-amp as a known answer that decides nothing. The compactness lemma is confined to L-dig and L-prod. The typical depth d^μ(m, t; δ) with δ = 1/16 is fixed in advance under the pinned prior. **It does make the protection questions non-trivial:** for an adding rule, a resample of the levels ≥ n changes the top m levels only through a carry chain of length about n − m, with probability of order (number of summands × coefficient growth) × 2^{−(n−m)}. So d^μ ≈ m + log₂(growth/δ) + O(1): finite, and growing with t as log₂ t (parabolic), linearly (hyperbolic) or not at all (level-preserving, d^μ = m). PROT-C's horizon becomes the inverse of that law. The identity "interaction ⟺ finite horizon" stays excluded from the gems, along with K-SAT and "level-preserving ⟹ PROT-B-lev". The non-vacuity table gives distinct pass and fail objects for the typical-depth and PROT-C rows (Z0 with a = 3; N1). |
| G2 | yes | **d = 3 spectral claim checked:** the uniform mode of α = 1 at d = 3 obeys x(t+1) = 6x(t) − x(t−1), so λ² − 6λ + 1 = 0 and λ = 3 ± 2√2. log₂(3 + 2√2) = ln 5.828 / ln 2 ≈ 2.543 bits per step. L̂(k) = 2Σ_j cos k_j ∈ [−6, 6], so a neighbourhood of k = 0 is hyperbolic. For a localized perturbation on ℤ³ the exponential rate is still that of the k = 0 maximum, with a polynomial prefactor, so "linear growth at ≈ 2.54 bits per step" is right as an asymptotic rate. N2 at d = 3 is paper-only. N2-1D is split out as parabolic and MODEL-ONLY, and is honestly named as the only coexistence candidate, which can never give POSITIVE-NATIVE. "α = 1/d is not an endomorphism of ℝ/ℤ" is correct (x ↦ x/3 is not well defined mod 1), and is properly recorded as a scope limit. |
| G3 | yes | **PROT-D and PROT-B use checked:** M-INACC-1 DESIGN §4.1 defines PROT-D(Π) and PROT-B(Π) as "no linear functional on active cells with Q* = 1 is determined" and "… biased", for every protocol, tick and record branch of positive probability. NL-DEPTH's PROT-D-lev and PROT-B-lev keep that shape (no history determines or biases the hidden functional). They restrict to passive readouts and take functionals of levels ≥ n in place of the Q* = 1 class, and say so. The selective form (Q5b) follows Lemma Q(iii)'s structure. The plan correctly states that PROT-B-lev over all deep functionals is the negation of access at every threshold (TV = 0), and that it is trivial for level-preserving rules. M-INACC-1's negatives are cited with their model-review status and are not extended. Audit §1.5, §1.6 and §4 are corrected. |
| G4 | yes | D-EL adopts EMERGENT-LIN §2.5–§2.6 unconditionally. EL-MEAN and Q2b are removed, and no stale references remain. C-N3 computes no linearity quantity. Q2 keeps attribution only, read from EMERGENT-LIN's records. This matches EMERGENT-LIN draft 1's §11, so the boundary is now stated identically from both sides. |
| G5 | yes | The ΔM_k failing example is now P1 against N1, two distinct level-preserving rules. CC-CLASS says plainly that every computed label is CLASSICAL by construction, and that DEPTH-RESOURCE comes from proof only. |
| G6 | yes | ⌊−y⌋ = −⌊y⌋ − 1 + [y ∈ ℤ] checks. So the readout map is c ↦ −c − 1 mod 2^m, off a boundary event of probability 2^{m−n} per site on the grid, computed exactly. |
| G7 | yes | The full path is given. `c811e876` and #1011 comment 6543745746 are in the off-`main` table as provenance. |
| Overlap (stationarity lemma) | yes | It is cited as a cross-link in Q3 and Q5 and not computed. |

## New findings in draft 2

**S1 (moderate; Stage 2 only). As sized, the computations cannot measure d^μ.**
- **Enumeration cost.** "Computed exactly by enumerating the deep part of every state" means
  summing over pairs (x, x′) that agree below level n: |X| × |deep part| pairs. For C-N2-1D at
  L = 3, N = 4 bits:
  - n = 1 gives 2^24 × 2^18 = 2^42 pairs;
  - n = 2 gives 2^36;
  - C-Z0 at N = 10, n = 1 gives up to 2^38.

  The stated bounds of about 10⁸ to 2·10⁸ operations are draft 1's figures for worst-case depth
  and M_k. They were not recomputed for d^μ.
- **Saturation.** δ = 1/16 needs a depth gap of about log₂(growth/δ) ≥ 4 to 5 bits even at t = 1,
  plus log₂ t (parabolic) or about 1.39 t (Z0, a = 3) afterwards. On truncations of 2 to 4 bits
  (C-N2-1D, n ≤ 4; C-N3, q = 4), d^μ saturates at N at once, so no growth law is measurable there.
  C-Z0 at N = 10 has a few steps of headroom.
- **Prior.** C-N3's "typical depth of its level-1 readout" would be measured on A5-FEAS's ball
  family (other sites fixed). That is not the reference product prior under which §2 defines d^μ.
- Required change before the Stage 2 request:
  - state the saturation rule (d^μ ≥ N is reported as "saturated", not as a growth datum) and the
    t-window that each size can resolve;
  - recompute the size bounds for d^μ, or compute d^μ for the linear rules by a reduction. For
    linear φ the change depends on φ^t(δx) only, so the pair sum factorizes;
  - drop d^μ from C-N3, or state its prior.

  Paper work (Stage 1) is the primary route for the linear rules in any case.

**S2 (nit).** §9's EMERGENT-LIN row cites "its computations C2 and C3". EMERGENT-LIN draft 1
dropped C2, so the row should read "C3 (and C1's regime map)".

**S3 (nit).** Q5b's candidate forms E, Q_B and P_C (SM:296) are conserved on ℤ/q, and so on the
finite L-amp truncation ≅ ℤ/2^N. They are not well defined on ℝ/ℤ (x² is not invariant under
x ↦ x + 1). State that Q5b's forms live on finite truncations only.

**S4 (nit).** D-EL adopts EMERGENT-LIN's definitions "as frozen there". EMERGENT-LIN has one
pending one-line fix (its R1: R-MEAN under the dynamically produced residual law). NL-DEPTH inherits
it automatically. No action is needed beyond noting that "as approved" is meant.
