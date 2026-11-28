# Independent review: r6 AMENDMENT-12 draft r1 against the owner decision

Reviewer: independent non-author paper review. Read-only. Nothing was pushed, commented, dispatched or committed.
Subject: commit `4979edd587f812abb293db4996d0e2400eb81d75` (parent `67a38b20c8078fefb5a5d3e2dc90a6683f131171`).
Authority: owner decision at PR #1577 comment 7240128780. The comment was posted by `amaybaum` (OWNER) at 2026-11-28T13:42:36Z and has not been edited. It approves the items of the confirmation review (review-file sha256 `8e01877aa3897721c8411ca3835ce9cfbd9afd9620ee1ef7d9d595f8da75819b`, hash re-checked) "as put to the owner".

**Verdict: ACCEPT-WITH-NITS.** The normative content of sec. 1 and sec. 2 matches the decision item by item. The four rows and the catalogue line change exactly as approved and nothing else changes. Two text corrections are needed, T1 and T2 below. Neither changes a rule or a row.

## 1. Mechanical checks (all pass)

- The diff touches exactly three files: AMENDMENT-12.md (added), DESIGN-r6.md (one line) and EXPECTATIONS.json.
- DESIGN-r6.md: only the O3-FILTER catalogue entry changes, from `decl` to `proc`. Every other column is unchanged.
- EXPECTATIONS.json:
  - `rows` has 619 ids before and after, unique and in the same order.
  - The top-level keys other than `rows` (`schema`, `record_id`, `retired`) are equal.
  - Exactly four rows differ: REPRO-PYVER, O3-FILTER, RECON-ENUM and FINDING-FORM.
  - Old and new files both equal `json.dumps(obj, indent=1, ensure_ascii=True) + "\n"` byte for byte.
- Each changed value is the review's proposed text, verbatim:
  - REPRO-PYVER: `procedure.evidence` gains the second element.
  - O3-FILTER: `lib` becomes `prerun`, and `evidence` holds the three items.
  - RECON-ENUM: case 1 `equals` is changed. The case text and `items_include` are unchanged.
  - FINDING-FORM: case 12 text is changed. Its outcome and classes are unchanged.
