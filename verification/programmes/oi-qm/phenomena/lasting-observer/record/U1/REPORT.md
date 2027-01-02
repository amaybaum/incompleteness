# U1. A one-bit memory whose errors leave, in the unchanged rounded rule
q = 2, Z³. d = probability that a written value is replaced by a random one (a flip with probability d/2). n = noisy cells. Bound = ln(24.5 n)/d', d' = −ln(1−d) (Y1).
"Wrong" = differs from the prepared background. Tags: [Lean], [proof], [finite], [numerical], [reading].

## 1. Answer
1. **Yes, with stated limits.** A bundle of four adjacent signal lines, H cells long, holds one bit: 0 = quiet, 1 = self-sustaining activity. Every cell of it that can ever be wrong is noisy. Nothing that leaves ever returns.
2. Its lifetime grows about **in proportion to n**, the bound only like ln n: T·d = 1.6, 2.6, 5.1, 10.0, 14.7, 20.3 for n = 184 … 2,104. It passes the bound near n = 1,100 and reaches 1.9 times the bound at n = 2,104, d = 10⁻⁶ [numerical].
3. Limits: the background is specially prepared in all space; the *quiet* cells between the lines are assumed free of errors; d must be small; bit 1 is numerical only. The lifetime stays finite at fixed d.
4. In plain stripes with **every** cell of a 4×4×2 box noisy, the bit outlives the bound about 3, 6 and 23 times at d = 0.002, 0.001, 0.0005 [numerical; one run of 64 each, bit 1 followed for 32,768 ticks at d = 0.001 only]. But there bit 1 also spreads into the clean outside, which then holds it too.
5. The memory works because it exports. It also **publishes its bit**: about 2 wrong cells per tick leave while the bit is 1, about 0.01 while it is 0 (H = 64, d = 10⁻⁵).

## 2. Results
| # | Statement | Tag | Weakest point |
|---|---|---|---|
| 1 | *Closed set.* Take any two-colouring g of the cells and a set of "live" cells. If every other cell has two like and two unlike neighbours that are not live, then all cells off the live set are exact for ever, whatever the live cells contain and whatever strikes them | [Lean] `closed`, `background` | the other cells must be error-free |
| 2 | *Outlet.* On an isolated line, empty at the start, every mark moves outwards one cell per tick, however its end is driven | [Lean] `outflow`, `load` | that the outer lanes obey this line law is [finite] |
| 3 | Such backgrounds exist in which signal lines **bend**, close into **rings**, cross over and fan out | [finite] SAT, checked in raw 3-D | specially prepared |
| 4 | Device: 2×2 adjacent lines over height H, led apart above and below into 8 isolated lanes; period 8×8 sideways, straight to infinity upwards and downwards | [finite], raw 3-D | – |
| 5 | Every single error leaves the clean device; longest stay 24, 80, 272 ticks for H = 8, 64, 256 | [finite], all cells | – |
| 6 | Bit 0 lives at least 4/(3 n² d² τ) ticks, τ = longest stay | [proof] | useful only for very small d |
| 7 | Bit 1 lives about 0.04 H/d ticks, H = 32 … 512 | [numerical] | no proof |
| 8 | Four different backgrounds agree: T1·d = 10.0, 11.5, 11.4, 13.7 at H = 256 | [numerical] | the last one also contains closed rings |
| 9 | Idealised slab L×L×2 of stripes, all cells noisy, with an absorbing outlet put in **by hand**: T = 2,176, 9,280, 30,592, 111,424, 382,784 for L = 4 … 64 at d = 0.001 (bound 6,661 … 12,203), about n^0.9 | [numerical] | **not the raw rule**; a dense slab cannot have isolated outlets (3.4) |

**Lifetimes** (64 worlds per run; time when fewer than 2/3 of the runs with bit 1 are read as 1; ± = spread of repeated runs)
| H | n | d | bit 1: T·d | bound·d | T/bound | bit 0 (more than 1/3 misread) |
|---|---|---|---|---|---|---|
| 32 | 184 | 1e-5 | 1.60 ± 0.05 | 8.4 | 0.19 | – |
| 64 | 312 | 1e-5 | 2.63 ± 0.30 | 8.9 | 0.29 | – |
| 128 | 568 | 1e-5 | 5.07 ± 0.42 | 9.5 | 0.53 | – |
| 256 | 1,080 | 1e-5 | 10.0 ± 0.6 | 10.2 | 0.98 | not in 30/d |
| 384 | 1,592 | 3e-6 | 14.7, 14.8, 15.7 | 10.6 | 1.4 | not in 24/d |
| 512 | 2,104 | 1e-6 | 20.3 (one run) | 10.9 | 1.87 | not in 25/d |

Reading rule, fixed beforehand: 1 if at least 10 % of the 2n slots of the device are wrong.
**Trade-off.** Bit 0 is lost when groups of errors start activity. Roughly, that rate grows like (dH)². So for each d there is a best H; at d = 10⁻³ and 10⁻⁴ I found no H that beats the bound (bit 1 fails first at H = 8, after 0.08 of the bound; bit 0 fails first at H = 128, after 150 ticks). Longer bundles need smaller d.

