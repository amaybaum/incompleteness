# K2, fourth verdict: "a contact adds no uncertainty" (P)
Own proofs first (OWN4.md), then A's third files. Both routes agree on 5.1 and 5.2.

| | Verdict | Corrected wording / reason | Layer |
|---|---|---|---|
| 5.1 | CONFIRMED WITH CHANGE | "...If, for EACH of the two known answers, the recorder's end still depends on its start, then the contact is one-to-one and onto (e)." If it is wiped for only one answer the proof says nothing. Uses principle 1 with at least 2 numbers. Principle 3 comes from 1 + LT | paper; the step "partner comes back whole" in Lean (recompiled, says what is claimed) |
| 5.2 | CONFIRMED WITH CHANGE | Must list: principle 1; LT for any number of cells; one-way principle 5; for every sharp question a contact with b, c, **P beside one further cell, and P for limits**. Then no wiping (not even one-sided), e, f. The last step only cites `three_conditions`; I had no access to that file and didn't check its hypotheses. Say "states and joint probabilities of n quantum bits", not laws, unless that theorem covers them | paper |
| 5.3 | CONFIRMED | Rederived: joint chances are never negative (Cauchy-Schwarz with (1+uv)^2 = (u+v)^2+(1-u^2)(1-v^2)); sharp products go to the frontier of a five-dimensional ball which is a face; g^2 = g; b; perfect record; rank 6. Own exact check agrees. ONE question, a PAIR only: it is not a world of the frame with further cells, so it isn't an observer world | paper + exact computation |
| 5.4 | see below | | |

## Simplifications (own, UNEXPECTED)
1. **P for the pair is superfluous once P holds beside a further cell:** put that cell in a sharp state s. t extreme => t⊗s extreme => g(t)⊗s extreme => g(t) extreme.
2. **P for limits is superfluous whenever U^N = U'^N for some N >= 1** (U, U' = effect on the recorder for a, a'). Then after N repetitions the recorder is in the sharp state U^N y for a and a', hence for every x; so g^N(x⊗y) = E_y(x)⊗U^N y. P for g^N (a power, no limit) makes E_y a symmetry; "no lasting copy" (3.7) makes it independent of y. By LT g^N = E⊗U^N is invertible, some powers of it tend to 1, so g is onto. The usual flip contact has N = 2. In general the premise stays.

## 5.4
- **Equivalent to e?** e => P in one line, without other premises. P => e needs 1, LT, 5, b, c, "beside" and (in general) limits, about a page. Given all of these the two ARE equivalent, so test 3 fails in its strict form. Without them P is strictly weaker, see next point.
- **P holds, e fails, with working observers: yes. Classical bits that overwrite, (x,y) -> (x,x).** Deterministic, so P holds for pairs, beside any number of cells and for limits. LT, 5, a, b, c hold; records last, can be copied and predict. The recorder is wiped, so e fails (d too). Only principle 1 fails. A's report doesn't mention this world; it shows what the theorem really does: **principle 1 turns "no dice" into "undoable".** With principle 1 a perfect record under P must create links, and wiping a linked recorder would add uncertainty.
- With 1 and LT, but only for one question and an isolated pair: 5.3.
- With 1, 3, 5 and P in full but without LT: open.
- **P fails:** copying cells ("look, then prepare", measure-and-note; also D's world E), dephasing (Q_eps, any eps > 0). All have working observers. So P isn't a consequence of being an observer inside.
- **Limits harmless?** No, not shown. It follows if limits of extreme pair states are extreme (true in quantum theory, which is why it looks harmless), or if limits of laws are laws and P is demanded of EVERY law of the isolated pair. Otherwise it is an extra premise. No example is known where it matters.

| Test | Result |
|---|---|
| 1 plain | passes: "full knowledge of an isolated pair stays full knowledge" |
| 2 independent reason | fails: none from being inside; exact P can't be tested (Q_eps passes any finite number of tests); full knowledge of a linked pair can't be recognised by one-cell questions with certainty |
| 3 not equivalent given the rest | fails strictly; but strictly weaker without principle 1 |
| 4 not circular | passes only if LT is a declared premise, not taken from Round 2 |
| 5 can fail | passes: copying cells |

**Label: weaker assumption, a real gain. Not a physical derivation.** What is explained: irreversibility without chance is impossible for cells with principle 1. What isn't: why isolated contacts contain no chance, and why LT holds.

## Corrected statement of the whole
> "Assume principle 1, that joint readings of single cells fix every state, one-way principle 5, and for every sharp question a contact that keeps the question, can record it perfectly, and never turns full knowledge into less, also beside one further cell and in the limit of repetitions. Then these contacts can be undone, also when linked." [paper] "With the Lean theorem `three_conditions` the systems are then quantum bits." [join not checked in Lean]

**Known (from memory):** maps of quantum theory that keep pure states pure (unitary, antiunitary, constant); purity-preservation ("atomicity of composition") and purification in the reconstruction of Chiribella, D'Ariano, Perinotti. Closest prior art; should be cited. The use for one recording contact is not known to me.

**Most serious objection:** LT does as much as P. In world T e holds, so P holds, and b, c hold, and yet there are no quantum bits: only LT fails. The burden has moved from e and d to LT and P.
