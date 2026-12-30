# Fixed precision, direction and a physical probe

**Eight levels suffice for an oscillator to select one of two diagonal pulse trains and change six neighbouring cells.** The selection uses a relative clock phase. The same encoding along an axis can remain motionless forever, even when its initial macroscopic profile is smooth. A separate speed bound excludes isotropic causal transmission at the proposed speed on **every constant background with two to ten levels**, regardless of the launch code, for passive local readout. Time-dependent media matter.

Use mesh and tick size $h$, representatives $0,\ldots,q-1$ and
$X_{t+1}=(R(\sum_{\rm nn} X_t)-X_{t-1})\bmod q$, where $R(m)=\lfloor(m+1)/3\rfloor$.
The comparison speed is $c=1/\sqrt3$. Three checks led from direction to physical detection and then to a restriction independent of this particular code.

## 1. Put the same pulse density in three directions

Set $q=8$. For $k=1,2,3$ let $l$ sum the first $k$ integer coordinates. Signed normal distance is $s=hl/\sqrt{k}$. For any binary sequence $G$ on even layers, zero on odd layers, prepare on both starting slices $-1,0$

$$
X=6+F(l),\qquad F(l)=G(l)+G(l+1).
$$

Thus every value of $F$ occurs in an equal adjacent pair. First consider a finite train in $l<0$ with closest occupied layer $-d$. Infinite planes can be truncated to a common bounded physical region containing the backward cones for any fixed observation window. A claim for all times uses the infinite planes.

* **Axis.** Every site has at most one neighbour at a different value. Hence the sum differs from six times the center by at most one. Rounding gives twice the center exactly. The entire profile is stationary.
* **Face diagonal.** At a blank layer just ahead of a front of ones, two inward neighbours contribute a unit each, so $R(2)=1$. The first change at the origin occurs at tick $d$, speed $1/\sqrt2$. This says nothing about later preservation of the waveform. A different start, $X_t=6+F(l-t)$ at $t=-1,0$, transports the profile exactly forever. Substitution reduces the required rounding to $|2F(j)-F(j-1)-F(j+1)|\le1$, true for paired data.
* **Body diagonal.** Three neighbours on either side give the exact solution
  $X_t=6+G(l-t)+G(l+t+1)$. The two arguments have opposite parity. Both initial slices agree with the specified data and the first change occurs at tick $d$, speed $1/\sqrt3$.

### Smooth profile test

Choose two compactly supported smooth intensities $p_0,p_2$ in $[0,1/2]$ on the negative half-line. At layers $j=\alpha\bmod4$ for $\alpha=0,2$ take $G(j)$ to be the increment of the floor of the running sum of $2p_\alpha(hj/\sqrt{k})$ on that residue. Each increment is zero or one. Its discrepancy summed over any interval of allowed layers is less than one in magnitude. Each stream therefore has macroscopic density $p_\alpha/2$. Averaging over any fixed physical normal interval gives error $O(h)$ by this discrepancy and the smooth Riemann sum bound. The initial density of $F$ tends to $p_0+p_2$ and the two slices are identical.

On the body diagonal each translated stream is recoverable by the corresponding residue of $l-t$ or $l+t+1$. At physical time $\tau$ its two densities are $p_\alpha(s-c\tau)/2$ and $p_\alpha(s+c\tau)/2$. For each component assign a perpendicular unit vector $e_\alpha$ and for each sign of travel assign $(E,cB)$ the pair $(e_\alpha,\pm\hat n\times e_\alpha)$ multiplied by that density, with $\hat n$ the unit normal. These smooth plane waves solve the free Maxwell equations by differentiation. The initial macroscopic magnetic field vanishes. This representation requires a choice of basis, registration and averaging. It supplies neither a physical rotation of the basis nor a general electromagnetic limit.

For the scalar control take $p_2=0$, $p_0(s)=(1-(20s+21)^2)_+^4/2$, a compact $C^3$ bump. Average $X-6$ over $|s|\le0.01$ at the nearest tick to physical time 1.85. An isotropic wave would give approximately 0.141669 for every direction. Here $N=1/h$.

