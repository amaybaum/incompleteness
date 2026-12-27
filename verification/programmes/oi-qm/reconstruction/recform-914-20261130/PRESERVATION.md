# Preservation of the RECFORM-1 result

**Accountable issue.** [#914][issue]; related #1363, #1059 and #1112. **Guiding pull request.** [#1662][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its evidence review, plan, the A3-READ reading and the report. The unit asks whether the native rule, under target-independent initial laws, has the record components write, hold, read and renewal, and which hypotheses of Pivato–Yassawi and Kari–Taati it meets. RECFORM-2 (#1673), P8 (#1675) and BSM-2 (#1677) build on it; AOP-KIN and A5-PHYS on `main` cite it as provenance.

**Goal link (§A.47).** #914 (Foundational): nonequilibrium record formation for O-ACC and O-INS, and the A3 routing for #1059 part (b).

## Result and evidence layer

REPORT §0: "**INCONCLUSIVE (line 9). A3 undecided (row B); R6 out of scope.**" The first open step is IL-2 at T: the write W at the robust grade for p ∈ (p*, 1 − p*) ∖ {1/2}. Decided:
- **Exact write** NOT-ACHIEVED for every admitted law whose window marginals have full support (Theorem E1).
- **Robust write** ACHIEVED for IL-2 at T, at write tick 0, for |1 − 2p| ≥ y* (y* ∈ (0.519, 0.520)), and for IL-3 at T when one side meets that bound; its consumption condition W3 is met only through a self-excluding marker bit.
- **Resource P** NOT-ACHIEVED along IL-2 and its IL-4 trajectories (Theorem P1).
- H, R and N are open at every value for every class. Every positive found is a write at the instant of a posited low-entropy start; it is relocation class and not sourced.

A3-READ routes A3 to row B; its named step "P8 at T" was later refuted in its literal form by P8 (#1675) and superseded by the diffusivity target (#914 c.7280723092). This record is not edited for that. W3 is applied as preregistered; its weakness is an assumption-watch marker only (owner guidance, #1245 c.7277618675).

Evidence layers: model-written; exact algebra, paper derivation and hand arithmetic; arXiv full texts confirmed online for A3-READ; independent non-author model review. No computation, enumeration, simulation or Lean. No premise is adopted. The Status lines of REPORT and A3-READ ("awaiting independent non-author review") were written before the reviews below.

## Exact contents and review history

| File | Commit | SHA-256 |
| --- | --- | --- |
| EVIDENCE.md | `4b400a702cec08222fa3f1abe6671138eebfce33` | `f0de6f6676a8a6b65c2fcb175f4555b8a8b60f8e820d2b2ad4716fbf8e889cb9` |
| PLAN.md | `679c20a11f6eea3e5a20eb0754db131b77a5e1a0` | `12a18328008a72b150bb29eb66347baeb48df1d0b1033c6ddf5569239cd0600a` |
| A3-READ.md | `04d3a3c5b5555a14d9b4cbb935e2882ef7a4bb66` | `a28b7e31d78e8e349e68579451f719be71608fca95cd124d47ef11e2c8ca44a7` |
| REPORT.md | `9ee5726e9b95e5ba29d104c961fdc88d27c4a7ba` | `43a4d19e1d2d44537c5136ce68041cb2d9a13cea863a505c37a8d4d816aadf9b` |

- Plan rev0 `70dde941`: REVISE (RC-1 to RC-11, N1–N9). Rev1 `1c1b3e4f`; `4b400a70` applies the re-review items (accepted); `679c20a1` applies the three wording fixes of the acceptance at the start of execution.
- Report rev0 `24dbc8ea`: REVISE (four required changes and nits). Rev1 `04d3a3c5`, and `9ee5726e` recording the W3 guidance: the targeted re-review accepted rev1 (#914 c.7277927374).

The review verdicts are recorded in the files' revision notes and attested by the owner's quoted words ("Accept the independently reviewed results", #914 c.7277927374); the review texts are not on GitHub (checked: PR #1662 comments, reviews and review comments; #914; #1169). A normal merge commit makes all seven commits and their order reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Theorems E1, P1, Prop. W2, Lemma H0 and the controls | Paper derivations with independent model review; independent verification beyond model review is outstanding for established-claim use. | [#914][issue] | A retained independent non-model proof check, or a reviewed kernel formalization. |
| Robust write for 0 < \|1 − 2p\| < y*; H, R, N | Open. | [#914][issue] | Separately authorized work. |
| A3 (row B); diffusivity of F at T | Undecided. | #1059 | Separately authorized work (P8⁺ route). |
| Review texts | Held off the repository. | [#914][issue] | Retrieval of the texts into a review record, or an owner decision that the owner record suffices. |

## Dependency trace (§A.42 item 8)

The pin is `main` at `73341899`; `main` at `111e5128` merges with the branch without conflict and the merge adds only this directory. REPORT §12 carries the record's own trace; each row is confirmed here.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| O-ACC2 (G0, T2, T4, C8), BSM-1 K-½, MR-1 Lemma R, `papers/SM.md:296`, `:298`, `papers/Substratum.md:58`, `:407` | Controls; cited cells | Support on `main`. |
| PLAN and EVIDENCE at `679c20a1`; A3-READ | Criteria, decision rule, row B | Support carried by this normal merge. |
| Review of rev0 at `24dbc8ea`; the rev0 plan-review construction | Rev1 corrections; C3 | Provenance; re-derived in the report. |
| Owner safeguard and R1 guard (relayed) | Four-component scoring; relocation labels | Provenance; their GitHub records were not located; no result rests on them. |
| Owner records #914 c.7272089508, c.7275947983, c.7276608775, c.7277927374; #1245 c.7277618675 | O-ACC2 authorization; planning authorization; authority; acceptance; W3 guidance | Provenance of authority. |
| arXiv full texts (Pivato–Yassawi I and II, Kari–Taati, Taati) | A3-READ; C4a | External, confirmed online. |

No claim rests on support off `main` once this merge lands.

## Owner decisions

Owner `amaybaum`, recorded at #914 c.7277927374 (2026-11-30T12:05:19Z); quoted in part:

> Record-formation rev 1 (`9ee5726e`): Accept the independently reviewed results and the INCONCLUSIVE verdict.

> One important scientific safeguard: failure to prove P8 must not be interpreted as evidence that convergence to Haar fails. It would leave the question unresolved.

Preparation, owner `amaybaum`, recorded at #914 c.7428315943 (2026-12-05T00:30:07Z): "Batches B and C: proceed with preservation and correction preparation." and "Retain separate approval requirements for merges, closures and manuscript changes."

Landing this record adopts no premise. It lands before RECFORM-2 (#1673) and P8 (#1675), which cite it as support.

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[pr]: https://github.com/amaybaum/incompleteness/pull/1662
