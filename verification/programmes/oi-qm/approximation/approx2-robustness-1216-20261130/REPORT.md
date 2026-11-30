# OI-QM-APPROX-2 under #1216: physically justified robustness of finite-precision quantum equivalence (report)

**Standing: WIP / UNVERIFIED.** This is a model-written paper execution report, awaiting the independent non-author result review (PLAN §9). Nothing is adopted. No computation, enumeration or Lean was run. No manuscript, census or registry is changed.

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
  | CK-4 | this landing | `CK-4-VERDICT.md` |

- **Owner directions received during execution.**
  - #914 c.7287133974: a provisional S2 input. It added no question.
  - #914 c.7287408800: the corrected sharpness criterion.
  - #914 c.7287619844: AOP-INTERFACE-2 accepted at `2b19aad1`, with its findings passed to this unit.
- **Writer.** Claude, as designated with the approval.
- **Classification line.** Consistency; correctness bands unchanged (§A.23).

## Verdict

**ONE-DIRECTION (A)** (PLAN §6, rule 6; CK-4).

- **(A), coverage.** For the full δ-net of instruments (an I-2 target), coverage holds at every accuracy and is stable. It is capacity-uniform under perturbations of the dynamics, the instruments and the prior. It is a representation result that rests on supplied quantum data. No candidate principle is load-bearing for it.
- **(B), soundness.**
  - Under stated access it is excluded: INTERFACE-DRIFT, and the coverage negative.
  - Under extensions (b) and (c) it is not obtained. Its first open step is supply of the extension inputs (the control premise, ABSENT-AT-BOUND; C-a(sharp), undetermined; or cell I-9). After that come structure rule (c) for T_R, IQ-KIN, and H-obs or H-perm.
- **Printed beside the label:**
  - Robustness of (A) at fixed noise holds exactly when noise-immune storage exists. Without it, under contracting noise on every site, (A) is horizon-bounded independently of capacity. That bound is conditional on unconfirmed [O] items.
  - The (B) floor under the embedded tick reading is U_δ ≥ 2(1 − ν_max) for all R.
  - The mechanical consequences of CK-2b apply.

Full text: `CK-4-VERDICT.md` §3.

## Results by stage

| Stage | Result | Support |
|---|---|---|
| CK-2a | Eight controls green. The plan-time stability readings are re-derived: TV ≤ K·η for P-dyn and P-ins and ≤ η for P-prior, with C = 1. The P-noise union bound is K·s·η₁. The plan-time negative under (a) is reproduced (threshold 1/368). | [EA], [P-rec] |
| CK-2b | Q0 finds no physical derivation of any condition. New row C8: the δ-forms, T_R and M_C run on complex matrix kinematics taken as given (IQ-KIN). G5 is refined to robustness against effective noise. Every candidate scores physical ABSENT-AT-BOUND overall, is Layer-0, is capped at ROBUST-PROVISIONAL, and is not IQ. | readings of located sources |
| CK-2c | Readings R-BOUND, R-TICK and R-FRESH. HR-DIST: only the η_c term matters (readouts are exact). HR-NOISE: V_0 is exact. Under (II) there is a floor, U_δ ≥ 2(1 − ν_max), and M_C ≥ (1 − ν_max)/92. Under (I) the result is trivial and not credited. (A) is robust at η₀ given immune hidden storage. HR-ACCUM and HR-REC are eliminable for (A). The ball bound is K·\|B\|·η₁. Markers AW-APX2-1 to AW-APX2-5. | [EA], [PD], [P-rec] |
| CK-3 | Q-CEIL: INTERFACE-DRIFT under (a). Law-level visibility of the ceiling needs memoryless composition, with witness (√2 − 1)/2. Q-ENT: (i) information decays as η_KL^K whatever the capacity or the supply, giving the horizon bound K*(ε); (ii) immune storage needs no growing supply; (iii) OPEN. Q-JOINT: the irredundant supplying set is empty. | [EA] given [O]; [PD] |
| CK-4 | Extension (a) reconciled with no change. R-CK4-1 corrects CK-3's (b) reading: arbitrary-precision coverage on the effect side needs FP-4-cl, hence the control premise and C-a(sharp), while ceiling visibility needs only an off-basis effect. Verdict ONE-DIRECTION (A). | [PD] |

## Productivity test (§A.31)

The test: a result counts as a gem only if it is stronger than the obvious restatement and either constrains a claim or exposes a hidden assumption.

