# W5. The counting law for endless words, and a device that keeps and uses
Rounded rule, q = 2, unchanged. Stripes, source E, up signals on column (0,1), down signals on (0,0). One parity half of these two columns is one line u.
Tags: [Lean], [proof], [finite], [numerical], [reading]. (U) universal, (T) typical, (C) construction, (O) open.

## 1. Answer
1. **The counting law is proved for all pairs of words, finite or endless, with signals at least 4 cells apart** [Lean]. Source height = downs arrived − ups arrived. The whole field has a closed formula.
2. **A device that takes in, keeps and uses, for ever, is proved** [Lean]: at fixed ticks one fixed cell shows (new bit AND previous bit). The source never leaves heights 0 to 2 at reading times. It works in any world outside its rod of 12 columns.
3. The price is visible: the old bit leaves the device only if a copy of it is sent in from the other side. The words then leave in the outgoing trains.
4. All this needs exact cells: an endless exact rod and exact signals. Nothing here is robust against errors in the rod.

## 2. Results
| # | Result | Tag | Weakest point |
|---|---|---|---|
| 1 | Closed field `light F G` of E with any two words solves the line rule at every cell and tick | (C) [Lean] `line_law` | spacing ≥ 4 and the right class |
| 2 | Every finite or endless sequence of odd depths ≥ 5 (even heights ≥ 4 for downs) with distances ≥ 4 is such a word | [Lean] `any_up`, `any_down` | spacing 2 is not covered |
| 3 | At tick 3n+d the source cell stands at j − i and is wrong; i = F(n−j), j = G(n−i) are the arrivals so far | (C) [Lean] `height` | two solutions i, j during a simultaneous arrival |
| 4 | N ups, M downs in slots ≤ K: from tick 3(K+N+M)+5r+3 on, the field within r cells of M − N is the lone source moved by M − N. So the trains show the count mod 3 | (C) [Lean] `after`, `lone_eq`; any world outside: `count_any_world` | finite words |
| 5 | Keep and use: at tick 3Qj+10 the cell at height 3 is wrong iff x_j = x_(j−1) = 1, for every endless word x, every Q ≥ 4, every j ≥ 1, any world outside | (C) [Lean] `keep_and`, `keep_and_any_world` | the word must be supplied twice |
| 6 | Same in the raw rule in 3-D, outside and beyond both ends random: all 64 words of 6 bits (Q = 4, 5, 8), 64 random words of 12 bits | [finite] own program | one seed |
| 7 | Erasing: with N = M the source is back at height 0. The train above then depends only on the up word, the train below only on the down word, and each shows its word completely | near field [Lean] `after`; trains [finite] 63 + 63 words of 6 slots | trains not formalized |
| 8 | Contact-cell gate with E as the held input: answers (new bit AND count condition mod 3) once, for counts −6 to 6; repeated use fails | [finite], negative | one geometry only |

## 3. The structure and the proof
**Change of variables.** Give every cell a value h, the height it would have for the lone source. The lone field is: wrong iff h = 0, or h > 0 and h ≡ t (mod 3), or h < 0 and h + t ≡ 1 (mod 3).
A signal that has met the train is a *wall*: one extra cell with a repeated value. In the variable h a wall moves freely.
An up wall stays 2 ticks at each value h ≤ 0 and 1 tick at each value above. A down wall is the mirror image. Each crossing of an up and a down wall delays both by exactly 3 ticks.
All clocks are multiples of 3. Hence i = F(n−j), j = G(n+h−i), where t = 2h+3n+d (h ≤ 0) or h+1+3n+d (h ≥ 1), 0 ≤ d ≤ 2. The cell of value h stands at h − i + j.
**Free coordinates.** F(n) = number of up signals in slots ≤ n. Slot n used means depth 2n+2F(n)−1; slot n of a down word means height 2n+2G(n)−2. Any set of slots ≥ 2 is allowed. These are exactly the words with distances ≥ 4.
**Proof.** (a) Each cell has at most one description: value cell, inserted cell, or cell not yet reached by a front (`Cell.unique`). (b) If a cell has a description at tick t ≥ 2, its two neighbours and the cell itself one tick before and after have one, and the five lights obey the rule (`step`).
This is a case tree with 183 leaves. It was found by a program from samples; each leaf is proved for all values by `omega`. (c) So all cells are described, starting from one cell. (d) Slices 0 to 2 are checked directly. ∎
**Keep and use.** Bit m of x comes from above at height 4+2Qm. The same bit comes from below at depth 2Q+7+2Qm, that is after the next bit was read. At reading time j the source stands at s = x_(j−1) + x_j.
The cell at height 3 has value 3 − s, and it is wrong iff s = 2. Reading does not touch the source. Q is free, so a bit can be held as long as wanted. ∎

**Assumptions, can they be dropped?**
- Class of the signals (odd depth, even height): no. The other class moves the source by 2 (seen for one signal).
- Distances ≥ 4: for counting apparently not needed (W2: distance 2, all 16,777,216 words with 12 places per side). My formula does not cover distance 2.
- Exact ring: no (control). World outside: nothing assumed, only values 0 or 1. Endless rod: needed for endless time.
- Q ≥ 4: Q = 3 fails (control). Copy from below: needed (control).

## 4. Controls, negative results
- check.py (4 s): field of another word, no source, no copy, copy in the other class, one random ring column, Q = 3: all fail as they must.
- First formula without the 3-tick delay was wrong at each crossing. First guesses for the crossing cell were wrong at h = 1. Both were found by comparison with the stepped line.
- Contact gate (search/g1.py, g2.py): new bit on two side lanes, E as third input. One reading is right. Where count ≠ 0 the reading itself changes the counter's columns. After two answers an echo runs beside a later signal and causes false answers.
- Only this one contact geometry was tried. "None found in this class", no impossibility.

## 5. Resource account (keep and use, per bit, 3Q ticks, Q ≥ 4)
| Preparation | source of 3 cells; ring of 10 exact columns and 2 inner ones, 24 cells per tick and direction (two slices); each bit twice |
|---|---|
| Kept | one bit, as position, for as long as Q says |
| Exported | the word twice, as gaps in the two trains |
| Repair | none. One wrong or missing copy shifts the position for ever and spoils all later answers |

## 6. Dynamics, preparation, assumption
Dynamics: counting, free walls, the delay of 3, AND as "sum = 2 mod 3", the reading. Preparation: rod, source, both words in step. Assumption: none on the outside.
**Goal 3** [reading]: the observer can empty its memory. It needs a matching signal from the other side, so somebody must still have the value. What leaves is not destroyed: both words run away at one cell per tick in opposite trains. This holds for this device; it is no statement on all devices.

## 7. Open, next step
(O) 1. Let the device itself send the copy back in, so that no helper must keep it. 2. Distance 2: many walls at one place. 3. Several sources in one rod, for more than one kept bit. 4. Trains as records in Lean (follows from the closed field). 5. Errors inside the rod.

Lean: 16 files, 5 minutes, no sorry; axioms only propext, Classical.choice, Quot.sound. The scripts in search/ are raw exploration; some need lang.py of W2.
Files: check.py, check.log; cells.py (closed field), gate.py (raw rule, 64 worlds at once); tree.py, tree.pkl, gen.py, head.txt (case tree and Lean generator); lean/ (Field, StepOut, StepMid0-7, Step, Law, Use, Rod new; Copies, Line2 copied unchanged), lean.sh, lean.log; search/ (exploration).
