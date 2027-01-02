# B: half-known surroundings and the rounded rule

## 1. Answer
COPY-1's restriction does not survive. In the rounded rule, q=2, with exactly one known slot in every apparatus cell (H), the complete state (p,c) of a cell is copied into two disjoint pairs of cells, exactly, as raw values, at every tick T >= 2.
The smallest failure of the restriction needs one tick and one excited known slot. The additive rule fails with the same apparatus.
So half-knowledge alone does not limit copying of non-commuting functions. COPY-1's limit needs half-knowledge AND a symmetric (additive) back action.
What survives: copying costs known slots, for every function alike. A cell cannot keep its own complete state in place for two ticks under (H).
I found no way for the dynamics to produce (H) from quiet surroundings and bounded noise; bounded noise never leaves its box.

## 2. Results (q=2 and Z^3 unless said otherwise)
| # | Result | Tag | Weakest point |
|---|---|---|---|
| 1 | One tick, (H) everywhere: S holds (p,c); a disjoint neighbour holds c | [finite], hand proof | the law must have the right known slot in 11 places near S |
| 2 | Tick 2, a row of six cells: {0,1} and {-1,2} both hold (p,c) | [finite] all 2^5 fillings | quiet known surroundings outside the row; row 4 gives it under (H) everywhere |
| 3 | Row of six is the shortest quiet row with full/full; none for rows of 3, 4 (12 ticks), 5 (8 ticks), boxes 2x2 (12), 3x2 (8) | [finite] all (H) laws, ticks, parts, any decoder | closed rows and boxes only; six cells to tick 4 only |
| 4 | Rail law: at every tick T>=2 two disjoint pairs hold (p,c), for every filling of all unknown slots | [Lean] `complete_state_broadcast`, `law_exists` | the copies move at one cell per tick; T ticks use about 2T excited slots |
| 5 | Fan-out: at tick 11, 14 cells hold c (or its complement) and 9 hold p, on opposite sides: nine disjoint copies of (p,c); 10 excited slots per side in the plan | copies of c: three-valued run, valid for every noise [finite]; both together: 48 random fillings [numerical] | gone at tick 18; no permanent store found |
| 6 | Additive control: same carriers, all (H) laws: 0 non-commuting pairs | [finite] | agrees with COPY-1, nothing new |
| 7 | q=3: S holds (p,c), a disjoint neighbour holds [c>=1], one tick, (H). Impossible in the additive rule | [finite], hand proof | the pointer gets only part of c |
| 8 | q=3: two different complete lines in disjoint parts, under pure (H), on an abstract path of five cells (tick 3) | [finite] | this path is not closed in Z^3. In Z^3 my examples also use fully known quiet cells, so they do not test (H) |
| 9 | Snapshot law (ALL newer slots known, all older uniform): no non-constant function is broadcast at ticks 1, 2 | [proof] | exact copying only; tick 3 also negative on all 7 small carriers [finite]; later ticks sometimes positive |
| 10 | Snapshot law, approximate: both parts guess (p,c) with mean success up to 0.68, 0.75, 0.81 on three small carriers; additive never above 0.50; chance 0.25 | [finite] for the laws sampled | 4 to 60 sampled laws, carriers of 6 to 9 cells, two of them tori, one a cube in quiet surroundings |
| 11 | No known slots at all: nothing is copied, for any rule that is onto | [Lean] `no_copy_without_known_slots` | trivial once stated; it is about ignorance |
| 12 | m disjoint copies of f need at least (m-1)H(f) of known capital, which the dynamics conserves | [proof], finite closed carrier | classical counting, same price for every f |
| 13 | A quiet half-space, and the outside of any box, stays quiet whatever happens on the other side | [Lean] half-space; [proof] box | q=2 only |
| 14 | A quiet box of side L in a random sea: known cells are gone by about tick L (additive: about L/2); both slots are lost together | [numerical] L=12, 20, 28 | 64 samples, one run each |

## 3. Statements and proofs
F(m)=1 iff m in {2,3,4}. A cell r obeys X(t+1,r)=F(sum of neighbours) xor X(t-1,r).

**Mechanism.** F is flat on {0,1} and on {2,3,4}. A pointer y with known older slot has a random newer slot, and pushes noise back onto S. If the other neighbours of S have known newer slots with sum 0, the total is 0 or 1 and the push is lost. The pointer itself has known neighbours with sum 1. So it toggles iff c=1. Coupling S->y is on, y->S is off. In the additive rule both directions are always equal; that symmetry is what COPY-1 uses.

**One tick (result 1).** Newer slots known: 0 in five neighbours of S, 1 in a=(2,0,0), 0 in the other four neighbours of y=(1,0,0). y: older slot 0, newer random. Then at tick 1: S=(c,p), y=(random,c). Every other slot is irrelevant.

**Six cells (result 2).** Positions -2..3, S=0. Known: older(-2)=1, newer(-1)=0, older(1)=0, newer(2)=1, older(3)=1. At tick 2: cell 1 older = c, cell 0 older = p; cell 2 newer = not c, cell -1 newer = p.

