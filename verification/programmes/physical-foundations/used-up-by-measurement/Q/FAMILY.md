# Family fixed in advance, and predictions
Written 2027-01-02 10:30 UTC, before any search program of this line was written.

## Family F: ledger laws with an open turning rule
- *Place:* n carriers in one place. *Words:* a question is one letter per carrier, 0 (not asked), X, Z or Y.
- *State:* a ledger of at most n independent, mutually compatible words, each with an answer digit. Two words exclude each other if they have different letters, both asked, on an odd number of carriers.
- *Contact with question p and one unknown fair digit h:* if p follows from ledger words, the answer is the sum of their digits plus the turn (below). Otherwise the answer is h. All entries that exclude p are merged or struck out, and p is entered.
- *Turn:* combining word a with word b costs f(a_j, b_j) quarter turns on each carrier j, added round a dial of four. f is zero if one letter is 0. The total must be an even number of quarter turns; half of it, mod 2, is the sign.
- *Open:* the nine numbers f(a,b), a and b in X, Z, Y, each 0 to 3. That is 4^9 = 262 144 rules. Second family F2: two carriers with *different* rules f1, f2.
- *Consistency asked:* the sign exists for every compatible pair; the order of the two words does not matter; three words combine to the same answer in either grouping; a word with itself gives nothing. For n = 1, 2, 3.
- *Half-step asked:* X to Z, Z to X, Y kept, on one carrier, turned by sX and sZ with sX + sZ = 1, leaving the combination rule in force.
- *Decision:* F has a member with both conditions iff a consistent rule admits the half-step.

## Predictions for F
P1. Every consistent rule has f even on all pairs of different letters, or odd on all. No mixed ones.
P2. Even rules are the sign-free rule up to names and have no half-step. Odd rules are the quantum rule up to names, and all have it.
P3. F2: both even or both odd. Matter of one kind forces all matter to be of that kind.

## Withheld configurations (not used in designing F; predicted now from the turning picture)
P4. *Even numbers of carriers.* For 2m carriers the answers to XX…X, ZZ…Z and YY…Y add up to m mod 2 in an odd world (each carrier gives one quarter turn of the same sense, 2m in all), and to 0 in an even one. So 2 carriers: 1, 4 carriers: 0, 6 carriers: 1.
P5. *Mixed pair, as a law of contacts:* join a three-digit carrier of world E to a two-digit carrier of world T. Then XX, ZZ, YY has no constant and 8 preparations are told apart, not 4.
P6. *Four carriers, long random programs* of questions, half-steps about single and joint words, in the odd ledger law against an exact state-vector calculation: same certain answers, same open ones, every time.
P7. *Two-use test of #2171:* an odd ledger law with its six letters, used with parted final questions, wins at most 75 %, not 79 %. The letters X, Y, Z are too coarse.
P8. *Comparison values 1, 1, 1, 1/2:* impossible in every world with the conditions R, C, O, N, with or without half-step: three certain comparisons should force the fourth to be certain.
