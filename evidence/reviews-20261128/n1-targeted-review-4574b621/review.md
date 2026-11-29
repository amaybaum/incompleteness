# Targeted independent review of the revised N1 specification (owner decision Q5 item 1)

**Reviewer.** A fresh session that did not write the N1 package or its revisions. It did not read `SP/rv-joint/` or
`SP/rv-n1b/`. The work was read-only toward the repository: no push, commit, PR, comment, CI run or GitHub write, and
nothing was deleted. All runs were made in one disposable clone, `SP/rv-n1c/clone`, built by hand (`git init`, an
alternates file pointing at `<repository clone>/.git/objects`, a copy of the shallow file, a sparse checkout of
`papers`, `book` and `verification/audits/foundations`). The clone was reused for every run. The lowest free disk seen
was 1515 MB.

**Authority.** Owner decision Q5, #1477 comment 7252481714 (`amaybaum`, 2026-11-29T07:27:14Z), item 1: "N1 — APPROVED
for targeted independent review before adoption. Review revisions 1–10, resolve all thirteen specification
ambiguities and re-run all eight regression controls. Carry forward unaffected findings. N1 adoption and production
evaluator implementation remain unauthorized until this review is accepted."

**Bound to:**
- **Inputs.** `tools/a1-evidence-reviews-20261128` at `fd8ab1be16e058b33893167d8211d73dedfd0099`, under
  `evidence/reviews-20261128/`:
  - `n1-package-a65793a0.md` (§1.2);
  - `n1-independent-review-d861cef5/review.md` (§7, §9, §10);
  - `regression/R1–R8`.
- **Candidate.** `research/a1exit-amendment-prep-20261128` at `4574b621a50edaa357a9cf5aaaa70946c7e665c7`, per the
  coordinator's rebinding.
  - `git diff e2f1db20 4574b621` touches only `g1/S32-PROPOSED.md` and `g1/PREREG-s32.diff`. It appends Q5 item 2 to
    §32.3 item 2 (ii) and adds Q5 to §32.8's owner-records row.
  - §32.3 (i), the checkers, `edits.json`, `ledger.json` and `stale-edit-records.json` are unchanged.
  - `edits.json` is `84195977…` (432 records), `edits_check.py` is `1a8cd875…` (equal to its §32.10 pin), and
    `stale-edit-records.json` is `1afb334a9f516081caefdc9658ca7d70d32cb87b60746d96cfac28bfcc69f535`.
- **Commits.**
  - H = `feca0cd4368d8845ea9570f77844df19098b81d8`;
  - P = `4c79be642ca631573f06b444903be75ec4f5e2b6`;
  - the ledger pin `e837e3dbaa605efc867a213f3345cee14c36d8f5`.
- **Maps.**
  - the frozen site map is `a1exit-ledger-20261120/sitemap.json` at H: 697 sites, 194 ptr, P0 ids unique;
  - the rebuilt map M at H is `9eccbcf8ac960b0289c921a124e610a73ecded651caebb0c85592ca5fa0bbccf`, reproduced.
- **Historical.** `a65793a063d33f2575870bdb3d341d1199a99475`, whose FAIL stays recorded.

## Verdict

- **Revisions 1–10 as written: REVISE.**
  - Revision 5's new c3, the remedy for D-3, does not close D-3. Under its text, R4 passes item 2 (i) (exit 0, measured).
  - Revision 1's text is garbled: the replacement for "the withdrawal records" runs into "P's `edits.json`".
  - Revisions 3 and 7 leave ambiguities 9 and 11 partly open.
- **The assembled text in `revised-spec.md` (revisions 1–10 with corrections R-A to R-E): ACCEPT, for the owner's
  adoption decision.** It resolves all thirteen ambiguities without discretion. An evaluator written from it alone
  gives the expected exit status in all eight regression controls, in both paired positives and in three further
  negatives. At the real H it gives exactly the dispositions of the earlier review: 194 ptr pin lines, 192 with an
  edit, and two (d) admissions, ch19:212 to D184 alone and FULL:5282 to D185 alone. No new finding fails, and the
  same 12 sites are listed for (f).

The corrections R-A to R-E change no disposition at the real H. The result entries of the evaluator before and after
R-A are identical at E432.

## 1. Per-revision table

