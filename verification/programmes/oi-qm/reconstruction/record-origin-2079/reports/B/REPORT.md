# B: why should a sharp recorder stay blank? (first report)

## Results
**B-1. A visible trace forces the blank start (Lean, whole statement).** One contact for one sharp a; principles 1 and 3; b, e (one-to-one on the pair's body), c with a sharp start. If joint one-cell readings tell all pair states apart ("comparing notes finds everything", LT), some sharp recorder start is blank: d holds. No roundness, turning, continuity, principles 4, 5, 6. `Blank.lean`, `blank_of_local`, only the three standard axioms, in the frame of CellsBasic. Weaker sufficient premise (`blank_of_trace`): the contact with an evenly mixed recorder leaves some trace, in joint readings, of what the cell lost. On paper that premise is also necessary: per contact, trace <=> d.
New against round 2: there it was noted only for ROUND cells. Here roundness comes out: LT + 1, 3, a, b, c, e give a ball (with result 39), and with 5 and result 40 complex quantum bits for n >= 3, without d, 4, 6. Those two results are quoted.
*The classical bit* has LT and a, b, c, e, f. It drops out only at "not a segment": there nothing is lost from the cell, so nothing leaves a trace.
*Label proposed:* LT => d: derivation from an additional assumption, not from being inside the world. Tests: 1 yes; 2 yes for "testable with notes on single cells", but nothing about being inside says that such notes find everything; 3 yes (real bits with the controlled reflection have d, not LT); 4 yes if LT is assumed outright, NO if LT is taken from round 2, where d was used; 5 yes (real bits). Given the rest, LT is strictly STRONGER than d: the gain is a plainer statement that also replaces 4 and 6, not a weaker one. The trace premise alone: reformulation.

**B-2. UNEXPECTED: only one obstacle exists (paper; orders up to 16 checked).** 1, 3, one contact with b, c, e; repetition, fresh cells in a, limits. Either repetition yields a contact with c AND d, or some odd number of repetitions gives a contact that every sharp start records (V = reversal of all directions, a "universal recorder"). So d may be replaced by "repetition never gives a universal recorder". Often the former recording start becomes the blank one. The classical bit and real bits with J are exactly in the bad case.
*Label:* reformulation in strength (equivalent to attainable d under these repetitions), but it says what has to be excluded. One-line case: if recording twice does nothing to the recorder and some sharp start doesn't record perfectly, d holds.

**B-3. Classical worlds (B1; paper, exhaustive for 3 bits).** Any set of conditions true together for like bits with all one-to-one laws can't give d. A recorder with k >= 3 sharp states can have c and d. A recorder of any number of bits can't, if laws are built from two-bit laws: they are all of the form Mx + t, so the recorder is shifted, and a shift fixes no state (1344 laws of three bits, 96 contacts, none with both). One true three-bit law gives d (Toffoli gate).

**B-4. Determinant +1 without continuity (paper).** If the recording contact is some contact done twice, det V = +1, for every shape; the classical bit is excluded. For an odd number of parameters d follows. For an even number it fails (real bits). *Label:* weaker assumption together with oddness; oddness stays unexplained.

## Counterexamples
**CE1. Real bits, pair laws SO(4)**; g = |0><0| (x) 1 + |1><1| (x) J, J = quarter turn of the vectors, half turn of the disc. 1, 3, 5, a, b, c, e, f hold, and it is continuously joined to doing nothing. No available contact of two cells has d: det U = det U' makes V a turn of the disc. What the cell loses goes into J (x) J, which no joint one-cell reading sees. *Observer:* measures by contact, the recorder keeps the answer; repeating the question gives the same answer; fresh recorders let it go on.
Caveats: "available" matters. In the Lean frame a contact is any such symmetry, so the controlled reflection counts there and d holds. And an idle third cell brings the controlled reflection back (determinant (-1)^2 = 1 on three cells). So it refutes "d for each available contact of two cells", not "d can't be reached".
**CE2. Any strictly convex symmetric shape, one question, two cells**, e.g. x^4 + y^4 <= 1: 9 + 3 pair numbers, all formulas in PROOFS.md B2(ii). b, c, e and 3 hold, every start records, none is blank. So without d and LT one record says nothing about the shape. *Observer:* as above, but for one question only; other questions are read without a recording contact.

## The four candidates (B3)
- Built up from doing nothing: gives det +1 only; fails for even m (CE1). A real assumption, not sufficient.
- Roles exchanged (the contact also keeps a sharp question of the recorder): gives d at once, for it contains d. Reformulation, slightly stronger.
- Every sharp state can be a recording start: the opposite of d (case B of B-2).
- Unknown recorder: blank for free (remark R2); what matters is the trace in the pair, equivalent to d.

## Failed or open
- Shapes without d when EVERY question has a contact: not settled. My construction needs separate hidden numbers for each question, so infinitely many; the frame wants finitely many. The disc (CE1) is the only full example found. Three numbers with reversal: neither built nor excluded.
- No candidate passes all five tests without help. d doesn't follow from being inside the world here; it follows from LT.

## Attack on B-1
The work is done by LT, put in by hand; one-to-one laws alone aren't enough (CE1). "Not a segment" does the rest. The exact form "with certainty" of c and of the questions is essential to the proof; a version with small errors isn't treated. B-1 needs a sharp recording start.

## From memory, published
LT as an axiom (Hardy, Barrett, Dakic-Brukner, Masanes-Müller) and its failure for real bits (Wootters); controlled J in rebit computing; two-bit gates being affine and Toffoli not. I don't know B-1 or B-2 in print; not searched.

## Most valuable next step
Decide whether a world with a universal recorder for every question can have other than 2 parameters, or a non-round shape. If not, "more than two parameters" (or oddness, principle 6) would give d without LT.

Resources: Lean 31.9 s, other 2.5 s. Files: Blank.lean, PROOFS.md, BFS.md, chk.py, chk2.py.
