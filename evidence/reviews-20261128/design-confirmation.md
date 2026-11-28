# Independent paper review: A1 ledger coverage tool, design ambiguities D1-D7 and expectation defects E1-E3

Reviewer: independent non-author review session. This is a paper review only. No code was changed and nothing was run, pushed or commented.
Subject: commit `67a38b20c8078fefb5a5d3e2dc90a6683f131171` (branch `tools/a1-v5-engine-20261128`).
Design: `verification/audits/foundations/a1exit-design-r6-20261125/` (DESIGN-r6.md, AMENDMENT-1..11, EXPECTATIONS.json).
Staging: `verification/audits/foundations/a1exit-staging-amendment-20261126/` (AMENDMENT.md = staging r2, AMENDMENT-S-2.md). S-2 is treated as in force because AMENDMENT-10 amends it.
Code: `tools/ledger_coverage/`, at the same commit.
Line numbers below are for DESIGN-r6.md ("D:") and EXPECTATIONS.json ("X:") at that commit. Code lines are `file:line` at that commit.

Classification vocabulary used: (a) a genuine design gap or conflict that needs an owner decision; (b) an expectation defect, for which the governing requirement and a minimal row correction are given; (c) an implementation defect that can be fixed under the existing text; (d) not an issue. R6.GATE.17 (D:3528-3538) applies to every item: until an owner decision or an owner-approved expectation change is made, the affected row keeps the status the gate computed. Its cause is classified `unresolved` (for (a)) or `implementation-defect` (for (c)). No expectation is edited to match the tool.

## Summary

| Item | Verdict | Owner decision needed |
|---|---|---|
| D1 mirror identity at the landing | (a) gap: the design never defines which tree bytes "mirror identity" compares, and on the edit-pair reading case 4 cannot fail. Separately, (c): the trial does not evaluate mirrors at the landing at all. | yes |
| D2 HP `context` keys | (a) schema gap: key names are missing. The comparison operand at the landing is mostly fixed by R6.RECON.23's carry-over rule. Separately, (c): op B never checks the HP `context` binding even at X. | yes (keys) |
| D3 op B verdicts in op C | (a) gap: the design presumes the verdicts but gives them no source. The implementer's proposal is the best option, with one correction (records come from the configuration). | yes |
| D4 R6.RECON.26 (iii) vs (v) | (a) conflict inside one requirement. The tool follows (iii); FINDING-LINEAGE case 8 follows (v). | yes |
| D5 REPRO-PYVER interpreter version | (b) the row's evidence list omits what R6.GATE.8 needs, plus (c) the gate does not check that the versions are distinct | owner approves the row change |
| D6 harness-mode designated root | (c) implementation defect (or a fixture defect). Staging r2 §2 and Amendment 11 §2.1 already provide verified fixture roles. | no |
| D7 `executed_suffixes` | (c) implementation change only. It also requires dropping `notes`/`sites` from the loader. No frozen configuration is affected; one unfrozen template changes. | no |
| E1 O3-FILTER procedure lib | (b) `oracle` must be `prerun`. The `decl` entry in the control catalogue is also an erratum. | owner approves the row change |
| E2 RECON-ENUM case 1 | (b) confirmed. A mixed reconciled/base-drift result is impossible under RC10/RC11. | owner approves the row change |
| E3 FINDING-FORM case 12 | (b) confirmed. The row must say "byte-equal", not just "equals". | owner approves the row change |

## D1. RECON-TRIAL case 4: which bytes "mirror identity" compares at the landing

