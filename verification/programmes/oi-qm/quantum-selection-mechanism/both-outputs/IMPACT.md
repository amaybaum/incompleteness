# B • A coupled impact law and a locality obstruction

**Bottom line.** In one candidate world the two bodies both survive. A harmonic exchange current leaves them coupled through a tensor field. Either detector can hit first. Its output produces a specific, generally nonzero, random impulse to the *other* body's orientation. This impulse cancels the spurious independent product. Both records, and later experiments on both bodies, remain available. **The price is a physical coupling that survives separation and a restrictive law of how information escapes.** I can give an exact stochastic architecture and a conditional obstruction to ordinary local implementations. I have no emergence argument for those resources.

A kinematic result helps locate that price. With a pure partner, under an additional condition at equal pure inputs, the joint binary law away from axial degeneracies is forced by positivity, polygon secrecy and the given marginals. It is unnecessary to assume a product correlation tensor, a joint state space, or linear dependence on the two meter settings to get this result. One way to dispense even with the equal-input condition is to run the polygon premise in either input slot. A four-triangle obstruction gives finite controls and an error budget. A second finite version using both input slots excludes locality without any matched-product calibration, even at simultaneous polygon TV and conditional-mean errors of 0.0002.

## Scope

The equivalence of exact polygon secrecy to affine observable probabilities for a common one-insertion kernel on the unit sphere is taken from the [single-insertion result](../separated-correlations/SELECTION.md). No affine extension to physically distinct interior preparations is automatic.

Throughout, meter settings are freely selectable. Marginals in the **two-meter experiments** are the specified marginals even when an outcome is ignored. This is a substantive condition if enabling the second meter changes the first experiment. Independence of controls places no factorization requirement on outcomes given the preparation. All conditioning on a hidden tangent below refers to a model kernel, with no assumption that the receiver can sort trials by that tangent.

## 1. The joint law from a saturated inequality

Write $e=k$ with $|e|=1$, $Jx=e\times x$ in its transverse plane, $R=cI+sJ,\ S=sI-cJ$ on this plane. Both are rotations and $RS^\top=J$. Write $h=X+t e,\ X\perp e$. The specified margins are
$$
 u=cR X+[1-c^2(1-t)]e,\qquad
 v=sS X+[1-s^2(1-t)]e.
$$
Fix the two settings $a,b$ and write $a_z=a\cdot e,\ A=|a_\perp|,\ b_z=b\cdot e,\ B=|b_\perp|$. First take $AB>0$. Denote the two signs by $\sigma,\tau$.

For these settings the only extra equal-input condition needed is
$$
 E(e,e)=a_z b_z,\qquad E(h,k)=\mathbb E[\sigma\tau\mid h,k].
$$
For example, this follows if the later B meter, conditional on the earlier A record, still tests a ball vector independent of B's future choice, and B's nonselective mean is $e$. An average of ball vectors equal to a unit vector forces every positive-weight member to be that same vector. This uses **closure under conditioning**, which bare unconditioned directional marginals do not grant. Below I also give another route.

### Proof

Use the sphere coordinate $h=(2\xi+(|\xi|^2-1)e)/(1+|\xi|^2)$, with $\xi\perp e$. For each joint outcome, affineness in $h$ gives
$$
 P(h)=\frac{p|\xi|^2+2d\cdot\xi+f}{1+|\xi|^2},
 \qquad p=P(e),\quad f=P(-e).
$$
The vector $d$ is the transverse derivative at $e$ in the coordinates of the original unit sphere. Nonnegativity implies $|d|^2\le pf$, including $d=0$ when $p=0$. Under the four-outcome law $p$, define $G=d/p$ on its support. Then
$$
 \mathbb E G=0,\qquad \mathbb E|G|^2\le\sum f=1 .
$$
Put
$$
 L=(\sigma-a_z)/A,\quad N=(\tau-b_z)/B,\quad
 \alpha=R^\top a_\perp/A,\quad\beta=S^\top b_\perp/B,\quad
 \rho=\mathbb E[LN],\quad q=\alpha\cdot\beta .
$$
Both standardized signs have variance one. Differentiating the marginals gives
$\mathbb E[LG]=c\alpha,\ \mathbb E[NG]=s\beta$. Thus $W=cL\alpha+sN\beta$ obeys
$$
 \mathbb E[G\cdot W]=1,\qquad
 \mathbb E|W|^2=1+2cs\,q\rho,\qquad
 0\le\mathbb E|G-W|^2\le 2cs\,q\rho .
