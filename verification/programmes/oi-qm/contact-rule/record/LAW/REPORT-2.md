# LAW, card 2: K is not needed, and neither F nor U is needed as a premise
**Theorem (PROVED on paper; not yet checked by a second person).** Regime L, Z1, alike cells (a cell may stand on either side of a contact; several copies), start cells = the six with one definite question, turn exactly x<->p with y -> qy (q = + or -), no negative chance for any word. Then *every* linear reversible contact, continuous families included, takes each question to one question up to sign. With the complete list (card 1) three alike cells leave exactly two rules: **ordinary (q=+) and quantum (q=-).** This replaces 4(b) and settles 4(c) of the first report. Z2 then removes ordinary digits (QUOTED, N15).

The coordinator's plan with flips works; lemma U is replaced by something weaker: *y can't be erased.*

## Notation
Each new entry is a combination of the 16 old ones. h = new p1x2, f = new x1p2. (u,v) = start cells with definite u, v and signs a, b. Averages of answers stay within [-1,1]. Fixed by copy + Z1: 1, x1, p2 stay; x2<->x1x2; p1<->p1p2. *Tool:* 1 + s x1x2 + t p1p2 + st h >= 0 in every state; if x1x2, p1p2 are both definite, h is their product. From starts (x,x), (p,p): h has no parts 1, x1, x2, x1x2, p1, p2, p1p2; f has none of these either and contains x1p2 with factor 1 (if x1 or p2 is definite, x1p2 is a product). Write B, A for the parts of h in x1p2, p1x2, and F for the part of f in p1x2.
## Step 1: a contradiction used twice
Suppose h = B x1p2 + A p1x2 on the states used below. Let w = C(p,x): x1x2=b, p1p2=a, p1x2=A ab, x1p2=F ab.
- Tool on w: BF + A^2 = 1. Copy in the other direction (turn both, C, turn both) makes x1 and p2 definite: A(B+F) = 1.
- Turn cell 1 of w, then the tool, all signs: |A|+|B| <= 1 - |A| - |F|. So |A| <= 1/2 and |B|+|F| <= 1, hence A(B+F) <= 1/2. **Contradiction.**
## Step 2: no tilt
*No reached cell has definite x, p even and y = u not 0 (nor with x, p exchanged), also given answers of other cells.* Put it on either side beside cells with definite x (either sign), beside its own copy, and do the same with everything turned. There h = 0 by the tool. So h has no part with any y, and step 1 applies. For "given answers" use two copies of the whole group and ask the partners too. []
## Step 3: y can't be erased
Let cell 2 have definite p2 = b. C then acts on cell 1 as x -> x, p -> bp, y -> g_b y: extra parts x1, p1 or a constant would be tilts on starts (x,p), (p,p). Whatever cell 1 is linked to, this act L_b can be repeated with fresh partners. If |g_b| < 1, repeated double use erases y and leaves x, p. Apply this to both cells of w: then h acts as in step 1 (and w keeps all four entries). Contradiction. **So g_+ and g_- are +1 or -1.** The same holds for cell 2 beside a definite x1.
## Step 4: flips are acts, and they reverse y
P = L_+ L_- is x -> x, p -> -p, y -> g_+ g_- y. If g_+ = g_-, then new y1 = g y1 + (part in y1p2: none). On start (y,x), new y1 would be definite (|g a + c ab| <= 1 gives c = 0) and x1x2 = b. Given x2, cell 1 has definite x and definite y. Using P on it or not, by a coin, makes p even: a tilt. Contradiction. **So P = (x,-p,-y), and turned Q = (-x,p,-y).** New y1 = e y1p2 + ..., new y1p2 = e y1 + ... (e = +-1); likewise y2 and x1y2 with e'.
## Step 5: averaging over the flips
Let pi be the exchange x2-x1x2, p1-p1p2, y1-y1p2, y2-x1y2, y1x2-p1y2, p1x2-y1y2; 1, x1, p2, x1p2 stay. It respects the flips: each flip g has a flip g' so that C and g'Cg agree on all fixed rows. Let C* be the average of all 16 g'Cg. It is a mixture of allowed words, so it gives no negative chance either; it keeps from each row r of C only the part in pi(r), unchanged.
- Tool for C* on C*(p,x): (part of p1x2 in y1y2) times (part of y1y2 in p1x2) = 1, so both are +1 or both -1.
- C* twice on (y,x): x2 and y1 are definite again, so y1x2 = ab: (y1x2 in p1y2) times (p1y2 in y1x2) = 1, both +1 or both -1.
- Steps 3, 4 and the fixed rows give the others. **All 16 parts M(r, pi(r)) of C itself are +1 or -1.**
## Step 6: nothing else is left
The group made by C, P, Q on two cells is bounded, so it keeps some positive scalar product of questions. The 16 questions behave in 16 different ways under the flips, so different questions are perpendicular; let w(r) > 0 be the squared length. Then w(r) = sum over c of M(r,c)^2 w(c) >= w(pi(r)). As pi is its own reverse, equality holds everywhere, and every other M(r,c) = 0. **C takes each question r to +-pi(r).** []
## Step 7: signs (ALL CASES, card 1)
Alike cells leave e' = e and sign(y1y2) = q x e x sign(y1x2): 4 patterns per q. Three alike cells (contacts 12, 23, 13) leave e = + and sign(y1x2) = +: two rules in all.

## The premises that were candidates
- **F ("yes and no are only names", y changing with x or p):** each row is a multiple of one question at once (16 different behaviours, PROVED); then step 5 gives +-1. So the shortcut is right, but under alike cells F is a consequence. **U** likewise follows.
- **F or K weaker?** Regarded alone, K is weaker: F implies K, because pi never changes whether the number of y is even or odd (PROVED).
- **The law with halves violates F and K** (exact). There y1 beside p2 = -1 is erased (factor 0) and beside +1 is reversed. Step 3 forbids this only because alike cells can erase y on *both* sides. So "either side" is really used.
## What is put in, and what stays open
- Used: L, Z1, exact turn, definite x, p *and y* cells, alike cells on either side, joint questions with partners, coins, fresh cells. The flips, the quantum pattern pi and the tie of q to the law come out. pi is common to both rules.
- Not used: Z2, finiteness, any continuity, any limit on the single cell.
- Open: a turn that is not exact (OPP's "skewed" turns); no cell with definite y (OPP: duller y); without Z1 (three quantum angles exist, so another list); without L (OPP and ALT have other laws).
- Weakest points for a checker: step 2 "given answers", the use of both sides in step 3, the average in step 5. Lean target: steps 1, 5, 6 are pure algebra.
- Program: proof2 (pi, signs, F/K for halves), 0.01 s; controls: both known rules fulfil pi and all signs. No new forecast sheet was written for this card.
