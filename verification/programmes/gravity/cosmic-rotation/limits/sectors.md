# What can a single physical event compare?

## Two independent causal sectors

For either six-neighbour rule assign the event $(x,y,z,t)$ the parity

$$
p=(x+y+z+t)\bmod 2 .
$$

Every input to a new event has that event's parity. The six nearest sites enter from one tick earlier, and the same site enters from two ticks earlier. Induction shows that the value of any one event is a function of **only one** of the two sets of initial data. No linearity, small-signal limit, translation invariance of preparations or lack of wrapping is needed. Use the infinite lattice or even periodic side lengths. An odd periodic side can connect the sectors after a winding path. A different law with an additional current-site input need not respect this split.

## Implication for the integrated detector

In the [carrier](../structure/correlation.md), $A$ occurs where $3z-t$ is even, $B$ where it is odd. In $B$ the sign $u$ occurs on odd transverse parity and $v$ on even transverse parity. Thus one spacetime sector receives $u$ and the other $v$. This also follows directly from the [source](native.md) on the initial pair. A common translation or a clock change can exchange the assignments. Fix all nuisance data, including timing, translation, carrier, mirrors and equipment, independently of the two choices.

No single predetermined raw lattice event can distinguish agreement from disagreement for all four sign pairs. Even an arbitrarily complex detector made of these cells has this limitation. A pulse can take different physical routes and leave a persistent record in each sector. Combining those records is a separate operation.

For independent fair signs, every decision function of a single such event succeeds with probability exactly $1/2$, conditional on each setting of the nuisance data. The same holds for random choice of an event made independently of the signs, or adaptive processing confined to one causal sector. In the latter case any eventual branch outcome, including a stopping event defined within the sector, still has no dependence on the other sign. A selection criterion consulting both sectors falls outside the claim.

More generally a randomized single-event test for independently assigned phases $\alpha,\beta$ has a probability of the form $F(\alpha)+G(\beta)$ after averaging over shared, input-independent settings. Its four-corner contrast vanishes. For an equal-intensity coherent analyzer with target probability

$$
P(\alpha,\beta)=\tfrac12(1+\cos(\alpha-\beta)),
$$

the contrast $P(0,0)+P(\pi,\pi)-P(0,\pi)-P(\pi,0)$ is two. Therefore **the minimum worst-case probability error is exactly one half** in this randomized class. A fair random answer attains the bound. This is an operational test of a proposed analyzer, not an assumed microscopic law.

## Scope of the obstruction

- A site's two consecutive values belong to different sectors. An outside calculation on that pair is already a joint readout. The earlier [34-tick experiment](../structure/phase.md#physical-combination-at-one-site) explicitly uses such a pair. In that earlier device the two template signs also share the same sector at launch, so the separated-input hypothesis is absent.
- Recovering the correlation vector by a local formula and actually implementing the formula are different tests. In particular the square of a sum, or a logical comparison of two records in opposite sectors, cannot simply be declared the value of a later single event.
- In the [Maxwell construction](limit.md), two independent potentials in different sectors give a full mathematical vector readout. If a physical analyzer requires a relative-phase interference term between these separately encoded waves, the same bound applies to its single-event outcome. A receiver using a distributed record with a separate interpretation is not excluded.
- In the [phase bank](angle.md), both incident fields enter the same local sums. The additive probability restriction for separated inputs does not apply. This points to a test for any proposed combination of these devices. Check which independent inputs reach the ancestors of one output before asking whether its measured contrast equals the optical one.

## Rotating the polarization basis does not remove the test

Fix a nonzero wavevector and branch in the continuum construction. Normalize the two nonzero orthogonal electric columns to unit length. At this one mode any choice of their complex amplitudes can be made by the corresponding two potential amplitudes, with a common attenuation to respect the preparation bounds. Consider equal incident magnitudes and a unit analyzer with coefficients $(a,b)$ in this basis. Under the usual squared projection target its normalized reading is

$$
\frac12+\operatorname{Re}(\bar a b\, e^{i(\alpha-\beta)}).
$$

Choose the phase origin to make the second term maximal at equal phase. The four-corner contrast is $4|a b|$. Thus the optimal worst-case error for a randomized single-event outcome is $|a b|$ on this family. The constant half response again attains it. Aligning one apparatus with a single channel removes the lower bound for that apparatus, but an equal-weight analyzer always exists in the target family. The inputs here are independent channel phases with unchanged laboratory settings and overall amplitude. This argument does not cover a source that precomputes analyzer outcomes or encodes both inputs together within one sector.
