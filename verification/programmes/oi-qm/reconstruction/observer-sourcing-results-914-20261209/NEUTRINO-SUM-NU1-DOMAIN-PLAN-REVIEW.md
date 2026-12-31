# Independent review: NU-1 plan (`neutrino-nu1.md`)

Reviewer: independent; I did not write the plan. I worked read-only, did no GitHub writes and consulted no neutrino data released after 2026-12-10 00:00 UTC.

## Verdict: ACCEPT WITH REQUIRED CHANGES

The question is well posed. It can be decided in both directions, and it is mostly not a duplicate of earlier work. The methods are sound and the budget is bounded. Blinding holds: no neutrino datum enters any step. The decision rule, however, does not cover every outcome. It also exempts one input (Condition 1) from its own sourcing test. It leaves the treatment of point values with open corrections to the executor's judgment. It defines "informative" in a way that departs from the predecessor's union rule without saying so. The plan text also contains expected outcomes and probe numbers. The decisive finite-part range lacks an independent control. Seven blocking findings (B1–B7) must be fixed before freeze.

## Verified facts

- `origin/main` = `38e846035`. `papers/Juno.md` is unchanged between `5d58ad54` and `38e84603`; its last change was `31d24c1d`, which is also the Status source in #1860. All cited commits exist: `5d58ad54`, `31d24c1d`, `d24ed0beb`, `3636d80f7`, and preservation head `5cbbb949` on `preserve/gravity-flavour-neutrino-873-1293-20261210`.
- The four `NEUTRINO-SUM-PROSPECTIVE-NEXT-*` files exist at `5cbbb949` in the stated directory. PR #1859 is open and unmerged, so these files are off `main`, as the plan says.
- Juno citations check out:
  - §2.2: λ = 1/(π√2) with an open dressing.
  - §2.3: V_ℓ = exp(λA₁+λ²A₂+O(λ³)) with A₁ and A₂ real antisymmetric.
  - §3.3: U_e3 = 2λ/3 + (b₁₂−b₁₃)λ²/√2 + O(λ³).
  - §3.4: Conditions 1 and 2, the cross term −1/9, and the A₁-only O(λ⁴) protection.
  - §3.5: −0.5 ≤ b₁₂−b₁₃ ≤ 1, with no derivation, and shifts of +0.0032 to +0.0044.
  - §7: O(λ³) control is required.
- SM §7.3 (lines 1046–1149 at `38e84603`) checks out:
  - 17:1:1 ratio, natural form;
  - the perturbative map, including b₂₃ = −1/9 − m₂₃⁽²⁾/(m_τ²−m_μ²);
  - "structural support" for the symmetric split from the democratic two-hop channel;
  - ρ = 0 from monomial orthogonality, with the chain retired;
  - first-order-squared contributions excluded;
  - the caveat λ²m_τ²/m_μ² ≈ 0.7;
  - deviations "reaching order unity relative to the target at physical λ".
- `book/ch08-juno.md` exists. A search of `verification/lean*` at `38e84603` for `PMNS|tribimaximal|U_TBM` finds nothing. #1860 has 0 comments; its NU-1 row reads `ready` / `not authorized`.
- The plan's probe numbers reproduce. I used mpmath at 30 digits with Conditions 1 and 2 at physical λ, for b₁₂−b₁₃ ∈ {−0.5, 0, 0.5, 1}:
  - r = 0.00489, 0.00551, 0.00613, 0.00676;
  - the sin²θ₁₂ shift = +0.00323 to +0.00439, which matches Juno §3.5;
  - z = 0.0175, 0.0225, 0.0281, 0.0344;
  - β(0.0225) = 0.0307.
- The predecessor result already proves t = t_finite + 25η/(3m), with m = 1−(ρ+η)². It already records that the ratio leaves ‖A₂‖ and b₁₂−b₁₃ free and that the order symbol gives no bound; its example is cλ³E₂₃. Its primary hypothesis is "the conditional Condition 2 sum … leaves this normalization [b₂₃=1] outside its score" (PLAN §Observable; RESULT §"What the pinned expansion controls").

## Findings

### Blocking

**B1. The decision rule does not cover every case.**
- POSITIVE requires all of (a)–(d) to pass, m > 0, and T informative.
- NEGATIVE requires at least one of (a)–(d) to fail.
- Two cases therefore have no verdict: (i) all inputs pass but T is not informative; (ii) all inputs pass but m ≤ 0 somewhere on 𝒟.

A rule with a gap invites post-hoc classification (§A.29).

