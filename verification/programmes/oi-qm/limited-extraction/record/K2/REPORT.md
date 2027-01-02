# K2: critic of O1 (REPORT, JOINT), S1 CROSS and the finished Lean files
## Answers first
- One theorem is false as stated: CROSS Theorem L(4). The central limits (O1 Theorem 2, JOINT Theorem J with catches) survived the proof check and my own complete small searches.
- The joint law truly answers, decides and stays limited. "Renews for ever" means only: an endless ordered stream of clean cells arrives. It isn't a property of the law, and the bill per run leaves out part of it.
- What JOINT calls "the protected digit steers" is a digit that has stopped being protected. What stays protected is its partner, and only if it never returns.
- Everything here is a limit on COPYABLE cells. It is not a limit on what insiders hold: before a reading they hold all of U in the pairs.

## Findings, worst first
**F1. BLOCKS CROSS Theorem L(4)** ("K runs, each loses g digits, so outside has at least K g/b cells"). FALSE. The proof adds single losses H(U_k|A) as if they were the joint loss.
 Counterexample (one-to-one; `rest.py`): A holds x_1..x_K; do x_i += x_1 for i>1; swap x_1 with one clean cell. Then every record alone is lost completely (H(x_k|A)=1 each), but outside holds ONE cell. K=2,3,6: joint loss 1, demanded 2,3,6.
 Control without mixing: losses 1,0,0. The same example shows that one caught cell restores ALL K records, so counting single losses as K separate protections is wrong too.
 *Repair:* suppose H(U_k | A, U_1..U_{k-1}) >= g for each k (or joint loss >= Kg). Then the proof holds. "A finite world allows finitely many such runs" survives the repair. L(1), (2), (3) hold.

