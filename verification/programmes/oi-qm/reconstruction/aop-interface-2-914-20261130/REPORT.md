# AOP-INTERFACE-2 under #914: report (stage S4, checkpoint K4)

## Status

- **Stage.** S4: the PLAN §6 labels computed from the K3 table, the PLAN §7 tests, the PLAN §10 trace, and this report. It stops before the independent non-author result review (PLAN §8, K4).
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
- **Evidence level.** A model-written paper execution, awaiting independent non-author result review. Nothing here is established on `main` (§A.46 item 1). No premise is adopted, and specifically not the ball-shaped state space, sharp readout or full directional control (owner, c.7287133974).
- **Deviations.** DV-0 to DV-5 (S1), DV-6 to DV-10 (S2) and DV-11 to DV-12 (S3) stand as disclosed; DV-13 is added here (§4).

## Goal link (§A.47)

As frozen. For each mechanism, the unit decides the operation sets it induces, their relation to FP-4 and its weakenings, the survival of each frozen selection, and the §6 labels. It serves #914: F2's extension clause (row 21), row 4, rows 6, 8 and 9, and row 20 with the O-INS, O-REC and O-PHASE rows.

## 1. Outcome (PLAN §6)

**Rule 1 (VOID): does not fire.**
- Every X-control passes (K1).
- Every control the outcome uses passes. C-PERM failed as frozen and is replaced by C-PERM-a and C-PERM-b, which pass under owner-approved amendment A1, with the original failure kept on record.
- The only flagged cell (I-8, IMPORT) is excluded and is used by no label.

**Label of each selection** (from K3 §4; reachable sets as the ladder requires):

