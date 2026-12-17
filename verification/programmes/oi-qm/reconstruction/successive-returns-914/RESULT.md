# Can one marker describe two successive returns?

**[Goal link (§A.47)](SCOPE.md).** A path description that predicts one return may be incomplete when the same impulse affects a second contact and a later reader. Test this one requirement for #1973 M2. The physical source of usable measurement resources remains the first F1 question.

**Conditional answer.** With the impulse sign available, **no**. Even allowing arbitrary memory, the same two path-controlled isometries cannot reproduce the ordered table. Each individual setting passes. So do both continuations of either first choice tested in isolation. The contradiction comes from requiring both sets of continuations together. With the sign genuinely inaccessible, **yes**. A cyclic shift suffices. Providing the contact with a separate orientation bit also restores a fit.

The new two-contact port rows themselves are identical at both resolutions after accounting for the sign weights. What changes is the constraint from the **one-contact calibration**. Ordinary positive trajectories carrying both fields reproduce everything. Ordinary addition over *exclusive* arms succeeds on the two equal orientations and fails at phase zero on the two opposite orientations, at either resolution.

## 1. The observable table

Take the uniform early [contact][contact] and [one-return histories][hist] of #1974. The following are supplied calibrations. Use full packets only. On the single arms L and R set the imbalance $\delta=-1,+1$ respectively. On balanced packets set $\delta=0$ and the relative phase $\phi=0,\pi/2,\pi,3\pi/2$ in separate preparations. The comparison mixture uses equal weights on the full single arms.

In marker and probe position units $A_0,HA_0$, draw independent uniforms $X\in[-1,1]$, $x\in[-1/6,1/6]$, $t\in[-\pi,\pi]$, $U\in(0,1)$ and independently $h=\pm\pi/4$ equally. Write $D=\sqrt{369/994}$. Marking moves the marker by $D\delta$ and adds relative phase $h$. Copying shifts the probe by $X+D\delta$. With $h=GP$ and $t=GHp$ for initial momenta $P,p$ and positive couplings $G,H$, it gives the marker impulse $-Hp$, the support $+Hp$ and leaves $p$ unchanged. Thus

$$
 b=\operatorname{sgn}(x+X+D\delta),\qquad z=\operatorname{sgn}t,\qquad GP_1=h-t .
$$

Take zero positive. The stop holds the side $b$ and the pickup stores $z$ before either choice. The impulse already acted even if the probe is dumped unread. Because $D+1/6<1$, integrating the interior side split over $X,x$ gives $(1+bD\delta)/2$, independently of $h,t,U$ at each input.

Choose straight $S=+1$, exchanged $E=-1$ or bypass $0$ independently at each slot with every setting available, concealed until its turn. Terminate commands at the switches. Restore path order after each slot. With drift suppressed, each active return uses the **same** $P_1$ and adds $s(h-t)$ and displacement $sD\delta$ for command $s$. Exchange uses forward routing. For chronological word $w=s_1s_2$, put $n=s_1+s_2$. Final position and phase increment are

$$
 X+(1+n)D\delta,\qquad \Delta_w=(1+n)h-nt .
$$

The sole port read follows both slots. At port $y=\pm1$ supply balanced dose $d_y=(1+y\cos(\phi+\Delta_w))/2$ and single-arm dose $1/2$. The opposed gaps are $U,1-U$. At exposure fraction $v$ the hit intervals have lengths $v d_y$. The doses sum to one so there is no nominal miss and only a null double at equality, counted as failure. Conditional on a sole hit the hit fraction is uniform. Access to the gap itself would defeat this screening.

For a fixed sign request use $r=(b,z)$ with balanced mass $m_r=1/4$. For genuinely inaccessible sign use $r=b$ with $m_r=1/2$. Write $p_{jr}=m_r(1+bD\delta_j)$ for arm $j$. Independence gives

$$
\begin{aligned}
C_{rw}&=\mathbb E(e^{i\Delta_w}\mid r)
 =\cos((1+n)\pi/4)\,\mathbb E(e^{-int}\mid r),\qquad c_{rw}=m_r C_{rw},\\
p_j(r,y\mid w)&=p_{jr}/2,\qquad
p_\phi(r,y\mid w)=\tfrac12[m_r+y\operatorname{Re}(e^{i\phi}c_{rw})] .
\end{aligned}
$$

The positive half of $t$ has first Fourier moment $\int_0^\pi e^{it}\,dt/\pi=2i/\pi$ and zero second harmonic. Reflection conjugates these moments. This fixes all nine words.

