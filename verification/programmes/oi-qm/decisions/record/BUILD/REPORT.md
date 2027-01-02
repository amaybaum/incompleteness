# BUILD: a contact that only facts can steer
Paper proofs plus exact small checks (0.7 of 150 s; a.py). Proofs marked PROVED are mine and unchecked, unless a file is named.
## Results first
1. **Agreement of r copies doesn't protect.** The law can't tell "r copies of one fact" from "r-1 helpers I prepared, and the record's digit". Such an attacker reads both digits of a record, each without any trace, with **exactly the r+2 cells the contact has anyway, and 3 contacts per digit, whatever r is** (q=2).
2. **This holds for every rule, not only agreement (PROVED).** Majority, thresholds, passwords, any function of the controls: *whoever can make both decisions by setting ordinary cells can also let one hidden digit decide.* So the cost never grows faster than linearly in r.
3. **Used honestly the contact is perfect:** decisions work, the limit is kept, the controls can be used without end.
4. **Two ways out, both about place, not about the contact:**
   - *majority*, if more than half of the control places are out of attackers' reach and hold equal facts;
   - *witnesses:* each control is also copied to w cells that fly away. If one never comes back, the limit is kept exactly. If each is caught with independent chance u, a record is opened with chance about u^w: **that is exponential in w.**
5. **Verdict: no**, if all cells are alike, within reach, and contacts can be used freely. **Only if** the law leaves a trace of every deciding digit that nobody can bring back, or keeps most control places out of reach.

## 1. The contact
Controls (c_i,k_i), i=1..r; targets (x1,p1), (x2,p2); f(c) any function, written as a polynomial with powers below q.
 **x2 += f(c) x1; p1 -= f(c) p2; k_i -= (d_i f)(c) x1 p2; c, x1, p2 stay.**
- *Agreement:* f = 1 if all c_i are equal, else 0; f = sum over v of prod_i (1-(c_i-v)^(q-1)). For q=2: f = c_1...c_r + (1+c_1)...(1+c_r).
- **Reversible (PROVED):** what is added depends only on digits that stay. Inverse: opposite signs. ALL CASES for q=2, r up to 5.
- **Kicks:** control i is kicked by x1·p2 exactly when it is pivotal (q=2: when changing c_i alone would change f). In agreement with all equal: every control (r >= 2). In a clear majority: none.
- For other actions (exchange, turn of the targets) the kick has the same form. Without a kick the contact reads a digit without trace at once.

## 2. Honest use: controls are facts
**Theorem 1 (PROVED).** As long as every control digit is fixed by the facts, at most n of 2n digits become facts, the choice works every time, and the controls stay usable without end.
*Proof.* Given the facts, f is a known number, so the targets see a pairing contact. The kick x1·p2 isn't linear, but it does nothing: hidden digits are uniform given the known combinations, all known combinations pair to zero, and c_i is one of them. So no known combination contains k_i; k_i is uniform and independent of everything else. Adding anything to it changes no chances. What remains is a linear plan chosen by facts; the bound is N6 Theorem J. QED
- **What can be read from the controls afterwards:** c_i as before; k_i only noise. The price falls on a control that is itself half of a *record* somebody still wants to ask the other way: its k is lost.

## 3. The attack
**Theorem 2 (PROVED).** Offered: A_f with f not constant, plain copying with its kick, shifts, turns, and helpers with known x (p unknown). Then every record is opened completely with r+2 cells in all.
*Pivot.* Take two settings with different outcome. Change one control after the other from the first to the second. At some step the outcome changes. So there is a place i and known values of the other r-1 controls for which c_i alone decides. At most r trials, on paper.
*Attack, q=2.* The record (b,k) is itself control i; r-1 helpers have the pivotal values; scratch s = (0,?) is target 1, y = (0,?) is target 2.
 1. s += b. 2. A_f (if it fires at c_i=0 rather than 1: shift b by 1 before and after). 3. s += b again. Result: **y += b, s = 0 again, b and k exactly as before.**
 *Why no kick:* copy, contact and copying back kick k by p_s, by s·p_y = b·p_y, and by p_s + b·p_y. The sum is 0.
 Show y; turn the record; repeat for k. All helpers can be used again.
