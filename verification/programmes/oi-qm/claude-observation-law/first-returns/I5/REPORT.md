# I5 - Which necessities fail, and which assumptions do the work?
**Answer.** Most stated necessities fail once "observer" means: record something, keep it, act on it. Three-dimensional space, the cubic lattice, linearity, centre
independence, finiteness of the world, determinism, slow memory and even history readback (C4) are not needed. Two things carry most of the load:
1. **Equal counting is preserved by the law, and the start departs from it by a finite amount D.** Then for every such law, at every time: a record held beside its source has at most D bits,
   and ignorance of the rest is at least log|rest| - D. This one line prices memory AND limits measurement. It uses no locality, linearity, dimension or determinism.
2. **The law must be non-additive.** In an additive world a signal has the same physical effect whatever is stored. Nothing can act on a memory.
Nothing here is specifically quantum: the limit is a classical shortage of order, not incompatibility.

## Statements in the papers, removed one at a time
| Statement (place) | Remove it: what happens | Status | Extras charged |
|---|---|---|---|
| Observers satisfy C1-C4 (Main 1.2, 4.6) | C4 not necessary: a shift register that reads all its own memory is exactly Markov yet holds k source bits. C4 not sufficient: the swap has 1 bit of C4 and never a record beside its source. C4 depends on what is read out | paper+calc | choice of readout |
| Slow memory, C2-slow (Main 1.3) | not needed (a fast shift register works; the paper says this too) | paper | - |
| Capacity C3, coupling C1 | C3 holds automatically, C1 follows from C4: neither selects anything (as the paper states) | paper | - |
| Reversibility (Main 1.2, Substratum A2) | not needed, and it is the costly part: a merging law records with zero initial order (0.311 bit at equal counting, where the reversible twin gets 0) | paper+calc | one sink cell gives up to log q bits of renewal per step |
| ...in infinite worlds | the budget needs only surjectivity, not reversibility | paper (known theorem) | - |
| Finite world (SM 2.1) | needed only for recurrence, hence for indivisibility over the whole cycle. For records it hurts: every state returns, and no fresh supply can arrive | paper | infinite blank stream if renewal is wanted |
| "Determinism cannot be weakened" (SM 2.1) | the budget is the same for doubly stochastic laws, and finite-horizon laws do not distinguish the two. With independent noise p in a closed n-cell world records die after about ln n / (4p) steps | paper | noise model |
| Linearity A5 (SM 4.1) | not needed for signals; forbids conditional action; blocks isotropic integer waves (below) | paper+calc | - |
| Centre independence A4 | not needed (mirror world). Dropping only A5 also suffices for a durable, readable object | paper+calc | alphabet >= 3 |
| d=3, cubic, "stable matter needs d<=3" (SM 3.2) | record and conditional response in every d>=1. The d<=3 filter is about Coulomb and gravity, not about observers | paper+calc | static bit per cell |
| Locality A3 | not needed for records or for the fixed-basis quantum form. Needed for arrival times, cones, "waves". With free settings it keeps CHSH <= 2, so it works against quantum behaviour (paper) | paper | - |
| Quantum behaviour needs hidden memory | the fixed-basis form needs nothing (paper: universal). Classical C1-C4 worlds need not be quantum | paper | - |
| Hidden sector | in a finite world equal counting plus "proper part" gives ignorance; restricted starts remove it at the price D = log of the rest | paper | D |

## Ranking by how much depends on it
1. equal counting preserved + size of the departure D. 2. non-additivity. 3. what is read out (partition). 4. whether every nonzero value radiates (alphabet, one table entry).
5. locality (meaning of waves). 6. finiteness (only recurrence). 7. determinism, C1, C2-slow, C3, C4, d=3, cubic, centre independence: little or nothing for observers.
This ranks what the services used here need. The Standard-Model and gravity chains do use linearity, cubic symmetry and d=3.