| Word | $C_{rw}$ with sign | $C_{rw}$ without sign |
|---|---:|---:|
| $00$ | $1/\sqrt2$ | $1/\sqrt2$ |
| $S0,0S$ | $0$ | $0$ |
| $E0,0E$ | $2iz/\pi$ | $0$ |
| $SS,EE$ | $0$ | $0$ |
| $SE,ES$ | $1/\sqrt2$ | $1/\sqrt2$ |

Changing $b$ exchanges the two arm masses. Opposite phases reverse the port difference. Either antipodal average equals the fair arm mixture. Port sums give the same record masses at every setting, normalized over $r$. Equal cumulative rotations explain the optical symmetry under word reversal. They imply no equality of hidden memory states.

**Full histories.** Multiply the raw rows by the two choice probabilities on their prior accessible views, the later request probability on its view and the common conditional law of the ensuing trace given $r,w,y$, request and interventions. Use only available earlier information at every step. For independent choices these choice weights are constants across histories. A policy using a delivered side must use the same rule in both comparisons. No reader sees an intervening port hit. Include the replies, flags, clocks, costs, actuator, reread and clearance. For fixed preselected faults use the pertinent actual settings and accessible words. Every continuation kernel sums to one including failures. Thus summing in reverse restores each earlier marginal, including the first command and the pre-choice record. At an earlier cut sum over still inaccessible labels. The same reasoning covers any common processing on retained views. A trace carrying extra information needs the actual refined law.

## 2. A finite test for one coherent description

Only $|L\rangle,|R\rangle$ or $(|L\rangle+e^{i\phi}|R\rangle)/\sqrt2$ carries preparation dependence. Require a path-preserving initial instrument with stable orthogonal record, fixed sum and difference ports, identity bypass and a single pair of memory isometries $A=V_L,B=V_R$ controlled by path at contact. Use $(A,B)$ on L,R for $S$ and $(B,A)$ for $E$. No separate word phase or orientation signal is available. Purified memory can include discarded systems, shared randomness, surviving correlations and a contact counter. Inner products are linear in the second argument.

For raw port differences $d_\phi=p_\phi(r,+\mid w)-p_\phi(r,-\mid w)$ the observable coefficient is $c_{rw}=d_0-i d_{\pi/2}$. Check the arm rows, $m_r=(p_{Lr}+p_{Rr})/2$, normalization, opposite phases and the entire row and continuation form of §1. Use one fine law for both requests whenever the sign is available. Suppressed histories must follow by summation and their stipulated processing.

**Criterion.** Subject to those checks, a fit exists exactly when each record admits a positive semidefinite Gram matrix on 14 labels $(j,w)$ with $j=L,R$ and $w$ the empty word, either letter or either letter followed by either letter. Delete bypasses for this test and require the duplicate record and port probabilities to agree. Keep the actual settings in the traces. Write $v_{jw}$ for the formal vectors. Require

$$
\|v_{jw}\|^2=p_{jr},\qquad
\langle v_{Lw},v_{Rw}\rangle=c_{rw}.
$$

For $M=A,B$ let $s_M(j)$ be the letter applying $M$ on $j$. For **every** pair of prefixes $w,w'$ of lengths below two, including different lengths and arms, require

