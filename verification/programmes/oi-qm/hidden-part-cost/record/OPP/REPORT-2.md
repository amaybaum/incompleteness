# OPP card 2: verification of CRIT/REPORT.md. Most of it holds; two bounds need conditions, two wordings need sharpening, one "reached" is false.
**1. Travel upper bound.** Right when A's questions are all chosen no later than B's.
- *Wrong as a general claim:* "D_A digits one way suffice" fails when A asks after B has already answered. B's answer is then fixed without A's later setting, so A's answer must depend on B's setting: travel goes both ways. Results needn't travel if both draw them from the shared supply. So D_A + D_B holds, with direction and timing per contact.
- *Missing:* arrival time. g(3 log2 n + 4) digits through a link of 1 digit per step take that many steps, and the answer can't wait for them.
- *Several places:* each needs the others' earlier choices. The bound is about the sum of all descriptions, times the number of receivers.
- *Too strong:* "at least c*g": the sign questions on m = log2 g pairs need of order g/log g to g·log g contacts, not order g. So the lower bound in g is c·g/log g.
**2. Memory "history + order(n+g) + supply".**
- *Noted results in between, and conditioning:* fine. Projectors enter the path sum; the next chance is a ratio of two such sums.
- *Errors:* they add up linearly, K·2^-k, fine. Gates with angles: + log(g/error) each, as stated. Exact statistics then aren't possible.
- *Reversible working:* "Bennett" isn't the right reference for order n+g. His method costs memory × log(time) = (n+g)·O(g). Linear memory needs Lange, McKenzie and Tapp (2000, from memory), at exponential time, which is paid anyway. Correct the citation; the claim stands.
- *"No exponential lower bound on memory can exist"* is right as worded, for memory alone and finitely many gate types. It is false for memory and time together: if steps per second are bounded, the trade-off is open. Say "for memory alone".
**3. Time.** The implication is right for sampling as well, and it can be sharpened. If P = PP, exact conditional chances are computable in polynomial time, and the supply digits then give the samples. So a proof of more-than-polynomial time would show P ≠ PP, which is stronger still than P ≠ PSPACE and equally open. A fixed hidden law is a fixed circuit for each size, so the honest form is the circuit form: "PP has no small circuits". That is open too. CRIT's "for fixed sizes" sentence says this in substance.
**4. Budget.** My own run (bud.py, H0 = 2.2e-18/s, eps = 2 l_p): 2.23e122 modes = 2^406.4 = 3.2e122 bits; bulk 3.1e182; c/eps 9.3e42/s; cell-steps per second 2^549 horizon, 2^573 light-second ball, 2^749 bulk. d^2 = 4^n passes the bits at n = 203.5, 2^n at 407. **All of CRIT's numbers agree.**
**The conditional sentence is incomplete.** It is missing:
- *(4) the question is chosen freely and late,* so the hidden part can't have computed since the beginning. Otherwise the age of the world adds +59 to the exponent and the range becomes about 610 to 810.
- *(5) duration:* a run of 1 ms takes 10 off the exponent.
- *(6) deviations need not be visible:* for most tasks believed to need 2^n, a check is itself out of reach. Say "must deviate", not "must be seen to deviate".
- *Bell experiments:* already conflict with a local definite law with free settings. Option (a)'s links are what lifts that, and they also weaken (2).
**5. Supply 1.601.** The bound is right: 1 + h(sin^2(pi/8)) = 1.6009, given settings independent of the supply. **"Reached" is false for uniform digits:** the biased digit e (chance 0.146) can't be made exactly from 0.601 fair digits. The best method (Knuth-Yao) uses on average 2 fair digits for an irrational chance (formula: sum i/2^i = 2; my program's first estimate of this number was wrong and I don't use it). So the best is about 3 per run, or 1.601 only on average over blocks of many runs. Either way it doesn't matter for the budget.
**6. Readings.**
- *Main 554 (clause 5): fair.* The paper itself calls it "a constructive upper bound for this realization and a universal floor, deliberately not a matched" pair.
- *Main 78 (C3): fair but one-sided.* Main presents C3 as a necessary floor and claims no sufficiency, so "C3 asks for much less" corrects nothing the paper asserts.
- The n vs n² comparison mixes scopes. I* is per process; order n² is for models of all pairing contacts and all questions at once.
- The Holevo step ("at most n digits") holds for one read-out. It should say "per fixed process, not counting what interventions add". Not checked further.
Files: SHEET-2.md (hashed first), bud.py, 0.02 s.
