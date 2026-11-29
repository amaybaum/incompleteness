# Q7 corrections: finding → record trace (DRAFT, not adopted)

Authority: owner decision Q7, #1477 comment 7254375471 (`amaybaum`, 2026-11-29T10:21:04Z). It approves the correction
unit "in full, strictly within the adjudicated scope": "the sites B to F of `review.md`; the 14 upheld entries of
`review-s1-list.md`; Structure:377; their direct FULL mirrors. That includes re-cuts of D243 and D202/D203." It defers
the Computation:17 P vs NP overclaim to a separate Issue. H = `feca0cd4368d8845ea9570f77844df19098b81d8`.

Source of the findings and of every wording below: the adjudication on `tools/a1-evidence-reviews-20261128` at
`6db06c47ee7ffcb920ef358fab81a4a56b57d6ce`, `evidence/reviews-20261128/adjudication-4620565c/`:

- `review.md`, sha256 `c6432c3e11701f2e1fc6aea654023a967a3fe8b44c8e71fcf1f2749edcc4a733`, sites A–F;
- `review-s1-list.md`, sha256 `af234b553d747a5c5fc77c9d726714b156dfb3d9ce8b2933108c3435a3aeb073`, entries 1–26 and
  "Related lines not in the classifier's list".

Both digests equal those of the Q7 record. The adjudication gives its line numbers in X (H with the 432 records of
`edits.json` applied); the records give the line at H, and the table names both where they differ.

