# U2. Repeated AND for words of any length
Rounded rule, q = 2, unchanged. Gate = Y3's six wrong cells on stripes, two lanes, contact cell (−1,1,0). Q = ticks between two bits of a stream.
Tags: [Lean], [proof], [finite], [numerical], [reading].

## 1. Answer
**PROVED.** Y3's gate forms a_j AND b_j for every pair of endless words, with no isolation hypothesis [Lean, `and_all_words`].
It holds for every even Q ≥ 4, not only for Q ≥ 20. Q = 4 is the smallest: Q = 2 fails. With odd Q every second bit is not read.
The same holds for S1's endless reader [Lean, `read_all_words`]. No counterexample to argument 3.3 of Y3 was found; its bound 20 is far from sharp.
The proof assumes exact cells and an endless rod. It says nothing about errors in the gate.

## 2. Results
| # | Statement | Tag | Weakest point |
|---|---|---|---|
| 1 | All endless words a, b, all even Q ≥ 4, all even first arrivals ≥ 2: the raw rule holds at every cell and tick. The contact cell is wrong exactly at the ticks t₁ + jQ + 2N(j) + 1 with a_j = b_j = 1. N(j) = earlier answers 1 | [Lean] `Endless.and_all_words` | exact preparation of two slices |
| 2 | The same with stripes only in the rod −3 ≤ x ≤ 3, −1 ≤ y ≤ 3 and zeros outside | [Lean], second part of the same theorem | rod endless along z |
| 3 | Endless reader: bit j is read at t₁ + jQ + 2(ones before j), at no other tick is the contact cell wrong; also in S1's rod | [Lean] `Reader.read_all_words` | – |
| 4 | Lane rule (Rule 54 with one special cell): explicit field for all words | [Lean] `Word.lane_all` | – |
| 5 | Q = 2 fails: words 01 and 11 give no answer | [finite] | – |
| 6 | Odd Q: the contact cell shows the AND of bits 0, 2, 4, … only. The other bits pass unread | [finite] 500 pairs; reason below | – |
| 7 | Y3's failure at Q = 8 (205 of 1,024) is a failure of the test "nothing else within 6 cells". All 1,024 answers are right. I count the same 205 pairs | [finite] | – |
| 8 | Smallest distance between two signals of one lane running the same way: Q − 2 cells for Q = 6 … 20 | [numerical], hill climbing, words up to 200 bits | not proved; at Q = 4 my detector misses signals 2 apart |
| 9 | The streams need not share a clock: gaps ≥ 4 ticks inside each lane, independent even arrival ticks. The contact fires exactly for equal nominal arrival | [finite] all 7,921 pairs over 9 places; 180 random pairs of 400 ticks | not in Lean |
| 10 | One signal added or removed in one lane changes at most that answer. If it does, later answers come 2 ticks earlier or later | [Lean], from 1, since a and b are arbitrary | only errors that are again clean signals |

## 3. Statement and proof
**Theorem 1.** Let q ≥ 2, p ≥ 1 be integers, a, b : ℕ → {0,1}. On slice 0 signal j of lane (−2,1) stands at height −2(p+jq), on slice 1 one higher, present iff a_j = 1. Lane (−1,2) is the mirror image with b. Add the six source cells. Put N(j) = number of i < j with a_i = b_i = 1 and T_j = 2(p + jq + N(j)). Then the field of Gate.lean solves the raw rule everywhere and for ever. At slice T_j the lane cells at height 0 are a_j and b_j. At T_j + 1 the contact cell is a_j AND b_j. At T_j + 3 it is blank. It is wrong at no other slice. (Q = 2q, t₁ = 2p.)
**Proof.**
1. Use u = (n−z)/2, v = (n+z)/2. The lane rule becomes s(u+1,v+1) = s(u,v) xor (s(u+1,v) or s(u,v+1)). At the contact cell, while it is wrong, "or" becomes "and".
2. Explicit field, A(j) = ones of the own word before j, c = a AND b:
   signal j after passing the echoes of the bits before k: u = p + jq + N(k);
   echo of bit k after passing the signals between k and j: v = p + kq + N(k) + 1 + A(j) − A(k+1).
   They cross where both hold. Each crossing shifts both by one step of u or v. That is the delay of 2 ticks.
