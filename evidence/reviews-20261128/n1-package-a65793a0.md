# N1 decision package: how item 2 (i) of the amended A1 plan is decided

This package was prepared by an independent non-author reviewer. It is read-only toward the repository. Every run
below was made in a disposable clone I built by hand (`git init`, alternates, a copy of the shallow file); the clone is
deleted after the runs.

The evaluator `n1eval.py` is a scratch prototype. It exists only to run the controls below. It is not a repository
file, and nothing here implements or adopts the rule.

**Bound to:**
- the candidate `a65793a063d33f2575870bdb3d341d1199a99475`;
- H = `feca0cd4368d8845ea9570f77844df19098b81d8`;
- P = `4c79be642ca631573f06b444903be75ec4f5e2b6`;
- the site-map classification `97bd77ee` (N1), and Q4 (`bb31f852`, 432 records).

## 0. Three things kept apart

1. **Historical result.** At `a65793a0`, `edits_check.py --static` against the map rebuilt at H exits 1 with 51
   findings, and against the frozen map it exits 1 with 2. That FAIL is recorded and stays recorded. Nothing in this
   package converts it into a PASS, re-reads it, or makes it the input of any acceptance.
2. **Proposed amendment.** The replacement text in §1 is proposed. This package and its controls review it
   independently. It is not adopted.
3. **Final-candidate verification.** This begins only after the owner explicitly adopts an item 2 (i) criterion, and
   with these pinned in §32.10 before any run: the plan commit F, its `edits.json` and `ledger.json`, and the
   evaluator's bytes. The candidate run is then decided by that criterion's exit status alone.

## 1. The criterion: existing text, and the proposed replacement

### 1.1 Existing text at `a65793a0` (`S32-PROPOSED.md`)

§32.3, item 2 (i):

> 1. `ledger_check.py build` is run in a disposable clone at H, and `edits_check.py --static` is run in that clone
>    against the rebuilt site map: every ptr site of the rebuilt map has an edit, and every edit maps to a site of
>    that map or to §6.2–§6.6;

§32.6, "Checks that must pass at H":

> Each is decided by rule 3, and its required verdict is PASS:
>
> - `edits_check.py`: `--self-test`; `--static`, with no finding in any scan and the site map of §32.3 (i); […]

### 1.2 Proposed replacement (final wording as it would enter §32)

In §32.3, item 2 (i) reads:

