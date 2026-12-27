# How much interference can a later report reveal?

**[Goal link (§A.47)](SCOPE.md).** For #914 row 20, does the report usable for a later act also constrain a common quantum description and the accuracy of ordinary addition over arms?

Reading the probe momentum sign can reveal a large discrepancy in a port record already settled. The discrepancy bounds how accurately an observer could predict that sign from the report. Two tests give different answers. One asks for additive arm probabilities. The other permits coherent addition and asks for the same return interaction in both orientations. The uniform stock with sign delivery passes the second test and fails the first.

This is a conditional paper calculation. Use the [contact and access conditions](CONTACT.md). The [earlier forward law](../marker-reuse-914/FORWARD.md), [overlap test](../marker-reuse-914/RESULT.md) and [history controls](../marker-reuse-914/HISTORIES.md) concern a separate sign line. Here the sign is taken at the probe stop. We check the tests at the actual resolution and give the extension to unequal report masses.

## 1. A joint law before any grouping

Write $b=\pm1$ for the recorded probe side, $y=\pm1$ for the port, $h=GP=\pm\pi/4$ equally and $t=GHp$ for the copying impulse variable with law $F$. The marker receives $-Hp$. Let $z=Z(t)$ be the sign of $p$, taking zero positive. Put $D=GJ/(2A)$ and $\delta=(I_R-I_L)/J$. In the unsaturated range $a+HGJ/2<HA$, integrating the split at $X=-x/H-GJ\delta/2$ gives $\Pr(b)=(1+bD\delta)/2$. With the supplied independent positions this leaves $h,t$ and the detector gap $U$ independent of $b$. Full single arms L and R have $\delta=-1,+1$. Balanced full packets have $\delta=0$ and relative phase $\phi$.

**Which reports qualify?** Let $r=(b,w)$ include a finite word $W$ fixed before optical selection, even if read later. Use one conditional law $k_b(w\mid t)$ across preparations and settings, including any missing or invalid word at that cut. Require the stated independent $h,U$ laws to survive conditioning on $(b,t,W)$. Reading the word must preserve the optical response. Only $b$ goes to the selector. A correctly retained $z$ qualifies under the ideal pickup assumptions. An act-dependent estimate reconstructed after seeing $y$ needs independent evidence of an earlier record before it can play this role. Taking $W=y$ itself would already lose the fair single-arm port split at fixed record.

For each positive cell define

$$
m_r=\tfrac12\int k_b(w\mid t)\,dF(t),\qquad
\gamma_r=\frac{\int e^{it}k_b(w\mid t)\,dF(t)}{2m_r}.
$$

The full single-arm masses are $q_{Lr}=m_r(1-bD)$ and $q_{Rr}=m_r(1+bD)$. The balanced mass is $m_r$, also the fair single-arm average. The $m_r$ sum to one and to $1/2$ at each $b$. A zero mass gives zero throughout. No conditional moment is needed there.

Bypass, straight and exchanged return ($0,S,E$) add relative phases $h,2h-t,t$ respectively. The copying reaction makes the second shift $h-t$, with its sign reversed on exchange. For balanced packets the normalized port doses are $d_y=(1+y\cos(\phi+\Delta))/2$ at added phase $\Delta$. Each full single arm gives $d_y=1/2$. With uniform $U$ and opposed gaps $U,1-U$, the two hit intervals have lengths $d_+,d_-$. Any intersection is a null double hit counted as failure. A hit at $y$ by exposure fraction $v$ has mass $v d_y$ at fixed doses. Thus the hit time alone adds the same conditional uniform law. Since $\mathbb E e^{2ih}=0$, the raw probabilities are

$$
\begin{aligned}
(C_{r0},C_{rS},C_{rE})&=(1/\sqrt2,0,\gamma_r),\qquad c_{rs}=m_r C_{rs},\\
p_j(r,y\mid s)&=q_{jr}/2\quad(j=L,R),\\
p_\phi(r,y\mid s)&=\tfrac12\left[m_r+y\operatorname{Re}(e^{i\phi} c_{rs})\right].
\end{aligned}
$$

