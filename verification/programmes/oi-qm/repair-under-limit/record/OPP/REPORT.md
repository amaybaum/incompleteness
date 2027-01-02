# OPP: can repair at an unknown place live with "at most n of 2n digits become facts"?
## Result
1. **No, if insiders may prepare everything except the record (as in RC). This holds for every law and every way of carrying the partner digit off (Theorem 1, PROVED).** The repair itself is the spy: whoever finds place and amount of a shift reads out both digits of a foreign cell put into a known block.
2. **Yes, if every partner digit used for a refill is unknown to everybody, independent, and used once.** Then my argument stops, and a law survives me (below). It repairs all 40 single shifts, goes on for as long as the supply lasts, answers late questions exactly and never shows more than n digits (PROVED for the class).
3. **The border is sharp.** If insiders know L digits' worth about those partner digits, at most n+L digits become facts (PROVED). One known partner digit, or merely two EQUAL unknown ones, already gives n+1 in the smallest cases (ALL PLANS).
4. So the card's wish list contradicts itself in one phrase only: "whatever insiders prepare". Repair for ever costs an endless supply of ignorance, set at the start; no one-to-one law can make it.

## Theorem 1 (any law, any contacts, any carry-off)
Assumptions. (A) *Repair by facts:* for every codeword and every shift (a,b) of one cell, facts appear that fix place and amounts; the block is a codeword afterwards. (B) *No labels:* the law can't tell which cell comes from the record; cells can be moved and exchanged. (C) Insiders know both digits c_i of cell i of some codeword.
**Then both digits of any record cell become facts.** *Proof.* Take cell i out, put the record cell r in its place. The block is now exactly that codeword with cell i shifted by r - c_i. By (A) r - c_i becomes a fact, by (C) also r. QED
Neither linearity, nor one-to-one, nor q prime, nor two-body contacts, nor anything about the waste is used. With known kicks the block stays known, so it serves for all n cells: all 2n digits.
- *Already with noticing (additive readings, PROVED).* Noticing every shift of a cell needs two readable combined digits that look at this cell in two different directions (else the shift along the common direction is missed). Reading one leaves the other as it was. If the neighbours' digits are known, the two readings give both digits of the cell.
  Two cells are enough: read x1-x2 and p1+p2 with cell 2 known. So any law that reads both is lost as soon as insiders own ONE pair known in both digits.
- **ALL CASES (swap.py), five-cell code:** q=3: 40 shifts told apart, 729 codewords x 5 places x 9 foreign contents = 32805, content found in all. q=2: 15 shifts, 1280 cases, all found.

**Theorem 2 (nothing has to be prepared as a pair).** Suppose everything except U is known at the start, n>=1, U sits in a block, and one cell known in both digits exists (in a known world any cell not made from U is one). Then U is known after three rounds.
*Proof.* Round i: put the known cell into place i, let the law repair. The difference shows c_i, so the cell taken out is now the known cell for the next round. The repair's own effect on the block is known, since the start is known. A code that repairs any one cell is fixed by any three of its five. QED
 ALL CASES: 729 codewords (q=3), 64 (q=2): three rounds tell all of them apart, so both protected digits are known.
**Corollary (price in ignorance, any law of this kind).** Let k be what insiders don't know about the effects of the repairs between the three rounds. Then the facts tell at least 2 - H(k) digits about one protected pair. To stay at n=1, H(k) >= 1 digit. *Proof.* I(U;F) >= I(U;F,k) - H(k) = 2 - H(k). QED
 In a one-to-one law everything unknown goes back to the start. So the ignorance can't be produced; it must be there.

