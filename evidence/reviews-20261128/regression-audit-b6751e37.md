# Independent review: PR #1631, commits da883076 and b6751e37 (on accepted head 1a3d3dc3)

Reviewer: independent, non-author. Read-only: nothing was pushed, commented or dispatched.
Objects: `da88307646db1992d0e0050da45f340d01557410` (parent `1a3d3dc390b84e6c2365825db43ed0f2be2e20aa`),
`b6751e3795f4bff4a1c9cce999d48be6393ed686` (parent `da883076`). Frozen plan `4c79be642ca631573f06b444903be75ec4f5e2b6`
(edits.json blob `ec384fdf`, sha256 `528f146d…2dec1`; edits_check.py sha256 `2856e58c…d98c`), read with `git show`.
`main` `9be526b6458c53bb7801d094227ec27503121269`. Worktrees were detached at b6751e37 and 1a3d3dc3.

## Verdict: ACCEPT-WITH-NITS

Nothing is blocking. Both commits do what the checkpoint (comment 7239055247) says. Nothing in them changes
the accepted audit's conclusions. Two evaluator gaps (N1, N2) should be fixed before the final re-check is
relied on. Neither affects any result recorded so far.

## (1) da883076: delta.py

- **Scope.** The commit touches only `delta.py`: +40/−7 lines.
- **Nit 7 is implemented.**
  - The change key compares every field present in either record except `reason`.
  - Each changed id is printed with its field names (`changed ID fields a,b`).
  - Reason-only changes are listed separately, and only when that list is non-empty.
- **`--json`.** The schema `a1exit-regression-delta/1` is stated in the docstring. Its 16 keys match the
  emitted keys exactly. `added`, `removed`, `changed` and `reason_only` are null without `--prev-edits`.
- **Byte identity.** I ran the delta commands of REPORT §2 with both the 1a3d3dc3 and the b6751e37 delta.py:
  - revs: H `53c6601a`, `main` `d7794dc9` and `main` `9be526b6`;
  - each with and without `--prev-edits` (the frozen list against itself).

  All six output pairs are byte-identical (`cmp`). The `--tree-out` trees at H are identical (`diff -r`).
  The output matches REPORT §2 exactly:
  - at H: 301/301 applied, 3 tokens lost, the ten `edit` lines, 0 prediction/status rows;
  - at d7794dc9 and at 9be526b6: 291 applied, and the same 10 not applicable.
- **Countercontrol.** On a modified copy of the frozen list I added a field `old_recut` to D184, changed
  `row` on D022, edited only the `reason` of D185, removed D386 and added D999.
  - The new key reports: `changed D022 fields row`, `changed D184 fields old_recut`, reason-only `D185`,
    added `D999`, removed `D386`.
  - The 1a3d3dc3 key reports `edits changed:` empty, so it misses D184 and D022.
- Tiny (no action needed): `p.get(k) != c.get(k)` does not distinguish a field that is absent from one that
  is present with value `null`.

## (2) b6751e37: final-h/

- **Scope.** The commit adds only `final-h/RUNBOOK.md`, `drift.py`, `evaluate.py` and `recheck.sh` (181 lines).
- **Structured verdict (§A.44).**
  - `evaluate.py` reads only `delta.json` and `drift.json`, both schema-checked.
  - It writes `recheck.json` and exits 0/1/2 for CLEAN/READ/BLOCKED.
  - `recheck.sh` propagates that status and maps a failed step to 3.
  - No log text is parsed.
