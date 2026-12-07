# CTRL-COH-3: infinite carrier without point-mass preparations (result, in progress)

**Standing.** Execution record of the plan in `PLAN.md`, frozen and approved for execution by the
owner (`amaybaum`, #914 comment 7488341164): "Approve freeze and execution. H-SEL is not adopted
into OI." H-SEL is a unit-local hypothesis, not a premise of the framework. Work in progress; no
verdict is stated in this checkpoint.

## STATUS

- Done: kernel file `lean/CtrlCoh3.lean` drafted (B0 finite form with operation closure, B2
  forward bound, B3 for any carrier and tests, B4 X1 finite form, B5a counting step, B5b(i));
  first compile pending. Primary computation `comp/cc3.py` and independent replay
  `comp/replay.py` written; full primary run in progress.
- Next: compile and repair the Lean file and run the controls KB5; finish the primary run, run
  the replay (KB6); write `comp/verdict.py` (controls KB1-KB7, labels, interpretation table);
  write the paper steps (B0 on the infinite carrier, B2 converse, B4 X2, B5a, B5b) and the
  result record.
