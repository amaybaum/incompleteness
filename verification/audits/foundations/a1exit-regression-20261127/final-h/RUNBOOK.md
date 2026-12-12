# #1468 regression audit: final-H re-check runbook (REPORT §8)

WIP / UNVERIFIED: not yet independently reviewed, and it authorizes nothing by itself. The re-check
runs once the owner has chosen the final H after the ledger tool lands (DP-1, #1169 comment 7214186738).

## 1. Inputs the final re-check needs

| Input | What | Status at 2026-11-28 |
|---|---|---|
| `H` | the final H, full SHA, on `main`'s first-parent chain at or after the tool's landing | not chosen |
| `PLAN_DIR` | `verification/audits/foundations/a1exit-deletion-20261121/` at the **amended plan's head** (its `edits.json` and `edits_check.py`; `delta.py` imports `edits_check.variant` from there, so the final application rule is used) | not drafted (`research/a1exit-amendment-prep-20261128` @ `ae4d7368` lists `edits.json` as PENDING; its `edits.json` is still the frozen `ec384fdf`) |
| amended `edits.json` content | the 401 records of `4c79be64` **plus** the owner-adopted O-13 records D402–D412 (#1169 comment 7132479512; r5 list sha256 `f99d705ae896c891806ee99c2217e24237cada5ac49e607b0b013bd43c6dd38d`, 412 records) **plus** the re-cut (or withdrawal, with reason) of every edit whose `old` does not occur once at H | the re-cuts do not exist yet; at `main` `9be526b6` they are needed for D184 D185 D255 D256 D366 D369 D375 D376 D385 D386 (frozen list) and D402 D404 D405 D406 D407 D408 D409 (O-13) |
| `PREV_EDITS` | `edits.json` at `4c79be642ca631573f06b444903be75ec4f5e2b6` (blob `ec384fdfbc12937b860e2f226355e8c5d94820a5`, sha256 `528f146d03b29cbc3d7dc29948e3dd1d4cd26f4d36e6e009f032e24f9462dec1`) — the list the audit read | available (git show) |
| `AUDIT_DIR` | `verification/audits/foundations/a1exit-regression-20261127/` at the audit branch's head (`delta.py` with the whole-record change key and `--json`, committed in `da883076` and extended in the commit after it: absent-versus-null key and `listed_rows`), in a checkout whose object store holds `H` | committed on the audit branch, not on `main` |
| tools | `final-h/drift.py`, `final-h/evaluate.py`, `final-h/recheck.sh` in the audit directory | committed on the audit branch, controls green (§6) |

The O-13 edits are new to the audit: they are not in the list it read, so the re-check lists them as
`added` and each needs a §3.1 row. A local reconstruction of the r5 list (frozen list patched with the
preserved `diffs-r5/EDITS-P-to-r5.diff` of `records/a1-retirement-preservation-20261124`) has sha256
`f99d705a…` exactly, and each D402–D412 `old`/`new` sha256 matches the O-13 table.

## 2. Preparation (once H is chosen)

```sh
SP=<a local work directory>
H=<final H>
git -C <a clone of this repository> worktree add --detach $SP/wt-final <audit branch head>
git -C <a clone of this repository> worktree add --detach $SP/wt-plan-final <amended plan head>
git -C <a clone of this repository> show 4c79be642ca631573f06b444903be75ec4f5e2b6:verification/audits/foundations/a1exit-deletion-20261121/edits.json > $SP/prev-edits.json
sha256sum $SP/prev-edits.json   # 528f146d03b29cbc3d7dc29948e3dd1d4cd26f4d36e6e009f032e24f9462dec1
```

(`verification/audits` is `export-ignore`: use worktrees or `git show`, never `git archive`.)

## 3. The single command

```sh
sh $SP/wt-final/verification/audits/foundations/a1exit-regression-20261127/final-h/recheck.sh "$H" $SP/wt-plan-final/verification/audits/foundations/a1exit-deletion-20261121 \
   $SP/prev-edits.json $SP/wt-final/verification/audits/foundations/a1exit-regression-20261127 $SP/final-H
echo $?
```

Steps it runs: `git diff --stat d7794dc9..H` on `papers/*.md book/*.md` (§8 step 1) → `drift.py d7794dc9 H`
(number tokens and table lines of every changed line, the mechanical form of "read directly") →
`delta.py --rev H --plan-dir … --prev-edits … --json` (§8 step 2) → `evaluate.py` (the §8 rule).

`delta.py`'s change key compares every field of an edit record except `reason` (a field absent from one
record differs from the same field set to `null` in the other), so a re-cut carried in any field is listed
as `changed`; an edit whose `reason` alone changed is listed separately as `reason_only`.

**Exit status** (read this, not log text, §A.44): `0` CLEAN, `1` READ, `2` BLOCKED, `3` ERROR (a missing
argument, malformed input, a failed step or any exception; `recheck.json` is then absent or has
`outcome` ERROR).

- **BLOCKED** — an edit does not apply at H (`not_applicable` non-empty: the re-cut is incomplete), or
  `--prev-edits` was missing. Fix the inputs; nothing is classified.
- **READ** — any of:
  - the token loss differs from the baseline `{Substratum.md {'4':1}, glossary.md {'10^122':1},
    FULL.md {'10^122':1}}`;
  - an edit touches a prediction/status table row;
  - **the drift `d7794dc9..H` is non-empty** (`drift_nonempty`): any changed corpus line, whether it
    loses, gains or keeps its number tokens. REPORT §8 step 1 requires the number tokens of changed lines
    to be read, and a gained token (for example an added uncertainty) can be a PLAN §3 finding;
  - **§§3.2–6 are not H-independent** (`h_independent` false): REPORT §8 makes them H-independent only
    while step 1 is empty and step 2 lists no added or changed edit at an X-47, X-48, X-11 or X-71 site.
    Mechanically, a site is an edit whose `row` field, in the earlier or the current list, names one of
    those ledger rows (`site_edits`; `delta.json`'s `listed_rows`). An edit at a site that §§4–6 list by
    line but whose record names another row is not caught by this test; the §3.1 reading of each added
    or changed edit checks it against the §§4–6 site lists.

  Read each listed item, reread §§3.2–6 where `site_edits` is non-empty, and rerun the integrated
  `baseline.py --compare-tree` where a row or lost token is listed (§8 step 3; build the tree with
  `delta.py --tree-out`).
- **CLEAN** — the mechanical conditions hold, including an empty drift and no added or changed edit whose
  record names an X-47, X-48, X-11 or X-71 row. The site test is weak in practice: no record of the frozen
  list names those rows, and REPORT §§4–6 identify sites by file and line. So every CLEAN also requires
  the §3.1 reading to check each added, changed and removed edit against the §§4–6 site lists by file and
  line; a hit there is read as READ. Only `read.added`, `read.changed`, `read.removed` and
  `read.reason_only` are then classified by PLAN §3, one §3.1 row each, in a short delta note. Removed
  edits are not in `site_edits` (REPORT §8 names added or changed edits); a withdrawn edit at a §§4–6
  site is caught by this reading.

## 4. Output files (in `OUT_DIR`)

| File | Schema / content |
|---|---|
| `drift-stat.txt` | `git diff --stat` output on the root pathspecs `:/papers/*.md`, `:/book/*.md` (diagnostic) |
| `drift.out`, `drift.json` | `a1exit-regression-drift/1`: `from`, `to`, `files{file:{lost{tok:n},gained{tok:n},table_lines[[old|new,line,class]]}}`, `tokens_lost_total`, `table_lines` |
| `delta.out` | delta.py's printed report (identical in format to REPORT §2's; extra lines `changed ID fields …` and `edits whose reason alone changed: …` appear only when non-empty) |
| `delta.json` | `a1exit-regression-delta/2`: `schema, rev, edits_sha256, edits_check_sha256, prev_edits_sha256, manuscript_edits, applied, not_applicable[], tokens{file:{lost,gained}}, tokens_lost_total, edits[{id,file,line,row,table,old,new}], prediction_or_status_rows, added[], removed[], changed{id:[fields]}, reason_only[], listed_rows{id:[row]}` |
| `recheck.json` | `a1exit-regression-recheck/2`: `outcome` (CLEAN/READ/BLOCKED/ERROR), `why`, `rev`, `edits_sha256`, `not_applicable`, `token_loss_as_baseline`, `token_loss_difference`, `prediction_or_status_rows[]`, `drift_nonempty`, `drift_tokens_lost`, `drift_table_lines`, `drift_files`, `site_edits[]`, `h_independent`, `read{added,changed,removed,reason_only,number_or_table_edits_among_them}`; on ERROR only `schema`, `outcome`, `why` |

## 5. Expected result, from the dry run at `main` `9be526b6` (not the final re-check)

This dry run was made before `evaluate.py` evaluated the drift and site conditions of §3, and has not
been re-run with the r5 list since; its CLEAN below holds under the new rule only if no D402–D412 record
names an X-47, X-48, X-11 or X-71 row.

With the reconstructed r5 list and no re-cuts: BLOCKED, 17 not applicable (list above). At H `53c6601a`
with the same list: CLEAN; `added` = D402–D412; number-adding among them D402, D410, D412 (all SM:1394,
no table); token loss exactly the baseline 3; 0 prediction/status rows. So, if H keeps `main`'s current
corpus and the re-cuts change no number or table row, the expected delta is the 11 O-13 edits plus the
re-cut records of the 17 sites — about 28 §3.1 rows, none expected in a prediction or status table.

## 6. Controls run (all green)

- the committed `delta.py` prints the same output, byte for byte, as `1a3d3dc3`'s at H `53c6601a`,
  `d7794dc9` and `9be526b6`, each with and without `--prev-edits` (the frozen list against itself),
  and writes the same `--tree-out` tree at H;
- countercontrol: a re-cut carried in a new field (`old_recut` on D184) is reported by the new key
  (`changed D184 fields old_recut`) and missed by the `1a3d3dc3` key; a reason-only change (D185) is
  reported separately; a `null` field deleted from a record (`step2_note` on D001) is reported as
  `changed D001 fields step2_note`, and missed by the `da883076` key;
- `drift.py` pin→H reports the known Layer-S table lines (M:742 status, Str:1224 other);
- `recheck.sh` at H = `main` `9be526b6`, frozen list: BLOCKED, exit 2, with the ten not-applicable
  edits D184 D185 D255 D256 D366 D369 D375 D376 D385 D386; `drift-stat.txt` is empty there (0 files),
  and non-empty (16 files) for `d7794dc9..53c6601a`;
- `evaluate.py`: CLEAN on the frozen list at H `53c6601a` with an empty drift; READ on a drift in which
  `papers/SM.md` gains `0.01` and loses nothing; READ on an added edit dropping `arXiv:1708.03870` from
  GR.md (token countercontrol); READ on an added edit with row X-47 and a changed row X-11
  (`site_edits` D022 D999); BLOCKED at `main`;
- errors: `delta.json` without `tokens`, a non-JSON input and a missing argument each give exit 3 and
  outcome ERROR; `recheck.sh` with a missing argument exits 3.

## 7. Off-`main` references (to be traced under AGENTS.md §A.42 item 8 before landing)

This runbook is a WIP record on the audit branch. Before it lands, each reference below is traced to the
claim it is attached to under §A.42 item 8; the classification here is the writer's and is not yet
reviewed.

| Reference | Claim it is attached to | Classification |
|---|---|---|
| branch `research/a1exit-amendment-prep-20261128` @ `ae4d7368` | §1: the amended plan is not drafted (its `edits.json` is PENDING and still the frozen `ec384fdf`) | support off `main`: a gap for the status cell; it lapses once the amended plan head exists and is cited instead |
| `records/a1-retirement-preservation-20261124`, `diffs-r5/EDITS-P-to-r5.diff` | §1: the content of the O-13 records D402–D412 and the r5 list; §5: the r5 dry run | support off `main`: a gap |
| local r5 reconstruction, sha256 `f99d705a…` | §1 and §5: that the reconstructed list is the r5 list and that D402–D412 match the O-13 table | support off `main`: a gap; the reconstructed file is not committed anywhere, so §5's dry run is not reproducible from this commit |
| #1169 comments 7132479512, 7214186738 | §1: O-13 adoption; the re-check's timing (DP-1) | owner records: 7132479512 supports the O-13 adoption and is quoted with its author and time when this lands; 7214186738 is provenance |
| `4c79be64` (PR #1477 head) | §1 `PREV_EDITS` | as REPORT §9: support off `main`, closing when #1477's record lands |
| `1a3d3dc3`, `da883076` | §§1, 3, 6: the delta key and the byte-identity control | audit-branch commits: support off `main` until the audit branch lands |
