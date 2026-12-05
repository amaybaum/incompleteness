# Independent reviews of COMPLEX-PHYS

The full texts of the independent non-author model reviews of this unit, in the order delivered, as each reviewer returned it to the coordinating session. A review is evidence of model review, not independent mathematical verification (§A.46 item 8).

**Redactions (§A.42 item 4).** None.

**Normalizations.** 8 headings inside the reviews are demoted by two levels. No other character of a delivered text is changed.

***

## 1. Plan review: plan rev0 at `58543b59`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 16:52 UTC.

#### COMPLEX-PHYS plan rev0: independent plan review

I reviewed PLAN.md and EVIDENCE.md at `58543b59` on `research/complex-phys-1217-20261130`. The branch is one commit on `D` = `dac20314`. I read them against AGENTS.md, the owner's comments #914 c.7284869131 and c.7285179493, COMPLEX-CARRIER-1 REPORT-r2.md and PRESERVATION.md on `main`, AOP-KIN r1 at `442fca84` (its PLAN blob `7ddbfc4d` matches `44070291`), and A5-PHYS rev1.1 at `5990f8fa`. All access was read-only: `git show` and `gh api` GET.

**Verdict: REVISE.** The plan follows the owner's mandate and it is honest about status. However, I found three structural defects. Each one would make the outcome either fixed before execution or uninformative:
- the B0 entry fixes the result of the outcome ladder in advance;
- the Λ-L comparison class is badly specified;
- one control has an orientation error of the same kind as AOP-KIN's DV-0.

##### 1. Claims about COMPLEX-CARRIER-1 (checked against REPORT-r2 and PRESERVATION)

- **Theorem 1.** Correct. A tamed commuting J exists iff E is positive definite, i.e. spec A ⊂ (−2, 2), and J_F = D(−D²)^(−1/2) with D = (F − F⁻¹)/2.
- **Theorem 1Z.** Correct. A bounded J exists iff abs(αμ) < 1/d (E coercive). A closed, densely defined J exists iff abs(αμ) ≤ 1/d. The plan says "unique up to restriction" for both, but that qualifier belongs to the closed case; in the bounded case J is J_F exactly (nit).
- **Proposition 3.** Correct. Nit: V_π exists on T only for even L, and EVIDENCE §1 drops that.
- **Propositions 4–6.** Correct, including H-top and the statuses (partially verified, model-reviewed).
- **Drafting observation (R_q at the null point).** Confirmed. A5-PHYS §5.4 gives the R_q lift as η(t+1) = (1/3)Σ_nn η(t) − η(t−1), with d = 3 and dispersion ω² = k²/3. That is αμ = 1/d with μ = 1. Two points to add:
  - (a) μ = 1 holds only for the scalar rule applied component by component. No six-link rule is stated (A5-PHYS N-c), so this is an assumption and should be named.
  - (b) The observation is more general than R_q. "Massless" means a(0) = 2, which is exactly the parabolic point. So any lift that reproduces M-8 sits there. Q-NULL on T is forced by the observed physics, not by the choice of R_q. State this in one line.

##### 2. Controls, checked by hand

- **K-OSC: wrong as written.** With ω(x, x′) = u·v′ − v·u′ (COMPLEX-CARRIER-1's convention) and the counterclockwise R(θ) = [[c, −s], [s, c]]:
  - D = s·[[0, −1], [1, 0]], so E(x) = −sin θ·|x|². The energy is *negative* definite.
  - J_F = D(−D²)^(−1/2) is then anti-tamed, and the tamed commuting structure is −J_F.
  - So expected value (a), "J = J_F", fails under the natural reading. This is the same failure as AOP-KIN DV-0.
  - The carrier's own mode f = [[0, 1], [−1, a]] is a clockwise rotation (at a = 0 it is (u, v) ↦ (v, −u)), and for it E = +|x|².
  - Item (b) is true.
  - Item (c) is true, but trivially so (see R1). Every clause that is a property of (F, ω, E) holds identically for any description carried by the same F.
- **K-RLOC: correct.** Real symmetric 2×2 gives 3 parameters, 4×4 gives 10, and 10 ≠ 9. Complex gives 16 = 4·4.
- **K-QUAT: correct.**
  - Quaternionic-Hermitian 2×2 matrices have 2 + 4 = 6 parameters, which is N(2N − 1).
  - The Bloch ball has dimension 5.
  - Sp(2) is transitive on S⁷, hence on HP¹ = S⁴.
  - The centre of M_n(H) is R.
- **K-NULL: correct.**
  - N = f − I = [[−1, 1], [−1, 1]] and N² = 0.
  - The commutant of f is {aI + bN}, and (aI + bN)² = −I would need a² = −1, so no complex structure commutes with f.
  - For f ⊗ I₂, the map I ⊗ X with X² = −1 commutes with f ⊗ I₂.
  - Every commuting J leaves ker N ⊗ R² invariant. That subspace is ω-isotropic, so no commuting J is tamed.
  - E = [[1, −1], [−1, 1]] has kernel (1, 1).
- **K-IMP: miscalibrated.**
  - Case (ii) names "complex", so it trips IMPORT before RESTATES-FIELD is ever tested.
  - Case (iii), "static uniform shifts", covers only H-ZM's constant mode. Unit C treats the constant and staggered modes separately.
- **K-SYM** voids nothing, so it is a reading check, not a control (nit).
- **K-REUSE.** I spot-checked PK-LOC, PK-CONT, PK-ENT, PK-SYM and Σ_MM against r1, and they match. Nit: r0 was reviewed ACCEPT-WITH-NITS and r1 now awaits its review. EVIDENCE says only "awaiting independent result review".

##### 3–5. Rule, candidates and outcome ladder: main findings

- **Λ-L alternatives (§2).**
  - J_F is a function of F, so it is central in F's commutant, which on one elliptic frequency of multiplicity m is M_m(C).
  - Hence "H-desc: (I, J, K) commuting with F, with I tamed" is empty by Theorem 1 alone. I = J_F is forced, and then J commutes with I instead of anticommuting with it.
  - So AV-H is decided now, and the gem example "exclusion of H at Λ-L" (§11) would be availability relabelled as selection.
  - Similarly, R-desc's symmetry (F's commutant in Sp) is already U-type and contains J_F. R-desc and C-desc as defined differ in nothing that a clause on (F, ω) can see.
  - A meaningful H-desc is a right-H structure commuting with F, with no taming on I. It exists when every frequency multiplicity is even, which holds for six components.
