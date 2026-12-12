# Preservation of the OI-CARD K5 theorem record (#1037)

**Accountable issue.** #1037. **Guiding pull request.** #1779.

**Landing basis.** AGENTS.md §A.46 item 8. `THEOREM.md` restates the reviewed K5 all-horizon result of the OI-CARD records (on `main` through #1771) as a standalone theorem with a complete paper proof under the same hypotheses. The result is substantive and conditional. Its scope is stated in `THEOREM.md` §4. Its review is stated in §7.

**Goal link (§A.47).** #1037: whether the K5 all-horizon cell can be stated and proved as a standalone theorem within its reviewed hypotheses.

## Result and evidence layer

- **Theorem (a).** For the known second-order rule `x(t+1) = Dx(t) − x(t−1)` over `ℤ/q` on cubic tori, with a product preparation of site-law support `s ≥ 2` and a fixed window in an ℓ1-ball of radius `w`, equal all-horizon window laws of two torus members bound the other side: `L′ ≤ 2w + 4L^d log₂ q`.
- **Theorem (b).** `ℤ^d` is distinguishable from every torus. This is an application of standard facts.
- **Not covered.** No finite-horizon bound holds. Other rules, other tori and other preparations are outside the theorem (`THEOREM.md` §4).
- **Novelty.** Provisional: no source found states or implies (a). Literature access was limited, as stated in `THEOREM.md` §5.

Evidence layers: a model-written paper proof with one independent non-author mathematical review (CONFIRMED WITH CORRECTIONS; corrections applied at `79bafde534875dc1dab60c4b28e76835178e6ff9`). No computation, no Lean build, no manuscript change. No premise is adopted. Nothing in this record is an established claim (§A.46 item 1).

## Exact contents and review history

| File | Commit | SHA-256 |
| --- | --- | --- |
| THEOREM.md | `79bafde534875dc1dab60c4b28e76835178e6ff9` | `3e65233176a5242369b4142e1790434c4fee32f6590f587a1701d9a9cec65d2e` |

- `d5b0349cb240ab8d2eaa78d1a7d02767a4516cd1`: the first draft, reviewed: CONFIRMED WITH CORRECTIONS (no blocking finding, 3 corrections, 1 landing condition). `79bafde5` applies the corrections. The landing condition is met: the Stage files at `3d0b7089fd76c82dee576ef806cfb9619e0a4388` are reachable from `main` through #1771.
- The verdict and applied corrections are stated in `THEOREM.md` §7 and on #1779; the full review text is not retained in the repository or on GitHub.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Theorem (a) and (b) and their proof | Paper proof with one independent model review; independent verification beyond model review is outstanding for established-claim use. | #1037 | A retained independent non-model check, or a kernel proof (Lean is not authorized). |
| Novelty of (a) | Provisional; three of four primary sources not read in full. | #1037 | Full-text reading of Morris–Ward, Hedlund and Shereshevsky–Afraimovich. |
| Full review text | Not retained; verdict recorded in `THEOREM.md` §7 and on #1779. | #1037 | Retrieval into a review record, or an owner decision. |

## Dependency trace (§A.42 item 8)

The branch merges with `main` without conflict and adds only this directory.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| OI-CARD records at `3d0b7089fd76c82dee576ef806cfb9619e0a4388` (`STAGE1.md`, `STAGE2.md`, `PLAN.md`, `STAGE4-K5.md`, `STAGE4-FULLTEXT.md`) | Hypotheses, arguments C–G, scope, literature | Support on `main` (through #1771). |
| `papers/Main.md` at `47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2` | The selected update | Support on `main` (ancestor of `main`). |
| Record commits `d5b0349c`, `79bafde5` | The theorem and its review | Carried by this normal merge. |
| Published literature (`THEOREM.md` §5) | Novelty assessment | External; access levels as stated. |

No claim in this record rests on support off `main` once this merge lands.

## Owner decisions

Development and review, owner `amaybaum`, 2026-12-05, WP-2 writer session chat (no GitHub comment); quoted in `THEOREM.md`, Standing.

Merge, owner `amaybaum`, 2026-12-05, WP-2 writer session chat (no GitHub comment); quoted:

> Merge #1779 at its reviewed corrected head `79bafde5`, subject to green CI, preservation of approved content and post-merge main CI confirmation.

Landing this record adopts no premise and establishes no claim.