$$
\langle v_{j,w s_M(j)},v_{j',w' s_M(j')}\rangle
=\langle v_{jw},v_{j'w'}\rangle .
$$

Zero norms force zero rows. Necessity follows by taking the actual vectors after chronological application. In particular a balanced port vector is $(v_{Lw}+y e^{i\phi}v_{Rw})/2$. Conversely realize the Gram matrix in its finite span. Each assignment to successors preserves the norm of every linear combination, hence respects all dependencies and defines an isometry on the prefix span. Complete bases to extend each map on the same space. Sum directly over orthogonal record blocks. The initial image of $|j\rangle$ keeps that path and sums the empty-word vectors over blocks. Normalization and the orthogonal paths make the columns orthonormal. Copy the orthogonal labels as required and apply the common digital processing. This realizes the whole table with one initial instrument and one pair. No pointwise comparison at unread values of $t$ is imposed.

## 3. What the second contact can discriminate

Fix a cell and drop $r$. Put

$$
\rho=\sqrt{1-D^2}=25/\sqrt{994},\quad q_w=\frac{c_{rw}}{\sqrt{p_{Lr}p_{Rr}}}=\frac{C_{rw}}{\rho},\quad
a=\frac1{\sqrt2\rho},\quad \lambda=\sqrt{1-a^2},\quad \beta=\frac{2}{\pi\rho}.
$$

Thus $a^2=497/625$, $\lambda^2=128/625$. Abbreviate the empty and one-letter coefficients by $q_\emptyset,q_S,q_E$. The individual port effects are $\tfrac12\left(\begin{smallmatrix}p_{Lr}&y c_{rw}\\y\overline{c_{rw}}&p_{Rr}\end{smallmatrix}\right)$. All are positive by the determinant test $|q_w|\le1$.

Let $u,v$ be the normalized initial vectors and

$$
 e=Au,\qquad f=Bv,\qquad k=Bu,\qquad g=Av .
$$

Calibration requires $\langle u,v\rangle=\langle e,g\rangle=\langle k,f\rangle=a$, $e\perp f$ and $\langle k,g\rangle=q_E$, equal to $iz\beta$ or zero.

**Shorter checks.** For unit inputs of overlap $d\in[0,1]$, one vanishing next overlap and one of magnitude at most $2d\sqrt{1-d^2}$ can be realized. For orthonormal $e,f$ choose

$$
 g=d e+\sqrt{1-d^2}\,\zeta f,\qquad k=\sqrt{1-d^2}\,\overline\eta e+d f .
$$

Unit phasors $\eta,\zeta$ give $\langle k,g\rangle=d\sqrt{1-d^2}(\eta+\zeta)$ throughout that disk. Both input pair Grams are preserved under the indicated maps. One may swap maps and rotate the second input to reduce a complex overlap to its magnitude, rotating the target overlaps by the same phase. For orthogonal inputs the two next overlaps can be chosen independently anywhere in the unit disk by placing the two output pairs $(e,f)$ and $(k,g)$ in mutually orthogonal planes.

* The initial calibration passes since $\beta<2a\lambda$, equivalently $2/\pi<16/25$.
* After $S$ the inputs are orthogonal and the targets $(q_{SS},q_{SE})=(0,a)$ pass.
* After $E$ the targets $(q_{ES},q_{EE})=(a,0)$ pass for zero overlap or for magnitude $\beta$. Indeed $3.14<\pi<22/7$ gives $0.8<\beta<0.81$, so $2\beta\sqrt{1-\beta^2}>0.9>a$.

Each separate prefix check can keep the initial calibration. Put contact counts zero, one and two in orthogonal subspaces. Extend the two prescribed transitions by Gram preservation as in §2, leaving the untested continuation free. This does not prove a joint fit.

**Admission check.** A hypothetical normalized continuation $(q_{SS},q_{SE},q_{ES},q_{EE})=(1,0,0,0)$ would also pass those separate checks at this calibration. But with $F(x,y)=\langle Ax,By\rangle$, every shared realization obeys

$$
 |q_{SS}-\overline{q_{EE}}|
 =|F(e,f)-F(g,k)|\le\|e-g\|+\|f-k\|=2\sqrt{2-2a}<1 .
$$

Thus the design can distinguish sharing from separate fits. The actual rows pass this quick check. The one-contact criterion and ordinary multiplication of given operators leave the joint extension undecided.

## 4. The decisive inequality

In a fine cell the large imaginary exchange response nearly fixes the directions of $g$ and $k$. Compare them with the unit vectors

$$
 g_*=a e+iz\lambda f,\qquad k_*=a f-iz\lambda e .
$$

Put $X'=g-g_*$, $Y'=k-k_*$ and $R=\|X'\|^2+\|Y'\|^2$. Then $X'\perp e$ and $Y'\perp f$. Since $g-ae$ and $k-af$ have norm $\lambda$,

$$
\begin{aligned}
 z\operatorname{Im}\langle f,g-ae\rangle &=\lambda-\|X'\|^2/(2\lambda),\\
 z\operatorname{Im}\langle k-af,e\rangle &=\lambda-\|Y'\|^2/(2\lambda),\\
 \langle k-af,g-ae\rangle &=\langle Y',X'\rangle .
\end{aligned}
$$

Expanding $\langle k,g\rangle$ and using $|\langle Y',X'\rangle|\le R/2$ gives

$$
 \beta=z\operatorname{Im}q_E
 \le 2a\lambda-\frac{a-\lambda}{2\lambda}R .
$$

Now $(q_{SS},\overline{q_{SE}},q_{ES},\overline{q_{EE}})=(F(e,f),F(f,e),F(k,g),F(g,k))$. Conjugate linearity in the first argument cancels the diagonal terms in

$$
 F(k_*,g_*)+F(g_*,k_*)=(a^2-\lambda^2)[F(e,f)+F(f,e)] .
$$

Replacing the starred pair changes each term on the left by at most $\|X'\|+\|Y'\|$, by changing one unit argument at a time. The squared change of the sum is at most $8R$. Eliminating the unobserved vectors yields a necessary **observable** inequality at this calibration,

$$
\left|q_{ES}+\overline{q_{EE}}-(a^2-\lambda^2)(q_{SS}+\overline{q_{SE}})\right|^2
\le \frac{16\lambda}{a-\lambda}(2a\lambda-\beta).
$$

The left side is $(2\lambda^2 a)^2>1/9$. The right side is below $1/9$ since $a>0.88$, $\lambda<0.46$, $\lambda/(a-\lambda)<6/5$ and

$$
0<2a\lambda-\beta=\frac{16/25-2/\pi}{\rho}
<\frac{32}{25}\left(\frac{16}{25}-\frac7{11}\right)<\frac1{200}.
$$

Every fine cell contradicts sharing. No common-map dilation, even with noncommuting maps and unrestricted hidden memory, can induce the requested sign table. This also excludes a single realization serving either request at will.

**Attempts to remove the obstruction.**

* With inaccessible sign take $u=e_0$, $v=a e_0+\lambda e_3$ on a six-element orthonormal cycle. Let $A=I$, $B$ shift by one. The overlap $\langle u,B^n v\rangle$ is $a$ at $n=0$ and zero for $n=\pm1,\pm2$. Weight by the square roots of the arm masses in each side block as in §2. This fits the entire coarse table.
* Give each active contact a separate bit specifying the current orientation. For each record put different orientation prefixes into orthogonal subspaces. In each new prefix space choose two unit vectors with the required overlap. For fixed tag and local path, only one incident arm per parent prefix is prescribed. Those input vectors are mutually orthogonal across prefixes, as are their prescribed successors. Basis completion gives fixed isometries per tag and local path through both uses. Bypass stays neutral. Even the fine table now fits. This adds a timely signal, its storage, controlled operations and clearance under load. The original switch termination forbids that input. An internal contact counter alone was already allowed.

## 5. Addition over exclusive arms

Transfer the two single-arm response laws unchanged and compare their fair mixture with each balanced input **under the same policy**. The signed excess on a retained row is $y\operatorname{Re}(e^{i\phi}c_{rw})/2$. Total variation, half the sum of absolute differences at fixed word, is therefore

$$
 \mathrm{TV}_w(\phi)=\tfrac12\sum_r m_r|\operatorname{Re}(e^{i\phi}C_{rw})| .
$$

Appending normalized common kernels preserves this value when the indicated rows remain accessible. For a policy multiply the signed excess by the choice and trace weights before summing over hidden labels in each visible event. A request selected after $y$ uses its actual probabilities on that prefix. The four new words have sign-independent contrast, so even selective sign delivery gives the same distances while side, word and port are retained.

| Ordered word | Side only | Side and sign | Exact addition on all four phases |
|---|---:|---:|---|
| $SS$ | $0$ | $0$ | Yes |
| $SE$ | $\lvert\cos\phi\rvert/(2\sqrt2)$ | $\lvert\cos\phi\rvert/(2\sqrt2)$ | No |
| $ES$ | $\lvert\cos\phi\rvert/(2\sqrt2)$ | $\lvert\cos\phi\rvert/(2\sqrt2)$ | No |
| $EE$ | $0$ | $0$ | Yes |

Here opposite orientations give zero distance at quadrature only. Bypass already defeats whole-menu addition with the same distance as $SE$. A single $S$ gives zero. A single $E$ gives zero without sign and $|\sin\phi|/\pi$ with sign. For example at $\pi/2$ the event $yz=-1$ then has mass $1/2+1/\pi$ against $1/2$. Sorting reveals an earlier correlation. It cannot alter the hit. A paid repeat of the same side adds no independent sample. Losing earlier records can reduce the distance. Enlarging access can break a zero. For example, a nondisturbing final marker position read could expose $|X+(1+n)D\delta|>1$ on either equal-orientation word, impossible at balance and of positive mass on the mixture.

## 6. Which information is used?

**One common booking.** On ideal full starts the stop dispatches an occupied side rail, the original holder retains $b$, and the early return recycles the mobile unit to send $z$ into isolated storage for either later request. Keep this debit even when the sign stays inaccessible to the reader. The two occupied rail codes are $10,01$ at fixed timing and validity. Empty and double occupancy are invalid. At fixed enables the incoming rail determines a previously blank latch. Both sides occur on each arm. With equal arm priors guessing by side succeeds with probability $(1+D)/2$. Even at fixed arm and marker, varying $x$ through zero at $X=-D\delta$ flips the side. Proving acquisition relative to the whole exterior would also require holding every earlier copy, supplier and waste record fixed. The support's momentum change already encodes the impulse. Availability at a pickup alone certifies no delivery.

After settlement a fresh request selects **one** service. A positive acknowledgement enables a powered output $by$ on suppression. Actual sign delivery enables $byz$ on the other request. A distinct paid read then checks the original holder against the written side. One common controller can route the positive output through a swap for each negative included operand. Nominal valid replies, the corresponding single pulse and faithful reread succeed with probability one under either choice. On every held-out word $z$ is fair given $b,y$ at each input. Without another clue an attempted sign act from those operands alone succeeds at most half the time, even with a randomized encoding. A guess earns no delivery credit. With no sign route a required sign reply fails and release is inhibited. This is loss of a service, with no evidence that two individually working options conflict.

**Paired interventions at equal load.** Exchange the delivered rails of $b$ or $y$, or of $z$ when requested, keeping other inputs fixed. Each reverses the enabled pulse. A suppressed sign swap has no effect. Changing both request copies at $z=-1$ reverses the nominal pulse. A fixed received command screens a change of upstream intent. Trapping the live side leaves the holder blank absent a supplier. Divert a required operand or acknowledgement and release is inhibited. After handoff, swapping only the holder reverses its reread and leaves the pulse fixed. Erasing it loses the read unless a charged reserve restores it. Restoration need not preserve continuous readability. Retained $b,y,byz$ recover $z$ even after erasing its slot. Any surviving helper or recovery revealing it throughout restores the fine test. Partial recovery requires its actual refined rows including failures.

**Disturbance and substitutes.** Keep the copy pulse but dump the probe unread. At a fixed word the pooled optical law is unchanged. A separate matched impulse with the same distribution, applied once with balanced reaction and carried through **both** returns, also gives that law. Supply a replacement side with probability $q=(1+D\delta)/2$ of plus, independently of the actual side, kick, $h$ and gap at fixed input. It matches rates and preserves the corresponding digital rows even under side feedback. Paired sides disagree with probability $2q(1-q)$. Exact substitution would require an earlier source for that very side and a paid timely route.

Delivering the actual matched impulse sign reproduces the fine law. An independent fair sign gives the coarse optical coefficients in each reported group, hence a fit by duplicating the coarse blocks. This substitute misses the true sign on half the starts. It cannot stand in for a verified read. With all optical marking and copying off and matched dummy loads, the side sham is fair and $\Delta_w=0$, giving $\mathrm{TV}=|\cos\phi|/2$ throughout. Equal arm vectors and identity returns fit this unmarked calibration. These controls distinguish an impulse from its later report and a response to a supplied word from a response to the original source.

**Time and cost.** One conditional padded clock in units of the original slot keeps mark and copy at 1–2 and 2–3. Require framed side departure by 3.125, release from the holder at 3.375, timely return to the stop and second departure at 3.75. With the supplied hop allowance $9/64$ and formation and decoding $4/64$ each, outward receipt takes at most $13/64$ after departure, leaving $3/64$ for release. An extra full formatter can already miss this cut. Return, decode and formation take at most $17/64$ before the second launch. Require buffered storage and the following common deadlines on all arms, bypasses, controls and requests.

| Cut | Required service under load |
|---|---|
| 4.125, 6.375 | Independent commands with at most $17/64$ to reach both switches before 4.75, 6.75 respectively. |
| 5–6, 7–8 | Two return windows with matched bypass delays. Restore order by 6.25 and 8.25. Recombine only at the latter. |
| 8.25–9 | Expose through 8.75. Settle locally by 9 and forward the port and buffered side. |
| 9.125–9.75 | Dispatch request to gate and actuator log at 9.125. Gate at 9.4375 with reply decoded by 9.75. |
| 10.25–12 | Release enabled pulse at 10.25 with receipt by $10.25+13/64$. Launch reread at 10.625, hold through 11, clear and replenish by 12. |

Reserve commands to both switches in each slot, extra optical travel or storage with phase matching, the additional loaded pulse, capture and support, power, buffers, copies, delays, actuator, dummy terminations, rejected stock, traps, reset and replacement on every branch. Match disposal and power at both ends, including unused alternatives. Allow marker excursions up to $1+3D$ in position units. No timing or hardware margin is inherited. For example the earlier illustrative 24 framed leads and 112 reserved words would require four further single-use setting leads at four words each in the same layout. That exhausts 128 words before any extra clock or buffer. Equal loads, sufficient capacity and timely reset are unverified. A bypass through a spare rail, validity, timing, support, gap, selector, phase label or reset changes the comparison. The ideal sign and side splits have no uniform analog margin.

**All attempts.** Count absent, wrong, late, malformed, repeated or inconsistent writes, requests, replies, acts and reads, plus misses, double hits, overload, residual traffic and failed clearing. Detected faults inhibit pending release. Later failure cannot recall a pulse. Failed reset prevents reuse. These faults have zero nominal mass on full packets in the supplied ideal service, with null ties still failing startwise. No measured fault distribution is supplied. Keep silent misses as failures where a hit is required. With an occupancy flag disabling an empty input the holder is blank. Removing only the light while armed still writes a false side on every nominal start and gives no hit or act. Blocking one balanced arm instead leaves half the dose and miss probability $1/2$. Neither control belongs to the full-packet instrument test.

## 7. What follows physically?

The positive model samples the common start and propagates both classical fields, displacement, recoil, support, detector and reader. Probabilities add over disjoint complete starts. It needs neither exclusive-arm transfer nor a coherent representation. The obstruction is specific to stable records, the prescribed preparation dependence, neutral bypass, path-only control and the fixed readout. The derived inequality uses just shared inner products and the calibration. It does not establish that nature must enforce that interface.

In the [Feynman benchmark](https://doi.org/10.1103/RevModPhys.20.367) one multiplies segment amplitudes and sums over complete intermediate configurations $\xi$ including apparatus, observer memory and environment,

$$
 K_{21}(f,i)=\sum_\xi K_2(f,\xi)K_1(\xi,i),\qquad
 p(B)=\sum_{f\in B}\left|\sum_i K_{21}(f,i)\psi_i\right|^2 .
$$

Alternatives reaching the same complete output add before squaring. Orthogonal final channels contribute probabilities. Inserting a complete identity preserves given products. Reusing a physical contact constrains which products can exist. The supplied phase rotations and uniform thresholds explain neither the relative action phase $(S_1-S_2)/\hbar$, the measure and normalization of intermediate sums, the composition rules nor Born selection (#1059). A fixed half gap would already give doubles on the single arms.

The [prior guide](https://github.com/amaybaum/incompleteness/issues/1958) distinguishes cancellation and common effects on other menus (#1964, #1968, #1970), calibrated answer assignments (#1950) and diagonal observations leaving coherence undetermined. None gives this repeated interaction. The [reciprocal shift and helper reads](https://github.com/amaybaum/incompleteness/pull/1978) have their own positive realization. Stored slots and separately assigned predictions in the nonlinear reader comparisons supply no physical delivery here. The binary rule above uses a common finite view and valid enables. A mathematical decoder alone cannot realize its contacts.

**First unsupported link.** A common forward source for this joint preparation and independently timed choices is missing. Next come the repeated loaded transfer, isolation and paid access under one finite budget. Local optical calibration and the coherent comparison are additional assumptions. No step needs a finite total state, inverse microscopic dynamics or general microscopic linearity. Continuous preparations and merging at sinks are allowed. Linear maps enter the benchmark. The observer's finite records and deadlines remain essential to the stated service.

This paper comparison under #914 and #1723 stops at that conditional verdict. It establishes no intrinsic feedback limit, complete operational qubit, physically necessary or proper quantum regime, or departure from the full matched quantum set after uncertainty. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved.

[contact]: https://github.com/amaybaum/incompleteness/blob/4bc3d6e7dc8b511ae3d831b389554a940111cd6b/verification/programmes/oi-qm/reconstruction/measurement-recoil-914/CONTACT.md#L1
[hist]: https://github.com/amaybaum/incompleteness/blob/4bc3d6e7dc8b511ae3d831b389554a940111cd6b/verification/programmes/oi-qm/reconstruction/measurement-recoil-914/HISTORIES.md#L1