| $N$ | Axis | Face | Body |
|---:|---:|---:|---:|
| 128 | 0 | 0.666667 | 0 |
| 256 | 0 | 0.571429 | 0.111111 |
| 512 | 0 | -3.266667 | 0.117647 |
| 1024 | 0 | -2.413793 | 0.142857 |

The negative entries are differences of raw representatives after modular crossings. No convergence on the face is inferred. First arrivals at the origin under this encoding occur at times tending to $\sqrt{k}$ for $k=2,3$ since every fixed interval just inside the support edge eventually contains pulses. The axis failure survives any smoothing confined near the detector.

## 2. A one-cell selector and its limitations

Use the body diagonal. On the two starting slices add a displacement at the origin only. Its isolated evolution in the constant background is $e_t=(1,0,-1,0)_{t-\alpha\bmod 4}$ with $\alpha=0$ or 2. This is a local oscillator under the unmodified rule. In the traveling field all neighbour sums are multiples of three, so changing one input by at most one does not change the rounded force. The additive prediction for the oscillator and waves is therefore exact until a representative would leave range.

For $t\ge0$, the incident bit at the origin is $G(-t)$, and a pulse on the other residue meets oscillator value $-1$. The **first** selected bit meets $+1$, changing the predicted 8 to raw 0. At the next update all six neighbours receive the displacement $1-8=-7$ in their sums, so their raw values drop by two relative to the wave alone. The positive axial neighbour reads 5 instead of 7. Before this event the neighbours always read at least 6. There is no such event if the selected stream is absent. The outcome is physical in the sense of causal changes at other sites. Interpreting a threshold remains external.

| Pulses at layers | Phase 0, first neighbour below 6 | Phase 2, first neighbour below 6 |
|---|---:|---:|
| None | Never | Never |
| $-12$ | 13 | Never |
| $-14$ | Never | 15 |
| Both | 13 | 15 |

The pulses in the table are positions of ones in $G$. The table refers to isolated preparations on the infinite lattice. The finite replay stops at the first response or tick 17. Without the probe the neighbour stays at least 6. Shifting a single stream two layers changes the selector response while leaving its limiting unlabelled density unchanged. The one-cell phase reference is prepared. This is a first-hit detector, with no demonstrated reset, and it reacts to clock slots rather than a derived spatial polarization. Neither repeated measurement nor a squared-cosine law follows.

## 3. A bound independent of the launch code

