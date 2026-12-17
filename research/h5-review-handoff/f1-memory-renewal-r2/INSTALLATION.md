# Installation, control and decision criteria

This document defines the problem. The labelled diagrams specify proposed hardware. No successful preparation is asserted.

## 1. Native family

Arithmetic is in $\mathbb F_5$. A site holds its current and previous symbols. Every edge is unweighted, undirected and permanently active, including at the first and last update. At every vertex $i$ and every tick,

$$
 z_i(t+1)=g\left(\sum_{j\sim i} z_j(t)\right)-z_i(t-1).
$$

The primary drive is $g(u)=u^3$. The matched additive control is $g(u)=2u$. Use one drive throughout an installation. They are two different test laws from A, not a claim about the native $2^{16}$ alphabet or a choice the observer can switch. No other local operation is allowed by this model. Both symbols shift under the same rule. The previous symbol is not an extra writable register.

For each integer $m\ge3$ take a source $S$ with two internally disjoint simple paths of length $m$ ending at archive $H$ and actuator $F$. Connect $H$ to $F$ through one intermediate relay $R$. Append a simple path of length $m+3$ from $F$ to a second source $Y$. No other vertices or edges. These are finite, closed, autonomous installations. The size parameter defines a family for proofs, never a search range.

**Smallest member in this family, $m=3$.** Each dash is a permanent edge. The two occurrences of each named vertex refer to the same site.

~~~text
S — h1 — h2 — H — R — F
S — f1 — f2 — F
F — d1 — d2 — d3 — d4 — d5 — Y
~~~

Equivalently this is an eight-cycle with a six-edge delay line, 14 sites and 28 initial symbols. For the route comparison below there are two replicas, charged separately. No hidden switch, synchronizer, channel, tape, recognition flag or intermediate replacement. The tick labels are an external test convention. The law itself receives no clock or instructions.

## 2. Starts, price and observations

| Site or set | Current at 0 | Previous at −1 |
|---|---|---|
| $S$ | $x$ | stock |
| $Y$ | stock | $y$ |
| All others, including $H,R,F$ | stock | stock |

$x$ and $y$ are independent, uniform, unmarked occupied symbols. The second signal is already in the remote source. Its effect reaches the actuator later through propagation. There is no later source injection or delayed choice. Select any subset of the stock coordinates before the run and assign any field constants to them. All remaining coordinates are mutually independent uniform and independent of both signals. No input-dependent placement, cross-slot correlation, selection, refresh or reset. A chosen tuple is one preparation, fixed for all starts. The preparation source itself is supplied and remains to be justified.

$K$ is the number of fixed stock coordinates per module. In the smallest member $0\le K\le26$. Count source surroundings, both slots of every helper, the delay line, archive and relay. Give the named set, constants, causal support and timing in any claim. One extra calibrated symbol means fixing one previously free coordinate on the very same hardware, keeping all other status and values fixed. An optimized price difference between unrelated placements does not prove this nested substitution. Report both if possible. Signal labels, apparatus size, contact loads and deadlines remain explicit. No conversion of $K$ to energy or a universal measure of work.

The only views in the preliminary service are the complete two-slot state at $H$ and the complete two-slot state at $F$, each locally. These are separate recipients. No physical trajectory is omitted. All earlier correlations, storage, alternate paths and feedback affect the views through the full update. No catalogue of observations is retained by an external observer for use in the service. A pooled or longer history may diagnose a missing value. It cannot be treated as a locally delivered record.

An exact local record of $q$ at $(i,t)$ means the target is constant on each fibre of the two-slot projection of the supported histories at that cut. Permit **all** decoding functions of that pair. A decoder can depend on the named cut, role and fixed preparation, never on a hidden start. This is an upper bound on read access. It does not install a decoder or guarantee causal use. No read operation feeds back into the dynamics. No claim about every possible larger observer follows.

## 3. Services and minima

For each fixed graph and drive let $K_D$ for a duty $D$ be the least $K$ among all allowed preparations meeting it, or infinity if proved impossible. “Unresolved” is distinct from infinity. The archive site $H$ and the retention duty $H$ are distinguished by context.

| Duty | Exact requirement on every supported start |
|---|---|
| $P$ · First acquisition | Before tick $m$, neither recipient has any information about $x$. At $m$, both $H$ and $F$ separately recover $x$. |
| $H$ · Retention | $P$ and a local archive record of $x$ at every integer cut from $m$ through $m+4$, inclusive. |
| $U$ · Release | $P$ and a record of $y$ at $F$ at $m+4$, with neither recipient informed of $y$ earlier. No continuing duty on the archive. |
| $J$ · Joint service | All duties $H$ and $U$ on one preparation and one evolution. No requirement to retain the original source, a third copy or a blank. |

