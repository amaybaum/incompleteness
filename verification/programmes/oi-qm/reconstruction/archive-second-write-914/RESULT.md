# Retention and release each require all twelve relevant preparation symbols

F1-A · #914 · 17 December 2026 · Conditional analytical result for one fourteen-site installation

**Joint feasibility remains open.** One calibration preserves the first record at the archive through tick 7. A different calibration delivers the second signal to the actuator on time. Under the independent preparation rule each service needs every one of the twelve relevant stock positions fixed. The common price counts positions prepared in advance. It measures neither physical consumption nor a trade-off. Can the same **values** serve both duties?

**Release alone permits complete clearing.** The U witness has $F_5=D=0$ for every first label. For any U solution the actuator at tick 7 carries only the second label in its relevant slot. Its other slot belongs to the independent sector, so this local pair conveys nothing about the first label. Only a **joint** solution would force a transient distinction at tick 5 between one exceptional first label and the other four. Such a solution has yet to be exhibited or ruled out.

## 1. Evidence and decisions

Read [SCOPE](SCOPE.md) for the graph, recurrence, preparation and exact local tasks, [RELEASE](RELEASE.md) for the first arrivals, U witness and release equivalence, [FEEDBACK](FEEDBACK.md) for the return paths and [PROOF](PROOF.md) for the H witness and reduced joint test. Sections 2 and 3 below tighten the preparation costs and the joint reduction. All statements use full support, including zero, and the entire local pair. The two signals are already in the initial state.

| Duty | Existence | Minimum fixed initial symbols |
|---|---|---:|
| P · both first records at 3 | Yes | 10 |
| H · P and archive retention through 7 | Yes | 12 |
| U · P and actuator receipt of the other label at 7 | Yes | 12 |
| J · H and U together | Undecided | 12 if feasible |

For H let $r=(x+1)^3+1$ and $t=(x-1)^3$. The first inscriptions are $-t,t$. The archive then carries $4+3r^3$ at 5 and $r$ at 7. On this calibration reciprocal feedback makes the archive at 7 equal to the actuator at 5. That intermediate value varies too much for U.

For U the all-zero relevant stock gives $H_3=F_3=x^3$, $H_5=-x^3$, $F_5=0$, $H_7=0$, $F_7=-y$. Both the unwanted old contribution at the actuator and the archive's dependence on the first label cancel at the final cut. Through tick 6 the archive still has a record. A failure of exact decoding in a different setting need not be total information loss.

**The surviving alternative.** If J works, $F_5$ must equal the early delay value $D$ on precisely four first labels. The archive must take $D$ at 7 on the remaining label. Each of the two port alignments in FEEDBACK rules out J. In particular, the sufficient condition of an everywhere constant $F_5=D$ with constant arm sum cannot give J, for any tuning. The unrestricted release test allows an exception and the native archive demands one.

## 2. Preparation costs forced by the same argument

A fixed coordinate costs one symbol. All other positions are independent uniform, including any unfixed apparatus symbol. There is no free correlated stock. Fixing extra coordinates restricts support and preserves a successful decoder. Prior ignorance survives by distance. The opposite sector in RELEASE cannot help. These observations justify reasoning about one free nuisance at a time and using the fully calibrated test for existence.

### Arrival constraints

A free symbol reaching a required current for the first time by a unique shortest path makes that current uniform conditional on the other initial data. With the lag still untouched, that view cannot decode the target. This uses bijections on the path. A current travels for its distance, an initial previous symbol takes one additional tick to enter. On the eight-cycle all shortest routes of length below four are unique. The tail enters through the actuator.

| Required current | Current stock first arriving | Previous stock first arriving |
|---|---|---|
| $H_3$ | $a_{f2},a_{d1}$ | $b_{h1},b_F$ |
| $F_3$ | $a_{h2},a_{d3}$ | $b_H,b_{f1},b_{d2}$ |
| $H_5$ | $a_{d3}$ | $b_{d2}$ |
| $H_7$ | $a_{d5}$ | $b_{d4}$ |

