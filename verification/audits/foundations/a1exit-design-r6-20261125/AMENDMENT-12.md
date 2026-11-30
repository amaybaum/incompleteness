# r6 amendment 12: clarifications D1 to D4, expectation corrections D5, E1, E2, E3, and the control RECON-OPB

**Owner decision.** amaybaum, in the coordinating session, 2026-11-28, recorded at #1577 comment 7240128780
(2026-11-28T13:42:36Z). The owner's answer, verbatim:

> Approved as drafted: D1–D4 and expectation corrections D5, E1, E2, E3, with the D3 and D4 conditions.

The approved items are those of the independent confirmation review of commit
`67a38b20c8078fefb5a5d3e2dc90a6683f131171` (review-file SHA-256
`8e01877aa3897721c8411ca3835ce9cfbd9afd9620ee1ef7d9d595f8da75819b`), as put to the owner: for D1 its option A',
for D2, D3 and D4 its option A, with the D3 and D4 conditions the record states, and for D5, E1, E2 and E3 its
row corrections.

**Owner decision, Q1 and Q2.** amaybaum, in the coordinating session, 2026-11-28, recorded at #1577 comment
7240799485 (2026-11-28T14:36:44Z). The owner's answer, verbatim:

> Approved:
>
> * Q1: Reword RECON-ENUM case 1 to “two covered by locally valid entries”. Retain the approved E2 expectation unchanged.
>
> * Q2: Add the D3 equality control as a new expectation row and catalogue entry under R6.RECON.23, with the two proposed cases. The control must verify equality with standalone op B and reject inconsistent results.
>
> Complete V7, independently verify the final amendment and integrate it alongside V6.
>
> No other design or expectation changes are authorized. All existing verification requirements and reserved owner gates remain unchanged.

**Owner clarifications, RECON-OPB.** amaybaum, in the coordinating session, 2026-11-28, recorded at #1577 comment
7240876143 (2026-11-28T14:42:54Z). The owner's answer, verbatim:

> The V7 changes are consistent with my previous approval.
>
> Approved clarifications:
>
> * Runner field: `null` is acceptable during design preparation. V6 must implement and register the runner before verification acceptance.
>
> * Requirement citation: R6.RECON.23 is appropriate.
>
> * Requirement control lists: Adding RECON-OPB to `REQUIREMENTS.json` and the corresponding design text is authorized. This is necessary traceability, not an additional substantive requirement.
>
> * Catalogue kind: Prefer `proc`, because the control compares separate executions, input identities and recorded digests. Confirm this classification against the existing catalogue convention.
>
> The 620-row inventory is correct. Preserve all previous 619 row identifiers.
>
> Complete independent verification, integrate V7 and V6, and run the full measurement.
>
> No further design expansion is authorized. DP-2 remains gated.

**Status.** Independently verified against the owner records above, for integration with the tool revision. It
changes nothing else in r6, its amendments 1 to 11, or the staging supplements S-1 and S-2.
Adoption authorizes no merge, dispatch, freeze, trial or reserved gate, DP-2 included.

