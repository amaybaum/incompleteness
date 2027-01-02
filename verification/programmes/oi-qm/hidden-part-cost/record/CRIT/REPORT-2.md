# CRIT, N12 card 2: check of OPP (1-3), LEAN, BUILD
Own program chk.py (expectations hashed first, 0.24 s). LEAN file read, not compiled again. BUILD read, not run again.
**Wrong**
1. **OPP 2, limit from "no signal": the quantum number is 0.207, not 0.10.** The formula e0 + e1 >= (S-2)/4 is right; 0.10 would be the mean of the two errors. The 0.5 for the stronger rule is right.
2. **OPP headline 1 is too strong: "what an observer knows is the ceiling of what he can receive".** It holds only if the SENDER knows nothing. If A knows the mask m, she sets a = message + m, and B (b=1) reads the message off m + a: strength 1, B knows nothing (ALL CASES). Right version: **received <= what sender and receiver know together** (PROVED below). Ban (ii) must therefore hold at both ends.
3. **OPP 3 / headline 4, "the quantum numbers only make it rarer", holds for ONE pair.** The record comes back unhurt, so fresh pairs can be tried in turn. Link chance w, n pairs: certain opening (1-(1-w)^n)/2, best guess 1-(1-w)^n/2. ALL CASES for w=2/5: guess 0.70, 0.82, 0.892 for n = 1, 2, 3. It tends to 1: with enough pairs the difference vanishes.

**Gap in proof 1(c), closed.** OPP fixes the receiver's question beforehand; in practice he picks it after seeing what he knows. Repair: given joint knowledge K=k, the hidden digits have law z|k, and the setting depends only on message and k. For each question the result without knowledge has a fixed law P0 (no signal). So the information about the message is at most D(result | message,k against P0) <= D(z|k against z). The mean over k is I(z;K). [] Check: 3,000 random worlds, question chosen from K: 0 exceptions against joint knowledge (CALCULATED); control, against the receiver's knowledge alone: 165 exceptions.

**Holds**
- 1(a) with its chained numbers; 1(b), if "known with chance e" doesn't depend on z (its guess formula needs equally likely z); 1(c) as repaired.
- All six rows of the signal table, by my own code: 0, 1, 1, 1/2, 0, 1.
- Opening with one use, by hand and by code: kick on R = p_b + x_R·p_y twice = 0, m drops out, y = x_R. Certain 1. Covered or never meeting, now with ONE use as well: certain 0, guess 1/2.

**What holds where**
- *Every world* (definite answers, z independent of the settings): 1(a)-(c). Also the limit, but "no signal" must then mean: for EVERY act of B, the double reading included. Of the bans: (iii), and (i) in the form "the second question must not give the answer it would have given if asked first".
- *Only OPP's link:* the signal table, ban (ii) as stated, (iv), and the whole opening of a record. The opening needs two things: a setting may be an unregistered digit, and the kick can be undone. The four bans are shown necessary there; that they are enough isn't shown.

**LEAN: statements fit the report, no false claim. Unclear:**
- Unstated premise in 1: results are definite functions of hidden value and both settings; noise must sit in the hidden value.
- "Both sides know the hidden value" is more than the theorem needs: the reader alone is enough (`sends_a_bit_right`: the sender just sets m).
- `no_signal_with_decisions` is about the LIST of results. If B's rule also reads A's old results, B's settings show A's rule: an ordinary message, but the sentence "says nothing" covers the list only. S = 4 itself isn't a statement in part 3, only "differ exactly if both settings are 1".
- `supply` uses no reversibility: it holds for every deterministic world.

**BUILD against OPP: no contradiction in numbers** (0.414 = 12/29; signal 70/99 with u known; "no signal" doesn't pick out 2.83). Its no-signal proof is right. Three differences to state:
- **BUILD's world has no kicks.** u, n, settings and results are copied freely; secrecy of u, n, m is a ban by hand, not a consequence of the pairing law. So it does NOT show that link and limit live in one law.
- In it every hidden state is linked (share 1, not 0.414); 0.414 belongs to its separate "cheaper rule". OPP's opening can't be carried over: copies of the setting stay behind in s and m, like a cover.
- "It rests on: u uniform, u and m never readable" should add: one question per side, settings made from facts. BUILD (own results, any times) and LEAN (both sides' results, fixed order, S=4) cover different cases; neither covers both.
