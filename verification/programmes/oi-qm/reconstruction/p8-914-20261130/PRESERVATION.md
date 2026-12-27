# Preservation of the P8 result

**Accountable issues.** [#914][issue] and #1059. **Guiding pull request.** [#1675][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its evidence review, plan and report. The unit tests P8, the literal hypothesis of Pivato–Yassawi II Proposition 8 for the native linear cellular automaton at tuple T, on which RECFORM-1's A3 routing and RECFORM-2's Q-B and SF-3 were stated conditional.

**Goal link (§A.47).** #914 (Foundational) and #1059 part (b): whether diffusivity of the native rule at T can be established through P8, which would route A3 to row C.

## Result and evidence layer

REPORT §0: "**REFUTED-P8** (PLAN §6, rule 4), for the literal statement fixed in PLAN §1 (all finite V ⊂ ℤ³ ∖ {0}), for F and for every power F^K. The route that PLAN §1(a) permits, P8⁺ with PY's u₀ step reproduced (§7.3), is sufficient for diffusivity and is undecided, so on that route the investigation is inconclusive."
- The construction: for V = E = {±e_1, ±e_2, ±e_3} and R = 0, no N ≥ 1 admits a nonempty E-separating set for F^N (Lemma N, Theorem R), scoped to the nearest-neighbour Laplacian.
- "Refuting a sufficient condition does not refute the conclusion it would have established." Haar convergence is not rejected, and no convergence or non-convergence result is established. A3 stays row B.
- Scope caveat (REPORT §0, §7): the refuted statement is stronger than what PY's proof uses; the one-sided condition P8⁺ is not decided here.
- Propagation, recorded in the decision record #914 c.7280723092: RECFORM-2's Q-B and SF-3 and A3-READ's route to row C, as worded, carry no support; restated, they hold conditional on diffusivity of F at T, which is undecided. Frozen records are not edited.

Evidence layers: model-written; exact algebra and paper derivation; Pivato–Yassawi II §4 quoted from the arXiv full text; independent non-author model review. No computation, enumeration, simulation or Lean. No premise is adopted. The REPORT's Standing line ("awaiting independent non-author review") was written before the result review.

## Exact contents and review history

| File | Commit | SHA-256 |
| --- | --- | --- |
| EVIDENCE.md | `ab365e2090ff73676efcc6a92575732dc9316fa6` | `b7bdcdcf7096331f08241625fc7bffc4655d42d680f1ccd27e024e2999774b53` |
| PLAN.md | `ab365e2090ff73676efcc6a92575732dc9316fa6` | `1fbe9b370872765a161cdf2dbf2ddfe6195d5ed3e78cffd3fb5194c51cc96aad` |
| REPORT.md | `91165c7bbc90c325ad84bda8b15dec668f5c9b05` | `8a798d1ca4f687e34e98b84a9dfe6084fe724aa149f6085a0051e6bc607c7a66` |

- Plan rev0 `bd61c5a2`: REVISE (required 1–3, advised 4 and 6, nits). Rev1 `9c9fa618`: accepted with nits; rev1.1 `ab365e20` applies them before execution.
- Report `572b52e1`; independent result review; `91165c7b` applies its wording fixes ("Mathematics and verdict unchanged").

The accepted head is not named in the owner record's quoted text; the record's summary names `91165c7b` ("P8 (#1675), accepted at `91165c7b`"), which equals the pull request head. The review is attested only by the writer (PLAN and the REPORT) and by the commit messages; the owner's quoted words accept the result without naming the review. The review texts are not on GitHub (checked: PR #1675 comments, reviews and review comments; #914; #1059; #1169). A normal merge commit makes all five commits reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Lemma N, Theorem R, the refutation of literal P8 for every power | Paper derivations with independent model review; independent verification beyond model review is outstanding for established-claim use. | [#914][issue] | A retained independent non-model proof check, or a reviewed kernel formalization of the finite-window statement. |
| L5 (proved, not used by the verdict) | Paper derivation, model review. | [#914][issue] | As above. |
| P8⁺ with the u₀ step; diffusivity of F at T; A3 | Undecided. | #1059 | Separately authorized work (P8⁺ lane, #914 c.7280723092). |
| Review texts | Held off the repository. | [#914][issue] | Retrieval into a review record, or an owner decision. |

## Dependency trace (§A.42 item 8)

The base is `main` at `c0278589`; `main` at `111e5128` merges with the branch without conflict and the merge adds only this directory. REPORT §11 carries the record's own trace; each row is confirmed here.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| PLAN and EVIDENCE rev 1.1 at `ab365e20` | Preregistration | Support carried by this normal merge. |
| A3-READ at `9ee5726e` (PR #1662) | C-H12 (S1, S2); C-SPLIT's citation | Support off `main` until #1662 lands; neither enters the verdict, and C-SPLIT and C-G are re-derived. **This pull request lands no earlier than #1662.** |
| A3-READ's statement of P8; RECFORM-2 REPORT at `6796a9c3` (PR #1673) | The P8 statement (quoted from PY directly); §0 restatement of Q-B and SF-3 | Provenance. |
| Owner records #914 c.7277927374, c.7279706105, c.7280089613, c.7280723092 | Authority; outcome distinctions; acceptance | Provenance of authority. |
| Pivato–Yassawi II, arXiv:math/0108083 §4 | C-EX10, §7.2, §7.3 | External, quoted from the full text. |

## Owner decisions

Owner `amaybaum`, coordinating session, 2026-11-30T14:00:15Z, recorded at #914 c.7280723092; quoted in part:

> Yes. I recommend increasing the execution cap from three to five lanes.

The record states that the "Yes" answers "acceptance of the result, and a separate unit for P8⁺", and that "Haar convergence is not rejected. No convergence or non-convergence result is established."

Preparation, owner `amaybaum`, recorded at #914 c.7428315943 (2026-12-05T00:30:07Z): "Batches B and C: proceed with preservation and correction preparation." and "Retain separate approval requirements for merges, closures and manuscript changes."

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[pr]: https://github.com/amaybaum/incompleteness/pull/1675
