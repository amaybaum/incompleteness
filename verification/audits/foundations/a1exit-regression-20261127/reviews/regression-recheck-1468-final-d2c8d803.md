# Independent review: #1468 regression re-check at H on the final candidate's committed 474-record edit list

Reviewer: independent and non-author. The review was read-only: no push, commit, PR, comment, CI run or GitHub write. I
made no clone and no worktree. Every input was read with `git show` from the existing object store. The tools ran from
scratch copies with `GIT_DIR` set to that store, using the method of the 471-record re-check. Free disk stayed above
13 GB.

- **Candidate:** `d2c8d8037dffb6b779b5a25bedda59181fbe7571`, head of `research/a1exit-amendment-prep-20261128`
  (`git ls-remote`). `47ab8c0d` (the 471-record candidate) is its ancestor. `47ab8c0d..d2c8d803` has six commits, which
  touch only `g1/` files: PREREG-s32.diff, README.md, S32-PROPOSED.md, edits.json, item2ii-lexical-false-positives.json,
  ledger.json, q13-edit-records.json and q13-trace.md. No checker changes.
- **H:** `feca0cd4368d8845ea9570f77844df19098b81d8`. This is `origin/main` and the list's `drafting_base`.
- **Predecessor:** `5f9965ca:evidence/reviews-20261128/regression-recheck-1468-final-47ab8c0d.md` (471 records,
  PASS-WITH-NOTES). Its scratch outputs (`rv-1468d/out`, `rv-1468d/treeX`) are the comparison baseline.
- **Audit tools:** `audit/a1exit-regression-20261127` at `a9d827a7bdb4f07ce160fcc0466bc5ba4b4ba9aa`, still the branch
  head. `delta.py` sha256 is `801d48d1…2dda`, the same as the predecessor's.

## Verdict: PASS-WITH-NOTES

- **Mechanical result.** `recheck.sh` at H on the committed `g1/edits.json` exits **0, CLEAN**. The file has 474
  records and its sha256 is `ebb56097…08daa`, the §32.10 pin.
  - 374 manuscript edits, all 374 applied, 0 not applicable.
  - Token loss is exactly the baseline's three tokens (`token_loss_difference` `{}`).
  - 0 prediction or status table rows are touched.
  - The drift `d7794dc9..H` is empty.
  - `site_edits` is empty, so `h_independent` is true.
- **RUNBOOK §3 site reading turns it into READ.** RUNBOOK §3 makes every CLEAN conditional on a by-file-and-line check
  against the REPORT §§4–6 site lists, and says "a hit there is read as READ".
  - D483 is at ch06:62, which is listed in REPORT §5 (X-47), in the §5 ledger reading ("Except SM:645 = ch06:62") and in
    the §5 table row "T-violation exactly zero".
  - D484 is its FULL mirror (FULL:1573 at H). Its H line has the same text as ch06:62.
  - Both records carry `row` "-", so the mechanical `site_edits` test cannot catch them. This is the weakness that
    RUNBOOK §3 names.
- **§5 reread.** As RUNBOOK §3 requires, I reread §5 for this site (§3 of this review). Its reading holds unchanged:
  - the numerics clause ($L = 4, 6$, $q = 2, 3, 5$, $n = 1, \ldots, 12$, "exactly zero") is byte-unchanged;
  - the edit adds the premise of SM Theorem 19, the counting hidden prior of a finite model. That premise is the row's
    own "evidence for the finite case only" reading.
  - No PLAN §3 finding results.
  - The integrated `--compare-tree` is not required, because no row or lost token is listed.
- **D482 (Substratum:46, F1).** It is not at any §§3.1/4/5/6 site. It changes no number and no table. It adds the
  horizon-calibration condition.
- **The other 471 records** are identical to the 471-record list in every field. The 471 records also keep their
  relative order, and D482–D484 are appended at positions 471–473.
- **After-tree.** X differs from the predecessor's X in exactly 3 lines: Sub:48, ch06:62 and FULL:1575.
- **No prediction number or table row is touched or lost.**
- **Notes.** The reasons for "WITH-NOTES" are:
  - N1, restated: the attestation is conditional on F's bytes;
  - N3, carried: the writer's delta note is still owed;
  - N4, carried and extended;
  - N5, restated: off-`main` support;
  - N6, carried;
  - N7, new and editorial: a line number in the D482 `reason`.

  **None needs an owner decision.**

