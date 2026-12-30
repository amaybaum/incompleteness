# BUILD, stage 2. Programs flagx.py, flagx0.py, flagm0.py, flags.py, three.py, read.py; 79.5 s in this stage. FIRST.md unchanged
*r0* = 1 - 1/√2. *d* = x+p+s is the flag, *t* the hidden copy of A's question inside the half. "All plans" = every sequence of the listed acts, with every outcome, compared with quantum mechanics (floating point, 1e-9).
## 1. Flag world confirmed, and 2.83 is its end point
At *r0* all four orders are silent and fit the far side exactly as quantum mechanics does (own program). **Which *r* allow any change made from the two flags, with any chances?** (short proof) Let g(d1,d2) be the mean sign of the change. With one flag at 1 the *p*'s fit is even, so (f) says only g(0,0) = 1. Silence says (1-r)² - r(1-r)(g01+g10) + r² g11 = 0. The left side is smallest at g01 = g10 = 1, g11 = -1: 1 - 4r + 2r². This is at most 0 exactly for **r ≥ r0, so S = 4(1-r) ≤ 2√2.** At *r0* the rule "reversed iff both flags are 1" is the only one. Above *r0* there are many, e.g. reversal at 1,1 with chance (1-2r)²/2r² (0.89 at *S* = 2.8; 0 at *S* = 2). So nothing picks 2.83 itself; it is a ceiling, as #2118 already gives for two alike pairs.
## 2. More plans: single questions, repeats, all orders, a third half
**Smallest set of rules I found** (I didn't prove that it is smallest). A question about digits shows them, and then:
1. every digit it did *not* ask for in the halves it touched gets the same fresh even digit *k*;
2. a comparison also reverses one unasked digit if both flags are 1;
3. the flags it touched become 0 (*t* := x+p);
4. for XX, PP against XP, PX: each pair of halves has a public mark (none, square, crossed). Changing from one group to the other on the same pair reverses once more; repeating within a group does nothing; another question touching either half clears the mark.
- **Two halves, all 8 questions, all 4,680 plans of up to 4 acts: silent and equal to quantum mechanics,** so (a), (b), (c) and (f) hold there. **Three halves:** all 18 questions up to 3 acts (first act up to symmetry), XX and PP of 12, 23, 13 up to 4 acts (1,554 plans): the same.
- **Each rule is needed in this set** (tested on simpler versions). Rules 2 only: XX12, XP12 signals 0.41, and XX12, XX23, PP12 signals 0.17. Rules 1 and 2 only: XX12, PP13, XX23, PP23 signals 0.17; and XX12, XP12, PX12 doesn't signal but has the wrong sign with the far side, which rule 4 repairs.
- **First plan found where it breaks: XX12, XX23, PP12, P3.** The sum of the three *p*'s with A's answers is wrong by 0.061; no signal. If the *p*'s are asked first it is right, so (f) for several notes fails. Reason: XX23 must also use half 1's flag. At *r0* the *p* sum must be reversed whenever exactly two of the three flags are 1. So **flags must belong to joined groups of halves, not to single halves.** That is a new link between B's halves; I haven't built it. 18 questions with 4 acts weren't finished (time).
- **Reversed against each other?** Yes, XX, PP, XP, PX in one run have product -1, but only through rule 4, which is written in.
- **Used up:** one fresh unknown digit *k* per question, repeats included. The first comparison of two halves also pushes out both flags, so it needs two known empty cells. What is pushed out must stay unread. The world isn't yet a law of the plan's form. **(d):** the second note is false only if both flags are 1, chance r0² = 0.086. Both notes are true in 91 % of runs.
## 3. Who reads the flag? (exact lists, *r0*; signal about A's questions, 1 = certain)
| clean reading | signal | clean reading | signal |
|---|---|---|---|
| one flag, or both, alone or with the XX note | 0 | both notes + one flag | **0.59** |
| both notes | 0 | both notes + parity of the flags | **0.83** |
| both true notes | 0.17 | both notes + both flags | 1 |
| both notes + "both flags are 1" | 0.17 | *x* and *p* of one half | 0.41 |
So **one clean contact with one flag is worse than a true note:** 0.59 against 0.17. The flag alone is harmless; *t* itself tells A's question at once. Secrecy of the flag is still by decree.
## 4. My four attacks
1. **Separate question first: every definite world** in which one kind can be read without touching the other (Lean, `clean_first`; reversibility not needed). The flag world escapes by rule 1.
2. **Undo and keep the note: every definite reversible world,** if exact undoing is allowed and copying changes nothing but the copy. Proof: copy the note, undo; the start is back, so by (a) the other comparison is true as well. **Known:** #2115 has it in Lean (`undone`, `holds_both`, `copying_must_act`); #2120 needs no undoing, one clean note is enough. Only the use for comparisons is added. Any escape must let copying a note act back; the flag world hasn't been tested for this.
3. **Using the cells again: only my law** (its memory is never renewed). OBST's price for repeats is the general form.
4. **Reading *h*: every law of the plan's form** whose cell can be prepared (#2125, Lean). What it costs depends on the world, see section 3.
