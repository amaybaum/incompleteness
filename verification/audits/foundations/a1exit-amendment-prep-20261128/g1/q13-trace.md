# Q13 corrections: finding → record trace (DRAFT, not adopted)

Authority: owner decision Q13, #1477 comment 7256896938 (`amaybaum`, 2026-11-29T13:54:50Z). It approves "F1 and D-1
(three records, reviewers' exact wording)", with "independent review before re-pinning at 474 records". The horizon-
entropy passages stay unchanged, and both FAIL verdicts at `47ab8c0d54b8b6cc23f74784da4ffade2d9b8b28` stay as
historical evidence. H = `feca0cd4368d8845ea9570f77844df19098b81d8`.

Sources of the sites and the wording, both on `tools/a1-evidence-reviews-20261128` at
`7dcb315a29b9900c03b51020997438f3839ab49a`, under `evidence/reviews-20261128/`:
- `scientific-delta-final-47ab8c0d.md` (sha256 `5623f67ee684163cc7159d0ebd257745b4d96a29df2d1b9d8da240ee100db1c0`),
  finding F1 and its "one possible correction";
- `item2ii-classification-47ab8c0d/review.md` (sha256
  `c91387e4c36d0defbc39ede085917a51bcdac37b91443f23c6ce818c210e1929`), defect D-1 and its "minimal correction".

Goal link (§A.47): A1 retirement (#1169, #1477). These records decide whether Substratum:46 states the horizon-
calibration results under the conditions of GR §8.5(b), and whether ch06:62 and its FULL mirror state the reciprocity
result under the counting hidden prior of a finite model, as SM Theorem 19 and ch06:10 do; they decide no other
question.

Records: `q13-edit-records.json`, in the form of `q12-edit-records.json`, with `revised` "new at amendment §32 (Q13)",
`finding` the review and site, and `authority` "owner decision Q13, #1477 comment 7256896938". `row` is `X-70` for
D482, as D438 and D463 (the horizon calibration includes H-count; D463 is on the same line), and `-` for D483 and
D484, which add the counting prior, not H-count. Their site is on the frozen map at row X-47, whose reason (finite-L
numerics) does not cover the finiteness premise (review note N3).

## Records

The `old` and `new` are the reviews' wordings, byte for byte.

| Record | Site at H (in X) | Old → new |
|---|---|---|
| D482 | Substratum:46 (48) | "The Bekenstein-Hawking entropy is the storage capacity of the partition boundary. The action scale ℏ is the conversion factor between storage geometry and read-write statistics." → "Under the conditions of the horizon calibration ([GR §8.5(b)]), the Bekenstein-Hawking entropy is the storage capacity of the partition boundary and the action scale ℏ is the conversion factor between storage geometry and read-write statistics." |
| D483, D484 | ch06:62 (62); FULL:1573 (1575), its mirror | One splice from "The correspondence is a bijection between two finite sets of hidden states" to "it is a direct consequence of the substratum's bijection structure" (725 bytes; 723 characters). In it, "The correspondence is a bijection between two finite sets of hidden states" → "Under the counting hidden prior of a finite model, the correspondence is a bijection between two finite sets of hidden states", and "it is a direct consequence of the substratum's bijection structure" → "it is, under that prior, a direct consequence of the substratum's bijection structure". The bytes between the two phrases are unchanged |

D482 is the delta review's text exactly: the two sentences joined by "and", with "the" in lower case after the
inserted clause. D483 and D484 make the classification's two replacements, in one record per file, so that the three
records Q13 authorizes are three splices; the lower-case "the" after the prefix is the classification's text.

## Not recorded

- The horizon-entropy passages of the classification (the $10^{122}$ family read as S_dS), kept unchanged by Q13.
- The eleven lexical false positives, recorded in `item2ii-lexical-false-positives.json` (§32.3 item 2 (ii)).
- Every other sentence of Substratum:46 and of ch06:62, including D463's first sentence and the numerics clause.

## Checks (from git objects; H and `edits.json` at `47ab8c0d`, 471 records)

- **IDs.** D482–D484 are contiguous after D481, the largest id of the 471 records; `retired_ids` is empty. `git grep -w`
  over every local and remote-tracking ref tip (560 distinct commits) finds none of them; as a control, the same
  search finds D481.
- **Uniqueness.** Each `old` occurs exactly once in its file at H, on its declared line and at its declared byte span
  (Substratum 18990–19169, ch06 17971–18696, FULL 421372–422097). The `new` text does not occur at H.
- **Overlaps.** No span of a Q13 record overlaps any of the 471 records' spans at H. The nearest neighbours, in bytes:
  - D482 starts 72 bytes after D463 ends, on the same line, and ends 2,336 bytes before D015;
  - D483 has D432 (ch06:14) as its nearest preceding record and no later record in ch06;
  - D484 has D433 (FULL, mirror of ch06:14) as its nearest preceding record and ends 70,831 bytes before D165.
- **Application.** All 474 records apply once each on H, in order. Each Q13 `new` occurs once in the result, and its
  `old` not at all.
- **Mirrors (§A.14).** D484 carries the `old` and `new` bytes of D483. With all 474 records applied, ch06:62 and
  FULL:1575 are byte-identical. Substratum is a paper and has no FULL mirror; ch02:24 already conditions both
  statements.

## Totals

474 edit records (471 + 3) and 472 splices (469 + 3; D032 and D039 stay retained unchanged) in 48 files. No file is
added. `edits.json`, `ledger.json`, the pins and the checkers are not changed: the records enter `edits.json` at
re-pinning, after their independent review. No `.tex` or PDF is regenerated.