**Texts.**
- R6.CLASS.7 (D:3070-3080). `mirror-mismatch` is "a mirror whose text differs from its source where the plan requires byte identity".
- R6.PIPE.12 (D:1128). The subject `mirror` has the anchor "edit id pair (`mirror_of`)", the context "none", and the source "`edits.json` at `F`".
- R6.PLAN.9 (D:4551-4553). "Item 8 (mirrors byte-identical) maps to `execution` with the subject `mirror`. Countercontrol: the FULL mirror text altered."
- The plan's own item-8 check is `mirror_parity` in `inputs/edits_check.py:552-573`. It compares the edit-list entries' `old`/`new`/`old_step2`/`new_step2`. It is a check of the plan, not of a tree.
- R6.RECON.23 (b) (D:5366-5368). The trial evaluates at the landing "the postconditions op C evaluates at `X` (R6.TREE.9), the pin postconditions and mirror identity among them".
- R6.RECON.23 (D:5414-5416) speaks of "a new finding in a path that does not differ (for example a mirror or pin finding produced by a change to its counterpart)". The route table row for items without a line (D:5447) reads "anew: the postcondition ... under its own requirement".
- R6.TREE.12 (D:4813ff). A conflicting ledgered path at the landing equals "`M`'s bytes with `C`'s splices applied at their `M`-translated offsets".
- R6.RECON.19 (D:5300). "A record never replaces the composition."
- RECON-TRIAL case 4 (X:24444) is "M changes one file of a mirror pair and not the other (a run-level item naming the drifted file)", with expected FAIL `base-drift`, `reconciled-state`.

**Code.** `engine/execution.py:220-225` (`mirrors()`) compares only the ledger splices' `new_sha256`/`old_sha256`. `trial()` (`execution.py:812-890`) re-evaluates only the pins at the landing (`:871-885`). It never calls `mirrors()`, `retained()` or any other postcondition there.

**Analysis.** At X, R6.TREE.9 (D:4791-4796) makes every ledgered file equal "`H` plus its splices". So at X, equal splice hashes imply equal image bytes, and the ledger comparison satisfies R6.CLASS.7.

At the landing that implication is replaced by the composition. The composition writes each splice's `new` bytes verbatim at its translated offset, and no record can replace it. As a result, on the edit-pair reading (the reading R6.PIPE.12, R6.PLAN.9 and the plan's checker all use), mirror identity cannot be broken by any change of M at any landing. That holds whether it is evaluated on the ledger, as the engine does, or on the composed image bytes. Case 4 then expects a FAIL that no plan-faithful mirror postcondition can produce.

Case 4 and the run-level sentence of R6.RECON.23 presuppose a tree-level notion of "the mirror's text" that extends beyond the splice images, for example the lines that hold them. The design defines no such extent: the anchor is the edit pair and the context is "none".

So this is (a), a genuine gap. It is not an expectation defect, because the expectation does not contradict a stated requirement. It names an object the requirements leave undefined.

There is also a (c) under every reading. R6.RECON.23 requires the postconditions to be evaluated "anew" at the landing "under [their] own requirement", and the trial omits mirrors and the other R6.TREE.9 postconditions (retained edits among them). The fix is to evaluate them on the landing tree and treat any item that X does not have as new, keyed as R6.RECON.23 prescribes for items without a line.

**Options.**
- A. Define tree-level mirror identity everywhere, at X and at the landing. Each mirror pair's text is the full lines that hold the source splice's image and the mirror splice's image, located at the evaluated tree (translated at the landing by R6.TREE.13). Those lines must be byte-identical. Consequence: this adds a new FAIL condition at X. It could fail on real FULL/chapter lines that legitimately differ outside the edited bytes (AGENTS.md §A.14 makes them parallel sources, not copies). It needs a purpose check on `X_rep` before adoption.
- A'. Define the line-extent relation, but use it only in the reconciled-state trial and only relationally: a pair whose lines are identical at X and differ at the landing is a new run-level finding. Pairs that already differ at X give no item. Consequence: every X verdict is preserved, case 4 gets a defined object (its fixture must change a line that holds one image), and the run-level semantics of R6.RECON.23 are met.
- B. Keep the edit-pair reading and restate case 4 by an owner-approved expectation change as a positive case: "mirror identity evaluated anew holds". Consequence: the trial loses its only check that M breaks a mirror pair outside the splices, and that check passes to the R6.RECON.25 review.

**Recommendation.** A', together with the (c) fix: evaluate every R6.TREE.9 postcondition anew at the landing. Until the owner decides, RECON-TRIAL stays non-PASS. Case 4 is `unresolved` under R6.GATE.17, and the evidence that would settle it is the owner's definition of the extent.

## D2. RECON-TRIAL case 25: key names of R6.HP.4's `context`

