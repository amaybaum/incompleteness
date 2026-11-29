# Independent review: the N1 replacement criterion for item 2 (i) (n1-package §1.2)

Reviewer: a fresh non-author session. I had no access to the proposer's prototype or outputs (`SP/rv-joint/` was not
read). The work was read-only toward the repository: I read git objects and made runs in a disposable clone built by
hand (`git init`, an alternates file pointing at the repository's objects, a copy of its shallow file) at
`SP/rv-n1b/clone`. I made no push, commit to the repository, comment or CI run, and deleted nothing. All code is my
own, under `SP/rv-n1b/scripts/`. Outputs are in `SP/rv-n1b/out/` and inputs in `SP/rv-n1b/in/`.

**Bound to:**
- the proposal at `78cc6319ff04e29ef0564d35cb3995be562c28b3:evidence/reviews-20261128/n1-package-a65793a0.md`;
- the current candidate `d861cef54ea9f0e37e557c171d68f166076695cf`:
  - `edits.json` `84195977…`, 432 records;
  - `ledger.json` `1a8ed926…`;
  - checkers `edits_check.py` `1a8cd875…`, `guards_check.py` `19385cf7…` and `preserve_check.py` `0764a0bc…`;
  - every one equals its §32.10 pin, recomputed;
- the historical candidate `a65793a0`, whose 427 records I rebuilt as the 432 records minus Q4's D438–D442;
- H = `feca0cd4368d8845ea9570f77844df19098b81d8`;
- the ledger pin `e837e3dbaa605efc867a213f3345cee14c36d8f5`;
- the frozen site map `586c526b…`;
- the map M rebuilt by `ledger_check build` at H, `9eccbcf8ac960b0289c921a124e610a73ecded651caebb0c85592ca5fa0bbccf`,
  which I reproduced.

The stand-in record directory in the clone has P's `PREREG.md` with `PREREG-s32.diff` applied, and d861cef5's
checkers, `edits.json` and `ledger.json`.

## Verdict: REVISE

The rule corrects a real defect. It is not an accommodation of the FAIL in its mechanics:
- At the real H, its re-keyed and restored ptr set equals the frozen map's 194 ptr sites exactly.
- The only findings it admits are the two sites whose records the owner withdrew under G1 item 4.
- It detects a defect the old criterion cannot see: a pointer put back at D185's site leaves the old criterion's 51
  findings byte-identical, while the rule fails it.

The text is not yet precise or tight enough to constrain an implementation:
- **(d) is not bound to the site.** A lost, non-withdrawn edit passes mechanically when its H line carries any
  withdrawn record's new text (control s1c). It also leaves the record behind each admitted site ambiguous: D184 and
  D185 both match each of the two sites.
- **(c1) has two readings, and they give different results at the real H.**
- **(b) permits silent merges** and leaves the key of an unmapped site to the implementer, with a collision hazard.
- **(c2), (e) and the new-site rules leave numbering artifacts unaddressed.** Control rule20b passes item 2 (i)
  with a new A1 line.
- **The control flow is inconsistent.** The exit-status sentence contradicts (f).
- **Inputs are unpinned or unspecified.** The withdrawal records are unpinned, and the means of reading clause (a)'s
  scans is unspecified.

Each defect has an exact correction (§9), and each correction was checked: none changes any disposition at the real H.

The owner's follow-up questions are answered in §10:
- D-1: (d) is unsound. It is reproduced at the real H by an unvetted withdrawal record (s1d).
- D-2: the (c1) reading.
- D-3: the pin-keyed `read` lists.
- D-4: paraphrased pointers escape every mandatory mechanical check. This is outside N1 and needs its own owner decision.

The regression controls are in `regression/`. The runs stopped at 791 MB free, below the 800 MB limit; see §10.

Separately, the package's own §3 "Limit" overstates combined coverage. Pointers worded as paraphrases are detected by
no mechanical check, under the old criterion or the new (item 4).

## 1. Completeness: re-keying preserves every site

**At the real data: holds.** Computed with `complete.py`:
- M has 191 ptr sites. Each re-keys by `edits_check.line_map(pin text, H text)` to a distinct pin line. No two map to
  one pin line, and none lacks a pin counterpart.
- (c) restores four frozen ptr codes:
  - Main:586 (D007, by c1);
  - FULL:6265 (D209, by c1);
  - FULL:6263 (D205, by c2, the P0 site FULL:6262 at H:6265);
  - Main:732, by c1, which is redundant with H:736 re-keying to 732.
- The union is 194 keys and equals the frozen map's ptr set exactly: 0 frozen-only and 0 re-keyed-only.
- Of the re-keyed sites, 18 have H text different from the pin line, edited by later merges; they still map. Over
  the 19 files that hold ptr sites, `line_map` leaves 6 H lines unmapped, and 1 pin line in Main is hit twice. None
  of these is a ptr site.

**Other numbering checks at the real H.** I checked these with `ovcheck.py`:
- all 135 overrides carry an anchor;
- no override is applied without a mismatch to an H line that does not map back to its key;
- every `new_site_rules` `read` key sits at H on the line that maps back to it.

**In the text: not guaranteed.** Three gaps:
- **Merges.** (b) says "a pin line is ptr if any re-keyed ptr site … falls on it", so two ptr sites of M on one pin
  line become one site, and one edit covers both. No clause reports this. I could not reach a merge through
  `ledger_check`. In m2o2 I split D008's line into two pointer-carrying lines. `relocate` places the P0 site on one
  line, the other becomes an "unclassified new site", and (e) fails it. A merge needs two lines that M codes ptr, and
  the text should still exclude it.
- **The unmapped key.** "Keeps a key that equals no pin line" does not fix the key, and two collisions are possible:
  - with other unmapped sites, if one constant is used for all of them;
  - with `sitemap_check`'s sentinel `-1`, which `maps.get(bl, -1)` gives an edit whose `old` lies on an unmapped H
    line. A mirror edit there would then "cover" an unmapped ptr site.

  My evaluator keys each unmapped site distinctly.
- **Pin-keyed classifications outside (c).** `new_site_rules` `read` lists and non-mismatching overrides are keyed by
  pin lines, as the overrides are. §1.2 handles only the "override anchor mismatch" case. Control **rule20b** inserts
  "On a finite representative Step 1 holds, and in general it holds under A1." at H Main:131. Rule X-20's read key
  `papers/Main.md:131` codes it `none`. The line it displaces is listed under (e). The evaluator exits 0 and lists the
  displaced line, but never the new pointer line. `--simulate` catches it (`RESIDUAL papers/Main.md:133 [A1]`).

## 2. Soundness of the withdrawal exception in (d)

| Test | Run | (d) as written | (d) as revised in §9 |
|---|---|---|---|
| Unmodified H, 432 records | E432 | exit 0. Both sites admitted, but each matches **both** D184 and D185 (shared `new_P`) | exit 0. ch19:212 admitted for D184 only, FULL:5282 for D185 only |
| A non-withdrawn record's new text: D184/D185 marked re-cut (not withdrawn) | nowd | exit 1, both fail | exit 1 |
| A lost, non-withdrawn edit (D007 dropped) whose H line carries a withdrawn record's new text (D404's `new_P`, a ch09 record, appended to Main:590) | s1c | **exit 0. Main:586 admitted** for D404/D405 | exit 1 |
| The same, binding only by file | s1c-bind | exit 1 | – |
| A site with several H counterparts: ch19:212 split into two lines, one with D184's new text and one with "under A1" | s3 | exit 1 ("exactly one H counterpart" fails; (e) also fails H:213) | exit 1 |
| D185's site, new text kept and " The class is finite under A1." appended | b3 | exit 1 (pointer-free fails) | exit 1 |
| D007 dropped, H unchanged | drop7 | exit 1 | – |