**Prior ignorance.** For a label $q$ first due at $t$, take the joint ordered pairs at both recipients over cuts $0,\ldots,t-1$ as a single prefix. Require its conditional distribution to be the same for every value of $q$, at fixed value of the other label. This is a diagnostic on the input law. The prefix is not supplied as a view to either recipient. Require this for $x$ in all duties and for $y$ in $U,J$. Apply it also to the permutation control. In the twin comparison hold the other module's signal labels fixed as well.

At $m+2$ also ask whether the input to the next subtraction at $F$ is fixed across the support, dependent on the earlier signal or recoverable with some other value. The literal blank test is a diagnostic only. Test Y acquisition at the prescribed tick even if the blank fails. Exclude accidental signal independence by varying each input across its full alphabet on the same background.

On each run require the full paired duty over all cuts. For finite prices the nested duties imply $K_J\ge\max(K_H,K_U)\ge K_P$. Do not count that implication as a discovery. A cost of retaining the archive requires a comparison with $U$, and a cost of another read while retaining it requires a comparison with $H$. If the joint price exceeds both, identify the shared constraint preventing simultaneous attainment. Keep failure of a particular placement separate from the price optimized over all placements. A pair of distinct successful preparations cannot certify the joint service.

**Compatible-union check.** Treat a stock as a partial assignment of constants to initial positions. Two stocks agree on their intersection if every common position has the same value. For the fixed native law, exact decoding on all starts survives restriction to a smaller support. Check prior ignorance separately from the path distances. A compatible union of a retention stock and a release stock therefore offers a candidate joint stock at the union's price, counting shared positions once. Record the cheapest certified such union or prove its exclusion at the price claimed. Distinguish a pair that needs different positions from a pair requiring different values at the same position. A single incompatible pair proves no general conflict. Include alternative placements, encodings and constants, including separate solutions that are not themselves optimal, within the claimed budget. Do not transfer the restriction argument to arbitrary controllers if conditioning changes earlier information.

## 4. Structural design checks

These timing and symmetry checks identify what the comparison can test. They make no prediction of its optimum.

| Event | General cut | Smallest member |
|---|---:|---:|
| Earliest $x$ at both readers | $m$ | 3 |
| Earliest $x$ from archive and actuator at relay | $m+1$ | 4 |
| Earliest archive contribution to actuator via relay | $m+2$ | 5 |
| Earliest $y$ at actuator | $m+4$ | 7 |
| Earliest path back from the acquired archive via $S$ to $F$ | $3m$ | 9 |

An edge takes one tick. A previous-slot input first affects its own current at tick one. The old and fresh signals enter the same space-time parity sector at $F$. The relay contribution at $m+2$ is in the very slot subtracted in the loaded write at $m+4$. On a bipartite graph each update uses only the sector with the same site-colour-plus-tick parity as its output. At the first acquisition each target has a unique shortest path from $S$ to its recipient. The direct path from the archive and the echo from the actuator both enter the relay. They cannot be distinguished by varying $x$ alone.

The equal arm lengths put the first reads at the same cut. A distinct intermediate site permits testing the cost of a route. To finish the fresh read before a signal from the acquired archive can go back through the original split requires $3m>m+4$. The lag of $Y$ shortens the required delay line by one edge. These choices give the smallest member with **this** layout and separation, not global minimality. The proof must include paths through the relay on later ticks, including echoes. No assumption of isolation follows from the distance table alone.

**Which slot can help?** At $m,m+2,m+4$ the current is in the signal sector and the lag is independent of that sector under the product preparation. At $m+1,m+3$ the archive's signal sector occupies the lag, which is the preceding current. An independent other slot cannot distinguish same-sector histories with a common value at the relevant slot. Hence no local two-slot rescue is available at an acquisition cut. An exact full-alphabet reading there requires a permutation of the label at the relevant slot. Keep both slots in the law and use this reduction only for the specified product model. A cumulated view or a cross-sector correlated preparation would be a different comparison.

**Why the question survives simple tests.** The first-read constraints, later archive and delayed read use overlapping pasts. Conditioning on the history is not a new preparation. Distinct support restrictions can agree in price and conflict in placement or in the required constant. The joint question concerns one physical stock. The two-source sector includes the competing currents and lags. There is no parity argument assigning one duty to an independent second sector. A total support count at a single cut cannot tell whether a nuisance that was harmless for the first view will later enter a required view. The unique fastest path permits load sensitivity at fixed surroundings, which is weaker than decodability over all surroundings. The single-contact cancellation criterion presupposes a freely selectable return code and matching loads. The graph fixes the relay by its own recurrence. Check for stronger identities first. A simple exact settlement terminates the unit.

