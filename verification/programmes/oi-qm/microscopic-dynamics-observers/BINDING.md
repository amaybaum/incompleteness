# A small material that starts comparing on contact

**B × C × D with a one-dimensional propagation test · #2096.** The coordinator fixed three families before comparison. They were elastic exchange of equal masses, a two-state turnstile and binding with a finite group acting on transmitted colors. The following specialization of the third family was chosen **after** comparison. It tests compatibility. The couplings are design choices, with no claim that observer formation selects them. The point is to see how few moving parts can exhibit several capabilities at once.

## 1. Controls and choice of coupling

On an infinite line use one moving lane per direction per site, each carrying a vacancy or a particle. Elastic exchange of equal masses in a head-on encounter gives the free occupancy movie. Current occupancy has exact transport and real particle conservation, but there is no stationary bit to update. Giving an occupied collision a stationary phase can change that conclusion.

A second control puts a binary turnstile at each site. Pass a solitary particle when zero and reflect it when one. Toggle the turnstile on a solitary encounter and leave a pair undisturbed. This is a permutation and conserves count. It distinguishes a single arrival from zero or two and can condition a later return. It can also remove a ballistic signal from the selected traveling lane. For instance a single right-moving input is reflected by a turnstile in state one. The free lane law then fails. Fixed full occupancy leaves every rotor unchanged. Neither control supplies the comparison and persistent straight lanes considered together below.

Keep the lanes ballistic and give each particle a binary color. Put an element of material at each site. Start it in an unbound state of handedness s, a bit. Its bound states instead have a bit m. No collision occurs without both particles. On a double arrival with right and left colors a,b, use these local rules and then move each particle one site in its original direction.

| Before | Outgoing colors | After |
|---|---|---|
| Unbound s | $a+s,b+s$ | Bound $a+b$ |
| Bound m | $a+m,b+m$ | Bound $m+a+b$ |

Addition is modulo two. The local reaction is irreversible at binding. The bound reaction is reversible. The sites, material and directions are physically supplied. A common synchronous tick is built into the model. No position, time schedule or detector word appears in the rule.

**What fixes the bound reaction?** Demand only within it a homogeneous binary linear color update, reflection symmetry, invertibility and some influence from moving matter to the material and back. The matrix takes the form
$$
\begin{pmatrix}A&B&u\\B&A&u\\v&v&w\end{pmatrix}.
$$
The determinant is $(A+B)^2w$, so $A+B=w=1$ and two-way influence requires $u=v=1$. Only transmission and exchange remain. The table uses transmission. The impulse response in the preparation proof below needs that choice. For exchange, the isolated extremal color no longer advances straight on double contact. In neither case does any hypothesis outside this restricted model select binary linearity, transmission or the first capture. The latter discards one bit of a fresh three-bit input while treating both movers alike.

## 2. One world with formation, transport and renewed readings

Give the two lanes independent Bernoulli occupations of rates $p_+,p_->0$ across the line, with independent fair colors when occupied, and independent fair unbound handedness everywhere. Write $\lambda=p_+p_-$. Each individual sample path has
$$
n_\pm(x,t)=n_\pm(x\mp t,0).
$$
The actual local count $n_++n_-$ therefore satisfies the one-dimensional normalized real wave exactly. It has an exact real continuity law, with net current across edge $(x,x+1)$ given by $n_+(x,t)-n_-(x+1,t)$. Both lanes' counts are conserved separately on periodic boxes. A vacancy also travels at speed one. This is an **occupation** wave, not a law of complex amplitudes. Without the material, pure streaming already has this wave. Motion and formation are coupled because the very same occupation decides whether a comparison occurs. The local count distinguishes an enabled double collision from a missed interaction. There is no proof the material exports a calibrated numerical count on every tick.

**Formation and fresh traffic.** At a fixed site x the lane occupations over time come from disjoint initial lane variables. After N ticks the probability of remaining unbound is $(1-\lambda)^N$. Every fixed site binds almost surely and has infinitely many collisions. The time of first binding is a geometric waiting time including the successful tick. Conditioning on formation selects a history with atypical local traffic, while leaving the later traffic law at that site unchanged. No fixed patch of the infinite initial material has to be singled out.

