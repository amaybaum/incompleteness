# Independent review: A1 retirement preparation package

- Subject: branch `research/a1exit-amendment-prep-20261128` at `2ef98d33f6bc8cbe0a14077d70ed0c7ea0edc296`,
  directory `verification/audits/foundations/a1exit-amendment-prep-20261128/`.
- Reviewer: independent, non-author. Read-only. No push, PR, comment, CI or GitHub write. The branch was not modified.
- References: frozen plan P `4c79be64`; tool and design r6 at `e9d75a32`; main `9be526b6`; owner records #1169
  c.7093128173, c.7132479512 (O-13), c.7214186738 (DP-1); #1577 c.7238783221; #1477 c.7238789381 and c.7239152484;
  AGENTS.md §A.50 as it stands at main.

**Verdict: ACCEPT-WITH-NITS.** Nothing is BLOCKING for a paper-only package that adopts nothing. Two findings (M1, M2)
are substantive. They should be corrected before the decision package goes to the owner.

## Reproduced (all from git objects; OI_REPO = the local clone)

| Check | Result |
|---|---|
| `hpwalk.py 9be526b6`, old-segment control on E..53c6601a | 113 sites, 116 steps, foreign `[]`. Equals R6.A1CFG.4 (15+15+23+12+48+0 = 113, plus #1474's 3 second steps) |
| new segment 53c6601a..9be526b6 | 15 sites stepped, 19 steps (#1591 8, #1606 3, #1560 2, #1580 2, #1582 2, #1607 2). Overall: 697 sites, 126 changed, 571 carried, none ambiguous |
| `merges.py`, then `gen_hp_draft.py` | byte-identical to the committed `DRAFT-merges-after-53c6601a.json` and `PROVISIONAL-hp-sites-after-53c6601a.json` |
| hpwalk vs the tool's `segments.walk_region` | same algorithm, line for line (anchors, trim, hashing) |
| `stale.py` over the 17 ids | each removing merge as stated: #1591 for D184/185/255/256/404–409, #1607 for D366/369/375/376/385/386, #1589 for D402 |
| completeness, all 401 P and 11 O-13 edits | `old` occurs exactly once at main for every edit except the 17 listed; all 412 occur once at `53c6601a`. No edit is missing from the inventory |
| r5 per-edit hashes | equal the O-13 adoption table (D402–D412 old and new sha256) |
| quoted main texts | each occurs once in the chapter and once in FULL; D184's `new` occurs at main (ch19 1, FULL 1). Re-cut anchors occur once: D366 `ec1627a9`, D369 `3a8beb1e`, D375 `4f5253db` (ch02 1, FULL 1), D385 `85395ff6` (ch04 1, FULL 1), D402 `8d53771e` |
| item-7 literals | 14 corpus lines at `53c6601a`, 5 at main. The 5 lie in `old` of D220, D221, D226, D241 and D242, and none of their `new` texts carries a literal |
| engine citations (F-1) | workflow arms l.127–136; `pipeline.py` `_hit_scope` l.612–623 (tree ∈ {None, commit}, segment ∈ {None} ∪ chain); `cli.py` l.1487–1488 `chain_segments=[]` in `terms`; l.1629–1633 `--delegation` path must equal `cfg['delegation']['path']`; `deleg_preserve_check.py` l.85–87 and l.134 checker pin. `delegation-draft.json` pins `101ecdf4…`, which is the sha256 of P's `preserve_check.py`; `stale_ids` hold the 7 STALE ids. gr58 v3 has `tree` `14ac71b4…` (T1′) and `segment` `H..X`. All as stated |
| I2-1 | `record_directory_controls.py` `EXPECTED_ARM` (l.672–675) compares only the `item2-coverage` arm. The proposal leaves that arm unchanged, so I2-1 stays intact |
| committed text | no local paths, model ids, e-mails, CR, control or invisible characters in any file at head. The diff from `4c79be64` adds files under the package directory only. `D_rec` is untouched |

## Findings

**M1. O-6 and F-2 omit an owner protection that the dispositions override.** Owner decision c.7093128173 states:
"No change to the ledger base H `53c6601a…`, the 399 ledgered splices or any scientific conclusion is authorized."
O-13 (c.7132479512) restates it: "Preserve: … All original 399 splices, byte for byte" and "The ledger base H and the 399
ledgered splices remain unchanged and protected". It supersedes only "or any scientific conclusion", and only for
D402–D412.

DP-1 ("Choose H only after the tool lands") supersedes the H clause by implication. No record I found supersedes the
399-splice clause. O-6 (i)–(iii) would withdraw 4 P edits (D184, D185, D255, D256) and re-cut 6 (D366, D369, D375,
D376, D385, D386; four of them with changed `new` bytes). The re-base also re-pins every splice. Yet O-6 names only the
O-13 binding and PREREG §9 step 3. §9 step 3 itself provides for redrafting and says nothing of withdrawal.

Fix: O-6, F-2 and DRAFT §32.2 should state that these dispositions, and the re-base itself, need the owner to
supersede the 399-splice clause of c.7093128173 as restated in O-13 item 2. The owner then decides knowingly.

**M2. Ledgered paths outside the corpus drifted on 53c6601a..main, and the package does not record it.** F-2, F-3
and DRAFT-MERGES-HP count only corpus-changing merges. The ledger also covers non-corpus paths:

- `AGENTS.md` (edit D296; ledgered per R6.A1CFG.5; DR-3's control witness is `AGENTS.md` at H) changed in 9
  first-parent merges on that range. The last is #1633 (`9be526b6`, 2026-11-27T14:22Z), which lands after DP-1's freeze
  on "papers/, book/ or ledgered paths" took effect (09:01:16Z). Whether #1633 had an owner exception is for the owner
  to confirm. The package should record the fact.
- `verification/lean/edge_rigidity_probe.py` changed in #1578.

All affected `old` strings still occur once, so nothing becomes stale. But:

- the §9 re-pin record (R-1) should list these drifts;
- R-7 should note that DR-3's witness input changes with H;
- PREP §1 step 4 and F-5 should not imply that only corpus merges matter on E..H.

**N1. The new-segment site count double-counts two sites.** Of the 15 sites stepped after `53c6601a`, two (index 130,
FULL:5268, and 338, ch19:198) were already changed by #1470 on the old segment. So 13 sites are new and distinct
(113 + 13 = 126). DRAFT-MERGES-HP §4 ("adds 15 sites", "Sites first changed" 8 for #1591) should read 6 first changed
plus 2 further steps for #1591. DECISIONS O-13 ("113 … as well as the 15 new ones") should read 126 distinct sites.
The PROVISIONAL entries for 130 and 338 correctly carry the whole walk, including the #1470 step.

**N2. F-1 (DRAFT-F1 §2) understates what v3 still needs.** `item2-coverage` keeps passing
`--classify "$F:$A/records/gr58-hit-classification-v3.json"`. `cli.py` `RecordSet.admit` (l.179–213) turns any
`--classify` record that the configuration does not reference, or that fails `lint_chain` (v3 supersedes v2), into
RECORD `record-invalid`, before scoping. So v3 must stay referenced in `records`, with its chain and a non-author
review (PREP C-14 and R-11 already list this), even though its entry is out of scope at X. DRAFT-F1's "v3 stays in
`A` as historical" should say so, or a later editor may drop it.

Separately: the workflow blob `e562baeb…` is pinned in `rep/control-instance.json` l.911. Name it among the bytes
that the arm edits must update.

**N3. PREP F-1 disagrees with DRAFT-F1 and O-8.** PREP route (a) proposes `$F:$D/` copies of the scope and gr58
records "for symmetry". DRAFT-F1 and O-8 instead move the GR-58 entry into `hit-classifications.json` and leave `item11`
unchanged unless the scope differs at H. PREP F-1 and O-8 should be aligned. PREP §2.4 also still shows the `$A` paths;
it is labelled as the `e9d75a32` workflow, so this is acceptable once cross-referenced.

**N4. The item-7 rule can be preregistered without changing the frozen expectation, with two refinements.**

- Cases 2 and 3 classify a finding as admissible only if it is a ledger false positive or "a W1 line recorded at
  T1′". A legitimate property-count line at the final X that was not recorded at T1′ would fall to case 3 (a
  "retirement defect"). That would force an edit to correct text. Test against the W1 rules re-derived at H (R-6)
  instead.
- If the `item7` run on the predicted X goes through a dispatch of the pinned workflow, it is a gated launch (G-C/DP-3,
  §A.50 item 2). Only the local `T_land` run is free. The rule should say so.

The scope sentence is required by R6.PLAN.18 and OBL-4 and does not alter the frozen item text.

**N5. Stale self-description in PREP.md.**

- "Local only: no push, PR, comment, CI or dispatch" is no longer true: the branch is published and c.7239152484 is
  posted.
- "SHA256SUMS beside this file" names a file that does not exist.
- PREP.md's heading carries no DRAFT label. All other .md files and the JSON drafts are labelled DRAFT or PROVISIONAL.

**N6. A local checkout path survives in branch history.** Commit `6e607f30` adds `REPO = '<repo>'`
in three scripts; `b57b44d8` removes it. The path is generic, not personal, and it cannot be rewritten (§A.43 item 3).
Recorded for completeness. The commit trailers carry the mandated attribution lines; no committed file carries a model
id or an e-mail.

**N7. The PROVISIONAL HP file uses the real schema id.** It carries `"schema": "oi-hp-adjudication/1"`. It is not
admissible (it lies outside the admitted record-directory tuple, has `_PROVISIONAL`, and has no author or review).
Renaming the schema (e.g. a `-draft` suffix) would remove any risk of reuse by copy.

## Item-by-item answers

1. **PREP.md.**
   - Every C-, R- and P-row traces to a cited requirement that exists at `e9d75a32` (spot-checked: R6.PLACE.5/6/8,
     R6.PLAN.5/8/12/18, R6.A1CFG.1–6, R6.STAT.8, A11 R6.EVID.8 and §3). I found no invented requirement.
   - Missing: the M1 supersession and the M2 drift record.
   - The gate sequence is complete against §A.50: items 1 (steps 2, 7, 15, 16), 2 and 5 (5, 10–12, 14) and 6 (14). Items
     3 and 4 do not arise. Steps 5, 7 and 15 are correctly flagged as gates not named in DP-2 or DP-3/4.
2. **DRAFT-STALE-EDITS.**
   - All 17 "old gone" claims hold, with the merges named.
   - The classifications are reasonable and marked PROVISIONAL. "met" for D184/185 is confirmed by bytes. "obsolete"
     for D255/256 and D404–409 is a semantic judgement left to review. The D375/385 re-cuts correctly keep #1607's
     removal of "finite".
   - The overlaps (ch19:212, ch09, SM:1394) and the chapter/FULL pairs are correct.
   - Subject to M1.
3. **DRAFT-MERGES-HP.**
   - Controls reproduced exactly (113/116; 15/19).
   - The HP drafts are labelled PROVISIONAL, carry the whole walk and the frozen row, code and owner, and leave
     splice, hit and context PENDING. Each needs a non-author review (R6.HP.5).
   - Subject to N1 and N7.
4. **DRAFT-F1.**
   - The delegation verdict is correct: R6.PLACE.6 and R6.PLAN.5 name `F:delegation.json`, and `cli.py`, the checker
     pin and OBL-8 make the `A` copy unpassable at the final H.
   - The gr58 verdict is correct: scoping (`pipeline.py` and `cli.py`) excludes its T1′ entry at any new X.
   - The scope verdict is correct: R6.PLACE.5 and R6.A1CFG.2, conditional on H.
   - The proposed edits leave the `item2-coverage` arm, and so I2-1, intact.
   - Subject to N2 and N3.
5. **DRAFT-ITEM7-RULE and DECISIONS-DRAFT.**
   - The rule can be preregistered without changing the frozen expectation (subject to N4).
   - The decisions are stated with their options and consequences.
   - The split into Now / H / T is sound: O-8 is due before DP-2, O-9 needs T, and O-12 and O-13 need H.
   - Subject to M1 (O-6) and N1 (O-13).
6. **Committed-text rules.** Clean at head; labels as in N5; history note N6.
