# Q8 corrections: finding → record trace (DRAFT, not adopted)

Authority: owner decision Q8, #1477 comment 7254756550 (`amaybaum`, 2026-11-29T10:55:10Z). It approves "Computation:17
combined correction plus the three companion records; N1 leave as adjudicated; N2 defer to a separate Issue", and a
separate Issue for the abstract's "cannot principled-ly supply". No other change to the edit set or to the scientific
scope is authorized. H = `feca0cd4368d8845ea9570f77844df19098b81d8`.

Source of the finding and of every wording below: the independent review of the Q7 correction unit at
`486ce9eb503937021967c1fd8980f87c247cff80`, on `tools/a1-evidence-reviews-20261128` at
`99343edd04e2c2ad781555532caedc16741c310c`, `evidence/reviews-20261128/q7-correction-review-486ce9eb.md`, sha256
`60a36491ccd9aec5c8724803aaf87aa7350c7d51b36ad6bd32abb2a651b878d8` (the digest of the Q8 record), ruling (c). The
`old` and `new` of each record are the ruling's quoted text verbatim; they equal the Q8 record's in every character.

Goal link (§A.47): A1 retirement (#1169, #1477). These records decide whether Computation's and ch14's P vs NP silence
claim states its structural form only for a finite substratum, where its supporting argument is stated; they decide
no other question.

Records: `q8-edit-records.json`, in the form of the new records of `q7-edit-records.json`: `kind consistency`, `cls
needs scientific review`, `disposition -`, `row -`, `revised "new at amendment §32 (Q8)"`, `finding` "Q7 correction
review ruling (c), Q8", `authority` "owner decision Q8, #1477 comment 7254756550", `old_sha256`, `new_sha256` and the
position at H.

## Records

| Record | Site at H | Old → new |
|---|---|---|
| D465 | Computation:17 | "On the P vs NP question the framework is *structurally silent*. … the silence is not a chosen agnosticism but a structural feature of the framework's axiom type; physical-substrate axioms about finite structures do not entail" → "On the P vs NP question the framework is silent, and for a finite substratum *structurally silent*. … for a finite substratum, the silence is not a chosen agnosticism but a structural feature of the framework's axiom type; physical-substrate axioms about finite structures do not entail" |
| D466 | Computation:180 | "The framework's silence on P vs NP is therefore not a chosen agnosticism" → "For a finite substratum, the framework's silence on P vs NP is therefore not a chosen agnosticism" |
| D467, D468 | ch14:184; FULL:3786, its mirror | the same replacement as D466 |

D465 subsumes list entry 6 of the adjudication of `4620565c`, held at Q7. The rest of line 17, including "a bridging
premise that the candidate axioms cannot principled-ly supply", is unchanged; Q8 sends that clause to a separate
Issue. Computation:204 ("the OI framework's structural silence on P vs NP") is not recorded: the ruling reads it as
scoped by reference to §5.4 once that section is scoped.

**Sentence starts.** Computation:180 begins its line with the sentence. At ch14:184 and FULL:3786 the sentence
begins mid-line, after the full stop of "… that the axioms themselves do not provide."; the capital "For" opens a new
sentence, and the lowercase "the framework's" that follows is correct. No other change to the grammar is needed.

## Not recorded

- N1, site F's "under H-count" (D444–D447): left as adjudicated.
- N2, "OI's structural class" at Structure:21, :86 and :377: deferred to a separate Issue.
- The abstract's "cannot principled-ly supply": deferred to a separate Issue.

## Checks (from git objects; H, and `edits.json` with the Q7 records as committed at `486ce9eb`)

- **IDs.** D465–D468 are contiguous after D464. None occurs among the 454 records, in `retired_ids` (empty), or, by
  `git grep` over every local and remote-tracking ref tip, anywhere.
- **Uniqueness.** Each `old` occurs exactly once in its file at H, on its declared line and at its declared byte span,
  and once in the file with the other 454 records applied.
- **Overlaps.** No two of the 458 records' spans at H overlap; D465 and D466 overlap neither each other nor D248
  (Computation:120) nor D457 (Computation:278), and D467 overlaps neither D441 (ch14:144) nor D454 (ch14:188).
- **Application.** All 458 records apply once each on H; each Q8 `new` occurs once in the result and its `old` not at
  all.
- **Mirrors (§A.14).** D467 and D468 carry identical `old` and `new` bytes; with all records applied, the ch14 line
  carrying the new text and the FULL line carrying it are byte-identical. Neither Computation sentence has a FULL
  counterpart.

## Totals

458 edit records (454 + 4), 456 splices (452 + 4; D032 and D039 stay retained unchanged) in 48 files; no file is added.
Class counts of §32.2, derived as for Q7: 185 unchanged, 193 moved, 5 same bytes with a changed line, 4 withdrawn,
12 re-cut, 61 added (57 + 4). These are not re-measured by the pinned `preserve_check.py --reconcile`; that run is owed
on the rebuilt `edits.json` and `ledger.json` at pinning. No `.tex` or PDF is regenerated.
