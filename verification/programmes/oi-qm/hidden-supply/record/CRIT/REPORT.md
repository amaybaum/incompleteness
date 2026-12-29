# CRIT, round N8
Programs in $ROUND/N8/CRIT: ex.cpp (exact optimum), as.cpp and er.cpp (plan improved step by step), as.py, la.py. Sheet hashed first. 26 of 130 s used.

## Worst first
1. **Theorem A is right, but its headline is wrong in one place.** I redid it: store states never carry more than q^(-N); each stirring is independent of everything before it *for a plan written down in advance*, and the union over all A^(AT) plans then covers plans tuned to the mixing; Hoeffding without replacement, the choice of x and the adding of errors are correct. A fixed map of the whole outside is already an adaptive plan. **But it proves only "the store looks like fresh digits".** BUILD's table and STAND say observers may do *anything one-to-one* with their R digits. The record and all partner digits lie inside those R digits: "anything" includes copying p into a fact, and the limit is gone at step 1. The limit holds for KICK's contacts only (the proof's last "Hence" says so). Correct it in both places. This is also Cor. 3.4 of Gonda and others.
2. **It isn't ONE law yet.** pi_1..pi_T are T different random maps of the whole store, T exponentially large, and the law must know the tick. Remedy by thought: a clock of about log_q T digits, which everybody may see but no contact may change. With one unchanging map the proof breaks (the same map isn't independent the second time); my test and BUILD's saw no difference, that is all. Local, simple, unchanging: GUESS.
3. **What lasts exponentially long is the limit, not the repair.** Closed world: all clean digits sit in R < N/3, each repair of a random damage uses 3.36 to 3.38, so at most about N/10 repairs, less block and probes. Afterwards the record rots under a limit that still holds. Both last long only in Theorem B: endless clean digits, waste that NEVER comes back or is read (else it counts in R), and a plan not tuned to the mixing.
4. **OPP's closing advice is false as a general statement** ("only linear, for every mixing and by proof"; also "mixing doesn't change this"). Its Theorem 2 needs all earlier facts kept, so notes of up to about N digits.
5. COMPARE.md was written before Theorem A and is silent on it. The idea is well known (section F).

## A. Do the reports contradict each other? What is true
Whoever keeps about N digits of notes, or meets a linear store with a few digits of memory, breaks the limit after about N useful readings. If the whole outside is small against N and only KICK's contacts exist, suitable non-linear stirring protects for a time exponential in N; clean digits still run out linearly.

## B. My test of the contrast (q=2; secret p starts in the window; 0 = chance, 1 = sure; free one-to-one maps on window and memory)
**Exact optimum over ALL plans, 1 bit, 6 steps:** random mixing N=4: 1.00, 5: .81/.75, 6: .56/.59, 8: .27/.28, 10: .16/.14. Linear, N=4, 5, 6: 1.00.
**Linear, running sum of 1 bit, N=8, 10, 12, all starts:** right in all, after at most N+1 looks.
**Full diary, random mixing, N=6 to 12:** .67 at N readings, .90 at N+2, .95 to .99 at 3N/2. Linear: 1 at N.
**Best plan found (only a lower bound), random mixing, 2N steps:**
| memory in bits | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|
| N=8 | - | .45 | .74 | .99 | 1 | | |
| N=10 | .15 | .24 | .39 | .58 | .84 | 1 | |
| N=12 | .07 | .14 | .20 | .31 | .46 | .68 | .93 |
Time hardly helps: 1 bit, N=10: .15, .18, .21 after 20, 200, 1000 steps; N=12: .10 after 600. One fixed map, N=10, 200 steps: .19.
- So the contrast is real. With 1 bit the advantage falls like 2^(-N/2), as in the bound.
- **A diary isn't needed: at these sizes about N/2 bits of memory already break it** (tuned plan). This narrows BUILD's open range N/3 to N from above, for small N only.
- FAILED CONTROL: the step-by-step search finds nothing on linear stores (0 where 1 is possible), like BUILD's. Its numbers for random stores may therefore be too small; only the exact rows are upper bounds.
- BUILD's formula says nothing at the sizes tested (N=12, 1 bit: .42 at 4 steps, above 1 from about 8), so no test so far checks the theorem itself.