- **B0 fixes the ladder in advance.**
  - Σ_MM's members are eligible at PARTIAL and are SEL-C modulo {FP-4}, so rule 4 always fires (unless Q-NULL blocks it).
  - Rule 6 ("no eligible P reaches SEL-C, even modulo") can therefore never fire.
  - The likely outcome, "SELECTED-MODULO (B0 only)", is the baseline, which §11 itself calls a non-gem.
- **Fall-throughs in the rule (§§6 and 8).**
  - A P that fails both R and H but is not unique has no value: SEL-W says "only some fail".
  - "Eligible at PARTIAL" in rules 2 and 4 reads as an exact level. AOP-KIN's scheme, which is reused here, means "at least". As written, a SUPPORTED P that is SEL-C modulo M, which covers every SUPPORTED Λ-L result, falls through to rule 7.
  - Rule 4 needs only "neither BLOCKED nor RESTATES-H-ZM", so it fires with Q-NULL UNDETERMINED. That contradicts the owner's "Address the null-mode obstruction explicitly".
  - The undetermined gating covers only rules 4–6, and it uses "favourably".
- **Condition 3.**
  - At Λ-C, "unitary gauge plus one global transpose" is correct for the Jordan automorphisms. It is almost automatic there.
  - At Λ-L on T no equivalence is stated. It should be: exact, given the taming orientation; or ±J_F, the transpose analogue, if P does not fix the orientation.
- **The cap "Λ-L results cannot fire rule 3".** It is correct (Λ-L results always carry LIN, LIFT and H-bridge) and redundant with "without modulo".
- **CX-OSC.**
  - On T at αμ = 1/d, E is only semidefinite and the drift mode grows without bound. The clause then fails for the dynamics itself, and SEL-NOTC would mislabel that failure.
  - The "independent prediction" abs(αμ) ≤ 1/d is the formalization restated through Theorem 1. On T it gives strictly < 1/d, which is in tension with M-8.
  - Its rejection criterion (B indefinite) cannot fire: by §2.3, an indefinite B makes E_B indefinite, which violates CX-OSC's own positivity clause.
- **CX-EOBS.**
  - Its Λ-L reading "E generates F through ω (Lemma 0(d))" is false. D = (F − F⁻¹)/2 is not the generator of F. An interpolating Hamiltonian is ½ω(log F·, ·), and its branch choice θ ∈ (0, π) is itself the positive-frequency choice.
  - The BMU co-premises are carried honestly, including the X-HOI overlap.
- **CX-PHASE can be saved.** Within the three-fold way, "P_b connected and abelian" is close to restating the field: the unit groups are {±1}, U(1) and Sp(1). Within AOP-KIN's full KF-C class it has real content: for ball state spaces P_b = SO(d−1), which is connected, abelian and nontrivial only for d = 3; polytopes fail on connectedness. RESTATES-FIELD must therefore be judged relative to a stated class.
- **CX-CRTE.** It is predictably SEL-NONE. Its control cells are SAT for R, C and H, and its stability clause is vacuous for finite-dimensional bounded generators. It is not among the owner's four named properties.

##### Required changes, each with an acceptance criterion

- **R1. Λ-L comparison class.**
  - Define R-desc, C-desc and H-desc by an object that differs between them, such as the admitted observable or state algebra, or the symmetry group.
  - Replace "I tamed" in H-desc with a right-H structure commuting with F.
  - Record the "I tamed" no-go as a drafting observation with its one-line proof.
  - Remove "exclusion of H at Λ-L" from the gem list unless it comes from a candidate clause.
  - Accept when: on K-OSC's R⁴ input, all three descriptions are non-empty and differ in the stated object.
- **R2. K-OSC convention.**
  - Give F in mode form (f_θ ⊕ f_θ, with f_θ = [[0, 1], [−1, 2cos θ]]), or state R(θ)'s orientation explicitly.
  - Re-derive (a) to (c) so that E = +sin θ·|x|², and state (c) as the general fact.
  - Accept when: every expected entry is re-derived by exact algebra in the stated convention.
