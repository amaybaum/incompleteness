# Independent final verification: r6 AMENDMENT-12 at 66cbd43c

Reviewer: independent non-author paper review. Read-only. Nothing was pushed, commented, dispatched or committed.

**Subject.** Commit `66cbd43cd59973293a0199bab914f754d10412f3`. The range from `67a38b20` contains three commits:
- `4979edd5`, the first draft;
- `8ad05022`, which applies review 1's T1 and N1-N4;
- `66cbd43c`, which applies Q1 and Q2.

**Authority.** All four owner records are on PR #1577:
- Comment 7240128780 (`amaybaum`, 2026-11-28T13:42:36Z): D1-D4, D5, E1, E2 and E3.
- Comment 7240690362 (`amaybaum`, 2026-11-28T14:27:56Z): a time correction. Comment 7240128780 is to be cited by its posting time.
- Comment 7240799485 (`amaybaum`, 2026-11-28T14:36:44Z): Q1 and Q2, with "No other design or expectation changes are authorized".
- The owner's clarifications on RECON-OPB, relayed by the coordinator and being recorded on the PR:
  - `runner: null` is acceptable during preparation;
  - R6.RECON.23 is the correct requirement;
  - the REQUIREMENTS.json and Controls-line traceability is authorized;
  - the inventory of 620 rows is correct;
  - `proc` is preferred, subject to the catalogue convention.

None of the comments has been edited.

**Verdict: ACCEPT-WITH-NITS.** C1 to C4 below are required. They are small and follow from the decisions and the clarifications, and none needs a new owner question.

## 1. Commit 8ad05022: T1 and N1-N4

The commit changes only AMENDMENT-12.md.

- T1: the three classification cells are exactly the review's text.
- N1, N2 and N3: applied verbatim.
- N4: applied, with the consequent singular wording ("located at `X` by the splice's position and at the landing by its translated offset"). The meaning is unchanged.
- T2: correctly not applied. Q1 was answered yes, so the opening sentence "for D5, E1, E2 and E3 its row corrections" is now accurate.
- Nothing else changed.

## 2. Q1

- RECON-ENUM case 1 `case` now reads "...two covered by locally valid entries and one by none". Only that string changed relative to `4979edd5`.
- The approved E2 `equals` is unchanged.
- The row digest is `96edbfe2…689e`, which I recomputed and which matches the amendment.

## 3. RECON-OPB row and catalogue entry

- **Cases.** The row has exactly two cases, as Q2 approved.
  - Positive case:
    - op C's in-process op B site verdicts at X equal a standalone `coverage` run on the same inputs;
    - op C's result records the in-process op B's inputs and a digest of its site states (the D3 text);
    - `not_class` is `context-meaning-unverified`.
  - Adverse case, in two parts:
    - an input that differs from R6.PLAN.4's leaves every dependent hold or resolution not established, with FAIL `context-meaning-unverified` and `resolution_validity: not-established`;
    - a copy of the result that is inconsistent with its own verdicts or with the standalone run is rejected.
  - Both parts of the owner's requirement are present: the control verifies equality with a standalone op B, and it rejects inconsistent results. Nothing is weakened, and no case or class is added beyond the decision.
- **Fields.**
  - `requirements` is `["R6.RECON.23"]` only.
  - `runner` is null, with the flag "added by amendment 12; no runner records it before the tool revision implements it". This is the convention of rows added by amendments 1, 3 and 6.
  - The catalogue runner reads "to be implemented (tool revision)", as R6.CTRL.1 allows ("or the statement that no runner implements it yet").
  - `direction` is `both`.
