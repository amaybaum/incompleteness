# LEAN, stage 3: the cycle. NOT finished: my processor time ran out
**No theorem of this card is certified.** 260 of 260 s are used. The last run (33 s) was cut off by the limit and printed nothing. The run before it (55 s) was cut off too. I had estimated about 18 s; the cause of the slowness is not known. Kick.lean, Swap.lean, Known.lean, Limit.lean, Combined.lean are not touched and stay certified.

## What Lean has and hasn't seen
- `Dev.lean` with `Dev.out` (exit code 1, no axiom report): an earlier version of the cycle part. Errors only in `syn_injective` (different shifts, different combined digits) and `cycle_repairs` (one cycle). No error was reported for: the four combined digits pair to zero with each other and with X, P; gate passes keep them; the look-up; one pass; many cycles, the late question, both together. The last three rest on the two broken ones, so they prove nothing yet.
- `syn_injective` in a repaired version gave no error in the 55 s run. That output is overwritten; count it as a note, not as evidence.
- `Cycle-DRAFT.lean`: everything repaired as I think right, never accepted. `Join-DRAFT.txt`: the join for q = 3, never reached by the kernel.

## The argument by hand (label: by hand, for every field, not only q = 3)
1. The four combined digits are the cyclic shifts of X Z Z^-1 X^-1 1 with coefficients 0, 1, -1. They pair to zero already over the whole numbers, and so do their pairings with X and P. X and P pair to 5, so q = 5 is excluded for using them as a pair; mod 3 the partner of X is -P.
2. A pass with probe (0,p) puts S_k in the probe and moves the block by p times S_k's own direction. By 1 this changes no S and neither X nor P. Showing and setting back leaves the probe at (0,d), ready again. So the four facts are the combined digits of the shift, for all p and all token digits.
3. Two single shifts with the same four digits are equal. So the look-up takes out exactly the shift: S = 0, X and P as before. The next cycle starts from the same conditions, hence any number of cycles by induction, with 4 fresh tokens each.
4. Late question: P by turning each cell. X - 2sP by four gates between cell and probe with amounts (s,0), (0,1), (-s,0), (0,-1): the cell's x changes by -2s p, the probe is as before. Mod 3 that is X + sP. So no new contact is needed, only those of Kick.lean.

## Joining with the limit
In the draft the list of contacts, the plans and the history are copied word for word from Kick.lean, where the limit is certified for EVERY plan and every pairing-keeping code. If the draft passes, the only missing piece is that the start "S = 0 known, the rest open" is such a code start. `code.py` found a code table for q = 3 (calculated, not checked by Lean).
**Until then:** the limit is certified; the repair rests on BUILD's tests over all cases and the argument above.

## To finish
About 120 to 150 more seconds: first find the slow place with small pieces, then one full run, then the code table.
