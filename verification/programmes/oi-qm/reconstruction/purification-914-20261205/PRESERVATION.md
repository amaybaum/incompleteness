# Preservation of the PUR result

**Accountable issue.** [#914][issue]. **Guiding pull request.** [#1758][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the plan and the paper-only result with their review record. The unit verifies the Hardy, Chiribella–D'Ariano–Perinotti (CDP) and Masanes–Müller (MM) statements against their publications. It separates microscopic reversibility, operational reversibility, purification, transitivity, continuous reversible transitivity and classical hidden-information recovery, and checks which reconstruction principles hold for the full classical description of OI's carrier. It also asks whether the forced restrictions F1–F4 restrict the available effects, and what the retirement of total finiteness supplies for repetition, continuity and limits. The owner directed preparation of this note and integration after #1757 (#914 c.7432960777, item 4). Q5 uses R-SEL D1, so #1755 and #1757 must land no later than this pull request.

**Goal link (§A.47).** As stated in PLAN: "#914 C-MENU / R-SEL line: decides which reconstruction principles the full classical description of OI's carrier already satisfies, whether purification is decided in finite form, and whether the forced restrictions F1–F4 restrict the available effects; it does not decide whether any principle should be adopted."

## Result and evidence layer

RESULT, opening: "No computation was run and no premise is adopted. Physical measurement sourcing remains **NOT PASSED**."
- **Q1.** The axioms and postulates are quoted from arXiv copies of the four sources, each with its SHA-256 recorded in RESULT. MM Requirement 4 carries no continuity and CPT satisfies it; no MM requirement separates QT from CPT. CDP 2010 Lemma 20 gives transitivity on pure states only. RESULT lists five corrections to the synthesis it checks. It also flags that the `papers/Main.md` §3.2 phrase "continuous-transitivity" matches Hardy's Axiom 5 only.
- **Q2.** Microscopic reversibility implies neither operational reversibility nor transitivity. Purification implies transitivity, but not conversely. On a classical carrier, a reversible contact with a point-mass apparatus induces a deterministic channel. Reversible realization with a mixed reference (hidden-information recovery) is a different structure from CDP's pure-environment dilation.
- **Q3.** "Eight of ten" is confirmed for abstract CPT (rows 2–9), with the corrections RESULT states. Row 1 is not decided by the description. On OI's carrier, rows 3 and 8 need faces admitted as systems, and rows 4 and 6 need disjoint dependency balls.
- **Q4.** Proposition N: no-restriction implies perfect distinguishability, per system. Proposition P: under (P-a)–(P-d), all but countably many states have no purification; the row is non-discriminating.
- **Q5.** Proposition R: when $2^{|X_E|}>(k+1)|C_O|2^{|C_O|}$, the native effects form a proper subset of $\mathrm{Fun}(X_E)\cap[0,1]$. A restriction relative to the fragment's own dual is not implied, as the four-point square counterexample shows.
- **Q6.** The retirement of total finiteness supplies neither unbounded independent repetition, nor continuity for fragments of Lemma A type, nor limits.
- **H-ARCH** is stated as an open hypothesis with tests (T-a)–(T-c). It is not adopted, and none of its tests is evaluated.

RESULT §"Not established" lists what remains open. This includes PUR ⇒ CPR in CDP 2010's framework alone, MM 4 on OI fragments in finite form, no-restriction of native fragments relative to their own dual, (P-a) and (P-d) physically, independence of runs, and H-ARCH.

Evidence layers: model-written. [P] statements are verified against the arXiv copies read, with their SHA-256 recorded; the copies are not retained in the repository. [K] and [C] items are on `main`. Every [A] argument (Lemma A restatement, MR under (xiii), Propositions N, P and R, the square effect polytope, the F4 remarks, the deterministic-channel consequence) has independent non-author model review only. No computation, enumeration or Lean build was run. No premise is adopted. The RESULT standing line ("Every [A] item awaits the independent review the instruction requires.") was written before the review.

## Exact contents and review history

Directory `verification/programmes/oi-qm/reconstruction/purification-914-20261205/`, at head `2f0dc2825e5ece486a5350d9bb9ad5c673db535d`, plus SYNTHESIS.md, which is landed with this note. SYNTHESIS.md is the synthesis prepared under #914 c.7432401153, byte for byte as it was prepared and checked. It is the object that Q1 and Q3 correct; its errors are corrected in RESULT, not in it. It has had no independent review of its own.

| File | Commit | SHA-256 |
| --- | --- | --- |
| PLAN.md | `cff1f6d1aad05e37ee648d3bdd3342a7aba7912e` | `605283fc217b31dba36e0a2fd479a8c0e3bcb82310f34ef31de8b18e752a9608` |
| RESULT.md | `2f0dc2825e5ece486a5350d9bb9ad5c673db535d` | `45556a69a307723cb3cd35f4155d6e9b07c4f5716a627aa82d4b14abdc54fa4e` |
| SYNTHESIS.md | landed with this note | `e339faf4be9c360fb465c20432f2f0d7728fa00fb64a72ff0fc65d25df4eae75` |

- Plan and result `cff1f6d1`: independent non-author review ACCEPT WITH REQUIRED FIXES (R1–R7). The reviewer fetched only the four named arXiv PDFs, and their SHA-256 values matched the record.
- `2f0dc282` changes RESULT.md only, applying R1–R7 and the CDP point on the Main §3.2 flag: CONFIRMED; verdict ACCEPT.

The review is recorded at [#1758 c.7432824257][rev] (2026-12-05T05:42:31Z), which states the verdicts, checks and required fixes. The full review text is held only in the session scratchpad, not on GitHub. A normal merge commit makes both commits reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| [A] arguments (Lemma A restatement, MR, Propositions N, P, R, square polytope, F4 remarks, deterministic-channel consequence) | Paper arguments with independent model review only; independent verification beyond model review is outstanding for established-claim use. | [#914][issue] | A retained independent non-model proof check. |
| [P] statements | Checked against arXiv copies whose SHA-256 is recorded; the copies are not in the repository. | [#914][issue] | None for the scoped claims; re-reading the identified versions reproduces the check. |
| No-restriction of native fragments relative to their own dual at the R-SEL layouts (Q5 gap) | Open; no computation authorized. | [#914][issue] | A separately authorized bounded finite computation (RESULT Proposal 3). |
| PUR ⇒ CPR in CDP 2010 alone; MM 4 on OI fragments; (P-a), (P-d) physically; countability in (P-c); independence of runs; limits | Open. | [#914][issue] | Separately authorized work. |
| H-ARCH and tests (T-a)–(T-c) | Open hypothesis, not adopted; tests not evaluated. | [#914][issue] | Separately authorized evaluation of the tests. |
| MM 4 conflation in the `papers/Main.md` §3.2 sentence | Rewording approved (#914 c.7432960777, item 5); targeted review CONFIRMED (#1759 c.7433042445). | [#914][issue] | The merge of #1759; not part of this record. |
| MM 4 conflation in the R-SEL D2 row | Flagged; R-SEL's record is unchanged. | [#914][issue] | An owner decision on a mutable record or round (RESULT Proposal 2). |
| SYNTHESIS.md (input object) | Unreviewed. It contains unreviewed sketches ([S]), literature recalled from memory ([L]), and wording that RESULT Q1, Q3 and Q4 correct. It is not a premise of any claim (§A.46 item 7). It is identified as the checked version because every synthesis phrase RESULT quotes occurs in it and it predates `cff1f6d1`. | [#914][issue] | None for its role as the object checked; any use as a premise needs independent validation. |
| Full review text | Session scratchpad only; verdicts, checks and fixes recorded at c.7432824257. | [#914][issue] | Retrieval into a review record, or an owner decision. |

## Dependency trace (§A.42 item 8)

The branch is cut from `main` at `e720532a`. `main` at `f884a745` merges with the branch without conflict, and the merge adds only this directory. With #1755 at `789e684a` and #1757 at `251c85b0` merged first, in that order, the merge is also clean and adds only this directory.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| R-SEL D1 (`regime-selection-914-20261205/01-R-SEL-RESULT.md`, PR #1757) | Q5: Proposition R uses forced items only; "F2 bounds no readout" | Support off `main` now: a gap. It is closed by landing #1757 (and #1755 before it) no later than this record. The RESULT blob `dda5d74f` is identical at `c9823c62` and `251c85b0`. |
| R-SEL D1/D2 tables and Lemma A | Object checked; Lemma A restated with its proof | Lemma A: no off-`main` support, since the proof is written in RESULT. The D2-row correction describes R-SEL's wording and is carried with #1757. |
| Synthesis of the ten principles, prepared under #914 c.7432401153 (`SYNTHESIS.md`) | Object checked: corrections 1–5 of Q1 and the Q3 comparison ("eight of ten", "fail only") | Mathematical content: provenance, because each correction rests on the published sources and the [A] arguments. Statements about the synthesis's wording: support carried by this merge, since SYNTHESIS.md lands with it. |
| arXiv copies of Hardy (quant-ph/0101012v4), CDP 2010 (0908.1583v5), CDP 2011 (1011.6451v3) and MM (1004.1483v4), SHA-256 in RESULT | [P] statements | External published support. |
| `papers/Main.md` (blob `a164081a`, unchanged since `e720532a`); `papers/Substratum.md` Proposition 24.5; `OIBridge/TransitiveBody.lean` (`TransBody`); the reconstruction records cited ([C]: `round-trb-1-transitive-body`, `reversible-readiness-914-20261202`, `two-path-interference-914-20261202`, `access-detection-erasure-914-20261202`, `native-preparation-quantum-behaviour-914-20261202`, `hobs-operational-purification-914-20261202`, `measurement-record-formation`, `selection-discriminator-20261113`) | [K] and [C] items; H-ARCH context | Support on `main`. |
| PR #1759 (branch `correction/main-reconstruction-attribution-20261205`) | Main §3.2 flag | Provenance; no claim here uses it. |
| PR #1758 review record c.7432824257; the session scratchpad review text | Review verdicts | Provenance; every result is checkable from `main` and the cited sources without them. |
| Owner records #914 c.7432401153, c.7432580598, c.7432960777 | Authority; context; preservation direction | Provenance of authority. |

Once #1755 and #1757 land no later than this record, no claim rests on support off `main`.

## Owner decisions

Owner `amaybaum`, adopted in session and recorded at #914 c.7432580598 (2026-12-05T05:22:46Z); quoted in part:

> Approve the five proposed paper-only checks as one focused investigation.
>
> Prioritize purification, reversible operational transformations and physically available measurement effects.

The same record: "Introduce no new foundational premises and authorize no new computation."

Preservation, owner `amaybaum`, recorded at #914 c.7432960777 (2026-12-05T05:54:09Z), item 4; quoted:

> 4. Prepare the #1758 preservation note, obtain its required review, and bring it for integration after #1757.

The same record, item 3: "Approve preservation of #1755 followed by #1757, subject to the reviewed evidence and applicable merge conditions." Item 5 approves the Main §3.2 rewording, which the separate correction pull request carries.

Landing this record adopts no premise; H-ARCH is not adopted. The merge needs a separate recorded owner decision, recorded on the guiding pull request when given (§A.46 item 8).

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[pr]: https://github.com/amaybaum/incompleteness/pull/1758
[rev]: https://github.com/amaybaum/incompleteness/pull/1758#issuecomment-7432824257