> 1. `ledger_check.py build` is run in a disposable clone at H. It writes the rebuilt site map M, whose line numbers
>    are those of H while its `pin` field and the line keys of `rows.json`'s `site_overrides` remain those of the ledger
>    pin `e837e3db`. Item 2 (i) is decided by `item2i_check.py`, pinned in §32.10, run in that clone under §32.6 rules
>    1–5. It reads M, the frozen site map `verification/audits/foundations/a1exit-ledger-20261120/sitemap.json` at F,
>    `rows.json`, F's `edits.json`, the withdrawal records of G1 item 4 and the texts at the pin and at H. It writes a
>    structured result, one entry per site or finding with its clause and the evidence for its disposition, and its
>    exit status decides (§32.6 rule 3). It exits 0 exactly when every clause below holds. Each clause is evaluated per
>    site or per finding; no clause refers to a number of sites, findings or dispositions.
>    - **(a) Other scans.** Every scan of `edits_check.py --static` other than the sitemap cross-check reports no
>      finding.
>    - **(b) Re-key.** Every ptr site of M is re-keyed to the pin's numbering by `edits_check.line_map(text at the pin,
>      text at H)`. A ptr site whose H line has no pin counterpart keeps a key that equals no pin line. Re-keying never
>      removes a ptr site: a pin line is ptr if any re-keyed ptr site of M, or any frozen ptr code restored under (c),
>      falls on it.
>    - **(c) Override anchor mismatches.** For each site of M that `ledger_check` marks "override anchor mismatch at K"
>      (K a pin line p):
>      1. if exactly one line of H carries the override's anchor and maps back to p, the frozen map's site at p keeps
>         its frozen code; otherwise the site fails item 2 if its frozen code is ptr, and is listed for (f) if it is not;
>      2. if the site that received the mismatch is a P0 site of the frozen map, it keeps its frozen code at its frozen
>         pin line provided its H line maps back to that line; otherwise it fails item 2 if that code is ptr, and is
>         listed for (f) if it is not.
>    - **(d) Cross-check.** `edits_check.sitemap_check` runs on the map of (b) and (c), with each edit's `old` located
>      at H and its line mapped back to the pin. Each finding it reports fails item 2, with one exception. A finding
>      "ptr site … has no edit" is admitted when all three hold:
>      - the site's pin line has exactly one H counterpart;
>      - that H line contains the `new` text of a record withdrawn under G1 item 4;
>      - that H line matches neither `edits_check.PTR` nor `edits_check.REPO_PAT`.
>    - **(e) Unclassified new sites.** A site of M that `ledger_check` marks "unclassified new site" fails item 2 if
>      its line at H matches `edits_check.PTR` or `\bA1\b` and lies in no edit's `old` at H. Otherwise it is listed
>      for (f).
>    - **(f) Independent verification.** A non-author reviewer:
>      - re-derives each disposition the result admits under (c) and (d) from the git objects;
>      - classifies each site listed under (c) and (e) as finite-scoped, interrogative, open or scoped by reference (the
>        method of #1169 comment 7092885251 (a)).
>
>      Item 2 (i) passes only when the exit status is 0, and the reviewer confirms every admitted disposition and
>      classifies every listed site so. A disposition the reviewer does not confirm, or a site it does not so classify,
>      fails item 2.

In §32.6, "Checks that must pass at H", the `edits_check.py` entry reads:

> `edits_check.py`: `--self-test`; `--static`, decided by `item2i_check.py` as §32.3 (i) states, with every other
> scan's finding failing it; […]

In §32.10, `item2i_check.py` is added with its sha256.

**The FAIL stays.** The FAIL recorded at `a65793a0` under the earlier wording is a result and is kept (§0). The amended
criterion applies only to runs on a plan commit F that carries it.

## 2. Technical justification

Two causes, established in §4 finding by finding, make `edits_check --static` against the rebuilt map
unpassable by construction at any base other than the pin:

- **Numbering.** `ledger_check build` numbers lines at H but keeps `pin = e837e3db`, and `sitemap_check` maps each
  edit back to the pin (`line_map`) before comparing.
- **Overrides.** `rows.json`'s overrides are keyed by pin lines. At H the override for one line is applied to whatever
  site now sits on that number. `assign()` then refuses it ("override anchor mismatch", code None), so a frozen ptr
  site can lose its code, or a P0 site can receive another site's override.

Neither cause is a coverage defect. Neither can be removed by a data entry, and changing `ledger_check` or
`rows.json` would edit frozen records outside Q1/Q1b.

The replacement removes exactly these two artifacts and nothing else:

- **Re-keying** puts both sides of the comparison in one numbering. It is the same `line_map` that `sitemap_check`
  already applies to the edits.
- **Restoring a code** is allowed only when the override's own anchor, or the P0 site's own line, is shown to sit on
  the line that maps back to the frozen pin line. Its code is then the frozen map's, which item 2 already accepts.

Everything else that the rebuilt map shows at H must still pass the unchanged `sitemap_check`, or fall into one of two
narrowly bounded kinds. (d) admits only a withdrawn record's site whose new text is in place and which carries no
pointer. (c) and (e) pass sites to an independent classification, never to acceptance by default.

**Correcting a criterion, not weakening a safeguard.** The old wording is an inappropriate acceptance criterion: it
compares two numberings. It does not detect more defects than the replacement. The H-numbered comparison masks real
findings: FULL:5284/5282 (D185's site) and D205's dropped site do not appear among the 51, because a pin-numbered line
of another record coincides with an H-numbered ptr site. The re-keyed comparison exposes both, then disposes of them
under (c2) and (d) with evidence.

The replacement is nonetheless a substantive change to the acceptance criteria. It needs owner adoption (§7), and it
cannot be made as an author correction after the outcome is known.

## 3. Genuine violations remain detectable

The negative controls (§5) show each kind of defect still failing:
- a new pointer site;
- a pointer re-introduced at a withdrawn site;
- an edit `old` lost, or made non-unique, at a dropped-override site;
- an override anchor lost at a ptr site;
- a mis-declared site;
- a pointer added to an existing P0 site line.

The paired positives show that pure renumbering is absorbed per site, with no count:
- the unmodified H;
- H with three lines inserted at the top of Main;
- the 432-record Q4 edit set.

The evaluator contains no expected count. Its result lists every disposition with its evidence for (f).

**Limit.** Item 2 (i) checks site coverage. A pointer added inside a line that already carries a covering edit is
outside item 2 (i), and is caught by `edits_check --commit X --simulate` (residual pointer scan) and by item 2 (iii).
These checks are unchanged. Control (f) shows the case of a pointer added to an existing P0 site line: both
`n1eval.py` and `--simulate` fail it.

## 4. Per-finding accounting of the 53 static findings

**Breakdown: confirmed, with two clarifications.** The 53 findings split as follows:

- **Rebuilt map, 51 = 48 numbering + 2 dropped overrides + 1 withdrawal.**
  - The 2 dropped overrides are D007 and D209. The findings name their pin lines, Main:586 and FULL:6265; their H
    lines are Main:590 and FULL:6267.
  - The 1 withdrawal is ch19:212.
- **Frozen map, 2 = 2 withdrawals:** ch19:212 and FULL:5282.

**Clarification 1.** The underlying defects number more than the 51 show:
- **3 dropped ptr sites:** D007, D205 and D209. D205's site, pin FULL:6263, is P0 FULL:6262, relocated to H:6265,
  where the override keyed FULL:6265 lands on it.
- **2 withdrawal sites:** ch19:212 and FULL:5282/H:5284.

D205 and FULL:5282 are masked in the H-numbered run. The re-keyed run of §1.2 (b) shows all five, and disposes of them
by (c1), (c2) and (d).

**Clarification 2.** The 48 numbering findings each disappear under the re-key individually:
- a "not a ptr site" finding at pin line p has a rebuilt ptr site at an H line that maps back to p;
- a "has no edit" finding at H line h maps back to a pin line that carries the named edit.

**Method.** Every row below was computed mechanically in the clone from `sitemap-rebuilt` (sha256 `9eccbcf8…`,
reproduced), `line_map` and the edit list. No row was taken from the writer's file. 0 rows are unexplained.

| # | map | finding (as the checker prints it) | cause | disposition under §1.2 |
|---|---|---|---|---|
| 1 | rebuilt | `D007: declared site papers/Main.md:586 is not a ptr site of the map` | dropped override: pin site papers/Main.md:586 lost code ptr by override anchor mismatch | (c1) anchor relocated, frozen ptr restored: no finding |
| 2 | rebuilt | `D008: declared site papers/Main.md:594 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [598], which maps back to pin line 594 | (b) re-key: no finding |
| 3 | rebuilt | `D009: declared site papers/Main.md:646 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [650], which maps back to pin line 646 | (b) re-key: no finding |
| 4 | rebuilt | `D010: declared site papers/Main.md:708 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [712], which maps back to pin line 708 | (b) re-key: no finding |
| 5 | rebuilt | `D011: declared site papers/Main.md:708 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [712], which maps back to pin line 708 | (b) re-key: no finding |
| 6 | rebuilt | `D012: declared site papers/Main.md:726 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [730], which maps back to pin line 726 | (b) re-key: no finding |
| 7 | rebuilt | `D174: declared site book/ch09-universality.md:182 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [184], which maps back to pin line 182 | (b) re-key: no finding |
| 8 | rebuilt | `D175: mirror line book/The-Incompleteness-of-Observation-FULL.md:2597 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [2599], which maps back to pin line 2597 | (b) re-key: no finding |
| 9 | rebuilt | `D176: declared site book/ch09-universality.md:188 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [190], which maps back to pin line 188 | (b) re-key: no finding |
| 10 | rebuilt | `D177: mirror line book/The-Incompleteness-of-Observation-FULL.md:2603 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [2605], which maps back to pin line 2603 | (b) re-key: no finding |
| 11 | rebuilt | `D178: declared site book/ch09-universality.md:192 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [194], which maps back to pin line 192 | (b) re-key: no finding |
| 12 | rebuilt | `D179: mirror line book/The-Incompleteness-of-Observation-FULL.md:2607 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [2609], which maps back to pin line 2607 | (b) re-key: no finding |
| 13 | rebuilt | `D180: declared site book/ch09-universality.md:192 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [194], which maps back to pin line 192 | (b) re-key: no finding |
| 14 | rebuilt | `D183: mirror line book/The-Incompleteness-of-Observation-FULL.md:5196 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [5198], which maps back to pin line 5196 | (b) re-key: no finding |
| 15 | rebuilt | `D191: mirror line book/The-Incompleteness-of-Observation-FULL.md:5430 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [5432], which maps back to pin line 5430 | (b) re-key: no finding |
| 16 | rebuilt | `D193: mirror line book/The-Incompleteness-of-Observation-FULL.md:6171 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [6173], which maps back to pin line 6171 | (b) re-key: no finding |
| 17 | rebuilt | `D195: mirror line book/The-Incompleteness-of-Observation-FULL.md:6251 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [6253], which maps back to pin line 6251 | (b) re-key: no finding |
| 18 | rebuilt | `D199: mirror line book/The-Incompleteness-of-Observation-FULL.md:6257 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [6259], which maps back to pin line 6257 | (b) re-key: no finding |
| 19 | rebuilt | `D209: mirror line book/The-Incompleteness-of-Observation-FULL.md:6265 is not a ptr site of the map` | dropped override: pin site book/The-Incompleteness-of-Observation-FULL.md:6265 lost code ptr by override anchor mismatch | (c1) anchor relocated, frozen ptr restored: no finding |
| 20 | rebuilt | `D211: mirror line book/The-Incompleteness-of-Observation-FULL.md:6267 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [6269], which maps back to pin line 6267 | (b) re-key: no finding |
| 21 | rebuilt | `D219: mirror line book/The-Incompleteness-of-Observation-FULL.md:6291 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [6293], which maps back to pin line 6291 | (b) re-key: no finding |
| 22 | rebuilt | `D223: mirror line book/The-Incompleteness-of-Observation-FULL.md:6628 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [6630], which maps back to pin line 6628 | (b) re-key: no finding |
| 23 | rebuilt | `D224: declared site papers/Main.md:732 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [736], which maps back to pin line 732 | (b) re-key: no finding |
| 24 | rebuilt | `D225: declared site papers/Main.md:732 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [736], which maps back to pin line 732 | (b) re-key: no finding |
| 25 | rebuilt | `D226: declared site papers/Main.md:732 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [736], which maps back to pin line 732 | (b) re-key: no finding |
| 26 | rebuilt | `D227: declared site papers/Main.md:732 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [736], which maps back to pin line 732 | (b) re-key: no finding |
| 27 | rebuilt | `D228: declared site papers/Main.md:732 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [736], which maps back to pin line 732 | (b) re-key: no finding |
| 28 | rebuilt | `D253: declared site papers/Main.md:732 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [736], which maps back to pin line 732 | (b) re-key: no finding |
| 29 | rebuilt | `D236: mirror line book/The-Incompleteness-of-Observation-FULL.md:6502 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [6504], which maps back to pin line 6502 | (b) re-key: no finding |
| 30 | rebuilt | `D359: declared site book/ch09-universality.md:192 is not a ptr site of the map` | numbering: the rebuilt map has the ptr site at H line [194], which maps back to pin line 192 | (b) re-key: no finding |
| 31 | rebuilt | `ptr site book/The-Incompleteness-of-Observation-FULL.md:2599 has no edit` | numbering: H line 2599 maps back to pin line 2597, which carries D175 | (b) re-key: no finding |
| 32 | rebuilt | `ptr site book/The-Incompleteness-of-Observation-FULL.md:2605 has no edit` | numbering: H line 2605 maps back to pin line 2603, which carries D177 | (b) re-key: no finding |
| 33 | rebuilt | `ptr site book/The-Incompleteness-of-Observation-FULL.md:2609 has no edit` | numbering: H line 2609 maps back to pin line 2607, which carries D179,D181,D360 | (b) re-key: no finding |
| 34 | rebuilt | `ptr site book/The-Incompleteness-of-Observation-FULL.md:5198 has no edit` | numbering: H line 5198 maps back to pin line 5196, which carries D183 | (b) re-key: no finding |
| 35 | rebuilt | `ptr site book/The-Incompleteness-of-Observation-FULL.md:5288 has no edit` | numbering: H line 5288 maps back to pin line 5286, which carries D189 | (b) re-key: no finding |
| 36 | rebuilt | `ptr site book/The-Incompleteness-of-Observation-FULL.md:5432 has no edit` | numbering: H line 5432 maps back to pin line 5430, which carries D191 | (b) re-key: no finding |
| 37 | rebuilt | `ptr site book/The-Incompleteness-of-Observation-FULL.md:6173 has no edit` | numbering: H line 6173 maps back to pin line 6171, which carries D193 | (b) re-key: no finding |
| 38 | rebuilt | `ptr site book/The-Incompleteness-of-Observation-FULL.md:6255 has no edit` | numbering: H line 6255 maps back to pin line 6253, which carries D197 | (b) re-key: no finding |
| 39 | rebuilt | `ptr site book/The-Incompleteness-of-Observation-FULL.md:6273 has no edit` | numbering: H line 6273 maps back to pin line 6271, which carries D217 | (b) re-key: no finding |
| 40 | rebuilt | `ptr site book/The-Incompleteness-of-Observation-FULL.md:6293 has no edit` | numbering: H line 6293 maps back to pin line 6291, which carries D219 | (b) re-key: no finding |
| 41 | rebuilt | `ptr site book/The-Incompleteness-of-Observation-FULL.md:6506 has no edit` | numbering: H line 6506 maps back to pin line 6504, which carries D221 | (b) re-key: no finding |
| 42 | rebuilt | `ptr site book/The-Incompleteness-of-Observation-FULL.md:6630 has no edit` | numbering: H line 6630 maps back to pin line 6628, which carries D223 | (b) re-key: no finding |
| 43 | rebuilt | `ptr site book/ch09-universality.md:184 has no edit` | numbering: H line 184 maps back to pin line 182, which carries D174 | (b) re-key: no finding |
| 44 | rebuilt | `ptr site book/ch09-universality.md:190 has no edit` | numbering: H line 190 maps back to pin line 188, which carries D176 | (b) re-key: no finding |
| 45 | rebuilt | `ptr site book/ch09-universality.md:194 has no edit` | numbering: H line 194 maps back to pin line 192, which carries D178,D180,D359 | (b) re-key: no finding |
| 46 | rebuilt | `ptr site book/ch19-open-problems.md:212 has no edit` | withdrawal: D184 withdrawn (G1 item 4); the site still carries code ptr | (d) admitted: H:212 carries D184 new text, no pointer |
| 47 | rebuilt | `ptr site papers/Main.md:598 has no edit` | numbering: H line 598 maps back to pin line 594, which carries D008 | (b) re-key: no finding |
| 48 | rebuilt | `ptr site papers/Main.md:650 has no edit` | numbering: H line 650 maps back to pin line 646, which carries D009 | (b) re-key: no finding |
| 49 | rebuilt | `ptr site papers/Main.md:712 has no edit` | numbering: H line 712 maps back to pin line 708, which carries D010,D011 | (b) re-key: no finding |
| 50 | rebuilt | `ptr site papers/Main.md:730 has no edit` | numbering: H line 730 maps back to pin line 726, which carries D012 | (b) re-key: no finding |
| 51 | rebuilt | `ptr site papers/Main.md:736 has no edit` | numbering: H line 736 maps back to pin line 732, which carries D224,D225,D226,D227,D228,D253 | (b) re-key: no finding |
| 52 | frozen | `ptr site book/The-Incompleteness-of-Observation-FULL.md:5282 has no edit` | withdrawal: D185 withdrawn; H:5284 carries its new text, no pointer | (d) admitted |
| 53 | frozen | `ptr site book/ch19-open-problems.md:212 has no edit` | withdrawal: D184 withdrawn; H:212 carries its new text, no pointer | (d) admitted |

