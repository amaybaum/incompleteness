# Independent review: the G1 amendment draft of the frozen A1 plan

Reviewer: non-author, read-only. I made no push, PR, comment, CI run, GitHub write or commit.
Subject: `research/a1exit-amendment-prep-20261128` at `c20f1fb412815d587663f3990874422beb7692ca`, directory
`verification/audits/foundations/a1exit-amendment-prep-20261128/g1/`.
Frozen plan P: `4c79be642ca631573f06b444903be75ec4f5e2b6`. Old ledger base: `53c6601a10419b6b333cc992474272501ab542af`.
H: `feca0cd4368d8845ea9570f77844df19098b81d8`.

Authority read in full:
- G1, #1477 comment 7243278198;
- the H check, #1477 comment 7243440035;
- the route assessment, #1477 comment 7243245360, and its file at `edc4860e`, sha256 `6d7ae71a…c3c8`, which equals the
  recorded original;
- O-13, #1169 comment 7132479512;
- the O-2 to O-14 package, #1477 comment 7239387841;
- the #1633 correction, #1477 comment 7239412802;
- `DRAFT-ITEM7-RULE.md` at `f45a29c3`, the O-10 text.

## Verdict: ACCEPT-WITH-NITS

The draft implements G1 correctly, subject to the corrections C1–C6 below, all within G1's authority. The edit list it
defines at H is exact and complete, and its meaning is right. Before the plan commit, one owner question (Q1) must be
answered: P's frozen checkers cannot return PASS at H, either on §9 or on the trial controls, without a checker
correction. Nothing found is a defect in the retirement edits.

## 1. Method (independent of the writer's scripts)

I rebuilt the edit list from the primary sources: P's `edits.json` (401 records) and the O-13 records D402–D412 at
`27370bb3`. To them I applied G1 item 4: ten withdrawals, and seven re-cuts with the `old_H`/`new_H` of
`stale-edit-records.json`. I then checked the following against git objects at `53c6601a` and H:
- uniqueness;
- overlaps;
- line context;
- the scope assertions of `preserve_check.py` at P;
- a reversion test against the 19 merges;
- the item-7 greps of §32.5.

I also ran P's frozen `edits_check.py` (sha256 `2856e58c…`, equal to the §31.31 pin) against H, read-only, on that
list. To do this I set `GIT_DIR` and used a scratch copy of the record directory. I made no checkout and wrote nothing
to the repository.

Results:
- **Stale set.** It is exactly D184, D185, D255, D256, D366, D369, D375, D376, D385, D386, D402 and D404–D409 (17). Every
  other `old` occurs once at H.
- **Size.** The re-cut list has 402 records. That is 400 splices plus the two text-retaining records, D032 and D039,
  whose `old` equals their `new`. The splices lie in 44 files, with no overlap. `edits_check --simulate`: "uniqueness: 402
  edits, 0 fail".
- **Re-cuts.** Each `old_H` differs from P's `old` only by what the merge removed: "finite" for D366–D386, and #1589's
  sentence for D402. Each `new_H` differs from P's `new` only by G1's change: "finite" dropped for D375, D376, D385 and
  D386, and no change for D366, D369 and D402. Every sha256 in §32.2's table and in `stale-edit-records.json` matches.
- **O-13 bindings.** D402's `new` and D403's and D410–D412's `old`/`new` sha256 equal the values O-13 adopted. D402's
  `old` changes under G1 item 4.
- **Changed lines.** The splices whose line changed outside their bytes are exactly D056, D170–D173, D403 and D410–D412,
  as the draft states.
- **Diff.** `PREREG-s32.diff` is a pure append (0 removed lines). Its added text is identical to `S32-PROPOSED.md`
  below the rule.
- **Merges.** H's parents are `9be526b6`/`f4294a15` (#1635). `53c6601a` is on H's first-parent chain. There are 49
  first-parent commits, and the 19 merges that change `papers/`, `book/` or one of the 44 ledgered files are exactly the
  table of §32.2.
