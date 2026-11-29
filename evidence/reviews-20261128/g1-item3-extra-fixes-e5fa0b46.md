# Independent review: authority for five consistency fixes beyond the writers' briefs

Reviewer: independent, non-author, read-only. Branch `research/a1exit-amendment-prep-20261128` at
`e5fa0b4648997e8fbacc0459c352f4d82721479d`; directory `verification/audits/foundations/a1exit-amendment-prep-20261128/g1/` (`g1/`).
Authority texts read from #1477: G1 (7243278198), Q8 (7254756550), Q11 (7255509511), Q12 (7256162275),
Q13 (7256896938), Q14 (7258108657), Q15 (7258995293); all authored by `amaybaum`.
Supporting reviews read on `tools/a1-evidence-reviews-20261128`: `q14-review-36902b97.md` at `d6788be2`,
`q15-confirmation-9a8267e5.md` at `8db3fa7e`.

Scope of P's amendment: only `S32-PROPOSED.md` (as `PREREG-s32.diff`) and the pinned record files
`edits.json` / `ledger.json` become part of P. `q*-trace.md`, `q*-edit-records.json` (as inputs) and `README.md` are
drafting records. The `edits.json` record fields `old`/`new` are what would be applied to the manuscript.

## Fix 1: q11-trace.md "not changed" lines name D479–D481