$$
The equal-input condition gives $\rho=0$. Consequently $G=W$ and every nonnegative slack in the bound on $f$ vanishes. The result, now for each sign pair, is
$$
 \boxed{\displaystyle
 P_{\sigma\tau}(h)=
 \frac{(1+\sigma a_z)(1+\tau b_z)}4
 \frac{|\xi+cL\alpha+sN\beta|^2}{1+|\xi|^2}.}
$$
In fact, equality $cs\,q\rho=0$ alone suffices. Substituting $G=W$ in the two derivative identities forces $s\rho=c\rho=0$.

Expanding gives $P_{\sigma\tau}=(1+\sigma a\cdot u+\tau b\cdot v+\sigma\tau a^\top T'b)/4$ with
$$
 T'=c^2 h e^\top+s^2 e h^\top+cs\,D(h-e),
 \qquad D(x)_{ij}=\sum_l\epsilon_{ijl}x_l .
$$
One check is to use the two co-rotating transverse frames. The four blocks of $T'$ are $cs(1-t)I_2,\ cX,\ sX^\top,\ t$, respectively. The sign of the antisymmetric term matters.

**Poles.** Continuity in meter settings suffices for all poles. Even without it, when just A is axial, relabel its aligned outcome as $+$. Its negative row has $p=0,d=0$ and total $f=c^2$. The positive row thus has total $f=s^2$, already exhausted by the B derivative bound $\sum_\tau |d_{+\tau}|^2/p_{+\tau}=s^2$. The column sums determine the negative row. The same argument works exchanging roles. At the double pole, aligned labels, affineness in the first slot alone can allow $P_{--}(-e)=P_{++}(-e)$ anywhere in $[0,\min(c^2,s^2)]$, with the remaining probabilities fixed by the margins. Such a discontinuity is excluded by continuity or ordinary conditional vector response.

### A consequence for all extra records

For a pure partner, every nonzero joint outcome with the boxed law has an input at which its probability vanishes. Set $\xi=-cL\alpha-sN\beta$. The limiting axial benchmark effects also have a zero unless identically zero. Every finer event of that outcome, including an event about timing, recoil or a later return experiment, must have an affine nonnegative probability vanishing at the same unit vector $h_0$. Such a function has the form $m(1-h_0\cdot h)$, $m\ge0$, since its minimum on the sphere is zero at $h_0$. It is therefore proportional to the joint-outcome probability. **Any extra recorded history is statistically simulable given these two signs** for fixed commands, provided the refined experiment still has these two-sign probabilities and satisfies full polygon secrecy. This argument neither requires a two-state reset nor covers an arbitrary mixed partner. It explains why adding an observable probe to the detector can be such a strict test.

### If the source can occupy either slot

Suppose the common experiment has affine conditional probabilities separately on both unit input spheres. This takes a second operational premise if the partner was stipulated fixed. A protocol that changes its kernel according to which slot came from the polygon would invalidate the argument. No independent equal-input assumption is needed in this case.

For fixed settings, separate affineness implies $E(h,k)=m+d_1\cdot h+d_2\cdot k+h^\top M k$ by expansion on an affine basis. Define
$\Delta(n)=E(n,n)-(a\cdot n)(b\cdot n)$. Its odd part is $(d_1+d_2)\cdot n$. Near either $n=\pm a$, put $r=\pm1$ for that pole. The calibrated matched margins imply
$$
 |E(n,n)-r\, b\cdot n|\le\mathbb E|\sigma-r|=1-r\,a\cdot n,\qquad
 |\Delta(n)|\le2(1-r\,a\cdot n).
$$
Therefore the odd part vanishes at $a$ together with all tangential derivatives there. Its linear coefficient is zero. Now $\rho=\Delta(e)/(AB)$ is even in $e$, whereas $q=a_\perp\cdot J b_\perp/(AB)$ is odd. The bound $2cs\,q\rho\ge0$ at both $e$ and $-e$ must be saturated. The preceding proof applies. Continuity in the partner input from separate affineness covers the double pole as well. An operationally equivalent mixture of unit partners then has the target at their average, including the center. A distinct central preparation needs its own premise.

### Failed shortcuts

* At one fixed pure partner, marginal calibration and one-slot secrecy alone need not imply the equal-input condition. For transverse settings at half exchange take $E(h,e)=q/2$ constant. Positivity holds since $1\pm q/2\ge\sqrt{1\pm q}$, the latter being the maximum magnitude of the sum or difference of the two means. This can be used for these settings alone and the benchmark elsewhere. Near a choice with $0<|q|<1$ the inequalities are strict, so even a small continuous interpolation in settings is possible. This constructs a table for separate joint tests. It does not supply a surviving conditional vector for a later choice.
* At a fixed central partner a coin can route $h$ to one body and zero to the other, with weights $c^2,s^2$. This has the correct central marginals and $T'=0$. Routing alone has no demonstrated coherent return or general-partner law. In particular the central marginals do not settle the question.

## 2. Four triangles against separated local mechanisms

This finite test needs neither an affine fit nor a continuum of settings. Take $k=e=z,\ \theta=\pi/4$. Use co-rotating transverse coordinates, with actual tests $a=R\alpha,\ b=S\beta$. Choose
$$
 (x,(x+y)/\sqrt2),\ (x,(x-y)/\sqrt2),\quad (y,(x+y)/\sqrt2),\ (y,(y-x)/\sqrt2).
$$
In the last term **reverse the sign recorded for the second B choice**. Thus the sum really uses two commands at each wing. All four oriented dot products are $q=1/\sqrt2$. Put $t=q/(2+q)>0,\ d=(\alpha+\beta)/\sqrt2$. Compare the common segment $e,-e$ with one closed triangle per pair having unit tangents and relative leg lengths
$$
 h_\pm=\pm(1-t)d+t e\quad(1,1),\qquad -e\quad(2t).
$$
The notation $(1,1)$ gives the two respective lengths. Unit norm follows from $|d|^2=1+q$. Closure is exact. At either $h_\pm$, positivity of two binary records gives $E\ge|\mathbb E\sigma+\mathbb E\tau|-1=t$.

Let $E_+$ and $E_-$ be the oriented correlations at $e,-e$ for this pair. If each conditional mean at the two oblique tangents is within $\eta$ of its specification, and the segment and triangle record laws differ in total variation by at most $\delta$, then
$$
 (1-t)E_-\ge2t-4\eta-(1+t)E_+-4(1+t)\delta .
$$
Indeed the correlation means of the two polygons differ by at most $2\delta$. Write $S_\pm$ for the sums over the four oriented pairs. Then
$$
 S_-\ \ge\ 2\sqrt2-(1+q)S_+
              -16\eta/(1-t)-16(1+q)\delta .
$$
With exact calibration and matched decorrelation, locality costs at least $(2\sqrt2-2)/(16(1+q))$, **about 0.03033** worst-case polygon TV. At zero discrepancy a local candidate instead needs $S_+\ge(2\sqrt2-2)/(1+q)$ if $\eta=0$.

Here locality means the two responses factor given some complete shared variable and the local commands, with the variable's distribution independent of the commands at fixed input. The same local commands must retain their meaning across pairs. Even unlimited shared randomness then gives $S_-\le2$, by $|B_0+B_1|+|B_0-B_1|\le2$ for conditional means in $[-1,1]$. A finite-speed influence cannot help when the commands and recorded results both fit inside the separation deadline. Count all trials. The common conditional response at the same input and controls must survive the change of source menu. Independence of the shared response variables from the commands must hold at the fixed input, even when a different triangle is tested for each pair. This is a conditional model obstruction. A polygon's hidden $-e$ leg is not automatically a heralded Bell sample. Claims of a direct observable Bell violation on an unsorted polygon would require more.

### Finite version without matched decorrelation

Assume one common law also when the polygon occupies the second input. This strengthens the operational premise. Only finitely many additional tests suffice. Keep all physical meter commands fixed as before. Repeat the four triangles for partner $-e$, reversing the B output label once more for each pair. Compute the new $d$ using $R_{-e}^\top a,S_{-e}^\top(-b)$. Their dot product is again $q$, since $J$ has reversed. Here $a,b$ always include the initial orientation of each pair. Write $S(h,k)=\sum E(h,k)$ in those initial orientations, and $D(v)=E(v,v)-E(-v,-v)$ for each pair. Adding the two triangle bounds gives
$$
 S(-e,e)-S(e,-e)
 \ge 8q-(1+q)\sum D(e)-32\eta/(1-t)-32(1+q)\delta .
$$
The local upper bound is four. Only the **difference** of matched correlations needs control.

For each pair take $p=1023/1025,\ r=64/1025,\ n=pa+re$. With either slot active, fix the other at any of $\pm a,\pm e,\pm n$. Compare each of the segments along $e,n$ and both triangles with legs $(n,-a,-e)$ or their negatives of lengths $(1,p,r)$ against the segment along $a$. All are unit tangents and the triangles close. Use the same TV tolerance $\delta$. Write $P_i^v,O_i^v$ for half the sum and half the difference of evaluations at $v,-v$ in slot $i$. The tests imply, at each allowed other input,
$$
 |(P_i^v-P_i^a)E|\le2\delta\quad(v=e,n),\qquad
 |(O_i^n-pO_i^a-rO_i^e)E|\le2(1+p+r)\delta .
$$
The second inequality subtracts the two triangle means. Now $D(v)/2=(O_1^vP_2^v+P_1^vO_2^v)E$. For the first term replace $P_2^n$ by $P_2^a$, expand $O_1^n$ by the second bound and replace $P_2^a$ by $P_2^e$ on the $r$ term. The errors sum to at most $2(2+p+2r)\delta$ because half sums and differences have norm one. Repeating for the other term gives
$$
 |D(n)-pD(a)-rD(e)|\le8(2+p+2r)\delta .
$$
Suppose the single-sign means at matched $\pm a,\pm n$ are calibrated to $\eta$. The same near-pole estimate as in Section 1 now has an additional $2\eta$ at each matched input. Hence $|D(a)|\le4\eta,\ |D(n)|\le4(1-p)+4\eta$ and
$$
 |D(e)|\le [4(1-p)+4(1+p)\eta+8(2+p+2r)\delta]/r.
$$
At $\eta=\delta=0.0002$ substitution yields a combined lower bound **4.06246**, above four. The ideal field gives $4\sqrt2$. This bound uses finite choices and common kernels, without an affine interpolation, meter smoothness, assumed matched correlation, or a particular model of shared randomness. The conditional mean calibrations remain hypotheses if pure inputs cannot be selected or heralded.

**Separate central-partner test.** Suppose both local bodies have ball vectors $p,r$ even after full hidden conditioning and give independent calibrated directional responses at that level. With $h=z,\ k=0$ the target demands
$$
 2|cs|=|T'_{xy}-T'_{yx}|
 \le\sqrt{\mathbb E|p_\perp|^2\,\mathbb E|r_\perp|^2}
 \le\sqrt{(1-c^4)(1-s^4)}=|cs|\sqrt{2+c^2s^2}.
$$
This fails for every $cs\ne0$, by a factor at least $4/3$. The witness uses two transverse pairs and two longitudinal means. The contradiction concerns vector-valued local mixtures. It does not exclude general local response functions at this central input.

## 3. A physical law to try

I posit bodies with internal orientations and a shared real field, classical controls, and stochastic impacts. This is a candidate microscopic rule set with a preferred time. It is deliberately explicit about which variables can couple to a material pointer. There is no conservation claim for ordinary mechanical momentum of the internal orientations.

**Field and contact.** For any finite group of connected bodies, use a real array with one index $0,1,2,3$ per body. Zero means that orientation is omitted. The all-zero coefficient is one. Separate preparations have product arrays with factors $(1,h)$. A torque rotates the three components in the acted slot for every choice of other indices. On overlap of two bodies, hold every remaining index fixed and call the $i0,0i,ij$ entries $u_i,v_i,T_{ij}$ for that slice. Drive a three-component harmonic mode with accumulated contact angle as time,
$$
 \dot u=-w,\quad\dot v=w,\quad
 \dot T_{ij}=\sum_l\epsilon_{ijl}(u_l-v_l),
 \qquad w_l=\sum_{ij}\epsilon_{lij}T_{ij}.
$$
There is no change to the $00$ entry. The sum and symmetric tensor stay fixed, and $(u-v,w)$ has derivatives $(-2w,2(u-v))$. Thus the angular frequency per unit contact angle is two, the quadratic mode norm is constant, and integrating reproduces the stated sign and angle of the partial exchange. This particular linear oscillator is an imposed contact law. Extending it slice by slice to already correlated groups is an additional choice. Neither the oscillator nor the number of internal variables was derived from ordinary matter.

**Read event.** Each enabled meter of setting $a$ has two complementary impact rates $\lambda(1+\sigma a\cdot u)/2$, where $u$ is the unconditional one-body entry in the current realized field. The total rate is $\lambda$, set by the external control. An impact emits exactly its time, address and sign into classical matter. The local orientation resets to $\sigma a$. Across all other indices $L$, the update for the connected field is
$$
 M'_{0L}=\frac{M_{0L}+\sigma\sum_i a_i M_{iL}}{1+\sigma a\cdot u},
 \qquad M'_{jL}=\sigma a_j M'_{0L}.
$$
A zero-rate mark never occurs. For two bodies this makes the physical remote impulse
$$
 v_\sigma-v=\frac{\sigma(T-uv^\top)^\top a}{1+\sigma a\cdot u}.
$$
Here the unprimed entries denote the field just before the hit. The kick has zero average and exactly the covariance needed by the second reading. It follows algebraically once a conditional survivor vector and the joint probabilities are fixed. Its execution as an instantaneous field update is a physical postulate. At $k=0$, half exchange, $a=b$, the two bits have zero product mean even though both marginal means are $a\cdot h/2$. Reading A again along the same axis repeats its sign. One can turn either body, recontact it, or couple fresh matter. Inverting contact before any impact restores the entire incoming array. Inverting it after a hit acts on the changed array.

For a two-body hit, the conditional mean update can also be obtained by balancing two currents of orientation weighted by sign probability. For sign probabilities $p_\sigma$, the outgoing conditional orientations must satisfy $\sum p_\sigma v_\sigma=v$ and $\sum \sigma p_\sigma v_\sigma=T^\top a$. These determine both currents $p_\sigma v_\sigma$, including the redistribution that the coupling must implement. At $h=-e,\ k=e,\ \theta=\pi/4$ both initial outgoing vectors are zero. The transverse block of $T'$ is $J$ in laboratory axes and the longitudinal entry is $-1$. Thus the first hit is fair and prepares the distant body in the **unit** orientation $\sigma T'^\top a$. This is an order-one remote change even when the two unconditional vectors vanish.

**Timing and access.** The independent Poisson clocks and marks use fresh innovations given the private field, the actual past and the commands together. Whichever hits first acts on the field before the next mark, including at a remote body. Ties may have a fixed ordering. On different bodies the two corresponding unnormalized updates commute. Either meter may be off, newly added, redirected or gated at any time using past public data. Both complementary ports are intrinsic to an enabled impact. Hiding a sign makes an unobserved jump. It does not switch off that physical channel. Free classical apparatus sees the emitted records and can feed them back. Other probes of these bodies must themselves couple by the above torques, contacts, discards or impacts. Discarding an isolated slot keeps its zero slice. The stipulated field has no ordinary pointer for an unchosen rate, a rejected threshold, a recoil magnitude, or a passive copy of a component. Changing this physical interface is a decisive vulnerability.

There is a limited necessity result for the complementary rates. In a stationary model with fixed settings, deterministic total hazard $\Lambda(h)$ given the preparation, and no drift or update before the first hit, the survival probabilities at $t,2t$ are $g(h)=\exp[-t\Lambda(h)]$ and $g(h)^2$. Full timing secrecy makes both affine. If $g=A+B\cdot h$, the antipodal average of its square contains $(B\cdot h)^2$, constant on the unit sphere only when $B=0$. Therefore the total hazard cannot depend on $h$ in this class. The two calibrated sign rates then follow when the normalized mark law is the prescribed directional response. Hidden rate mixtures or evolution during no-hit periods require another analysis.

### Kinematic check of the architecture

The real rules above can be checked by an auxiliary matrix representation. This check imports familiar qubit mathematics **as a certificate**. The construction deliberately implements the benchmark on these operations. It provides no independent explanation of why nature should use its state cone or its couplings.

For $n$ slots form $2^{-n}\sum_I M_I P_{I_1}\otimes\cdots\otimes P_{I_n}$ with $P_0=I,\ P_i$ the usual Pauli matrices, $P_iP_j=\delta_{ij}I+i\epsilon_{ijl}P_l$ for spatial indices. Product balls give positive unit-trace matrices. Ordinary rotations are conjugations by the corresponding half-angle matrices. Contact is conjugation by $\cos\theta\,I-i\sin\theta\,F$, with $F=(I+\sum_iP_i\otimes P_i)/2$ the exchange. Differentiating with the displayed multiplication rule gives the three oscillator equations on every slice. A sign update before normalization is multiplication on both sides by $(I+\sigma a\cdot P)/2$ on that slot. Its trace is the sign probability. Discard is partial trace. Thus reached fields always have valid rates and valid survivor vectors, including after recontacts. This proof is finite for each finite apparatus, without a finite universe assumption.

For each fully specified history of jumps and controls, carry its weight times the field. At each jump the sign update on that quantity replaces a zero slice by $(M_{0L}+\sigma\sum_i a_i M_{iL})/2$ and the other slices by the corresponding reset multiples. This removes the denominator exactly. Waiting and address factors depend only on controls and actual records. Consequently any fixed history density is affine in one incoming tangent for fresh ancillary fields independent of it. Conditioning controls on past records preserves this statement for each path. Integration, summation, forgetting hidden signs and stochastic mixtures of independent controls preserve it for events. With nonexplosive clocks the finite history laws determine the process law. No claim is made for a second injection of the same hidden tangent, or for a seed correlated with that tangent or exposed through an extra record. The normalized microscopic jumps are nonlinear and irreversible. The convenient weighted description is a property of these chosen rules.

## 4. Attacks and quantitative checks

For the following attacks set $k=0,\theta=\pi/4,\ a=b=x$ and compare $\pm x$ with $\pm z$ segments. Let $m=x\cdot h/2$.

* **Missed remote action.** Omitting a fraction $f$ of the kick leaves product mean $f m^2$, at unchanged marginals. The segment TV is $f/8$. For two simultaneously enabled independent rate-$\lambda$ meters with unbuffered delay $\tau$, the fraction of races with $|t_A-t_B|<\tau$ is $1-e^{-\lambda\tau}$. In the naive implementation both use the old field on those trials. The mark-only TV is $0.079015070$ at $\lambda\tau=1$. Buffering or waiting for messages changes the timing protocol. A real separated architecture needs to account for deadlines.
* **Extra record or back reaction.** If an external uniform threshold $R_0$ sets the sign by $R_0<(1+m)/2$, then recording $R_0>1/2$ together with $+$ gives a gap $1/8$. The longitudinal kick is $-\sigma m^2/(1+\sigma m)$. Its magnitude is $1/6$ or $1/2$ for the first segment and zero for the second. A recoil pointer resolving these ranges gives perfect discrimination. This attack requires that the observer can collect a reaction of this resolution without changing the stipulated process. A reaction that merely copies the recorded sign is harmless.
* **Partial control.** Physically suppressing just the negative rate while leaving the state intact until a positive hit yields a no-hit probability $e^{-(1+m)}$ by $2/\lambda$. The gap is $e^{-1}(\cosh(1/2)-1)=0.046950969$. An absorber on an output wire after the jump is harmless. A device that can alter the underlying competing rates separately is outside the protection.
* **Returning and additional apparatus.** The deterministic check also uses three carriers, a separate inverse-contact check before reading, nonparallel rotations, a third body's contact, four successive marks, feedback to controls, a returning pair and reuse of the first body. All 16 history probabilities agree after polygon averaging across three segments, a right triangle and a tetrahedral set of directions, to maximum TV about $1.2\times10^{-16}$ over the ten distinct pairs in the retained run. The first report compared only to the first segment. This finite test samples the path proof. Implementing a passive internal tap by an extra apparatus would break its premise.

Run `python3 -IB impact.py` in this folder. The program uses the standard library only, enumerates outcomes, and includes signed angles, a score identity check, the finite Bell obstruction and the attacks. The sampled algebra errors were below $3\times10^{-15}$. Numerical verification is illustrative.

## 5. What remains open

The score argument constrains product preparations and accessible pairs of bits. It does not select all transformations on correlated inputs, a unique hidden process, or a universal ontology. The proposed architecture requires joint storage that can grow exponentially, an influence that acts before a later remote mark, complementary hazards with no accessible seed, and insulation from reciprocal classical probes. Ordinary local dynamics with unrestricted independent settings and sufficiently fast outputs faces the finite obstruction under the stated calibration assumptions. Ordinary slow communication could implement a serialized device if records, leaks and delays were controlled. I have no derivation of the required insulation, preferred timing or contact currents from such dynamics. Removing the equal-input or two-slot hypotheses, changing the available measurements, or restricting which timelike and separated protocols can be run leaves genuine alternatives.
