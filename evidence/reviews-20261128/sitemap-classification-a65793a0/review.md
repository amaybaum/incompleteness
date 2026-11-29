# Non-author site-map classification: G1 item 5, "item 2's rebuilt site map with a non-author classification"

Reviewer: an independent, read-only classifier session, not the author of the edit set or of §32. Nothing was
pushed, committed or posted. No clone was made: the trees were extracted into the workspace with `git archive` (and
`git show` for the export-ignored `verification/audits/` inputs).

## Binding

| Object | Value |
|---|---|
| Candidate | `a65793a063d33f2575870bdb3d341d1199a99475` (`research/a1exit-amendment-prep-20261128`), `g1/` |
| H | `feca0cd4368d8845ea9570f77844df19098b81d8` |
| Route assessment | `1c33b4864eab5b8e96e55b4b9098ad8df33b3d9d:evidence/reviews-20261128/route-assessment.md` §2 (G3 row) and §4 D2 |
| G1 | #1477 comment 7243278198 (amaybaum, 2026-11-28T17:46:36Z), item 5 |
| §32.3 | `g1/S32-PROPOSED.md` at the candidate, "§11 item 2, restated" (i)–(iii) |
| Method of (ii) | #1169 comment 7092885251, check (a) |
| Frozen map | `a1exit-ledger-20261120/sitemap.json` at H, sha256 `586c526b…2cb9`, pin `e837e3db` (pin tree digest `eee967f9…` reproduced) |
| Rebuilt map | `ledger_check.py build` at H, run by me on the extracted H tree: sha256 `9eccbcf8ac960b0289c921a124e610a73ecded651caebb0c85592ca5fa0bbccf`, the writer's value |
| Edit set | 427 records, built independently: P `4c79be64` edits.json (401) + O-13 D402–D412 (`27370bb3:…/diffs-r5/new-edit-records-D402-D412.json`) − 10 withdrawn + 7 G1 re-cuts (`old_H`/`new_H`) + Q2 (D413–D426, re-cut D251/D252) + Q3 (D427–D437). 327 are manuscript records. My `final-edits.json` sha256 `fa4665ea…cc4d` (not byte-comparable to the writer's `906a78a9…`; field order differs) |
| X | H with the 327 manuscript records applied (papers/ and book/ only). Every `old` occurs once at H, no two spans overlap, and sequential application equals span application. Manuscript digest of X `c72d2a45458191ba9a8afa691d741c3409e596ed0fc458d7ac62df18b63988dc` |

## What D2 and §32.3 require of this step

- D2 (i), §32.3 (i): the site map rebuilt at H, and the `--static` cross-check against it: every ptr site has an edit,
  every edit maps to a site or to §6.2–§6.6.
- D2 (ii), §32.3 (ii): every extended criterion-5 hit at X that no edit covers is listed and classified by a non-author
  reviewer as finite-scoped, interrogative, open or scoped by reference. Among the cases: a new pointer site that no
  edit covers, a frozen-map site whose edit is gone, and a J row read as independent of finiteness.
- The brief adds: every map site (covered / retained / gap), every static finding (explained / UNEXPLAINED), every
  finite-scope or A1-related hit outside every splice in X (F4's 58 included), and a completeness argument.

## Method

1. Rebuilt the map with `ledger_check.py build` on the H tree (exit 0, 704 sites, 15 unmapped extended lines).
2. Rebuilt the edit set from its sources and applied it to H to make X, recording each record's H span and the X
   lines it touches (`spans-H.json`, `splice-lines-X.json`).
3. Reproduced `edits_check.sitemap_check` by running P's own function on my record set with both maps: frozen 2
   findings, rebuilt 51, byte-identical finding texts to `static-findings.json`.
4. Independently of the checker's pin-number mapping, located every record on its H line and compared with the
   H-numbered rebuilt map (`hcheck.json`). Separately carried every frozen site from the pin tree to H
   (difflib line map) to find map entries the rebuild displaced (`sites-work.json`, 17 frozen-only entries).
5. Verified each of the 53 findings by its own mechanism from these computations (`findings-verified.json`).
6. Scanned X with the union of the Phase-0 core and paraphrase patterns, the five `ledger-ext` patterns X1–X5,
   edits_check's `PTR`, `CRIT5` and `ASSERTS_FINITE` (`x-hits.json`), separated the lines inside splices, triaged the
   rest sentence by sentence with edits_check's `SCOPED`/`WEAK` and a wider scope cue list, and read every residual
   sentence (131 distinct texts) and every mechanically scoped sentence (147 distinct texts). Contexts were read in
   full where the sentence alone did not settle it.
7. Ran P's `edits_check.check(..., simulate=True)` on the manuscript records over the H tree as a control.
8. Completeness: a broad search with a different, looser pattern family over X (`broad-extra.json`), and the
   comparison of my hit set with the map's own universe.

## Counts

**Sites (721 entries: 704 rebuilt + 17 frozen-only)**

| | Covered by a record | Correctly retained | Gap |
|---|---|---|---|
| ptr | 189 (+2 frozen-only: D007 Main:590, D209 FULL:6267) | 2 (ch19:212, FULL:5284) | 0 |
| unit | 6 | 156 (+12 frozen-only) | 0 |
| none (FP, FREE, kept) | 18 | 299 (+3 frozen-only) | 0 |
| code None (rebuild artifacts) | 4 | 30 | 0 |

No site without a record carries an A1 pointer at H or at X. The 124 retained sites with no pattern hit at X were read
(`nohit-sites.txt`): finite site sets, finite-size lattice numerics, finite-capacity statements, or text that
qualifies finiteness.

**Static findings: 53 of 53 explained, 0 UNEXPLAINED.**

- Rebuilt map, 51: 48 numbering. P's `sitemap_check` maps each record's H line back to the pin `e837e3db` with
  `line_map` and compares it with a map that `ledger_check build` numbered at H while keeping the pin field. Each
  record lies on an H line that is a ptr site of the rebuilt map (17 declared/mirror findings), and each "ptr site has no
  edit" line holds that record at H (21 findings). Line deltas are +4 in Main (#1473) and +2 in ch09/FULL (#1591).
  2 override drops: D007 (Main pin 586 → H 590) and D209 (FULL pin 6265 → H 6267). The `rows.json` override keyed by
  the pin line is applied to the same number at H, where its anchor fails, so the entry gets code None and the true
  line has no entry. 1 is ch19:212, D184 withdrawn (G1 item 4): #1591 already removed the pointer, and the line at H
  equals D184's new text.
- Frozen map, 2: ch19:212 and FULL:5282 (→ H 5284), the D184/D185 withdrawals. Both lines carry no A1 pointer at H.

**Hits outside every splice in X: 387 lines** (of 497 hit lines; 110 lie in splices). 151 are extended criterion-5
(X1–X5 or CRIT5) lines: D2 (ii)'s core set. 372 are rebuilt-map sites; 15 are not.

| Classification | Lines |
|---|---|
| finite-scoped (scope in the sentence, read) | 295 |
| finite-scoped, model-internal (a measure, recurrence or carrier of a specified finite model) | 66 |
| scoped by reference or context | 6 (Main:362 per owner R1; glossary:117 and FULL; Structure:266; ch18:166 and FULL) |
| open / interrogative | 6 |
| open / conditional or negative | 6 |
| finite-scoped, with a status note | 2 (ch14:272 and FULL:3876, N4) |
| covered by a retained-site record (D032 SM:22, D039 GR:20) | 2 |
| false positive: the anomaly condition "(A1)", appB:235/246 and FULL | 4 |
| A1 pointer the retirement must remove (gap) | **0** |
| other defect | **0** (2 notes, N4 and N5, neither A1) |

**F4's 58.** I located F4's 62 records (`rv-eh/held.json`) at H by byte offset. 58 lie outside every splice, on 55
distinct lines, all present in X and all classified: 40 scoped, 5 with a wider scope cue, 13 read individually. 4 lie
in splices: Sub:262 (D362/D364), Main:736 (D224–D228), SM:252 (D389) and SM:334 (D390).

**F4's example.** ch18:36 and FULL:4771 (F4 says ch18:162) read "the maximal-entropy measure of a finite representative
posited in [Main §4.5]". At X, Main §4.5 ("Assumptions, Limitations, and Falsifiability", line 728) holds the posit
ledger. Its item (iv) is "the measure selection for constructed realizations (§1.2 Remark) is a maximal-entropy
principle … on a finite representative — a standard but substantive epistemic postulate, not derived". The
retirement keeps the identifiers (i), (iii)–(xiv), with "Thirteen items", so the cross-reference still resolves.
Computation:122 cites "posit (iv) of the posit ledger", which also resolves.

## Named cases of §32.3 (ii)

- **A new pointer site that no edit covers: none.** The rebuilt map holds 23 `new` sites and the build lists 15 unmapped
  extended lines. None carries an A1 pointer. Detection works: the H-numbered comparison flags the 2 ptr-coded sites
  with no record, which are ch19:212 and FULL:5284.
- **A frozen-map site whose edit is gone.** These are ch19:212 and FULL:5282 (D184/D185), plus the 8 other withdrawals
  (D255/D256, D404–D409). For each I checked at H and X that the purpose of the edit is met (the pointer or the count is
  gone, and ch09:104 states finiteness as "a sufficient condition used only by the results that name it"). No count
  phrase ("six structural", "sixth of", "Fourteen", "posit (ii)", "item (ii)", "finiteness posit",
  "total-finiteness") survives in X, apart from Main's "Thirteen items".
- **A J row read as independent of finiteness.** `rows.json` has 23 J rows: 14 with S1 No, 9 with S1 Relabel, none with
  Yes. In X every "without finiteness" statement (Main:182, ch01:181 and FULL, Sub:58) is conditional on the
  near-return condition (NR) or is posed as a question. D402's new text at SM:1394 says "it is not established whether
  the entries require finiteness of the substratum".

## Completeness

- My hit universe at X is the union of every family the map, the build's extended scan and edits_check use. Of the
  387 lines outside splices, 372 coincide with rebuilt-map sites. The other 15 are exactly the 15 lines that
  `ledger_check build` reports as unmapped extended criterion-5 lines: FULL 1406/1535/3992/4921/4929/4959/5152/5270/5771/6094
  (H numbers), ch05:91, ch06:24, ch18:226, Main:360 and Main:473. So the `PTR`, `CRIT5` and `ASSERTS` families add no
  line that is outside the map and outside the extended scan.
- Conversely, every map site appears in the site table. The rebuild displaced 17 frozen sites (mis-keyed overrides);
  I added each at its true H line, and their hit lines are among the 15 above or among the mapped lines.
- The broad search, a looser family (finiteness of the universe, S or the substratum, `|S| <`, total carrier,
  finite capacity, information content, Bekenstein, holographic bound, finite near posit/hypothesis/premise), adds
  174 lines outside splices. 119 are Bekenstein-Hawking mentions with no finiteness statement. 51 are finite-scoped
  or make no total-finiteness claim. 3 are N5. 1 is the FULL mirror of the owner-pending ch14:144. No A1 pointer is
  among them.
- PTR over all of X: 5 lines, all on the residual allow-list (GR:58 "For a finite total system", X-70, and the four
  "(A1)" anomaly lines). P's `edits_check` simulation over H with the 327 records: 0 unqualified residual lines, 0
  unscoped criterion-5 hits on changed lines, 0 preservation findings, 0 identifier/count findings.

## Notes and defects (no gap, nothing UNEXPLAINED)

- **N1. §32.3 (i) and §32.6, as drafted, cannot pass by exit status. This must be resolved in §32 before F.** §32.6
  requires `--static` "with no finding in any scan and the site map of §32.3 (i)". Against the rebuilt map it exits 1
  with 51 findings. Read literally on the rebuilt map, item 2 (i) also fails twice:
  - "every ptr site has an edit" fails at ch19:212 and FULL:5284 (stale ptr codes);
  - "every edit maps to a site" fails for D007, D205/D207 and D209 (mis-keyed overrides).

  None of these is a coverage gap: this classification shows each is mechanical. The causes are the pin field the
  rebuild keeps against H line numbers, and the 27 `rows.json` overrides keyed by pin lines that mismatch at H. The rebuilt map would
  also fail `ledger_check check`, with CK4 (7 unclassified new sites) and CKa (27 anchor mismatches), although §32
  does not invoke check mode. §32 needs a preregistered statement of how item 2 (i) is decided, for example that
  this non-author classification decides it, or a re-keyed map. Otherwise item 2 fails as drafted.
- **N2. The checker can mask a real "no edit" condition.** Because pin numbers and H numbers coincide on neighbouring
  lines, the checker does not report FULL:5284 (D185's site) or D205 among the 51. The H-numbered check finds both. The
  writer's re-keyed note records this ("exactly 5 findings"). D237/D238 (part-2 glossary insertions for glossary:11)
  are not at ptr sites, which P's rule allows, since it checks part 1 only.
- **N3. F4 count slip (minor).** F4's 62 records lie on 59 distinct H lines, 55 outside splices and 4 inside. Only the
  58 records outside splices lie on 55 distinct lines.
- **N4. ch14:272 and FULL:3876 (status wording, not A1).** "The framework's own theorems (the maximal-entropy measure
  of a finite representative, …)". Main §4.5 (iv) calls the maximal-entropy principle a posit, not derived; Lemma 3
  selects the counting measure under it. The text is finite-scoped and not an A1 pointer. It is a candidate for the
  scientific delta review.
- **N5. Structure:463/497/504 (status, not A1).** "OI produces … the holographic bound" as a "structural consequence",
  while Substratum:82 states (E3) as a theoretical input. These lines sit next to the owner-pending Structure:467 and
  are not A1 pointers.
- **N6.** The ledger rows' statuses at H are stale pin-time values ("queued"). I judged unit sites by their text at X,
  not by status.

## Owner-pending sites

appendix-a-prediction-status:117 (FULL 5566 at H, 5568 at X), Structure:467, and ch14-quantum-computing:144 (FULL 3746
at H, 3748 at X). None is a site of either map. None carries any finite-scope or A1 pattern hit. None has a record. If
records are added there:

- no site or hit classification above changes, since they become splices outside the map and away from every
  classified line;
- X line numbers after them change only if a record changes a line count;
- the `--static` cross-check changes only if a record is of kind ptr, which would then need a §6.2–§6.6 mapping;
- the 427-record binding, the X digest and the reconciliation must be redone, and those lines re-scanned under
  `--simulate`'s changed-line check.

N5 becomes moot if the Structure:467 decision rewrites the holographic-bound claims. The broad-search entry for
FULL:3748 would move into a splice.

## Limitations

- I did not run the Q1-corrected checkers. I used P's `edits_check.py` code, whose `sitemap_check`, `line_map`,
  patterns and `check` are untouched by the Q1 diff, together with my own scripts.
- The non-manuscript records (100) were not applied.
- Classification reads sentence excerpts. The full context was read where a sentence did not settle it (ch02:34,
  ch18:166, glossary:117, Structure:266, Main:362, ch18:36 and Main §4.5).
- The 66 "model-internal" lines and the 147 mechanically scoped texts were read as excerpts, not in full paragraphs.

## Verdict

**PASS-WITH-NOTES.**

- Every one of the 721 site entries is covered or correctly retained; there are 0 gaps.
- All 53 static findings are explained by verified mechanism; there are 0 UNEXPLAINED.
- Every one of the 387 finite-scope or A1-related hits outside splices in X is acceptable, with 0 A1 pointers left
  and 0 defects related to A1.
- The enumeration is complete against the map and against an independent broad search.

N1 is a defect in the §32 text as drafted, not in coverage. Until §32 states how item 2 (i) is decided, item 2 cannot
pass by exit status.

Files, in `SP/rv-sitemap/`:

- `classification.json`: 1340 entries, sha256 `d22b166b23c407e2a276f85e9572f881729b1644cf23b93e7a1498ba635ffb42`;
- `findings-verified.json`, `sites-work.json`, `hcheck.json`, `x-hits.json`, `triage.json`, `broad-extra.json`,
  `f4-at-H.json`, `final-edits.json`, `rebuilt-sitemap-H.json`, `frozen-sitemap.json`;
- `residual-read.txt`, `scoped-read.txt`, `nohit-sites.txt`, `broad-read.txt`;
- `scripts/`.
