# What a sequential record can miss about interference

**Goal link (§A.47).** For #914, #1723, #1958 and #1973 M1–M3, ask what a calibrated sequential reader predicts about an independent recombination of two paths. See the [prior predictions](LAW.md), [scope](SCOPE.md), [formal statements](PortLaw.lean) and [verification limits](VERIFY.md).

**Result.** One device law predicts both experiments. Even the complete two-sign square table with its local calibrations can miss a component of the fringe. Two implementations use the same four threshold values, merely permuted, and agree throughout that table, yet predict different unconditional visibilities. The ambiguity has sharp limits. A separately paid conjugate read, or delivery of a single momentum label with the retained signs, suffices to fix the unsorted prediction. Both labels reveal still more. Reporting which records are accessible is essential.

This is an analytical result for the supplied classical hardware. A fringe really reaches the differential detector. The device also violates the proposed measurement and visibility disks at admitted settings. It fails the physical necessity test for the quantum relation.

## 1. Predictions evaluated with no new settings

Use the axes, signs, independent rails, time slots, isolation, terminations and load actions of LAW. In this result $u=1/2$ unless specified. For any retained group $G$ of preparation labels define its probability $w_G$ and the **unnormalized** sums

$$
 C_G=\sum_G\lambda_{\sigma j}\cos\theta,\qquad S_G=\sum_G\lambda_{\sigma j}\sin\theta.
$$

Write $C,S$ for the full sums and $Z=C+iS$. These are coordinates of a real rotation average. Empty groups have zero entries throughout. Do not form conditional laws there. Flags, queries, deterministic sign-to-answer copies and enabled writes accompany every raw event. Results for a shunt use the sum over the withheld labels.

### Square and loads

Put $\beta=1/\sqrt2$, $g_i=(-1)^{x_i}$ and $k_r=1+r u\beta g_y$. The following entries are **four times** the probability of $(G,r,t)$ conditional on the indicated input and queries. The formula is valid on every bit pair and for both signs.

| C setting | Four times event mass |
|---|---|
| $z=y$ | $k_r w_G(1+t\beta g_y)$ |
| $z=1-y$ | $k_r(w_G+t\beta g_z C_G)$ |
| separate $e_2$ test | $k_r(w_G+t(-1)^y\beta g_{1-y} S_G)$ |

These follow by projecting the same transported vector. A rotation about $e_1$ sends $e_0$ toward **negative** $e_2$. The product form uses the fixed input and independent B rail. For mixed inputs average the products. Invalid flags have zero ideal mass. The matched neutral programme uses $\theta=\sigma u$ with the original label frequencies, hence $C=\cos u,\ S=0$ in aggregate. The active plate is one physical intervention, including on the calibration pulses that terminate before C.

The unconditional correct fractions are

$$
 W_B=\tfrac12+\frac{u}{2\sqrt2},\qquad
 W_C=\tfrac12+\frac{1+C}{4\sqrt2}.
$$

For instance the repeat contribution to C has sign bias $\beta$, the cross contribution $\beta C$. No postselection on a successful first answer enters. B's pole sensitivity is $a_{\rm read}=u$ and the direct $e_1$ contrast after B on $e_0$ is $h=C$ by a separate pair of opposite inputs. This justifies the score conversion for these direct controls.

Switch the requested bit while retaining the nuisance bit and both initial rails. B's load changes through its stop on the interval between $-u\beta$ and $u\beta$. For C on repeat the corresponding interval has radius $\beta$. On cross it has radius $\beta|\cos\theta|$, with reversed sense for negative cosine. The mean signed change then uses $C$, not the mean absolute change. The endpoints obey the positive-tie rule. These intervals have positive probability in the installation. For a common request the two changes can co-occur by independent rails. For different requests the two writes on one attempt are separately responsive to their own requested bits. Disconnecting the respective sign line with the same ready load removes that dependence. A correct guess outside a switching interval need not be a caused change. Both writes are local before 8. Delayed comparison does not cause either one.

