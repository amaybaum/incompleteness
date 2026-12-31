# Can a collision alter the timing of a W1 packet on its own wire?

UNIV-1 E1 establishes single-packet transport on a prepared straight line. The two-site test in #1777 concerned a fixed local encoding. This paper comparison asks whether the presence of a second moving packet changes an outgoing packet's position at a fixed wire phase while leaving both packets and the wire reusable for free propagation. [Scope proposal](https://github.com/amaybaum/incompleteness/issues/1461#issuecomment-7440426700) · [UNIV-1 §3](https://github.com/amaybaum/incompleteness/blob/1af0795e950cc06d7668b5ff425394394374d1a9/verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md#L289)

## One wire, four inputs

Use the published rounded six-neighbour rule on $\mathbb Z^3$, with $q=65536$ and $c=32768$. The ordered input state at tick 0 is $(x_{-1},x_0)$. Write $y=x-c$. On the wire $(x,0,0)$, set $y_{-1}=-1$ at odd $x$ and zero at even $x$. Set $y_0=0$ everywhere. Both deviations vanish off the wire. This defines the two-slice background $B_0$. Its native evolution gives $B_t$.

On this background define a right-moving E1 packet of odd centre $m$ by replacing $y_{-1}(m)$ with $+1$ and setting $(y_0(m-1),y_0(m+1))=(-1,+1)$. The left-moving template exchanges the two current-slice values. Its centre is the previous-slice override. Reflection $x\mapsto -x$ preserves the background and exchanges the directions. Independently include or omit the right-moving packet at $m=-3$ and the left-moving packet at $m=+3$. These are disjoint overrides. Use the same supplied wire, clock phase and template prescription across the four comparisons, varying only the two presence bits. [E1 initial-state definition](https://github.com/amaybaum/incompleteness/blob/1af0795e950cc06d7668b5ff425394394374d1a9/verification/programmes/oi-qm/reconstruction/univ-1-20261119/checks/univ_checks.py#L249)

| Initial packets | Reference at tick 24, ordered slices $(x_{23},x_{24})$ |
| --- | --- |
| Neither | The original two-slice wire background. |
| Right-moving only | Right-moving template at $+5$. |
| Left-moving only | Left-moving template at $-5$. |
| Both | Determine whether two separated outward templates return on the same background, and locate their centres. |

Reuse E1's exact two-site translation per six ticks, the six-tick background period and reflection for the first three rows. The infinite wire has no periodic identification of positions. The four-period read fixes both the spatial origin and the temporal phase.

## Decision on the joint input

1. Use the native recurrence for the encounter. Reuse the solo trajectories on dependency cones that coincide with their respective controls, and the background elsewhere. Every neighbour, including off-wire sites, evolves freely. UNIV-1 Lemma 2.2 allows a one-dimensional reduction while its ternary boundary condition holds. A leak means an actual off-wire deviation. Require confinement at every tick through 24, with the original modular representatives wherever a centred calculation would need a range check.
2. At the read, require equality on the **entire ordered pair of lattice slices** with one left-moving E1 template at an odd $m_-<0$ and one right-moving template at an odd $m_+>0$, on $B_{24}=B_0$ everywhere else. Require disjoint supports of the deviations from the wire background. Bound the region requiring comparison by native propagation from the two finite defects. Report a wrong packet phase, missing packet or residual wake even if the two peaks lie near the solo positions.
3. To establish clean outward continuation, bound the departures from the background of both isolated outgoing templates throughout one six-tick period. Show that, at each step in that period, no site's update reads deviations from both packets, accounting for its previous value and all six current neighbours. Ordered, separated update neighbourhoods move two sites farther out on each side per period, yielding continuation by locality and induction. If separation or an equivalent exact continuation argument is missing, record only the finite-time match.
4. Compare the oriented exit displacements $d_+=m_+-5$ and $d_-=-m_--5$. Two zeros give clean free endpoints if the restoration and continuation tests pass. A nonzero displacement under those tests is a conditional shift of that exit. At a fixed odd downstream site sampled at the same six-tick phase, a packet centre shifted outward by $d$ arrives $3d$ ticks earlier; a negative $d$ gives a delay. This inference uses the calibrated outgoing translation. The endpoints alone do not identify a native detector event, time spent in contact or which indistinguishable incoming packet took which path.

Stop at a confined clean outcome, a proved failure of the specified criterion, or the first unresolved equality or continuation bound. This single encounter supplies no test of universal computation, repeated circuit composition or physical loading and readout under #866/#1220. P1–P3, PLANAR-TURN, NU9-CHECK and PM-D5 keep their holds. Paper execution requires separate owner approval. Numerical execution remains separately gated. Physical measurement sourcing remains **NOT PASSED**.
