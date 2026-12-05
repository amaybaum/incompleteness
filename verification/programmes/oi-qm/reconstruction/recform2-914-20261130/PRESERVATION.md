# Preservation of the RECFORM-2 result

**Accountable issue.** [#914][issue]. **Guiding pull request.** [#1673][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its evidence review, plan and report. The unit assesses H-PH, a named candidate posit for the low-entropy initial condition, under the native rule: its record components and its mathematical, physical and empirical support levels. RECFORM-1 (#1662) is support for it; P8 (#1675) and BSM-2 (#1677) cite it; AOP-KIN on `main` cites it as provenance.

**Goal link (§A.47).** #914 (Foundational): nonequilibrium record formation; whether a low-entropy initial condition has physical motivation independent of the need to produce records (#914 c.7278823197, item 3).

## Result and evidence layer

REPORT §0: "**INCONCLUSIVE (line 7).**" The first open item is Q-W for H-PH(2) at T: a qualifying write (write tick t_w ≥ 1, not marker-only) at any p, and any write for 0 < |1 − 2p| < y*. "**Support: mathematical CONSISTENT-ONLY; physical F-1 PROVISIONAL (as a conserved density deficit), F-2 ABSENT, F-3 PROVISIONAL (formal reading), F-4 ABSENT, F-5 ABSENT; empirical OPEN.**"
- **Q-SF: FOUND.** H-PH(2, p) is the local limit, on fixed windows, of product Haar conditioned on a one-site macrostate at one tick: a reformulation, not an elimination.
- **Q-B: HOLDS-CONDITIONAL-ON-P8** for H-PH(2); SF-3 at T is CONDITIONAL-ON-P8.
- **Entropy density:** by cenv-screen D1 R3 the native rule conserves the entropy density of translation-invariant laws, so the low-entropy start splits into a permanent density deficit and a one-tick absence of correlations.
- Everything achieved is relocation class; nothing is sourced; H-PH is not empirically validated.

**Superseded conditional.** P8 was later refuted in its literal form (#1675, accepted at #914 c.7280723092). As the decision record #914 c.7280723092 states in its propagation note, Q-B and SF-3 "as worded carry no support"; restated, they hold conditional on diffusivity of F at T, which is undecided. This record is preserved as accepted and is not edited; the restatement is recorded in P8's record and at #914 c.7280723092.

Evidence layers: model-written; exact algebra and paper derivation; Pivato–Yassawi II confirmed online; independent non-author model review. No computation, enumeration, simulation or Lean. H-PH remains a provisional hypothesis, not an adopted posit. The REPORT's Status line ("awaiting independent non-author review") was written before the result review.

## Exact contents and review history

| File | Commit | SHA-256 |
| --- | --- | --- |
| EVIDENCE.md | `08a37b23cac232c90328f3c4025a9788ac8d8875` | `eda548c41166098b7076c545855ffe65ea40e279e39690afc3e710936c21956c` |
| PLAN.md | `08a37b23cac232c90328f3c4025a9788ac8d8875` | `66c32dfef9b209f45c0d5faa5f546f37bce8a7ff2824558a3f0f5a2292c29535` |
| REPORT.md | `6796a9c360996a577eae4396797f90a84dc192f2` | `9578c1fd330991cd6e5871963db6601ba1bf737e25876b17dbf7709e00bf42c2` |

- Plan reviews, recorded at [#914 c.7279512727][planrev]: rev0 `92e6afbd` REVISE; rev1 `6d451cae` ACCEPT-WITH-NITS (rev1.1 `063b6bca` applies them); rev1.2 first draft `c00ec5bc` REVISE; rev1.2 `45509b2a` ACCEPT-WITH-NITS; rev1.2.1 `08a37b23` applies the five nits.
- Report rev0 `ebfd7fb1`: REVISE (R1–R5, nits). Rev1 `249a5c6d`; `6796a9c3` applies the re-review nits.

The result-review verdicts are recorded in the REPORT's revision notes and commit messages and attested by the owner's quoted words ("Accept the reviewed result", #914 c.7279706105); their texts are not on GitHub (checked: PR #1673 comments, reviews and review comments; #914; #1169). A normal merge commit makes all nine commits reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Q-SF, the entropy-density finding, the support labels | Paper derivations with independent model review; independent verification beyond model review is outstanding for established-claim use. | [#914][issue] | A retained independent non-model proof check. |
| Q-B, SF-3 (stated conditional on P8) | As worded, no support; restated conditional on diffusivity of F at T, undecided. | #1059 | A proof or refutation of diffusivity at T (P8⁺ route); separately authorized work. |
| Q-W, Q-A2S, H, R | Open. | [#914][issue] | Separately authorized work; the follow-up is deferred until a physically motivated mechanism exists (#914 c.7279706105). |
| Result-review texts | Held off the repository. | [#914][issue] | Retrieval into a review record, or an owner decision. |

## Dependency trace (§A.42 item 8)

The pin is `main` at `77ae508d`; `main` at `111e5128` merges with the branch without conflict and the merge adds only this directory. REPORT §12 carries the record's own trace; each row is confirmed here.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| `papers/SM.md:296`, `:298`; cenv-screen D1 R3; Substratum, GR and ch18 lines; O-ACC2; BSM-1; MR-1 Lemma R; R1-INF Lemma 2 | Entropy density, controls, cited cells | Support on `main`. |
| PLAN and EVIDENCE rev 1.2.1 at `08a37b23` | Criteria and rule | Support carried by this normal merge. |
| RECFORM-1 rev 1 at `9ee5726e` (PR #1662), including A3-READ S3 | Preserved results, C-STAR, SF-3 at G, IC-B | Support off `main` until #1662 lands. **This pull request lands no earlier than #1662.** |
| Reviews at `92e6afbd`, `6d451cae`, `c00ec5bc`, `45509b2a`, `ebfd7fb1` | Plan revisions; report rev1 | Provenance. |
| Owner records #914 c.7278145390, c.7277927374, c.7278518855, c.7278823197, c.7279706105; #1245 c.7276768866, c.7277618675 | Authority; requirements; acceptance | Provenance of authority. |
| Pivato–Yassawi II; Penrose 1982 and EVIDENCE §4 literature | Q-B's route; context | External. |

## Owner decisions

Owner `amaybaum`, recorded at #914 c.7279706105 (2026-11-30T13:20:36Z); quoted in part:

> Accept the reviewed result at `6796a9c3`, including the INCONCLUSIVE verdict and all physical-support classifications.

> H-PH remains a provisional hypothesis, not an adopted OI posit.

Preparation, owner `amaybaum`, recorded at #914 c.7428315943 (2026-12-05T00:30:07Z): "Batches B and C: proceed with preservation and correction preparation." and "Retain separate approval requirements for merges, closures and manuscript changes."

Landing this record adopts no premise; H-PH is not adopted.

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[pr]: https://github.com/amaybaum/incompleteness/pull/1673
[planrev]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7279512727