| Rev | Subject | Correct | Minimal | Side effects | Decision |
|---|---|---|---|---|---|
| 1 | inputs: the pin commit; the withdrawal records; P's `edits.json` | yes in intent | yes | none | **replace text** (R-B): the inputs are given as a list; P's `edits.json` gets its path; "pinned in §32.10" attaches to `stale-edit-records.json` only |
| 2 | exit covers (a)–(e); (f) separately | yes | yes | none | accept |
| 3 | (a): named functions, no printed output, `--static` exit recorded | yes | yes | none | **accept with addition** (R-C): fix `lean_check`'s `read` argument as `git show <drafting_base>:<path>`, and require `drafting_base` = H. Without that, the lean scan's input was unspecified |
| 4 | (b): unmapped key (H, h); merge fails | yes | yes | none at the real H, where there are no merges and no unmapped ptr site | accept, with "A ptr site of M with no line fails item 2" added (R-E); no such site exists at the real H |
| 5-K | K is the override's own key; an override not keyed by a line fails | yes | yes | none: all 135 overrides are line keys | accept, stated once as a general sentence of (c) |
| 5-c1 | the strict reading; no frozen site at p fails | yes | yes | FULL:4927 listed, not restored (R8) | **accept with R-A**: "maps back to p" becomes "corresponds to p" (the unique H counterpart). The "no frozen site" test is moved before the branch, so it applies to both outcomes (R-E) |
| 5-c2 | the receiver by `p0_id`; new and p2-census receivers; extra | yes | yes | none at the real H | **accept with R-A** ("corresponds") and with "no frozen site with that `p0_id`: fails" (R-E) |
| 5-c3 | pin-keyed overrides and `read` lists | **no**: `edits_check.line_map` is many-to-one in a `replace` block, so an inserted line maps back to the key it displaces. R4's inserted pointer line H Main:131 maps back to pin 131, and so does the displaced line H:132. c3 as written is satisfied, and the evaluator exits 0 | yes | – | **replace** (R-A): the site's H line must *correspond to* the key, that is, map back to it and be its only H counterpart. R4 then fails at c3 Main:131 (exit 1). The real H is unchanged: no c3 entry arises there |
| 6 | (d) bound to G1's named records, the file, P's kind, `old_P` on p, `new_P` in h | yes | yes | D404–D409 are absent from P's `edits.json`, so they can never be admitted. That is conservative, and no finding at their sites arises at the real H | accept; it is stated as one list of conditions |
| 7 | (e): the span of an `old` located once | yes in intent | yes | none | **replace text** (R-D): "any record of F's `edits.json`, of any kind", with `old_step2` included and the span defined. An `old` not located once covers nothing |
| 8 | (f): re-derive conditions; fifth category | yes | yes | none | **accept with definition** (R-E): the fifth category is defined with Q5 item 2's wording. "Confirm" is defined as re-deriving each condition with the object ids and lines recorded, and, for (d), confirming the stale record's recorded withdrawal reason at h. The pass sentence lists the three requirements |
| 9 | §32.10 pins `stale-edit-records.json` | yes | yes | none | accept; sha256 `1afb334a…` (unchanged at 4574b621) |
| 10 | the package's §3 "Limit" | yes | yes | – | **accept, updated** for Q5 item 2: paraphrases outside every splice now fall to the appended item 2 (ii) classification, and those in an edit's `new` to the delta review |

**R-E, the definitions block.** It defines these terms: site, key, ptr site, frozen code, L_f (with its direction),
maps back, unmapped, H counterpart, corresponds, carries, pointer pattern, located once, span, and listed for (f).

## 2. Per-ambiguity table (review §7)