### Two physical ports

For a balanced split the relative angle at recombination is $\phi+\theta$. The balanced exchange sends its cosine into the difference sensor. The B sign is a fair rail sign independent of the label. The raw masses are

$$
 4p(G,r,t\mid\phi)=w_G+t(C_G\cos\phi-S_G\sin\phi).
$$

The plus and minus declarations are mutually exclusive, with both travelling modes terminated. This is a port law from classical recombination and an independently specified rail. For the sum over B the reserved predictions evaluate as follows.

| Phase | Twice plus mass in $G$ | Twice minus mass in $G$ |
|---|---|---|
| $0$ | $w_G+C_G$ | $w_G-C_G$ |
| $\pi/2$ | $w_G-S_G$ | $w_G+S_G$ |
| $\pi$ | $w_G-C_G$ | $w_G+C_G$ |
| $3\pi/2$ | $w_G+S_G$ | $w_G-S_G$ |

A phase change by $\pi$ interchanges ports. No frequency above the first can enter because the two incoming real amplitudes mix linearly, the action imbalance is quadratic with one cross term, and the unsaturated rail response is affine. The distribution of $G,r$ is independent of scan phase. At full action the two outgoing actions sum to 2, and the branch probabilities sum to the incident probability. The plus extrema in the full sample are $(1\pm V)/2$ with $V=\sqrt{C^2+S^2}$. The plus maximum occurs at $-\arg Z$ modulo a period when $Z\ne0$. A group has contrast $|C_G+iS_G|/w_G$ when $w_G>0$. In a record already selecting the terminal sign, keep the joint mass above. If a further gate depends on the sign, divide by its actual phase-dependent mass. A ratio need not be harmonic. Add raw masses before taking an unsorted contrast.

The neutral half-gain programme gives a cosine with contrast $\cos(1/2)$. The unmarked neutral reference at zero gain has unit contrast and a dark minus port at zero and dark plus at $\pi$. Each resolved nonempty $(\sigma,j)$ also has unit contrast, in its own shifted frame. No active unsorted fringe is dark at any phase, as bounded below. Full-action pole probes give B mean $\pm u$ and C fair after recombination. Their equally weighted exclusive mixture stays flat. The actual split sends both waves, so missing the interference term with an exclusive mixture rejects only that path assignment and its transferred conditional laws.

**Validity controls.** A blank gives four equally likely sign pairs, valid flags and both strobes. A phase-zero balanced split with the second arm dumped carries action 1 onward and 1 into the dump. The sensor sees $s_0=1/2$ and no transverse component. It gives B plus probability $5/8$, C fair and independent, so each B-plus cell has mass $5/16$ and each B-minus cell $3/16$. Multiply by $w_G$ for a label group. Downstream action splits equally. Neither control has a loss veto. Both can fire the loads even though the full incident-action condition failed. Do not infer that a declaration certifies a pulse, discard a losing trial or silently rescale a half pulse.

## 2. Which records determine the fringe?

**Common test.** At any declared access cut keep the same calibrated standards, visible settings, equipment, local calibration laws $K_m$, all accessible outputs and their timing. Local poles constrain the signs and scales. At these poles the label law factors from the signs, and terminating the first pulse prevents a downstream phase calibration. With no known presets they reveal just the available label weights. A supplied threshold list indexed by selector, or delivery of both labels, determines all eight weights at calibration. In those cases there is no inverse ambiguity. The result for opaque preparations concerns two possible realizations behind the same measured interface.

For every retained group the masses of the two opposite crossed outcomes recover $w_G,C_G$ by their sum and difference, since $k_r>0,\beta>0$. Conversely these two numbers give every repeated and crossed entry. Replace the projection by $S_G$ for the conjugate run with its known handedness. This is the weighted event test [PortLaw.recover and PortLaw.predict](PortLaw.lean), including groups of zero weight. Opposite ports at zero and one quadrature recover $w_G,C_G,S_G$, which predict both ports throughout the scan [PortLaw.recoverScan and PortLaw.predictScan](PortLaw.lean).