- **R3. Remove the pre-fixed result.**
  - Rules 2–6 range only over sets in which a CX candidate is a selecting member, meaning that removing it loses the selection.
  - B0 moves to "Always reported", together with the explicit mapping SEL-Q on KF-C ⇒ SEL-C (AOP-KIN's KF-C class contains R and H).
  - Accept when: a short dry-run in the plan shows that each of rules 2–7 can be reached.
- **R4. A rule with no fall-through.**
  - Eligibility means "at least L".
  - Add a value for "excludes R and H, but not unique".
  - Rule 4 requires Q-NULL ∈ {ABSENT, HANDLED, REMOVED}, with carrier hypotheses (H-top for ABSENT on Z) placed in M.
  - UNDETERMINED gating applies to rules 2–6 and uses "resolved either way".
  - Accept when: one table maps every combination of (conditions 1–4, eligibility level, Q-NULL label) to exactly one value and one rule.
- **R5. Precondition failure versus exclusion.**
  - Add a value such as INAPPLICABLE(X) for a formalization that the dynamics itself violates on carrier X (CX-OSC on T at αμ = 1/d). Such a value cannot fire rule 2.
  - Replace CX-OSC's prediction with "none located", or with one that is independent of Theorem 1.
  - Give CX-OSC a rejection criterion that can fire.
  - Accept when: the drafting observations state the CX-OSC/T/1/d case, and the new value is in §6.
- **R6. CX-EOBS Λ-L reading.**
  - Restate it through an interpolating Hamiltonian, with the branch choice named, or drop it.
  - Accept when: no statement claims that E generates F.
- **R7. K-IMP calibration.**
  - Replace (ii) with a restatement that does not name C, e.g. "a fixed J with J² = −1 commutes with every observable and every reversible map". Expected: RESTATES-FIELD, and not IMPORT.
  - Add PK-LOC, which excludes R by theorem. Expected: no flag.
  - Rewrite (iii) with H-ZM's exact content, covering both the constant and the staggered mode.
  - Add CX-PHASE's fringe-versus-delay motivation as a preregistered calibration case.
  - State the class relative to which RESTATES-FIELD is judged.
  - Accept when: every flag has a positive and a negative calibration case that trips no other flag.
- **R8. Label consistency with AOP-KIN Q5.**
  - Any Λ-L outcome carries "REPRESENTED-ONLY" in its label.
  - Condition 3 states the equivalence on T.
  - Accept when: both appear in the text of §§6 and 8.
- **R9. Proportionality (§A.41; the owner asked for "lightweight" planning).** Bring the plan to about 260 lines or fewer. Suggested cuts:
  - drop CX-CRTE, keeping AV-C as a Q-AV node;
  - replace the score restatements in §4 with pointers to EVIDENCE §2;
  - fold "Distinctions kept throughout" and §15 into the Status section;
  - cut the §12 table to four rows: plan precedes execution, controls before cells, K-REUSE, diff confined to the unit directory;
  - remove from EVIDENCE §1 the null-sector lists that PLAN §1 already gives.

##### Nits

- The V_π parity condition, the bounded-case uniqueness wording, and the μ = 1 componentwise assumption (with the "massless ⇔ parabolic" generalization) from items 1–2.
- Pin unit C to REPORT-r3.
- Check whether classical theory survives BMU's energy observability.
- Two [O] candidate sources for the H cells, CX-PHASE and E-NET's quaternionic question: Peres (PRL 1979) and Kaiser et al. (neutron interferometry, PRA 1984), tests of quaternionic non-commuting phases.
- Change K-SYM's label to "reading check".

##### Non-duplication with AOP-KIN, and the §A.42 trace

- **Reuse.** Reuse rather than redo is honoured. The new content is the H cells, the Λ-L cells, L3 and Q-NULL. Once CX-CRTE is dropped, nothing duplicates AOP-KIN.
- **K-REUSE.** It must match the *reviewed* AOP-KIN version. Any cell that changes in AOP-KIN's r1 review is re-evaluated.
- **§A.42 trace.** It is sound: AOP-KIN and A5-PHYS are support off `main`, closed by landing first; COMPLEX-CARRIER-1, unit C and F-SLICE are on `main` at their stated status. Add one row for the #1211/#1217 Issue quotes in the Goal link, classed as provenance.

##### Owner questions: recommended defaults

- **OQ-2.** Keep the three-fold way as the deciding class for the rule. RESTATES-FIELD is judged on the full KF-C class (see R7).
- **OQ-3.** Yes, capped at rule 4, with REPRESENTED-ONLY in the label (R8).
- **OQ-4.** Hand algebra only. Every control is a 2×2 or 4×4 matrix, and I checked them by hand.
- **OQ-5.** Agree.
- **OQ-6.** Agree that execution may proceed but landing may not, with K-REUSE re-run against the reviewed AOP-KIN and A5-PHYS revisions.

***

## 2. Delta check: plan rev1 at `b30d7ab6`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 17:02 UTC.

**COMPLEX-PHYS plan rev1 (`b30d7ab6`, PR #1683), delta check against rev0 (`58543b59`)**

**Verdict: REVISE.** The revision is narrow and touches three places in a small way. R2–R8 and the rev0 nits are resolved, and R1 is resolved except where the added clause hangs on it. The new CX-OSC clause (ii) adds a defect. Two owner-record statuses are stale. One calibration case I asked for in rev0 turns out to be circular. I checked everything read-only: `git diff`/`git show` and `gh api` GET.

**A. How R1–R9 and the nits were handled**

- **R1 (Λ-L alternatives): resolved.** §2 now defines the descriptions by their admitted symmetry groups G_R, G_C and G_H. The "I tamed" no-go is now a drafting observation, and the gem example now reads "by a candidate clause". My hand checks are in C.
- **R2 (K-OSC): resolved.** K-OSC now uses the mode form F(u, v) = (v, 2cos θ·v − u).
  - E = |u|² + |v|² − 2cos θ·u·v is positive definite for θ ∈ (0, π).
  - J_F = ((v − cos θ·u)/sin θ, (cos θ·v − u)/sin θ), and ω(J_F x, x) = E(x)/sin θ. Both are correct.
  - (b): P = diag(1, 0) ⊗ I₂ lies in F's commutant, so J_F(1 − 2P) commutes with F and squares to −1. It is anti-tamed on component 1. Correct.
- **R3 (B0 fixing the ladder): resolved.** Rules 2–6 now range only over sets with a decisive CX member, and B0 is only reported. Check: a set {CX-x} ∪ Σ_MM is excluded, which is right. A set Σ_MM − FP-4 + CX-x counts, which is also right.
- **R4 (fall-throughs): resolved.**
  - The values are now exhaustive over conditions 1–3: SEL-W covers "exactly one fails", and SEL-C-NONUNIQUE is new.
  - Eligibility is "at least L".
  - The table maps every SEL-C case to exactly one rule.
- **R5 (precondition failure): resolved.** INAPPLICABLE(X) is new, and CX-OSC's prediction now reads "none located".
- **R6 (CX-EOBS Λ-L reading): resolved.** H(x) = ½ω(Θx, x), with Θ = log F = θ(A)·J_F on the branch θ ∈ (0, π). H is positive, and the branch choice is flagged as the positive-frequency choice.
- **R7 (K-IMP): mostly resolved.** FIELD+, FIELD−, HZM+ and HZM− are well chosen and each trips only its own flag. IMPORT− is circular; see item 3.
- **R8 (labels): resolved.** Rules 4 and 5 carry REPRESENTED-ONLY, and condition 3 states the equivalence on T.
- **R9 (length): not met.** PLAN has 347 lines. Much of the growth comes from my own R3–R5 (the table and the dry run). See item 6.
- **Nits: all resolved.** V_π parity, the 1Z wording, μ = 1 per component (N-c), massless ⇔ parabolic, unit C pinned to r3, BMU's classical survivor, Peres and Kaiser added as [O], and K-SYM relabelled as a reading check.

**B. Required changes**

1. **Drop CX-OSC clause (ii), "symmetry completeness".** Record CX-OSC as reduced to clause (i), and disclose in advance that it is SEL-NONE.
   - *Why it is circular.* §2 defines G_C as "the unitary elements of M_m(C)", which is the whole ω-preserving commutant of F. Clause (ii) requires G to equal that whole commutant. So C-desc satisfies (ii) by definition, and R-desc (O(m)) and H-desc (U(m/2)) fail it by definition. The revision replaces a SEL-NONE that was fixed in advance with a SEL-C that is fixed in advance.
   - *Its physical content* is only the commutant fact. That fact is COMPLEX-CARRIER-1-type availability (the commutant is M_m(C)) combined with a maximality postulate.
   - *The motivation is misattributed.* Wigner and Noether do not say that every symmetry is realized. "Every symmetry of the laws is realizable" is a no-restriction principle on symmetries. It has the same form as FP-4, which AOP-KIN scored NOT-INDEPENDENT and which AOP-INTERFACE-2 owns. Adding it here would also cross the scope the owner gave that unit.
   - *The rejection criterion that rests on (ii) cannot fire reliably.* RESTATES-FIELD is defined only "on the full KF-C class", which is a Λ-C test. Clause (ii) is a Λ-L clause, so the flag test that would reject it is undefined.
   - A SEL-NONE for one candidate fixed in advance does not fix the outcome (R3 removed that problem). A route closed by an argument is a legitimate §A.29 result.
   - *Acceptance:*
     - CX-OSC has only clause (i);
     - its rejection line reads "SEL-NONE by K-OSC (c); rejected as a selector";
     - "Disclosed in advance" states this;
     - the symmetry-maximality idea, if it is kept anywhere, is named as a separate FP-4-type hypothesis outside this unit (noted for AOP-INTERFACE-2), not scored here.
2. **Give RESTATES-FIELD a Λ-L form.** CX-PHASE and CX-EOBS also have Λ-L readings, so the flag needs a Λ-L test even without clause (ii).
   - Suggested definition: under §2's definitions alone, the clause holds for C-desc and fails for R-desc and H-desc.
   - *Acceptance:* §5 states the Λ-C and Λ-L forms separately, and K-IMP has a Λ-L FIELD+ case. "G is the full ω-preserving commutant of F" works, and is expected RESTATES-FIELD only.
3. **Remove the circular IMPORT− case.** I proposed this case in rev0, and that proposal was a mistake. Making CX-PHASE's own fringe-versus-delay motivation the negative IMPORT case fixes the candidate's flag verdict by control: a disagreement at execution would VOID the unit instead of flagging the candidate. FP-1, already listed, serves as IMPORT−.
   - *Acceptance:* K-IMP contains no motivation of a candidate under test, and CX-PHASE's IMPORT flag is decided in Q-SEL.
4. **Correct the stale statuses.** I checked both acceptances on GitHub:
   - AOP-KIN accepted at `442fca84`: #914 comment 7284442008 (`amaybaum`, 2026-11-30T16:18:04Z): "Accept the result at `442fca84` with the QM-SELECTED-MODULO verdict and all documented qualifications. Do not adopt FP-4."
   - A5-PHYS rev1.1 accepted at `5990f8fa`: #1049 comment 7283686419 (2026-11-30T15:50:38Z).

   Correct text:
   - **EVIDENCE §0, both rows:** "model-written; accepted by the owner at this commit (#914 c.7284442008 / #1049 c.7283686419); not independently verified (§A.46); off `main`".
   - **PLAN §3:** replace "(§9, unreviewed)" with "(§9; accepted, #1049 c.7283686419)".
   - **K-REUSE and OQ-6:** "against `442fca84`, the accepted revision". If AOP-KIN lands with changes, re-run K-REUSE on what lands.
   - **PLAN §13, both off-`main` rows:** support off `main`, a gap. It closes when the accepted revision (`442fca84` / `5990f8fa`) lands on `main` no later than this REPORT, or by narrowing every cell that uses it. Until then the reused cells are inputs at their accepted, unverified status (§A.46 item 7). Acceptance does not close the §A.42 gap, so the landing condition stays.
   - **OQ-6:** "may execute; does not land before AOP-KIN's and A5-PHYS's accepted records are on `main`".

**C. The hand claims, checked**

- **"I tamed" no-go: correct.** I = J_F follows from Theorem 1 on an elliptic frequency. J_F is central in the commutant, so J_F·J = J·J_F. Anticommutation requires J·J_F = −J_F·J. Together these give 2·J_F·J = 0, hence J = 0, which contradicts J² = −1.
- **Commutant claim: correct.** The commutant of F is End(W) ⊗ span{1, f_θ} ≅ M_m(C), and its ω-preserving part is U(m), because j is ω₀-compatible.
- **The m = 2 example: correct, with one sign.** Read in M₂(C) with j ↔ i: I = iσ_z, J = ε = −iσ_y, K = iσ_x.
  - I² = J² = K² = −1.
  - But I·J = −K and J·I = K. The triple anticommutes and has the opposite orientation. **Nit:** use −K, or state I·J = −K.
  - Commuting with I forces a diagonal element diag(a, b). Commuting with ε then forces a = b. So G_H = {e^{tJ_F}} ≅ U(1), which is correct.
- **General G_H ≅ U(m/2): correct for the stated definition.** All unital copies of H in M_{2n}(C) are conjugate, and the commutant of H ⊂ M₂(C) ⊗ 1 is 1 ⊗ M_n(C). So G_H = U(n).
  - **Nit:** state that this is Sp(n) ∩ U(2n) and not Sp(n). Any symmetry commuting with F commutes with J_F. The H-desc group is therefore the quaternionic unitary group cut down by the dynamics' central J_F. Without that sentence a reader will expect Sp(n).
- **The other K-IMP cases.** FIELD+ trips no IMPORT. FIELD− (PK-LOC) selects complex QT, classical theory and boxworld on the full KF-C class, so it is not RESTATES-FIELD. HZM− (w = 0 without the quotient) is not H-ZM. All correct.

**D. Nits**

5. CX-OSC is INAPPLICABLE on T at αμ = 1/d, so the table assigns it no Q-NULL. State that INAPPLICABLE(T, 1/d) is CX-OSC's Q-NULL answer on T and is reported in that column. This keeps "address the null-mode obstruction explicitly" visible per candidate. Also make §6's "Q2 read on V_rest" sentence apply only to candidates that are not INAPPLICABLE.
6. **Length.** About 50 lines can go without losing any decision:
   - fold Status "Distinctions" and "Not done here" into one paragraph (−10);
   - list rules 2–5 once, inside the table, because each now says only "Fired by a table row" (−8);
   - move the §13 trace table to EVIDENCE §6 and leave a pointer (−12);
   - shorten "Scope: Not duplicated" to a pointer to EVIDENCE §2 (−8);
   - cut §10 items 4 and 7, which restate §2 and §3 (−3);
   - dropping clause (ii) (item 1) removes about 6 more.

   This does not block acceptance.
7. **Sets.** State that a set is eligible at level L iff every member not in M is.
8. EVIDENCE §5's I/J/K line: apply the sign fix from C.

Items 1–4 are each small and local. Once they meet their acceptance criteria, I expect to accept the plan, with items 5–8 as nits.

***

## 3. Delta check: plan rev2 at `76ff9eec`. Verdict: ACCEPT

Delivered to the coordinating session at 2026-11-30 17:06 UTC.

**COMPLEX-PHYS plan rev2 (`76ff9eec`, PR #1683): delta check against rev1 (`b30d7ab6`), limited to items 1–8**

**Verdict: ACCEPT.** All four required items and all four nits are resolved, and I found no new defect. The checks were read-only: `git diff`/`git show` only.

**Required items**

1. **CX-OSC clause (ii): resolved.**
   - CX-OSC now has a single clause: F preserves ω, and E is positive definite.
   - Its rejection line reads "SEL-NONE by K-OSC (c); rejected as a selector", and §8 "Disclosed in advance" says the same.
   - Symmetry completeness now appears in Scope as "Noted for AOP-INTERFACE-2, not scored here", described as a no-restriction hypothesis of FP-4 type.
   - The RESTATES-FIELD flag risk attached to (ii) is gone.
2. **Λ-L form of RESTATES-FIELD: resolved.**
   - §5 now states the flag in two forms. The Λ-C form is judged on the full KF-C class. The Λ-L form reads "under §2's definitions alone, holds for C-desc and fails for R-desc and H-desc".
   - K-IMP gains a Λ-L FIELD+ case, "G is the full ω-preserving commutant of F", expected to trip RESTATES-FIELD only.
3. **Circular IMPORT− case: resolved.** IMPORT− is now FP-1 with its frozen motivation, and K-IMP contains no motivation from a candidate under test. CX-PHASE's flags are "decided in Q-SEL".
4. **Stale statuses: resolved.**
   - EVIDENCE §0 cites both owner acceptances (#914 c.7284442008 for AOP-KIN and #1049 c.7283686419 for A5-PHYS) and marks both "not independently verified (§A.46); off `main`".
   - PLAN §3 reads "(§9; accepted, #1049 c.7283686419)", and the "unreviewed" wording is gone.
   - K-REUSE and §12 check against `442fca84` and are re-run on whatever lands.
   - In the trace (now EVIDENCE §6), both off-`main` inputs stay classed as gaps. Each closes when the accepted revision lands on `main` no later than the REPORT, or by narrowing the cells that use it.
   - OQ-6 reads "does not land before AOP-KIN's and A5-PHYS's accepted records are on `main`".

**Nits**

5. **Resolved.** INAPPLICABLE(T, αμ = 1/d) is stated as CX-OSC's Q-NULL answer on T. §6 limits the V_rest reading to candidates that are not INAPPLICABLE there.
6. **Mostly resolved.** PLAN is down from 347 to 317 lines: the trace moved to EVIDENCE §6, and Scope and CX-OSC were shortened. That is still above the ~260 target, but every remaining part carries a decision, so this does not block.
7. **Resolved.** The plan now says: "A set is eligible at least L iff every member not in M is."
8. **Resolved.** The orientation fix is checked below.

**Hand checks of the orientation fix and G_H**

- **The quaternion triple is now correct.** Read in M₂(C) with j ↔ i: I = iσ_z, ε = [[0, −1], [1, 0]] = −iσ_y, and J = ε.
  - σ_z·ε = −σ_x, so K = I·J = −iσ_x, which is −σ_x ⊗ j as stated.
  - K² = −1.
  - J·K = ε·(−iσ_x) = −i(ε·σ_x) = −i(−σ_z) = iσ_z = I.
  - K·I = (−iσ_x)(iσ_z) = σ_x·σ_z = ε = J.
  - J·I = −K, as EVIDENCE §5 states.
- **G_H ≅ U(1) on the m = 2 example: confirmed.** Commuting with I forces a diagonal matrix diag(a, b). Commuting with ε then forces a = b. That leaves {e^{tJ_F}} ≅ U(1).
- **G_H ≅ U(n) in general: confirmed.**
  - All unital copies of H in M_{2n}(C) are conjugate.
  - With H ⊂ M₂(C) ⊗ 1, the commutant is 1 ⊗ M_n(C), whose unitary group is U(n).
  - This equals Sp(n) ∩ U(2n), the H-linear unitaries that also commute with the central J_F. PLAN §2 and EVIDENCE §5 both state this, together with "not Sp(n)".

***

## 4. Targeted confirmation: amendment A1 at `962e5304`. Verdict: CONFIRMED-WITH-NITS

Delivered to the coordinating session at 2026-11-30 17:50 UTC.

**Targeted independent confirmation: COMPLEX-PHYS amendment A1 (`962e5304`, `amendments/A1-RESTATES-FIELD-SCOPE.md`)**

**Verdict: CONFIRMED-WITH-NITS.** The amended control implements the owner's option (a). All seven K-IMP re-evaluations are correct, and no verdict depends on the nits below. I worked read-only: `git show`/`git diff`, and #914 c.7286848840 read by GET.

**1. The rule implements option (a): confirmed.**
- **Operator-algebra clauses** are assessed on real, complex and quaternionic QT only, using the centrality reading (K-QUAT). Every other theory is INAPPLICABLE. This matches "assess real, complex and quaternionic theories using the stated centrality interpretation".
- **State-space clauses** are assessed on the full KF-C class, and a theory whose terms the definitions do not fix is INAPPLICABLE. This matches "assess the full candidate class".
- **INAPPLICABLE** is "neither a pass nor a fail". The flag is set only on the theories where the clause applies.
- **Scope.** Every verdict states its scope and lists the INAPPLICABLE theories, and every row of the §4 table does so.
- The Λ-L form is unchanged, which is correct: the owner did not touch it.

**2. The K-IMP re-evaluation: correct.**
- **FIELD+ (Λ-C):**
  - Real: J would commute with every symmetric observable. The symmetric matrices generate M_n(R), so J is a real scalar, and J² = −1 is impossible. **Fails.**
  - Complex: J = i·1 is central and commutes with every unitary. **Holds.**
  - Quaternionic: J would be central in M_n(H), whose centre is R. **Fails.** Right multiplication by i is not in M_n(H), so the "linear over its scalars" reading correctly excludes it.
  - The clause holds exactly for C on its scope, so RESTATES-FIELD is set. **PASS** is right.
  - INAPPLICABLE: classical theory, spin factors other than the R, C and H qubits, and polytopes. This follows the owner's operator-algebra scope.
- **FIELD− (PK-LOC):**
  - Classical, real and complex verdicts: holds, fails (K-RLOC: 10 ≠ 9), holds. No flag, which is correct.
  - Marking quaternionic QT INAPPLICABLE is right under the amended rule. The quaternionic tensor product is not defined, because H is not commutative, so the definitions alone fix no composite.
  - Leaving the H question to CX-COMP's quaternionic cell is the correct way to apply "never meaningfully tested".
- **IMPORT+, IMPORT− and FIELD+ (Λ-L):** correct, and unchanged in substance from E1.
- **HZM+ and HZM−:** classed as Λ-L clauses. That is right, because L_0, w and V_null are terms of the real lift. The RESTATES-FIELD verdict "no" and the RESTATES-H-ZM verdicts (yes for HZM+, no for HZM−) are correct.

**3. Extending the owner's rule to §6 condition 2: a faithful reading, not an addition.** I made this call myself.
- The owner's sentence is about *selection* of complex QM, and selection is §6's concept, not the flag's.
- Frozen condition 2 already requires each failure to be "exhibited as a named clause of P that the alternative violates". An INAPPLICABLE alternative has no exhibited violation, so the frozen rule can already never reach SEL-C through one.
- The amendment therefore only names the case ("untested") and places it under the existing SEL-W/SEL-NONE values, where the untested alternative is listed as untested.
- One refinement: "at most SEL-W" should read "at most SEL-W, and SEL-NONE if no alternative is exhibited as failing". The text says "at most", which already covers this.

**4. Original failure kept verbatim; nothing else changed: confirmed.**
- The quoted "Why FIELD+ (Λ-C) fails" passage is byte-identical to E1 REPORT lines 131 onward, by `diff`. The quoted table row matches line 125.
- Between `c83868f2` and `962e5304` only the amendment file is added.
- The PLAN.md blob is still `c1873167…`, the frozen blob.
- The REPORT.md blob is still `b6ed7f4c…`, and its sha256 `61539082…2068` matches.

**Nits (none blocks resumption)**

- **N1. Status is out of step with §3 item 4.** The Status section says the amendment changes "only" PLAN §5 and §7. §3 item 4 also fixes how §6 condition 2 is read. Add that to "What it changes", and drop "(to be confirmed)" now that it is confirmed here.
- **N2. FIELD− criterion.** State the criterion explicitly: the composite is the tensor product over the theory's own scalar field, which exists for the commutative R and C and not for H. In the GPT sense, real and complex QT also have non-unique composites (their minimal and maximal tensor products differ). Without the criterion, it is unclear why R and C count as "definition-fixed" and H does not.
- **N3. HZM scope.** On T at αμ = 1/d, C-desc and H-desc exist only on V_rest. COMPLEX-CARRIER-1 Proposition 3 gives no tamed J on V_null. The clauses concern V_null, so under the amendment's own rule C-desc and H-desc are INAPPLICABLE there, not "none INAPPLICABLE". The verdicts are unchanged, since RESTATES-FIELD cannot hold "exactly for C-desc" if C-desc is INAPPLICABLE. Correct the scope statement.
- **N4. Optional, for CX-COMP's H cell in Q-SEL.** Under FP-3's same-theory clause with N_AB = N_A·N_B, a quaternionic composite would need K_AB = 28 < 36 = K_A·K_B at N = 2, which is impossible for any composite containing linearly independent product states. This suggests the H cell is decided by FP-3, not by PK-LOC alone. Record it there as a lead; do not use it to infer anything here.

***

## 5. Result review: E2 at `dde8b336`. Verdict: ACCEPT-WITH-NITS

Delivered to the coordinating session at 2026-11-30 18:10 UTC.

**Independent non-author result review: COMPLEX-PHYS E2 (`dde8b336`, PR #1683)**

**Verdict: ACCEPT-WITH-NITS.** The headline holds and is scoped correctly: SELECTED-MODULO (rule 4) at Λ-C on the three-fold way, from the two eligible-at-PARTIAL sets Σ_EOBS and Σ_COMP, with no rule-3 firing and no Λ-L selection. None of the nits changes the first match. Nits 1–3 correct the scope of statements and should be applied before landing. The review was read-only: `git show`, `git diff` and `cmp`.

**Integrity**
- E1 is a byte-identical prefix of the E2 REPORT. I checked this with `cmp` against the REPORT at `9485a486`, which equals the one at `c83868f2`.
- PLAN.md and EVIDENCE.md are unchanged since `76ff9eec`.
- A1 at `9485a486` is the version applied.

**1. The exact counting in CX-COMP: correct.**
- Real: K(N) = N(N+1)/2 takes the values 1, 3, 6, 10, 15, …, so 9 is not a real K.
- Quaternionic: K(N) = N(2N−1) takes the values 1, 6, 15, 28, 45, …, so 36 is not a quaternionic K.
- Complex: 16 = K(4).
- The FP-3 lead (28 < 36 when N_AB = N_A·N_B) is recorded and explicitly not used.
- **Hidden reading (nit 1).** The count assumes the composite is a single factor M_N(K), one irreducible system. If "a system of the same theory" admits direct sums (superselection), the count does not exclude R or H: 9 = 6 + 3 and 36 = 28 + 6 + 1 + 1.
  - The KF-C definition ("the state space of a matrix algebra over a field") supports the factor reading, so it is defensible.
  - However, it should be stated, as RT was for CX-PHASE. Either derive it from the class definition, or carry it in M. I did not check whether direct-sum composites meet the remaining clauses. Either way the first match is unchanged.

**2. BMU's statement versus its use in CX-EOBS: correct.** BMU's setting is finite-dimensional generalized probabilistic theories, and FP-2 is rightly counted as used.
- Complex: holds (Theorem 31).
- Real N ≥ 3: Theorem 39. Real N = 2: from BMU's main text.
- Quaternionic: by dimension. sp(N) has dimension N(2N+1), which exceeds N(2N−1). At N = 2, so(5) has dimension 10 > 6. **Nit 4:** this quaternionic exclusion is the report's own count, so label it M-HERE, not M-PUB.
- Postulates 1–3 hold on R, C and H (Theorem 23). Excluding them from the deciding set is therefore correct.
- The transpose does not affect the cell, because Definition 30 depends only on g_A.

**3. Judgment call 1 (FP-2 as a used premise): this is the frozen reading.**
- PLAN §4 reuses AOP-KIN's scheme. AOP-KIN PLAN §2 requires that "every Λ-C selection states the completion used and whether it retains finite dimension (FP-2)". AOP-KIN's own outcome counted FP-2 as a member at PARTIAL.
- So FP-2 is a scored co-premise, not part of the class definition.
- **Nit 5:** PLAN §8's dry run listed rule 3 as reachable through CX-COMP. With FP-2 at PARTIAL in the reused scores, rule 3 was in fact unreachable for any finite-dimensional Λ-C set. The report should say that this is a property of the reused scores, fixed before the cells were scored, and not a choice made after the outcome. I missed this at plan review.

**4. Judgment call 2 (CX-PHASE): correct.**
- The literal I-1 bars "interference", and the PLAN §5 carve-out applies only to the IMPORT flag. Taking Q1 as NOT-INDEPENDENT is the skeptical reading. The alternative reading is reported, and it does not change the outcome.
- RT is correct and load-bearing:
  - The global transpose is an affine automorphism of the state space that preserves the probabilities of b.
  - If it is admitted, P_b ≅ U(1)^{N−1} ⋊ Z₂, which is neither connected nor abelian, and the complex cell fails.
  - RT is rightly placed in M. It does not affect CX-COMP or CX-EOBS.

**5. The new findings.**
- **AW-CPHYS-2: correct and scoped.**
  - Any H-structure commuting with F makes F, which is the scalar e^{iθ} in M_m(C), central and h-unitary.
  - So F and e^{tΘ} lie in G_H, and no clause built from the dynamics separates C-desc from H-desc.
  - Excluding H-desc needs a symmetry-completeness premise of FP-4 type.
- **The R side is a definitional artifact (nit 3).**
  - "R-desc is excluded by any clause admitting the dynamics' own flow" holds only because PLAN §2 defines G_R as internal field-index symmetries, {X ⊗ 1}, which by definition does not contain F.
  - A real description that admits its own time evolution as a symmetry is not excluded.
  - The scope belongs in the §11 verdict line, in §8, and in CX-PHASE's Λ-L SEL-W(C, H). That cell is representation, not physical selection, which is the owner's emphasis.
- **AW-CPHYS-1: correct in substance, overstated in two sentences (nit 2).**
  - Correct: J_dyn = A|A|⁻¹ is the unique J with −JA = |A| > 0, it is not central in R-QT or H-QT, and ker A ≠ 0 for every evolution in real QT of odd N.
  - Overstated: "a dynamics-defined complex structure *always* has a null sector" (§6.3 item 4) and "that J has a null sector" (§12). ker A can be zero, for example in even-N real QT with a nondegenerate A, or in complex QT with H − c invertible. Replace "always has" with "is undefined on ker A, which is non-zero for every evolution of odd-N real QT".
  - Also in §6.3 item 3: agreement with the central i needs c ≤ min spec H or c ≥ max spec H. With c *at* an end of the spectrum, the ground (or top) state is ker A, a null sector, which is the Λ-C analogue of the massless point. With c strictly beyond the end, ker A = 0. State both cases.
- **CX-OSC: correct.** It is SEL-NONE by K-OSC (c). It is INAPPLICABLE on T at αμ = 1/d, and applicable on Z for abs(αμ) ≤ 1/d by Theorem 1Z's closed case.
- **N-OE: correct.** H = ½E(θ s⁻¹·, ·), and θ/s > 0 on (0, π).

**6. A1 application: correct.**
- Verdicts are scoped.
- CX-COMP's full-class SEL-W lists the untested theories as untested.
- In CX-PHASE's Λ-L cell, C-desc and H-desc are INAPPLICABLE on V_null.
- No INAPPLICABLE theory is counted as excluded.
- **Nit 6:** for CX-EOBS, "the full-class statement is modulo BMU-1 to BMU-3" is needed only for general GPTs. On the enumerated KF-C class the cells follow directly: spin factors with d ≥ 4 fail by d(d−1)/2 > d+1, and polytopes fail. Say which of the two is meant.

**7. Order of work, adoption, unread sources and over-claim.**
- Nothing is adopted (§13).
- Peres, Kaiser et al., Ashtekar–Magnon, Alfsen–Shultz, Stueckelberg and Adler are not used.
- Barnum–Graydon–Wilce is used only through its confirmed abstract, in a pressure test.
- The verdict line keeps representation, physical availability and physical justification separate. Q4 is NOT-SUPPLIED or OPEN for both selecting sets, and the null-mode obstruction on OI's lift is stated as untouched.
- **Nit 7:** CX-EOBS's Q3 SUPPORTED rests on Noether's theorem and Hamiltonian mechanics. Yet the report itself shows that classical theory fails Postulate 4 in finite dimension ("an artifact"). The motivating example therefore satisfies the clause only outside FP-2's setting. Record this tension beside the SUPPORTED score. It does not change eligibility, which is already PARTIAL through FP-2.

**Summary of nits:**
1. Factor reading in CX-COMP: state it, or carry it in M.
2. AW-CPHYS-1 wording, and the spectrum-end condition.
3. Scope the Λ-L R-desc exclusion to PLAN §2's internal-symmetry definition.
4. Quaternionic CX-EOBS cell is M-HERE.
5. Disclose that rule 3 was unreachable given the reused FP-2 score.
6. Clarify CX-EOBS's full-class modulo.
7. Record the tension between CX-EOBS's Q3 and FP-2.