- I recomputed the before and after row digests in the amendment's table (canonical JSON, R6.RECON.29). All eight match.
- The gate self-test (`control_gate.py --self-test`, from the commit's tree) exits 0, with GATE-1 to GATE-30 all PASS. No suite was run.
- Committed text:
  - No CR.
  - The only non-ASCII character is the en dash inside the verbatim owner quote.
  - No local paths, model ids, e-mail addresses or URLs.
  - No caps emphasis, no revision-history voice and no reader instruction. Section A.32 and A.33 bind `papers/` only, and the text meets them anyway.
  - A Goal link is present (sec. A.47).

## 2. Item by item against the decision

- **D1 (option A').** The decision limits the check to the reconciled-state trial and says no verdict at X changes. Sec. 1.1 states both. It defines the line extent, located at X and, by R6.TREE.13, at the landing, as review option A' does. "Identical at X, differ at the landing" is a new run-level finding (R6.RECON.23), and a pair that already differs at X gives no item. Nothing is added. The review's separate (c) fix, to evaluate every R6.TREE.9 postcondition at the landing, is correctly left out.
- **D2 (option A).** The keys are `{from_context_sha256, to_context_sha256, statement}`, strictly parsed, and a missing or extra key is `record-invalid`. At X the hashes must equal the walk's exactly. At the landing they are re-checked, and the context and structure follow the carry-over condition. This is option A verbatim in substance.
- **D3 (option A, with the condition).**
  - Op C runs op B in-process at X with R6.PLAN.4's inputs.
  - In chain mode the records are the configuration's `records`, not those supplied by `--classify`.
  - The internal items are not op C items.
  - The inputs and a digest of the site states are recorded, and a control checks equality with a standalone run.
  - `E` is added to op C's roles as read-only, and the flags are unchanged. This is option A's stated consequence, and it rules out option B.
  - The condition is written as fail-closed "not established".
  - Nothing is weakened or added.
- **D4 (option A, with the condition).** The migration match is lineage-scoped when the finding's configuration resolves. Byte-and-path and id-and-path matching stay global, the direct-id match stays as (iii) states, and the migration match is global when the configuration is absent or unresolvable. This matches the record's condition clause by clause.
- **D5.** The evidence text matches. Its governing requirements are R6.GATE.8, which the record names, and R6.REPRO.3, which the review names. The gate derives the versions and the invariant fails until the files exist.
- **E1.** The `prerun` library, the three evidence items and the catalogue entry `proc` all match. The record chose the full form, not the review's lib-only fallback.
- **E2.** The `equals` text matches the record. The governing list adds R6.RECON.36, which the review names. See ambiguity 1 and T2 for the case text.
- **E3.** "byte-equal" matches, governed by S-2 S2.5 and S-2 sec. 5.
- **Owner citation.** The author, the day, the comment id and the posting time are given, and the answer is quoted verbatim, which meets sec. A.42 item 7. The owner record itself has an inconsistency, which is not a defect of this commit: it says the answer was "received by 17:10 UTC", but the comment was posted at 13:42:36Z. The amendment rightly cites only the posting time and should not copy "17:10". The coordinator may want to correct the record.

## 3. Rulings on the writer's seven reported ambiguities

1. **E2 case text.** Ruling: (b), needs an owner decision.
   - The review's E2 includes a case-text change from "two covered by applying records" to "two covered by locally valid entries". The record's E2 states only the expected result.
   - Every expectation change needs explicit owner approval (R6.GATE.17), so the writer cannot add it.
   - The current case text does contradict the corrected `equals`: under RC10 no record applies.
   - Minimal question: "Does approved E2 include changing RECON-ENUM case 1's case text 'two covered by applying records' to 'two covered by locally valid entries' (R6.RECON.15)?"
   - Until answered, the amendment must not claim to have applied all of the review's E2 corrections (T2).
2. **D3 harness mode.** Ruling: (a), within the decision.
   - The owner approved D3 "as drafted", which is option A. Option A states both modes: the configuration's `records` in chain mode and the admitted `--classify` set in harness mode.
   - The record's chain-mode sentence restates the review's correction, which applies to chain mode only. It does not exclude harness mode.
   - In a control-harness run there is no `F`, and records reach the run through `--classify` (R6.RECON.21; R6.RECON.33's harness resolution). So the admitted `--classify` set is "exactly R6.PLAN.4's inputs" there.
   - Sec. 1.3 is correct as written.
3. **D3, `--hp` and `records`.** Ruling: (a), within the decision.
   - In chain mode, every record a run uses must be referenced by the configuration's `records`, or it is `record-invalid` (R6.CFG.4, R6.REC.5, R6.HP.14). R6.HP.14 makes `--hp` and `--classify` the two entry channels for such records.
   - So `F:hp.json` and the item-2 `--classify` records of R6.PLAN.4 are members of `records`, of kinds `hp-adjudication`, `context-adjudications` and `hit-classifications` (R6.RECON.33).
   - The internal op B reads the configuration's records of those kinds. The record's choice of "the configuration's records, not `--classify`" settles any difference between the two sets.
   - The equality control compares against a standalone run given the same set.
   - No text change is needed. Optionally, add "(R6.PLAN.4's `--hp` and `--classify` records among them, R6.HP.14)" after "the configuration's `records` (R6.CFG.4)".
4. **D3 digest, control id and fail-closed outcome.** These split three ways:
   - Digest form: (c). The design's single definition, the canonical sha256 of R6.RECON.29, serves. The equality control compares site verdicts, not the digest.
   - Control id and expectation row: (b). The decision requires "a control". In this design a control is a catalogue entry plus an expectation row (R6.GATE.12), and that row's cases and outcomes are new expectation content, which the decision did not approve. The amendment correctly states the control only as the decision does.
     - Minimal question: "Is the D3 equality control to be a new expectation row with its catalogue entry (requirement R6.RECON.23)? Proposed cases: equal inputs give equal site verdicts (positive), and an internal input differing from R6.PLAN.4's gives the dependent holds not established (countercase). It would be added by a later amendment for review."
   - Fail-closed outcome: (a), already fixed by R6.RECON.23's route table. The "op B site verdict at `X`" row, column "cannot be established", gives FAIL `context-meaning-unverified` with `resolution_validity: not-established`. Naming it in sec. 1.3 is optional (N3).
5. **D1 extent, item class and the postcondition finding.** All three are (c), implementation details under the existing text:
   - Empty image: R6.ANCH.14 already defines the line of an empty image. A line is "in a splice image" if it contains the splice's offset, with empty images included, and for a removal "the line holding its offset" is the reported line. So the extent of an empty image is the line holding its offset (N2 cites this). An offset at end of file after a final LF is held by no line. That is a tool detail and should be documented, preferably fail-closed.
   - Run-level item class: R6.RECON.23's route row for items without a line evaluates "the postcondition ... under its own requirement". For mirrors that class is `mirror-mismatch` (R6.CLASS.7). Every drifted path then takes `base-drift` naming `reconciled-state`, which is what RECON-TRIAL case 4 checks.
   - Re-evaluating every R6.TREE.9 postcondition at the landing: this is required by the existing R6.RECON.23 (b) and its route table, and is a V6 implementation fix. It is correctly outside the amendment (sec. 3).
6. **D2 type of `statement`.** Ruling: (a), within the decision.
   - "Strictly parsed" uses the design's single encoding vocabulary (R6.RECON.29).
   - The two hashes are `sha256`.
   - R6.HP.4 requires "a semantic statement", and an empty string is no statement. So `statement` is a `non-empty string`, like every other free-text field of the key tables.
   - Stating this is optional (N1). It adds no requirement.
7. **D4, "established" versus "resolved".** Ruling: (a), within the decision.
   - The record's condition clause uses "cannot be resolved" as the complement of "established". Option A and (iii) say "readable". So "established" means resolved under R6.RECON.33, and the amendment's "resolved (R6.RECON.33)" is the right term. Any other reading would leave a case the decision does not cover.
   - When the configuration resolves but an `invalidated` element differs from its ledger, this is (iii)'s third trigger, and it is exactly FINDING-LINEAGE case 8 ("a readable configuration with which an element differs").
   - The element is a form failure (FAIL `record-invalid`) and binds through the fallback. The migration match then follows only that configuration's lineage, while the byte-and-path, id-and-path and direct-id matches stay global.
   - Sec. 1.4 already yields this.

## 4. Section A.42 item 8 classification

The table uses labels outside item 8's three classes for two references, and it misclassifies the review.

- **The review** is not provenance only. The owner's answer approves the items "as drafted". The amendment's opening paragraph identifies what was approved by the review's options ("for D1 its option A' ..."), so it uses the review's content to fix the decision's scope. That makes the review support. It is off `main` (branch `tools/a1-evidence-reviews-20261128`), so it is a gap that must close no later than the amendment lands.
- **Commit `67a38b20`** is not on `origin/main`. It is this commit's parent, and the "Before" digests rest on it. It becomes reachable from `main` when the amendment lands.

## 5. Required text corrections

**T1** (sec. 4, references table). Replace the three rows' classification cells:

- `#1577 comment 7240128780`:
  - from: `owner record, quoted here`
  - to: `support: the owner's answer, quoted verbatim above with author and time (sec. A.42 item 7); the comment is provenance for the quotation`
- the review:
  - from: `provenance. Each approved rule and row change is stated in full here, and the amendment rests on that statement, not on the review file`
  - to: `support off main until it lands: it fixes the scope of the owner's "as drafted" (the options and row texts approved). Each approved rule and row change is stated in full here. The review file lands on main no later than this amendment`
- commit `67a38b20…`:
  - from: `the subject of the review`
  - to: `support on main once this amendment lands (its parent): the "Before" row digests and the reviewed text`

**T2** (opening paragraph). Replace "and for D5, E1, E2 and E3 its row corrections." with:

- "and for D5, E1 and E3 its row corrections and for E2 its `equals` correction."

If the owner answers ambiguity 1 yes, instead keep the original sentence and apply the case-text change in a revised draft, with the RECON-ENUM digest updated.

## 6. Optional nits (no change of meaning)

- **N1** (sec. 1.2, first bullet). After "following R6.CTX.7", add: "; the two hashes are `sha256` values and `statement` a non-empty string, in R6.RECON.29's encodings".
- **N2** (sec. 1.1, second bullet). After "the whole lines that hold the mirror splice's image", add: "(for an empty image, the line holding its offset, R6.ANCH.14)".
- **N3** (sec. 1.3, condition). After "is not established (R6.RECON.23)", add: ": FAIL `context-meaning-unverified`, `resolution_validity: not-established`".
- **N4** (sec. 1.1, second bullet). "a mirror pair has a line extent at a tree: the whole lines ... and the whole lines ..." reads as one extent, but the next bullet compares "two line extents". Suggested: "each splice of a mirror pair has a line extent at a tree: the whole lines that hold its image, located ...".
