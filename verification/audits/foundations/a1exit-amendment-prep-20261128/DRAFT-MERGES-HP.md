# DRAFT — the corpus-changing merges after `53c6601a`, and PROVISIONAL HP site entries

Companion to `PREP.md` (findings F-2, F-3). Paper only. It is measured at `main` `9be526b6`, and the final H is not
chosen. The site entries in `PROVISIONAL-hp-sites-after-53c6601a.json` are drafts. They are not records: they have no
author or review and are not admitted (R6.REC.1–6).

## 1. What the HP rules require at a later H

- R6.CFG.6: the `hp_obligations` segments end at `scientific_base`, and every merge is on its first-parent chain with
  its stated first parent.
- R6.HP.1–2: the configuration pins the merges, and each is cross-checked against the PR number in its subject. Every
  first-parent commit of E..H that changes a site's region is a step. A step at a commit that is not a pinned merge
  is FAIL `provenance-foreign`.
- R6.HP.4, R6.HP.6, R6.HP.14: each changed site needs an entry of an `oi-hp-adjudication/1` record supplied with
  `--hp`. The tool recomputes the whole walk, from E, and requires every step to match exactly.
- R6.A1CFG.4 lists the six merges of E..`53c6601a`. At a later H the list must be extended (PREP O-5).

## 2. Control: the walk reproduces the frozen figures on E..`53c6601a`

`scripts/hpwalk.py` restates the R6.HP.2 walk of `tools/ledger_coverage/engine/segments.py` (`walk_region`, tool
`e9d75a32`). It runs over all 697 sites of the frozen site map (`a1exit-ledger-20261120/sitemap.json`, pin `E` =
`e837e3db…`) on the 62-commit first-parent chain E..`9be526b6`. On the old segment E..`53c6601a` it gives:

- 113 sites changed in 116 steps;
- no step at a commit outside the six merges.

This equals R6.A1CFG.4's 15 + 15 + 23 + 12 + 48 + 0 = 113 sites, plus #1474's three second steps. The control holds,
so the walk is used below for the new segment.

## 3. The seven merges

| PR | Merge | First parent | Corpus files (all ledgered) | Other paths | Sites stepped | Phase-0 hits in changed lines | A1-relevant |
|---|---|---|---|---|---|---|---|
| #1560 | `4c3ad0796b578c6258d5aae58c9502d5155d74dc` | `e2e2a623265187a28ebec604ab8bcc672742888f` | FULL, appC, ch01, ch07, ch09, ch18, Main, SM, Substratum (9) | 4 TeX; SC-42 result | 94 (FULL:2711), 302 (ch09:296), the CLPW paragraph | P6 "finite information" removed 2, added 2 | no: rewording of the Witten/CLPW passages, and "finite" qualifies a matrix algebra |
| #1580 | `38f018c0c240df8a8bfa21d8a276dc6b65d98b6a` | `02b8e20839d4700de721f8427b3fe9f3c746b71f` | the same 9 | the same | 94, 302 | the same | no: reverts #1560 byte for byte |
| #1582 | `eb3a69f402e9dcbe50f47e916b45c2b72772553b` | `b6c6b80bbd4a878452e54759cc85f16c9ffb72da` | the same 9 | the same | 94, 302 | the same | no: reapplies #1560 |
| #1589 | `c31d739c02911faaa9612824c48977b39717de05` | `83e08bd9a1b3bd343e805316668cdb2b7e3cb0c0` | SM | SM.tex, SM.pdf | none (SM:1394 is not a site of the map) | none | yes, the D402 site (DRAFT-STALE-EDITS) |
| #1591 | `9af64292b7895b6e2d3b416cd7e61f358d0e92ea` | `13f5c66aa3a9f995676d99ede847490c829e14f2` | FULL, ch09, ch19 | FULL.tex, FULL.pdf; SC-42 result | 87, 89, 130, 131 (FULL); 295, 297 (ch09); 338, 339 (ch19) | P1 "A1": 6 removed, 4 added; the other hits carried | yes: removes one A1 pointer (ch19:212 and its FULL mirror) and the six-properties counts; D184/D185, D255/D256, D404–D409 |
| #1606 | `5f92e88ff6f7bdad39c9edf7ee2a0e90c0b991ad` | `a8d4ab969e274dc6ba25cbc6021da909d5aec814` | Main, SM, Structure | 3 TeX | 457 (Main:356), 527 (SM:14), 647 (Structure:1249) | P4, P8 carried | no: wording of the n³-bound import |
| #1607 | `ebf190ae1b11d9939501dffda2bba6a254b16cd8` | `5f92e88ff6f7bdad39c9edf7ee2a0e90c0b991ad` | FULL, ch02, ch04, Computation, Methodology, Structure, Substratum (ledgered); ch14 (corpus, not ledgered) | 5 TeX | 591 (Structure:206), 653 (Substratum:60) | P1 "A1" carried | yes: removes "finite" before "decoupled enlargement" (Theorem 24(iii)); D366, D369, D375/D376, D385/D386 |

Notes.
- "Phase-0 hits" uses the eight core and ten paraphrase patterns of `a1-scope-phase0-20261120/sites.json` at
  `53c6601a`, on the changed lines only. No merge adds a Phase-0 hit on a line that did not carry the same pattern
  before, so the scan finds no new unheld hit. The five `ledger-ext` patterns are not scanned here (PENDING; R6.HIT,
  OBL-15).