## Strongest construction
**Mirror world M_d** (every d>=1; reversible, homogeneous, isotropic, nearest neighbour, nonlinear). A mover flips each static bit it meets and is turned back by a 1.
- Exact: arrival is certain in every surrounding, after L + 2*(ones) steps. 1268 surroundings, d=1,2,3, no exception.
- The record holds exactly 1-h(p) bits, the order of ONE surrounding cell: 1 bit when blank, 0 at equal counting although the signal always arrives.
- It stays after the source has gone. It changes the next signal (3L instead of L steps). A second mover erases it and carries the difference away in its delay.
**Smallest change to the released rule:** four values, and value 2 no longer shows to its neighbours (0,1,0,3 instead of 0,1,2,3). An isolated 2 is durable in every d. In d=1 light-speed pulses read it six
times without destroying it (their sign flips, it recoils one cell). Pulse collisions did not create a 2: it must be supplied.

## Strongest obstructions
1. **Radiation theorem** (rising part Lean, rest paper). Second-order, nearest-neighbour, centre-free laws in which every nonzero value shows to a neighbour: no compact durable object on empty background;
   in d>=2 no compact moving one either. This covers the released rule (coefficient a unit) for every q and d. Linearity is NOT the cause: 7 nonlinear two-valued d=2 laws behave the same.
   With two values, signals through the vacuum and compact durable objects exclude each other. Boundary: three values suffice for both (48 of 216 laws, d=1). Escapes: a silent value, an on-site term, movers, other backgrounds.
2. **Integer-wave theorem** (paper). An exactly linear integer law x_next = S x - x_before of ANY finite range has only real frequencies just for S = 0, +-1, +-2, +-2cos(b.k). So no isotropic wave cone in d>=2.
   The factor 1/d cannot be repaired by a longer range. Linear + integer + stable + isotropic waves is impossible. Escapes: real-valued cells, rounding, collective waves.
3. **Knowledge budget** and its noisy form: lifetime grows only with log(size) in a closed noisy world.

## Released / changed / alternative
Released rule: transports, never gates, no compact object. Rounded rule (d=3, floor((sum+1)/3)): a lone 1 shows nothing, so obstruction 1
does not apply. With q=2 it is on the other side: nothing ever leaves a pattern's box, so no signals through the vacuum. Obstruction 2 does not apply; 3 does (reversible). Changed rule and mirror world: above.

## Strongest counterexamples to my own answer
- "Linear worlds cannot use memory" is too strong. Subtracting a stored key from a message is linear. And Z_6 with coefficient 3 is linear with frozen memory beside waves, but the two never interact.
- "Every record costs order" is false for transfer: a swap delivers 1 bit at equal counting. Only copy-beside-source, or a ready holder, costs.
- Mirror-world memory is fragile: a third mover overtakes the second and a reflected one can overwrite the record. It is a recorder, not an observer that forms, learns or renews itself.
- In d=2 the changed rule's 2 is stable alone, but after one disturbance on its sublattice the effect spreads over the cone (1133 cells after 60 steps).

## Wrongly predicted
Two equal pulses would leave a 2 (they pass). Five commands would leave only a count (7 patterns, not 6: overtaking). A changed cell in random d=1 surroundings would spread (stayed within 9 cells, one sample, 60 steps).
"Inactive" and "relay" controls turned out to be the same law; the comparison has one control fewer. The Q3 search was announced for t3 but run in t4; the 2x3 boxes were sampled (one third).

## Additional assumptions
Product cells; empty background and prepared emission in the constructions; iid surroundings; independent flips in the noise bound; known theorems quoted from memory (data-processing constant, surjective automata, Laurent).
Not done: probability of formation of an observer, second formed receiver, learning. I had not seen a proposed solution beyond the papers and the sheet.

## Next test most likely to change the answer
In d>=2, search second-order laws with 3 to 5 values for a compact object that survives waves AND is written by them. A hit makes one table entry the only missing ingredient.
A proof that none exists would put centre independence back among the real obstacles.