- **Catalogue kind: `proc` is the correct kind, not `decl`.** The owner's preference agrees with the convention.
  - R6.CTRL.1 says the catalogue kind is the predicate kind of sec. 16.
  - R6.GATE.8 defines a declarative row as "one tool run per case": the gate reads one exit file and one `result.json`.
  - RECON-OPB's positive case compares two executions: op C's internal op B and a standalone `coverage` run. Its adverse case checks a result copy against recorded inputs and digests. Under R6.GATE.8 both are procedural, because the gate computes them from retained evidence across named runs.
  - Every comparable cross-run or replay row is `proc`/`procedural`:
    - REPRO-DOUBLE (double-run);
    - REPRO-PYVER and Y8 (hash);
    - GV1, GV2, GV3, GV5, K9, N3, WB14, RDIR-10, RDIR-12b, RDIR-22, RDIR-23 and RDIR-25 (rel-equal);
    - TR45-opB and TR45-opC (replay);
    - RTL2-BIND (rtl2).
  - Across Table 17.1, 82 of the 83 `proc` entries carry `predicate_kind: "procedural"` in their expectation row. The one exception is RT-O9-L2.
  - The seven entries recorded as `decl` whose rows are `procedural` are errata of the kind E1 corrected for O3-FILTER.
  - A to-be-implemented procedural row without a `procedure` has a precedent in OUT-EXPLAIN (`proc`, runner null, no `procedure`).
- **`operations`.** It lists only `["execution"]`. The field is "the tool operations the control invokes", and the positive case invokes a standalone `coverage` run, so `coverage` belongs in it too (C1). REPRO-DOUBLE likewise lists every operation it runs.
- **The amendment's runner clause.** "the runner to be implemented is `opb_equality_controls` in `tools/ledger_coverage/adapters/recon_controls.py`" fixes an implementation location that no decision authorizes. R6.CTRL.1's runner is the `file:line` at the tool commit, which V6 registers. The clause should be removed (C3).
- **Procedure library.** R6.GATE.8's library has no entry that compares op B site verdicts between an op C run and an op B run; `rel-equal` compares item tuples. The `procedure` is therefore left to V6's implementation and its review, as for OUT-EXPLAIN. Any new library entry would be a design change and need its own owner approval. Reported only.

## 4. REQUIREMENTS.json and the Controls line

The single change is R6.RECON.23's `controls` going from `[RECON-TRIAL]` to `[RECON-TRIAL, RECON-OPB]`, mirrored in DESIGN-r6.md's Controls line.

- **Within the decision.** It is a necessary consequence of "under R6.RECON.23". R6.GATE.12 requires every row to be named by a requirement, and R6.CTRL.1 takes a catalogue entry's requirement ids from "the numbered requirements that name the control". Without this change the correspondence check reports RECON-OPB as `correspondence-orphan-row`. The owner's clarification also authorizes it expressly.
- **Owner-decision entries.** Amendments 7 and 8 record `owner_decision` entries at adoption, each naming the adopting commit (for example, R6.RECON.26 and R6.RECON.27: "amendment 7 adopted at fbfeac8a…"). Drafts carry `pending_owner_confirmation` instead. Amendments 9 to 11 added neither.
  - Amendment 12 is approved but not yet adopted or integrated, so the adopting commit does not exist.
  - An entry now would be a further REQUIREMENTS change beyond the "necessary traceability" the owner authorized.
  - Recommendation: add no entry in this commit. If the owner wants the amendment-7/8 pattern, add the entries at integration as a separately authorized step, for R6.RECON.23 and for the requirements D1-D4 read (R6.TREE.9, R6.HP.4, R6.RECON.26).

## 5. Mechanical checks (all pass)

- **Files.** The diff from `67a38b20` touches only AMENDMENT-12.md, DESIGN-r6.md (2 lines), EXPECTATIONS.json and REQUIREMENTS.json (1 entry).
- **EXPECTATIONS.json.**
  - 620 rows. The first 619 ids equal the previous 619 in order, and RECON-OPB is appended.
  - `schema`, `record_id` and `retired` are unchanged.
  - The rows that differ from `67a38b20` are exactly REPRO-PYVER, O3-FILTER, RECON-ENUM and FINDING-FORM, plus the new RECON-OPB.
  - Serialization: `json.dumps(indent=1, ensure_ascii=True)` plus a newline, byte-identical.