This recovers the nine forced positions at acquisition, the repeated arrivals at 5 and the two extra positions for H. Together with the fully fixed witnesses and the two positions outside the first cones, these give the initial brackets $9\le K_P\le10$, $9\le K_U\le12$ and $11\le K_H,K_J\le12$ for the respective feasible duties. The remaining relay at tick zero is inside the earlier cone. The shortest-path test by itself says nothing about its effect at the deadline.

### The relay is necessary already at P

Use the notation of PROOF and $Q_a=gT_ag$ for the conjugate translations of RELEASE, where $T_a$ adds $a$. Write the first archive current as a map of $r$,

$$
 h=T_{-w} Q_{C-p} T_w(r).
$$

Vary only $a_R$. Then $r$ still ranges over the field with $x$, and $w=g(p+a_R)-b_H$ ranges bijectively with $a_R$. If the archive decoder worked on that entire support, the displayed maps would be identical for every $w$, by the singleton criterion in RELEASE.

For two distinct $w$ this would conjugate one $Q$ into the other by a nonidentity translation. If one $Q$ is nontrivial, it generates the group of all $Q$'s. Such normalization is impossible by the group argument in RELEASE §3. Hence $C=p$ throughout. But $C=g(w+z)-a_R$ then gives $w+z=g(p+a_R)$ and forces $z=b_H$ throughout. This contradicts $z=g(q+a_R+a_{d1})-b_F$ varying bijectively. Thus the relay must be fixed.

The ten forced coordinates suffice for P. The two more distant symbols have not arrived and each first signal path is bijective. This proves the first price and, with the two later arrivals and the H witness, the second. It also fixes the price of any feasible J.

### Why U also needs the two distant symbols

Ask whether the release identities could hold with a free delay. Keep all other stock fixed apart from one of $a_{d5},b_{d4}$. Either symbol ranges $D=(d2)_3$ over the full field by its sole first path. The arm quantities through $j,\delta$ and $\epsilon$ in PROOF stay fixed as functions of $x$. The code $\eta$ for $y$ may change. We use only the necessary release test separately at each fixed $D$.

If $\epsilon$ ever differs from zero, RELEASE permits exactly one such $x_*$. For any regular signal the identity in FEEDBACK would then require

$$
 g(\delta+D)+g(j+D)-g(f_*+D)=0
$$

for every $D$. The left side is a monic cubic, impossible on five inputs.

Otherwise $B=D$ throughout, $M+T=d$, and constancy of $A$ in $x$ requires

$$
 g(\delta+D)+g(j+D)
$$

to be independent of $x$ for every $D$. These cubics must be identical as polynomials. Their quadratic and linear coefficients fix $\delta+j$ and $\delta^2+j^2$. Since two and three are invertible, the unordered pair with multiplicities $\{\delta,j\}$ is fixed.

This contradicts the arm identities. By FEEDBACK either $\delta=f$ everywhere, impossible since $f$ takes five values, or $\delta\ne f$ everywhere. A repeated pair value then contradicts the range of $f$. With two distinct values, each is reached by $f$ at a different input, forcing $j=f$ at both. Yet

$$
 j=f\iff L+T=g(h+f)\iff L=C\iff\alpha=w\iff V=p\iff s=u .
$$

The middle steps use $P_2+C=g(h+w)$ and $P_2+p=g(r+w)$. The last equality occurs at exactly one signal since $s$ is bijective. Thus even allowing the decoder for $y$ to change between delay settings would not suffice. U requires both distant positions, and its witness gives equality.

## 3. A further restriction from the first arm's permutation

The test in PROOF uses at most four free field parameters in each alternative. The additional nonzero-offset restriction at the end of PROOF §3 is a local check. The reconstruction below does not need it. The ordering of the signals and the sign of a permutation allow one more elimination. Work in the normalized coordinates $q=z=0$, $v=1$ of PROOF §5. All symbols in this section refer to these coordinates. Write $\ell=C+d$. Now $p,u,\ell$ determine the maps

$$
 s=g(x)-1,\quad r=g(x+p)-u,\quad f=Q_{\ell}(s),\quad
 \beta=g\big(g(r+s)-x+g(s)\big)-s .
$$

**The first archive code can be reconstructed if J holds.** Form the function

