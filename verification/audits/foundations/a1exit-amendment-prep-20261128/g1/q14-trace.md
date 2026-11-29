# Q14 corrections: finding → record trace (DRAFT, not adopted)

Authority: owner decision Q14, #1477 comment 7258108657 (`amaybaum`, 2026-11-29T15:27:51Z). It approves items 1–4:
the part numbering "according to the existing convention, without changing scientific text"; the D443 heading,
"subject to independent confirmation of scientific accuracy, not merely mechanical acceptance"; the G1 correction,
"including a re-cut of D482 if necessary"; and both D-2 records "using the reviewer's exact wording". Item 5 retains the
ch18:268 consequences list under Q13's ruling. The FAIL verdicts and mechanical results for `d2c8d803` are preserved.
H = `feca0cd4368d8845ea9570f77844df19098b81d8`; the candidate is `d2c8d8037dffb6b779b5a25bedda59181fbe7571`
(`edits.json` sha256 `ebb56097da3f91263dd6ce6fc6f7a5b071846594f8b0d6549b50852630308daa`, 474 records).

Sources, all on `tools/a1-evidence-reviews-20261128` at `55076e41f2a6d500565c070a22ca7b64ef84b062`, under
`evidence/reviews-20261128/`:
- `mechanical-verification-47ab8c0d/` (tree identical at `a4628e6b213e5aec8a452d4f790e0ed794bd16fe`): `runs.json`
  (sha256 `010e565a21fae3e2d6c058e8d3d8f96816d4e023896bef23d18673c53c3269c4`) and `item2i-result.json` (sha256
  `bd951be4bbc5908378871c0969e2e5fc5270443879bf137b224af06fe12dc467`), the failures of `item2i_check.py` clause (a) and
  of `edits_check.py --commit H --simulate`;
- `scientific-delta-final-d2c8d803.md` (blob identical at `5a4cdcdd012c55a8789677839e6f92a8770f5154`; sha256
  `bfa462ee97eaf253ff1d4f493c6adacf56604d2854a3e3a2cbfaf43084409772`), finding G1 and its "one possible correction";
- `item2ii-classification-d2c8d803/review.md` (sha256
  `44d9c5b7f36b83312caa1dd3cdda5a7b4c09e3ba14af2108861c43e368023af9`), defect D-2 and its wording.

Goal link (§A.47): A1 retirement (#1169, #1477). These records decide whether the two failed mechanical checks of §32.6
pass on the corrected list, whether Substratum:46 states the dark-sector identification under the conditions of the
preceding sentence, and whether appendix-b:32 and its FULL mirror scope the Setup's configuration spaces to a finite
representative as Main §3.2 does; they decide no other question.

Records: `q14-edit-records.json`. The new records take the form of `q13-edit-records.json`, with `revised` "new at
amendment §32 (Q14)", `finding` the source and site, and `authority` "owner decision Q14, #1477 comment 7258108657". The
re-cut of D443 takes the form of the Q7 re-cuts in `q7-edit-records.json`, with `new_prev` and its sha256 beside the
re-cut `new`. The part corrections are made in the record files that hold the six records.

## Item 1: part numbering

Source: `item2i-result.json` entries 5–10, the clause (a) `mirror_parity` findings. The chapter records sharing
ch14:184 (D467, D472, D477) and ch14:188 (D454, D480) all carried `part` 1, as did their mirrors, so `mirror_parity`,
which pairs a mirror with the chapter record of the same site and part, paired D468 and D473 with D477 and D455 with
D480. Each mirror is byte-identical to its own chapter record.

**The convention.** In the plan's edit list at `4c79be64` there are 55 lines carrying more than one record of one file.
On 52 of them the parts are 1, 2, … in the order the records were added (id order); on 46 they are also in order of
position in the line. The 6 lines where the two differ (Structure:80, ch09:192 and its mirror, Main:732, ch01:38 and its
mirror) all follow id order: a record added later to a line takes the next part, and no earlier record is renumbered
(D253 is part 6 at Main:732 although it lies first, D349 part 2 at ch01:38, D359 part 3 at ch09:192). Main:60,
census:993 and Substratum:262 follow neither. The correction therefore numbers the records in the order they were added. Position order
would instead give D477 1, D472 2, D467 3 at ch14:184; ch14:188 is the same either way.

| Record | File | Site | `part` old → new | Added at |
|---|---|---|---|---|
| D467, D468 | ch14, FULL | ch14:184 | 1 → 1 (unchanged) | Q8 |
| D472, D473 | `q10-edit-records.json` | ch14:184 | 1 → 2 | Q10 |
| D477, D478 | `q11-edit-records.json` | ch14:184 | 1 → 3 | Q11 |
| D454, D455 | ch14, FULL | ch14:188 | 1 → 1 (unchanged) | Q7 |
| D480, D481 | `q12-edit-records.json` | ch14:188 | 1 → 2 | Q12 |

No other field and no text changes. `edits.json` is not changed here: it stays the file pinned in §32.10 until the
re-pin. At the re-pin the builder takes the `part` of these six records from their record files, as it takes the
D443 re-cut from `q14-edit-records.json`, and appends D485–D487.

Mechanical check: `edits_check.py`'s `mirror_parity` (the pinned checker, imported, not changed) on the pinned
`edits.json` returns the 6 findings of `item2i-result.json` (D455 against D480, D468 and D473 against D477, each for
`old` and `new`); on the 477-record list built as the re-pin will build it (pinned `edits.json`, the six parts from the
record files, the D443 re-cut in place, D485–D487 appended), it returns 0. The full `item2i_check.py` run needs F and
the rebuilt ledger and is owed at the re-pin.

## Item 2: the D443 heading (re-cut, only `new` changes)

Source: `runs.json`, `edits_check --commit H --simulate`, exit 1: "UNSCOPED papers/Main.md:226 … [finite configuration
space]". Under the checker's sentence split, the heading and the first sentence of its paragraph form one sentence.