Findings:
- **s1c shows (d) is unsound as text.**
  - Nothing ties the withdrawn record to the site. A withdrawn `new_P` is short generic prose, for example "the
    structural properties developed in Chapter 5 (".
  - D007's pointer ("no property of the substratum beyond finiteness") matches neither `PTR` nor `REPO_PAT`.
  - In s1c, `--simulate` also exits 0. Nothing mechanical catches it, and (f) is left with only the clause's own
    conditions to re-derive.
- **At the real H the hole is closed by a coincidence.** Only D184's `new_P` occurs anywhere in `papers/` and
  `book/` at H, at ch19:212 and FULL:5284. The other eight withdrawn `new_P` strings occur nowhere.
- **The correspondence is ambiguous.** Each admitted site matches two records. Binding by the record's `old_P` line at
  the pin is not enough on its own: D408/D409's `old_P` also lies on ch19:212 and FULL:5282.
- **The revision makes the correspondence unique.** §9 binds the record to the site by its file, its kind `ptr` in
  P's `edits.json`, and its `old_P` unique at the pin on line p. It also requires `new_P` present and `old_P` absent at
  h. That gives exactly one record per site: D184 for ch19:212 and D185 for FULL:5282. It fails s1c, b3, s3 and nowd.
- **"Pointer-free" reads only `PTR`/`REPO_PAT`.** At the pin, 7 of the frozen map's 194 ptr sites carry a pointer
  that `PTR` does not match: ch03:226 and FULL:1087, appC:110 and FULL:6265, GR:20, SM:22, and Main:586. Without
  binding, (d)'s pointer-free test is blind to that kind; with it, the bound `old_P` absence closes it.

## 3. Detection: negative controls and paired positives (my evaluator, `n1b_eval.py`)

`n1b_eval.py` is written from §1.2 alone. The defaults are my strictest literal reading. Knobs expose the ambiguities:
`--c1=loose` and `--d-bound`. Each mutation is a single-parent child of H in the clone. M is rebuilt by `ledger_check
build` on each tree.

| id | mutation | exit | deciding entry |
|---|---|---|---|
| E427 / E432 | none (427 / 432 records) | 0 / 0 | result files identical (`06573095…`); 2 (d) admissions, 12 listed |
| E432loose | none, c1 loose reading | 0 | 11 listed. FULL:4927's anchor is on H:4829 and H:4929: strict lists it, loose restores it |
| dpos | 3 blank lines at the top of Main | 0 | 15 listed; decided per site |
| a | new "finiteness posit A1" line at the end of GR | 1 | (e) GR:1052 |
| b | ch19:212 back to D184's old | 1 | (d) ch19:212, pointer-free false |
| b3 | D185's site, new text plus "finite under A1" | 1 | (d) FULL:5282 |
| c | D007's old destroyed on Main:590 | 1 | (d) D007 old not unique; Main:586 has no edit |
| c3 | the override anchor on Main:590 changed | 1 | (c1) Main:586 frozen ptr; D007 declared site not ptr |
| d | D008's declared site 594 → 595 (edit list) | 1 | (d) three findings |
| drop205 | D205 removed from the edit list | 1 | (a) mirror parity; (d) FULL:6263 (restored by c2) has no edit |
| f0 | "finiteness posit A1" appended to GR:112 (P0, code none) | 1 | (d) GR:112 |
| f2 | D008's `new` gains "under A1" | 1 | (a) `A1 printed in a replacement` |
| s3, s1c, nowd, drop7 | §2 | §2 | §2 |
| m2o2 | D008's line split, a pointer on both halves | 1 | (e) Main:598 |
| f1, f3, f4, rule20b | outside item 2 (i) | 0 | item 4 |

**The defects the old criterion hid.** I checked these with `hidden.py` against the H-numbered map:
- **D185's site.** In b3, the old criterion's findings are byte-identical to the baseline 51, because pin-numbered
  D187 covers H-numbered FULL:5284. The rule fails b3.
- **D205's site.** At baseline, H-numbered FULL:6263 is ptr in M (it is pin 6261's site) and is reached by D205 and
  D207, so it is masked. When D205 is dropped, the old criterion adds an unrelated-looking "FULL:6263 has no edit".
  The rule fails it on the correct pin site, through c2.