- **Commit:** `810fd76f8635ecbc1552abeed523ed13423e54e2` ("Correct record-text nits N1-N3 of the Q10/Q11 combined
  review"), the first commit of the series ending at the 471-record pin `47ab8c0d`. The commit message discloses the
  extra change ("q11-trace.md's two statements that Computation:218 and ch14:188 are not changed now point to D479-D481").
- **Diff (the two lines beyond N1–N3):**
  - "The second occurrence is Computation:218, an S2 site, and it is not changed." -> "... Computation:218, which D476
    does not change; D479 (Q12) scopes it."
  - Not-recorded list: appended "Q12 records them (D479–D481)." after the ch14:188 / FULL entry.
- **Effect:** none on applied old/new text, scientific claims, checkers or acceptance criteria. It makes a trace
  statement that Q12 had made stale (those sites are now changed, by D479–D481, exactly as Q12's table authorizes)
  accurate again. D479 = Computation:218 and D480/D481 = ch14:188 + FULL mirror, matching Q12.
- **Authority:** none needed; `q11-trace.md` is a drafting record outside P.
- **Verdict: OUTSIDE-AMENDMENT.**

## Fix 2: Q8 bracket pin description in S32-PROPOSED.md

- **Commit:** `47ab8c0d54b8b6cc23f74784da4ffade2d9b8b28` (471-record pin).
- **Diff:** in the Q8 [DRAFT] bracket, "on the `edits.json` and `ledger.json` pinned there" -> "on the 458-record
  `edits.json` (sha256 `75d22aef…e7fe`) and its `ledger.json` (sha256 `31a63d9c…8c9a`)". Counts (239 entries, 185/193/5/4/12/61,
  456 splices, 458 records) unchanged.
- **Check:** the named digests equal `edits.json`/`ledger.json` at the 458-record pin `1ab6fa738` (verified:
  `75d22aef92cd7e22…`, `31a63d9ccc2afb1d…`). Without the change, re-pinning §32.10 to the 471-record files would have
  made the sentence name the wrong files. Carried into `PREREG-s32.diff` (append-only; no `-` lines).
- **Effect:** no applied text, claim, checker or acceptance criterion changes; it identifies the files a recorded
  measurement was made on.
- **Authority:** G1 item 3, "record pins and status" (this is a pin/provenance statement of a status measurement in §32).
- **Verdict: AUTHORIZED.**

## Fix 3: README entries

- **Commit:** `47ab8c0d` (471 writer): file-list entry "final edit list (458 records) … (456 splices)" -> "(471 records)
  … (469 splices)", and a new section "The final pins (Q10, Q11, Q12)". The 474 writer's `d2c8d803` made the parallel
  README changes (474/472, "The final pins (Q13)", and replacing the now-false "edits.json, ledger.json, the pins and the
  checkers are unchanged; re-pinning follows the independent review").
- **Effect:** none on P, applied text, claims, checkers or criteria; descriptive of the drafting directory.
- **Authority:** none needed; `README.md` is a drafting record outside P (it says so itself: "not the plan commit; not adopted").
- **Verdict: OUTSIDE-AMENDMENT.**

## Fix 4: Q12 bracket pin description in S32-PROPOSED.md

- **Commit:** `d2c8d8037dffb6b779b5a25bedda59181fbe7571` (474-record pin).
- **Diff:** in the Q12 [DRAFT] bracket, "on the `edits.json` and `ledger.json` pinned there" -> "on the 471-record
  `edits.json` (sha256 `6057bcd8…4701`) and its `ledger.json` (sha256 `718105a6…aea6`)". Counts (252 entries, 74 added,
  469 splices, 471 records) unchanged.
- **Check:** the digests equal the files at `47ab8c0d` (verified: `6057bcd8bd4c4bdf…`, `718105a66b950f2d…`). Same
  rationale as fix 2. The 477 head carries the same treatment for the Q13 bracket (474-record, `ebb56097…`, verified
  equal to `d2c8d803`), and only the latest (Q14/Q15) bracket still says "pinned there", which is then true.
- **Effect:** as fix 2.
- **Authority:** G1 item 3, "record pins and status".
- **Verdict: AUTHORIZED.**

## Fix 5: "Q15-N1", D487 `reason` ch02:24 -> "ch02:22 (24 in X)"

- **Commit:** `463f406d33a81657a50eb58c8f87a16d64ba5cf0`; carried into `edits.json` by `d7b8ee20a` (one occurrence at
  `e5fa0b46`) and into `ledger.json` by `e682c0959` (preserve_check copies `reason` into the ledger), both re-pinned at `e5fa0b46`.
- **Diff:** one line of `q14-edit-records.json`, D487 `reason` only: "ch02:24 and ch07:14 condition the same
  identification" -> "ch02:22 (24 in X) and ch07:14 …" (1114 -> 1124 characters). `old`, `new`, spans, `part` (3) and
  all other records unchanged.
- **Check:** at H, `book/ch02-substratum.md:22` is the dark-sector sentence ("The storage picture is a proposed
  interpretation…"), so the corrected H-line citation is factually right. No checker reads edit-record `reason` for a
  verdict: `edits_check.py` does not read it; `item2i_check.py`'s `reason` reads are site-map entries; `preserve_check.py`
  only copies it into the ledger, which is rebuilt and pinned.
- **Naming caution:** "Q15-N1" is the nit of the Q15 confirmation review (`q15-confirmation-9a8267e5.md`, at writer's
  discretion, "no owner decision needed"), not N1 of the Q14 review that Q15 says to leave "recorded, unchanged". That
  N1 (D443 heading wording) is indeed unchanged: D443 `new` is still "**Continuous spectra and finite substrata.**";
  N2 (D487 `part` 3) is also unchanged. So the fix does not contradict Q15's "N1/N2/N4 recorded, unchanged". The
  label invites confusion; a distinct name in the final records would help but is not required.
- **Effect:** no applied text, claim, checker or acceptance criterion changes.
- **Authority:** Q15 authorizes "one narrowly scoped correction" of D487 (its re-cut already changed D487's `reason`,
  `revised` and `finding`), "one independent confirmation" and "the 477-record re-pin"; the change is to D487's own
  record metadata, raised by that authorized confirmation, so it is not "another record's text" (Q15: "No other
  record's text changes"). Also within G1 item 3's "record pins and status" as a correction of a record's
  coordinates. It is not a new verification mechanism or acceptance criterion.
- **Verdict: AUTHORIZED.**

## Overall

| Fix | Commit | Applied text / claim / checker / criterion | Authority | Verdict |
|---|---|---|---|---|
| 1 | 810fd76f8 | none | drafting record | OUTSIDE-AMENDMENT |
| 2 | 47ab8c0d5 | none | G1 item 3 | AUTHORIZED |
| 3 | 47ab8c0d5 (and d2c8d8037) | none | drafting record | OUTSIDE-AMENDMENT |
| 4 | d2c8d8037 | none | G1 item 3 | AUTHORIZED |
| 5 | 463f406d3 | none (reason metadata of D487) | Q15 D487 correction + re-pin; G1 item 3 | AUTHORIZED |

**Overall verdict: no DEVIATION.** None of the five fixes changes any old/new text to be applied, any scientific
claim, any checker or any acceptance criterion. Two fall outside P's amendment altogether; three are covered. No owner
disposition is needed. Optional: rename "Q15-N1" in final records to avoid confusion with the Q14 review's N1 that Q15
left unchanged.
