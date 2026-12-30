# LAW: contacts when separate questions fix the state (regime L)
**Without the extras infinitely many contacts survive. With Z1 (give and take) ordinary digits and the quantum rule are the only ones *I can prove*, and only under one added symmetry (K below). Two cells alone are not enough: explicit other laws survive there, one of them with halves. Three cells, or alike cells, removed every other law we found. Z2 then removes ordinary digits.** A complete classification without K is unresolved.

## Class and start
Entries: products of {1,x1,p1,y1} and {1,x2,p2,y2}. Copy C: new x2 = old x1x2, x1 stays. Turn: x<->p, y -> +y or -y. **Start cells used:** the six cells with one definite question and the other two even; product starts. No others are needed until Z2. Chances of all separate yes-or-no questions must be >= 0 after every word of acts.
## 1. General facts (PROVED)
- All words keep all entries within [-1,1]. So the acts lie in a compact group; the reverse contact is a limit of repeated contacts and never gives a negative chance either.
- With Z1, 7 of the 16 rows are fixed (1, x1, x2, x1x2, p1, p2, p1p2), 9 are free. Turning both cells before and after C gives a copy in the other direction.
## 2. No extras: not forced (PROVED by quantum mechanics; words also CALCULATED)
Follow the quantum copy by a rotation of (p,y) around x on cell 1, on cell 2, and by a phase that depends on x1+x2: three free angles, copy rule intact, never a negative chance, any number of cells. Around the quantum contact this is all: exactly 3 free directions to first order (ALL CASES of the reached states). The same three rotations put behind the *ordinary* contact give chances down to -0.50 (CALCULATED, tested angles).
## 3. With Z1, contacts that take a question to a question, up to sign (ALL CASES: 9 free rows, all signed orders)
| Test | Laws left (contact and turn signs) |
|---|---|
| one contact | 507,616 contacts |
| all words on two cells | 24: 4 ordinary type, 4 quantum type, 16 "strange" |
| two alike cells (contact in both directions) | 8: ordinary type and quantum type |
| three cells, contacts 12 and 23 | 4: ordinary and quantum, each also with y reversed in name on the middle cell |
| three alike cells (also contact 13) | **2: ordinary (turn keeps y) and quantum (turn reverses y)** |