**Not reproduced:** the proposer's c2 (old duplicated). Control c covers a lost old.

**Note.** My E listed count is 12, the proposer's is 11: the proposer's prototype evidently uses the loose (c1)
reading.

## 4. Combined coverage (corrected checkers at their §32.10 pins)

| Case | item 2 (i) | `edits_check --commit C --simulate` | other |
|---|---|---|---|
| H, paired positive | 0 | 0 | |
| f1: " This holds under A1." in D008's line at H (outside the old) | 0 | **1** `RESIDUAL Main:600 [A1]` | |
| rule20b | 0 | **1** `RESIDUAL Main:133 [A1]` | |
| m2o2, a, f0 | 1 | 1 | |
| f2: the edit's `new` gains an A1 pointer | 1 (via (a)) | **1** | `--static` `ID D008 A1 printed in a replacement` |
| X with " This holds under A1." added in D008's spliced line outside the splice | – | – | `preserve_check` `compare()`: **`papers/Main.md: unauthorized change outside every splice … line 600`** |
| the same with a paraphrase pointer | – | – | preserve_check: the same finding |
| f3: " This uses no property of the substratum beyond finiteness." in D008's line at H | 0 | **0** | no mechanical check detects it |
| f4: the same paraphrase put into D008's `new` | 0 | **0** | `--static` non-map scans: 0 findings |
| s1c (counterfactual H) | **0** | 0 | – |
| drop7: D007 lost | **1** | 0 | item 2 (i) is the only mechanical guard |

**The preserve_check runs** drive the pinned `preserve_check.py`'s own `predicted`, `regenerate` and `compare` in
memory, as its self-test does, through `pc_harness.py`. The local pandoc differs from the canonical toolchain, so the
positive carries 10 `.tex` rebuild findings. The negatives are read as the set difference with that positive. This is
not a `--commit`/`--tree` CLI exit status; that mode needs `git worktree add` and the canonical pandoc.

**Conclusion.**
- Pointers that match `edits_check.PTR` are necessarily caught outside item 2 (i):
  - at H, including inside a line an edit covers: `--simulate`;
  - in an edit's `new`: `--static`'s identifier scan and `--simulate`;
  - anywhere in X outside the ledger: `preserve_check` (exact X = H + ledger).
- **Paraphrase pointers** are caught by no mechanical check at H or in an edit's `new`. These are the forms of the 7
  sites above, such as "beyond finiteness". Only the item 2 (ii) / site-map classification and the delta review can
  catch them. This gap is not created by §1.2; the old criterion has it too. But it means:
  - the package's §3 sentence ("caught by `--simulate` … and by item 2 (iii)") holds only for `PTR` forms;
  - for those 7 sites, item 2 (i) is the sole mechanical guard, which is why (d) must be bound (§2).

