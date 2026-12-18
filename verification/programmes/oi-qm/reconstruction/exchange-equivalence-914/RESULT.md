# Two matched meters can disagree about parity

**Q1–Q3 · #914 · [Question](SCOPE.md) · [Physical law and predictions](LAW.md) · [Verification](VERIFY.md)**

**Goal link (§A.47).** For #914 F1, #1723, #1958 Q1–Q3 and #1973 M1–M2, what must the apparatus do to preserve indistinguishability and let both readers act on one signal?

In the [specified installation](LAW.md), two readings suffice to expose any continuous profile that partly exchanges the directions. A line equipped only for straight passage and whole interchange protects parity for every paid finite number of observations. It can give B more than $3/4$ correct writes and C more than $1/2$, but the two loads then acquire their information on disjoint attempts. The distinction between a continuous contact and an ideal switch responding to the incoming pair matters for this last result.

These are conditional mathematical results. The apparatus, its input distributions and its exclusions of other access are physical hypotheses.

## 1. Matched calibration and a withheld comparison

**First, the two individual signs.** With identity exit the full sign laws at a fixed incident $s$ are determined by means $u\beta\,n\cdot s$ for B and $v_C\alpha\,m\cdot s$ for C. For a constant angle the [projection integrals](LAW.md) give

$$
\alpha=(1+\cos\theta)/2,\qquad \beta=(1-\cos\theta)/2.
$$

The $2\pi/3$ device therefore has $(\beta,\alpha)=(3/4,1/4)$. Straight passage gives $(0,1)$ and interchange gives $(1,0)$. Assign one of the four equally probable selector words to passage and the other three to interchange. The pooled channels match at **each** $s$ for every matched probe, including zero strength. The constant device keeps the same pair of coefficients at each dummy word. Routing has the two different conditional pairs just given. For instance, a full B probe along a known $s$ already separates the devices at fixed word. This tag comparison concerns two mechanisms. It does not distinguish the two parity preparations within a mechanism.

**Second, the two signs together.** Put $N=(e_0+e_1)/\sqrt2$ and $L=(e_0-e_1)/\sqrt2$. The even mixture uses $\pm N$, the odd mixture $\pm L$, with equal probabilities in each. The first moments vanish. The difference in second moments is

$$
A=NN^{\mathsf T}-LL^{\mathsf T}.
$$

Write $Q_j=\langle k^2\sin^2\theta_j\rangle$ for the profile coefficient in [LAW §3](LAW.md). Under a constant angle $Q=\sin^2\theta/3$ and $\tau=4\sin\theta/15$, by integrating $(1-h)^2$ and $(1-h)\sqrt h$ on $[0,1]$. Hence $Q=1/4$ and $\tau=2\sqrt3/15$ for the partial rotation. Both routing components have $Q=\tau=0$.

At full strength and common axis $N$, identity exit, each sign is fair in either parity. In the even arm its product with the other sign has expectation $Q$ by the longitudinal projection. In the odd arm it has expectation $-Q/2$ by the transverse projection. The skew term drops out. With correlation $c_*$ the four masses are $(1+rt c_*)/4$. The two equal signs contribute $(1+c_*)/2$. The late gate compares the two retained raw bits, independently of correctness, before discarding any label.

| Exchange | Even probability of equal signs | Odd probability | Difference |
|---|---:|---:|---:|
| Constant $2\pi/3$ | $5/8$ | $7/16$ | $3/16$ |
| Independent routing, each word and pooled | $1/2$ | $1/2$ | $0$ |

Both programs ignore the fresh bit requests for this probe. The blind line suffices. A fair-prior parity decision at comparison, calling equal signs even, succeeds with $19/32$ in the first row and $1/2$ in the second. An error tolerance from $13/32$ inclusive to $1/2$ exclusive separates these programs by the comparison deadline.

**How strong is the comparison?** At a fixed public seed let $\Delta_H$ be the supremum over the adaptive line's policies through $H$ paid slots of the total variation of complete transcript laws. Use the supremum of the absolute difference over measurable events, half the sum of absolute differences for discrete records. Take $Q_*=\sup_j Q_j$ over individually available profiles, including zero for bypass. Under the stated controls,

