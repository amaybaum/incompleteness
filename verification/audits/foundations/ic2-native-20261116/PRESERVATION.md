# Preservation of the IC₂ native-derivation check

**Accountable issue.** [#1169][issue]. **Source pull request.** [#1316][pr] (draft, head
`0bd5abe546f4099d7ab66d26a277f80a380f6d5d`, branch `research/ic2-native-1169-20261116`).

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the bounded, stopped source check with its
review record. ASSESSMENT.md is copied byte for byte from the reviewed head, at the path it has
there. Its result is nonredundant: it locates the first ingredient of the conditional
information-causality (IC₂) argument that is independently assumed rather than derived from embedded
observation, and separates that stop from the remaining inequality, preservation and prediction
obligations. The owner directed preparation of this preservation in a consolidated package (#914
c.7434025368).

**Goal link (§A.47).** As stated in ASSESSMENT.md: "determine whether the existing conditional
information-causality test can be derived from native OI observer, source and interaction
conditions."

## Result and evidence layer

- **Stop at I1.** The one-bit, fixed-schedule communication contract of SEL-DISC-1 §5.1 is a
  legitimate condition defining an experiment. Its message channel, native inputs, clock and
  operation are availability hypotheses that no source on the traced chain constructs natively;
  Main's finite-capacity lemma is not such a construction. The derivation route stops there.
- I2–I5 (source and input independence, accessible records, encoding/decoding/wiring, and the
  information-access premises of the two comparator proofs) are listed as existing source and
  protocol dependencies, not attempted after the stop.
- Not established: IC₂, a native violation of IC₂, an impossibility or non-derivability theorem,
  quantum recovery, or the §A.29 independent-prediction gate. No converse or equivalence is drawn
  (§A.34). A1 is open and unadopted; P12 deferred; A4 unchanged; P6/P7 inactive. Physical
  measurement sourcing remains **NOT PASSED**.

Evidence layer: documentary source trace, model-written. Independent non-author model review only;
no proof, computation or Lean build is part of the record. No premise is adopted. The status line of
ASSESSMENT.md ("writer complete / independent exact-head review pending") was written before the
review.

## Exact contents and review history

| File | Commit | Git blob | SHA-256 | Bytes |
| --- | --- | --- | --- | --- |
| ASSESSMENT.md | `0bd5abe546f4099d7ab66d26a277f80a380f6d5d` | `be98dfe77c392a69440449f4957e8b33d5bae038` | `ffc59668a5f3ac50f2a854868d5fcc077cfa7914230d658a9ae600dafb5134ad` | 18213 |

- Independent non-author exact-head review, ACCEPT with one nonblocking citation nit (N1, a section
  locator), at `2f7af364557ca448f9065fb80e3464ac9490fc19`, [#1316 c.6911340361][rev1]
  (2026-11-16T08:28:57Z). It checked each ingredient I1–I5 against its source and the bounded
  meaning of the stop.
- Focused citation-child review, ACCEPT at `0bd5abe5`, [#1316 c.6911429454][rev2]
  (2026-11-16T08:33:15Z): the child changes only "Methodology §3" to "Methodology Part III"; N1 is
  resolved and the SHA-256 above is the one it records.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Stop at I1 and the ingredient classification | Documentary trace with independent model review only. | [#1169][issue] | A retained independent non-model check of the trace. |
| Native input/message/record/controller contract, and an information argument importing no quantum or Bell-local structure | Open; naming them authorizes no work. | [#1169][issue] | Separately authorized work. |
| D-CQ quantum soundness | Open. | [#1169][issue] | Separately authorized work. |

## Dependency trace (§A.42 item 8)

The record is copied, not merged; no claim in it depends on the order or ancestry of #1316's
commits.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Main pin `32322301`: SEL-DISC-1 (`selection-discriminator-20261113/ASSESSMENT.md`), `papers/Methodology.md` Part III, the native-apparatus assessment, and the Main, Substratum, StochasticInterface and RouteB sources the ingredient table cites | I1–I5 findings | Support on `main` at the pinned commit, an ancestor of `main`. |
| Q-A (`qa-selection-20261116/INVENTORY-r1.md`) at `87eca8ca` | The question; the conditional IC₂ discriminator exists | Support on `main`: the commit is an ancestor of `main`. |
| Foundational assessment r7 at `c6e85058` (branch `research/a1-foundations-1169-20261115`) | The question and candidate map; the remark that its broad "no discriminator" phrasing is qualified by Q-A | Provenance. The record states that its stop rests on the primary sources traced, not on r7; the remark describes r7's wording (`a1-foundations-20261115/assessment/FOUND-ASSESS-r7.md` line 66) and no result of the record uses it. |
| #1169 c.6910962487 (authority), c.6891338304 (D-CQ) | Authority and context | Provenance. |
| Review records c.6911340361 and c.6911429454 | Review verdicts | Provenance; the result is checkable from `main` without them. |

No claim rests on support off `main`.

## Owner decisions

Authority for the work: owner `amaybaum`, 2026-11-16, #1169 c.6910962487 ("Sounds good, proceed as
suggested"), quoted in ASSESSMENT.md. Preparation of this preservation: owner `amaybaum`, recorded at
#914 c.7434025368 (2026-12-05T07:17:33Z); quoted in part:

> I also approve preparation of the previously proposed backlog-resolution batch:
>
> - Scientific preservation: #1410, #1380, #1392, #1274, #1316 and #1429.

The same record: "Maintain all scientific gates, holds, deferrals and posit-ledger entries."

Landing this record adopts no premise. The merge needs a separate recorded owner decision, recorded
on the guiding pull request when given (§A.46 item 8).

[issue]: https://github.com/amaybaum/incompleteness/issues/1169
[pr]: https://github.com/amaybaum/incompleteness/pull/1316
[rev1]: https://github.com/amaybaum/incompleteness/pull/1316#issuecomment-6911340361
[rev2]: https://github.com/amaybaum/incompleteness/pull/1316#issuecomment-6911429454
