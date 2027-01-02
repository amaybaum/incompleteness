# BUILD card 2. Programs card2.py, card2c.py; SHEET-2.md hashed first; 10.4 s (35 of 150 in all)
## 1. My guess is right, and one deciding side is enough (PROVED on paper)
**Premises:** (i) *one* side (A) has turn, pairing and steered pairing on its half and blank helpers, with the table rule; (ii) for each result of B, A's half is a half to which this rule applies (chance of a result with table row r = weight times (1 + u.m); m = means of x and p, u = direction of r); (iii) no chance is negative. **Nothing is assumed about B or the source:** B is a black box with two questions of two answers.
**Bound.** Let d+ and d- be the directions (x+p)/sqrt 2 and (x-p)/sqrt 2. Then S = sqrt 2 E(d+,b0) + sqrt 2 E(d-,b1). Each E is the mean of a sign, so S <= 2 sqrt 2. (With uneven halves use the opposite direction too, by flipping the half; the one-sided means then cancel.)
**Reaching d+ and d-.** No density theorem is needed. With two blank helpers, 6 contacts, given one result on them, act on the half as the matrix (0 1 / 1 -2); 7 contacts give (3 -1 / -1 1) (found by program, exact whole numbers). Both are symmetric, with eigenvectors exactly along d+ and d-. Repeating the block with fresh helpers moves any start there, error times 0.17 (in the table row) per block. So every S > 2 sqrt 2 gives a negative chance after finitely many contacts. []
**How many contacts** (tables xx = xp = px = -pp, even halves; all plans to 8 contacts with two helpers):
| S excluded above | contacts |
|---|---|
| 2.857 (so 2.9) | **4, one side only** |
| 2.82845 (so 2.84) | **8 per side if both steer**; one side alone: not within 8, by blocks at most 14 (2.8293) |
| 2.828428 | one side, 5 blocks: 30 to 35 |
These are upper bounds on what is needed with more helpers. For d+ and d- themselves a *steered turn* would do at once: helper turned, steers a turn of the half, turned back: the question "does the turn change this?". But its chances contain sqrt 2, impossible in a counted world. The finite world only comes as near as you like.
**Correction to REPORT.md:** "4 contacts per side" is too much; one side is enough.
## 2. What of the quantum rule is needed
Your sentence is right with one addition: *"One observer who can decide by contacts, with turns, limits the pair to 2.83, whatever the source and whatever the other side, **if his half obeys the local table rule also when the other side's result is given**."* The addition is premise (ii). It fails if the source gives something the table can't describe (e.g. my S = 4 list: fine for x, p, y, but no half in the sense of the table).
- **Where the root 2 sits:** in the turn, yes, but not as a free number. The turn T swaps x and p and undone by itself is nothing. In the table rule T = a(x + p), and T T = 1 gives a^2 (2 + xp + px) = 1. With the twisted sign xp = -px: a = 1/sqrt 2. So root 2 = twisted sign + "two turns cancel" + "the table is linear". Without the twisted sign (plain digits) the turn is a mere exchange, d+ isn't a question, and the limit is 2 anyway.
- **It is an input of the same kind as the square rule:** (i) is the local quantum rule, real part. So this doesn't explain 2.83; it moves it from the pair to the single half. That a legal half gives legal pairs is known (Barnum et al., as you quote; our case needs only the three lines above).
| | one pair, deciding side | two equal pairs, parities |
|---|---|---|
| written in | full local table rule with steered contacts, on ONE side | twisted sign, joint questions on BOTH sides, products of means; no table, no squares |
| pairs | one, any source | two, independent, equal (or one of them quantum) |
| root 2 from | the direction between x and p | 8 = 4 + 4 shared by two pairs |
| contacts | grows as S nears 2.83 | always 2 per side |
Common to both: twisted sign, no negative chance. The two-pair route needs less rule but more about the source.
## 3. CRIT section 1 and my world: no contradiction
Runs (ALL 1,856 lots): B asks and notes, A does nothing / asks x / asks p / asks p, notes and undoes; B asks again on a second note; also with B undoing his first question in between. Both B questions: **the notes always agree, 928 times 00 and 928 times 11, whatever A does.** Signal 0.
- **Failing premise:** (b) and (d), "the kick is by a hidden digit of the note, zero with chance 1/2". My notes have no hidden p digit. The kick is the new entry in the table, and it is never zero: before the copy A's act changes B's p answer in 1,344 of 1,856 lots, after it in **0**. That is CRIT's result 3 (react to the fact of the copy, one entry per copy), so this world is an example for it.
- **CONTROL:** same world, but the note outside the table and an even hidden digit s that kicks p or not: the two notes differ in 21/29 of the lots if A asks p, 0 if she does nothing. CRIT's bound 3/58 is far exceeded, and the kick by s doesn't help at all.
- Limit: undoing the note itself removes the entry, and then A's act matters again; but then nobody holds the first answer.
