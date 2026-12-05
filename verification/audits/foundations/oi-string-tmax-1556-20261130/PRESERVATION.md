# Preservation of the OI-STRING T_max result

**Accountable issue.** [#1556][issue]. **Guiding pull request.** [#1666][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its evidence review, plan, response and report. The unit independently assesses the landed confinement obstruction for the native linear rule (`oi-string-bridge-1556-20261125/REPORT-r3.md` §5, on `main`) and determines the exact finite-time exit bound T_max(r, q) for a fixed tube. STRING-2 (#1556 c.7284223479) cites this report as support off `main`; this merge closes that gap.

**Goal link (§A.47).** #1556 (Exploratory), as authorized at #1556 c.7275954043: independently assess the confinement obstruction and its finite-time extension, distinguishing native excitations from emergent effective strings.

## Result and evidence layer

REPORT §3: "**Verdict: T-EXACT(2r + 2). NATIVE.** Scope: rule E1; d ≥ 2; q ≥ 2; α ∈ (Z/q)^×; data class (F); Tube_r; infinite lattice Z^d." From REPORT §5:
- Part A (the landed obstruction): CONFIRMED item by item (CONFIRMING), NATIVE.
- QB1–QB4: T_max^sup(r, q) = 2r + 2, so the tube-exit time is exactly 2r + 3, against the landed record's bracket [2r + 2, 4r + 3].
- QB5–QB8: EXTENDS(2r + 2, 2r + 2) on the periodic, cylinder, torus and d = 1 settings at their stated scopes.
- Part C (effective level): Π-V TRANSFERS; Π-M and Π-L UNDETERMINED; E-def NOT-COVERED.

"Does not establish" (REPORT §5): that nature's update is E1 or lies in 𝓛; anything about rules outside 𝓛; the existence or absence of effective, observer-level or emergent strings, flux tubes or gauge confinement.

**Disclosed deviations, kept as stated** (REPORT §0; #1556 c.7283687754, owner's words: "procedural deviations remain recorded"): the rev2.1 plan files reached the branch after the report commit, so commit history does not show rev2.1 predating the argument; rev2.1 differs from the approved rev2 only by three acceptance nits, and every verdict is the same under rev2. The bounded literature check was not made, so novelty is limited to the corpus.

Evidence layers: model-written; hand proof, exact hand evaluation and standard algebra; corpus inputs at the pin `73341899`; independent non-author model review. No computation and no Lean build. No premise is adopted. The REPORT's support-layer line ("not yet independently reviewed") was written before the result review.

## Exact contents and review history

| File | Commit | SHA-256 |
| --- | --- | --- |
| EVIDENCE.md | `f0947fb39b7a8957b2c2d721aeb8a6dfdc49b97f` | `9f73d74898ebffcfea648a73ac79cc4f5b1c062037cc873ba21d8f4159e819e0` |
| PLAN.md | `f0947fb39b7a8957b2c2d721aeb8a6dfdc49b97f` | `3c23c1fabc822432d78d5c45aa3876a4d94746fc71f178a672636b67d0456a18` |
| RESPONSE.md | `e29c73a6c36edd946d39981bc3383d3e30a33187` | `3375f35588e5ac579cf8c77b578a22ad64a7ba4cf9696eaf6ea73a0819e55643` |
| REPORT.md | `c21bc3c31a1216caf4d7c2d238abb38e9fc10612` | `d6ab23246a5e4c34e7edf0fad476c519f293d21b24ccbf930057e32f5da3f9b9` |

- Plan rev0 `2e47c161`: REVISE. Rev1 `63008b6d`: delta check REVISE. Rev2 `e29c73a6`: accepted with three non-blocking nits; rev2.1 at `f0947fb3` applies them.
- Report `2fe3469a`; independent result review; revision `c21bc3c3` for plan provenance and the review nits, mathematics and verdicts unchanged. The decision record #1556 c.7283687754 states acceptance at `c21bc3c3`.

The review is attested only by the writer (PLAN, RESPONSE and the REPORT's revision notes) and by the commit messages, and is stated in the recording session's summaries at #1556 c.7283687754 and #1556 c.7284223479; the owner's quoted words accept the result without naming the review. The review texts are not on GitHub (checked: PR #1666 comments, reviews and review comments; #1556; #914; #1169). A normal merge commit makes all six commits and their order reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Part A, T-EXACT(2r + 2), QB5–QB8 | Hand proofs with independent model review; independent mathematical verification beyond model review is outstanding for established-claim use. | [#1556][issue] | A retained independent non-model proof check, or a reviewed kernel formalization. |
| Novelty beyond the corpus | Literature check not made. | [#1556][issue] | A bounded literature search. |
| Part C: Π-M, Π-L, E-def | UNDETERMINED or NOT-COVERED. | [#1556][issue] | The native-to-φ map; separately authorized work. |
| Review texts | Held off the repository. | [#1556][issue] | Retrieval of the texts into a review record, or an owner decision that the owner records suffice. |
| REPORT §7 additions to the landed REPORT-r3 | Proposals only. | [#1556][issue] | A correction under §A.42 item 6 and §A.46, separately authorized. |

## Dependency trace (§A.42 item 8)

The pin is `main` at `73341899`; `main` at `111e5128` merges with the branch without conflict and the merge adds only this directory. REPORT §8 carries the record's own trace; each row is confirmed here.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Main, SM, GR lines and `iterate_dependsOnlyOn_ball` at `73341899`; REPORT-r3 and the #1245 record on `main` | Proposition A, A-sc, K7, Part C anchors | Support on `main`. |
| Plan rev2 `e29c73a6` and rev2.1 `f0947fb3` (blobs `f55ea479`, `add9158a`, `6595434e`, `8df32685`) | The decision rules executed | Support carried by this normal merge. |
| PR #1563 comments; #1169 c.7184808247, c.7185991140 | Standing of the landed record | Provenance. |
| #1558 findings (open Issue); REPORT-r3 §5.7 scripts | Operational-realization row, which records that no verdict addresses operational realization; spot checks | Context: no verdict or outcome row depends on them. |
| #1641 (OI-AOP-1) | Branch separation and concurrency (EVIDENCE X10) | Provenance. |
| Owner records #1556 c.7275954043, c.7282546438, c.7283687754; #914 c.7282543616 | Authority, acceptance | Provenance of authority. |

No claim rests on support off `main` once this merge lands.

## Owner decisions

Owner `amaybaum`, coordinating session, 2026-11-30, recorded at #1556 c.7283687754 (2026-11-30T15:50:40Z); quoted in part:

> All previously stated scientific qualifications and procedural deviations remain recorded. No physical premise is adopted through these acceptances.

The record states: "OI-STRING accepted at `c21bc3c3` … T-EXACT(2r+2) for the fixed-tube model under the report's stated hypotheses."

Preparation, owner `amaybaum`, recorded at #914 c.7428315943 (2026-12-05T00:30:07Z): "Batches B and C: proceed with preservation and correction preparation." and "Retain separate approval requirements for merges, closures and manuscript changes."

[issue]: https://github.com/amaybaum/incompleteness/issues/1556
[pr]: https://github.com/amaybaum/incompleteness/pull/1666
