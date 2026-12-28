# C, second report: the blank start isn't needed
**Main result (paper, no critic yet).** Principles 1, 3, 5; for every sharp question a contact that keeps its statistics, records it perfectly and can be undone, also when linked (b, c, e, f); principle 6; and
> PD: two different fully known states of a group already differ when the cells are read separately

give n quantum bits. The blank start d, principle 4 and LT are conclusions. The last step is `three_conditions` (Lean); the way to LT is on paper.

| # | Statement | Proposed label | Standing |
|---|---|---|---|
| 8 | 1, 3, 5, b, c, e, f + PD for PAIRS => d, with at most one fresh helper, which returns when the recorder is fresh (the cell may be linked). **UNEXPECTED: pairs are enough, (2L) and (R) aren't needed** | weaker assumption | paper; word checked exactly in real quantum bits |
| 9 | the same + 6 (worded without d) + PD for all n => LT, n quantum bits | weaker assumption | paper + Lean at the end |
| 10 | PD for pairs is enough if differences that no test built from laws and single-cell readings ever shows don't count. **UNEXPECTED** | weaker assumption | paper |
| 11 | without 6: K is a ball; only an even count d remains besides quantum bits | partial | d = 4, 6, ... rest on quoted result 42 |
| 12 | P in place of e, f | open | - |

**Why.** If every start records for every question, the contact hides the whole difference between two opposite sharp cells x, x' at right angles to a. The two pair states after it are fully known, different and alike. PD forbids that.

**Who is excluded where.** T: by PD, in step 3 of Theorem 8 (d is no longer among the hypotheses, so PD now does this work alone). Real quantum bits: by 6 (d = 2). Classical bits: by "not a segment". R: by PD, and it lacks e. World Y: by 5.

**Attack on it**
- Each hypothesis does something: without PD, T with odd D remains; without 6, real quantum bits; without e and f, the leaking quantum bits of Round 3 (joint readings fix states there, so PD holds; taken from the summary, not rechecked). R isn't a test for e, since it violates PD too.
- Redundancy of PD, left open in the first report, is settled for this list: T with odd D meets everything else (6 in the wording without d).
- LT implies PD, and with 1 and the contacts also 3 and 6. So for worlds of cells the new list and the three conditions are equivalent. The gain is that LT is split into two parts with separate jobs: PD (against T) and halving (against real quantum bits). Each part alone is weaker than LT.
- PD still has no independent reason. It can be tested on pairs. Label "weaker assumption", not "explanation".
- Helper: for a recorder that is already linked the return isn't shown. Not used.

**Corrections to my first report.** Statement 7's open question (d odd, every start records, PD) is answered by Theorem 8: impossible for all questions together. Sentence "I have no world in which PD fails" stays true only for the list with d.

**Critics, please check** Theorem 8, steps 1 (E_j = 1 on linked pairs) and 3 (visible part of t(v)); Theorem 9, use of W in place of a contact in steps 1 to 5 of Theorem 1.
**Next.** Lean: Lemma L and step 3 are short linear algebra; the word is longer. `word.py`: exact, 0.02 s. No Lean used by me.
