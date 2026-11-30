# Independent reviews of AOP-KIN

The full texts of the independent non-author model reviews of this unit, in the order delivered, as each reviewer returned it to the coordinating session. A review is evidence of model review, not independent mathematical verification (§A.46 item 8).

**Redactions (§A.42 item 4).** None.

**Normalizations.** 26 headings inside the reviews are demoted by two levels. No other character of a delivered text is changed.

***

## 1. Plan review: plan rev0 at `a2e386c4`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 15:27 UTC.

#### Review of AOP-KIN plan rev0 at a2e386c40b7d7a50758dda5bf269cb3d0d2db4e9 (PLAN.md, EVIDENCE.md)

**Verdict: REVISE.** The plan addresses the owner's question, its scope and boundaries are sound, and it touches only its own unit directory (the diff against dac20314 holds just the two files). The physical-first ordering, the vocabulary guard, the level tags and the §7 dossier are good. But the scoring scheme contradicts itself in ways that decide outcomes. A known mathematically convenient premise (FP-4) can reach a "selected" outcome without being scored. One control cell is wrong in kind, and the Λ-F rationale is grounded on the wrong object.

What I did: read-only throughout. I read AGENTS.md at D (including the §A.29 physical-first support-level text added in 6e52c68e). I checked the Main lines, the kernel statements, the K-chain result notes, COMPLEX-CARRIER-1's PRESERVATION.md, OI-AOP-1 at 354be70e, PR #1665, and #914/#1641 comments via `gh api` GET.

##### Blockers

**B1. The scores are mixed together and contradict each other (§4, §6, §9).**
- Q1 is said to be "scored before Q2–Q4", yet its final values depend on later questions. NOT-SELECTING depends on Q2. LINKED depends on a derivation in OI variables, which is in effect Q4.
- Q3 SUPPORTED requires Q1 LINKED. That folds "OI supplies it" into physical support. §A.29 at D defines physical support as "independently motivated, or with a plausible mechanism", independent of OI derivation and of selection.
- Under this rule a NOT-SELECTING principle gets physical level ABSENT. J-MIX is physically well motivated and would score ABSENT, which is a category error.
- Rule 2's "INDEPENDENT-UNLINKED with Q3 SUPPORTED" is an empty set. Its POSIT-NEEDED sub-label conflicts with LINKED.
- §9's bound ("ABSENT for Q3 if no derivation was located") contradicts Q3's own definition, under which independent and unlinked gives PROVISIONAL.
- **Fix:**
  - Q1 = INDEPENDENT / NOT-INDEPENDENT from I-1..I-6 only.
  - Q2 = selection, plus an explicit mathematical level.
  - Q3 = §A.29 physical level from motivation and mechanism only, judged without reference to selection or OI supply.
  - Q4 = OI supply.
  - Restate rules 2–5 in these terms.