| Field | Before (`edits.json` at `d2c8d803`) | After |
|---|---|---|
| `old` | "**Continuous spectra and the finite-substratum commitment.**" (`d3b6cc4d…`), unchanged | unchanged |
| `new` | "**Continuous spectra and finite configuration spaces.**" (`f0be9ac41d6936389a9ec21a488e15d00c1f85ac28b692d5c589a63a7b9de116`) | "**Continuous spectra and finite substrata.**" (`ab224feb626c7974e421abaaaf61366499ea8e812848895b5b870222fa43b5bd`) |

The span is unchanged (bytes 87128–87188 of Main:224 at H). Every other field is as in `edits.json`. D443's reason
cites "the body's own phrase, 'runs on finite configuration spaces'", which the new heading no longer uses; the re-cut's
reason states this, and the re-pin records both as for D457.

At the re-pin (nit N3 of the independent review of these corrections), D443's `reason` in `edits.json` is the Q7
ground and the Q14 re-cut joined as for D457: "Owner decision Q7, #1477 comment 7254375471, ", its Q7 `finding`, ": ",
its Q7 `reason`, " Owner decision Q14, #1477 comment 7258108657, ", its Q14 `finding`, ": " and its Q14 `reason`, from
`q7-edit-records.json` and `q14-edit-records.json`. Its `revised` is the Q7 value and the Q14 value joined by "; ".
The bytes:

- `revised`: "new at amendment §32 (Q7); re-cut at amendment §32 (Q14)" (sha256 `d8eeb7fb7af9c104f025fb406bd20a15f465cd02a806bba05407d3242b1bd87c`);
- `reason` (1426 bytes, sha256 `c333462f6039b7728f8b1c8bf524a1ce118179101cc471998d362c0c047d281b`): "Owner decision Q7, #1477 comment 7254375471, adjudication-4620565c/review.md site E (Main:226 in X; also adjudication-4620565c/review-s1-list.md entry 8): The heading names a finite-substratum commitment. Main:46 imposes no restriction on the cardinality of S and Main:62 leaves it open; D005 removed the total-finiteness posit the heading referred to. The new heading uses the body's own phrase, "runs on finite configuration spaces". Main.tex is regenerated at the execution's build step; this record does not regenerate it. Owner decision Q14, #1477 comment 7258108657, mechanical-verification-47ab8c0d runs.json, edits_check --commit H --simulate (UNSCOPED papers/Main.md:226 in X, 224 at H), Q14: re-cut, only new changes: under the checker's sentence split, the heading "Continuous spectra and finite configuration spaces." and the first sentence of its paragraph form one sentence that carries the phrase "finite configuration space" with no scope, and edits_check --commit H --simulate flags it (Main:226 in X). The heading becomes "Continuous spectra and finite substrata.", as Q14 words it. The ground of D443 (Main:46 imposes no restriction on the cardinality of S, Main:62 leaves it open, D005 removes the total-finiteness posit the old heading referred to) is unchanged; the new heading no longer uses the body's phrase "runs on finite configuration spaces". Its scientific accuracy is for the independent review."

