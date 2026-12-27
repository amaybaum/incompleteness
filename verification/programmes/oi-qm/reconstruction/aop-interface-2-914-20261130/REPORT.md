# AOP-INTERFACE-2 under #914: report (stage S4, checkpoint K4), revision r1

## Status

- **Stage.** S4: the PLAN §6 labels computed from the K3 table, the PLAN §7 tests, the PLAN §10 trace, and this report. Revision r1 received targeted confirmation (CONFIRMED-WITH-NITS); its two wording nits are applied.
- **Revision.** r1 revises the report at `e89f55c8`, in answer to the independent result review (REVISE: R-1, R-2 and nits N1–N5). Corrections are made in this report only, as disclosed deviations DV-14 and DV-15, following the DV-13 precedent; S1, S2 and S3 stay exactly as committed. No label changes.
- **Owner decision on the corrections.** [#914 c.7287408800](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7287408800), posted 2026-11-30T18:08:31Z, quotes the owner (`amaybaum`, coordinating session, 2026-11-30): "Agreed. Both corrections are scientifically justified. Proceed with the targeted revision and independent re-review." and "FP-4 can be removed as an explicit premise in the examined reconstruction because it follows from Requirement 5′ together with measurement mixing. However, this does not eliminate its logical content. The next physical question is whether perfect distinguishability and measurement mixing have stronger independent physical justification than FP-4 itself." The decision also records "Accept the downgrade of the novelty and productivity classifications."
- **Plan executed.**
  - PLAN.md and EVIDENCE.md rev2.1 at `9ed622123ee92d417912f29baf67600b3f74b3e9` (PLAN sha256 `4c6c074f12949f0b2c1cfff4126f2806cc29bca1a1c0b48d380dd8aca9023cbf`; EVIDENCE sha256 `d4ffa1e16607fe0cd2a5248a22e33b0f12cad538ac67a57600d9af11e2ac0785`), guiding draft PR #1682.
  - Amendment A1 at `6e7941d0`, with confirmation nits at `7d608d8c` (CONFIRMED-WITH-NITS, PR #1682 c.7286931335).
  - Stages: S1 (K1) at `967c561e`, S2 (K2) at `8135ad01`, S3 (K3) at `fea3de90e2925df954a5e5ba4b449ab2bc365dc4`.
- **Authorization.**
  - [#914 c.7286622061](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7286622061) (`amaybaum`, 2026-11-30T17:38:24Z): "Approve execution of all six investigations at the independently accepted commits", lane 3, `9ed62212`.
  - [#914 c.7286848840](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7286848840): A1 and the three-way FP-4 distinction.
  - [#914 c.7287133974](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7287133974): the S3 emphases.
  - The unit is paper-only, with the plan writer as designated writer.
- **Pin.** `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. Kernel statements were read at `D`; no Lean build was run.
- **Evidence level.** A model-written paper execution with an independent non-author result review (REVISE) answered here; awaiting targeted confirmation. Nothing here is established on `main` (§A.46 item 1). No premise is adopted, and specifically not the ball-shaped state space, sharp readout or full directional control (owner, c.7287133974).
- **Deviations.** DV-0 to DV-5 (S1), DV-6 to DV-10 (S2), DV-11 to DV-12 (S3; DV-12 renamed by N4) and DV-13 to DV-15 (this report, §4) stand as disclosed.

## Goal link (§A.47)

As frozen. For each mechanism, the unit decides the operation sets it induces, their relation to FP-4 and its weakenings, the survival of each frozen selection, and the §6 labels. It serves #914: F2's extension clause (row 21), row 4, rows 6, 8 and 9, and row 20 with the O-INS, O-REC and O-PHASE rows.

## 1. Outcome (PLAN §6)

**Rule 1 (VOID): does not fire.**
- Every X-control passes (K1).
- Every control the outcome uses passes. C-PERM failed as frozen and is replaced by C-PERM-a and C-PERM-b, which pass under owner-approved amendment A1, with the original failure kept on record.
- The only flagged cell (I-8, IMPORT) is excluded and is used by no label.

**Label of each selection** (from K3 §4, as corrected by DV-13 and DV-14; reachable sets as the ladder requires):

| Selection | Determined cells | Undetermined cells (reachable) | Label | Deciding unknown |
|---|---|---|---|---|
| DIM-1 | stated access (I-1 to I-5, I-11, I-13): not applicable; I-8: not applicable (flagged); I-12: (C), with witness | I-6, I-7, I-14: {4 (control), (C)} | **INCONCLUSIVE** | C-a(cone) for these W-CONE cells (DV-14): whether some available seed (or, with IM-RAND, the seed or its complement) is certain-zero on some boundary state, or approaches that in the limit. Every resolution gives 4 or 5. Labels 2 and 3 are unreachable |
| Σ_MM | stated access: not applicable; I-8: not applicable; I-12: (C), with witness | ball package (I-6, I-7): {4 (control, with body input), (C)}; I-14: {4, (C)}; **I-9: {3, (C), redundancy}** (DV-13) | **INCONCLUSIVE** | I-9, through Q-RED R-2 (MM Theorem 1's supporting tight effect) and R-3 (closure of the measurement set). Also C-a(sharp) for the FP-4 and W-SHARP cells (DV-14), and the unlocated "rest of the paper" use of Requirement 5, which blocks label 5 on its own |
| Σ_CDP | — | — | **no label** | no FP-4 use (PLAN §0) |

**Label of the unit.**
- No selection has a label from 2 to 4.
- Label 5 needs every selection's FP-4 use to be located and every selection to be label 5. Neither holds.
- **Unit label: INCONCLUSIVE.** The deciding unknown is cell I-9 (Σ_MM, MM-4 group), the only cell that could reach label 3. It turns on Q-RED R-2 and R-3 and on its import check (b) (DV-13). C-a(cone) and C-a(sharp) decide the label-4 cells.

**Conditions carried into every label.**
- **Uniform qualifier.** The prepared-input stop shared by every mechanism (EVIDENCE §3) qualifies every label.
- **C-a, split (DV-14).**
  - **C-a(cone)**, for the W-CONE cells: whether some available seed (or, with IM-RAND, the seed or its complement) is certain-zero on some boundary state, or in the limit approaches the extreme rays.
  - **C-a(sharp)**, for the FP-4 and W-SHARP cells: whether some available effect is sharp (attains both 0 and 1).

  Both are undetermined.
- **C-b.** The stated-access phase ambiguity is an open finding (#914 c.7286848840). For the frozen mechanisms (readouts composed with $G$, plus IM-RAND), M-perm and M-sub agree on every stated-access $S_M$ and $E_M$ (N1). Mathematical inclusion of phases is not physical availability.
- **Q-RED R-2 and R-3.** These are OPEN, with named steps (S3 §2).
- **AW-AIF2-1.** Any claim that Requirement 5′ yields Requirement 5 names measurement-mixing closure as a premise.
- **Owner.** "An unreachable favourable verdict within a bounded plan must not be interpreted as a general physical impossibility."

**Verdict text.**
- **INCONCLUSIVE (unit).** Within the frozen mechanisms, the bound and the three availability levels:
  - **(α)** Particular measurements are available under the stated access, in both kernel models: classical cell readouts.
  - **(β)** A sufficiently rich class exists there only trivially: FP-4 on simplices, with IM-ORB(a), IM-RAND and a full-configuration readout in $R_{\rm nat}$ (N2).
  - **(γ)** No stated-access cell reaches the reconstruction, because every one fails the triviality guard.
  - On a ball supplied as an extension input, IM-ORB yields the cone DIM-1 needs (W-CONE) only through an added control premise (K∞-Trans or a dense boundary orbit, Q3 ABSENT-AT-BOUND, not supplied by either model), and only with a seed (or, with IM-RAND, its complement) that is certain-zero on some boundary state, or approaches one in the limit (DV-14). So DIM-1 can reach FP-4-REDUCED-TO-PREMISE (control) at best, decided by C-a(cone).
  - Σ_MM's one route to FP-4-REPLACEABLE (cell I-9: the MM-4 group as IM-ORB's group) is open at Q-RED R-2 and R-3 and at its import check.
  - Σ_CDP does not assume FP-4.
- **Flagged cells.** I-8: IMPORT, because (iv) is stated in complex matrix kinematics.
- **Redundancy findings.** None recorded. I-9 could become one (DV-13).
- **Scope.** This is not a derivation of quantum kinematics, not a no-go beyond the mechanisms and the bound, and not an adoption.

## 2. Findings and their FP-4 classes (owner instruction; A1 §5)

| ID | Finding | Classes | §A.31 class |
|---|---|---|---|
| F-1 | MM Lemma 9: Requirement 5′ (= CDP Axiom 2) replaces Requirement 5, and Requirement 5 is recovered from 5′ with MM-1 to MM-4 and measurement mixing. Requirement 5′'s motivation scores Q1 INDEPENDENT and Q3 PARTIAL, against Requirement 5's NOT-INDEPENDENT and ABSENT-AT-BOUND | **ELIM** of FP-4 as an explicit premise; **DERIV** from Requirement 5′ with measurement mixing. The derivation does not eliminate FP-4's logical content: "FP-4 can be removed as an explicit premise in the examined reconstruction because it follows from Requirement 5′ together with measurement mixing. However, this does not eliminate its logical content" (owner, c.7287408800). WEAKER OPEN (5′ without mixing gives W-SHARP only; survival turns on the unlocated use) | ELABORATING: MM's own published lemma, classified here; carries no gem, and is not a WEAKER replacement (DV-15) |
| F-2 | Measurement-mixing closure is used without statement in Lemma 9 ("since they generate the set of all effects"). MM's framework names "mixture" among its primary notions without stating that it applies to measurements: "this framework … already assumes that some operational notions (preparation, mixture, measurement, and counting relative frequencies of measurement outcomes) make sense" (Introduction); "experimentalists performing basic operations such as: preparations, mixtures, measurements, and counting relative frequencies of outcomes. These are the primary concepts of this framework" (§II). The kernel shows the sharp family with the unit does not give the full effect set without the closure (`not_fullEffects_of_orbit`). Marker AW-AIF2-1 | none; it qualifies F-1's DERIV | **BORDERLINE** (DV-15) |
| F-3 | Σ_CDP assumes no no-restriction premise. Whether FP-4 follows as a consequence was not located within the bound | ELIM | CONFIRMING |
| F-4 | DIM-1: D-EFF is replaced by W-CONE (strictly weaker; witness $\tfrac12u$, outside the closure), but only through an added control premise | ELIM; WEAKER as a mathematical row only, conditional | ELABORATING |
| F-5 | Q-RED: on a ball, MM-4 gives one orbit of the nontrivial extreme effects; without the ball it is OPEN (R-2); FP-4-cl does not change the outcome (R-3) | none | ELABORATING |
| F-6 (corrected, DV-14) | W-CONE needs available effects on the extreme rays of $C^*$ in a dense set of directions, not sharp effects. For a single-seed orbit under a boundary-transitive or dense-orbit group: W-CONE holds iff the seed vanishes at some boundary point, or, with IM-RAND, iff the seed attains 0 or 1 on the ball. A limit of seeds approaching the extreme rays also suffices | none | ELABORATING (the criterion and counterexample are credited to the result review) |
| F-7 | Ball geometry follows from boundary transitivity (`eq_qBall_of_boundaryTransitive`, TransitiveBody.lean:457; `exists_affine_image_eq_eball`, :602) or from a dense boundary orbit (`eq_qBall_of_dense`), so it reduces to the control premise (N3) | none | CONFIRMING |
| F-8 | Stated access: (α) yes, (β) trivially, (γ) no, for the frozen mechanisms in both kernel models | none | CONFIRMING |
| Q-CTRL-1 | In M-sub's complex setting, monomial unitaries move a Bloch-sphere point only along two circles: neither boundary-transitive nor dense. Phases add only $z$-rotations, and only under a non-diagonal extension input | none | ELABORATING (bears on rows 8 and 9 and on A1's open finding) |

**The owner's S3 emphases, as decided by the frozen questions (updated by DV-14):**
- **Sharpness.**
  - Perfect sharpness is not needed for DIM-1's cone: one-sided certainty (a seed certain-zero on some boundary state, or its complement certain-one), or its limit, suffices.
  - Full sharpness remains needed for FP-4 and W-SHARP on the ball.
  - Whether one-sided certainty is physically justified is OPEN (C-a(cone)).
- **Dense control.** It suffices for DIM-1's cone (W-CONE, FP-4-cl) while exact FP-4 fails (Q-CTRL-3), but as an added premise. Approximate equivalence belongs to APPROX-2.
- **Ball geometry.** It is derived only from the control premise (F-7). An independent derivation is OPEN.

## 3. Productivity test (PLAN §7)

**Verdict: not a gem; overall BORDERLINE** (DV-15; downgrade accepted by the owner, c.7287408800).
- **F-2 is BORDERLINE.** The step is real, and unstated at its point of use, but MM's framework names "mixture" among its primary notions without restricting it to states. Marker AW-AIF2-1 is kept.
- **F-1 is MM's own published Lemma 9.** It carries no gem by itself. Its bearing on #914 row 21 (F2's extension clause) is stated exactly: **FP-4 is not a necessary explicit premise of Σ_MM (ELIM); it is derived (DERIV) from Requirement 5′ with measurement mixing, by MM's published Lemma 9. This does not eliminate FP-4's logical content, which is carried by Requirement 5′ with measurement mixing (owner, c.7287408800).**
  - This is a relocation of FP-4's content given MM-1 to MM-4; it is not shown to be a weakening.
  - Whether it is explanatory progress depends on whether Requirement 5′ and measurement mixing have stronger independent physical justification than FP-4: lead L-5.
- **ELABORATING constraints retained:**
  - Q-CTRL-1: even with phases available, M-sub supplies no dense boundary orbit on the Bloch ball, which bears on A1's open finding;
  - the corrected W-CONE criterion (DV-14, credited to the review), which weakens what C-a requires for DIM-1's cone.

  Neither is NEW at the plan's bar.

## 4. Pressure test and corrections (PLAN §7)

Applied to every favourable cell (reachable 3 or 4) and favourable finding:
- **Flags rerun.** No new flag. I-8 remains IMPORT.
- **Applicability against C-CLASS and C-POLY, member by member.**
  - Stated-access cells stay not applicable.
  - Ball cells: D-BODY holds by input. MM-3 on the ball (a face of a complete sharp measurement is the antipodal point) is rechecked.
- **Admissible $G_{\rm avail}$.** I-9 uses (c), the MM-4 group, for Σ_MM only. The ball cells use (b).
- **Clause-level Q3.** IM-ORB's clause is PARTIAL, so label 2 is unreachable. Confirmed.
- **Label 3 not from EVIDENCE §2 alone.** I-9 can reach label 3 only through Q-RED, which no baseline result supplies. The baselines' hypotheses are counted as added control, not as members. Confirmed.
- **R-1 (favourable).** The equivariant correspondence between pure states and tight effects needs uniqueness of the tight effect certain on a boundary point. The sphere is smooth. Confirmed.

**DV-13. I-9 import check (b): reclassified from "passes" to "undetermined".**
- The countermodel used at K3 was a qubit whose measurements are the sharp effects, $0$ and $u$. It was checked at capacity 2 only.
- Its extension to every capacity and to composites (MM-2, MM-3 at $c\ge3$, MM-F) was not constructed. So "the members do not imply W-BIT" is not established.
- If the members do imply it, I-9 is a redundancy finding (RESTATES-EQ), not label 3.
- I-9's reachable set is {3, (C), redundancy}. Labels are unchanged; K3 stays as committed.

**DV-14 (result review R-1). What W-CONE needs on the ball.** This corrects S2 §2's I-6 "unsharp seed" row (correct for the depolarized family only), S3's F-6 and S3's C-a. K2 and K3 stay as committed.

Setup:
- $C$ is the cone over `eball d` ($d\ge2$).
- An effect $r(x)=\alpha+\beta\cdot x$ has vector $(\alpha,\beta)$. The extreme rays of $C^*$ are spanned by $(\tfrac12,\tfrac12 b)$ with $\lvert b\rvert=1$.
- A nonzero $r\in C^*$ lies on an extreme ray iff $\alpha=\lvert\beta\rvert$, iff $\min_{\rm ball}r=\alpha-\lvert\beta\rvert=0$, iff $r$ vanishes at some boundary point.
- Body-preserving affine maps of the round ball are orthogonal and fix the centre, so $r\circ g^{-1}$ has vector $(\alpha,g\beta)$.
- `maxConeOf` $E$ depends only on $\mathrm{cl}\,\mathrm{cone}(E)$, by bilinearity and continuity (S1 item (c)).

Claim and proof:
- **(i)** If the seed is on an extreme ray and its $G$-orbit of directions is dense (boundary-transitive or `DenseBoundaryOrbit`), then $\mathrm{cl}\,\mathrm{cone}(\text{orbit})$ contains every extreme ray of $C^*$. A pointed closed convex cone is the closed conic hull of its extreme rays, so the closure equals $C^*$, and W-CONE holds by S1 item (c).
- **(ii)** If the seed is not on an extreme ray ($\alpha>\lvert\beta\rvert$), every orbit element has the same $\alpha>\lvert g\beta\rvert$. The orbit is a compact set in $\mathrm{int}\,C^*$, its conic hull lies in $\mathrm{int}\,C^*\cup\{0\}$, and W-CONE fails.
- **(iii)** With IM-RAND, the complement $u-r$ has vector $(1-\alpha,-\beta)$ and lies on an extreme ray iff $\max_{\rm ball}r=1$. Sub-convex combinations of interior points, $0$ and $u$ stay off the extreme rays. So W-CONE holds iff $r$ attains $0$ or $1$ on the ball.
- **(iv)** Limits: if available seeds have normalized vectors approaching an extreme ray, with dense directions, the closure again equals $C^*$.

**Counterexample (from the review), verified.** $r=t\cdot$`sharpEff b`, $0<t<1$:
- vector $(t/2,tb/2)$, on an extreme ray;
- $\max r=t<1$, so it is not a `SharpSeed`;
- under K∞-Trans the orbit is $t\cdot$(sharp family), and W-CONE holds.
- FP-4 still fails, even with IM-RAND: every sub-convex combination of $t\cdot$sharp effects and their complements has $\lvert\beta\rvert\le t/2<\tfrac12$, so no sharp effect arises. Hence C-a(sharp) remains the deciding unknown for the FP-4 and W-SHARP cells.

**Consequences.**
- C-a is split into C-a(cone) and C-a(sharp) (§1).
- "Sharpness approaching 1 suffices" stays true. "A uniform bound below 1 does not suffice" is **withdrawn**: what fails is uniform separation from the extreme rays, as in the depolarized family $\{\lambda\,\mathrm{sharp}+\tfrac{1-\lambda}2u\}$.
- Reachable sets and labels are unchanged.
- The owner directed that this corrected criterion be passed to APPROX-2 as a provisional input, replacing the earlier interpretation (c.7287408800). That is an action for the coordinator, not for this unit.

**DV-15 (result review R-2). F-2 and the productivity verdict.**
- F-2's classification NEW and the verdict "gem, thin" over-reached, because MM name "mixture" among the framework's primary notions (Introduction; §II; quoted in F-2).
- F-2 is restated as "used without statement at its point of use" and classified BORDERLINE.
- The productivity verdict and the FP-4 sentence on Σ_MM are corrected (§3), including that the derivation does not eliminate FP-4's logical content.
- The owner accepted the downgrade (c.7287408800).

**Nits from the result review.**
- **N1.** M-perm = M-sub on $S_M$ and $E_M$ holds for the frozen mechanisms (readouts composed with $G$, plus IM-RAND), not for every instrument. Monomial Kraus operators with unequal weights in M-sub differ as instruments.
- **N2.** I-5 + RAND "holds" carries the condition that $R_{\rm nat}$ contains a full-configuration readout; without it the cell is undetermined. It is not applicable either way.
- **N3.** Q-CTRL-2 and F-7 cite `eq_qBall_of_boundaryTransitive` (TransitiveBody.lean:457) and `exists_affine_image_eq_eball` (:602), not `invariant_inner_product`.
- **N4.** DV-12 is renamed. For Σ_MM, the ball package is "ball geometry (body input, which Σ_MM derives) together with boundary transitivity". As an added premise it is of sub-type control, with the body input named.
- **N5.** DV-8 is an **upper-bound reading** of O-ACC2: $E_{\rm REC}$ contains at most constant effects under the laws O-ACC2 examines. It is not re-derived.

## 5. Fixed point (PLAN §7)

| Pass | Content | NEW |
|---|---|---|
| 1 | controls (S1) | none (C-PERM: a plan defect, amended under A1) |
| 2 | Q-IND, Q-W, Q-PHYS (S2) | none |
| 3 | Q-SURV, Q-RED, Q-CTRL (S3) | none (F-2 BORDERLINE after DV-15) |
| 4 | labels and pressure test (S4) | none (DV-13 is a correction) |
| 5 | recheck of the labels against the K3 table | none |
| 6 | recheck of the verdict text against the tiers | none |
| 7 | recheck of the trace and the premise ledger | none |
| 8 | result-review corrections (DV-14, DV-15, N1–N5) | none |

The stop rule is met: no NEW finding at any pass.

## 6. Premise ledger

| Premise | Source | Status here |
|---|---|---|
| Plan rev2.1; amendment A1 | `9ed62212`; `6e7941d0`, `7d608d8c` | governing |
| IM-COUP, IM-REC, IM-COND, IM-ORB, IM-RAND, IM-FIN | PLAN §3 | under test; not adopted |
| K∞-Trans, `DenseBoundaryOrbit`, (iv) | #914 rows 6, 8, 9 | added control premises, scored (S3 §3); not adopted |
| Ball-shaped state space (`eball d`) | extension input; D-BODY for DIM-1; derived by Σ_MM (N4) | not adopted |
| One-sided certain or sharp readout seed | C-a(cone), C-a(sharp) (DV-14) | undetermined; not adopted |
| MM Requirements 1–5, 4c, 5′; MM-F | MM v4 | members as the source states them (DV-1); not adopted |
| CDP axioms | CDP v3 | members; not adopted |
| Measurement-mixing closure | MM Lemma 9 (unstated at its use), AW-AIF2-1 | named; not adopted |
| Prepared input | EVIDENCE §3 stops | uniform qualifier; not adopted |
| Readings DV-0 to DV-15 | S1 to S4 | disclosed; for review |

## 7. Leads (no outcome effect; not authorized)

- **L-1.** A closure postulate for measurements, the analogue of MM's §II A argument for states, would decide Q-RED R-3. Its physical motivation would need scoring.
- **L-2.** MM Theorem 1's supporting-effect step under IM-ORB (Q-RED R-2): whether any physically motivated principle weaker than Requirement 5′ supplies it.
- **L-3.** Locate MM's remaining uses of Requirement 5 beyond eq. (14), to decide whether tight effects alone suffice. That would make Requirement 5′ without mixing a WEAKER candidate.
- **L-4.** Readout certainty of the native seed: whether any native coupling yields an effect certain-zero (C-a(cone)) or sharp (C-a(sharp)) on an extension input.
- **L-5 (owner's question, c.7287408800; recorded as a lead only, it authorizes no work).** "whether perfect distinguishability and measurement mixing have stronger independent physical justification than FP-4 itself."
  - This unit's scoring (F-1) rates only the motivations stated in the sources: Requirement 5′ at Q1 INDEPENDENT and Q3 PARTIAL, against FP-4 at NOT-INDEPENDENT and ABSENT-AT-BOUND. Measurement mixing is not scored on its own.
  - That is motivation, not physical justification. The question stays open.
- **Lead for #914 (recorded earlier).** Spatial operational no-signalling from causality with a native composition rule.

## 8. Owner questions

- **OQ-R1.** The stated-access phase ambiguity (A1 §4) remains open. Should it be assigned to its own successor unit?
- **OQ-R2.** Leads L-1 to L-5 bear on cell I-9, C-a and the justification of FP-4's relocated content. Should they be planned as one successor unit?

## 9. K4 checkpoint (PLAN §9)

| Invariant | Status |
|---|---|
| Controls precede verdicts | K1 `967c561e` ⊂ K2 `8135ad01` ⊂ K3 `fea3de90` ⊂ this report, by ancestry |
| Definitions, mechanisms, weakenings, labels and controls as frozen | REPORT cites the plan blob sha256. A diff of PLAN §§0–6 against K0 is empty: the PLAN §9 frozen-diff invariant holds with A1 (`6e7941d0`) applied as an owner-approved amendment (§A.50 item 5) |
| No import in a scored mechanism | X-IMP, X-RES and X-EQ pass (K1); I-8 is flagged and excluded |
| Three tiers kept apart | each cell lists (α), (β) and (γ) separately (K3 §4); no label 2 or 3 without (γ) yes; none is assigned |
| Applicability decided before columns | K3 §4 lists every cell's applicability, map and members checked, and the import check for I-9 (corrected in DV-13) |
| Labels read from the case table | §1: each applicable cell with its column and added premises; each undetermined cell with its reachable set; the label of each selection; the unit's label |
| No premise adopted | §6 |
| No support off `main` | §10 |
| Files confined | the unit directory only; S1, S2 and S3 unchanged in this revision |

## 10. §A.42 item 8 trace

| Reference | Location | Use | Class |
|---|---|---|---|
| #914 c.7284869131, c.7285179493, c.7285526565, c.7286622061, c.7286848840, c.7287133974; PR #1682 c.7286931335 | Issue and PR comments | authorization, scope, requirements, amendment, guidance, confirmation, quoted | provenance |
| #914 c.7287408800 | Issue comment | owner acceptance of DV-14 and DV-15, the statement on FP-4's logical content, and lead L-5, quoted. The same record directs that the corrected criterion go to APPROX-2 as a provisional input and that BRIDGE-2 consume only the accepted final result; both are actions for others | provenance |
| Report at `e89f55c8` and its independent result review (PR #1682) | off `main` | the revision answered (R-1, R-2, N1–N5) | provenance |
| Plan `9ed62212`; A1 `6e7941d0`, `7d608d8c`; S1 `967c561e`; S2 `8135ad01`; S3 `fea3de90` | off `main` (unit branch, PR #1682) | the plan and the stages this report rests on | support off `main`; lands with this report in the same unit |
| AOP-KIN r1 `442fca84` (owner-accepted, #914 c.7284442008); COMP-2 r1 `1306366a` (accepted at `0cb7eab1`, #914 c.7286622061) | off `main` (neither on `main` at `c862eb5a`, checked at S4) | motivation; read-resolution assumption only | provenance |
| Kernel statements and Main lines at `D` (including TransitiveBody.lean:457, :602); O-ACC2 PRESERVATION; native-source records | `main` | controls, baseline, Q-RED R-1, Q-CTRL, witnesses, uniform qualifier | support on `main` |
| MM v4 (Introduction; §II; Theorems 1 and 2; Lemmas 4 and 9), Barrett v3, CDP v3, JH v3 (arXiv); Ozawa, Janotta–Lal (Crossref) | external | §0 confirmations; F-1, F-2, F-3 | external published support |

## 11. What this report does not establish

- A derivation of quantum kinematics, or any selection of it, from OI.
- That FP-4, Requirement 5′, measurement mixing, sharp or one-sided-certain readout, a ball-shaped state space or any control premise is physically justified or adopted.
- That FP-4's logical content is eliminated. It is relocated to Requirement 5′ with measurement mixing (F-1).
- That FP-4 can be replaced by a weaker physical principle. F-4's W-CONE is a mathematical row, conditional on an added control premise.
- Approximate quantum equivalence at finite precision (APPROX-2).
- Which kernel object is the physically intended stated access for phases.
- Any general physical impossibility.
- Any change of correctness (§A.23), authorization or manuscript.