These are unconditioned on a successful act. Summing over ports restores the same record prefix under every program. Summing over any report group adds its masses and its complex coefficients. Each fair antipodal pair $(0,\pi)$ or $(\pi/2,3\pi/2)$ gives $m_r/2$ at each port, exactly the fair single-arm mixture.

**Through clearance.** Keep every digital distinction accessible to the designated reader under the chosen policy. For input $i$, program law $p(s\mid b)$, request law $\mathcal Q$ on the allowed prefix and digital trace law $\mathcal R$, the joint mass before summing hidden words is

$$
p_i(r,y\mid s)\,p(s\mid b)\,\mathcal Q(a_{\rm req}\mid b,s,y)\,
\mathcal R(\ell\mid r,s,y,a_{\rm req}).
$$

Here $\ell$ includes delivery or acknowledgement, validity, timing and cost classes, swaps, diversion, the powered side or silence, paid reread and reset status. Its conditional law must be common given these rows and the intervention. The fixed independent choices use constant choice weights. Feedback uses the actual earlier view. The program weights sum to one at the common record prefix. Each later conditional law sums to one, including failures. This yields one normalized joint law and preserves the three mixture equalities under feedback, stopping and conditioning on any positive prefix.

With early carrier return the nominal sign request gives $(b,z,y)$ and act $byz$. Suppression gives $(b,y)$, acknowledgement and act $by$. In the delayed live booking with no sign departure, a sign request keeps the missing report and inhibited act with their full mass. It uses the coarse optical rows. The stipulated nondestructive reread returns the same word. A changed or absent required read counts as a fault. These statements use the stipulated digital isolation and loads. A fault or a cost trace correlated with hidden variables outside these rows requires its own joint law. No ties, failed deliveries or failed resets are discarded. Null ties still obstruct startwise perfection.

## 2. Individual effects and one shared return

Supply only $|L\rangle,|R\rangle$ and $(|L\rangle+e^{i\phi}|R\rangle)/\sqrt2$ as preparation-dependent quantum inputs, with common ready auxiliaries. Test the full-packet table at each fixed stock. For the port difference $d_{rs}(\phi)=p_\phi(r,+\mid s)-p_\phi(r,-\mid s)$, the quadratures give $c_{rs}=d_{rs}(0)-i d_{rs}(\pi/2)$. The opposite phases give the negatives. Single arms and these two quadratures fix the only candidate effects,

$$
H^s_{r,y}=\tfrac12\begin{pmatrix}q_{Lr}&y c_{rs}\\y\overline{c_{rs}}&q_{Rr}\end{pmatrix}.
$$

Their port sums are the common diagonal record effects, summing to identity. Direct evaluation recovers the raw law. The diagonal entries are nonnegative, so positivity is equivalent by the determinant to $|c_{rs}|\le m_r\rho$, with $\rho=\sqrt{1-D^2}$. Bypass needs $D^2\le1/2$, S passes, and E needs $|\gamma_r|\le\rho$ throughout.

**Necessity for sharing.** Require a path-preserving first instrument with stable record, neutral bypass, the common sum and difference measurement after restoring path order, and one pair of return isometries $V_L,V_R$ controlled only by the path at contact on the surviving memory. Include arbitrary hidden quantum memory and discarded systems in a purification. The swaps act on paths alone. No orientation tag or preparation leak is available. At record $r$ let the arm memory vectors $u,v$ have squared norms $q_{Lr},q_{Rr}$. With inner products linear in the second argument, expansion of the port squares gives

$$
(c_{r0},c_{rS},c_{rE})=
(\langle u,v\rangle,\langle V_Lu,V_Rv\rangle,\langle V_Ru,V_Lv\rangle).
$$

Normalize $u,v$ and set $(e,f,g,k)=(V_L\hat u,V_R\hat v,V_L\hat v,V_R\hat u)$. Dividing by $m_r\rho$ gives

$$
e\perp f,\qquad \langle e,g\rangle=\langle k,f\rangle=\alpha=1/(\sqrt2\rho),
\qquad\langle k,g\rangle=\gamma_r/\rho.
$$

Given a passing bypass, put $\lambda=\sqrt{1-\alpha^2}$. Then $x=|\langle k,e\rangle|\le\lambda$ by orthogonality. Splitting along $e$ and applying Cauchy–Schwarz bounds $|\langle k,g\rangle|$ by $\alpha x+\lambda\sqrt{1-x^2}$. This increases up to $x=\alpha\ge\lambda$. Thus every positive cell must satisfy