More generally keep the nonnegative coupling polytope cut out by the calibration and measurement equations. For a desired linear prediction, test its change on feasible differences. A nonzero change gives two real alternatives. Vanishing on all differences fixes the prediction. For a rank implementation remove every cell forced to zero on the slice. Average a feasible witness positive at each remaining cell to get one point positive on all of them. Any vector in the null space of the retained equalities on this support can now be scaled in both signs about that point, proving that the test loses no directions. This includes faces and singletons. On a convex slice with fixed positive group mass, equal moduli for all candidate coefficient pairs also force a single pair. Two distinct vectors of equal length have a strictly shorter midpoint. This argument concerns the whole slice. A particular pair can have equal moduli and different phases. Fix a common scan origin by the reference. A joint change of coordinates rotates both descriptions without changing their lengths.

### Exact attainable range

Let $a=\pi/3,\ b=\pi/6$ denote offset magnitudes. Set $A=\cos a,\ B=\cos b,\ P=\sin a,\ Q=\sin b,\ L=P+Q=A+B$. Use $c=\cos u,\ s=\sin u$ here. The four conditional sign biases $2t_j-1$ in column order $(+a,-a,+b,-b)$ have the form

$$
 (m+x,\ m-x,\ -m+y,\ -m-y),\qquad
 |x|,|y|\le1-|m|,\quad |m|\le1 .
$$

Indeed the mean of the first pair is $m$, and the second has opposite mean by the fair momentum constraint. Half differences give $x,y$. Conversely each such list gives admissible weights $(1\pm{\rm bias})/8$ in the two rows. See [PortLaw.coordinates and PortLaw.build](PortLaw.lean). Define $d=Px+Qy$. Expanding the real column sums and their momentum-signed differences gives

$$
 2C=cL-sd,\quad 2S=s(A-B)m,\qquad
 2(C_+-C_-)=c(A-B)m,\quad
 2(S_+-S_-)=sL+cd .
$$

The subscripts denote subnormalized momentum **rows**. The [column identities](PortLaw.lean) use eight times each sum. In particular the sign of the hidden sine is fixed once the signed cosine contrast is known. A known independent preparation has $m=x=y=0$. A fair marginal sign by itself does not establish this.

The outer boundary follows from $|d|\le L(1-|m|)$. Conversely choose $x=y=d/L$, retaining every admissible $m$. This constructs the whole region [PortLaw.necessary and PortLaw.attainable](PortLaw.lean). With $C_0=cL/2,\ R=sL/2,\ H=s(B-A)/2$ all positive, a compatible observed $C$ has $|C-C_0|\le R$ and the sharp intervals are

$$
 -Hf \le S\le Hf,\quad
 C\le V\le\sqrt{C^2+H^2 f^2},\qquad f=1-|C-C_0|/R .
$$

Here $c>s$ gives $C>0$. A nonzero attainable $m$ and zero give different squared lengths at fixed $C$. The ambiguity collapses at either horizontal endpoint [PortLaw.separate and PortLaw.endFace](PortLaw.lean). The largest length on the diamond is at the right vertex. Indeed $H<R$, so both vertical vertices have shorter norm, and convexity bounds the interior. The maximum $L(c+s)/2<1$ follows from $L<\sqrt2$ and $c+s\le\sqrt2$. This is a sharp prediction for an ensemble of positive classical rotations. It is not the proposed quantum circle.

All label refinements can be reconstructed without an interior assumption. For a fixed allowed $m,d$ put $b_0=1-|m|$. Keep

$$
 \max(-b_0,(d-Qb_0)/P)\le x\le\min(b_0,(d+Qb_0)/P),\qquad
 y=(d-Px)/Q .
$$

Use the four biases above to assign the eight weights and multiply each by $(1,\cos\theta,\sin\theta)$ for its subnormalized scan. Conversely these are all the cells. This gives the sharp joint set, including null labels, rather than independent error bars which might not be attainable together. The thresholds implement each point conditional on the stated control precision and ready supply. No thermodynamic optimum follows.

