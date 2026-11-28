# Independent review: integration 9104bc5e (PR #1577, A1 ledger coverage tool)

Reviewer: non-author, read-only. Subject: `9104bc5e910a0a5b98154f4e1b5cc3abe4d17b6c` (branch
`tools/a1-int2-20261128`) = V6 engine `bbe708dd` (six commits on draft head `67a38b20`) merged with the
Amendment 12 design text `7715e9e2`. Authority: #1577 comments 7240128780, 7240799485, 7240876143;
AMENDMENT-12.md at 9104bc5e; 7225269673 and 7235767448 (purity).

**Verdict: ACCEPT-WITH-NITS for fast-forwarding the draft branch to 9104bc5e.** The integration is clean
and the measurement reproduces exactly. Fast-forwarding is not verification acceptance. Items N1 to N3
below are V6 defects or weaknesses that must be fixed before verification acceptance. Items N4 and N5 are
readings that need owner or design confirmation. The open design conflicts (sec. 4, sec. 5) stay with the
owner.

## 1. Scope (67a38b20..9104bc5e)

- 20 files change: 15 under `tools/ledger_coverage/**`, the rep template
  `ledger-coverage-tool-20261123/rep/control-instance.json`, and the four design files.
- The rep template gains `executed_suffixes`, drops `notes` and re-pins `tool.files`. It has 71 entries,
  `adapters/declared_sitemap.py` included. All 71 sha256 values match the blobs at 9104bc5e, and the path
  set equals the tree's 71 files under `tools/ledger_coverage{.py,/}`.
- The design directory `a1exit-design-r6-20261125` has the same tree at 9104bc5e and 7715e9e2 (`b1b43c25`).
  It enters only through the merge: `bbe708dd..9104bc5e` touches just the four design files, and
  `67a38b20..bbe708dd` touches nothing outside `tools/` except the rep template.
- No `.github/` change.
- 9104bc5e's tree `82333679` equals the tree of V6's private merge `d4d0390a`.

## 2. V6 changes against AMENDMENT-12 and the cited requirements

**Agreed.** These follow the amendment or are sound readings.

- **D1.** The empty-image extent is the line that holds the offset (R6.ANCH.14 as D1 cites it). An
  unlocatable landing extent counts as differing, which fails closed. The item is the run-level
  `mirror-mismatch` with paths. Spot-check: with `trial_postconditions` turned off, RECON-TRIAL goes PASS to
  FAIL on case 4 only. This reproduces V6's negative.
- **D2.** Exactly three keys, sha256 format and a non-empty statement are required; anything else is
  `record-invalid`. A hash that differs from the walk is `provenance-mismatch`. At the landing the context and
  structure are compared with X, or matched by a context adjudication. Spot-check: V6's `neg/d2.py` on
  9104bc5e reproduces valid, wrong hash, extra key and missing key.
- **D3.** In chain mode op B takes the configuration's `records`, each chain-linted. An unusable record, or a
  Stop, sets `not_established`, which gives FAIL `context-meaning-unverified` / `not-established` and
  base-drift on every drifted path (fail-closed). In harness mode op B takes the admitted `--classify` set.
  An invalid record there is excluded and also yields a run-level `record-invalid`, so the run fails anyway.
  The digest is a fingerprint of per-site `{site_id, resolved, file, lines, sha256}`.
- **D4.** The lineage-only migration match is applied when the finding's configuration resolves. The
  byte-and-path, id-and-path and direct-id matches stay global. See N5 for the fail-closed claim.
- **D5.** The REPRO-PYVER identity files are written by the executable named by argv[0]. The gate derives
  two distinct CPython minor versions from them. The row PASSes.
- **D6.** Harness roots are derived only from S's descriptor, S's single parent B, the custody digest at B,
  and each root's role path, digest, schema, record_id and `supersedes: null`, unchanged at S. Any failed
  condition gives the empty set.
- **D7.** `executed_suffixes` is required and must contain the floor. `optional = []`, so `notes` and `sites`
  are refused. The synthetic top-level sites move into the pinned `declared_sitemap` adapter input.
- **E1** and **E3** are implemented. O3-FILTER and FINDING-FORM PASS.
- **F1.** A site that does not hold and has no R6.CTX.6 class gets `unauthorized-change` /
  `does-not-hold`. The class is FAIL either way, and the reading is consistent with the R6.RECON.23 route
  table ("resolved anew").
