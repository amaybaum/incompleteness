# CTRL-COH-3: infinite carrier without point-mass preparations (result, in progress)

**Standing.** Execution record of the plan in `PLAN.md`, frozen and approved for execution by the
owner (`amaybaum`, #914 comment 7488341164): "Approve freeze and execution. H-SEL is not adopted
into OI." H-SEL is a unit-local hypothesis, not a premise of the framework. Work in progress; no
verdict is stated in this checkpoint.

## STATUS

Halted at the plan's budget stop (section 7, "a budget limit is reached"). No verdict or label is
stated; the controls KB1-KB7 have not been run to completion.

- Lean: `lean/CtrlCoh3.lean` (504 lines) compiles except one theorem, `law_push` (pushforward
  of a budgeted procedure), whose goal fails to close by a decidability-instance mismatch; a
  repair is drafted and not yet compiled. Controls KB5 (`comp/lean_controls.py`) not yet run.
- Primary computation (`comp/cc3.py`): cases shift q=2 with one and two observed cells and
  shift q=3 with one observed cell completed (0.9 s, 111.5 s, 347.7 s). The fourth case, shift
  q=3 with two observed cells (r_max 2, N0 2, N1 0), exceeded the plan's 10-minute per-case
  limit (21 min wall, 15 min CPU) without finishing and was stopped. No output file was written,
  since the run writes its results at the end.
- Replay cross-check on small cases (`comp/replay.py` against `comp/cc3.py`): five cases
  (shift q=2, BP-swap q=2, l+r q=2, R2 q=2, BP-swap q=3 with seed 2/3) agree row for row; this
  is a development check, not KB6.
- `comp/verdict.py` (controls KB1-KB7, labels, interpretation-table placement) written, not run.
- Paper steps (B0 on the infinite carrier, B2 converse and its failure for unread cells, B4 X2,
  B5a, B5b, seed challenge, B0') drafted outside the record; not yet entered here.
- Next, if the owner or coordinator authorizes resumption: enforce the per-case limit in code
  and reduce the q=3 two-cell cases (smaller word or subclass caps), recording the reduction as
  a deviation; compile the `law_push` repair and run KB5; run the primary, replay and verdict;
  write the result record.
