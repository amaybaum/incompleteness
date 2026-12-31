# W8. Is a life of 1/ρ a limit for a device that takes in news?
Raw rounded rule, q = 2, no noise added. ρ = share of wrong cells in each start slice, **everywhere: seeds, way and readers too**. Nothing is assumed clean. (U) universal, (T) typical, (C) construction, (O) open. Rules fixed before the runs: RULES.txt.
## 1. Answer
1. **1/ρ is not a limit of the rule.** It is the reach of news carried by *single marks*. News carried by a *front* goes much further [numerical].
2. Background zeros. Bit 1 = a block of random cells of side about 1/√ρ. Bit 0 = no block. The active region grows into the calm zeros with speed about 3.5·√ρ. Largest run: ρ = 0.002, way 625 cells (ten times the reach 1/(8ρ) of a mark), arrival between ticks 4,000 and 4,500 = 8 to 9 times 1/ρ. No error-free ring, no clean channel.
3. **The wrong cells carry the news.** With ρ = 0 the front does not advance by a single layer [Lean]. Wrong cells on the way are the nuclei for each new layer.
4. The limit is now self-ignition of the calm region, at a distance of order exp(0.36/√ρ) [fit]. The bit is taken in once and stays. Each place can be used only once.
5. Open: a finite device at a fixed place that takes in *many* new bits for longer than about 1/ρ without a clean channel.
## 2. Results
| # | Result | Kind, tag | Weakest point |
|---|---|---|---|
| 1 | Clean zeros: a seed of any size and content stays in its box for ever; a flat front never advances | (U) for this background [Lean `seed_never_grows`, `flat_front_stands`] | clean outside |
| 2 | Dirty zeros: flat front moves at 3.0 to 3.8·√ρ, for ρ = 0.004 to 0.000125 | (T) [numerical, three worlds each] | no proof; boxes with periodic sides |
| 3 | A finite random seed grows if its side is above about 0.55 to 0.7/√ρ | (T) [numerical] | three densities |
| 4 | Finite seed, full 3-D box, way 10/(8ρ) | (T) [numerical] | ρ = 0.002: one world with seed, one without; ρ = 0.004: only 8 of 10, my own rule F1 asked for 9 |
| 5 | Eight readers take eight random bits, all dirty; all 32 bits right from tick 600 to 1,100 = 1.2 to 2.2/ρ | (C) [numerical] | then fires of neighbours arrive |
| 6 | AND by timing: two fronts fill the corner between them three times faster than one front does | (C) [numerical, two programs] | right only in a time window |
| 7 | Many lines with single marks: reach grows only like ln m/ρ | model of independent lines [proof] | independence of the lines assumed |
**Speed** (256³, z = 50 to 200)
| ρ | 0.004 | 0.002 | 0.001 | 0.0005 | 0.00025 | 0.000125 |
|---|---|---|---|---|---|---|
| cells per tick | 0.19 | 0.14 | 0.11 | 0.084 | 0.057 | 0.041 |
| divided by √ρ | 3.0 | 3.2 | 3.4 | 3.7 | 3.6 | 3.7 |

**Size of the seed** (share of worlds whose reader at 70 cells becomes active)
| ρ = 0.004 | side 6: 1/20 | 10: 14/20 | 14, 18, 24: 20/20 | none: 0/20 |
|---|---|---|---|---|
| ρ = 0.002 | 10: 4/16 | 16: 15/16 | 22, 28, 36: 16/16 | none: 0/16 |
| ρ = 0.001 | 12, 16: 0/12 | 20: 4/12 | 26: 12/12 | – |