| Available data with local calibrations | What they fix | What can still vary |
|---|---|---|
| Two direct scores only, or complete unlabelled square table | $C$, hence $d$ | All the $m,x$ above |
| Add the unlabelled $e_2$ run | $S$ too, hence $m$, both momentum-resolved scans and the unsorted one | The interval for $x$ |
| Instead deliver $\sigma$ with the square signs | Both real rows. Their difference gives $m$ since $c(B-A)>0$ [PortLaw.momentum](PortLaw.lean) | The same interval. Even adding $e_2$ leaves it unchanged |
| Deliver both labels | Each joint weight from calibration alone | None |
| Make the four presets individually known | The full forward law, even if shot labels are shunted | Which label occurred on a particular attempt can still be unknown |

Only a score **projection** is at issue in the first row if more records can be reached. In the nested delivery menu neither additional axis nor momentum is needed at a horizontal endpoint. Else each alone is inclusion-minimal for the unsorted prediction. At fixed $m,d$ an interval of positive width leaves different fully labelled laws. Its endpoints witness separation. It collapses for $|d|=Lb_0$, including $b_0=0$. A truly separate selector-only tap, if usable without delivering momentum, would fix every bias from $4C_j=c\cos j-s(2t_j-1)\sin j$ since no offset sine vanishes. It uses a different available line from the one-bit momentum treatment. Merely ignoring a delivered momentum bit does not reduce that treatment's hardware cost. A preset readout would also suffice. None of these menus is a free addition to another.

## 3. Equal resources, different experiments

Here are explicit paired counterexamples. Use the generator of LAW. Compare the following two lists of biases at **the same** value of $v$ within each comparison.

| Installation | List in the fixed column order | $m$ | $d$ |
|---|---|---|---|
| I | $(1,-1,v,-v)$ | 0 | $P+Qv$ |
| II | $(1,v,-v,-1)$ | $(1+v)/2$ | $(P+Q)(1-v)/2$ |

At $v_0=-(P-Q)/(P+3Q)$, strictly between $-1$ and 0, the two $d$ values coincide. Both laws have positive or zero cell probabilities with the prescribed marginals. They have the same unlabelled $K$, the same square table down to both signs, and even the same calibration with momentum-only delivery. The direct work of both local loads has the same observable law. The plus mass at $\pi/2$ differs because II has negative $S$ and I has zero. The squared visibility of II exceeds that of I by $H^2(1+v_0)^2/4$. A reference shift preserves visibility and cannot explain the difference. The equal-real-part construction and strict squared-length comparison are [PortLaw.permutation](PortLaw.lean). A momentum-labelled *test* or the extra axis distinguishes them.

One can also match visibility and separate the scores. Let $v$ increase from $-1$ to $v_0$. At $-1$ both sines vanish and $C_{\rm I}>C_{\rm II}>0$. At $v_0$, $V_{\rm I}<V_{\rm II}$. Throughout, $C_{\rm I}$ decreases strictly, while $C_{\rm II}$ and $|S_{\rm II}|$ increase strictly. The unique root in this interval of

$$
 [cL-s(P+Qv)]^2 =
 [cL-sL(1-v)/2]^2+[s(B-A)(1+v)/2]^2
$$

therefore supplies an exact second pair, with no search. At the root the scores of C differ. The full, phase-referenced unsorted scan always fixes the two direct scores here by its in-phase component. Matching its scalar contrast is weaker. Neither construction claims indistinguishability under the full priced menu.

**Cost check.** Use a sealed four-entry selector with identical threshold bank, a fixed-duration permutation at manufacture, equal-length addressed lines and matched dummy terminations. No outcome-dependent change. Both signs and offsets have the same marginals in both implementations. In each pair the entire multiset of joint cell masses is the same. The joint entropy is two bits plus the mean of the four binary threshold entropies, unchanged by the permutation. Draw, retain and dump the same uniform source rail, addressed comparison bit, sign setter and two delayed copies on every run. Rearrange the addressing only, with equally many precision settings and slots. Endpoints can be prepared as saturated settings. The algebraic condition on the root specifies an ideal preset, with its precision charged to both implementations. No finite tolerance claim is made.

