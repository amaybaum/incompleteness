# Independent review: #1468 regression re-check at H on the final candidate's committed 432-record edit list

Reviewer: independent, non-author. Read-only: no push, commit, PR, comment, CI run or GitHub write. No clone and no
worktree. Every input was read with `git show` from the existing object store. The tools ran from scratch copies with
`GIT_DIR` set to that store, using the predecessor's method. Free disk fell from 1188 MB to 883 MB during the run,
through writes outside this folder (this folder is about 5 MB). It stayed above the 800 MB stop.

- **Candidate:** `4620565c9e7a95c1ac9d89bb1e4702ada1ad12b9`, the head of `research/a1exit-amendment-prep-20261128`
  (`git ls-remote`). The local branch ref is stale at `c20f1fb4` and was not used.
- **H:** `feca0cd4368d8845ea9570f77844df19098b81d8`, which is `origin/main` (`git ls-remote`).
- **Predecessor:** `96d8603506b43d9bdd01ca0b643b851c56d9ca0b:evidence/reviews-20261128/regression-recheck-1468-final-12ee265f.md`.
  It reached PASS-WITH-NOTES on a reconstructed 427-record list.
- **Audit tools:** `audit/a1exit-regression-20261127` at `a9d827a7bdb4f07ce160fcc0466bc5ba4b4ba9aa`. That is the full
  id of `a9d827a7`, and the branch head is still there (`git ls-remote`).

## Verdict: PASS-WITH-NOTES

- `recheck.sh` at H on the **committed** `g1/edits.json` (432 records, sha256 = the §32.10 pin) exits **0, CLEAN**.
  - 332 manuscript edits, 332 applied, 0 not applicable.
  - Token loss is exactly the baseline's three tokens.
  - 0 prediction or status table rows are touched.
  - The drift `d7794dc9..H` is empty.
  - `site_edits` is empty, so `h_independent` is true.
- The only new edits are D438–D442 (the Q4 records). Under RUNBOOK §3 I gave each a §3.1 reading against the REPORT
  §§4–6 site lists, by file and line.
  - None lies at a §§4–6 site.
  - None is in a table. appA:117 is the prose paragraph "**Consistency relations.**" after the §A.4.2 table and its
    summary statistics. It is not a table row.
  - None loses or gains a number token. No count or value changes.
  - None is a finding under PLAN §3.
- The after-tree X differs from the predecessor's 427-record after-tree in exactly five lines: appA:117, FULL:3748,
  FULL:5568, Str:467 and ch14:144. These are the five Q4 records' lines.
- N1 is closed by the committed list for the purpose of #1468. N5 is restated: off-`main` support remains, and it closes
  at landing. Neither note, and no other note, needs an owner decision.

## 1. Inputs (exact objects)

| Input | Object | Check |
|---|---|---|
| H | `feca0cd4368d8845ea9570f77844df19098b81d8` | `= origin/main` |
| Final list | `4620565c:verification/audits/foundations/a1exit-amendment-prep-20261128/g1/edits.json` | sha256 `84195977f6341d3d6e2d9ce0cebae08292728a097701f3785598a9eca5869fb6` = §32.10 `edits.json` pin. 432 records, 432 distinct ids. `drafting_base` = H. Used as is, with no reconstruction |
| `edits_check.py` | `4620565c:…/g1/checkers/edits_check.py` | sha256 `1a8cd8753c0b70abfea014d749528fbf6a97b3178918a1430c4e9d3d0afbce3f` = §32.10 pin. Byte-identical to the predecessor's copy |
| `PREV_EDITS` | `4c79be64:verification/audits/foundations/a1exit-deletion-20261121/edits.json` | sha256 `528f146d03b29cbc3d7dc29948e3dd1d4cd26f4d36e6e009f032e24f9462dec1` (= RUNBOOK §1) |
| Audit tools | `a9d827a7`: `delta.py` (sha256 `801d48d1…2dda`, = predecessor), `final-h/{drift.py,evaluate.py,recheck.sh}`, `a1exit-regression-20261121/{baseline.py,snapshot.json,PREREG.md}` | `baseline.py check` PASS: "snapshot.json regenerates byte for byte from 1c7eedc4… (sha256 2db7832d…88c8)" |
| `q4-edit-records.json` | `4620565c:…/g1/` (sha256 `6fe5e2a891c35bfd5866e7277398a3ea9b406f52369b1e8c19b4c389cab0f7c7`) | Every shared field of D438–D442 equals the `edits.json` record. `old_sha256`/`new_sha256` match the `edits.json` bytes. `old_H_line` equals the line I measured (117, 5566, 467, 144, 3746). `old_count_H` = 1. Authority: "owner decision Q4, #1477 comment 7251598127 (amaybaum, 2026-11-29)" |