- **F2.** RT-SHIFT with RT-E's arguments (no `--segment`) gives the same single unledgered E..E' segment
  (R6.PIPE.6).

**Fixture repairs.** None of them passes by construction or weakens what its case measures.

- **Post-freeze M line.** M now appends a line instead of rewriting the list site's trailing context line.
  The drift on `sf.DOC` remains, and POSTF-3's classified line still exists. Without the repair, the
  positive cases would fail for an unrelated reason: the site verdict no longer carries over under D3.
- **RTL2 planted line.** The planted line moves from a site line to `Intro to the list:`, so no site holds
  the hit (R6.HIT.1). The case still requires the hit to be unclassified at X and to produce no new finding.
- **N-MERGE-RESOLUTION / P-FOXTROT witness.** The expected witness is now the smallest full id among the
  off-chain commits that hold f. This is R6.OBL29.8's rule, and the pattern already existed in N-BRANCH-DRAFT.
  The old literal `side` passed only through an id-order accident, which the new pinned module changed.
- **RECON-TRIAL positives.** Adding a paragraph instead of editing a tracked site's line matches case 1's
  text ("M's changes add text"). Case 17 now binds a context, as its text requires (a strengthening). Case 4
  requires `mirror-mismatch` specifically.

**N1 (V6 defect: E2 and Q1 not applied in the runner).** `adapters/recon_controls.py` still names RECON-ENUM
case 1 "two covered by applying records". Its predicate still expects A and B `reconciled` with C
`base-drift`, and `ENUM_EQUALS` still attests the pre-E2 statement. The engine's actual output for the case
(`case01.result.json`) is already E2's result: three base-drift, two with `failed` naming their record with
RC10 (and RC11), and C with `[{record: null, conditions: ["no-record"]}]`. The gate therefore reports
raw-evidence-missing for the Q1 case name. This has no status effect today, because RECON-ENUM is FAIL for
the unbuilt cases 4, 6, 7 and 8. But E2 is among the corrections whose implementation the owner assigned to
V6 (7240128780, "Application").

**N2 (V6 defect: new purity findings).** Two of Z9-STAGED's 20 findings are new code in
`engine/schema.py:89` and `:104` (`op_b_problems`): "string literal matched by profile register-caps". The
matches are `RECON-OPB` in the docstring and `R6.PLAN.4` in a returned string. These are not part of the
executed_suffixes conflict and can be fixed by rewording, within the adopted rules. V6's report attributed
the Z9 failure only to the suffix literals.

**N3 (weakness: RECON-OPB's positive case is insensitive to op B's inputs).** I mutated `cli.trial_op_b` in
process to run H..X unledgered while still recording R6.PLAN.4's segments. The positive case still PASSed:
`problems: []`, and the site-state digest equalled the standalone run's. The world also carries no
op-B-relevant HP, context or hit records, so the record-source half of D3 is not exercised by the equality
case. The countercase is effective. A scoped fail-open mutation, where op B accepts a record that fails its
chain lint, turns RECON-OPB FAIL (exit 0, 1 hold kept). The fix is to strengthen the runner's world so that
a site's verdict at X depends on the ledger and on a configuration record. No design change is needed.

**N4 (reading to confirm: Lean code at the landing is compared against M, not H).** R6.CLASS.8 defines
`lean-code-change` as "a Lean file of the evaluated tree that differs from `H` outside comments".
AMENDMENT-12 does not clarify the landing form. V6's M comparison is defensible ("the composition adds no
code"), but it is weaker than the literal text, which fails closed on any code change M makes in a ledgered
Lean file. No row measures this. The options are to revert to H or to get an owner or design confirmation.