There is a stronger color statement. Condition on the entire occupancy pattern and all initial handedness. At a given site the incident colors, when present, are an independent fair sequence, even including both members of each pair. At time t each incoming color has one extreme initial ancestor at distance t. Its coefficient is one because each earlier straight update adds only the previous material bit, which depends on a strictly smaller cone. Opposite initial colors at the same extreme cannot reach this boundary. Each new ancestor is absent from all previous local data. Conditional on all other initial colors, the next one or two extreme variables are independent fair and enter as independent permutations. Applying the argument from the last tick to the first gives every cylinder probability. At time zero use the two local input colors directly. This proves freshness strictly after a finite local stopping time. For the current color, sample at a predictable time or use occupancy alone. Taking the first right color if it is one and the second otherwise gives one with probability three quarters under full occupancy. A larger scout record can preview either ray.

**Effective memory.** At binding the material records disagreement. On subsequent encounters it changes exactly when the two arrivals disagree. The memory persists through any intervening vacancies. The sequence of material values at collision times, starting at binding, is iid fair by triangular inversion. It carries one bit of fresh recorded information per encounter and rate $\lambda$ per tick conditional on the encounter clock. The joint rate of clock and memory is $H_2(\lambda)+\lambda$, while memory alone has increment entropy $H_2(\lambda/2)$ after establishment. With an established material bit, compare its value to the value h ticks later. Given no double arrival it is unchanged. Given one or more, the last new parity masks it completely. The total variation between those two future-bit laws for opposite starting bits is exactly $(1-\lambda)^h$ with h independent subsequent traffic trials. Renewal does not guarantee a permanent memory of each event.

**A return with physical effect.** In a fully occupied patch change only the initial right color at site $-1$. Compare two evolutions with all other data equal. Record differences just before scattering, in the order right, left, material.

| Tick | Sender at $-1$ | Neighbor at 0 |
|---|---|---|
| 0 | 100 | 000 |
| 1 | 001 | 100 |
| 2 | 001 | 101 |
| 3 | 011 | 100 |
| 4 | 100 | 111 |

The tick-one arrival changes the neighboring memory. This change goes out on the leftward lane at tick two, arrives back at tick three and changes the sender's material transition. It cancels the previous difference in stored memory by tick four. All of this follows by substitution with no outside reset. A finite fully occupied dependency patch has positive probability. With unknown independent background colors the returning color itself has a fair marginal even conditional on the earlier local record. An external experiment fixing the other colors and a physical decoder of a message under random traffic are different tests.

## 3. How much earlier information can come back?

On a first encounter the two triples $(a,b,s)$ and $(1+a,1+b,1+s)$ have identical outcomes. No experiment on the resulting world, even using the entire future and common adaptive resources, can tell which occurred if all other inputs agree. At tick zero this costs exactly one fair bit per binding on the stated product input. A copy made before capture defeats the conclusion. So can a microscopic law in which the discarded choice is delivered to a side register. In that case equality of the accessible remainder lasts only while the extra register and its consequences cannot return. We have exhibited destruction by a particular irreversible law, not derived irreversible loss from observer formation.

In the already bound sector, m and both incoming colors can instead be recovered from the outgoing pair and new m, since parity is unchanged. Earlier bit pairs of the entire world can be recovered there. Meanwhile a single site can forget almost immediately as calculated above. Conditional access to each moving phase, thermal cost of binding, replacing broken material, growth from a world without this substrate and an unlimited log of earlier values are outside the construction.

**Sensitivity and interpretation.** Continuously varying intensities $p_\pm>0$ preserve the waiting and renewal results. Independent flips of color by setting-free symmetric errors on straight transmission preserve the iid law of incident fair colors but can corrupt a prepared comparison. A single flip of one comparison input inverts its update. Setting either rate to zero removes formation. Independent copies along axes give directional transport in higher dimension, with no enforced scalar isotropy. On a finite ring, lanes recur, so the proof of independence over unbounded time fails.

The strongest combined level here is autonomous realization **of the stated functions**. Fresh recording and return share the occupation carriers with a conserved wave. Formation of the bound state is generic on this chosen substrate. It uses ready material, synchronization by a common update, and irreversible first capture. It gives neither an independently selected law of observer formation nor a self-repairing experimenter. In particular the classical parity record can be refined into separate color records whenever earlier access is allowed. Nothing selects a quantum measurement update.

**Replay.** Run `python3 -I -B binding_check.py`. The checks enumerate all reflection-symmetric linear bound collisions, compute a return and verify independence by binary elimination on finite truncated traffic. The product-law and infinite-time claims use the arguments above.
