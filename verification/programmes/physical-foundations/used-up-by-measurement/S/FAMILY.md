# The family for S2, fixed in advance (2027-01-02 10:33 UTC, before the count was programmed)

**Carrier.** Two bits (q,p), one kind only. Halves of pairs, blanks, notes and instruments are all such carriers. q is the visible mark.
**Contacts.** One contact K on any ordered pair of carriers: any of the 2^16 = 65,536 linear maps of (q1,p1,q2,p2) mod 2. 20,160 of them are one-to-one, the other 45,376 lose information. Besides K either nothing (case K) or the exchange H of q and p on one carrier (case HK).
**Use.** Any finite word, on any carriers, in any order, used ones included. At the end every q is read, and all q's may be put together by any rule. Blanks have q = 0. Two versions: their p is unknown (U), or their p is known to be 0 (N). N is the stronger reader.
**Link.** Of any form, as long as B's contacts act on his carriers as the table says, whatever A has done before. A's act may change the law of the contents of the far half in any way.
**Sorting, for each law.**
1. *Two questions:* at least two of q, p, q+p of a half can be brought, each by its own word, to visible marks. Otherwise S <= 2 is trivial.
2. *Open:* both answers of one half can be read in one word (then silence gives S <= 2), or the third sum can be read (the same).
3. *Open by comparison:* 2 doesn't hold, but the third sums of two halves can be read added together (S <= 2 by the theorem of S1).
4. *Survivor:* neither, with up to four carriers in all. A survivor then needs a proof for any number.
5. *Lasting notes:* for each question, a word after which the answer stands in the visible marks of two carriers at once.
**Then:** trace the used digit in all survivors, build a law with S > 2 from one, and attack it with everything in the list of the brief.
**Expectation.** One-to-one laws with notes: no survivor. Lossy ones: a few, where copying one bit destroys the other.

# Second family, added 10:37 UTC, after the first count and before its own count
Purpose: the coordinator's question whether *one-to-one + copying* always makes a product of agreement signs readable, without linearity.
**Contact K:** every one-to-one contact that copies the mark, q1' = q1, q2' = q1+q2, with the two hidden bits changed by *any* rule: for each of the four values of (q1,q2) any of the 24 permutations of (p1,p2). 24^4 = 331,776 laws.
**One-carrier act J:** every one-to-one act whose mark gives a second question independent of the first. After naming that answer p: q' = p, p' = q + c(p), four acts (J = H for c = 0).
**Test:** halves with agreement sign s = x (b0 fair). Do the final marks of two halves, after any word, have a law that depends on (x1,x2)? If yes: open. If the complete search of all reachable readings ends without one: survivor. Cap on the search stated in the output.

# Third family, added 10:38 UTC, before its count
Purpose: can one *more* hidden bit r per carrier give a one-to-one copying contact that keeps s out of reach (by exporting p into r)?
**Carrier** (q,p,r). **K** linear, one-to-one, q1' = q1, q2' = q1+q2, the four hidden bits by any rule: 20,160 x 2^8 = 5,160,960 laws. **J**: q and p exchanged, r kept. **Link:** sets s = q+p of a half to A's setting; q and r fair.
**Test:** a sum of agreement signs of halves (and known marks of blanks) among the sums of final marks, two carriers first, then three for what is left.
