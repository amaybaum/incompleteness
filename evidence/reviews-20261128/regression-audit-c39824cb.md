# Focused follow-up review: local commit c39824cb (nits N1–N6 and absent-vs-null), PR #1631

Reviewer: independent, non-author. This review was read-only: no GitHub writes and no change to the branch.

The commit reviewed is `c39824cbe44738073fb1cedf69c9c4ce2a757d4d`. Its parent is `b6751e3795f4bff4a1c9cce999d48be6393ed686`. It is local and unpushed. I reviewed it in a detached worktree.

The commit changes 6 files: REPORT.md (+1/−1), delta.py, and the four files under `final-h/`.

## Verdict: ACCEPT-WITH-NITS

Nothing is blocking. Every nit from my first review is resolved. The audit is not weakened: each evaluator change makes the rules stricter or adds a new error path. REPORT's conclusions are unchanged.

## Checks

**REPORT.md.**
- The diff is exactly one line, REPORT §8 step 2.
- The old sentence described the change key as `(file, old, new, old_step2, new_step2)` and said the key "must be extended". The new sentence says the key "compares every field except `reason` … reason alone listed separately".
- This is procedural only. The verdict, §2 expectations, §3 findings and §§4–9 are untouched.

**Byte identity.**
- I ran c39824cb's delta.py at H `53c6601a`, `d7794dc9` and `9be526b6`, each with and without `--prev-edits` (the frozen list against itself). All six outputs are byte-identical (`cmp`) to the 1a3d3dc3 outputs.
- The `--tree-out` tree at H is identical (`diff -r`).
- These outputs are REPORT §2's printed delta results: 301/301 at H, 3 tokens lost, 10 edit lines, 0 rows; 291 applied with 10 not applicable at main.

**Absent-vs-null and the delta /2 schema.**
- Countercontrol: I added `extra_null: null` to D001, together with the earlier changes (D184 `old_recut`, D022 `row`, D185 reason-only, D386 removed, D999 added).
  - c39824cb reports `changed D001 fields extra_null`, D022 `row` and D184 `old_recut`, with reason-only D185.
  - b6751e37 misses D001.
- The schema is `a1exit-regression-delta/2`. The new `listed_rows` field covers added, removed and changed ids, with rows from both lists (for example D022 `['X-45','X-99']`). It is documented in the docstring and in RUNBOOK §4.

**N1: READ conditions and the stated limit.**

| Control | Outcome |
|---|---|
| Gained-only drift (SM.md `+0.01`) | READ, exit 1 (was CLEAN) |
| Prose-only drift (changed file, no token change) | READ, exit 1 |
| D022 `row` set to X-48 | READ, exit 1, `site_edits` [D022] |
| Frozen list at H, empty drift (CLEAN control) | CLEAN, exit 0 |
| Added edit dropping `arXiv:1708.03870` (token countercontrol) | READ, exit 1 |

- These rules implement REPORT §8 step 1 and its closing condition on §§3.2–6.
- The limit is stated in RUNBOOK §3: the test only catches an edit whose `row` field names one of those rows.
- Nits A and B below qualify this.

**N2: exit 3 behaviour.**
- Each of these gives exit 3 and, where an output path is given, a `recheck.json` containing only `{schema, outcome: ERROR, why}`:
  - a `delta.json` without `tokens`;
  - a non-JSON input;
  - a missing argument;
  - a `delta/1` schema.
- `recheck.sh` with no arguments now exits 3 (it used to exit 2, which reads as BLOCKED). With a bad revision it exits 3.
- A stale `recheck.json` is removed before each run.

**N3: pathspecs.** With `:/papers/*.md` and `:/book/*.md`, `drift-stat.txt` reads "16 files changed, 64 insertions(+), 68 deletions(-)" for d7794dc9..53c6601a, and is empty for d7794dc9..9be526b6 (0 files).

**Dry runs of recheck.sh.**
- H = main `9be526b6` gives BLOCKED, exit 2, with not-applicable = D184 D185 D255 D256 D366 D369 D375 D376 D385 D386, under schema `recheck/2`.
- H = `53c6601a` gives READ, exit 1, because of the reversed drift (`drift_nonempty` true). This is correct, since 53c6601a is not at or after D0.

**N4: stale text.**
- RUNBOOK §1–§2 now name the committed delta.py and drop the off-repo patch.
- REPORT §8 step 2 is corrected.
- §6 controls now describe the committed code.

**N5: off-main references.**
- RUNBOOK §7 classifies each reference under §A.42 item 8 and marks the classification as unreviewed:
  - the research branch `ae4d7368`: support off `main`, a gap;
  - the preservation-branch r5 diff and the uncommitted local r5 reconstruction: support off `main`, gaps;
  - `4c79be64`: as REPORT §9;
  - the audit-branch commits: off `main` until landing.
- The classification is correct. RUNBOOK §5 now says plainly that the r5 dry run predates the new rule, has not been re-run, and cannot be reproduced from the commit.

**N6.** The drift.py docstring is cleaned up, and its JSON now ends with a newline (checked).

**Committed text.**
- No CR, tab, format or zero-width characters.
- No local paths, model ids or e-mail addresses in the files.
- The commit message ends with the mandated attribution lines.
- The RUNBOOK is still marked WIP / UNVERIFIED and states that it authorizes nothing.

## Nits (non-blocking)

- **A. The site test fires on nothing in the frozen list.**
  - No record in the frozen list names X-47, X-48, X-11 or X-71. Its rows are X-46, X-01, X-45, X-53, X-02 and others, and 97 records have `row` "-".
  - REPORT §§4–6 identify their sites by file:line (M:362, M:784, SM:801–813 and so on).
  - So in practice `h_independent` depends on the drift alone. The site part relies on the manual §3.1 check that RUNBOOK §3 states as its limit.
  - RUNBOOK §3's CLEAN bullet ("including … no edit at an X-47, X-48, X-11 or X-71 site") reads stronger than that. It should say "no edit whose record names those rows". The §3.1 check against the §§4–6 site lists should be named as a required step of every CLEAN, not only described in the READ bullet.
- **B. Removed edits are not site-tested.** `site_edits` uses added and changed edits only. A withdrawn re-cut at a §§4–6 site leaves that site's text as it is at H, which §4 may not have read. REPORT §8's text names only "added or changed", so this matches the REPORT. Consider including `removed`, since `listed_rows` already covers it.
- **C. Stale word.** RUNBOOK §3 still says "→ patched `delta.py`"; it should say "delta.py".
- **D. Owner-record classification.** RUNBOOK §7 classifies #1169 comment 7132479512 as provenance. But it is the support for "owner-adopted O-13", so under §A.42 item 7/8 it is an owner record that a landing should quote, with its author and time, rather than provenance.
