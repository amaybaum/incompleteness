# BUILD: law RC extended so that it repairs
## Results first
1. **Yes, it can be built, in two ways. Each has its own price.** Both: one-to-one, two-particle contacts, a shift of ONE cell at an unknown place is noticed, repaired and its trace carried off, any number of cycles, late question exact, at most n of 2n digits ever become facts. PROVED below.
2. **Law RAIL** keeps RC's strong promise: insiders may know and prepare everything except the contents of the code cells. Price: the code itself is written into the law (five cells hooked for ever, a rider that adds one fixed digit combination per cell and shows its sum only if all five were unread).
3. **Law KICK** has no code in the law, only general contacts. Price: the wish "whatever insiders prepare" must be narrowed: nobody may know both digits of any pair, and the digit in every token must be unknown to all. With known digits the limit breaks (control).
4. No wish on the card has to be given up in RAIL. But it shows that the wishes are compatible; it explains nothing. RC's other promise, "at most n in two separate places, hidden contents included", is lost in RAIL (see Limits).
5. Repair fails if two cells are shifted between two cycles (control: 49 of 60 wrong), or if a messenger, probe or the repair itself is disturbed (not covered).

## The code (q=3; known, not mine)
Cells 1..5 with digits (x_j,p_j). Four combined digits S_1..S_4 = pairings with the cyclic shifts of X Z Z^-1 X^-1 1. They pair to zero with each other. The 40 single shifts give 40 different non-zero values of (S_1..S_4) (checked by the program). Protected pair: X = sum x_j, P = sum p_j; both pair to zero with every S_k. A block holds one such pair.

## Law RAIL: complete list of contacts
Particles: *code cell* (label j, x, p, whole-number counter m, one place for a rider; hooked to j-1 and j+1 for ever; these hooks never open or close). *Messenger* (kind k=1..4, digit h, number f of unread cells passed). *Token* (direction w, digit d, whole-number counter t). *Fact particle* (four digits r, a visible mode).
A cell is **unread** if m=0; then no rule but A2, A3, A5 looks at x,p. If m is not 0, x and p are facts. h is a fact only if f=0 or f=5.
- **A1 board:** messenger with f=0 at the empty place of cell 1 goes on board. With f not 0: nothing.
- **A2 ride:** every step each rider goes along the hook from j to j+1 (from 5 it leaves). On arrival (cell 1 included): if m=0, h += the kind-k combination of (x_j,p_j) and f += 1; if m is not 0, nothing. No kick on the cell.
- **A3 ask:** token meets cell: if t=0, the pair is turned so that x becomes the asked combination (x, p, x+p or x+2p), then p and d change places and m += 1. In every case t += 1.
- **A4 facts:** a fact particle meets a messenger with f=5: r_k += h (mode +) or r_k -= h (mode -). Any one-to-one rule among facts may be added.
- **A5 shift:** a fact particle meets cell j: (x_j,p_j) -= table_j(r), the single shift that r stands for, or 0. A disturber: (x_j,p_j) += (a,b), its own two digits. All other meetings: nothing (pushes as in RC may be added).
**One-to-one (PROVED).** A2: undo by subtracting (kind, cell and m are unchanged, so it is known whether something was added), then step back; a rider at cell 1 with f put back to 0 has just boarded. A3: t'=1 says an exchange took place; then m-1, exchange back, turn back. A4, A5: the added amount is carried by the unchanged partner. ALL CASES (local, counters -3..3): 5292 of 5292 and 5400 of 5400 different images.
 (My first version let a token do nothing to a read cell; that is NOT one-to-one. The counter m repairs it.)
**Start conditions.** For n blocks: all cells m=0; S_k known, say 0; all other digits of the contents uniform (so 6 free digits per block: 2 protected, 4 spare) and independent of everything else. Bodies contain the labels 1..5 once each. Everything else is arbitrary and known: tokens, messengers, places, plans, disturbers. Disturbing amounts may be unknown but must not depend on the contents.
**Theorem 1 (PROVED).** V = all facts ever, everybody's together. Then H(U|V) >= n digits, for every plan, also one that depends on facts.
*Proof.* Until it is read, a cell holds its start digits plus shifts that don't depend on contents. A shown h with f=5 has added all five cells of ONE block (hooks) while each was unread, so it is S_k plus known or independent things. A read cell shows one combination f_j of its own start digits; the partner goes into a token with t=1, which never acts again, and
 m never returns to 0, so the cell never counts in a sum again. Riders with f=1..4 never show h, never board again. So for a fixed history V fixes linear combinations in F+S only, F spanned by one f_j per cell. Different cells pair to zero, so F pairs to zero. U lives on S^o/S (what pairs to zero with S, modulo S), of dimension 2n.
 (F+S) & S^o = (F & S^o)+S; modulo S it still pairs to zero, so its dimension is at most n. Contents are uniform on the solutions, so at least n digits of U stay uniform. QED

