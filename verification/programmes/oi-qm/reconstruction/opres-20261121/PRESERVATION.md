# Preservation of the OPRES research record

**Accountable issue.** [#1509][issue]. **Guiding pull request.** [#1511][pr], based on `main` and carrying #1508 (I3-SOURCE at `df520f3b`), whose record lands with it; its preservation is documented in the I3-SOURCE section below.

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its plan and history. The unit asks which additional physical operations or resources are necessary for OI's native dynamics to generate non-monomial quantum transformations. The Phase 1 obstruction record on `main` states rows P1-05 and P1-07 and parts of §0, §3.1 and §4 as conditional on this record.

**Goal link (§A.47).** #1169, O1 (native coherent-operation sourcing), as opened at #1169 c.7066166097 item 2: decides which resources are necessary, as distinct from possible routes.

## Result and evidence layer

From NOTE §0, reported per scope:
- **Representational scope** (Born form on the configuration basis): **OBSTRUCTION.** Theorem C: every protocol realizing a non-monomial unitary, exactly or within an explicit distance, contains an operation that creates coherence (not MIO-type) and one that detects coherence (not DIO-type), possibly the same one. Countable carriers; (I) on KIN.
- On measurable carriers, the detection half holds for a nonsingular bijection with C_V finite: Proposition D for a normal hidden state; Remark D′ with exactly one possibly non-normal hidden state, under the append conditions NOTE states. Singular bijections remain Conjecture D″.
- **Tightness:** one-bit teleportation (CC-1) realizes Hadamard with one imported creator and one imported detector.
- **Native status** (N as algebra, (I) on KIN, conditional on R-READ): OI's stated operations supply neither element.
- **Operational scope:** "no non-classical resource is shown to be necessary."
- **INCONCLUSIVE:** U2 (whether OI's ontology hosts a coherence detector and source) and U1′ (the measurable cases listed in NOTE §6).

Theorem C is NEW relative to the corpus and standard after Theurer et al. (NOTE §7). Productivity test (PLAN §4): met. The O1 restatement as a pair is an owner proposal in NOTE §8, approved with conditions at #1169 c.7066541026.

Evidence layers: model-written; exact algebra and paper argument (X, P); kernel theorems on `main` cited at their finite scope, not rebuilt; one numerical check of a construction run by the reviewer (c.7066342291 item 5), not retained; independent non-author model review. No premise is adopted. The NOTE header ("r3 has not been re-reviewed") was written before the reviews below.

## Exact contents and review history

| File | Commit | SHA-256 |
| --- | --- | --- |
| PLAN.md | `1f9269398783701376dc914c204ffbd3ef7f673b` | `faef6eb493fd73e4dc69e739f24dbc87b10fd4622a302f943ca7dc0858092524` |
| NOTE.md | `24702c1dcaf8e53b41d2b283643ae427ca91ee23` | `0a7d0f12754984982f81f261392213f630386fb518dadb4030d7770fc995653b` |

- PLAN at `1f926939`, before the derivation. NOTE r1 `35f0aa8a`: REVISE (#1511 c.7066342291). r2 `2138732b`: REVISE, narrow (c.7066421069). r3 `5a6b2a80`: CONFIRMED WITH NITS (c.7066452685); r4 `7669e511` applies the nit.
- Remark D′, separate reviewer: `7669e511` REVISE (c.7067475063); r5 `d59df8b3` REVISE (c.7067509378); r6 `58a91a77` CONFIRMED WITH NITS (c.7067531252).
- r7 `24702c1d` applies the four nits of c.7067531252 (NOTE.md only, +10/−9). Delta check by the independent preservation reviewer (PR #1511 comment 7432029532): nits only; no claim, hypothesis or scope changed.

A normal merge commit makes both records, their revisions and their order reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Lemma C, Theorems A′, B, C, Proposition D, Remark D′, CC-1 | Paper derivations with independent model review; independent mathematical verification beyond model review is outstanding for established-claim use. | [#1509][issue] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| The r7 nit edits (`58a91a77..24702c1d`) | Delta-checked by the independent preservation reviewer (PR #1511 comment 7432029532): nits only; no claim, hypothesis or scope changed. | [#1509][issue] | None beyond the model-review gap of the first row. |
| Operational-scope statements resting on Proposition U, BQ1 and D-W | Conditional on records not on `main` (#1504, #1498, #1506); listed as Assumed in NOTE §0. | [#1509][issue] | Landing those records under their own preservation decisions, or independent re-derivation. |
| R-READ, KIN | Named hypotheses. | [#1509][issue] | The configuration-algebra check authorized at #1169 c.7066541026, decision 1. |
| U1′, U2, Conjecture D″ | Open. | [#1509][issue] | Separately authorized work (Q-P2 planning only, #1509 c.7123392380). |

## Dependency trace (§A.42 item 8)

Corpus citations are against `main` at `df6da1c6`. The merge adds only `i3-source-20261121/` and `opres-20261121/`. I3-SOURCE's trace is in its section below.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| `Main:328`, `:338`; kernel identifiers of NOTE §1 at `df6da1c6` | Theorem A′, §5 membership | Support on `main`. |
| I3-SOURCE #1508 at `df520f3b` (CM-1 to CM-5, S1) | Theorem B's relation to S1 | Support carried by this merge (an ancestor of the head). |
| QOPS #1501 (READ, RES, P5, KIN) | R-READ, the ready-cell route | Provenance: R-READ is a named hypothesis stated in the note; no QOPS result is used. |
| Proposition U #1504; BQ1 #1498; D-W #1506 §4.3 | Operational scope (NOTE §6) | Support off `main`, closed by narrowing: listed as Assumed in NOTE §0 and stated here as conditional on records not on `main`. |
| Owner records #1169 c.7066166097, c.7066541026 | Authority; O1 restatement | Provenance of authority. |
| PR #1511 comments listed above | Review history | Provenance of model review. |

## I3-SOURCE (#1508), landed with this record

**Accountable issue.** #1507. **Scope.** The unit asks what counts as a genuine physical source for OI's quantum operations (GATE-A decision D5), by an independently justified criterion. Goal link: #1169, GATE-A decision D5. The Phase 1 obstruction record on `main` states three of its rows (P1-08, J-2 and J-3) as conditional on it.

**Result and evidence layer.** From NOTE §0 and §9, no independently justified sourcing criterion is found, and D5 stays open. Within that:
- **Lemma S1** ((I), layer X): a permutation dilation realizes a unitary channel Ad_W only if W is monomial, under assumptions (a)–(e) of NOTE §2.1. Countermodels CM-1 to CM-5 show which assumptions are load-bearing.
- **Proposition S2** ((I), layer X): under (b)–(e), the eigenvalues of a one-step unitary channel are roots of unity up to a global phase, for same-basis encodings of the whole visible space. Subspace and ancilla encodings are conjecture S2-sub. "No operational resource statement is established."
- **R-EX** is a representational condition, (I) on KIN, not a sourcing criterion. Lemma R2 is (I) on EP:79. Lemma O (operational indistinguishability inside a D-W-tot) is CONFIRMING.

Evidence layers: model-written; exact algebra and paper argument; kernel theorems on `main` cited, not rebuilt; independent non-author model review. No computation and no Lean build. No criterion, premise or extension is adopted. The NOTE header ("r2 is not yet re-reviewed") was written before the reviews below.

| File | Commit | SHA-256 |
| --- | --- | --- |
| i3-source-20261121/PLAN.md | `182eeb214636cfd4e836da139620882f33f05bec` | `d82a9206c9c895fc2146569af74ee278f3294d27721659e789e85029c6f5f5e8` |
| i3-source-20261121/NOTE.md | `df520f3be9f9be69059086b63347c13f24e1fcd3` | `7a64311273c74ef172c92df72e8b3af13cf7a716cbf192f3fe682055dbd1fce8` |

Reviews: PLAN committed at `182eeb21`, before the derivation. NOTE r1 `78209347`: REVISE ([#1508 c.7065934065][i3r1], addendum c.7065957850). r2 `c255d514`: CONFIRMED WITH NITS ([c.7066083871][i3r2]). r3 `df520f3b`, applying the nits: CONFIRMED ([c.7066107359][i3r3]).

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| S1, S2, CM-1 to CM-5, R1, R2, Lemma I | Paper derivations with independent model review; independent verification beyond model review is outstanding for established-claim use. | #1507 | A retained independent non-model proof check, or a reviewed kernel formalization. |
| Cells resting on BQ1, QOPS, Proposition U or D-W (C-CX; the C3 cells of NOTE §4; the D-W rows of Lemma O) | (I) on records not on `main`; not established here. | #1507 | Landing those records under their own preservation decisions, or independent re-derivation. |
| S2-sub | Conjecture, sketch only. | #1507 | A proof or counterexample. |
| D5 (a sourcing criterion) | Open. | #1507 | Separately authorized work. |

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| `Main`, `Sub`, `Meth` lines and kernel identifiers at `df6da1c6`; `Sub:249` at `e7ed439d` | S1′ (diagonal case); vintage of R-ST | Support on `main`. |
| GATE-A r5.6, #1503 at `fd3cb064` | Definitions I★, I★_st, T-SUB′ that the note analyses | Provenance: restated in the note; no GATE-A result is a premise. |
| BQ1 #1498 at `3269772a`; QOPS #1501 at `cd3672fa`; Proposition U #1504 at `31594967`; D-W #1506 at `66d1b8e9` | C-CX, the C3 cells, P5/RES, Lemma O's D-W instance | Support off `main`, closed by narrowing: each dependent cell is (I) on the cited record and stated as conditional on a record not on `main`. |
| #1510 (GA §2.4 typing points T1/T2) | None | Provenance. |
| Owner records #1169 c.7065620072, c.7065925731, c.7066166097 | Authority; scope | Provenance of authority. |
| Plan and NOTE at their commits | All results | Support carried by this normal merge. |

Owner `amaybaum`, recorded at #1169 c.7066166097 (2026-11-21T17:02:42Z); quoted in part:

> S1 and S2 are conditional representational restrictions. They do not prove that OI's native dynamics cannot implement quantum mechanics, and they do not identify a physically sourced operation that can.

## Owner decisions

Owner `amaybaum`, recorded at #1169 c.7066541026 (2026-11-21T17:31:05Z); quoted in part:

> OPRES is treated as a reviewed stopping point.

> No broader quantum-operational claim is authorized by these decisions.

Preparation, owner `amaybaum`, recorded at #914 c.7428315943 (2026-12-05T00:30:07Z); quoted in part:

> Batches B and C: proceed with preservation and correction preparation.

> Retain separate approval requirements for merges, closures and manuscript changes.

Retargeting, owner `amaybaum`, recorded at #914 c.7431835012 (2026-12-05T04:26:14Z), item 5; quoted in part:

> Approve retargeting #1511, carrying #1508, to main and preparing it for preservation.

Landing these records adopts no criterion or premise. The merge needs a separate recorded owner decision, recorded on the guiding pull request when given.

[issue]: https://github.com/amaybaum/incompleteness/issues/1509
[pr]: https://github.com/amaybaum/incompleteness/pull/1511
[i3r1]: https://github.com/amaybaum/incompleteness/pull/1508#issuecomment-7065934065
[i3r2]: https://github.com/amaybaum/incompleteness/pull/1508#issuecomment-7066083871
[i3r3]: https://github.com/amaybaum/incompleteness/pull/1508#issuecomment-7066107359