| Selection | Determined cells | Undetermined cells (reachable) | Label | Deciding unknown |
|---|---|---|---|---|
| DIM-1 | stated access (I-1 to I-5, I-11, I-13): not applicable; I-8: not applicable (flagged); I-12: (C), with witness | I-6, I-7, I-14: {4 (control), (C)} | **INCONCLUSIVE** | C-a, seed sharpness. Every resolution gives 4 or 5: if some ball cell's seed is sharp (or has sharpness $\lambda_n\to1$), DIM-1 is label 4 (control); otherwise 5. Labels 2 and 3 are unreachable |
| Σ_MM | stated access: not applicable; I-8: not applicable; I-12: (C), with witness | ball package (I-6, I-7): {4 (control), (C)}; I-14: {4, (C)}; **I-9: {3, (C), redundancy}** (§4, DV-13) | **INCONCLUSIVE** | I-9, through Q-RED R-2 (MM Theorem 1's supporting tight effect) and R-3 (closure of the measurement set); also C-a, and the unlocated "rest of the paper" use of Requirement 5, which blocks label 5 on its own |
| Σ_CDP | — | — | **no label** | no FP-4 use (PLAN §0) |

**Label of the unit.**
- No selection has a label from 2 to 4.
- Label 5 needs every selection's FP-4 use to be located and every selection to be label 5. Neither holds.
- **Unit label: INCONCLUSIVE.** The deciding unknown is cell I-9 (Σ_MM, MM-4 group), the only cell that could reach label 3. It turns on Q-RED R-2 and R-3 and on its import check (b) (DV-13). C-a decides every label-4 cell.

**Conditions carried into every label.**
- **Uniform qualifier.** The prepared-input stop shared by every mechanism (EVIDENCE §3) qualifies every label.
- **C-a.** Seed sharpness of the native readout is undetermined.
- **C-b.** The stated-access phase ambiguity is an open finding (#914 c.7286848840). M-perm and M-sub agree on every stated-access $S_M$ and $E_M$, and mathematical inclusion of phases is not physical availability.
- **Q-RED R-2 and R-3.** These are OPEN, with named steps (S3 §2).
- **AW-AIF2-1.** Any claim that Requirement 5′ yields Requirement 5 names measurement-mixing closure as a premise.
- **Owner.** "An unreachable favourable verdict within a bounded plan must not be interpreted as a general physical impossibility."

**Verdict text.**
- **INCONCLUSIVE (unit).** Within the frozen mechanisms, the bound and the three availability levels:
  - **(α)** Particular measurements are available under the stated access, in both kernel models: classical cell readouts.
  - **(β)** A sufficiently rich class exists there only trivially: FP-4 on simplices, with IM-ORB(a) and IM-RAND.
  - **(γ)** No stated-access cell reaches the reconstruction, because every one fails the triviality guard.
  - On a ball supplied as an extension input, IM-ORB yields the cone DIM-1 needs (W-CONE) only through an added control premise (K∞-Trans or a dense boundary orbit, Q3 ABSENT-AT-BOUND, not supplied by either model) and only with a sharp or limit-sharp seed. So DIM-1 can reach FP-4-REDUCED-TO-PREMISE (control) at best, decided by C-a.
  - Σ_MM's one route to FP-4-REPLACEABLE (cell I-9: the MM-4 group as IM-ORB's group) is open at Q-RED R-2 and R-3 and at its import check.
  - Σ_CDP does not assume FP-4.
- **Flagged cells.** I-8: IMPORT, because (iv) is stated in complex matrix kinematics.
- **Redundancy findings.** None recorded. I-9 could become one (DV-13).
- **Scope.** This is not a derivation of quantum kinematics, not a no-go beyond the mechanisms and the bound, and not an adoption.

## 2. Findings and their FP-4 classes (owner instruction; A1 §5)

| ID | Finding | Classes | §A.31 class |
|---|---|---|---|
| F-1 | MM Lemma 9: Requirement 5′ (= CDP Axiom 2) replaces Requirement 5, and Requirement 5 is recovered from 5′ with MM-1 to MM-4 and measurement mixing. Requirement 5′'s motivation scores Q1 INDEPENDENT and Q3 PARTIAL, against Requirement 5's NOT-INDEPENDENT and ABSENT-AT-BOUND | ELIM, DERIV; WEAKER OPEN (5′ without mixing gives W-SHARP only; survival turns on the unlocated use) | ELABORATING, with a constraint (§3) |
| F-2 | Lemma 9's step "since they generate the set of all effects" uses an unstated measurement-mixing closure with the unit (MM §II states convexity for states only). The kernel shows the sharp family with the unit does not give the full effect set without it (`not_fullEffects_of_orbit`). Marker AW-AIF2-1 | none; it qualifies F-1's DERIV | **NEW** (hidden assumption) |
| F-3 | Σ_CDP assumes no no-restriction premise. Whether FP-4 follows as a consequence was not located within the bound | ELIM | CONFIRMING |
| F-4 | DIM-1: D-EFF is replaced by W-CONE (strictly weaker; witness $\tfrac12u$, outside the closure), but only through an added control premise | ELIM; WEAKER as a mathematical row only, conditional | ELABORATING |
| F-5 | Q-RED: on a ball, MM-4 gives one orbit of the nontrivial extreme effects; without the ball it is OPEN (R-2); FP-4-cl does not change the outcome (R-3) | none | ELABORATING |
| F-6 | Sharpness: W-CONE holds iff $\mathrm{cl}\,E_M$ contains sharp effects in a dense set of directions; sharpness approaching 1 suffices, a uniform bound below 1 does not | none | ELABORATING |
| F-7 | Ball geometry follows from boundary transitivity or a dense boundary orbit (TRB-1; `eq_qBall_of_dense`), so it reduces to the control premise | none | CONFIRMING |
| F-8 | Stated access: (α) yes, (β) trivially, (γ) no, in both kernel models | none | CONFIRMING |
| Q-CTRL-1 | In M-sub's complex setting, monomial unitaries move a Bloch-sphere point only along two circles: neither boundary-transitive nor dense. Phases add only $z$-rotations, and only under a non-diagonal extension input | none | ELABORATING (bears on rows 8 and 9 and on A1's open finding) |

**The owner's S3 emphases, as decided by the frozen questions:**
- **Sharpness.** Limit-sharp readout suffices at the row level (F-6). Whether it is physically justified is OPEN.
- **Dense control.** It suffices for DIM-1's cone (W-CONE, FP-4-cl) while exact FP-4 fails (Q-CTRL-3), but as an added premise. Approximate equivalence belongs to APPROX-2.
- **Ball geometry.** It is derived only from the control premise (F-7). An independent derivation is OPEN.

