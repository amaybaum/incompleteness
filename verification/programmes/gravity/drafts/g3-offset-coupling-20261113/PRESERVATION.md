# Preservation of G3 units 1, 2(a) and 2(b)

**Accountable issue.** [#873][issue]. **Guiding pull request.** [#1275][pr].

**Landing basis.** AGENTS.md §A.46 items 2 and 8. Preserve the final revisions of three paper-only G3 units with their working logs and final independent checks:
- **unit 1**, the emergent energy origin and the covariant gravitational source, with its forward correction;
- **unit 2(a)**, whether GR §6.2's non-circularity argument excludes a self-consistent fixed point;
- **unit 2(b)**, the bridge premise B_G, grounding or co-constraint.

`G3-COUPLING-FEASIBILITY.md` on `main` uses these units' reviewed conclusions: its "Source baseline" (line 7) without links, and the paragraph beginning "Unit 1 distinguishes" (line 13) with links to them at four commits off `main`. Landing them puts that support on `main`. The owner directed preparation of this package (owner instruction quoted under "Owner decisions").

**Goal link (§A.47).** G3 (#873), the vacuum-energy half of OI's research target (§A.29): what the corpus's own arguments establish about decoupling a convention-fixed zero-point offset from gravity. The units decide this on paper; they do not decide the magnitude of Λ or adopt a coupling.

## Result and evidence layer

- **Unit 1** (`G3-UNIT1-r5.md`, corrected forward by `G3-UNIT1-CORR-r2.md`, which governs where they differ). Part 1: invariance of the source under relabelling the representative's origin (SI) is not implied on the weak and loop readings of requirement (ii). The witness K_cpl^free is world-equivalent to K_dec with Λ₀ undetermined [A]. Part 2, as corrected: the coupled completion K_cpl^conv violates decoupling of a convention-fixed offset (DZ) [A]. GR §6.2's argument excludes it only on Reading G and given B_G, which is open; on Readings E and D it does not [A], [P]. In the trace-free class (the conditional Jacobson route) any uniform term drops out of the field equations [A].
- **Unit 2(a)** (`G3-UNIT2A-r3.md`): outcome (C), scoped to exact de Sitter metrics and assumption M1. A fixed-point witness in the K_cpl^conv class, with two constructed conventions Z_I and Z_II, has exactly one fixed point for every completion constant in an open interval [A]. On Readings E and D the argument does not exclude it; on Reading G it excludes it if and only if B_G holds [P].
- **Unit 2(b)** (`G3-UNIT2B-BG-r5.md`): outcome (C), on Reading G (case β) and conditional on N5-G. Lemma U and Corollary E [A]; F3 refuted [P]. F4 (grounding) and F5 (co-constraint) are both admissible, and no premise outside the excluded list selects between them. F4's cost reaches other metric-defined source terms of the corpus as it stood at the snapshot [P].

Evidence layers: model-written. [A] is exact algebra or elementary logic by hand; [P] is a paper derivation or a reading of a paper argument; [L, recalled] items carry no verdict. Every [A] and [P] item has independent non-author model review only. No computation, enumeration or Lean build was run. No premise is adopted, and (ii-L) and (ii-G) are not adopted.

**Rule of record for unit 2(b).** Its decision rule was repaired after reviewers had named the preferred outcome (`G3-UNIT2B-BG-r5.md` §1.6). The exact-head review accepts the repaired rule "as the accurate *historical rule of record*, not as a prospectively frozen/preregistered test."

**Snapshot.** Every `file:line` in these records refers to `main` at `c3b5f37a354bb26437e2e0165c576a347a63c153`, an ancestor of `main`. The GR passages they audit have since been rewritten on `main`. The non-circularity paragraph (former GR:346) no longer states that "the circle breaks only if the metric exists prior to the partition", and the two-readings remark at former GR:400 has been rewritten. The units' readings of those passages describe the text at the snapshot.

## Exact contents and review history

Directory `verification/programmes/gravity/drafts/g3-offset-coupling-20261113/`, byte for byte as at head `14d25977765387da7d74aeb41c9be74f80430298` of branch `research/g3-offset-873-20261113`. Nine of the branch's 66 files land; each is unchanged from the commit named to the head.

| File | Role | Commit | SHA-256 |
| --- | --- | --- | --- |
| G3-UNIT1-r5.md | Unit 1, final | `e81e4fb2` | `b1e8237449d3786b3d78801fa9e4ca27ad915cac11389968cca390b4a904dfd9` |
| CONFIRM-r4.md | Check of unit 1 r4 | `60f6cc23` | `95d31e202b2cd5d72c148cda2bf4cb41757189d0124ff27a65e15a2cd37eb58b` |
| G3-UNIT1-CORR-r2.md | Unit 1 forward correction, final | `d4fe24be` | `d04788c43af0fd3a1bad572732a6e5744b1f2a4120c3a3d75736aacfe7e7ab7a` |
| G3-UNIT2A-r3.md | Unit 2(a), final | `1ad01923` | `e4d2f4bf4ab1019391cbf33dd450be224c82c7158eaaae326199847f708a94fd` |
| NOTES-U2A-r2.md | Corpus search cited at U2Ar3:597 | `43cd2cad` | `ca853a6fae2cfaaffab87c51086c963c0d9c3a6a388b61bafd4f0a8adb72c28c` |
| CONFIRM-U2A-r2.md | Check of unit 2(a) r2 | `c6d1dd15` | `c19f710dbe629dd54357a26f0a8fa8382d2ec2e8bf0a2af4bb69b802fef703a7` |
| G3-UNIT2B-BG-r5.md | Unit 2(b), final | `8d661a64` | `ce5a5f3184177dc20ee08c4c4248220d732ce2520bfa20fc10ee9113902ad79c` |
| NOTES-BG-r3.md | Corpus search cited in §0 and §6 of unit 2(b) | `7fd16a5d` | `cb45ae5bb3386db0d2fb3b824034589de2f69e5e1ec6713bbde5e8b6c57ea03c` |
| CONFIRM-BG-r4.md | Check of unit 2(b) r4 | `905b68cc` | `7350ffbe888680f9cfc01d03b15341afbd0e11618471fc5c72b29aae820de7c5` |

- Unit 1: reviews REVISE (r1, r2), NOT CONFIRMED (r3), CONFIRMED with D-1 to D-3 (r4, `CONFIRM-r4.md`); r5 applies D-1 to D-3. Exact-head review of r5 posted by `amaybaum`, [PR review 5896999577][u1] (2026-11-13T19:41:56Z): "ACCEPT as a conditional, paper-only source-map/coupling audit, not as a proof of dynamical zero-point decoupling."
- Forward correction: r1 CONFIRMED with K-1 to K-4 (`CONFIRM-CORR-r1.md` at `3945940c`, on the branch); r2 applies them. The exact-head review 5900793408 at `8d661a64` read r2: its corrections "remain forward explanatory material, not edits to unit 1 r5 or a proof that B_G is true."
- Unit 2(a): r1 REVISE; r2 CONFIRMED (`CONFIRM-U2A-r2.md`); r3 applies Y-1 to Y-5. Exact-head review posted by `amaybaum`, [PR review 5898121925][u2a] (2026-11-13T21:12:40Z): "ACCEPT outcome (C) at its stated scope, with a forward unit-1 correction obligation before joint landing." The forward correction discharges that obligation.
- Unit 2(b): r1 REVISE; r2 REVISE; r3 and r4 ACCEPT WITH CHANGES (`CONFIRM-BG-r4.md`); r5 applies DF-1 to DF-4. Exact-head review posted by `amaybaum`, [PR review 5900793408][u2b] (2026-11-14T02:16:57Z): "ACCEPT outcome (C), paper-only, conditional on Reading G (case β) and N5-G."

The other 57 files stay on the branch at `14d25977`: earlier revisions, reviews, responses and working logs, including `NOTES-r5.md` and `CONFIRM-CORR-r1.md`, and the QB5(a) preregistration, frozen at `8dd0de90`, whose execution is not authorized. `G3-UNIT1-CORR-r2.md` quotes in full each `NOTES-r5.md` statement it corrects.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| [A] and [P] items of the three units | Paper arguments with independent model review only. | [#873][issue] | A retained independent non-model check, for established-claim use. |
| B_G; the choice between F4 and F5; F4-c (K3 undetermined) | Open. | [#873][issue] | Separately authorized work; QB5(a) is the frozen candidate. |
| Unit 2(a) outside exact de Sitter or without M1 | Not examined. | [#873][issue] | Separately authorized work. |
| Unit 2(b)'s decision rule | Rule of record, repaired after review; not preregistered. | [#873][issue] | None for the scoped result; a prospective test is QB5(a). |
| Readings of GR passages since rewritten on `main` | Describe the text at `c3b5f37a`. | [#873][issue] | None for the scoped result; an owner decision if a reading is to be carried to the current text. |

## Dependency trace (§A.42 item 8)

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| `main` at `c3b5f37a`; corpus `file:line` | Readings of GR, SM, Main, Substratum and Structure | Support on `main`: `c3b5f37a` is an ancestor of `main`. The cited GR passages differ on `main` today, as stated above. |
| Earlier revisions, reviews and responses on the branch (r1–r4, REVIEW-*, RESPONSE-*, other NOTES-*) | Revision history | Provenance; each final record states its results with their support. |
| `NOTES-r5.md` at `e81e4fb2`; `CONFIRM-CORR-r1.md` at `3945940c` | Unit 1 working log; review of the correction's r1 | Provenance; the corrected statements are quoted in `G3-UNIT1-CORR-r2.md`, and the review is evidence, not a premise. |
| `CONFIRM-BG-r2.md` at `27c409a0` and `G3-UNIT2B-BG-r2.md` at `8a3c43e1` (`NOTES-BG-r3.md`:103–104); `REVIEW-U2A-r1.md` (`G3-UNIT1-CORR-r2.md`:16–17) | Revision history of unit 2(b); a review of unit 2(a) r1 | Provenance. No preserved result uses their content. The preserved files say these land with the record; this subset does not meet those statements, and the files stay on the retained branch. |
| `NOTES-r2.md` §2, deferring to `NOTES-r1.md` §2 (`G3-UNIT1-r5.md`:166) | Search patterns behind §1.3's negative Lean claim | Provenance. Both files stay on the branch; the search can be re-run against `c3b5f37a`, which is on `main`, and Parts 1–2 do not depend on it. |
| `qb5a/G3-QB5A-PREREG-r4.md` at `8dd0de90` | Named in the remediation table as a candidate test | Provenance; no claim here uses it. |
| PR reviews 5896999577, 5898121925, 5900793408; #873 authorizations | Review verdicts; authority | Provenance. |
| `G3-COUPLING-FEASIBILITY.md` on `main`, linking to `e81e4fb2`, `14d25977`, `1ad01923`, `8d661a64` | Its summary of these units | Support carried by this landing: the linked files are byte-identical at those commits and at the head, and land here. |
| GRAV-PHYS on `main` (C-NULL) | Uniform terms carry zero null flux | Support on `main` for the same statement in unit 1, established independently there. |

No claim in this record rests on support off `main`.

## Owner decisions

Authorizations, owner `amaybaum`, on #873: unit 1, c.6859687612 (2026-11-13T17:07:37Z), "Authorize, start now (Recommended)", paper-only; unit 2(a), c.6863416405 (2026-11-13T19:58:10Z), "a paper-only test … The test adds no new premise, changes no manuscript and starts no Lean build"; the forward correction and unit 2(b), c.6865179466 (2026-11-13T21:19:37Z), QU4 and QU5.

Preparation of this package, owner `amaybaum` (2026-12-05), recorded at [#914 c.7434025368](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7434025368): "approve preparation of ... Gravity research assessment: #1545 and #1275. Reuse the existing inventory and independent reviews. Prefer consolidated preservation packages. Bring specific integration, correction, closure and scientific execution decisions for separate approval."

Landing this record adopts no premise and authorizes no QB5(a) execution. The merge needs a separate recorded owner decision (§A.46 item 8, §A.50 item 1).

[issue]: https://github.com/amaybaum/incompleteness/issues/873
[pr]: https://github.com/amaybaum/incompleteness/pull/1275
[u1]: https://github.com/amaybaum/incompleteness/pull/1275#pullrequestreview-5896999577
[u2a]: https://github.com/amaybaum/incompleteness/pull/1275#pullrequestreview-5898121925
[u2b]: https://github.com/amaybaum/incompleteness/pull/1275#pullrequestreview-5900793408
