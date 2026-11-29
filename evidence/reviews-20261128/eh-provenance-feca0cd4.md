# E..H provenance review (owner decision G1 item 5, "the reviewed E..H provenance"; route-assessment step D3)

Independent non-author review. Read-only: git object reads in `<repository clone>` and `gh api` GET calls only.
No push, commit, PR, comment, CI run, dispatch, fetch or clone. Reviewed 2026-11-29.

## Verdict

**PASS-WITH-NOTES.** Every one of the 521 commits on E..H is accounted for (`commits.json`), the 19-merge list of
§32.2 is exact for the scope it states, the walk control reproduces the frozen figures, and no merge after the old
ledger base adds a manuscript A1 pointer or a Phase-0 / `ledger-ext` hit. Two findings need an owner decision before
G2 readiness (F1, F2). Both come from merges on the 19-merge list whose consequences the reconciliation record does not
state. The draft §32.6 already flags both as open points.

## Definition applied (from the route assessment)

`9faa65498dda6e4ff512012ce5fe93d72f234485:evidence/reviews-20261128/route-assessment.md`:

- §1 row G4 defines the purpose: "Provenance of corpus changes between the ledger pin E and H".
- §2 and §4 define step D3: "Finish `DRAFT-MERGES-HP.md` at the final H: the merge table, Phase-0 and `ledger-ext`
  hits on changed lines, and per merge 'adds no unheld A1 hit', or the site joins the re-cut. Reuse its control, which
  reproduces r6's 113 sites. One non-author review."
- E is the site-map pin `e837e3dbaa605efc867a213f3345cee14c36d8f5`: `sitemap.json` `pin`, and `DRAFT-MERGES-HP.md` §2.
- The owner's condition, quoted in the brief, is that nothing is silently excluded. So I took the scope as every commit
  in `git rev-list E..H`: non-first-parent commits as well as merges, and every path, not only `papers/` and `book/`.

Objects:

- E = `e837e3dbaa605efc867a213f3345cee14c36d8f5`
- O, the old ledger base = `53c6601a10419b6b333cc992474272501ab542af`
- H = `feca0cd4368d8845ea9570f77844df19098b81d8`
- P = `4c79be642ca631573f06b444903be75ec4f5e2b6`
- the amendment-prep branch head = `4e4b0f6a29e725f5c3aecc40b762b30484b17162`
- the r6 draft = `9104bc5e910a0a5b98154f4e1b5cc3abe4d17b6c`
- the Phase-0 / ledger record commit = `9882df8f2d41eee47790560b0e22aac03e95370f`

## Method (all scripts in `SP/rv-eh/scripts/`, each run with `python3 -I`, each reading git objects only)

1. **Range completeness.** E and O are on H's first-parent chain. `rev-list E..H` gives 521 commits, 63 on the first
   parent; O..H gives 412 (49 first-parent), and E..O gives 109 (14). The local repository is shallow, but no shallow
   boundary lies inside the range (`.git/shallow` checked against the list). GitHub's compare API gives `ahead_by` =
   `total_commits` = 521 and `behind_by` = 0. All 63 first-parent commits are merges.