**Goal link (AGENTS.md sec. A.47).** A1 retirement (#1477, #1577). It decides what the reconciled-state trial
compares for a mirror pair, the keys of an HP adjudication's `context`, the source of op B's verdicts in op C, and
the scope of the migration match under the fallback of R6.RECON.26 (iii), and it corrects four expectation rows so
that they state what their governing requirements ask, and it adds the D3 equality control RECON-OPB.

## 1. Clarifications

Each clarification states how the named requirement is read. The requirement IDs, row IDs and case predicates
continue to identify the same checks.

### 1.1 D1: mirror identity at the landing (R6.TREE.9, R6.RECON.23 (b); RECON-TRIAL case 4)

- At `X`, mirror identity is the check R6.TREE.9, R6.CLASS.7 and R6.PLAN.9 state, on the edit pair (`mirror_of`).
  No verdict at `X` changes.
- In the reconciled-state trial only, each splice of a mirror pair has a line extent at a tree: the whole lines
  that hold its image (for an empty image, the line holding its offset, R6.ANCH.14), located at `X` by the
  splice's position and at the landing by its translated offset (R6.TREE.13).
- A mirror pair whose two line extents are byte-identical at `X` and differ at the landing is a new run-level
  finding at the landing: an item without a line (R6.RECON.23), naming the drifted paths whose changes produced it.
- A mirror pair whose line extents differ at `X` gives no item.

### 1.2 D2: the keys of an HP adjudication's `context` (R6.HP.4)

- `context` is an object with exactly the keys `from_context_sha256` (the site's context hash at the pin),
  `to_context_sha256` (its context hash at `H`) and `statement` (the semantic statement), following R6.CTX.7; the
  two hashes are `sha256` values and `statement` a non-empty string, in R6.RECON.29's encodings. It is strictly
  parsed: a missing or extra key is FAIL `record-invalid`.
- At `X`, both hashes equal the walk's pin and `H` context hashes exactly (R6.HP.13, R6.HP.14).
- At the landing, the record's hashes are checked as at `X`, and the site's context and, for a LIST or TABLE site,
  its structure at its located position equal those at `X` or are matched by a context adjudication that applies
  at the landing (the carry-over condition of R6.RECON.23); otherwise the HP adjudication does not hold.

### 1.3 D3: op B's verdicts in op C (R6.RECON.23, R6.PLAN.4, R6.PIPE.2, R6.PIPE.3)

- For the reconciled-state trial, op C runs op B's pipeline in-process at `X` with exactly R6.PLAN.4's inputs:
  the segment `E..H` (the configuration's HP obligation segment, as R6.PIPE.6 derives it), then `H..X` ledgered by
  op C's `--ledger`, which is the configuration's ledger. The HP, context and hit-classification records are, in
  chain mode, the configuration's `records` (R6.CFG.4), not records supplied by `--classify`; in harness mode, the
  admitted `--classify` set.
- The internal op B's items are not op C items. Op C's result records the internal op B's inputs and a digest of
  its site states.
- A control checks that, for equal inputs, the internal op B's site verdicts equal those of a standalone
  `coverage` run: RECON-OPB (sec. 2).
- R6.PIPE.2: op C's roles are `E` (read only), `H`, `X`, `C`, `M` and `L`. R6.PIPE.3: op C's flags are
  unchanged.
- Condition. Missing, invalid or unresolved op B evidence stays fail-closed: where the internal op B cannot run on
  those inputs, an input differs from them, or a site's verdict is not resolved, a hold or resolution that depends
  on that verdict is not established (R6.RECON.23): FAIL `context-meaning-unverified`,
  `resolution_validity: not-established`.

### 1.4 D4: the migration match under the fallback of R6.RECON.26 (iii) (R6.RECON.26 (iii), (v); FINDING-LINEAGE case 8)

- Under the fallback of (iii), the migration match (an id the edit was renamed to under R6.RECON.28) follows only
  the migrations recorded in the plan lineage of the finding's named configuration, when that configuration is
  resolved (R6.RECON.33).
- Condition. The byte-and-path match (an edit of the target's path whose old bytes hash to the target's
  `old_sha256`) and the id-and-path match (an edit with the invalidated edit's id on the target's path) stay
  global, as (v) states. The direct-id match of the fallback (a ledger that holds the edit's id) stays as (iii)
  states. When the finding's `configuration` is absent or cannot be resolved, the migration match follows every
  configuration's chain (global).

## 2. Expectation corrections (R6.GATE.17)

Each correction is an owner-approved expectation change naming its governing requirement. Only the stated values
change; the rows keep every other key, case, outcome and invariant.

- **REPRO-PYVER (D5).** Governing: R6.GATE.8, R6.REPRO.3. `procedure.evidence` reads:

  > ["result.json of each run under each of the two CPython minor versions", "per run, an interpreter-identity file (sys.implementation.name and sys.version_info) written in the same job by the executable that the run's retained argv names"]

  The gate derives "two distinct CPython minor versions" from the interpreter-identity files, and the
  `equal_across` invariant fails until they exist.
- **O3-FILTER (E1).** Governing: R6.GATE.8, R6.GATE.7, R6.DELEG.3, R6.CTRL.28. `procedure` reads:

  > {"name": "smudge-filter", "lib": "prerun", "evidence": ["step exit file per case", "marker listing per case, taken after the step", "the clone's checked-out commit and tree ids per case"]}

- **RECON-ENUM case 1 (E2).** Governing: R6.RECON.15, R6.RECON.16, R6.RECON.18, R6.RECON.22, R6.RECON.36. The
  `equals` invariant reads:

  > the result lists exactly one disposition for each path that differs between H and M and is ledgered or corpus: three base-drift; for each of the two covered paths, `record` null and `failed` holding one element naming its covering record whose conditions include RC10; for the uncovered path, `failed` [{record: null, conditions: ["no-record"]}]; no other path has one

  In the case text, "two covered by applying records" reads "two covered by locally valid entries" (R6.RECON.15;
  Q1, #1577 comment 7240799485).

- **FINDING-FORM case 12 (E3).** Governing: R6.RECON.26 Form (i) as replaced by S-2 S2.5 and S-2 sec. 5. In the
  case text, "whose reviewer equals the reviewed record's author after trimming and case-folding" reads "whose
  reviewer is byte-equal to the reviewed record's author".

- **RECON-OPB (Q2, new row).** Governing: R6.RECON.23, with sec. 1.3 (R6.PLAN.4, R6.PIPE.2, R6.PIPE.3); #1577
  comment 7240799485. The D3 equality control, appended to EXPECTATIONS.json with two cases: equal inputs give op
  C's in-process op B site verdicts equal to a standalone op B run (positive); a differing input leaves the
  dependent holds not established, FAIL `context-meaning-unverified` with `resolution_validity: not-established`,
  and an inconsistent result is rejected (adverse). Its operations are `execution` and `coverage`, and its kind
  is `proc`, `predicate_kind: "procedural"` (procedural: it compares separate executions, R6.GATE.8; #1577 comment
  7240876143). Its `runner` is null until the tool revision implements and registers it before verification
  acceptance, as for the other rows of Table 17.1 that no runner implements yet (R6.CTRL.1). R6.RECON.23's control
  list, in DESIGN-r6.md and REQUIREMENTS.json, reads RECON-TRIAL, RECON-OPB.

DESIGN-r6.md, control catalogue: the O3-FILTER entry's kind reads `proc`, and Table 17.1 gains the entry:

> | RECON-OPB | R6.RECON.23 | to be implemented (tool revision) | proc | both | op C's in-process op B in the reconciled-state trial: on R6.PLAN.4's inputs its site verdicts at X equal a standalone op B run; a differing input leaves the dependent holds not established, and an inconsistent result is rejected (amendment 12) |

 The R6.GATE.12 correspondence does not
compare kinds and is unaffected.

Row digests (SHA-256 of each row's canonical JSON: sorted keys, no whitespace, UTF-8):

| Row | Before | After |
|---|---|---|
| REPRO-PYVER | `553bbe9325cf470274096a760065215a97d881984e7d9cc88c46f9c04965e365` | `4852bb42f26af15b04042cac67e349029a6106f89c13bc65f1430f8434fa74b6` |
| O3-FILTER | `95bb1567ee711052971c1c5e395126a0a06e3863c54a22d4b43f4bbe2bc48503` | `9455011a9c3aff12be221a01e0d2852d47b15fb80707aa28f6b59ca2206aead1` |
| RECON-ENUM | `77bd4b389ed7d1e5d605ec65e2e2ef5556fc6d4c356f55a2fea178a5c86c4f2e` | `96edbfe2772fd77e2475a71016e41813e9b76fc27121942624f03808dd19689e` |
| FINDING-FORM | `f807349e70869af487b3bf9e140d60977d3fc10554a9caaa05112b0d1661d294` | `094e181d29e8cb60f8b04c969e4ccea6950c27a5e39b97282520c8ea810ba871` |
| RECON-OPB | none (new row) | `97d9341cea4e4b93ad9c1658834f73ef0e6e424a757a3950af086fb8fe5c11ca` |

## 3. Preservation

No other requirement, expectation row, case, control or catalogue entry changes; R6.RECON.23 changes only in
naming RECON-OPB among its controls. No acceptance criterion is
weakened and no mandatory control is removed. D6, D7 and the review's implementation findings are made under the
existing text and are not part of this amendment. DP-2 and every other reserved gate remain separately gated.

## 4. References (AGENTS.md sec. A.42 item 8)

| Reference | Used for | Classification |
|---|---|---|
| #1577 comment 7240128780 | the owner decision, quoted with author and time | support: the owner's answer, quoted verbatim above with author and time (sec. A.42 item 7); the comment is provenance for the quotation |
| #1577 comment 7240799485 | the owner decision on Q1 and Q2, quoted with author and time | support: the owner's answer, quoted verbatim above with author and time (sec. A.42 item 7); the comment is provenance for the quotation |
| #1577 comment 7240876143 | the owner clarifications on RECON-OPB (runner, requirement, control lists, kind), quoted with author and time | support: the owner's answer, quoted verbatim above with author and time (sec. A.42 item 7); the comment is provenance for the quotation |
| the independent confirmation review (SHA-256 above), on branch `tools/a1-evidence-reviews-20261128` | the proposed text of each approved item | support off main until it lands: it fixes the scope of the owner's "as drafted" (the options and row texts approved). Each approved rule and row change is stated in full here. The review file lands on main no later than this amendment |
| commit `67a38b20c8078fefb5a5d3e2dc90a6683f131171` | the design text and rows the review read, and the base of this amendment | support on main once this amendment lands (the parent of its first commit): the "Before" row digests and the reviewed text |
| staging S-2 `AMENDMENT-S-2.md` (S2.5, sec. 5), on the #1577 tool branch | the governing text of E3 | support off `main` until it lands with the tool (Amendment 8, M8-11) |
