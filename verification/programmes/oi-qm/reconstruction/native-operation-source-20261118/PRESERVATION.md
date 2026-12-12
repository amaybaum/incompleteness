# Preservation of the SM mixer assessments

This note covers two record directories:
`native-operation-source-20261118/` (ASSESSMENT.md, from [#1380][pr80]) and
`sm-mixer-record-feasibility-20261119/` (FEASIBILITY.md, from [#1392][pr92]).

**Accountable issue.** [#1211][issue]; dependencies in #914 and #1169.

**Landing basis.** AGENTS.md §A.46 item 8. Preserve two paper-only source assessments with their
review record. Each file is copied byte for byte from its reviewed head, at the path it has there.
FEASIBILITY.md takes ASSESSMENT.md's verdict as its prior status, so the two land together. The
bridge record `bridge2-1211-20261130/EVIDENCE.md` on `main` lists both as accepted assessments not
on `main` and uses them as provenance only; no record on `main` needs them. They are preserved for
their own nonredundant results: the exact checkerboard mixer and its readout countercontrols, and the
complete-history collision on the fixed binary rule. The owner directed preparation of this
preservation in a consolidated package (#914 c.7434025368).

**Goal link (§A.47).** As stated in FEASIBILITY.md: "Determine whether the fixed binary update and
declared checkerboard history supply the scalar field and its outcome for a reusable balanced mixer."
ASSESSMENT.md states the same question for the fixed microscopic evolution and its existing observer
interface.

## Result and evidence layer

- **ASSESSMENT.md (UNSOURCED).** In the conditional normalized real wave equation on the period-eight
  standing-wave pair, one tick acts as $M=s(X-iI)$ with $M^2=-iX$: one tick splits the squared
  amplitude equally between the checkerboard modes, and two ticks swap them. The first unsupported
  step for native use is identifying the real scalar field and its two-slice recurrence on the fixed
  microscopic update, cut and law. Readout countercontrols in the lift: the even two-slice read does
  not determine the even intensity when the odd field varies, and a current-slice read misses the
  transfer. The benchmark keeps the all-ones ray, so the stronger #914 row-12 requirement stays
  open.
- **FEASIBILITY.md (STOP UNSOURCED).** Three calibrated real even-mode samples recover the even
  intensity with one-tick delay inside the real lift. On Main's binary rule over $\mathbb F_2$ with
  the full-support counting law, the odd-site shift $h=(k,0)$ gives two states with identical
  complete even-site histories at all times and different normalized even-mode weights under the
  direct signed-site modal projection; the same collision falsifies the exact modal recurrence for
  that identification on full support. Scope: that sign identification, the passive grading cut and
  full support.
- Physical measurement sourcing remains **NOT PASSED**.

Evidence layer: paper algebra and documentary source checks, model-written. Independent non-author
model review only; no computation, enumeration or Lean build is part of either record. No premise
is adopted. The closing line of FEASIBILITY.md ("Technical assessment awaits independent non-author
review.") was written before the review.

## Exact contents and review history

| File | Commit | Git blob | SHA-256 | Bytes |
| --- | --- | --- | --- | --- |
| `native-operation-source-20261118/ASSESSMENT.md` | `6575b15bb714cf6e29023d87f4749e75bed78969` | `57b2d81227f07e35330bf05a39e0e52d6d2fe6e9` | `23af041fa8a311c38280905f008b7f699fe2bf131d29062c1cc1e1db365003db` | 16709 |
| `sm-mixer-record-feasibility-20261119/FEASIBILITY.md` | `adb6c831f8f962ceadb70a69d0bab14a4d66481d` | `db61645dac9c7c14efda7a206cc1211095a9c0e2` | `10d496ddf3137ddf8212025fb4f94a8a941a3e78dadba8482ca6addb1917de70` | 15609 |

- ASSESSMENT.md: independent non-author paper review, ACCEPT at `6575b15b`, [#1380 review
  5958067397][rev80] (2026-11-18T13:58:13Z). It recovered $M$, the conditional weights and the
  even-read countercontrol, and recorded two precision points compatible with acceptance.
- FEASIBILITY.md: independent non-author paper review, ACCEPT at `adb6c831`, [#1392 review
  5969894892][rev92] (2026-11-19T05:42:53Z). It derived $M$, the delayed three-sample identity, the
  vanishing odd-neighbour sum over $\mathbb F_2$ and the even squared-amplitude difference
  $-4\sqrt2\,U_oV_e$, and recorded two notation points compatible with acceptance.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Checkerboard mixer algebra, readout countercontrols, delayed read, history collision | Paper algebra with independent model review only. | [#1211][issue] | A retained independent non-model proof check. |
| Scalar-field identification on the fixed update, cut and law | Open (UNSOURCED on both routes). | [#1211][issue] | A source-specified field and a derivation of its dynamics, by separately authorized work. |
| Preparation, selectable coupling, timed outcome and record law | Open. | [#1211][issue], #914, #1169 | Separately authorized work. |
| #914 row-12 operation outside both invariants | Open. | #914 | Separately authorized work. |

## Dependency trace (§A.42 item 8)

The records are copied, not merged; no claim in them depends on the order or ancestry of the source
commits.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Corpus pins `192bbf29` (ASSESSMENT) and `de29a45d` (FEASIBILITY): `papers/Main.md`, `papers/SM.md`, `papers/Substratum.md`, A1-06 SOURCE-CHECK, OA-1/2/3, O-ACC, Gate B1, Q-A, KERNEL-VAC-1, the lift-source audit, the Lean modules `SubstratumInterfaceAudit`, `ReadWriteNonvacuity` and `FlowEndpoint`, `exact_L2.c`, and the producer, backflow and ring decisions | Sources, hypotheses and comparison scope | Support on `main` at the pinned commits, both ancestors of `main`. Main, SM, Substratum and `SubstratumInterfaceAudit.lean` have changed since; the verdicts are scoped to the pinned corpus. |
| A1-08 `FIELD-SOURCE.md` at `bd4b1745` | Cross-check of the field gap | Support on `main`: the commit is an ancestor of `main` and the blob is unchanged there. |
| ASSESSMENT.md at `6575b15b`, cited by FEASIBILITY.md | Prior UNSOURCED status | Support carried by this merge: the identical blob lands at the cited path. Commit `6575b15b` itself is not reachable from `main`. |
| Scope checkpoints `ff11e4b9` and `858f2215` (PR branches) | None | Provenance. |
| #1211 c.6742071797 (bridge unit r5), c.6980564686 and c.7000439106 (handoffs); #866, #1329 | Context, authority and boundary of the work | Provenance. |
| Review records 5958067397 and 5969894892 | Review verdicts | Provenance; the results are checkable from `main` without them. |

Once both files land together, no claim rests on support off `main`.

## Owner decisions

Authority for the work: owner scope relayed at #1211 c.6980564686 (ASSESSMENT) and the handoff at
#1211 c.7000439106 (FEASIBILITY). Preparation of this preservation: owner `amaybaum`, recorded at
#914 c.7434025368 (2026-12-05T07:17:33Z); quoted in part:

> I also approve preparation of the previously proposed backlog-resolution batch:
>
> - Scientific preservation: #1410, #1380, #1392, #1274, #1316 and #1429.

The same record: "Physical measurement sourcing remains NOT PASSED." The citation of both records as
"not on `main`" in `bridge2-1211-20261130/EVIDENCE.md` is left unchanged; any change to that
record needs its own decision.

Landing this record adopts no premise. The merge needs a separate recorded owner decision, recorded
on the guiding pull request when given (§A.46 item 8).

[issue]: https://github.com/amaybaum/incompleteness/issues/1211
[pr80]: https://github.com/amaybaum/incompleteness/pull/1380
[pr92]: https://github.com/amaybaum/incompleteness/pull/1392
[rev80]: https://github.com/amaybaum/incompleteness/pull/1380#pullrequestreview-5958067397
[rev92]: https://github.com/amaybaum/incompleteness/pull/1392#pullrequestreview-5969894892
