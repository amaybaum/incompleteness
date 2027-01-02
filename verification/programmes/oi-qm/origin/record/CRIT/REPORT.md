# CRIT, card ORIGIN: which reversible contact laws allow reading AND keep a limit?
## Results first
1. **For digit pairs with both-way local freedom the pairing is forced.** Linear laws over any finite field: with all area-keeping local maps there are only three kinds of law: no contact; pairing (each influence kicks back); or a one-way copy, which ends the limit (PROVED, section 2).
2. **For 4-state cells it is forced without assuming linearity.** If all 24 local maps are allowed, exactly one group of two-cell laws has contact and a limit: the pairing group, order 11,520 in 16! permutations (PROVED, using one quoted list).
3. **4 is the only size** if ALL local maps are allowed: 2 and 3 states are too few (PROVED), 5 or more leave no limit once there is contact (PROVED given a quoted theorem).
4. **It isn't forced by demands (a)-(c) alone.** What does the work is the freedom to ask more than one question of a cell. If only x can ever be asked, plain copying c += x with an idle p keeps a limit without any kick.
5. **Second-order motion has the pairing by itself exactly when influences are mutual** (PROVED). That gives the gates, not the limit: reading a site at two successive times shows both digits.
6. The show itself (x becomes a fact, p is replaced by an unknown digit) stays written in by hand.

## 1. The demands
- Cell: d states; content of one cell unknown and uniform. G = group of all two-cell laws available, between any two cells of one kind. L = local maps available, L x L inside G.
- **(a) Reading:** a SHOW makes a property f of the cell a fact; the second show gives the same. **(b) Limit:** in no history of any adaptive plan is the content at the start wholly known. **(c) Contact:** some law in G is not "local maps, perhaps with exchange of the two cells".
- **The show must disturb (PROVED):** if L contains the turn and a show left the other digit alone, show, turn, show gives both. So the partner is lost; "replaced by an unknown digit" is the by-hand form of that.
- **Helpers:** x known, p unknown (what a show leaves behind). One wholly known pair ends the limit even under the pairing law.

## 2. Linear laws, cell = (x,p) over a field, L = all maps of determinant 1
**Theorem (PROVED on paper, all finite fields).** Let w be the area form of a cell, and G a group of linear two-cell laws containing L x L. Exactly one holds:
 (i) no contact; (ii) G keeps w1 + c w2 up to a factor, for one c other than 0, and contains all maps that keep it exactly; (iii) G contains every one-way map from one cell to the other (b += Ma, a untouched).
*Proof.* A shear is v -> v + phi(v)e with phi(e)=0. L x L contains all local shears. Take g in G; it carries shears of G to shears of G.
 1. If g carries local shears only to local ones, it carries cells to cells: (i).
 2. Otherwise G has a shear with centre e=(a,b), or one with centre in one cell and phi reaching the other (one-way, after removing its local part). Let a,b be non-zero, phi=(w(s,.), w(t,.)). If s isn't a multiple of a, conjugate with a local shear along a: same centre, s changed by a multiple of a. The quotient is the shear with centre (a,b) and phi = k w(a,.) on cell 1 only. Remove the local shear along a: b-cell += k w(a,.) b, one-way. Same for t.
 3. If s = m a, t = n b and one of m,n is 0: one-way again. Otherwise let c = n/m. Local maps reach every pair (a,b). Shears with one centre add up, and local maps rescale phi by squares, whose sums are the whole field. So two different c can be combined to m or n = 0: one-way.
 4. One-way maps of rank 1 with their local conjugates generate all one-way maps: (iii).
 5. So without (iii) all non-local shears have one and the same c: they and the local ones are the shears of w1 + c w2 and generate its whole group; every g permutes them, so it keeps the form up to a factor: (ii). QED
**Which keep the limit?** (ii) yes: Theorem J (N6), any number of cells. (iii) no: copy x_a onto a helper, show the helper; copy p_a onto it, show it; a was never touched.
**Three or more cells of one kind:** ratios must fit, c13 = c12 c23. The same c everywhere gives c = 1. q=3 with c = 2 between all pairs: one-way (breaks); (2,2,1) and (1,1,1): pairing (CALCULATED).
**Checks.** q=2, ALL CASES: exactly 6 groups between L x L (36) and all 20,160: 36, 72 no contact; 720 pairing; 576, 576, 20,160 one-way. Limit by complete search over all plans with one helper: kept for 36, 72, 720; broken for the other three.
q=3 (1,500 random g) and q=5 (300): type always as the theorem says; built controls for every c recognised; two ratios together give one-way.