- **REQUIREMENTS.json.** 445 ids, unchanged and in order. Only R6.RECON.23's `controls` differs, and the serialization is byte-identical.
- **R6.GATE.12 correspondence.** I ran the gate's own `correspondence()` from `66cbd43c` and got 0 findings, as at the base. Table 17.1 and the non-mutant rows correspond exactly: 513 each, none missing either way.
- **Gate self-test.** `control_gate.py --self-test` from the commit's tree exits 0, with GATE-1 to GATE-30 all PASS. No suite was run.
- **Digests.** All five "After" digests match my recomputation: REPRO-PYVER `4852bb42…`, O3-FILTER `9455011a…`, RECON-ENUM `96edbfe2…`, FINDING-FORM `094e181d…` and RECON-OPB `fa42afeb…`. C1 and C2 change RECON-OPB's digest (C4).
- **Committed text.**
  - No CR.
  - The only non-ASCII characters are the en dash and curly quotes inside the verbatim owner quotes.
  - No local paths, model ids, e-mail addresses or URLs. The repository path in the runner clause goes with C3.
  - No caps emphasis or revision-history voice.
- **Owner citations.** Both owner answers are quoted verbatim with author and posting time: 7240128780 at 13:42:36Z, as comment 7240690362 directs, and 7240799485 at 14:36:44Z. Both are classified as support under sec. A.42 items 7 and 8.

## 6. Required corrections

**C1 (EXPECTATIONS.json, RECON-OPB).** Change `"operations": ["execution"]` to `"operations": ["execution", "coverage"]`.

**C2 (catalogue kind and row predicate kind).**
- In DESIGN-r6.md Table 17.1, the corrected line is:

  `| RECON-OPB | R6.RECON.23 | to be implemented (tool revision) | proc | both | op C's in-process op B in the reconciled-state trial: on R6.PLAN.4's inputs its site verdicts at X equal a standalone op B run; a differing input leaves the dependent holds not established, and an inconsistent result is rejected (amendment 12) |`
- Apply the same `decl` to `proc` change in the quoted entry in AMENDMENT-12 sec. 2.
- Add `"predicate_kind": "procedural"` to the RECON-OPB row, after `"direction": "both"`, matching the field order of the comparable rows. R6.CTRL.1 makes the catalogue kind the row's predicate kind, and 82 of 83 `proc` entries follow this. No `procedure` is added (OUT-EXPLAIN precedent).

**C3 (AMENDMENT-12 sec. 2, RECON-OPB).**
- Delete "; the runner to be implemented is `opb_equality_controls` in `tools/ledger_coverage/adapters/recon_controls.py`".
- Replace the remaining "Its `runner` is null until the tool revision implements it" with: "Its `runner` is null until the tool revision implements and registers it before verification acceptance".
- Where the amendment gives the row's kind, add "(procedural: it compares separate executions, R6.GATE.8)".
- Cite the owner's RECON-OPB clarification record, once posted, with its author and posting time, and add it to the sec. 4 table as support (sec. A.42 item 7). The kind and the traceability change rest on it.

**C4 (AMENDMENT-12 sec. 2 digest table).** Recompute RECON-OPB's "After" digest after C1 and C2.

## 7. Nits (optional)

- **Status.** The title and the Status paragraph still say "draft r1". Update them to the current draft.
- **Scope statement.** The title and the Goal link do not mention the new control row. Suggested addition to the Goal link: "and adds the D3 equality control RECON-OPB".
- **Reference row for `67a38b20`.** It says "(its parent)", but the amendment now spans three commits. Suggested: "(the parent of its first commit)".
- **Rejection outcome.** The adverse case's "the inconsistent result is rejected" names no outcome class. When V6 writes the procedure, its review should check that the rejection is a gate-derived result.
