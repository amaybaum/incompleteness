# PRINCIPLE (S1): can one principle replace the hand-made contact list?
## Answers first
1. **R as worded is ambiguous.** Read one way it allows the gentle contact b -> b+x. Read the other way (contacts keep the *bracket*, bare digits have bracket 0) it excludes it, and not by restating the ban: the exclusion
   follows from the rule for whole pairs alone (Theorem 1). But bracket contacts alone never turn anything about a pair into a fact. The one contact that does, splitting, breaks the rule.
2. **The bound claimed in question 2 is FALSE for R with all its contacts allowed.** No half of the record needs to return: a spare pair's half, or any arriving loose half, is enough (Theorem 3). It is true only if insiders never join two loose halves.
3. **No principle of the usual kind can work (Theorem 4).** If allowed contacts may be done one after another, a digit of a pair can become a fact, and facts can be copied without reaction, then the gentle contact is among the allowed ones.
   This covers every symmetry, conservation law, pairing or area rule. So the ban cannot be explained by WHICH contacts exist. It can only come from something having left BETWEEN contacts, or from facts that react when copied.
4. So R fails as the single principle. The best replacement, R1 below, has no line forbidding the gentle contact, but still needs four separate assumptions. The hand-made part is moved and made smaller, not removed.

## 1. The exact form
Digits mod a prime q. **Whole pair:** x and p in the same cell. **Bare digit:** its partner is not in the cell. Two readings of "every contact keeps the pairing":
- *Weak:* for each fixed value of the bare digits, the whole pairs move by a pairing-preserving map. Contains b -> b+x (K1's finding).
- *Strong (bracket):* the reaction of x is a shift of p and conversely; a bare digit has no reaction (bracket 0 with everything). Contacts carry shifts of whole pairs into shifts of whole pairs, keep the pairing value of two shifts, and change nothing else by it.
 Equivalent: **b' = g(b), z' = S_b z + t_b**, g any one-to-one map, S_b pairing-preserving. *Proof.* States with the same b differ by a shift, so after the contact they have the same bare digits: b'=g(b). The shift u becomes S_b u, additive in u and keeping the pairing. The converse is direct. QED
 Gentle contact: bracket of b with p is 0 before, that of b+x with p is 1. Excluded, together with every action of a whole pair on a bare digit. Facts may steer pairs.
**ALL 40320 one-to-one contacts of one pair and one bare bit** (principle.py, SHEET-3 hashed first): weak 9216, contains the gentle one; strong 1152, does not, and in none does the pair reach b.

**Theorem 1 (the strong form is not the ban written again, for linear contacts).** The linear contacts among present digits that keep the bracket are exactly what pairing-preserving contacts of WHOLE pairs do to the present digits, in the cases where the absent partners' values are not needed.
*Proof.* W = span of the present digits, with the pairing of the full space; its null part is spanned by the bare digits. A whole-pair map that needs no absent digit maps W onto W and keeps the pairing on W. Conversely every pairing-keeping one-to-one map of W extends to the full space (Witt's theorem). QED
 In words: b -> b+x would oblige p to change by the value of b's absent partner; that value is not there, so the contact cannot take place. Bits, exact: 720 whole maps give 24 restrictions = the 24 bracket-keeping maps; the gentle contact is in neither.
**What it does not give (each a separate assumption):**
- *Which reading.* "Absent partner: no reaction needed" (weak) or "reaction impossible, so no action" (strong). Theorem 1 favours the strong one, but copying a fact, b2 -> b2+b1, then drops a reaction that would fall on an absent partner. That is harmless only while the partner never returns.
- *Sameness of all values* (a shift of a whole pair before is a shift after). Without it the bracket rule breaks: O1's 4a for bits, my Theorem D for smooth cells (a pointer reads a step function without reaction). So a whole pair may not decide anything.
- *Pairing, not only area:* x2 -> x2+x1 alone keeps area and reads gently. *Exchange symmetry x<->p, locality, one-to-one, conservation:* too weak (Theorem 4). "Action = reaction" is the pairing rule for whole pairs; facts that steer pairs feel no reaction, so R is not a general action-reaction law.

**Splitting does not obey R.** It turns the bracket of x and p from 1 to 0; bracket-keeping contacts never do. Moreover:
**Theorem 2 (no splitting without joining).** For a one-to-one contact on finitely many local states, the gains and losses in the number of whole pairs, summed over all states, cancel. *Proof.* The contact permutes the states. QED So a law with splits has joins: loose halves become a whole pair somewhere.

## 2. The bound
**Theorem 3 (refutation, q prime).** Allowed: strong contacts, split, join of loose halves, loose digits usable as facts. Then one record pair, a bare known 0 and ONE arriving loose half h, unknown to all, give both digits; the record's halves never return and nothing is caught.
*Proof.* Copy h to a fact f. Join (0,h): a whole pair known in both parts. Gate x2 -> x2+x1, p1 -> p1-p2; pair 2 is (x1,h). Split it: x1 is a fact. Shift p1 by f: the record is as at the start. Turn it, split it: p1 is a fact. QED With n such halves all 2n digits.
 The same with no arrival: split a spare inside the laboratory, read both halves, rejoin them; or an insider elsewhere sends a known half. Exact, all values, bits: chance 1; control, h not read first: 1/2.
**Repaired bound (PROVED).** Strong contacts and splits; one half of every split leaves for good; no loose half ever arrives; known combinations at the start pair to zero, the rest uniform, independent of U. Then all insiders together hold in facts at most n of 2n digits, for any number of contacts, observers and clean facts.
*Proof.* Without arrivals no join happens. Fix a full history of facts: b'=g(b) and all S_b, t_b are then fixed, so the pairs run through one fixed linear arrangement. Each split shows the position of a different cell, which is not a pair afterwards. These positions pair to zero. Theorem E: dim J<=n and U uniform given them. QED
**Returns.** Each returned or readable arriving half gives at most one more digit: n+m (O1, JOINT, same argument). With chance c per split the loss is not gentle: a failed try costs nothing (O1's retry plan), so after about 1/c tries per record pair everything is read. Needed: c x (number of splits) << n; for ever c=0.

## 3. What still works under the repaired rule
| wanted | works? |
|---|---|
| facts, copying facts, any decision on facts (g arbitrary) | yes |
| a fact chooses the next question (S_b) | yes; every nonzero combination of the 2n digits can be asked |
| a protected digit becomes a fact | only by splitting. Under the strong rule alone b'=g(b): facts never learn anything about pairs |
| renewal | yes, given an endless stream of clean bare digits and half-known pairs along the row; not by the law itself |
| a whole pair decides something | no |

## 4. Why no better principle of this kind exists
**Theorem 4 (no-go).** Let a principle allow a set G of contacts on finitely many local states such that (i) two allowed contacts done one after the other are an allowed contact, (ii) some g in G writes a digit y of a pair into a fact b, all cells touched included, (iii) copying b to another fact c without any other change is in G. Then
"c -> c + (new value of b), nothing else changed" is in G: a gentle reading of y. *Proof.* Some power of g is its inverse (one-to-one, finite), so it is in G by (i). Do g, copy, inverse of g. The copy changes only c, which g does not touch. QED
So, with (ii) for every question, all 2n digits can be transcribed and the record is unharmed. Assumptions: finite, one-to-one, (i)-(iii).
*Reach.* Commuting with a symmetry, keeping a quantity, a pairing, an area, being one-to-one or local: all pass from two contacts to their succession, so (i) holds. **Hence none of them, alone or together, can allow (ii), (iii) and forbid the gentle contact.**
*For our own laws:* split, copy, split back IS the gentle contact, exact for all whole pairs (principle.py). Control, another mover in between: the record is restored in only 8 of 24 cases. In the wind, joint and stripped laws the gentle contact was thus never truly absent; it is out of reach because the mover has gone before the inverse can be done.
*Ways out, all used in this round:* not (iii): copying reacts (O1's first law). Not (ii): facts never learn (blind world). Not (i): contacts take time and something leaves meanwhile (wind, joint, stripped). Or infinitely many local states.
**Smallest failure of R:** Theorem 3: one record pair, one bare 0, one loose half.
**Next best, R1:** (a) one contact per step; (b) contacts keep the bracket and treat all values of a whole pair alike; (c) sole exception: a half may pass to or from a passing carrier, which moves on at top speed; (d) start: nobody ahead of the carriers, none arriving loaded. No line forbids the gentle contact, and the repaired bound holds.
 By hand remain (c) as sole exception, the word "alike", the one-step rule (Theorem 4 shows it is essential, not cosmetic) and the start. An observer who prepares a mirror or a box around the contact ends the protection.
**Verdict.** R renames part of the ban and explains part of it (Theorem 1). The open question changes: not "why is there no gentle contact?" but "why does making a copyable fact always send something off, faster than it can be turned back?" No principle about contacts alone can answer that.

## Open / by hand
Open: whether a law of motion forces (c), e.g. an energy price for a whole pair without its carrier; the no-go for infinitely many local states; Theorem 1 for nonlinear contacts. By hand: prime q, pairs, rows and movers as in S2's law. Not used: quantum theory (such brackets are known from mechanics; from memory).
