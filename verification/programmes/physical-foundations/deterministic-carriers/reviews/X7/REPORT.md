# X7: attack on the coexistence result of CO (sections 1–5 and 7)

*Review by one AI participant; no second reader. Nothing adopted.* Tags: [Lean] [proof] [finite] [numerical] [reading] [memory]; U universal, C construction, O open. `law.py` is my own simulator, written from the words of the report, with the free parts of the tables drawn at random. `co.py` runs CO's own tables through the same tests. Section 6 of CO was not examined.

**Fixed before computing.** *Proposition attacked:* every pattern the law allows to an observer without the list of h shows exact Pauli tests. *Smallest counterexample sought:* few pointers, straight-line motion, ready start. *Stop:* one certain disagreement inside the law, or none up to two rooms and three pointers. **Outcome:** exact for one room; refuted for two rooms with two pointers.
## 1. Answer
1. **The core is right.** One room, one contact per ready pointer, fair independent digits: whole records have exactly the chances of projective Pauli tests. The law is a reversible three-cell law on all 369 935 values.
2. **The sector does not close.** The law itself allows a second room. Then Q's table fails with certainty, even when Q reads every pointer before it is used again. So "one representation for everything Q can do" holds only because the start is declared to hold one room.
3. **Q and C are two bookkeepers, not two embedded observers.** Records influence nothing in this law, ever [finite, all cell values; Lean]. No pattern can compare, choose or remember by means of them. Under the announced start no pattern carries C's list.
4. **My level:** 3 is firm. 4 only under the clause "one room". 5 only as two descriptions of the same runs. 6 is not reached.
## 2. Verdict per claim
| Claim of CO | Verdict |
|---|---|
| Q1, Q2 (exact table, one room, ready pointers) | **Confirmed**: n = 1 all sequences up to 4; n = 2 all pairs, samples up to 5; n = 3 samples; 12 lattice patterns; both sets of tables. The proof of Q2 is sound: only m flows to M, only H flows to h, so each kick stays fresh |
| Cellular law, reversible, one-to-one | **Confirmed** on all values, reached or not; the inverse also reaches three cells |
| "Robust against Q's own equipment, reading before reuse" | **False for the exact table** (section 3). True for the bound on digits |
| Knowledge bound n, or n + k | **Correct**, U for contacts, copies, gates, returns, second rooms. Also counted directly for 300 programs with slots. It bounds the *digits*, not the *context* |
| Undo, friend, "look, copy, send back", returned pointers | Algebra correct, but **not in the law**: nothing turns round on the line |
| Same preparation, contacts and runs for Q and C | Correct for the contacts. The start must be enlarged by copies of h |
| D = (1−d)/2, J = (1+d)/2 | Correct; D + J = 1 only says P(h=1) + P(h=0) = 1 |
| V = 4D | **Property of one table**, for the preparation with the largest A |
| "Any imperfect ignorance is driven to fairness" | **False as stated** (section 6) |
| Levels 4, 5, 6 | Too high (section 7) |
## 3. Q: the simplest failures inside the law
All start with ready pointers, m = 0, e = 0, fair independent digits, straight motion. Only the number of rooms differs.
- **Two pointers, two rooms (n = 1), unread between them** [finite, C]. Both rooms X-certain; the pointers test Z, then Y. Quantum theory fixes the parity of the two records. The world always shows the opposite one.
- **XX, ZZ, YY by three pointers** [finite]: product always +1, quantum theory −1. *Twin theorem* [Lean, U]: if the room's reaction depends on test and hidden digit only, two rooms with equal contents give the records 0, 0, 0 for every table. Quantum theory never does. Calling Y in one room −Y repairs one pair of rooms. It cannot repair all three pairs among three equal rooms [proof: with K = XZY of a room, K₁K₂ = K₂K₃ = K₁K₃ = 1 makes K a number ±1, so X and Z would commute].
- **Pointers read between the rooms (n = 2, CO's own tables)** [Lean `slot_tells_context`; finite on the lattice]. On room B, prepared in {XI, IX, XX}, test IY, ZY, IY. If room A had the context {XI, IX, XX}, the third answer repeats the first, always. If A had {IX, YI, YX}, it contradicts it, always.
  *Two consequences.* A repeated answer turns after a compatible test. And Q learns A's old context in one shot, with A's digits quite unknown. For quantum theory both cases are the same state of A (all four levels equally likely). So no quantum description with A as a four-level system fits, whatever B and the pointers are.
- **Reason:** a used pointer carries the old context in its slot e. Reading does not empty the slot. *No finite slot helps* [Lean `slot_must_be_ready`, U]: in a reversible law with finitely many values, a contact that is right for every slot value would need every context to be a new context. But only 3 of 15 are. So each contact uses up a blank slot, as it uses up a blank record.

| Pattern | Kept out by the law? |
|---|---|
| pointer meets pointer; superposed control; gates or tests chosen by a record | yes, no such contact exists. The last point also means: no adaptive experiment |
| X Z X Z with one pointer; return after reading | yes on the straight line (no mirror) |
| pointer passes two rooms, unread or read | **no**, only by declaring "one room" |
| slot not blank | **no**, only by the start |
| reading a rest digit again, copying a copy | yes; M can never be read again |
| known digits | **no**, only by the start |
| correlated digits | **no**; they even arise (section 6) |

**Is Q natural?** As an ignorance class yes: "no digit of the list" is one clause, and the bound follows for all equipment. *General form* [proof]: with known start functions 𝒦, at most n + ½ rank(pairing on 𝒦) digits. As a quantum observer no: exactness needs a list of allowed arrangements.
## 4. C, and Q together with C
- **How does C know h?** Only by the start. By CO's own bound, equipment of Q's kind cannot make C's list. The announced start makes all partner digits independent of everything else, so it contains no C. One must add digits equal to h. Q's own chances do not change. So "same runs" is legitimate, "same start" needs this addition.
- **Does C's reading differ from Q's?** The contacts are the same. C's extra step is arithmetic with the list, and it is done outside the world.
- **No contradiction.** Q's chances are averages of C's. Q is incomplete, not wrong, as long as C is silent.
- **If C speaks before a test, Q's theory fails.** C names X and Z of one carrier with certainty. Quantum theory allows at most 0.854 on average. With a pointer whose digit is known to be 0, C reads X and leaves a certain Z certain; quantum theory demands error ½ [finite]. So Q's theory is true of Q's equipment, not of the world. If the list comes only after all tests, Q keeps correct old statistics, but the full record (answers and list) is ordinary.
- **Friend type:** no contradiction can arise, since all records are functions of one start.
## 5. Is it ordinary ignorance? (the owner's question 6)
**In this world, yes.** Q's ignorance is lack of 2n fair digits. What is not ordinary is the room.
- The square gives 6 in *every single run, for C too* [finite]. So ignorance does not produce it. The stored context does. Ignorance only hides that a test changes the answer to a compatible test.
- Each room value belongs to exactly one state of Q [finite, 60 × 4]. So Q's state is written in the room. It is not a mere state of knowledge, unlike Spekkens' toy theory.
- *Benchmark defeated, exactly:* every test has one answer that no compatible test changes, and "compatible" is judged from Q's statistics. *Ordinary model for all of Q's data:* 240 values, one fair digit per test. It violates only the second half: compatible tests do change contents. The change is always hidden for Q. This is the known compatibility loophole for tests in sequence [memory: Gühne and others 2010].
- *Literature:* Spekkens: same ignorance, no context, no square. Hindlycke–Larsson [notes in `lit`]: exact Pauli theory with stored bits and one fair coin per test; here the coin is the pointer's digit. Lillystone–Emerson [memory]: a similar contextual model in which states share contents; here they do not. *New, as far as I know:* the coin and the context waste carried by movers of a reversible cellular law, and two readings of the same run. The operational content is not new.
## 6. The transition
- **Recomputed** with own code: A lies between 0 and 2d with CO's tables, so V lies between 2(1−d) and 2. At d = 1 V = 0 for fully known contents, but V = 2 for some preparations. With other tables of the same kind Q stays exact and A reaches 4.5 at d = ½, 10 at d = 1. So neither V = 4D nor "V > 0 for every d < 1" belongs to the mechanism.
- **Fairness is not driven** [finite, lattice; proof]. Pointers that pass the same k rest digits receive the same sum. Each has bias d^(k+1), but their sum has bias d² for every k. *Example, d = 0.9:* Z certain, two X tests, then Z. Z survives with chance (1+d²)/2 = 0.905, for k = 1 to 5 alike; quantum theory says ½. Only digits *between* the pointers help: bias d^(2+g) for g of them.
- **Both directions:** C to Q by fresh unknown digits, confirmed. Q to C only by import. Delayed recovery is correct.
- **Reading:** d is a parameter of the start, not a resource that some process changes. The "classical" end is reached by knowing *more* micro-digits. That is opposite to the usual loss of quantum behaviour, so it does not explain why large things look classical.
## 7. Rating
| Level | Rating |
|---|---|
| 1 | yes [proof of the bound] |
| 2 | yes, in the sense "contextual with hidden disturbance"; no Bell violation |
| 3 | **yes, exact** [Lean n = 2, finite, proof] |
| 4 | **conditional**: one room, blank slots, mutually independent digits. Not over all arrangements the law contains. With several rooms no such law can succeed, by Bell's theorem (CO section 4) |
| 5 | **half**: two consistent descriptions of the same runs. Not two embedded observers |
| 6 | **no**: a formula in a start parameter, partly dependent on the table |
## 8. Wording ready to paste
> *In a reversible local law with finitely many values, a group of up to three two-level carriers in one cell, tested by fresh pointers with blank record, blank slot and independent fair partner digits, yields exactly the records of projective Pauli tests, for any number of tests. The same runs, read together with the list of partner digits, are those of an ordinary digit with a stored context. Whoever lacks the list can learn at most n of the 2n digits, whatever equipment of this law is used.*
>
> *The exact table is limited to one group. Two groups met by the same pointers violate it with certainty, also when the pointers are read in between. Records have no effect in this law. "Observer" therefore means a set of digits together with what they imply, not a pattern that uses its records. The person with the list exists only if the start contains copies of it. The nonclassical sum comes from the stored context; ignorance hides the disturbance.*
>
> *Replace "V = 4D" by: for the tables used and the most favourable preparation for C. Replace "imperfect ignorance is driven to fairness" by: only as far as unknown digits lie between successive pointers.*

**Supplied by the analyst, beyond CO's list:** at most one room in the path of a pointer; a blank slot for every contact; mutual (not only single) independence of all pointer digits; copies of h for C; the reading of records and all inference from them; the order and choice of tests, fixed by the start; the choice among tables, on which A and V depend.
## 9. Strongest objection to this review, and recommendation
*Objection:* CO says "one room" openly, so section 3 is no error in Q1 or Q2. I agree. It refutes the sentence on robustness, and it bars level 4 in the round's own sense (extra carriers, joint questions; "a prohibition written in by hand does not count"). That records are inert may be repaired by a richer law; this is O.
*Depth, if any:* a law in which a record steers a later contact (one controlled pointer). Decide whether the one-room theorem survives. Stop at a proof, or at a program whose records quantum theory excludes.

**Evidence.** `check.py` about 12 s, "all as expected". `X7.lean` (Mathlib; tables copied from CO): no `sorry`, standard axioms; twins, Pauli product, slots, slot reading, inert records.