$$
\Delta_1=0,\qquad \Delta_2=3Q_*/4.
$$

At one slot every available sign depends only on the first moment. At two slots, terminating first, bypassing a read, stopping or merely following a rotation gives no distinction. After an exchange fix the entire first record including sign $r$. The second sign may use a different axis and strength on each such history. Its mean on the input to that slot is a projection with gain $v_C\lambda_r$, where $\lambda_r=1$ for a terminal probe or the selected second exchange's $\beta$. The second continuing output has no read left. Absorb the first exit into a unit axis $b_r$. By the joint law the difference for the pair $r,t$, before the common policy and record weights, is

$$
\frac{rt}{4}\,u v_C\lambda_r\,\frac{3Q_j}{2}\,n^{\mathsf T}A b_r.
$$

The operator norm of $A$ is one. Each of the four absolute differences is at most $3Q_j/8$. The additional branch weights sum to one over choices at each prefix, including any decision randomization. Taking half the sum gives the upper bound. One may first fix a full random strategy independent of the input, then integrate it, retaining any exposed seeds. The bound still holds for measurable events with continuous setting labels. The common diagonal attains the bound for each $j$, so taking the supremum gives the formula even without a maximizing profile. A line with both reserved couplings has $\Delta_2=3/16$ if the only further choices are their lotteries and the stated baseline controls. With more settings this value is a lower bound. It also lower-bounds $\Delta_H$ for $H\ge2$ when the same two slots and stop remain available. No optimum for longer leaking lines is asserted.

## 2. What guarantees equality for arbitrarily many stations?

Test every installed profile for

$$
\sin\theta_j(w)=0\quad\text{for almost every }w\text{ under uniform measure on }[-1,1]. \tag{1}
$$

The installed menu is the one actually reachable. A user who can select another angle or duration can demand a new test. The criterion does not concern only the program used for scores.

**Sufficiency.** Under (1), $Q_j=\tau_j=0$. For a sublaw of mass $m_0$ and first moment $p$, [LAW §4](LAW.md) reduces the exchange branch to

$$
(m_0,p)\ \longmapsto
\tfrac12(m_0+r u\beta_j\,n\cdot p,\ \alpha_j O p). \tag{2}
$$

Bypass or a rotation gives $(m_0,Op)$. A terminal sign has weight $(m_0+r u n\cdot p)/2$ and no further pulse. Halt keeps the mass. Each map is linear in these unnormalized coordinates. A chosen label multiplies its own map by its actual selection probability. A visible selector gets separate branches. Decision probabilities, flags, loads, timing and comparison are further common weights or functions of the record. Include zero-mass branches. Conditional states are formed only for positive mass and only after branch frequencies are compared.

At the same recorded prefix and with the same paid remainder, equal coordinates give equal weights and coordinates on every child by these maps. At a leaf equality of mass gives equality of its transcript probability. Induction covers every finite tree, including early stopping, randomized adaptive choices and the complete list of labels before any grouping. Unobserved refinements may be summed when the policy uses only the delivered record. Any external random strategy can be integrated against its common law. At a cut with existing accessible records compare the sublaws **per record**, or their joint measures on observable sets. Matching averages across different histories or budgets would not suffice. The matching of kernels and idle evolution in [LAW §1](LAW.md) transfers this result to blind policies. Thus every equality of mass and first moment is protected, in particular the two parity mixtures. See **Exchange.forward** and **Exchange.grouped** in [Closure.lean](Closure.lean) for the finite argument under the branch interface.

**Necessity even for the physical parities.** The signal projections $a,b$ satisfy

$$
ab-w=(1-a)(1-b)=k^2\sin^2\theta_j(w).
$$

