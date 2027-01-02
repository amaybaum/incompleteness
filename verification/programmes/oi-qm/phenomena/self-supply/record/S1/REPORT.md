# S1. Can an observer keep itself supplied?

Rounded rule, q = 2, unchanged. Mark = cell that differs from the stripes (⌊t/2⌋+x+y) mod 2. Slices are numbered 0, 1, 2, …
Tags: [Lean], [proof] on paper, [finite], [numerical], [reading].

## 1. Answer
**Yes for reading and copying, on a regular background.** Three wrong cells on stripes make an eternal source. It reads an arbitrary unknown column of cells for ever, acts on a target cell and is never disturbed. No timed supply line is prepared [Lean].
The background is needed only in a rod of 5×5 columns in otherwise empty space, and that rod is endless [Lean]. The device does not use the rod up. But a finite rod decays from its ends, one cell per tick, with or without a device [finite].
**Not reached:** repeated logic with two fresh unknown inputs. One majority vote works with a helper supplied by the source. Repeated AND worked for at most three uses. Self-repair was not reached either.

## 2. Results
| # | Statement | Tag | Weakest point |
|---|---|---|---|
| 1 | Start: wrong cells (0,0,0) on slice 0, (0,2,−1) and (1,1,1) on slice 1, and *any* content of column (2,2) on both slices. The formula in section 3 solves the raw rule at all cells and ticks | [Lean] `eternal_reader`, `start` | stripes must be exact |
| 2 | At every even tick n ≥ 2 the contact cell (1,2,0) is toggled by the raw value of the lane cell: F(n+1) = F(n−1) xor L(n) | [Lean] `reads` | with dense data F is a running parity, not a fresh reading |
| 3 | Outside lane and contact cell nothing ever depends on the lane. The source repeats every 4 ticks | [Lean] `source_untouched`, `periodic` | – |
| 4 | One isolated bit a (mover present or not): the contact cell shows a one tick later, is blank again two ticks after that, and the lane then holds two copies of a. One goes on up, one runs down | [Lean] `one_use` | 0 is "no mover": no positive sign of a use |
| 5 | Infinite messages, one bit every Q ticks: each bit is used once and copied once; later bits come 2 ticks late per earlier 1 | [proof] for Q ≥ 20, [finite] all 1,024 words of 10 bits at Q = 4 | the induction over all bits is not in Lean |
| 6 | All this holds with stripes only in −1 ≤ x, y ≤ 3 and zeros outside | [Lean] `rod_exact` | endless along z |
| 7 | 2k+1 such rods, gaps of at least 2k+3 empty columns: any k cell errors at any ticks leave k+1 readers exact for ever | [proof] | each rod needs its own copy of the input; the majority is taken outside |
| 8 | Majority of three unknown movers. The fourth signal comes from the source, not from a prepared line | [finite] | one use; the meeting must be timed |
| 9 | Repeated AND of two fresh streams: one, two, three uses found, no device passed the six-use test | [finite] | 129 placements with 3- and 4-mark sources, 597 with 5 marks; spacing 24, six test words each |

## 3. Exact form and proofs
**The source** (slice n, height z):
* (0,0): two movers at z = ±(n−2). They leave. (0,1): one cell, height 0, wrong at every odd n ≥ 3.
* (0,2): z < 0 with 4 | z+n and z+n ≥ 0; z > 0 with n−z ≡ 2 mod 4 and z ≤ n−2; z = 0 at even n ≥ 2. (1,1): the same with z → −z.
* So two cells are held wrong at height 0 on all even slices, and one mover leaves in each of two columns and both directions every 4 ticks.

**Why it reads.** The empty column (1,2) lies between (0,2), (1,1) and the lane (2,2). An empty cell fires only if three side neighbours are wrong. The two helpers are wrong together only at height 0. There the lane decides.
**Why the source does not notice.** When the contact cell is wrong, each neighbouring cell of the source already has as many wrong neighbours above and below as it needs. One more wrong side neighbour changes nothing (Lean lemma `train`).
**Long messages (5).** Lane movers meet only echoes of earlier bits. An isolated crossing delays both by 2 cells ([Lean] `crossing`). With Q ≥ 20 at most two echoes lie between neighbouring bits, so gaps stay ≥ 16. All meetings are isolated and at least 7 cells from the contact height. A bit that is ahead has met at least as many echoes, and the gap to the next one shrinks by at most 4 cells for a while. So the order is kept. The j-th bit arrives after 2·(ones before it) extra ticks. ∎
**Rods (6, 7).** A rod cell with m rod neighbours sees 2a + m(1−a) ones, a its z-neighbours' value. For m = 2, 3, 4 this lies in 2..4. An empty cell sees at most one rod column. For 7: put a rectangle around everything that is not empty and join two rectangles if some empty cell touches both. Outside the rectangles nothing starts, since each empty cell sees at most one of them. k errors join pieces over at most 2k+1 empty columns. So no two rods are joined, and at most k rods share a rectangle with an error. ∎

