# RECONSTRUCTED tool-acceptance fixture of the A1 ledger coverage tool

**Status: RECONSTRUCTED evidence.** Built locally in this session (2026-11-28) for PR #1577 task V1. It is not the
recovered original fixture: the original B/S/M objects were built in a lost workspace, were never pushed and cannot be
fetched. Nothing here was pushed, dispatched or written to GitHub, and no object was written to the shared store.
The fixture is a synthetic counterpart for tool acceptance only (Amendment 11 §2.1: "Such a fixture can be synthetic
with the equivalent verified roles permitted by staging r2 §2"). It supplies no live representative binding, no
candidate-F evidence and no reviewed record: its reviews are made by the tool's own fixture identity strings.

## Recipe

    python3 -I build_fixture.py --repo PRIVATE.git --alternate <clone>/.git/objects --out bindings.json

The script creates PRIVATE.git (bare) if needed, writes the shared store's object directory to its
`objects/info/alternates`, and writes new objects and `refs/fixture/{T_fix,B,S,M_rep}` there only. Git runs with no
system or global configuration, `TZ=UTC`, `LC_ALL=C`, fixed author and committer names, e-mails and dates, so two
builds give identical commit ids (verified: `repo.git` and `rebuild.git` produce byte-identical `bindings.json`).

Exact inputs (all read from Git objects):

| Input | Commit | Path |
|---|---|---|
| tool base (origin/main) | `9be526b6458c53bb7801d094227ec27503121269` | whole tree |
| tool candidate | `e9d75a323dee65ce62a67562be78f2cf6bc97f9a` | whole tree |
| unfilled template | e9d75a32 | `verification/audits/foundations/ledger-coverage-tool-20261123/rep/control-instance.json` |
| allow rules W1-b, W1-c, W1-d, W2-a, W2-b | e9d75a32 | `verification/audits/foundations/ledger-coverage-tool-20261123/rules/w1-w2-allow-v3.json` |
| custody archive | B (bytes from e9d75a32) | `verification/audits/foundations/a1exit-staging-amendment-20261126/CUSTODY.json` |
| role selectors | e9d75a32 | `tools/ledger_coverage/record_authority.py` (`transition_roles`, descriptor name and schema) |
| fixture identities | e9d75a32 | `tools/ledger_coverage/adapters/identity_fixture.py` (`WRITER`, `REVIEWER`, `WIDENER`) |

## Construction

1. **T_fix**, the fixture's tool landing: the preview merge exactly as the workflow's `control gate` step builds it
   (`merge-tree --write-tree MAIN TOOL`, parents MAIN and TOOL, name `A1 tool preview`, date `1700000000 +0000`). Its
   complete first-parent delta from MAIN is 103 regular paths, all inside R6.PLACE.8/M8-11 scope.
2. **B** (first parent T_fix) adds the two designated roots at the paths `record_authority.transition_roles` fixes:
   - class root `ledger-coverage-tool-20261123/records/a1-staging-class-root.json`: `oi-side-change-classes/1`,
     `record_id` `a1-staging-tool-landing`, `supersedes: null`, one class `tool-landing` whose pins are the complete
     T_fix delta (path and SHA-256 of every changed blob, the template included) and whose prefixes are the permitted
     landing prefixes the delta touches;
   - allow root `a1exit-deletion-20261121/a1-staging-allow-root.json`: `oi-term-rules/2`, `record_id`
     `a1-staging-w1-w2`, `supersedes: null`, the five rules copied unchanged from `w1-w2-allow-v3.json`.
   The custody archive is already present at B by the tool landing.
3. **S** (single parent B) adds, in the plan record directory `a1exit-deletion-20261121/`:
   - the transition descriptor `a1-staging-transition.json` (closed keys `schema`, `base` = B, `custody`,
     `class_root`, `allow_root`);
   - `reviews/`: an ordinary review of each root and the designated allow root's widening review
     (`replaces: null`), each with `revision` = B, independence declaration, an `accept` verdict per item;
   - CFG `retirement-config.json`: the unfilled template with its holes filled (class root in `roles` and
     `records`, allow root in `rules`, by `rep_instance.fill`'s walk), the three review records appended to `records`;
   - `execution-control-config.json`: CFG with the checker companion appended to the ledger adapter, taken from
     CFG's `repo` profile source (the only difference `a1_controls.execution_control_config` admits besides reviews
     and `config_id`).
4. **M_rep** (single parent B): B's tree, a distinct commit after B on its first-parent line.

## Interpretations (each a reading of an adopted requirement; reviewer to confirm)

See REPORT.md section 4 for the list with citations, and section 5 for the open decisions.
