# SHEET-6 (LEAN, task 4), written before the first program on LocalLaw.lean
Claim under test: ONE explicit law on the endless row, same at every place, range 1, finitely many states per place, in which questions arrive as moving messages and answers can become later questions.
Law: a place is off / waiting / done, holds a dial and a letter of A. A fresh message s at a waiting place: digit s is read (all other digits change places with the wind), then e acts on (answer, dial, A), the old dial leaves as a spent message, place done.
 A spent message at a done place: place waits again, its dial leaves as a FRESH question. All else unchanged. Messages move one place right per step.
Expected: (1) one-to-one; uniform; range 1. (2) n+1 records, a train of n+1 fresh questions arriving after any delay T: each answered exactly. (3) at most d^n records named from all the memory ever held, every start. (4) the answer of one record decides which digit of the next is read.
(5) controls, SAME law, one two-digit field, one and the same start: gentle contact in moving wind gives the whole record; exchange in standing wind gives the whole record; exchange in moving wind at most d records.
Refuted if (5) fails (then the limit would again be hollow) or if (2) needs the wind to be known.
