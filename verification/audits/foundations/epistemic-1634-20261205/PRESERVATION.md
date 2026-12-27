# Preservation of the OI-EPISTEMIC-1 records (#1634)

**Accountable issue.** #1634 (closed by owner decision; closure changes no scientific status, §A.45 rule 2). **Guiding pull request.** #1769.

**Landing basis.** AGENTS.md §A.46 item 8. The unit asked whether the limits on what an embedded observer can know without observation, including knowledge of itself, go beyond OI's observational incompleteness as already established on `main`. It produced no new theorem. Its result is a classification of which questions are already answered on `main`, so that they are not reinvestigated, and two manuscript scope findings, which are corrected separately in #1775. The owner directed preservation of the reviewed findings (owner decisions, below).

**Goal link (§A.47).** #1634: the records decide whether OI's existing results already contain the epistemic limits #1634 asks about, or whether self-reference adds a limit; they do not decide #1037's technical capacity questions or #1723's quantum self-reference.

## Result and evidence layer

- **Stage 1** (`STAGE1.md`): of 17 classified cells, 8 OVERLAP, 4 SYNTHESIS (cells 7, 8, 9, 13), 0 GEM, 5 STOP-SCOPE. The SYNTHESIS cells combine results on `main` without a strictly stronger fact.
- **Stage 2, Q3 only** (`STAGE2-Q3.md`): no new result. Breuer's classical self-measurement barrier is a conclusion OI's model satisfies under a product carrier, a bijective update, the `π_V` readout and full support; it restates the pigeonhole limit and uses no self-reference. Wolpert's diagonal limit is independent of limited access and is already stated on `main`. The record states two manuscript scope findings (GR:364 with its book mirrors; Main:38) as findings only.
- **Not done:** Stage 3 (attribution) is not executed, by owner decision. #1723 remains deferred.

Evidence layers: model-written paper derivation and literature synthesis; each of the plan, Stage 1 and Stage 2 received one independent non-author model review, recorded in the files' own review sections. No computation, no Lean build, no manuscript change in these records. No premise is adopted. Nothing in these records is an established claim (§A.46 item 1).

## Exact contents and review history

Directory `verification/audits/foundations/epistemic-1634-20261205/`, at head `b9ed409cfd0867a37a16e241fd702a3f96329932`:

| File | Commit | SHA-256 |
| --- | --- | --- |
| PLAN.md | `acba4596830ecdcfa11096856cf324dac4359af7` | `3d1db78b2adfda08d89d1fc5f2be6fa50d0a3cd0773a8a87039540088ae903e3` |
| STAGE1.md | `9775af80f7021d9a6f45403a269c76230a158bd9` | `f46d8395928a1c2deab677df7904d043fb2c1c543cf6ec18394c372faf595dab` |
| STAGE2-Q3.md | `b9ed409cfd0867a37a16e241fd702a3f96329932` | `d34e5ba03399a227c496943f2456b7347d4d4653bfca2333fa5b255e9fd60a73` |

- Plan `a5b95a93`: REVISE (one blocking finding); `27b71f18`: ACCEPT WITH NITS; `acba4596` applies the nits.
- Stage 1 `7aede5bd`: CONFIRMED WITH CORRECTIONS (all 17 classifications and the counts confirmed); `9775af80` applies findings 1–5.
- Stage 2 (Q3) `6c625d9d`: CONFIRMED WITH CORRECTIONS (no blocking finding); `b9ed409c` applies findings 1–8.

The verdicts and applied findings are stated in the files' review sections and on #1769; the full review texts are not retained in the repository or on GitHub. A normal merge commit makes every commit above reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Stage 1 classifications and Q3 conclusions | Paper derivation with one independent model review per stage; independent verification beyond model review is outstanding for established-claim use. | #1634 | A retained independent non-model check of the cited derivations. |
| Attribution of the SYNTHESIS cells to the literature (plan Stage 3) | Not executed, by owner decision. | #1634 | A separate owner authorization and its execution. |
| GR:364 and Main:38 scope findings | Stated in `STAGE2-Q3.md` §3; the corrections are in #1775. | #1634 | The merge of #1775. |
| Full review texts | Not retained; verdicts recorded in the files and on #1769. | #1634 | Retrieval into a review record, or an owner decision. |

## Dependency trace (§A.42 item 8)

The branch merges with `main` at `690275a73ac937f8ba1171a9e6a6a103b07636f0` without conflict and adds only this directory.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Sources pinned at `47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2` (`papers/`, `verification/`, Lean files) | Every classification | Support on `main` (ancestor of `main`). |
| #1723 comparison pinned at `eaac62352200ec907c0ec18f656f173897d3527d` | Q3-5 and the Wolpert comparison | Support on `main` (ancestor of `main`). |
| Plan pin `e720532a9e6892b1576f195cda8d635bc7842ceb` | Duplicate-scope check | Support on `main` (ancestor of `main`). |
| Record commits `a5b95a93`, `27b71f18`, `acba4596`, `7aede5bd`, `9775af80`, `6c625d9d`, `b9ed409c` | Plan, stage results and their reviews | Carried by this normal merge. |
| Issues #1037, #1723, #914 and others named in the plan | Scope assignment and duplicate checks | Provenance; no verdict uses their content beyond the records on `main`. |
| Owner records #914 c.7438942660, c.7439048549, c.7439184763 | Authority | Provenance of authority. |
| Published literature (Breuer; Wolpert; Gödel) | Q3 comparisons | External. |

No claim in these records rests on support off `main` once this merge lands.

## Owner decisions

Plan, owner `amaybaum`, #914 c.7438942660 (2026-12-05T13:41:00Z), item 4; quoted:

> Independent paper-only research plans for #873 and #1634, beginning with duplicate-scope checks.

Scope and Stage 1, owner `amaybaum`, #914 c.7439048549 (2026-12-05T13:48:27Z); quoted in part:

> #1634: epistemic interpretation and synthesis. […] Authorize paper-only Stage 1 of #1634 after independent plan acceptance, with Claude as writer and #1769 as the guiding PR.

Stage 2 (Q3), owner `amaybaum`, #914 c.7439184763 (2026-12-05T13:58:34Z): "Proceed as suggested", answering the proposal quoted in `STAGE2-Q3.md`.

Closure and preservation, owner `amaybaum`, 2026-12-05, WP-2 writer session (no GitHub comment); quoted:

> I authorize closure of #1634 after preserving its reviewed findings. Do not execute Stage 3.

> I authorize: […] 2. The preservation merge of #1769. […] All merges require green CI, preservation of approved content and post-merge main CI confirmation.

Landing these records adopts no premise and establishes no claim.