The [earlier front bound](../physical/causal.md#sharp-axial-front-bound) covered flat eight-level backgrounds 3 and 4. Let both initial slices now be constant $b$ outside a half-space, with arbitrary edits inside. Require only
$\max(b,q-1-b)\le9$. This includes every background for $q\le10$ and selected backgrounds through $q=19$. Write $r$ for the projection on a unit normal, after choosing the origin so all edits satisfy $r\le0$. Let $A\ge B\ge C$ be the absolute components of the normal in decreasing order. Put
$V=(A+B)/2$ and $L=(A-B)/2$. **Every site with $r>2L+tV$ is unchanged at tick $t\ge0$.** No bound on transverse extent or on activity behind the front is needed.

For each of the two maximum signed displacements $m=b,q-1-b$ separately put $v_m=[m\ge5]$, $w_m=R(m+4v_m)$. For $0\le m\le9$,

$$
w_m\le\min(m,4),\qquad R(w_m)\le v_m,\qquad R(v_m)=0.
$$

Maintain three bounds beyond nested planes. With $M_t=2L+tV$, the displacement in the corresponding sign is at most $w_m$ for $r>M_t-2L$, at most $v_m$ for $r>M_t-L$, and zero for $r>M_t$. All hold at zero. At the next tick the older center in each tested region is blank because $V\ge L$ and the older slice is initially blank there.

1. For $r>M_{t+1}-2L=M_t+B-L$ the outward major-axis neighbour is blank, the inward one contributes at most $m$ and the other four contribute at most $v_m$ each.
2. For $r>M_{t+1}-L=M_t+B$ only the inward major neighbour can contribute. Its projection exceeds $M_t-2L$.
3. For $r>M_{t+1}$ that same projection exceeds $M_t-L$.

Oddness and monotonicity of $R$ give all three bounds. Considering both signs before taking the modulus shows that no wrap occurs in the tested region. This completes induction. The normal speed is bounded by $V$, which is below $c$ in an open set around the axes, including every axis where $V=1/2$. Any passive detector of fixed physical radius can be placed far enough away to resolve the discrepancy. The face and body examples attain the respective bounds for first arrivals.

**Active detector control.** Return to the stationary axial source with closest layer $-d$. Allow arbitrary actions within $z\ge0$, with the same initial detector in both runs and no observations outside this region. Compare with and without the source, here choosing $z$ as the normal coordinate. In the absence of detector actions the source is static. A disturbance originating in the detector cannot travel farther than $t$ by tick $t$. Thus for all ticks through $d-2$ the two disturbances evolve separately, since on the previous tick their supports are at least three layers apart. At ticks $d-3,d-2$ the runs can differ only at $z\le-d$. No detector response can differ before $2d-2$.

The stronger envelope above even permits replacing $d-2$ by $2d-6$ for $d\ge4$, since the isolated detector cannot penetrate past $z=-1-t/2$. Arbitrary actions in its half-space leave the envelope induction unchanged outside. Hence the first possible distinction is no earlier than $3d-6$. This also covers controllers using local memory and a common random seed. With the bump above, a detector beginning at physical coordinate $-0.01$ has $hd\to0.99$, missing the target by physical time 1.85 even by the weaker estimate. The argument uses pinning of the chosen source. General active detectors on arbitrary encodings require a separate analysis.

**A necessary qualification.** Spatial uniformity alone does not suffice. At $q=9$ the spatially constant background $b_t=6t\bmod9$ is an exact solution. Change only the origin at tick zero from 0 to 8. On each of the six axial rays the unique fastest path has representative differences
$8,-6,-2,8,\ldots$ at the first allowed ticks. Indeed
$d_{t+1}=(b_{t+1}+R(d_t))\bmod9-b_{t+1}$.
This reaches speed one. Every spatially uniform background is affine modulo $q$ by the recurrence. Among such backgrounds, nine is the smallest alphabet allowing indefinite fastest axial transmission from one initial site. For $q=2,\ldots,8$, [enumeration](precision.py) tests all initial triples of background, increment and edited symbol. At each tick the state is the background residue and the edited representative at the front. There are $q(q-1)$ noncoincident pairs, so surviving that many transitions implies a cycle. None survives below nine. The longest surviving runs of consecutive axial steps for alphabets two through eight are respectively 0, 2, 2, 2, 3, 5 and 5. If such a maximum is $J$, every $J+1$ ticks the axial front of **any** half-space edit advances at most $J$ layers. Indeed to advance $J+1$ layers in that time a changed endpoint would need the unique straight path from the extreme layer at the start of that interval. At every step on this path all other inputs are still at background, forcing the same recurrence. Start each interval at the outermost extent of the last two slices. This bound for varying backgrounds is weaker than the stationary bound above.

## Reproduction and scope

Run [precision.py](precision.py) with Python and NumPy. The envelope test uses 56 choices of alphabet and baseline, seven normals, and ten updates on a side-27 cube with a radius-two edited box. The nine-level test checks all six rays for twelve steps. The direction tests use exact plane reduction with layer period $8N+1$ and no seam in the tested cone. The two-stream check verifies 131,072 layered entries. The physical selector uses the complete six-neighbour update on a side-40 cube. Its first events precede any contribution from periodic copies. These experiments leave open fixed-precision isotropy on structured backgrounds, emergence for a different microscopic code, and physical realization of the vector readout.
