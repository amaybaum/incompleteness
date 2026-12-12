# Independent result review: NU-1 theory domain for the solar–atmospheric residual

Reviewer: independent; I did not write the plan, the plan review, the result or the script. I worked read-only on the repository and on GitHub. I consulted no neutrino oscillation data, fit or publication released after 2026-12-10 00:00 UTC.

## Verdict: ACCEPT WITH CHANGES

Both verdicts, **H₂: NEGATIVE (missing input)** and **H₁₂: NEGATIVE (missing input)**, follow from the preregistered decision rule over green controls. They do not depend on the contested Condition 1 judgement: inputs (b) and (c) fail under both hypotheses, and the class stays the same with Condition 1 admitted. The script reproduces byte for byte. The rigorous enclosure, both lower-branch thresholds, the η\*_nec witness, the exact witnesses of the interpolation lemma and C6 all check out against my own independent implementation. The negative outcome is kept as a negative outcome: the result does not state or imply that the relation is falsified, and "Physical measurement sourcing remains NOT PASSED" is retained. No premise is adopted. No external datum enters any computation.

Changes are needed for five reasons:
- the owner's execution authorization is not quoted (§A.42 item 7);
- one sentence states a conditional finding as holding "independently of the inputs";
- the history of Condition 1 is described as starting at a commit that is not the first in the repository;
- printed enclosure endpoints are rounded to nearest, not outward;
- two choices that the plan leaves to the executor are not recorded as readings.

None of these changes a verdict, a threshold or a control.

| Artifact | SHA-256 |
| --- | --- |
| Result `NEUTRINO-SUM-NU1-DOMAIN-RESULT.md` (reviewed version) | `4c0151364206343c8f0d7af6ea87c6d8744e2d3641a92f2765aaee1246ad4f68` |
| Script `nu1_domain_check.py` | `5e0eb3badbaff32f01e8fe829a42648aa7872ad51f61e2fa3c5ad20d5d68d142` |
| Script standard output | `714aeb0dad145c7603728cce6bd713302579c1c1b6740d527bedd16e38eea462` |
| Plan at `1bc6e9e954033a863addc5e5445763462f14409b` | `99e4fbedfffe30eb5abdce78a5ac4a923bbb3f10acb9f7cbf46a717a5e8f65ce` |
| Plan review at the same commit | `75c23842a097bd067e0b61fe6d9790c853178e6d347827c1d93f26052466950d` |

## What I reproduced

- **Script.** I ran a copy in a fresh directory with `python3 -I` (Python 3.13, mpmath 1.3.0, sympy 1.14.0). It took about 20 s of CPU. The output SHA-256 equals the stated `714aeb0d…`. Every control is `true`, and every quoted field matches the result text.
- **Independent implementation.** I wrote my own code with the Rodrigues closed form for the exponential, my own observables, and my own I± and thresholds. It shares no code with the script. On 𝒟₁₂, 3001 points give:
  - r ∈ [0.0048944155, 0.0067602696], extremes at d = −0.5 and d = 1;
  - z ∈ [0.0175203226, 0.0343670781];
  - all of these lie inside the script's enclosure.
- **C6.** My shift of sin²θ₁₂ is +0.003234218 to +0.004390949. This matches the script, Juno §3.5, and the value re-derived in the `d24ed0beb` commit message (+0.003234 to +0.004391).
- **TM1 projections at η = 0.** I₋ = [−0.30458, −0.023777] and I₊ = [−0.047454, 0.209674]. The rigorous enclosure lies inside I₊, so d₊ = 0 holds rigorously and not only as "not certified positive". d₋ > 0.
- **Lower-branch thresholds.** I evaluated them on point values, which is tighter than the interval version but not rigorous between grid points:
  - quotient form: η = 0.0025452564;
  - plan form: η = 0.0024917217.

  Both lie slightly above the executor's certified values (0.002539187343 and 0.002485814561). That is the expected direction, since interval overestimation makes the certified values conservative.
