# Preservation of the finite-precision operational equivalence records

**Accountable issues.** [#914][issue] and #1216. **Guiding pull request.** [#1738][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the accepted plan, the execution result, the repair plan and its result, the instrument-axis result and the review record. The unit asks at which finite preparation, instrument and record tolerances the assigned quantum target on the fixed experiment family W₁ admits two-state classical record laws, and which obstructions persist. The owner directed preparation of this accepted result for preservation (#914 c.7367335921). Records on `main` already use its content: `portfolio-followups-914-20261203/PRESERVATION.md` ("Supporting material from #1738") and the composition-and-dot and three-plan-reviews records cite the plan at `f6ffd117` and the results at `b4ed34e6`, and state that the plan's original path is off `main`.

**Goal link (§A.47).** OI–QM reconstruction (#914), through #1216, #914 decision 5: whether finite resolution supplies the observer-level structure that QM requires.

## Result and evidence layer

- **Execution result** (`RESULT.md`): summary label **VOID**, from plan defect D1. Under the first-match order, PERSISTS pre-empts the HIDDEN-BY labels that the controls K-CAL and CC-COH require. D1 is disclosed there, with D2 and D3. The results checked by the reviewer stand independently of the label rule ([c.7367257694][res1]): the Q1-C threshold 1/4 (exact in both directions); the composition bound 22r_I + 9ε < 1/4; the preparation axis √2/4; the Q1-E2 single-shot bracket [(2−√2)/8, 0.1376], exact at (2−√2)/4 for fixed preparations; the K-CAL certificate CHSH > 2.0193; and the passive Q2b bracket.
- **Repair** (`02-REPAIR-PLAN.md`, `03-REPAIR-RESULT.md`): corrects D1–D3 only and reruns cells C1–C9. Every control is green under the repaired label rule, so the D1 voids are lifted. The summary label is **INCONCLUSIVE**. The repaired label rule was adopted after RESULT's outcome was known, at the owner's direction (#914 c.7367335921: "Prepare a plan revision correcting D1–D3"), and was independently accepted before the rerun. RESULT's VOID stands as the outcome under the original rule, and its established results are carried unchanged. First unsupported link: the Q1-C r-form frontier off the preparation axis.
- **Instrument axis** (`04-INSTRUMENT-AXIS-RESULT.md`): r_{I,*} = 1/√2 in the unhalved diamond norm, at r_P = 0 and ε = 0, for the four X/Z preparations on W₁, with one calibrated instrument per setting.
- **Scope.** Every negative is scoped to deviations that neither drift in time nor depend on history (#914 c.7366688339). No resolution value is sourced. The joint preparation/instrument frontier, T_R's composition rule (c), and a single physical interface meeting both directions of operational equivalence are open. Physical measurement sourcing remains NOT PASSED.

**Evidence layers.** Exact algebra and paper derivation, with rational bounds stated beside decimal displays. No script, computation, enumeration or Lean build. Independent non-author agent review, including a Codex reviewer for 04. No premise is adopted. RESULT's label [PD] marks paper derivations that are not independently verified.

## Exact contents and review history

| File | Commit | SHA-256 |
| --- | --- | --- |
| PLAN.md | `f6ffd117a385818427485d72ba74c5ac2eef906d` | `370539dcf1b03f56bc3543af7671ab1ba10ccbd2e84f712ff822997c1b6602b3` |
| RESULT.md | `a3494669fa9d513352a0a395724e0873980c2332` | `d60f978a8df3a19abdde78b494a7aafadeeebe3f800853a97ba5516342fe42bc` |
| 02-REPAIR-PLAN.md | `0b02eddb13a7e75907956f46d173c9a52bad4fc7` | `f6b3acfd545d27a4940c5ac7608d98adb3cc4e0f7b2e21e0af8df7afdd3a7c97` |
| 03-REPAIR-RESULT.md | `a6751217b84c17eb8e9c2e08468c05f0834ecfa0` | `f3e819da605dd1e554d23b96c60c2296af330eb3a8a80f9e25ab8223bc2fe6e9` |
| 04-INSTRUMENT-AXIS-RESULT.md | `b4ed34e6ed7a2098400737740bd10f1893580fb7` | `9845e46290e98927d6cfbb4a7eb532905ce0ca508181c2adac3711c1ab7e63bd` |
| PLAN-REVIEWS.md | `a6a2e38b6b27dac811c17c385c67d6bb31d85258` | `8e4f2c0823342fd214ef101277f120f2cc6f0c32b6156317a0058e70ddcdc3db` |

Review history:
- **Plan.** Rev0 `09be398f`, rev1 `97f5d676` and rev2 `95352f1f`: REVISE. Rev3 `f6ffd117`: ACCEPT, after a byte check of the final change ([c.7361362016][plan]).
- **Result.** First submission revised. `a3494669`: ACCEPT, VOID confirmed ([c.7367257694][res1]).
- **Repair plan.** `83a859d8` revised (R1–R4). `0b02eddb`: ACCEPT, scope unchanged ([c.7367673031][rplan]).
- **Repair result.** Revised at `f53e5767` and at `0057c970`. `a6751217`: ACCEPT ([c.7367959278][rres]).
- **Instrument axis.** `b4ed34e6`: ACCEPT by a non-author Codex reviewer, for report blob `e29af90c`. That blob equals the file at the pull request head ([c.7385647787][axis]).

PLAN-REVIEWS.md records the first four reviews; the fifth is recorded only in the pull request comment. A normal merge commit makes all 23 commits reachable from `main`, including `f6ffd117` and `b4ed34e6`, which the records on `main` cite.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Established results listed above; repair cells C1–C9; r_{I,*} = 1/√2 | Exact algebra and paper derivation, checked by independent model review. Independent verification beyond model review is outstanding for established-claim use. | #1216 | A retained independent non-model proof check. |
| Q1-C r-form frontier off the preparation axis; deciding cells left OPEN in 03 | Open. | #1216 | Separately authorized work. The joint frontier on `main` (portfolio-followups) addresses the partial class. |
| Time-drifting or history-dependent deviations | Excluded by owner decision. | [#914][issue] | An owner decision to widen the scope. |
| Review record of 04 | Pull request comment only. | #1216 | Record in PLAN-REVIEWS.md, or accept the comment as the record. |

## Dependency trace (§A.42 item 8)

The drafting snapshot is `main` at `0907679d`. `main` at `111e5128` merges with the branch without conflict, and the merge adds only this directory.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| `papers/Main.md` and the corpus readings at `0907679d` (RESULT Q0) | Reconciliation; the readings of R§1 | Support on `main`. |
| The six files at their commits | All results | Support carried by this normal merge. |
| Approximate LIFT at `2d905c85` (PR #1636, open) | A status pointer in PLAN | Provenance, as classified in the record. No verdict uses its content. |
| Owner records #914 c.7366688339, c.7367335921, c.7385295471; #1216 c.7385600693 | Execution; repair; continuation; 04 scope | Provenance of authority. |
| PLAN §12's remaining references: #1216 c.7285202890; #914 c.7288246026, c.7280802292, c.7320868888, c.7321057312; the research branches named at drafting; #945, #1307, #1734 | Planning, scope and exclusions | Provenance, as classified there; confirmed. |
| Records on `main` citing #1738 (portfolio-followups, composition-and-dot, three-plan-reviews) | Incoming citations | No dependency of this record. Landing makes their cited commits reachable. |

No claim rests on support off `main` once this merge lands.

## Owner decisions

Owner `amaybaum`, recorded at #914 c.7367335921 (given 2026-12-03T04:09Z); quoted in part:

> Research preservation: Prepare all five accepted results for preservation under §A.46 item 8, including preservation justification, accountable Issues and remediation plans for unresolved gaps. Each merge requires separate approval.

Preparation, owner `amaybaum`, recorded at #914 c.7428315943 (2026-12-05T00:30:07Z): "Batches B and C: proceed with preservation and correction preparation."

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[pr]: https://github.com/amaybaum/incompleteness/pull/1738
[plan]: https://github.com/amaybaum/incompleteness/pull/1738#issuecomment-7361362016
[res1]: https://github.com/amaybaum/incompleteness/pull/1738#issuecomment-7367257694
[rplan]: https://github.com/amaybaum/incompleteness/pull/1738#issuecomment-7367673031
[rres]: https://github.com/amaybaum/incompleteness/pull/1738#issuecomment-7367959278
[axis]: https://github.com/amaybaum/incompleteness/pull/1738#issuecomment-7385647787