**Texts.**
- R6.HP.4 (D:1372-1373): "`context`: the pin and `H` context hashes plus a semantic statement, required when sec. 6 marks the site and its context changed in `E..H`". No key names are given. Every other R6.HP.4 field names its subkeys (for example `steps`: "commit, parent, position, `pre_sha256` and `post_sha256`").
- R6.HP.13 (D:1443-1446). The E..H context item "is resolved only by the `context` field of that site's HP adjudication".
- R6.HP.14 (D:1449-1453): "A record resolves a site only when every fingerprint it carries matches exactly."
- R6.CTX.2 (D:1465-1469) names the hashes in results (`pin_context_sha256`, `current_context_sha256`). R6.CTX.7 (D:1520-1527) names the context-adjudication keys (`from_context_sha256`, `to_context_sha256`, structure pair).
- R6.RECON.23 (D:5384-5385): "for an HP adjudication, its line sha256 at the site's position and, where it binds a context, both context hashes". The route table (D:5443) reads "does not hold: a bound context hash differs; kept 17; does not hold 25".
- The carry-over paragraph (D:5427-5433) requires "its context hash ... equal those at `X` or be matched by a context adjudication that applies at the landing".
- No `oi-hp-adjudication/1` record with a `context` exists at the commit. Only the design, INVENTORY, MAPPING and FRESH-AUTHORIZATION files mention the schema. Sec. 23.1's key tables (R6.RECON.29-36) cover only the reconciliation-route kinds.

**Code.** `execution.py:728-729` treats any truthy `context` as not-established (fail-closed). `pipeline.py:510-524` (`check_hp_record`) never reads `context` at X.

**Verdict.** (a), a schema gap. The keys of a reviewer-authored record cannot be invented by the tool: an author and the tool must agree on them, and R6.HP.14's exact-match rule needs named fingerprints.

The comparison operand at the landing is largely fixed already by the carry-over paragraph: the landing context is compared with X's context, or with an applying context adjudication. The record's own pin/H hashes are E..H facts that M cannot change. A residual ambiguity remains: "a bound context hash differs" can be read as comparing the landing context with the record's H-side hash. That reading coincides with the carry-over rule only when H..X leaves the context unchanged.

Also (c), independent of the key names: op B at X does not check a `context` the record carries against the walk's pin and H context. R6.HP.13 and R6.HP.14 require that check. It becomes implementable once the keys exist.

**Options.**
- A. Adopt keys that mirror R6.CTX.7: `context: {from_context_sha256 (at the pin), to_context_sha256 (at H), statement}`, strictly parsed. A missing or extra key is `record-invalid`. At X, both hashes must equal the walk's values exactly (R6.HP.14). At the landing, the record's hashes are re-checked as at X, and the site's context and structure at its located position must equal X's or be matched by a context adjudication that applies there (the carry-over rule; does not hold otherwise).
- B. Adopt other names, for example `pin_context_sha256`/`h_context_sha256`, with the same semantics.
- C. Defer. RECON-TRIAL case 17 stays FAIL and case 25 gives `not-established` instead of `does-not-hold`. Both are `unresolved` under R6.GATE.17.

**Recommendation.** A. It reuses an existing vocabulary, adds no new trust, and makes case 17 achievable and case 25 decidable. Fail-closed until then: the current `not-established` behaviour is correct and must stay.

## D3. How op C obtains op B's verdicts at X for the reconciled-state trial

**Texts.**
- R6.RECON.23 (D:5395-5401, 5423-5427): "Op B is not repeated at the landing: op B's site verdicts at `X` carry over to the landing ... only under the carry-over condition ...; for any other such site, a hold or resolution that depends on its verdict is not established."
- R6.PIPE.2 (D:1039-1051). The table lists op C's roles as "`H`, `X`, `C`, `M`, `L`" and op B's as "`E`, `H`, `X`".
- R6.PIPE.3 (D:1053-1063). Op C's flags do not include `--segment` or `--hp`, and "This list is the parser ... any difference is a finding".
- R6.PLAN.4 (D:4507-4512) fixes the plan's op B run: `coverage --commit X --segment E..H --segment H..X=F:ledger.json --hp F:hp.json --classify F:...`.
- R6.PIPE.6 (D:1076-1085). With no `--segment`, op B uses one segment, "of kind `hp` when an HP obligation of the configuration names it".
- R6.CFG.4 `records` (D:6309-6315) is "every record and review record the run may use".

