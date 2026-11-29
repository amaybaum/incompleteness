# Q12 corrections: finding → record trace (DRAFT, not adopted)

Authority: owner decision Q12, #1477 comment 7256162275 (`amaybaum`, 2026-11-29T12:55:36Z). It authorizes "the three
correction records at Computation:218, ch14:188 and its FULL mirror, using the independent reviewer's exact wording",
and limits the authorization "to explicitly scoping the identified claims to finite substrata. No additional scientific
or editorial changes are authorized." H = `feca0cd4368d8845ea9570f77844df19098b81d8`.

Source of the sites and the wording: finding R1 of the combined independent review of the Q10 and Q11 corrections at
`6a0e20152676ce43b68ad4ad038d3c6bd260a23a` (ACCEPT-WITH-NITS), on `tools/a1-evidence-reviews-20261128` at
`08442347491034266694653917f3f3412976666f`, `evidence/reviews-20261128/q10-q11-combined-review-6a0e2015.md`, sha256
`4e910e486ef72160f025c6da58bd2ff9f051451440b0adb7a2b49bdc11e10189` (the digest of the Q12 record).

Goal link (§A.47): A1 retirement (#1169, #1477). These records decide whether Computation's and ch14's remaining
statements that physics axioms cannot deliver the bridging axiom state it only for a finite substratum, as D476 states
it at Computation:204; they decide no other question.

Records: `q12-edit-records.json`, in the form of the new records of `q11-edit-records.json`, with `revised` "new at
amendment §32 (Q12)", `finding` "Q10/Q11 combined review R1, Q12" and `authority` "owner decision Q12, #1477 comment
7256162275".

## Records

The `old` and `new` are the review's and Q12's, byte for byte.

| Record | Site at H | Old → new |
|---|---|---|
| D479 | Computation:218 | "derived from physics axioms precisely because the latter cannot deliver it" → "derived from physics axioms precisely because, for a finite substratum, the latter cannot deliver it" |
| D480, D481 | ch14:188; FULL:3790, its mirror | "rather than derived from physics axioms because the latter cannot deliver it" → "rather than derived from physics axioms because, for a finite substratum, the latter cannot deliver it" |

Each record adds the condition to the clause and changes nothing else. "Cannot deliver" keeps its strength; that
strength is S2, deferred by Q11. The placement is that of D476 at Computation:204, so the unit states the one
proposition with the same condition at all four sites.

## Not recorded

- S1–S3 of the completeness sweep, deferred by Q11.
- Every other sentence of Computation:218 and :220 and of ch14:188, including D454's scope of the paragraph's opening
  gap.

## Checks (from git objects; H, `edits.json` at `1ab6fa73` with the D457 re-cut, and the Q10 and Q11 records)

- **IDs.** D479–D481 are contiguous after D478. None occurs among the 468 records or `retired_ids` (empty). `git grep -w`
  over every local and remote-tracking ref tip finds none of them anywhere; as a control, the same search finds D478.
- **Uniqueness.** Each `old` occurs exactly once in its file at H, on its declared line and at its declared byte span
  (Computation 40759–40833, ch14 46046–46122, FULL 833470–833546). The new text does not occur at H.
- **Overlaps.** No span of a Q12 record overlaps any of the 468 records' spans at H. The nearest gaps, in bytes:
  - D479 lies 1,271 bytes after D475 and ends 862 bytes before D474;
  - D480 lies 1,188 bytes after D454 on ch14:188 and ends 2,739 bytes before D469; D481 lies 1,188 bytes after D455
    on FULL:3790 and ends 2,739 bytes before D470.
- **Application.** All 471 records apply once each on H. Each Q12 `new` occurs once in the result, and its `old` not at
  all.
- **Mirrors (§A.14).** D481 carries the `old` and `new` bytes of D480. With all records applied, the ch14 line and the
  FULL line carrying the new text (ch14:188, FULL:3792) are byte-identical. Computation:218 has no FULL counterpart.

## Totals

471 edit records (468 + 3) and 469 splices (466 + 3; D032 and D039 stay retained unchanged) in 48 files. No file is
added. The class counts of §32.2 are measured at re-pinning by the pinned `preserve_check.py --reconcile`. No `.tex` or
PDF is regenerated.