- **Other pins.** The workflow blob `bca44ac0…` is the same at W and at H. The seven STALE ids each occur exactly once
  as entry ids of `verification/coverage/LEDGER.json` at H. The checker pins in §32.10 equal §31.31.

## 2. The owner's requirements

1. **All 19 landed corrections remain intact: confirmed.**
   - Every non-re-cut splice replaces bytes that are identical at both bases, so no splice spans text a merge
     inserted.
   - A reversion test found 0 six-word n-grams that the merges removed from the 44 files, are absent at H and reappear
     in the simulated X. A positive control, reinserting P's original D375 `new`, was detected.
   - The SCOPE_ABSENT forms that #1607 removed stay absent at X. All 46 SCOPE_PRESENT and 25 SCOPE_ABSENT assertions
     hold at X.
   - #1606's, #1591's, #1589's and #1560/#1582's wording survives except where G1 item 4 deliberately disposes of it.
     D402 replaces #1589's sentence with the O-13 text. That text keeps #1589's correction (no count; the §2.3
     construction) and adds the statement that finiteness-independence is not established. This is the route
     assessment's option (a).
2. **The 17 stale-edit dispositions preserve their intended scientific meaning: confirmed, each read at H.**
   - **D184/D185.** ch19:212 and FULL:5284 already read exactly as `new`.
   - **D255/D256.** ch09:104 and FULL:2519 state finiteness as "a sufficient condition used only by the results that
     name it", with no count. This carries the edit's purpose (finiteness is not a sixth membership property and not
     adopted), consistently with D172's `new`.
   - **D404–D409.** The counts are gone. ch19:198 now reads "a qualified case of A4". ch19:212 cites the model-class
     assumptions and "the construction inputs of Chapters 5–7".
   - **D366/D369.** Their `new` adds "by a normalized factor of any cardinality with bijective dynamics" and the
     finite-$\mathcal C_H$ scope of relabelling. This agrees with Substratum Theorem 24 at H: (i) uses the uniform prior
     $1/|\mathcal C_H|$, and (iii) is "a factor of any cardinality".
   - **D375/D376/D385/D386.** Dropping "finite" keeps #1607's Theorem 24(iii) scope. The finite-$\mathcal C_H$ scope on
     relabelling is kept.
   - **D402.** Discussed under item 1.
3. **The remaining edits apply and are correct at H: confirmed.** All 395 non-stale records apply exactly once. The nine
   with a changed line read correctly (see point 7 below).
4. **#1574 and #1571 are documented, unchanged and undischarged: confirmed.**
   - §32.2 names both, with the deferral (#1169 comment 7182986451), and says the retirement "neither discharges nor
     certifies them".
   - SM:258–271 and ch05:12–14 are byte-identical in X. FULL:1327–1329 are verbatim in X, shifted by two lines because
     of earlier edits.
   - `ch05-gauge-structure.md` is edited by no record that touches those lines.
5. **No additional scientific or editorial change enters the retirement scope: confirmed.**
   - The arithmetic is 401 + 11 − 10 = 402 records.
   - The only `new` bytes that change are the four "finite" drops.
   - No edit is added beyond the O-13 records.
   - No tool file, `AGENTS.md` line or workflow is newly edited.
6. **The plan is bound to the exact H, with renewed reconciliation on any change: substantially met.** See C2: a
   different H is not authorized by G1 and needs a new owner decision, not only a renewed reconciliation.
7. **§32 implements exactly G1 item 3's list, and names no tool: met for the list, but not quite for the naming.**
   - Each listed change has its subsection: H and reconciliation in §32.1–32.2; item 2 in §32.3; items 4 and 12 in
     §32.4; item 7 in §32.5; the checker rules in §32.6; landing in §32.7; references, status and pins in §32.8–32.10.
   - §32.5 is the adopted O-10 rule with the tool arm replaced by `git grep` and a non-author classification. That
     replacement is a necessary consequence of G1 items 1 and 3 ("no tool references"). Rule 2 only leads to an owner
     question, so it weakens nothing.
   - §32 does name the ledger coverage tool twice, in the Goal link and in the last sentence of **Order**. See C1.

## 3. Corrections within G1's authority

- **C1 (naming the tool).**
  - In the Goal link, delete "without the ledger coverage tool", so that it ends "…decide its execution and landing."
  - In **Order**, delete the sentence "Nothing in this section names, runs or reads the ledger coverage tool, its
    workflow, its configuration or its records."

  §32 then names no tool, as G1 item 3 requires. This does not oblige anyone to remove tool references elsewhere in the
  repository.
- **C2 (binding to H).** In §32.1, replace "any change to H before execution requires a renewed reconciliation (…)
  before execution proceeds" with: "G1 item 2 authorizes this H only. A different base needs a new owner decision and a
  renewed reconciliation (the check of H, the stale-edit applicability check and the §9 re-pin) before execution."
  - In **Merge freeze**, append "under a new owner decision" after "the ledger is re-cut under a new F". Make the same
    addition in §32.7 item 1.
  - State that G1 item 2 replaces the ledger base protected by #1169 comment 7093128173 and by O-13 item 2. The old and
    new bytes of the 399 splices stay protected, except for G1 item 4's dispositions; only their spans are recomputed at
    H.
- **C3 (citing the H check).** Add to §32.1 the check that G1 item 2 makes a condition: "#1477 comment 7243440035 (H
  confirmed, 2026-11-28T17:59:13Z)". List it in §32.8 as provenance (an owner record).