Indeed $a+b=2h$, $a-b=2k\cos\theta_j$ and $h^2-k^2=w$. A violation of (1) gives a positive integral since $k>0$ off the parallel endpoint. The diagonal difference is $3Q_j/4>0$ by §1. This is a charged event on the actual opposite pairs. Its first sign has probability $1/2$ in either arm, but the unnormalized outgoing first moments on that sign differ by $3rQ_j N/4$. A common terminal axis detects the change. Consequently equality through every finite horizon for just the two parities forces (1) for each installed setting. So does preservation of every formal equality of mass and first moments, since the tested mixtures are among those laws. The reverse implication from the null diagonal to (1) uses **Exchange.converseEvent** and the positive integral property. See **Exchange.detect** in [Exchange.lean](Exchange.lean) and **Exchange.converseOn** in [Closure.lean](Closure.lean) with the stated availability of the comparisons.

This also identifies the obstruction to a linear branch update. With terminal probes still available, equality of all suffix laws includes the branch mass and the three independent axis responses. On the full formal envelope any branch coordinate preserving all such initial equalities must factor linearly through $(m_0,p)$. A finite signed combination of point masses with zero coordinates splits into two positive sums of equal mass and moment. Rescale to probability laws, compare the branch coordinate and subtract. Thus every linear relation among the vectors $(1,s)$ is respected. Four affinely independent directions span the coordinates, and integration extends the resulting formula to arbitrary laws. On the four prepared directions only their affine span is needed. The opposite-pair relation already detects the failure above.

The nonnegative term prevents cancellation by changing handedness, varying the angle with $w$ or taking input-independent lotteries. A positive-weight leaking choice contributes its weight times a positive difference even to the pooled diagonal with the same fixed probes and exit. Exposing its word also allows conditional comparisons. A continuous sine nonzero anywhere on the open interval would be nonzero on a set of positive measure. Under (1) the cosine therefore takes only $+1,-1$ there. Continuity on this connected interval fixes one of those values throughout. This last step is needed to conclude **one fixed lane assignment per profile**. It is unnecessary for the integral and branch implications.

## 3. Correct declarations and writes

Use the separate blind score program with identity exit, both full strengths, axes $e_y,e_z$ and direct answers. At fixed input and requests, the sign means are $\beta g_y/\sqrt2,\alpha g_z/\sqrt2$. The skew term vanishes for these coplanar choices and

$$
\mathbb E[rt\mid x,y,z]=\tfrac{Q}{2}(3g_yg_z/2-\mathbf{1}_{y=z}).
$$

Thus both devices, for each request class, give

$$
W_B=\tfrac12+\frac{3}{8\sqrt2}>\tfrac34,\qquad
W_C=\tfrac12+\frac{1}{8\sqrt2}>\tfrac12 .
$$

Each answer drives its identical valid, timely, persistent payload. Correct-write rates equal the respective scores. In the routing device a passage word gives $(W_B,W_C)=(1/2,1/2+1/(2\sqrt2))$ and an interchange word reverses them. The partial device gives the pooled values at every dummy word. The joint hit probability is the mass of $r=g_y,t=g_z$, with the same formula for both writes correct. Set $J_0=(1+1/\sqrt2)/4$.

| Exchange | $y=z$ | $y\ne z$ | All attempts |
|---|---:|---:|---:|
| Constant $2\pi/3$ | $J_0+1/64$ | $J_0+3/64$ | $J_0+1/32$ |
| Independent routing, each word and pooled | $J_0$ | $J_0$ | $J_0$ |

The two request classes each contain eight of the 16 equiprobable input and request tuples. The formulas use their actual weights and all physical branches. No conditioning on B's success or retention was used. A load initialized at zero needs its enable and validity records to count a completed zero write.

**Both above $3/4$?** Fix $y,z$ and all input-independent program choices, including B's selected profile, rotations and strengths. Given the requested bit sign $g$, average over the other independent bit. Each station's raw sign mean is $g p_i$, with

$$
|p_B|\le\beta/\sqrt2,\qquad |p_C|\le\alpha/\sqrt2 .
$$