3. *Locality* (`s_loc`, `s_loc4`). In the surroundings of the crossing (j,k) no other signal or echo is present. The surroundings are written out with explicit bounds.
4. *Cover* (`cover`, `cover4`). Every 2×2 square of (u,v) with a wrong cell lies in such surroundings. For q = 2 there is one more kind of square, directly behind a crossing (`Post`). It is checked by itself.
5. So the lane rule reduces to one crossing (`cross`) and one meeting at the contact cell (`emit`).
6. Induction over slices (`run_eq`): the lanes and the contact cell of Gate.lean are this field. While the contact cell is wrong, each lane has a wrong cell beside it at height ±1. This is the condition `Shield` of Gate.lean, so the raw rule follows from Y3's `eternal_gate` and `rod_exact`. ∎
q ≥ 3 is proved in Word.lean, q = 2 in Word4.lean and Cover4.lean. All theorems use only propext, Classical.choice, Quot.sound.
**Odd Q** [proof]. Cells of a lane with n+z even and with n+z odd never influence each other. The held cell (0,1,0) is wrong only at even slices. A signal that arrives at an odd slice finds two wrong neighbours of the contact cell at most, and nothing fires. The even-numbered bits have distance 2Q.
**Assumptions, can they be dropped?** Even first arrival: no (control fails). Q ≥ 4: no. Equal period of both lanes: apparently yes (result 9). Endless rod: no, a finite rod decays from its ends (S1). Exact six cells: no (control; Y3: 21 % of nearby single flips spoil the gate).

## 4. Controls and negative results
- check.py (3 s): raw rule in 3-D, own program. Both lanes agree with the formula of Word.lean at every cell and slice for Q = 4, 6, 8. All short words and random ones are right at Q = 4, 6, 20.
- Failing controls: formula without the delay; one source cell removed; odd arrival tick; Q = 2.
- lanes.py: all pairs of 5 bits and random pairs of 200 bits, every even Q from 4 to 20. climb.py: per Q all ones, bursts after long zeros, zeros after bursts, hill climbing on the smallest distance; 639 word pairs, none wrong.
- Two signals of one lane only 2 ticks apart spoil the answers (60 of 60 random streams).

## 5. Resource account
| | |
|---|---|
| Preparation | six cells; stripes in an endless rod of 35 columns; both words as signals on two slices; even common arrival |
| Incoming | two signals per bit at most, no helper |
| Exported | both words unchanged in content; 2 echoes per answer 1, back through the incoming lanes; source trains (4 signals per 6 ticks) |
| Time per use | 4 ticks, plus 2 per answer 1 |
| Kept inside | nothing; the contact cell is blank after 2 ticks |
| Finite / indefinite | n uses need a rod in proportion to nQ; endless use needs an endless rod |
| Errors of the gate itself | **not covered.** The theorem is about exact cells. No repair |
[reading] For part B: the answers leave as echoes and as the delay of later signals. The gate does not store them. This gate does not show that such export is necessary.

## 6. Dynamics, preparation, assumption
Dynamics: AND, reset, echo, the common delay of both lanes, stability of the order for any length. Preparation: rod, six cells, lanes, arrival in step. Assumption: no error at any cell.

## 7. The generic checker, and next step
`python3 gatecheck.py spec.json [short-word length] [random words] [length]`. The JSON names background, marks, lane columns, directions, contact cell, period, phase and the wanted function (AND, OR, XOR). The delay law is given or measured from the words 1 and 11. It runs the raw rule in 3-D, tests that the background is itself a solution, and reports wrong words, smallest gap and whether other columns depend on the words. It allows a contact offset and one constant delay per earlier answer 1; other delay laws need an edit. A signal is a lone mover. I have not seen OI-repeated-AND.py.
Next: (a) result 9 in Lean; it matters when the output of one gate, with its data-dependent delay, feeds a second one. (b) The checker on the other team's file. (c) Nothing here protects the source; that is the open part of question A.

Files: Word, Word4, Cover4, Endless, Reader (.lean, new); Copies, Gate, GateRod, Eternal, Rod (.lean, unchanged copies); lean.sh, env.sh, lean.log; check.py, check.log; gatecheck.py; lanes.py; climb.py, climb.log; async.py, async.log.
