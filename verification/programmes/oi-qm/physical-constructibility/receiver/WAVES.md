# An installed instrument that transports, remembers and compares

[Source cell conventions and task](../PROTOCOL.md) · [full rule and checks](waves.py) · [exact data](waves.json)

## Undirected graph extension

Every vertex uses the same tick $q'=p+\sum q_{\rm neighbours}, p'=q$, with binary addition. All edges are fixed and reciprocal. A path of length L here means L **new vertices**. Join its first vertex to each driver. Put two equal copies of this path in parallel with identical connections and equal starts, both slots. Subsequent loads on a member must themselves come in equal pairs. The two paths stay equal by induction. At every driver their currents cancel for all time, even after reflections. A downstream pair can therefore load *one* upstream member without breaking the induction. For several tiers first use symmetry on the last pair and remove its cancelling loads, then repeat upstream. This is how a directed signal arises from undirected edges and correlated preparation.

~~~text
source, intact                 A+  1 — 2 — 3 — …        q₈ delayed
   8  ═══ pair A ═══════════→  A−  1 — 2 — 3 — …          │
   9  ────────────────────────────────────────────────────┤
                                          A+ first and 9 together
                                                  ↓
                              B±  1 — 2 — 3 — 4 — …       two paths
                                      Y   X               at tick 6 on B+
                              each bit enters its own previous slot at 7
~~~

Arrows show signal flow, not extra gates. In the drawing at tick 6, Y is at distance 2 and X at distance 3. Missing an arm of a tap at 8 first changes the ring at tick 3 on some launches. Allowing unequal first currents can change it at tick 1.

On a blank path the current at distance j at time t is the driver sum at $t-j$, taken zero before launch, for $0\le t\le L$. Check the proposed solution by substitution. The previous slot cancels the neighbour farther from the driver, also at the zero far boundary on this interval. Hence B carries $s(t)=q_9(t)+q_8(t-1)$ for $t\ge1$, with $s(0)=q_9(0)$. On the passive ring $q_i(t)+p_{i-1}(t)$ moves one site left per tick, by substitution. Thus $s(3)=q_0(0)+p_{11}(0)=X$ and $s(4)=q_1(0)+p_0(0)=Y$. This actually computes the missing parity in the field. No analyst has to remember a log. At any $5\le T\le L$ take the two currents on B+ at distances $T-3,T-4$. They coexist. Their copies move onward on both paths. They persist in the same cells' previous slots one more tick. A longer moving memory needs more path. Nothing here latches a value in one place indefinitely.

## Exactly priced noisy starts

Use $L=8,T=6$. There are 32 equipment sites. Require twin equality only. That leaves 32 independent fair equipment bits, independent of all 13 free ring bits. The constraint and variation subspaces coincide and have zero internal pairing. Now run the equations with the ring identically zero to *define* the two linear errors in the intended ports. This design calculation uses neither actual source value. The two check masks in ascending common-twin order A then B, interleaved q,p at each distance with q first and low bit first, are 0x99800060 and 0x66000180. Exact propagation finds them independent. More generally the map on the equal-twin apparatus at zero source is a permutation of that subspace. It is injective by reversibility and its range stays in the same finite subspace. Thus its output coordinates on a representative of each pair are independent.

Prescribe the checks of any selected ports to be zero and draw uniformly on that subspace. The allowed variations have dimension $32-k$, are isotropic, and have paired budget k in [the count](CAPACITY.md). Each checked current is the required signal, each unchecked current an independent fair noisy version. Output means actual present state here. At the cut the apparatus carries **exactly** the checked information. For each source it is uniform over all twin-equal words having the prescribed output values. Thus a specified omitted bit cannot even be extracted from the full equipment *jointly* without a new influence. The changing maps neither consume a post hoc selection nor inspect private bits while operating.

| Checked errors | X hits | Y hits | Both hits | Paired budget |
|---|---:|---:|---:|---:|
| none | 1/2 | 1/2 | 1/4 | 0 |
| first | 1 | 1/2 | 1/2 | 1 |
| second | 1/2 | 1 | 1/2 | 1 |
| both | 1 | 1 | 1 | 2 |

These rates hold conditional on **each** XY, no misses, 2,048 source starts per XY. The JSON reports counts rescaled to those denominators after exact averaging of the equipment. No check on a full-equipment state is supplied to the inhabitants as an instrument. The cost of postulating this installation matters. On independent fair raw slots the ring constraints alone have fraction $2^{-11}$. The twin constraints plus checks have fraction $2^{-(32+k)}$. Requiring all 64 apparatus slots blank has fraction $2^{-64}$. These are mathematical fractions. Autonomous detection, preparation, retries and end-to-end scores on unsorted material remain open. A failed launch cannot simply be removed from an assigned sample.