## 3. Statements and proofs
**3.1 Background.** X(t,r) = g(r) + ⌊t/2⌋ mod 2 solves the rule iff each cell has 2, 3 or 4 neighbours of the other colour. Stripes are one case. A cell with exactly two like neighbours passes signals along these two. If the line of such cells is isolated, its law is: a mark toggles iff one of its two line neighbours is wrong. The line may turn corners.
**3.2 Why the lifetime is honest.** By 1 only live cells matter; all live cells of the device are noisy. By 2 the lanes return nothing. So the outside does not store the bit *for the device*. The clean incoming lanes are what the bound's "prescribed outside" lacks.
**3.3 Bit 0** [proof]. Start clean. As long as no error strikes within τ ticks after another one, each finds a clean device and leaves (5). Then at most 4 slots are wrong, which reads 0. The chance of two hits within τ ticks up to time T is at most T·τ·(nd/2)². This is 1/3 at T = 4/(3 n² d² τ). ∎ So for each fixed device bit 0 beats the bound when d is small enough.
**3.4 A dense layer has no isolated outlets** [proof]. Suppose the straight lines fill a whole plane layer (all sideways neighbours unlike) and continue one cell further. There each cell again has four unlike neighbours beside it and one like below, so the only possible second like neighbour is the one above. The layer repeats for ever. ∎ For networks of lines that end in isolated lanes of *stripes*, the same step fixes all other columns layer by layer: no line can turn. That is why the device needs another background.
**3.5 Why bit 1 lives long** [numerical, reading]. Without errors the activity never stops. Errors kill single sources, and errors beside passing signals make new ones. Activity is lost mainly from the two ends (profile.log), hence T proportional to H.

## 4. The ladder
1. **NOT, repeated:** reached. With two lines per bit (one for 0, one for 1) NOT is an exchange of the two lines. It is passive and needs no supply. 20 of 20 random bits, raw rule [finite]. **OR, repeated:** not reached.
2. **Connections:** lines can be led round corners and across each other. I built no chain of gates.
3. **Repeated majority of three:** not reached. On stripes the four-lane vote always spoils itself: after a use with answer 1, three outgoing signals travel side by side and meet the next helper half-way. That is a new vote [finite, vote.cpp, spacing 8 to 32]. A gate whose four lanes separate was not found; the solver reports none for the boxes tried (up to 10×10).
4. **Recirculation:** reached in two ways. (a) A closed line of 12 cells keeps a signal circling, checked for 100 turns. (b) On plain stripes two of S1's endless readers facing each other act as half-mirrors. A signal goes back and forth between them, checked for 200 ticks, 9 of 18 placements. Both keep every error as well, so alone they are no better than a bare bit.
5. **Memory:** reached as in section 1. It uses no vote. The repair is collective.

## 5. Controls and corrections
* **Own error found by check.py.** My first set of device backgrounds was not exact far away; the solver condition stopped one layer too early. All those runs were discarded (search/invalid) and repeated. The new ones pass the raw 3-D test.
* Outlets held at the exact values instead of open: the bit is lost at once. Every run ends about 50 % wrong, and bit 0 fails after 2,000 to 3,000 ticks (H = 64, 256, d = 10⁻⁵). The open outlet does the work, as Y1's bound demands.
* Noise on the quiet cells of the device does disturb cells off the live set. The assumption in 1.3 is needed.
* The raw 3-D program and the fast program agree at all 14 test ticks.
* Two adjacent columns on stripes, two heights noisy: bit 1 dies after about 1/d. Not every geometry works.
* Random networks without a forced way out keep single errors for ever; discarded.

## 6. Resource account
| | Bundle | 4×4×2 box in stripes |
|---|---|---|
| Prepared | exact background in all space; for bit 1 a random filling of the device | stripes; random filling for bit 1 |
| Incoming | 8 clean lanes, one clean cell each per tick; no timed signals | clean stripes |
| Exported | bit 0: about two signals per error. Bit 1: about 2 wrong cells per tick, for ever | bit 1: activity growing along the columns |
| Finite operation | lanes about T cells long | same |
| Indefinite | not reached: finite lifetime at every d > 0 | bit 0 finite |
| Errors of the repair apparatus | included: there is no separate apparatus. Not included: quiet cells, lanes outside | all cells of the box included; outside clean |
| What the outside learns | the bit itself, within a short time | the bit itself |

## 7. Dynamics, preparation, assumption
Dynamics: conduction along lines, self-sustaining activity, export. Preparation: the pattern g, the clean lanes. Assumption: independent unbiased errors on live device cells only, reader knows tick and background.
[reading] For question B: here export of entropy and export of the bit occur together. Nothing here shows that they must.

## 8. Next step
1. Quiet cells: find a pattern in which an error on any cell of the device leaves. 2. Proof for bit 1, or a device with d² for both values. 3. A gate with separated lanes, then a chain of votes.

Files: Shield.lean, lean.log; check.py (32 s, check.log), wire.py, notgate.py, mkdev.py, fan5.py, gen.py, fan4.py, trace.py (backgrounds); D*.bg; life.cpp, lifew.cpp, net2.h, net3.h, single.cpp, cross.cpp, export.cpp, profile.cpp (bundle); domino.cpp, lamp.h (stripes), slabT.cpp (idealised slab), vote.cpp; batchA/B/C.log (tables), slabT_1e-3.log. search/ = failed or superseded searches. Compile: g++ -std=c++17 -O3 -march=native.
