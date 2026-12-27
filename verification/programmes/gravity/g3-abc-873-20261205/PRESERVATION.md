# G3-A/B/C records: preservation and verification status

This record states the standing of the records in this directory as they land on `main` (§A.46 items 4 and 8). It changes no record, verdict, label or criterion. Where a record's own status line predates its review or acceptance, this record states the current status, and the record's text is otherwise as accepted.

**Preservation decision.** Owner `amaybaum`, 2026-12-05T23:21Z, recorded at #914 comment 7447534528: "#1783 — Earlier G3 results | Preserve the accepted records first". **Accountable Issue:** #873. **Goal link (§A.47):** #873, G3-A and G3-B. Preserving these records puts on `main` the G3 results that later gravity work cites. It decides no G3 label.

**Rationale.** The records hold substantive, nonredundant results, several of them negative or conditional:
- the energy criteria and their owner revision;
- the A2 and A3 class results;
- the G3-B obstruction on C-Q2R;
- the Q2R structure and clock labels;
- the frozen C-EMG screen.

The gravity source investigation (#1788) cites them.

## Status of each record

Every review below is one independent non-author model review of a paper derivation. That is evidence of review, not independent mathematical verification. Nothing is kernel-checked or computed. No record establishes a claim (§A.46 item 1), adopts a premise, or changes a manuscript.

| Record | Standing | Review and acceptance (#1783) |
| --- | --- | --- |
| `PLAN.md` | Plan rev4; owner-accepted at `314b4e3c` with the A5 correction applied in rev4 | Review: comment 7441333564. Owner acceptance: comment 7441359325 |
| `STAGE0.md` | Accepted with nits at `02429650` | Comment 7441569026 |
| `A1-RESULT.md` | Accepted with nits at `130801ee` | Comment 7441731894 |
| `A2-i-iv-RESULT.md` | Accepted with nits; nits applied | Comment 7441792606 |
| `A2-ii-iii-RESULT.md` | Accepted with nits; nits applied. §1.4 and the A2(ii) label apply the owner decision at comment 7443138984 | Comment 7441883955 |
| `A2v-A3-RESULT.md` | Accepted with nits; nits applied | Comment 7441849244 |
| `CRITERIA-REV1.md` | Accepted with nits; nits applied. Applies the owner decision at #873 comment 7441887622 | Comment 7442022841 |
| `B1-B2-RESULT.md` | Accepted at `9b69631d`. §4–§6 apply the owner decision at comment 7443138984 | Comment 7442686792 |
| `Q2R-STRUCT-PLAN.md` | Review accepted. Frozen for paper-only execution at `ac9bf41e` | Review: comment 7443560197. Owner authorization: comment 7443673626 |
| `Q2R-STRUCT-RESULT.md` | Accepted by the owner at `f7f069d0`, with the two procedural deviations of its §10 recorded | Review: comment 7444138635. Owner acceptance: comment 7445531300 |
| `C-EMG-SCREEN-PREREG.md` | Review accepted. Frozen at `7a67098b`; not executed, and execution is not authorized | Review: comment 7443523410. Freeze: comment 7443673626 |

Nine status lines predate their reviews or freezes:
- `STAGE0.md` says "for one independent non-author review". It was accepted as the table states.
- `A1-RESULT.md`, `A2-i-iv-RESULT.md`, `A2-ii-iii-RESULT.md`, `A2v-A3-RESULT.md`, `CRITERIA-REV1.md` and `B1-B2-RESULT.md` say "WIP / UNVERIFIED" or "for re-review". Each was accepted as the table states.
- `Q2R-STRUCT-PLAN.md`'s status line says "Draft plan, for independent review". It is frozen as stated above.
- `C-EMG-SCREEN-PREREG.md`'s status line says "Draft, not frozen". It is frozen as stated above.

The two frozen files are not edited.

## Open gaps and remediation

The scientific questions these records leave open are G3-B, which stays open, and G3-C, which stays gated (#873). Further G3 work, including a run of the C-EMG screen, needs its own owner authorization (§A.45 rule 3). This record authorizes none.

The verification gap common to all eleven records is the evidence layer: each is a model-reviewed paper derivation. A second independent review, or a kernel check of a specific lemma, would raise it for that statement. Neither is authorized or planned. Until then a statement here is not used as an established premise (§A.46 item 7).

## Off-`main` references (§A.42 item 8)

Every commit these records cite is reachable from `main` or from this branch, with one exception. `95a02691` (the G3-HCOUNT `NOTE.md`) is on `research/g3-hcount-20261122` only. `STAGE0.md` cites it twice:
- once as the status of a planning lane. That is provenance;
- once for a class comparison that it states cannot be checked from `main`. The claim is narrowed there, and no claim uses that content as support.

Every repository path these records cite exists on `main` or in this directory.
