# Can exported information come back? (Investigator C1)

Rule throughout, unless a line says otherwise: the rounded cubic rule X' = (R(sum of six neighbours) - X_old) mod q, R(m) = floor((m+1)/3).
"Content of V" = the two consecutive slices on the sites of V. "Vacuum" = all sites outside V independent and uniform on both slices.

## 1. Answer in five lines

1. Yes, in the plain vacuum and without any device. The linear rule forbids it (SM §4.1.2). The rounded rule does not.
2. Sharpest case (q=2, d=3): a mark in a 2x2x2 cube is gone from the cube's content for two steps, exactly. After the third step the two marks give laws at distance 0.534.
3. A native device at q=8 also does it. A bit leaves, the region returns exactly to its initial state, one added oscillator sends the bit back, and the next decision becomes b1 AND b0. The third reading is right and all resets are exact.
4. A finite reversible observer always has at least N-M of N bits hidden. Which bits is free. One particular bit stays hidden for ever if the observer's inflow is completely used up by fresh readings. One spare inflow bit is enough to break this.
5. So "something is always hidden" follows from finite capacity. "This fact is hidden for ever" needs a further property, which OI would have to derive.

## 2. Results

| # | Statement | Status |
|---|---|---|
| A | One site, d=3, vacuum: the older record changes the law of the next value. Largest distance 0.28, 0.23, 0.17, 0.20, 0.21, 0.21 for q=2..7. So the content is not a Markov chain | [finite] q=2 exact integers. q=3..7 exact formula evaluated in floating point |
| B | q=2, d=3, cube 2x2x2: distance between two contents after 1, 2, 3 steps is 0, 0, 18336854655/2^35 = 0.5337 | [proof] for the two zeros, [finite] exact integers for the third |
| C | q=2, d=3, every V inside x<=0 that contains a half-ball of radius 3, of any size: the mark is absent for two steps, then returns with certainty whenever a visible herald occurs | [Lean] `Return.lean`. Herald probability 1/32: [proof] |
| D | q=6, d=3, every finite V of any shape: the parity at a surface site is erased exactly and returns with correlation -330530544/(3*6^19) = -1.8e-7 | [proof] plus [finite] for the number |
| E | q=8 device: readings b0, b1 AND b0, b2, three exact resets, all 8 words, axial and full 3-D | [finite] |
| F | Capacity, trade and free choice of the hidden set | [Lean] `Trade.lean` |
| G | Saturated port: a bit that has left never returns. Sharp: one spare bit allows return | [Lean] `Trade.lean` |

## 3. Precise statements and proofs

### 3.0 The vacuum is stationary [proof]
For fixed b the map a -> R(sum b) - a mod q is a bijection of each site's value. So (a,b) -> (b, next) carries independent uniform values to independent uniform values.
Any two consecutive slices may therefore be taken as the independent uniform coordinates. This is used below.

### 3.1 Result A: one site
Let x_t be the value at the site and x_t(n) its neighbours. Then x_{t+1} + x_{t-1} = R(sum x_t(n)), x_{t-1} + x_{t-3} = R(sum x_{t-2}(n)) and
x_t(n) + x_{t-2}(n) = R(x_{t-1} + five other values), all mod q.
Given x_{t-1}, the older value x_{t-3} says something about sum x_{t-2}(n), hence about sum x_t(n), hence about x_{t+1}.
A linear rule with a unit coefficient loses this, because one uniform neighbour makes the sum uniform. R does not.
In d=3 the 12 sites shared by two neighbours are summed exactly.
- q=2, present value 0: the counts of (older,next) = 00, 01, 10, 11 are 1615324, 2054692, 2054692, 11052508, out of 2^24.
  So P(next=0) is 0.440 after older value 0 and 0.157 after older value 1.
- The average distance is about 0.06 and the conditional information about 0.017 bit for q=4..7. It does not fade with q in the tested range.
- d=1, q=2: the largest distance is 1. d=2, q=2: 0.39.

### 3.2 Result B: the cube
Take the four corners of even x+y+z on the older slice (E) and the four odd corners on the newer slice (O). The other spacetime parity never interacts with these.
Compare E = (1,0,0,0), O = 0 with E = (0,1,1,1), O = 0.

*Zero after steps 1 and 2.* Each even corner has three inside neighbours (all 0) and three outside neighbours of its own.
Let s in 0..3 be the outside sum. The parity of R(s) is 0,0,1,1, so replacing s by 3-s changes it.
Use slices 1 and 2 as coordinates. Flip slice 1 at the 12 outside neighbours of the even corners and leave slice 2 alone. This is an involution of the environment.
It complements the four marks and leaves slices 1, 2 and 3 on the cube as they were. So the whole record of steps 1 and 2 has the same law for both contents.

*Return at step 3.* The flipped outside cells enter the even corners again. The exact count over 2^48 cases gives the number in the table.
A guess from the step-3 content alone is right with probability 0.767. The same test with the linear rule stays at the sampling noise. The theorem of SM §4.1.2 gives exactly 0.

