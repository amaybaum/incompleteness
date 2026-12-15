# 3 · When do orientation and timing screen both wings?

**Goal link (§A.47).** For #1060 and #914, which distinctions can a finite apparatus use before each commitment? Rotate the whole arrangement relative to the lattice. Hold the angle between analysers, choice menu, source, initial law, local response functions, clock and physical lengths fixed. Whether such rotations can be implemented is a separate requirement.

**Decision.** On the reference cubic graph, equal Euclidean lengths can give different exclusions. This constrains the availability of influence. It leaves the response inside the allowed region and any observable angular variation undetermined.

## Point comparison

With integer displacement $z$ and $k\ge0$ synchronous updates, let $D=\|z\|_1$ and $R=\|z\|_2$. The [reference result][speed] excludes influence for $D>k$. At $D=k$ there is time for a shortest path. An actual response needs proof. **Only under** the additional calibration of Euclidean lengths and ordinary speed $c=1/\sqrt3$ in these units is the test for being outside the wave cone $3R^2>k^2$. The window then has $D\le k<\sqrt3 R$.

| Displacement for integer $h>0$ | $D$ | $3R^2$ | At $k=D-1$ | At $k=D$ |
|---|---|---|---|---|
| $(h,0,0)$ | $h$ | $3h^2$ | excluded, outside wave cone | allowed, outside wave cone |
| $(h,h,0)$ | $2h$ | $6h^2$ | excluded, outside wave cone | allowed, outside wave cone |
| $(h,h,h)$ | $3h$ | $9h^2$ | excluded, outside wave cone | allowed, on wave boundary |

The graph verdicts stand without the wave calibration. The gap closes along body diagonals since $D\le\sqrt3 R$ with equality precisely for equal absolute components. Both norms are invariant under signed permutations, including reversal. At $k=3$, $(3,0,0)$ and $(2,2,1)$ have $R=3$ and $3R^2=27>9$. The first admits the three successive axial reads exactly at the deadline. All three must work. The second needs at least five hops, so it is screened in both directions for simultaneous point choices and equal deadlines. If the second arrangement gave local statistics, the first could still give exactly the same statistics.

## From points to apparatus

For Alice's two programs at fixed Bob program and common response-relevant start, collect every possible source $(u,s)$ of the change, beginning at actual launch. Include preparer residues if they vary, controller, writes, timing, delays, copies, selectors and motion of the ports. Collect every possible contributor $(v,t)$ to Bob's commitment, including its location, time, failure status, memory and both phase slots. For the reference update require

$$
d_1(u,v)>t-s\qquad\text{for every such pair with }t\ge s .
$$

By [the support argument](LOCALITY.md), this suffices to exclude Alice's effect. **Recompute** with Bob varied and Alice fixed, for each local program and all relevant starts. A changed state already outside the assigned wing at launch can invalidate the local-intervention premise. A difference present before a claimed choice needs tracing back to its source.

For stationary $\ell_1$ balls of integer radii $r,r'$ about centres at distance $D$, the minimum is $\max(0,D-r-r')$. The triangle inequality gives the lower bound and a shortest lattice path attains it for full balls. For subsets, use the actual sites and times if this bound does not suffice. With uncertain clocks allow the earliest launch and latest commitment. A subsequent use has its own deadline.

For example at $(2,2,1)$ and three ticks, allow both launch balls radius one, Bob's read a point and Alice's read radius one. Alice to Bob still needs four hops. Bob to Alice can use three, from $(1,2,1)$ through $(1,1,1)$ and $(1,0,1)$ to $(1,0,0)$ in the reference envelope. The reverse exclusion is lost. Launch one tick earlier and the four-hop exclusion can also be lost. This is a support calculation. It supplies no actual controller.

At equality trace directed inputs along shortest paths, with no spare tick for waiting or lag. For overlap test the actual writes, their order and which values the read consumes. A common site alone establishes neither exclusion nor response. For the [prepared branch][prepared] replace the reference test by predecessors of the full update and operations across both settings and every allowed start. With a certified radius $L$ the sufficient bound uses $(t-s)L$. Otherwise even the direction of an exclusion can change. A graph hop count without the address operations cannot settle it.

**Timing qualification.** In the [corrected fixed-delay comparison][correct], write $\Delta=s_B-s_A$, durations $d_A,d_B$ and earliest delays $\tau_{AB},\tau_{BA}$ in integer ticks. With arrival at the deadline admitted, both directions are excluded precisely when