## 3. Productivity test (PLAN §7)

**Gem**, thin. The grounds:
- **F-2 (NEW).** A hidden assumption in a published reconstruction step: MM's Lemma 9 derivation of Requirement 5 from Requirement 5′ needs measurement-mixing closure, unstated in MM's framework. This is stronger than the EVIDENCE §2 baseline, which contains EFF-1's Q-SET (full effects need `MixingClosed`) but not its role in Lemma 9. Recorded as assumption-watch marker AW-AIF2-1.
- **F-1 (ELABORATING, with a constraint).** For #914 row 21 (F2's extension clause), FP-4 is not a necessary premise of Σ_MM: it can be traded for perfect distinguishability plus measurement mixing, whose motivation scores higher. This refines AOP-KIN's finding (off `main`, provenance only) that every located full selection depends on FP-4.
- **Pressure on the gem.** In Barrett's framework, convexity of the transformation set (Assumption 3) covers measurement mixing explicitly. F-2 is therefore a hidden assumption in MM's text, not a gap in GPT practice generally. The classification NEW is kept for MM's proof, scoped accordingly.

## 4. Pressure test (PLAN §7)

Applied to every favourable cell (reachable 3 or 4) and favourable finding:
- **Flags rerun.** No new flag. I-8 remains IMPORT.
- **Applicability against C-CLASS and C-POLY, member by member.**
  - Stated-access cells stay not applicable.
  - Ball cells: D-BODY holds by input. MM-3 on the ball (a face of a complete sharp measurement is the antipodal point) is rechecked.
- **Admissible $G_{\rm avail}$.** I-9 uses (c), the MM-4 group, for Σ_MM only. The ball cells use (b).
- **Clause-level Q3.** IM-ORB's clause is PARTIAL, so label 2 is unreachable. Confirmed.
- **Label 3 not from EVIDENCE §2 alone.** I-9 can reach label 3 only through Q-RED, which no baseline result supplies. The baselines' hypotheses (OG-1's four; the dense orbit) are counted as added control, not as members, so DIM-1 cells reach 4 at most. Confirmed.
- **R-1 (favourable).** The equivariant correspondence between pure states and tight effects needs uniqueness of the tight effect certain on a boundary point. The sphere is smooth, so the supporting hyperplane is unique. Confirmed.
- **F-6 (favourable).** `maxConeOf` $E$ = `maxConeOf` $\mathrm{cl}\,E$ holds because `prodEffVal` is continuous in both effects (finite dimension). Confirmed.
- **DV-13. I-9 import check (b): reclassified from "passes" to "undetermined".**
  - The countermodel used at K3 was a qubit whose measurements are the sharp effects, $0$ and $u$. It was checked at capacity 2 only.
  - Its extension to every capacity and to composites, which MM-2, MM-3 at $c\ge3$ and MM-F require, was not constructed. So "the members do not imply W-BIT" is not established.
  - If the members do imply it, I-9 is a redundancy finding (RESTATES-EQ), not label 3.
  - I-9's reachable set becomes {3, (C), redundancy}. Labels are unchanged (INCONCLUSIVE). K3 stays as committed; this correction is recorded here.

## 5. Fixed point (PLAN §7)

| Pass | Content | NEW |
|---|---|---|
| 1 | controls (S1) | none (C-PERM: a plan defect, amended under A1) |
| 2 | Q-IND, Q-W, Q-PHYS (S2) | none |
| 3 | Q-SURV, Q-RED, Q-CTRL (S3) | F-2 |
| 4 | labels and pressure test (S4) | none (DV-13 is a correction) |
| 5 | recheck of the labels against the K3 table | none |
| 6 | recheck of the verdict text against the tiers | none |
| 7 | recheck of the trace and the premise ledger | none |

The stop rule is met: three consecutive passes with no NEW finding.

## 6. Premise ledger