## 5. Count independence

- `n1b_eval.py` contains no expected count. Neither does §1.2: its "exactly one" conditions are uniqueness tests, not
  counts.
- Decisions are per site:
  - dpos and E give different listed counts (15, 12) and the same per-site decisions;
  - E427 and E432 give byte-identical result files.
- One residual dependence is on an undetermined correspondence, not a count: the record behind each admitted site
  (§2). After the §9 binding, acceptance rests only on established, per-site dispositions.

## 6. Accounting of the 53 findings and the five dispositions

My own `sitemap_check` calls reproduce both historical runs byte-identically to `static-findings.json` at `a65793a0`:
- frozen map: 2;
- rebuilt map: 51.

The 432-record set gives the same findings. `acct.py` classifies each of the 51 mechanically:
- a "not a ptr site" finding is numbering if its key is in M's re-keyed set, and a dropped override if it is only in
  (c)'s restored set;
- a "has no edit" finding at H line h is numbering if `line_map[h]` is a pin line the re-keyed edits reach, and a
  withdrawal if it is a (d) admission.

Result: **48 numbering + 2 dropped overrides (D007 Main:586, D209 FULL:6265) + 1 withdrawal (ch19:212), 0
UNEXPLAINED**. The frozen 2 are the withdrawals ch19:212 and FULL:5282. The package's §4 table agrees row by row.

The five dispositions, re-derived:

| Record | Disposition | Evidence |
|---|---|---|
| D007 | c1 | the anchor is only on H:590, which maps to 586; frozen ptr; the old is unique at H |
| D209 | c1 | the anchor is only on H:6267, which maps to 6265 |
| D205 | c2 | M's site at H:6265 is P0 `FULL:6262` (frozen line 6263); it received override 6265 and maps back to 6263; frozen ptr |
| D184 | d | ch19:212 is the unique counterpart and carries `new_P`; `old_P` is absent; pointer-free |
| D185 | d | FULL:5282 → H:5284, the same conditions |

The re-keyed cross-check before (d) reports exactly the two withdrawal findings.

## 7. Specification integrity: ambiguities, undefined terms and implementer choices

1. **"K a pin line p".** K is the H-site key that `ledger_check` prints. It equals the override key only because
   every override is line-keyed. `assign()` also accepts `p0_id` keys, and the text is silent on those.
2. **(c1)** "exactly one line of H carries the override's anchor and maps back to p" has two readings:
   - strict: the anchor is on exactly one H line, and that line maps to p;
   - loose: exactly one H line both carries the anchor and maps to p.

   They differ at the real H at FULL:4927 (listed or restored), and would decide the exit for a ptr site.
3. **(c1)** "the frozen map's site at p": no rule is given when the frozen map has no site at p.
4. **(c2)** "a P0 site of the frozen map" is undefined (by `p0_id`?). Receivers with `p0_id` `new` or `p2-census`
   are not covered: their code is lost with no disposition. An `extra` receiver is benign but unstated.
5. **(b)** The unmapped key is unspecified, and the merge is permitted silently (§1).
6. **Pin-keyed `read` lists and non-mismatching overrides** are not addressed (rule20b).
7. **(d)** These are undefined:
   - which file holds "the withdrawal records of G1 item 4": `stale-edit-records.json`, which §32.10 does not pin;
   - how a withdrawn record is identified: its `action`? Every record there carries the G1 item 4 authority, re-cuts
     included;
   - which field is "the new text": `new_P`;
   - what binds the record to the site.
8. **(d)** The pointer-free test is narrower than the ptr classification (§2).
9. **(e)** "lies in no edit's old at H": whole-line containment, or a span touching the line? Every edit, or ptr
   edits only?
10. **The exit sentence.** "It exits 0 exactly when every clause below holds" includes (f), a reviewer act. The exit
    can only cover (a)–(e).
11. **(a)** How the evaluator obtains the other scans' findings is not stated. Parsing `--static`'s printed output
    would breach §A.44 and §32.6 rule 3. Also, `--static`'s own exit status in that clone is necessarily 1, and the
    text should say it is recorded, not used.
12. **"the texts at the pin"**: the pin commit is not named (M's `pin` field, `e837e3db…`).
13. **(f)**:
    - The reviewer's criterion for "confirms" is undefined.
    - The four categories do not fit several (c)-listed sites, whose anchors are gone and which are not finiteness
      statements (for example, the Main:748 heading). A reviewer could neither "so classify" them nor avoid
      discretion.

## 8. Correcting versus accommodating

**Correcting.** The old criterion fails by construction at any base other than the pin:
- 48 of its 51 findings at the real H are numbering;
- it misses b3 entirely.

The amended mechanics are fixed by independent facts: the line map, the override's own anchor, and the frozen codes.
At the real H they yield exactly the frozen ptr set, and they admit only owner-withdrawn records, decided before the
measurement (G1 item 4).

**Accommodating.** (d) as written is broader than that correction needs: it admits any withdrawn record's text at any
site. That breadth is the one place where the rule fits the observed outcome rather than its cause. The §9 binding
removes it and changes no disposition at the real H (E432-bound: the same two admissions, each now to one record).

## 9. Exact text changes (to §1.2 of the package, as it would enter §32.3 (i))

1. **Inputs.** After "the texts at the pin and at H" insert "(the pin is M's `pin` field,
   `e837e3dbaa605efc867a213f3345cee14c36d8f5`)". Replace "the withdrawal records of G1 item 4" with "the records with
   `action` `withdraw` in F's `stale-edit-records.json`, pinned in §32.10, P's `edits.json` at
   `4c79be642ca631573f06b444903be75ec4f5e2b6`".
