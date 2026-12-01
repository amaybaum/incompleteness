# Preservation of the O-ACC/O-REC diagnostics

**Accountable issue.** [#914][issue]. **Basis.** AGENTS.md §A.46 item 8. The owner selected the ten diagnostic files at their current paths and the reviewed compact reproduction route for D1. [Owner decision][owner]

**Goal link (§A.47).** Preserve the tested record-formation failure and the reasoning that separates disruption from a quiescent rewrite. This gives the physical observer-interface investigation a fixed negative result to explain and controls for future candidate sources.

## Scope and retained evidence

D1 and D2 diagnose disruption of the trial register over the two original ready placements. D3 tested the specified anti-phase register under provisional H-RDY-AP. Five listed placements were ready. The four null placements gave NO-WRITE. The sole informative ready placement showed disruption and spill with no persistent record in the specified readout. D3 is NEGATIVE-SCOPED for that design. The broader diagnostic is INCONCLUSIVE. The G1 class question and G2 remain open, as do native readiness and later read access. The landed AM1 verdict has its own declared scope. [D1/D2 report][d12] · [D3 report][d3] · [D3 review][d3-review] · [AM1 on main][am1]

D1/D2 received an independent non-author review that regenerated the expected D1 output. The D3 review checked the retained code, inputs, outputs and decision rule. The D3 output and verdict are carried with their evidence and checked digests. The publication retains the pre-D1 design. The detailed D1/D2 acceptance and D3 prediction were first published with the D3 outputs, so the reported pre-run order remains author-attested. The digest identifies the prediction text. It supplies no independent time witness. [D1/D2 review][d12-review] · [D3 review][d3-review]

The retention choice keeps the D1 Python runner, deterministic command, exact input pins, compact expected results and the expected replay fingerprint. The reproduced D1 JSON is approximately 2 MB. The earlier independent replay and the expected digest are recorded in the evidence as reproducibility data. The retained file set reflects the owner's selection of this route. [D1 reproduction][replay] · [Owner decision][owner]

## Files and dependency trace under §A.42 item 8

| Carried evidence | Files |
| --- | --- |
| Diagnostic design and acceptance | `QM-ACCREC-DIAG-PLAN.md`, `QM-ACCREC-DIAG-REVIEW.md` |
| D1 and D2 | `accrec_diag_d1.py`, `QM-ACCREC-DIAG-RESULT.md`, `QM-ACCREC-DIAG-RESULT-REVIEW.md` |
| D3 | `accrec_diag_d3.py`, `accrec_diag_d3_raw.json`, `accrec_diag_d3_verdict.json`, `QM-ACCREC-D3-RESULT.md`, `QM-ACCREC-D3-REVIEW.md` |

| Reference | Claim it supports or documents | Disposition |
| --- | --- | --- |
| Original proof-unit data and code at `cdc695d6`, referenced in the diagnostic plan and D1/D2 and D3 | Frozen base inputs, AM1 controls and output, dynamic rule, background, register and observer conventions | Support on `main` through the normal #1697 landing at `2bfc567198786d1b881d2963946e176d51e5a86f`. The current tree retains the equivalent source scripts and AM1 output and the narrowed AM1 report. |
| UNIV-1 and UNIV-2 cited in the plan and D1/D2 | Pin cost, propagation and restraint of S-PAR and the conditional diagnostics | Support on `main` at the cited versions. D1/D2 supplies its local arguments for S-PAR and the classified mechanism. |
| Diagnostic rev 0 at `b55fe292` | Original design ordering and the pre-D1 D3-AP description | The prior plan's provenance and ancestry are retained. The exact executed rev 1 and its accepted limits are support carried in this branch. |
| D1/D2 reviewed plan, runner, report and review through `80f5d3c0` and the prediction-bearing report in `b54a3198` | D1 deterministic check, D2 label and class gaps, D3 design, prediction text and its condition | Claim support carried in the ten files and their complete original commit ancestry. The expected D1 JSON regenerates from these and the already-landed AM1 code. The reported ordering of prediction, D1/D2 review and D3 execution is author-attested. |
| D3 runner, raw output, sidecar and report and independent review through `6b2d7a5b` | Control outcomes, scoped verdict and the accepted report corrections | The actual evidence files and both original and corrected versions of the report are retained by the proposed ancestry-preserving merge. |
| #914 and owner comments 7309075191, 7309633700, 7310007950, 7310538625, 7310849591, 7311649715 and 7315988827 | Programme accountability, original plan and AM1 approvals, diagnostic and D3 approvals, and the compact preservation choice | Procedural provenance. The exact scopes and operative data are in the plans, results and review records from the named checkpoints. |
| #1696, #1697, #1032, earlier CI and the handover | Guiding threads, prior landing, routing of open source questions, and repository checks | Coordination and check provenance. The argument and the retained evidence reside in the named Git tree. |

## Evidence status and landing

The preservation basis is a unique scoped diagnostic and its reproducible evidence. The review status is the status of the exact source versions. D3's independent review checked the retained artifacts without replaying the dynamics. A separately approved reproduction and independently retained timing evidence would be needed for any stronger verification claims about dynamics replay or pre-run order. A native source for the joint preparations and a later readout would still be needed for a positive physical record claim under #914/#1032.

The draft reconciliation at `6d608221c24cd51b1f4b65e75b0ad5c1fae77320` carries both the previous head `6b2d7a5bd7fef088c12ce52df0b1d0d6fcbc0b0c` and `main` at `0503c587dce4b9e305e706bc292184d929751ea6`. It preserves all ten diagnostic blobs and the prior narrowed AM1 source on `main`. This note supplies the preservation rationale and dependency dispositions. Exact-head ordinary CI and a separate recorded owner merge decision govern landing. [Reconciliation][reconcile] · [Earlier-base CI][ci]

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[owner]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7315988827
[d12]: https://github.com/amaybaum/incompleteness/blob/6b2d7a5bd7fef088c12ce52df0b1d0d6fcbc0b0c/verification/programmes/oi-qm/reconstruction/accrec-914-20261201/QM-ACCREC-DIAG-RESULT.md#L9-L36
[d12-review]: https://github.com/amaybaum/incompleteness/blob/6b2d7a5bd7fef088c12ce52df0b1d0d6fcbc0b0c/verification/programmes/oi-qm/reconstruction/accrec-914-20261201/QM-ACCREC-DIAG-RESULT-REVIEW.md#L1
[d3]: https://github.com/amaybaum/incompleteness/blob/6b2d7a5bd7fef088c12ce52df0b1d0d6fcbc0b0c/verification/programmes/oi-qm/reconstruction/accrec-914-20261201/QM-ACCREC-D3-RESULT.md#L14-L65
[d3-review]: https://github.com/amaybaum/incompleteness/blob/6b2d7a5bd7fef088c12ce52df0b1d0d6fcbc0b0c/verification/programmes/oi-qm/reconstruction/accrec-914-20261201/QM-ACCREC-D3-REVIEW.md#L1
[replay]: https://github.com/amaybaum/incompleteness/blob/6b2d7a5bd7fef088c12ce52df0b1d0d6fcbc0b0c/verification/programmes/oi-qm/reconstruction/accrec-914-20261201/QM-ACCREC-DIAG-RESULT.md#L174-L179
[am1]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/verification/programmes/oi-qm/reconstruction/accrec-914-20261201/QM-ACCREC-AM1-RESULT.md#L1
[reconcile]: https://github.com/amaybaum/incompleteness/commit/6d608221c24cd51b1f4b65e75b0ad5c1fae77320
[ci]: https://github.com/amaybaum/incompleteness/actions/runs/46660006537