$$
d_A-\tau_{BA}<\Delta<\tau_{AB}-d_B .
$$

No integer offset satisfies this if and only if $d_A+d_B\ge\tau_{AB}+\tau_{BA}-1$. For simultaneous starts test $\Delta=0$ directly. The all-offset conclusion needs fixed delays and durations. It cannot be applied to unspecified setting-dependent paths.

## From screening to an observable restriction

Apply [Main's ceiling][main] separately at each orientation. Require deterministic response completeness, simultaneous disjoint interventions reading and writing only their own wings, both strict exclusions, and a common response-relevant law independent of the choices, with all four setting pairs of positive probability. Retain every attempted outcome, non-detection, failure, timing and usage record. Apply a fixed local binary assignment on every attempt. For multi-tick controllers first prove that at every fixed start varying either program leaves the opposite assigned answer unchanged, including dependencies of the controller and commitment rule. With this reduction each start has local signs $A_x,B_y$ and

$$
A_0(B_0+B_1)+A_1(B_0-B_1)\in\{-2,2\}.
$$

Average with the same weights for all four choices to obtain $\lvert S_{\rm CHSH}\rvert\le2$. On the infinite lattice use finite supports as in Main's corollary, so the local response table is measurable. A common law on the response data is substantive. The full initial state of a closed setting generator can determine the choice itself.

**Operational balance.** For each physically available local transcript $h$, Bob policy $\beta$ and two remote policies $\alpha,\alpha'$, require

$$
\Pr_\mu[H_B^{\alpha,\beta}=h]=\Pr_\mu[H_B^{\alpha',\beta}=h]
$$

and the reverse comparisons at Alice. Use the joint history including accessible heralds, failures, memories, preparer and timing records and actual continuation from the outgoing state. [History balance][balance] controls each prefix by summing over extensions. Separate one-time marginals do not suffice. Do not grant a global archive or discard failures. Separate later ordinary communication from any claim about an isolated window.

**Control at equality.** [B1][b1] on a side-nine cubic torus has graph distance two from the origin to $(1,1,0)$ and two updates from kicks to read. At cut zero only $(-1,0,0)$ carries a nonblank pair. Its two equally weighted herald values precede the choices at cut one. At Bob setting 1 the [exact readout table][table] gives

| Herald pair | Bob at Alice setting 0 | Bob at Alice setting 1 |
|---|---|---|
| (1,0) | (0,1) | (0,0) |
| (1,2) | (0,0) | (0,1) |

For the first row the two intermediate sites on the face diagonal each read the sum of Alice's kick $x$ and Bob's 2 modulo three. Their next currents are both 2 at $x=0$ and both 0 at $x=1$ under the rule that sends only residue 2 to 2 and all others to zero. Bob's four other neighbours give 2 each. The last drive changes from 0 to 2 and subtraction of lag 2 gives the displayed 1 and 0. Alice's read at fixed own setting is unchanged by Bob in the full table. Equal geometric reach does not imply equal effects.

With the herald withheld, the two Bob pairs in the table each have probability one half at either remote choice. The tested marginal balance holds at both wings and the assigned signs give CHSH 4. With herald value available to Bob the joint event “herald (1,0), read (0,1)” has mass one half versus zero. Actual access to that value needs its own physical route. This comparison neither postselects on output nor certifies causal separation.

Retain [H-SDC's suspension][hsdc]. Its no-signalling check passed only for the tested direct route, P*, schedule, window, unit settings and uniform $2^{15}$ background. Unit settings were absorbed, the score itself was bounded by two and stationary endpoints disagreed. Nothing here reopens it.

**Physical limit.** No laboratory exclusion follows without a distance and clock calibration, orientation and frame map, actual choice and registration windows including uncertainties, and observed distributions for the relevant allowed configurations. No averaging across orientations can replace these tests. The independent [four-party comparison](BANCAL.md) requires additional premises.

[speed]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/papers/Main.md#L434-L438
[prepared]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/papers/Substratum.md#L131-L133
[correct]: https://github.com/amaybaum/incompleteness/issues/1060#issuecomment-6814363546
[main]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/papers/Main.md#L384-L436
[balance]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/prepared-pair-source.md#L100-L132
[b1]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/bell/postqm-s2-1060-20261207/RESULT.md#L16-L54
[table]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/bell/postqm-s2-1060-20261207/lean/PostQMS2.lean#L192-L282
[hsdc]: https://github.com/amaybaum/incompleteness/pull/1734#issuecomment-7367372774