This uses the norm-one axes, the rigid rotation and the two projected gains. Bypass and a guess have $(\beta,\alpha)=(0,1)$. Even granting C the choice of B's setting and request for this upper bound would leave the second inequality intact. Thus any information encoded about $y$ in $OS$ is covered. With a fixed raw sign, the two correct-answer contributions have coefficients $1+p_i,1-p_i$ in four times the score, in one order or the other. Each row of the declaration table has nonnegative valid entries summing to at most one. Hence $2W_i\le1+|p_i|$ for the conditioned program. Missing or late declarations earn zero. The same reasoning covers arbitrary local randomization and table inversion.

Sum and average using $\alpha+\beta=1$ in every program. Then

$$
W_B+W_C\le 1+1/(2\sqrt2)<3/2 .
$$

The direct choices attain the sum. This obstruction covers the supplied square with **all** installed profiles, even without parity protection. It applies to the blind line through C's action. See **Exchange.single** and **Exchange.blind** in [Records.lean](Records.lean).

## 4. Do both loads actually use the signal on the same attempt?

Let $E_i$ require a changed acquisition and two distinct valid enabled payloads upon flipping the requested bit, through a working latch and retained to comparison. Compare against the same base trial, holding the other bit, both requests, coins, donor and initial meters fixed. Equal requests use a common flip. Crossed requests use two different flips. For direct answers and fixed nuisance draws other than the independent initial rail positions, if the two shifts for reader $i$ differ by $\delta_i$, the sign changes on an interval of length $|\delta_i|$. The simultaneous fraction is $|\delta_B\delta_C|/4$. The shifts must be recomputed through the physical contacts. Correct guesses outside these intervals do not certify use. Disconnecting either latch from the load in this direct implementation leaves that load ready without a completed write.

**Protected continuous class.** Under (1), at each fixed program and lottery word either $D=d$ or $S=d$ for every noncollinear intervention. In the first case B's complete local input is unchanged by its bit flip. In the second case C's input $Od$ is unchanged by its flip. The request, control and clock at each site stay fixed in the comparison, even if B's rotation depends on $y$. Bypass leaves B guessing. No local decision rule can make the unchanged input sensitive. The union of the collinear exceptions over the three paired preparations has probability zero. This proves $\Pr(E_B\cap E_C)=0$ throughout the protected continuous class. **Exchange.fixed** and **Exchange.noJoint** in [Records.lean](Records.lean) give the regularity and fixed-input implications. For the direct routing program the two individual sensitivities are $3/(4\sqrt2)$ and $1/(4\sqrt2)$. Both are positive and their intersection is empty up to null sets.

**Partial rotation.** Here both raw laws have nonzero bit contrasts. To witness positive joint use, take $x=00$, $y=0$, either $z$, and a donor near $e_2=e_0\times e_1$. At $d=e_2$ the base and flips all have $w=0$. With $q=\sqrt3/2$ the projections are

$$
D_0=\beta g_0/\sqrt2+q g_1/2,\quad
S_0=\alpha g_0/\sqrt2-q g_1/2,\quad
S_1=\alpha g_1/\sqrt2+q g_0/2 .
$$

Use initial $X_B$ near $-q/2$ and $X_C$ near $q/2$ for $z=0$, near $-q/2$ for $z=1$. Each requested flip changes the corresponding sign and payload from correct zero to correct one. All comparisons are strict and persist on open neighborhoods of positive probability. This device thus gives concurrent use but leaks parity.

**Challenge to continuity.** Consider the discontinuous pair switch that interchanges at $|w|<3/4$ and goes straight otherwise. The comparison concerns an ideal fixed rule inside the coupler. It is outside the continuous class. Both regions are symmetric in $w$, so each has conditional mean $w$ zero. The interchange region has probability $3/4$ independent of $s$. Conditional on the route, the donor mean is zero by azimuth and that symmetry. On passage $D=d,S=s$ and on interchange $D=s,S=d$. Hence the respective mixed tensors vanish even conditional on the route flag. The two maps (2), including their respective weights, agree with the independent lottery when the probes and exit are fixed before the route is known. The same holds through finite continuations using the same record fields and the same times of access. Even exposing the binary route flag after contact gives no parity contrast here. An advance selector word in the independent lottery is a different control resource.