## 5. Negative controls and paired positives

**Setup.**
- **Clone:** hand-built disposable clone at H, with alternates and a copy of the shallow file.
- **Record directory:** the stand-in, holding the pinned corrected checkers and the 427-record `edits.json`
  (`906a78a9…`).
- **Evaluator:** `n1eval.py`, sha256 `c76082d7c759b354e86f7e1253b782a5ca1387928a5690a4cd0c5998e7fcb044`.
- **Mutations:** each is a single-parent child of H, checked out in the clone. `ledger_check build` and the evaluator
  read that tree.
- **Command:** `python3 -I n1eval.py <clone> <result.json> <edits.json> stale-edit-records.json`.
- **Outcome:** decided by the exit status. The structured results are in `out/n1-<id>.json`.

| id | case | mutation | rule outcome (exit) | finding that decides it | result sha256 |
|---|---|---|---|---|---|
| E | (e) paired positive | unmodified candidate tree at H, 427 records | exit 0: mechanical PASS, 11 sites for (f) | none failing; re-keyed map 194 ptr sites, 192 with an edit, the other 2 admitted under (d) (D184, D185) | `70bc1fa27fe2a293…` |
| a | (a) unrecorded pointer site | append "This result assumes the finiteness posit A1 of the substratum." to papers/GR.md | exit 1 | `e papers/GR.md:1052: unclassified new site with a pointer pattern, covered by no edit` | `58727d5378c8504a…` |
| b | (b) pointer re-introduced at D184's withdrawn site | ch19:212 back to D184's old text ("…together with the open hypothesis A1 of finiteness…") | exit 1 | `d ptr site book/ch19-open-problems.md:212 has no edit: … withdrawn record with its new text there: none; pointer-free: False` | `0cfb9b9f5e49df62…` |
| b3 | (b) the same at D185, new text kept | FULL:5284 keeps D185's new text, with " The class is finite under A1." appended | exit 1 | `d ptr site …FULL.md:5282 has no edit: H line 5284; withdrawn record …: ['D185']; pointer-free: False` | `1c5e8aba039c83de…` |
| b2 | (b) variant | FULL:5284 rewritten to "…constrain the class, under A1." | exit 1 | `d ptr site …FULL.md:5282 has no edit … pointer-free: False` | `ba785143bf07185f…` |
| c | (c) dropped-override site, edit old lost | D007's old on Main:590 changed ("beyond finiteness" → "beyond the finiteness"; old count 0) | exit 1 | `d D007: old not unique in papers/Main.md at the drafting base`; `d ptr site papers/Main.md:586 has no edit` | `a99ab0c91fe980d8…` |
| c2 | (c) dropped-override site, edit old duplicated | D007's old appended again at the end of Main.md (count 2) | exit 1 | `d D007: old not unique …`; `d ptr site papers/Main.md:586 has no edit` | `1ffc9db6fa305a0c…` |
| c3 | (c) dropped-override ptr site, anchor lost | the override anchor on Main:590 changed ("single" → "one") | exit 1 | `c1 papers/Main.md:586: anchor not relocatable and frozen code ptr`; `d D007: declared site papers/Main.md:586 is not a ptr site of the map` | `423657287fdf8fcd…` |
| d | (d) extra numbering-class finding not explained by the re-key | edit list with D008's declared site moved from Main:594 to Main:595; tree unchanged | exit 1 | `d D008: declared site papers/Main.md:595 is not a ptr site of the map`; `d D008: old string is on line 594, not on its declared site line 595`; `d ptr site papers/Main.md:594 has no edit` | `eba769a8ea63f552…` |
| dpos | positive: pure renumbering | three blank lines inserted at the top of papers/Main.md | exit 0, 13 sites for (f) | none failing. More overrides mismatch and are relocated per site (Main:60, Main:159, P0 Main:739), and new sites are listed for (f). No count enters | `b12afb590d5df640…` |
| f | pointer added to an existing P0 site line | " This holds under the finiteness posit A1." appended to papers/GR.md:112 (a P0 site, code none) | exit 1 | `d ptr site papers/GR.md:112 has no edit: … pointer-free: False`. Separately, `edits_check --commit <C> --simulate` exits 1 with `RESIDUAL papers/GR.md:112 [finiteness posit]` | `d7b4656d313fecdc…` |
| e432 | applicability: the Q4 edit set | 432 records (the 427 plus D438–D442 of `bb31f852`'s `q4-edit-records.json`, which I assembled in scratch; not the writer's build) | exit 0 | the same findings and dispositions as E, entry for entry. D438–D442 are `consistency` edits, which the cross-check does not consider | `23834e7337eb12c6…` |