**Content digest.** The method is the predecessor's §1: sha256 of the sorted `(id, file, old, new)`.
- All 432 records: `31238a3311da8c4eb2c9f1af152930006aee43ce6bb0d46776e0f988adb28524`.
- The 427 records other than D438–D442: `d58fabe02be0efd18866ecbac9a51f11fc3a43e96b6172e1662e14f5c6c091d4`. This is
  exactly the predecessor's value.
- I compared every field of every record with the predecessor's reconstruction (`rv-1468b/plan/edits.json`). The only
  difference is `revised` on D251 and D252: the reconstruction had "PREREG §32 (Q2 finding 3)", and the committed file
  has "PREREG §32 (Q2)". The reconstruction's text was the predecessor's own supplied value. `revised` is not an edit
  field, so this changes no applied byte.

## 2. Results at H (structured outputs; the exit status decides, §A.44)

`sh recheck.sh H PLAN_DIR PREV_EDITS AUDIT_DIR OUT` → **exit 0**, "CLEAN: only the listed edits are read and classified
(PLAN §3)". Digests:
- `recheck.json` sha256 `62d6d4eb1166a3f026f87cf2d23ea4c135fd0034c1ee6d0dd8bc458f02825839`;
- `delta.json` `0a4790672de960b24bf155c7b40f227314f3ed074b674ea50b3ee1ad08dc2e41`;
- `delta.out` `f4cacc0338e4714a13226617beb1a9d56839bddbc8d4b1dd2ef9788403744c00`;
- `drift.json` `7c8890df3c67e58789ea1da1862f60ac980c32375d710d773a0efcda60a28f0f`, byte-identical to the predecessor's;
- `drift-stat.txt` is empty (0 bytes).

```
outcome CLEAN; not_applicable []; token_loss_as_baseline True; token_loss_difference {}
prediction_or_status_rows []; drift_nonempty False; site_edits []; h_independent True
read.added   D402 D403 D410 D411 D412 D413 … D437 D438 D439 D440 D441 D442   (35)
read.removed D184 D185 D255 D256
read.changed D251 D252 [new,revised]; D366 D369 [old,revised]; D375 D376 D385 D386 [new,old,revised]
read.reason_only []; number_or_table_edits_among_them D402 D410 D412 D414 D415
```

**Against the predecessor's outputs:**
- `recheck.json` differs only in `edits_sha256` (`4637028d…` → `84195977…`) and in `read.added`, which gains exactly
  D438 D439 D440 D441 D442.
- `delta.out` differs in two lines only:
  - "327 manuscript edits, 327 applied" → "332 manuscript edits, 332 applied";
  - the `edits added:` list gains D438–D442.
- The per-file token lines and "tokens lost in total: 3" are unchanged. No D438–D442 line appears among the `edit …
  numbers` lines. `delta.py` prints every edit whose number lists differ or that lies in a table, so none of the five
  does either.

**Line-level controls** (`lines.py`, using `baseline.py`'s tokenizer and `tables_index`, and the plan's
`edits_check.variant`):
- Each `old` occurs once at H and once at its point of application.
- `variant` returns the record's own `old`/`new`.
- `tables_index` is None at the H line and at the X line for all five.
- Each line's tokens are identical at H and in X (lost {}, gained {}).
- On each line, the bytes outside the edit span are identical.