### 3.3 Result C: any size [Lean]
p = (0,0,0) is a surface site of V in {x<=0}, n = (1,0,0) its outside neighbour. The sites of the half-ball other than p have a fixed content
(`Content` in the file: slice 1 is 1 at (-1,0,0); slice 0 is 1 at (0,+-2,0) and (0,0,+-2); the other listed values are 0). The mark is m = x_0(p).
- `hidden`: for every environment there is a partner environment with mark 1-m, the same other content, and the same contents of {x<=0} after steps 1 and 2.
  `partner_partner`: the pairing is an involution, so equal weights go to equal weights.
- `returned`: if x_3 = 0 at the four sites (0,+-1,0), (0,0,+-1), then x_4(p) = m, for every environment.
- `herald_occurs`: this happens for both marks.

*Why.* Slice 2 at p is u+m, with u = x_1(n). The herald forces u+m = 0 and slice 2 = 0 at the four neighbours of n next to V. Then n holds u = m at slice 3 and passes it on.
*Probability [proof].* The herald holds exactly if x_2(p) = 0 and four independent uniform outside values are 0, so it has probability 1/2 * 1/16.
The laws at step 3 therefore differ by at least 1/32, although they were equal at steps 1 and 2.

**Consequence [proof].** Let G(k) be the transition matrix of the content of V over k steps. Two of its inputs agree in G(1) and G(2) and differ in G(3).
So no matrix L gives G(3) = L G(2). The process is P-indivisible for a cube, and for arbitrarily large boxes with a flat face.

### 3.4 Result D: any shape at q=6
Let p in V have a neighbour outside V, and take (x_0, x_1) as uniform coordinates. The parity of R(i+s) is balanced over s = 0..5 for every i. So, given slice 1 everywhere and slice 0 on V, the parity of
x_{-1}(p) = R(S_0) - x_1(p) is a fair coin. The contents of V after steps 1 and 2 depend only on slice 1 and slice 0 on V, so they carry nothing about it.
Later S_2 = W - S_0 mod 6, with W = sum over neighbours n of R(S_1(n)). Hence E[(-1)^(x_3(p)+x_{-1}(p))] = E[c(W)], where c = (1, 1/3, -1/3, -1, -1/3, 1/3) for W = 0..5.
This number does not depend on V. It is -35/162 in d=1 and the tiny value in the table for d=3. It is not zero, so the content of V is not Markov. The laws for even and odd parity agree after steps 1 and 2 and differ after step 3.

### 3.5 Result E: the return device at q=8
*Coordinates of `search/renewal.md`:* transverse period 4, displacement about 3, walls at +-72, pulses P_c.
Region = layers |w| <= 100. Reading = raw value at (0,0,72), 660 ticks after a round starts. Rounds start at 0, 9280, 14484.

| Supply on the two initial slices | Lags |
|---|---|
| Walls +-72 and probe | as in renewal.md, lag 0 |
| Data from the left (one / zero adds 204) | 310, 9594, 14690 |
| Clean-up from the left | 2634, 10812, 11980, 12684 |
| From the right | 310, 2278 (first round), 14768 (third round) |
| **Mirror: one oscillator at layer 1535, one tick out of phase** | r(t-1) |

There is no balancing pulse for the second round. The returning output of round one takes its place.

| Tick | Event |
|---:|---|
| 660 | the region reads b0 |
| 9280 | both slices of the region equal the initial ones. The state is the same for b0 = 0 and 1: the bit is not there |
| 9940 | the region reads **b1 AND b0** |
| 14484 | exact reset again, for all four values of (b0,b1) |
| 15144, 16112 | the region reads b2 correctly, and a third exact reset follows |

With b1 = 1 the second reading is b0: full recall. With b0 = 0 that reading does not show b1. This is the trade law at work. The region is reset, so by reversibility b1 is still outside.
*Mechanism.* The mirror reflects right-going pulses of this phase and lets the needed left-going pulse pass. The echo has the wrong phase. Crossing one fixed right-going pulse (the output of the first clean-up) corrects it.
Two pulses of lags C (right-going) and D (left-going) cross with shifts fixed by C-D mod 6: 0 gives (+26,+26), 2 gives (-4,0), 4 gives (0,-4) [finite].

### 3.6 Results F and G: trade law and permanence [Lean]
- `known_le`, `hidden_ge`: if a content set of size at most 2^M determines the bits in K for all 2^N words, then |K| <= M. At least N-M bits are hidden at every time.
- `exterior_keeps`: if the world map is injective, some content leaves at least 2^(N-M) different exterior states. The facts are elsewhere, not destroyed.
- `trade`: a full observer (|K| = M) that gains a bit outside K loses one inside K.
- `choose`: for every choice of M cells, some rearrangement of the store shows exactly these. No particular bit is out of reach for reasons of counting or reversibility.
- `saturated`, `no_return`: let the new content be F(content, inflow). Let every fresh symbol be readable from the new content for every old content, and let there be no more inflow symbols than fresh symbols.
  Then the new content is a function of the old content and the fresh symbol. Two histories that agree inside at one time, and read the same afterwards, agree inside for ever.