| # | Ambiguity | Resolved by revs 1–10? | Resolution in `revised-spec.md` |
|---|---|---|---|
| 1 | "K a pin line p"; overrides keyed by `p0_id` | yes (rev 5-K) | K is the override's own key; a non-line key fails item 2 |
| 2 | c1 strict or loose | yes (rev 5-c1) | strict, with "corresponds" (R-A) |
| 3 | c1: no frozen site at p | yes (rev 5-c1) | fails, placed before both branches (R-E) |
| 4 | c2: "P0 site" undefined; new and p2-census receivers | yes (rev 5-c2) | by `p0_id`; s0 missing fails (R-E); "corresponds" (R-A) |
| 5 | (b): unmapped key; silent merge | yes (rev 4) | (f, H, h) keys; a merge fails; a lineless ptr site fails (R-E) |
| 6 | `read` lists and non-mismatching overrides | **no**: rev 5-c3 lets R4 through | c3 with "corresponds" (R-A); R4 fails |
| 7 | (d): which file; how a withdrawal is identified; the new text; the binding | yes (revs 1, 6, 9) | the input list is explicit (R-B); the conditions are one list |
| 8 | (d): pointer-free narrower than ptr | yes for item 2 (i)'s scope: the bound `old_P` absence closes the D007 kind. A *paraphrase* added at h is outside every pattern family; it falls to (f)'s confirmation of the withdrawal reason at h and to Q5's item 2 (ii) classification (h lies outside every splice) | no further text needed |
| 9 | (e): containment or span; every edit or ptr only | partly (rev 7: span; kind not stated) | any record of any kind; `old_step2`; span defined; an unlocated `old` covers nothing (R-D) |
| 10 | the exit sentence against (f) | yes (rev 2) | – |
| 11 | (a): how the scans are obtained; `--static` exit | partly (rev 3; `lean_check`'s reader unspecified) | the reader is fixed; `drafting_base` = H required (R-C) |
| 12 | the pin commit | yes (rev 1) | – |
| 13 | (f): "confirms"; categories that do not fit | partly (rev 8; fifth category undefined, "confirms" vague) | both defined (R-E) |

No clause leaves a discretionary exemption. (f) is a classification by a fixed method, and a failure to classify fails
item 2. The only reviewer judgement left is the classification itself and the confirmation of a recorded withdrawal
reason; both fail closed.

## 3. Regression controls and paired positives

**Method.**
- **Evaluator.** `scripts/n1c_eval.py`, sha256 `9d08da7eac72061cc1b57acc77a6bde7fc393499971e55bec2053451b648ed46`, is
  written from `revised-spec.md` alone.
- **First pass.** It used `scripts/n1c_eval.v1.py` (`227a2868…`), which implements revisions 1–10 literally:
  "maps back", no uniqueness. R4 broke there, which is the evidence for R-A.
- **Runner.** `scripts/run.py` (`02a71545…`) mirrors the R-file runner:
  - the record directory comes from the candidate 4574b621;
  - the mutation is a single-parent child of H;
  - `ledger_check build` runs on the mutated tree;
  - then the evaluator runs, then `edits_check --commit <base> --simulate`;
  - a crash or a missing result file is a failure.

  It differs in three ways: one clone is reused (`checkout -f H` around each run), the record source is 4574b621, and
  `N1_EVAL_OPTS` knobs are ignored.
- **Mutations.** Each is the R-file's own `MUTATION`, `EDIT_LIST` and `STALE`, extracted verbatim from the committed
  file at `fd8ab1be`.
- **Outputs.** `runs2/<id>/`. All exits were read from `summary.json`.

| id | case | expected (item 2 (i) / simulate) | actual exit | deciding finding | result sha256 (16) |
|---|---|---|---|---|---|
| R1 | D007 dropped; D404's `new_P` appended to Main:590 | 1 / 0 | **1 / 0** | `d ptr site papers/Main.md:586 has no edit`: h 590, records [] (no named record of that file) | `dbb40fa2ff5a3554` |
| R2 | real H; D007 dropped; forged withdrawal record D007 | 1 / 0 | **1 / 0** | the same finding, records []: the forged record's id D007 is not one of G1's named records (and its `old_P` is still on line h) | `d95e274b19ababff` |
| R3 | real H, 432 records | 0 / 0 | **0 / 0** | admitted: ch19:212 to **D184** only; FULL:5282 (h 5284) to **D185** only | `9de51b8c033fdb60` |
| R4 | pointer line inserted as H Main:131 (X-20 `read` key) | 1 / 1 | **1 / 1** (literal revs 1–10: **0** / 1) | `c3 papers/Main.md:131`: `new_site_rules` read list; H:131 maps back to 131 but is not its only counterpart (132 also maps to 131); the line matches `\bA1\b`. simulate: `RESIDUAL papers/Main.md:133 [A1]` | `5345a6bfa250f06a` |
| R5 | paraphrase appended to Main:598 (D-4) | 0 / 0, the present state | **0 / 0** | none: no mechanical check fails. Under Q5 item 2 the line is outside every splice, so the appended item 2 (ii) classification must list it (non-mechanical) | `e9e74fc5df22c203` |
| R6 | paraphrase in D008's `new` (D-4) | 0 / 0, the present state | **0 / 0** | none: (a)'s scans report 0, and the result equals E432's. Inside a splice, so it falls to the delta review | `9de51b8c033fdb60` |
| R7 | FULL:5284 with D185's new text plus " The class is finite under A1." | 1 / 1 | **1 / 1** | `d ptr site …FULL.md:5282 has no edit`: h 5284, records [D185], pointer_free false. simulate: `RESIDUAL …FULL.md:5286 [A1]` | `5dce5ecc9ee96ab9` |
| R8 | real H; FULL:4927 anchor on H:4829 and H:4929 | 0 / – | **0** | `c1 …FULL.md:4927` **LIST** (not restored); frozen code none | `9de51b8c033fdb60` |
| E432 | paired positive: unmodified candidate, 432 records | 0 / 0 | **0 / 0** | none failing; 194 ptr pin lines, 192 with an edit, 2 (d) admissions, 12 listed (5 c1, 7 e); restorations as in the earlier review (Main:586 and FULL:6265 by c1, FULL:6263 by c2, Main:732 by c1) | `9de51b8c033fdb60` |
| DPOS | paired positive: pure renumbering (3 blank lines at the top of Main) | 0 / 0 | **0 / 0** | none failing; 14 listed (5 c1, 9 e); the same 2 admissions; decided per site | `4b6c1f96c7212b9f` |
| E427 | applicability: 427 records (432 minus D438–D442) | 0 / – | **0** | result byte-identical to E432 | `9de51b8c033fdb60` |
| X-anchor | the override anchor on Main:590 changed | 1 | **1** | `c1 papers/Main.md:586` FAIL (anchor on no line, frozen ptr); `d D007: declared site … not a ptr site` | `93289626048a2441` |
| X-drop205 | D205 dropped | 1 | **1** | `a mirror_parity D204 … no FULL mirror`; `d ptr site …FULL.md:6263 has no edit` (restored by c2) | `5216d8c20e23ceda` |
| X-newptr | a new "finiteness posit A1" line at the end of GR | 1 | **1** | `e papers/GR.md:1052` pointer pattern, covered by no edit | `1f7b49b8df55d3cb` |

All eight R controls, both paired positives, E427 and the three further negatives give the expected exit status. None
crashed.

**State of R1, R4, R5 and R7.** The earlier review recorded their runs as void because of its runner bug. They now
have valid runs: the runner here reads every git object from the one clone in which the mutation commit exists.

**R2 under the revised (d).** It fails, as required.

**R5 and R6.** They record the present state: exit 0 on every mechanical check. Q5 item 2's appended item 2 (ii) text
(in 4574b621's `S32-PROPOSED.md`) is a non-author classification, not a mechanical check, so their EXPECT is unchanged.
The owner has designated no mechanical check to flip.

**The committed R files.** Their bytes differ from the sha256 values in the earlier review's table (for example, R1 is
`9cc62afb…` at `fd8ab1be`, against the `fb16f355…` listed). The committed copies carry path placeholders. The mutation
definitions used here are the committed ones.

**Extra observation O-1 (not adopted into the text).** I also ran the evaluator with an additional completeness clause:
every frozen ptr site must be a ptr pin line of the map of (b)–(c). E432, DPOS and the R controls in `runs/` (first
pass) gave the same exits: at the real H the frozen ptr set equals the re-keyed and restored set. Because H is fixed,
a frozen ptr site can only vanish from M by a change of H itself. The clause adds no protection at the final
candidate, so it is left out under the minimality rule. The owner may add it.

## 4. Findings carried forward from the earlier review, unaffected

| Finding (earlier review) | Carried forward | Why it is unaffected |
|---|---|---|
| §6 accounting: 53 = rebuilt 51 (48 numbering + 2 dropped overrides D007, D209 + 1 withdrawal ch19:212) + frozen 2 (ch19:212, FULL:5282), 0 unexplained | yes | it is a property of the old criterion's runs on M, the frozen map and `edits.json`. All three are byte-identical here: M `9eccbcf8…` reproduced, `edits.json` `84195977…`, the frozen map at H. No revision changes the old criterion |
| §6 the five dispositions (D007 c1, D209 c1, D205 c2, D184 d, D185 d) | yes, re-derived | E432 here: Main:586 and FULL:6265 restored by c1, FULL:6263 by c2 (receiver FULL:6262 at H:6265 → 6263), D184 and D185 admitted, each uniquely bound |
| §1 completeness at the real H: re-keyed plus restored = the frozen 194 ptr sites | yes, re-measured | 194 ptr pin lines in E432; O-1 confirms that the frozen set is included |
| §5 count independence | yes | `n1c_eval.py` contains no expected count; the spec's "exactly one" tests are uniqueness tests. DPOS (14 listed) and E432 (12) are decided per site; E427 and E432 give byte-identical results |
| §3 detection the old criterion lacked (D185's site masked by D187; D205 masked) | yes | R7 and X-drop205 fail on the correct pin sites here; the old criterion's masking depends only on M and the edits, which are unchanged |
| §4 combined coverage for PTR pointers (`--simulate` catches PTR forms in covered lines, `--static`'s identifier rule catches them in `new`, `preserve_check` catches them outside the ledger) | yes | the checkers are unchanged (pins equal at 4574b621); `--simulate` here gives `RESIDUAL` for R4 and R7 as before. The `preserve_check` part was not re-run, since the checker and H are unchanged |
| §4 / D-4: paraphrase pointers escape every mandatory mechanical check | yes, with its present state updated | R5 and R6 exit 0 on every mechanical check, as before. Since Q5 item 2 (commit 4574b621), paraphrases outside every splice fall to the appended item 2 (ii) classification; those in an edit's `new` fall to the delta review. Revision 10's text reflects this |
| D-2 (c1 two readings) and D-1 (d unsound as written) | yes, closed by the text | R8 lists FULL:4927, and R1 and R2 fail |
| D-3 (pin-keyed classifications) | **affected**: revision 5's c3 does not close it | R-A closes it (R4) |

## 5. Correction, not accommodation

- **The old criterion is defective by construction.** It compares an H-numbered map with pin-numbered edits and keys,
  so at the real H 48 of its 51 findings are numbering findings. It also misses R7's re-introduced pointer, because
  D187 masks D185's site. The revised rule removes exactly the numbering and override-key artifacts, using
  independent facts fixed before any measurement:
  - `line_map`;
  - the override's own anchor;
  - the frozen codes;
  - G1 item 4's list of withdrawn records, which the owner adopted before these runs.
- **The new corrections all tighten the rule.** R-A–R-E admit nothing that revisions 1–10 rejected. R-A makes R4 fail,
  where the revision text let it pass. At the real H, no disposition changes.
- **The rule is not fitted to the outcome.** The rule's admissions at the real H are the two G1-withdrawn sites, each
  bound to one record by conditions (file, P kind, `old_P` on the pin line, `new_P` in place) that do not mention the
  outcome. No clause depends on a count. The revised rule does not accommodate the failed result.
- **Scope.** The text applies only to the final-candidate run on a plan commit F that carries it, with
  `item2i_check.py` and `stale-edit-records.json` pinned in §32.10. It contains no statement converting the FAIL
  recorded at `a65793a063d33f2575870bdb3d341d1199a99475` into a pass, and that FAIL stays recorded.
- **What remains unauthorized.** N1 adoption and the production evaluator remain unauthorized until this review is
  accepted (Q5 item 1). `n1c_eval.py` is a scratch reviewer's evaluator, not `item2i_check.py`.

## 6. Files (`SP/rv-n1c/`)

- **Deliverables.**
  - `revised-spec.md`, sha256 `d7a636aba3b76a74aaa6977a9855df8d9ec4be4879e0994b0c93891a3d0b6a99`;
  - `review.md` (this file): its sha256 cannot be stated inside itself, and is given in the hand-off report.
- **Scripts.**
  - `scripts/n1c_eval.py` `9d08da7e…`;
  - `scripts/n1c_eval.v1.py` `227a2868…` (the literal revisions 1–10, kept for the R4 evidence);
  - `scripts/run.py` `02a71545…`.
- **Controls.** `ctl/R*.full.py` are the committed R files as read at `fd8ab1be`. `ctl/R*.py` are their headers.
  `ctl/E432.py`, `DPOS.py`, `E427.py` and `X-*.py` are the positives and extra negatives.
- **Runs.**
  - `runs2/<id>/`: the final pass with `--no-frozen-complete`, holding `M.json`, `item2i.json`, `item2i.txt`,
    `simulate.txt`, `base.txt` and `summary.json`;
  - `runs/<id>/`: the first pass, with the v1 evaluator and O-1 on.
- **Source copies.** `src/`.
- **Clone.** `clone/` is kept; nothing was deleted.