The pulse inventory, sign magnitudes, angle magnitudes and gate durations match. The couplers preserve total action, and in the rotating equal-frequency model the free mode energy at the ends is frequency times that action. This does not price microscopic production of the joint generator, local reaction histories or dissipative reset. Work and heat of an unspecified material controller are unknown. Equip the two installations with the same peak drive capacities and independent ready terminations. If a support can be read, or the wiring or generator is inspectable, it must enter $K_m$. A model charging different work for correlation with a particular offset needs a separate comparison. Sharpness above concerns access and preparation resources in the stated model, with no claim of equal microscopic thermodynamic cost.

## 4. A missing quadrature, an accessible record and a physical restriction

### Reorientation and marker quality

After a fixed B interrogation on $e_0$, opposite $e_1$ inputs give mean vectors $\pm(Ce_1+Se_2)$. No fixed unit analyser can exceed $V$ in contrast by Cauchy. A phase trim of $-\arg Z$ about $e_0$ before balanced exchange attains $V$ without any shot label. This is a single fixed physical setting of the differential drive. It requires the phase to be known and the trim calibrated. It fits the first analyser slot if provided at the requisite precision. It is not a fit to the reserved fringe. Within the named untrimmed settings the in-phase read gives $C$ and the conjugate one $|S|$. Here $C>|S|$ since $C\ge L(c-s)/2>H$ (use $c>7/8$, $s<1/2$). The added diagnostic can reconstruct a length from separate runs without effecting an increased direct read on either.

In the square experiment B's query is hidden. The cross responses for target axes 0 and 1 are $v_0=Ce_0-Se_2$ and $v_1=Ce_1+Se_2$. Each has length $V$. Their inner product is $-S^2$, so a single rigid correction cannot align both unless $S=0$. More precisely, for any orthogonal analyser pair, the mean of the two cross contrasts is bounded by

$$
 \big(C+\sqrt{C^2+2S^2}\big)/2 .
$$

Take normalized sums and differences of the analyser axes. These are orthogonal unit vectors. Pair them with $(v_0+v_1)/\sqrt2$ and $(v_0-v_1)/\sqrt2$. Cauchy bounds the two terms by the displayed lengths. Aligning those two orthogonal directions gives equal contrasts at the bound for an unrestricted rigid frame. This specifies a rotation about the positive diagonal. A general frame change would require the corresponding mixer and phase synthesis. No such extra setting is credited to the scored menu. Correcting one cross contrast at a time with a different analyser per target can align each separately if provisioned, but moving off the target axis then costs repeat sensitivity. Preserving both unit repeats fixes both analysis directions. No common compensation to unit repeats and length $V$ on both crosses has been assumed.

For equal single-arm priors $\pm e_0$ the B marker law in a labelled group is $w_G(1\pm r u)/2$. The likelihood-ratio decision on the sign is optimal, attaining $(1+u)/2$. Momentum and selector alone are independent of the pole, and adding them to the sign gives no improvement. A station without a delivered sign or other path signal can only guess at that time. Once delivered, the sign is both decodable and used by its own enabled load. Later transmission to a comparator grants a new use at a later time. It cannot explain the earlier actuation. Thus for the named sign-containing marker records $D=u=a_{\rm read}$, including full label resolution. Reading actual stop positions, rail values or the transmitted carrier would change the experiment. For example initial and final rail positions together expose the displacement exactly for a nonzero gain. The specified isolated records are a substantive premise.

