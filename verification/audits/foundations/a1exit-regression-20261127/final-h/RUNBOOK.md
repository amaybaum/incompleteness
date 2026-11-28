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
| `AUDIT_DIR` | `verification/audits/foundations/a1exit-regression-20261127/` at `1a3d3dc3` **with** `patch/delta-key-json.patch` applied (whole-record change key and `--json`), in a checkout whose object store holds `H` | patch proposed, not committed |
| tools | `final-h/drift.py`, `final-h/evaluate.py`, `final-h/recheck.sh` in the audit directory | written, controls green |

The O-13 edits are new to the audit: they are not in the list it read, so the re-check lists them as
`added` and each needs a §3.1 row. A local reconstruction of the r5 list (frozen list patched with the
preserved `diffs-r5/EDITS-P-to-r5.diff` of `records/a1-retirement-preservation-20261124`) has sha256
`f99d705a…` exactly, and each D402–D412 `old`/`new` sha256 matches the O-13 table.

## 2. Preparation (once H is chosen)

```sh
SP=<a local work directory>
H=<final H>
git -C <a clone of this repository> worktree add --detach $SP/wt-final 1a3d3dc390b84e6c2365825db43ed0f2be2e20aa
(cd $SP/wt-final/verification/audits/foundations/a1exit-regression-20261127 && patch -p1 delta.py < $SP/patch/delta-key-json.patch)
git -C <a clone of this repository> worktree add --detach $SP/wt-plan-final <amended plan head>
git -C <a clone of this repository> show 4c79be642ca631573f06b444903be75ec4f5e2b6:verification/audits/foundations/a1exit-deletion-20261121/edits.json > $SP/prev-edits.json
sha256sum $SP/prev-edits.json   # 528f146d03b29cbc3d7dc29948e3dd1d4cd26f4d36e6e009f032e24f9462dec1
```

(If the patch has landed on the audit branch, use that head and skip the `patch` line. `verification/audits`
is `export-ignore`: use worktrees or `git show`, never `git archive`.)

## 3. The single command

```sh
sh $SP/wt-final/verification/audits/foundations/a1exit-regression-20261127/final-h/recheck.sh "$H" $SP/wt-plan-final/verification/audits/foundations/a1exit-deletion-20261121 \
   $SP/prev-edits.json $SP/wt-final/verification/audits/foundations/a1exit-regression-20261127 $SP/final-H
echo $?
```

Steps it runs: `git diff --stat d7794dc9..H` on `papers/*.md book/*.md` (§8 step 1) → `drift.py d7794dc9 H`
(number tokens and table lines of every changed line, the mechanical form of "read directly") → patched
`delta.py --rev H --plan-dir … --prev-edits … --json` (§8 step 2) → `evaluate.py` (the §8 rule).

**Exit status** (read this, not log text, §A.44): `0` CLEAN, `1` READ, `2` BLOCKED, `3` a step failed.

- **BLOCKED** — an edit does not apply at H (`not_applicable` non-empty: the re-cut is incomplete), or
  `--prev-edits` was missing. Fix the inputs; nothing is classified.
- **READ** — the token loss differs from the baseline `{Substratum.md {'4':1}, glossary.md {'10^122':1},
  FULL.md {'10^122':1}}`, or an edit touches a prediction/status table row, or the drift `d7794dc9..H`
  loses a number token or touches a table line. Read each listed item and rerun the integrated
  `baseline.py --compare-tree` (§8 step 3; build the tree with `delta.py --tree-out`).
- **CLEAN** — the mechanical conditions hold; only `read.added`, `read.changed`, `read.removed` and
  `read.reason_only` are read and classified by PLAN §3, one §3.1 row each, in a short delta note.

## 4. Output files (in `OUT_DIR`)

| File | Schema / content |
|---|---|
| `drift-stat.txt` | `git diff --stat` output (diagnostic) |
| `drift.out`, `drift.json` | `a1exit-regression-drift/1`: `from`, `to`, `files{file:{lost{tok:n},gained{tok:n},table_lines[[old|new,line,class]]}}`, `tokens_lost_total`, `table_lines` |
| `delta.out` | delta.py's printed report (identical in format to REPORT §2's; extra lines `changed ID fields …` and `edits whose reason alone changed: …` appear only when non-empty) |
| `delta.json` | `a1exit-regression-delta/1`: `schema, rev, edits_sha256, edits_check_sha256, prev_edits_sha256, manuscript_edits, applied, not_applicable[], tokens{file:{lost,gained}}, tokens_lost_total, edits[{id,file,line,row,table,old,new}], prediction_or_status_rows, added[], removed[], changed{id:[fields]}, reason_only[]` |
| `recheck.json` | `a1exit-regression-recheck/1`: `outcome` (CLEAN/READ/BLOCKED), `why`, `rev`, `edits_sha256`, `not_applicable`, `token_loss_as_baseline`, `token_loss_difference`, `prediction_or_status_rows[]`, `drift_tokens_lost`, `drift_table_lines`, `drift_files`, `read{added,changed,removed,reason_only,number_or_table_edits_among_them}` |

## 5. Expected result, from the dry run at `main` `9be526b6` (not the final re-check)

With the reconstructed r5 list and no re-cuts: BLOCKED, 17 not applicable (list above). At H `53c6601a`
with the same list: CLEAN; `added` = D402–D412; number-adding among them D402, D410, D412 (all SM:1394,
no table); token loss exactly the baseline 3; 0 prediction/status rows. So, if H keeps `main`'s current
corpus and the re-cuts change no number or table row, the expected delta is the 11 O-13 edits plus the
re-cut records of the 17 sites — about 28 §3.1 rows, none expected in a prediction or status table.

## 6. Controls run (all green)

- patched `delta.py` reproduces the recorded outputs byte for byte (`rH.out`, `rM.out`, r5 dry run);
- countercontrol: a re-cut carried in a new field (`old_recut` on D184) is reported by the patched key
  (`changed D184 fields old_recut`) and missed by the `1a3d3dc3` key; a reason-only change (D185) is
  reported separately;
- `drift.py` pin→H reports the known Layer-S table lines (M:742 status, Str:1224 other);
- `evaluate.py`: CLEAN on frozen and r5 lists at H with empty drift; READ on the drift control and on
  a removed lost token; BLOCKED at `main`.
