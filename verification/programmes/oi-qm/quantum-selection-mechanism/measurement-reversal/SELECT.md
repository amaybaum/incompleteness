# A late attempt to undo an actual measurement

Additional writer calculation after the three first attempts. Goal #1973 M2 and M4. This connects [the protected path experiment](PATHS.md) to [the conditional quantum benchmark](QUANTUM.md). The proof uses finite closed mixtures and joint probability positivity. A Hilbert space, a post-measurement quantum state and a rule for updating it are unnecessary. This is a conditional selection result. It does not derive the protection or the meter law from OI.

## Keep the answer, count every attempt

For a unit input h in a real Euclidean space of dimension at least two, the actual archive label j has calibrated probabilities

$$
q_j(h)=a_j+\beta_j u_j\cdot h,\qquad
0\le\beta_j\le a_j,\quad \sum a_j=1,\quad \sum\beta_j u_j=0 .
$$

The labels are finite and the axes are unit. Use any axis for a constant label. This affine form also follows if every record event has the same average on every time-weighted closed polygon, with one common conditional law at h. Subtract the common value, extend radially by positive homogeneity, use two-leg returns for oddness and three-leg returns for additivity. Homogeneity over real scalars then gives a linear functional. This argument concerns probabilities of whole, unconditioned events, not ratios on selected successes.

The answer remains readable. The observer can try a recovery, announce success or failure and, on success, receive a late test command v. Assume the saved label and success flag precede and are independent of the **choice mechanism** for v, which cannot alter their distribution at h. They may depend on h. No preparation labels reach the protocol beyond h. Require all the tested joint laws, including failures, to hide the path. Keep a witness if a replacement label could be passed off as the original. An additional accessible record with a common pre-command law can refine j. A flag produced by choosing a particular late reader cannot automatically be counted with a different reader.

Define the common mass

$$
L=\sum_j \min_h q_j(h)=\sum_j(a_j-\beta_j).
$$

**Perfect return on selected trials has probability at most L.** Even a protocol free to vary its chance of success across inputs cannot evade this if exact recovery is required on all inputs. On successes, the old archived label must have a law independent of h. The conclusion concerns information about h. Agreement with the actual outcome can still be perfect.

Here is a short proof. For each j and each command v, both subevents 'label j, success, answer ±' have nonnegative affine probabilities. Exact polar recovery forces them to vanish at the opposite poles. A nonnegative affine function zero at −v must be a nonnegative multiple of $1+v\cdot h$, by equality in the unit-ball bound on its slope. Thus the success-and-label probability has slope parallel to v. With two nonparallel late commands it is constant. Each such constant is at most the minimum original probability of its label. The bound follows by adding them. This uses just four perfect polar answers in addition to protection on the full mixtures and the timing of the command. A missing success on a pole contributes zero to both subevents. No lower bound on the rate was assumed.

## A finite robust experiment

Test label j using a unit $v_j$ perpendicular to $u_j$. Use a separate schedule for each j. For each schedule choose both signs of the late polar input with equal probabilities. The observer receives no schedule information before announcing success. Write $c_j$ for the probability of success **and** label j averaged on that input pair. Let $e_j$ be the unconditional probability there of success, label j and a wrong sign. These can be estimated by randomizing schedules and scoring only trials with matching label, retaining the original denominator for each schedule. When all axes share one perpendicular v, a single polar schedule suffices. Set $\ell_j=a_j-\beta_j$.

For positive x,y with $x^2+y^2=1$, compare

* the segments on $u_j$ and $v_j$,
* for each sign b, the triangle with edges $x u_j$, $b y v_j$, $-x u_j-b y v_j$ against the segment on $v_j$.

Sample by edge length. At the same late command, let $\delta$ bound the joint TV in each of these three comparisons. Only six directions are needed. Let $f_b(h)$ be the probability of j, success and late sign b. Each triangle and nonnegativity give

$$
x f_b(u_j)+ y f_b(b v_j)\le (1+x+y)\big(\overline f_b+\delta\big),
$$

where the bar averages over the two v poles. Sum over b. The first summed probability at $u_j$ is at least $2c_j-2\delta-\ell_j$ by comparing the segments and using the cap at $-u_j$. The second sum is $2(c_j-e_j)$. Hence

$$
x(c_j-\ell_j)+y(c_j-2e_j)
\le c_j+(2+4x+2y)\delta . \tag{1}
$$

One comparison only needs the j-success probability. The others need the two indicated events. Substitute their actual experimental slacks separately if tighter. A validated upper bound on the minimum via the measured probability at $-u_j$ suffices. If a copy can disagree with the original, this cap must include that error. Without full path protection one must keep the schedule-specific denominators.

For a symmetric binary meter with 75% calibration success ($g=1/2$), take a common perpendicular command, no wrong accepted trials, $x=3/5,y=4/5$. The resulting restriction is $p\le 3/4+30\delta$ after summing two labels. To approach the exact limit choose x small instead. At $x=20/101,y=99/101$ the bound is $p\le5/9+(160/3)\delta$. A perfectly hidden return of all trials is already ruled out by a finite test. The coefficients are conservative. See [the sharper finite test](FINITE.md) for the exact thresholds when only five specific comparisons and zero accepted sign error are required.

## Exact error frontier for this score

Assume now protection on every closed mixture. Each $c_j$ is independent of the segment used for scoring. Write $p=\sum c_j$, $E=\sum e_j$, $0<p\le1$. The success rate p is an **average on a closed mixture**. It need not be uniform pointwise for approximate recovery. The matched schedule score is $1-E/p$. If schedules differ this is a selected score across several experiments, not fidelity of the entire returned system.