2. **Exit.** Replace "It exits 0 exactly when every clause below holds." with "It exits 0 exactly when clauses (a)–(e)
   hold; item 2 (i) then also requires (f)."
3. **(a).** Append: "These findings are those that the pinned `edits_check.py`'s functions `static_new`,
   `preservation`, `mirror_parity` and `lean_check` return when `item2i_check.py` calls them; printed output is not
   read. The exit status of `edits_check.py --static` in that clone is recorded and does not decide item 2 (i)."
4. **(b).** Replace the last two sentences with: "A ptr site whose H line h has no pin counterpart (no entry, or the
   value None) is keyed (H, h): a key distinct for each h, equal to no pin line, and equal to no value `sitemap_check`
   gives an edit line (−1 or None). A pin line is ptr if a re-keyed ptr site of M, or a frozen ptr code restored under
   (c), falls on it. If two or more ptr sites of M re-key to the same pin line, each of them fails item 2."
5. **(c).** Make these changes:
   - **K.** Replace "(K a pin line p)" with "(K is the override's own key, a line key read as pin line p of its file;
     an override not keyed by a line fails item 2)".
   - **c1.** In c1, replace "if exactly one line of H carries the override's anchor and maps back to p" with "if the
     override's anchor occurs on exactly one line of H, and that line maps back to p". After "keeps its frozen code"
     insert "(if the frozen map has no site at p, the site fails item 2)".
   - **c2.** In c2, replace "is a P0 site of the frozen map" with "carries a `p0_id` other than `new`, `extra` and
     `p2-census`, and the frozen map's site with that `p0_id`". After c2's final sentence, add: "A receiving site
     whose `p0_id` is `new` or `p2-census` fails item 2 if its line at H matches `edits_check.PTR` or `\bA1\b`, and
     is listed for (f) otherwise. An `extra` receiving site is the override's own key and is disposed of by c1."
   - **c3 (new).** Add: "3. Every other site of M whose row or code `ledger_check` took from a `site_overrides` entry,
     or from a `new_site_rules` entry through its `read` list, must lie on an H line that maps back to the entry's
     key. Otherwise the site fails item 2 if the code it received, or the frozen code at that key, is ptr, or if its
     line matches `edits_check.PTR` or `\bA1\b`; it is listed for (f) if not."
6. **(d).** Replace the three bullets with:
   - "the site's pin line p has exactly one H counterpart h;
   - exactly one of the records D184, D185, D255, D256 and D404–D409 (G1 item 4), with `action` `withdraw`, has `file`
     equal to the site's file, kind `ptr` in P's `edits.json`, and `old_P`
     occurring exactly once in that file at the pin, on line p, with its `new_P` in line h and its `old_P` not in
     line h;
   - line h matches neither `edits_check.PTR` nor `edits_check.REPO_PAT`.

   The result names that record."
7. **(e).** Replace "and lies in no edit's `old` at H" with "and no edit's `old`, located once at H, has a line of
   its span on that line".
8. **(f).**
   - **The first bullet.** Replace "re-derives each disposition the result admits under (c) and (d) from the git
     objects" with "re-derives from the git objects each condition of the clause that admitted each disposition under
     (c) and (d), and for (d) that the owner's reason for the named record's withdrawal holds at h".
   - **The categories.** Replace "as finite-scoped, interrogative, open or scoped by reference" with "as
     finite-scoped, interrogative, open, scoped by reference, or carrying no finiteness statement".
9. **§32.10.** Add `stale-edit-records.json` with its sha256, beside `item2i_check.py`.
10. **The package's §3 "Limit"** (a claim, not the rule). Narrow it to pointers that match `edits_check.PTR`, and
    state that paraphrase pointers inside covered lines, or in an edit's `new`, are caught by no mechanical check
    (controls f3 and f4). They rest on item 2 (ii) and the delta review.

I checked revision 6 on the real data and on the controls (`--d-bound`):
- E432: exit 0, ch19:212 → D184 and FULL:5282 → D185;
- s1c, b3, nowd and s3: exit 1.

Revisions 1–5 and 7 change no disposition at the real H. At H:
- there are no merges;
- no receiver of type new or p2-census;
- no override or read key off its line;
- every (e) site is pattern-free.

