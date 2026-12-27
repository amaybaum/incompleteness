# A directional pulse and two physical meters

**Q3 · Symbolic law and prediction checkpoint** · [Scope](SCOPE.md) · #914

**Goal link (§A.47).** For #1723 and #1973, can one interaction supply a record and a quantitative constraint on the next read? This is the law to be used for all settings, fixed before the reserved comparisons. The calibration, resource and closure questions concern a classical installation with one travelling pulse.

## 1. What has been admitted

Independent admission allowed the conditional investigation. A generic displacement with a momentum-dependent reaction is established prior art. See [Johansen, Kalev and Mello, §§3 and Appendix E](https://arxiv.org/abs/1405.6439v1), including their action–angle example. Correlated noise and an updated bit in [Montina's invasive model](https://arxiv.org/abs/1108.5138v3) are a different supply. The earlier [read and refresh comparison](../hobs-quantum-structure-914-20261202/1-QUANTUM.md) could expose parity with a changed menu. Here the unresolved comparisons concern the accessible continuations of this contact, the two matched calibrations and the attainable scores over all its programs. Even a separation for one program leaves the last question.

* Let $x=(x_0,x_1)$ have independent fair bits. Given a ready strategy, a four-way control prepares a law $\mu_x$ on real unit directions $s$. A fixed list of four orientations can be made by four rigid rotations of a ready direction. Supply the pulse, control, independent randomizers where used, frame, supports and torque. Keep amplitude, energy, route and duration fixed. Any auxiliary mode, common phase, preparation choice and source imprint are screened. Grant all source laws for upper bounds. Track any preparation needed for equality.
* After launch at 0, B receives an independent fair query $y$ at 1. It sets unit axis $a_y$, strength $u_y\in[0,1]$ and a preselected proper exit rotation $O_y$. Contact during 1–2 precedes that rotation and departure at 2. A split stop latches the meter sign by 3. The guide takes two units to reach C. A new independent fair query $z$ at 4 selects axis $d_z$ and strength $v_z\in[0,1]$ there. Its fresh contact during 4–5 leads to a latch by 6. Both declarations are local, by the respective latch deadlines. The local loads act by 7 and hold to 8. Queries can coincide.
* The only forward port out of B to C is the rotated pulse. It can carry information about $y$. Program choice and exit rotation precede readout. A gate at 2 closes the guide behind the pulse, the meter exits to a different stop, and no torque, clock, discarded output, local controller or copy has another edge to C by 6. This last exclusion, including signals emitted **before** 2, is an installed isolation condition. It does not follow just from late latching. It requires one-way boundaries or propagation delays beyond the cut. An independently accessible reaction or another tap changes the experiment.
* Each declaration uses only the query, the local sign and local independent randomization given the program. Include constant, inverted, random and invalid answers. Whole programs may share an input-independent seed. Condition on the program before applying these independence statements. Both raw and declared records remain available for an optionally equipped late observer via two additional delayed links at or after 8. That observer receives no $x$, source tag or scoring key. It cannot feed back. The spent C pulse is dumped outside this two-contact menu.

This schedule prices an independently timed selector, a through-guide with no delay modulation, a stop, an initially ready latch, decision circuitry, an enabled zero-initialized load and a validity flag per station. Ready state and readout are **supplied**. A rail spanning the full exit interval, drift suppression, equal-time capture, pulse isolation and timely arrival are idealizations. There are no missing attempts in the ideal mechanics. Any realized deviation must be charged.

## 2. One contact

Use action units making $|s|=1$, $\{s_i,s_j\}=\epsilon_{ijk}s_k$, $\{X,P\}=1$ and all cross brackets zero. Neglect free motion for the unit interval of the contact. Write $a,u$ for its axis and strength. For $H=uP(a\cdot s)$, Hamilton's equation $\dot f=\{f,H\}$ gives

$$
\dot P=0,\qquad \dot X=u\,a\cdot s,\qquad \dot s=uP\,a\times s .
$$

The axial component and magnitude are constant by orthogonality. Hence $X'=X+u\,a\cdot s$ and $s'=R_a(uP)s$, a right-handed rotation. In this convention a positive third-axis generator initially moves the first basis vector towards the second. The model concerns the direction and meter only. For an isolated larger system obeying angular momentum balance, the remainder must compensate the change of the modelled angular momentum. Its internal state, the switch work and the means of realizing a fixed axis and an exit rotor are not determined by these brackets.

Supply fresh $X$ uniform on $[-1,1]$ independently of $P=\sigma\kappa$, with $\sigma=\pm1$ equiprobable and $0<\kappa\le\pi/2$ fixed at both stations for a given stock. Successive meters are independent. The threshold zero belongs to the positive rail. Integration over the translated interval (tie probability zero) gives, for $r=\pm1$,

$$
p(r\mid s,a,u)=\frac{1+r u\,a\cdot s}{2},\qquad
M_a(u)=aa^\top+\cos(\kappa u)(I-aa^\top).
$$

Here $M$ is the **mean** outgoing map. Opposite sine terms cancel in the average of the two rotations. A single pulse remains unit length. At fixed $s$ the sign depends on $X$ and the kick on $P$. The B transition with record $r$ is the subprobability measure

$$
K_y(r,ds'\mid s)=\frac{1+r u_y\,a_y\cdot s}{4}
 \sum_{\sigma=\pm1}\delta_{O_y R_{a_y}(\sigma\kappa u_y)s}(ds').
$$

In particular the two calibration tests are pointwise. Changing momentum scale alone changes neither B's sign law nor C's sign law at any fixed incident orientation with the same controls. The same holds for the declarations and flags under the same decision tables. No equality of outgoing laws was assumed. The two stocks require different preparations. If the meter is free outside the contact, a physical momentum unit $P_*$ and mass $m$ give kinetic energy $P_*^2\kappa^2/(2m)$ each. Precision, cooling or regeneration costs are not fixed by this formula.

## 3. The joint law and the action test

Let $A_y=u_y a_y$, $D_z=v_z d_z$ and $T_y=O_yM_{a_y}(u_y)$. For raw signs $r,t$ at B,C, the exact conditional table is

$$
P(r,t\mid x,y,z)=\tfrac14\int(1+r A_y\cdot s)(1+t D_z\cdot T_y s)\,d\mu_x(s).
$$

This uses the affine second sign law, so the mean rotation suffices for that reader. For a mixed source the product must stay **inside** the integral. Joint probabilities can depend on second moments even when marginal scores depend only on first moments. The physical distribution contains the unaveraged branches of $K_y$. None is divided by its weight.

Multiply each table entry by the two local decision probabilities $B_y(b\mid r)$ and $C_z(c\mid t)$ and append the deterministic load and flag records. Sum the raw indices only when hidden. Average a shared program last. This defines the entire attempted-trial law. Decode positive as 0 in the direct convention. Permit a null symbol with zero credit, writing payload zero with invalid flag. A valid declaration drives a controlled flip from zero with valid flag. A timely enabled zero write is distinguishable from a missed operation. Require a persistent result through 8 for write credit. An invalid or late answer loses that reader's point, with the other reader scored as observed. A lost pulse, informative timing or any extra transmitted flag would need its own channel audit.

For each of the 16 equiprobable $(x,y,z)$ include every branch. Average the on-time indicators $[b=x_y]$ and $[c=x_z]$ for scores $W_B,W_C$, their product for joint success, and the corresponding valid write indicators for load performance. Report equal and unequal requests separately. Marginal scores never condition on a correct first answer.

A correct guess alone gives no evidence of physical use. Test the two reachable requested-bit values with the other input, coins, initial pointers, hardware and queries held fixed. Check the raw laws for an acquired distinction, then whether an actual change can propagate through the latch, declaration and load. Disconnect that path with the same ready load. Constant declarations cannot show such a dependence. A zero-strength contact can relay pointer noise without sensing the input. These cases remain in the score optimization.

## 4. Predictive commitments

Use exactly the law above without fitting to later outcomes. Reserve the four normalized signed sums of two frame axes, B half strength, C full strength, direct signs and identity exit, with $\kappa=1$ and $1/2$. Compare repeats and crossed queries. Separately test a repeated positive diagonal at the first stock, against bypass. Charge a further threshold at $X'=1$ as different read equipment. No new optical experiment. See the [Q3–Q4 question](https://github.com/amaybaum/incompleteness/issues/1958#issuecomment-7842107119).

For the general comparison keep all axes, exit rotations, source preparations, unequal strengths, decision rules and allowed mixtures. A difference under one common set of controls does not itself order two optimal regions. Distinguish a physical witness, an upper bound and equality.
