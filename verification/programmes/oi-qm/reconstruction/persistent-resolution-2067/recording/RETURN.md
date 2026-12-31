# The stored answer and the returning bit

The binary cubic law admits this failure of a recovery test. A pair of complete recording sites has the **same joint state** for both inputs. Wait one more tick with the usual couplings in place and either site gives the input with certainty. One intervention on the exterior controls which bit it gives.

## A two-tick experiment

Use the representative in [NATIVE](../renewal/NATIVE.md), with previous and current binary slots at each site of the cubic lattice. Let $A$ sum the six nearest neighbours modulo two. One tick takes
$$
(P,U)\longmapsto(U,V),\qquad V=P\oplus AU .
$$
Take the left and right sites at $-e_1,+e_1$. The source at the origin holds previous bit $h$ selected as 0 or 1, current bit $j$ from a fair independent coin. Start with other slots zero in the necessary finite neighbourhood. A radius-three current and radius-two previous ball suffice. The rest is arbitrary. Equivalently use a sufficiently large torus, for instance side nine. The two displayed preparations differ in a physical bit.

| Date | Complete frame at each recording site | Center at date one | Best gap from the displayed pair at that date |
|---|---|---|---|
| 1 | $(0,j)$ | $(j,h)$ | 0 |
| 2 | $(j,h)$ | | 1 |

At date one the fields outside the two sites also matter. Coupling the preparations at identical $j$ and identical other bits, the only difference on that slice pair is the **current slot at the center**. At date two it has reached both sites. [Return.lean](Return.lean) checks the table, invariance of any function on the first pair with matched auxiliary input and the effect of replacing that center bit by $r$. Both sites then carry $(j,r)$.

The left site itself functions as a receiver and as one tick of local memory. There is no clock gate, missing trial or helper in the two updates. The two frames can be read together at date two at one site. Specifying the collection date, retaining the result longer, comparing many trials or reporting to another apparatus requires a reader with those capabilities. One can add a synchronized two-step controller and copy the two slots by XOR into two fresh zero cells. This last gate and the ready cells are extra apparatus. The native slots alone give actual storage and transport, without a claim that a self-building reader exists in this law.

* **Pair isolated at date one.** Even an arbitrary subsequent device initialized by a common kernel of this pair has gap zero. The same conclusion holds if the rest supplied to the device has the same conditional law given the pair. This covers arbitrary joint processing, feedback, stopping and later access to copies of those records.
* **Wait in place.** Natural evolution is an open operation on the pair. A reading restricted to one site at the end need not be an operation on the pair at the start. The difference has been exported relative to the pair and is temporarily unavailable there. The full update has a local inverse.
* **Intervene on the route.** Randomly flip the center bit at date one with independent probability $e$. With independent complete loss of the delivered report with probability $f$ (a reported absence), the output TV is $(1-f)|1-2e|$. With access also to the flip on delivery it is $1-f$. At $e=1/2$ the marginal reveals nothing and the joint record gives everything on delivery. An irreversible common overwrite instead makes the two matched fields identical if it leaves no other copy. A reversible swap puts the distinction in the old-bit store. It must be counted if later accessible. Preparation tags, start choices, the source memory or pre-positioned readers of the center can independently defeat a proposed isolation test.

## Preparation on a random background

There is no need to impose a clean ball. Under independent fair slots $U,V$ are also independent fair fields since $V$ is an independent fair field conditionally on $U$. In these coordinates put $j=U(0)$ and $h=V(0)$. For each recording site $s$ require
$$
 U(s)=0,\qquad V(s)=j,\qquad
 \bigoplus_{t\sim s,\ t\ne 0} V(t)=0.
$$
The two sets of five remaining neighbours are disjoint from each other, the recording sites and the center. Thus there are six independent fair constraints, leaving $j,h$ independent fair. The same table follows. A spontaneous layout has probability $1/64$ and that layout with prescribed $h$ has probability $1/128$. These figures describe an ensemble. Recognizing a layout from inside costs access to its relevant bits. For example a common acceptance flag on spontaneous layouts with a null report on all failures weights a conditional gap of one by $1/64$ when comparing the two conditional ensembles given $h$. Inspecting rejected fields, selection logs or different waiting times is a different experiment.

For a commanded finite preparation, set the two $U(s)$ first. Fix the desired $V$ values at $s$, at the center and at the outer neighbour $\pm2e_1$ on each side. The latter two solve the parity constraints using the other four neighbours on each side. Realize each chosen value by setting $P(v)=V(v)\oplus AU(v)$ there, computing the other $V$ values from the updated $U$. This takes at most seven assignments on staged initial data with bounded local sensing and an order of operations. For an implementation at finite speed prepare an independent fair buffer on a ball containing the requisite neighbourhoods on both slices, compute the constraints there and swap the buffered region into the field at launch. That costs many more physical operations. The seven assignments alone do not initialize a live unknown field. The prepared $V$ outside the five pivots can depend on the change in $U$. At fixed background the two settings differ only at $P(0)$. These replacements are a preparation resource. In a reversible extension save overwritten bits, signals in transit, the source setting and the control state outside the tested pair. The deterministic example has no rejected runs. Neither commanding the initial data nor erasing the loader follows from the passive recurrence.

[Return.lean](Return.lean) also checks synthesis of the previous frame and the general parity implication. [return_check.py](return_check.py) independently enumerates the 16 relevant binary coordinates of $U,V$, including every failed layout, and simulates the two ticks and center substitution for every accepted layout. The other $U$ coordinates are immaterial by the inverse identity. The program also counts the noisy and missing reports exactly.

The binary source is classical and the certain-answer state **on the encountered local face** is unique. The second slot could be a nuisance on an unrestricted four-state site. Even granting uniqueness by restricting the first slot to its known value at date one, the returned bit does not test the entanglement of that pair. The premise that fails is causal closure of recovery.