*General prime q.* With the pivot, x2 += g(b) x1, g of degree at most q-1. Differences g(b+1)-g(b) bring it down to the product b·x1 in at most 2^(q-2) contacts. Then N6/S2 Theorem N2: 2q-3 products form y += b^q = b, whose kick q·b^(q-1) is 0. Steps depend on q, not on r.
- **Least cost:** fewer than r+2 cells is impossible, because the contact needs them.
- **Other kicks on the controls don't help, for prime q:** with all pairing contacts offered, *any* contact that isn't affine yields every even rearrangement, so also reading without trace (N6/S2 Theorem F, using cited classifications, applied here to r+2 cells). No length is given there.

## 4. Variants
| variant | steps for an attacker | protects? |
|---|---|---|
| agreement | 1 hidden digit + r-1 own helpers | no. **Worst choice:** with honest copies in place, *one* exchanged cell already decides |
| majority | 1 hidden digit + r-1 helpers set half and half | with own cells: no. With honest equal copies he must replace (r+1)/2 places: this is the best any rule can do |
| password, secret setting | whoever can use it both ways knows two settings | no |
| copies far apart | carry r helpers there | linear in r times distance, only delays |
| copies held by the environment | as majority | yes, if he reaches fewer than half; this is a premise about place |
| controls used up (partner lost, KICK) | - | yes: then the hidden digit *becomes a fact*, and its partner is gone |
| witnesses that fly away | must catch and return **all** w | yes, see Theorem 4 |
**Theorem 3 (majority, PROVED).** If at each use at most (r-1)/2 controls aren't facts, and the others are facts with one common value, the hidden ones neither steer nor get a kick. So Theorem 1 applies: n of 2n.
*Best possible:* from "all 0" to "all 1" some step is pivotal, and it lies at most (r-1)/2 changes from one of the ends. So for no rule does an attacker need more than (r+1)/2 places.
**Theorem 4 (witnesses, PROVED).** Let the law join to A_f that every control *separately* is copied to w fresh helpers, which leave. If of each group one never returns, and its partner digit was uniform and unknown, then every control digit is fixed outside for good. So only facts decide, and at most n of 2n digits become facts. If all w return, step 3 of the attack works again. With independent chance u of catching each, the attack on one record succeeds beyond guessing with chance at most u^w; a failed try costs the record its partner digit, so it can't be repeated.
- One witness for the *sum* of the controls isn't enough: two hidden digits in different places could still decide.
- **Price:** r·w half-known cells per decision, never to return. In a finite reversible world that stays inside, everything can come back: then only the cost of collecting counts, linear in r·w, times the chance of managing it.
- **What the law doesn't give by itself:** that witnesses are fresh, leave, and aren't the attacker's own. That is written in by hand.

## 5. Checks (exact, all unknown partner digits; sheet hashed first)
| check | result | control |
|---|---|---|
| reversible, q=2, agreement r=2..5, majority r=1,3,5 | yes, all states | - |
| attack, same r: answer right, record unchanged | all of 32 to 512 states | plain copy: record changed in half of them. Settings without a pivot: wrong answer in half (agreement), record kicked in half (majority) |
| all 254 non-constant rules for 3 controls | attack exact for 254 | without the shift in step 2: only 127 |
| q=3, agreement, r=2, 3: 6 contacts A | 729 and 2,187 states: no error, nothing changed | - |
| witnesses w=0..3 (r=3, joint witness, enough for *one* hidden digit): chance to name p when x is already read | one kept away: 1/2 | all returned, or w=0: 1 |
| majority r=3,5,7, up to (r-1)/2 foreign controls | never steered, foreign cells never kicked | - |
The 127 came out in the first run: I had forgotten rules that fire at 0. Theorem 2 now contains the shift.

## 6. By hand, and limits
- By hand: helpers with unknown uniform partner, pairing contacts, turns, free choice of cells for the places of the contact. This last freedom is what the attack lives on.
- Not covered: worlds without the way back (a copy can't be undone), without a turn for records, or with time limits; q not prime; attackers who can't set controls at all, but then they can't decide either.
- Theorem 4's fast growth in w comes from the chance of catching, not from the number of steps. Whether some lattice law makes witnesses leave by itself: open, not looked at.
## Verdict
**Can one law for all cells contain such a contact without losing the limit? For the class examined (section 3): no, if every cell can take every place and everything can be brought back. Only if each deciding digit leaves a trace that can't be collected completely, i.e. if it becomes a fact by deciding.** A number of copies *in the control places* never does this. Copies *left behind in the environment* do.