| Finding | Class | Why it passes or fails the test |
|---|---|---|
| F-NOISE-B: under the embedded tick reading, any fixed per-tick noise on the carrier gives U_δ ≥ 2(1 − ν_max) at every level, so M_C ≥ (1 − ν_max)/92 | **NEW** | It constrains the (B) route. Coverage of *ideal* QM at arbitrary precision is incompatible with fixed per-step noise once every operation takes substratum time. The constraint applies equally to exact QM given the same noise, so it is not evidence against quantumness. |
| Q-ENT dichotomy: robustness at fixed noise is decided by noise-immune storage, not by a low-entropy supply; without it, decay is capacity-independent | **NEW**, conditional on [O] | It constrains the record-formation threads. A low-entropy start, such as RECFORM-2's H-PH, does not by itself give records robust to per-site noise. Assumption-watch for RECFORM-2 and the H-PH programme. |
| AW-APX2-2: the δ-record's T_dyn treats interventions as instantaneous between ticks, and (B)'s robustness at fixed noise holds only under that idealization | **NEW** (hidden assumption) | It exposes an assumption of the δ-record's dynamical reading that the record does not state. |
| AW-APX2-5: the gluing realization's hidden registers start prepared (a low-entropy start), not under the uniform prior of ledger (iv) | **NEW** (hidden assumption) | Main:576 states the registers. Their departure from (iv) is not stated anywhere on `main`. |
| C8 / IQ-KIN on every (B) route | ELABORATING | It applies BRIDGE-2's C-2 X1 to the δ-form route. |
| Q-CEIL precision: law-level visibility needs memoryless composition | ELABORATING | It sharpens δ-record F3 and Main:568. |
| R-CK4-1: effect-side arbitrary precision is FP-4-cl, needing C-a(sharp), not W-CONE | CONFIRMING | It follows from AOP-INTERFACE-2 DV-14. |

**Verdict: gem.** The verdict rests on F-NOISE-B and on the Q-ENT dichotomy, each [EA] under its stated readings, with the dichotomy also conditional on [O]. Pressure test (§A.31): both are unfavourable to a framework claim of physical robustness of (B). Neither rests on a favourable reading. Both depend on readings R-TICK (II) and R-FRESH, which are disclosed, fixed before their nodes, and not chosen for outcome.

## Findings routed

- **To #1216.**
  - The verdict.
  - F-NOISE-B.
  - The Q-ENT dichotomy.
  - The open steps: case (iii); η_c fault tolerance under reading (I); A2 within the window; the off-diagonal P-prior cell; structure rule (c) for T_R.
- **To BRIDGE-2 (#1211)**, for its interface level I-2:
  - (A) at I-2 is REPRESENTED-ONLY.
  - (B) is not obtained; its first open step is stated above.
  - IQ-KIN is carried on every (B) route.
  - At level I-2 the reachable claim is ONE-DIRECTION (A).
- **Assumption-watch, for cross-propagation.**
  - AW-APX2-2 bears on every use of the δ-record's T_dyn.
  - AW-APX2-5 bears on uses of Main:576 that invoke ledger (iv).
  - The Q-ENT dichotomy bears on RECFORM-2's H-PH and on HR-REC-type claims.
- **No manuscript change is proposed here.** Any change would be a separate, propagated unit.

## Verification status and remediation (§A.46 item 4)

| Claim | Current evidence | Missing verification | Accountable Issue | What would close it |
|---|---|---|---|---|
| The verdict, ONE-DIRECTION (A) | Model-written; deciding links on `main` (Main:576, :608; δ-record F3; unit 2 Theorem 8) | Independent result review | #1216 | Review acceptance |
| F-NOISE-B floor | [EA], writer only | Review, and a check of reading (II) | #1216 | Review; an owner decision on which R-TICK reading is physical |
| Q-ENT case (i) bound | [EA] given [O]: SDPI, tensorization, η_KL ≤ η_TV, Pinsker; not read first-hand | First-hand confirmation of the [O] items | #1216 | The review confirms them, or a bounded literature read |
| (A) robust at η₀ (immune storage) | [EA], writer only | Review | #1216 | Review |
| (b) statements | Accepted AOP-INTERFACE-2 r1, not on `main` | It must land | #914 | PR #1682 merges |
| Case (iii); η_c fault tolerance; A2; off-diagonal P-prior; rule (c) | OPEN, with named steps | Successor work, not authorized | #1216 | A named-step derivation |

## Off-`main` references (§A.42 item 8)

| Reference | Used for | Class |
|---|---|---|
| #1216 c.7285202890; #914 c.7286622061, c.7287133974, c.7287408800, c.7287619844 | authorization; approval; directions; acceptance | provenance |
| AOP-INTERFACE-2 r1 `2b19aad1` (accepted) | reconciliation of (a), (b) and (c); CK-4 §1–§2 | support off `main` for the (b) and (c) annotations only; narrowed in the verdict text; closes when PR #1682 lands |
| AOP-INTERFACE-2 S2 `8135ad01` | the earlier provisional input | provenance; superseded by `2b19aad1` |
| BSM-2 `0ff05200` (accepted) | NC-A definition | provenance; restated in EVIDENCE §4 |
| RECFORM-2 `6796a9c3` (accepted) | consumed supply scores (CK-2b) | provenance; it decides no link of the verdict |
| BRIDGE-2 rev2.1 `65cda9e5` | categories, scale, import test | provenance; definitions adopted by reference |
| Plan and checkpoint commits `c89853f3`, `d544b5cc`, `90e5b50f`, `5894f488`, `f85312c3` | the invariants "fixed before argument" and "each stage committed before the next" | support whose order is used. Landing condition: a merge commit that keeps these commits reachable from `main`; a squash or rebase landing would leave the order unsupported |

## What this report does not establish

- It does not derive any quantum structure. (A) is a representation result.
- It does not establish (B) under any extension.
- It adopts no candidate principle, posit or extension input.
- It does not claim that any R-TICK reading is the physical one.
- Its negatives are relative to the four candidates, the three extensions and the stated readings. None is a general impossibility.
- Its results are not independently verified. The [EA] and [PD] items are the writer's, and the Q-ENT case (i) bound depends on unconfirmed [O] items.