Goal link (§A.47): A1 retirement (#1169, #1477). These records decide whether the edit set states finiteness only as
the scope of a finite class, construction or result, or as the condition H-count, at the adjudicated sites; they
decide no other question.

Records: `q7-edit-records.json`, a list in the form of `q4-edit-records.json` and, for re-cuts, of the re-cut entries
of `q2-edit-records.json`. New records carry `kind consistency`, `cls needs scientific review`, `disposition -`,
`revised "new at amendment §32 (Q7)"`, `finding` (adjudication file and site or entry), `authority` "owner decision
Q7, #1477 comment 7254375471", `old_sha256`, `new_sha256` and the position at H. `row` is `X-70` where the record adds
H-count (as D420–D442), `X-01` for the Main heading (the row of D005 on the same line), `X-46` for Structure:742 (the
finite class), and `-` otherwise. Re-cut entries carry `action "re-cut"`, the unchanged `old` with its sha256 and
position at H, `new_prev` (the `new` of `edits.json` at `0fc053599e8b748ca623990cdfb5178a3ba66ff1`) and `new`, each
with its sha256.

## Scope

| Adjudication item | Ruling | Here |
|---|---|---|
| `review.md` A, Structure:134 (D050) | NOT-DEFECT | not touched |
| `review.md` B, Structure:331 (D070) | DEFECT | re-cut of D070 (see below) |
| `review.md` C, GR:673 (D243) | DEFECT | re-cut of D243 |
| `review.md` D, appendix-c:106 (D202), FULL (D203) | DEFECT | re-cut of D202 and D203 |
| `review.md` E, Main:226 (H:224) | DEFECT | D443; also list entry 8, recorded once |
| `review.md` F, ch02:216 = FULL and ch02:200 = FULL | DEFECT | D444–D447 |
| list entries 1–5, 7, 9–14 | DEFECT | D448–D463 |
| list entry 6, Computation:17 | DEFECT | no record (see below) |
| list entry 8, Main:226 | DEFECT | = site E, D443 |
| list entries 15–26 | NOT-DEFECT | not touched |
| Structure:377 (related line of site B and entry 2) | named for this unit | D464 |
| the five planted entries | excluded by the adjudication | not touched |

Optional wordings the adjudication offers for NOT-DEFECT lines (Structure:134, ch10:26) are not drafted.

## Re-cuts: only `new` changes

| Record | Site at H | `new` before → after | sha256 before → after |
|---|---|---|---|
| D070 | Structure:331 | "they must satisfy the same finiteness and A2–A6 that OI's reconstruction requires" → "they must satisfy the same A2–A6 that OI's reconstruction requires" | `277340098cd5ecb50371016d29b4c235ca4384b876e4ef6e26051be80919e8b9` → `2d41e281e0096c6a2814506bc44f3f8364e36a878dfe925ec2238760d73efdb6` |
| D243 | GR:673 | "OI's full structural conditions (finiteness and A2–A6) except at S3: finiteness makes the number of configurations finite but supplies" → "the conditions of the finite OI class (finiteness and A2–A6) except at S3: finiteness makes the number of configurations finite but supplies" | `2967d284588cf45e645eb2c23419bb998690a04663cf6bd524730b6ea5ea9191` → `2cc1d1c2a6fb9d0cf480c2421f9cadaf50bc8b332a8c7a338b405ca18a96575b` |
| D202, D203 | appendix-c:106; FULL:6263, its mirror | "… the minimal finite representative is a choice of representative, and" → "… the minimal finite representative is a choice of representative, defined for a finite system only, and" | `c2ca5087bfd0f43f06f6efc4474e0b92cd4037e192ce8c7894a07f10622f8091` → `3113f51021819aebba5ac346e6420fb31ed1802db6dc01f3b337a11c1d1f2050` |

`old` is unchanged in each: D070 `376bc581cca900be17a487a73973c093dcd90e5a14d2775729a1650d51cc8be8`,
D243 `a9381dd5795fa136a9792fc149ca0086c7468405587b9b73e92191a9d46af579`, D202 and D203
`8543111c3e347fd298dd52fac01daef59f7cb8983839ccb53e4baf3e92b984d5`.

Wording sources: D070 is `review.md` B's "Correction" verbatim ("they must satisfy the same A2–A6 that OI's
reconstruction requires"). D243 is C's correction; its `old` begins at "OI's full", so "These conditions are weaker
than " lies before the splice and the sentence reads as C's replacement text. D202/D203 is D's correction ("the
minimal finite representative is a choice of representative, defined for a finite system only, and"), the same in
both files.

**Site B is a re-cut.** The adjudication's `old` for site B ("they must satisfy the same finiteness and A2–A6 that
OI's reconstruction requires") is X text: it is D070's `new`, and its H counterpart lies wholly inside D070's splice.
A new record there would overlap D070, so the correction is made as a re-cut of D070, which changes only its `new`.
Q7 names the re-cuts of D243 and D202/D203 explicitly and site B without a mechanism; this re-cut is the only way to
make site B's correction without an overlap, and is flagged for the reviewer.

## New records

| Record | Site at H (X) | Old → new | Wording source |
|---|---|---|---|
| D443 | Main:224 (226) | "**Continuous spectra and the finite-substratum commitment.**" → "**Continuous spectra and finite configuration spaces.**" | `review.md` E, "Correction" |
| D444, D445 | ch02:216; FULL:846 (848) | "equivariant condensate gives the Bekenstein-Hawking entropy as the boundary mode count. The framework's derivations" → "equivariant condensate gives, under H-count, the Bekenstein-Hawking entropy as the boundary mode count. The framework's derivations" | `review.md` F, first bullet |
| D446, D447 | ch02:200; FULL:830 (832) | "… boundary mode count. H-Bell" → "equivariant condensate gives, under H-count, the Bekenstein-Hawking entropy as the boundary mode count. H-Bell" | `review.md` F, second bullet |
| D448, D449 | ch03:212; FULL:1073 (1075) | "The $10^{122}$ ratio between substratum capacity and visible-sector capacity is the cosmological constant discrepancy" → "… is, under H-count and conditional on the coupling step of Chapter 7, the cosmological constant discrepancy" | list entry 1 |
| D450, D451 | ch03:88; FULL:949 (951) | "OI's bounded-coupling, finite-deterministic structure" → "OI's bounded-coupling, deterministic structure" | list entry 2 |
| D452, D453 | ch09:300; FULL:2715 (2717) | "The framework operates with a finite deterministic substratum" → "The framework operates with a deterministic substratum" | list entry 3 |
| D454, D455 | ch14:188; FULL:3790 (3792) | "the framework's axiom content (physical substrate, finite at each moment)" → "the framework's axiom content (physical substrate, finite at each moment for a finite substratum)" | list entry 4 |
| D456 | Complexity:314 | "(S, φ) is a finite set and a bijection." → "(S, φ) is a set and a bijection." | list entry 5 |
| D457 | Computation:278 | "bridging finite-physical-structure axioms to asymptotic-algorithmic content" → "bridging physical-substrate axioms to asymptotic-algorithmic content" | list entry 7 |
| D458 | Methodology:529 | "the finite bijection alone does not supply it" → "the bijection alone does not supply it" | list entry 9 |
| D459 | SM:1550 | "is, conditional on the coupling step that [GR §6.2] leaves open, dissolved as the trace-out" → "is, under H-count [GR §2] and conditional on the coupling step that [GR §6.2] leaves open, dissolved as the trace-out" | list entry 10 |
| D460 | Structure:473 | "vs OI's finite-but-large substratum modes" → "vs OI's finite-but-large set of substratum modes on a finite substratum" | list entry 11 |
| D461 | Structure:742 | "**Example 1: OI's class.** OI's substratum is a finite deterministic bijection" → "**Example 1: OI's class.** In the finite OI class, OI's substratum is a finite deterministic bijection" | list entry 12 |
| D462 | Substratum:28 | "as a finite lossless memory with partial read-write access" → "as a lossless memory, of finite capacity when $S$ is finite, with partial read-write access" | list entry 13 |
| D463 | Substratum:46 (48) | "The $10^{122}$ CC discrepancy is the compression ratio between total storage and readable storage." → "Under H-count [GR §2] and conditional on the coupling step of [GR §6.2], the $10^{122}$ CC discrepancy is the compression ratio between total storage and readable storage." | list entry 14 |
| D464 | Structure:377 | "the class of finite deterministic bijection systems with bounded coupling" → "the class of deterministic bijection systems with bounded coupling" | see below |

Each `old` and `new` is the adjudication's quoted text and correction verbatim, except where its correction names
only the replacement: then `old` is the adjudication's quote, the shortest span carrying the change, and `new` is its
correction.

**D464, Structure:377.** The adjudication names the line for this unit (`review.md` B, related lines;
`review-s1-list.md`, related lines: it "confines $\mathcal{G}_{\rm sub}$ to finite systems, against Theorem 24(iii) as
revised by D363 … should be corrected in the same unit") and gives no wording. The record drops "finite", as entry 2
("OI's bounded-coupling, deterministic structure") and site B do for the same defect; nothing else in the line changes.
Its wording is the writer's and is flagged for the independent review.

**D443, Main:224.** `review.md` E notes that `papers/Main.tex` is regenerated. No `.tex` or PDF is regenerated here;
that is the execution's build step. The heading lies on the line of D005's splice, outside it; D005's `new` is
unaffected.

## Not recorded: list entry 6, Computation:17

The entry's correction inserts "for a finite substratum," into "the silence is not a chosen agnosticism but a
structural feature of the framework's axiom type; physical-substrate axioms about finite structures do not entail
asymptotic statements …". That sentence develops the abstract's P vs NP silence claim, and the correction's own `old`
("the framework's axiom type; physical-substrate axioms …") includes the silence clause. The finiteness correction and
the P vs NP point Q7 defers therefore lie in the same sentence, and the record is held for an owner decision. Its
`old` would be unique at H and overlap no splice.

## Checks (from git objects; H and `edits.json` at `0fc053599e8b748ca623990cdfb5178a3ba66ff1`)

- **IDs.** D443–D464 are contiguous after D442. None occurs in `edits.json` (whose `retired_ids` is empty), in
  `stale-edit-records.json` or in the Q2–Q4 records; `git grep` over every remote ref tip finds D443–D464 only in
  `q4-trace.md`'s range "D438–D449", which names no record.
- **Uniqueness.** Each new `old` occurs exactly once at H, on its declared line and at its declared byte span, and once
  in the file with all other records applied. The re-cuts keep their `old`, unique at H.
- **Overlaps.** With the four re-cuts and the 22 new records, no two of the 454 splices at H overlap.
- **Application.** All 454 records apply once each, in order, on H; each `new` is present in the result.
- **Mirrors (§A.14).** Each of ch02:216, ch02:200, ch03:212, ch03:88, ch09:300, ch14:188 and appendix-c:106 is
  byte-identical to one FULL line at H. Each FULL record has its chapter record's `old` and `new`; with all records
  applied, each `new` lies on exactly one line of its chapter and one of FULL, and the two lines are byte-identical.
  None of the paper sites has a FULL counterpart (each `old` occurs 0 times in FULL).

## Totals

454 edit records (432 + 22), 452 splices (430 + 22) in 48 files; no file is added. Class counts of §32.2, from the
classes of the final-candidate reconciliation of `4620565c` (`checkers/final-4620565c/reconcile-dispositions.json`)
with the four re-cuts moved: 185 unchanged (D202 and D243 leave), 193 moved (D070 and D203 leave), 5 same bytes with a
changed line, 4 withdrawn, 12 re-cut, 57 added. These are derived, not re-measured by the pinned
`preserve_check.py --reconcile`; that run is owed on the rebuilt `edits.json` and `ledger.json` at pinning.