## Law KICK: complete list
Pairs (fact digit c, x, p), all of one kind, code cells and probes alike; tokens as above.
- **B1 gate**, chosen by facts: x_a += (al x_b + be p_b), x_b += be p_a, p_b -= al p_a. **B2** turn x->p, p->-x of one pair, chosen by facts. **B3 show:** token with t=0: c += x, p and d change places; always t += 1. **B4** any one-to-one rule on facts. **B5** shift of a pair by facts; the disturber as above.
**One-to-one:** B1 keeps the shown combination of b and p_a, so subtract; ALL 324 local cases. The rest as above.
**Start conditions.** Contents as in RAIL. Every other pair: at most combinations that pair to zero are known (e.g. x known, p uniform, unknown to ALL); every token digit uniform and unknown to ALL; all independent.
**Theorem 2 (PROVED, by Theorem J of N6/O1/JOINT.md).** At most n digits of U become facts. Here known at the start = S and the probes' x; these pair to zero with each other and with U, which is all that proof uses. Spent digits never return because t never returns to 0. Disturbances only add amounts independent of U.

## One cycle and its bill
**RAIL:** four messengers (one of each kind, f=0, h=0) ride one after another: 9 steps. Fact particle collects (S_1..S_4), meets the shifted cell, takes the shift out, then meets the messengers again in mode - and is clean for the next cycle.
**KICK:** one probe (x=0) goes through the five cells with B1 and is shown by a token, four times. The probe kicks the block by a multiple of S_k's own direction, which changes neither the S's nor X,P. After each showing x is set back to 0 by its own fact; its p is now the token's old unknown digit: **the probe is ready again**.
| per cycle and block | RAIL | KICK |
|---|---|---|
| used up | 4 fresh messengers (f=0, known digit) | 4 fresh tokens (t=0, digit unknown to all), 4 clean fact digits |
| carried off | 4 digits: which cell, how much. They are facts and may be kept or read | the same 4 fact digits, and 4 spent token digits |
| kept and used again | fact particle, code cells | probe, code cells |
| contacts | 20 ride additions, 8 with facts, 1 shift | 16 gates (each combination uses four cells), 4 tokens, 1 shift, resets |
**Late question (both):** five fresh tokens, one per cell, the same direction for all; the sum of the five facts is X, P, X+P or X+2P, exactly (one of these, chosen late). This uses the block up. Do a cycle right before. Neither law makes fresh messengers, tokens or blocks: endless work needs an endless ordered supply from the start.

## Tests (law.py, t.py; sheet hashed first)
| test | result |
|---|---|
| ALL 729 contents x (40 shifts + none), one cycle | RAIL: all ten digits restored and late answer right, 29889 of 29889. KICK: S back to 0 and all four late answers right, 29889 of 29889 |
| 60 blocks x 200 cycles, random single shift each cycle, then a late question (CALCULATED) | wrong: RAIL 0, KICK 0 |
| CONTROL two shifts per cycle, 3 cycles | wrong: 49 and 44 of 60 |
| limit RAIL, ALL 4^5 ways of asking the five cells, plain counting | always exactly 3 of 9 values of U left |
| limit RAIL, 150 plans that depend on what is seen (ride, board, ask, shift; 45 steps), each on ALL 729 contents, plain counting | 9 left in 64 plans, 3 left in 86, never fewer |
| CONTROL RAIL: messengers also count read cells / cells of two bodies mixed in one ride / spare digits of the contents known | U fully known (1 value left) in all three |
| limit KICK, 400 random plans, 60 contacts, two probes (CALCULATED, linear algebra) | 0 or 1 digit, never 2 |
| CONTROL KICK: probe and token digits known | both digits in 223 of 400 |
Places and flights of the particles were NOT simulated: the programs choose who meets whom. For the limit this only gives insiders more freedom.

## Limits, and what is by hand
- RAIL by hand: which combinations a messenger adds; f=5 as the condition for showing; permanent hooks and labels; no kick on the cell; both counters; everything RC has by hand. It is a gentle reading allowed for exactly the four combinations that say nothing about U. A ride between two particles really looks at a rider sitting on a hooked row; the row carries the identity "same block".
- RAIL, hidden copies: a rider with f=1..4 carries a hidden sum that the cells hold too. So "whatever two separate places hold is at most n" is false there for hidden contents; no rule ever shows such sums. For KICK I did not check the two-places statement.
- KICK by hand: general pairing-keeping gates, the token counter. The unknown digits are a condition on the whole world and for all time; each known one can cost up to one digit.
- Counters are unlimited whole numbers. With counters mod T the proofs hold only until a spent token or a read cell comes back to 0, not before T further meetings.
- One block, one shift per cycle at rest. Shifts during a ride, faulty messengers, noise at a rate: not treated. Hidden contents that influence the disturber: excluded by assumption.
- A block must be prepared with S known and the rest unknown; how it comes about is not shown. Two equal preparations defeat the limit, as in RC. No quantum law used; the code is borrowed from that field, its use here is linear algebra mod 3.