The direct program therefore gives the protected line's scores and joint hits in §3. The flip experiment is different. Take $x=00,y=0$ and $d=(-1/2,4/5,\sqrt{11}/10)$ in this frame. The base has $w=3/(10\sqrt2)$, and the two separate flips give $\pm13/(10\sqrt2)$. The base interchanges and both flips go straight. At $X_B=0$ the B shift changes from $1/\sqrt2$ to $-1/2$. For $z=1$ take $X_C=0$, giving shifts $4/5$ and $-1/\sqrt2$. For $z=0$ take $X_C=3/5$, giving shifts $-1/2$ and $-1/\sqrt2$. The common flip for $z=0$ and the two separate flips for $z=1$ both give distinct correct writes, again on open neighborhoods. Thus a discontinuous switch can pass the stipulated same-attempt test by changing the route under intervention, even though it sends the whole incident signal to only one output in each realized run.

This countercontrol requires pair-sensitive selection without an accessible signed $w$, equal-time switching, and no other path carrying the comparison. It would need an exact internal discriminator or equivalent dynamics and its power, reaction, timing and disposal. A smooth finite-duration flow cannot implement this jump at a noncollinear pair by continuous dependence on initial conditions. Smoothing by intermediate angles over an interval restores a positive $Q$. No physical source for the ideal jump is established.

## 5. Which physical barriers matter?

The source already carries a distinction. In a partial exchange the two outputs can both change at contact, before either sign is captured. The rail then transfers an axial component to a displacement. A local user first gets a binary observation at latching and can act through the enabled load. In the blind comparison each individual parity law is still fair at that stage. The first accessible parity difference in §1 is in the pair of records, usable together at the late gate. Comparing them changes neither completed load. Suppressing a declaration leaves both the exchange and any retained raw sign intact.

**One added-access control.** Displace the same terminal threshold to $X'=1$. By the translated interval length, the positive event has probability $(u\,n\cdot s)_+/2$, where the subscript means positive part. At full strength on $N$ this gives $1/4$ for even parity and zero for odd, with no exchange. The required point lies within the existing capture range. An adjustable stop needs only its positioning and setting cost, one terminal slot and the same latch. Keeping the original setting available preserves all earlier comparisons. If the stop is fixed, this requires a new physical adjustment or a second discriminator with its own delivery path. An inaccessible, rigid, centered split is a premise of protection. Merely declining to adjust a movable one does not work.

| Possible path | Consequence at the actual cut |
|---|---|
| Interruptible exchange | With a selectable engagement time and inert padding, the same drive at a fraction of its duration changes the angle by that fraction. This costs a timer setting, a switch edge and any holding work. Any resulting nonendpoint interval leaks by §2. Even a drive returning to an endpoint at its nominal duration needs this check. A crossed guide need have no selectable partial rotation. Stopping it early need not produce two usable outputs. |
| Reuse a terminal contact | An outgoing guide after a real in-line rail would allow a full repeat along $N$. Its kick preserves that projection. The equal-sign probability would be $1$ for even and $1/2$ for odd by averaging the squared projection with the two fresh meters. The installed terminal track ends in absorption. Reuse would require access to the rotating pulse before absorption, a continuing path and timely separation. An existing such outlet would already defeat protection. |
| Known or residual rail position | If the initial $X$ can be read, the joint event $X<0,r=+$ at the centered terminal probe already has probabilities $1/4,0$ on the same arms. If $X'$ can be read, its endpoint test gives the displaced result. The readout must isolate both analogue states. |
| Recoil, donor or work store | A record of the signed incoming $w$ changes the conditioned law. Even under pure passage or interchange the conditional diagonal correlations given $w$ are $w,0$ by azimuth. The event $w>0,r=t$ has contrast $1/8$. A drive whose work reveals $w$ therefore needs actual isolation. Known donor directions change the conditional integration and may permit input-dependent controls. A known independent donor by itself in straight or crossed guides still leaves only one signal read. |
| Earlier copies, correlated stock and clocks | Input labels, preparer imprints, a reused correlated donor or meter, modulated delays, support signals or a prior record reaching a selector require a larger cut. A shared clock fixed independently of the inputs and a public seed conditioned on in all comparisons are harmless. A delayed signal escaping before nominal separation still counts. |

