# What the wave reveals and what the preparation records restore

**#1838, paper result.** On the supplied ternary ring of length $N=2h\ge6$, cut $h$ is exactly the first cut at which the wave history at zero determines the sum of the loaded currents. At that cut the observer can also recover the loaded antipodal current. The input bit $b$ is a different quantity. For a fixed subset of individual error returns leaving $k$ errors undisclosed, with no other informative returns, the sharp total variation distance between the two joint record laws then equals $\alpha^k$. With the stated return links, all errors or just their sum can arrive by that very cut. In the best allowed experiment with those links the distinction is perfect.

[Revision 1](PLAN.md) · [Plan review](PLAN-REVIEW.md) · [Owner freeze and purpose under §A.47](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7644138720) · [Start](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7644205884) · [Preregistration](https://github.com/amaybaum/incompleteness/commit/a6271985b0810778026a02dd6111bc83bfd2080f)

## 1. Scope and inputs

The question is loss of sensitivity to one boundary datum by a complete local history, as access to the preparation environment changes. [#1897](https://github.com/amaybaum/incompleteness/pull/1897) at `dc0412d0647549972689c86da3d3cd36281dfe9a` is mandatory counterevidence before or with landing. Its equal-cost preparations match records in a fixed input window yet have different scaling of a block variance. Neither size nor local agreement warrants a universality inference. Its fixed-window comparison leaves open the timed full-contact experiment here. The quotient, convolution, passive pushforward (#1885), resource accounting (#1888) and concentration distinctions (#1841) in the plan supply the tools. The new step is to locate an actual sufficient statistic in the wave history and compare its first availability with realizable returns in the stated communication model.

Work over $\mathbb F_3$ with indices modulo $2h$. Write $C$ for the loaded current, previous slice zero, $D z$ for the cyclic first difference and $u_h$ for the unit vector at the antipode. Compare two **conditional** experiments

$$
 C=D z+e+b u_h,\qquad b\in\{0,1\},\qquad S(C)=\sum_i C_i=b+\sum_i e_i .
$$

The $N$ seed trits $z_i$ are independent uniform. The $N$ error trits $e_i$ are independent with supplied common law $\alpha\delta_0+(1-\alpha)U_3$, independent of the seeds. No prior on $b$ is needed. The primary reader starts blind with independent ready stock at cut zero. Schedules are common to both inputs. The wave record $Y_T$ contains every current read at zero from cut 0 through $T\le N$.

The full wave alone and wave plus identified error returns are distinct experiments. Apart from independent stock, coins and functions of the admitted readings, these records include no further preparation traces. Local $e_0$ counts from cut 0 in the individual class. The wave-only case requires excluding even that access. Below we also price aggregate and direct communication and count cooperating records at the time they become readable.

## 2. First recovery by the actual wave

Use [ObsFound.leap_cheb](https://github.com/amaybaum/incompleteness/blob/1b48438ec417d37b1b5af3129c1d8fcf8fdb857f/verification/programmes/oi-qm/reconstruction/observer-foundations-1794-20261206/lean/ObsFoundRecord.lean#L2433-L2437) and [cheb_add_inv](https://github.com/amaybaum/incompleteness/blob/1b48438ec417d37b1b5af3129c1d8fcf8fdb857f/verification/programmes/oi-qm/reconstruction/observer-foundations-1794-20261206/lean/ObsFoundRecord.lean#L2569-L2571) for the neighbor sum minus the previous slice. At site zero the current functional at cut $t$ is

$$
 H_t(C)=\sum_{j=0}^t C_{t-2j\bmod 2h}.
$$

For every $t<h$, the antipodal coefficient vanishes. Evaluating on $u_h$ excludes $S$ from every such prefix span. At $t=h-1$ the $h$ sites of parity $h-1$ occur once each. At $t=h-2$ the other parity occurs once except for $h$. At $t=h$ the two new endpoints $-h,h$ coincide, giving multiplicity **two** there. Hence

$$
 C_h=(H_h-H_{h-2})/2,\qquad
 S=H_{h-1}+(H_h+H_{h-2})/2 .
$$

Division by two is valid in this field. Even $h$ puts the doubled site on the even sublattice and odd $h$ puts it on the odd one. The two identities cover both. Later wrapping cannot remove these retained rows. Thus first span membership occurs exactly at $h$, including the smallest admitted ring. Contact happens to coincide with sum recovery here. The row calculation is necessary to conclude it.

## 3. Sharp joint laws without a posterior independence assumption

For a predetermined set $J$ delivered by $T$, let $k=N-|J|$. Include the timing, labels and all retained values $e_J$. The ideal full-record score is

$$
 \operatorname{TV}\big(\mathcal L_0(Y_T,e_J),\mathcal L_1(Y_T,e_J)\big)
 =\begin{cases}
 0 & T<h,\\
 \alpha^k & h\le T\le N .
 \end{cases}
$$

* **Before contact.** Couple the experiments using the same seeds and errors. The only loaded difference is at $h$, and every observed row misses it. All returned error data agree pathwise.
* **Upper bound even with the entire loaded current.** Conditional on all errors, the uniform seed makes $C$ uniform on the hyperplane with sum $b+\sum e_i$. This is the cyclic difference quotient. Generate $e_J$ first and draw the residual sum of the other errors with its unconditioned convolution law. Add $b$ and the disclosed sum to obtain $S$. Given $(S,e_J)$, the same uniform kernel samples $C$ under either input. It then determines every wave record. The joint law of $e_J$ is common, and within each such value the two laws of $S$ are distinct translates of the residual noise law, at TV $\alpha^k$ (using $\alpha^0=1$). Common postprocessing gives the bound.
* **Attainment.** From cut $h$ the retained statistic $S-\sum_{j\in J}e_j$ attains that distance. The conditional hyperplane sampling argument integrates out the missing errors before using the wave data. Conditioning on an acquired wave record can correlate those errors.

A single local seed $z_0$ can also be included without changing this argument. For fixed $Dz$, the three seed preimages differ by a constant, so $z_0$ is independent of $Dz$ and of the errors jointly. Multiple seed traces or a mixture log need a new joint map.

For a fixed disclosure schedule, any common prefix-based read, thinning or stopping rule, including its accessible coins, choices, times and continuation flags, is a common kernel of the full record. Its TV is at most the displayed value. Reading and keeping everything attains the supremum. Prefix projection also shows that appending data cannot lower the score of an already retained record. Even if the reader can request up to $m$ distinct individual errors adaptively, after contact the bound is $\alpha^{N-m}$. To see this, give a simulator the entire $C$ and the values at $m$ fixed distinct error indices, allowing equal values, sampled jointly with it. Conditional on $C$ and either fixed $b$, the errors are exchangeable since the likelihood depends only on their sum. Assign the next list value to each first request, reuse repeated values and simulate the wave and common coins. This covers choices based only on acquired data, with no informative routing signals. Attainment still needs an actual schedule delivering $m$ trits.

## 4. Causal schedules and their costs

**Preparation.** Use two blank wave slices ($2N$ trits), retained $z,e$ and the retained antipodal input. In separate layers add $z_i$, subtract the neighboring $z_{i-1}$, add $e_i$, then add $b$ at the marked site. Each is a reversible shear with its control preserved. The neighbor layer uses disjoint control and target registers, or at most two matchings of edges on an even ring. Thus depth is bounded independently of $N$ with local controlled additions. If extra scratch is needed for neighbor copies, a blank per edge and the inverse copies suffice to restore it. This construction supplies the marked site, timing, operations, input laws and blanks. The mixed error law can be supplied directly. An implementation with separate mixture selectors and random draws must also charge and retain those inputs. No equivalence with an observer seeing extra selector logs is assumed. The wave then runs autonomously. An ideal copy into a fresh blank at each cut uses $T+1$ reader trits and a supplied timing and read interface.

**Individual disclosure.** Use independent return links at the stipulated rate, one trit per directed edge per tick. At cut 0 the reader has $e_0$. Split the remaining ring into two inward paths of lengths $h$ and $h-1$, assigning the antipode to one of them. Every site on either path sends its own error toward zero during tick 0. Each next tick it relays the trit just received if present. A source at distance $d$ arrives at cut $d$. Both inbound links can be read simultaneously. Thus exactly $\min(N,2T+1)$ distinct errors can be available by $T$, saturating the distance bound. Stored copies use reversible additions into fresh blanks. A simple implementation allocates one receiving blank per occupied edge and tick, at most $h^2$ across the two paths through cut $h$, and up to $N$ reader slots if copied again. All sent originals and intermediates can be kept. Routing, identifiers implicit in the fixed paths and times, waiting, and control are supplied. A selected subset can use the same paths with fixed empty slots. No sums are sent in this class.

**Reversible aggregation.** Send only from the far end of each path at tick 0. On receipt at an interior site add its own error into a new copy of the incoming partial sum and send during the same tick. Each edge carries one trit once. The path sums arrive at $h-1,h$. Add them and $e_0$ locally with the cut-$h$ read, retaining both arrivals and all inputs. This uses $O(N)$ blank work and receiving trits and fixed local routing and timing. Two partial sums, the local trit and a bounded number of arithmetic registers suffice at the receiver in addition to the retained wave. All steps are reversible on the enlarged registers. No uncomputation or replenishment is assumed. Both constructions use separate capacity from the wave, no traffic before cut 0 and the granted same-tick forwarding convention.

In either construction the receiver obtains $b=S-\sum_i e_i$ at $h$. Before $h$, even disclosing all errors without delay would give zero score with the available wave. These are feasible schedules attaining the earliest possible distinction for the stated channels. No minimum storage claim follows. The aggregate control shows why few terminal returns alone need not protect a hidden distinction.

**Bypass and pooling.** A separate direct copy of $b$ down a length-$h$ path can reach zero at $h$ under the same rate and start, using $h$ receiving blanks. It suffices on its own. A cooperating reader with access to $b$ or an exactly revealing preparation log distinguishes already at its first such read, possibly before cut 0. The pooled record then has TV one throughout, regardless of delivery delay. Even without a direct input read, pooling all loaded currents and errors gives the bit at cut 0. These comparisons separate a joint record already held somewhere from the delivered site-zero transcript. Any accessible earlier distinguishing record supplies a lower bound at later times.

**Failures.** The ideal schedules have zero failure mass. Add a common independent readiness flag with success probability $s$, retaining it on both branches. If the failed attempt appends no new information, a prefix of TV $v$ and a complete successful branch of TV $w$ give joint TV $(1-s)v+sw$ by the disjoint flag values. This includes a blind initial failure ($v=0$), and protects a previously revealing prefix ($v=w=1$). Keep any continuing observations in the corresponding conditional law. Correlated heralds, failed-attempt signals, hidden source logs becoming readable or input-dependent timings require their own joint analysis. The formula gives no permission to discard them.

## 5. Decision by access class

For fixed $0<\alpha<1$, ideal blind start and no other channels, the maximum over the authorized common policies is as follows. The bounded subset includes every local error read. The no-return row is a separate control.

| Accessible site-zero history | $h-1$ and earlier | $h$ | $N$ | Limit at either latter cut |
|---|---:|---:|---:|---|
| Wave only | 0 | $\alpha^N$ | $\alpha^N$ | 0 |
| Wave and a fixed $m$ individual errors by $h$ | 0 | $\alpha^{N-m}$ | $\alpha^{N-m}$ | 0 for bounded $m$ |
| Wave and maximum individual returns | 0 | 1 | 1 | 1 |
| Wave and the two complete path sums with $e_0$ | 0 | 1 | 1 | 1 |
| Direct input sent at cut 0 | 0 | 1 | 1 | 1 |

* **Exact equivalence.** All precontact delivered comparisons above agree. At or after contact, $\alpha=0$ gives exact agreement with at least one missing independent error in the individual experiment. Complete disclosure still gives TV one.
* **Asymptotic equivalence.** At or after contact with fixed interior $\alpha$, individual-disclosure TV tends to zero exactly when $k$ tends to infinity. For finite $k$ it is positive. If returns continue between $h$ and $N$, use the actual $k$ at each cut.
* **Persistent distinction.** Bounded $k$ gives a positive uniform lower bound. At $\alpha=1$ the wave sum alone suffices at contact. At either endpoint complete returns still recover $b$. A pooled observer with an earlier complete input record retains perfect distinction.
* **Incompatible with this class.** Effective preparation independence against the full granted returns. Neither finite propagation speed nor the link capacities force a post-contact interval of masking here. The two shifts become hard to tell apart only for specified limited access or sufficiently many residual errors. Deliberately withholding available returns is a control.
* **Additional input and unresolved physics.** The seed and error laws, blind commencement, ready stock, timing, routing, read interfaces and exclusions of other traces are supplied. Reversible loading redistributes supplied resources. The experiment gives no native reason for excluding the constructive returns, no general selection of preparation or quantum probabilities, and no universal obstruction to effective independence in other systems. Physical measurement sourcing remains **NOT PASSED**. Stage 1 and Q2R remain stopped.

**Smallest future Lean target.** For $h\ge3$, $0\le T\le2h$, the ring wave with previous slice zero over `ZMod 3` satisfies $S\in\operatorname{span}\{H_t:0\le t\le T\}\ \Longleftrightarrow\ h\le T$ on the initial current space. Use the two archived Chebyshev declarations, evaluation on the antipodal unit vector and the displayed three-row witness. This isolates the timing step. The probability and communication conclusions remain paper claims. No computation, formalization, premise change or successor is part of this result.
