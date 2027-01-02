# A. Exactly known surroundings (Q): does the rule itself forbid copying anything?
## 1. Answer
**No limit found, and a decisive counterexample at q=2.** The complete state of one cell is cloned exactly, twice, with the original kept, by two auxiliary cells in 4 ticks. One fixed four-layer apparatus broadcasts **every** pattern on a rectangle of any size, both slices, in 3 ticks. Every one of the 2^54 states of a 3x3x3 block is broadcast by one fixed apparatus (exhaustive).
What the dynamics does impose are two selection rules (tick parity; undisturbed waves), neither of which protects a state. What copying always costs is known blank material: at least N known bits per broadcast of N bits, for any injective law.
Open: a proof for dense blocks of every thickness with purely physical surroundings, and dense regions at q>=3.

## 2. Results
| # | Result | Tag | Weakest point |
|---|---|---|---|
| 1 | q=2: one auxiliary cell, two exact clones at tick 3. Two auxiliary cells, original kept and two exact clones at tick 4. | [Lean] `clone`, `keep` | one cell only |
| 2 | q=2: any (p,c) on any rectangle of a plane is broadcast at tick 3, arbitrary world outside a finite prepared slab | [Lean] `plane`, `determined` | thickness one; p is shown XOR a function of c, so its decoder is a small calculation; original not restored |
| 3 | q=2: outside a box a plane wave u(x+y+z+t) is never disturbed by the contents of the box | [Lean] `wave` | needs an incoming coordinated wave |
| 4 | q=2: a two-cell region (16 states) in a wave-driven 1x3x4 box is kept and exactly cloned twice at tick 30 | [finite], raw 3-D | found by search |
| 5 | Wave words realise every even permutation of the largest orbit for boxes 1x2x4, 1x2x5, 1x2x6, 1x2x7, 1x2x8, 1x3x4, 1x3x5, 1x3x6, 1x4x5, 1x4x6. In 1x4x6 this includes "2x2 region kept, cloned twice, auxiliary contents returned" for all 2^8 states | [finite]+[proof] | the word exists, its length is not computed |
| 6 | q=2: one fixed random apparatus in a 7^3 box makes both outer parts determine all 2^54 states of the central 3x3x3 block at tick 160 | [finite], exhaustive | arbitrary decoder; one program (second program for 2x2x2 only) |
| 7 | Every q>=3: the complete state of one cell is broadcast at tick 2, three neighbours per part | [Lean] `AnyQ` | decoder adds three readings |
| 8 | q=3: two raw exact clones; q=4: one raw exact clone, tick 5, all states | [finite] | apparatus random, 30 and 38 non-zero values |
| 9 | With a boundary that can be SET freely, all even permutations of the states of any box with sides >= 2 are reachable, so no state is hidden | [proof], base [finite] | extra assumption, not a physical apparatus; proof not reviewed |
| 10 | Any injective finite dynamics: broadcasting N bits needs at least N known bits | [Lean] `Supply` | counts a closed finite world |

Decision rule of the task: DECISIVE COUNTEREXAMPLE is met (rows 1, 2, 6). OBSTRUCTION is not met.

## 3. Statements and proofs
Slices are written (older,newer). All other cells are 0 unless said.
**Rows 1.** S=(0,0,0) holds (p,c). (a) (1,1,0) is 1 on both slices. At tick 3 cells (1,0,0) and (0,1,0) both hold (p,c). S itself is erased: its two pointers together toggle it at tick 2 (the known back-action). (b) (1,2,0) and (-1,2,0) are 1 on both slices. At tick 4 S, (1,1,0) and (-1,1,0) all hold (p,c).
**Row 2.** Pattern (p,c) on z=0. Layer z=2 is 1 on both slices, z=3 and z=-2 are 1 on the older slice only, every other layer up to |z|=6 is 0. This is needed within 3 cells of the rectangle. Let k be the number of in-plane neighbours in c and F(k)=1 for k=2,3,4. At tick 3 the older slots of z=2 and z=-1 show NOT c and p XOR F(k). The newer slots of z=3 and z=-2 show the same. These are disjoint parts and each gives c, then k, then p.
 Why it works: c is read upwards, p downwards one tick later, so no reader has another reader's unknown value beside it. A plane has two free sides. A thicker block does not, so this design stops at thickness one. Parallel planes far enough apart (12 layers suffice) can be read together, by locality.
