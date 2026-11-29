# Q11 corrections: finding → record trace (DRAFT, not adopted)

Authority: owner decision Q11, #1477 comment 7255509511 (`amaybaum`, 2026-11-29T12:01:20Z). It approves "the sweep's
four new findings in the retirement correction unit" (N1, Computation:226; N2, a re-cut of D457 at Computation:278;
N3, Computation:206 and :204; the preceding sentence at ch14:184 with its direct FULL mirror) and defers S1–S3 as
tracked obligations. It requires independent confirmation that each correction addresses a genuine A1-dependent
defect, preserves scientific correctness and introduces no unrelated change. The wording is the writer's and stands
only if that review accepts it. The records join the Q10 records in one correction unit. H =
`feca0cd4368d8845ea9570f77844df19098b81d8`.

Source of the sites: the non-author completeness sweep of the 458-record candidate `1ab6fa73`, on
`tools/a1-evidence-reviews-20261128` at `136a1992b530b375e8aef23e828fbc7953922429`,
`evidence/reviews-20261128/structural-silence-sweep-1ab6fa73/review.md`, sha256
`4b04a563ca2e5cfbd0422c458f0f082d946f0fb984a090919cf26c4489635b52` (the digest of the Q11 record): findings N1–N3 and
its note on ch14:184.