- `spare_bit`: with one more inflow bit, every fresh bit can be read and an arbitrary old bit let in.

*Growing records.* With one new independent bit per round, at least t-M bits are hidden after t rounds. This grows without bound. The identity of the hidden bits stays free unless the port is saturated.

## 4. Controls and negative results
- **No mirror:** the second reading is 1 for every word. It does not depend on b0, and the region is not reset.
- **Mirror replaced by an ordinary pulse with a fixed bit r:** the readings are b0, b1 AND r, b2, with exact resets.
- **Mirror moved by two layers:** the dependence on b0 and the reset are both lost. The device needs exact registration.
- **Without clean-up** a returned zero spoils the reset. Among right-hand lags 202..618 only 310 restores the region alone. No fixed right-hand lag serves for both bit values.
- **Simpler designs failed.** With an ordinary two-way mirror, the outputs left traces modulo 6 that shifted the third round's supplies. About 70 clean-up sets were checked for this and none worked. Hence the one-way mirror.
- **The idle region has period 848, not 1628.** My first design used 1628 and failed. The round length and the idle period must be kept apart.
- **Size at larger q is small for erased marks.** At q=8, one cube corner, I found no return of an erased mark above the noise of 0.003 [numerical]. The strong revival (0.53) is a q=2 effect. The memory of result A is not: it stays near 6 % on average.
- **The organisation of the observer matters.** At q=2, d=3 the distance between the two single-site laws only falls: 0.56, 0.51, 0.43, 0.39, ... [numerical]. The cube in the same vacuum shows the revival. "Not Markov" does not by itself give "P-indivisible".

## 5. Assumptions and resources left
- Results A to D assume independent uniform surroundings and a content prepared independently of them. Small-amplitude or structured vacua are not covered. Result D is computed for q=6 in d=1 and d=3 only.
- Result C needs the prescribed content near p. Result B needs O = 0 (or O = 1).
- The device uses 10 prepared pulses, one mirror, two walls and a probe, all on the initial slices. Timing, spacing and the read-out are supplied from outside.
- The device is periodic across the axis: infinite planes, or a 4x4 torus. It is **not finite in all three directions**. Only three rounds are shown. No autonomous choice to call a bit back is built.
- The word "port" in result G is abstract. I have not shown which lattice observers have a saturated port.

## 6. What this means
**For OI.** The two OI rules differ in a testable way. Under the linear rule the content of a convex region in the uniform vacuum is Markov. Under the rounded rule information does flow back, already at the third step, and the reduced process can be P-indivisible without any prepared surroundings.
If memory is to be the source of quantum-like behaviour, the rounded rule supplies it in the most typical vacuum and the linear rule does not. P-indivisibility is only one ingredient. Nothing here derives quantum theory.

**Necessary conditions, in the form asked.**
1. If an observer has at most 2^M contents, the world is reversible, and N independent facts are recorded in the world, then at every time at least N-M of them are inaccessible to it. OI must derive a finite capacity and a growing number of independent facts.
2. If in addition every inflow symbol is used by a fresh independent reading, each fact that has left is inaccessible for ever. OI must derive this saturation. Under the rounded rule the vacuum alone does not give it (results B to D).
3. Without saturation, permanence of a particular fact cannot be claimed from capacity and reversibility. `choose` and the device are counterexamples.

**Comparison with "knowledge balance".** Toy models postulate that an observer knows at most as much as he lacks. Here the bound is a capacity, not a balance. It equals one half only when N = 2M. It gives no complementary questions and no interference. The common point is only that gaining one fact can force the loss of another.

**For the other investigations.** A receiver that must be secure against echoes needs a condition on its surroundings. An exact local reset is no proof that the bit has gone for good. A return path can be built without damaging later readings, but its phase has to be corrected modulo 4 and 6.

## 7. Best next step
Decide which natural observers have a saturated port under the rounded rule. In concrete terms: for a large box V in the uniform vacuum, compute the information per surface site that returns after k steps, and see whether it can be made zero by any fresh-reading duty. A zero gives permanence. A positive rate shows that OI's hidden sector is never fully hidden.
Second: make the mirror finite in the transverse directions.

## Files
`check.py` (all computations, about 25 s, ends "all as expected"; `--lean` adds the Lean files), `Return.lean` (core), `Trade.lean` (Mathlib), `exact1.cpp`, `exact3.cpp`, `cube.py`, `cubemc.py`, `erase3.py`, `core.py`, `dev.py`, `loop.py`, `full.py` (device), `raw3d.cpp`, `run3d.py`. `explore/` holds search scripts. They were moved there and are not maintained; the numbers marked [numerical] come from them.
