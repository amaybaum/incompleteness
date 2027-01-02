# REUSE task 2: the square of nine questions in a reversible world

## Results first
1. **Published 3 and 4 states count only the working memory of a machine whose answers contain no chance.** Its steps are many-to-one. So they are far too small for our purpose, and not comparable.
2. **With the right chances the working memory needs at least 10 states (3.3 bits), even if fresh chance is free. PROVED. 24 states (4.6 bits) are enough: construction, checked.** Where the least number lies between 10 and 24 is open.
3. **The supply is what grows. Every fresh result uses up one unknown digit. For K fresh results at least 2^K hidden starting states are needed, whatever the law and however clever. PROVED; reached.**
4. **Being reversible costs something as well: blank room.** In my construction log2(3) = 1.6 clean bits a question, to keep what the step would forget. Within a natural class that is the least possible in the long run (PROVED for the class).
5. **A used digit isn't unknown any more: it is a copy of an old result.** It can serve again exactly if nobody's notes AND nothing one can still ask the world tell it. Making notes without limit therefore ends the supply after at most N fresh results from N hidden bits.
6. **New difficulty: undoing.** In a world where records are plain digits that can be copied without the hidden part noticing, observers can undo a question after copying the answer and get something quantum mechanics forbids. Copying must act on the hidden part.
7. OI's Main counts memory, stack and seeds in its construction, but its general LOWER bound sees only memory. It is 0 for a fair coin, where the supply needed is K bits. Nothing is said about what happens when the seeds run out.

## 1. The published numbers
QUOTED from COMMON.md and from memory (1007.3650, 1611.07515); not looked up.
- *What is counted:* states of a machine. Each state has a fixed answer to all nine questions; after an answer the machine may jump. 3 states suffice for questions that go together, 4 for all *certain* predictions in any order.
- *Chance:* there is none in the answers. They look random only if one doesn't know the starting state. Demanded are only the results quantum mechanics makes certain, not the half-and-half of the others.
- *Old state:* lost. **My rebuilt example (search, checked against all orders of questions within each line; 1 = +1, - = -1; questions 0-8 row by row):**

| State | Answers | Jumps |
|---|---|---|
| A | 1 1 1 / 1 - - / 1 - - | 5 to B, 8 to C |
| B | - - 1 / 1 - - / 1 1 1 | 0 to C, 3 to A |
| C | - - 1 / - - 1 / 1 - - | 1 to B, 7 to A |

 For 6 of the 9 questions two states end in the same state with the same answer: **not reversible.** Control: 2 states, 3,000 random tables: none found; 3 states for any order, 3,000: none found. (Searches with a limit, no proof.) The 4-state example I didn't rebuild.
- *Why jumps at all:* no table satisfies all six lines; every state breaks one and must jump before that is noticed.

## 2. The reversible world
**Premises (by hand).** Hidden: working state, supply (digits even and unknown), blank room. Visible: result cells, blank before use. A step is one-to-one. The observer's question is an input. The law reads the present question, not old notes. (If it may read old notes, they can take over the working memory. OI's "ledger" is of that kind; then no note may ever be lost or altered.) No clock problem: a counter would cost log2 K more bits. Observers may choose depending on results: each step has the right chances for every past, so that costs nothing extra.

**Construction.** Working state = one of the 24 complete quantum states: line (6) and its signs (4). Ask q:
- q lies in the line: answer = its sign. Nothing is used.
- otherwise exactly one member a of the line goes together with q. New line = the one through a and q. Sign of a stays, sign of q = fresh digit, third sign follows. Into the used digit's place goes the lost old sign; into blank room goes which of the 3 possible old lines it was.

**Checks (exact).** All 81 question pairs from all 24 starts, and all 729 triples from 3 starts: every chance equals the one from 4x4 matrices, 0 of 4,131 wrong. Control, one digit for all questions: 540 of 729 wrong. One-to-one: 0 collisions; without the old line 16 (both questions tried).

**Lower bound for the working memory (PROVED).** Let the working state have n values, all later chances depending on it and on fresh digits only. Then the table "24 complete states x tests" is a product over n columns, so its rank is at most n. The rank is 10 (calculated; reason: "1" and nine independent questions). So n >= 10. Control: one line alone has rank 4, and 4 states do suffice there.

**Lower bound for the supply (PROVED).** Choose the questions beforehand so that each is fresh (for example XI, ZI, XI, ...). The K results are a function of the hidden start, and all 2^K rows are equally likely. So there are at least 2^K hidden starts. More exactly: chance in the results <= chance in the hidden start. Questions with certain answers cost nothing.

