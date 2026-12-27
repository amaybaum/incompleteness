# [#914](https://github.com/amaybaum/incompleteness/issues/914) · A launch bit preserves four mixture ties, but a joint read breaks three

**Goal link (§A.47).** Can an ordinary preparation leave enough information for a second read to exceed [#1928’s common-record bound][bound] while preserving the preparation equivalences behind it?

**Conditional paper result.** The bit helps choose the release time and scores **2 against a ceiling of 1**. Each requested return alone preserves all four ties. A readable release time breaks all four. Even with timing hidden, a joint return of the launch bit and just one passive bit breaks three. The first physical gap is already the launch population. Genuine operational preservation remains open.

**Admission.** [Common start][start] 15:03:26 UTC on 13 December 2026. Admitted 15:03:46 UTC under the [frozen plan][plan] and [independent review][review], plan SHA-256 `ff5c3d2d1f10086335dc499a99ec1fbbec6a699e1579e6899c88973d1401ef96`. The [five-state result][five] assumes a common apparatus law given the delivered state. Here the controller can retain a launch history across delivery. The [earlier source assessment][source] leaves production open, and #1928 tests a proposed class report. Here the reader never receives the class label.

## What Rule 2 supplies

At [#1059](https://github.com/amaybaum/incompleteness/issues/1059) key (2,3), [Rule 2][rule] outputs one at site $i$ exactly on the triple $001$ at $i-1,i,i+1$. Two such triples cannot start one or two sites apart, so on the four-cycle the image contains at most one occupied site per state. The empty state $z$ is fixed and a single occupied site $s_j$ moves to $s_{j-1}$. These five states thus form the eventual image. Indices are modulo four.

Every invariant law gives $z$ mass $q$ and each $s_j$ mass $p=(1-q)/4$. The launch label $c=x_3(0)+x_0(0)\pmod 2$ groups $z,s_1,s_2$ at mass $q+2p$ and $s_0,s_3$ at mass $2p$. Branch 1 is uniform whenever present. Branch 0 has relative weights $q,p,p$, so both counting laws and the required branch weights $3/5,2/5$ hold exactly at $q=p=1/5$. At $q=1$ branch 1 is absent. A single moving trajectory supplies the four phases with equal time frequencies but misses $z$, and the fixed trajectory never moves.

**Physical stop.** Stationarity leaves $q$ free. The [finite selection assessment][selection] obtains counting under P2, a hypothesis depending on posit (iv). No controlled population, selectable conditional preparations or mixer follows from this partition. Physical attribution stops here. The remaining tests use counting as a conditional control.

**Trigger.** Fix $(a,b)$ independently of launch. For $a\ne b$, $z$ and $s_0$ both give $x_0(3)=0$ yet require different releases. With $L=x_0(0)$ held, $x_0(3)=x_3(0)$ makes $L\oplus x_0(3)$ the switch input. Select tick $4+a$ on zero and $4+b$ on one. Equal delays need no discrimination. This supplies the decision at tick 3 given nondisturbing samples. The clock, schedule, switch including storage of its decision, delivery and continued hold of $L$ still cost resources.

## Four ties on eight columns

Take the same preparation through release at $r$ for either independent request at $r+1$. In the restricted model only the requested result returns, either the passive word $W$ at $r+4$ through $r+7$ or raw $L$ by $r+7$. The reader uses offsets from release with no launch reference or selector trace.

A word bit is one for a zero at site 0. Let $u$ denote point mass at 1111 and $v_k$ point mass at the word with sole zero at position $k$, starting from position zero. Write $A_t,B_t$ for the counting laws on branches 0 and 1 after delay $t=0,1,2,3$ in word coordinates. Period four removes the two extra four-tick waits. The motion gives the [archived columns][input] of $H$ in order $A_0,\ldots,A_3,B_0,\ldots,B_3$,

$$
3A_t=u+v_{1-t}+v_{2-t},\qquad 2B_t=v_{-t}+v_{3-t}.
$$

For schedule $(0,3)$, launch $s_1$ on $A_0$ and launch $s_0$ on $B_3$ both deliver $s_1$ with word law $v_1$. Their held bits are zero and one respectively. This overlap is at aligned delivery, with different elapsed times.

For $P_{a,b}=(3A_a+2B_b)/5$, substitution gives

$$
5P_{t,t}=u+v_0+v_1+v_2+v_3,\qquad
5P_{0,3}=5P_{1,2}=u+v_0+2v_1+v_2.
$$

Let $e_C$ be a column coordinate vector and $m_{ab}=3e_{A_a}+2e_{B_b}$. Thus $m_{tt}-m_{00}$ for $t=1,2,3$ and $m_{03}-m_{12}$ lie in $\ker H$. The first three are independent by their $A_t$ coordinates. On weights $h$, the functional $h_{A_0}/3-h_{B_0}/2$ vanishes on those three and equals one on the last.

**Existing Lean evidence and paper transfer.** For the rational archive, the [two matrix identities][kernel] give mutual linear recovery of $H$ and the mass plus four singleton marginals $M$. Those identities persist over the reals and [rank four][rank] persists by the same vanishing and nonvanishing minors. Thus $\ker H=\ker M$ has dimension four and the contrasts span it. [Fixed passive schedules][schedule] require a finite carrier, $F^4=\mathrm{id}$, rational inputs and the specified four-read law. These hold on the ideal five states above. Reconstructing a law from marginals across attempts supplies no single-attempt word reader.

For any fixed policy let $T$ contain the complete record laws of all eight columns. Require **the same law per column** in every use, including separate preparations, and faithful mixing so each scheduled law is $Tm_{ab}/5$. Then all four ties for $T$ are equivalent to $\ker H\subseteq\ker T$. By subtraction this preserves every equality of real mixtures under $H$. Six mixture procedures alone grant neither separate columns nor arbitrary physical mixing. [Linear factorization][linear] through the attained range gives no positivity guarantee. [T1a][descent] requires normalized nonnegative hidden preparations, responses in $[0,1]$ and descent of effect as well as preparation relations.

## Second read and controls

On $A_t$ the raw bit is always zero. On $B_t$ only $s_3$ of the two launch states has $L=0$. Thus the binary record $R$ returns zero with probability $4/5$ on **all six** schedules, passing all four ties. It does not identify the class.

For a finite common record with marginals $H,R$ preserving the ties under the same mixing conditions, the span argument and [#1928’s paper proof][bound] imply $R=KH$ for a stochastic channel $K$. Since $3A_t-2B_{t+2}=u$, the zero row must give $K_{0,1111}\le 1$. Instead at every delay

$$
3\Pr(L=0\mid A_t)-2\Pr(L=0\mid B_{t+2})=3-2(1/2)=2.
$$

**Processing control passes.** Returning $W_0$ projects the word deterministically, with $\Pr(W_0=0)=1/5$ on each schedule. Its corresponding contrast is zero since 1111 has first bit one. The incompatibility above concerns an equivalence-preserving coupling. It requires no claim that either choice has a physical reader.

## How the old equivalence can fail

1. **Readable elapsed time.** $P_{t,t}$ releases at $4+t$, splitting each comparison with $P_{0,0}$. The other pair has disjoint release supports $\{4,7\}$ and $\{5,6\}$ with respective early and late masses $3/5,2/5$ in each. A launch reference and a visible request time would also suffice.
2. **Timing hidden, one joint return.** The event $L=1,W_0=0$ requires launch $s_0$ and delay $b=0$. Its probability is $1/5$ on $P_{0,0}$ and zero on the other five schedules. This splits all three diagonal comparisons. The cross pair stays tied for this binary pair since both marginals and the intersection agree. Separate requests on fresh attempts give no such joint access.

Either accessible split retires the old equivalence for the enlarged menu. A [#1143](https://github.com/amaybaum/incompleteness/issues/1143) classical competitor retaining the same bit and switch history, charged the same capture, timing, storage, routing and return costs, can implement the conditional responses by reading the requested register or passive trajectory. The joint history carries preparation information. Restricting its visibility establishes no quantum prediction.

**Unresolved physical checks.** The same dynamics would have to source launch and selection, [acquire and hold][record] a nonconstant target record absent initially from holder and control, and convey the independent late command and return. Compare live and bypass after common capture with direct donor paths fixed, and disturbance against matched free evolution. No such comparison is evidenced by the timing algebra.

Through tick 14 compare [complete laws][branches] before scoring under every affordable policy with common updates at shared prefixes. Charge clocks, selector residues, shared seeds, cooperating readers, compressed and repeated reads, fresh preparations, feedback and recovery at matched costs. Include every attempt, actual timing, partial returns, errors, validity evidence, unreadiness, refusals and terminal or continuing failures. Neither perfect readiness nor a separate flag is required. A changed passive marginal or unfaithful mixing blocks direct use of the bound. With no closed physical budget or source, these branches remain unassessed.

**Disposition.** The OI-superset target stands. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Stage 1, Node 3, Q2R and all other stops stand. No new premise, computation, trial, formalization, parity work or follow-on. The 55-minute cap includes 17 minutes reserved for independent non-author review and correction.

Signed 13 December 2026 UTC · Codex P paper author

[start]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7674628336
[plan]: https://github.com/amaybaum/incompleteness/blob/474794ff0dfac6133fbe2000dc9fabd0d65874c5/verification/programmes/oi-qm/reconstruction/launch-bit-914-20261213/PLAN.md#L1-L29
[review]: https://github.com/amaybaum/incompleteness/blob/474794ff0dfac6133fbe2000dc9fabd0d65874c5/verification/programmes/oi-qm/reconstruction/launch-bit-914-20261213/PLAN-REVIEW.md#L1-L15
[bound]: https://github.com/amaybaum/incompleteness/blob/77dc47423ba5730c24965377f59cdcc04a9dfcab/verification/programmes/oi-qm/reconstruction/preparation-equivalence-914-20261213/RESULT.md#L41-L68
[source]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/reconstruction/prep-extension-914-20261208/RESULT.md#L54-L65
[five]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7599769864
[rule]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/born/born-nat-1059-20261207/comp/rules.py#L93-L110
[input]: https://github.com/amaybaum/incompleteness/blob/77dc47423ba5730c24965377f59cdcc04a9dfcab/verification/programmes/oi-qm/reconstruction/preparation-equivalence-914-20261213/RESULT.md#L11-L18
[selection]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/reconstruction/born-sel-measure-1059-20261130/REPORT.md#L37-L54
[record]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/lean/MeasRec.lean#L21-L37
[branches]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/reconstruction/hobs-operational-sufficiency-914-20261202/1-PREDICTIVE.md#L9-L26
[kernel]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/born/born-geom-full-history-lean-1059-20261210/BORNFullHistoryArchive.lean#L99-L121
[rank]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/born/born-geom-full-history-lean-1059-20261210/BORNFullHistoryArchive.lean#L151-L154
[linear]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/born/born-geom-full-history-lean-1059-20261210/BORNFullHistory.lean#L18-L24
[schedule]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/born/born-geom-full-history-lean-1059-20261210/BORNFullHistoryArchive.lean#L213-L222
[descent]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/reconstruction/oi-access2-914-20261207/lean/OIAccess2.lean#L53-L91
