# DRAFT — consolidated owner decision package for the A1 retirement path (proposal only)

Companion to `PREP.md`, `DRAFT-STALE-EDITS.md`, `DRAFT-MERGES-HP.md`, `DRAFT-F1-RECORD-PATHS.md` and
`DRAFT-ITEM7-RULE.md`. It is prepared under the owner's authorization of bounded preparation work (amaybaum,
2026-11-28, #1577 comment 7238783221). It is not a decision record: nothing here is decided, authorized or posted.
Goal link (§A.47): A1 retirement (#1477). The package decides the path's open questions and gates. It decides no
scientific question beyond the edit dispositions it names.

## 1. Gate sequence

Each `G` is an act needing the owner's explicit approval (AGENTS.md §A.50). The package groups them so that, after DP-2,
the owner gives two approvals: G-A (with H) and the consolidated DP-3/4.

| # | Gate | §A.50 | Needs before it | Package |
|---|---|---|---|---|
| G-0 | Tool workflow corrections of F-1 (O-8), inside the #1577 implementation | none (implementation correction under #1577 c.7233646703) | – | before DP-2 |
| **DP-2** | Tool validation launch and conditional merge of #1577 | item 1 | G-0, gate on the M8-3 rows, delta review | DP-2 |
| G-A | Choose H, authorize amending the frozen plan, and supersede the 399-splice protection for the named edits and the re-pin (O-1, O-6 (vi), O-9) | items 2, 5 | `T_land` on `main` | **one approval, given with H** |
| G-B | Merge placing B on `main`: class root, allow root and their reviews, OBL-1 script (O-2) | item 1 | G-A; reviewed roots | DP-3/4 (conditional on its listed reviews) |
| G-C | Pre-freeze dispatches at the candidate F: §A.39 check-run, TR5 chain-admitted run, control-suite run, optional `verify.yml` diagnostic | items 2, 5 | G-B; candidate F; delta review | DP-3/4 |
| G-D | Designation of F, quoting the transition descriptor (M8-10) | items 2, 5 | G-C green | DP-3/4 |
| G-E | Trial dispatches T0″, T1″ (trial workflow and `verify.yml`), EI14-dispatch | item 2 | G-D | DP-3/4 |
| G-F | Execution: X/C, the 14 plan-check dispatches, G-A1, the narrow SC-42 regeneration | items 2, 6 | G-E; scientific delta review (7.1); final #1468 audit | DP-3/4 |
| G-G | Merge of the plan PR into `main` before L (r6 §21) (O-3) | item 1 | G-F | DP-3/4 |
| G-H | Landing merge L = merge(M, C), conditional on checks 1–14, RT-L, 7.1 and 7.2 | item 1 | G-G | DP-3/4 |

DP-1 asked for DP-3 and DP-4 as one conditional approval "without requiring separate owner interventions between
successful gates" (#1169 c.7214186738). G-B and G-G are merges that A8 §5 does not name. Including them in that one
approval, each conditional on its own review and checks, keeps the sequence to two owner interventions after DP-2.

**Merge freeze.** Extending the freeze (O-4) is a separate decision. In whatever form it is adopted, it must not block
the landings retirement itself needs:

- the tool (DP-2);
- B (G-B);
- the plan PR (G-G);
- the landing (G-H);
- any verification correction those depend on.

## 2. Decisions

Columns: **Now** means decidable now. **H** needs final H. **T** needs the landed tool.

### O-1. Authorize amending the frozen plan

- **Decision.** Approve writing the amendment onto the plan (a new candidate head descending from `4c79be64`), with S-3's
  pinning of H.
- **Options.** (a) Approve together with the choice of H (G-A). (b) Approve now, with H filled at G-A.
- **Consequences.** (a) needs one intervention and keeps S-3 literal. (b) lets drafting start on the plan branch earlier,
  but the drafts stay provisional until H.
- **Recommendation.** (a).
- **When.** H (decided at G-A).

### O-2. B's merge to `main`

- **Decision.** The merge that places B after H.
- **Options.** (a) Inside the consolidated DP-3/4, conditional on the roots' ordinary and widening reviews and the
  OBL-1 script's review. (b) A separate approval.
- **Consequences.** (a) needs no extra intervention, and B carries no corpus or ledgered path, so the freeze is
  unaffected. (b) adds one intervention.
- **Recommendation.** (a). Also carry the OBL-1 parity script in B ("a script on `main` before F", OBL-1).
- **When.** Now (the shape). H (the content).

### O-3. The plan-PR merge before L

- **Decision.** Confirm that DP-3/4 covers it.
- **Options.** (a) Yes. (b) A separate approval.
- **Recommendation.** (a). The merge is required by r6 §21 and makes F and `4c79be64` reachable from `main` (§A.42).
- **When.** Now.

### O-4. Extending the H-drift freeze

- **Decision.** Whether merges to `main` between H and L, other than G-B, G-G and G-H, are held.
- **Options.**
  - (a) Hold all other merges.
  - (b) Hold only papers/, book/ and ledgered paths (DP-1 as adopted), and classify every other side change by a
    reviewed class record.
  - (c) Hold all merges except named verification and governance corrections, each classified.
- **Consequences.**
  - (a) No class record beyond B's, and no drift work, but other workstreams wait.
  - (b) Each unrelated merge becomes REVIEW_REQUIRED `side-change-unclassified` at the landing until a class entry is
    reviewed (R6.TREE.5–6).
  - (c) In between.
- **Recommendation.** (a) if the window is short; otherwise (c). In every option the landings of §1 proceed.
- **When.** Now. Its effect starts at H.

### O-5. R6.A1CFG.4's merge table

- **Decision.** Read the table as the H_rep obligation of the fixed controls. The final configuration pins every
  corpus-changing first-parent merge on E..H (`DRAFT-MERGES-HP.md` §4).
- **Options.** (a) The reading, recorded in the amendment. (b) A one-line design correction in r6.
- **Consequences.** (a) needs no design change. Amendment 11 already separates H_rep from final H, and R6.CFG.6 requires
  the segment to end at `scientific_base`. (b) means a further design edit, contrary to "no further governance
  expansion" (DP-1).
- **Recommendation.** (a).
- **When.** Now.

### O-6. Edits whose old text is gone

Details are in `DRAFT-STALE-EDITS.md`.

- **Decision.**
  - (i) Withdraw D184, D185, D255, D256 (P) and D404–D409 (O-13): their purpose is met on `main`, or the site carries a
    later correction.
  - (ii) Re-cut D366 and D369 onto the new `old`, with `new` unchanged.
  - (iii) Re-cut D375, D376, D385 and D386, dropping "finite" before "decoupled enlargement" to keep #1607's
    correction. This needs a review under §9 step 3.
  - (iv) D402: (a) re-cut with the adopted `new` bytes unchanged, or (b) withdraw in favour of #1589's wording.
  - (v) Confirm that O-13 carries over to D403 and D410–D412 when their per-edit hashes are unchanged at H, although
    the `edits.json` and `ledger.json` digests change.
  - (vi) Supersede, for exactly the P edits named in (i)–(iii) and for the re-pinning of the 399 splices at the new H,
    the clause of #1169 comment 7093128173 that O-13 restates: "No change to the ledger base H `53c6601a…`, the 399
    ledgered splices … is authorized", and "The ledger base H and the 399 ledgered splices remain unchanged and
    protected". (i)–(iii) touch that protection, and no record found supersedes it. DP-1's choice of H after the tool
    lands bears on the H clause only. PREREG §9 step 3 covers redrafting, not withdrawal.
- **Options.** As listed. For D402, (a) keeps the O-13-adopted statement of the open finiteness question, and (b) keeps
  the later, shorter wording.
- **Recommendation.** (i), (ii), (iii) and (v) as proposed. D402 (a), since it changes no adopted text.
- **When.** Now, provisionally. Confirmed at H by the §9 reconciliation.

### O-14. #1633 and DP-1's suspension (facts for the owner)

- **Facts.**
  - DP-1 suspended "unrelated merges affecting the paper, book or ledgered paths" (#1169 comment 7214186738,
    2026-11-27T09:01:16Z).
  - #1633 (`9be526b6`) changed `AGENTS.md`, a ledgered path (edit D296), and was merged at 2026-11-27T14:22:00Z.
  - AGENTS.md §A.49 records "rule 3 amended 2026-11-27 by owner decision (`amaybaum`, #1633 comment 7220499370)".
  - Eight earlier merges on `53c6601a..9be526b6` also changed `AGENTS.md`, and #1578 changed
    `verification/lean/edge_rigidity_probe.py`, all before DP-1.
- **Question.** Did the decision at #1633 comment 7220499370 include an exception to DP-1's suspension? The answer is
  recorded with the §9 re-pin. Either way `AGENTS.md` is re-pinned at H, and DR-3's witness is taken there.
- **When.** Now.

### O-7. `retirement.issue`

- **Options.** #1477 (the plan's guiding PR) or #1169 (the accountable Issue).
- **Recommendation.** #1169: R6.STAT.7 names #1169 as the accountable Issue, and a PR is never an accountable home
  (§A.45 rule 6).
- **When.** Now.

### O-8. F-1 workflow corrections

Details are in `DRAFT-F1-RECORD-PATHS.md`.

- **Decision.**
  - Delegation arms read `$F:$D/delegation.json`.
  - `item1-terms` and `item7-amended` read `$F:$D/hit-classifications.json`, which holds a GR-58 entry with null
    `tree` and `segment`.
  - `item11` is unchanged unless the scope re-derived at H differs.
  - `item2-coverage` is unchanged and still passes the v3 gr58 record. v3 must stay in the configuration's `records`
    with its supersession chain (v3 supersedes v2) and a non-author review; otherwise `RecordSet.admit` reports RECORD
    `record-invalid` before scoping (`cli.py` l.179–213).
  - The workflow pin in `rep/control-instance.json` (blob sha256 `e562baeb…`) and any expectation row that pins the
    workflow bytes are updated with the arm edits.
  - This is the one route the package proposes. PREP F-1 route (a) is aligned to it.
- **Options.** (a) Before DP-2, inside #1577 (G-0). (b) A tool revision after landing. (c) For GR-58 only, a reviewed
  v4 in the tool directory.
- **Consequences.** (a) costs one workflow edit and its expectation updates. (b) costs a second tool landing, merge and
  re-pin. (c) changes the `item2-coverage` bytes and so I2-1.
- **Recommendation.** (a).
- **When.** Now. Due before DP-2.

### O-9. H and S

- **Decision.** Whether H may equal `T_land`, and whether the snapshot S may be the candidate F.
- **Options.** H: (a) `T_land`, or (b) a later commit. S: (a) the candidate F, or (b) a separate commit on B..F.
- **Consequences.**
  - H (a): no commit between the tool and H. Amendment 11 says "T_land precedes final H"; whether that allows equality
    is to be confirmed against the landed tool.
  - S (a): the control-suite step reads `a1-staging-transition.json` at S, which F carries. This is to be confirmed
    against K1 and staging r2 §2 at the landed tool.
- **Recommendation.** (a) for both if the landed tool's controls accept them, otherwise (b).
- **When.** T.

### O-10. Item 7

- **Decision.** Adopt the preregistered rule of `DRAFT-ITEM7-RULE.md`: keep item 7 as frozen if `item7` passes at the
  predicted X; put the OBL-5 restatement to the owner only if it does not, and only for findings the frozen text
  itself admits.
- **Recommendation.** Adopt.
- **When.** Now (the rule). H (the measurement).

### O-11. OBL-8 gap 6

- **Decision.** `preserve_check.py --commit` runs `git worktree add` in the repository it starts from.
- **Options.** (a) Keep it, run only in a disposable clone (the tool's delegation runs in its own clone, R6.DELEG.3).
  (b) Change the checker to use a temporary clone.
- **Recommendation.** (a). It is recorded in the amendment and changes no checker code beyond gaps 1, 2, 5, 7 and 8.
- **When.** Now.

### O-12. #1589 in `hp_obligations`

- **Decision.** Pin #1589, which changes no site region, or omit it.
- **Consequence.** It is harmless either way (R6.HP.2 needs only the stepped merges). Pinning it keeps the list equal to
  the corpus-changing merges.
- **Recommendation.** Pin it.
- **When.** H.

### O-13. Whose records for the old-segment HP sites

- **Decision.** OBL-15 needs HP adjudications for every site the walk changes on E..H: at `9be526b6`, 126 distinct sites, namely 113 on E..`53c6601a` and 13 newly changed after it. 15 site entries are drafted here; two of them (130, 338) are among the 113.
- **Options.** (a) Reuse the representative records, if any exist on the tool branch for RT-T0, after a check against
  the walk. (b) Draft them anew in the plan directory.
- **Recommendation.** (a) where they exist and verify. Otherwise (b), with non-author review.
- **When.** H.

## 3. What each decision unblocks

| Decision | Unblocks |
|---|---|
| O-8 | DP-2 without a second tool landing; checks 1, 2, 3–14 passing as written at the final H |
| O-1, O-9 (with H) | the re-based ledger, records and configuration (PREP §2) |
| O-2, O-3 | the consolidated DP-3/4 without further interventions |
| O-5, O-6, O-12, O-13 | the §9 reconciliation and `hp.json` |
| O-7, O-10, O-11 | the §32 text |
| O-4 | the length of the H..L window |
| O-14 | the §9 re-pin record's account of the `AGENTS.md` drift |
