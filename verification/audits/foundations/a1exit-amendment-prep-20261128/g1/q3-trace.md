# Q3 corrections: finding → record trace (DRAFT, not adopted)

Authority: owner decision Q3, #1477 comment 7250499138 (`amaybaum`, 2026-11-29T04:11:05Z). Item 1 authorizes one record
at Juno:244, worded as D418. Item 2 authorizes records worded as D420–D426 only at the sites that a non-author
classification of every H-slope line at H finds to carry the same defect, each with its direct FULL mirror. H =
`feca0cd4368d8845ea9570f77844df19098b81d8`.

Site list: the non-author classification on `tools/a1-evidence-reviews-20261128` at
`d2134cd2269da0131058862cd7f8ac3fe782bf50`, `evidence/reviews-20261128/hslope-classification/`: `sites.tsv` (sha256
`b1b28d5b9a3fa51f913c857b47872f55c920c8834585a4ccc4f3cd22cd3428f2`, ten lines), `review.md` (`374c5bd2…e8c656`) and
`classification.json` (`475590e8…a523f71f`). The records cover exactly the ten lines of `sites.tsv`. The review's
non-counted borderline notes (Methodology:339, Methodology:507) and its out-of-scope observation (appendix-a:117) are
not drafted.

Goal link (§A.47): A1 retirement (#1169, #1477). These records decide whether the edit set states the Layer 2(a)
relations at Juno:244, and ħ and the 1/4 at the five classified sites, at the status D402/D403 give them; they decide
no other question.

Records: `q3-edit-records.json`, in the form of `q2-edit-records.json` (`kind consistency`, `cls needs scientific
review`, `disposition -`, `revised "new at amendment §32"`, with `finding`, `authority`, `old_sha256`, `new_sha256` and
the position at H). `row` follows the record each one is worded as: `-` for D427, as D418; `X-70` for D428–D437, as
D420–D426.

## Delta finding 1, Q3 item 1: Juno:244

| Record | Site | Old → new | Wording against D418 |
|---|---|---|---|
| D427 | Juno:244 (Layer 2(a)) | "substrate operators that hold for every bijection." → "substrate operators that do not depend on which specific bijection describes our universe; it is not established whether they require finiteness of the substratum." | D418's `new` verbatim after its relative pronoun ("that do not depend … finiteness of the substratum."), with "bijection" for "$\varphi$" as D419 does for Juno's list, which does not use the symbol |

## Delta finding 2, Q3 item 2: the five classified sites and their FULL mirrors

Anchor: D420–D426, which add "and the further conditions of [GR §8.5(b)]" after the H-slope condition. GR §8.5(b)
(GR:627) opens "If, in addition, H-count holds …".

| Records | Classification sites | Old → new | Wording against D420–D426 |
|---|---|---|---|
| D428 / D429 | ch04:28 / FULL:1132 | "H-slope enters as a named condition" → "H-slope enters as a named condition, with the further conditions of [GR §8.5(b)]" | The sentence names H-slope as the chain's condition and carries no "conditional on" for "and" to join. The classification's proposed form, "H-slope, with the further conditions of [GR §8.5(b)]" (Structure:451, Substratum:181), states the same condition as D420–D426. It is placed at the end of the em-dash clause, after "named condition". |
| D430 / D431 | ch04:142 / FULL:1246 | "H-slope on the horizon reservoir ([GR §3.2])" + " and the further conditions of [GR §8.5(b)]" | as D420, after the line's own H-slope reference |
| D432 / D433 | ch06:14 / FULL:1525 | "conditional on H-slope at the horizon (Chapter 7 §7.3)" + " and the further conditions of [GR §8.5(b)]" + "." | as D420; the chapter pointer stays with H-slope |
| D434 / D435 | ch07:90 / FULL:1955 | "fixed in Section 7.4 under the condition H-slope" + " and the further conditions of [GR §8.5(b)]" + "," | as D421 ("under the … condition H-slope and the further conditions of [GR §8.5(b)]") |
| D436 / D437 | appendix-c:239 / FULL:6396 | "(conditional on H-slope, Chapter 7 §7.3" + "," + " and the further conditions of [GR §8.5(b)]" + ")" | as D423 (a parenthesis "conditional on H-slope and the further conditions of [GR §8.5(b)]"); the chapter pointer stays with H-slope |

Each FULL record has the `old` and `new` bytes of its chapter record (§A.14).

## Checks

Run from git objects only, on the 416 records of §32.2 (P's 401 less the four withdrawals D184, D185, D255, D256,
re-cut by `stale-edit-records.json`, with O-13's D402 re-cut, D403 and D410–D412 at O-13's r5 bytes, and the Q2 records
with the D251/D252 re-cut) and these eleven.

- IDs: D427–D437 are contiguous after D426. None occurs in P (including its `retired_ids`), in O-13, in G1's list or in
  Q2. `git grep` over every ref tip of the repository under `verification/` and `evidence/` finds no D427–D439; the
  same search for D426 finds it.
- Each `old` occurs exactly once at H, on its declared line. None overlaps any of the 416 splices or another Q3 record.
  Each `old` still occurs exactly once with the 416 records applied.
- Mirrors: each FULL line is byte-identical to its chapter line at H. With all 427 records applied, each `new` lies on
  exactly one line in the chapter and one in FULL, and the two lines are byte-identical.
- Counts: 416 → 427 records, 414 → 425 splices, 45 → 46 files (`book/ch06-matter-content.md` added). The two retained
  records D032 and D039 are unchanged.
- With P's checker regexes (G1 `edits_check.py`: `PTR`, `ASSERTS_FINITE`, `INF`, `REG`, `CAPS`, `STRONG_ONLY`,
  `SCOPED`), the new texts introduce no register phrase (§A.32/§A.33), no new capitals, no infinity or finiteness
  assertion and no "A1".
- `.tex`/PDF regeneration for Juno and the book follows the execution's build step. It is not part of these records.
