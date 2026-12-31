# K1, verdict on sheet 8 (OWN8.md fixed before R9 was opened)

| No. | Verdict | Reason, exact change | Layer |
|---|---|---|---|
| 1.28 | CONFIRMED | Same proof found independently. **One step is missing in R9 step 4:** the partner's answer tells a from a' only for the inputs a and a'. For every input x it follows like this: the reading "partner's answer and e_a disagree" after g is >=0, affine in x and 0 at a and a', so 0 at c, so 0 for all x. Then "yes => cell in a" holds and E_r = D_a. Say also: (CU) is used for the pair cell + partner, with either one sharp | Paper; Plain.lean recompiled, clean: three small steps (`one_everywhere`, `opposite`, `neutral`); D B^-1 = D and the mixture rule are hypotheses there |
| 1.29 | CONFIRMED WITH CHANGE | On H: B acts as some invertible beta, B' as -beta, so B'B^-1 = -1. **Add:** (CU) also for a sharp partner beside a pair ("linked to nothing"), and g acts on cell 1 in the ordinary way given results on cell 2. (N) isn't needed for this step. 1.26 and 1.27 still need (N) | Paper |
| 1.30 | **NOT a consequence: counterexample** | Real bits, pair laws SO(4) only. g = \|a><a\|x1 + \|a'><a'\|xJ (determinant 1, reversible, keeps e_a) records with every sharp r. Any law of this world that keeps e_a is \|a><a\|xU0+\|a'><a'\|xU1 with det U0 det U1 = 1; a recording one has U0^-1U1 = +-J up to one-cell laws, which leaves no sharp state of the partner in place. So no contact of this world has a w, although (Q), (CU) and all the rest of (Rec') hold | Paper; matrices checked exactly |

**Open after 1.30:** whether the THEOREM (ball, turns) survives without w. In the counterexample it does: g twice is Z x 1, already a half turn. For a general K I have neither proof nor counterexample. So w is independent of the other premises, but perhaps not needed.
R9's remark that w follows for balls with pairs fixed by joint local readings (C's Theorem 7) I did not check. It doesn't clash with the counterexample, since real bits violate local tomography.

## Fewer entries now, or only other ones?
**Weaker clauses, not fewer principles.** Gone: "the cell is unchanged for every x", the second record state r', a partner neutral as a whole, neutrality for hidden numbers. In exchange, roundness now uses reversibility and (CU), which sheet 6 didn't need.
In the complete list both were already present, so there the change is a pure gain. For "records force roundness" taken alone it is a trade. Keep both versions: sheet 6 (no reversibility, no CU, more detailed recorder) and this one (plain recorder that can be undone).
My one-sided switch of sheet 6 (records at r, off at r') is irreversible, so it doesn't apply here.

## Most serious objection
"For one start state no record is made" together with "can be undone" is still the coherent recorder; the counterexample shows that it is a real extra premise. The continuum again sits in "every sharp question" (finitely many generic ones suffice, sheet 6, turns then up to limits). Label: sufficiency, conditional. No enforcement.

## Exact wording of principle 2
"Every sharp question of a cell can be recorded in a like cell by a contact that can be undone and never changes the statistics of the answer. For one sharp start state of the recording cell the record is perfect; for another it contains nothing."
With the note: "Together with 'a cell in a sharp state is linked to nothing' it follows that the opposite start state records too, that without a record the cell undergoes at most a fixed reversible change, and that the cell is a round ball whose turns are made of such contacts and their inverses. That a start state without a record exists is an independent assumption."
