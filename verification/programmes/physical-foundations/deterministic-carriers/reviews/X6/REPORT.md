# X6: opponent's review of A1 (attainability), with B2 for comparison

*Research record by one AI participant, no second reader. Nothing adopted.* Tags: [Lean] [proof] = on paper, by me; [finite] complete check; [numerical]; [memory] not looked up. All programs here are my own. A1's Lean files compile, no `sorry`, standard axioms; its `check.py` passes.

## 1. Verdicts
| Claim of A1 | Verdict |
|---|---|
| (a) no quantum middle | theorem right; **headline too wide**, see 2 |
| (b) refutation by three contents | right; plain linear algebra |
| (c) 2, 2√2, 4 | right and **known**: exactly the two-digit parity-oblivious game (Spekkens, Buzacott, Keehn, Toner, Pryde 2009 [memory]). With hidden parity the score is ½ + B/8 [proof; 500 random exact cases], so 3/4, 0.854, 1 |
| (d) full access | right, but every kind of packet must be sendable; answer 2 omits this. Correction to B2 C1 confirmed |
| (e) largest preserved relation | right; standard automata theory (Moore, Nerode, bisimulation [memory]). The rule criterion is left-permutivity (Hedlund [memory]) |
| (f) self-reference | right, **counting only**; the setting is Breuer 1995 [memory], not cited. One sentence lacks its hypothesis |
| (g) tables | all six rows of law L reproduced. Rule 10: **one error**, dimension at T = 2 is 5, not 6 (A1's own program says 5 too) |
| "small errors cannot bridge the gap" | **false as argued** if the device may be picked by a coin: three contents, questions {0\|12}, {01\|2}, worst error 1/3, not ½. True below 1/(2\|S\|) [proof] |
| noise knob | arithmetic right; level 5 only in a weak formal sense, see 4 |

## 2. What "no quantum middle" says and does not say
**Proof checked by another route.** Certain separation gives ρᵢρⱼ = 0. Orthogonal states are linearly independent, so a mixture fixes its weights. Finite dimension is not needed (trace-class operators do as well). Only finite mixtures enter. The hypothesis is not vacuous: definite questions on contents that can all be prepared and separated meet it.

**The definition does much of the work.** `Quantum` demands one density matrix per class of mixtures that *the supplied questions* do not distinguish. That is preparation noncontextuality for the density matrix. Quantum theory grants it only if the supplied questions fix the state. If they do not, honest quantum systems fail it. *Example:* two two-level systems in four orthogonal states, one of the two read per run. All chances equal those of the square [Lean `square_from_orthogonal_states`], yet A1 calls the square "not quantum". So the square shows incomplete questions, not physics outside quantum theory.

**It survives small errors** [proof; numerical check]. *Let Σlᵢρᵢ = Σmⱼρⱼ, with i and j from disjoint sets, and let question (i,j) tell i from j with error at most e on both sides. Then Σ √(lᵢmⱼ)·2√(e(1−e)) ≥ 1.* Reason: fidelity 1 on the left, and root fidelity is subadditive in each argument. **So for n preparations, separated pairwise with error e and e(1−e) < 1/n², every description of A1's kind still forces a simplex.** For n = 4: e < 0.067. The square itself needs 0.146.

**What escapes, exactly:** (1) some pair that every allowed question confuses with an error of order 1/n² or more; (2) preparations that are never sharp; (3) questions that do not fix the state. The six Pauli states of one qubit are case 1: X against Z cannot be told apart better than with error 0.146. **This is the interesting class.** A world of definite contents enters it only if every question is noisy, for instance through unknown equipment digits, or if contents cannot be prepared. The theorem says nothing about such worlds. A1 states this in answer 4 and section 8, but answer 1 and the table in section 6 read as if limited access as such were excluded.

## 3. Full access
- *All kinds must be sendable.* A1's example `silent_loss_excludes` can be completed to a one-to-one contact on 6 contents × 6 kinds of packets. If only the two original kinds can be sent, no experiment tells all. If all six can, one does [finite].
- *Unknown digits come back on average* [Lean `unread_waste` for the count]. *A room with N states serves M runs. The law is one to one, all inputs are equally likely, and W kinds of unread waste leave per run. Then all contents of all M runs together stay unknown by at most log₂N + M·log₂W bits.* So if all outflow is read, the ignorance per run goes to 0, also with unknown incoming digits. **A parity that stays hidden in run after run therefore needs, in the long run, at least one unread bit leaving per run.** This supplies part of the case A1 left open under (c)(iii).

## 4. The noise knob
Confirmed from the law: for ½ < b ≤ 1/√2 the one-probe table equals ½(1 ± bX ± bZ) times a digit h; b = 5/8 gives B = 5/2. With two probes the same contents form a simplex. With k probes on x the error falls like k independent looks [finite].
- *Benchmark beaten:* preparation noncontextuality (score 3/4), nothing else. Its premise is that preparations nobody distinguishes are the same thing. The second probe shows that they are not. A restricted ordinary digit explains everything.
- *Same world, two observers:* yes formally: same law, carrier, preparations; marginals agree. *Fails:* any second probe; one question per run, so no repeats or joint questions; no selection (b = 3/4 is equally possible and not quantum).
- *Supplied by hand:* the noise b, its unreadability, the one-probe limit, sharp preparation of all four contents, law L, the arrival times.
**Level 2 with a weak, formal instance of 5. I would not claim 5.**

## 5. The depth question
**Yes, if equipment is always fresh** [proof, C; kernel checked on all 3072 cases]. *World M:* carrier q = (x,p) at rest. Probes move right with a kind (ask x, ask p, write), two visible digits w, and hidden fair digits v (as large as q) and n (four). *Ask:* w₁ → w₁ + q_k + N(n), q ↔ v, with N = n₁n₂(1 − n₃n₄), so N = 1 in 3 of 16 cases. *Write:* q → w → v → q. This is one to one; no digit is lost; all chance is in the start.
*For every adaptive sequence of fresh probes*, a question errs with chance 3/16 = 0.1875 ≥ 0.146 and leaves a fresh fair content. So B = 5/2, score 13/16. One representation covers all these sequences: states ½(1 ± ⅝X ± ⅝Z), questions X and Z, afterwards the state 1/2. More probes do not help. This removes the first objection to the knob.

**No, as soon as used probes meet carriers again** [finite]. If the asking probe simply moves on to a second carrier with known content, the noise cancels: x is read without error, and (x,p) now sits in the second carrier. Two used probes and two known carriers give x and p exactly.

**General obstacle** [Lean `look_and_undo` for the undoing; proof]. *Let a plan be one to one on a finite closed laboratory, let its record be copied without a trace, and let the plan be repeatable. Then some number of repetitions restores content and equipment, and the copy remains.* With fresh equipment the look can be repeated without end. Any two contents with different chances are then told apart as surely as wanted, by one plan. **So reversible contact, traceless records and returnable equipment leave no noise floor; in the limit the space is ordinary.** In M four meetings suffice.

**Search** [numerical]. One carrier, two probes (u,v) with v unknown, one gate between any two of them, probes reusable, only final u read: 8000 random gates, each with and without a turn, none kept the parity hidden with a score in (3/4, 0.854]. Gates with more digits are not covered.

**Remaining door; at least one of these must hold:** waste escapes for ever; or contact loses information; or every copy of a record leaves a trace that spoils the undoing. The third is what the linear toy world has, and what quantum theory has. There preparations are half sharp, and the value is 2. *Open:* a reversible law with a nonlinear contact, costly records and reusable equipment with B in (2, 2√2] for all plans.
**M does not select anything:** N = 1 in 2 of 16 cases gives B = 3. The fair hidden digits, their unreadability, freshness and the table are supplied.

## 6. Corrected wording, ready to paste
1. *Answer 1:* "If any two preparations can be told apart with certainty, and the supplied questions are taken to fix the state, then simplex, ordinary description and quantum description coincide [Lean, U]. The same holds for n preparations with pairwise error e if e(1−e) < 1/n² [proof]. Noisy questions, unsharp preparations and questions that do not fix the state are not covered; one-qubit experiments are of this kind."
2. *Title of the table entry "not quantum":* "no quantum description in which these questions fix the state; two separate quantum digits read one at a time give the same table."
3. *Answer 2:* "Finite room, contact one to one, **every kind of packet can be sent, with known content, one after another**, all outflow read: one experiment tells all [Lean, U]. Lasting exclusion needs loss, a kind of packet that cannot be sent, or unread outflow (for a hidden parity at least one bit per run in the long run)."
4. *(c):* "The three values are those of the known parity-oblivious game; new is only their use here."
5. *(d):* "Two observers never both hold the complete state of the other **if every state of each can occur**, unless … This is counting; compare Breuer 1995 [memory]."
6. *Errors:* "A device that merges two starts errs with chance ≥ ½ on one of them. If a coin picks the device, some start still has error ≥ 1/(2|S|)."
7. *Rule 10:* "T = 2: 8 classes, dimension 5; T = 3, 4: dimension 6."
8. *Section 5:* add "In world M the noise is fixed by the law and no number of fresh probes removes it; one used probe meeting a second carrier does."
9. *Recommendation:* replace by the open question at the end of section 5.

**For B2:** C1 theorem right; the remark "(b) costs nothing" is wrong without A1's extra hypothesis. B2 P1 (every one-place table has a quantum description) and A1's "not quantum" do not conflict: A1 adds that the questions fix the state.

## 7. Objections to my own results
M is a table written for the purpose, a mechanism, not natural matter. `look_and_undo` needs a closed laboratory; in an open lattice waste may leave for good. The robust bound is weak for many preparations.

**Evidence.** `X6.lean` (three theorems, no `sorry`, standard axioms); `check.py` with `explore.py`, `explore2.py`: about 5 s, ends "all as expected".
