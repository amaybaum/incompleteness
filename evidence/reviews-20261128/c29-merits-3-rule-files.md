# Independent merits review (C-29): dr-deny-v1, resid-v1, register-infinity-params-v1

Reviewer: an independent reviewer agent started with a fresh context. I wrote none of the reviewed files, and the
review was read-only: no commits, pushes, GitHub writes, dispatches or suite runs, and no review-record files were
created. Authority: owner decision C-29 (amaybaum, 2026-11-26T07:05:39Z, #1169 comment 7185092393, item 1).

Objects read:
- PR #1577 draft head `9104bc5e910a0a5b98154f4e1b5cc3abe4d17b6c`: the three rule files, `rep/control-instance.json`,
  `controls.json`, `REVIEW-INVENTORY-C29.md`, `IMPLEMENTATION-PLAN-r6.md`, DESIGN-r6.md with its amendments, and
  `tools/ledger_coverage/` (engine `rules.py`, `profiles.py`, `peredit.py`, `cli.py`, `util.py`).
- `inputs/edits_check.py`, blob `1153e039d7223742de56a54ed201e8358324c742`. This is the same blob at P
  `4c79be642ca631573f06b444903be75ec4f5e2b6` and at `3e73633308bdef99f65f6117733aaf86097c7b22`.
- Role and corpus commits:
  - H `53c6601a10419b6b333cc992474272501ab542af` (on main);
  - T1′ `14ac71b4b0a0c0aa2d7068d6799a73f474097060` (not on main);
  - main `feca0cd4368d8845ea9570f77844df19098b81d8`.
- The preserved staged configuration on `records/a1-retirement-preservation-20261124`, used for comparison only.
- The earlier C-29 reviews, #1577 comments 7185870548, 7187883838 and 7193445777.

Method: I extracted the tool at the head and ran its own `rules.lint_rule`, `peredit.lint_params`,
`peredit.check_examples`, `profiles.load_profile`/`pattern_hash` and splitter v2 (`util.sentences_of`) from scratch
scripts. I also ran P's own `static_new` on the same inputs. Corpus scans cover `papers/*.md` and `book/*.md`, at the
line and sentence levels each rule declares. The scripts are in the review folder (`check.py` to `check6.py`).

## Identities and pins (all three files)

| File | sha256 at head | Pin in `rep/control-instance.json` | Git blob (head = main) |
|---|---|---|---|
| `rules/dr-deny-v1.json` | `daf3a8e2…cec6ae` | `rules[1]` and the DR-1/3/4/5 profile sources: equal | `3f06edff…` |
| `rules/resid-v1.json` | `7aa14122…aac221` | `rules[2]` and the `resid` profile source: equal | `ba1cc911…` |
| `rules/register-infinity-params-v1.json` | `05149ba6…bc509f` | `rules[3]`: equal | `229877fd…` |

- Each profile's `pattern_sha256` recomputes exactly from its JSON pointer: DR-1 `/rules/0/patterns`, DR-3 `/rules/1`,
  DR-4 `/rules/2`, DR-5 `/rules/3` and resid `/rules/0/patterns`. Each profile's `combine` and `levels` equal the
  rule's own values.
- The `register`, `register-caps` and `infinity` profile hashes recompute from `edits_check.py`.
- The inventory's sha256 values for the three files are correct. Each file is byte-identical on main.
- Schema: all three are `oi-term-rules/2`, have `supersedes: null` and carry a top-level `record_id` (`a1-deny-v1`,
  `a1-resid-v1`, `a1-register-infinity-params-v1`). Every rule carries the fields R6.RULE.3 requires (deny), or the
  pattern or params field set the tool requires.

## 1. `rules/dr-deny-v1.json`: verdict ACCEPT-WITH-NITS

**What it does.** It holds four deny rules, each FAIL `deny-match` on a tree line or sentence. They are evaluated on
every tree except E and H (R6.PROF.4), with scope `all-corpus` (R6.RULE.3).

| Rule | What it denies | Units |
|---|---|---|
| DR-1 | (a) the cardinal or ordinal six or seven before "structural" or "substratum" plus a posit noun; (b) "six … structural properties of the substratum"; (c) the label range A1–A6 in dash, "through", "to", TeX-dash and ellipsis spellings | line and sentence |
| DR-3 | two-part: a posit noun (count part) plus a tail naming finiteness after "including", "among", "one of which", "namely" and similar | sentence |
| DR-4 | the retired posit entry: "(A1)", "posit A1", or "A1 (" or "A1:", followed within 60 characters (crossing one period, then 80 more) by "finit…", "configuration space" or "substratum" | line and sentence |
| DR-5 | "fourteen" or "14" within 40 characters of items, posits, entries, premises or assumptions | line and sentence |

**Governing requirements:** R6.DENY.1, .3, .5 and .6; R6.RULE.1, .3 and .10; R6.REC.6, .7, .13 and .14; R6.PROF.4;
R6.PUR.8 and .9.

**Merits.**

Lint: the tool's `lint_rule` passes all four rules.
- Every positive example matches and no negative example matches.
- Every countercontrol is a real line at H and matches the alternative it names:
  - FULL:6504 and glossary:13 ("sixth of the framework's structural assumptions A1–A6", alternative a);
  - ch09:104 ("six structural properties of the substratum", alternative b);
  - FULL:718 ("A1–A6", alternative c);
  - Substratum:92 ("(A1) **Finiteness.** The configuration space $S$ is finite", DR-4);
  - Main:736 ("Fourteen items", DR-5).
- DR-3's witness is the sentence at line 37 of AGENTS.md at H (sha256 `d87acac5…`, as `controls.json` pins it):
  "…including total finiteness (A1)…". It satisfies both parts.

Corpus behaviour:
- At H: 190 hits (DR-1 132, DR-4 56, DR-5 2).
- At main: 186 hits. I classified every distinct match text at main, and each is a retired form:
  - DR-1c "A1–A6", 116 hits;
  - "six structural assumptions", "Six structural axioms" and "sixth of … structural assumptions";
  - "A1 (finiteness", "(A1) Finiteness", "posit A1 … finite", "A1 (finite substratum)";
  - "Fourteen items".
- H..main: DR-4 gains two hits, the corrected ch09/FULL Level G2 line, which still carries "A1 (finite substratum)"
  and is a retired form. DR-1b loses its ch09/FULL hit through the owner-approved correction.
- At T1′: zero hits from all four rules. So no surviving text of the retirement candidate is denied.
- The anomaly-condition labels "(A1) SU(3)^3 anomaly …" and "(A1) is automatically satisfied …" (FULL, appendix-b)
  stay unmatched. The surviving labels "A2–A6", "A3–A6" and "A4–A6" at T1′ (86 occurrences) are not matched by DR-1c.

Purpose and design:
- The four rules close the forms R6.DENY.5 names, with DR-1d and DR-2 absent (retired, sec. 33).
- The residuals of R6.PUR.8 and R6.PUR.9 behave as documented: V4 and V27 pass, and the "six posits of the
  substratum" class passes.
- Bare "A1" in prose ("finite under A1", "Posit A1 plays …"; 97 lines at main) is not denied. It is left to the
  `ptr` and `p0-core` review profiles, consistent with R6.PUR.8.

**Nits.** None changes a result at T1′ or main. Each is a latent over-match (fail-closed) or under-match.

- **N1 (most material).** DR-3's tail has no word boundary at its start. As a result, "one of which" matches inside
  "none of which", so "the five structural properties, none of which is finiteness" is denied. That sentence is a
  plausible legitimate post-retirement statement.
  - The bare `finiteness\b` tail alternative also makes the specific alternatives redundant. It denies conditional
    statements that the retirement leaves legitimate (finiteness stays an open hypothesis), for example "The premises
    of Lemma 2, including finiteness of the bath, are stated in §3" and "Its axioms include finiteness of the Hilbert
    space dimension". Verified with the rule's own regexes.
  - If corrected, the correction is a new record (R6.REC.12). A changed pattern is a deny-rule widening and needs a
    widening review (R6.REC.13).
- **N2.** DR-5 denies any "14 items" or "fourteen entries" within 40 characters, whatever the subject (for example
  "the 14 items of Table 2"). It has no instance at T1′ or main.
- **N3.** DR-1c's positive example "(A1)–(A6)" coincides with the anomaly-condition label set "(A1)…(A6)". An added
  range reference to the anomaly conditions would be denied. It has no instance in the corpus.
- **N4 (under-match).** DR-1c does not catch "A1…A6" without a comma, "A1 − A6" with U+2212, or partial ranges
  starting at A1. One such range, "A1–A2", is at H and main and is retired at T1′. The `ptr` profile still makes
  these REVIEW.
- **N5.** The `reason` fields cite design v6.0e sections ("sec. 6.4", "sec. 11 note 1"), not r6 sections. In r6,
  sec. 11 is "Records".
- **N6.** The immutable `status` field reads "UNREVIEWED DRAFT … no independent review … exist". Once a review record
  exists, that sentence is false and cannot be edited (R6.REC.12). Accepting it as a dated statement is an owner
  choice.
- **N7.** `author` is the role string `implementation-writer-20261123`, not a GitHub login. R6.RECON.29's
  identity-string encoding is scoped to the reconciliation-route kinds, so this is not a schema failure of
  `oi-term-rules/2`. The `reviewer` of the review record must still differ from it.
- **N8.** `recorded_at` `14ac71b4` (T1′) is not reachable from main. Deny rules carry no fingerprints, so the field
  has no functional role here.

**Per item:**

| Item | Verdict | Note |
|---|---|---|
| DR-1 | accept | N3, N4 |
| DR-3 | accept | N1, which should be corrected by supersession |
| DR-4 | accept | |
| DR-5 | accept | N2 |

## 2. `rules/resid-v1.json`: verdict ACCEPT-WITH-NITS

**What it does.** It holds one review-profile rule, `resid`, of kind `review-pattern`, with alternatives resid-a,
resid-b and resid-c, combined `any`, at line level. A match adds REVIEW_REQUIRED and can never pass or remove an item
(R6.DENY.4). It is meant for added text (R6.PROF.3).
- resid-a: a posit noun (posit, premise, axiom, assumption, hypothesis) within 60 characters of "finit…", in either
  order; or a state-space noun followed by "is finite" or a similar copula.
- resid-b: "finite set", with at most one word between; or "substratum", "universe" or "world" followed within 40
  characters by a copula, an optional article, at most one word and "finite".
- resid-c: "finite number" or "finite count" of states, configurations, elements, points or sites.

**Governing requirements:** R6.PROF.3; R6.DENY.1, .4 and .5; R6.PUR.8 (the informative class list) and .9;
R6.REC.6 and .7; owner decision 3 (V15 REVIEW through resid).

**Merits.**
- The tool's lint passes. All 8 positive examples match: a 2, b 5, c 1. None of the 3 negative examples matches;
  they are exactly R6.PUR.9's V4 and V27 texts and R6.PUR.8's "the six posits of the substratum".
- The three alternatives implement the five classes R6.PUR.8 lists, one for one.
- On the lines added H..T1′ (`git diff -U0`, 253 lines), resid fires on 45. This is REVIEW load on newly written
  finiteness wording, as intended.
- The `resid` profile is declared with kind `review`, so it cannot pass or remove an item.

**Nits:**
- **N1.** The `reason` cites v6.0e sections ("design sec. 6.6, widened in v5", "sec. 1, sec. 15 items 2 and 3").
- **N2.** The `status` and `author` fields carry the same issues as dr-deny N6 and N7.

**Finding outside the file** (it affects how the file is applied; see sec. 5):
- `rep/control-instance.json` declares the `resid` profile `applies_to: "tree"`.
- R6.PROF.3 requires `applies_to: added-text`. The tool's own RT-D check (`a1_controls.rt_d_repo_overlap`) refuses a
  configuration whose `resid` is not `added-text`.
- The preserved staged configuration had `added-text`.
- Applied to the whole tree, resid gives 186 REVIEW hits at T1′ and 214 at main.

**Per item:** `resid`: accept.

## 3. `rules/register-infinity-params-v1.json`: verdict ACCEPT-WITH-NITS

**What it does.** One `params` rule supplies the non-extractable parameters of the per-edit unit of items 5 and 6
(R6.PROF.5 to R6.PROF.7 and R6.PROF.10):
- profile names `register`, `register-caps` and `infinity`;
- `caps_kinds` `ptr`, `consistency` and `handoff`;
- `old_rewrite` `\bA1\b(?: \(finiteness\))?` → "finiteness";
- `key_normalize` `[\s*_]+`, and the key rule `finiteness\b.*\bfails` → "finiteness fails";
- splitter `(?<=[.;:?])\s+`, and `pairs_key` `new_step2`.

**Governing requirements:** R6.PROF.5 to .7, .10 and .12; R6.REC.6 and .7; row PROF-PARAMS-LINT; S11-5, S11-6 and
S11-56.

**Merits.**
- `peredit.lint_params` against `edits_check.py` passes. Each value equals the literal in P's `static_new` and
  `inf_key`, and the splitter equals the argument extracted from P's `sentences`. `check_examples` passes.
- P's `static_new` gives exactly the stated counts on the 4 positive examples and zero on the 4 negative examples.
- On P's 401-edit `edits.json` (and the byte-identical `rep/edits.json`), P and the tool both give 0/0/0 findings.
- Because that comparison is vacuous, I also ran a differential test: 6000 random (old, new) pairs of H corpus lines,
  with injected triggers, across five edit kinds. 3548 pairs give findings, and there are 0 differences between P's
  `static_new` and the tool's `Unit.pair` in the register, caps and infinity results.
- The parameters therefore reproduce P's per-edit semantics on everything tested.

**Nits:**
- **N1.** The rule's `lint.checker` field (P's path at `4c79be64`, a commit not on main) is not read by the tool. The
  tool lints against the ledger adapter's companion with `role: "checker"` (`cli.py`, `checker()`).
  `rep/control-instance.json` has no such companion (only `edits`), although the preserved staged configuration had
  one. Under the template, the lint therefore returns "no checker source to lint against" and the file is
  `record-invalid` whatever its review (sec. 5).
