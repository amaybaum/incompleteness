# Independent reviews of ENERGY-INV

The full texts of the independent non-author model reviews of this unit, in the order delivered, as each reviewer returned it to the coordinating session. A review is evidence of model review, not independent mathematical verification (§A.46 item 8).

**Redactions (§A.42 item 4).** 2 local path references, each marked inline as "[local path redacted]".

**Normalizations.** 2 headings inside the reviews are demoted by two levels. No other character of a delivered text is changed.

***

## 1. Plan review: plan rev0 at `24f48bee`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 18:20 UTC.

**Independent plan review: ENERGY-INV plan rev0 at `24f48bee` (branch research/energy-inv-873-20261130, PR #1688; D = c862eb5a)**

**Verdict: REVISE.** The plan is well built. Its paper route is sound and should close for class P. Two defects stop it being fit to freeze:
- C-POS-1 states its known answer wrongly.
- T4b's uniqueness clause lets an integrable generalized-Gibbs case through as a physical candidate, which is the outcome the owner's scope forbids.

Everything else is a small fix.

**How I checked.** Read-only throughout: `git show` at D and at the branch head, plus one `gh api` GET of #873 c.7287260174. I ran one script, `python3 -I` with the standard library only, at [local path redacted]:
- the mover substitution under SM:296's convention, on random states for (q, α) = (3,1), (3,2), (5,4), (2,1) at L = 7;
- the C-LIFT witness;
- the Rule 184 conserved-density rank at w = 2, by exact rational elimination for L = 4–8.

##### Required changes

**1. C-POS-1 has the mover directions reversed in this plan's convention.**
- The plan takes F(u,v) = (v, Av − u) from SM:296, with (u,v) = (x(t−1), x(t)).
- By hand, with a_z = u_z − αv_{z+1}: a′_z = v_z − α(α(v_z + v_{z+2}) − u_{z+1}). With α² = 1 this is α(u_{z+1} − αv_{z+2}) = **α a_{z+1}**. Likewise **b′_z = α b_{z−1}**.
- My script confirms this for all four (q, α) pairs, and the plan's version fails for all of them.
- The plan copied the formulas from R1-INF Prop. 6. R1-INF uses the opposite ordering, F(u,v) = (αSu − v, u) (R1-INF:66), and in that convention its formulas are correct. G3-HOM §1.2, which uses SM's convention, has a′ = a_{i+1} (left transport), which agrees with my result.
- Fix: restate C-POS-1 in SM's convention, or state R1-INF's ordering explicitly.
- Also: EVIDENCE S9 should note the convention difference, and S5 should note that Main:298's update uses the (x(t), x(t−1)) ordering.
- Also: name α for the expected counts. G3-HOM's counts (q = 3: 4 at w = 2) are for α = 1. At q = 3, α = 2, R1-INF predicts 2.
- This matters because a control whose stated known answer is wrong either fails or gets silently fixed after the fact (§A.21).

**2. T4b's uniqueness clause does not stop the generalized-Gibbs case; C-T4 has to test this.**
- The clause asks for uniqueness only "at its range", or allows selection "by T4d".
- Counter-case: d = 1, α = 1, q ≥ 5. The density ρ = ½(lift(a_z)² + lift(b_z)²) is a T2 density, because any function of a single mover value is conserved. On slowly varying states with no boundary crossings it matches the wave energy, so T4d is met. "Selected by T4d" then satisfies the uniqueness clause, although infinitely many independent T2 densities exist across ranges. With T3, T4a and T4c holding automatically (change 3), this integrable class could reach EXISTS-PHYSICAL-CANDIDATE.
- C-T4 at q = 2 returns NOT-MET only because T4d cannot be evaluated at q = 2, which is a fragile reason.
- Fix:
  - Make the clause cover all ranges, for example: T4b is NOT-MET if the space of nontrivial T2 densities modulo trivial ones, taken over all finite ranges, is not spanned by ρ up to μρ + λN (or up to a stated finite set of symmetry charges).
  - Don't let T4d selection discharge that clause.
  - Add a C-T4 case where T4d can be evaluated (d = 1, α = 1, q ≥ 5, with the ρ above), with expected answer T4b NOT-MET.

**3. "No criterion is met by mathematical availability" is not accurate as written.**
- T4c (additivity up to a boundary term) holds for every finite-range density.
- T4a's "two states with the same site count" is vacuous on a fixed torus, where N is fixed. So T4a holds for any nonconstant density.
- T4b's "β non-constant" part holds almost generically.
- Fix: say that T4a and T4c are necessary conditions that any nontrivial finite-range T2 density meets automatically, and that the discriminating content is T4b's uniqueness clause (as fixed in change 2), T4d, and T3. Also repair T4a's wording, for example by fixing the site count of V.

**4. The coboundary range in §2.2 is wrong.**
- If g_j has range r on the window {0,…,r}^d, then g_j∘σ_j − g_j needs r+2 sites in direction j, so it does not fit in W.
- Fix: g_j must have range r−1 in direction j and r in the others, so the trivial space lies inside the window's function space. C-N's "stated dimension" depends on this.

**5. Make the inclusion step of E1's certificate explicit.**
- The certificate logic itself is correct and points the right way. rank_Q ≥ rank_P for both the equation matrix and the trivial generators, so dim S_Q ≤ n − rank_P(M) = rank_P(T) ≤ dim T ≤ dim S_Q, which forces S_Q = T.
- But it rests on "every true T2 density satisfies every equation". T2 is defined as "conserved for L ≥ L₀(r)" with L₀ unspecified, while the sampled L are as small as 5.
- Fix: either have D1 prove that T2 is equivalent to conservation on the infinite lattice, which implies conservation on every torus (torus states are periodic lattice states, and A agrees at every L ≥ 1), or fix L₀(r) explicitly and sample only L ≥ L₀.
- Note the asymmetry: wrap-around at small L only adds spurious solutions, which E1 already sends to CANDIDATE. It never invalidates a NONE result once the inclusion holds.

##### Nits

1. **C-LIFT: state the integer-lift convention.** The witness reproduces: u = 0, v = (0,0,2,0,2) goes to u′ = (0,0,2,0,2), v′ = (2,2,0,1,0), and E goes 8 → 5. Both are ≡ 2 mod 3, consistent with SM:296. But this holds only with E = u·u + v·v − u·Av evaluated on the representatives with Av computed over ℤ. If Av is reduced mod q first, E′ = 17. Either way E is not conserved, but the known answer's number depends on the convention.
2. **T3 is automatic.** For a finite-range conserved density of a CA (and F is a CA on (u,v)), a finite-range current always exists (Hattori–Takesue 1991, in the plan's own reading list). So NO-CURRENT-IN-CLASS cannot be reached. Recast T3 as a construction that reports the current's range and non-uniqueness.
3. **Ladder wording.**
   - In rungs 4 and 5, read "not met" as "not MET", so that NOT-EVALUATED counts. Without this, T2 EXISTS with a NOT-EVALUATED criterion falls to UNDECIDED without saying so.
   - State that an unconfirmed CANDIDATE is not a CONFLICT with D3; only a confirmed CANDIDATE, or a D3 EXISTS against NONE-AT-RANGE-r, is.
4. **D4.** "α a unit mod every p dividing q" follows from α being a unit mod q. The p^{j−1}κ step is sound: take the largest i with p^iκ ≠ 0. That element lies in p^{k−1}(ℤ/p^k)[x^±]², where F̂ acts as F̂ mod p. I expect D4 to close.
5. **D2 is sound, and the plan is right not to cite C-ENV.**
   - The argument: F̂ is [[0,−1],[1,A]], with characteristic polynomial t² − At + 1. F̂^nκ = x^yκ with κ ≠ 0 over the domain F_p[x^±] forces D_n(A) = x^y + x^{−y}. D_n is monic of degree n in A, and x_j^{±n} has coefficient α^n ≠ 0, so for d ≥ 2 there are at least 2d ≥ 4 monomials. Contradiction.
   - This matches C-ENV REPORT Node 4, Proposition 4.1 and Corollary 1.2. The plan needs only the special case of eigenvalue c = 1.
   - C-ENV's PRESERVATION.md §3 lists that step as "partially verified: P-here, model-reviewed", so the plan is right to re-derive it rather than cite it (§A.46 item 7).
   - C-D2 is a genuine, non-vacuous control.
6. **Weakest step.** I agree it lies in D1, but I would name it more precisely: the trivial-space lemma (all κ ≠ 0 translation-sums vanish ⇔ constant plus coboundary) together with the torus-versus-lattice equivalence of change 5. Both are standard (Hattori–Takesue; Pivato 2002) and should be checked against those sources at CK-C. D1's reduction itself is plausibly right:
   - c(λ), the translation-summed coefficient, must be constant on F̂-orbits and supported on patterns that fit in the window, which forces finite orbits modulo translations.
   - For real ρ, c(−κ) is the complex conjugate of c(κ).
   - D1′ follows by taking y ∈ Γ′.
7. **T1/T2 separation (§2.3) is correct.** cos(2πE/q) is a product of local phases, not a sum. The lift identity Σ lift = lift(Σ) + kq holds.
8. **E1 bounds are proportionate.** At most 256 unknowns, local, minutes. Given that D1–D4 are likely to close, E1 serves only as a cross-check, which the plan already says. OQ-4's default is fine.
9. **The C-POS-2 known answer is confirmed.** Rule 184 at w = 2 has a 3-dimensional conserved space: constants, the coboundary x₁ − x₀, and the particle number x₀. That is exactly one nontrivial density for every L = 4–8. The flux x_i(1 − x_{i+1}) is correct.
   - E1 as specified handles second-order (u,v) states. State how first-order Rule 184 is encoded.
10. **C-NEG-1 can be derived by hand.** States u = 0, v = e₀ and u = e₀, v = 0 force the u and v coefficients to zero. The trajectory (e₀, e₀) → (e₀, e₋₁+e₀+e₁) → (e₋₁+e₀+e₁, e₋₂+…+e₂) moves N_uv from 1 to 3, which kills the uv coefficient.
11. **EVIDENCE spot-checks at D are all accurate:** SM:292/294/296/298, Main:298/370/738 (items (vii), (x), (xiii)), GR:58, Sub:135, R1-INF Prop. 6 (:212–245), G3-HOM §1.2, and C-ENV Node 4 with its PRESERVATION §3 status.
    - S2's degree-≤2 statement about the rounded rule sits at SM:292, not SM:294.
    - The §A.42 item 8 trace is correct: `17cef481` and `074cb7db` exist and are used only as provenance, and the gap is confirmed at D by the corpus search.
    - The authority quote matches c.7287260174 (amaybaum, 2026-11-30T18:03:09Z). The scope text there is the coordinating session's restatement, which OQ-1 handles.
12. **The OQ-7 tension is real but narrow.** SM:292's generic "only modulo q" has a parameter-specific exception at d = 1, q = 2, α = 1, where 2E = N_L + N_R as integers. SM's conclusion that no real positive-definite energy is supplied is unaffected. Defaults OQ-1 to OQ-7 are reasonable.
13. **Exclusions and coordination are adequate.**
    - E3: T4b's shell counts are used only as a test of thermal role.
    - H-GROW is excluded.
    - #1169: T4a stays on the substratum side only, and OQ-3 is a sensible default.
    - Nothing is adopted.
    - The Q-P3 interface avoids duplication.
    - The §A.31 pressure test and the productivity test are concrete and fixed in advance.

**Expected outcome (feasibility note, not a result).** Once D1, D1′, D2 and D4 are written out, class P is likely to receive MOD-Q-ONLY for every q with α a unit. The controls and T4 then serve mainly the d = 1 calibration, which is why changes 1 and 2 matter before freeze.

***

## 2. Delta review: plan rev1 at `ea0c350b`. Verdict: ACCEPT

Delivered to the coordinating session at 2026-11-30 18:27 UTC.

**Delta review: ENERGY-INV plan rev1 at `ea0c350b` against rev0 at `24f48bee` (PR #1688)**

**Verdict: ACCEPT.** All five required changes and nits 1–10 are addressed as I specified. Rev1 changes nothing else of substance.

**How I checked.** Read-only: `git diff` (plain and word-level) of PLAN.md and EVIDENCE.md between the two commits. I re-ran checks with `python3 -I` and the standard library only, in [local path redacted] (chk.py and chk2.py).

**Required changes**
1. **C-POS-1 (fixed).** It is now stated in SM's convention F(u,v) = (v, Av − u), with a′_z = αa_{z+1} and b′_z = αb_{z−1}, and it notes R1-INF's reversed ordering. The counts now name α.
   - Re-run: the new statement holds on random states for (q, α) = (3,1), (3,2), (5,4), (2,1) at L = 7.
   - At w = 2, q = 3, L = 5 and 6, the nontrivial count is 4 at α = 1 and 2 at α = 2, both as stated. This is a mod-P rank over 600 sampled states, an upper bound that matches the predicted counts; the trivial span was counted by hand as 9.
   - EVIDENCE S9 and S5 now carry the convention difference.
2. **T4b(ii) (fixed).** Uniqueness is now required across all finite ranges, and a T4d selection explicitly does not discharge it. The only exception is a set of symmetry charges frozen before S4, which is empty at rev1.
   - C-T4-2 is a genuine known-answer control. Its expected answer (independent T2 densities beyond ρ, such as ℓ(a_z)ℓ(a_{z+1})) comes from mover transport, independently of the T4 rule, and it fails a rule that lets T4d select.
   - ρ = ½(ℓ(a)² + ℓ(b)²) at α = 1 is conserved exactly on random states at q = 5 and 7, L = 9.
   - Its continuum limit is φ_t² + φ_x², which is μ = 2 times the wave energy density, so T4d is met as the control states.
3. **T4 preamble and T4a (fixed).** The preamble now says correctly that T4a, T4c and T4b(i) are automatic and do not discriminate. It locates the discriminating content in T4b(ii), T4d and the T3 construction, and never counts T4a or T4c as evidence. T4a now fixes the region V.
4. **Coboundary generators (fixed).** g_j now has range r − 1 in direction j and r in the other directions, so g_j∘σ_j − g_j is a function on W. There are none at r = 0. C-N computes the trivial-space dimension from these generators.
5. **Lemma P and the E1 inclusion step (fixed).** Lemma P is correct:
   - An L-periodic configuration is kL-periodic, and its window contents depend only on x mod L. So the total on the kL-torus is k^d times the total on the L-torus.
   - F commutes with the lift. SM's torus A = αΣ(T_j + T_j⁻¹) agrees with the periodic lattice rule even at L = 1 and 2, where neighbours count with multiplicity, as the plan states.
   - So conservation for all L ≥ L₀ implies conservation for all L: choose kL ≥ L₀ and divide by k^d. The Γ′-periodic case is preserved because Γ′ still divides kL.
   - E1's inclusion step now rests on Lemma P, and wrap-around at small L can only add CANDIDATEs.

**Nits**
- **N1 (C-LIFT, done).** The integer-lift convention is stated (Av computed over ℤ).
- **N2 (T3, done).** T3 is now a construction labelled CURRENT-CONSTRUCTED; NO-CURRENT-IN-CLASS is removed. Hattori–Takesue's statement and the dimensions it covers are confirmed at CK-C, with E2 or UNDECIDED as the fallback.
- **N3 (ladder, done).**
  - "not MET" now explicitly includes NOT-EVALUATED.
  - CONFLICT is now defined precisely, and an unconfirmed CANDIDATE is not a conflict.
- **N4 (D4, done).** D4 uses the largest-i step.
- **N5 (D2, done).** D2 is written out, and C-ENV is still not cited as established.
- **N6 (weakest steps, done).** These are now named as the trivial-space lemma and the torus-against-lattice equivalence. The §A.31 pressure test and CK-C are updated to match.
- **N7 (C-POS-2, done).** Rule 184 is encoded as a first-order map, with the dimension 3 / one nontrivial density answer.
- **N8 (C-NEG-1, done).** The hand derivation is written out and checks: a + b = 0 and b − a = 0 from the two one-site states, then the uv count goes 1 → 3, so e = 0.
- **N9 (EVIDENCE S2, done).** The SM:292 attribution is corrected.
- **N10 (OQ-7, done).** OQ-7 is stated as a narrow, parameter-specific tension.

**Nothing else changed in substance.** The remaining edits are revision headers and cross-reference renames (C-T4 to C-T4-1, and N4/N5 in EVIDENCE). The authority, exclusions, coordination, bounds, stages and owner-question defaults are unchanged.

**Optional nit.** Any later amendment that names symmetry charges under T4b(ii) should state that it goes through the CK-B amend-and-re-review path.

***

## 3. Result review (S6): VERDICT-S5 at `1e7d63f5`. Verdict: REVISE, edits only

Delivered to the coordinating session at 2026-11-30 19:09 UTC.

**S6 independent result review: ENERGY-INV (#873), S5 verdict at `1e7d63f5` (frozen plan `ea0c350b`)**

**Verdict: REVISE, edits only.** The negative result holds. I found no gap in its load-bearing steps, and all three scripts reproduce byte for byte. Four wording edits to VERDICT-S5.md are required, because a few statements say more than the evidence does. They need no re-derivation and no re-run, and the committed checkpoints stay unchanged.

**Re-runs.** Each script was taken from `1e7d63f5` and run with `python3 -I` in a fresh directory; all exit 0.

| Script | Script sha256 | Output sha256 | Result |
|---|---|---|---|
| s3_controls.py | fcfda046… | **bbdfa28a**5af64f43… | 19 pass, 0 fail |
| s4p1_checks.py | 3b076302… (matches part 1 §10) | **1bda35fc**1eb7a39f… | 13 pass, 0 fail |
| e1_bounds.py | df7dc156… (matches part 2 §4) | **522a11fb**c6b9a367… | 30 agree, 0 differ; 8 d = 1 cases with T2 densities |

All three output digests equal the expected ones.

**Per-item table**

| # | Item | Finding |
|---|---|---|
| 1 | Lemmas A–C, Proposition D1, D1′, D4 | **Sound.** I checked each step by hand:<br>• Lemma A's arc argument.<br>• Lemma B: classes are independent when span ≤ (L−2)/2.<br>• Lemma C's monotone-path step: intermediate supports stay in the box, and the generators have exactly the range PLAN §2.2 fixes.<br>• D1: the threshold L ≥ 2r+6 makes the image classes (span ≤ r+2) independent. S_γ∘F = S_{F̂γ}. An invariant, finitely supported C is supported on finite orbits.<br>**Real vs complex:** conjugation permutes the orbits, so the real dimension equals the complex one.<br>**Single-torus strengthening:** correct. Conservation on one torus with L ≥ 2r+6 forces C to be invariant, and then Lemma P gives conservation on every torus.<br>**Earlier time slices:** x(t−k) is a finite-range function of (u,v) because F⁻¹ is local, so such densities are covered.<br>**Blocking:** block densities and block-periodic families are covered (D1′). A non-product re-identification is correctly excluded.<br>**D1′:** replacing ℤᵈ-classes by Γ′-classes gives the same ring relation.<br>**D4:** Lemmas A–C and D1 never use the field property. The step from κ′ = p^{e−1}m to an F_p relation is correct, and α a unit mod q gives α a unit mod p.<br>Nits: see N2 and N3. |
| 2 | D2, E1/E2, early stop | **D2 is sound.** D_n = A^n plus lower same-parity powers. The corners x_j^{±n} carry α^n and cannot cancel, so D_n = x^y + x^{−y} is impossible for d ≥ 2. Agreement with C-ENV Node 4 is treated as agreement only.<br>**E1 and E2:** 28 E1 cases agree with D1 or D3. E2's currents hold exactly.<br>**Early stop:** it cannot change any outcome. K lies in the kernel of every equation, processed or not. So once the mod-P rank reaches n − rank_Q(K), the solution space over ℚ is exactly span K, and the equations not processed cannot lower it further. Saturation therefore only ever stops a case that has already reached its final answer, so it cannot hide a CANDIDATE.<br>It is a procedural deviation from PLAN §4.2's "exhaustive" wording, and it is already disclosed in the verdict header and in part 2 §2. No rerun is needed. N1 asks that the S6 finding be recorded. |
| 3 | Labels, controls, scope | **Correct.** The ladder was applied as frozen: no VOID, no SCOPE-STOP, no CONFLICT. Class P and d = 2 get MOD-Q-ONLY at rung 6; the d = 1 control class gets EXISTS-MATHEMATICAL-ONLY at rung 5. The controls are green and precede S4 by ancestry.<br>The T1 inventory is correct: the degree-1 condition is a = −b and (2dα−2)b ≡ 0. E's current is a formal identity I checked by hand.<br>The exclusions are stated: unbounded range, sector-only invariants, other couplings, α not a unit, other identifications, the rounded rule.<br>Exception (R2): the d = 1 dimension formula is stated without "prime q". |
| 4 | GRAV-PHYS consequence | **Conditional and confined to class P.** R2.3 is named, not applied, and GRAV-PHYS's ladder is not used. The AW-E paragraph stays report-only. |
| 5 | OQ-7 (SM:292) | **Reported, not corrected.** It holds in class P and at d = 2 for every finite-range lift, fails at d = 1, q = 2, α = 1, and leaves SM's conclusion intact. Correct. |
| 6 | §A.31, AW-EI-1, AW-EI-2, C-ENV | The productivity test is met. AW-EI-2 explicitly disclaims any identification of the two obstructions or any bridge.<br>**Problem:** "NEW" for Proposition D1 and for D3 is assessed only against the corpus (R1-INF, G3-HOM). Yet S2 §3.6 records that HT91, FKT11 and T87 were not read, and the literature on conservation laws of linear cellular automata may already contain the correspondence. See R1. |
| 7 | Drift to `main` at `1430568f`; off-`main` trace | **Drift:** confirmed. `1430568f` descends from D. SM:292/294/296/298, Main:298/370 and GR:58 are byte-identical. The ledger moves from Main:738 to :740, and items (vii), (x) and (xiii) are unchanged.<br>The verdict's paraphrase of the new item (viii) text is stronger than the text itself. Main:740 says no criterion depending only on the shape, the coordinate form and the pushforward of a φ-invariant law singles out such an identification, and that selection by other data is open. See R3.<br>**Trace:** `17cef481` and `e2fbc164` exist. Comments #873 c.7288015351 (amaybaum, 18:33:07Z, quote verified), #1014 c.7287618500 and PR #1688 c.7287880046 are all by amaybaum. Classifications are correct; the unit's own records land with it. |
| 8 | Hygiene | **Clean.** No `---` lines and no local paths in any of the 8 files. The register is neutral; "physically meaningful" appears only in the owner's quote and in the scoped §3 sentence ("of that kind"). |

**Required edits (VERDICT-S5.md only)**

- **R1 (novelty scope)**
  - line 131: old `| NEW. R1-INF records d ≥ 2 as "not determined", and G3-HOM records d = 3 as "not probed" |` → new `| NEW relative to the corpus: R1-INF records d ≥ 2 as "not determined", and G3-HOM records d = 3 as "not probed". Novelty relative to the literature is not assessed (HT91, FKT11 and T87 unread, CHECKPOINT-S2 §3.6) |`
  - line 132: old `| NEW (structural) |` → new `| NEW relative to the corpus (structural); novelty relative to the literature on conservation laws of linear cellular automata is not assessed |`
- **R2 (d = 1 formula scope)**
  - line 65: old `EXISTS: the α-invariant functions of the a-mover alone or of the b-mover alone; dimension` → new `EXISTS (prime q): the α-invariant functions of the a-mover alone or of the b-mover alone; dimension`
  - Reason: part 1 §3 derives the formula over the domain F_q[x^{±1}], and E1 tests prime q only. For composite q, α² ≡ 1 can have further roots and R is not a domain.
- **R3 (item (viii) paraphrase)**
  - line 32: old `Item (viii) gains a statement that no invariant criterion selects the site identification.` → new `Item (viii) gains a statement that no criterion depending only on the identification's shape, the coordinate form of the dynamics and the pushforward of a φ-invariant law singles out an identification in which the dynamics couples two sites; selection by other data is open.`
  - line 120: old `states that no invariant criterion selects the identification.` → new `states that no criterion depending only on the identification's shape, the coordinate form and the pushforward of an invariant law selects it, and that selection by other data is open.`
- **R4 (S6 record)**
  - Add a new final section, "§10. S6 corrections", that lists R1–R3, records N1's finding, and cites this review.

**Nits (optional)**
- **N1.** In §10, record: "S6 finds the E1 saturation stop outcome-invariant (K lies in the kernel of every equation, so saturation implies the solution space equals span K); it is recorded as a disclosed procedural deviation from PLAN §4.2's 'exhaustive' wording; no rerun is required."
- **N2.** In line 46 and §5 S2, add that for a Γ′-periodic family the single torus must have L divisible by the period of Γ′.
- **N3.** Since D2 covers every n ≥ 1, D3 also excludes densities conserved only by F^k (time-periodic conservation). A one-line scope remark would make this explicit; it is not needed for any label.

***

## 4. Diff check: S6 corrections at `915eb6aa`. Verdict: ACCEPT once that one fix is made

Delivered to the coordinating session at 2026-11-30 19:09 UTC.

**Diff-check: VERDICT-S5.md, `1e7d63f5` → `915eb6aa`**

Every edit is right except one cross-reference in the new §10. I checked with `git diff` only; nothing else changed in the file.

| Item | Site | Result |
|---|---|---|
| R1 | §5 table, two rows | Confirmed, applied verbatim |
| R2 | §2, the d = 1 T2 row | Confirmed, "EXISTS (prime q)" |
| R3 | §1 re-pin line and §5 S5 | Confirmed, both applied verbatim and matching Main:740 |
| N2 | §2, T2's scope line | Confirmed. It was not also added at §5 S2; that half was optional, so this is acceptable |
| §10 R1–R3, N1 | new §10 | Confirmed: accurate, neutral register, and the checkpoints are untouched |
| §10 N3 | new §10 | Confirmed, and the claim is correct. An F̂^k-invariant C forces F̂^{kn}κ = x^yκ, which D2 excludes for every n ≥ 1 |
| §10 N2 | new §10 | **One fix needed.** T2's scope is in §2, not §4. Replace `(§4, T2's scope)` with `(§2, T2's scope)` |

**Overall: ACCEPT once that one fix is made.** The fix is mechanical and needs no further review.
