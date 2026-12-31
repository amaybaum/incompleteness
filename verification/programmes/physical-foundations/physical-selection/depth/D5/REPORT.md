# D5. What does a signal cost in empty space?
Question redirected from "energy against motion"; the sketches on that are in `NOTES-energy.md`, unchecked.
Tags [Lean] [proof] [finite] [numerical] [reading]. U universal, T typical, C construction, O open.
*Credit.* The claim ⌈D/2⌉+1 ≤ N ≤ 8D+5 is Codex's, relayed by the owner without its proof. The proofs here are a separate reconstruction. No second reader yet.

## 1. Answer
1. **The claim holds and can be made almost exact.** In otherwise empty space, a signal over distance D needs N ≥ ⌊D/2⌋+2 occupied sites [Lean, U]. For every even D ≥ 4 a row of exactly D/2+2 sites does it [Lean, C]. So the upper bound 8D+5 drops to the lower bound.
2. For odd D the same number suffices in every case tested (D = 1 to 61, 101, 201) [finite, C]. For all odd D the gap is at most one site.
3. **The bound is not special to the rounded rule.** The Lean theorem covers every two-valued counting law in which one lone neighbour never acts. The exact cost D/2+2 (even D ≥ 4) is shared by 16 laws in resting empty space.
4. All 128 counting laws in all their uniform histories (256 pairs) fall into three groups: cost proportional to D, constant cost, and a mixed group that is mostly of constant cost by computation only.
5. This is a cost of *preparing the way*. It is no energy, no limit on information, and it says nothing about a structured vacuum.

## 2. Definitions
Rule: x(t+1,v) = x(t−1,v), changed if 2, 3 or 4 of the six neighbours are 1 at time t. A *start* is two slices with finitely many ones.
- *Occupied site*: a site that is 1 in at least one of the two start slices. It counts once.
- *Signal over distance D*: two starts that agree at all sites with x > 0, and a receiver r with x(r) = D whose history differs at some time. The sender may be any finite set of cells with x ≤ 0, moved sideways too.
- *N*: the number of occupied sites of the **larger** of the two starts.

**Reading matters by one site.** If the receiver may start as 1 and one only asks which cells are ever occupied, the sites 0, 2, …, D (D even) give D/2+1. If the *difference* must arrive, the receiver has to change, so it needs two neighbours inside the box. That gives one more for even D. For odd D, ⌈D/2⌉+1 and ⌊D/2⌋+2 are the same number.

## 3. Theorems
**T1, lower bound** [Lean `Bound.cost`, U]. *For all starts, all D ≥ 1, all receivers with x = D and all times: if the histories differ there, then N ≥ ⌊D/2⌋+2.* Stated for the raw formula floor((S+1)/3) − old mod 2.
**T1′** [Lean `Bound.cost_silent`, U]. The same, D+3 ≤ 2N, for every law "new = φ_t(number of deviating neighbours) + old mod 2" with φ_t(0) = φ_t(1) = 0. The law may change with time, so ticking uniform backgrounds are included; N then counts deviating sites.
*Proof idea.* Start with one box per site. Join two boxes at distance ≤ 2. Each joining adds at most 2 to the sum of the edges, so a box made of k sites has edge sum ≤ 2k−2. Boxes at distance ≥ 3 never influence each other, because a cell outside sees at most one occupied neighbour. If no box of either start links sender and receiver, both starts have the same box around the receiver and the same history there. A receiver that changes has two neighbours in its box, so the edge sum is ≥ D+1.
**T2, attained** [Lean `Bound.attained`, C]. *For D = 2m ≥ 4: the row 0, 2, 3, 5, 7, …, D+1 (D/2+2 sites), against the same row without 0. At tick 3D−7 the cell D is 0 in one history and 1 in the other.* The front runs at one third of a cell per tick. In the second start one site is missing, nothing is added.
**T3, stronger bounds for higher thresholds** [proof, U]. Let j be the smallest number of neighbours that acts, and N the number of sites occupied in *either* start. Then N ≥ D (j = 3), 1.75 D (j = 4), 2.6 D (j = 5), 3.5 D (j = 6).
*Proof.* Let M be all cells reached by adding cells with at least j neighbours already in. Each added cell changes the surface by at most 6−2j. In each layer x = 1, …, D some cell changes in one history. It has at least j−2 neighbours inside its layer, so M has at least j−1 cells there, which show at least 6, 8, 10, 12 faces sideways. So 6N − (2j−6)·(added) ≥ 6D, 8D, 10D, 12D, and N + added ≥ (j−1)D. Combine.
**Dimension.** T1 holds in every dimension with the same proof; T2 needs only one dimension [proof, not in Lean].

## 4. Small and odd D
| D | least N | evidence |
|---|---|---|
| 1, 2, 3 | 2, 3, 3 | T1 and raw runs |
| even ≥ 4 | D/2+2 | T1 and T2, Lean |
| 5 | 4 if the sender sits one step beside the receiver's axis; 5 if it is one cell on the axis | complete search of both possible boxes, orbits followed until they return |
| 7 to 61, 101, 201, odd | (D+3)/2 | T1 and raw runs: sites (0,0), (1,1), (3,1), (D,1) and 5, 7, …, D−2 on the axis (D ≥ 9) |
| other odd | (D+3)/2 or (D+5)/2 | T1; T2 for D+1 |
For odd D the trail behind the front is irregular. A proof for all odd D is open.