## Theorem 3 (where the attack stops, and how sharply)
Class: cells are pairs mod a prime q; all pairing-keeping gates between unread pairs, steered by facts; reading = the partner goes into a token and never comes back into play; refill = a bare digit gets a new partner digit from a fresh token. Facts are free: copying, computing, deciding.
**(a) All refill digits and helper partners uniform, independent of each other and of U, unknown to insiders: at most n digits, for all plans** (S2's stripped-partner theorem; the unlimited count of RC replaces "the waste has left").
**(b) They have any joint law W, independent of U, with L = (number of digits) - H(W): I(U;facts) <= n + L.** *Proof.* Q = the uniform case, P = the real one, V = history of facts. D(P_UV | Q_UV) <= D(W | uniform) = L. So I_P(U;V) <= D(P_UV | P_U x Q_V) = D(P_UV | Q_UV) + mean of log Q(u|v)/P(u) <= L + (2n - n),
 because in the uniform case every history leaves at least q^n equally likely u. QED Adaptive plans, any number of insiders and correlated supplies are covered.
**ALL PLANS (plans.py; any gate, i.e. every combined digit of all present cells, then read and refill; best number of record digits that are facts after 1,2,3,4 readings):**
| start | q=2 | q=3 |
|---|---|---|
| 1 record + 1 helper, partners unknown | 1 1 1 1 | 1 1 1 1 |
| same, first refill digit known | 1 1 **2** 2 | 1 1 **2** 2 |
| same, two refill digits equal, both unknown | 1 1 **2** 2 | 1 1 **2** 2 |
| helper known in both digits at the start | 1 **2** 2 | 1 **2** 2 |
| 2 records, partners unknown | 1 2 2 2 | 1 2 2 2 |
| same, one refill digit known | 1 2 **3** 3 | 1 2 **3** 3 |
| three cells, partners unknown | 1 1 1 (1 record), 1 2 2 (2 records), 3 readings | 1 1 (2 readings) |

The equal pair of digits is the instructive case: use the first token to read, and its digit becomes a fact; now the second token is known. Hence finite ignorance means finitely many cycles (PROVED for RC+): if all token digits are known functions of C unknown digits, insiders spend tokens on reading until those C are facts. From then on every fresh token is known, so they own known pairs, and gates read x and then p of any pair without harm.

## The law that survives me (RC+)
RC with three changes: (i) two unread pairs meeting undergo a pairing-keeping gate, steered by facts; (ii) facts may shift an unread pair; (iii) START: the digit d of every token not yet used, and the partner of every helper, is uniform, independent and unknown to everybody. The count makes sure that no used digit comes back, so all waste may return and all places may be prepared.
*Cycle:* four helpers (known x, unknown partner), each visits the cells one after the other (two-body gates) and collects one of the four combined digits; helper read; facts decide place and amounts and shift the cell back. The helper's unknown partner shifts the block only along directions that change neither the four digits nor the protected pair.
**Checked:** all 729 codewords, 5 places, 9 shifts (with 0): 32805 cycles, 0 wrong. CALCULATED: 200 blocks x 200 cycles with a random shift each, then x or p asked late: 0 wrong. Control, two cells shifted in one cycle: record wrong in 1923 of 2000.
**Price per cycle:** in RC's bookkeeping two fresh tokens per helper (one to read, one to refill), so 8 unknown digits, and 4 bare facts to be taken away. ALL tokens must be unknown, also those meant only for reading, since an insider may use them to refill.
**What it gives up against RC:** RC's bound held with every token known. Here one token known to one insider is worth one more digit.

## Exact points where my side fails
- (C) fails: nobody owns a block, or a pair, known in both digits. That is all. I found no attack that gets around it, and Theorem 3(a) says there is none in the class.
- (A) fails: the shift is not shown by facts, but unread digits decide the correction. Then Theorem 1 says nothing. In that case: if all pairing-keeping gates are offered, one further contact opens everything, even with unknown partners (S2 Theorem F, q prime, cited classification, checked by me for bits in N6). A poorer list of gates with unread digits deciding: OPEN, and the only door I see to a law without ignorance.
- (B) fails: the law marks cells as belonging to one block. A mark would have to be a fact that insiders can't set. Not examined.
## By hand / not shown
By hand in RC+: the gates, the count, "exchange only at t=0", the unknown digits. RC+ has not been run as a law of motion, only its digit part; decoding from four facts by two-body contacts among bare cells is assumed (facts may be computed with freely). Theorem 3(b) is an upper bound; that n+L is reached is shown only in the cases of the table. The five-cell code and pairing gates are known from quantum error correction; no quantum state or probability is used, everything is arithmetic mod q.
Note: the first run of plans.py merged situations too coarsely and showed 1 instead of 2 for a known helper, against the sheet; the key was corrected (Witt's theorem: present combinations plus pairing) and everything rerun. The search with three cells was stopped by the time limit in the fourth reading. 97 of 200 s used. SHEET.md hashed first.
