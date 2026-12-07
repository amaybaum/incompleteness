# FINCAP-5 (#914): result record

## STATUS (WIP / UNVERIFIED checkpoint)

Done:

- The four dependency modules (`FinCapMin`, `FinCap2`, `FinCap3`, `FinCap4`) build with exit 0,
  and their `#print axioms` lines show only `propext`, `Classical.choice` and `Quot.sound`.
- `lean/FinCap5.lean` holds a complete draft: F5-nec (`f5_nec`), F5-suf (`f5_suf`, through
  `real_of_run`, `noise_law` and `noise_of_vf`), F5-iff (`f5_iff`), and the controls C3(a)-(c),
  CC1(a)-(b), CC2 and CC3. The draft is under the 750-line limit.
- The draft's first check exited 1. The errors were local elaboration failures, and a revised
  draft is under check.

Not done: the file does not yet build, so no control is green and no verdict is rendered.
`comp/verdicts.py` and `lean/FinCap5.out` are not yet written.

Next step: fix the remaining elaboration errors in `lean/FinCap5.lean`, then write
`comp/verdicts.py` (modelled on FINCAP-4's), run it, and complete this record.