At $S=0$ the positive direct contrast $h$ equals $V$. Other stocks need the stated adjustment or a separate estimate. Sorting by a particular $(\sigma,j)$ gives a unit conditional fringe. Even at a fixed contact its origin moves with the label. The fair B sign alone does not sort the balanced split. Discarding, shunting or waiting for the copies leaves the unsorted ports unchanged. There is no return guide to the departed modes, no demonstrated inverse on the apparatus and no recovery by physical erasure in this network. Mere deletion of data cannot reconstruct a pulse. Real loss of contrast by phase dispersion occurs without any increase in pole information. At fixed marker quality the active family already spans different contrasts. Neutral versus active changes the phase intervention as well.

### The two disks

For the named direct read $a_{\rm read}^2+h^2=1/4+C^2$. For the marker and port law $D^2+V^2=1/4+C^2+S^2$. At the center $m=x=y=0$ both are below one. At $m=0,\ x=y=-1$ both exceed one. Indeed $C=L(c+s)/2>\sqrt3/2$ by $c>7/8,\ s>23/48$ from the alternating series. By continuity the circle is attained at some intermediate settings. The exact inequalities for any supply follow by substituting its two coordinates. A fixed first read and positive normalized port laws therefore enforce neither quantum disk. The upper bound $V\le1$ comes from a convex average of rotations. The square root in the scan extremum comes from two harmonic components supplied by the oscillator geometry. Neither argument couples that length to the strength of the sign response.

This also separates the two uses of a recoil moment. With the plate bypassed, the unit phase factor at twice a gain is the square of the one at that gain. The common-law variance argument behind #1989 applies directly. In the active mode a branch carries $\exp(i j)\exp(iu\sigma)$. Squaring doubles the offset too. With an invisible correlated selector the average is not in general a probability characteristic function of $u$, even its value at zero is $L/2$. At fixed $j$ removing the known rotation restores the doubling argument within that group. The unsorted law instead uses two fixed complex coefficients multiplying $\exp(\pm iu)$, hence the sum of its values at $u+t$ and $u-t$ equals $2\cos t$ times its value at $u$ where those settings exist. This algebraic consequence of the two signs requires no new trials. A different distribution at fixed architecture moves a point in the derived region. A changed gain law, a differently composing plate, an extra accessible label or timely feedback changes the applicable test. No optimization theorem over the earlier controller family transfers to this larger correlation and restricted readout problem.

## 5. What remains hidden under continuation?

For either parity mixture each individual sign is fair, even conditional on a label and the fixed queries. Both antipodal pairs have zero mean. The product exposes the difference. Write $\pi_x=g_0g_1=\pm1$. For a cross the joint mass conditional on parity and settings is

$$
 p(G,r,t\mid\pi_x)=\tfrac14\left(w_G+rt\,\pi_x\,u C_G/2\right).
$$

The equal-sign probabilities differ by $u C/2$ on an unlabelled cross. The fixed-cross total variation with labels is $u\sum_G |C_G|/2$ by summing absolute cell differences. Repeat queries give $w_G(1+rt u/2)/4$ for either mixture. Including independent fair requests and accessible flags halves the fixed-cross distance for the scored experiment. On the added $e_2$ setting substitute $(-1)^y S_G$ for $C_G$. These probabilities depend on **both** signs from the same attempt. Comparing independent copies of a single fair sign does not give them.

