# B, second stage
Own work, not criticised. Proofs in PROOFS2.md, exact check chk4.py. No Lean this time.

## 1. Where could NC0 come from?
NC0 = clause N ("looks like nothing" => is nothing) + clause T ("looks like a turn" => changes nothing besides; for turns this is C*).

| Attempt | Verdict | Label |
|---|---|---|
| (i) "every change can be noticed by some later joint use" | **Empty.** Further numbers are defined by influencing a later reading; numbers that never matter are removed. NC0 demands: noticed at once, without another contact | proof |
| (ii) devices built from cells and contacts, settings fixed by local readings | **Doesn't exclude covert laws.** It fixes which law acts, not when its effect shows. World: D's private quaternionic units at d=2, any number of cells: exp(theta J) leaves all joint readings alone and shows after a later contact | counterexample |
| (iii) IC + C1p + C2p | **No.** d=2 complex pairs read in the disc, any number of cells: clause T fails. d=2 with private quaternionic units: clause N fails too | counterexample |
| turns of a third cell cause nothing hidden (C*_3) + IC + mixtures | gives clause N for pairs, but excludes the real pair as well: more than NC0 | sufficiency, proof |

So at d=2 there is no way from composition and certainty to NC0. **At d=3 there is a partial one, UNEXPECTED:**

**Theorem CP (necessity).** A pair 12 with any further numbers, beside partners 3,4 (13,34,24 ordinary complex pairs), IC, overlapping laws, C1p also given results on the partners (C1p'). Then every law of 12 acts on products visibly as a completely positive map, at first order as a unitary one. This generalises D's E1 from improper laws to all, without strong symmetry.

**Hidden labels can be distilled.** Contact, exchange the two cells for fresh ones, read the old ones: with probability 1/2 the label is then known, and the "pure product" 00 behaves differently from a genuine one (probability 1 against 1/2). So C1p' excludes this label world **without C2p**. C1p for the pair by itself doesn't.

**Theorem M (sufficiency, conditional).** Add OP: procedures of the ordinary partners which do the same by the quantum rules do the same to pair 12. Then 12 has no further numbers, so C* and NC0 hold. Neither strong symmetry, C2p, C*half nor connectedness is used.
Proof idea: "doing nothing" is a real combination of "read, then replace by fresh products"; by C1p' every replacement leaves an exact product.

**Attack.** OP does the decisive work, and it's a no-covert condition itself, only for standard devices. I couldn't derive it from IC. The partners are assumed to be quantum already: the theorem says that a pair with hidden numbers can't live among complex qubits, not that the first qubits are quantum. It fails for d=2, as it must.

## 2. C1p+C2p+C*half, connected, without strong symmetry
**Undecided for a pair by itself**: neither proof nor counterexample. Excluded so far: uncorrelated labels, hidden mixed factors (Theorem P), hence also d=5 with SO(16). Remaining gap: a law group whose further numbers have only types with both cells non-trivial (or type (0,0)), with a body fixed by its readings. Beside quantum partners (d=3) Theorem M answers it, with OP.

## 3. Which condition excludes which world
X = excluded, – = survives, ? = open. HL: hidden label, full qubits, contact z1z2 YxY. Q3: quaternionic pair d=3. O16: d=5, SO(16). RP: real pair. SR: store/recall. QP: two exchangeable quantum pages.

| Condition | HL | Q3 | O16 | RP | SR | QP | Reasons |
|---|---|---|---|---|---|---|---|
| C* (pair) | X | X | X | – | – | – | types (1,0) in HL, Q3; (skew,skew) in O16; yxy unmoved in RP; turns touch the visible page only |
| B: C*half | X | X | – | – | – | – | types (1,0) in HL, Q3; none in the others |
| B: Scr | X | X | – | X | X | X | HL, Q3 as above; RP, SR, QP have numbers no turn moves |
| B: C1p+C2p | X | – | X | – | X | X | hidden alternatives in HL, SR, QP; O16 rank 4 instead of 1; Q3, RP rank-one projectors |
| B: C1p' beside quantum partners | X | ? | ? | ? | ? | ? | HL distilled; Q3 falls by Theorem CP (positivity), not by C1p' alone; others not worked out |
| C: H1, connected group | – | – | – | – | X | X | only the page exchange isn't connected to rest |
| C: k<d²+2d | X | – | X | – | X | X | k = 15, 12, 100, 1, 15, 15 against 15, 15, 35, 8, 15, 15 |
| C: NOTICE for all laws | – | – | – | – | X | X | exactly "one page" when C* holds (RP, SR, QP); HL, Q3, O16: an entangling law g makes some turn between g and undoing visible |
| D: C*_3 + IC | X | X | X | X | X | X | D3: a pair may have no further number at all |
| D: third cell (IC, overlap, probabilities >=0) | – | X | ? | – | – | – | Q3: -1/2; HL, SR, QP: realised by hidden quantum parts; O16 not examined |
| D: LL | – | – | – | – | – | – | laws keeping every b are turns in all six; it hits only d=2 with C or H |
| E: EO+OWN (with H1) | X | X | X | X | X | X | E-theorem 2: no further numbers; SR, QP fall by H1. Without H1 QP survives |
| E: AR+ACT | X | – | X | X | X | – | HL, SR: no visible action at first order; O16, RP: d≠3; QP acts as quantum on its page |
| K1: NC0 | X | X | X | – | X | X | HL, Q3, O16: turns move hidden numbers; SR, QP: covert turn of the stored page; RP: only scalars are covert |
(SR for d=3 with k=15. The entries for LL and NOTICE in O16 are quick paper arguments, least checked.)

**Reading.** Minimal pairs of conditions that leave only RP and the complex pair among these worlds: C*+H1; C1p+C2p with C*half; NC0 alone. NC0 is the only single condition here that removes all five others and keeps the real pair.

## Most valuable next step
Derive OP from IC and positivity, i.e. show that laws of ordinary pairs 13 and 24 can act on hidden numbers of 12 only as they act on visible ones. That would remove strong symmetry at d=3.
