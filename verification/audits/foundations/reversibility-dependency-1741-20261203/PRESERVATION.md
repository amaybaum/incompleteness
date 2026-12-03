# REV-DEP (#1741): preservation note (AGENTS.md §A.46 item 8)

## 1. Record and scope

The directory holds the accepted plan (`PLAN.md`), its plan and result reviews (`PLAN-REVIEW.md`)
and the result (`RESULT.md`): a classified census of 54 OI results by the condition their strongest
proof needs in place of bijectivity of the substratum map, with controls, recovery notes, a
finite-horizon versus all-time analysis and propagation proposals.

Result. On a finite carrier, bijectivity on the eventual image with initial support in it (W2)
preserves every row of class (a) or (c); the recurrence family H12 needs only identity return (W4).
Six statements about the full carrier or its permutation operator need bijectivity (class (b)). The
thermal rate ratio needs coarse-compatible time reversal beyond bijectivity (R17); R16c needs a
fibre-count condition, and R28a uses double stochasticity with its minimal condition open. The all-time obstruction for
a non-periodic target needs finiteness and bijectivity together; finiteness alone excludes only
targets that are not eventually periodic. Bijectivity gives information-level retention but not
persistence of a specified record to readback (R14).

Scope. Paper-only, at `D` = `0907679d79ab0dea95e8c17fb87e4632b206ce94`. Every weakening is a
proposal; no premise, manuscript, Lean module or posit-ledger entry changes, and nothing here
retires, weakens or adopts reversibility. Book chapters were read only as mirrors.

## 2. Verification status

- Kernel-checked: only the statements of the cited kernel theorems (for example `S_imp_D`,
  `D_imp_Qfb`, `pIndivisible_of_identity_return_of_overlap`, `rootedMap_periodic`,
  `pper_has_responseRealization`, `leapEquiv`), which remain stated for bijections.
- Mechanical scan C1: recipe, script digest and expected output digest in RESULT.md §1.3; its inputs
  are Lean modules unchanged from `D`. The result reviewer re-ran it and matched the digest.
- Paper derivations checked in independent review: the controls, every (b), (e) and (d1) row, the
  physical-necessity tags and each "statement stronger than its proof" flag (PLAN-REVIEW.md, result
  rounds 1-2, `0e86fe47` revise, `ba746da3` accept with nits).
- Reading-only: the (a), (c) and (c′) weakenings classified on reading (RESULT.md §11).
- Unchecked external citations: none used.

Plan review: three rounds (`bcf97b87` revise, `ee148f47` revise, `0a1b343f` accept with nits),
accepted PLAN.md SHA-256 `96f80a68e9a2d35bff4dc3620019d4b673704bfa0c44d4e6746f101d1e781d1f`. The
reviews are evidence of review, not independent mathematical verification, and preservation
establishes no claim (§A.46 items 1 and 8).

## 3. Remediation plan

This plan authorizes no work (§A.46 item 4); each obligation remains open until resolved.

| Gap | Current evidence level | Missing verification | Issue | Resolved by |
|---|---|---|---|---|
| (d2) rows R24-RIGID, R25, R26, R29 | bijective proofs; no counterexample attempted to completion | a weakening proof or a counterexample to dropping bijectivity | #1741 | a reviewed proof or counterexample per row |
| R28a, hidden-influence clause | paper derivation from double stochasticity; W4 without uniform prior refuted by hand | minimal sufficient condition | #1741 | a reviewed proof under a weaker condition, or a counterexample |
| H12-6m without fibrewise injectivity | candidate sketch, unreviewed | proof or counterexample | #1741 | a reviewed derivation |
| Eventually-periodic analogue (§5) | paper sketch, both directions checked and found correct in the independent result review (PLAN-REVIEW.md); RESULT.md §5 and §11 were written before that review and still call it unreviewed | a complete written proof; no kernel statement | #1741 | a written proof landed on `main`, or a kernel statement |
| (a), (c), (c′) weakenings read on paper | paper derivation, reading-only | independent review; kernel statements are bijective only | #1741 | per-row review; a Lean generalization of `Realization` would be a separate owner-authorized unit |
| Main:654 open questions (a), (b) | recorded, not classified | classification | #1741 | owner-scoped follow-up |
| Manuscript proposals (RESULT.md §4, §8) | proposals | owner decision | #1741 | a recorded owner decision |

## 4. Off-`main` reference trace (§A.42 item 8)

Checked with `git merge-base --is-ancestor` against `origin/main` = `0907679d`. Commits on this
branch become reachable from `main` only if the pull request lands with its history.

| Reference | Claim it is attached to | Class |
|---|---|---|
| `831851314ac1` (execution base) | `Main:NN` line references hold at it | support on `main`: it differs from `D` only by PLAN.md and PLAN-REVIEW.md (`git diff --name-only`); the id is provenance |
| `bcf97b87`, `ee148f47`, `0a1b343f`, `0e86fe47`, `ba746da3` | review rounds | provenance; the accepted texts are the files landing, SHA-256 matched |
| branch `research/reversibility-dependency-1741-20261203` | execution location | provenance |
| #914 comment 7369522074 | authorization, quoted | provenance (authority); quote checked against the comment |
| #914 comment 7368655666 | H8 definition (PLAN.md §10.2) | support on `main` through the verbatim quotation with author and time, checked against the comment |
| #1480 (POSIT-MIN) | F1, F5, A2.5 cross-references | support on `main`: `posit-min-1480-20261201/PM-RESULT.md` |
| `a1-09`, `a1-10`, `a1-p8` records | census inputs, R24-HIST | support on `main` (files on `main`) |
| #1741; #1735, #1736 | accountable Issue; holds named in the authority | provenance |
| sourcing audit Stage 1; advisor first-pass table | motivation; seed hypotheses H1-H13 | provenance; each row re-derived from Main lines |
| #914 comment 7370685285 (this file) | authority for this note | provenance (authority) |

No reference is support off `main`.

## 5. Rationale for preservation

The record is a substantive, nonredundant scoped result: a per-result map of what OI's statements
need from reversibility, which later owner decisions on whether reversibility stays a foundational
commitment or a conditional assumption require. Preparation is authorized by owner `amaybaum`,
given shortly before 2026-12-03T07:10Z and recorded at #914 comment 7370685285 (posted
2026-12-03T07:10:44Z): "Add the required preservation notes, remediation plans and off-main
reference traces under §A.46 item 8. Reuse existing verification and independent reviews. Minimize
additional procedural complexity." The same record states: "No new investigations, manuscript
changes, posit-ledger changes or merges are authorized yet." Merge needs separate owner approval
(§A.50 item 1).

## 6. Provenance

Accepted head `2184773937951c4a6e2b0470cbdc5214bd5ced48`. RESULT.md SHA-256
`d6e3ae72a5329489b7e578f2bdf24c3fc88e43961545d816ccf8fdb32591a622`; PLAN-REVIEW.md SHA-256
`234a3c4280c3ed95b0bae451101b264028924528041c221e5d2f2ef886148691`.
