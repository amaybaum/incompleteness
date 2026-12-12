# Preservation of the E3-VOL Stage 0′ memo

**Accountable issue.** [#1245][issue]. **Guiding pull request.** [#1661][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the accepted plan and the reviewed Stage 0′ justification memo on which the owner's decision N rests (#1245 c.7276768866). Decision N is cited on `main` by later records (for example GRAV-PHYS and ENERGY-INV). Stages 1–5 of the plan are not authorized, and the record contains no execution beyond Stage 0′: it is a stopping point, not a consumer classification.

**Goal link (§A.47).** #1245 (High), as stated in MEMO: informs, and does not take, the owner's answer to Q-E3, namely what each candidate reading of E3 physically states, for which object, and how far the cited sources justify it.

## Result and evidence layer

MEMO §5 classifies eleven options for reading E3 (`papers/Substratum.md:82`). Every option is open on the evidence except R-Em, which is "justified only conditionally, under FMW's or BCFM's hypotheses carried into the conclusion" and reaches no substratum object; option N ("no option currently sufficient") is reachable. The memo selects no reading and makes no recommendation (MEMO §10).

MEMO §6 records six findings for the owner. Findings 1 (Substratum:82) and 5 (the Main:883 citation) were corrected on `main` through PR #1669 (merged 2026-11-30T12:06:30Z) under #1245 c.7276768866. Finding 6 (SM:46, Main:48 and GR:589 against ch07:61) was resolved on `main` by PR #1669 (SM:46, GR:589) and by commit `ddbb27c6` (ch07:61, under the owner's motivation policy of #1245 c.7277618675). The memo is not changed by them.

Owner decision on the memo (#1245 c.7276768866): adopt N and select no E3 reading; "E3 remains a named, unjustified posit, not an established consequence of OI"; "This decision does not establish that E3 is false."

Evidence layers: model-written; paper-level reading of the corpus at `main` `73341899` and of the literature at the levels MEMO §8 records (several sources at abstract level only); hand arithmetic; independent non-author model review. No computation, enumeration or Lean build. No reading or premise is adopted. MEMO's Status line ("rev1 is unreviewed") was written before the delta check recorded below.

## Exact contents and review history

| File | Commit | SHA-256 |
| --- | --- | --- |
| EVIDENCE.md | `20132a87094499bff857c95cfcbcae453d888c6f` | `aecd2fa18363461f35ac527aa9678d195375bdfec4d10b23bc0e6c97363ebfc3` |
| PLAN.md | `20132a87094499bff857c95cfcbcae453d888c6f` | `ed2455d0f582b10207ca4ab7a3c97ab52350c9ba98288f73e51cc289d13ad74e` |
| stage0/MEMO.md | `572f5f79b9054d95bccd9b75c9eff9b0ef5fd2da` | `695ccb0beec14bd3d1bffaf179d654471a93f356bddd38ae621ce33ca8b628b3` |
| stage0/RESPONSE.md | `39a392dfa6da4ca0207a6b1f67baf87b1bea3735` | `07ba3fc31326fc02985a953bb130df5c60f7057d292fb9952fe1da7973b1d9c3` |

- Plan rev0 `20857efd`: REVISE (13 required changes, 10 nits). Rev1 `f6f02018`; rev2 `20132a87` applies the two remaining items of the re-review: the accepted plan.
- Memo rev0 `2b15152f`: REVISE (three required changes, eight nits). Rev1 `39a392df`: delta check ACCEPT-WITH-NITS. `572f5f79` applies its three wording nits.

The review verdicts are recorded in PLAN, MEMO, RESPONSE and the commit messages, and attested by the owner's decision, which refers to "the reviewed memo" (#1245 c.7276768866), and by that record's summary; MEMO §9 states that the review texts are held off the repository. Checked on GitHub: PR #1661 comments, reviews and review comments; #1245; #914; #1169. A normal merge commit makes the plan, memo revisions and their order reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| The option classifications and the R-Em conditional justification | Paper reading with independent model review; independent verification beyond model review is outstanding for established-claim use. | [#1245][issue] | A retained independent non-model check of the source readings, first-hand for the abstract-level sources. |
| E3's reading; an admissibility criterion or probability law | Open (decision N). | [#1245][issue] | An owner decision on Q-E3 following separately authorized work; Stages 1–5 unauthorized. |
| MEMO §6 findings 2–4 (object of V; A1-DS not listed; the `Finiteness.lean` docstring) | Recorded; not corrected on `main`. The docstring change is not authorized (#1245 c.7276768866). | [#1245][issue] | Separately authorized corrections. |
| Review texts | Held off the repository. | [#1245][issue] | Retrieval of the texts into a review record, or an owner decision that the owner record suffices. |

## Dependency trace (§A.42 item 8)

The pin is `main` at `73341899`; `main` at `111e5128` merges with the branch without conflict and the merge adds only this directory. MEMO §9 carries the record's own trace; each row is confirmed here.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Corpus lines at `73341899`; A1-DS; `a1exit-evidence-20261130/scientific-delta-final-d2c8d803.md` | The text under question; findings 2–4 | Support on `main` (the file named by `d2c8d803` is on `main`; the name is a label, not a cited commit). |
| Plan and evidence at `20132a87` | The Stage 0′ specification | Support carried by this normal merge. |
| A1-DS links to PR #1354 review comments | Within A1-DS | Provenance. |
| PR #1564 (merged, `6c970356`) and H-BD REPORT-r5 | The E3-VOL assumption-watch source | Support on `main`. |
| Owner records #1245 c.7276206430, c.7276768866 | Authorization; decision N | Provenance of authority. |
| PR #1669 (merged, `1e9d28dc`) and commit `ddbb27c6`, under #1245 c.7277618675 | Later corrections of findings 1, 5 and 6 | Provenance: on `main`; no claim of the memo uses them. |
| External literature (MEMO §8) | Option statuses | External, at the levels recorded. |

No claim rests on support off `main` once this merge lands.

## Owner decisions

Owner `amaybaum`, recorded at #1245 c.7276768866 (2026-11-30T11:15:23Z); quoted in part:

> Approved. Adopt N ("no option currently sufficient") and select no E3 reading.

> This decision does not establish that E3 is false. It establishes that its justification remains insufficient.

Preparation, owner `amaybaum`, recorded at #914 c.7428315943 (2026-12-05T00:30:07Z): "Batches B and C: proceed with preservation and correction preparation." and "Retain separate approval requirements for merges, closures and manuscript changes."

Landing this record adopts no reading of E3 and authorizes no further stage.

[issue]: https://github.com/amaybaum/incompleteness/issues/1245
[pr]: https://github.com/amaybaum/incompleteness/pull/1661
