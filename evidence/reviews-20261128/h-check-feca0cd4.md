# H-CHECK: owner decision G1 item 2, the pre-amendment check of H

Independent non-author check, read-only. No push, comment, CI, dispatch or GitHub write; no commit; no fetch.
Checked 2026-11-28 against `origin/main` = `feca0cd4368d8845ea9570f77844df19098b81d8` (H itself; `git ls-remote origin main`).

Condition checked (G1, PR #1477 comment 7243278198, amaybaum, 2026-11-28T17:46:36Z, item 2):
> H = `feca0cd4368d8845ea9570f77844df19098b81d8`, subject to a check before the amendment that it includes all landed
> scientific corrections and that no unresolved invalidating finding stands against it.

Old H `53c6601a10419b6b333cc992474272501ab542af` (merge of #1494) is an ancestor of H. Frozen plan P
`4c79be642ca631573f06b444903be75ec4f5e2b6`; its `ledger.json` lists 44 ledgered paths (base `53c6601a`).

## Verdict

**H confirmed.** H contains every landed scientific correction, and no unresolved invalidating finding (r6
category 3, or any finding that a result or planned edit at H is invalid) stands against it. No blocking item.
Non-blocking items for the amendment and the reviews G1 item 5 already requires are listed in section (c).

## (a) Landed scientific corrections

`53c6601a..feca0cd4` has 49 first-parent commits, all merges (0 non-merge first-parent commits). The merges that
change `papers/`, `book/` or one of the 44 ledgered paths, each confirmed by API `merge_commit_sha` on base `main`
and present on H's first-parent chain:

| PR | Merge commit | Merged (UTC) | Ledgered / corpus paths changed |
|---|---|---|---|
| #1552 | `4fb2c1ee` | 11-23 10:17 | AGENTS.md |
| #1553 | `8e9b8334` | 11-23 13:31 | AGENTS.md |
| #1554 | `9deb6956` | 11-24 07:26 | AGENTS.md |
| #1560 | `4c3ad079` | 11-25 17:45 | Main, SM, Substratum, ch01, ch07, ch09, ch18, appendix-c, FULL (+ .tex) |
| #1566 | `03fed3f5` | 11-25 19:51 | AGENTS.md |
| #1580 | `38f018c0` | 11-26 05:54 | revert of #1560 (corpus tree equals #1560's first parent) |
| #1578 | `b6c6b80b` | 11-26 06:23 | verification/lean/edge_rigidity_probe.py |
| #1582 | `eb3a69f4` | 11-26 06:55 | reapply of #1560 (corpus tree equals #1560's merge) |
| #1589 | `c31d739c` | 11-26 08:28 | SM.md (+ .tex, .pdf) |
| #1590 | `13f5c66a` | 11-26 09:08 | PDFs only (Main, Substratum, FULL) |
| #1591 | `9af64292` | 11-26 09:43 | ch09, ch19, FULL (+ .tex, .pdf) |
| #1599 | `0da68ecc` | 11-26 11:47 | AGENTS.md |
| #1600 | `942bd5ea` | 11-26 12:19 | AGENTS.md |
| #1606 | `5f92e88f` | 11-26 18:33 | Main, SM, Structure (+ .tex) |
| #1607 | `ebf190ae` | 11-26 18:54 | Computation, Methodology, Structure, Substratum, ch02, ch04, FULL (+ .tex); ch14 (not ledgered) |
| #1613 | `84e927b9` | 11-26 19:55 | PDFs only (rebuild after #1606, #1607) |
| #1610 | `14e24f26` | 11-26 20:04 | AGENTS.md |
| #1615 | `7fe011f5` | 11-26 20:32 | AGENTS.md |
| #1633 | `9be526b6` | 11-27 14:22 | AGENTS.md |

- The seven corpus-changing merges of the preparation package (#1560, #1580, #1582, #1589, #1591, #1606, #1607), #1578,
  and the nine AGENTS.md merges (#1552, #1553, #1554, #1566, #1599, #1600, #1610, #1615, #1633) are all on H's
  first-parent chain. `git diff 4c3ad079^1 38f018c0 -- papers book` and `git diff 4c3ad079 eb3a69f4 -- papers book`
  are both empty, so #1560's corrections are in H exactly as reviewed.
- No other ledgered path changed: the 20 ledgered `verification/` paths (LEDGER.json, census, 12 OIBridge modules,
  READMEs, the two probes) are unchanged on `53c6601a..H` except `edge_rigidity_probe.py` (#1578).
- H's own merge #1635 and everything after #1633 change no corpus or ledgered path: `git diff --name-only 9be526b6 H --
  papers book <44 ledgered paths>` is empty. The preparation package's measurements at `9be526b6` therefore hold at H.
- No file is deleted or renamed on `53c6601a..H` (`git diff --diff-filter=DR` empty).
- The stale-edit set at H, recomputed from P's `edits.json` (401 edits): every `old` occurs at `53c6601a`; at H the
  absent ones are exactly D184, D185, D255, D256, D366, D369, D375, D376, D385, D386, which with O-13's D402,
  D404–D409 (sites rewritten by #1589/#1591, per the package's measurement at the corpus-identical `9be526b6`) is the
  set G1 item 4 dispositions.
- The only PR closed unmerged since 2026-11-20 is #1608 (AGENTS.md draft); no correction was dropped that way.

### Approved or required corrections not yet landed

Open PRs touching `papers/` or `book/` (98 open PRs scanned): six, all draft.

| PR | Content | Owner status | Required before retirement? | Overlaps a P ledger edit |
|---|---|---|---|---|
| #1574 | SM:264/268 nondegeneracy on b_A, not b_m | correction authorized (#1169 c.7171970474: "a genuine mathematical error"); review ACCEPT WITH NITS + confirmation; merge "still requires separate approval" (c.7172126002); PDF rebuild outstanding; "Both manuscript landings remain deferred until A1 retirement" (c.7182986451), later "assess ... once amendment 3 is independently accepted" (c.7184626125 item 5) | No | No (no edit on SM:258–271) |
| #1571 | ch05:13 = FULL:1328, Euclidean observer symbol | correction authorized (c.7171683143, c.7171781199); pending PDF rebuild (c.7173759648 item 4); same deferral as #1574 | No | No (D154/D155 at ch05:15, different sentence) |
| #1540 | F6: "C2-mixing" scope, Sub:129 vs Sub:135 | prepare and review only, "no merge yet" (c.7074687817); "This PR lands after the A1 retirement" (#1540 c.7075000435) | No (ordered after) | same lines as D020, D102/D103, D116/D117; no textual overlap except D116 adjacency |
| #1492 | THM24 uniform hidden prior | prep only (c.7064226074); "stay unmerged until retirement verification finishes" (c.7078898430 item 3) | No (ordered after) | same lines as D375, D376, D383, D384, D388 |
| #1493 | THM24 fixed-interface datum | as #1492 | No (ordered after) | none |
| #1310 | #1255 drafts G-C..G-F | owner merge approval separate; listed with the four drafts that "stay unmerged until retirement verification finishes" (c.7078898430) | No (ordered after) | Str:646 (D076); also LEDGER.json |

No owner decision on #1169 or #1477 names a correction to land before retirement or before H. G1 (item 2) and O-4
(#1477 c.7239387841, item 2: "suspend all unrelated merges from designation of H until A1 retirement lands") point the
other way. Search of all #1169 (400) and #1477 (50) comments since 2026-11-20 for "land first", "before (A1)
retirement", "must be merged/landed" found only: #1494 (landed, is old H), the tool landing (superseded by G1 item 1),
the ESC-1–ESC-4 gaps (to be resolved in the plan amendment), and the OBL-29 blocker (tool, below).

## (b) Unresolved invalidating findings

Committed records on `main` at H: no file carries an r6 category-3 finding (`git grep` for `"verdict": "invalidates"`
or an `"invalidated":` key outside the tool's tests: none). No A1 reconciliation record exists on `main`; the
finding/reconciliation records under `verification/audits/manuscript/` predate the A1 retirement and concern other
audits. No finding record was deleted (no D/R on `53c6601a..H`).

Open Issues and PRs (85 open Issues updated since 2026-11-20, 98 open PRs; comments since 2026-11-20 scanned for
invalidat|refut|counterexample|withdraw|incorrect|category-3):

| Item | What it is | Invalidating finding against a result or edit at H? |
|---|---|---|
| #1598 (OBL-29) | defect of the r6 tool: a category-3 record deleted after F escapes the tool's scan | **No.** A verification-tool design/implementation defect, not a finding about any manuscript result or planned edit. G1 item 1 removes the tool as a retirement prerequisite; the direct route's cover is the "findings and history audit at landing" (G1 item 5). No finding record exists or was deleted to date. |
| #1565 | claims-checker false positive/negative mechanism | **No.** Tool defect; the reported instances (Main:720, :724) are passing paragraphs, not withdrawn-claim assertions. |
| #1574 / #1571 | owner-acknowledged errors at SM:264/268 and ch05:13 = FULL:1328, corrections reviewed, unlanded | **No** (against A1). They are pre-existing defects in H's text, not on ledger splices and not bearing on any planned edit; landing deferred by owner. Not resolved at H (see section (c)). |
| F6 / #1540 (#1477 c.7074137435) | undefined "C2-mixing"; Sub:129 vs Sub:135 | **No.** The final scientific review: "an older internal inconsistency ... that the retirement neither creates nor changes"; D116/D117 "agrees with Theorem 23". Owner: "F6 is not incorporated into the retirement". |
| F1–F5, F7 (#1477 c.7074137435) | final scientific review of T1 | **No (resolved).** F5 landed as #1494 (= old H); D026, D364, F4, F7 corrected in §31 (in P), with delta reviews and exact-head confirmation at `b1b0522d` (#1477 c.7079130907). |
| #1588 and O-1588-1..3 | SM:1394 "six structural properties"; follow-up premise questions | **No.** The correction landed (#1589, #1591). The three follow-ups are recorded as candidates, "not made worse by PR #1589" and not authorized for edits. O-1588-2 bears on SM:1394 (D403's site): it says the sentence's premise set is incomplete; it does not invalidate D403's added H-count condition. Input for the scientific delta review. |
| #1492/#1493 (THM24, #1485/#1486) | Theorem 24 prior and interface wording | **No.** Their ledger-coincident sites (D128/D129, D369) went to the final scientific review: D128–D129 ACCEPT, Str:154 (D369) REVISE minor, corrected in §31 (F4/N4). D369 is now re-cut by G1 item 4. |
| #945 | ε-realization negativity-ledger counterexample | **No.** Main at H already states the step as not established ("the Corollary's estimate is not established for the simulator's Hermitian branches ... remains open"); open proof work, not an invalidation of a planned edit. |
| #1631 / #1468 regression audit | writer's verdict "No regressions", review ACCEPT WITH NITS; dry run at `9be526b6` BLOCKED only on the 10 stale edits | **No.** No finding; the final-H re-check is still owed (G1 item 5). |
| #1539, #1141, #1142, #996, #1004, #1008 | earlier manuscript defects | **No.** WP-1 findings of 2026-11-26 (#1539 c.7200017613 etc.): already corrected on `main`. |
| #873, #1630, #1577 reviews; research records landed since old H (theorem5-premise-ledger, complex-carrier, obs-emerge, h-bd, etc.) | findings against draft research records or the tool | **No.** Findings concern their own drafts or the tool; the records state "nothing proposed for the manuscripts". |
| D402 hazard (#1477 c.7243245360) | #1589 rewrote D402's site as finiteness-independent | **No** (not against H). A plan-edit hazard, disposed by G1 item 4 (option (a)). |

## (c) Non-blocking items for the amendment and the required reviews

1. The amendment's §9 re-pin/HP record must list all 19 merges above (incl. PDF-only #1590, #1613 if the HP walk
   counts artifact paths) and state #1633 as the owner-resolved exception (#1477 c.7239412802).
2. #1574 and #1571 remain known, owner-acknowledged manuscript errors at H outside the A1 ledger; under O-4 they cannot
   land before retirement. If the owner reads G1 item 2's "all ... scientific corrections" as including approved but
   unlanded ones, H would not satisfy that reading; on the text as written ("landed"), it does.
3. O-1588-2 (SM:1394 premise set) should be read by the scientific delta review alongside D403.
4. G1 item 5's #1468 re-check at H and the findings and history audit at landing are still owed; nothing here
   discharges them.

## Method and limits

Git object reads in `<repo>` (`git log --first-parent`, `git diff`, `git show`, `git grep`) and
`gh api` reads of `amaybaum/incompleteness` (G1 comment, open PRs and their file lists, all #1169 and #1477
comments since 2026-11-20, comments of every open Issue/PR since 2026-11-20). The keyword scan is a filter; threads
were read where it hit or where they touch A1-ledgered sites. Overlap with ledger edits was tested by `old`-string
location, not by a semantic review. Scratch data: this directory (`ledgered_paths.txt`, `openprs.tsv`,
`openpr-corpus.tsv`, `openissues.tsv`, `c1169.json`, `c1477.json`, `threads/`).