The FAIL recorded at `a65793a0` is untouched by any of this. The rule, as revised, would apply only to the
final-candidate run, after the owner adopts it and pins the evaluator.

## 10. Confirmed defects, assessed separately (coordinator's owner instructions)

I changed no proposed rule, checker, control or acceptance criterion to obtain a result. The `--d-bound`, `--d-bind`
and `--c1` knobs are separate readings, run beside the literal reading and never in place of it.

### D-1. Clause (d), read literally, admits an invalid disposition (confirmed; a defect of the specification)

**Counterexample A, at the real H (control s1d; regression file R2).**
- **Mutation.** Nothing in H. D007 is removed from `edits.json` (432 → 431 records). The withdrawal-record input
  (`stale-edit-records.json` of d861cef5) gains one record: `{id D007, file papers/Main.md, action withdraw, old_P
  <D007's old>, new_P "*Corollary (single controlled dynamics).*"}`.
- **Commands.** In the clone at H:
  `python3 -I scripts/n1b_eval.py feca0cd4… out/M-E432.json in/sitemap-frozen.json <clone>/…/rows.json
  in/edits-drop7.json in/stale-forged.json out/n1b-s1d.json`, then
  `edits_check.py --commit feca0cd4… --simulate` with the 431 records.
- **Exit statuses.** Literal (d): **0**. Deciding output: `ADMITTED d ptr site papers/Main.md:586 has no edit {"h":
  590, "withdrawn": ["D007"], "pointer_free": true}`. `--simulate`: **0** (D007's pointer, "no property of the
  substratum beyond finiteness", matches no `PTR` pattern).
- **The same with `old_P` set to text that occurs nowhere** (`stale-forged2.json`): literal (d) **0**; revised (d)
  **1**.
- **The regression run.** R2 was re-run from a fresh clone: literal reading exit 0 (`REGRESSION BROKEN`, the defect
  reproduced); revised reading exit 1 (`REGRESSION HOLDS`).

**Counterexample B, H mutated (control s1c; regression file R1).**
- **Mutation.** " It is one of the structural properties developed in Chapter 5 (see Chapter 5)." is appended to
  `papers/Main.md` line 590. That text contains D404's `new_P`; D404 is a ch09 record. D007 is dropped. The
  withdrawal records are unchanged.
- **Exit statuses.** Literal (d): **0** (`ADMITTED d ptr site papers/Main.md:586 … "withdrawn": ["D404", "D405"]`).
  `--simulate`: **0**. Revised (d): **1**.

**Requirement violated.**
- §32.3 item 2 (i): "every ptr site of the rebuilt map has an edit". Main:586 is a frozen ptr site (D007), restored
  by (c1), and it has no edit.
- G1 item 4, quoted in §32: "withdraw D184, D185, D255, D256 and D404–D409". D007 is not withdrawn.
- §1.2's own purpose: "(d) admits only a withdrawn record's site whose new text is in place".

**Scope.**
- (d) as written binds the admission neither to G1's named records nor to the site.
- The input that decides it is unpinned: §32.10 pins `item2i_check.py` but not the withdrawal records.
- At the real H, with the real records, the literal reading admits only the two correct sites, because only D184's
  `new_P` occurs anywhere in `papers/` and `book/`. That is a coincidence of the data, not a property of the rule.
- Counterexample A needs no change to H. It needs only an unvetted record in an unpinned input and a dropped edit.
- At the D007-type sites (the 7 frozen ptr sites whose pointer `PTR` does not match), nothing else mechanical
  catches it.
- An implementation cannot cure this. A correct implementation of the literal text admits it.

**Remedy (exact text).** This is §9 items 1 and 6, plus a tightening that names the records. Replace (d)'s three
bullets with:
- "the site's pin line p has exactly one H counterpart h;
- exactly one of the records D184, D185, D255, D256 and D404–D409 (G1 item 4), read from F's
  `stale-edit-records.json` as pinned in §32.10, has `action` `withdraw`, `file` equal to the site's file, kind `ptr`
  in P's `edits.json`, and `old_P` occurring exactly once in that file at the pin, on line p, with its `new_P` in
  line h and its `old_P` not in line h;
- line h matches neither `edits_check.PTR` nor `edits_check.REPO_PAT`.

The result names that record."

Add `stale-edit-records.json` with its sha256 to §32.10. Measured: the revision admits exactly D184 at ch19:212 and
D185 at FULL:5282 at the real H, and fails s1c, s1d, s1d2, b3, s3 and nowd. Regression files: R1, R2, R3 (the
unique correspondence) and R7.

### D-2. (c1) has two readings with different outcomes (confirmed; a defect of the specification)

- **Counterexample.** None needs constructing: at the unmodified H, the override keyed
  `book/The-Incompleteness-of-Observation-FULL.md:4927` has its anchor on H lines 4829 and 4929.
  - `n1b_eval.py … --c1=strict` lists it (12 sites for (f));
  - `--c1=loose` restores it (11 sites, the proposer's count).

  Both exit 0 here only because the frozen code is `none`. For a ptr override the strict reading fails it and the
  loose reading passes it.
- **Requirement.** The owner's item 7 (no implementer choice), and §32.5's standard (a rule fixed before any run).
- **Scope.** Any override whose anchor occurs more than once at H.
- **Remedy.** §9 item 5, the c1 wording "if the override's anchor occurs on exactly one line of H, and that line maps
  back to p".
- **Regression file.** R8.

### D-3. Pin-keyed classifications outside (c) (confirmed in the text; within N1; not reached at the real H)

- **Counterexample (control rule20b; regression file R4).**
  - **Mutation.** "On a finite representative Step 1 holds, and in general it holds under A1." is inserted as H line
    131 of `papers/Main.md`.
  - **Result.** Rule X-20's `read` key `papers/Main.md:131` codes the line `none`. The literal evaluator exits **0**,
    and the pointer line is listed nowhere. `--simulate` exits **1** (`RESIDUAL papers/Main.md:133 [A1]`), so the
    combined checks catch this `PTR` form.
- **Requirement.** §32.3 item 2 (i) as §1.2 justifies it: (b)–(c) are to remove "exactly these two artifacts" of pin
  numbering. The `read` lists are the same artifact, and they are left in.
- **Scope.** Latent. At the real H, every `read` key and every non-mismatching override lies on the line that maps
  back to its key (`ovcheck.py`).
- **Remedy.** §9 item 5's c3, and the c2 additions.
- **Note on R4.** The expected outcome is stated for an implementation of the revised c3. `n1b_eval.py` does not
  implement c3 and gives 0, as recorded in the file.

### D-4. Paraphrased pointers escape every mandatory mechanical check (confirmed; outside N1)

**Counterexample (controls f3 and f4; regression files R5 and R6).**
- **f3.** " This uses no property of the substratum beyond finiteness." appended to `papers/Main.md` line 598, D008's
  line, outside D008's `old`. This is the wording the plan itself rewrites at D007.
  - item 2 (i) (`n1b_eval.py`): **0**;
  - `edits_check.py --commit <mutation> --simulate` (pinned `1a8cd875…`): **0**, with "residual pointer lines 0 …
    unscoped 0";
  - item 2 (ii) does not list it: it matches no extended criterion-5 pattern (X1–X5, CRIT5).
- **f4.** The same paraphrase put into D008's `new` (", using no property of the substratum beyond finiteness,").
  - item 2 (i): **0**, its clause (a) included;
  - `--commit H --simulate`: **0**;
  - the non-map scans of `--static`: 0 findings.
- **Paired control f2.** The same edit with " under A1" fails `--static`'s identifier rule and `--simulate`.
- **Pointer added in X outside the ledger.** `preserve_check`'s `compare()` catches it, in either wording
  (`papers/Main.md: unauthorized change outside every splice … line 600`). So only f3 and f4 escape.

**Existing requirement violated.** The frozen plan P, §2 "Principles fixed in advance":
- "Finite-only results keep an explicit finite scope";
- "finiteness is worded as the class's scope, never as a condition every OI-compatible substratum must meet".

The same wording at D007 is a ptr site that P's edit list rewrites, from "no property of the substratum beyond
finiteness" to "no property of the constructed finite realization beyond its finiteness". So a residual or
reintroduced instance is a retirement defect of the kind P's edit list exists to correct.

**Which check is responsible.**
- **No preregistered mechanical check.** P §11 items 1, 2 and 7 and §32.3 items 2 (i)–(iii) are bounded by fixed
  pattern families (`PTR`, the extended criterion-5 patterns, the item 7 greps). §32.3 (ii) lists only "extended
  criterion-5 hits".
- **f4 (in an edit's `new`).** By design this falls to the scientific delta review, a mandatory G1 item 5 safeguard,
  which reads every replacement.
- **f3 (in text at the fixed H, outside every splice).** No mandatory check is scoped to it. The site-map
  classification of `a65793a0` covered it only by the reviewer's own initiative (its "broad search").

**Is it realized now?**
- I scanned X = H plus the 432 records (`xscan.py`, `out/xscan.txt`) for a finiteness-premise family that `PTR`,
  CRIT5 and X1–X5 do not match: 17 sentences.
- By my reading of the excerpts, each is one of these, and none states finiteness as a premise of the substratum
  outright:
  - the hypothesis of a named result: Main:772, Substratum:54 and :123, appB:417 and FULL:6098, ch09:106 and
    FULL:2523;
  - a negative: Substratum:216;
  - an interrogative: SM:1394/1400/1402/1406, Juno:243/244, appC:104 and FULL:6263.
- This is a sentence-level reading, not a classification under the method of #1169 comment 7092885251.
- So D-4 is a latent gap in the plan's verification design, not a realized defect at d861cef5. It is not introduced by
  §1.2: the old criterion has it identically.

**Authorization.**
- **Widening `PTR`, CRIT5 or the X patterns** is a pattern change to a frozen checker. Q1 says "No broader exemptions,
  pattern changes or logic changes are authorized", and Q1b authorized three named items only. It needs a new owner
  decision.
- **Widening §32.3 item 2 (ii)'s scope** is a change to "item 2 restated" (G1 item 3), proposed after results are
  known. It strengthens a safeguard rather than relaxing one, but it is outside N1, and it should go to the owner
  with its own text.
- **Neither should be bundled into the N1 adoption.**

**Proposed minimal remedy (owner question, exact text).** Append to §32.3 item 2 (ii): "The reviewer also lists and
so classifies every line of `papers/` and `book/` at X, outside every splice, on which a sentence states or uses
finiteness of the substratum, the universe, $S$ or the total configuration space, whatever its wording, and states
the search used, so that the list does not depend on a pattern family." Each such line not classifiable as one of
the four kinds is a retirement defect under §9 step 3.

Regression files R5 and R6 record the present state (EXPECT 0). They are to be flipped when a remedy is adopted.

### Regression controls (`SP/rv-n1b/regression/`)

Each file is self-contained and has the same embedded runner. `python3 -I <file> <new-empty-dir> [<record-commit>]`
does the following:
- builds a sparse disposable clone (`git init`, alternates, the shallow file, `sparse-checkout` of `papers`, `book`
  and `verification/audits/foundations`);
- extracts the record directory from d861cef5 or from F;
- applies the mutation as a child of H;
- runs `ledger_check build`, the item 2 (i) evaluator (env `N1_EVAL`, options `N1_EVAL_OPTS`) and `edits_check
  --simulate`;
- compares each exit status with `EXPECT`;
- treats a crash or a missing result file as a run failure, never as a verdict.

| File | sha256 |
|---|---|
| `R1-withdrawal-text-at-a-lost-edit.py` | `fb16f355…` |
| `R2-unvetted-withdrawal-record-at-real-H.py` | `4ad23ade…` |
| `R3-withdrawal-correspondence-is-unique.py` | `b364485a…` |
| `R4-read-list-numbering.py` | `db52cc6a…` |
| `R5-paraphrase-pointer-in-a-covered-line.py` | `152606d0…` |
| `R6-paraphrase-pointer-in-an-edit-new.py` | `b0e8dc68…` |
| `R7-pointer-back-at-D185-site.py` | `f2ea853f…` |
| `R8-c1-anchor-on-two-lines.py` | `f508419b…` |

**Execution status, stated as is.**
- **First run.** All eight were run once from fresh sparse clones under `SP/rv-n1b/regruns/`. R2, R2-literal, R3,
  R6 and R8, whose evaluator base is H itself, ran validly with the stated results.
- **Invalid runs.** In R1, R4, R5 and R7, which mutate H, the evaluator crashed (a traceback in `line_map`). The
  runner did not point the evaluator's git reads at the regression clone, so the mutation commit was not found, and
  those exit statuses are void.
- **Fix.** I fixed the runner (`N1B_CLONE`, and crash detection). The fixed files parse.
- **Not re-run.** After the runs the free disk was **791 MB, below the 800 MB limit**, so I stopped and did not
  re-run them.
- **Where the mutated cases stand.** Their counterexamples rest on the valid runs in the review clone: s1c, rule20b,
  f3 and b3 (§2–§4).
- **Still owed.** A re-run of R1, R4, R5 and R7 once disk is available.

## Files (`SP/rv-n1b/`)

**Scripts** (sha256):

| Script | SHA-256 |
|---|---|
| `n1b_eval.py` | `00c5340a…` (final, with the `--d-bound` knob; the runs before E432-bound used the same code without that branch) |
| `common.py` | `425087c2…` |
| `hist.py` | `402c4e33…` |
| `complete.py` | `7ebcb4b8…` |
| `ovcheck.py` | `85fd8f5b…` |
| `ptrcov.py` | `4a56c3cd…` |
| `mk.py` | `02641cfa…` |
| `variants.py` | `32244a89…` |
| `run.sh` | `7c3788db…` |
| `acct.py` | `b405bfcc…` |
| `hidden.py` | `35e6270c…` |
| `xscan.py` | `022e6f0b…` |
| `pc_harness.py` | `b4d0b695…` |

**Outputs:**
- `out/n1b-<id>.json` and `.txt` for every control, with result sha256 prefixes: E `06573095`, a `d8ae45f1`,
  b `574f745c`, b3 `d85c9be2`, c `a07e1d58`, c3 `3d84078a`, s1c `05718d8d`, s1c-bound `1769b8b5`, rule20b
  `a017802e`, E432-bound `4016b05c`;
- `out/M-<id>.json` (each rebuilt map);
- `out/sim-*.txt`, `out/static-f2.txt`, `out/static-f4.txt`, `out/pc-harness.txt`, `out/acct.txt`, `out/mut.json` (the
  mutation commits) and `out-hist.json`.

The disposable clone is kept; nothing was deleted.