**B2. Scoring a bounded search's failure as ABSENT (question 4).** This is acceptable only as a statement about the record within a bound, never as a finding about the principle. The bound is small (EVIDENCE §5 plus one source), so rule 5 could fire purely from search budget. That is the analogue of treating a failure to recover a proof as disproof.
- Preregistering the rule (OI-AOP-1's lead L3, which I confirmed at 354be70e REPORT:428) is legitimate under §A.29.
- **Fix:** label the value ABSENT-AT-BOUND and name rule 5 NO-JUSTIFIED-PRINCIPLE-LOCATED, carrying the bound in the verdict line. List the bound-limited candidates in rule 4 and 5 outputs, and repeat §12's "not a no-go" in the verdict.

**B3. FP-4 can reach an outcome unscored.** A set Σ "selects QM" together with FP premises at any status. FP-4 (no-restriction) is NOT-SUPPLIED and admittedly mathematically convenient, yet no FP premise is scored for Q1 or Q3.
- K-MM therefore makes rule 3 close to predetermined: {PK-LOC, PK-SUBS, PK-CONT} + FP-4 gives QM-SELECTED-PROVISIONAL. That is a restatement of Masanes–Müller presented as an outcome, and §6's "expected outcome: not known" does not disclose it.
- DIM-1 also uses the full affine effect set (FP-4) and local tomography, which is encoded in the carrier `W d` (round-dim-1 result.md:15, :54).
- **Fix:** score each FP premise a Σ uses like a candidate, or report the selection "modulo FP-k" so that it does not count for rules 2–3. Rule 3's output should also carry Q4 for each member and each FP premise. Disclose the predicted K-MM path.

**B4. Co-premises of kernel theorems are not listed.** Q2's accounting covers only "published theorem[s]".
- `three_of_nativeGate` (CompositeDimension.lean:2748) takes as premises:
  - `eball d` (a ball);
  - `W d` (local tomography);
  - `maxCone` with the full effect set (FP-4);
  - `IsNot`;
  - `NativeGate`'s `frame` (the classical CNOT acting on the corners), `posFwd` and `posInv`, `relT` and `relC`.
- PK-ENT ("an entangling reversible gate exists") is far weaker than all of this.
- §A.19: the stronger kernel form `three_of_ctrlGate` (round-relc-select-1, which drops `relT`) is not cited.
- **Fix:** extend the accounting to kernel theorems and list these fields. `frame` and `relC` lie outside the candidate list, so PK-ENT's cell becomes "modulo".

**B5. The PK-NET control cells are wrong in kind, and PK-NET depends on Hilbert space.**
- Real QM satisfies source independence as a principle. What Renou et al. show is that real-Hilbert-space QM, with the product rule for independent sources, cannot reproduce certain network correlations that complex QM produces and experiments report.
- A marked "Real QM FAIL" cell would be contradicted by the source on reading, so rule 1 would fire because of the plan's own defective cell.
- PK-NET's only known selection argument presupposes the Hilbert-space comparison class, which is outside the owner's scope "without presupposing Hilbert space".
- **Fix:** unmark the cell. Move PK-NET to Q3e evidence for KF-C under the stated comparison class, or score its Q2 as "modulo the Hilbert-space class".

**B6. The Λ-F / K-FIN rationale uses the wrong object.** Main:570 is a nonnegative-rank obstruction for a finite *ontic* carrier.
- At the GPT level, the bound comes from an elementary fact: finitely many preparations under FP-1 give a polytope. A polytope is not a ball and has a finite affine automorphism group.
- A polytope GPT can be nonclassical (the gbit square), so "finite classical realization" does not constrain GPT features. Arguing from it mixes the ontic and operational levels, against the plan's own Distinctions.
- KF-D's K=N² can hold at Λ-F: a finite qubit fragment spans dimension 4.
- **Fix:** restate Λ-F on the polytope fact, and limit K-FIN to KF-C, KF-R and the ball part of KF-D.

**B7. Several controls risk being vacuous, and coverage is uneven.**
- K-DIM, K-BALL, K-FIN, K-REP and K-SYM give only known theorems, with no procedure for an "obtained answer". Under §5's own vacuity clause they can be recorded as failed, which fires rule 1. Each needs an input that the unit's scoring is applied to and an expected output; for example, Q2 on the classical two-interval gate, or Q5 on a feature present only at Λ-L.
- K-SYM rests on a REC-UNVERIFIED record. Label it a reading check that cannot void verdicts.
- Five candidates have no theory-control row: PK-SUBS, PK-INFO, PK-BIT, PK-SPACE, PK-SYM. At minimum add PK-BIT with Classical SAT: classical bits are bit-symmetric, so PK-BIT does not select on its own.
- Unmark ill-defined cells, such as the quaternionic composite under PK-LOC.
- The J-MIX sentence contradicts itself ("INDEPENDENT-UNLINKED or better … so its Q1 score is NOT-SELECTING"). State the expected result as: passes I-1..I-6, final score NOT-SELECTING.
- X-TGT and X-HIL are near-vacuous. Add one subtle countercontrol, for example Brukner–Zeilinger's sum over a complete set of complementary measurements, or "no higher-order interference" motivated by the Born rule.

**B8. Principles that may build in the target (question 3).**
- **PK-INFO:** "complementary alternatives" is close to quantum vocabulary. Brukner–Zeilinger's invariance sums over a complete set of mutually complementary measurements, whose number (3 for a qubit) fixes KF-D. Define complementarity in GPT-generic terms or score it NOT-INDEPENDENT.
- **PK-PUR:** its source's motivating sentence is X-EQ, the countercontrol expected to score NOT-INDEPENDENT. Unless PK-PUR's motivation is distinct, its verdict is predetermined by a control. State its motivation and source.
- **PK-BIT, PK-SUBS:** risk under I-5 (mathematical convenience).
- **Motivations are not frozen.** §3 has statement and representation columns but no motivation column, while I-1 and I-6 apply to "the motivation", so I-3 cannot be enforced. Add a frozen motivation-and-source-location column.

**B9. Gaps in the outcome rules.**
- A selection that exists only "modulo X", or a joint selection that is SEL-NOTQ, falls through to rule 6.
- Rule 6 then requires naming an UNDETERMINED candidate, which may not exist.
- **Fix:** add an explicit rule, or an explicit rule-6 output, for these cases.

##### Nits
- **N1.** `fiber_freedom` is an exhaustive Python probe (papers/oi_lattice_code/foundations/purification_probes.py), not an OIBridge kernel identifier as EVIDENCE's header implies. Every other cited identifier is present at D.
- **N2.** K-REP generalizes the padding theorem beyond the properties it proves: non-monomiality and relative-phase content (PROGRAMME:108, §3.12).
- **N3.** KF-C's countervalues should include general d-balls (spin factors, for example d=4). The K chain's d∈{1,3} result discriminates against exactly these.
- **N4.** The [R] confirmations live off main (OI-AOP-1 EVIDENCE §5). Re-confirm them at execution as for [M], or say so.
- **N5.** No guiding draft PR exists for `research/aop-kin-914-20261130` (§A.43 item 1).
- **N6.** X-EQ's known answer should be the source sentence from arXiv:1011.6451v3 alone, not "matching OI-AOP-1's reading" (I13).
- **N7.** State the overlaps with neighbouring units:
  - FP-1 makes transformations act affinely, which is A5-PHYS's operational shadow.
  - FP-3 and PK-LOC overlap with FACT-PHYS; say how a FACT-PHYS result would propagate into this unit's cells.
- **N8.** The native lattice symmetry is finite (the cubic group, with values in Z/q). State this up front for PK-SPACE and PK-CONT, which can therefore act only at Λ-C or Λ-S.

##### Question 7: P-AOP1
- PR #1665 is an open draft at head 354be70e with zero issue comments and zero reviews.
- #1641's comments are planning and execution records only.
- No independent review of 354be70e exists, so the owner's acceptance condition (#914 c.7278823197 item 6) is unmet. EVIDENCE §1 records this correctly.
- Uses (a)–(c) carry no verdict, which is acceptable apart from N4 and N6.

##### Question 8: proportionality
Cut the list to six or seven candidates:
- **Keep:** PK-CONT, PK-LOC, PK-ENT, PK-SPACE and PK-SYM, plus PK-PUR only if its motivation is distinct from X-EQ. PK-REL is optional.
- **Fold:** PK-SUBS and PK-BIT into co-premise accounting; they enter as co-premises of K-MM and Müller–Ududec, not as selectors on their own.
- **Drop or redefine:** PK-INFO; if kept, mark it E3-blocked.
- **Move:** PK-NET to Q3e.
- **Trim:** the pressure test and the invariant table where items duplicate one another.

This is consistent with the owner's standing "do not increase complexity".

##### Question 9: §A.42 item 8 trace
EVIDENCE §6 is adequate. The plan makes no claim, and the off-main items are classified correctly as provenance or as the named conditional premise. The COMPLEX-CARRIER-1 owner quote is on main in PRESERVATION.md. The only gap is the [R] confirmations (N4).

##### Acceptance criteria for rev1
1. B1: Q1, Q3 and Q4 separated as above, rules 2–5 restated, and the §9 bound made consistent with Q3.
2. B2: ABSENT-AT-BOUND and NO-JUSTIFIED-PRINCIPLE-LOCATED, with the bound in the verdict line.
3. B3: FP premises scored, or reported as "modulo"; the K-MM path disclosed; Q4 reported in rule 3's output.
4. B4: co-premises of kernel theorems listed, `NativeGate`'s fields enumerated, and `three_of_ctrlGate` cited.
5. B5: the PK-NET cell unmarked and PK-NET moved to Q3e.
6. B6: Λ-F and K-FIN restated on the polytope fact.
7. B7: an executable known-answer procedure for each control, rows for the candidates that lack one, and the J-MIX wording fixed.
8. B8: a frozen motivation column, PK-INFO and PK-PUR resolved.
9. B9: a "modulo" / SEL-NOTQ outcome.
10. The list trimmed per question 8.
11. Nits N1–N8 addressed or explicitly declined.

After that, a delta review of rev1 is sufficient.

***

## 2. Delta check: plan rev1 at `40792d15`. Verdict: ACCEPT-WITH-NITS

Delivered to the coordinating session at 2026-11-30 15:35 UTC.

#### AOP-KIN rev1 delta check, at 40792d15b8ef655190423caa28aba3213d9ccf4c (parent a2e386c4)

**Verdict: ACCEPT-WITH-NITS.** All nine REVISE items, the trim and N1–N8 are substantively addressed. Four mechanical defects remain (R1–R4), and each could void a control or misroute the outcome. Apply them before acceptance. A delta check of that one nit commit is then enough, and the accepted plan is that commit.

I worked read-only. The diff from dac20314 touches only the unit's PLAN.md and EVIDENCE.md, and no guiding PR exists yet for the branch.

##### Blockers B1–B9
- **B1 resolved.** Q1 is now I-1..I-6 only. Q2 carries selection plus a mathematical level (M-K, M-PUB, M-HERE, M-UND). Q3 is §A.29's physical level, scored from the frozen motivation alone. Q4 is OI supply. LINKED is gone, and invariant I5 checks the separation.
- **B2 resolved.** The plan now uses ABSENT-AT-BOUND, defined as a statement about the record searched. Rule 8 is NO-JUSTIFIED-PRINCIPLE-LOCATED, with the bound, the bound-limited list and "not a no-go" in its verdict line.
- **B3 resolved.** The co-premise register scores FP-1..5 and CP-SUBS, CP-BIT, CP-NOT, CP-FRAME and CP-RELC like candidates, and rule 6 handles selection "modulo". The Masanes–Müller and DIM-1 paths are disclosed in advance. R1 below remains.
- **B4 resolved.** All kernel line citations check out at D:
  - `three_of_nativeGate`: CompositeDimension.lean:2748
  - `three_of_ctrlGate`: RelcSelectBlock.lean:753 (`dim_of_ctrlGate` :739)
  - `W`: :97
  - `IsNot`: :210
  - `NativeGate`: :218
  - `CtrlGate` (RelcSelectBlock.lean:45) is `NativeGate` without `relT`, as stated.
  - The one exception is minor: `maxCone`'s `def` is on line 185, not 186, which is its body line.
  - `maxCone` ranges over all `IsEffectOn` effects, so it does rely on FP-4.
- **B5 resolved.** PK-NET is now E-NET evidence for Q3e, within the Hilbert-space comparison class, and the write-up states that real QM satisfies source independence.
- **B6 resolved.** Λ-F now rests on the polytope fact and is distinguished from the ontic statement at Main:570. KF-D is split into (a) and (b), and K-POLY is scoped to KF-C, KF-R and KF-D(b).
- **B7 resolved, apart from R3 and R4.** Every control now has an input, a step and an expected output. K-SYM is a reading check that voids nothing. X-BZ, X-HOI and a CP-BIT row are added, and the J-MIX wording is fixed.
- **B8 resolved.** There is a frozen motivation column, PK-INFO is dropped, and PK-PUR is re-motivated via Landauer and Bennett as distinct from X-EQ.
- **B9 partly resolved.** Rules 2 (exclusion) and 6 (modulo) are added. R2 below remains.
- **Nits.** N1–N8 are applied, except that the guiding PR is not yet open (the plan says the coordinator opens it).

##### PK-SPACE group-theory claim
The claim is correct as conditioned: given a ball, a transitive SO(3) action on its pure states forces d = 3.
- Pure states of a d-ball form S^{d−1}, and body-preserving maps are linear isometries after centring.
- The image of SO(3) is compact and connected, so any orbit is SO(3)/H, which is a point, S², RP², or 3-dimensional SO(3)/(finite).
- None of these is S^{d−1} except S² when d = 3:
  - d = 1: S⁰ is disconnected, so a connected group cannot act transitively on it.
  - d = 2: S¹ would need a 2-dimensional closed subgroup, and SO(3) has none.
  - d = 4: SO(3)/(finite) has nontrivial π₁ and S³ does not.
  - d ≥ 5: dim S^{d−1} = d−1 ≥ 4 exceeds dim SO(3) = 3.

The claim needs two qualifications (R3):
- The homomorphism must be continuous. Alternatively, cite van der Waerden's theorem that abstract homomorphisms of compact semisimple Lie groups are continuous.
- Without the ball the claim fails. SO(3) acts transitively on the pure states of the real qutrit (RP², a 5-dimensional non-ball body).

##### Required before acceptance (R1–R4)
- **R1. The set-size cap.** §6's "at most six members" combined with an undercounted disclosure makes the cap an adjustable parameter that decides outcomes.
  - The Masanes–Müller path also uses FP-1 (convexity) and FP-3 (composition), so it has 7 members, not 5.
  - The DIM-1 path, with the ball via PK-CONT and TRB-1, has about 9.
  - Fix: drop the cap, or exempt FP-1..FP-5 from the count while still scoring them. List FP-1 and FP-3 in both disclosures.
- **R2. Modulo selections that fall through (residual of B9).** Rule 7 requires "without modulo". A selection that is only SEL-W modulo M (for example PK-ENT on KF-D(b) modulo CP-FRAME) and is SEL-Q on no full set reaches rule 9. Rule 9 then demands an UNDETERMINED premise that may not exist.
  - Fix: let rule 7 accept "modulo M" with M named and each premise's scores given, or define rule 9's output when no UNDETERMINED answer exists.
- **R3. PK-SPACE representation and cells.**
  - Write "a continuous homomorphism" (or cite van der Waerden).
  - Scope the theory cells to the elementary system (N = 2). The Real QM FAIL cell is false for the real qutrit, and the Complex QM SAT cell is false for N ≥ 3 (SO(3) is not transitive on CP²). An executor applying the procedure to "the theory's state space" could void the row.
  - Add the no-ball caveat to the disclosure.
- **R4. K-BALL expected output.** It should read "ellipsoids of dimension ≥ 2", not "not the d-balls". PK-CONT's continuous-path clause excludes the segment, because the segment's automorphism group is discrete, and the PK-CONT row already marks Classical FAIL. As written, the control's expected output contradicts that cell.

##### Optional nits
- **O1.** Rule 2's name, "JUSTIFIED-PRINCIPLE-EXCLUDES-QM", fires at PARTIAL eligibility. Rename it INDEPENDENT-PRINCIPLE-EXCLUDES-QM, or require SUPPORTED.
- **O2.** PK-PUR's Landauer motivation supports the existence clause only. The representation adds uniqueness up to reversible operations on the environment, so score Q3 for the uniqueness clause separately or note it in pressure-test item 1.
- **O3.** In the EVIDENCE citation, `maxCone`'s `def` is on line 185, not 186.
- **O4.** Open the guiding draft PR (§A.43).

Proportionality is now reasonable: 7 candidates plus a 10-row co-premise register, 10 invariants and 13 controls.

***

## 3. Delta check: plan rev1.1 at `44070291`. Verdict: ACCEPT

Delivered to the coordinating session at 2026-11-30 15:37 UTC.

#### AOP-KIN rev1.1 delta check, at 44070291298c6d1078ea9b99040a2b588ef2f875 (parent 40792d15)

**Verdict: ACCEPT.** All four required items and all three optional ones check out, and the commit adds no new defect. I read the diff from the git objects. Only the unit's PLAN.md and EVIDENCE.md differ from dac20314.

**Required items**
- **R1, set cap: closed.** FP-1 to FP-5 no longer count toward the six-member cap but are still scored.
  - The Masanes–Müller disclosure now lists 7 members, including FP-1 and FP-3.
  - The DIM-1 disclosure now names FP-1, FP-2, FP-3 and the ball (PK-CONT with TRB-1). Without the exempt FP premises it has 6 members (PK-LOC, PK-ENT, CP-NOT, CP-FRAME, CP-RELC, PK-CONT), so it fits the cap.
- **R2, modulo-only selections: closed.**
  - Rule 7 now accepts a named modulo set, with each premise's Q1, Q3 and Q4.
  - Rule 9 has a fallback for when no answer is UNDETERMINED: it names the last rule (2–8) whose condition fails, the clause that fails, and the joint selection per feature. No outcome now requires naming something that may not exist.
- **R3, PK-SPACE: closed.**
  - The representation now reads "a continuous homomorphism … of the elementary system (N=2)".
  - The theory-cell row is scoped to N=2, which makes the Real FAIL and Complex SAT cells correct.
  - The disclosure gives the no-ball caveat (the real qutrit's projective plane) and says the KF-D(b) cell is modulo the ball premise unless that premise is in the set. With continuity and the ball given, the group-theory claim holds as I checked it before.
- **R4, K-BALL: closed.** The expected output is now "ellipsoids of dimension ≥ 2", which excludes polytopes and the segment. It is consistent with the Classical FAIL cell in the PK-CONT row.

**Optional items**
- **O1: closed.** Rule 2 is renamed INDEPENDENT-PRINCIPLE-EXCLUDES-QM.
- **O2: closed.** PK-PUR's motivation is tied to the existence clause, and Q3 is scored separately for the existence and uniqueness clauses.
- **O3: the writer is right and my earlier nit was wrong.** At dac20314, CompositeDimension.lean line 185 is the docstring, line 186 is `def maxCone`, and line 187 is the body. Citing "lines 185–186" is correct.

**Two leftover points, neither blocking**
- In the DIM-1 disclosure, the modulo set for PK-ENT's KF-D(b) cell could also name PK-LOC and the ball premise for sets that leave them out. The disclosure does not enter the decision rule, so this changes nothing.
- The guiding draft PR is still not open (§A.43).

***

## 4. Result review: REPORT r0 at `67e8f3cf`. Verdict: ACCEPT-WITH-NITS

Delivered to the coordinating session at 2026-11-30 16:06 UTC.

#### AOP-KIN result review, REPORT r0 at 67e8f3cf57b770709f839013fb568a6cf4973fde (PR #1678, plan rev1.1 at 44070291)

**Verdict: ACCEPT-WITH-NITS.** I accept reading R-V, so the verdict stands: QM-SELECTED-MODULO, carrying the restatement disclosed in PLAN §6 (Masanes–Müller holds only with no-restriction), not a derivation. Four items (A–D below) need correcting in an r1 of the REPORT before acceptance is recorded. None of them changes the outcome, and a delta check of r1 is enough. All reading was from git objects; nothing was written.

##### I1 and I2 at this head (DV-8): both hold
- The merge-base with `main` is dac20314, which is also current `main`. The diff to 67e8f3cf touches only paths under the unit directory: no manuscript, Lean, tool or workflow change.
- The PLAN and EVIDENCE blobs (7ddbfc4d and ef962ea8) are identical at 44070291 and at the head. Their sha256 values match the REPORT (697738b0…becb7 and 414847af…6925). The commit adds REPORT.md only.
- The execution authorization #914 c.7283685716 quotes the owner and names "AOP-KIN under plan `44070291` (lane 3)".
- One gap: I3 asks that the plan acceptance precede the first REPORT commit. My acceptance of rev1.1 exists only in this session; it should be recorded on PR #1678 or #914.

##### R-V and rule 1: I accept R-V
- In PLAN §5, K-BALL's "Voids" column names only "PK-CONT's Q2". §4 defines a candidate's Q2 as its selection alone; sets are scored jointly in §6.
- Rule 6 uses three things: eligibility (Q1 and Q3 only), the members' Q4, and the joint Q2 of Σ_MM from the Masanes–Müller theorem, which does not pass through TRB-1. Rule 1 fires only when a void reaches "a verdict the outcome would use", and none does.
- Rule 8 would use PK-CONT's own SELECTING summary, but rule 8 is never reached.
- On substance too, the void is a formality. The obtained output in the K-BALL row is correct; what is wrong is the expected output that was frozen. The control shows the scoring worked, not that it failed.

##### DV-2 (K-BALL): the counterexample is correct, and this is a plan defect
- SU(3) is compact and connected and acts transitively on the qutrit's pure states (CP²). The 8-dimensional state body is not an ellipsoid: its boundary contains rank-2 states that are not extreme, and every boundary point of an ellipsoid is extreme.
- The defect is in the plan, not the execution. TRB-1 needs transitivity on the boundary, while PK-CONT gives transitivity on pure states only. That conflation has been in K-BALL since rev0. My R4 fixed only the segment clause and froze the remaining error, so the reviewer shares responsibility.
- The REPORT should say plainly that the failures of K-BALL and of the PK-REL real-QM cell are defects in frozen expected values (§A.41). The owner should know this before relying on the voids.

##### DV-1 (PK-REL real cell): confirmed
The arXiv abstract of 1412.7112 limits the state spaces to "standard complex quantum theory, or a subspace thereof", plus the quaternionic case if the relational assumption is relaxed. The real qubit is such a subspace, so d ∈ {1,2,3} is consistent with that. The cell was frozen from memory, so this too is a plan defect.

##### DV-5 (clause-level weakest-link scoring): permitted, but must be applied uniformly and its effect shown
The plan does not forbid it. It is conservative and follows audit-method Steps 2–3 ("the claim takes its weakest link"), and it does not change the outcome. Two problems:
- **Applied unevenly.** FP-3 has two clauses: "a system of the same theory" and "product preparations and effects". Barrett's motivation supports only the second, yet FP-3 is scored SUPPORTED.
- **It moves an informative output.** "Justified closure: SEL-NONE" and the owner-answer line "the best-motivated premises select nothing" both depend on DV-5. With the whole principle scored SUPPORTED, PK-ENT's interaction clause would put PK-ENT in the justified closure, and PK-ENT is SEL-W on KF-C.

##### DV-6 (no-signalling): resolve it rather than leave it unscored
- Rule 6 requires every member of M to be "named, with each premise's Q1, Q3 and Q4". The REPORT gives none for no-signalling, so it does not meet the frozen rule.
- In addition, no-signalling between subsystems is plausibly a consequence of FP-5 (CDP's causality axiom) together with FP-3. FP-5 is in §3, and DV-7 left it unscored only because "no set uses it".
- The REPORT should either map no-signalling to FP-5 with FP-3 and score FP-5, or show why it cannot, and then score it as rule 6 requires.

##### FP-4 scored NOT-INDEPENDENT under I-5
- Reading "all mathematically well-defined measurements are allowed" as resting on mathematical generality for its own sake is a defensible reading of I-5. It does not affect the outcome, since FP-4 is ineligible either way through its ABSENT-AT-BOUND Q3.
- The quoted phrase has no location. The REPORT says Masanes–Müller's Requirement 5 states consequences without motivation, so it should say where "mathematically well-defined" comes from.

##### PK-SPACE exact algebra: correct
- (a) A connected group acting continuously on a finite set acts trivially.
- (b) The image of SO(3) lies in SO(2), which is abelian. SO(3) is perfect (simple as an abstract group), so the homomorphism is trivial.
- (d) An orbit of a 3-dimensional group has dimension at most 3.
- (e) A transitive action on S³ has a 0-dimensional, hence finite, stabilizer H. Then SO(3)/H = SU(2)/H̃, where H̃ has order 2|H| and is the fundamental group, so it is not 1, but S³ is simply connected.
- KF-C and KF-D(b) being SEL-Q modulo the ball, at N = 2, is consistent with the frozen target.

##### Literature spot-checks (arXiv abstracts)
These all agree with how the REPORT uses them:
- **1412.7112 (Garner et al.):** as above.
- **1004.1483 (Masanes–Müller):** "five simple physical requirements", with a group-theoretic account of the Bloch ball.
- **1110.3516 (Müller–Ududec):** "every bit-symmetric theory must necessarily be self-dual".
- **1206.0630 (Müller–Masanes):** spatial dimension d = 3 and two-qubit QT from minimal direction information plus continuous reversible interaction.

I could not check the full-text quotes (Hardy, Barrett) from here.

##### Required in r1 (A–D)
- **A.** Score no-signalling under DV-6: map it to FP-5 with FP-3 and score them, or score it outside §3.
- **B.** Apply DV-5 uniformly, FP-3 included. Report the justified closure and the owner-answer line under both scoring readings, or mark them as conditional on DV-5.
- **C.** State that the K-BALL and PK-REL failures are defects in frozen expected values, not execution defects (§A.41).
- **D.** Write Σ_MM as {PK-LOC, CP-SUBS, PK-CONT, FP-1, FP-2, FP-3} modulo {FP-4, no-signalling or FP-5}. Rule 6 takes Σ from eligible members, and FP-4 is not eligible.

##### Optional nits
- **N1.** The gem claim that continuity is strictly weaker than boundary transitivity rests on an N = 3 counterexample. Qualify how far it bears on TRB-1 for elementary N = 2 bodies, and check (§A.19) that #914 row 6 does not already state it.
- **N2.** Rule 9's undetermined clause: record PK-SPACE's UNDETERMINED cell (without the ball) and why it cannot reach rules 2–5.
- **N3.** X-BZ: a complete set of N+1 complementary measurements is known to exist only for prime-power N. Qualify the count; the PASS is unaffected.
- **N4.** Give a location for the "mathematically well-defined" quote (see the FP-4 section).
- **N5.** Record the plan acceptance on the PR (I3).

***

## 5. Delta check: REPORT r1 at `442fca84`. Verdict: ACCEPT

Delivered to the coordinating session at 2026-11-30 16:12 UTC.

#### AOP-KIN REPORT r1 delta check, at 442fca84dbba22b142744d4e9301a6b4c3053b93 (parent 67e8f3cf)

**Verdict: ACCEPT.** Items A–D and nits N1–N4 are all closed. The outcome is unchanged: QM-SELECTED-MODULO {FP-4}, under reading R-V. Everything was read from git; nothing was written.

**Checkpoints I1 and I2.** The commit changes REPORT.md only, and the PLAN and EVIDENCE blobs are unchanged. Against `main`, which is still dac20314, only paths under the unit directory differ.

**A. No-signalling derived from FP-5 with FP-3 (DV-6): correct.**
- Causality gives a unique deterministic effect e, with Σᵢ(e|Cᵢ = (e| for every test. With a test on B acting as 1⊗Cᵢ, Σᵢ(a⊗e)(1⊗Cᵢ)ω = (a⊗e)ω. So A's statistics do not depend on which test B performs. This is the standard argument.
- The FP-5 scores read soundly:
  - The Q1 reading of the CDP gloss "no-signalling from the future" as not an I-6 equivalence is sound.
  - Q3 PARTIAL fits "could be considered as part of the framework".
  - Main:364 does carry the comb statistics P(X_{k+1} | X_{≤k}, A_{≤k}), which supports Q4 NATIVE-P for temporal causality.
  - Main:420 is quoted exactly ("an additional requirement on the averaged outcomes, not a consequence of that dependence"), which supports spatial no-signalling as OPEN.
- I could not re-read the CDP §II sentence in full text from here. It is consistent with the published causality lemma.

**D. FP-5 placed inside Σ_MM: consistent with rule 6.** Rule 6 takes Σ from members eligible at PARTIAL, and M from premises that are ineligible or outside §3. FP-5 is INDEPENDENT and PARTIAL, so it belongs in Σ. FP-4 (NOT-INDEPENDENT, ABSENT-AT-BOUND) is correctly in M. Three members count toward the cap.

**B. DV-5 applied uniformly: closed.** FP-3 is now split into its product clause (SUPPORTED) and its same-theory clause (PARTIAL). The justified closure and the owner-answer line are reported under both readings. Under the whole-principle reading the closure gives KF-C SEL-W through PK-ENT, which is correct.

**C. DV-0 attribution: accurate.** Rev0's K-BALL stated TRB-1 correctly, with boundary transitivity. The conflation with pure-state transitivity entered in rev1, and my R4 changed only the dimension qualifier. My earlier remark that it had been there "since rev0" was imprecise; DV-0's account is the right one.

**N1. The D×D counterexample: verified.**
- Its extreme points are S¹×S¹. SO(2)×SO(2) acts on them transitively, continuously and affinely.
- It is not an ellipsoid: the faces {u}×D lie in its boundary and are not extreme points.
- N = 2 holds:
  - A [0,1]-valued affine effect that reaches both 1 and 0 has α + r = 1 and α − r = 0, so α = 1/2.
  - A three-outcome measurement would need Σαᵢ = 1, but three effects of α = 1/2 sum to 3/2. So N ≤ 2.
  - The effect ½(1 + a·u) attains N = 2.
- `relStrictConvex_of_supporting_singleton` exists at KInfFoundations.lean:575 at dac20314.
- The downgrade to ELABORATING, after the §A.19 check against #914 row 6, is appropriate.

**N2–N4: closed.**
- N2: line 245 handles PK-SPACE's UNDETERMINED cell.
- N3: the X-BZ count is qualified to prime-power N.
- N4: the FP-4 quote is located at Masanes–Müller, Introduction, item 5.

**Optional nits, which do not change the outcome:**
- DV-6 uses local operations acting as 1⊗Cᵢ. That goes slightly beyond FP-3's frozen wording ("product preparations and product effects"). The source supports it (Barrett's commuting local operations), but it could be stated as a reading.
- The owner-answer line lists "causality (FP-5)" among the selecting premises. FP-5 selects nothing alone; its role here is to supply no-signalling for Σ_MM.