- **C4 (preregistered checks at H, the §31.7 analogue).** §32 never states which checks must pass at H. §31.7 was the
  last such list, and it carries counts that cannot hold at H ("391/391", "0 drift", "residual 5"). Add a subsection that
  lists every check §32.6 rule 3 decides by exit status:
  - `edits_check.py`: `--self-test`; `--static` 0 findings in every scan, with the sitemap per §32.3 (i); `--commit H
    --simulate` with every record unique and 0 unqualified residual lines; `--pins --commit H` 0; `--repo-scan
    --simulate --final --commit H` 0 unexplained;
  - `preserve_check.py`: `--verify-ledger` identical; `--verify-pins` against §32.10; `--self-test`; `--reconcile`
    read per §32.2;
  - `guards_check.py`: `--mutants`, then `--predict` and `--tree --mutants`.

  State these as rules, not numbers. Under Q1, the required verdict of each is PASS.
- **C5 (a cross-reference).** In §32.2, "**Step 4, the site map**, and **steps 5 and 6**, are §32.3 and §32.5 at H" is
  wrong: §32.5 is item 7. It should read: "Step 4 is §32.3 (i); steps 5 and 6 run as listed in [C4's subsection], under
  §32.6."
- **C6 (§32.6 rule 2 in practice).** `edits_check.py` reads `edits.json` from its own directory, and resolves the
  repository and the site map from its own path (`HERE/../../../..`). A copy extracted on its own "outside the
  candidate" either fails or reads the wrong `edits.json`. Add: "the checker is extracted together with F's record
  directory, at its relative path, into the disposable clone of rule 5, so that it reads F's `edits.json`; its sha256
  is recorded."

## 4. Rulings on the writer's open points

**(1) `preserve_check.py --self-test` fails two controls at H: (iii), a demonstrated verification gap (Q1).**

The first failing control is the verify-run block, l.1245.
- *(a) Defect at H, not in the edits.* Its guard is `led['base'].startswith('53c6601a')` and its fixtures are fixed:
  `556cfb08` is a single-parent child of `53c6601a`, and `98e55009` is the other. At any other base it falls through to
  `expect(False, …)`. No single-parent child of H exists in the object store.
- *(b) Effect on the retirement.* §9's checks of the edits do not depend on it. The trial verification does: T0″ and
  T1″ are judged by `verify_run(…, ledger_base=H, …)`. The block is the only control that verify_run's twenty-odd void
  cases still fail, so at H that detecting power goes unattested.