$$
|\gamma_r|\le 2\rho\alpha\lambda
=L,\qquad L=\sqrt{\frac{1-2D^2}{1-D^2}}.
$$

**Sufficiency at this resolution.** For orthonormal $e,f$ take $g=\alpha e+\lambda\zeta f$ and $k=\lambda\overline\eta e+\alpha f$. Unit phasors $\eta,\zeta$ give $\langle k,g\rangle=\alpha\lambda(\eta+\zeta)$ anywhere in the allowed disk by symmetric angles about the desired direction. At $\lambda=0$ only zero is needed. Set $(\hat u,\hat v)=(e,g)$ and $V_L=I$. Map $(e,g)$ to $(k,f)$ by $V_R$. Their Gram matrices agree, so every combination has its norm preserved, including zero combinations. Complete bases to extend the isometry.

For each input path keep that path and sum its normalized vectors over orthogonal record blocks with coefficients $\sqrt{q_{jr}}$. The two columns are orthonormal. Take the same late maps by direct sum over blocks. Copy orthogonal labels for the declared deliveries, summing over them on suppression.

Even a ready variable correlated with the report can be accommodated at this resolution. Draw a pair of words $(w_+,w_-)$ before the input with law $\int k_+(w_+\mid t)k_-(w_-\mid t)\,dF(t)$. For each $b$ use only block $(b,w_b)$ with arm coefficient $\sqrt{(1+bD\delta_j)/2}$, where $\delta_L=-1,\delta_R=1$. Averaging restores each $q_{jr}$ and $c_{rs}$ since $w_b=w$ has probability $2m_r$. The sign case has $w_+=w_-=z$. An external copy may stay isolated while an internal label controls the first map.

A single fine construction covers all its digital coarsenings. Consistency of separately fitted coarsenings does not imply a joint construction. If a return receives an orientation tag, each orientation can choose its own two output unit vectors with the required normalized overlap and extend the one input per path by basis completion. Individual tests then suffice with a passing bypass.

These are representation results. They impose no pointwise quantum fit at each unobserved value of $t$ and supply no physical pickup or controlled memory. A readable further label demands its own test, even when accessible only after port settlement.

## 3. Calibration and withheld predictions

Use $D^2=369/994$, $a=HA/6$, so the split is interior, $\rho=25/\sqrt{994}$ and $L=16/25$. Both supplied stocks are even with support $[-\pi,\pi]$. Write $C=\mathbb E\cos t$ and $K=\mathbb E|\sin t|$. The sign-resolved moments are $C+izK$, each with $m_{b,z}=1/4$. Summing gives $\gamma_b=C$ and $m_b=1/2$.

| Stock | $C$ | $K$ | Shared with $b$ | Shared with $(b,z)$ |
|---|---:|---:|---|---|
| Mixed | $1/16$ | $1/\pi+3\sqrt3/16$ | Yes | No |
| Uniform | $0$ | $2/\pi$ | Yes | Yes |

The uniform positive half gives $\int_0^\pi e^{it}\,dt/\pi=2i/\pi$. For the mixed positive half take half that integral plus $e^{i\pi}/8+3e^{i\pi/3}/8$. In the discrete part $|t|/\pi$ has mean $1/4+(3/4)/3=1/2$ and second moment $1/4+(3/4)/9=1/3$, matching uniform. Conditional means and variances agree. Yet $2/\pi<16/25<1/\pi+3\sqrt3/16<0.65$ by $3.14<\pi<22/7$ and $1.732<\sqrt3<1.74$. Both fine magnitudes are below $0.7<\rho$. Every individual nominal test passes.

Consequently the early mixed menu fails sharing when the sign can be requested across the full table, even when one request would suppress it. A genuinely coarse menu passes. Delay alone leaves the optical law at each fixed resolution unchanged. It can remove a delivery. Recovery revealing the sign throughout on the unchanged histories restores the fine test. Selective recovery requires the actual refined rows including its failures. Changing only the early stock to uniform permits a single fine fit.

