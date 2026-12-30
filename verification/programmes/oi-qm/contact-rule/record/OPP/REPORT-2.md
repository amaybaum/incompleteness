# OPP card 2: ALT's theorem checked
**Verdict: both bounds hold (PROVED again, line by line), without L, y or a sign. They need Z1 for *linked* cells, which is more than Z1 for two cells by themselves. I found stronger forms of both. "Independent" can't be dropped: S = 3 in every link otherwise. The steps are known from #2115; new is that Z1 supplies the joint question.**

## 1. Links: complete proof
A holds one end of links 1 and 2, B the others. e(s,t) = average of the product of A's answer to s and B's answer to t (0 = x, 1 = p). Put u = e00+e01, v = e10-e11, so S = u+v; u', v' for link 2.
**Premises.** (P1) *Z1 with bystanders:* after A's copy, x2' behaves as x1x2 and p1' as p1p2, also in products with B's answers. (P2) Questions on separate cells can be asked together: A asks a = x2', b = p1'; no chance is negative. (P3) The links are independent. (P4) B's choice doesn't change A's table of (a,b); order of far acts doesn't matter. (P5) A may turn a cell (only for the product form).
1. B asks t, t' and multiplies: β. By P1 and P3: mean(aβ) = e(0,t)e'(0,t'), mean(bβ) = e(1,t)e'(1,t').
2. For β, β~ from two different choices of B: mean((a+b)β) + mean((a-b)β~) <= mean|a+b| + mean|a-b| = 2. Here P4 is used: the same (a,b) table for both.
3. β from (0,0) and (1,1), averaged; β~ from (0,1) and (1,0), averaged. The sum is (uu' + vv')/2. So **uu' + vv' <= 4.**
4. *Alike:* u² + v² <= 4, hence S <= 2.83. []
5. *Not alike (new here):* turn A's half of link 2 first and let B rename one answer: u' and v' change places, so uv' + vu' <= 4. Adding: **S·S' <= 8 for any two independent links, asking jointly on one side only** (#2115 needed both sides; ALT had it for even halves only). Without the turn, S = S' = 3 passes step 3 (u,v = 2,1 and 1,2).

## 2. Hidden L or quantum rule in P1?
- **Not L:** laws B and C satisfy P1 and break L. **No quantum sign:** "p1 with x2" after the copy is never used.
- **But P1 is a premise about composition.** It follows from: Z1 holds for *every* state of the pair, also for runs sorted by B's answers, and the order of far acts is immaterial (PROVED by averaging). For S = 4 the sorted runs are exactly the ones that break. A law with Z1 for unlinked cells only, where p1' loses its link to B, escapes the proof (sketch, not worked out). So the claim must read "Z1, for linked cells too".
- **Compared with #2115:** its premises 2 (both agreement questions together) and 3 (answers agree with separate ones) follow from P1 + P2. So Z1 is *a* sufficient reason, stated as an act instead of a question. It isn't the only one: a joint question without a reversible contact does the same. The burden moves to "why Z1"; it doesn't vanish.

## 3. One note (independent of the link, averages x = r, p = q)
Copy the link's cell onto the note: a = x·xN, b = p·pN. Step 2 with t = 0 and t = 1: **r·u + q·v <= 2**. Turned note: q·u + r·v <= 2. Together **S <= 4/(|r|+|q|)** (PROVED); for r = q this is ALT's 2/r. Blank note (1,0): 4, no limit. Clean note (1,1): 2. A Z2 note gives only S < 4; 2.83 needs notes near 0.707 or a second link.

## 4. Links above 2.83 under Z1
- **One of a kind** (E): by S·S' <= 8 at most *one* of any number of independent links lies above 2.83.
- **Alike but dependent:** in half of all runs link 1 is the strong one (S = 4, other 2), in half link 2. Both links are alike, all acts obey Z1 and L, and **S = 3 in each** (PROVED from E as a mixture; program: tables fit).
- **Smallest repair found:** three links that look alike and are independent apart from a common chance. In each sort of run at most one exceeds 2.83, so the average is at most max(2.83, (4+2(n-1))/n), which is 2.83 for n >= 3 (PROVED, if each sort of run obeys P1-P4). For general dependence: open.

## 5. Laws B and C: confirmed (own program, exact)
B: all 512 states, one-to-one, Z1 with any bystander. C: Z1 and turn exact, S = 2·√2 reached, strength 0.707 with free y; two allowed states with equal separate tables give +1/2 and -1/2 after a copy, so L fails.

## 6. How much does Z1 contain?
It isn't quantum by itself: digits, B and OI's additive law have it. But it is **half of the quantum contact rule** (the p rows) and says that xx and pp can be known together *and undisturbed*. That alone turns "no signals" into 2.83. Fair sentence: *"Z1 for linked cells + two independent alike links + no signals gives the limit; it explains neither why S exceeds 2, nor y, nor Z1."*

**Correction to my first report:** "736 ordinary" counts question-to-question contacts only. ALT's 331,776 ordinary ones fit L too, and LAW has a two-cell law with halves outside my list. 134.2 processor seconds in all. No second participant for sections 1.5, 3 (unequal), 4.
