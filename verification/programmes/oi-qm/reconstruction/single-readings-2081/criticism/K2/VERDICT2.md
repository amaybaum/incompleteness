# K2, verdict 2: investigator D (and A's worlds T2, T4)
OWN2.md first. Then D/PROOFS.md 1 to 8 line by line, A's counterexamples. Reran t4.py. Own exact program chk2.py. No Lean here.

| | Verdict | Reason | Label |
|---|---|---|---|
| 2.1 | CONFIRMED | Own proof the same. chk2: in T2 with quarter turns and contacts both ways (384 laws) the 2 laws that return all products do nothing | counterexample |
| 2.2 | CONFIRMED WITH CHANGE | Correct; two readings must be named, see A | weaker assumptions one by one, together LT in other words; no explanation |
| 2.3 | CONFIRMED WITH CHANGE | (R) and the full principle 5 are missing in the short form, see B | weaker assumption for d; half (excludes T, not real bits). T's bound 2: theorem about T |
| 2.4 | CONFIRMED WITH CHANGE | Own recomputation of 5b, 5c: correct. Known: real and complex theory in a network, Renou and others 2021; imitation with a shared reference, Stueckelberg, McKague and others 2009 (memory) | experimental limit, known |

## Corrected wording
**2.1** > World T with D=2 and turns in SO(2), or D=4 and left multiplications by unit quaternions, has 1, 3, 5, contacts with b, c, e, f for every question, P and NC (fresh helpers included, returned or thrown away), but neither LT nor d. NC is meant for the laws available there; if every symmetry of the bodies counts as a law, NC fails there too. Principle 6 (reverse everything at right angles to a) also fails there.
My earlier "T violates NC" is corrected: it holds for every D other than 1, 2, 4, in particular for every odd D >= 3, however few contacts are allowed (D section 3, checked: commutators, S^(D-1) as a group, D=4).

**2.2** > Principles 1, 3, 5, NC (read for procedures with fresh partners that are thrown away), an odd count m, and: for every sharp question some contact with b, c, e, f is g = k k, k a one-to-one contact of the same two cells that keeps the statistics of the question. Then the six principles hold, so the cells are quantum bits and LT holds.

**2.3** > Principles 1, 3, 5 (for every result on the other cells), contacts with b, c, e, f for every question between any two cells, and "reversing a cell twice does nothing, also when it is linked". If a contact that records from EVERY sharp start leaves two fresh sharp cells with single-cell statistics that no mixture of products gives, every question has a contact with d, with one returned helper (return shown for fresh recorders, or for states made from products).

**2.4** > Real quantum bits with two sources that share at most classical chance, and with the usual product rule, can't give the perfect three-lab statistics. With a shared linked reference they give all complex statistics.

## A. 2.2
- Line by line: det V = +1, odd m gives a blank sharp start for the same contact, no helper. Principle 4 from NC: the half turn throws partners away, so NC must cover such procedures; T2, T4 do have this NC. Principle 6: all turns are finite products of half turns, so the quarter turns exist. No circle.
- "g isn't a square" in T-type worlds: right for every symmetry of the pair body (exchange of two of three labels is odd). chk2 confirms for T2.
- "m odd" can be replaced by principle 6 worded without d ("reversing everything at right angles to a is a step done twice"): the determinant then gives m odd. Better: both halvings have the same plain idea.
- Six tests: 1 passes; 2 fails (no reason for m odd or NC; "a contact takes time" is an assumption about time); 3 each part alone is weaker, but given 1 and the contacts all parts together are equivalent to LT (quantum bits meet them all); 4, 5, 6 pass.
- Not known: whether NC, or the square, is needed when m is odd. In T-type worlds NC alone already excludes odd m >= 3. A world with odd m, NC and only universal recorders is open.

## B. 2.3
- Possible gap I looked for: a recorder contact with the cell in a might act on hidden numbers of a LINKED recorder. It doesn't, if U is undone by a fresh cell in a: the second step is then exactly the inverse of the first, also when linked. Should be said.
- (R) is used: without it B could have odd order. World Y shows that 5 is needed for every result.
- Strong links are a fact of nature, not a reason; real bits have them.

## Most serious objection
D's two best routes trade LT for three separate assumptions. This is a clean separation of the rivals (square against T, odd m against real bits), not a reason.
