# Preservation of the neighboring-response result

**Accountable issue.** [#1409][issue]. **Source pull request.** [#1410][pr] (draft, head
`5551039a1c0f622d17b07497b2d752d5a2bcb863`, branch `research/p8-p12-neighbor-response-20261119`).

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the paper-only result with its review record.
RESULT.md is copied byte for byte from the reviewed head, at the path it has there. The result is
nonredundant: the later record `p8-p12-forward-request-1411-20261119/RESULT.md` on `main` reproduces
the second-label comparison (total-variation gap 3/32) for its forward A→B→C schedule, but not the
A→B→A third read, its same-present gap of 9/16, or the support obstruction to a positive P8 label
table on that schedule. The owner directed preparation of this preservation in a consolidated
package (#914 c.7434025368).

**Goal link (§A.47).** As stated in RESULT: "Decide whether spatial transfer under the unchanged
native update supplies a recoverable first outcome and a history-dependent neighboring response."

## Result and evidence layer

- Under the binary rounded-cubic rule and the two-slice product reference law, varying the retained
  first write flips the fresh second symbol at the neighboring receiver with all other second inputs
  fixed. The second-label laws given the two first outcomes are at total-variation distance 3/32.
- At the third read the same-present history gap is 9/16. At the same third phase the no-request
  label has probability 1 after history (0,0) and 0 after (0,1), so no label matrix that is
  identically zero or strictly positive realizes both laws: the positive labelled operation P8
  requires fails on this schedule, for any finite active encoding.
- Scope: the declared binary product preparation, the three-read projections and the gate that uses
  the second receiver's fresh bit as the next request. Physical preparation, request production and
  an executing read coupling remain open under #866. Physical measurement sourcing remains
  **NOT PASSED**.

Evidence layer: paper derivation, model-written, with exact rational arithmetic by hand. Independent
non-author model review only; no computation, enumeration or Lean build is part of the record. No
premise is adopted.

## Exact contents and review history

| File | Commit | Git blob | SHA-256 | Bytes |
| --- | --- | --- | --- | --- |
| RESULT.md | `5551039a1c0f622d17b07497b2d752d5a2bcb863` | `73601a5ff71428821ebe015dc3e9cde9ad0b4e19` | `8ff7a832d6c836307900ec51165f89faaf4804f41e58fd944e13b554389e5dc2` | 10862 |

- Independent non-author mathematical review, ACCEPT at `5551039a`, [#1410 review
  5976825210][rev] (2026-11-19T14:24:24Z). It reproduced the second-label rows, the 3/32 and 9/16
  gaps and the third-phase support contradiction, and asked that a later preservation review trace
  the P8 attribution under §§A.42 and A.46.
- Preservation assessment, [#1410 c.7017201143][assess] (2026-11-19T17:46:02Z), the same blob and
  SHA-256 as above. It found the P8 attribution off `main` at that time; that is now closed (trace
  below).

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Neighboring response, 3/32 and 9/16 gaps, third-phase P8 obstruction | Paper derivation with independent model review only; the 3/32 rows are also reproduced on `main` in the #1411 record. | [#1409][issue] | A retained independent non-model proof check, or an exact enumeration recorded on `main`. |
| Physical preparation, request production, read coupling | Open. | #866 | Separately authorized work. |

## Dependency trace (§A.42 item 8)

The record is copied, not merged; no claim in it depends on the order or ancestry of #1410's
commits.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| `papers/SM.md` at `5809c6c7` (rounded update, L294) | The fixed rule | Support on `main` at the pinned commit, which is an ancestor of `main`. |
| `p8-p12-rounded-cubic-20261119/RESULT.md` at `c7109d93`; `p8-p12-bridge-20261119/RESULT.md` at `1cf5374c` | Comparison questions | Provenance: the record derives its laws from the stated recurrence and law. Both commits are ancestors of `main`. |
| `a1-p8-history-bridge-20261119/RESULT.md` at `62edb816`, L9–L29 | The P8 positivity condition is the one P8's bound uses | Support on `main`: `62edb816` is now an ancestor of `main`. The current file differs from that blob; the cited condition was found unchanged on #1400's preservation head by the assessment. |
| #1409, #1169 c.7011681058, #866 | Accountability, authority, physical sourcing | Provenance. |
| #1410 review 5976825210 and c.7017201143 | Review record | Provenance; the result is checkable from `main` without them. |

No claim rests on support off `main`.

## Owner decisions

Authority for the work: owner `amaybaum`, #1169 c.7011681058 (cited in RESULT). Preparation of
this preservation: owner `amaybaum`, recorded at #914 c.7434025368 (2026-12-05T07:17:33Z); quoted
in part:

> I also approve preparation of the previously proposed backlog-resolution batch:
>
> - Scientific preservation: #1410, #1380, #1392, #1274, #1316 and #1429.

The same record: "Bring specific integration, correction, closure and scientific execution
decisions for separate approval."

Landing this record adopts no premise. The merge needs a separate recorded owner decision, recorded
on the guiding pull request when given (§A.46 item 8).

[issue]: https://github.com/amaybaum/incompleteness/issues/1409
[pr]: https://github.com/amaybaum/incompleteness/pull/1410
[rev]: https://github.com/amaybaum/incompleteness/pull/1410#pullrequestreview-5976825210
[assess]: https://github.com/amaybaum/incompleteness/pull/1410#issuecomment-7017201143