- **η\*_nec witness.** E = 0.005781·n at d = −0.5 gives r = −0.00799582303823. The upper end of I₋ at that η is −0.007991626181, so r lies inside I₋.
- **Scale freedom under H₂.** r(s) at s = −20, −5, 5, 20 agrees with the script to six digits.
- **Union non-informativeness beyond the candidate range (spot check).** With Conditions 1 and 2, λ₀ and E = 0, I took d ∈ {−20, …, 10}. At every point with z < 1/3, r lies in the upper-octant TM1 interval for that point's z. The result's finding therefore does not hinge on the unsourced range −0.5 ≤ d ≤ 1.
- **Bound-search counts.** I reran them at `675c55960` over the 3703 files in scope. They reproduce to within two lines per term; for example `convergence` gives 235 against 234 and `A_2` gives 192 against 190, with the difference coming from pathspec handling. The equal counts for `Cond 2` and `Condition 2` (141) are a coincidence: the line sets differ.
- **Corpus anchors.**
  - `papers/Juno.md`, `papers/SM.md` and `book/` are unchanged between `38e84603` and `675c55960`.
  - The diff over that range introduces no neutrino data.
  - Juno line 212 (Condition 1), line 270 (the d range) and SM line 1144 (the split, ρ = 0, the λ→0 caveat) are as cited.
  - No PMNS or TBM code exists on `main`. This supports the N4 skip.

## Findings

### 1. Condition 1 sourcing (N1(ii)): the outcome stands, but the history is incomplete and the decisive step is a reading (required)

- **Earlier history.** The result says the first occurrence "in the repository" is `334eef0a3` (2026-05-14). That is the first occurrence in `papers/` and `book/`, which is the scope the plan names. `git log --all -S'b₂₃ = 1'` without a path finds earlier root-level `Juno.md` uploads:
  - `77ac23ceb` (2026-04-30): "Condition 1 (natural normalization). Take b₂₃ = 1. This sets A₂ to enter the perturbation series at unit strength relative to λ² — the standard convention against silent rescaling".
  - `2647b8962` (2026-04-30): the "labeling convention rather than a physical input" wording.

  The file at `77ac23ceb` already compares sin²θ₂₃ = 0.5507 with the NuFIT 6.0 fit. The antecedents give the same class of reason, a convention, so the outcome is unchanged.
- **The relabelling.** It is correctly traced to `3636d80f7`. Its commit message cites internal review items and states no reason for the change.
- **The judgement.** The test requires a statement that fixes the value "for a reason other than agreement with the angles under test". The corpus did state a reason, convention. The executor rejects it because the maintained text contradicts it: with λ fixed independently, b₂₃ sets the physical size of Δ₂₃. I agree with that argument. I checked it: λ also multiplies A₁, so the scale of A₂ cannot be absorbed into λ. But whether a recorded reason that is invalid counts as a reason is a choice the plan's wording leaves open. The judgement is therefore correct on the maintained corpus and the substance, but it is a reading, not a mechanical outcome. It is not verdict-determining (`verdict_if_condition1_passed` is unchanged).
- **Required.**
  - Replace "First occurrence in the repository" with "First occurrence in `papers/` and `book/`".
  - Add one sentence naming `77ac23ceb` and `2647b8962` as earlier root-level antecedents with the same convention rationale.
  - Add to "Readings recorded where the plan leaves a choice": "7. A reason recorded in an earlier revision and contradicted by the maintained statement is not treated as fixing the value; the class is unchanged if it were (field `verdict_if_condition1_passed`)."

### 2. The b₁₂−b₁₃ range (N2(i)): confirmed