Maximizing (1) at zero leakage gives for $0\le c\le a$
$$
c_j-2e_j\le W(c_j,\ell_j),\qquad
W(c,\ell)=\begin{cases}c&c\le\ell,\\
\sqrt{\ell(2c-\ell)}&c>\ell.
\end{cases}
$$
For positive contrasts this follows by aligning (x,y) with $(c_j-\ell_j,c_j-2e_j)$ when both components are positive. The other cases follow from nonnegative error or are vacuous. Applying the same inequality for the same x,y to all labels also gives
$$
1-E/p\le \tfrac12\left(1+\sqrt{1-[1-L/p]_+^2}\right),
$$
where $[z]_+=\max(z,0)$. For binary labels with $\beta_\pm=g/2$ and $a_\pm=1/2$, this is sharp even with identical success rate at every h. It gives 93.30% on all trials for $g=1/2$, 97.14% at $p=3/4$, and perfect return at $p=1/2$. This is the same curve as the two-sector tagged quantum test, from different assumptions.

For a specified calibration, maximize $\sum_j W(c_j,\ell_j)$ subject to the caps and total p. Up to L distribute c within the lower caps $\ell$. Above L take $c_j=\min(a_j,t\ell_j)$ for a common $t\ge1$, filling zero-minimum labels after exhausting the positive ones. On unsaturated positive labels the concave W has derivative $1/\sqrt{2t-1}$, on capped labels it is at least that, and a label with zero minimum contributes zero. The concave tangent inequality proves optimality. This optimization does not impose a separate input-independent success condition. With asymmetric branches the optimized sum may fall below the aggregate ceiling, and uniform success can cost more. See [the review example](REVIEW.md).

## A fixed measurement with a later undo operation

These bounds can actually be attained as operational tables with a returned ball signal. Choose the original meter **before** deciding whether to attempt recovery. Write an unnormalized ball signal as $(m,z,w)$, where m is mass, z the longitudinal component along $u_j$ and w the perpendicular part. Thus $m\ge\sqrt{z^2+\|w\|^2}$. In branch j use the filter

$$
F(a,\beta)(m,z,w)=(am+\beta z,\ \beta m+az,\ \sqrt{a^2-\beta^2}\,w).
$$

It maps the cone to itself since the quadratic deficit is multiplied by $a^2-\beta^2$. The first coordinates over j sum to m. Physically in the abstract model, draw a label according to its mass and retain the normalized signal. Keep a separate copy of the label throughout. This construction uses real ball geometry and a specified stochastic operation. It is not a derivation of either.

To attempt recovery after the label, set $d_j=[c_j-\ell_j]_+$. The desired composite success operation is $F(c_j,d_j)$. For $\beta_j<a_j$, apply $F(c_j,d_j)F(a_j,\beta_j)^{-1}$ to the **post-measurement** signal. The inverse is $F(a_j,-\beta_j)/(a_j^2-\beta_j^2)$, cone preserving. The composite recovery is trace nonincreasing on that entire cone because $c_j\pm d_j\le a_j\pm\beta_j$ and the first filter is onto. Use the residual mass for a failure flag with a fixed output. For $\beta_j=a_j>0$ retain a fraction $c_j/a_j$ of the branch unchanged. Omit zero-mass labels. The outcome was copied before the decision and can agree with a remote witness. It was never redrawn.

The successful transverse contrast before normalization is $\sqrt{c_j^2-d_j^2}=W(c_j,\ell_j)$. For $p\le L$ allocate within the lower caps. Then we have $d_j=0$ and the successful filter is exactly $c_j$ times the identity, restoring every input signal on every successful branch. Finite adaptive continuation by these positive linear operations on mass and first moments keeps all accessible event probabilities affine before conditioning, including the transcript of any failures. This assumes no additional access to underlying signals, random draws or intermediate transformations. It does not supply an autonomous reset of the controller or establish reversibility of an arbitrary device with these marginal probabilities.

## Attacks on apparent reversibility

* **An additional random bit.** A sign with 75% calibration success has $L=1/2$. The just-constructed device attains that exact recovery rate. Another meter reads the sharp sign and independently flips its display with probability 1/4. It has the same histogram at every input. If a second archive retains the flip bit, the flip bit alone is independent of h. Yet every refined outcome of the two archives is impossible on one pole. Now $L=0$. No positive rate of complete exact return is compatible with the protection. Erasing the flip tag later does not prove the coarser optimum becomes attainable. Access, dynamics and surviving witnesses matter.
* **All pairs overlap and still nothing returns.** For three equal labels with $a_j=\beta_j=1/3$ on axes spaced 120 degrees in a plane, every pair of preparations has outcome TV at most $2/3$. Indeed for three outcomes the largest event difference is a singleton or its complement. But $L=0$. Pairwise discrimination can miss an absolute obstruction from the whole menu.
* **Retry and stop.** Apply the common-mass bound to the full eventual success event, with the first actual label still included. For bounded retries the process is just a larger test. For unbounded protocols, assume the same path protection at every finite horizon including completion flags, a common kernel and a well-defined late test. The subevents of completion by time n converge to the eventual finite-completion events. Equality of finite mixture averages passes to the limit. Positivity and the caps continue to hold even if the earlier successes were imperfect and only the final output is exact. Hence indefinite renewal cannot turn the selective protocol into certain exact recovery without changing a premise. Discarding failed specimens and starting again with a new input is a different experiment.

The numerical cap L is an upper bound for **any** implementation with the stated protections and input-output calibration. Attainment is an existence result optimizing over implementations. It is not a claim about every apparatus.