**Row 3.** A cell outside a box touches at most one cell of it. Its count is 3a+3b with a change of at most 1, and the rule rounds this away. So the box can be driven by any prepared binary word, and the outside learns nothing from the wave itself.
**Row 5.** On surfaces x+y+z+t=s each word acts as a product of permutations of the box states. Words that start and end in 0 give a group. On the largest orbit we found a word with a cycle of prime length p, more than half and less than the orbit size minus 2. Its power is a single p-cycle. A transitive group with such a cycle is primitive, hence by Jordan contains all even permutations. Words of one common large length suffice for both staggered worlds: elements of length 0 modulo a common order form a normal subgroup with cyclic quotient, and the alternating group is perfect. Any one-to-one map between fewer than all but two states extends to an even permutation. For 1x4x6 the orbit has 14,147,228 states and p=13,123,741. 964 of 4096 auxiliary contents put all inputs and targets in it (`member.cpp`).
**Row 7.** R(m)=floor((m+1)/3). Give the six neighbours of S the offsets 0,1,2 on the + side and 0,1,2 on the - side by one outer cell each (value i now, -i mod q before). At tick 1 they hold R(c+i), and R(c)+R(c+1)+R(c+2)=c+1. S itself becomes -p mod q, which the same cells read at tick 2. One neighbour is never enough: R(m), R(m+1), R(m+2) always contains a repeat. The same holds around any constant background with room for the offsets (checked for q=20, midpoint 10).
**No protected region, any q.** Let r be the lexicographically largest cell of a finite set A. Its three neighbours r+e_i lie outside A. Raising them from 0 to 1 raises the sum by 3 and the next value of r by exactly 1 mod q. So no finite set evolves independently of its outside. For q=2 the cell r+e_1 with one extra 1 beside it reads r at once. [proof]
**Row 9.** Work in one staggered world, with half steps E_a, O_b for boundary settings a, b. Group G is generated by all E_a O_b.
 (i) If g in G only toggles odd cells controlled by even ones, then O_b g O_b=g, so E_a g E_a' = (E_a O_b) g (E_a' O_b)^-1 is in G.
 (ii) Order cells by level x+y+z. Let A be all levels above l, with every even permutation of A in G, unconditionally. Let r run over level l, k_r be the sum of its lower neighbours, V_r(w)=F(k_r+w1+w2+w3) with w the level l+1 values (in A, or set outside). By (i), flips of a set W of level l+1 give the element "toggle r by V_r(w)+V_r(w+W)", up to an even permutation of A.
 (iii) Conjugating by even permutations of A gives the same toggles on any pair of A-states. Because every value of w occurs for an even number of A-states, these combine to the unconditional toggle V(w)+V(w+W), for each w, W. So the sum of V over any even set M of patterns w is in G.
 (iv) Upper triples of different cells of one level share at most one cell and are linearly independent. So M can be chosen with: sum of w1+w2+w3 over M is 1 on the triple of r and 0 on all others, one pair and the triple product of r odd, all other pairs and triples even. This leaves F(k)+F(k+3)=1 on r and 0 elsewhere. Hence NOT on r alone is in G.
 (v) O_b n O_b' n, with n such NOTs, acts on A in a way that depends on level l. Commutators with even permutations of A remove its action below. Two level-l states always give different actions for some b,b',n. Alt(A) is simple, so by Goursat every family of even permutations of A controlled by level l is in G.
 (vi) For fixed lower cells these, the NOTs and the pair-conditioned toggles of (iii) act primitively and contain a 3-cycle, hence all even permutations of A plus level l. The unconditional subgroup has trivial centraliser, so there is no non-trivial link between different lower contents and the diagonal is in G. Induct.
 Base (corner and its three neighbours, all 64 lower sums): checked by computer. The conclusion was checked separately for five boxes (`ideal.py`).