**Classical baseline.** Compare the number of distinguishable starts with the simultaneous constraints at each cut. Specify the independent constraints by an acyclic decoder order or directly bound the joint support. Count neither a chain of dependent equalities twice nor a signal that has moved as a duplicate. For a fixed price report the stock sets that meet each duty, or a rigorous inclusion, exclusion or gap. Demonstrating that their intersection decides joint success is only bookkeeping. The target is a restriction or witness from this recurrence. A stronger relaxation retains all time cuts and the same initial distribution but allows a predetermined, possibly time-dependent sequence of arbitrary permutations of the full two-slice state space, one per tick. No extra state, choice after seeing a start, outside record or random tape is allowed. This drops locality and may grant earlier physical access to a controller. Retain the same local duties, including prior ignorance. It is a diagnostic for generic capacity only. Compare the two native drives at identical named stock before optimizing separately. Both are classical. No quantum benchmark is passed by either comparison.

## 5. B only · Matched return removal and attribution

**The missing control.** Take two copies indexed 0 and 1, identical graph, drive, prices, fixed positions and constants, with independent free starts including independent signals. The intact control keeps both copies disjoint. In the route-removed control replace only the two $H_i$–$R_i$ edges by $H_i$–$R_{1-i}$ before preparation. The archive still receives the original source through its own arm. Neither actuator has its own short archive path. Every port keeps its degree, one incoming load per incident edge, local rule and timing. The actuator's own echo via its relay is still present. Charge both modules in **both** layouts. No operation switches the graph during a run. This comparison changes hardware, not the update within a run.

Require the same duties for **both** modules, each with its own labels. Test the same preparation first and allow reoptimization separately before any necessity claim. A working crossed system may use an alternate route. A failed crossed system may simply suffer an extra unknown operand. Equal degree is not equal statistical load. Compare the full relevant input laws, reachable paired prefixes, reverse effects on retention, all competing currents and lags before and after the return. Name any mismatch. Report only a difference between layouts if suppression, foreign noise and changed correlations cannot be separated.

**Two return times.** At $m+2$, the relay current from $m+1$ enters the actuator update that subtracts $F(m)$. At $m+4$, the relay from $m+3$ enters the loaded update that subtracts $F(m+2)$. The latter relay may carry $H(m+2)$, actuator feedback and its own lag. Trace both effects, including feedback through the other neighbours of $F$. Removing the short link can remove both. A later success or failure alone cannot identify which mattered.

For the early comparison hold the old actuator copy, every nonrelay actuator input at $m+1$, and the relay's own preceding lag fixed. Compare the achieved relay inputs and the value written at $m+2$. For a direct effect at the loaded return hold $F(m+2)$, the relay's preceding lag and the competing inputs at $m+3$ fixed, including the actual incoming payload. To isolate an earlier effect mediated by $F(m+2)$, require the same total later load including the relay. Require the same original labels, first service, time and layout for a within-installation intervention. Match the prefixes on every other route capable of affecting the outcome, apart from the posited effect and its tested descendants. Failing a match leaves the corresponding effect open.

**Attribution beyond a correlation.** Trace the first archive-dependent input through $H_i,R_i,F_i$ and distinguish it from the $F_i$ echo. Seek a reachable change on the fixed installation that changes the candidate contribution while fixing the actuator's previous copy, all competing inputs and delays, with the same earlier service. Trace the consequential change through the later write. Only allowed changes of independent initial coordinates count. Do not set an intermediate symbol by fiat. An intervention using a different calibration is a preparation comparison, not a within-support intervention. A crossed twin can vary a foreign value at fixed local signal. This alone proves no such intervention on the intact graph. In particular, at first arrival the opposite sector is independent and the target fills the alphabet. Exact decoding requires an injective single-symbol code there. The same applies at $m+2$ under exact retention. Changing either archive code alone with the old copy fixed is then impossible on working support. Do not require this impossible contrast for admission. Test independently variable route contributions elsewhere only if reachable. Withhold attribution to an archive value whenever the contrast does not exist. Neither a successful information test nor the ablation alone proves use in a later action.

## 6. Stopping boundary and later validation

Report lower and upper bounds with their hypotheses and the first unresolved link. Do not infer an error floor from a collision, reuse from a table, a net resource saving from an equal price, or a physical impossibility outside this class. A clean slot obtained by transferring uncertainty elsewhere is local restoration. Check the joint resource balance and what other service was lost.

For any subsequent physical claim restore the separately priced acquisition, first act, archive availability and challenges, actual downstream decoding, independent late choice, selected act, final reread, vacancy and silence windows, false responses, failures and clearing. Count all attempts and report unconditional and conditional performance, matched disturbance, delivery, interventions and residual routes. Without such validation this unit concerns exact records and preparation only. No physical sourcing pass, universal incompatibility or constraint on Feynman composition is at issue.