**Rail law (result 4).** The slots split into two parity worlds that never meet. c lives in one, p in the other. For x>=1 the slots of the c-world are known, for x<=0 those of the p-world. So every cell except S has exactly one known slot. One excited cell stands beside each axis cell (k,0,0), turning with k mod 4, so no cell sees two of them. Lean: for every filling of the unknown slots, c is at (k,0,0) at tick k and p at (-k,0,0) at tick k+1. Noise cannot overtake the signal. At tick T one pair is read in the older slots, {(T-1,0,0),(-(T-2),0,0)}, the other in the newer slots, {(T,0,0),(-(T-1),0,0)}.

**In-place limit.** Under (H) on its six neighbours, S alone does not fix (p,c) at tick 2. Each neighbour is random either at tick 0 or at tick 1, so at one of them at least three are free. A sum with three free bits always crosses a step of F [Lean `three_free_bits`]. The two worlds are independent, so p or c is then masked. [proof] The state can move away and be copied; it cannot rest at S.

**Snapshot law (result 9).** Of two disjoint parts one misses S. At tick 1 the newer slot of every other cell is masked by its own random older slot. At tick 2 that part sees those masked slots, and X(2,y)=known xor F(X(1,S)+s) for neighbours y of S. With positive chance all s=0; then F=0 for both values of p. For all four (p,c) the same view can occur. So only constants are fixed.

**No known slots (result 11).** Mix two worlds: take part P from one and the rest from the other. The mixture is allowed. So both decoders give the same constant.
Corollary, for the law "one parity world known, the other uniformly random": functions of c alone can be broadcast; any f(p,c) that depends on p cannot, at any tick, in either rule (fix c, then apply the argument to the random world). This law is preserved exactly for ever. But p is then simply unreadable for matter of the known world. This is ignorance of a separate world, not a readable uncopyable record.

**Known capital (result 12).** K = (number of slots) log q - H(world), constant because the dynamics is one-to-one. If m disjoint parts each fix f, then sum H(P_i) - H(P_1..P_m) >= (m-1)H(f), hence K >= (m-1)H(f).

**One-time scope (route 5).** Under (H) the first answer can stay in the world: c is taken at tick 1, p at tick 2, and both are present together at every later tick (result 4).

**Origin (route 4).**
- The older slot at t+1 is the newer slot at t. So a cell with exactly one known slot at every tick must alternate, which is a parity pattern in time.
- (H) can persist for ever: "one parity world random", in either rule; and in the rounded rule also quiet half-spaces known in opposite worlds.
- I did not derive it. Bounded noise stays in its box, so apparatus outside stays fully known (Q). In a random sea both slots are lost together. Noise in only one parity world gives (H), but that is a choice of source.
- Weak noise everywhere (each slot excited with probability 0.01): density 0.013 after 40 ticks; 0.03 and 0.06 end at 0.5 by ticks 40 and 16. [numerical], grid 48^3

## 4. Controls and negatives
- Additive rule: 0 non-commuting pairs on every (H) carrier; fully known rest broadcasts everything (row of 4). Both as in COPY-1.
- Failing controls: no excitation; one rail layer removed; additive rule on the rail. All fail as they should.
- Second program: raw rule in full 3-D (check.py) agrees with the C++ enumeration on the two counts compared (96 and 112).
- Stationary store in the known half-space, noise at its face: 5*10^5 trials, up to 14 excited slots, depth <= 6: best lifetime 17 ticks, none permanent. None found in this class, not impossibility.
- Not decided: same-shape cloning of (p,c) into one other cell; q=3 full lines under pure (H) in Z^3; snapshot law after tick 3 in Z^3.

## 5. Costs
| Device | Known slots that matter | Excited | Ticks | Left over |
|---|---|---|---|---|
| One tick | 11 (5 + 1 + 5) | 1 | 1 | S swapped to (c,p); not renewed |
| Six cells | 5, plus quiet surroundings | 3 | 2 | S disturbed by tick 2 |
| Rail to tick T | one per cell in the light cone | about 2T | T | rail spoiled behind the signal; one use |
| Fan-out | one per cell in the light cone | 10 per side in the plan | 11 | spoiled by tick 18; one use |

Timing tolerance: none; an answer is at a given cell for one tick in each slot. No device renews itself under (H).

## 6. Dynamics or preparation?
- From the dynamics: the flat steps of F, which make one-way reading possible; confinement of noise; conservation of known capital; the additive rule's symmetric back action.
- From preparation: every limit found here. (H) with a designed choice of the known slot gives no limit on two copies. The snapshot choice limits exact copies at ticks 1 and 2 only. Total ignorance forbids all copies.
- Owner's priority: known slots pay for reading and for copying. The price depends on H(f), not on the kind of function. It does not separate classical records from other states.

## 7. Best next step
Ask whether an apparatus that must renew itself, starting from (Q), can only return with (H)-like snapshot knowledge. If not, half-knowledge has no source in this rule. A second step: find or exclude a permanent store of both slots under (H).

Files: HalfKnown.lean, check.py (6 s), small.cpp (all laws and parts), snap.cpp and two.cpp (snapshot, approximate), q3z.cpp, store.cpp, origin.py.