- *(c) Needed for G2: yes.* The minimal correction that keeps the control's power:
  - run the block with its own fixture base, `lb = '53c6601a10419b6b333cc992474272501ab542af'`, whatever ledger is
    under test, conditioned only on the fixture objects existing. `verify_run` takes the ledger base as an argument, so
    every mutant keeps its detecting power. One mutant, "the ledger base's eight-PDF workflow", depends on
    `53c6601a`'s workflow blob differing from W's, and would be lost if H were the fixture: H's blob equals W's;
  - add one control that `verify_run` with `ledger_base = H` rejects the fixture child `556cfb08` ("not exactly the
    ledger base"). This tests the binding to H using existing objects only.

The second failing control is "the unedited base fails every one the plan adds".
- *(a) Defect at H.* I confirmed it. At H, 44 of 46 SCOPE_PRESENT assertions fail and 21 of 25 SCOPE_ABSENT forms are
  present, against the hard-wired `len−2 + len−2` (67 expected, 65 found). The two extra absences are
  'uniform hidden-coordinate relabelling and independently prepared finite' in ch02 and FULL, which #1607 removed. They
  are not caused by the edits.
- *(b) Effect on the retirement.* None. The scope check itself (§31.7 item 6) passes on the candidate: all 46 present
  and all 25 absent at X.
- *(c) Needed for G2: yes.* The self-test's exit status fails, so `--self-test` PASS (C4; it was §31.7 item 3 at the
  previous re-base, and it is D2) cannot hold. The minimal correction names the two forms as absent at the base by #1607
  and subtracts exactly them from the expected count. It also asserts that they are absent at the base and absent at
  the candidate. The forms are not removed from SCOPE_ABSENT, so a reintroduction is still caught.

Neither correction weakens a control. Each needs its own review with mutants: drop the fixture, swap in a
non-child, break a scope form. The checker's pin in §32.10 then changes.

**(2) `--reconcile` reports 180 drift entries: (i) fine as drafted.**
- Reading per entry is the reconciliation G1 item 3 authorizes ("the new H and its reconciliation").
  `preserve_check.py` records the drift list as the discrepancies of a structured `a1exit-checker-result-v1` result, so
  §A.44 is met.
- The verdict is a rule fixed before the run ("an entry that no class explains stops the amendment"). That is
  preregistration of a rule, not of numbers.
- The writer's breakdown (162 + 4 + 5 + 4 + 5 = 180) is consistent with the class counts: the one-region model reports
  only some of the 196 moved splices.

**(3)–(5) The `edits_check` residuals: (iii). They block only through the frozen verdict, so this is part of Q1.**