**Limits.**
* *Finite body in quiet space* [proof, uses the known confinement]. It stays in its box of V cells and nothing arrives from outside. It has at most 4^V states, so no unlimited supply of fresh inputs exists for it.
* *Exact return needs export* [proof]. If n unknown bits have been used and the box is back in one and the same state, all 2^n histories must differ outside, because the rule is reversible. Here the lane carries them away. Used information is not destroyed.
* *Finite rod* [proof + finite]. For a rod of half length H the light cone guarantees about H ticks. In the raw rule the middle is disturbed at tick H+1 for H = 10, 20, 40. The three cells do not cause this decay; it was measured without them. So the needed rod grows in proportion to the working time.

## 4. Controls and negative results
* check.py uses the raw rule in 3-D and its own copy of the formula. Leaving out any one of the three wrong cells: nothing is read. Empty lane: contact stays blank.
* Two wrong cells do not suffice in a 3×3×4 box on the two start slices: all 630 pairs leave.
* **One extra wrong cell.** 660 flips near the running device (5×6 columns, 11 heights, 4 ticks; a 12-bit message): 417 without effect, 48 only delay later uses by up to 4 ticks, 195 (30 %) spoil later uses. In the thin rod 33 of 60 random flips spoil it. The source does not heal itself. Changes in the lane alone never hurt the source, but they change the message.
* Second lane (1,3) at the same contact cell: with arbitrary data the source is destroyed.
* Search for a source that accepts *two* or three arbitrary lanes: none among about 9,000 sources with 4 to 8 marks (random sample, 40 runs of 600 ticks each). A shorter test had shown ten candidates. All failed the longer one.
* Why repeated logic fails: every 1 sends an echo back along its own lane. It delays later inputs by 2 cells, and the delay depends on earlier data. The helper then has the wrong phase. A copier without echo in the input lane was not found.
* An apparent echo-free copier with period 60 was an error of mine: the test mover had been put in above the source. Discarded.
* Spacing 2 is too tight for messages.

## 5. Resource account
| | Eternal reader | Majority, one use | Copy gate of #2143 (K3) |
|---|---|---|---|
| Wrong cells prepared | 3 | 3 | none |
| Timed helper signals prepared | **0** | **0** | 2 per use |
| Background | 25 columns, endless; two slices; period 4, no information in it | stripes, larger rod | stripes |
| Correlations used | positions of the three cells relative to each other and to the lane; phase to the stripes | the same, and meeting time and height of the inputs | meeting time and height |
| Signals in | the unknown bit; nothing else | three unknown movers | bit + 2 helpers |
| Signals out | the bit itself, one echo per 1; for ever 4 movers per 4 ticks | the inputs, partners, a longer burst for some inputs | bit, copies, partners |
| Ticks per use | 4 between ones is enough | about 10 | 3 |
| Temporary store | contact cell, blank after 2 ticks | contact cell | – |
| Left near the device | nothing | – | nothing |
| One extra error | 30 % of near flips spoil it | not tested | not tested here |
* **Finite operation:** n uses need a rod length proportional to n. **Indefinite:** one initial state of the device serves every n. What grows is the part of the rod that carries outgoing movers (one cell per tick on each side), and with it the exported record.
* Recycling: the contact cell and the two held cells are used again without limit. The emitted movers are not.
* Record: the observer itself keeps nothing. The uses are recorded only in the two exported copies. A record kept in a finite box is bounded by its size.
* Available and usable: a reader of the whole lane has the message. The device turns exactly one raw lane cell per even tick into its target.

## 6. Dynamics and preparation
| From the dynamics | From preparation |
|---|---|
| clock, helpers, renewal every 4 ticks, reset of the contact cell, copy, export | a regular rod on two slices; three cells; a lane beside the source |

Nothing here shows how a rod arises by itself. The message must come as movers on the lane, with spacing ≥ 4.
[reading] So the supply need not be a list of prepared signals. A regular background without information is enough. But it must be there, and endless for endless operation. For copying one unknown bit per use this gives no restriction by kind. Ordinary classical copying goes on for ever.

## 7. Next step
1. Induction over all bits in Lean (result 5).
2. A source with a held cell standing away from its own streams, so that two arbitrary lanes can meet there. That would give AND and majority for ever, and with them possibly repair. Decision rule: 600 ticks with random data in both lanes, source unchanged.
3. Can the end of a rod be closed so that it does not decay?

Files: Eternal.lean, Rod.lean, Copies.lean (from K3), lean.sh, lean.log; check.py, check.log (5 s); ca.py, long.py, allwords.py (messages), rob.py (extra error), maj2.py, maj3.py, and2.py, andrep.cpp (gates; -O3), src.cpp, gsearch.cpp (-DNN=9), scat3.cpp, pairs.cpp, core.h, core2.h, block.py.