The fixed line has no such extra ports by construction. Establishing that these exclusions are physically warranted is a separate problem. No minimum monetary or thermodynamic price follows from the graph. The earlier [read and refresh comparison](../hobs-quantum-structure-914-20261202/1-QUANTUM.md) keeps one binary coordinate and needs a conditionally fair replacement of the other to match crossed reads. A shear before reading exposes the original parity there. Here a centered probe on the separated lane and the terminal read of the continuing lane already suffice whenever (1) fails. Neither comparison justifies suppressing reachable records.

**What one scale misses.** In the angular momentum units of [LAW §2](LAW.md), $|J(S-s)|^2=2J^2(1-a)$. The mean squared change at the signal output is $2J^2\beta=3J^2/2$ in both reserved devices. Yet

$$
Q=\tfrac14\,\mathbb E\!\left[|S-s|^2\,|S-d|^2\mid s\right]
$$

because $S\cdot d=b$ by sum conservation. This joint quantity detects directions intermediate between the two inputs. The matched mean squared change alone misses it. It is a change **at a lane**. When whole pulses cross in guides the same accounting can arise without changing either pulse's own spin. In the fixed-spin Hamiltonian implementation it measures the squared transfer before readout, subject to the singularity already identified for fixed angles.

For two alternatives $s,s'$ at the same donor and drive the difference of integrated interaction energies during the ideal interval is $J[f(s\cdot d)-f(s'\cdot d)]$. A choice of time and energy units merely re-expresses this control. A complete action would need the other dynamical terms and the switch and support histories. This calculation specifies neither that action nor a calibrated phase rule. The directional and rail model needs no distinct emitted particle at latching. It supplies no wavelength, path separation, independent scale of action or empirical calibration of its spin unit. The matched comparison tests a particular transfer statistic under fixed access, leaving the wider [action question](https://github.com/amaybaum/incompleteness/issues/1958#issuecomment-7848863186) open.

## 6. Operational state and the scope of a quantum comparison

**Attained states.** At a common cut with a terminal test left, different mass or first moments are detected by branch frequency or one of three independent axis tests. In a protected line §2 shows that these coordinates also suffice at every positive horizon. With no future read, only the mass and existing accessible record matter. For the four source settings and private fair mixtures the normalized quotient consists of the attained means inside the square with vertices $\pm N,\pm L$. A private selector with enough fair bits and equalized paths realizes the corresponding dyadic weights. Arbitrary weights require a source capable of those probabilities. A flag revealing which preparation was selected would remove the mixture comparison. A full sphere of controlled preparations with arbitrary private mixtures would give the unit ball by mixing antipodes. Its geometry is already supplied by the angular momentum and preparation hypothesis.

On that mathematical ball every protected event probability is affine, $a_0+b_0\cdot p$ at unit mass, since branch maps before normalization are linear. Positivity for the whole sphere bounds $|b_0|\le\min(a_0,1-a_0)$. A full terminal probe along $b_0$ with reporting probabilities $a_0\pm|b_0|$ realizes this effect when those coins and axes are supplied. A constant effect needs only the reporting coin. This describes single effects on the ball. Physical joint records and continuation maps require the specified instruments. For either sign of positive probability, (2) updates the normalized mean to $\alpha_j O p/(1+r u\beta_j\,n\cdot p)$ at unit incoming mass. Grouped records use the summed numerators and weights. Any finite accessible operation is formed by these branches, terminal tests, rotations and the charged policy choices.

If a profile leaks, one read still tests just the first moment. Two reads test the second moment too. Indeed repeating an arbitrary axis $n$ with identity exit gives correlation $Q_j(3n^{\mathsf T}P_2 n-1)/2$ at unit mass, so polarization recovers $P_2$ for $Q_j>0$. The joint law gives sufficiency through two slots, including adaptive choices by the same prefix argument. For the four-point source this also fixes every preparation weight. The mean gives the two signed differences within the opposite pairs, and the diagonal second moments give the two pair sums. Those weights determine every later law. For arbitrary sphere laws in a leaking line, longer tests must use the actual kernels. At each horizon the event functions are obtained recursively by summing the preceding branches applied to the child event functions, starting with indicators at the leaves. No two-moment cutoff is inferred there.

**Preparation noncontextuality.** In the protected installation the two private parity procedures agree on every event, including tags and later choices. With uniform inputs, independent uniform request and ordinary mixtures this is the two-bit condition of [Spekkens et al., Eqs. (1), (3)–(6) and Theorem 2](https://arxiv.org/abs/0805.1463v2). A preparation-noncontextual representation with convex mixing would give the same distribution of hidden states for these two procedures. At almost every hidden state the posterior parities must then both be fair. If $a_i$ are the two posterior mean bit signs, $|a_0+a_1|$ and $|a_0-a_1|$ are at most one by the two parity masses. Thus $|a_0|+|a_1|\le1$. Even the best binary response to the random request scores at most $1/2+(|a_0|+|a_1|)/4\le3/4$. Invalid responses cannot improve this bound and can also be completed locally by a guess. The protected routing program's B score excludes that representation for this restricted menu. Its actual classical directions distinguish the two mixtures microscopically. For the leaking line the required operational equivalence fails.

The ordinary classical one-bit benchmark has a different premise. At fixed shared randomness two possible decoder words can reproduce at most two input strings exactly. The other strings cost at least one wrong bit each, giving at most six of eight hits, attained by sending a fixed coordinate. The continuous signal does not obey this communication limit. Nor does the [Q3 two-sign price](../sequential-measurement-914/RESULT.md) transfer to a terminal stop. Here routing gives $[4(W_B-1/2)]^2=9/8$ at $\Delta_2=0$. Q3's gap premise uses a read of the same preserved projection, precisely the missing operation in §5.

**External qubit fit.** For the protected line a standard single-qubit representation uses $\rho=(m_0 I+p\cdot\sigma)/2$, with Pauli matrices $\sigma$, and effect $E_r=(I+r u\,n\cdot\sigma)/2$. A mixture of passage and interchange gives the unnormalized branch

$$
\alpha\,U_O\rho U_O^\dagger/2+\beta\,\operatorname{tr}(E_r\rho) I/2 .
$$

Here $U_O$ implements the rotation. Passage retains a rotated state with a fair sign. Interchange measures and prepares the maximally mixed state. Keeping these alternatives separate when tagged reproduces (2) and its records under the external qubit rules. This fit does not supply all qubit instruments. Conversely, in a leaking line an unassisted single qubit encoding all four preparations with a common measurement scheme cannot match the full menu. The two perfect terminal discriminations within $\pm N$ and within $\pm L$ each require orthogonal supports, since a binary effect of probabilities one and zero forces its two states into the respective eigenspaces. In dimension two each pair therefore mixes to $I/2$. No subsequent common operation could distinguish those mixtures as in §1. Extra memory or extra preparation labels would change this comparison.

**Boundary.** The classical pulse, donor, rail and conditional propagation give ordinary probability addition for all paid records at the stipulated resolution. Neither coarse grouping nor failed access supplies amplitude addition. Q4 would require physical alternatives, a relative phase control, coherent composition and recombination with a joint detector law and independently justified probability selection. Q5 needs a common source of qubit preparations, transformations and conditional instruments that can be used again, including an encounter that retains both information and a useful continuing state. For #1973 M3 a common implementation with auxiliary systems, higher dimensions, entanglement and independent settings is missing. M4 and #1602 need a physically sourced domain under shared laws, closure of the required operations, coverage and a necessity test for any proposed proper boundary. M5 needs error-controlled classical recovery for a specified quantum regime. A departure requires an accessible separation from all matched quantum resources, including mixtures and auxiliaries. The single-qubit obstruction is insufficient for that. Physical measurement sourcing remains **NOT PASSED** and P-C unresolved.
