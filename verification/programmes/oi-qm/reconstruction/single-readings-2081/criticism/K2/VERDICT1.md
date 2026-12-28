# K2, verdict 1: investigator B
Checked: OWN1.md before opening B; PROOFS.md B1 to B5 line by line; Fill.lean recompiled (no sorry, standard axioms); three.py, tlist.py rerun; own program chk1.py (other bookkeeping, 150 circuits, 2 to 4 cells, no mismatch).

| | Verdict | Reason | Layer | Known? |
|---|---|---|---|---|
| 1.1 | CONFIRMED WITH CHANGE | Orbits of a<->b on 9 lists: 5 visible numbers against 4, rederived. "2 don't suffice" needs LIKE cells | paper + exact | of the superselection / missing-reference type: known kind |
| 1.2 | CONFIRMED WITH CHANGE | Own proof agrees, see A | paper + exact; choices depending on earlier answers: paper only | T* not known to me |
| 1.3 | CONFIRMED WITH CHANGE | One hidden hypothesis, see B | paper; linear core for two cells in Lean | elementary |
| 1.4 | CONFIRMED | 4/5+4/5+3/5+3/5 = 14/5 > 2, one mean off by at least 1/5. Assumes: questions chosen independently of the hidden list. Second half trivial: every part carries the state of the whole | paper, exact | Bell; CHSH |
| 1.5 | CONFIRMED WITH CHANGE | see C | paper | |

## Corrected wording
1.1 > Three hidden configurations per cell are enough for LT to fail, although fresh cells may be used to help read a cell. For like cells two are never enough.
 Unlike cells, two configurations: cell A has a constant reading, cell B shows its bit, a contact copies A into B. The states (0,0), (1,0) read the same one by one and differ after the contact.
 The example rests on a choice put in by hand: a and b can't be prepared or read alone. It also breaks principle 3. It shows a logical gap, not a serious rival; T does that.
1.2 > Every finite procedure in T that starts from separate cells and uses turns, contacts and readings has exactly the chances of a world of local parts. Only cells that touch exchange anything. Parts carry shared random numbers and a growing history; undoing a contact restores what is visible, not the hidden history.
1.3 > If every hidden configuration of a cell can be prepared alone, and preparations that look alike for one cell (fresh helper cells allowed) are alike in every company, LT holds. Then every group state is visibly a mixture of separately prepared cells, or a limit of such mixtures; quantum bits are excluded. (Finitely many numbers per cell.)
1.5 > "The whole is a list of its parts" (hidden) is no reason for LT. Without signals it is true in T, where LT fails, and false for quantum bits, where LT holds: neither sufficient nor necessary. With signals every world can be written that way, so it says nothing.

## A. 1.2, line by line
- Own formulation: cell k carries the set S_k of all vectors whose label contains k, mixed ones with a sign of mean n.z. A contact i->j does S_j := S_j symmetric difference S_i, swaps the vectors at e_i and e_i+e_j, draws one new sign. Contacts elsewhere don't change S_k. The joint reading of the cells in f keeps exactly the signs with |f and v| odd = D's rule.
- Which vector sits at v is fixed by the pasts of the cells in v: going backwards, v changes only at a contact i->j with i in v, and then j's past belongs to i's past. B's "can be ordered after" uses that events on different cells commute in T; true (label shifts by e_j and e_l with separate controls), but should be said.
- Gap closed: do procedures reach every state of T? Yes. Contacts carry any label to some e_i; turn there, carry back; only that vector has turned. So "T is such a world" holds for the whole body.
- S+ and S- recomputed: g(-z,z) = (x,z,+x), g(z,z) = (x,z,-x); same single readings; after g cell 1 shows - or + along z for certain. Correct.
- B's sentence "principles 1, 3, 5 don't give LT" should name what T lacks: no blank start, and NC fails.

## B. 1.3: the hypothesis that does the work
If "reading a cell" means only its bare reading, 1.3 is false: configurations 0, a, b, all preparable, reading "0 or not", a contact that shows a against b with a second cell. The products a x s and b x s then read alike one by one and differ after the contact.
B avoids this in the frame: V_i contains readings with helpers, and Remark H counts the other cell as a helper. Legitimate, but it is a definition of LT and must stand in the statement. The basis argument and the hull argument are correct; more than two cells: same argument cell by cell.
Lean `lt_of_fill` says what B claims, no more: its hypotheses h1, h2 are the conclusions of Remark H, not proved there.

## C. Labels
- 1.1, 1.2: **counterexample**. 1.4: **limit** (known theorem). B3(b): **reformulation**. 1.5: negative result for this route.
- 1.3: **a stronger assumption, sufficient but not an explanation**. It isn't "weaker": it implies LT, and quantum bits have LT without it. It fails test 2 (nobody inside can check hidden configurations) and shuts out quantum bits.

## Most serious objection
The whole investigation concerns HIDDEN lists. It doesn't touch a visible reading of "the whole is its parts", which is nearly LT itself. B found no condition that repairs the list and keeps quantum bits, but didn't prove there is none; keep "open". A finite list world with principle 3 for any number of cells is open too.
Useful for the others: Bell experiments exclude T (all its joint statistics are classical when read apart), but not real quantum bits.