- **Rules against REPORT §8 and PLAN §3** (the task's "PLAN §8"; PLAN.md has no §8):
  - BLOCKED when `not_applicable` is non-empty or `--prev-edits` is missing: matches §8 step 2.
  - READ when the token loss differs from the 3-token baseline: stricter than §8, which allows an explaining
    edit.
  - READ on any prediction/status row, on any drift token loss and on any drift table line: matches §8.
  - CLEAN otherwise, with added/changed/removed/reason-only edits listed for §3.1 rows.
  - These rules do not weaken the audit, except as N1 and N2 below.
- **Dry runs.**
  - H = `main` 9be526b6, frozen list: **BLOCKED**, exit 2, `not_applicable` = the 10 edits D184 D185 D255
    D256 D366 D369 D375 D376 D385 D386. Drift d7794dc9..9be526b6 is 0 files, consistent with "main changed
    only AGENTS.md".
  - H = `53c6601a`, `recheck.sh` end to end: **READ**, exit 1, not CLEAN. This is correct behaviour.
    `recheck.sh` fixes D0 = `d7794dc9`, and the drift d7794dc9→53c6601a runs backwards in history: it loses
    the 12 tokens that main gained after H, across 16 files. 53c6601a is not a valid final H, since it is
    not at or after D0.
  - The CLEAN control holds as RUNBOOK §6 states it: delta at 53c6601a with an empty drift (drift.py
    53c6601a→53c6601a) gives **CLEAN**, exit 0.
  - The expectation "H = 53c6601a gives CLEAN" applies only to `evaluate.py` with an empty drift, not to
    `recheck.sh`.
  - Token countercontrol: I added edit D998 (GR.md, dropping `arXiv:1708.03870`). With an empty drift the
    result is **READ**, exit 1: `token_loss_difference` = GR.md `[None, {'1708.03870': 1}]`, and D998 is
    listed as added and as a number edit.
- **Commands.** The RUNBOOK §3 argument order matches `recheck.sh`. Paths are placeholders.

## (3) Committed-text rules

- No CR, tab, zero-width/format characters or non-space separators are in any file. Non-ASCII is limited to
  § – — … →.
- No local paths, workspace paths, model ids or e-mail addresses. The only author/e-mail strings are the
  mandated commit-message attribution lines.
- The RUNBOOK says "WIP / UNVERIFIED: not yet independently reviewed, and it authorizes nothing by itself".

## (4) Conclusions

- REPORT.md and PLAN.md are unchanged (`git diff --stat 1a3d3dc3 b6751e37` lists only the five files).
- The printed delta output is byte-identical. The audit's verdict and numbers stand.

## Nits

- **N1 (should fix before the final re-check): CLEAN despite a non-empty drift without lost tokens.**
  `evaluate.py` reads only `tokens_lost_total` and `table_lines` of the drift.
  - Counterexample: I fed a drift with `papers/SM.md` gaining `0.01` and losing nothing, with no table line.
    The result is CLEAN, exit 0.
  - REPORT §8 step 1 asks for the number tokens of changed lines to be read; gained tokens include, for
    example, an added uncertainty, a PLAN §3 finding class.
  - REPORT §8 also makes §§3.2, 4, 5, 6 H-independent only "while step 1 is empty and step 2 lists no added
    or changed edit at an X-47, X-48, X-11 or X-71 site". Neither condition is evaluated. The RUNBOOK's
    CLEAN text ("only read.added … are read") drops them.
  - Fix:
    - return READ, or surface a flag, when `drift_files` is non-empty with gained tokens, or simply when it
      is non-empty;
    - flag added/changed edits whose `row` is X-47/X-48/X-11/X-71 (at the final H the O-13 and re-cut
      records will all be added or changed);
    - state both conditions in RUNBOOK §3.
- **N2: a crash exits as READ.** The docstring says malformed input exits 2, but only the schema is checked.
  - Reproduced: a `delta.json` without `tokens` raises KeyError and exits 1, which `recheck.sh` returns as
    READ. No `recheck.json` is written.
  - A missing argument to `recheck.sh` makes `sh` exit 2 ("parameter not set"), which reads as BLOCKED.
  - Fix: wrap evaluate in try/except and exit 3; check `$#` in `recheck.sh`.
- **N3: `drift-stat.txt` is always empty.** `git -C "$AUD" diff --stat … -- 'papers/*.md' 'book/*.md'` takes
  its pathspecs relative to the audit subdirectory.
  - Reproduced: d7794dc9..53c6601a prints nothing from `$AUD` and "16 files changed, 64 insertions(+), 68
    deletions(-)" from the repository root.
  - The file is diagnostic only, since `drift.py` computes the drift correctly. Still, §8 step 1 names this
    exact command.
  - Fix: use `':/papers/*.md' ':/book/*.md'`, or `git -C "$(git -C "$AUD" rev-parse --show-toplevel)"`.
- **N4: the RUNBOOK and REPORT are stale after da883076.**
  - RUNBOOK §1 and §2 still describe `AUDIT_DIR` as 1a3d3dc3 plus an uncommitted `patch/delta-key-json.patch`
    (status "patch proposed, not committed"). That patch is an off-repo file; the change is now da883076.
  - REPORT §8 step 2 still describes the old key `(file, old, new, old_step2, new_step2)` and the need to
    extend it.
  - Update both when next touched. The REPORT edit falls under the review's own nit thread.
- **N5: off-`main` references in the RUNBOOK.** It cites `research/a1exit-amendment-prep-20261128` @ `ae4d7368`,
  `records/a1-retirement-preservation-20261124` `diffs-r5/…`, and a local r5 reconstruction, sha256 `f99d705a…`.
  - These are fine for a WIP runbook, but each needs §A.42 item 8 classification before landing.
  - The r5 / O-13 dry-run claims (17 not applicable; CLEAN with D402–D412 added) are not reproducible from
    the commit alone. I did not re-verify them.
- **N6 (cosmetic).** `drift.py`'s docstring says "task R" and has a stray ".:". Its JSON output has no
  trailing newline, unlike `delta.py`'s.