- **N2.** No example exercises `pairs_key` (a second pair) or the "(finiteness)" suffix of `old_rewrite`. No current
  edit carries `new_step2`.
- **N3.** The file was edited in place once before landing: `380e7d69b` to `f9d6f53e1` (2026-11-23, 8 minutes apart)
  renamed the `profiles` keys. The reviewed blob is the final one, on main. R6.REC.12 says nothing is edited in place;
  this edit predates any review.
- **N4.** The `status` and `author` fields carry the same issues as dr-deny N6 and N7.
- **N5.** Condition P1 of the first merits review stands: re-lint if the checker the configuration pins at F differs.

**Per item:** `register-infinity-params`: accept.

## 4. What a conforming review record must contain (not written)

Each file needs its own `oi-review-record/1`, under R6.REC.2, R6.REC.6 and R6.RECON.31 (amendment 6). Its fields:
- `schema`: "oi-review-record/1". `kind` is absent or "review"; there is no widening, since `supersedes` is null.
- `reviewer`: a GitHub login (R6.RECON.29 identity string). It must not equal the record's `author`
  "implementation-writer-20261123" after trimming and case folding, and it must not be a run, check, Issue or URL.
- `reviewed`: `{path, blob_sha256}`, exactly:
  - `verification/audits/foundations/ledger-coverage-tool-20261123/rules/dr-deny-v1.json`,
    `daf3a8e231ace391f0037447d1266d1255df8dc015baaaa601fcc79b63cec6ae`;
  - `…/rules/resid-v1.json`, `7aa1412206f7bf5fec1d3573d76e1b91c0f6bc8f67704a1dcb75344d09aac221`;
  - `…/rules/register-infinity-params-v1.json`,
    `05149ba694dd4017ad27dd60c02810403ec7351036776bea212768ba9ebc509f`.
