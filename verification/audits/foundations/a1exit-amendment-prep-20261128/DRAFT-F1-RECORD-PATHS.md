# DRAFT — finding F-1, record by record (paper only; tool and workflow not edited)

Companion to `PREP.md`. Subject: the three plan inputs that `.github/workflows/ledger-coverage.yml` at tool commit
`e9d75a323dee65ce62a67562be78f2cf6bc97f9a` reads from the tool's audit directory
`A = verification/audits/foundations/ledger-coverage-tool-20261123` (`run:` lines 124–136). `D` is the configuration's
directory, the plan's record directory. Paths under `A` land with the tool and are pinned in the tool-landing class
(R6.PLACE.8, R6.TREE.5), so the plan's F cannot change them.

## 1. `delegation-draft.json`: a defect

| | |
|---|---|
| Read by | `item3`…`item13` (l.131), `item14` (l.135), `item14-landing` (l.136): `--delegation "$F:$A/delegation-draft.json"` |
| Governing location | R6.PLACE.6: "The plan's `delegation.json`, `hp.json`, `retirement-config.json`, rule files, `context-adjudications.json` and `hit-classifications.json`, frozen with the plan, live in the amended plan's record directory." R6.PLAN.5 names the flag as `--delegation F:delegation.json`. The draft's own `status` reads "the contract itself belongs in the amended plan record directory at F" |
| Enforcement | `cli.py` l.1629–1633 refuses a `--delegation` whose path differs from `cfg['delegation']['path']`. The configuration therefore has to name the `A` path |
| Why it cannot pass at the final H | The `tex` and `pdf` classes carry `checker_sha256` `101ecdf4…`, the blob of P's `preserve_check.py`. `adapters/deleg_preserve_check.py` refuses any other checker (l.85–86, l.134). OBL-8 requires that checker to change (gaps 1, 2, 5, 7), and its self-test and `STALE` list depend on the ledger base (`preserve_check.py` l.78, l.1245). `coverage-ledger.stale_ids` is re-checked at H. The file's `status` and `author` mark it an unreviewed draft. All of this is decided only after H, which is chosen after the tool lands |
| Defect? | Yes. The workflow departs from R6.PLACE.6 and R6.PLAN.5 (R6.STAT.5: a difference between implementation and requirement is a finding) |
| Required change | In arms `item3|…|item13`, `item14` and `item14-landing`, replace `--delegation "$F:$A/delegation-draft.json"` by `--delegation "$F:$D/delegation.json"`. Nothing else in those arms changes |
| Not affected | The controls that use the draft as a fixed representative input: `adapters/a1_controls.py` l.1328, `adapters/a1_conformance.py` l.864 and `rep/control-instance.json` l.181. They test the tool on fixed inputs, not the plan |

## 2. `records/gr58-hit-classification-v3.json`: a defect in effect, though not in location