- In both laws: y1<->y1p2, y2<->x1y2, y1x2<->p1y2, x1p2 stays. The one difference: p1x2 <-> +y1y2 (ordinary) or -y1y2 (quantum). The turn's sign is not free: + goes with ordinary, - with quantum.
- **None of the 24 lies in a continuous family (PROVED, with a computer calculation of rank):** a family through a law would, at its first non-vanishing order X, have E(Xt) >= 0 for every event E with chance 0 in a reached state t; the reverse contact gives <= 0, so = 0. These equations have only X = 0 for all 24 (rank modulo a prime, which can only be too small).
## 4. With Z1, general linear contacts
**(a) Not only question-to-question: counterexample on two cells (ALL CASES, whole numbers).** With the turn that keeps y there is a law whose rows have halves, e.g. new y1 = (p1x2 + p1y2 - y1 - y1p2)/2, new x1p2 = x1p2, new y2 = -x1y2 (full table in half.py). It keeps copy and Z1, its reached set is finite (122 states), no chance is negative. So a list of sign rules is *not* complete for two unlike cells. It fails with both directions, and with three cells.
**(b) Theorem (PROVED on paper, not checked by a second person).** Suppose Z1, cells of one kind usable in either role, several copies, and **K: the law stays the same if y is renamed -y on both cells.** Then C is one of the sign rules of section 3; so with three alike cells only ordinary digits and the quantum rule remain. No finiteness is assumed. Proof in steps (h = new p1x2, f = new x1p2, g = new y1y2; a, b = signs of the start cells):
1. *Tool.* The new cells show x1x2 and p1p2 together, so 1 + s x1x2 + t p1p2 + st h >= 0. On starts (x,x) and (p,p) this kills h; if both x1x2 and p1p2 are definite, h is their product. With definite x1', p2': f = x1p2 + F p1x2 + G y1y2. By K: h = B x1p2 + A p1x2 + H y1y2.
2. Start (p,x), state w after C: x1x2=b, p1p2=a, p1x2=A ab, x1p2=F ab, y1y2=J ab. The tool gives BF+A^2+HJ=1, the opposite copy gives AB+AF+HJ=1. So A=B or A=F. The tool after turning cell 1 gives |A+B| <= 1-|A+F|+qHJ, 1-|A-F|-qHJ and |A-B| <= 1-|A+F|-qHJ, 1-|A-F|+qHJ (q the turn's sign). Each case forces A=B=F=0. So HJ=1, H=J=1 or -1.
3. Start (y,y) with cell 1 turned: G=0 and g has no y1y2 part. Starts (x,x), (p,p): the tool leaves only J p1x2 + c x1p2. Repeating C lets p1x2 grow by Hc every second time, so c=0.
4. *Lemma.* Two alike cells with definite p: the tool gives xx' = H yy' (same with x, p exchanged). So x = 0 forces y = 0, and y = 0 forces x = 0. It also holds for a cell given the answers of another one: take two copies of the pair and ask the partners too.
5. Start (y,p): the lemma and h = H y1y2 leave a cell with y1=w beside p2=b. If |w|<1, the reverse contact would give |y1|=1/|w|>1. So y1 -> +-y1 or +-y1p2; the first makes x1 (given x2) and y1 definite on start (y,x), against the lemma. Hence y1<->+-y1p2, likewise y2<->+-x1y2.
6. Start (y,x): C twice returns y1x2 (lemma); chances of (y1,p2), (y2,p1) and the opposite copy leave only y1x2<->+-p1y2 with one common sign. []

**(c) Without K: unresolved.** No counterexample and no proof. A numerical search with alike cells (random starts, general linear contacts) ended at a law without negative chances in only 2 of 38 runs, each time a known sign rule; the other runs stuck at faulty contacts. This says little. For two unlike cells the same search found the law of (a).
## 5. Z2 (average r > 1/2 in x and p, y even, any number of copies)
- **Z2 alone:** the three-angle quantum family survives (PROVED: such cells are quantum cells for r <= 0.707). So it does not force one law.
- **Z1 and Z2:** the ordinary law fails: n alike cells need r <= 2^(-(n-1)/n), which goes to 1/2 (QUOTED: record N15, LIMIT card 2, proved there for all n). The quantum law stays (r up to 0.707). So of the two laws only the quantum one remains, under the premises of 3 or 4(b).
- A single cell with r > 1/2 is not enough; the number of copies needed grows as r nears 1/2.
## 6. Do more or alike cells matter? Yes
Two unlike cells leave 24 sign laws and at least one with halves. Alike cells remove 16 of the 24 and the one with halves. Three cells remove the versions with all y reversed after a contact (complete reversal applied to a part).
## 7. What is put in
- Regime L itself; three yes-or-no questions; every pair of cells can be asked together.
- Six start cells "one definite, two even": typical for quantum cells, though also mixtures of ordinary digits. If a cell with x and p both definite occurred, the lemma would have to be redone.
- Z1 is the quantum rule read in p; it supplies 3 rows directly. The turn must exchange x and p exactly.
- Z2 excludes ordinary digits almost by definition: averages above 1/2 in both are what they can't supply in many copies.
- K is an additional symmetry, not one of the two allowed conditions. 4(b) is a theorem on a smaller class, not the answer for the whole class.
## 8. Checks
Controls: both known laws pass everywhere; the search returns to them from nearby starts (6 of 6; ordinary only to 0.07). Programs: mono, rig (lists, families, three cells), fam (angles), srch, srch2 (search), half (exact law). mono.py was too slow and was replaced. Forecasts: right on 1, 3, 5, 6; wrong that two cells leave only two types, and half wrong on the mixed signs (three cells are needed).
