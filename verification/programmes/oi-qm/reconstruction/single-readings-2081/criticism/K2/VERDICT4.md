# K2, verdict 4: A's Theorem 4 ("every recorder can fail" gives LT)
OWN4.md first: a complete proof of my own, same skeleton as A's (found before opening it). Then A line by line. chk4.py: own exact check of the representation facts. No Lean.

**4.1: CONFIRMED WITH CHANGE.** The mathematics is right. Three readings must be in the statement.
> **Corrected wording.** Principles 1 (a cell with more than one state is enough), 3, 5; for every sharp question a contact with b, c, e, f. No contact records perfectly from every sharp start; "contact" includes everything composed of contacts, their inverses, fresh cells thrown away or returned unlinked, and limits (so none comes arbitrarily close either). Every contact of two cells in the world can be undone, also when linked. Every observation is made by laws, fresh cells and readings of single cells, and states never told apart in this way count as the same. Then single-cell readings, taken jointly, fix every state of every group.

## Line by line
| Step | Finding |
|---|---|
| Th. 1, step 1 | Right. The closed set of powers of V is a group; r gives a character that is -1 on V, 1 on the connected part; so J exists with JJ = 1 and both signs |
| Th. 1, step 3 | Right. J tJt^-1 = -1 exactly on the plane (e,f). m/2 planes give -1: m is odd. m = 2 included |
| Th. 2, (i) to (iii) | Right, same as THEOREM.md step 6. Needs f and principle 3 for cell + rest |
| Step 1 | Right. Mean point of the body: no part in T0 (turns), none in H (s), so c*c. V1, V2, V12 differ under turns of BOTH cells, also for m = 3 (types (3,1), (1,3), (3,3)); under turns of one cell alone they don't. Exact: only 3 commuting maps for m = 3 and 5, so different and of real type. So every v in V_i occurs with the same eta, and the 180 degree turn reverses one part alone: chance -1/2 |
| Step 2 | Right. Both conjugates recomputed; J and S_a aren't +-1. One role of the contact is enough |
| Step 3 | Right. The case hT0 in H is excluded because h^-1 s h would reverse all three parts. Covers undoable laws not connected to doing nothing |
| Step 4 | Right. Uses 5 for every result on the others |
| Six-line proof | Right: (k-1)(k-1) = 0 and bounded gives k = 1 |

## Counting rule
- It doesn't hide the conclusion: T and real quantum bits have no silent differences and fail LT.
- A's text says "no reading of SINGLE CELLS tells apart"; the assignment says "no reading". The difference matters: with an extra joint reading of a hidden number LT fails and nothing in the proof forbids it. Hence the sentence on observations above. World R lives from such a reading.
- It is needed: without it a silent number may remain.

## Undoing for all contacts
Needed in the proof (group G). A's idle number with two one-way contacts is a pair example only; whether a full world exists is open. Say "used", not "needed".

## What has everything but "every recorder can fail"
World T with odd D and all turns; T2, T4; real quantum bits (controlled quarter turn J); classical bits (if "more than one state" replaces "not a segment"). With only the controlled reflections as named contacts real bits hide the failure: two of them compose to J. So "composite ones included" is essential.

## Six tests
1 passes. 2 half: an observer could refute it by finding such a recorder; it can't be confirmed, and being an observer doesn't give it (T and real bits have good observers). 4 passes: no LT, d, 4, 6, roundness assumed. 5, 6 pass: it excludes BOTH rivals, the first single condition here that does.
3: given all the rest it is equivalent to "LT and more than one state". This holds for every condition that is true in quantum bits and sufficient, so taken strictly test 3 can't be passed by any success. Compared with 1, 3, 5 and the contacts alone, LT implies it, the converse needs the other two entries.
**Label: weaker assumption (sufficiency), the best candidate of the round; not a physical derivation.** Missing: a reason why no recorder may work from every start. In quantum bits the content is that a cell can't be mirrored (reversal of three numbers).

## Most serious objection
"No contact, composite and limits included" is a statement about all laws of the world, as strong as a law of nature. It carries the orientation of the quantum bit. And the step from LT to quantum bits still uses the quoted earlier results.
Known? Mirror maps being forbidden for quantum bits is textbook. The theorem I don't know from the literature.