**N5 (reading to disclose: D4's "fail-closed" case).** For a resolved configuration of another lineage that
cites a migration record or has a predecessor, V6 uses `b.migrations`, the run chain's migrations. Those are
neither that lineage's own migrations (which D4 names) nor "every configuration's chain". A rename recorded
only in the other lineage is not followed. Under-binding is limited, because the byte-and-path and
id-and-path matches stay global, but the comment's "fail-closed" is not fully accurate.

**N6 (nit).** The `_trial_hp_site` docstring still says a bound context "cannot be established". The code now
evaluates it.

**N7 (note).** RECON-OPB countercase (a) builds "an input differs" as an unusable configuration record. That
is D3's invalid-evidence condition. It is an acceptable realisation, since op C picks its own inputs, but it
should be stated as such.

## 3. RECON-OPB and the owner's "verify equality ... reject inconsistent results"

**What the gate checks.** RECON-OPB is one of 111 rows with `predicate_kind: procedural` and no `procedure`.
The gate derives every invariant it can from the retained result itself:

- outcome and exit;
- `not_class context-meaning-unverified`;
- `classes_include`;
- `items_include resolution_validity: not-established`.

The two `equals` invariants are read from the runner's sha256-checked attested file (`eval_invariant`'s
fallback). The runner writes them only when `schema.op_b_problems` returns nothing, and only when every
inconsistent copy (digest, site or inputs changed) is rejected.

**Does this meet the requirement?** The comparison and rejection really execute, which meets the owner's
requirement at the control level and follows the existing convention for such rows. They do not meet
R6.GATE.8's gate-derived standard, for two reasons:

- the gate trusts the attested string;
- the comparing code (`engine/schema.py`) belongs to the tool under test, while R6.GATE.8 says the gate
  "imports nothing from `tools/ledger_coverage/`".

**What a gate-derived comparison would need.** No existing library entry fits. `rel-equal` compares item
tuples, not site states, and `hash` compares `engine.blob_sha256`. It would need a new procedure-library
entry and a `procedure` on the row, which is a design expansion. The owner said "No further design expansion
is authorized" (7240876143), so this goes to the owner. The question is whether "the control must verify"
requires gate derivation. If it does, the evidence must also retain the standalone coverage result as a named
case. Its invocation is recorded unnamed in the runner's cases list; I did not re-inspect that evidence after
cleanup.

## 4. Purity conflict: Z9-STAGED and Z9g (options; none chosen)

**Findings.** Of the 20 findings, 18 are engine string literals equal to the configuration's
`executed_suffixes` values (R6.CORE.3: a literal equal to a value-set string):

- the two floor tuples `findings.py:23` and `reconcile.py:22`, 10 findings;
- 8 generic `.py`/`.lean` uses: `checker.py:128`, `cli.py:140`, `config.py:134`, `execution.py:229`,
  `:240`, `:256` and `:893`, and `purity.py:143`. `execution.py:893` is new in V6; the others pre-exist.

The other 2 findings are N2. The conflict is inside the design: R6.CFG.4 (D7) fixes the floor and requires a
list without it to be ERROR, so the engine must know the floor. R6.CORE.5's allowlist admits only field
names, schema ids and enumerations.

**Options.**

- **(a) Allowlist.** Name the design-fixed floor in R6.CORE.5's allowlist. This is a design amendment to
  R6.CORE.5 and needs an owner decision.
- **(b) Scoped protocol literals (r3, 7235767448).** Add the five suffixes with routine scopes and limits.
  This needs owner approval, for three reasons:
  - r3 was adopted "exact";
  - its registry lint (`_enum_rx`) would reject `.py`-shaped literals;
  - its scope covers routine bodies only, while both floor tuples are module-level assignments.
- **(c) Z9f-style relocation (7225269673).** Move the floor to a pinned file outside production engine lint,
  with the three safeguards: exact bytes, out-of-scope verification and an engine countercase. This removes
  only the 10 floor findings. The 8 generic `endswith('.py')` and `pkg + '.py'` uses would still need
  rewriting, which goes beyond minimum change. It also needs owner adoption as a new scope.
- **(d) Value-set narrowing.** Exclude the values of design-fixed configuration fields from R6.CORE.3's value
  set. This is a design change to R6.CORE.3.
- **(e) Leave Z9-STAGED and Z9g FAIL** pending the owner's decision. No requirement is weakened.

N2 should be fixed under any option.

## 5. RT-SHIFT: 209 deny matches (design gap, not a tool defect)

- The case's result has 212 items: 209 `deny-match` (DR-1 141, DR-4 66, DR-5 2) and 3 `record-invalid`.
- The deny matches spread across unshifted corpus files: Structure.md 78, FULL 45, Substratum.md 22,
  ch02 11, and others. The `record-invalid` items are rule records such as `rules/dr-deny-v1.json` with "no
  review record".