## 5. The 128 counting laws
A law is the set T of neighbour counts at which a cell flips. "Lone neighbour acts" is asked relative to the uniform history at each tick.
| Group | Pairs (law, uniform history) | Cost of a signal |
|---|---|---|
| **silent**: a lone neighbour never acts | 96 | at least D/2+3/2 [Lean]; 4 pairs carry nothing at all [proof] |
| **loud**: it always acts | 96 | **one site for every D** [Lean, `front_iter` of the first stage] |
| **mixed, confined**: {1}, {1,2} and mirrors {5}, {4,5} in 0,1,0,1 | 4 | everything stays in an octahedron; cost ≥ c·D, c about 1/6 [proof sketch]. Whether signals exist: O |
| **mixed, others** | 60 | seeds of at most 9 cells still spread after 60 ticks, at 0.3 to 0.7 cells per tick [finite, one program]. Constant cost for all D is proved only where a mover is known (5 laws and mirrors) |

All other 92 silent pairs carry signals in a prepared tube, over 45 cells or more [finite, C]. For a resting background:
| Smallest acting count | Sets of acting counts | Lower bound per cell of way | Found |
|---|---|---|---|
| 2 (rounded rule) | 16 | 1/2 | **1/2**, the same row, since no cell ever sees more than 2 |
| 3 (for example Q2R) | 8 | 1 | **1** |
| 4 | 4 | 1.75 | 2 |
| 5 | 2 | 2.6 | 3.5, the row with three full side rods |
| 6 | 1 | 3.5 | 4.5, with four side rods |
| none | 1 | no signal | – |
Ticking backgrounds: found costs between 1/2 and 2 per cell (`tube.txt`), not shown to be least.
**A dilemma for uniform space** (two values, counting laws): if lone cells are always silent, every way must be paid cell by cell. If they are always loud, one cell reaches everywhere but no finite body exists (first stage, T2). Free signals and bodies together need a mixed history.

## 6. Dirty surroundings
- *The row is fragile* [numerical]. One wrong cell spoils the reading at about 12 places per cell of way (224, 358, 468 places for D = 20, 30, 40). So a row reaches about 1/(12ρ) at density ρ, like the 1/(8ρ) known for single marks.
- *Fronts in dirt do not break the bound.* The proof shows more than T1: the sites must lie in one joined box. In dirt the wrong cells on the way are such sites. A fire that crosses D passes about ρD³ of them, far more than D/2 when D is large against 1/√ρ.
- *Scale of ignition* [reading]. A box with edges a, b, c can be joined up only if it holds at least (a+b+c)/2+1 occupied sites. A cube of dirt has about ρL³. The two meet at L ≈ 1.2/√ρ. That is the same power as the measured seed size of 0.55 to 0.7/√ρ. It gives the scale, not the number.
- So the order "calm way, expensive signal" turns into "dirty way, free front" once a region of size about 1/√ρ is alight. The price is then that the way is spent.

## 7. What the bound does not say
- *Not energy.* The rounded rule has no known local conserved energy, and sites are counted at the start only. The number of ones is not conserved.
- *Not information.* One site can be the whole difference. Nothing is said about how many bits a prepared way can carry, or how often. The row was shown for one use.
- *Not about a structured vacuum.* In stripes a single changed cell runs for free (known). If the way is part of the vacuum, its sites are not charged to the sender.
- *Not about more values per cell.* Movers exist for the rounded rule with q ≥ 5 (known), so the cost there can be constant.
- *Not about time.* The least time for a given N was not studied.

## 8. Assumptions
| Assumption | Kind |
|---|---|
| two values, nearest neighbours, two slices, counting law | extra (the class) |
| uniform surroundings | extra; the vacuum need not be uniform |
| finite starts, exact preparation | extra |
| a lone neighbour does not act | extra; for the rounded rule it follows from the rounding |
| signal = difference between two histories | motivated; classical, nothing quantum in it |

## 9. Strongest objection
The bound counts sites in an artificially empty space. A real vacuum could already contain the way, and then the cost is zero. The theorem is therefore about one background, not about the law. Also, all constructions are exact patterns that a few wrong cells destroy, and the group of 60 mixed pairs rests on finite runs of one program.

## 10. What it changes for the central question
- It is a sharp statement about embedded observers in calm uniform space: to reach further they must first have built or found the way. It makes "uniform empty space" unsuitable as the vacuum of a silent law, and gives priority 4 (natural vacuum) a precise target: a background in which the cost per distance is zero and which forms by itself.
- It does **not** select. The bound holds for a whole family of classical laws. For configurations it holds unchanged for their quantised copies.
- It gives no common speed. The row runs at 1/3, stripes at 1.

## 11. Recommendation
**Consolidate** the bound (T1, T1′, T2) after one independent reading. **Stop** improving constants. **Redirect** to: which non-uniform or ticking backgrounds have zero cost per distance *and* survive a small density of errors?

## 12. Files
`Row.lean` (core Lean, no sorry, standard axioms) with `lean.log`; `check.py` with `check.log` (raw rule on sets of sites, 30 s with Lean, all as expected); `tight.cpp`, `tight.txt`, `tight-D11.txt` (complete search for odd D); `grow.cpp`, `grow.txt` (census); `tube.cpp`, `tube.txt` (tubes); `PLAN.md`; `NOTES-energy.md`.
Deviation from the plan: one small lane scan ran before the plan was written. The stopping rule has fired: Lean lower bound, a construction for all even D, classification with the stated open entries.