## 1. Inputs (exact objects)

| Input | Object | Check |
|---|---|---|
| H | `feca0cd4368d8845ea9570f77844df19098b81d8` | `= origin/main` |
| Final list | `d2c8d803:verification/audits/foundations/a1exit-amendment-prep-20261128/g1/edits.json` | sha256 `ebb56097da3f91263dd6ce6fc6f7a5b071846594f8b0d6549b50852630308daa` = the §32.10 pin (`S32-PROPOSED.md` line 832, "\| `edits.json` \| `ebb56097da3f91263dd6ce6fc6f7a5b071846594f8b0d6549b50852630308daa` \|"). 474 records with 474 distinct ids; `drafting_base` = H. Used as is |
| `edits_check.py` | `d2c8d803:…/g1/checkers/edits_check.py` | sha256 `1a8cd8753c0b70abfea014d749528fbf6a97b3178918a1430c4e9d3d0afbce3f` = the pin (line 834), unchanged since `47ab8c0d` |
| `PREV_EDITS` | `4c79be64:verification/audits/foundations/a1exit-deletion-20261121/edits.json` | sha256 `528f146d03b29cbc3d7dc29948e3dd1d4cd26f4d36e6e009f032e24f9462dec1` (= RUNBOOK §1) |
| 471-record list | `47ab8c0d:…/g1/edits.json` | sha256 `6057bcd8bd4c4bdfc0933c793466d802899e33eb97563364be2df1a167ca4701` (the predecessor's input) |
| Ledger | `d2c8d803:…/g1/ledger.json` | sha256 `8d2ec3e31311fa54d427852a36699fdf0caa01df5cdbe54661ca1cccdfeaa8d1` = the pin (line 833) |
| Q13 records | `d2c8d803:…/g1/q13-edit-records.json`, `q13-trace.md` | For all three records, every shared field equals `edits.json`. `old_sha256` and `new_sha256` match the bytes |
| Wording sources | `7dcb315a:evidence/reviews-20261128/scientific-delta-final-47ab8c0d.md` (sha256 `5623f67e…b1c0`), `…/item2ii-classification-47ab8c0d/review.md` (sha256 `c91387e4…e1929`), both = the S32 §32.8 table | D482's `new` occurs verbatim in the delta review. D483/D484's two inserted phrases occur verbatim in the classification: "Under the counting hidden prior of a finite model, the correspondence" and "it is, under that prior, a direct consequence" |

**List-level delta (471 → 474).** I computed it directly from the two lists, comparing every field, `reason` included:
- added: D482, D483, D484; removed: none; changed: none;
- the top-level fields (`schema`, `drafting_base`, `previous_base`, `step2_merged`, `note`, `retired_ids`) are identical;
- the 471 shared ids appear in the same order. D482–D484 are the last three entries.

**Content digest.** I used the predecessor's method, the sha256 of the compact JSON of the sorted `(id, file, old, new)`:
- the 471 records, taken from the 474-record list: `d3e46a3bfaae7f822994ef8ccd70de05a9d25de522800bd961c748ed6f58da73`.
  This equals the predecessor's digest of its 471-record list;
- all 474 records: `60d8098a553fe1bdf6f3663f2c096229690804daa6ec5f67fd6a09dc66d8b37f`.

## 2. Results at H (structured outputs; the exit status decides, §A.44)

`sh recheck.sh H PLAN_DIR PREV_EDITS AUDIT_DIR OUT` gives **exit 0**: "CLEAN: only the listed edits are read and
classified (PLAN §3)". Digests of the outputs:
- `recheck.json`: sha256 `327bb609e10c1c88ebe941539c7c81f13235d64a7af6df1b993c0750ffc302e7`;
- `delta.json`: `24a82cefcf38d620c156cd08da86a23eff2210320f920504025e97beb88fdbf1`;
- `delta.out`: `1744bd23cf0df74894b672f450ec6f8d098eeba8b5b42a623bc6a55150101f9f`;
- `drift.json`: `7c8890df3c67e58789ea1da1862f60ac980c32375d710d773a0efcda60a28f0f`, byte-identical to the predecessor's;
- `drift.out`: "files changed: 0; tokens lost in total: 0; changed table lines by class: {}";
- `drift-stat.txt`: empty (0 bytes).

```
outcome CLEAN; not_applicable []; token_loss_as_baseline True; token_loss_difference {}
prediction_or_status_rows []; drift_nonempty False; site_edits []; h_independent True
read.added   D402 D403 D410 … D481 D482 D483 D484   (77)
read.removed D184 D185 D255 D256
read.changed D070 D202 D203 D243 D251 D252 D366 D369 D375 D376 D385 D386   (as at 471)
read.reason_only []; number_or_table_edits_among_them D402 D410 D412 D414 D415   (unchanged)
```

**Comparison with the predecessor's outputs:**
- `delta.out` differs in exactly two lines:
  - "371 manuscript edits, 371 applied" → "374 manuscript edits, 374 applied";
  - the `edits added:` list gains D482 D483 D484.

  The per-file token lines, "tokens lost in total: 3", the fifteen `edit … numbers` lines and "edits touching a
  prediction or status table row: 0" are unchanged.
- `delta.json` differs only in `added`, `applied`, `manuscript_edits`, `edits_sha256` and `listed_rows`. In
  `listed_rows`, the new entries are D482 → X-70 and D483, D484 → "-". `tokens` and `edits` are identical.
- `recheck.json` differs only in `edits_sha256` and in `read.added`, which gains D482–D484.

**Line-level controls.** `lines.py` uses `baseline.py`'s tokenizer and `tables_index` and the pinned
`edits_check.variant`, and applies all edits in list order per file, as `delta.py` does. Results for D482–D484:
- each `old` occurs once at H and once at its point of application;
- `variant` returns the record's own `old`/`new`;
- `tables_index` is None at the H line and at the X line, and no edited line starts with `|`;
- tokens lost and gained are `{}`, both on the span (`old` → `new`) and on the whole line (H line → X line).

Lines, H → X: D482 Sub:46 → 48; D483 ch06:62 → 62; D484 FULL:1573 → 1575. Each record is one line.

**Tree control.** `delta.py --tree-out` wrote X. Its printed report is byte-identical to `out/delta.out`. `diff -r`
against the predecessor's 471-record X gives exactly 3 changed lines (`NcN`, no added or deleted lines):
`papers/Substratum.md:48`, `book/ch06-matter-content.md:62` and `book/The-Incompleteness-of-Observation-FULL.md:1575`.
These are the X lines of the three records. In X, ch06:62 and FULL:1575 are byte-identical (§A.14).

## 3. §3.1 reading of D482–D484 (per-item table)

**Site lists.** These are the REPORT §§4–6 lines at `d7794dc9`, which equal the lines at H because the drift is empty:
- **§4:** M:362, 568, 570, 572, 592, 610, 654, 784; Sub:533; ch04:146 = FULL:1250; Intro:135–137.
- **§5:** appA:30, 85, 217; SM:645, 713, 742–759, 765, 783, 801, 813, 817, 1138, 1140, 1144, 1261, 1267, 1300, 1302,
  1656; ch04:48; **ch06:62**, 94, 208; ch19:152, 198; appC:112, 273; ch18:170, 244; ch09:192; M:732; FULL:4901, 4975,
  5268.
- **§6:** M:736/738, SM:809, SM:811, GR:58, GR:540, GR:551.
- **§3.1 lines also checked:** GR:58 and GR:88, ch07:42, FULL:1907 and Sub:157 (calibration chain X-70–X-72); Str:320,
  Str:1224; M:742; and the X-63 lines Sub:56, 401, 407, 542.

**`sites.py` results.** `sites.py` checks each record's H line against these lines in four ways: by exact line, by
lines within ±3, by line text (mirror test), and by whether `old` occurs inside a site line. For the three records:
- **D482:** all four tests are empty. The nearest Sub site is Sub:56 (X-63), ten lines away.
- **D483:** all four tests hit `s5 book/ch06-matter-content.md:62`.
- **D484:** the mirror test and the `old`-in-site test hit `s5 ch06:62`. FULL:1573 is not on the §5 list by line
  (see N4).

The "Owner?" column says whether the item needs an owner decision. The authority for all three records is Q13: "#1477
comment 7256896938 (`amaybaum`, 2026-11-29T13:54:50Z)", quoted in S32 §32 as "Approved: Q13 as proposed — F1 and D-1
(three records, reviewers' exact wording); … with independent review before re-pinning at 474 records". I read the
quote from the record files and did not fetch the comment.

| # | Edit | Site at H (X), row | Exact change (`old` → `new`) | Table / tokens | §§4–6 site | Class (PLAN §3) | Owner? |
|---|---|---|---|---|---|---|---|
| 1 | D482 (F1) | Sub:46 (48), X-70 | "The Bekenstein-Hawking entropy is the storage capacity of the partition boundary. The action scale ℏ is the conversion factor between storage geometry and read-write statistics." → "Under the conditions of the horizon calibration ([GR §8.5(b)]), the Bekenstein-Hawking entropy is the storage capacity of the partition boundary and the action scale ℏ is the conversion factor between storage geometry and read-write statistics." | none / 0 lost, 0 gained (span and line) | no | changed, justified: it adds the condition of the horizon calibration, which GR §8.5(b) states at H (GR:627: "If, in addition, H-count holds for the hidden sector of $\mathcal{S}$, H-slope, H-frame and the H-Hawking conditions hold at its horizon, … local boost structure … and the symmetric detailed-balance rate ratio holds"). D463's first sentence on the same line is byte-unchanged ("Under H-count [GR §2] and conditional on the coupling step of [GR §6.2], the $10^{122}$ CC discrepancy …"), and its $10^{122}$ token is kept. No calibration value ($\hbar=c^3\epsilon^2/(4G\sigma)$, $1/4$) is on the line. This removes a finding-3 risk | no (Q13) |
| 2 | D483 (D-1) | ch06:62 (62), "-" (the frozen map has X-47) | One 725-byte splice making two replacements: "The correspondence is a bijection between two finite sets of hidden states" → "Under the counting hidden prior of a finite model, the correspondence is a bijection between two finite sets of hidden states"; and "it is a direct consequence of the substratum's bijection structure" → "it is, under that prior, a direct consequence of the substratum's bijection structure". The bytes between them are unchanged, including "numerically, the T-violation of the visible transition counts is exactly zero for ring sizes $L = 4, 6$, alphabet sizes $q = 2, 3, 5$, and all times $n = 1, \ldots, 12$" | none / 0 lost, 0 gained (span and line) | **yes: §5 (X-47)**. Read as READ, and §5 reread (below) | changed, justified: it states Theorem 19's premise at the book site. At X, SM:641 (D391, X-16) reads "let the hidden prior be the counting measure on a finite $\mathcal{C}_H$", and ch06:10 at H reads "gives reciprocal transition counts under the counting hidden prior of a finite model". The finite numerics and their value are unchanged. The conclusion is narrowed to the theorem's proved scope, not widened | no (Q13) |
| 3 | D484 (D-1, FULL mirror) | FULL:1573 (1575), "-" | `old` and `new` byte-identical to D483 | none / 0 lost, 0 gained | yes, by mirror of ch06:62 (mirror test) | as row 2 | no (Q13) |

**§5 reread (H-independence of §5 for this site).** The REPORT §5 table row is "T-violation exactly zero | SM:645 =
ch06:62 | substratum rings $L=4,6$, $q=2,3,5$ | an exact finite check of a finite-carrier counting lemma (X-16, F). It is
evidence for the finite case only and is stated with its sizes". After D483 and D484:
- The value, its sizes and its times are byte-unchanged at ch06:62 and FULL:1575. SM:645 is not edited (SM:645 is
  identical in H and X; SM:641 changes through D391, already in the 471-record list).
- The counting lemma is now stated at the book site with its premise, the counting hidden prior of a finite model. This
  premise is the "finite-carrier" scope the §5 row already assigns. The site therefore says what §5 reads it as saying.
- No finite-lattice value is presented as an approximation of ℤ^d, and no L → ∞ value is presented as more than
  numerical evidence (PLAN §3 finding 4). The lattice here is the substratum ring, which §5's ledger reading already
  excepts.
- §5's closing sentence still holds: "None of these readings is changed by the A1-exit changes." §§3.2, 4 and 6 are
  untouched by the three records: no §4 or §6 site is edited, and D482 adds a condition but renames none.

**PLAN §3 findings 1–4 for the three records:**
1. No number, unit, uncertainty or comparison changes.
2. No status label changes, and no table line is touched.
3. No result is made unconditional. All three records add a condition: the horizon calibration of GR §8.5(b), or the
   counting hidden prior of a finite model.
4. No lattice or L → ∞ statement changes. The ch06:62 numerics are byte-unchanged.

**C1 and R1 (REPORT §6, §3.1).** GR:58, GR:88, GR:540, GR:551, ch07:42, FULL:1907 and Sub:157 are not touched. M:736/738,
SM:809 and SM:811 are not touched. D482 adds the horizon-calibration conditions to the BH-entropy and ℏ statements and
prints no claim for coupled bijections. **C1 and R1 hold.**

**The other 471 records.** The predecessor's 43 rows, and its carried rows, still apply:
- the 471 records are identical in every field (digest `d3e46a3b…da73`);
- outside the 3 lines above, X is byte-identical to the predecessor's X;
- the drift is identical (empty).

## 4. Prediction numbers and table rows (task item 3)

- `prediction_or_status_rows` is `[]`. The table-row count line and every `edit … numbers` line of `delta.out` are
  unchanged from the 471-record run.
- `delta.json`'s per-file `tokens` object is identical to the 471-record run's. `tokens_lost_total` = 3 = baseline:
  `Substratum.md {'4':1}`, `glossary.md {'10^122':1}`, `FULL.md {'10^122':1}`.
- D482–D484 each lose `{}` and gain `{}` on their span and their line, and `tables_index` is None at H and X.
- X differs from the 471-record X in 3 prose lines only. No table line changes, and no line is added or removed.
- **No prediction number or table row is touched or lost.**

## 5. Notes

**N1 (restated for the final candidate): closed for #1468 by the committed list, and conditional on F's bytes.** No
owner decision is needed.
- The run used the committed `g1/edits.json` (sha256 `ebb56097…08daa` = the §32.10 pin) and the pinned
  `edits_check.py` (`1a8cd875…ce3f`).
- At `d2c8d803` the plan's record directory still holds the frozen files:
  - `a1exit-deletion-20261121/edits.json` is the frozen blob `ec384fdfbc12937b860e2f226355e8c5d94820a5`
    (sha256 `528f146d…`);
  - `a1exit-deletion-20261121/edits_check.py` (blob `1153e039`) has sha256
    `2856e58c65817865a57fc34851ab3319d1cdda86f72f76a77fc6c063b2f1d98c`.
- `g1/README.md` says: "`edits.json` and `ledger.json`: the final edit list (474 records) and its ledger at H (472
  splices in 48 files), pinned in §32.10. The plan commit carries them in the plan's record directory."
- The attestation holds for F exactly when both of the following hold:
  - F's record-directory `edits.json` has sha256 `ebb56097…08daa`, or at least content digest `60d8098a…b37f`;
  - its `edits_check.py` has sha256 `1a8cd875…`.

  A difference in `(id, file, old, new)` or in `variant()` reopens the re-check. A difference in non-edit fields does
  not change the outcome but needs a row.

**N3 (carried): the writer's delta note is still owed.** No owner decision is needed.
- RUNBOOK §3 asks for one §3.1 row per listed edit "in a short delta note". There are now 93 listed edits: 77 added, 4
  removed and 12 changed.
- This review and its predecessors are an independent classification.
- REPORT's verdict and §7 should read "374 edits at H".

**N4 (carried, extended): REPORT and the site test are editorial.** No owner decision is needed.
- The line and PR references in REPORT and PLAN remain editorial.
- **New:** REPORT §5 names the site "SM:645 = ch06:62" but does not list ch06:62's FULL mirror (FULL:1573 at H) by
  line. Only the mirror test caught D484.
- **New:** D483 and D484 carry `row` "-", although `q13-trace.md` and their `reason` say "The site is on the frozen map
  at row X-47 (finite-L numerics), whose reason does not cover the finiteness premise". So `site_edits` and
  `h_independent` cannot flag them, as RUNBOOK §3 warns ("An edit at a site that §§4–6 list by line but whose record
  names another row is not caught by this test"). The by-line reading above caught them and found no regression. The
  outcome does not depend on the row field.

**N5 (restated for the final candidate): off-`main` support, for the landing under §A.42 item 8.** No owner decision is
needed.
- None of the inputs this review rests on is reachable from `main`. `git merge-base --is-ancestor <c> H` is false for
  each of:
  - `d2c8d803`, the candidate: `g1/edits.json`, `g1/checkers/edits_check.py`, `ledger.json`, and the q13 records and
    trace. It replaces `47ab8c0d` as the source;
  - `47ab8c0d`, the 471-record list used for the delta;
  - `4c79be64`, which is P and holds `PREV_EDITS`;
  - `a9d827a7`, the audit tools, RUNBOOK and REPORT;
  - `5f9965ca`, the predecessor review;
  - `7dcb315a`, the delta review and the item 2 (ii) classification that supply the Q13 wording. S32 lines 801–802
    classify these two as "support off `main` … a gap until the review lands on `main`, no later than the records".
- H is not an ancestor of `d2c8d803`. The candidate names H by id (`drafting_base`).
- Each gap closes when the plan record, the audit branch and the evidence-review branch land, as REPORT §9, RUNBOOK §7
  and S32 §32.8 state.
- The Q13 owner record is to be quoted with its author and time where it lands (§A.42 item 7). The S32 Q13 paragraph
  already quotes it.

**N6 (carried, editorial).** The `reason` of D202 and D203 still does not record the Q7 re-cut. These two records are
unchanged since the 471-record list. No owner decision is needed.

**N7 (new, editorial): the D482 `reason` mixes line numberings.** No owner decision is needed.
- It reads "Substratum:46 at H (48 in X)" and then "the book's parallel passage (ch02:24) conditions both statements".
- ch02:24 is the X line. At H the passage is ch02:22: "With the stated calibration conditions, $\hbar$ relates the
  boundary geometry to the unitary group's parameter."
- `q13-trace.md` carries the same "ch02:24".
- `reason` is not an edit field and is outside `delta.py`'s change key, and no applied byte depends on it.

**Observations (not findings).**
- `q13-trace.md` is headed "(DRAFT, not adopted)", and the S32 Q13 paragraph keeps a "[DRAFT: …]" bracket. This is the
  same form as Q7–Q12 at this commit; it is the writer's to clear at the plan commit.
- `Substratum.tex`/`.pdf` and the FULL artifacts are generated artifacts, regenerated at execution.

## 6. What was not done

- I did not redo the scientific delta review, and I did not judge the Q13 wording beyond the §3.1 and §5 checks above.
  I did not fetch the owner comments.
- I did not re-run the integrated `baseline.py --compare-tree`. RUNBOOK §3 requires it only where a row or lost token is
  listed. None is: X differs from the predecessor's controlled after-tree in 3 prose lines, none of them a table line
  and none changing a token. Its table-row and lost-token findings therefore carry over.
- I edited no audit or plan record.

Working files, all scratch, in `…/workspace/rv-1468e/`:
- `plan/`: `edits.json` (474 records) and `edits_check.py`;
- `in/`: the 471-record list, `prev-edits.json`, the q13 records and trace, S32, README, ledger, and the two Q13 source
  reviews;
- `out/`: the `recheck.sh` outputs;
- `tree/`: the audit tools at `a9d827a7`;
- `treeX/`: the after-tree, and `tree.out`;
- `lines.py`/`lines.json`: the line controls, sha256 `d1d40c4f…3a34`;
- `sites.py`/`sites.json`: the site test, sha256 `c820a6c2…1da7`;
- `progress.md`.
