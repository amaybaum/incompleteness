# Joint independent review: the corrected plan checkers and the amended A1 retirement plan

I am a non-author reviewer. The work was read-only: git object reads, `gh api` GETs, and checker runs in a disposable
clone I built by hand (`git init`, alternates, a copy of the shallow file). The clone is deleted after the review. I
made no push, commit, comment or CI run.

**Bound to:**
- the candidate `a65793a063d33f2575870bdb3d341d1199a99475` (`research/a1exit-amendment-prep-20261128`, `…/g1/`);
- H = `feca0cd4368d8845ea9570f77844df19098b81d8`, which equals `origin/main` and GitHub `main` at review time;
- P = `4c79be642ca631573f06b444903be75ec4f5e2b6`.

**Authority read in full:** G1 7243278198, the H check 7243440035, Q1 7243855204, Q1b 7244863409, Q2 7245310466,
Q3 7250499138, and (coordinator's later input) Q4 7251598127. Also read: the earlier draft review and the E..H
provenance review (`1c33b486`), and the site-map classification N1 (`97bd77ee`).

## Verdicts

- **Checker acceptance: ACCEPT-WITH-NITS.** The three corrected checkers differ from P only within Q1/Q1b. No
  detection is weakened and no broad exemption is added. Every negative control I reproduced rejects for its
  intended reason. The nits (K1, K2) are optional and none blocks.
- **Plan (§32 at this candidate): REJECT as a G2-ready plan.** The checker side is sound, and there is no coverage or
  scientific defect in the checks. But three items block G2:
  - P1: the §32.3 (i) / §32.6 static check cannot pass as preregistered, and needs an owner decision;
  - P2: rule 6 cannot hold literally on any H..X;
  - P3: the `edits.json` / `ledger.json` pins are PENDING, and those files exist only in a writer's workspace.

  Q4 also changes the edit set, so this candidate is not the final one in any case. Apart from P1, every finding is a
  correction within existing authority.

## Criterion 1: checker integrity (met)

I diffed each checker at the candidate against P myself. The changed lines equal the committed `.diff` files exactly:
79 for `edits_check`, 90 for `guards_check`, 15 for `preserve_check`.

**`preserve_check.py`** (Q1):
- **Verify-run block.** The block now runs on the fixed fixture base `53c6601a` whenever `WORKFLOW_BASE`,
  `556cfb08`, `98e55009` and `53c6601a` exist. Otherwise the existing `else` fails closed ("required in the object
  store"). No line inside the block reads the ledger under test, so the historical controls are unchanged.
- **H-binding control.** One control is added: `verify_run(ok_run, ok_meta, H, …)` must report "not exactly the
  ledger base".
- **Base-count control.** `drop = 2` applies only when `led['base']` is exactly H, and both #1607 forms stay in
  `SCOPE_ABSENT`. I computed `scope_check` at 53c6601a and at H myself. At H exactly these two `SCOPE_ABSENT` forms
  (ch02 and FULL) are additionally absent, and nothing else differs (PRESENT lacking 44/46 at both; ABSENT-not-at-base
  2 → 4). The subtraction is therefore exact. Dropping a form from the list, or a form being present at H, still
  fails (controls M3, M4, M5).
- No other change.

**`edits_check.py`** (Q1 data, Q1b logic):
- **36 `EXPLAINED` entries**, each with count 1. For each, I checked at H that:
  - the substring equals the whole stripped line;
  - it occurs exactly once in its file;
  - it sits on the line its comment names;
  - the line with the substring removed, after `IDENT` removal, matches no `REPO_PAT`.

  All 36 hold. The set is exactly the 36 lines that P's checker leaves unexplained (E..H review R4).
- **`RESIDUAL_ALLOW_LINE`.** One entry: `AGENTS.md`, the full line 1665 including its three leading spaces. It
  applies only if the line equals the entry exactly and is the only such line in the file, and it is consulted only
  when no `RESIDUAL_ALLOW` entry matched.
- **`explained_counts`.** Called from `--repo-scan` only. It reads files as the scan reads them, and a missing file
  counts 0.
- **`PIN_OK`.** One entry, for `a1_controls.py`.
- The only logic edit to `classify` is the `*_` unpacking. No pattern or other entry changed.

**`guards_check.py`** (Q1b):
- Exactly 44 integers changed, each by +31, and nothing else apart from a two-line comment.
- At H, `git diff 53c6601a H -- verification/lean/edge_rigidity_probe.py` has two hunks, both above line 2300, with net
  +31 (+28 +4 −1).
- All 37 distinct keyed lines at 53c6601a are byte-identical to their +31 lines at H.
- At H, line 9779/10703 starts the `_A6P_ROW` string constant that P25/P26 need.

**The 36 entries, judged one by one.** Each is not a retirement violation, and none states A1 as a premise of active
material:
- 2 `pdf-build.yml` comments, which state independence from the A1 trials;
- `AGENTS.md:1665`, a governance sentence that names the plan;
- 9 tool docstrings, which name the retirement's control set, records, ledger, site map or checker;
- 5 code identifiers: the class `A1`, its two instantiations, and the `G-A1` id twice;
- 19 lines of tool test data or messages. These are in-memory deny fixtures (V3, V5, V13, V14, V16–V18, V7b, A5r, WB12
  ×2, S11, row 2, V27-glossary), counts of report lines (RT-I7 ×3) and a Y8 message.

I read each line in its context at H, and every reason is accurate. The one exception is K2 below.

**Nits:**
- **K1.** `gone1607` in `preserve_check` is dead; the count subtracts a literal 2. This is not a weakening, since I
  verified the identity of the two forms at H. Optional.
- **K2.** The `PIN_OK` reason (and the line-504 `EXPLAINED` reason) says the replace becomes "a no-op for that tool
  control" once D220/D221 change the glossary. That is inaccurate: the control reads `book/glossary.md` at the tool's
  own fixed `H = 53c6601a` (`a1_controls.py:47`, `:503`), so the edits never reach it. The conclusion (no manuscript or
  retirement check reads it) holds, and holds more strongly.

  Correction within Q1, optional. Reword the reason to say that the control reads the glossary at its fixed commit
  `53c6601a`, so the retirement edits do not reach it. This changes `edits_check.py`'s sha256, so it would need a
  re-pin and re-run. My recommendation is to leave it and record the note.

`PIN_OK` matches by prefix without a count, the same mechanism as P's two existing entries. A second literal with the
same prefix would pass `--pins`, but it fails `--repo-scan` (an unexplained line) and `preserve_check --tree` (a file
outside the ledger changed). So this is not a gap.

## Criterion 2: negative controls (met)

`negative-controls-final.json` holds cases 1–7, the `AGENTS.md:1665` set (NA-1…NA-5) and the `guards_check` set
(GS-1, GS-2, GM-1):
- each is recorded as rejected for its intended reason, with exclusivity where it applies;
- each has a passing paired positive on the unchanged tree;
- the checker digests after all controls equal the pins.

The mutants are well aimed:
- M1 and M2 restore the old guard and the fixture base;
- M3, M4 and M5 cover the count;
- GM-1 restores the old P25/P26 keys.

Reproduced independently, with my own commits in my clone:
- **Case 5:** "class A1:" duplicated in `a1_controls.py`. `--repo-scan` exits 1 with only
  `COUNT …a1_controls.py: 2 occurrences, expected 1`.
- **Case 5, my variants:**
  - the same line in another file exits 1, `UNEXPLAINED a1_conformance.py:11`, because entries are path-bound;
  - the explained line moved within its file exits 0. That is acceptable: the count binds the occurrence, and
    `preserve_check --tree` rejects any change to a file outside the ledger.
- **Case 6:**
  - `--verify-run` against my own stand-in plan commit (H plus the record directory), with trial `556cfb08`, a child of
    53c6601a: exits 1, VOID, "not exactly the ledger base feca0cd4368d";
  - with trial `9be526b6`, H's merge parent: VOID for the same reason;
  - with a single-parent child of H: RUN VALID, exit 0.
- **Positives:**
  - `--commit H --simulate` exits 0, with 6 residual lines all allowed, `AGENTS.md:1665` by its exact-line entry;
  - `--repo-scan --simulate --final` exits 0 (0 unexplained; 36 counted entries, 0 with another count);
  - `--pins` exits 0;
  - `preserve_check --self-test` exits 0 with 160 ok, including "the unedited base fails every one the plan adds (65
    findings)" and the Q1 H-binding control.

**Can a genuine retirement violation pass because of the corrections?** No.
- Every new allowance is bound to an exact path and an exact whole line with count 1. Changing, duplicating or
  extending such a line fails, as does adding any new A1 line anywhere.
- The exact-line entry is unique in its file and path-bound (NA-4, NA-5).
- The guard re-key is a pure translation, and it raises detection (P25/P26).
- `preserve_check`'s changes add controls and touch no candidate-facing check.

## Criterion 3: checks at H (accounted for; two FAILs remain blocking as drafted)

`runs-at-h-final.json` lists every check of §32.6, plus rule 4 and rule 6.

I re-ran these in my clone against the writer's probe `edits.json`/`ledger.json`; see criterion 5 for how I
validated those files:

| Check | Result |
|---|---|
| `edits_check` self-test, simulate, pins, repo-scan | 0 each |
| `preserve_check` verify-ledger (identical; 425 splices, 46 files) | 0 |
| `preserve_check` verify-pins (0 pin findings) | 0 |
| `preserve_check` self-test | 0 |
| `--static`, frozen map | 1 |
| `ledger_check build` | 0, map sha256 `9eccbcf8…`, equal to the writer's |
| `--static`, rebuilt map | 1, 51 findings |
| `--reconcile` | 1, 206 drift entries |
| `guards_check --mutants` | 0, RESULT PASS; P25/P26 detected; result JSON sha256 `ee9df8d1…`, byte-identical to the writer's GC-H |

Not re-run, accepted on the record: `--predict` and `--tree X --mutants` (they need pandoc rebuilds and the tree).
They must be re-run for the final candidate in any case.

**The `--static` FAILs.**
- **Frozen map: 2 findings, explained.** The findings are ch19:212 and FULL:5282. In the frozen map D184/D185 are the
  only ptr records at these sites, and at H the lines (ch19:212, FULL:5284) match neither `PTR` nor `REPO_PAT`, so the
  pointer is gone.
- **Rebuilt map: 51 findings, explained.** I verified the mechanism independently:
  - `sitemap_check` reads `sm['pin']` and compares pin-numbered lines;
  - `ledger_check build` at H keeps `pin = e837e3db` but writes H line numbers;
  - 27 sites in the rebuilt map carry "override anchor mismatch" (code None), because the `rows.json` overrides are
    keyed by pin lines.

  My own script (`rekey.py`) re-keys every rebuilt ptr site to pin numbering with the checker's own `line_map` and
  re-runs `sitemap_check`. It yields exactly 5 findings:
  - the two D184/D185 sites above;
  - D007 (Main:586), D205 (FULL:6263) and D209 (FULL:6265), three frozen ptr sites the rebuilt map drops by override
    mismatch. Each edit's `old` occurs exactly once at H (lines 590, 6265, 6267).

  No finding is a coverage gap. Even so, §32.6 requires PASS, and the check exits 1. That is P1.

**`--reconcile`: 206 entries, each disposition verified mechanically** (`recchk.py`):
- my drift strings equal the 206 rows exactly;
- 157 "moved" and 3 "§31 record, moved": at both bases the old bytes are equal, unique and sha-equal to both ledgers,
  `new` is equal, and the carrying line is unchanged;
- 4 "same bytes, line changed" (D056, D171–D173): the same, with the line changed;
- 4 withdrawn: absent from the current ledger, a withdraw record, and P's `old` absent at H;
- 8 re-cut: 7 plus D369, each equal to `old_H`/`new_H` of its G1 or Q2 record, unique at H. D369's `new` equals P's;
- 30 added: equal to the Q2/Q3 record bytes, or for D402, D403 and D410–D412 to O-13's sha256. D402's old is G1's
  `old_H`;
- all unique at H and absent from P's ledger.

The non-drift splices are 187 unchanged, 35 moved within the reconcile model, and D170 with its line changed. The
totals (187 / 195 / 5 / 4 / 8 / 30) equal the §32.2 DRAFT figures. The current ledger has no overlapping splices
(46 files).

**§9 step 3 reading.** I read D056, D170–D173, D403 and D410–D412 in their changed lines at H, before and after the
edits:
- D056 ("satisfying finiteness and A2-A6") reads correctly beside #1607's rewritten generator (iii).
- D170 and D171 drop "with the open hypothesis A1" cleanly beside #1591's new Level G2.
- D172 and D173 ("used by the results stated for a finite representative and is not asserted of nature") read
  correctly with #1591's exact-return clause.
- SM:1394, with D402 (option (a)), D403 and D410–D412 applied together, is grammatical and consistent. The finiteness
  question is stated as open, and ħ and the 1/4 are conditional on H-count and the further conditions of GR §8.5.

All pass.

**Rule 6.**
- **Measured:** 64 entries, with only `100644` on every present side, no link or submodule, and 7 entries `000000` on
  H's side.
- **Why 000000:** `guards_check --predict` copies the plan's record directory into X by design (`predict()`), so every
  real H..X diff adds those files, which are absent at H.
- **Intent:** met (no symlink, submodule or other entry type).
- **Letter:** "on both sides of every entry" cannot hold on any H..X. That is P2.

**Rule 4: confirmed.** Each of the seven ids occurs exactly once as an entry id of `verification/coverage/LEDGER.json`
at H; I checked this both by text and by a JSON walk.

## Criterion 4: F1 and F2 of the E..H provenance review (resolved)

- **F1.** I ran `edits_check --commit H --simulate` on the final 427-record list myself. It exits 0, and the 1665 line
  is `allow … AGENTS.md §A.50 item 2`, cleared only by the exact-line entry.
  - It is not cleared by `EXPLAINED`, which `--simulate` does not consult.
  - Altering, duplicating or relocating the line, or adding any other A1 line, fails (NA-1 to NA-5).
  - This is the narrow logic disposition the owner chose in Q1b item 1. F1's other option, a ledger edit, was not
    chosen, and that choice is the owner's.
- **F2.** F2 reported only P20–P30, but #1578's insertion lies above every keyed line, so all 44 keys shifted. The
  correction re-keys all 44, by +31, verified line by line, and GM-1 shows that P25/P26 at the old keys go undetected
  again. My own `--mutants` run exits 0, RESULT PASS, with P25 and P26 "mutation fails R7-A6D,R7-A6P". Its result JSON is byte-identical to the writer's (`ee9df8d1…`). F2's note on the release-gate steps `claims-controls` and
  `claims-r4-report` stays a trial-evidence item, with no decision needed.

## Criterion 5: baseline and pins

**H.** Every named base in g1/ is `feca0cd4…`: 42 full ids, plus abbreviations, every JSON `H`/`drafting_base`, and
the two literals hard-coded in `preserve_check`. No other base is named as H.

**Checker pins.** §32.10's checker pins equal the sha256 of the files at the candidate:

| File | SHA-256 |
|---|---|
| `edits_check.py` | `1a8cd875…` |
| `guards_check.py` | `19385cf7…` |
| `preserve_check.py` | `0764a0bc…` |
| `t0_jobs` | `8c5edab3…`, unchanged from P |

`PREREG-s32.diff` applied to P's PREREG.md equals `S32-PROPOSED.md` from line 9, and equals the writer's stand-in
apart from the two pins.

**PENDING (P3).** `edits.json` and `ledger.json` are PENDING in §32.10. Their bytes are committed nowhere; they exist
only in the writer's workspace (`wr-fin/in/`). I checked them independently:
- `edits.json` (sha256 `906a78a9…`) equals the following, field by field: P's 389 surviving records unchanged, the 7
  G1 re-cuts (`old_H`/`new_H`), the 16 Q2 and 11 Q3 records, and the 4 O-13 records D403, D410, D411 and D412. Their
  sha256 equal O-13's LEDGER (D402 checked on `new`). The 10 withdrawn records are absent. 0 discrepancies.
- `ledger.json` (sha256 `84cd46e6…`) is re-derived identically by `--verify-ledger`: 425 splices, 46 files.

"Exactly pinned" is **not met** at this candidate. The minimal step, which Q4 authorizes ("replacement of both PENDING
pins with exact final digests"):
1. at the final candidate (after the Q4 records), build `edits.json` and `ledger.json`;
2. commit them into the record directory with the checkers at their pinned bytes;
3. fill §32.10 with their sha256;
4. have an independent reviewer recompute both digests from the committed files, and run `--verify-pins` and
   `--verify-ledger` at that commit.

The digests above will change with Q4.

## Criterion 6: scope integrity (met)

I reviewed every commit `c20f1fb4..a65793a0`; each touches only `…/g1/` and only what its message says:
- `bd40867a`: C1–C6, all applied; §32 names no tool.
- `4e4b0f6a` and `b4089ba7`: checkers, diffs, and the Q1/Q1b text in §32.6 and §32.10. The diffs of `S32-PROPOSED.md`
  were read in full.
- `76fead7a` and `f53dbed6`: run and control records, and the README.
- `8f7a5fa2` (Q2) and `12ee265f` (Q3): records, traces, and §32.2/§32.8. No checker file. The Q3 sites equal the 10
  lines of `sites.tsv` (sha256 `b1b28d5b…` verified).
- `d80ae946`, `4249da97` and `a65793a0`: only `checkers/final/`.

`git diff 4c79be64 a65793a0` touches nothing outside `verification/audits/foundations/a1exit-amendment-prep-20261128/`.
No scientific, editorial or ledger change enters through the checker commits.

## Criterion 7: G2 applicability

Every mandatory check is accounted for, and none is silently waived: the writer records both `--static` runs as FAIL,
and the reconcile run as exit 1, read entry by entry as §32.2 preregisters. But G2 readiness is not established at
this candidate:
- P1 blocks;
- P2 must be corrected before rule 6 can be applied;
- P3 must be closed;
- all runs must be repeated on the Q4 candidate.

## Ruling on the site-map classification's N1 (coordinator input 1)

N1 is correct; I reached the same mechanics independently (above).

**It is not a correction within G1's authority.** G1 item 3 authorizes "item 2 restated", and that restatement was
made in §32.3 (i) and §32.6 with an exit-status PASS criterion. That criterion has now been measured: FAIL, 51
findings. Replacing it with a different deciding rule now would choose the rule after its outcome is known. AGENTS.md
§A.29 ("preregister the decision rule") and §32.5's own standard ("fixed before any run at H") forbid that for an
author correction. The new rule also relaxes a preregistered mechanical PASS into a judgement or re-keyed reading.

**It is a verification gap needing an owner decision.** It is a defect of the procedure, not a coverage gap. Because
Q4 changes the edit set, no run on the final candidate exists yet. A rule the owner adopts now, before those runs, is
preregistered for the final candidate, and states openly that it was chosen after the a65793a0 measurement.

**Minimal question:**

> §32.3 (i) cannot pass by exit status: `ledger_check build` at H keeps pin `e837e3db` while numbering H lines, and 27
> `rows.json` overrides are keyed by pin lines. Adopt, before the final-candidate runs, this rule for item 2 (i)?
>
> "Item 2 (i) passes when (a) `edits_check --static` reports 0 findings in every scan other than the sitemap
> cross-check; (b) the sitemap cross-check run against the rebuilt map with every site re-keyed to the pin numbering
> by `edits_check.line_map` (pin text, H text), the re-keyed map recorded with its sha256, reports only findings each
> of which is either a ptr site whose line at H matches neither `PTR` nor `REPO_PAT`, or a frozen ptr site the rebuilt
> map drops by 'override anchor mismatch' whose edit's `old` occurs once at H on the line the anchor names; and (c) the
> non-author site-map classification classifies every such finding and every site with an override anchor mismatch,
> and finds no uncovered pointer. Any other finding fails item 2."
>
> Alternatives: let the non-author classification alone decide item 2 (i), or re-key `rows.json` to H, which is a
> change to a frozen record outside Q1/Q1b.

I recommend the re-keyed rule. Unlike the H-numbered map, it does not mask FULL:5284 or D205 (N1's N2). It reproduces
exactly 5 findings at a65793a0, all of the two admitted kinds.

## Findings

| # | Finding | Class | Exact correction / question |
|---|---|---|---|
| P1 | §32.3 (i) / §32.6 `--static` against the rebuilt map cannot PASS as preregistered | **owner decision** | the question above |
| P2 | §32.6 rule 6 literally fails on every H..X: the record directory's files are `000000` on H's side | correction within G1 item 3 (checker operating rules; §32 is still draft) | replace rule 6's sentence (below) |
| P3 | `edits.json` / `ledger.json` pins PENDING, files not committed | correction within Q4 / G1 "record pins" | the steps in criterion 5 |
| P4 | §32.9 "Missing" still lists the E..H review, the #1468 re-check and the delta review, which now exist; and omits the site-map classification, the delta re-review (FAIL → Q4) and this review | correction within G1 "record pins and status" | at the plan commit, restate §32.9 from the final reviews |
| P5 | §32.2's class list ("**added**: D402, D403 and D410–D412, and the Q2 records D413–D426") omits D427–D437 | correction within G1 / Q3 | append ", and the Q3 records D427–D437" (and the Q4 records) |
| P6 | `RECONCILIATION-H.md` says 384; the correct figure is 391 (E..H F5) | correction (draft record) | 384 → 391 |
| P7 | §32.2 step 1 does not state #1554's added pointer line or #1578's guard line shift (E..H F3); §32.6 states both corrections | optional | one sentence in step 1 pointing to §32.6 |
| P8 | §32.8 does not list the off-`main` safeguard reviews on `tools/a1-evidence-reviews-20261128`: the H check, the delta review and re-review, #1468, E..H, the site-map classification and this review | correction within §A.42 item 8 | add one row, classified as provenance for the safeguards of G1 item 5, with the branch and commit of each |
| K1, K2 | checker nits | optional, within Q1 | above |

**P2 text.** Replace rule 6's sentence with:

> "`git diff --raw --no-abbrev H X`, and at the landing `git diff --raw --no-abbrev M L`, show on every present side
> only the modes `100644` and `100755`. An absent side (`000000`) occurs only for an added or deleted regular file;
> on H..X, only for the files of the plan's record directory. No symbolic link, submodule or other entry type."

## What Q4 requires re-establishing on the final candidate

These conclusions must be redone on the final candidate:
- §32.2 counts and classes;
- every §32.6 run, by exit status;
- the static findings, which change with the new splices in FULL, Structure, appendix-a and a newly ledgered ch14,
  and must be re-run under the P1 rule;
- the reconcile dispositions: 206 plus the new added rows. Appendix-a and ch14 become ledgered files, and spans in
  FULL are unaffected at H, but the dispositions must be regenerated;
- the §9 step 3 reading for any new splice on a line another merge changed;
- the `edits.json` uniqueness and overlap checks;
- `--verify-ledger`, `--verify-pins` and the final pins (P3);
- `guards --mutants`, `--predict` and `--tree X --mutants`;
- rule 6 under its P2 text;
- the negative controls that run on X or the edit set: cases 1, 2c, 2d, 5c, 5e and 7, and PC-3/PC-4;
- the scope review of the new commit(s): only the five records, the §32 text that states them, and the regenerated
  records;
- the site-map classification;
- and a short re-check of this review against the final candidate.

These carry forward unless the checker bytes change:
- criterion 1 (the checker diffs and the 36 entries);
- the edits_check-only controls on commits of H (cases 2a/b, 3, 4, 5, 5b, NA-*, GS-*, NC-6);
- the preserve_check self-test and mutants M1–M5, GM-1;
- case 6 (verify-run);
- F1 and F2;
- rule 4.

Even these carry forward only if the record directory's checker digests at the final commit still equal the §32.10
pins, and that equality must be verified there. Two of them depend on the edit set in a minor way and must be re-run:
`--commit H --simulate` and `--repo-scan --simulate`.

## Evidence files (my workspace, `rv-joint/`)

- `d/`: my checker diffs;
- `out/`: run outputs, including `pc-rec.json`, `static-*.txt`, `sitemap-rebuilt.json` and `sitemap-rekeyed.json`;
- `recchk.py`, `rekey.py`, `step3.txt`, `chk_edits.py`, `scope_at_h.py`, `expl.py`.