**Full direct two-current region for a specified material class.** Permit uniform affine independent apparatus preparations including either offset for a calibration check, fixed undirected installations, passive source restoration at the cut, and two specified distinct currents outside the source, always interpreted literally. With budget at most k and sufficient size and time, each coordinate can only be 0, 1/2 or 1 since its error is affine on the uniform launch. At most k coordinates differ from 1/2, even counting always-wrong answers as informative by mathematical complementation. Every such pair is realized by the same layout above, assigning the checked errors 0 or 1. The supplied preparation carries the offset into the current, without free postprocessing. No loading mechanism is shown. It proves equality after finite provision and in the closure for this class. It does not assume any mixture mechanism or that a specified allocator can choose among all preparations. At smaller budgets one must check the layout and deadline separately. This classification is about marginals. At the centre the joint hit rate can differ between installations. For instance fix only the XOR of both errors to zero or one to obtain joint rate 1/2 or 0 with both marginals 1/2. None of these numerical classifications certifies a later responding observer.

**Using both records.** The sharp count covers export and next-slot retention. It does not price a later calibrated actuator. Even the uncalibrated arms are still physically coupled to the ring after the cut. The bound on exported information cannot be used for tests employing that coupling. For an actual consumer we give the following separate higher-cost witness with fully blank paths. Its transparent source guarantee holds for all time. Its correct delivery and reuse guarantees have deadlines.

## Repeated comparison

For each of two banks use m independent prepared rings and sensors. Choose $L=16m+16$. On a bank connect one common pair of initially blank paths to B+ at distances $d_i=1+16i$ and $d_i+12$ on each sensor, $0\le i<m$. This is a symmetric finite-degree graph for each m. The junction has degree $2m+1$. There is no uniform degree bound in this implementation. The driving burst from each sensor at relative time $u=t-d_i$ is $s(u)+s(u-12)$ with zero for negative indices. The moving parity is periodic with period 12 from tick 1. Thus each contribution vanishes outside $0\le u\le12$ on the stated horizon. The extra tick allows for the unknown launch $p_8(0)$. Successive 16-tick windows cannot overlap.

Let c = 3. At $T_i=c+d_i+4$ the **same** bus locations c+1 and c carry $X_i,Y_i$ respectively. At c the previous slot also holds $X_i$. Two more blank paths are jointly driven by the two banks' c currents. Their distance-two current at $T_i+1,T_i+2$ is respectively the difference between the two X values and the difference between the two Y values. This is an actual comparison in the same world. It has zero feedback into either bank. The fixed delay uses signals already at c before or at the declared cuts. Together with the propagated copies and timing this implements finite acquisition, transfer, memory and later use, short of observer formation or arbitrary computation.

For a physical time mark, supply an independent path of $3L+1$ cells. For each deadline put a current at $j=2L-T_i$ and a previous one at $j-1$, zero otherwise. Each such pulse moves right one step every tick up to L by direct substitution. The field at $2L$ marks precisely the deadlines. The bus uses passive delays, not an externally switched gate. The clock mark is an available signal, not a demonstrated conditional latch. The original trial path of $2L+1$ cells failed its exact clock assertion because a reflection returned. [Digest](waves-fail.sha256) for that version, reproduced by changing only the path length back. We extended the far end, charging the extra L sites.

Total sites $24m+8mL+9L+1$, counting all paths, rings and clock. Non-ring initial states here are fully specified, an expensive resource. Cost of loading the two banks under product fair starts is another factor $2^{-22m}$ beyond the prescribed apparatus. Time, geometry, degrees and cell count are the resource units. No energy law is supplied. All 26m free bits in the two banks are represented by independent basis coefficients. The check covers every input by linearity for m in 1, 2, 3 and 8. No absences, misses, erroneous comparisons or deviations from the passive source occur through the asserted windows. Each output is consumed during its time window. Streams are not erased. Old data travel on into terminal paths and can return later. The device reuses the same bus and comparator with different preloaded inputs. It does not reset the entire apparatus or obtain indefinitely many independent inputs for free.

This graph supplies equipment at launch. Changing the initial fields cannot add edges to a fixed graph. No proof that inhabitants of the bare twelve-site world can build one more vertex, calibrate a source or choose this graph is implicit here. The distinct physical conditions on the extension are relevant even though each site follows the same equation.
