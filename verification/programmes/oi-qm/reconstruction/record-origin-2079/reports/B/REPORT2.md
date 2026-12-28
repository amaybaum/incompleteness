# B, second report: can d be deleted if a third cell may help?
**Short answer (after D's P7).** No: d can't be deleted from 1, 3, 5, a, b, c, e, f, even with any number of helpers. D's world T is a counterexample for every m >= 2; I checked P7 and agree. With one plain extra premise, weaker than "one-cell readings tell everything" (LT), it can: *nothing is hidden beyond pairs* (2L), or only one instance of it (the two-recorder trace below). My proofs are on paper (PROOFS2.md), exact example checks in ychk.py and tcheck.py, no Lean.

## D's world T: check of P7, and where it escapes
- **Checked by hand, no error found:** the conditional-state formula (affine in each c, so mixtures of states; no negative probability); principle 3 by line reversals; the contact is a renaming v -> v + v_i e_j of the labels with R and R^T at one pair, hence linear, its own inverse, keeps e_a, and commutes with conditioning on other cells (labels with a further entry 1 only change places and are contracted with z); no law with c and d (only one label changes sign, whatever the starts).
- **Own program** (not D's code; 3 cells, m = 2, one set of rational directions): record and reversal of a LINKED recorder are right.
- **Limits I keep:** "no law" means laws made of contacts and turns. Further symmetries of T's body, which the Lean frame would count as contacts, are not excluded.
- **Where T escapes:** T is case B of Theorem C for every question, with B = 1. My attempt showed that then three cells carry a number that no pair shows (T3). T has it: it is the vector with label 111, and every reading on a third cell replaces it by its z-part. Exact check: record x with two evenly mixed recorders, and do the same with D(x) = p a + (1-p) a'. The two three-cell states DIFFER, yet all pair states agree, for every tested result on every third cell. For pairs T has exactly 2m(m-1) hidden numbers, my lower bound.
- So the attempt to get a contradiction from 1, 3, 5 alone is stopped; it can't succeed.

## The plain condition that excludes T and restores d
**Two-recorder trace:** let two recorders in unknown (evenly mixed) states record the same question of one cell. What the cell loses must leave some trace in the state of two of the three cells, for some result on the third.
- It is all that the proof of T4 takes from 2L (T3(iii) with x2 = y3 = c). With (R) it gives d for every question, with a returned helper.
- Real bits meet it (the pair of recorders shows J x J), quantum bits too. T fails it. For classical bits it is empty: nothing is lost.
- Ladder: a trace with ONE recorder in one-cell readings <=> that contact has d itself (first report). A trace with TWO recorders in pair states => d with a helper. T: no trace.
- Honest standing: it is close to what it explains, more so than 2L. I propose 2L as the plain statement ("three cells hide nothing that pairs don't show") and the trace as its minimal form. Neither follows from being inside the world: T has working observers.

## Results
1. **One blank start serves every question (T1).** If one question has a contact with a blank start and another has only a universal recorder, a fresh helper cell gives the second a contact with d as well. Four steps, helper returned. No extra assumption. Consequence: in a world with a, b, c, e, f, 1, 3, 5 either d holds for ALL questions (with a helper), or ALL questions have only universal recorders.
2. **What D's word does (T2).** "Yes" on cell 1 leaves cell 2 alone, "no" does B to it, a symmetry that fixes b. The plain meaning of B: what cell 2 lost in the contact with cell 3 sits in a hidden number of the pair. If this number survives when cell 2 is reversed, B isn't trivial (real bits). If it changes sign, B = 1 and the word does nothing.
3. **Theorem (T4).** Hypotheses: principle 1 (so m >= 2), 3, 5; for every sharp question a contact with b, c, e, f; repetition, limits, fresh cells; and
 - (2L) three cells: the states of two of them, given readings on the third, fix the state;
 - (R) reversing a cell twice does nothing, also if it is linked (one instance of principle 4).
 Conclusion: every question has a contact with b, c, d, e, f, at most with a returned helper. The proof shows that otherwise three cells carry a number that is NOT zero and leaves no trace in any pair, whatever is read on the third.
4. **The classical bit** meets all hypotheses except "not a segment". With m = 1 the cell loses nothing in a contact, so nothing is hidden and B is always 1.
5. **World Y (T5), a second counterexample, if 5 is weakened.** Quantum bits read only in the X-Z plane, contacts "if no: Y". 1, 3, a, b, c, e, f hold for any number of cells, and no number of helpers gives a blank start. It fails 5 only where 5 says "for every possible result on the other cells". T is the stronger example, since it keeps 5. *Observers:* a contact records any question of the disc perfectly, repeated questions agree, fresh cells let them go on.

## Labels proposed
- T4: derivation of d (with a helper) from an additional assumption (2L) that is weaker than LT. Tests: 1 plain, yes. 2 testable: yes, by observers who compare pairs; but being inside the world doesn't imply it. 3 not shown equivalent to d. 4 2L isn't taken from d here; R is one instance of principle 4, stated without half turns. 5 it can fail: D's world T.
- 2L is strictly weaker than LT, since real bits meet it. So this improves on my first report: there LT was needed.
- World Y: counterexample.

## Every world without d (helpers allowed, 5 kept, R)
All recorders universal; at least (m-1)(m+1) hidden numbers per pair, 2m(m-1) if contacts work both ways; and genuine three-cell numbers. T is of this kind for every m, so universal recorders for all questions do exist for m = 3 (bonus question: yes).

## Attack
- 2L is put in by hand. It is known in the literature as a weakening of LT (from memory: Hardy and Wootters, "limited holism", real quantum theory); not searched.
- (R) is needed only to exclude that B has odd order (3, 5, ...). I have no example of that.
- "Contact" now means a law of two cells with a returned helper. In T1 the helper needs a known start; in T2 any start will do. Principle 2 must say so explicitly.
- Theorem C is used, so limits and repetitions are allowed.
- T3 uses (*) for the inverse contacts as well; T4 covers that case.
- 39 and later results are quoted, not checked again, for contacts with a helper.

## Failed
The proof from 1, 3, 5, a, b, c, e, f alone: refuted by T.

## Next step
Find out whether an observer's fact other than 2L excludes T, for instance a Bell violation (T has none; whether a violation forces B not 1 is open). T1 and T3(iii) are short enough for Lean.
Resources in this task: other about 0.9 s, Lean 0.