- The property the row measures holds: all 269 sites in `papers/Main.md` and the FULL book are `moved` with
  `line_delta` 1.

**Why the run fails.** R6.PROF.4 exempts only the role trees E and H from deny profiles. E' is a distinct
tree, so the plan's deny rules run on the retired forms it inherits from E, as the text requires. The
unreviewed rule records are RT-E's own NOT RUN reason (OBL-3).

**The gap.** RT-SHIFT carries no `not_run` condition and keeps a PASS expectation taken from V1-124. The fix
belongs to the owner or the design. Options:

- RT-E's OBL-3 `not_run` condition, together with an exemption or expectation for a shift-only mutant of E;
- or the sites invariant with an outcome other than PASS.

## 6. Reproduction

**Procedure.**

- The fixture was rebuilt with `build_fixture.py --main feca0cd4… --tool 9104bc5e…` in a private bare
  repository. Bindings:
  - T_fix `8216dd8f` (parents feca0cd4, 9104bc5e);
  - B `39d296a3`;
  - S `7f5aaace`;
  - M_rep `b678e674`.
- The run used V6's fixed `run_fixture.sh` (byte-identical copy, sha256 `9289fa01…`) on a detached worktree
  at 9104bc5e. a1_controls ran with `--skip-sweeps`, TOOL_BASE was `feca0cd4`, and PREVIEW equalled T_fix.

**Result.** Every step's exit equals V6's fr2: purity 20, a1-controls 1, gate 20, all others 0. The gate
gives GATE_FAIL with **PASS 400 / NOT RUN 194 / FAIL 26** over 620 rows. Against V6's kept
`fr2-gate-result.json`:

- the id set is identical;
- every row's status, findings and details are identical;
- `rows.tsv` is byte-identical;
- the only field difference is REP-BUILD's `actual`, which holds commit ids and stays NOT RUN.

None of the 26 FAILs is new: all are FAIL in V6's fixture-independent baseline r7 and in fr1.

**FAILs by cause.**

| Cause | Rows |
|---|---|
| No runner record (missing-id) | DELEG-REGEN, PROF-LANDING-LIST, PROF-PARAMS-LINT, RESOLUTION-SCHEMA; SW1 and SW2 (sweeps skipped) |
| Engine behaviour differs from the expectation (runner FAIL) | CONFIG-REFS, DELEG-RECDIR, HIT-REPLACEMENT, LC-7, OUT-ADAPTERS, OUT-EXPLAIN, REVIEW-SCHEMA, S11-7, S1r |
| Runner partly built: cases without evidence | RECON-ENUM (cases 4, 6, 7, 8 unbuilt, plus N1), RECON-FIELDS, RECON-SCHEMA (also a mismatch), REPRO-DOUBLE, SUPERSEDES-RESOLVE (also `no_stop`) |
| Runner PASS, gate does not hold | RDIR-25 (its dependencies RECON-FIELDS, RECON-SCHEMA and REVIEW-SCHEMA FAIL; RECON-OPB is now a PASS dependency), RT-I7A (fixed operands not bound), V3-countercontrol (invariants not attested) |
| Design conflicts | Z9-STAGED and Z9g (sec. 4, plus N2), RT-SHIFT (sec. 5) |

Spot-checks: V6's D2 negative (reproduced), V6's postconditions-off negative (reproduced), and two RECON-OPB
mutations of my own (sec. 2, N3).

**Kept files** (sha256), in `SP/rv-int2/final/`:

- `gate-result.json` `8c0f251d076730470399d6c7234996e34fcb7a331a7ee79472b5e8269035897f`
- `rows.tsv` `3bca42a984cc71293b4e273d59edd76103d72f0813ea4b7dc737d2f0b1a2c81b`
- `evidence-digest.txt` `ce0a56803c809de6b3aa87c7d8bf98ab3095df78f9746ee8a15c5d7cd14e5a5e`
- `bindings.json` `e9448b9d8ebf929ca2e559e030c04ed61e1d944510ea8bb973a272c1fd574bc5`
- `steps.tsv`, `run.log`
- the mutation scripts, in `SP/rv-int2/neg/`

The worktree, run outputs and fixture repository were removed. No push, PR, comment, CI or GitHub write was
made.