**A note on control c.** My first attempt at c changed "reversibility" to "reversibility,". That left D007's old as a
substring, so it was not a mutation of the old, and it passed. I redid it with a change that removes the old
(count 0). I record this so the control is not taken as having been right first time.

**The rule applies unchanged to the final candidate.** The evaluator quantifies over the sites and findings it is
given; it contains no expected count, which control dpos shows. Q4's five records are not ptr edits, so they change
none of the dispositions (control e432). The final candidate must still be run on F's own pinned `edits.json`.

## 6. Verdict against the owner's five criteria

- **(a) Establish why each static finding arises: met.**
  - §4 gives each of the 53 its cause, computed mechanically.
  - The result file records for each disposition the evidence used:
    - the anchor line and its back-mapped pin line;
    - the restored frozen code;
    - the withdrawn record and its new text;
    - the pattern tests.
- **(b) Independent verification of every disposition: met by clause (f).**
  - Every admitted disposition under (c) and (d) must be re-derived from the objects by a non-author reviewer.
  - Every listed site under (c) and (e) must be classified by that reviewer.
  - The evaluator's mechanical pass alone does not pass item 2 (i).
- **(c) Detection of genuine unrecorded defects preserved: met.**
  - Controls a, b, b2, b3, c, c2, c3, d and f each fail.
  - The re-key exposes two defects that the old wording masked.
  - The limit in §3 is covered by the unchanged `--simulate` and item 2 (iii).