**Row 10.** Let U: S x H -> Q1 x Q2 x E be injective, with S recovered from Q1 and from Q2. For each s, |H| <= a_s b_s |E|, with a_s, b_s the numbers of part states decoded as s. Cauchy-Schwarz gives |S|^2 |H| <= |Q1||Q2||E|. In bits: known apparatus bits >= N.

## 4. Controls and negative results
- Each device fails without its auxiliary cells (1 state of 4, the empty one). Each of the four layer slots of row 2 is necessary (6x6 test). One changed wave symbol breaks row 4. Too early a tick breaks row 6.
- Row 6 failed first. In a 9^3 box at ticks 30 to 60 some thousands of 2^27 states per world were not separated. The differences traced were single flipped cells that stayed beside the block for tens of ticks and then spread. The run at tick 160 separates all.
- Exhaustive over all apparatus contents inside the box, ticks up to 24 (`one.cpp`). "Original kept and two clones at one tick": possible in 7x1x1, 3x2x1, 4x2x1, 3x3x1; impossible in lines of up to 6, in 2x2x1 and in 2x2x2. "Two clones, original lost": smallest 2x2x1, or a line of 5. "Original kept and one clone": smallest a line of 4.
- Hidden centre: 7^3 blocks of zeros, ones, all-counts-3 wave, checkerboard, random. A flipped centre cell was seen outside after 4 to 17 ticks in 30 random surroundings of 30 (`hidden.py`) [numerical]. No hiding block found; this is not a proof.
- The wave alone does not reach every state. Isolated clusters stay in small orbits, and even connected ones have a few small exceptional orbits (1x4x5: 1,861 states of 861,123).
- Quiet vacuum: whatever starts in a box stays in it (known confinement). An unread cell is therefore invisible until an apparatus is put beside it.
- Not found: a thickness-two layer design; a general proof that the largest wave orbit has all even permutations.

## 5. Costs
| Device | Prepared | Ticks | Left over | Renewal |
|---|---|---|---|---|
| two clones, one auxiliary cell | 3 other cells known, one of them 1 | 3 | original erased | whole world returns after 12 ticks (4 if empty), then repeats the same states |
| kept, two clones | 8 other cells of a 3x3 patch, two of them 1 | 4 | clones remain only as slots of that tick | same, 12 (4 if empty) |
| plane, n x m | at most (n+6)(m+6)x13 cells, both slices; four 1s per column | 3, constant | pattern has moved on, readers full | none; a new slab per use |
| two cells, wave box | 10 cells and a wave in a cube of radius about 30 | 30 | auxiliary contents changed | new wave per use |
| 3x3x3 block | 316 cells, all contents exact | 160 | everything scrambled | none |

A slot is readable for two consecutive ticks. The clean surroundings needed grow with the running time only through the light cone, unless they are quiet vacuum.

## 6. Dynamics or preparation?
- **Dynamics (q=2 and all q):** the two staggered worlds never mix. So a clone displaced by v at tick T needs T + v1+v2+v3 even. So a kept original and a clone in an adjacent cell never occur at one tick. Broadcasting is not affected. [proof: immediate from the parity rule]
- **Dynamics (injectivity only):** the price of row 10. It holds equally for ordinary records, so it does not separate copyable from uncopyable states.
- **Dynamics (q>=3):** a single neighbour cell cannot give a full value in one tick. Three can.
- **Preparation:** every remaining failure we met disappears when the apparatus is exactly known and well chosen. A restriction that appears under half-known apparatus therefore comes from the preparation, not from this rule.
- **Sustained observation and copying:** both spend the same resource, exactly known blank cells. In (Q) that resource limits how much is copied, not which states are.

## 7. Best next step
Prove row 5 for all large boxes (the proof of row 9 is the model, with one wave symbol per tick in place of a free boundary). That would settle every finite region physically. The live question for a real restriction is whether the dynamics can keep supplying exactly known cells: row 10 turns any proven shortage of them into a copying limit.
Files: check.py (13 s, check.log), big.log, Plane.lean, AnyQ.lean, Supply.lean (Mathlib), pair.py, plane.py, rawq.py, rawq.txt, dump.py, one.cpp, word.cpp, halves.cpp, grp.cpp, span.cpp, cert.cpp, member.cpp, ideal.py, hidden.py.