- `method`: a non-empty statement of how each item was re-derived, naming at least one full 40-character object id
  read (for example the commits listed above). A citation only of a passing tool run is invalid.
- `verdicts`: exactly one entry per item id, no duplicates and no other ids. Each entry is `{item, verdict, reason}`.
  - dr-deny: DR-1, DR-3, DR-4, DR-5;
  - resid: `resid`;
  - params: `register-infinity-params`.
  - Every verdict must be `accept` for the record to pass lint. `reason` is required in every entry.
- `dissent`: optional.
- The record must be an immutable file that the configuration at F references by `{path, blob_sha256}` (R6.REC.4).
- Any second review naming the same blob must also accept every item (R6.REC.6, amendment 6).

Can this text serve as its content? Yes for `method` and the per-item `verdict` and `reason`: the verdicts above are
accept, and the nits can stand in the reasons. Two limits apply:
- I have no GitHub login of my own. The `reviewer` value must name a real login truthfully, and the record must state
  that the review was done by an agent with a fresh context on that person's behalf. Recording another person's or
  role's identity would make it nominal.
- If the owner wants DR-3 N1 corrected first, the review should name the superseding blob instead.

## 5. Recovery of the affected rows, and the 18 to 50 status-not-allowed findings

**Why the rows fail.** C-29 part 1 (`535273b6a`, `cli.py`) lints the configuration's rule files in harness mode.
- A rule file without a review record is `record-invalid`, and `rule_files()` drops its allow rules.
- `find_params` then sees no admitted params rule, and `peredit.evaluate` fails closed (`deny-match`, "no admitted
  register-infinity-params rule").
- The commit message measured this as 14 of 47 A1 conformance rows going from PASS to FAIL (WB1-WB3, WB5-WB9,
  WB12-WB15, S11-56, N3-config-route).

These failures are caused by the missing review evidence, not by a content defect: all three files pass the tool's
own content lint above.

**Whether reviews make them recover for the right reasons.** Review records alone will not make the rows recover
under the representative template:
- the template lacks the checker companion, so params lint fails (sec. 3 N1);
- the template's `resid` is not `added-text`, so RT-D refuses (sec. 2);
- w1-w2-allow-v3 and the other inventory records need their own reviews.

**The 18 to 50 increase is not traced.** None of the three earlier C-29 reviews addresses it. Neither number appears
in any file at the head, in the commit messages of `535273b6a`, `8ac0e5714`, `4e8eac44f` or `2e6f630a4`, or in any
comment on #1577 or #1169. The plan's sec. 14 records earlier counts of 16 and 20, and the commit message cites a
"stage report" that is not in the repository.

The mechanism above explains the kind of increase: rows expecting PASS that rest on the rule files become FAIL, and
the inventory lists 93 such rows. It does not reconcile the count of 32. That needs the stage report, or a gate run
over records before and after `535273b6a`, which was outside this read-only, no-suite review. This remains open
under the owner's item 1.

## Limitations

- I did not run the A1 runners, the control gate or a full `terms` or `coverage` run.
- Rule behaviour was reproduced with the tool's own modules on corpus lines and sentences.
- The rebuilt candidate X does not exist, so over-matching at X is assessed only through T1′, main and constructed
  probes.