**B2. Condition 1 is exempt from the sourcing test, and POSITIVE can be declared under a changed hypothesis.**
- §3 admits Condition 1 as "a labelled option". N1 then pre-states it as the scale input, but it is never put through the §5 sourcing test.
- Juno §3.4 calls b₂₃ = 1 a "normalization input", and it fixes sin²θ₂₃ ≈ 0.5507, one of the angles under test. Whether it was chosen with atmospheric data in view is exactly what the sourcing test exists to decide.
- The predecessor froze the primary hypothesis as Condition 2 alone, with b₂₃ = 1 outside the score. Under the current rule, a POSITIVE reached only through Condition 1 would certify T for a different hypothesis (Condition 1 ∧ Condition 2) than the frozen design.
- Swapping the hypothesis for the downstream NU-2 test is a scope decision, which belongs to the owner.

**B3. The sourcing test does not fix in advance how point values and λ→0 statements are treated.**
- For (d), the corpus gives λ as a point with an explicitly open emergent dressing (Juno §2.2, §6.3). The plan does not say whether such a point passes as Λ = {λ₀} or fails.
- For (b), SM's symmetric split, and the b₁₂ = b₁₃ that follows through the map, are second-order, λ→0 statements. SM says deviations reach order unity at physical λ and that "a test at physical λ requires exact diagonalization".
- Without a rule fixed now, the executor decides at N2 and N5 whether these inputs pass. Those are the verdict-determining steps.

**B4. Expected outcomes and numbers appear in the plan.**
- §1 quotes probe values: r ≈ +0.0049 to +0.0068, t_finite ≈ 0.18 to 0.22, β ≈ 0.031, and "the finite part may be informative".
- N1 states "Verdict: Condition 1 is the only scale input" and "(expected unbounded, to be shown)" before the check is run.
- §A.29 says to preregister the rule, not the expected numbers. These lines prime the executor and a reviewer. The quoted β is also not the plan's own z_a: the domain's lower z is about 0.0175, not 0.0225.

**B5. "Informative" departs from the predecessor's union rule without saying so.**
- §5 requires positive distance from I₋ **or** I₊.
- The predecessor's scoring rules state: "When both octants remain viable, separation in the union requires a positive distance from both."
- For any T near 0 with z ≤ 9/35, I₊ always intersects T, which is already proved in the predecessor. So "or" reduces informativeness to the lower-octant gap alone. That is the easiest criterion to pass, and it was chosen after a probe had been run.
- The choice may be defensible as a per-branch criterion, but it must be stated as one. The verdict must not read as a union separation.

**B6. The decisive finite-part range has no independent, non-vacuous control.**
- C3 (exact range inside the operator-norm band) has about 30× slack: probe values of 0.005–0.007 against 0.18–0.22. It would catch only gross errors.
- C2 and C1 test the λ² coefficient and the A₁-only case, not the A₂ exponential over the domain.
- An independent published value is available: the Juno §3.5 sin²θ₁₂ shift of +0.0032 to +0.0044, which I reproduced.
- The "certified grid with Lipschitz bound" needs an analytically derived Lipschitz constant. A numerically estimated one does not certify the range (Exactness and controls).

**B7. η\* is a sufficient threshold, but the plan reports it as the threshold "it would have to meet".**
- η\* comes from the conservative bound t_rem = 25η/(3m), so it is a sufficient condition.
- The true requirement can be looser. The plan's own interpolation construction gives the necessary threshold: the smallest η for which some E with ‖E‖ ≤ η, in the stated generator class, closes the gap.
- Reporting the sufficient threshold as the minimal requirement crosses the necessary → sufficient line of the Claim/evidence boundary.

### Non-blocking

**N1. Partial duplication should be stated.**
The predecessor already establishes scale freedom, freedom of b₁₂−b₁₃, and the absence of any bound from the order symbol (its cλ³E₂₃ example), within the scope of Juno plus its own plan. The new parts of NU-1 are four:
- the corpus-wide search (SM, book, `verification/**`, Issues);
- the provenance classification of the §3.5 range;
- whether the symmetric split survives the retired channel;
- the thresholds.

The N3(i) lemma, which reaches every unitary, strengthens the predecessor's example. Say so, so the result does not re-claim prior findings.

**N2. The interpolation lemma's generator class needs fixing.**
Juno takes A₁ and A₂ real antisymmetric, while the predecessor allows a complex anti-Hermitian E. State which class the lemma covers.
- For real E, the target is SO(3), up to the determinant and signs of U_TBM, not U(3).
- A rotation by π has no unique principal logarithm, and no real principal logarithm.
- Show that r covers [−7/6, 11/6] within the chosen class.

**N3. Citation of r.** Juno §3.4 and §4.3 never define r; the predecessor RESULT does. Fix the citation.

**N4. N3(ii) search reproducibility.** Fix the list of search terms and the scopes in the plan, so the result can show the search was exhaustive within its stated scope. #1860 currently has no comments.

