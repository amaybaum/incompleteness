# Preservation of the POSIT-MIN assumption audit

**Accountable issue.** [#1480][issue]. **Basis.** AGENTS.md §A.46 item 8 and the owner's selection of the complete five-file audit and review chain. [Owner decision][owner]

**Goal link (§A.47).** Preserve which proof steps need the clauses examined in A2, A3, A4 and A6, together with the evidence and open follow-up for each classification.

## Scope and review

The audit classifies the role of each examined clause in its identified consumers. A clause can be a model choice or a model-class restriction at a specific step even when a completed proof needs it there. The record distinguishes those roles from foundational physical necessity and from conclusions derivable in the given setting. It retains findings F1–F7 with their routes. A4.3 is an input to the separate PM-D4 question under the recorded choice. Assumption changes, reuse as a new physical premise, and optional Lean checks remain separately decided. [Audit and result][result]

The plan review and result review are retained in full. The result's ACCEPT WITH NITS and applied dispositions preserve the classifications as reviewed. The evidence is a paper dependency audit with independent model review and the landed proof bodies it cites. Formalization of the selected optional lemmas and independent validation of any new claim of foundational necessity are distinct remediation steps under #1480. Neither is performed by preservation. [Result review][review] · [Handover][handover]

## Exact evidence and trace under §A.42 item 8

The candidate retains `PM-AUDIT.md`, `PM-PLAN.md`, `PM-REVIEW.md`, `PM-RESULT.md` and `PM-RESULT-REVIEW.md`. The original plan, audit and review checkpoints are carried by ancestry as well as by their current five files.

| Reference | Claim it supports or documents | Disposition |
| --- | --- | --- |
| The exact executed plan and audit at `4a3d470a` on #1700 | Method, classification tests, selected sources, boundaries and control set | Required support carried by both files and the commit ancestry. The PR number locates the work. |
| The result and result review through `c2d7e716bc4916318354952c71ba6610ae46ec07` | Explicit consumers, classifications, routing, nits and their dispositions | Both records and reviewed ancestry are carried. |
| The original corpus at `29e3f44b`, the execution corpus at `2bfc5671` and earlier #1451 audit at `5e007555` | Statements, arguments and prior reconstruction audit used as comparison | Support in `main` ancestry at the named versions. PM-RESULT records the re-pin and the status of the differences. |
| Substratum, SM, Main and the landed `BackgroundIndependence.lean`, `A6Instantiation.lean` and `HexLatticeGas.lean` | The roles of the examined premises and the concrete A6 cases | Technical support on `main`; the result gives each relevant consumer at its audited pin. |
| #1695 at `cf919bed`, #1694, the #914 dependency index, #1049 and #1010 | Related A6 distinctions, location of consuming proof steps and division of research ownership | Coordination and discovery provenance. The classification uses the audited proof bodies and landed A6 sources. It can be preserved before #1695. |
| #1480, the #1169 A1 record, #1049 A5 disposition and #1693 | Owner scope, baseline source versions and earlier planning state | Decision and source provenance. The manuscript and retained proof records at the named pins supply the actual scientific wording. |
| #1454, #1155, #1065, #1028 and #1029 | Paused dependent question, recorded scope limits and routing of F1–F7 | Coordination provenance. The audit issues actual findings only for its named proof consumers. |
| #1697, #1700, earlier CI and the handover | Execution source history, guiding draft, review history and repository verification | Provenance of custody and checks. The result depends on the pinned corpus bytes and the five retained records. |

## Landing preparation

Reconciliation `6c406081f74b7ddc8970b3287e8c1a915cc54302` keeps the reviewed head and `main` at `0503c587dce4b9e305e706bc292184d929751ea6` as its two parents. The five files retain their reviewed bytes. This record supplies the preservation basis. Ordinary CI on the exact landing head and the separate owner merge decision still govern landing. [Reconciliation][merge] · [Prior CI][ci]

[issue]: https://github.com/amaybaum/incompleteness/issues/1480
[owner]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7315988827
[result]: https://github.com/amaybaum/incompleteness/blob/c2d7e716bc4916318354952c71ba6610ae46ec07/verification/audits/foundations/posit-min-1480-20261201/PM-RESULT.md#L358-L391
[review]: https://github.com/amaybaum/incompleteness/blob/c2d7e716bc4916318354952c71ba6610ae46ec07/verification/audits/foundations/posit-min-1480-20261201/PM-RESULT-REVIEW.md#L1
[handover]: https://github.com/amaybaum/incompleteness/pull/1700#issuecomment-7312686500
[merge]: https://github.com/amaybaum/incompleteness/commit/6c406081f74b7ddc8970b3287e8c1a915cc54302
[ci]: https://github.com/amaybaum/incompleteness/actions/runs/46651980508