$$
 \widehat h(r)=g\big(g(f)-g(\beta+f)\big)-f .
$$

Since $r$ is a permutation, the formula is single-valued. It is exactly the archive value that would set $\epsilon=0$. Consequently it must differ from $h$ at precisely one argument. But $r\mapsto h$ is an even permutation by §2, either the identity or a conjugated five-cycle. A function differing from a permutation in precisely one place has four distinct images, one repeated twice. To repair it, one of those two positions must receive the missing image. The two repairs differ by a transposition. Exactly one is even. Thus a possible joint calibration uniquely determines $h$ and the exceptional input from $p,u,\ell$ alone. A repair of the wrong cycle type is inadmissible. The sign used here is that of the permutation on the five field elements, independent of how they are ordered.

**Nonidentity repair.** The conjugate translation formula in §2 then fixes $w$ uniquely, since two different choices would again normalize the group by a nonidentity translation. It also fixes $C-p$, hence $d$. PROOF §4 now fixes $D$ whenever the earlier permutation checks succeed. There are no further free field parameters.

**Identity repair.** Here $C=p$ and $h=r$. Although $w$ has dropped out of $h$, the quantities $j,\gamma$ are still fixed. In fact

$$
 g(j+h)=g(r+s)-g(r+u)+g(h+f),\qquad \gamma=\beta .
$$

For the first identity use $g(\alpha+r)=V+P_2$ and $g(h+w)=P_2+C$. For the second use $L=V$ because $h=r$, and then $Z+L=g(\alpha+\beta)$. Use a star to denote the exceptional input. Write $m=j_*-f_*$, $\lambda=g(f_*+D)$. Since $H_7(x_*)=D$, the last formula of PROOF §1 requires

$$
 Q_m(\lambda)-Q_m(\lambda+\epsilon_*)=g(\gamma_*+j_*)-g(h_*+j_*).
$$

Indeed $D=g(\lambda)-f_*$ and $B_*=g(\lambda+\epsilon_*)-f_*$. If $m\ne0$, this is a quadratic with nonzero leading coefficient $-9m^2\epsilon_*$ because $Q_m(a)=a+3ma^2+3m^2a^3+m^3$ on this field. Thus $D$ has at most two candidates.

If $m=0$, the same equation gives $-\epsilon_*=g(\beta_*+f_*)-g(h_*+f_*)$. Substitution for $\epsilon_*$ yields $2g(\beta_*+f_*)=g(f_*)$, so $\beta_*=f_*$. By §2 this input has $s=u$. Therefore $p,u$ already fix $\ell=g(\beta_*)-g(u)$, and one may leave $D$ as the third parameter.

In either identity alternative, a given $D$ forces $w$. The return equation in PROOF §4 first determines $\delta$ at the exceptional input since $B_*,j_*,f_*$ are known. Then the identities

$$
 g(\delta+\beta)=g(\alpha+\beta)-g(\beta+s)+g(\beta+f),
 \qquad g(\alpha+r)=V+g(r+w)-p
$$

determine $\alpha$ and then $w$ there. These identities follow from $Z+M$ and $V+P_2$ respectively.

**Remaining obligation.** This gives at most three free field parameters in either branch, with a possible quadratic choice. The reconstructed quantities must still obey the native formulas and both port inequalities, the actual exceptional return, the regular return relations and the two archive permutation tests of PROOF. The reconstruction and these checks together are equivalent to the joint question. An admissible solution would lift by PROOF §1. The reconstruction alone proves neither existence nor exclusion. We leave precisely this residual compatibility test open under the analytical limit. No sweep of calibrations or label tables is part of the argument.

## 4. What distinguishes the controls