## C. More on Theorems A and B
- **Outside must contain** block, probes, every spent or fresh token, clean stock, waste, all notes, and anything that has met them and can come back. Random damage may be free: it is part of the plan. A second channel to the store (two contacts without stirring, energy, timing) isn't covered. N > 3R is honest if this list stands beside it: N > 3 x (about 14 digits + 3.4 per repair).
- **Start known in part:** if observers know k store digits, no state exceeds q^(k-N), and the "N-2k" clause applies. Bernstein instead of Hoeffding should give N-k (by thought).
- **Ideal world:** fine for a contact at every tick: every shown digit then comes from an unread, once-used token; forgetting only makes the facts fewer. Needs the usual start (partner digits unknown to all).
- **Theorem B is right:** c must be read as the collision number of the STORE alone (as in his heading), not of store and outside together; there erasing could merge more.
- **His open case (tuned plan AND endless clean digits):** test with any erasing allowed, 1 bit, 2N steps: N=8 .40, 10 .23, 12 .11, 14 .06; N=10 after 1000 steps .34. A way to prove it, sketch only, NOT checked: k starts meet in one store state within T steps with chance falling like exp(-k/(T q^b)); so all plans together keep the largest weight below about T q^b (A T ln A + N ln q) q^(-N); Bernstein then gives a time like q^((N-4R)/5), still exponential.
- "Without end, honest" is a statement about the function with endless clean digits; put that in the row.

## D. OPP
- Theorem 1 (N+2, N+4) and Theorem 3 hold by my reading. Theorem 2 is right with its condition (all facts kept, known digits returned) and is on average over histories.
- **Exchange attack:** tested for linear stores only; its bold conclusion ("used again while out of reach fails") is too general. With non-linear mixing and a small outside Theorem A covers it too, because exchanging cells is an act of the outside. The exception (x known everywhere, coefficients adding to 0) is right. "Two checks see all 40 shifts": confirmed, 120 of 3,160 pairs (ALL CASES).
- "At most N/3.36 guaranteed repairs" and BUILD's "hidden digits used up: 0" are both true, for note-keepers and for small observers. Say so in one place.

## E. Lean (read, not recompiled; outputs show standard axioms, no sorry)
- Join: says what is claimed; the cycles really get no information about the shifts. Still one shift BETWEEN cycles, never inside a reading, and finitely many tokens.
- **Drain counts with ALL answers kept.** It is a theorem about diaries; for forgetful observers it says nothing, and the report should add this. It doesn't contradict Theorem A. Digits put back must be functions of earlier answers, or the hidden digits must be counted in the store.
- Undo: right. "Only repeating" may take as many steps as the order of the contact, which for a stirred store can be exponential, and needs the same contact each time. So it doesn't break Theorem A.

## F. Literature (FROM MEMORY, not looked up)
- Theorem A's scheme (one random map, a small window, a large hidden part, error like steps times 2^(-hidden/2)) is that of sponge constructions in cryptography; choosing the mixing at random and summing over all plans is the counting method for generators against bounded machines.
- Secrecy against bounded storage (Maurer; Cachin and Maurer), and learning with little memory (Raz: hard for parities without about N^2 bits). There observers face fresh samples, here a small window on one store.
- Diary against no diary: Page's curve and Hayden and Preskill (old radiation held or not). Small system, large stirred bath without memory: the usual Markov approximation. Clean digits per damage: Landauer, Bennett.
- So COMPARE is fair on codes and the half limit, too generous in calling "lifetimes and costs" possibly new. Possibly new is only the combination: repair, half limit and re-used ignorance in one reversible set-up.

## G. Is it worth something for OI?
Yes, one thing: unknown digits need no endless supply, no counters and no renewal, if nobody can keep notes as large as the hidden part. The endless need that remains is ORDER (clean digits and an outlet). It does not give an autonomous, local, everlasting law.
