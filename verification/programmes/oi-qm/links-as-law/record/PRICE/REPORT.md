# PRICE: what links that depend on the state cost OI

## Results first
1. **Nothing here contradicts OI.** SM 3.1 already uses links that depend on the state. Its own worked example (SM 110) isn't linear as a whole; it is linear only while the graph is held fixed. What is at stake is *uniqueness and geometry*, not reversibility or the general quantum representation.
2. **"Bounded degree" has two readings, and Bell links separate them.** Main 358 draws a line between i and j if i depends on j *for some state*. If any two cells can be prepared as a linked pair that acts in one step, this graph is complete: degree N-1, and the causal cone is empty of content after one step. PROVED (from the definition). A3 (Substratum 96, "in the action of the law") then fails; only "at most so many links *in each state*" (SM 46) can hold.
3. **The area bound survives, but for an empty reason.** SM's bound is for the uniform class. A reversible law keeps a uniform start uniform, so a region and the rest share exactly 0 at all times, for any law and any links. PROVED; ALL CASES for the SM example (q=2, 5 cells; q=3, 4 cells; 3 steps). Controls: without reversibility 3.3 to 5.5 bits; prepared start 0.9 to 1.6 bits.
4. **The uniform class can't also describe prepared links.** If link entries are part of a uniform start, links are random. QUOTED from the round before (Lean): if the *whole* world starts even, S stays at 2, whatever the links; an even hidden part alone is allowed, with the visible cells as blanks. So H-Bell needs a start that is uneven where links and blanks are, while SM's area argument uses an even one everywhere. We found no passage that gives one start doing both.
5. **At most g links per cell isn't enough for all simple states** (graph plus turns of single cells): impossible from n = 17, 26, 42 cells on for g = 3, 6, 12. PROVED by counting, numbers calculated exactly; the true limit may be lower. Control: without a limit on g the count never forbids it.
6. **q isn't fixed in OI, but useful choices collide** (section 2).

## 1. What survives
| # | Result (paper, line) | Rests on | With state-dependent links |
|---|---|---|---|
| 1 | Bell ceiling 2 for the local reference graph (Main 362-394) | cone, common start | survives; links laid and used at lattice speed stay under it when the wings are apart |
| 2 | Causal cone (Main 358) | graph of all possible dependences | **condition**: only if possible partners lie in a bounded range; otherwise lost |
| 3 | Uniqueness of the wave equation (SM 219-225, Substratum 158) | A4, A5, neighbours only | **condition**: holds for the field on each frozen graph; lost for the whole law |
| 4 | Local uniqueness, Theorem 23 (Substratum 188-194) | A3-A6 | **condition**: vacuum class free of long links; link rule itself not selected (OI says so) |
| 5 | Curvature = energy (SM 141-147) | hop distance | **new argument**; open already without links (hop distance is wrong by up to 1.41 on diagonals) |
| 6 | Area bound, mod q (SM 120-122) | uniform start | survives, empty (result 3) |
| 7 | Entropy *proportional* to area (SM 120, 147) | linear real oscillators | **new argument** |
| 8 | Unruh temperature on the lattice (SM 137-139) | coupled oscillators, relativistic waves | **new argument** for the whole law; condition: links quiet and rare |
| 9 | Boundary-only dependence (GR 112-134; used again 766) | no direct contact of visible and deep part | **condition**: no link jumps the boundary layer; one that does breaks the proof's first step |
| 10 | hbar and the 1/4 law (GR 98-160; Substratum 174-182) | 9, one mode per boundary cell, horizon conditions | **condition**: as 9; crossing links must not count as modes |
| 11 | Dimension 3 (SM 167-209) | growth of the graph, isotropy | **condition**: links rare; in the graph of result 2 "growth" has no meaning |
| 12 | 6 = 3+2+1 (SM 369) | six neighbour directions | survives as mathematics; **condition** for physics: linked cells have more than six directions |
| 13 | Local gauge covariance (SM 112-116, A6) | transport matrix on every link | **condition**: each long link carries its own matrix |
| 14 | Chiral symmetry from center independence (SM 297) | linear wave operator | **condition**: frozen links only |
| 15 | Time reversal (SM 602) | form new = F(now) - before | survives for *every* F, linear or not, if link entries obey the same form. PROVED |
| 16 | Bijectivity (SM 104) | same form | survives under the same condition. PROVED |
| 17 | One-step coherence, exact normal form (Main 294-316) | linear, q=2 or prime | **lost** as stated for the whole law; the support argument (Main 298) stays if range is bounded |
| 18 | Period qL (SM 1547) | linear, q prime | **lost** |
| 19 | Finite laws = reversible worlds = fixed-basis quantum form; hidden memory (Main 82, 3.4) | finiteness, reversibility | survives |
| 20 | Hidden mixing (Main 730-736, SM 291-293) | bounded range; *not* linear | condition: range; nonlinearity itself helps here |

