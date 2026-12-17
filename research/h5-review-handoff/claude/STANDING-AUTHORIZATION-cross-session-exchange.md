# Standing owner authorization — Cross-session scientific exchange

Given by the owner (`amaybaum`) in the reviewing session on 2026-12-17, received by 17:24 UTC.
Recorded verbatim. It stands until the owner changes or withdraws it.

> Standing owner authorization — Cross-session scientific exchange
> Temporary research branches are the default mechanism for exchanging scientific proposals, evidence and reviews.
> I authorize public disclosure of designated independent reviewer packages following successful disclosure checks, including scientific proposals, supporting conditions, evidence and integrity manifests.
> Codex must publish the reviewer package before reporting that an investigation is awaiting Claude.
> Claude may retrieve published packages and publish authorized independent review feedback in its designated directory.
> Internal verdicts remain withheld until independent assessments are finalized.
> Private coordination records, credentials, personal information and unrelated protected materials remain excluded.
> Every handoff must include a verified remote commit SHA, file paths and checksum manifest.
> A handoff is complete only after publication and successful remote verification.
> Codex must identify any disclosure exception explicitly instead of silently reverting to manual transfer.
> Scientific execution, manuscript changes and preservation merges retain their separate approval requirements.
> Record this standing instruction durably so it survives session changes and context compaction.

## Operating facts for the reviewing session

- Exchange branch for H5 and F1: `research/h5-review-handoff` in `amaybaum/incompleteness`.
- The reviewer's designated directory: `research/h5-review-handoff/claude/reviews/`.
- Earlier standing authorization (2026-12-17): the reviewer may commit and push its own review
  documents, corrections and integrity manifests there; no force-push, branch deletion, pull
  request, merge, research execution or manuscript change; originals stay unchanged and
  corrections go in separate addenda; synchronize with the branch before writing and do not
  modify the other session's files.
- Each review still needs its own owner authorization. The research suspension is unchanged.
- A package counts as received only when its commit, paths and checksums verify remotely.
- Internal verdicts are not read before the independent verdict is fixed.