## 3. How the answer depends on L (q=2, linear; complete search over plans)
| local maps | groups examined | contact + limit, but no pairing |
|---|---|---|
| all 6 | all 6 groups | none |
| only the rotation of order 3 | all 37 groups | none (pairing: orders 360 and 720) |
| only the turn x<->p | all 116 that one more gate gives; covers every group, since keeping a form is checked gate by gate | none |
| only p += x | 116 one-gate groups | none if a second question can be answered; otherwise many |
| none | 6,974 one-gate groups | none if at least 2 questions about each cell can be answered; 852 if some cell answers only one |
- Without the turn a second pairing appears (x1 and x2 also paired). It is still a pairing in which every show kicks its own partner.
- So for q=2 the dividing line is: **two askable questions + contact + limit => pairing.** Last two rows: only for groups made by one gate; for all groups, all q: GUESS.
- "Idle p": if shows needn't kick, the answerable combinations form a set that G maps into itself. What lies outside never influences it (PROVED). Such a hidden digit makes no difference to anything readable.

## 4. Laws that needn't be linear
- **2 or 3 states: too few (PROVED).** Every property with two answers has an answer that fits only one state. With 3 states: all g in all 9! laws classified: beyond affine and one-way ones, 309 of 321 classes give everything (S9).
- **4 states, all 24 local maps (PROVED given the quoted list).** S4 is the group of all affine maps of two bits.
  *G keeps "state of cell 1" (or 2) as a property:* then it is one-way. Some states a, a' move the other cell differently; a helper shows it with certainty after enough repetitions, a is untouched: no limit.
  *Otherwise* G is primitive (the only block systems of L x L are rows and columns). QUOTED from memory: primitive groups on 16 points are affine or A16, S16. A16 contains even one-way copies: no limit. If affine, its translations are those of the two cells (they are normalised by L x L; the only way out would need an image of the local shifts that isn't there), so section 2 applies.
  Check: 1,200 laws, 4 kinds: every one that isn't affine, one-way or contact-free gives A16/S16; affine without pairing gives all 322,560; pairing 11,520.
- **5 or more states, all local maps:** one-way breaks as above. QUOTED from memory (O'Nan-Scott; Liebeck, Praeger, Saxl): what remains is no contact or A/S on d^2 points: no limit. 40 samples for d=5: all A25/S25.
- **9 states (q=3 pairs) or three 4-state cells:** adding one non-linear gate to the pairing group, even one with proper kicks (x2 += x1^2, p1 -= 2x1p2; or x3 += x1x2 with both kicks), or a local p += x^2, gives all even permutations (Jordan's theorem plus a word with a prime cycle; the control without the gate shows none in 6,000 words). So kicking back isn't enough; the kicks must be linear.
- **4 states with only shifts and the turn:** about 2,190 random laws: no limit-keeping contact law except pairings; 1 non-linear law undecided. With shifts only: non-linear limit-keeping laws exist, nearly all with idle p (31 of 33 non-linear ones found kept or undecided).

## 5. What fails when a demand is dropped
| dropped | explicit law |
|---|---|
| reading | b += a (both digits), nothing ever shown: all stays hidden |
| second question (no turn) | c += x, p idle: x is copied freely, p never known, no kick |
| limit | b += a with the turn: everything is read; or all permutations |
| contact | local maps and exchange of cells: one digit per cell |
| kick only one way | x_c += x without p -= p_c: both digits after two copies |
| helper partly unknown | pairing law with one wholly known helper: both digits |
| same ratio for all cells | q=3, c=2 between all pairs of three cells: breaks |
**Second-order motion** x' = Mx - y, y' = x (y = value before). It keeps sum_i (x_i paired with y_i) exactly if M is symmetric: x'^y' = (Mx - y)^x, and the Mx^x part vanishes only then (PROVED, any q; 20,000 matrices q=5, 0 exceptions). With weights c_i: c_i M_ij = c_j M_ji.
- OI/SM.md 4.1 (lines 221-225, one coefficient, all neighbours alike) has symmetric M, hence the pairing (value now, value before), without putting it in. Non-linear f needs the same mutuality in every state. The state-dependent rule of SM.md line 110 lacks it on rings of 5 or more: site i reads i+2, but i+2 never reads i.
- What it doesn't supply: free choice of gates, facts, and the kick at reading. Here p is simply the earlier value; who sees x twice in a row has both.

## 6. Literature (from memory) and what this doesn't say
- Known: the 4-state result is close to Spekkens' toy theory (knowledge balance); odd q: stabilizer theory equals such a restricted model. Groups generated by shears: McLaughlin. I don't know whether results 2-3 are written down in this form; not claimed as new.
- Nothing here gives quantum mechanics: all these laws are ordinary permutations with ordinary ignorance: no interference, no Bell violation, only finitely many questions per cell. For bits the pairing model isn't even the stabilizer theory of qubits.
- **For P1:** replace "the pairing is put in by hand" by "put in: cells of digit pairs, more than one question can be asked of each, linear gates (or 4-state cells with all local maps), a limit is demanded, and the show". The limit is thus an input here, not derived. P13 (copyable facts) is used throughout.
Programs: gl.cpp, lin.py, perm.py, jord.py, small.py, small0.py, tail0.py; perm2.py ran out of time (60 s). 129.9 of 170 s. Expectations O1-O12 in SHEET.md: O3 (open) came out for the pairing, the others as expected; O12 open: none found.