**No refit.** At $\pi/4$ the predicted difference is $(\operatorname{Re}c_{rs}-\operatorname{Im}c_{rs})/\sqrt2$, also obtained from the contact cosine. The reserved rule takes S for $b=+$, E for $b=-$, bypass for blank, with the original masses. The single-arm ports stay fair. In the balanced E sign cells the conditional port mean is $C\cos\phi-zK\sin\phi$. The S mean vanishes. Hence under this rule

$$
\mathbb E y=C\cos\phi/2,\qquad
\mathbb E(by)=-C\cos\phi/2,\qquad
\mathbb E(byz)=K\sin\phi/2.
$$

At $\pi/4$ the valid early act means are $-C/(2\sqrt2)$ and $K/(2\sqrt2)$. An inhibited act earns no such attribution. These predictions follow from the raw law even where the joint return representation fails.

## 4. Ordinary addition across the complete digital law

Fix a policy, including both choices on their actual prefixes. Compare each balanced law with a fair mixture of full single arms under that same policy. This tests an exclusive-arm explanation **if** the single-arm preparations, weights and response laws transfer. Blocking a half packet changes the preparation. Ordinary probabilities on complete trajectories carrying both classical fields already reproduce the supplied model.

For a retained cell the signed mass excess over the mixture is

$$
\Delta_{r,y,s}=\tfrac y2\operatorname{Re}(e^{i\phi}c_{rs}).
$$

Multiply by the program weight and the subsequent common conditional trace probabilities, then sum over all rows in the event. Vanishing of this sum is necessary and sufficient for agreement on that event. Agreement on every retained atom suffices for all further digital processing by common kernels. Summing over ports cancels the excess. Grouping by $b$ alone at fixed program leaves the same conditional contrast as pooling $b$. For uniform E, grouping further by $z$ exposes opposite contrasts $-2z\sin\phi/\pi$. At $\pi/2$ the event $yz=-1$ has probability $(1+K)/2$ against $1/2$ for either stock on E. The two sign groups each have mass $1/2$ and restore the original unsorted law when pooled. The read changes which groups can be formed. It leaves the earlier hit intact.

For either fixed request, total variation (TV), half the sum of absolute differences, on the full nominal transcript is

$$
\mathrm{TV}=\tfrac12\sum_{r,s} m_r\,p(s\mid b)\,
\left|\operatorname{Re}(e^{i\phi}C_{rs})\right|.
$$

Use $r=b$ on suppression or missing delivery with no residual sign access, $r=(b,z)$ on delivery. The transcript retains the indicated records, program and port. Later common kernels have total mass one on each such row, so equality holds through clearance, including a paid repeat read. Logs of $b,y,byz$ already reveal $z$. Forgetting only the sign field then leaves the fine test in force. A final view losing earlier records can have smaller TV. For a randomized request on the permitted prefix, split each $(b,s,y)$ by its logged request probabilities before taking the absolute sums, using the applicable resolution on each branch. This lies between the coarse and fine results by the triangle inequality.

### Exact distances

| Policy and resolution | $0,\pi$ | $\pi/2,3\pi/2$ | $\pi/4$ | Worst |
|---|---:|---:|---:|---:|
| Bypass, either | $1/(2\sqrt2)$ | $0$ | $1/4$ | $1/(2\sqrt2)$ |
| S, either | $0$ | $0$ | $0$ | $0$ |
| E, coarse | $C/2$ | $0$ | $C/(2\sqrt2)$ | $C/2$ |
| E, fine | $C/2$ | $K/2$ | $K/(2\sqrt2)$ | $K/2$ |
| Reserved feedback, coarse | $C/4$ | $0$ | $C/(4\sqrt2)$ | $C/4$ |
| Reserved feedback, fine | $C/4$ | $K/4$ | $K/(4\sqrt2)$ | $K/4$ |

Indeed E gives $|C\cos\phi|/2$ coarse and $\max(|C\cos\phi|,|K\sin\phi|)/2$ fine by averaging the two absolute contrasts. Feedback keeps E on half the balanced mass. For both requests in each of the three configurations the whole program menu has worst TV $1/(2\sqrt2)$, attained on bypass. The E worst is $1/32$ for coarse mixed, $(1/\pi+3\sqrt3/16)/2$ for delivered mixed, zero for coarse uniform and $1/\pi$ for delivered uniform. The delayed missing reply uses coarse mixed. In these fixed rows every positive entry exceeds the $0.01$ design threshold, even $1/(64\sqrt2)$ for coarse mixed feedback at $\pi/4$. Thus the zeros describe both exact and threshold agreement here. Randomization can dilute a discrepancy.