**Self-ignition without seed**: half of the boxes burn at ρ ≈ 0.0075 (64³), 0.0065 (128³), about 0.0053 (256³).
**Long way, periodic sides 128 × 128** (a wide flat seed, not a finite one): ρ = 0.002, way 625: 10 of 10 worlds arrive by tick 4,500 (9/ρ); without seed 10 of 10 stay quiet for 9,000 ticks. ρ = 0.001, way 1,250: 3 of 3 arrive by tick 12,500 (12.5/ρ); without seed 3 of 3 stay quiet for 24,000. So F1 holds at 0.002 in this geometry.
**Long way, full box** 1,344³, ρ = 0.002, seed 28³: reach 152, 296, 440, 584 at ticks 1,000, 2,000, 3,000, 4,000. No active block of 16³ cells anywhere outside the fire at any reading. A second world without seed had no active block at ticks 1,500, 3,000 and 4,500.
704³, ρ = 0.004, seed 16³, way 312: 8 of 10 readers active at ticks 1,600 to 1,700. In the other two, activity reached the walls first, probably by self-ignition elsewhere. The fit gives a horizon of only about 300 cells at this density. So F1 fails at 0.004 and the gain needs smaller ρ.
## 3. Statements and proofs
**3.1 One half of the world.** For cells of one parity class, s(r) = X(t,r) at the ticks of its parity. Even and odd cells are updated in turn: s(r) changes iff 2, 3 or 4 neighbours are 1. A wrong cell in zeros is a single 1 that stays. So errors of calm cells neither run nor heal; they stand still.
**3.2 No growth without dirt** [Lean]. A cell outside a box (or half-space) has at most one neighbour in it. Its sum is at most 1, so it does not toggle. The law inside the box is not needed (`stays`).
**3.3 Why √ρ** [reading]. A cell on a flat face sees one active neighbour. If one more 1 stands beside it, it can toggle. From there the new layer spreads along its own edge without help. Nuclei have density about ρ, so a layer is complete after a time of order 1/√ρ. The same picture gives the critical seed: a face of side a needs ρa² of order 1.
**3.4 Bit 0.** W2 section 3.4 proves that no fire starts within T ticks for T ≤ exp(c/√ρ), except with small chance (independent wrong cells). This is the proof for the quiet side. The numerical constant is about 0.36 to 0.40 for the logarithm of the box side.
**3.5 Lines with single marks.** Let a signal arrive with chance p = e^(−8ρD) (W4, D2), m independent lines, false signals ignored. All m are lost with chance (1−p)^m ≥ e^(−mp/(1−p)). For an error ≤ ε one needs m ≥ ln(1/ε)·(1−p)/p. So D ≤ about ln(m/ln(1/ε))/(8ρ). A majority vote fails already at D = ln 2/(8ρ); a lower threshold gains the logarithm. With false signals (chance f per line) one needs m·p² above about f, so D ≈ ln(m/f)/(16ρ). Copies without repair cost e^(8ρD) lines. In stripes the background itself has melted at ρT ≈ 1 to 2 (LO/U5, X12), which ends this route.
**3.6 Two kinds of media** [reading]. If a single wrong cell runs, signals can be small, but errors at rate ρ look like signals. If a single wrong cell stands still, errors do not add up, but only a large signal moves. Every calm background tolerates one wrong neighbour at most: the toggling range 2, 3, 4 is three wide, the resting range is 5, 6, 0, 1.
## 4. Controls and negative results
- Raw rule on two full slices (numpy) against the fast program: equal in 163,840 cells after 300 ticks. ρ = 0: no motion (Lean, raw run). No seed: reader quiet.
- **Diagonal layers (three ones at every cell) are a worse medium.** They ignite by themselves even at ρ = 0.001 within 500 ticks in a box 128 × 128 × 256; zeros do not within 20,000 ticks (128 × 128 × 512). They cannot serve as walls either: a zero tube inside them burns even at ρ = 0, since its corners are no exact solution.
- So I found no tube that isolates channels. Channels must be kept apart by distance. None found in this class.
- An OR is trivial (two seeds, one reader). The AND has a window: depth 24, ρ = 0.001: both 6/6 at tick 80, one alone 0/6 until tick 200, 6/6 from 280.
- Not shown: how a device sets off a front from a small signal; a second message through a burnt region; an active reader inside the world. Here the reader is the outside question "at least 25 % ones in 10³ cells?".
- I did not search repair on the way in stripes. A cell there is restored if three more side neighbours than z neighbours are wrong; the edge of a finite bundle does not have them [reading].
## 5. Resource account
| | Ring device (W2, X12) | Front |
|---|---|---|
| Preparation for life T, per bit | 48 to 140 **exact** cells per tick | calm region of side about 7·√ρ·T with errors at density ρ, so about 340·ρ^1.5·T³ cells |
| Bit itself | one signal | (0.7 to 1/√ρ)³ random cells; for bit 1 nothing about them need be known |
| Protection of helpers | ring | none needed; helpers are as dirty as all else |
| Repair | none | front passes round defects |
| Renewal | exact layers from both ends | none; the place is spent |
| N bits | N signals in one channel | N places, or one place and a date: arrival at way 312 is within ±50 ticks |
| Reach at density ρ | about 1/(8ρ) if the channel is dirty | about exp(0.36/√ρ): 300 at 0.004, 3,000 at 0.002, 90,000 at 0.001 [extrapolated] |
## 6. Dynamics, preparation, assumption
Dynamics: growth, speed, permanent record of the arrival. Preparation: calm order in the whole region, seeds. Assumption: independent wrong cells.
**On "safety and news exclude each other"** (W2, X12): not a law. A calm region is safe *and* lets large news through. What it does not do here is remain usable afterwards. A better sentence: in the tested worlds, either the channel is renewed by exact order, or each arrival spends calm order.
## 7. Next step
(O) 1. A front that leaves calm order behind (a pulse), so that a second bit can follow. This decides about a fixed device. 2. Proof of growth for large seeds. 3. A small signal that sets off a front. 4. More worlds at ρ ≤ 0.002 and way ≥ 10/(8ρ).

Files: half.h (fast rule), front.cpp, seed.cpp, device.cpp, big.cpp, bgfront.cpp (layers), cross.cpp, check.py + check.log (7 s; LEAN optional), Front.lean + lean.log; speed.sh, ignite.sh, queue.sh; logs speed, seeds, ignite, tube, layers, and, device, far, big, big0. Build: g++ -std=c++17 -O3 -march=native. Computing about 35 minutes.