| Premise | Source | Status here |
|---|---|---|
| Plan rev2.1; amendment A1 | `9ed62212`; `6e7941d0`, `7d608d8c` | governing |
| IM-COUP, IM-REC, IM-COND, IM-ORB, IM-RAND, IM-FIN | PLAN §3 | under test; not adopted |
| K∞-Trans, `DenseBoundaryOrbit`, (iv) | #914 rows 6, 8, 9 | added control premises, scored (S3 §3); not adopted |
| Ball-shaped state space (`eball d`) | extension input; D-BODY for DIM-1 | not adopted |
| Sharp readout seed | C-a | undetermined; not adopted |
| MM Requirements 1–5, 4c, 5′; MM-F | MM v4 | members as the source states them (DV-1); not adopted |
| CDP axioms | CDP v3 | members; not adopted |
| Measurement-mixing closure | MM Lemma 9 (unstated), AW-AIF2-1 | named; not adopted |
| Prepared input | EVIDENCE §3 stops | uniform qualifier; not adopted |
| Readings DV-0 to DV-13 | S1 to S4 | disclosed; for review |

## 7. Leads (no outcome effect; not authorized)

- **L-1.** A closure postulate for measurements, the analogue of MM's §II A argument for states, would decide Q-RED R-3. Its physical motivation would need scoring.
- **L-2.** MM Theorem 1's supporting-effect step under IM-ORB (Q-RED R-2): whether any physically motivated principle weaker than Requirement 5′ supplies it.
- **L-3.** Locate MM's remaining uses of Requirement 5 beyond eq. (14), to decide whether tight effects alone suffice. That would make Requirement 5′ without mixing a WEAKER candidate.
- **L-4.** Sharpness of the native readout seed (C-a): whether any native coupling yields a sharp or limit-sharp effect on an extension input.
- **Lead for #914 (recorded earlier).** Spatial operational no-signalling from causality with a native composition rule.

## 8. Owner questions

- **OQ-R1.** The stated-access phase ambiguity (A1 §4) remains open. Should it be assigned to its own successor unit?
- **OQ-R2.** Leads L-1 to L-4 all bear on cell I-9 and C-a. Should they be planned as one successor unit?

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
| Files confined | the unit directory only |

## 10. §A.42 item 8 trace

| Reference | Location | Use | Class |
|---|---|---|---|
| #914 c.7284869131, c.7285179493, c.7285526565, c.7286622061, c.7286848840, c.7287133974; PR #1682 c.7286931335 | Issue and PR comments | authorization, scope, requirements, amendment, guidance, confirmation, quoted | provenance |
| Plan `9ed62212`; A1 `6e7941d0`, `7d608d8c`; S1 `967c561e`; S2 `8135ad01`; S3 `fea3de90` | off `main` (unit branch, PR #1682) | the plan and the stages this report rests on | support off `main`; lands with this report in the same unit |
| AOP-KIN r1 `442fca84` (owner-accepted, #914 c.7284442008); COMP-2 r1 `1306366a` (accepted at `0cb7eab1`, #914 c.7286622061) | off `main` (neither on `main` at `c862eb5a`, checked at S4) | motivation; read-resolution assumption only | provenance |
| Kernel statements and Main lines at `D`; O-ACC2 PRESERVATION; native-source records | `main` | controls, baseline, Q-RED R-1, Q-CTRL, witnesses, uniform qualifier | support on `main` |
| MM v4, Barrett v3, CDP v3, JH v3 (arXiv); Ozawa, Janotta–Lal (Crossref) | external | §0 confirmations; F-1, F-2, F-3 | external published support |

## 11. What this report does not establish

- A derivation of quantum kinematics, or any selection of it, from OI.
- That FP-4, Requirement 5′, sharp readout, a ball-shaped state space or any control premise is physically justified or adopted.
- That FP-4 can be replaced by a weaker physical principle. F-4's W-CONE is a mathematical row, conditional on an added control premise.
- Approximate quantum equivalence at finite precision (APPROX-2).
- Which kernel object is the physically intended stated access for phases.
- Any general physical impossibility.
- Any change of correctness (§A.23), authorization or manuscript.