**Lower bound for the blank room (PROVED, for one class).** Class: every total hidden state belongs to one of the 24 complete states. N(line) = number of reachable hidden states with that line. Asking (i,j) leads the column j and the two rows other than i all into column j; the answer is then already fixed by the state, so the room itself must keep all of them apart: N'(col j) >= N(col j) + N(row i') + N(row i''). So the number grows by a factor 3 a step in the long run, besides the 2^K of the supply.

| K | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|
| least number in the class | 8 | 52 | 320 | 1,936 | 11,648 |
| my construction | 14 | 116 | 920 | 6,544 | 42,976 |

Total: about **K x 2.6 bits + 4.6**: K bits of supply, 1.6 K bits of clean room, 4.6 bits working memory. Construction and bound differ by less than 2 bits up to K = 5. Outside the class only K bits are proved.
- The two resources are different, as in #2108: the supply must be *unknown*, the room must be *known* (blank). Neither replaces the other here.

## 3. Can used digits come back?
**Condition (PROVED, almost a definition).** A digit may serve as fresh exactly if it is even, given (a) all notes anybody still has and (b) all answers the world would still give for certain. Checked in all cases; "chance to name the next result", 1/2 is right:

| Digit used for the next fresh result | Chance |
|---|---|
| used digit, its result still noted | 1 |
| used digit, note gone, but the question repeated first | 1 |
| used digit, note gone, question not repeated | 1/2 |
| lost old sign from the waste, old note kept | 1 |
| the same, old note never made | 1/2 |
| control: new digit, everything noted | 1/2 |

- *All notes kept:* after F fresh results N hidden bits have at most N - F unknown bits left. **At most N fresh results, ever.** The same count as #2109: N bits allow at most N wrong forecasts (Lean there).
- *Observers with less memory:* a well-stirred store can go on about exponentially long, with a small error (#2108, #2109). QUOTED; proved there for the limit on records, not for these nine questions. Carrying it over is a GUESS, but the same kind of budget applies: hidden must exceed all memory outside.
- *Erasing* doesn't destroy a note in a reversible world; it moves it into other cells. The digit is usable again only if no other copy exists. The blank result cell isn't got back this way: it now holds an unknown digit. So reuse needs clean cells for new notes, without end.
- *Undoing* (exact reverse, no copy left): digit fresh again, room and result cell blank again. Nothing is used up, but nobody has learned anything.

**Undoing after copying: a real conflict.** Start with XI certain. Ask ZI, copy the answer, undo the question, ask XI. Quantum: the copy has spoilt XI, the old value returns with chance 1/2 (without a copy: 1). This world: the copy leaves no mark, the old value returns with chance 1, and the observer holds the ZI answer too. **So he knows both.** Cure: copying must kick back on the hidden part (as in our pairing contacts), so the hidden part must also carry the state of every record that somebody might undo. Then it isn't 24 states any more, but grows with the number of such records. If undoing records is forbidden by hand, the conflict is gone. For real laboratories: undoing a measurement of a few quantum bits is possible, so it isn't an empty demand (from memory).

## 4. What OI's papers say (Main.md)
- **558, 550, 554 (gluing theorem):** the same three parts: branch register, stack of predecessors, K seeds, even. Capacity counts all: (K+1) log|V| + K log G. My numbers are a small sharp case. 550 names Kochen-Specker rightly: values depend on the context. No error found.
- **500:** likewise ledger, tape, clock; "uniform on ledger = blank, clock = 0": so a blank start is assumed and stated. That this is a resource of order isn't said there.
- **488-492, 78, 588 (C3):** lower bound = information that past and future share. **Right, but blind to supply.** For ZI, XI, ZI, ... it is 0, while K hidden bits are needed. 492 also leaves open whether hidden states can be reused. **To add:** "chance in the results, given the questions, <= log2 of the number of hidden states". One line of proof.
- **Horizon:** all is for a finite K. I found no line on what happens after K, i.e. that the seeds are then known, or how they are renewed. 78 takes about 10^122 hidden modes; as a supply that is a finite stock of about as many fresh digits. Large, but not renewable against observers who keep everything.
- **560:** "undo the controlled step" shows the step is one-to-one. That undoing after copying departs from quantum chances isn't mentioned. The theorem claims only sequences of instruments with written results, so it isn't wrong; it doesn't cover undoing. 676 (Wigner's friend) says all have definite states and defers to different descriptions. **There the conflict of section 3 needs an answer.**

## 5. Limits
Only questions of the square, exact chances, one pair of quantum bits, no distance between them. Open: least working memory between 10 and 24; blank room outside the class; cost if copying kicks back. Expectations E1-E6 held, except that E1's 4-state machine wasn't found by me (search stopped at its time limit). One search (mach.py) ran 40 s without result and was replaced by mach2.py (limited search). Used 70 of 140 s. Programs: mach2.py, world.py.