I reproduced all three:
- `--simulate`: 1 unqualified residual, `AGENTS.md:1665`;
- `--pins`: 2 unresolved pins, `tools/ledger_coverage/adapters/a1_controls.py:504` against glossary and FULL;
- `--repo-scan --simulate` (with or without `--final`): 36 unexplained lines, 33 in `tools/ledger_coverage/`, 2 in
  `.github/workflows/pdf-build.yml` (landed by #1576 after `53c6601a`) and 1 in `AGENTS.md`.

Reading every line:
- each one names the retirement or the trial machinery, or is a test-fixture string or class name of the tool;
- none states A1 as a premise;
- none is a manuscript site;
- `a1_controls.py:504` builds an in-memory mutant from H's glossary line, so once the line changes it becomes a no-op
  for the tool's own control. It runs in no required workflow.

Requirement one (§32 names no tool) is met by C1. It does not imply requirement two, removing tool references from the
repository. Editing these files would widen the retirement scope without need, so I do not recommend it.

These lines are blocking only because frozen §9 step 2 (0 unqualified residual) and step 5 (0 unresolved pins, 0
unexplained lines), which are mandatory before execution, fail on them. `edits_check.py` writes no structured result.
Reading its printed lines entry by entry would breach §A.44 and §32.6 rule 3, so the only route inside the rules is a
data-only checker correction:
- line-specific `RESIDUAL_ALLOW` and `EXPLAINED` entries (substring-matched, not whole-directory prefixes, so that a
  real premise line added later in the same files is still caught);
- a `PIN_OK` entry with its reason.

There is precedent: the #1484 entry for `a1exit-trial-verify.yml` (§31.2). G1's list does not include a checker change,
so this is Q1. The checker entries would contain the paths; §32 can describe them by merge (#1557, #1576, and §A.50
item 2 of `AGENTS.md`) without naming the tool.

**(6) Site map 192/194 against the frozen map: (i), with a nit.**
- The difference is exactly ch19:212 and the FULL mirror (line 5284 at H). It is explained by the withdrawal of
  D184/D185, whose targets already read as `new`. Frozen §9 step 6 admits "the re-pinned count with the difference
  explained".
- §32.2 should state that explanation.
- The build at H (§32.3 (i)) is owed at D2. It is not a defect of the draft.

**(7) Nine edits whose line changed outside the splice: each new text reads correctly at H, so (i).**
- **D056** (Structure:206, #1607). "(iii) decoupled ancillary enlargement/reduction (Theorem 24(iii))" is unaffected.
  The splice changes "A1-A6" to "finiteness and A2-A6" later in the line, and that reads correctly.
- **D170/D171** (ch09:36 and FULL:2451, #1591). Removing "with the open hypothesis A1 (finite substratum)" from G1 leaves
  "(…, causal partition)." The rewritten G2 sentence does not interact with it.
- **D172/D173** (ch09:106 and FULL:2521, #1591). "Finite cardinality of $S$ is used by the results stated for a finite
  representative and is not asserted of nature. It is load-bearing for the exact-return form of the recurrence route
  specifically (…)". The pronoun and #1591's near-return parenthesis read correctly.
- **D403 and D410–D412** (SM:1394, #1589). The final paragraph reads coherently with D402. D412 qualifies the group,
  D410 the generations, D411 the hypercharges and D403 the ħ/BH clause. #1589's change sits only in the first sentence,
  which D402 replaces.

No byte change is needed.

**(8) D402, D403 and D410–D412 entering `edits.json`: (i).**
- O-13 adopted them "as part of the amendment to the A1 retirement plan in preparation", bound to their sha256.
- D402's `old` change is G1 item 4. D403 and D410–D412 keep both sha256, so O-13's binding is met unchanged.
- Moving their base to H falls under G1 items 2 and 3 ("the new H and its reconciliation"). C2's sentence makes the
  replacement of O-13's "ledger base H" explicit.

**(9) The docstring ("four coverage entries"): (i).** The route assessment allows deferral, and §32.4 governs. If Q1
authorizes a checker correction, it is better not to fold the docstring into it, to keep that change minimal, unless
the owner asks.

**(10) Pins: (i).** `edits.json` and `ledger.json` stay PENDING until D2. The checker pins match §31.31. If Q1 is
granted, the corrected checkers' pins replace them.

## 5. Owner question (minimal)

**Q1.** P's frozen checkers cannot pass at H:
- `preserve_check.py --self-test` fails two controls whose expectations are stale at H: point (1);
- `edits_check.py` fails §9 steps 2 and 5 on 36 distinct lines (the `--simulate` residual and the pinned literal are among them) of files landed after `53c6601a`, none a manuscript site or an
  A1 premise: points (3)–(5).

G1 item 3 lists no checker change. Do you authorize a scoped correction limited to these items, with its own
independent review and mutation controls, and with the corrected checkers re-pinned in §32.10?
- (a) In `preserve_check.py`, the verify-run controls run on their fixed fixture base `53c6601a`, plus one control
  binding to H. The base-count control names the two forms #1607 removed.
- (b) In `edits_check.py`, line-specific `RESIDUAL_ALLOW`/`EXPLAINED` entries for those 36 lines, a `PIN_OK` entry for
  `a1_controls.py:504`, and no change of logic or pattern.

If not, no frozen route to PASS at H exists: §9 cannot pass and G2 cannot be requested.

## 6. Scratch

The scratch trees and scripts were deleted after the review. This file is the only output kept.
