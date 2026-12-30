# BUILD, first result (stage 1, before any exchange). Programs a.py, a2.py, a3.py, cub.py, law.py, pairs.py, rev.py, Clean.lean; 3.6 s
**Short answer.** No success. A contact with one hidden digit and one memory passes (a), (b), (c) and shows the reversal; it also runs as a law of the plan's form. It passes (d) only while four things are forbidden by hand, and (f) with pairs above *S* = 2 only if the hidden digit is itself linked to the far side.
Words: *u*, *v* = do the *x*'s, the *p*'s agree; *h* = hidden digit; *f* = memory "a comparison was made".

## a. OI's rule and cousins
- **SM 3.1, all starts, rings of 4, 5, 6 (two values) and 4 (three values). A group outside the two sites, all its cells over some ticks.** Known surroundings (K): both XX and PP in one run, in 64 of 64 surroundings (ring of 5, 4 ticks), 256 of 256 (ring of 6, 4 ticks), 16 of 16 (ring of 4, 8 ticks), 81 of 81 (three values, neighbours, 8 ticks). So (d) fails. XP and PX together likewise, in 64, 256, 14 and 81 cases (neighbours).
- **Half-known (H) or one unknown cell or digit (U):** (d) sometimes seems to hold for a short time (ring of 4, H, 4 ticks: XX in 2 of 16, PP in 1, both never), but waiting to 8 ticks gives both in all 16. Three values, opposite sites: both in 4 of 36 (H, 8 ticks), 20 of 36 (12 ticks). So no candidate for (a) to (d) in these rings.
- **Cubic cousins (torus of 9, 64 known cores of three cells, single note cells, 3 ticks).** Farther neighbour: XX and PP truly in one run for 24 cores (sites (-1,-1,0), (1,1,0)), XP and PX for 32 (sites two apart on an axis). Another neighbour: XX and PP for 4 cores. (d) fails again. H and U not examined here.

## b. Smallest contacts, and what they need
1. **A memory outside is necessary** (Lean, `no_memory`). If both contacts are reversible on the two cells with all their hidden digits, (b) and (c) force XX never to change *v*: both notes are true. So something fresh must be used up when a comparison disturbs.
2. **At least one unknown digit is necessary** (proof). With everything known at the start, notes, used cells and remaining digits give back the start.
3. **One hidden digit and one memory are enough for (a), (b), (c)** (all cases). The first comparison shows the truth and adds *h* to the parity it doesn't read; *f* becomes 1; later ones change nothing. Both notes are true exactly when *h* = 0. The digit is shared by XX and PP.
4. **Reversal: yes, but written in.** XX or PP first adds *h*, XP or PX first adds 1 + *h*, changing between the two groups adds 1. Then the four notes have odd sum (product of signs -1) in every start, in two runs and in one (32 starts, all orders). One hidden digit still suffices. The "1 +" is put in by hand.
5. **(f) can't hold for all known starts** (proof): (a) makes the first PP certain, (f) then makes the second certain and true. (f) must be read for halves of pairs only.
6. **(f) with pairs: a no-go** (proof; ranks exact, 4 of 4 and 16 of 16). Two independent pairs, one of the two values of the hidden parity shift differing with A's question, as *S* > 2 without signals requires. A's questions and answers then give chances of B's digits (*x*,*p*) that span *all* functions of these digits. If the disturbance depends only on these digits and on unknown digits not linked to A, (f) forces the second note to be true always; (d) fails. **So *h* must be linked to A.**

## c. As a law: next = surroundings - before (mod 2)
S1: W(1+F)H. H: nothing. F: W(1+G) + V·M. G: W(1+F) + V·M. M: W(1+F). N: W(S1+S2). S2: nothing. W is a pulse on a conveyor, V the same pulse one tick later; M, N fresh zeros per question. Same rule for XX (even ticks) and PP (odd ticks), links depend on W, F, G.
- **Checked:** 98 timetables of up to four questions, 32 starts each: (a), (b), (c) hold; notes with all M cells never give both *u* and *v* (372 timetables). XP and PX are not in this law; conveyors enter only through the value of their pulse.
- **Origin of the unknown digits:** only *h*, equal on two slices and even, by assumption. F, G, M, N are known.
**My own attacks. Four succeed:**
1. **Separate questions first** (Lean, `clean_first`, plus reading). A note cell beside S1 and S2 reads the *p*'s without disturbing, then XX is still true. So (d) needs separate questions that disturb too. In this law they don't. **This alone defeats it**, unless such readers are forbidden by hand.
2. **Undo and keep the note** (all cases). Use an M cell a second time and *f* returns to 0: XX, XX, XX, PP at ticks 0, 2, 4, 5 gives both truly. Any contact with (a) falls to this if the note can be kept while the contact is undone.
3. **Use the same two cells again.** *f* stays 1, so new digits brought in are compared truly twice. The contact works once.
4. **Read *h*.** XX on cells with known *p*'s shows *h* one tick later (as #2125: what acts can be read).
- A third cell with overlapping comparisons (12, 23, 13) isn't examined.

## d. In pairs (conditional: attacks 1 to 4 forbidden)
Each pair has *S* = 2.8; two independent pairs, A asks first, exact fractions.
| disturbance | (f) | signal in XX and PP together | both notes true |
|---|---|---|---|
| none (true notes) | yes | 0.16 | always |
| *h* even, unlinked | **no** | 0 | 1/2 |
| *h* linked to A's questions and answers | yes | 0 | 0.92 |
- In the last row notes and *h* together signal 0.16, so *h* is unreadable by decree. *h* acts with chance 8/9, 8/107 or 0, depending on all four settings and answers together with *u*, *v*; I wrote this table in.
- (e): 2.8 is above 2 + 2/√*N* = 2.756 for *N* = 7, if only two of the pairs are compared per run. More comparisons aren't examined. Nothing here selects 2.83 except that (f), silence and two alike pairs allow at most that (#2118).

**Verdict by the rule:** mechanism with added assumptions, no success. **Sharpest finding:** (b) and (c) need a memory outside, (f) above *S* = 2 needs a hidden digit linked to the far side, (d) needs separate questions that disturb and no undoing with a kept note.