**Tree control.** I wrote X with `delta.py --tree-out` and compared it with the predecessor's X using `diff -r`. The
result is exactly five changed lines and nothing else: FULL 3748c3748 and 5568c5568, appA 117c117, ch14 144c144,
Str 467c467. X sha256 values:
- appA `55a1593a…475b`;
- FULL `0b574f95…f9ea`;
- Structure `caab9aff…122e`;
- ch14 `ca16ae42…6971`.

## 3. Per-item table (§3.1 reading of the five records added since the predecessor's list)

These are the REPORT §§4–6 sites (lines at H; the drift is empty, so they are `d7794dc9`'s lines):
- **§4:** M:362, 568, 570, 572, 592, 610, 654, 784; Sub:533; ch04:146 = FULL:1250; Intro:135.
- **§5:** appA:30, 85, 217; SM:645, 713, 742–759, 756, 765, 783, 801, 813, 817, 1138, 1140, 1144, 1261, 1267, 1300, 1302,
  1656; ch04:48; ch06:62, 94, 208; ch19:152, 198; appC:112, 273; ch18:170, 244; ch09:192; M:732; FULL:4901, 4975, 5268.
- **§6:** M:736 (M:738 after), SM:809, SM:811, GR:58, GR:540, GR:551.

REPORT §3.1 also lists:
- the calibration chain X-70–X-72: GR:58, GR:88, ch07:42, FULL:1907, Sub:157;
- the Structure table rows Str:320 and Str:1224;
- "All prediction-table rows (appA, …)".

| # | Edit | Site at H (X line) | Change | Table / row | Tokens lost | §§4–6 site | PLAN §3 class | Owner decision? |
|---|---|---|---|---|---|---|---|---|
| 1 | D438 | appA:117 (117), row X-70 | "is a self-consistency condition that fixes only" → "is a self-consistency condition, conditional on H-count, H-slope, H-frame, the H-Hawking conditions, local boost structure at the horizon and the symmetric detailed-balance rate ratio ([GR §8.5(b)]), that fixes only" | none. A prose paragraph in §A.4.2 after the G-row table (G2–G13, lines ≈106–113) and "**Summary statistics.** Counts: 4 C + 2 L + 1 E. Total: 7." (line 115), both byte-unchanged. "Four gravitational-sector results … the counts above do not include them" is unchanged | 0 (16 tokens at H = 16 in X) | no. appA's §5 sites are 30, 85 and 217 | changed, justified. A condition is stated on the horizon-calibration clause, matching the next sentence's 1/4 condition and GR §8.5(b). No value changes: $\epsilon = 2\sqrt{\sigma}\,l_p$, $\hbar = c^3\epsilon^2/(4G\sigma)$, $\epsilon/\sqrt{\sigma} = 2\,l_p$ and $3.9\times10^{-5}$ are kept. No count or class changes | no (Q4, #1477 c.7251598127) |
| 2 | D439 | FULL:5566 (5568) | mirror of D438, with the same bytes. The H line equals appA:117 at H, and the X line equals appA:117 in X | none | 0 | no. FULL's §§4–6 sites are 1250, 4901, 4975 and 5268 | as row 1 | no (Q4) |
| 3 | D440 | Str:467 (467), row X-70 | "and the area-law coefficient;" → "and the area-law coefficient, conditional on H-count, H-slope, H-frame, the H-Hawking conditions, local boost structure at the horizon and the symmetric detailed-balance rate ratio ([GR §8.5(b)]);" | none. Structure's table-row sites Str:320 and Str:1224 are untouched | 0 (tokens 3, 2, 4 kept) | no | changed, justified. An unconditional "fixes" becomes conditional, which removes a PLAN finding-3 risk. "the open Level-G3 target" is unchanged | no (Q4) |
| 4 | D441 | ch14:144 (144), row X-70 | "the entropy bound follows from the framework's commitments at the substratum level," + " under the conditions of the horizon calibration (H-count, H-slope, H-frame, the H-Hawking conditions, local boost structure at the horizon and the symmetric detailed-balance rate ratio; [GR §8.5(b)])," | none | 0 (no tokens on the line) | no. ch14 has no §§4–6 site | changed, justified. The bound's derivation is made conditional, consistent with appA row G2 (class C), which is unchanged. The computational-bound clause is unchanged | no (Q4) |
| 5 | D442 | FULL:3746 (3748) | mirror of D441, with the same bytes. H and X lines equal ch14:144's | none | 0 | no | as row 4 | no (Q4) |

**Carried rows.** The predecessor's rows 1–27, and its own carried rows, still apply:
- the 427 records other than D438–D442 have the same `(id, file, old, new)` (digest `d58fabe0…`);
- outside the five lines, X is byte-identical to the predecessor's X;
- the drift is identical (empty).

**Site test.** D438–D442 carry `row` X-70. That is not one of the X-47, X-48, X-11 or X-71 rows that `site_edits`
tests, so the mechanical test could not catch them. The by-file-and-line reading above is therefore the check, as
RUNBOOK §3 requires. It finds no hit.

**C1 and the calibration chain (REPORT §6, §3.1).**
- GR:58, GR:88, GR:540, GR:551, ch07:42, FULL:1907 and Sub:157 are not touched by D438–D442. No GR record was added.
- Each new record adds H-count, and with it the finite-total-system condition C1 carries, to a horizon-calibration or
  area-law statement. No record prints a claim for coupled bijections, and none makes a claim unconditional.
- The condition list added matches GR:627 at H. It is also the list of ch07:260 at H, "(H-count, H-slope, H-frame,
  H-Hawking, local boost structure at the horizon and the symmetric detailed-balance rate ratio; see [GR §7.3])".
- **C1 holds.**

**Correction to the predecessor.** Its N2 says "appA:117 already carries '[GR §8.5(b)]' at H. No new record touches a
table cell or appA." On the 432-record list, D438 now touches appA:117. It touches no table cell there (row 1). The
first sentence of that N2 still holds for the 1/4 sentence on that line.

## 4. Exact quotes (H line, then the changed span in X)

- **appA:117 = FULL:5566.**
  - H: "The horizon calibration — the discreteness scale $\epsilon = 2\sqrt{\sigma}\,l_p$ and the action scale
    $\hbar = c^3\epsilon^2/(4G\sigma)$, algebraically one relation — is a self-consistency condition that fixes only
    $\epsilon/\sqrt{\sigma} = 2\,l_p$, not an independent determination (Ch 7 §7.3–§7.4). The Bekenstein-Hawking
    coefficient $1/4$ is the ratio $2\pi/8\pi$ … that the horizon calibration matches, conditional on H-slope and the
    further conditions of [GR §8.5(b)]; …"
  - X: "… algebraically one relation — is a self-consistency condition, conditional on H-count, H-slope, H-frame, the
    H-Hawking conditions, local boost structure at the horizon and the symmetric detailed-balance rate ratio
    ([GR §8.5(b)]), that fixes only $\epsilon/\sqrt{\sigma} = 2\,l_p$, not an independent determination …". The rest
    of the line is byte-identical.
- **appA:115 (H = X):** "**Summary statistics.** Counts: 4 C + 2 L + 1 E. Total: 7. G11, an open research target, is
  not counted. …"
- **Str:467.**
  - H: "OI's [GR §3–§5] fixes the horizon calibration $\hbar = c^3\epsilon^2/(4G\sigma)$ and the area-law coefficient;
    the covariant field equations and an emergent spin-two sector are the open Level-G3 target ([GR §3.2, §8.7])."
  - X: "… and the area-law coefficient, conditional on H-count, H-slope, H-frame, the H-Hawking conditions, local boost
    structure at the horizon and the symmetric detailed-balance rate ratio ([GR §8.5(b)]); the covariant field
    equations …"
- **ch14:144 = FULL:3746.**
  - H: "…; the entropy bound follows from the framework's commitments at the substratum level, the computational bound
    from those commitments joined to the explicit model."
  - X: "…; the entropy bound follows from the framework's commitments at the substratum level, under the conditions of
    the horizon calibration (H-count, H-slope, H-frame, the H-Hawking conditions, local boost structure at the horizon
    and the symmetric detailed-balance rate ratio; [GR §8.5(b)]), the computational bound from those commitments
    joined to the explicit model."
- **GR:627 (H = X):** "*(b) Conditional universality.* If, in addition, H-count holds for the hidden sector of
  $\mathcal{S}$, H-slope, H-frame and the H-Hawking conditions hold at its horizon, the emergent description has local
  boost structure there … and the symmetric detailed-balance rate ratio holds …"
- **Str:453 (H = X), the wording D441 follows:** "any horizon entropy in OI's framework is bounded by $A/4$ under the
  conditions of the horizon calibration stated below".

## 5. Notes

**N1 (restated for the final candidate): closed for #1468 by the committed list.** No owner decision is needed.
- The run used the committed `g1/edits.json`, whose sha256 equals the §32.10 pin, and the pinned `edits_check.py`.
- The predecessor's closing condition was a content digest of `d58fabe0…` and `edits_check.py` at `1a8cd875…`. Both are
  met for the 427 records it covered. The five additions are read in §3.
- What remains is outside this re-check. At `4620565c`, the plan's record directory
  `a1exit-deletion-20261121/edits.json` is still the frozen `ec384fdf` (sha256 `528f146d…`). Its `edits_check.py` is
  `2856e58c…`, the frozen copy, not the pin. `g1/README.md` says "The plan commit carries them in the plan's record
  directory."
- The attestation therefore holds for F exactly when F's record-directory `edits.json` has sha256 `84195977…`, or at
  least content digest `31238a33…`, and its `edits_check.py` has sha256 `1a8cd875…`. A difference in `(id, file, old,
  new)` or in `variant()` reopens the re-check. A difference in non-edit fields does not change the outcome, but it
  needs a row.
- Editorial, outside #1468:
  - `g1/README.md` open point 10 still reads "The `edits.json` and `ledger.json` pins in §32.10 are PENDING until D2",
    although §32.10 is filled and P3 below it says they are pinned.
  - `S32-PROPOSED.md` line 290 keeps a "[DRAFT, PENDING-D2: …]" bracket, which line 5 says is removed at the plan
    commit.

**N3 (carried): the writer's delta note is still owed.** No owner decision is needed. RUNBOOK §3 asks for one §3.1 row
per listed edit "in a short delta note". There are now 47 listed edits: 35 added, 4 removed, 8 changed. This review and
its predecessors are an independent classification. REPORT's verdict and §7 should read "332 edits at H".

**N4 (carried).** The line and PR references in REPORT and PLAN are editorial. No owner decision is needed.

**N5 (restated for the final candidate): off-`main` support, for the landing under §A.42 item 8.** No owner decision is
needed.
- None of the inputs this review rests on is reachable from `main`. `git merge-base --is-ancestor <c> H` is false for
  each of:
  - `4620565c` (the candidate: `g1/edits.json`, `g1/checkers/edits_check.py`, `q4-edit-records.json`). It replaces
    `12ee265f` as the source;
  - `4c79be64` (P, `PREV_EDITS`);
  - `a9d827a7` (the audit tools, RUNBOOK and REPORT);
  - `96d86035` (the predecessor review);
  - `27370bb3` (O-13 at r5, through the predecessor's chain).
- H is not an ancestor of `4620565c`. The candidate names H by id (`drafting_base`, §32.1), which is consistent with a
  drafting branch cut before H.
- Each gap closes when the plan record, the audit branch and the evidence-review branch land, as REPORT §9 and RUNBOOK
  §7 state.
- The Q4 owner record (#1477 c.7251598127) is the authority the records quote. It is to be quoted with its author and
  time where it lands (§A.42 item 7).

## 6. What was not done

- I did not redo the scientific delta review or judge the Q4 wording beyond the §3.1 checks above.
- I did not re-run the integrated `baseline.py --compare-tree`. X differs from the predecessor's controlled after-tree
  in five prose lines only. None is a table line, and none changes a token, so the integrated control's table-row and
  lost-token findings carry over.
- I edited no audit or plan record.

Working files, all scratch, in
`<workspace>/rv-1468c/`:
- `plan/` holds `edits.json` (432) and `edits_check.py`;
- `in/` holds the inputs;
- `out/` holds the `recheck.sh` outputs;
- `treeX/` is the after-tree;
- `lines.py` and `lines.json` are the line controls;
- `tree.out` is the `delta.py` print from the tree-out run, identical to `out/delta.out`.