| | |
|---|---|
| Read by | `item1-terms` (l.128), `item2-coverage` (l.130), `item7-amended` (l.133) |
| Governing location | No rule places it in the plan directory by name. R6.PLACE.5 lets the tool's audit directory hold "rule files, scope records, HP, context and hit classification records, review records". OBL-7 resolves `papers/GR.md:58` "only by its reviewed hit classification record (sec. 22)", the item-2 records, which R6.ITEM2.3 and R6.REC.9 place in the plan's record directory. R6.ITEM2.1 keeps the gr58 argument of `item2-coverage` as one of "its existing arguments" |
| Why it cannot pass at the final H | Its entry names `tree` `14ac71b4…` (T1′) and `segment` `H..X`. At `e9d75a32` an entry naming a tree other than the evaluated commit is out of scope (`pipeline.py` l.612–623). `terms` passes an empty chain (`cli.py` l.1488), so in `terms` an entry naming any segment is also out of scope. The final X is a new commit, so the record classifies nothing there, and the `ptr` and item-2 hits at GR.md:58 stay unclassified. The line itself is stable: its `line_sha256` `3a7c1098…` is GR.md:58 at T1′, produced by D040 and D041, and GR.md is unchanged on `53c6601a..9be526b6`. The record also says "UNREVIEWED DRAFT" and that "the tool does not admit it" |
| Defect? | Its location is not a defect under R6.PLACE.5. Its use by the arms is: the arms can reach no entry valid at the final X, because one would need `tree` and (for `terms`) `segment` null, and the `A` file is fixed at landing |
| Required change | Put the GR-58 entry, with `tree` and `segment` omitted (null), in `D/hit-classifications.json`, which `item2-coverage` already passes (no change to that arm, whose bytes I2-1 compares). In `item1-terms` and `item7-amended`, replace `--classify "$F:$A/records/gr58-hit-classification-v3.json"` by `--classify "$F:$D/hit-classifications.json"`. v3 stays in `A` and stays referenced by the configuration's `records`, with its supersession chain (v3 supersedes v2) and a non-author review, because `item2-coverage` still passes it: `RecordSet.admit` (`cli.py` l.179–213) reports a `--classify` record that is unreferenced, or whose chain fails `lint_chain`, as RECORD `record-invalid`, before scoping. In `item2-coverage` its T1′ entry is then out of scope, so no duplicate arises (scoping precedes the duplicate check, `pipeline.py` l.623–633). Neither `engine/records.py` nor `engine/schema.py` at `e9d75a32` requires a `tree` or `segment` field. Confirm this against the landed tool. The alternative is a reviewed v4 in `A` with null `tree` and `segment`, landed before DP-2, with the three arms pointing at it. That route changes the `item2-coverage` bytes and so needs an I2-1 expectation change |

## 3. `records/repo-scope-v1.json`: not a defect as placed, but conditional on H

| | |
|---|---|
| Read by | `item11` (l.134): `--scope "$F:$A/records/repo-scope-v1.json"` |
| Governing location | R6.PLACE.5 (scope records may lie in the tool's audit directory); R6.A1CFG.2 ("repo scope … a scope record under `records`"); R6.PLAN.12 writes `--scope F:repo-scope.json`, and R6.PLAN.2 resolves an `F:` path "through the configuration". R6.PLACE.6 does not name scope records |
| Content and H | The record reproduces P's `edits_check.py` classes (`HISTORICAL_PREFIX`, `HISTORICAL_FILE`, `ACTIVE_IN_RECORDS`, source commit `4c79be64`). It names no H, tree or segment. M8-9 discharges ESC-3 by "the configuration's scope record re-derived on `main` at the final H": if that re-derivation reproduces these bytes, the `A` file serves; if it differs, the `A` file cannot be changed. Its `status` reads "UNREVIEWED DRAFT" |
| Defect? | No, provided the re-derivation at H reproduces the bytes. Otherwise the same defect as §1 |
| Required change | None if byte-identical at H. Otherwise replace `--scope "$F:$A/records/repo-scope-v1.json"` by `--scope "$F:$D/repo-scope.json"` (R6.PLAN.12's literal name). R6.PLAN.12 also lists `--rules F:repo-rules.json`. The arm omits it, and the rules come from the configuration's `rules` (`cli.py` l.1471–1475 checks only that a passed rule file is referenced), so the omission changes no outcome |

## 4. Summary for the coordinating writer (before DP-2)

| Arm | Change |
|---|---|
| `item3`…`item13`, `item14`, `item14-landing` | `$F:$A/delegation-draft.json` becomes `$F:$D/delegation.json` (required) |
| `item1-terms`, `item7-amended` | `$F:$A/records/gr58-hit-classification-v3.json` becomes `$F:$D/hit-classifications.json` (required unless v4 in `A`) |
| `item2-coverage` | none (the GR-58 entry goes in `D/hit-classifications.json`) |
| `item11` | none, unless the scope re-derived at H differs from v1; then `$F:$D/repo-scope.json` |

These are corrections of the implementation against R6.PLACE.6, R6.PLAN.5 and OBL-7. They add no mechanism. They
change the workflow blob, so the bytes pinned to it are updated with them: the `tool.workflow` pin of
`rep/control-instance.json` (blob sha256 `e562baeb58ae97e6a36ae0bc7e5bdb83c76e14fafa19f1445f07e15ecb05f93e` at
`e9d75a32`), and any expectation row that pins the workflow bytes or an arm. I2-1 is unaffected, since it compares only
the `item2-coverage` arm (`record_directory_controls.py` `EXPECTED_ARM`).