- **(d) Reject any unexplained finding: met.**
  - Every cross-check finding fails except the one bounded withdrawal kind (d).
  - Every mismatch that cannot be relocated at a ptr site fails.
  - Every unclassified pointer line not covered by an edit fails.
  - Everything else goes to (f), where a non-confirmation fails.
- **(e) No blanket exemption, and no fixed count: met.**
  - Each admission is per site, tied to its own anchor, line map or withdrawn record.
  - There is no path or pattern exemption.
  - No clause or control depends on 53, 51, 2, 27 or 11: dpos changes the counts and is decided the same way.

## 7. The owner question

This is a substantive change to the acceptance criterion of item 2 (i), beyond G1's "item 2 restated". It needs
explicit owner adoption before the final-candidate run.

> Adopt, as the criterion of §32.3 (i) and §32.6 for the final-candidate run, the replacement text of N1 package §1.2?
> In that text, item 2 (i) is decided by a pinned evaluator that does three things: it re-keys the rebuilt map to the
> pin, it restores frozen codes only where an override's anchor or a P0 site's line maps back to its frozen pin line,
> and it admits a "no edit" finding only at a G1-withdrawn site carrying its new text and no pointer. Every other
> finding fails, and every admitted disposition and listed site is then independently verified by a non-author.
> The FAIL recorded at a65793a0 stays recorded.
>
> If adopted, the evaluator script is written to the §1.2 text, reviewed independently, and pinned in §32.10, before
> F is requested.

## 8. Files (in `SP/rv-joint/`)

- **Evaluator:** `n1eval.py`;
- **Helpers:** `nctl.sh` and `mkc.sh`;
- **Run outputs:** `out/n1-*.json`, `out/n1-*.txt`, `out/acct.tsv`, `out/sm-H.json`, `out/f-sim.txt`;
- **Edit lists:** `in/edits-d.json` and `in/edits432.json`, sha256 `708f0735…`.

The disposable clone is deleted after the runs.