The range first appears at `d24ed0beb` with no derivation. The owner decision that commit cites (#1169 comment 6894115930, G-F row) quotes the resulting shift and does not derive the range. I found no antecedent in `verification/`, including the research archive and the frozen audit snapshots, which only quote the manuscript sentence. "Does not pass" is correct. *Optional:* note that the cited owner decision supplies the shift, not the range.

### 3. Rigor of the enclosure and the allowances (required: rounding; recommended: plan-form argument)

- **Interval exponential.** The method is rigorous:
  - interval matrix products enclose G^k/k! for every G in the box;
  - entrywise |(G^k)ᵢⱼ| ≤ ‖G‖₂^k ≤ μ^k, with μ the upper end of the interval Frobenius norm;
  - Σ_{k≥25} μ^k/k! ≤ 2μ²⁵/25! whenever μ ≤ 13, and the assert enforces μ < 12;
  - λ, U_TBM and r = Q/w are all evaluated in interval arithmetic.
- **Quotient form.** It is rigorous as well:
  - each squared-entry change is at most 2η, because ‖e^{X+E} − e^X‖ ≤ ‖E‖ for skew-Hermitian X and E;
  - this gives |ΔQ| ≤ 4η + 2η + (7/6)·2η = 25η/3 and |Δw| ≤ 2η;
  - q/w is monotone in each argument when w > 0, so the four corners bound it.
- **Bisection.** The bisection that gives η\*_suff assumes the certification is monotone in η. It is: T widens as η grows, and the upper end −2τ_a/3 of I₋ rises as z_a = z_lo − 2η falls. The result should state this.
- **Plan form.** The plan form omits 2η|r|/w. Its threshold is nevertheless valid, and not only through the executor's indirect argument that it lies below the quotient threshold. The direct argument has two ingredients:
  - m = 1 − (ρ+η)² ≤ 1 − z′ for every perturbed point, because |U_e3| ≤ ‖V − I‖ ≤ ρ + η, using the zero (e,3) entry of TBM;
  - r > 0 on 𝒟₁₂.

  If Q′ ≥ 0, then r′ ≥ 0, which lies above every point of I₋. If Q′ < 0, then r′ ≥ Q′/m ≥ (Q_min − 25η/3)/m ≥ r_lo − 25η/(3m), because Q ≥ m·r ≥ m·r_lo. *Recommended:* add this two-line argument beside the existing sentence.
- **Rounding (required).** The printed endpoints come from `mp.nstr` and are rounded to nearest. The unrounded enclosure is r ∈ [0.0048264673516…, 0.0068366771606…] and z ∈ [0.0175200089404…, 0.0343676893175…]. The printed lower endpoints 0.0048264674 and 0.017520009 therefore lie inside the true enclosure by about 5×10⁻¹¹. The finding is not affected: the enclosure overestimates the true range by about 7×10⁻⁵. Printed numbers called a "rigorous enclosure" must still be rounded outward. **Required:**
  - print the enclosure endpoints rounded outward (lower 0.0048264673, upper 0.0068366772; z lower 0.017520008, upper 0.034367690);
  - print η\*_suff values rounded down;
  - or state that the printed values are rounded to nearest and that the certificate is the unrounded output.

  The script and its expected digest change only if the printing changes.

### 4. Interpolation lemma and exact witnesses (confirmed)

- U = I, i.e. V\* = U_TBM, gives x = y = z = 0 and r = −7/6.
- The cyclic permutation (rows (0,1,0), (0,0,1), (1,0,0)) gives |U_e2| = |U_μ3| = 1 and z = 0, so r = 2 + 1 − 7/6 = 11/6.
- Both V\* = U_TBM·Pᵀ have determinant 1 exactly (sympy). This is consistent with det U_TBM = 1 and an even permutation.
- The bounds x, y ∈ [0,1] follow from row and column normalization.
- {z = 1} = {V e₁ = ±U_TBM e₃} is two circles in SO(3). Their complement is connected, so the intermediate value theorem gives the whole interval [−7/6, 11/6].
- The rotation-by-π case is handled.
- The complex class reaches U(3) ⊃ SO(3), with the same bounds.
- C4 uses a non-π target and reproduces it to 10⁻⁴⁰, with |r|/λ² → 0.

The lemma is a correct paper derivation backed by exact witnesses.

### 5. Readings, N4 and the decision rule (required: two readings; one wording)

- **The six recorded readings.** All are consistent with the plan:
  - reading 1 follows the plan's §3 table and review B2;
  - readings 2 and 3 add a rigorous variant without replacing the plan form;
  - reading 5 follows from d₊ = 0;
  - reading 6 is acceptable: POSITIVE needs union informativeness, and the result shows that no width or scale bound achieves it ("no narrowing of the domain within the candidate inputs").
- **N4.** The skip is justified. SM §7.3 fixes only off-diagonal second-order ratios in the m_e → 0 limit, and no charged-lepton code exists on `main`.
- **Two unrecorded readings.**
  - The thresholds are computed on the *candidate* domain 𝒟₁₂, because N1 and N2 yield no domain while the plan says "on the N1 and N2 domain". This is a choice and belongs in the readings list. *Required:* add "8. With no sourced domain from N1 and N2, N3(iii) is evaluated on the candidate domain 𝒟₁₂ built from the corpus's stated (unsourced) inputs; the thresholds are conditional on it."
  - In the script, the sourcing booleans (`src`) and `unresolved = []` are transcriptions of the paper records N1, N2 and N3(ii). Only the controls, the class ordering, m and d± are computed. *Required:* in the verdict header, after "generated by `nu1_domain_check.py`", add: "from the sourcing outcomes of N1, N2 and N3(ii), transcribed into the script, and the computed controls, denominator and distances".
- **Decision rule.** With these readings, the verdict follows the preregistered rule exactly:
  - the controls are green;
  - no item is unresolved;
  - (b) and (c) fail, so NEGATIVE (missing input) applies under both hypotheses;
  - the output lists the missing inputs, η\*_nec as the only threshold an input "would have to meet", η\*_suff, the width and scale requirement for the union, and the finite-part T labelled as a conditional allowance;
  - T is reported twice under rule (i).

### 6. Claim/evidence boundary (required: one sentence)

The verdict paragraph says: "Independently of the inputs, no allowance containing the finite exponential's values is informative in the union of octants, because those values lie in the upper-octant TM1 projection at every point of the candidate domain." The finding is conditional on the candidate domain (Conditions 1 and 2, −0.5 ≤ d ≤ 1, λ = λ₀). Under H₂ it is conditional on scale ranges that contain s = 0. As worded it reads as unconditional.

**Required:** replace "Independently of the inputs," with "On the candidate domain 𝒟₁₂, and under H₂ on any scale range containing \(s=0\),".

The rest holds:
- "This outcome does not falsify the second-order relation" is stated, and §7's scope is respected.
- Condition 1's outcome carries "does not assert that the value was fitted to data".
- The Scope section separates what is established from what is not.
- N4 is not used as evidence.
- No available→derived or witness→theorem drift.
- No premise is adopted.

### 7. Blinding and external data (§A.24): confirmed

No experimental value enters any domain, design range, allowance, threshold or control. The "JUNO" input to C6 is the Juno paper's §3.5 shift, a theory output of the minimal truncation, not JUNO data. The only experimental references in the result are historical: the NuFIT 6.0 comparison quoted from `334eef0a3`, an inferred global-fit quantity published in 2024. They are cited as provenance in the sourcing trace and enter no computation. N4 did not run, so no lepton masses were used. The repository state used (`675c55960`, committed 2026-12-10 06:58 UTC) adds no neutrino data relative to `38e84603`. No data was fetched.

### 8. Owner authorization (§A.42 item 7) (required)

The result does not quote the execution authorization. It is owner `amaybaum`, 2026-12-10T06:57:24Z, amaybaum/incompleteness#914 comment 7578003806, item A. I read it on GitHub. #1860's planning-status row for NU-1 still reads `not authorized`. That is staleness in the planning record (§A.45 rule 3 maintenance), not a defect of this result.

**Required:** insert after the "Accountable Issue" paragraph:

> **Authorization.** Owner `amaybaum`, 2026-12-10T06:57:24Z, recorded at #914 comment 7578003806 (the owner replied "Approved" to adopting decision text A–G). Item A: "Approve execution of all nine independently accepted plans within their exact reviewed digests, hypotheses, resource limits and acceptance criteria … Start the following seven investigations immediately and concurrently: … NU-1. … Require one independent result review per investigation. … Maintain experimental blinding for NU-1. Do not adjust theoretical allowances using future experimental outcomes." The planning-status block of #1860 has not yet been updated to record it.

### 9. Hygiene and reproducibility (confirmed; one recommendation)

- No local or scratch paths and no model identifiers appear in the result or the script.
- Status words in capitals are the plan's verdict-class labels and the owner's quoted phrase. §A.32 and §A.33 govern `papers/` and are not engaged here.
- §A.42 item 1 is met:
  - the command is stated;
  - the expected digest and fields are stated;
  - Python, mpmath and sympy versions are pinned;
  - the output is deterministic.

  The commit becomes reachable from `main` on landing.
- The script has 137 lines, within the 150-line budget, and runs in under a minute.
- *Recommended:* give the run command as `python3 -I …`, and state the match semantics of the bound-search counts (case-insensitive substring, one count per line).

## Points beyond the result (not required here)

- **Propagation.** The provenance findings bear on manuscript text and are routed to a separate propagation unit, as the plan requires:
  - the Juno §3.5 range is unsourced;
  - Condition 1 rests only on an input statement;
  - SM §7.3 still says "structural support" for the symmetric split beside the ρ = 0 retirement of its channel.
- **Union rule.** Under the union rule, the residual r alone cannot separate from upper-octant TM1 for any allowance containing the realized finite-part values with z ≤ 9/35. This extends the predecessor's exact-sum sensitivity control to the finite exponential, and in my spot check to every d with z < 1/3. It bears on NU-2's design: the predecessor already notes that joint resolution of x, y and z can still exclude TM1 where the scalar bands meet.
