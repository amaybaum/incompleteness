# OI-QM-APPROX-2 under #1216: physically justified robustness of finite-precision quantum equivalence (report, revision r1.1)

**Standing: WIP / UNVERIFIED.** This is a model-written paper execution report, revision r1. It answers the independent result review of `ebd341e9` (REVISE, narrow: R1–R4 and N1–N4) and the owner's directions at #914 c.7287788745 and c.7287869351.

**r1.1.** Applies the optional nits of the delta check of r1 at `69bc6d60` (CONFIRMED-WITH-NITS); the CK-4 nits are in `CK-4-VERDICT.md`, and here only N-d (the CK-2c row). Nothing else changes.

Nothing is adopted. No computation, enumeration or Lean was run. No manuscript, census or registry is changed.

## Records

- **Accountable Issue.** #1216 (Foundational), Level B; programme #1169.
- **Planning authorization.** #1216 c.7285202890 (2026-11-30T16:46:22Z), quoting owner `amaybaum`: "OI-QM-APPROX-2 (#1216): Investigate physically justified robustness of quantum equivalence."
- **Plan.** rev1.1, independently accepted, at `c89853f3f5ab0b4c2f3b60a66afffe89998c9c9d` (PR #1686). It is CK-1.
- **Execution approval.** #914 c.7286622061 (2026-11-30T17:38:24Z), quoting the owner: "Approve execution of all six investigations at the independently accepted commits." Lane 7 at `c89853f3`. The record names the safeguard: "APPROX-2: Use INTERFACE-2's admissible operations provisionally, then reconcile them with its accepted findings."
- **Checkpoints.** Each was committed before the next stage:

  | Checkpoint | Commit | File |
  |---|---|---|
  | CK-2a | `d544b5cc` | `CK-2a-CONTROLS.md` |
  | CK-2b | `90e5b50f` | `CK-2b-MAP-DOSSIERS.md` |
  | CK-2c | `5894f488` | `CK-2c-NODES.md` |
  | CK-3 | `f85312c3` | `CK-3-CEIL-ENT-JOINT.md` |
  | CK-4 r0 | `ebd341e9` | `CK-4-VERDICT.md` |
  | CK-4 r1 | this revision | `CK-4-VERDICT.md` |

  CK-2a to CK-3 are unchanged. The r1 corrections are R-CK4-2 to R-CK4-9 in `CK-4-VERDICT.md` §4.
- **Owner directions received during execution.**
  - #914 c.7287133974: a provisional S2 input. It added no question.
  - #914 c.7287408800: the corrected sharpness criterion.
  - #914 c.7287619844: AOP-INTERFACE-2 accepted at `2b19aad1`, with its findings passed to this unit.
  - #914 c.7287788745: review guidance; BRIDGE-2 dependencies; a cross-thread note.
  - #914 c.7287869351: keep both timing models and distinguish their consequences.
- **Writer.** Claude, as designated with the approval.
- **Classification line.** Consistency; correctness bands unchanged (§A.23).

## Verdict

**ONE-DIRECTION (A)** (PLAN §6, rule 6; CK-4 §3).

- **(A), coverage.** For the full δ-net of instruments (an I-2 target), coverage holds at every accuracy and is stable. It is capacity-uniform under perturbations of the dynamics, the instruments and the prior. It is a representation result that rests on supplied quantum data. No candidate principle is load-bearing for it.
- **(B), soundness.**
  - Under stated access it is excluded: INTERFACE-DRIFT, and, under unit 2's structure rules, the coverage negative M_C ≥ 1/368.
  - Under extensions (b) and (c) it is not obtained. Its first open step is supply of the extension inputs (the control premise, ABSENT-AT-BOUND; C-a(sharp), undetermined; or cell I-9). After that come structure rule (c) for T_R, IQ-KIN, and H-obs or H-perm.
- **Printed beside the label.**
  - **Timing models.** Both are kept, and no reading is declared physical.
    - R-TICK (I), instantaneous interventions, is an idealization unless it is independently justified. Under it, (B) robustness at fixed noise is trivial and not credited.
    - Under R-TICK (II), F-NOISE-B applies, as below.
    - R-TICK (II′) is OPEN.
  - **Robustness of (A) at fixed noise.**
    - It holds given noise-immune storage: hidden registers under HR-NOISE's frozen form, unnoised previous-slice coordinates under NC-A, or the quotient by ⟨supp ν⟩ when ⟨supp ν⟩ ≠ ℤ_q.
    - If every information-carrying coordinate is noised every tick and ⟨supp ν⟩ = ℤ_q, then under hypotheses (a) to (d) of CK-4 R-CK4-5, (A) needs capacity at least linear in the number of noised ticks K′. Whether it is achievable there is OPEN.
    - The capacity-independent horizon of CK-4 r0 is withdrawn.
  - **F-NOISE-B.** Its model is: NC-A additive noise, fresh and i.i.d., on the current slice of every accessible site every tick (the carrier's own sites included); R-TICK (II); and R-FRESH.
    - Under that model, U_δ fails for every δ < 2(1 − ν_max), at every level and for every R.
    - It is a property of this noise placement and applies equally to noisy QM. It is not a claim about noisy physical systems in general.
  - **CK-2b's mechanical consequences.** ROBUST-SUPPORTED is unreachable with any of the four candidates load-bearing, and every (B) route carries IQ-KIN.

## Results by stage

| Stage | Result | Support |
|---|---|---|
| CK-2a | Eight controls green. The plan-time stability readings are re-derived: TV ≤ K·η for P-dyn and P-ins and ≤ η for P-prior, with C = 1. The P-noise union bound is K·s·η₁. The plan-time negative under (a) is reproduced (threshold 1/368, under the structure rules). | [EA], [P-rec] |
| CK-2b | Q0 finds no physical derivation of any condition. New row C8: the δ-forms, T_R and M_C run on complex matrix kinematics taken as given (IQ-KIN). G5 is refined to robustness against effective noise. Every candidate scores physical ABSENT-AT-BOUND overall, is Layer-0, is capped at ROBUST-PROVISIONAL, and is not IQ. | readings of located sources |
| CK-2c | Readings R-BOUND, R-TICK and R-FRESH. HR-DIST: only the η_c term matters (readouts are exact). HR-NOISE: V_0 is exact. Under (II), with the stated noise model, U_δ fails for every δ < 2(1 − ν_max), and M_C ≥ (1 − ν_max)/92. Under (I) the result is trivial and not credited. Under (II′) it is OPEN. (A) is robust at η₀ given immune hidden storage. HR-ACCUM and HR-REC are eliminable for (A). Markers AW-APX2-1 to AW-APX2-5. | [EA], [PD], [P-rec] |
| CK-3 | Q-CEIL: INTERFACE-DRIFT under (a). Law-level visibility of the ceiling needs memoryless composition, with witness (√2 − 1)/2. Q-ENT and Q-JOINT: as corrected in CK-4 r1. The irredundant supplying set is empty. | [EA]; [PD] |
| CK-4 r1 | Extension (a) reconciled with no change. R-CK4-1: arbitrary-precision coverage on the effect side needs FP-4-cl (control premise and C-a(sharp)). R-CK4-2 to R-CK4-6: the case (i) bound is corrected and scoped. The capacity lower bound is linear in K′ [EA, χ² route]. NC-A reduces to two cases (case (iii) closed). Hypotheses (a) to (d). R-CK4-7 to R-CK4-9: noise model, reclassifications, credits. Verdict ONE-DIRECTION (A). | [EA], [PD] |

## Productivity test (§A.31)

The test: a result counts as a gem only if it is stronger than the obvious restatement and either constrains a claim or exposes a hidden assumption.

| Finding | Class | Why it passes or fails the test |
|---|---|---|
| Q-ENT case (i), as corrected: in a closed reversible realization whose every information-carrying coordinate takes fresh i.i.d. NC-A noise each tick, with ⟨supp ν⟩ = ℤ_q, (A) needs capacity at least linear in the number of noised ticks; NC-A reduces to this case or to immune storage | **NEW to the corpus** | It applies known information-decay limits (Evans–Schulman type; ABIN type for reversible circuits without fresh bits) to OI's realizations, with an elementary χ² proof. It constrains every claim that the realization class is robust to per-site noise. Under the stated hypotheses, a low-entropy start, such as RECFORM-2's H-PH, extends the horizon at most linearly in its size, and gives no robustness for every K. |
| AW-APX2-2: the δ-record's T_dyn treats interventions as instantaneous between ticks, and (B)'s robustness at fixed noise holds only under that idealization | **NEW** (hidden assumption) | The δ-record does not state it. The owner directs that it be treated as an idealization unless independently justified (c.7287869351). |
| F-NOISE-B, with its noise model | ELABORATING | Against ideal QM it follows immediately from the noise placement, and it applies equally to noisy QM. |
| AW-APX2-5: prepared hidden registers in Main:576's realization | ELABORATING | Main:60 allows a realization's own fixed hidden prior μ_H as part of the datum. The finding records a tension of wording with ledger (iv), "the measure selection for constructed realizations" (Main:738). |
| C8 / IQ-KIN on every (B) route | ELABORATING | It applies BRIDGE-2's C-2 X1 to the δ-form route. |
| Q-CEIL precision: law-level visibility needs memoryless composition | ELABORATING | It sharpens δ-record F3 and Main:568. |
| R-CK4-1: effect-side arbitrary precision is FP-4-cl, needing C-a(sharp), not W-CONE | CONFIRMING | It follows from AOP-INTERFACE-2 DV-14. |
| R-CK4-3: the tensorization step as used in CK-3 is invalid for correlated inputs | correction | It is a record defect, found and corrected here, with a counterexample [EA]. |

**Verdict: gem.** The gem rests on the corrected Q-ENT case (i) bound and on AW-APX2-2.
- The bound is NEW relative to the corpus. It is [EA] by the χ² route, given Pinsker, D ≤ ln(1 + χ²) and χ² data processing [O, pending first-hand confirmation], and it is narrowed by hypotheses (a) to (d).
- Pressure test (§A.31): the r0 statement was favourable to a strong negative (capacity-independent), and re-examination found it invalid. The corrected statement is weaker, and every hypothesis it needs is stated.

## Findings routed

- **To #1216.**
  - The verdict.
  - The corrected case (i) bound.
  - The two-case reduction for NC-A.
  - F-NOISE-B with its noise model.
  - The open steps:
    - achievability of (A) under case (i);
    - R-TICK (II′);
    - η_c fault tolerance under reading (I);
    - A2 within the window;
    - the off-diagonal P-prior cell;
    - structure rule (c) for T_R.
- **To BRIDGE-2 (#1211)**, for its interface level I-2:
  - (A) at I-2 is REPRESENTED-ONLY.
  - (B) is not obtained; its first open step is stated above.
  - IQ-KIN is carried on every (B) route.
  - At I-2 the reachable claim is ONE-DIRECTION (A).
  - Explicit dependencies for its assumption-reduction analysis (owner, c.7287788745):
    - AW-APX2-2: instantaneous interventions;
    - AW-APX2-5: prepared hidden registers, against ledger (iv)'s wording.
- **Owner question, recorded only (c.7287788745).** Can prepared registers be explained by the mechanism that produces persistent records? No investigation is started.
- **Cross-thread note (owner, recorded only).** Physical information-protection mechanisms may jointly support persistent observers, reliable measurement and computation. Case (ii) of Q-ENT, immune storage, is the form such a mechanism takes in this unit's model.
- **No manuscript change is proposed here.** Any change would be a separate, propagated unit.

## Verification status and remediation (§A.46 item 4)

| Claim | Current evidence | Missing verification | Accountable Issue | What would close it |
|---|---|---|---|---|
| The verdict, ONE-DIRECTION (A) | Model-written; deciding links on `main` (Main:576, :608; δ-record F3; unit 2 Theorem 8); the result review confirmed the label | A delta check of r1 | #1216 | Delta-check acceptance |
| F-NOISE-B floor (stated noise model) | [EA]; confirmed by the result review | Which R-TICK reading is physical | #1216 | An owner decision on the timing model (owner, c.7287869351: (I) is an idealization unless justified) |
| Q-ENT case (i) bound, as corrected (R-CK4-3) | [EA] by the χ² route; [O]: Pinsker, D ≤ ln(1 + χ²), χ² data processing; not read first-hand | A delta check of R-CK4-2 to R-CK4-6; first-hand confirmation of the [O] items | #1216 | Delta-check acceptance; a bounded literature read |
| (A) robust at η₀ (immune storage) | [EA], writer only; not contested by the review | — | #1216 | Review acceptance |
| (b) statements | Accepted AOP-INTERFACE-2 r1, not on `main` | It must land | #914 | PR #1682 merges |
| Achievability of (A) in case (i); (II′); η_c fault tolerance; A2; off-diagonal P-prior; rule (c) | OPEN, with named steps | Successor work, not authorized | #1216 | A named-step derivation |

## Off-`main` references (§A.42 item 8)

| Reference | Used for | Class |
|---|---|---|
| #1216 c.7285202890; #914 c.7286622061, c.7287133974, c.7287408800, c.7287619844, c.7287788745, c.7287869351 | authorization; approval; directions; acceptance; guidance | provenance |
| AOP-INTERFACE-2 r1 `2b19aad1` (accepted) | reconciliation of (a), (b) and (c); CK-4 §1–§2 | support off `main` for the (b) and (c) annotations only; narrowed in the verdict text; closes when PR #1682 lands |
| AOP-INTERFACE-2 S2 `8135ad01` | the earlier provisional input | provenance; superseded by `2b19aad1` |
| BSM-2 `0ff05200` (accepted) | NC-A definition | provenance; restated in EVIDENCE §4 |
| RECFORM-2 `6796a9c3` (accepted) | consumed supply scores (CK-2b) | provenance; it decides no link of the verdict |
| BRIDGE-2 rev2.1 `65cda9e5` | categories, scale, import test | provenance; definitions adopted by reference |
| Plan and checkpoint commits `c89853f3`, `d544b5cc`, `90e5b50f`, `5894f488`, `f85312c3`, `ebd341e9` | the invariants "fixed before argument" and "each stage committed before the next"; r0 as superseded | support whose order is used. Landing condition: a merge commit that keeps these commits reachable from `main`; a squash or rebase landing would leave the order unsupported |

## What this report does not establish

- It does not derive any quantum structure. (A) is a representation result.
- It does not establish (B) under any extension.
- It adopts no candidate principle, posit or extension input.
- It does not claim that any R-TICK reading is the physical one. (I) is treated as an idealization unless independently justified.
- It does not claim that F-NOISE-B holds for noisy physical systems in general.
- It does not rule out active error correction or other protective mechanisms outside hypotheses (a) to (d) of R-CK4-5, including correction that draws on fresh low-entropy ancillas.
- Its negatives are relative to the four candidates, the three extensions and the stated readings. None is a general impossibility.
- Its results are not independently verified beyond the result review. The [EA] and [PD] items are the writer's, and the corrected case (i) bound awaits a delta check.
