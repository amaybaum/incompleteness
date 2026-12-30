# CRIT, first report (30 December 2026)

**Verdicts.** Claim 1: holds with changes (wording only). Claim 2: **fails as worded**; a narrower version holds. The proof of 2.3003 is right, but only under the same unnamed condition. No authority of the owner.

1. **Claim 2 is false as stated: an exact world with S = 14/5 = 2.8, and one with 2√2.** Lean has an assumption that CLAIMS.md doesn't name: `pr q u = q u.2/2`. For *each value of the hidden cause l*, A's answer is a fair coin, independent of which digits are wrong. So l may not lean A's answers (nor B's single digits). A common cause that fixes or leans A's answers is the ordinary kind (every local hidden-variable model has it) and knows nothing of A's questions.
   - **World (`exact28.py`, fractions).** One shared fair sign c. For c = +1 each pair has (a,x,p) with these chances. Question 0: (+,+,−) 1/10, (−,+,+) 1/10, (−,−,−) 8/10. Question 1: (+,+,+) 1/10, (−,+,−) 1/10, (−,−,+) 8/10. For c = −1 turn all signs. Given c the pairs are independent and alike.
   - Note 1 is true. Note 2 is the true one times a change whose mean depends only on c and the two x: 1 if cx = cy = +1, −1 if x and y differ, 0 (coin toss) if cx = cy = −1.
   - S = 14/5. Mean of n2·a·b = ±9/25, exactly as with separate questions, for all four choices. The table of the two notes is the same for all four choices (4/25, 4/25, 17/50, 17/50). All single means of a, x, p are 0 for both questions.
   - **2√2 = 2.828427 is reached too**, with three causes, each also with all signs turned (`small.py`, `small.npy`, followed literally by `check.py`). Theorem A with a common cause already gives 2√2 as a limit. So without the unnamed condition claim 2 excludes nothing new.
   - **The "Reading" falls with it.** The compared digits plus a common cause that knows nothing of A's questions are enough for 2.83.

2. **The limit 2.3003 (change depends on the digits only) has the same hole.** If the cause may lean A's answers:
   - S ≥ 2.7174 with silent single questions (`comsp.py`, numerical);
   - even *one* cause (independent alike pairs) gives 2.8 within the words of CLAIMS.md: the world above with c = +1 only. There B's single p shows A's question. #2126 excludes this by its premise (1); CLAIMS.md doesn't, and says that the digits' chances may depend on A's question. So "silent" must include single questions, or fairness must be stated.

3. **With fairness added, claim 2 holds.** Cause.lean compiles (standard axioms). My own table check of their world gives 2.7071068, keeping and silent. My own search with fair answers found nothing above it (best 2.6911 after 28 s; that is no proof). Lean needs less than claimed: only the mean of n1·n2 silent.

4. **Paper proof of 2.3003, line by line: correct under fairness.**
   - The three silence equations are right. The case "sum not 0" gives S ≤ 2. Otherwise K00 = K11 = −K01 = −K10 = g. The four keeping equations, both convexity steps and the exchange of roles for t > 1 are right.
   - Missing words: g doesn't depend on l (used in E P_sP_t = g E X_sX_t); if E M² = 0 then S ≤ 2 directly.
   - The limit is also **reached**, which CLAIMS.md doesn't say. With t = 0.34601: M = 1, D = 0 with chance 1/(1+t²), else M = 0, D = 1; n = t/(1+t), d = ±1/(1+t); g = (1+t²)/(1+t)² = 0.618. Checked: S = 2.3002831, keeping and silent.

5. **Claim 1: S must be defined as in Lean.** Lean's S_i averages over A's questions on *all other pairs* (fair coins). CLAIMS.md doesn't say so, and "nothing assumed on influences" makes it matter. If S_i is measured with A asking question 0 on the other pairs, **both of two pairs reach 4** (sum 8; `lp.py 2 fix`), keeping and silent. Example: a pair's x and p become coin tosses when A asks question 1 on the other pair. This shows only when A's and B's answers are put together, so it is no signal. So either name the average, or assume that A's question on one pair doesn't change the statistics of another.