On the separate diagonal repeat the component along $(e_0+e_1)/\sqrt2$ is unchanged under *both* rotations in the local path frame. Even parity gives opposite poles, odd parity zero axial projection. The sign product has mean $1/2$ versus 0. The equal-sign event has probability $3/4$ versus $1/2$ by [TwoReads.repeatEvent](../sequential-measurement-914/Support.lean#L99) and [PortLaw.diagonal](PortLaw.lean). Thus the supremum over allowed experiments is at least $1/4$. The two-sign read defeats parity equivalence without access to the input tag, a phase reference at the comparator or the programming thresholds. A fixed-choice experiment remains available in any enlargement by permitted adaptive choices. For fresh independent launches of the same parity mixture, products of the displayed laws followed by stochastic processing describe delayed comparisons. The hardware does not allow an adaptive question based on the other reader's early record inside one flight. A new return link requires another kernel. No closure result for all future devices follows.

The old [projection bound](../sequential-measurement-914/Support.lean#L85) needs the measured difference to control the relevant mean-square difference at the specified strength, along with its score comparison. The half-gain diagonal has only half the unit response. We used its actual event instead of inserting the old numerical bound for a changed menu. The #1990 distinction between separate accurate marginals and simultaneous access motivates this test. Here both writes and comparison are reachable in one run. A comparator disconnected from both stops loses that power by construction. Retained raw signs, timing and copies cannot be silently removed from the larger menu.

## 6. Competing explanations and the boundary of the result

**Classical account.** Draw once from the conditional source, selector, comparison rail and meter laws in LAW. Transport that same positive measure through the real guides, work stores with matched drives, gates, thresholds, stop copies, shunts and comparator for each requested intervention. This pushforward gives all the displayed masses and all their conditional laws. A classically occupied pair of guides supplies the cross term. A mixture of launches wholly in one arm, with the same pole responses and no phase-dependent control, cannot give a fringe by averaging those responses. In the balanced port marginal, forgetting a uniformly distributed relative phase would average the two harmonics away. More generally a resolution bin replaces $(\cos\phi,\sin\phi)$ by its conditional mean. Zero harmonic in a bin gives the flat port sum. This recovers the exclusive mixture's port marginal, with classical addition over the coarse alternatives, to that resolution only. In particular a B record on a split has a different physical origin from a pole record. Finer path, input or preparation tests can still distinguish the processes. Averaging over a physically randomized phase, losing scan resolution in analysis and losing only a late marker copy are distinct changes.

These checks follow the lessons of [recoil and sorting](../measurement-recoil-914/HISTORIES.md#L1), [positive transport](../calibrated-returns-914/RESULT.md#L1), [common continuations](../successive-returns-914/RESULT.md#L1) and [reachable wiring](../interaction-order-914/RESULT.md#L1). Their mechanisms need not hold here. Our separation depends specifically on a common correlated pair, a rank-deficient projection and actual shielding. Within the two-mode family the weakest data condition for predicting the unsorted law at fixed $C$ is that all still feasible stocks agree in $m$, since $s(A-B)\ne0$. Independence suffices for $m=0$ but is unnecessary. For example $m=0$ permits arbitrary $x,y$ within the box with simultaneous sign and offset reversal symmetry. The missing component can also be fixed at a nonzero value by a known constraint. A common phase convention, relabelling arms or reversing all conjugate signs cannot change either length. With a known fixed offset and independent fair momentum the real and imaginary parts are already fixed. The adjustable correlation is a physical preparation resource, not a consequence of having two paths.

**External benchmark.** The [Englert abstract](https://doi.org/10.1103/PhysRevLett.77.2154) concerns potential detector information. Full publisher text was unavailable. Compare also [Jakob and Bergou, Eq. 16](https://arxiv.org/abs/quant-ph/0302075v1). No step depends on importing an unread proof. Here is the limited ideal comparison explicitly. Take a balanced two-path quantum superposition, a pure path-controlled marker with normalized vectors $d_0,d_1$, equal priors, no other loss or hidden marker, and ideal phase scan and balanced output. Tracing the marker leaves the off-diagonal element multiplied by their overlap, so the port contrast is its modulus $v$. The difference of the two marker projectors has trace zero and squared trace norm in the sense $(\operatorname{tr}|P_0-P_1|)^2=4(1-v^2)$, by diagonalizing on their span. Its nonzero eigenvalues are $\pm\sqrt{1-v^2}$. Maximizing the signed success over a binary effect selects the positive eigenspace, giving $D=\sqrt{1-v^2}$, including the zero-information limit. This uses access to that optimal marker operation. Extra phase scrambling can reduce the fringe with unchanged marker statistics.

Choose the symmetric positive square-root instrument along $n$ with effects $(I+r\eta\,n\cdot\sigma_{\rm Pauli})/2$. Its two pure pole-marker vectors have components $\sqrt{(1\pm r\eta)/2}$ in the recorded basis. Their overlap is $\sqrt{1-\eta^2}$ and the recorded sign is optimal for the two poles. With the aligned source and analysers and no other rotation the nonselective transverse contraction is that same positive number. This gives $a_{\rm read}=D=\eta$, $h=V=\sqrt{1-\eta^2}$ and the square scores in §1 with these substitutions. The equal-score point has $(D,V)=(4/5,3/5)$, an external reference only. See [Mohan, Tavakoli and Brunner, Eqs. 2, 8 and 11](https://arxiv.org/abs/1905.06726v2) and the [analytical benchmark and its qualifications](../sequential-measurement-914/BENCHMARK.md#L1). The general qubit optimization has separate instrument and channel hypotheses. No claim of uniqueness or new kernel certification of the operator argument is made here.

At matched input $s$ write $l=n\cdot s$. For this ideal instrument, taking the subnormalized conditional output against a second sharp read gives four times the joint mass
$$
 1+r\eta l+t\left[(l+r\eta)(d\cdot n)
       +\sqrt{1-\eta^2}\ d\cdot(s-ln)\right].
$$
Indeed the diagonal entries of the input are weighted by the two effect eigenvalues and the off-diagonal by their geometric mean. For poles and the phase-aligned balanced scan the corresponding marginals can agree at a fitted contrast. Even there the two square tables disagree. At $\eta=u$ a repeat has product mean $u$ in this instrument and $u/2$ in the classical square. A cross has zero product mean here, compared with $\pi_x u C/2$ in the classical square. Neither fitting one score nor delivering an extra classical label reproduces these conditional laws.

[Busch and Shilladay, Eq. 14](https://arxiv.org/abs/quant-ph/0207081) concerns orthogonal unbiased binary qubit marginals of a common measurement. On the quantum ball the joint effects are positive affine probabilities. Our joint cross records contain a product of projections and can distinguish mixtures with the same mean. A binary sign gives no qubit communication restriction on the continuous modes. Exceeding the matched score curve for some classical supplies identifies a failed transfer of the hypothesized domain. It does not demonstrate a laboratory departure from quantum mechanics.

**Scientific disposition.**

* L1 gives the permuted realizations. L2 covers all admitted couplings of the installed selector and two readers at the stipulated settings. The support test applies algebraically to other finite affine observation maps, and the bound uses only ordered positive sines, nondegenerate cosines and the stated factorization where those hypotheses are invoked. No wider physical class is established by extrapolating this apparatus.
* Derived within the supply are the rotation, joint detector responses, accessible comparison, attainable ambiguity and rejection of a compulsory disk. Supplied are the oscillator geometry and phase reference, coherent split, plate law, selector preparation and its joint precision, screened ports, detector rail, readiness, control, timing and one-way access. A sealed generator and arbitrary inspection are incompatible descriptions of the same cut. No derivation of compulsory isolation, autonomous renewal, or a universal action unit has been given.
* Q1–Q2 face a direct parity witness on retained records. Q3 obtains a physical response and Q4 a real recombination prediction under one calibration. Q5 still needs a common operational state and transformation calculus. M1 sourcing remains **NOT PASSED**, M2 qubit reconstruction is open, M3 gains a joint classical control, M4 necessity and structural properness remain open, and M5 recovers a limited coarse port marginal.
* The native phase is an integral of differential frequency. The action normalization and coupler angles are supplied. No derivation connects differences of mechanical actions to phase. Real linear modes superpose and successive real transfer matrices multiply by construction. A zero output follows by classical cancellation. None forces complex amplitudes over arbitrary alternative histories, multiplication along arbitrary segments, coherent composition through the meter, environment and retained observer memory, or their normalization. Probability normalization here comes from an exhaustive threshold partition. No Born selection or universal action scale follows. No fundamental microscopic linearity, reversibility or finite total state space is assumed beyond the chosen example. P-C remains unresolved.
