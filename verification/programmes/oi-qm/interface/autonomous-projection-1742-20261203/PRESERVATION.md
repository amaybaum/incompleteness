# AUTOPROJ-1 (#1742): preservation note (AGENTS.md §A.46 item 8)

## 1. Record and scope

The directory holds the accepted plan (`PLAN.md`), its plan and result reviews (`PLAN-REVIEW.md`)
and the result (`RESULT.md`): necessary and sufficient conditions for exact and approximate
autonomous evolution of a fixed observation map `P` of a finite substratum, with controls K1-K9.

Result. For a bijection of a finite set, an exactly autonomous deterministic projection is a
bijection on the observed states; the argument uses only finiteness of the observed set and
surjectivity of the map ((a1)). Under any preparation, exact autonomy of the visible law is equivalent to invariance of
`ker P` on the reachable set, and the Markov property on the horizon `{0,…,2R_μ−1}` already forces
deterministic bijective steps; the horizon is sharp, and `R_μ` suffices for invariant preparations
((a2), (a2′)). Every apparent irreversibility of an exact visible law carries hidden-state dependence
at some order ((a4)). Two-sided bounds relate the one-step error to the maximal visible memory
((c1), (c4)). Under the uniform measure and the error `ε_perm` of the best bijective block rule (a
measure added at execution), approximate bijectivity holds within a factor 2 for equal blocks and
fails for unequal blocks ((c3)). The coarsest autonomous refinement is the kernel quotient `X/∼_∞` ((e1)).

Scope. Paper-only, at `D` = `0907679d79ab0dea95e8c17fb87e4632b206ce94`; finite `X` and exact
visible laws unless stated. Nothing here changes Main, the posit ledger or the status of
reversibility, and no link to quantum selection is claimed; the open question is stated in precise
form only.

## 2. Verification status

- Kernel-checked: only the cited kernel theorems (S4 `isPermMatrix_of_stochastic_inverse`; S11
  `itiRelInf_greatest_congruence`, `itiRelInf_evolve`, `quotPerm`; S7, with one unformalized step;
  `ctrlRel_greatest_congruence`
  in `ControlledQuotient.lean`), for their own statements.
- Cited paper proofs on `main`: S14 (A1-DS §3.3, an independently reviewed audit record), S2, S3,
  S6, S10 (Main).
- Paper derivations re-derived in independent review: every label `proved` in RESULT.md. The result
  reviewer re-derived each proof by hand, one direction at a time, and disputed none, so the optional
  exhaustive check E1 was not run (PLAN-REVIEW.md, result rounds `333cedc0` accept with nits and
  `82beaeb0` accept). None is kernel-checked.
- Reading-only: the mapping of (a4) onto the third sentence of H1 is a stated reading.
- Unchecked external citations: Kemeny-Snell §6.3, §6.4 and the textbook form of Fano's inequality;
  no statement rests on them.

Plan review: three rounds (`181150d3` revise, `1e0f9b8b` accept with nits, `9250b2ad` accept),
accepted PLAN.md SHA-256 `d76aac7b5081c1e3e764268d79090d112511305ce0c01dc60c46b785609bb88b`.
RESULT.md's standing line and its first open item describe the record before its result review;
the review's outcome is the one recorded in PLAN-REVIEW.md. The reviews are evidence of review, not
independent mathematical verification, and preservation establishes no claim (§A.46 items 1 and 8).

## 3. Remediation plan

This plan authorizes no work (§A.46 item 4); each obligation remains open until resolved.

| Gap | Current evidence level | Missing verification | Issue | Resolved by |
|---|---|---|---|---|
| Open question (quantum versus classical stochastic model size, RESULT.md §4) | precise form; well-posedness proved on paper | any result on the question | #1742 | an owner-authorized investigation, or an owner decision to leave it open |
| Sharpness of the constant 2 in `ε_perm ≤ 2ε₁`, equal blocks ((c3)) | upper bound proved on paper; K2 attains ratio 1 | a family attaining 2, or a better bound | #1742 | a reviewed example or proof |
| External citations (Kemeny-Snell; Fano) | unchecked; proofs given in the record instead | a check of the cited statements | #1742 | a citation check; no claim depends on it |
| `proved` labels | paper proofs re-derived in review | kernel formalization | #1742 | a separate owner-authorized Lean unit, if wanted |

## 4. Off-`main` reference trace (§A.42 item 8)

Checked with `git merge-base --is-ancestor` against `origin/main` = `0907679d`. Commits on this
branch become reachable from `main` only if the pull request lands with its history.

| Reference | Claim it is attached to | Class |
|---|---|---|
| `5ebe9b75f017` (execution base) | `Main:n` and S-rows read the same at it and at `D` | support on `main`: it differs from `D` only by PLAN.md and PLAN-REVIEW.md (`git diff --name-only`); the id is provenance |
| `181150d3`, `1e0f9b8b`, `9250b2ad`, `333cedc0`, `82beaeb0` | review rounds | provenance; the accepted texts are the files landing, SHA-256 matched |
| #914 comment 7369522074, owner approval | authority | provenance (authority); quote checked against the comment |
| #914 comment 7369522074, writer's note | recorded form of H1, to which the H1 verdict attaches | support on `main` through the verbatim quotation in PLAN.md §0.1, checked against the comment |
| S2-S11, S14, `ControlledQuotient.lean` | cited proofs | support on `main` (files at `D`) |
| advisor text (H1, H2, open question) | test objects | provenance; quoted, not premises |
| #1742; #1741; #1744; #1216; #1396 | accountable Issue; priority and H1's first clause; revision history; S13 and S19 context | provenance; S13, S16, S17 and S19 are not used |
| external result on bounded operators | plan §6 | provenance; not used |
| #914 comment 7370685285 (this file) | authority for this note | provenance (authority) |

No reference is support off `main`.

## 5. Rationale for preservation

The record is a substantive, nonredundant scoped result: exact and approximate conditions for an
autonomous observer-level description of a finite reversible substratum, which later owner decisions
on reversibility and on the observer interface require. Preparation is authorized by owner
`amaybaum`, given shortly before 2026-12-03T07:10Z and recorded at #914 comment 7370685285 (posted
2026-12-03T07:10:44Z): "Add the required preservation notes, remediation plans and off-main
reference traces under §A.46 item 8. Reuse existing verification and independent reviews. Minimize
additional procedural complexity." The same record states: "No new investigations, manuscript
changes, posit-ledger changes or merges are authorized yet." Merge needs separate owner approval
(§A.50 item 1).

## 6. Provenance

Accepted head `56a2feeabe51441b95e31bb1036beee22946a0fc`. RESULT.md SHA-256
`83fd9cdf76f2275304a19447532d32644bf71f8175555ca0098d1b0245142d55`; PLAN-REVIEW.md SHA-256
`9fdbb011817c81d920ee7f028e9eb2a12f47d1da267ab1bee429eff17e663696`.