The [prior design review](https://github.com/amaybaum/incompleteness/blob/6ccc29b2e4246a2e287dfcd3ee8fdd7a616e05ec/research/h5-review-handoff/claude/reviews/REVIEW-F1-r2-measurement-resources-design.md#L1) and [timing addendum](https://github.com/amaybaum/incompleteness/blob/6ccc29b2e4246a2e287dfcd3ee8fdd7a616e05ec/research/h5-review-handoff/claude/reviews/ADDENDUM-1-F1-r2-review.md#L1) supplied the reductions to check. The admissible comparison uses the same cube law, graph, timing and preparation domain for both duties. The unique degree-three actuator and its attached tail preclude freely swapping the readers. A reflection fixing the actuator would move the assigned source. Ordinary coding alone permits duplicated records and a replacement in a separate register if arbitrary transfers are supplied. Those transfers are absent here.

For doubling, the old-label coefficients along either arm at distances 0, 1, 2 two ticks after first arrival are $7,20,52$ over the integers. The first is $2(2+2)-1$, and each next value is twice the preceding delayed value plus twice the next site's first coefficient, less the local first coefficient. The two fronts give relay coefficient $32$ at 4, so the archive at 5 has $2(52+32)-8=160=0$ modulo five. This precludes H for that arithmetic control. It offers no general comparison between linear and nonlinear dynamics. Crossing the archive links between independent copies instead forces a foreign signal along a unique five-edge path to the required archive at 5. This masks a mandatory read regardless of preparation. Neither control identifies causal use of the archive.

## 5. Physical interpretation and limits

- **Supplied.** The reciprocal graph, two slots, synchronized cube law on this field, independent occupied signals, product preparation, calibrated coordinates, deadlines and local observation boundary. No physical source or renewal process for the stock is given.
- **Derived within this class.** The original signals remain in the global two-slice state. The recurrence recovers each past current from the two later slices. At the recipients, propagation from an ignorant joint prefix creates local physical distinctions. The witnesses prove exact readability at the specified cuts including delivery of the second label to the actuator for U. They use distinct native responses to the old signal. The full-support coding step is generic. The restrictions on port alignment, the forced delay, and the relay and delay costs use the installed dynamics.
- **Excluded within scope.** Joint service by uniform intermediate blanking at $D$, either aligned port for J, and reliable performance at the stated cuts below the proved preparation costs. Equal price establishes no general interchangeability or conflict.
- **Unresolved.** Unrestricted J, physical production and repeated renewal of the calibrated states, actual utilization for action, vacancy and challenge responses, and a later independent choice. A permutation at the actuator certifies availability at the deadline. No downstream decoder or action was installed. The second signal is already in flight.

**Mechanism and generality.** At a two-neighbour site the relation $V_{t+1}+V_{t-1}=g(W_t+W'_t)$ can also be read as $W_t+W'_t=g(V_{t+1}+V_{t-1})$ because the drive is its own inverse. This lets the equalities in FEEDBACK travel around the ring. Together with the release criterion and the need for the archive to take every value, these identities explain the conditional exception. Their use here depends on this wiring, clock and drive. The release criterion also uses the nonaffine drive on a prime alphabet. No corresponding general register law follows.

**Histories.** The inputs have a positive classical distribution and the dynamics transports that distribution. A distinction disappearing from a local slot does not erase it globally. No interference observable or physical link to Feynman composition is established. The [separate common-representation test in #1981](https://github.com/amaybaum/incompleteness/blob/b63ffca1dd3253ff751c50cacbb6e2b2e7e1ab7b/verification/programmes/oi-qm/reconstruction/successive-returns-914/RESULT.md#L1-L7) retains a classical explanation. The physical selection of amplitudes, composition and Born weights remains open.

**Evidence and limits · #914.** This is an independently reviewed analytical result in a specified finite, reversible classical model. The [signed non-author review](RESULT-REVIEW.md) covers the original five files at `78af3700c8609e214b97fd747f2edd8008628c31`. Its original confidentiality label and input identifiers describe the review at signing. The current presentation clarifies scope and repairs equation delimiters. The proofs and calibrations are unchanged. The review inputs and historical design links identify provenance. The argument uses the graph, definitions and derivations in this directory.

There is no formal certification or exhaustive decision of J. Under #914, a joint witness checked on the full support or a complete exclusion with independently reconciled coverage would decide that question. Any broader claim about physical acquisition and use needs a sourced preparation and a demonstrated subsequent operation. No such work is authorized by this record. Finite total state, reversibility and microscopic linearity remain optional model assumptions. No quantum incompatibility, operational qubit, reconstruction or structural properness follows. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved.