Goal link (§A.47): A1 retirement (#1169, #1477). These records decide whether Computation's and ch14's remaining
statements of non-derivability and of the axioms' content type state them only for a finite substratum, where their
supporting argument is stated; they decide no other question.

Records: `q11-edit-records.json`. The new records take the form of `q10-edit-records.json`, with `revised` "new at
amendment §32 (Q11)", `finding` "Q10 completeness sweep N1|N3|ch14:184, Q11" and `authority` "owner decision Q11, #1477
comment 7255509511". The re-cut of D457 takes the form of the Q7 re-cuts in `q7-edit-records.json`, with `old_prev` and
`new_prev` and their sha256 beside the re-cut `old` and `new`.

## Records

| Record | Site at H | Old → new |
|---|---|---|
| D474 | Computation:226 | "that physical-substrate axioms do not bridge to asymptotic complexity content" → "that, for a finite substratum, physical-substrate axioms do not bridge to asymptotic complexity content" |
| D475 | Computation:206 | "on grounds that the stipulation is not derivable from physical-substrate axioms" → "on grounds that, for a finite substratum, the stipulation is not derivable from physical-substrate axioms" |
| D476 | Computation:204 | "from physical axioms, because the latter cannot deliver it" → "from physical axioms, because, for a finite substratum, the latter cannot deliver it" |
| D477, D478 | ch14:184; FULL:3786, its mirror | "partition conditions — deliver content of one specific type" → "partition conditions — deliver, for a finite substratum, content of one specific type" |

## The re-cut of D457 (N2)

| Field | Before (edits.json at `1ab6fa73`) | After |
|---|---|---|
| `old` | "bridging finite-physical-structure axioms to asymptotic-algorithmic content" (`b30b1f131776c67d83cc1142ca079c0103ddb9d8b1fb580b20f288d0e5c0c778`) | "bridging finite-physical-structure axioms to asymptotic-algorithmic content. The bridge does not appear achievable" (`6e9bf4915993767fbacc666b78609bca5b36018e11e698b7e50c4644e2950a6a`) |
| `new` | "bridging physical-substrate axioms to asymptotic-algorithmic content" (`0b2035ea0b728da1ec580771143e7a8f77d8d88ea2f4ed24e4588f49917c4741`) | "bridging physical-substrate axioms to asymptotic-algorithmic content. For a finite substratum, the bridge does not appear achievable" (`a42dfc456e6eb3e7efd538de67c517eeda9381cd75b4dc8b2f6d7d25625242ef`) |

The span starts at the same byte (54193) and now ends at 54307 instead of 54268. Every other field is as in
`edits.json`.

**Why the old is extended rather than only the new changed.** The unscoped sentence, "The bridge does not appear
achievable from physical-substrate axioms alone.", lies outside D457's `old`, so changing D457's `new` alone cannot
reach it. Q11 names the correction "a re-cut of D457", and a separate record for that sentence would start 2 characters
after D457's splice ends. The re-cut therefore extends D457's `old` over the opening words of the next sentence. It is
one splice, with no new id, and it changes no other text. The precedent for a re-cut that changes `old` is D402 in
`stale-edit-records.json`.

**Why the bullet keeps D457's wording.** The sweep reads the bullet, an item that the framework "does not establish",
as general, so it can stand without the condition. D457's reason, that the bullet attributed finiteness to the axioms,
still holds. Restoring "finite-physical-structure" would undo that correction. The finite scope that D457 removed from
the bullet's premise is instead stated in the sentence that makes the structural assessment. This is the treatment
D454 gives the parallel text at ch14:188 ("finite at each moment for a finite substratum").

## The wordings

**The two kinds of silence.** The silence on P vs NP rests on the conditional BQP ceiling alone and holds without a
finiteness condition. The claim that physical-substrate axioms do not or cannot yield P vs NP, or asymptotic complexity
content, rests on the bridge argument of Computation:178 (§5.4) and :220 (§6) and of ch14:184. That argument is stated
for a finite substratum, and Main:46 and :62 leave the cardinality of S open. Each record scopes only a statement of
the second kind. No statement of general silence, and no "declines" or "neutrality" statement, takes the condition.

**D474 (N1).** The condition goes inside the dashes that state the content of "the previous section's negative
result". The result is therefore scoped where it is stated, and the rest of the sentence ("should not be read as
foreclosing …") keeps its own reading. A sentence-initial prefix, as at D469, would put the reader-facing remainder
under the condition too. Within this one sentence the appositive is the narrower site. "Negative result" keeps its
strength; S2 is deferred.

**D475 (N3, :206).** The framework's declining to stipulate holds without condition, since the BQP ceiling is
consistent with either answer. Only the ground, non-derivability from physical-substrate axioms, rests on the finite
argument. The condition is therefore placed inside the "on grounds that" clause, as D466 scopes the structural reason
at Computation:180, and the main clause is unchanged.

**D476 (N3, :204).** The condition is added to the clause "because the latter cannot deliver it". "Cannot deliver"
keeps its strength (S2 is deferred). The noun phrase "the OI framework's structural silence on P vs NP" later in the
sentence is unchanged: ruling (c) kept it as scoped by reference. The `old` begins at "from physical axioms," because
"because the latter cannot deliver it" occurs twice in Computation.md at H. The second occurrence is Computation:218,
which D476 does not change; D479 (Q12) scopes it.

**D477, D478 (ch14:184).** The sentence names the content type the axioms deliver, "they characterize the boundary
structure between substrate and embedded observer". That they deliver this content needs no finiteness. What rests on
the finite argument is the exclusive claim, that the content is "of one specific type", which D472's next sentence
turns into the negative premise. The condition is therefore placed at the verb that carries "one specific type". The
list inside the dashes already reads "finite structures for a finite substratum", so a sentence-initial prefix would
state the condition twice in one sentence. D477 ends 134 bytes before D472 and does not overlap it, so no re-cut of
D472 is needed.

## Not recorded

- S1–S3 of the sweep: deferred by Q11 as tracked obligations. They are Computation:182's citation of "Methodology §17";
  the strength of "cannot deliver" and "negative result"; and "do not entail either".
- Computation:218 ("cannot deliver it") and ch14:188 and its FULL mirror ("derived from physics axioms because the
  latter cannot deliver it"). The sweep lists them under S2, and Q11 names no correction there. At ch14:188 the
  candidates paragraph carries D454's finite scope. Q12 records them (D479–D481).
- The noun phrase "structural silence" at Computation:204, and the headings "The silence is structural, not
  stipulative" at Computation:174 and ch14:184: scoped by reference, as Q10 and ruling (c) leave them.

## Checks (from git objects; H, `edits.json` at `1ab6fa73` with D457 re-cut, and the Q10 records)

- **IDs.** D474–D478 are contiguous after D473. None occurs among the 458 records, the Q10 records or `retired_ids`
  (empty). `git grep` over every local and remote-tracking ref tip finds none of them anywhere; as a control, the same
  search finds D473.
- **Re-cut.** D457's `old_prev` and `new_prev` equal its `old` and `new` in `edits.json`. The new `old` begins with the
  previous `old` and the new `new` with the previous `new`.
- **Uniqueness.** Each new or re-cut `old` occurs exactly once in its file at H, on its declared line and at its
  declared byte span. The new text does not occur at H.
- **Overlaps.** No two of the 468 records' spans at H overlap. The nearest gaps:
  - in Computation, D476 lies 3,613 bytes after D466, D475 397 bytes after D476, and D474 2,207 bytes after D475;
  - D457 lies 12,421 bytes after D474;
  - D477 ends 134 bytes before D472 on ch14:184, and D478 134 bytes before D473 on FULL:3786.
- **Application.** All 468 records apply once each on H. Each Q11 `new`, and the re-cut `new`, occurs once in the
  result, and its `old` not at all.
- **Mirrors (§A.14).** D478 carries the `old` and `new` bytes of D477. With all records applied, the ch14 line and the
  FULL line carrying the new text are byte-identical. The Computation sentences have no FULL counterpart.

## Totals

468 edit records (463 + 5) and 466 splices (461 + 5; D032 and D039 stay retained unchanged) in 48 files. No file is
added. The re-cut of D457 changes no count.

The class counts of §32.2, derived as for Q10, are 185 unchanged, 193 moved, 5 same bytes with a changed line, 4
withdrawn, 12 re-cut and 71 added (66 + 5). D457 is added at §32 and stays in that class.

`edits.json` and `ledger.json` are not rebuilt, and no pin changes. The pinned `preserve_check.py --reconcile` run is
owed on the rebuilt files at re-pinning, after the review. No `.tex` or PDF is regenerated.