2. **Attribution** (`account.py`). Each commit is assigned to the first-parent merge M with `M^1..M` containing it.
   The partition covers all 521, which is asserted. For each commit it records:
   - files changed against its first parent (no rename detection);
   - for branch merges, also the `--cc` files, i.e. conflict resolutions;
   - path categories: ledgered (P's `ledger.json`, 44 files), manuscript (`papers/`, `book/`), checker or plan record
     (`tools/`, `verification/audits/foundations/a1*`, `verification/infrastructure`, `receipts`, `seals`, `coverage`,
     the census), Lean (`.lean`, and other files under `verification/lean*`), CI (`.github/`) and governance
     (`AGENTS.md`).
3. **Pattern scan.** Every first-parent merge's net diff on top-level corpus `.md` files, per hunk, against these
   patterns:
   - the 8 core and 10 paraphrase Phase-0 patterns (`sites.json` at the record commit, sha256 `00165404…`, which equals
     r6's `ITEM2_PROFILES` pin);
   - the 5 `ledger-ext` patterns (`EXTENDED_PATTERNS` of `ledger_check.py`, sha256 `34314041…`, also equal to r6's pin);
   - P's `PTR`;
   - the `count-grep` literals.

   A hit is "new" when the added lines of a hunk carry more matches of a pattern than its removed lines.
   `held.py` traces each new hit to O and to H, and tests whether the matched bytes lie inside a splice span of P's
   ledger at O.
4. **Walk control** (`walk.py`). My own restatement of `walk_region` (r6 `tools/ledger_coverage/engine/segments.py`
   lines 228–274 at `9104bc5e`, taken as the specification). It walks all 697 sites of the frozen map over the 63
   first-parent commits.
5. **Repository scan of added lines** (`reposcan_delta.py`). Every line that matches `REPO_PAT` and is added by a
   first-parent merge, in any text file, is classified with `classify()` of P's `edits_check.py` and of the
   Q1-corrected `g1/checkers/edits_check.py` at `4e4b0f6a`.
6. **Coverage at H** (`cover_at_h.py`). For every manuscript `REPO_PAT` match added on E..H that is present at H, the
   script checks whether it lies inside the H occurrence of an applicable edit `old`. It uses P's edits less the
   withdrawn ones, with the re-cut `old_H` from `g1/stale-edit-records.json`.
7. **Uniqueness at H** (`uniq_at_h.py`). The `old` of each of the 401 P records and of the 11 O-13 records
   (`27370bb3:…/diffs-r5/new-edit-records-D402-D412.json`) is counted at O and at H.

## Results

**R1. Walk control: reproduced exactly, by independent code** (`walk.json`).

- 697 sites walked: 571 carried and 126 changed.
- Old segment E..O: 113 sites in 116 steps, all at the six pinned merges of R6.A1CFG.4: #1470 15, #1473 15, #1474 26
  (23 plus 3 second steps), #1472 12, #1475 48 and #1494 0. None is at any other commit.
- New segment O..H: 15 sites in 19 steps, at #1560 2, #1580 2, #1582 2, #1591 8, #1606 3 and #1607 2.
- The changed sites are 87, 89, 94, 130, 131, 295, 297, 302, 338, 339, 457, 527, 591, 647 and 653. Sites 130 and 338
  were also changed on the old segment. In all, 126 distinct sites change on E..H.
- No other first-parent commit of O..H steps a site. #1589 steps none, since SM:1394 is not a site.
- This equals `DRAFT-MERGES-HP.md` §2 and §4 at `9be526b6`. The diff `9be526b6..H` is only #1635's three files under
  `verification/programmes/oi-qm/reconstruction/lift-914-20261128/`, so the figures hold at H.

**R2. Hits on the changed lines** (`held.json`). One finding, F4:

- **O..H**, the seven corpus merges: 0 new hits under every profile (Phase-0 core and paraphrase, `ledger-ext`, `ptr`
  and `count-grep`).
  - #1589 removes 1 hit and #1591 removes 12.
  - #1560, #1580, #1582, #1606 and #1607 only carry hits.
  - This confirms the draft's "no merge adds a Phase-0 hit on a line that did not carry the same pattern before". It
    also closes the draft's "the five `ledger-ext` patterns are not scanned here (PENDING)": I scanned them, and they
    add nothing.
- **E..O:** 62 new-hit records, on 55 distinct lines. None is `ptr`, `core:P1` or `count-grep`.
  - 4 lie inside P splices: D224/D225, D362/D364, D389 and D390.
  - 58 lie inside no splice, and all of them are still present at H. They match P8 (finite substratum or
    representative), X2 (finite periodic quotient), X5 (finite model) and P6 (uniform prior or a finite carrier's
    counting law).
  - They come from #1470, #1472, #1473, #1474, #1475 and #1494.

**R3. Manuscript A1 pointers at H.**

- Every manuscript `REPO_PAT` match added on E..H and present at H lies inside an applicable edit at H.
  - E..O: D036, D229, D029, D108–D111, D200, D201, D045, D005, D224, D227, D232 and D244.
  - O..H: D170–D173, which #1591 made "same bytes, line changed", and D056, which #1607 did.
- Uniqueness at H gives exactly the 17 stale records of §32.2 step 2: D184, D185, D255, D256, D366, D369, D375, D376,
  D385, D386, D402 and D404–D409. The other 395 records occur once at both O and H.

**R4. Added `REPO_PAT` lines in non-manuscript files** (`reposcan-P.json`, `reposcan-G1.json`).

- Under P's checker, 36 added lines are `unexplained` and present at H. Their merges:
  - #1554: `AGENTS.md:1665`;
  - #1557: 33 lines in `tools/ledger_coverage/adapters/*`;
  - #1576: 2 lines, comments in `.github/workflows/pdf-build.yml`.
- Under the Q1-corrected checker at `4e4b0f6a`, 0 are unexplained. The Q1 data entries are exactly these lines.

**R5. Other paths.**

- **Lean.** No `.lean` file and no census registry change on E..H. The only change under `verification/lean*` is
  `edge_rigidity_probe.py` (#1578).
- **Frozen inputs.** `a1exit-ledger-20261120`, `a1-scope-phase0-20261120`, the T0/T1 trial records and
  `a1exit-regression-20261121` are unchanged on O..H. The ledger records themselves land on E..O (#1466).
- **CI:**
  - `verify.yml` changes only by #1476 (on E..O), which adds a concurrency block.
  - `a1exit-trial-verify.yml` is added by #1484. #1543, after O, changes it from blob `dfcfd732` to `bca44ac0`, which
    is H's blob and the W blob that §32.1 pins.
  - `ledger-coverage.yml` (#1557) and `pdf-build.yml` (#1576) are `workflow_dispatch` only.
  - #1578 changes `tools/release_gate.py`, adding the steps `claims-controls` (blocking) and `claims-r4-report`
    (report-only).

## Reconciliation against the 19-merge list (§32.2 step 1 and RECONCILIATION-H.md §1)

The list's stated scope is first-parent merges of O..H that change `papers/`, `book/` or a ledgered path. Recomputed
with that scope, it is **exact**:

- the same 19 shas;
- PR numbers that match the subjects;
- first-parent order respected (#1580 before #1578, #1613 before #1610);
- file descriptions that match. #1590 and #1613 are PDF-only, and #1607 includes ch14, which is not ledgered.

Nothing in the list is wrong. What it omits, and whether each omission matters:

| Omitted from the list | What | Matters? |
|---|---|---|
| The 14 first-parent merges of E..O | the six pinned merges of R6.A1CFG.4, plus #1466, #1469, #1476, #1471, #1481 (ledgered `AGENTS.md`, absorbed into the base O), #1484, #1533 and #1537 | No for the list, which is scoped to O..H. The E..O merges are inside D3's E..H scope. Their site changes are R1's control, and their hits are F4 |
| 30 first-parent merges of O..H outside the list's scope | #1543 (the trial workflow W); #1557 and #1576 (the 35 `REPO_PAT` lines of R4, handled by Q1); A1 design records #1575, #1604, #1601, #1616, #1621 and #1618 (historical prefix, `historical record` class); research records #1561–#1564, #1567, #1563, #1583–#1585, #1594–#1596, #1611, #1612, #1614, #1622–#1629 and #1635 | No. Each is classified in `commits.json`. #1543's blob is the W that §32.1 pins. #1557 and #1576 are covered by Q1 (R4) |
| The non-path consequences of #1578 | #1578 is listed only as `edge_rigidity_probe.py`. It also adds 28 lines at R7:2258 and changes the release gate | **Yes: F2** |
| The non-path consequence of #1554 | #1554 is listed only as `AGENTS.md`. It adds an A1 pointer line | **Yes: F1** |
| The 458 non-first-parent commits | 432 branch commits and 26 branch merges (25 catch-ups of main and one integration merge, `cd1cf788a` of #1604) | No (see the list after this table) |

The 458 non-first-parent commits:

- Two branch-level changes never reach main: `verification/README.md`, a ledgered file, changed by `ad85269e2` and
  `4bc6bb029` of #1578; and `papers/oi_lattice_code/architecture_check.py`, changed by `7535dbbd0` and `d527fd09c` of
  #1606. Both have a net change of zero.
- Five catch-up merges carry conflict resolutions in corpus files: `cbdfa82a5` (#1473), `3addf4acd` (#1474),
  `a29e0f4f8` (#1472), `66ccecc39` (#1475) and `f49fba940` (#1607). Their content is in the first-parent net diffs
  that were scanned.

## Findings

**F1. #1554 adds an A1 pointer that no edit holds. Owner decision required.**

- What: `AGENTS.md:1665` at H reads "weakening, strengthening, replacing or reinstating a posit), such as the A1
  retirement plan of". It was added by #1554 (`9deb69568d8231210c7f39cb65be943dea566371`) after O.
- Why it is unheld: it matches `PTR` and `REPO_PAT` (`\bA1\b`), no P or O-13 edit covers it, and it is a ledgered
  file.
- What D3 requires: under D3 this merge does not "add no unheld A1 hit", so the site has to join the re-cut.
- What the current authority covers:
  - The Q1 data entry clears it for `--repo-scan` (R4).
  - The draft §32.6 records that P's `--commit H --simulate` residual pointer check still fails on this line, and that
    clearing it needs a logic change, which Q1 does not authorize. I confirmed the line and the absence of a covering
    edit. I did not run `edits_check.py`.
  - G1 item 4 and Q1 authorize no new edit.
- Scientific weight: low. The sentence names the retirement and states no premise.
- Decision needed: the owner chooses a new ledger edit for `AGENTS.md:1665` (with its text), a narrow logic change to
  the residual check, or another disposition.

**F2. #1578 breaks the line-keyed pins of the plan's guard checker at H. Owner decision required.**

- What #1578 changed (`b6c6b80bbd4a878452e54759cc85f16c9ffb72da`): it inserts 28 lines at line 2258 of
  `verification/lean/edge_rigidity_probe.py`, the R7 guard (the R7-FWD clause on `claims_check_r4`).
- Effect on P's `guards_check.py`: its pin mutants P20–P30 are keyed to R7 line numbers 6267–11348. At H those lines
  hold different text. I compared lines 9748, 10672 and 11031 at O and at H.
- What the draft records: §32.6 says that `guards_check.py --mutants` fails at H, and that two ROADMAP pin mutants are
  not detected. `verification/ROADMAP.md` is unchanged on E..H, so this is a consequence of #1578's line shift.
- Gaps: Q1 does not cover `guards_check.py`, and RECONCILIATION-H treats #1578 only as edit applicability.
- Consequence: item 12 cannot pass at H without a correction.
- Decision needed: the owner authorizes a correction scoped like Q1, or another disposition.
- Also from #1578, a note only: the release gate at H has two steps, `claims-controls` and `claims-r4-report`, that
  P's trials T0/T1 never exercised. They run in `verify.yml` at T1″ and X. Their outcome is part of the trial evidence,
  and needs no separate decision.

**F3. The 19-merge list is exact. Note, no decision needed.** The omissions are listed in the table above. Each is
either outside the list's stated scope and harmless, or is F1 or F2. I recommend that RECONCILIATION-H §1 and §32.2
step 1 state the consequences of #1554 and #1578, so that the reconciliation record does not depend on §32.6's open
points.

**F4. E..O adds 58 finite-scope hits outside every splice. Note for D2(ii), no decision needed.**

- These lines are deliberate finite-scope qualifiers ("for a finite substratum", "on a finite representative", "a
  finite periodic quotient", "a finite carrier's counting law").
- They were added by the owner-authorized A1-EXIT S2 rounds and by #1494.
- They are present at O, where P was built and T1′ passed. None is an A1 pointer.
- So D3's "adds no unheld A1 hit" holds for #1470, #1472–#1475 and #1494 for pointers, but not literally for the
  Phase-0 and `ledger-ext` profiles. These hits do not join the re-cut. They fall to D2(ii)'s non-author
  classification at X, which must list them.
- Example for that reviewer: ch18:162 and its FULL mirror read "the maximal-entropy measure of a finite representative
  posited in [Main §4.5]". The reviewer should confirm that this cross-reference still resolves after the edits to
  Main's posit ledger.

**F5. Slip in RECONCILIATION-H.md §2. Minor, no decision needed.** It says "All other 384 P records occur exactly
once". The figure is 391 (401 − 10). `at-h-uniqueness.json` and my count agree on 391 P records plus 4 O-13 records. The
§32.2 text does not repeat the figure.

**F6. Timing of merges. Note, no decision needed.**

- #1629 merged at 2026-11-27T09:01:40Z, 24 s after DP-1 (09:01:16Z). It touches no ledgered path.
- #1633 is the owner-resolved exception (#1477 c.7239412802).
- No other ledgered or corpus merge follows DP-1.

## Limits

- I ran none of the plan's checkers (`edits_check.py`, `preserve_check.py`, `guards_check.py`) and no CI. F1 and F2
  rest on source reading plus the draft's own measurements.
- I did not semantically review the 15 changed sites beyond pattern hits. That is §9 step 3, the scientific delta
  review and D2.
- Hits are counted per hunk. A hit carried in a hunk that removes an equal hit could hide a relocation. R3's coverage
  check at H bounds this for pointers.
- `commits.json` classifies branch commits by path category, inheriting their merge's classification. I did not read
  their diffs individually where the net diff of the merge was scanned.

## Files (in `SP/rv-eh/`)

`commits.json` holds the full accounting of all 521 commits: kind, merge, segment, files, categories, classification
and evidence. Its sha256 is `c7e0d0fea2703d27e2fa056d50cb71b9cd5d5ca67451ef741906ae1f8bb5d24c`.

The supporting outputs and their sha256:

| File | sha256 |
|---|---|
| `commits-raw.json` | `9e513a7f…` |
| `walk.json` | `8c327935…` |
| `held.json` | `3a3ce687…` |
| `reposcan-P.json` | `af38c5d6…` |
| `reposcan-G1.json` | `c73b03f6…` |

The inputs in `inputs/` were extracted by `git show`:

- `phase0-sites.json`;
- `ledger_check.py`;
- P's `edits_check.py`, `edits.json` and `ledger.json`;
- `o13.json`;
- `g1/edits_check.py` and `g1/stale-edit-records.json`.

## First-parent merges (63; every non-first-parent commit is in `commits.json`)

Column notes:

- "Commits brought in" counts the merge's branch commits.
- "New hits" is the R2 scan, written as new (unheld at O) / removed.
- "REPO_PAT added at H" counts all classes, with the number unexplained under P in parentheses. Historical-record lines
  dominate it.

| # | Seg | PR | Merge | Commits brought in | Files | Ledgered | Manuscript | Checker/plan record | Lean | CI | Sites stepped | New hits (unheld at O) / removed | REPO_PAT added at H (unexplained under P) | In 19-list | Classification |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | E..O | #1466 | `c4f8edae9` | 14 | 5 | 0 | 0 | 5 | 0 | 0 | - | - | 327 (0) | n/a (E..O) | A1 plan record (ledger, site map) landing |
| 2 | E..O | #1469 | `1c7eedc40` | 3 | 2 | 0 | 0 | 2 | 0 | 0 | - | - | 2 (0) | n/a (E..O) | A1 plan record status |
| 3 | E..O | #1470 | `0cd5d5bfb` | 16 | 19 | 7 | 13 | 1 | 0 | 0 | 15 | 4 (4) / 9 | 22 (0) | n/a (E..O) | A1-relevant corpus change (A1-EXIT S2-A, old segment, pinned R6.A1CFG.4) |
| 4 | E..O | #1476 | `f1c8c6b18` | 2 | 1 | 0 | 0 | 0 | 0 | 1 | - | - | - | n/a (E..O) | CI |
| 5 | E..O | #1473 | `a1f38284d` | 13 | 21 | 6 | 14 | 1 | 0 | 0 | 15 | 3 (2) / 1 | 18 (0) | n/a (E..O) | A1-relevant corpus change (A1-EXIT S2-B, old segment, pinned) |
| 6 | E..O | #1474 | `0ba358ccf` | 7 | 26 | 9 | 21 | 1 | 0 | 0 | 26 | 12 (9) / 0 | 42 (0) | n/a (E..O) | A1-relevant corpus change (A1-EXIT S2-C, old segment, pinned) |
| 7 | E..O | #1471 | `0adc410c4` | 8 | 5 | 0 | 0 | 5 | 0 | 0 | - | - | 273 (0) | n/a (E..O) | A1 regression-audit record |
| 8 | E..O | #1472 | `4de2eabd6` | 10 | 19 | 7 | 14 | 1 | 0 | 0 | 12 | 1 (1) / 0 | 19 (0) | n/a (E..O) | A1-relevant corpus change (A1-EXIT S2-D, old segment, pinned) |
| 9 | E..O | #1475 | `7f28886f4` | 7 | 25 | 6 | 18 | 0 | 0 | 0 | 48 | 40 (40) / 89 | 145 (0) | n/a (E..O) | A1-relevant corpus change (A1-EXIT S2-E, old segment, pinned) |
| 10 | E..O | #1481 | `97070c986` | 4 | 1 | 1 | 0 | 0 | 0 | 0 | - | - | - | n/a (E..O) | governance (AGENTS.md §A.48), old segment |
| 11 | E..O | #1484 | `df6da1c61` | 2 | 1 | 0 | 0 | 0 | 0 | 1 | - | - | 2 (0) | n/a (E..O) | CI (A1 trial workflow added) |
| 12 | E..O | #1533 | `3a12f7852` | 4 | 26 | 0 | 0 | 26 | 0 | 0 | - | - | 49 (0) | n/a (E..O) | A1 plan record (trial T0 evidence) |
| 13 | E..O | #1537 | `fd9f99cc8` | 4 | 28 | 0 | 0 | 28 | 0 | 0 | - | - | 36 (0) | n/a (E..O) | A1 plan record (trial T1 evidence) |
| 14 | E..O | #1494 | `53c6601a1` | 1 | 4 | 2 | 3 | 0 | 0 | 0 | - | 2 (2) / 0 | - | n/a (E..O) | A1-relevant corpus change (Theorem 24(i) in the book) = old H, pinned |
| 15 | O..H | #1543 | `413b0bb88` | 1 | 1 | 0 | 0 | 0 | 0 | 1 | - | - | - | no | CI (A1 trial workflow W, after old H) |
| 16 | O..H | #1552 | `4fb2c1eed` | 9 | 2 | 1 | 0 | 0 | 0 | 0 | - | - | - | yes | governance (AGENTS.md) |
| 17 | O..H | #1553 | `8e9b83341` | 6 | 1 | 1 | 0 | 0 | 0 | 0 | - | - | - | yes | governance (AGENTS.md) |
| 18 | O..H | #1554 | `9deb69568` | 1 | 1 | 1 | 0 | 0 | 0 | 0 | - | - | 1 (1) | yes | governance (AGENTS.md); adds one A1 pointer line |
| 19 | O..H | #1557 | `e2e2a6232` | 56 | 54 | 0 | 0 | 43 | 0 | 1 | - | - | 100 (33) | no | A1 tool code and dispatch-only workflow |
| 20 | O..H | #1560 | `4c3ad0796` | 4 | 14 | 9 | 13 | 0 | 0 | 0 | 2 | 0 (0) / 0 | - | yes | corpus change, not A1-relevant (Witten/CLPW rewording) |
| 21 | O..H | #1561 | `5a39aa543` | 8 | 9 | 0 | 0 | 0 | 0 | 0 | - | - | 6 (0) | no | unrelated research record |
| 22 | O..H | #1562 | `503847ad6` | 9 | 9 | 0 | 0 | 0 | 0 | 0 | - | - | 11 (0) | no | unrelated research record |
| 23 | O..H | #1564 | `6c970356c` | 11 | 10 | 0 | 0 | 0 | 0 | 0 | - | - | 9 (0) | no | unrelated research record |
| 24 | O..H | #1566 | `03fed3f5a` | 8 | 1 | 1 | 0 | 0 | 0 | 0 | - | - | - | yes | governance (AGENTS.md) |
| 25 | O..H | #1575 | `3e7363330` | 14 | 34 | 0 | 0 | 34 | 0 | 0 | - | - | 680 (0) | no | A1 tool-design records (r6) |
| 26 | O..H | #1567 | `5ebba1a27` | 10 | 78 | 0 | 0 | 0 | 0 | 0 | - | - | 1 (0) | no | unrelated audit record (claims-check research) |
| 27 | O..H | #1576 | `02b8e2083` | 2 | 1 | 0 | 0 | 0 | 0 | 1 | - | - | 2 (2) | no | CI (dispatch-only pdf-build workflow) |
| 28 | O..H | #1580 | `38f018c0c` | 1 | 14 | 9 | 13 | 0 | 0 | 0 | 2 | 0 (0) / 0 | - | yes | corpus change, not A1-relevant (revert of #1560) |
| 29 | O..H | #1578 | `b6c6b80bb` | 5 | 9 | 1 | 0 | 8 | 1 | 0 | - | - | - | yes | ledgered non-corpus file + release-gate tooling |
| 30 | O..H | #1582 | `eb3a69f40` | 1 | 14 | 9 | 13 | 0 | 0 | 0 | 2 | 0 (0) / 0 | - | yes | corpus change, not A1-relevant (reapply of #1560) |
| 31 | O..H | #1563 | `83e08bd9a` | 6 | 5 | 0 | 0 | 0 | 0 | 0 | - | - | 17 (0) | no | unrelated audit record |
| 32 | O..H | #1589 | `c31d739c0` | 2 | 3 | 1 | 3 | 0 | 0 | 0 | - | 0 (0) / 1 | - | yes | A1-relevant corpus change (SM:1394, the D402 site) |
| 33 | O..H | #1590 | `13f5c66aa` | 1 | 3 | 0 | 3 | 0 | 0 | 0 | - | - | - | yes | generated artifacts only (PDF) |
| 34 | O..H | #1591 | `9af64292b` | 5 | 6 | 3 | 5 | 0 | 0 | 0 | 8 | 0 (0) / 12 | 4 (0) | yes | A1-relevant corpus change (book six properties) |
| 35 | O..H | #1583 | `d7fe755a5` | 5 | 4 | 0 | 0 | 0 | 0 | 0 | - | - | 18 (0) | no | unrelated research record |
| 36 | O..H | #1585 | `39643c19b` | 7 | 5 | 0 | 0 | 0 | 0 | 0 | - | - | 8 (0) | no | unrelated research record |
| 37 | O..H | #1584 | `353a066f1` | 8 | 7 | 0 | 0 | 0 | 0 | 0 | - | - | 3 (0) | no | unrelated research record |
| 38 | O..H | #1596 | `583d1617a` | 5 | 6 | 0 | 0 | 0 | 0 | 0 | - | - | 1 (0) | no | unrelated research record |
| 39 | O..H | #1595 | `9e52be1e5` | 5 | 6 | 0 | 0 | 0 | 0 | 0 | - | - | 12 (0) | no | unrelated research record |
| 40 | O..H | #1599 | `0da68ecc4` | 3 | 1 | 1 | 0 | 0 | 0 | 0 | - | - | - | yes | governance (AGENTS.md) |
| 41 | O..H | #1594 | `4bb48cdde` | 5 | 6 | 0 | 0 | 0 | 0 | 0 | - | - | 5 (0) | no | unrelated research record |
| 42 | O..H | #1600 | `942bd5ea1` | 10 | 1 | 1 | 0 | 0 | 0 | 0 | - | - | - | yes | governance (AGENTS.md) |
| 43 | O..H | #1604 | `a8d4ab969` | 32 | 25 | 0 | 0 | 25 | 0 | 0 | - | - | 24 (0) | no | A1 tool-design records (amendments 1-6) |
| 44 | O..H | #1606 | `5f92e88ff` | 2 | 6 | 3 | 6 | 0 | 0 | 0 | 3 | 0 (0) / 0 | - | yes | corpus change, not A1-relevant (n^3-bound import wording) |
| 45 | O..H | #1607 | `ebf190ae1` | 5 | 13 | 7 | 13 | 0 | 0 | 0 | 2 | 0 (0) / 0 | 2 (0) | yes | A1-relevant corpus change (Theorem 24(iii), generator names) |
| 46 | O..H | #1613 | `84e927b9b` | 1 | 7 | 0 | 7 | 0 | 0 | 0 | - | - | - | yes | generated artifacts only (PDF) |
| 47 | O..H | #1610 | `14e24f26f` | 5 | 1 | 1 | 0 | 0 | 0 | 0 | - | - | - | yes | governance (AGENTS.md) |
| 48 | O..H | #1612 | `7b765936b` | 7 | 5 | 0 | 0 | 0 | 0 | 0 | - | - | - | no | unrelated research record |
| 49 | O..H | #1611 | `4fa0aede0` | 8 | 11 | 0 | 0 | 0 | 0 | 0 | - | - | 10 (0) | no | unrelated research record |
| 50 | O..H | #1614 | `140741c2e` | 7 | 9 | 0 | 0 | 0 | 0 | 0 | - | - | - | no | unrelated research record |
| 51 | O..H | #1615 | `7fe011f5a` | 4 | 1 | 1 | 0 | 0 | 0 | 0 | - | - | - | yes | governance (AGENTS.md) |
| 52 | O..H | #1601 | `13c05b4fe` | 13 | 4 | 0 | 0 | 4 | 0 | 0 | - | - | 16 (0) | no | A1 tool-design records (OBL-29 remedy r9) |
| 53 | O..H | #1616 | `ec1d6ccea` | 11 | 2 | 0 | 0 | 2 | 0 | 0 | - | - | 6 (0) | no | A1 tool-design records (OBL-29 custody) |
| 54 | O..H | #1621 | `650c8053c` | 3 | 3 | 0 | 0 | 3 | 0 | 0 | - | - | 1 (0) | no | A1 tool-design records (status fix) |
| 55 | O..H | #1618 | `41f7cd78b` | 7 | 1 | 0 | 0 | 1 | 0 | 0 | - | - | 5 (0) | no | A1 tool-design record |
| 56 | O..H | #1622 | `9c59074d4` | 6 | 5 | 0 | 0 | 0 | 0 | 0 | - | - | - | no | unrelated research record |
| 57 | O..H | #1623 | `210294b26` | 8 | 3 | 0 | 0 | 0 | 0 | 0 | - | - | 1 (0) | no | unrelated research record |
| 58 | O..H | #1624 | `69786da24` | 8 | 5 | 0 | 0 | 0 | 0 | 0 | - | - | - | no | unrelated research record |
| 59 | O..H | #1625 | `4e2f034a7` | 10 | 7 | 0 | 0 | 0 | 0 | 0 | - | - | 186 (0) | no | unrelated research record |
| 60 | O..H | #1627 | `69d4d1c28` | 5 | 3 | 0 | 0 | 0 | 0 | 0 | - | - | 6 (0) | no | unrelated research record |
| 61 | O..H | #1629 | `d7794dc9e` | 7 | 6 | 0 | 0 | 0 | 0 | 0 | - | - | 3 (0) | no | unrelated research record |
| 62 | O..H | #1633 | `9be526b64` | 3 | 1 | 1 | 0 | 0 | 0 | 0 | - | - | - | yes | governance (AGENTS.md) after DP-1; owner-resolved exception |
| 63 | O..H | #1635 | `feca0cd43` | 3 | 3 | 0 | 0 | 0 | 0 | 0 | - | - | 2 (0) | no | unrelated research record (= H) |