**N5. N2(i) history search.** The phrase first appears in its current form at `3636d80f7`, but it may descend from earlier wording, including the book (`book/ch08-juno.md`, FULL). Search with `git log -S`/`-G` across `papers/` and `book/` on all history and all paraphrases, not only from the two anchor commits.

**N6. Process items.**
- Name the guiding draft PR and branch (§A.43) and the designated writer (§A.45 rule 3).
- Do not write into #1859's preservation branch; base a separate branch on it.
- Freezing the plan needs owner approval (§A.50 item 5).
- Add two rows to the invariant table: "verdict class emitted by the script from computed booleans" (§A.29, §A.44) and "plan SHA-256 recorded in the result".

**N7. N4 framing.**
- The m⁽²⁾ hierarchy is the one Condition 2 requires, not one that is derived, and SM retires the dressing chain (ρ = 0).
- Label the witness as a hypothetical realization tuned to the tested hypothesis.
- Report ‖E‖ only beside η\*, never as evidence that η is small.
- Count N4's 20 minutes inside the 90-minute cap.

**N8. Terminology.** The finding that "neutrino mass sum" means r, not Σm_ν, is correct and useful. Recommend recording it on #1860 when the result lands, under §A.49, as a separate authorized write.

## Required changes (exact)

1. **§5, coverage (B1).** Add the class **NEGATIVE (sourced but non-informative)**: (a)–(d) all pass and m > 0 on 𝒟, but T is not informative. Its output is T, with full label, as a conditional allowance, together with the width reduction that would make it informative. Add: "m ≤ 0 anywhere on 𝒟 ⇒ NEGATIVE (denominator), with the sub-domain reported." State that the classes are mutually exclusive and cover every case.

2. **§3, N1 and §5 (B2).**
   - Apply the sourcing test to Condition 1 at N1, including a provenance search for b₂₃ = 1, and record its outcome.
   - Render the verdict separately for **H₂** (Condition 2 alone, the predecessor's frozen primary hypothesis) and **H₁₂** (Condition 1 ∧ Condition 2).
   - State: "A POSITIVE under H₁₂ only does not certify T for the predecessor's hypothesis; using H₁₂ in NU-2 requires a recorded owner decision."

3. **§5, sourcing test (B3).** Add, fixed now:
   - (i) A point value whose corpus statement carries an explicitly open correction passes only as a stated condition ("correction neglected"). That label is carried into T, and T is also reported with the correction as a missing input.
   - (ii) A relation the corpus establishes only as a λ→0 or strict-second-order statement does not fix a value at physical λ. It passes only as a stated condition with that label.
   - (iii) "Angles under test" means any neutrino-angle measurement, past or future.

4. **§1 and N1 (B4).**
   - Delete the probe values from §1, keeping at most "a drafting probe exists and is not evidence".
   - Replace N1's "Verdict: Condition 1 is the only scale input" with "Verdict: the list of scale inputs found, each with its sourcing outcome".
   - Delete "(expected unbounded, to be shown)".

5. **§5, informative (B5).**
   - Report d₋ and d₊ separately.
   - Define "informative (per branch)" as d_± > 0 for that branch and "informative (union)" as d₋ > 0 and d₊ > 0.
   - Fix now which of the two POSITIVE requires. The result states the other, and states that a per-branch POSITIVE supports no union separation claim (predecessor scoring rule).

6. **§6, a new control C6 (B6).** The pipeline must reproduce the Juno §3.5 shift range of sin²θ₁₂ (+0.0032 to +0.0044 at the quoted precision) for −0.5 ≤ b₁₂−b₁₃ ≤ 1 under Conditions 1 and 2 at λ = 1/(π√2). A miss voids N3(iii).
   - Require t_finite,exact to come from interval arithmetic (e.g. `mpmath.iv`) or from a grid with an analytically derived Lipschitz constant, stated in the result.
   - Add C6 to the halt list in §7.

7. **N3(iii) and §5 NEGATIVE output (B7).**
   - Rename the threshold to η\*_suff ("sufficient under the operator-norm allowance").
   - Add η\*_nec: the smallest η for which some E with ‖E‖ ≤ η, in the N2-fixed generator class, moves r to the gap, computed from the interpolation construction or certified to stated bounds.
   - Report both, and use "would have to meet" only for η\*_nec.

8. **Non-blocking (recommended).**
   - N1: add a "prior results already established" paragraph.
   - N2: state the lemma's class and the boundary case.
   - N3: cite the predecessor for r.
   - N4: fix the search terms.
   - N5: run the full-history paraphrase search.
   - N6: name the branch, PR and writer, add the two invariant rows, and note §A.50 item 5.
   - N7: add the N4 labels and keep N4's time inside the cap.