Mechanical check: `edits_check.py --commit H --simulate` (the pinned checker, in a disposable clone, with the 477-record
list beside it) exits 0, "criterion-5/paraphrase hits on changed lines without a scope in their sentence: 0", "RESULT
PASS". As a control, the same run with the pinned `edits.json` exits 1 with the one UNSCOPED line at Main:226, as
`runs.json` records. Its scientific accuracy is for the independent review.

## Item 3: G1, Substratum:46 (48 in X)

| Record | Site at H (in X) | Old → new |
|---|---|---|
| D487 | Substratum:46 (48) | "The dark sector is the gravitational effect of the unreadable storage." → "Under the same conditions, the dark sector is the gravitational effect of the unreadable storage." |

The `old` occurs once at H, bytes 18919–18989. D463 ends at byte 18918 and D482 starts at byte 18990, so one space
separates D487 from each; it neither overlaps nor abuts either record. D487 is therefore a separate record, and D482 is
not re-cut. Its `part` is 3, the next number on the line in the order of addition; D463 and D482 both carry `part` 1 on
this line, which Q14 item 1 does not cover, and no checker pairs records of a paper by part.

"The same conditions" follows, in the same paragraph, the sentence D463 writes: "Under H-count [GR §2] and conditional
on the coupling step of [GR §6.2], the $10^{122}$ CC discrepancy is the compression ratio between total storage and
readable storage." Those two are the only conditions stated before it in the paragraph; the "when $S$ is finite" clauses of
Substratum:44 lie in the preceding paragraph. The reference is therefore to H-count
and the coupling step. The conditions of the horizon calibration follow it, in D482, and are not "the same" ones.
Whether those conditions are sufficient for the dark-sector identification is for the independent review.

## Item 4: D-2, appendix-b:32 and its FULL mirror

| Record | Site at H (in X) | Old → new |
|---|---|---|
| D485 | appendix-b:32 (32) | "(hidden sector)" → "(hidden sector, on a finite representative, Chapter 1 §1.2)" |
| D486 | FULL:5711 (5713), mirror of appendix-b:32 | the same |

The insertion after "(hidden sector" is the classification's exact text. "(hidden sector)" occurs once in each file at
H (appendix-b bytes 4889–4904; FULL bytes 1178774–1178789), and the new text occurs in neither. No other record lies
in `book/appendix-b-derivations.md`, which joins the ledger as its 49th file; in FULL the nearest records are D439
(ending 22761 bytes before) and D193. The FULL line is byte-identical to appendix-b:32 at H, and D486 has the `old` and
`new` of D485. Both take `part` 1, the only records on their line.

## Totals

477 records (474 + D485–D487), 475 splices in 49 files. Every `old` of the 477-record list occurs once at H, and once
at the moment it is applied in order; no two spans overlap (the one pair of abutting spans, D317 and D318, is in the
pinned list). `edits_check.py --static` on the 477-record list: the scans of new text, the identifier rule, the
preservation check and mirror parity report 0 findings; the site-map cross-check reports the 2 known findings
(ch19:212, FULL:5282).

## Not recorded

- The ch18:268 consequences list (item 5), retained under Q13's ruling.
- The duplicate part 1 of D463 and D482 at Substratum:46, of D005 and D443 at Main:224 and of D299 and D334 at
  census:993: outside Q14 item 1, and not read by `mirror_parity`, which pairs book mirrors only.