GR 672 says the same: nonlinear laws keep the general horizon results, not OI's special representative.

## 2. Number of values q
- **Not fixed** (SM 52-54, 86-94). That observables don't depend on q is a *hypothesis*, not proved for all of them (SM 92).
- With odd q, simple contacts are carried by definite digits: no links needed, no reversal (QUOTED). With q = 2 they need about n(n-1)/2 bits. So if an observer's cell takes its number of values straight from q, "q doesn't matter" fails for the reversal. OI must keep the two numbers apart, or restrict the hypothesis.
- **Collisions:** the only even prime is 2. One nat per boundary mode isn't available for a single mode with q = 2 (SM 88). The coefficient 1/3 on the lattice itself needs q not divisible by 3 (SM 90). Even q >= 4 isn't prime, and Main 320 leaves such q uncovered. The 1/4 law doesn't care (it holds for any entropy per mode).

## 3. Links at any distance, constraints (i)-(iii) and capacity
- **(i) local graph dependence:** broken for prepared states. SM 106-108 demands it only of the vacuum class, so this is allowed, at the price of rows 2, 9, 11.
- **(ii) center independence:** broken if link entries count as the cell's own value (a turn of a changes the link b-c depending on b's links). Repairable: treat each entry as a site of its own, in the form new = F(others) - before.
- **(iii) isotropy:** only on average, for randomly oriented pairs.
- **Address:** pointing at one of 10^183 sites takes 608 bits, not one digit of a fixed q. At 12 bits per site (6 digits, two time steps, q = 2) that is at least 51 sites per link.
- **One cell** with 6 links: no all-pairs linking from n = 8 on. **Storage** at 12 bits per site: n sites can't hold their own links from n = 24 on. **Cube:** need exceeds surface count from side 4 (12 bits per surface site) or side 2 (1 bit).
- **Large blocks as cells:** much milder. Ordinary matter (10^30 cells per m^3): all-pairs links exceed one nat per boundary cell only above about 360 m. Horizon (10^122 nats): above 1.7 x 10^61 cells; 10^80 cells would need 5 x 10^159 bits. This bites only if *every* simple state must be reachable; 10^80 cells need far more contacts than there have been lattice steps. ESTIMATE, not a refutation.

## 4. H-Bell (Main 394, Substratum 130-132)
To show: (a) remote response at microstate level; (b) no usable signals; (c) curvature still converges for prepared graphs. In addition the reference graph itself needs a new curvature definition.
- **Links can deliver** (a), and (b) for simple contacts in worlds with the hidden digits kept even. **Not:** S > 2 from simple contacts alone, nor why the digits stay secret, nor (c).
- **A choice OI must make.** *Field link* (carries the wave): B reads c + setting; no signal only if c is exactly even given everything B knows (PROVED for prime q), so a fresh hidden digit is spent per use. *Silent link* (carries only the answer): the wave geometry is untouched, but the graph behind cone and area is no longer the graph behind geometry. SM 147 uses one graph for both.
- **Hop distance:** one link turns distance D into 1. **Wave geometry is far more robust:** the slowest wave along the links shifts by about rho D^2/(1+R), rho = links per site, R < 0.51. CALCULATED (12^3 sites, 5 cases, 0.6 to 51 % shift, agreement within 8 %; control exact; other directions unmoved).
- **OI's own sparsity test (SM 149-155) doesn't contain D.** For field links the condition is density x spacing x D^2 << 1: with one unit link per pair, matter allows D << 180 m, one per cosmic baryon D << 40 light years. ESTIMATE; measured isotropy would be stricter.
- **Sharpest test:** one law, one start, growing lattice, fixed density of pairs with D growing like the lattice. Demand together: S > 2 with answers before D steps; B's full record exactly the same for every adaptive plan of A; slowest waves equally fast in all directions, error -> 0. Field links fail the third by the formula. Silent links pass it; then derive the area law for the wave graph alone.

## Written in by hand, limits
Unit strength per link, one link per pair, random placement, links parallel to x, 12 bits per site. Expectations hashed before; E3 half wrong (q is discussed in a section of its own), E5 confirmed only for links with places. Row judgements are my reading of the passages, not proofs, unless marked. Processor time 3 s.