**Code.** `cli.py:1809-1816` calls `exmod.trial(...)` without `coverage`, so `trial_sites` returns `{}` (`execution.py:652-654`). Site-held hits are then unresolved at both trees, and their X-side items are added to op C's result as unclassified. That fails closed, but under the wrong class, where R6.RECON.23 prescribes "not established".

**Verdict.** (a). The proposal is not implied by the text. R6.RECON.23 presupposes the verdicts, but the operation table, the parser list and op C's role set give op C neither op B's inputs nor a channel for its result. Either route is a design change: computing in-process, which reads `E` and the site map outside op C's listed roles, or importing a result, which adds a flag.

**Options.**
- A (the implementer's proposal, refined). Op C runs op B's pipeline in-process at X. The chain is pin..H (the configuration's HP obligation segment, as R6.PIPE.6 derives it), then H..X ledgered by op C's own `--ledger`, which must be the configuration's ledger. HP, context and hit-classification records are the configuration's `records` in chain mode and the admitted `--classify` set in harness mode. That matches R6.PLAN.4's inputs. Correction to the proposal: in chain mode the records must be the configuration's, not whatever `--classify` supplies, so that the internal verdicts equal those of the plan's op B run. The internal op B's own items are not op C items. Its inputs and a digest of its site states are recorded in op C's result. A required test checks that, for equal inputs, the internal site verdicts equal a standalone `coverage` run's verdicts. Consequence: R6.PIPE.2's op C role set gains `E` (reads only). No new trust input is added.
- B. Op C takes a retained op B result by a new flag, bound by sha256 and checked for equal configuration, `F`, X and records. Consequence: a new input surface whose binding must itself be verified by the consumer and the gate. It is more complex and adds attestation risk.
- C. No source. Every hold or verdict-dependent resolution in a drifted path is not established (FAIL `context-meaning-unverified`). Consequence: the trial can never keep a site hold. Cases 20, 31 and 23 become unachievable, and the positive cases fail.

**Recommendation.** A, with the correction above. Until it is decided, the engine should at least emit the "not established" outcome the text prescribes for verdict-dependent holds in drifted paths, rather than unclassified X items. That is a (c) correction under the existing text, and the row stays non-PASS.

## D4. R6.RECON.26 (iii) global fallback versus (v) lineage-scoped migration match; FINDING-LINEAGE case 8

**Texts.**
- (iii) (D:5605-5613). A finding whose element "differs from the named configuration's ledger ... binds, besides the lineage where one is readable, every configuration whose ledger carries one of its edits, whatever its lineage or retirement; here a ledger carries an edit when it holds the edit's id, an id the edit was renamed to under R6.RECON.28, or an edit of the target's path whose old bytes hash to the target's `old_sha256`."
- (v) (D:5621-5628): "The id match and the migration match are scoped to the plan lineage. ... A configuration bound only by an id collision (through the fallback of (iii), its edit of that id lying on another path, and not bound at run level under (iv)) proceeds by a new freeze that renames the colliding id, through an AGENTS.md sec. A.48 item 3 migration where records cite it."
- R6.RECON.28 (D:5676-5678): "the tool maps a finding's edit id through every such record that the configuration, or a configuration on its `supersedes` chain, references". Here "the configuration" is the run's configuration.
- FINDING-LINEAGE case 8 (X:26504) expects the other retirement, renamed under a recorded migration with a different target, to be not blocked.

**Code.** `category3.py:1077-1088` (`carried_ids`). Under `global_scope` it follows the run configuration's migrations (`b.migrations`) for every configuration. That is reading (iii), so case 8 is blocked.

**Verdict.** (a), a conflict inside one requirement. The fallback deliberately makes the id match global, and (v) acknowledges this in its own words: "bound only by an id collision (through the fallback of (iii))". For the migration match, however, the two clauses disagree. (iii) makes it global. (v) both says it is lineage-scoped and prescribes, as the remedy, a rename "through an ... A.48 item 3 migration". Under (iii) that remedy re-binds the configuration at once: R6.RECON.28 maps the finding's id through the renaming configuration's own migration to the new id, which its ledger holds. So (v)'s remedy is self-defeating under (iii) whenever records cite the id.

Semantically, (iii)'s phrase "an id *the edit* was renamed to" refers to the invalidated edit. A rename of a different edit that merely shares the id string is not a rename of that edit. R6.RECON.28's mechanism cannot tell the two apart, because it maps by string through the run configuration's chain. The expectation follows (v), so it is not an expectation defect. The tool follows (iii), so it is not an implementation defect either. The text must be reconciled.

**Options.**
- A. Under the fallback, the migration match follows only the migrations recorded in the plan lineage of the finding's named configuration, when that configuration is readable. When it cannot be resolved, so that no lineage is readable, the migration match follows every configuration's chain (global), as now. The global id-and-path and old-bytes matches are unchanged. Consequence: case 8 proceeds; cases 5, 6 and 9 (configuration absent or unresolvable) remain blocked. A configuration bound only by a string collision on another path, with a different target, can proceed by a reviewed, owner-approved A.48 migration. Residual: a fork that copies the invalidated edit to another path under a new id with rewritten old bytes was already the stated residual of (v)/R6.RECON.28.
- B. (iii) as written (global migration match). Consequence: case 8 must be restated by owner-approved expectation change to FAIL `retirement-blocked`. An unrelated retirement with a cited colliding id can then proceed only by a reassessment of an edit it never carried, or by removing its edit. That contradicts (v)'s explicit route and creates a deadlock.

**Recommendation.** A. It preserves every binding where the finding's lineage is unknown and every byte-level match, and it removes the self-contradiction. Until decided, the tool keeps (iii) (blocked, fail-closed), and FINDING-LINEAGE case 8 is `unresolved`.

## D5. REPRO-PYVER: is the interpreter version required in retained evidence?

**Texts.**
- R6.REPRO.3 (D:6641-6643): "`record_checks.anchors_sha256` is equal across two runs and across two distinct CPython minor versions".
- R6.GATE.8 (D:3296-3297): "The gate derives `actual` itself and does not trust the runner's `actual` or `status`". For procedural gate-evaluated libs, it "computes the predicate from retained raw evidence". The `hash` lib (D:3314) is "equality of `engine.blob_sha256` across two results".
- R6.GATE.7 (D:3270-3287) lists the manifest contents: argv, exit status, result, listing, mutation, bindings, sha256. No interpreter identity is included.
- R6.REPRO.1 (D:6619-6635) lists the result fields. No interpreter version is among them.
- The row (X:21872ff) has `"equal_across": "two runs and two distinct CPython minor versions"` with evidence `["result.json of each run under each of the two CPython minor versions"]`.

**Code.** The runner (`adapters/r6_row_controls.py:426-466`) attests `python` per run. The gate (`gate/control_gate.py:4895-4906`) compares the engine hashes and `anchors_sha256` only. It never establishes that two distinct CPython minor versions ran.

**Verdict.** (b) + (c). The design does require the version to be derivable. R6.GATE.8 forbids resting the `equal_across` invariant on the runner's attestation, and R6.REPRO.3 makes distinct versions part of the property. The row's evidence list names nothing from which the gate could derive it, so the row misstates what R6.GATE.8 and R6.REPRO.3 require. A result-schema change is not needed: R6.GATE.7 lets a procedure name further raw evidence.

Minimal row correction, owner-approved, naming R6.REPRO.3 and R6.GATE.8: change `procedure.evidence` to

`["result.json of each run under each of the two CPython minor versions", "per run, an interpreter-identity file (sys.implementation.name and sys.version_info) written in the same job by the executable that the run's retained argv names"]`.

The implementation then fails the row unless both files show `cpython` and two distinct (major, minor) pairs, and each executable path equals the corresponding argv[0]. This remains "attested with checked evidence", the strongest form available short of a result field.

The alternative is to add an interpreter field to `result.json` (an R6.REPRO.1 and schema change). It is stronger, because the tool itself records the field, but it is broader.

Until decided, the gate should fail the `equal_across` invariant as underivable rather than pass it silently. The current pass is an implementation defect.

## D6. Harness mode: designated allow root with a widening review carrying `replaces: null`

**Texts.**
- Staging r2 §2, "Initial widening review" (staging AMENDMENT.md:45): "`replaces` is explicitly present with JSON `null`. This narrow form is valid only when the record is the exact designated root".
- The representative-controls paragraph (AMENDMENT.md:39): "the reviewed control inputs supply a verified record snapshot `S` ... Apply the same bounded namespace and records checks to that snapshot. An in-process synthetic fixture may supply its own equivalent complete `B..S` test objects."
- Amendment 11 §2.1: "Such a fixture can be synthetic with the equivalent verified roles permitted by staging r2 §2" and "If it uses the staging roles, its implementation-time test binds the equivalent complete fixture objects under staging r2 §2."

**Code.** `engine/config.py:402-405` sets `designated_roots` only from `transition_admission` in chain mode. `engine/records.py:604-609` therefore rejects `replaces: null` in harness mode.

**Verdict.** (c). The design already provides how a harness or fixture run designates a root: through a verified fixture `B..S` run under the same bounded namespace and records checks. So there is no gap.

The engine should derive `designated_roots` in harness mode by running the same transition and namespace checks on the snapshot and B..S objects the fixture supplies. It must never take the roots from a caller assertion. Where no verified B..S is supplied, the current refusal (`record-invalid`) is correct, and the fault lies with the fixture: S11-7 and S1r must then supply B..S or use a non-root widening review. Either way the fix lies in the implementation or the fixture, and no expectation changes.

## D7. CONFIG-REFS: `executed_suffixes` required by R6.CFG.4, rejected by the loader

**Texts.**
- R6.CFG.4 (D:6277-6278, 6296-6299): "All fields below are required unless marked optional ... `executed_suffixes`: a non-empty array of file-name suffixes ...; it contains `.py`, `.lean`, `.yml`, `.yaml` and `.sh` ... and a list lacking one of them is ERROR `CONFIG_INVALID`".
- AMENDMENT-6.md:416: "configuration fixtures add `executed_suffixes`".
- CONFIG-REFS (X:27649ff): case 1 positive, case 2 countercase, and case 8 "a configuration with a top-level notes or sites key" giving ERROR `CONFIG_INVALID`.

**Code.** `engine/config.py:16-20` has `required` without `executed_suffixes` and `optional = ['notes', 'sites']`, and `:250-252` refuses unknown keys. `category3.py:967` already unions the configuration's suffixes with the floor.

**Verdict.** (c), an implementation change only:
- add `executed_suffixes` to `required`;
- validate it as a non-empty array of strings that contains the floor, otherwise `CONFIG_INVALID`;
- remove `notes` and `sites` from `optional`, which R6.CFG.4 does not list and which case 8 must refuse.

**Migration.** No frozen configuration exists. No `F` is designated, and R6.CFG.3 (D:6274) applies only after `F`. The only `oi-retirement-config/1` file at the commit is the unfilled template `verification/audits/foundations/ledger-coverage-tool-20261123/rep/control-instance.json` (sha256 `91a7dbdd…08f4`). It is not on `origin/main`. It lacks `executed_suffixes` and carries a top-level `notes`, so a conformant loader refuses it as it stands. It must gain `executed_suffixes` and drop `notes`, and its new blob must be re-pinned in the same change everywhere it is pinned: `.github/workflows/ledger-coverage.yml`, `tools/ledger_coverage/adapters/rep_instance.py` and `tools/ledger_coverage/gate/control_gate.py`. The synthetic configurations are generated in code. No migration record and no A.48 migration is involved.

## E1. O3-FILTER: procedure lib `oracle`

**Texts.**
- R6.GATE.8 (D:3323, 3328): "`prerun`: step exit file, marker listing, sentinel, import trace" and "`oracle`: the tool result against P's retained output".
- R6.GATE.7 (D:3285, 3287) lists the evidence: "for host-process properties, the step exit file, the marker-path listing taken after the step ..." and "for an external oracle, P's outputs as files".
- R6.DELEG.3 (D:2793): "No clone runs a configured smudge filter."
- The catalogue row (D:4220) lists O3-FILTER as `decl`. The expectation row (X:6146ff) has `predicate_kind: procedural`, `lib: oracle` and evidence "marker listing per case".
- R6.CTRL.28 (D:3879ff) makes O3-FILTER a runner-only row whose expectation is unsettled until its predicate is checked (OBL-25).

**Verdict.** (b). P (the plan's checker) has no output for a smudge-filter property, so `oracle` cannot be evaluated. The row's own evidence (a marker listing after the step) and its invariants (`marker_written`, `clone_checked_out`) match the host-process kind, `prerun`. An "independent oracle" would give `oracle` a meaning R6.GATE.8 does not have, so that option is rejected.

Minimal correction, owner-approved, naming R6.GATE.8, R6.GATE.7 and R6.DELEG.3, made within the OBL-25 check that R6.CTRL.28 requires:

`"procedure": {"name": "smudge-filter", "lib": "prerun", "evidence": ["step exit file per case", "marker listing per case, taken after the step", "the clone's checked-out commit and tree ids per case"]}`

The third item is needed for the gate to derive `clone_checked_out` itself (R6.GATE.8). If the owner wants the strictly minimal change, change only `lib`, and record that the `clone_checked_out` invariant is then attested rather than derived.

The catalogue entry `decl` at D:4220 is also wrong: one tool run's `result.json` cannot show a filter's side effect. It should read `proc`. This is a design-text erratum for the same owner change. It does not affect the R6.GATE.12 correspondence, which does not compare kinds.

## E2. RECON-ENUM case 1: "two reconciled, one base-drift"

**Texts.**
- R6.RECON.15 (D:5277-5282): "If a ledgered file that differs between `H` and `M` is covered by no locally valid entry, RC10 fails for every entry of the run, naming that file."
- R6.RECON.18 (D:5296-5298): "If any condition fails, the record does not apply: the path stays `base-drift`."
- R6.RECON.22 (D:5347ff): `reconciled` only "when every condition RC1-RC14 holds".
- R6.RECON.16 (RC11, D:5284ff) gives the same global failure for an uncovered corpus path.
- RECON-MULTI case 3 already asserts the global RC10 behaviour.
- The row is X:24110ff; its `equals` text is at X:24139.

**Verdict.** (b), confirmed. Under RC10 and RC11, no run can have one uncovered drifted ledgered or corpus path and also reconciled paths. The expected mixed enumeration contradicts R6.RECON.15/18/22.

Minimal correction of case 1's `equals` value (governing R6.RECON.15, R6.RECON.18, R6.RECON.22 and R6.RECON.36):

"the result lists exactly one disposition for each path that differs between H and M and is ledgered or corpus: three base-drift; for each of the two covered paths, `record` null and `failed` holding one element naming its covering record whose conditions include RC10; for the uncovered path, `failed` [{record: null, conditions: ["no-record"]}]; no other path has one"

The case text should change "two covered by applying records" to "two covered by locally valid entries". `items_include` (`base-drift` on `$uncovered_path`) is unchanged.

Case 4 ("the same result") asserts only schema form, and under the corrected case 1 it still exercises every R6.RECON.36 key. It needs no change. The positive "reconciled, naming its record" form remains covered by the RECON-MULTI positive cases. No check is lost.

## E3. FINDING-FORM case 12: "equals ... after trimming and case-folding"

**Texts.**
- S-2 S2.5 (staging AMENDMENT-S-2.md:94-104). Detection disqualifies a review "only when its `reviewer` is an identity string byte-equal to the `author`". In every other case it is a genuine finding: "a `reviewer` that is the same identity as the author (S2.2) without being byte-equal to it ... is a form failure that still blocks".
- S-2 sec. 5 replaces R6.RECON.26 Form (i) (S-2:197) and R6.RECON.29's identity-string row (S-2:192). The R6.RECON.29 row being replaced is the trim-and-case-fold rule at D:5710.
- Under S-2 S2.1, surrounding space makes a string not an identity string (S-2:193 mutants).
- The control S2-INVALIDATING-RESPELL is implemented at `adapters/obl29_controls.py:1001-1007`.
- The case text is at X:26275.

**Verdict.** (b), confirmed. As written, a trimmed or case-folded respelling is a genuine finding under S-2 (FAIL `retirement-blocked` + `record-invalid`). That is the opposite of the case's `not_class: retirement-blocked`. Only byte equality yields the stated outcome: no finding, and the record fails lint because a non-independent review counts as no review (S2.5 lint).

Minimal correction, governing R6.RECON.26 Form (i) as replaced by S-2 S2.5: replace "whose reviewer equals the reviewed record's author after trimming and case-folding" with "whose reviewer is byte-equal to the reviewed record's author".

The implementer's "equals the reviewed record's author" is not precise enough: the design still contains the trim-and-fold equality at D:5710. Write "byte-equal". The outcome and invariants are unchanged.
