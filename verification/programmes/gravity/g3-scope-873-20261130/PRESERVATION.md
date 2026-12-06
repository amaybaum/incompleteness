# Preservation of the G3 coupling-target scoping result

**Accountable issue.** [#873][issue]. **Guiding pull request.** [#1663][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its evidence review, plan, response and report. The unit asks whether the gravitational coupling target can be formulated for the routes R-A to R-F from OI-native inputs, without importing an external input. GRAV-PHYS on `main` cites it as provenance.

**Goal link (§A.47).** #873 (High, provisional): which gravitational coupling routes are formulable without import, and what each route's earliest import is.

## Result and evidence layer

REPORT §6: "**Under E3-C: NOT-FORMULABLE-WITHOUT-IMPORT. Under E3-S: NOT-FORMULABLE-WITHOUT-IMPORT.** … **Headline: NOT-FORMULABLE-WITHOUT-IMPORT**, for the T_r and alternatives written for R-A to R-F at `c5f36e50`, conditional on E3-VOL and decision N as named conditions. Earliest imports: R-A 𝓘1, R-B 𝓘1, R-C 𝓘3, R-D 𝓘2, R-E 𝓘1, R-F 𝓘1."

"The verdict concerns formulation only. It does not establish that no OI-native coupling exists, that the 10^122 discrepancy is or is not a category error, or any value of ρ_vac, Λ_eff, w(z) or ν." In the owner's words (#873 c.7282169876): "It does not establish that an OI-native gravitational coupling is impossible."

Productivity test (REPORT §8): a gem by item (ii), limited to a correction of the plan's own §1 row for ε; no NEW finding. Assumption-watch marker: any route that fixes the energy reference through a native conserved energy needs a selection of its zero beyond conservation and additivity (the λN freedom).

**Procedural deviation, kept as stated.** Invariant I18 (source-text confirmations before first use) was not met in its original form; the confirmations and their first uses are in one commit, `6b2cdf02`. The owner approved the result review's direct source-text check as a substitute (#873 c.7282169876). I18 is not reported as passed in its original form.

Evidence layers: model-written; paper reading and hand-checkable algebra; literature [O] confirmed at the source-text level for Li04, F07 and PP14; independent non-author model review. No computation, Lean build or manuscript change. No premise is adopted.

## Exact contents and review history

| File | Commit | SHA-256 |
| --- | --- | --- |
| EVIDENCE.md | `b91abfca32e2b112a1ad09b921ab6dab6a83b97e` | `b2621e5441f28560eb27b020014cfa8f3c1f547eaf295b5fc8e46c79c058799a` |
| PLAN.md | `b91abfca32e2b112a1ad09b921ab6dab6a83b97e` | `c12eb8fc9f2f1e859a8d49721c10030bd34153aa55168184546dd9f3a887cd45` |
| RESPONSE.md | `b91abfca32e2b112a1ad09b921ab6dab6a83b97e` | `76e2accfae96eb4771b20f754dbcc89854ff8a1996a8e4eed7fcc60821ede1fa` |
| REPORT.md | `31c181ff9b0bed1d4870ea2723a801b714866a34` | `112a370176bb1ff06c78fd0114c7f8b7c402964446540a0313983e7ba738a07b` |

- Plan reviews, recorded at [#1663 c.7281182338][planrev]: rev0 `4b7851da` REVISE; rev1 `3194788d` ACCEPT-WITH-NITS; rev2 `e4cf094d` applies the nits; rev3 `d4b4403d` (re-pin to `main` `c5f36e50`) REVISE; rev4 `b91abfca` ACCEPT.
- Report stage 1 `6b2cdf02` and stage 2 `12ed4652`; the independent result review; revision `023ac716`; `31c181ff` applies the two nits of the report acceptance, headline unchanged.

The result-review verdicts are recorded in the commit messages and attested by the owner's quoted words ("the independent reviewer's direct source-text check", #873 c.7282169876); their texts are not on GitHub (checked: PR #1663 comments, reviews and review comments; #873; #914; #1169). A normal merge commit makes all nine commits and their order reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Route classifications and earliest imports | Paper reading and algebra with independent model review; independent verification beyond model review is outstanding for established-claim use. | [#873][issue] | A retained independent non-model check. |
| R-B's native conserved energy and the covariant form of its λN freedom; F2′ | Outside scope; R-B UNDECIDED. | [#873][issue] | Separately authorized work (ENERGY-INV and GRAV-PHYS carry related lanes). |
| E3's reading | Named condition; decision N. | #1245 | An owner decision on Q-E3. |
| REPORT §9 findings (PLAN §1 ε row; GR:342) | Recorded, not corrected. | [#873][issue] | Separate owner decisions. |
| Result-review texts | Held off the repository. | [#873][issue] | Retrieval into a review record, or an owner decision that the owner record suffices. |

## Dependency trace (§A.42 item 8)

The pin is `main` at `c5f36e50`; `main` at `111e5128` merges with the branch without conflict and the merge adds only this directory. REPORT §9 and PLAN carry the record's own traces; each row is confirmed here.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| GR, Main and SM lines at `c5f36e50`; G3-CF, G3-HOM and G3-W1 under `verification/programmes/gravity/drafts/`; the A1 retirement records | Route statements; E8–E10; R-E's ledger | Support on `main`. |
| G3 unit records on PR #1275 (`e81e4fb2`, `1ad01923`, `8d661a64`); QB5(a) at `8dd0de90`; G3-OFFDS `9b84dbe9` (PR #1545) | Planning status; overlap guards; route choice | Provenance; no plan or report statement rests on them (PLAN trace). |
| E3-VOL memo `572f5f79` / `39a392df` (PR #1661); OI-AOP-1 `354be70e` (PR #1665) | Decision N's record; concurrency | Provenance. |
| Owner records #873 c.7280724333, c.7282169876; #914 c.7280723092; #1245 c.7276768866 | Authority; acceptance; decision N | Provenance of authority. |
| Li04, F07, PP14 and EVIDENCE §5 literature | Controls; steelman | External, not adopted. |

No claim rests on support off `main` once this merge lands.

## Owner decisions

Owner `amaybaum`, recorded at #873 c.7282169876 (2026-11-30T14:56:23Z); quoted in part:

> Accept the result at `31c181ff`: NOT-FORMULABLE-WITHOUT-IMPORT for the investigated routes under both E3 readings.

> I18: Accept the independent reviewer's direct source-text check as substitute scientific assurance. Record the original sequencing requirement as unmet and the substitution as an explicitly approved procedural deviation.

Preparation, owner `amaybaum`, recorded at #914 c.7428315943 (2026-12-05T00:30:07Z): "Batches B and C: proceed with preservation and correction preparation." and "Retain separate approval requirements for merges, closures and manuscript changes."

[issue]: https://github.com/amaybaum/incompleteness/issues/873
[pr]: https://github.com/amaybaum/incompleteness/pull/1663
[planrev]: https://github.com/amaybaum/incompleteness/pull/1663#issuecomment-7281182338