**F2. NEEDS REPAIR: imperfect wind is as bad as caught waste, and JOINT D says this only of waste.** There prepared wind costs "up to one extra digit per prepared digit" and the conclusion is "for ever, it needs c=0".
 PROVED: k known on a spare, k* its partner. Read a=k*+x, b=k*+x-p leaves, and let the ARRIVING digit h be known. Now a and the slot b are both known: the spare is a fully clean pair. The carrier pair (x, p+const*k) is untouched, because it pairs to zero with
 a and with the new slot. A clean spare gives x, the carrier then gives p. If h was unknown, nothing is spoiled: a is the new known k. So a chance c' per contact that the arriving digit is known (and recognized) falls after about 1/c' tries, with no waste caught at all.
 ALL CASES (`joint.c`, q=2, n=1, one half-known spare, 3375 lists of 3 contacts, ONE known wind digit at contact 1): fewest values of U left = 1. Without a spare: 2 (216 lists).
 *Repair:* the condition is (c+c') x contacts << n; for ever, c=c'=0. "d" in H(U|N) >= n-E[m]-d is a TOTAL over all contacts ever made: a fixed defect per wind digit makes the bound empty in the long run. Any spare will do; a second carrier already read once is one.
 (n=2, no spare, c=1/2: the table's 9/16 holds for 2 contacts only; a plan with 3 contacts reaches 21/32.)

**F3. NEEDS REPAIR: "limit PROVED for all insiders in the matter row together, before and after" (JOINT B).** Theorem J bounds N, the FACT cells only. The matter row also contains the pairs: before a contact insiders there hold U entirely (H(U|row 0)=0).
 *Repair:* "for everything that was ever in a copyable cell of row 0". The word "transcript" must be tied to that kind of cell, which was put in by hand.

**F4. NEEDS REPAIR: P1's reading "protection is exactly the irretrievability of the rest".** The identity H(U|I)=I(U;E|I) HOLDS, but it is bookkeeping for any one-to-one world. The reading needs "free computing on I", and the author's own class doesn't offer this on pairs.
 Counterexample inside that class: an untouched carrier. Nothing is outside, H(U|I)=0, yet each transcript has at most n of 2n digits (J). So there protection by kick and by loss are different, and P1 measures only the second.
 Also "sits completely in the rest" / "E holds all of it" is too strong: with x and k inside and p+k outside, E alone knows nothing (I(U;E)=0; `extra.py`). *Repair:* "the rest TOGETHER WITH what insiders hold fixes it".

**F5. NEEDS REPAIR: supply bills.** JOINT per run: 2 clean facts + 1 unknown wind + door. Missing: one fresh carrier, independent, wholly unknown, prepared once, no copy (the limit counts per such carrier); one clean token T=1 (T moves right on an endless line and never
 returns, so "reusable" is wrong there; O1 has the same with 3(h+2) tokens); unknown wind for EVERY contact of every insider. O1's table lists needed ignorance only for the 2 fresh cells; Theorem 2 needs the fine p of memory, program, tokens and idle cells unknown as well.
 One known cell of any name is enough: complete search over all 4-contact words, two cells: sum 3 instead of 2.

**F6. NEEDS REPAIR: "it can't renew because its unknown wind brings no clean cell" (JOINT A) against "ready again for ever" (B).** The difference lies in the START, not in the law. In B row 0 also gets one uniform digit per contact and never becomes cleaner; M simply changes places with a clean cell from the endless
 stream. S1's mixed law with such a stream would do the same. Say: "both need clean cells brought from outside; B puts the stream in".

**F7. NEEDS REPAIR: "one law" and its attackers.** The built rule has no universal fact computing and no gate between two pairs. The attackers in the limit and the retry attack belong to a wider MENU, not to insiders run by the built rule. So: (a) the limit is stronger than needed for the built rule (good);
 (b) the retry attack does not exist in the built rule; by JOINT's own last remark in D it has the mild loss I(U;N) <= n(1+c); (c) nobody has written ONE rule in which machine, universal insiders and gates all occur. S-SETTING asks for insiders run by the same law. State which sentence is about which.

**F8. NEEDS REPAIR (small): "closes the open point of my first report".** That point asked for a FINITE law with the transcript bound. JOINT closes it only under a start condition (nobody above, nobody below, endless fresh wind). In O1 all separate regions of the world count, returning waste included. In JOINT the wind
 is left out: with it U is fixed (my control: 1 value left). These are two different limits, and the joint one is weaker in this respect.

**F9. WORDING.**
- "Protected digit becomes a fact and decides": after the contact it is public. Better: "one digit of the pair, not fixed beforehand which, becomes public; its partner is lost to the row".
- Weak for a single carrier: a transcript "all x" serves the question x with certainty and p with 1/2, so a random question x/p is answered with chance 3/4. Only ALL questions TOGETHER on many carriers are strongly protected (2^-n). O1 says "at most half"; JOINT should too.
- "Something about each carrier stays out of reach": 2 of a carrier's 4 bits (coarse) are unprotected, so a copied transcript can hold 3 of 4. Said in O1 point 3, not in point 2.
- "Observer": a one-cell memory with a programme and clock laid out by hand. "For ever", "any number of runs": on an endless line with an ordered endless supply.
- CROSS C: "if each public copy stays regainable with independent chance c, the partner has chance c^m; publicity itself makes the rest irretrievable". Holders who cooperate have c=1. True only with independent, uncooperative holders.
- JOINT E: "no machine works" in a uniformly random start, and "neither condition gives the other", are stated without proof: GUESS.
- "By S1's Theorem B protection then ends" needs a sealed FINITE region; the joint world is endless in row 0 and in the wind. Conditions are listed, but the sentence before them reads as general.

## Verdict per theorem
| item | verdict |
|---|---|
| O1 Lemma 1 | **holds**. "Steered by the course of events" is harmless: coarse digits are fixed by the coarse start, so all matrices are fixed once that is given |
| O1 Theorem 2, equality | **holds**. The rank reading is right. Used but not said: given the coarse start the fine digits must still be uniform (coarse independent of fine). Insiders ignorant of coarse bits only know less; what K consists of may depend on coarse |
| O1 Theorem 3 | **holds**; d is over all cells and all time (see F2, F5) |
| O1 machine, induction | **holds** (argument checked; next R at the earliest one step after Z, else record and renewal meet in one step; not said) |
| O1 supply bill | holds after repair F5 |
| O1 4a | **holds** (helper's p changes; also in Lean). 4b, 4c: read, no error seen; not checked by program |
| JOINT machine | **holds**; own program: 3 runs, all 2^10 starts, 0 errors |
| Theorem J, subset, n-E[m]-d | **holds** for fact cells (F3). Steps 1-4 checked by hand, incl. the relative-entropy step |
| Free retries | **holds**, extend by F2 |
| P1 / P2 | identity holds, reading fails (F4) / P2 holds with its listed conditions |
| CROSS W, P(1)-(4), "m copies need (m-1)g" | **hold** (by hand). W: "told apart by someone" assumes any meeting can be arranged; stated |
| CROSS L | (1)-(3) hold, **(4) fails** (F1) |

## Lean (files Balance, FineCoarse, Chain read; Asks, Capture statements read; Matter not checked)
- Hashes match; I recompiled Balance and Chain: only the three standard axioms, no `sorry`. The statements say what the report says; I found no hidden hypothesis. The examples are real: bound reached, and the known-supply control breaks it.
- What readers could miss: (a) NOTHING of JOINT.md or CROSS.md is in these files, and the section "NOT proved" doesn't name them (Theorem J, P1, retries, L, W, P). Add that.
 (b) `limit_bits` has a fixed list of contacts and moves; choices that depend on coarse digits must be written into the polynomials f. A turn or a move steered by coarse digits is not a `Step`. law.py is covered, "any adaptive choice" only in this form.
 (c) Shannon bits are proved only for K = "fine x of all other cells"; for general K only dimensions (said there). (d) `copied_transcript_bits` needs N readable EXACTLY from both regions at one common time; for approximate copies use `limit_bits` with `info_processing`.

## Own checks (sheets hashed first; 62 of 170 s)
- `thm2.c`, plain counting, no linear algebra: 3 cells mod 4, 18 gates, ALL 5832 words of length 3 x ALL 64 coarse starts x ALL splits: max I_A+I_B = 2.0000, never both > 1, no coarse digit depends on a fine one. Supplies' known fine x set to 0. CONTROL p known: up to 4, both > 1 in 30624 cases.
- `joint.c`, real exchange of digits (not p+h), fewest values of U left over ALL histories, with m caught or returned digits: q=2, n=1+spare, 14400 lists of 2 contacts (all leaving partners): m=0: 2, m>=1: 1. q=2, n=2, 3375 lists of 3: 4, 2, 1 for m=0,1,2.
 q=3, n=1+spare, 6400 lists of 2: 3, 1. Exactly q^(n-m), never less. CONTROL fully known spare: 1 at m=0. (Clean wind with only 2 contacts didn't break it; 3 contacts are needed, see F2. One run with 3 contacts and all partners was cut off at its time limit: no result.)
- `rest.py`: machine; exactly 2^3 values of U left given all facts of 3 runs, CONTROL wind seen: 1. Example for L(4); the 21/32 plan. `extra.py`: F4, F5.

## Put in by hand but not (clearly) declared
Which cells count as "transcript" (F3); a fresh, singly prepared carrier each run; the endless token stream; perfect uniformity of ALL wind digits ever used; coarse start independent of fine digits; runs not overlapping (O1); insiders of the menu, not of the built rule (F7).
Limits of these constructions, not of nature: at most n of 2n, c=c'=0, two leaving classes of cells. No sentence in O1/JOINT/CROSS claims otherwise outright, but JOINT C ("protection for ever needs something that leaves for good") is proved only for finite sealed regions with traceless copying and a dial that can be reset.