S admits addition throughout the stated digital continuations. Uniform E does too while only coarse records can be used. A subsequent sign read defeats this last conclusion at quadrature. Recovery from an earlier copy has the same consequence if it restores the sign on the unchanged optical history.

For the paid repeat of the marker copy, append $b'=b$ to each row. Restoration from the reserve before rereading gives this same pair even if continuous readability failed. A swap after handoff gives $b'=-b$. Erasure without restoration gives a missing read. With earlier words retained these are common operations on both compared laws and leave TV unchanged. They give no independent second sample. No coherent undo after absorption or new booking is included.

**Link to prediction.** For any qualified report and $|t|\le\pi$, let a randomized report-only guess $\hat z$ have error $\epsilon$ under the balanced law, with fresh randomness independent of $t$ given $r$. Write $G_W=\max_r|\gamma_r|$ over positive cells. For the $(r,y)$ transcript on E and its common digital extensions,

$$
K-2\epsilon
\le \mathbb E[\hat z\sin t]
\le 2\mathrm{TV}_E(\pi/2)
=\sum_r m_r|\operatorname{Im}\gamma_r|
\le\min(K,\sqrt{G_W^2-C^2}).
$$

The first expectation equals $K-2\mathbb E[|\sin t|\mathbf1_{\hat z\ne z}]$. The next bound conditions on the report. The sum is at most $K$ by the triangle inequality. It is also the imaginary part of the average after reflecting every lower-half-plane moment into the upper half-plane. That average has real part $C$ and modulus at most $G_W$. Additional traces beyond common processing can increase TV, preserving the lower bound by projection.

Thus even without requiring a quantum fit, $0.01$ additive accuracy at that setting requires report error at least $K/2-0.01$. For transfer to a worst-input act error, the fair mixture of the two full arms has the same joint $(t,r)$ law by the common kernel. When neither arm offers extra predictive gain the optimal report guess on that mixture is common to both, since the arm factors cancel given $r$. Its error bounds the worst act error from below as in the [prediction reduction](BOUND.md). A guess inferred from $y$ on the balanced trial alone cannot justify the inequality.

## 5. Controls and limits of the comparison

* With all contacts off, the balanced contrast is $\cos\phi$, giving TV $|\cos\phi|/2$ in every program. With marking alone the multipliers are $(1/\sqrt2,0,1)$. Use the actual selector input, including bypass on blank. An unread live copy leaves the coarse optical multipliers unchanged. A matched independent kick with the sign tied to that kick gives the same sign contrasts. An independent sign in its place gives the coarse contrasts even after sorting. Supplying $b$ with the same arm rates independently of $h,t,U$ preserves the joint rows, including feedback. A fair sham removes discrimination, setting the effective $D$ of the test to zero. These digital comparisons require the [separate loading and access checks](CONTACT.md).
* A blocked surviving half gives $\delta=\pm1/2$, port masses $1/4$ each and miss mass $1/2$. Its positive-port joint mass at $b$ is $(1\pm bD/2)/8$. Projecting onto a surviving full arm with probability $1/2$ and never clicking otherwise gives $(1\pm bD)/8$. This extension fails. Vacancy, full block and armed false writes have their own flags, with no full-packet projection claimed.
* A direct marker read would change the comparison. At bypass the position event $|X+GJ\delta/2|>A$ has zero balanced mass and $D/2$ on the fair single-arm mixture. At E the final marker position returns to $X$. Consider $a/H<X<GJ/2-a/H$ **and** $b=-1$. On this interval the split is positive on balanced starts and R, negative on L. The event therefore has zero balanced mass and $(D-1/3)/4$ on the mixture. Even the coarse uniform E agreement would fail with this refinement.
* Reading $GP_1=h-t>3\pi/4$ forces $h=\pi/4$ on a positive cell for either stock. Independence from $b$ at fixed input keeps the arm ratios, yet the bypass coefficient now has modulus $m_r>m_r\rho$. Reading the mixed stock's atom $|t|=\pi$ gives exchange moment $-1$. Both fail individual positivity. Reading the gap along with hit time and port recovers the dose, distinguishing single arms from balanced bypass at phase zero. Fixed half gaps double on full single arms. These are isolation and calibration checks. Additional reads would require independently qualified routes.

