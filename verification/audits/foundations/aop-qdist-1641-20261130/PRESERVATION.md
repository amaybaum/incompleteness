# Preservation of the AOP-QDIST-1 result

**Accountable issue.** [#1641][issue]; related #914. **Guiding pull request.** [#1665][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its evidence review, plan, response and report. For a closed list of candidate conditions, the unit asks which physically justified condition distinguishes quantum non-additivity from classical incomplete access, under the composition rule R-PROD (primary benchmark) and R-FREE (comparison). AOP-KIN on `main` cites it as provenance (#914 c.7288634897).

**Goal link (§A.47).** #1641 (OI-AOP-1), building on AOP-COUNT-1 (#1642), as authorized at #1641 c.7275952467; it bears on #914 rows 5, 7, 8 and 9 and #1169 Comp-1.

## Result and evidence layer

REPORT §5: "**Verdict line.** INCONCLUSIVE under both R-PROD and R-FREE, at M-GNC (Q3, J2 route (c) not met). No physically justified distinguisher was found on the closed list."
- On the closed list, no operational single-system condition separates quantum non-additivity from classical incomplete access; Node 0's classical model reproduces the single-system statistics exactly.
- The separating conditions M-GNC, M-FIN, C-D1 (d ≥ 3), M-KS (d ≥ 3) and M-LG are model-level; each separates, and none has a justification route (OPEN at Q3).
- Under R-PROD, C-FG (the five completion conditions jointly) is DISTINGUISHES-BUT-ASSUMED, conditional on reading R-LOC, and rests on Bell's theorem; the outcome is the same without R-LOC.

REPORT §11 classifies the result as a gem (NEW) on the grounds it lists. REPORT §12 lists what is not established, including any impossibility beyond the closed list ("INCONCLUSIVE is not a no-go") and that AOP-COUNT-1 is established. R-PROD is a comparison benchmark, not an OI premise (#1641 c.7276796655).

Evidence layers: model-written; paper derivation and exact algebra; published theorems with confirmed records; kernel facts cited by name at the pin `73341899`, not rebuilt; independent non-author model review ([c.7432013078][rev], ACCEPT at `354be70e`). No computation or Lean build. No premise is adopted. The REPORT's Status line ("awaiting independent non-author review") was written before the result review.

## Exact contents and review history

| File | Commit | SHA-256 |
| --- | --- | --- |
| EVIDENCE.md | `6d8c197c77bf83796a4464d5caf87c7500a1cd6b` | `c2ed556553c6b1068a5681ffed2a479bdfc05d68fee4494729e28b9e63fb0292` |
| PLAN.md | `6d8c197c77bf83796a4464d5caf87c7500a1cd6b` | `91bd40732b454053a7e1b72177e017a54b143ce8ff084e64933e41903cca76e4` |
| RESPONSE.md | `6d8c197c77bf83796a4464d5caf87c7500a1cd6b` | `4eeb5bd73aafa247170786b4accecd2c79fde2f7ccd6e8a875e52df8c680c8cb` |
| REPORT.md | `354be70ea3d065db34787f4a7a910fb1fbed6ffd` | `639dd99e4387fe4b753e63067f791b9301a54a1a22be457c057478831a238968` |

- Plan rev0 `b1910d5a`: REVISE (eleven required changes). Rev1 `d883464c`: re-review REVISE (R1–R6). Rev2 `75a96996`: delta check REVISE (Q-1, nits). Rev3 `6d8c197c`: accepted and approved for execution (#1641 c.7276796655).
- Report r0 `f9f7bbcf`: REVISE (R1–R5, nits). r1 `c4ed0db2`; re-review with nits; `354be70e` applies the re-review nits ("No verdict or class changes").

The reviews of the plan revisions and of report `f9f7bbcf` and `c4ed0db2` are recorded in RESPONSE, the REPORT's revision notes and the commit messages; their texts are unavailable (not on GitHub; checked: PR #1665 comments, reviews and review comments; #1641; #914; #1169). The independent non-author result review of `354be70e` itself is recorded at [#1665 c.7432013078][rev] (2026-12-05T04:40:06Z): **ACCEPT**, INCONCLUSIVE preserved; it rechecked the plan blob, the control figures, the first-match rule, the key arguments and the cited lines at the pin, and found that `c4ed0db2..354be70e` only narrows a claim. It resolves the review condition of the owner's acceptance. A normal merge commit makes all seven commits reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Owner condition: independent acceptance of exactly `354be70e` | Met: [c.7432013078][rev] ACCEPT; the owner accepted that review (#914 c.7432401153). | [#1641][issue] | None. |
| Node 0, the candidate classes, C-FG under R-LOC | Paper derivations with independent model review; independent verification beyond model review is outstanding for established-claim use. | [#1641][issue] | A retained independent non-model proof check. |
| M-GNC, M-FIN, C-D1, M-KS, M-LG justification routes | OPEN at Q3. | [#1641][issue] | A published derivation of generalized noncontextuality from an independently supported principle; separately authorized work. |
| Texts of the earlier reviews (plan revisions; `f9f7bbcf`, `c4ed0db2`) | Unavailable; their verdicts are recorded in RESPONSE, the revision notes and the commit messages. | [#1641][issue] | Retrieval into a review record, or an owner decision. |

## Dependency trace (§A.42 item 8)

The pin is `main` at `73341899`; `main` at `e720532a` merges with the branch without conflict and the merge adds only this directory. REPORT §9 carries the record's own trace; each row is confirmed here.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Main:48, :62, :364, :420, :496, :574, :582; Substratum:344; the Lean modules cited | Q4 readings, kernel facts, native placement | Support on `main`. |
| PLAN and EVIDENCE at `6d8c197c` (blobs `1f89ebf9`, `c0ef2fbb`) | Governing rule and evidence | Support carried by this normal merge. |
| AOP-COUNT-1 `cf6b2a0c` (PR #1642; plan `d65f79c4`, `45807320`; blobs `c1e1e13f`, `e4e0d0c1`) | P-COUNT, priority only | Provenance; no verdict uses it; K1 and K2 are re-derived. |
| E3-VOL plan `20857efd` (PR #1661) | Labels for the readings of E3 | Provenance (EVIDENCE R6). |
| PR #1670 (merged at `77ae508d`) | Scope of the §A.29 bullet | Provenance. |
| Owner records #1641 c.7275952467, c.7276796655; #914 c.7278823197, c.7288634897; #1245 c.7272956920 | Authority, OQ-1, acceptance, E3 deferral | Provenance of authority. |
| Published literature (REPORT §3) | Q1–Q3 answers | External published support. |

No claim rests on support off `main` once this merge lands.

## Owner decisions

Owner `amaybaum`, recorded at #914 c.7278823197 (2026-11-30T12:42:58Z), item 6; quoted:

> OI-AOP-1 — Accept the result at `354be70e`, provided independent review has accepted that exact revision. Preserve its INCONCLUSIVE verdict.

Review acceptance, owner `amaybaum`, #914 c.7432401153 (2026-12-05T05:08:30Z); quoted:

> Accept #1665's completed independent review, retaining its INCONCLUSIVE verdict. Prepare its preservation decision.

Preparation, owner `amaybaum`, #914 c.7428315943 (2026-12-05T00:30:07Z): "Batches B and C: proceed with preservation and correction preparation." and "Retain separate approval requirements for merges, closures and manuscript changes."

Landing this record adopts no premise; R-PROD and R-LOC are not adopted. The merge needs a separate recorded owner decision, recorded on the guiding pull request when given (§A.46 item 8).

[issue]: https://github.com/amaybaum/incompleteness/issues/1641
[pr]: https://github.com/amaybaum/incompleteness/pull/1665
[rev]: https://github.com/amaybaum/incompleteness/pull/1665#issuecomment-7432013078