- #1560, #1580, #1582 and #1591 change `sc42-integration-result.json`. The figures in §11 item 13 (1,961 to 1,971 checks;
  26 added, 16 removed) were measured at `97070c98` and are re-measured at H.
- #1591 regenerates `FULL.pdf`. §31.8's requirement that T1″'s `FULL.pdf` be verified still stands.
- Ledgered paths outside the corpus also changed on `53c6601a..9be526b6`, outside the HP walk, which covers corpus
  sites only. `AGENTS.md` changed in #1552, #1553, #1554, #1566, #1599, #1600, #1610, #1615 and #1633; #1633
  (`9be526b6`) was merged at 2026-11-27T14:22:00Z, after DP-1's suspension of merges affecting ledgered paths
  (2026-11-27T09:01:16Z, #1169 c.7214186738). `verification/lean/edge_rigidity_probe.py` changed in #1578 (`b6c6b80b`).
  Every affected `old` still occurs once. The §9 re-pin record lists them (PREP F-7), and DR-3's witness `AGENTS.md`
  is taken at the final H.
- All 62 first-parent commits on E..`9be526b6` were walked. Every step on the new segment lies on one of the seven
  merges above.

## 4. The HP obligation at a later H (PROVISIONAL)

`hp_obligations[0]`: segment `[E, H]`, the six merges of R6.A1CFG.4 and, for H at or after `9be526b6`, these entries:

| pr | commit | first_parent | Sites first changed (reference figure) |
|---|---|---|---|
| 1560 | `4c3ad0796b578c6258d5aae58c9502d5155d74dc` | `e2e2a623265187a28ebec604ab8bcc672742888f` | 2 |
| 1580 | `38f018c0c240df8a8bfa21d8a276dc6b65d98b6a` | `02b8e20839d4700de721f8427b3fe9f3c746b71f` | 0 (2 further steps) |
| 1582 | `eb3a69f402e9dcbe50f47e916b45c2b72772553b` | `b6c6b80bbd4a878452e54759cc85f16c9ffb72da` | 0 (2 further steps) |
| 1589 | `c31d739c02911faaa9612824c48977b39717de05` | `83e08bd9a1b3bd343e805316668cdb2b7e3cb0c0` | 0; no step. Pinning it is not needed by R6.HP.2; it is listed for the owner/reviewer to keep or omit |
| 1591 | `9af64292b7895b6e2d3b416cd7e61f358d0e92ea` | `13f5c66aa3a9f995676d99ede847490c829e14f2` | 6 (2 further steps, at sites 130 and 338, first changed by #1470) |
| 1606 | `5f92e88ff6f7bdad39c9edf7ee2a0e90c0b991ad` | `a8d4ab969e274dc6ba25cbc6021da909d5aec814` | 3 |
| 1607 | `ebf190ae1b11d9939501dffda2bba6a254b16cd8` | `5f92e88ff6f7bdad39c9edf7ee2a0e90c0b991ad` | 2 |

The new segment steps 15 sites in 19 steps. 13 of the sites are newly changed; sites 130 (FULL:5268) and 338 (ch19:198) were first changed by #1470 on the old segment. The walk therefore changes 113 + 13 = 126 distinct sites on E..`9be526b6`. No two of these sites share a post-region at a step (R6.HP.3: none). Any
corpus-changing merge between `9be526b6` and H adds its own entry (DP-1's freeze should leave none).

## 5. The PROVISIONAL site entries

`PROVISIONAL-hp-sites-after-53c6601a.json` has one entry per site, carrying:

- the whole walk from E: `commit`, `parent`, `position` (1-based on E..H), `pre_sha256` and `post_sha256`, hashed as the
  tool hashes a block (`sha256` of the lines joined by LF);
- the frozen `row`, `code` and `owner` (R6.HP.4: they must equal the frozen values);
- `own_lines`: the final region's non-blank lines by `sha256`, since no region is shared;
- a PROVISIONAL `semantic_classification`, written by this preparation task as the author. It needs a non-author
  review (R6.HP.5);
- `splice_attribution`, `hit_classifications` and `context` as PENDING. They need the ledger re-based at H, the profile
  hits at H and the sec. 6 context marks (R6.HP.4, R6.HP.12, R6.HP.13).

`site_id` is PENDING. It is the site map's identifier, as the tool's sitemap adapter reports it.

The 111 sites changed only on the old segment need their own entries (OBL-15). They are not drafted here. Sites 130 and 338 are drafted here with their whole walk, including the #1470 step. The draft file carries the schema id `oi-hp-adjudication/1-draft`, so that no copy of it can be read as an admissible record. The record that lands uses `oi-hp-adjudication/1`.

## 6. Recipe

From a directory holding the plan worktree as `wt/` and the r5 copy of `new-edit-records-D402-D412.json` as `r5/`:

```
python3 -I scripts/hpwalk.py 9be526b6458c53bb7801d094227ec27503121269 out/hpwalk.json
python3 -I scripts/merges.py 9be526b6458c53bb7801d094227ec27503121269 <dir> out/merges.json
python3 -I scripts/gen_hp_draft.py out/hpwalk.json out/merges.json scripts/PROVISIONAL-semantic-drafts.json out/PROVISIONAL-hp-sites-after-53c6601a.json
```

All three only read git objects. `hpwalk.py` prints the control of §2.