## 6. What the histories calculation supplies

With the given positive initial law, a classical trajectory has a definite record under each applied intervention. Probabilities are masses of preimages of record events. This allows continuous total state and merging at absorption. Neither exact recurrence nor an inverse update is used. The arm exchange is forward routing. Conditions on vectors assigned to possible answers, such as [OldA and BLink](../history-origin-914/Reduction.lean#L367-L375), supply no identification of those assignments with trajectories.

In the Feynman benchmark, a complete intermediate basis $\xi$ includes system, marker, apparatus, observer memory and environment. Along a sequence amplitudes multiply. Contributions to a common complete channel add coherently,

$$
K_{21}(f,i)=\sum_\xi K_2(f,\xi)K_1(\xi,i),\qquad
p(B)=\sum_{f\in B}\left|\sum_i K_{21}(f,i)\psi_i\right|^2 .
$$

The last sum over orthogonal output channels uses the squared-amplitude rule. A continuous resolution needs its measure. For a successful realization above, isometry normalizes the full output, and inserting further complete identities preserves a given product. The balanced alternatives at one port contribute $u_s/2$ and $ye^{i\phi}v_s/2$ from the two arm memories. Their cross inner product is $ye^{i\phi}c_{rs}/4$. Twice its real part gives the signed excess in section 4. Bypass at quadrature shows why a zero real excess need not imply complex cancellation.

The optical rotations and recombiner supply field phases and addition. The uniform gaps supply the energy-to-event law. On a balanced trajectory during marking the two terms $I_j\dot\theta_j$ cancel, $\dot X=0$ and the interaction energy vanishes, even with relative phase advance $h$. During copying $p\dot x$ cancels the interaction energy in the drift-free action. This single trajectory supplies no relative action $(S_1-S_2)/\hbar$ for alternative histories. Short-time kernels, their measure and normalization in a subdivision limit, coherent summation over all intermediate states and Born selection remain benchmark inputs or unresolved physical steps.

General microscopic linearity is unnecessary for the probability comparisons. Two [nonlinear controls](../marker-reuse-914/HISTORIES.md#5-sensitivity-to-local-calibration) show where the local calibration matters.

* Put $s_0=\pi/4$. The odd marking response $f(v)=v$ up to magnitude $s_0$, continued for $v>s_0$ by $s_0+\tanh(v-s_0)$, preserves the initial rotations and derivatives. For either stock here the exchange phase becomes $h-f(h-t)$. Its magnitude is at most $|t|$ since $f(h)=h$ and $0<f'\le1$, strictly less on intervals crossing the saturation range. Hence its phase-zero cosine average increases.
* At recombination replace normalized energy difference $w$ by $w+\eta w(w^2-1)(w^2-1/2)$ for $\eta=1/4$, keeping the sum. The derivative $1+\eta(5w^4-9w^2/2+1/2)$ is positive and the endpoints, zero and $\pm1/\sqrt2$ are fixed. This preserves single-arm and bypass checks. At uniform E with $z=+$, put $w=\cos u$, $u=\phi+t$. Averaging the added $\eta(\cos5u-\cos3u)/16$ over the positive half gives $\eta(\sin(3\phi)/3-\sin(5\phi)/5)/(8\pi)$. Its values at $0,\pi/2$ predict a first-harmonic change $-\eta/(15\sqrt2\pi)$ at $\pi/4$. Direct substitution gives the opposite sign.

**Disposition.** The inequalities and counterchecks are analytical implications of specified laws. The first unresolved physical input under #914 is a common forward preparation realizing the sampling, loaded transfers and access boundary. Mechanical calibration, isolation and the stated conditional event probabilities need independent physical justification and comparison with measured raw histories, including faults. No empirical error margin is established here. The tests decide one additive arm model and one shared quantum interface. The complete operational qubit, composition beyond this menu, a physical boundary of the quantum regime and departures from the full matched quantum set remain open.