6. **Claim 1: more unnamed premises in Lean.**
   - All N halves are asked x (or p) *in the same run*, with one joint table; the comparisons must keep the relation found in those runs. For N = 2 this is nothing new. For N ≥ 3 the parity step needs it.
   - *Every* two halves of the set must be comparable, each in its own runs, with the same start and the same list of A's questions. If only neighbours can be compared, "at most one pair above 3" isn't shown.
   - Finite tables. Harmless.

7. **Claim 1: "drops alike and independent from Theorem A" oversells.** For two pairs the limit is 3, not 2.83. Theorem A gives 2.83 for *two* alike links with a common cause. Claim 1 gives it only as a mean over many pairs. Neither contains the other.

8. **Claim 1: numbers confirmed by my own programs.**
   - Full joint tables, N = 2 and 3: sums 6 and 9 (`lp.py`). The same with all lists of B's questions and complete no-signalling between all 2N places (`lp.py N ns`). So the bound is reached in decent worlds too, not only in bare tables; I checked this for N = 2 and 3 only.
   - N = 1..10 without the parity argument (`sym.py`, reduced by symmetry): 4, 3, 3, 3, 3, 3, 3, 3, 2.962963, 2.942857. All as claimed.
   - Ceiling.lean compiles (standard axioms). `eight`, `two`, `few` say what the claim says, given 5 and 6. "Reached" isn't in Ceiling.lean.

9. **Claim 1: how new?**
   - The inequality for two pairs is the remark after Theorem A (all four choices added, A3 cancels the ab terms), without equal averages and with nothing taken out as Δ. S = 3 in both of two dependent links is already example 3.6(c).
   - New are the step U_i + U_j ≤ 1 + U_iU_j and its form for N signs, and so the limits 6, eight and 8/(s²−8). The remark alone gives no number, since Δ is free.
   - "Two pairs add up to at most 6" was known in #2125 (as quoted in my task; I didn't have its text) for *true* comparisons of definite digits. That is a special case: true notes keep. Claim 1 needs no true notes and no digits, so it isn't implied by #2125. Say "extends #2125 from true to keeping comparisons", not "new".

10. **Small.** "Signal e" is a change of the mean of n1·n2, and "error d" one of the mean of n·a·a′, not chances. "At most 8/(s²−8)" needs s > 2√2 and no errors; with errors n(s²−8−8(2d+e)) ≤ 8.

## Corrected wording

**Claim 1 (holds).** "Take N pairs, unlike and dependent in any way; nothing is assumed on hidden digits. S of a pair is averaged over A's questions on the other pairs (if these don't matter, it is the usual S). In some runs all halves are asked x, in others all p, in others two halves are compared; all runs start alike. If every two halves can be compared, keeping and silent, then m·ΣS ≤ N²+N−2+2m² for each whole m of parity opposite to N. So at most one pair has S > 3, at most eight reach 3, and at most 8/(s²−8) reach s > 2√2. For two pairs this is weaker than Theorem A (3 instead of 2.83), but it needs neither likeness nor a common cause. It extends the limit 6 of #2125 from true to keeping comparisons."

**Claim 2 (holds only so).** "… and on a hidden cause l that knows nothing of A's questions **and leans no single answer: for each l, turning a, x and p of one pair together changes no chance**; given l the pairs are independent and alike. Then S ≤ 2 + 1/√2, and this is reached. If the change doesn't depend on l, the limit is 2.3003 (paper), also reached. **Without the condition in bold both limits fail:** a cause that leans A's answers, known to the comparison, reaches 2√2."

**Reading.** "A comparison that is to reach 2.83 must be touched by something linked to A's questions *or answers* beyond the compared digits. A common cause that leans A's answers is enough."

**Not settled.** If the second note must keep its joint chances with *both* of A's answers separately (condition (f) of #2126), my search with leaning causes reached 2.55 and was still rising (`full.py`). Whether 2.7071 holds there is open.

Files: exact28.py, small.py, small.npy, check.py, lp.py, sym.py, cg.py, com.py, comsp.py, full.py, claimed.py. Used 333 of 400 s.
