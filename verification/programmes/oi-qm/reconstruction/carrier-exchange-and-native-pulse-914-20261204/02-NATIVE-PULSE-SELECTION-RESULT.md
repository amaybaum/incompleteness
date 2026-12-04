# A native two-port feeder passes on its donor law and selects none

On the fixed side-six update over $\mathbb F_3$, a two-port additive feeder next to the read site has the exact two-read responses $(L,L)$ and $(M,-M)$, which span the pair space. At a fixed trigger, for a donor law that does not depend on the preparation, the record law is common across the twelve point preparations exactly when the donor pair $(L,M)$ is uniform on $\mathbb F_3^2$. A donor law that depends on the signal, as under feedback, can produce a common law, including a nonuniform one. Addition carries the donor law to the record unchanged, up to a translation by the signal. The common law is inherited from the donor weights, and nothing in the fixed update supplies those weights. Reusing the carrier at the next period returns the opposite donor term and reveals the signal exactly. A clocked classical scan gives a common frequency table, and an aliased schedule gives back the inherited phase. [Accepted plan](./02-NATIVE-PULSE-SELECTION-PLAN.md) · [Exact checks](./check_native_pulse_selection.py)

**Goal link (§A.47).** #1059(b): decide whether two physical feeds entering one native update select a common, nondegenerate, failure-inclusive record law at two fixed reads across different signal preparations, or only pass on a law supplied with the feeds.

Every exact statement below is recomputed by integer arithmetic mod 3 and exact rational laws in `python3 verification/programmes/oi-qm/reconstruction/carrier-exchange-and-native-pulse-914-20261204/check_native_pulse_selection.py`. At `08fbf267` all 38 checks pass and the script exits with status 0. Altering one feed sign makes four checks fail, and the script then exits with status 1.

## Update, signal and the two preparations

The sites form $(\mathbb Z/6)^3$. $A$ is the sum over the six nearest neighbours. The update is $F(x,y)=(Ax-y,x)$ with $x=u_0$ and $y=u_{-1}$. This is the coefficient-one member of the rule class of SM §4.1, as in the reviewed two-read family. The script checks $F^{-1}(v,z)=(z,Az-v)$ on random states and checks that $A$ is symmetric. [SM §4.1][sm] · [Native two-read family][native]

For any $f:\mathbb Z/6\to\mathbb F_3$ the field

$$u_t(i)=(-1)^{i_2}f(i_1-t)$$

solves the update. The two axis-2 neighbours contribute $-2(-1)^{i_2}f(i_1-t)$ and the two axis-3 neighbours contribute $+2(-1)^{i_2}f(i_1-t)$, so the transverse terms cancel. The axis-1 terms give $u_{t+1}(i)=(-1)^{i_2}[f(i_1-t+1)+f(i_1-t-1)-f(i_1-t+1)]=(-1)^{i_2}f(i_1-t-1)$. This is checked on all six basis profiles for $t=1,\dots,7$, and by linearity it holds for every $f$. The reads at the origin are $Y=(u_1(0),u_2(0))=(f(5),f(4))$.

A preparation puts a positive pulse at offset $a$ and a negative pulse at $a+s$, with $s=2$ or $3$. This gives twelve point preparations, and none of them has both reads nonzero. At the matched offset $a=3$, separation 2 reads $(-1,0)$ and separation 3 reads $(0,0)$. At $a=2$ they read $(0,-1)$ and $(-1,0)$. Without a feed, these matched pairs therefore have record laws at total variation 1.

## Port responses, live and blocked

The port $p=(1,0,0)$ receives $L$ on slice 0 and $-L$ on slice $-1$. The port $q=(-1,0,0)$ receives $M$ on both. Then $u_1(0)=L+M$. Write $e_p$ for the unit field at $p$. The second read uses $(A^2e_p)(0)=0$, which holds because the side-six torus is bipartite and $p$ is a neighbour of the origin. Hence

$$u_2(0)=L\bigl[(A^2e_p)(0)+(Ae_p)(0)\bigr]+M\bigl[(A^2e_q)(0)-(Ae_q)(0)\bigr]=L-M .$$

At tick 1 the $L$ feed already occupies seven sites. The routes outside the port therefore exist, but they reach the origin only after tick 2. A direct simulation of the whole lattice, over all twelve preparations and all nine donor pairs, gives

$$R=Y+D,\qquad D=(L+M,\;L-M)=B(L,M)^{\mathsf T},\qquad B=\begin{pmatrix}1&1\\1&-1\end{pmatrix},\quad \det B\equiv1 \pmod 3 .$$

With both ports live, the two response directions span $\mathbb F_3^2$. With $q$ blocked, $D=(L,L)$ lies on a line. Under a uniform $L$, the $a=3$ preparations then give records on disjoint cosets of that line, at total variation 1. A feed that arrives one tick late, added to $(u_1,u_0)$, has response $(0,L+M)$ and leaves the first read equal to $Y_1$.

## Fixed-trigger law and its Fourier control

Write $\omega=e^{2\pi i/3}$, $\hat P(k)=\mathbb E\,\omega^{k\cdot R}$ for $k\in\mathbb F_3^2$, and $\hat\nu_L,\hat\nu_M$ for the donor characteristic functions. Suppose $(L,M)$ is independent of $Y$ given the prior evidence. Then

$$\hat P_R(k)=\hat P_Y(k)\,\hat P_D(k),\qquad \hat P_D(k)=\hat\lambda(B^{\mathsf T}k),$$

where $\lambda$ is the joint donor law. For independent donors, $\hat P_D(k)=\hat\nu_L(k_1+k_2)\,\hat\nu_M(k_1-k_2)$.

**Algebraic control.** Let $L$ and $M$ be independent and uniform. For $k\neq0$ the pair $(k_1+k_2,k_1-k_2)$ is nonzero, so a factor vanishes. Every nonconstant mode of $D$ is then zero, and $R$ is uniform on $\mathbb F_3^2$ for every incoming signal law. The script checks this exactly for all twelve point preparations and for the uniform-offset mixture.

**Necessity.** At a point preparation $y$ the record law is the translate $\delta_y*P_D$. The reads of the twelve preparations include $(\pm1,0)$ and $(0,\pm1)$, which generate $\mathbb F_3^2$. A common record law across them therefore forces $P_D$ to be translation invariant, which means uniform. Because $B$ is invertible, this is the same as a uniform joint donor law $\lambda$, that is, uniform marginals and mutual independence. The script confirms the equivalence on 200 random donor laws.

**Comparisons at the $a=3$ pair unless stated.**

| Donor law | TV between preparations |
| --- | ---: |
| $L,M$ independent uniform | $0$ |
| $L\sim(1/2,1/4,1/4)$ on $(0,1,2)$, $M$ uniform | $1/4$ |
| both $\sim(1/2,1/4,1/4)$, independent | $5/16$ |
| shared $L=M$ uniform | $0$ ($a=3$), $1$ ($a=2$) |
| anti-shared $M=-L$ uniform | $1$ |
| $q$ blocked, $L$ uniform | $1$ |

A shared donor puts $D=(-L,0)$ on one line and passes $Y_2$ unchanged. Whether two preparations then agree depends on whether they agree in $Y_2$, so the agreement is a property of the preparations and not a selection. When only bounds on the nonconstant modes are available, Parseval and Cauchy–Schwarz give

$$2\,\mathrm{TV}(P_R,P_R')\le\Bigl(\sum_{k\ne0}|\hat P_Y(k)-\hat P_{Y}'(k)|^2|\hat P_D(k)|^2\Bigr)^{1/2}\le2\Bigl(\sum_{k\ne0}|\hat P_D(k)|^2\Bigr)^{1/2}\le 4\sqrt2\,\max_{k\ne0}|\hat P_D(k)|.$$

Since $|\sum_cp_c\omega^c|^2=\sum_cp_c^2-\sum_{c<c'}p_cp_{c'}$ is rational, both inequalities are checked exactly on 56 donor laws and three preparation pairs. In the first nonuniform row, $\sum_{k\ne0}|\hat P_D|^2=1/8$, which bounds TV by $0.354$ against the exact $1/4$. Agreement within such a bound differs from exact equality, and only the uniform joint donor law gives equality.

## Failures in the record law

Give three outcome branches fixed probabilities. Let $e_1$ be a silent loss of the $L$ feed and $e_2$ a silent loss of the $M$ feed. Let $m$ be a missed first read, recorded as a no-value field with the second read retained. Then

$$P=(1-e_1-e_2-m)\,U_9+e_1\,(P_Y*\lambda_{(1,-1)})+e_2\,(P_Y*\lambda_{(1,1)})+m\,(\varnothing\otimes U_3),$$

where $U_n$ is uniform and $\lambda_\ell$ is uniform on the line $\ell$. The loss branches pass the signal modes orthogonal to their line, and they bound the difference between preparations by $e_1+e_2$. At $e_1=1/20$, $e_2=1/50$ and $m=1/10$ the exact TV is $17/300$. A missed read whose probability does not depend on the signal preserves equality. A miss that occurs only on a nonzero signal gives TV $=m$. Failure weights therefore enter as additional donor-like inputs, and equality survives only when they too are independent of the signal. A missing pair, with both feeds lost, gives the shared response $D=0$ and passes $Y$ unchanged, so it too is bounded by its weight. Loss of retention falls under the unsourced record link below.

## One repeat on the actual carrier

Leave the carrier, the donors already in it and the recorder as the first attempt left them, and read again at ticks 7 and 8. The signal has period 6, so it repeats $Y$. The carried feed returns as $(-L,-L)$ and $(-M,M)$, which is exactly $-D$. Hence

$$R'=Y-D,\qquad R+R'=2Y .$$

The two attempts together determine the signal. Their joint record law separates the $a=3$ preparations at total variation 1. Equality is restored by a fresh donor pair that is uniform and independent at the repeat, which is a second supplied input of the same kind. This is an instance of the freshness requirement H-IND, which BSM-1 found to fail no later than recurrence on a closed finite carrier. [BSM-1 §5][bsm5]

## Addition and the donor weights

Two questions are separate. One is whether addition selects a pair law. The other is what selects the donor weights. At any point preparation the record law is a translate of $P_D$, and $P_D$ is the image of $\lambda$ under the bijection $B$. So $H(R\mid Y=y)=H(L,M)$, and every nonuniformity of $\lambda$ reaches the record with unchanged modulus mode by mode. Mixing over the signal can only shrink modes, $|\hat P_R(k)|=|\hat P_Y(k)||\hat P_D(k)|\le|\hat P_D(k)|$, and it does so by an amount set by the incoming signal law. The uniform output is the uniform donor input.

Nothing in the fixed update supplies that input. $F$ is a deterministic linear bijection and the record is a nonconstant linear function of the complete incoming state. A point incoming state gives a point record, and the record law is the pushforward of the incoming law. Over point preparations of the donor lines, no common law exists. The uniform donor marginal is a marginal of the uniform law, which is one of many laws invariant under $F$ [BSM-1 Q-D][pres]. Additive noise selects it only with a fresh supply. The uniform weights of $L$ and $M$, their independence and their conditional independence from the signal and prior record are therefore supplied randomness. The same point holds for the feedback-loading result, in which the controller concentrates outcomes and the incoming ensemble sets the weights. [Feedback and inherited weights][feedback]

The common law $U_9$ has full support and is nondegenerate. A uniform law on nine outcomes can occur as a quantum probability law, for example as a computational-basis measurement of a product of qutrit Fourier states, but nothing here maps the pulse preparations or the feeder to independently specified quantum preparations or instruments. It is also independent of the preparation. In a quantum instrument, a record law that is the same for every state of a system requires every effect to be a multiple of the identity. Over the preparations that differ in the read slots, the record carries no information about the preparation. This is a comparison, not a derived mapping. The property is the perfect secrecy of a uniform additive key over a finite group (Shannon 1949, *Communication Theory of Secrecy Systems*, Bell Syst. Tech. J. 28, 656–715). No Born-law content is shown.

## Classical control: clocked scan and aliased schedule

Without a feed, request read pairs at $(t_j,t_j+1)$. Under the scan $t_j=1+5j$, $j=0,\dots,5$, the phase $-1-5j\equiv j-1\pmod 6$ visits every residue once. All twelve preparations give the same six-attempt table, with one count each of $(+,0)$, $(0,+)$, $(-,0)$ and $(0,-)$ and two counts of $(0,0)$, and every attempt is counted. Under the aliased schedule $t_j=1+6j$ every request lands on the same phase. The table is then six copies of the fixed-trigger read, and the $a=3$ preparations differ. The common table is a cycle average fixed by the clock, so it is a valid classical frequency law and the positive control here. It does not select a law at a fixed trigger, which is where the inherited phase appears. This agrees with the retained-phase comparison. [Retained-phase comparison][phase]

## Verdict

The controls are green: bijectivity, the signal solution and transverse cancellation, full-lattice superposition, the port responses, the uniform-donor Fourier control, the necessity check, the exact Fourier bound with nonzero countercontrols, the failure branches, the repeat, and the scan and alias control. The verdict by link is as follows.

- **Port.** The ideal port responses are exact. They are $(L,L)$ and $(M,-M)$, they span the pair space with both ports live, and they fall to a line when a port is blocked.
- **Timing.** With an ideal fixed trigger and ideal timing, and a donor law that does not depend on the preparation, a common record law across the twelve point preparations holds exactly when the donor pair is uniform on $\mathbb F_3^2$. A signal-dependent donor law can also give a common law; that is feedback, not generation. A one-tick timing slip, a lost feed or a signal-dependent miss breaks it in proportion to its weight.
- **Source.** Addition transmits the donor law and does not select it. **The first unsupported link is the source**: a physical origin for the uniform, jointly independent donor scalars, conditionally independent of the signal and prior record, together with the opposite-sign and same-sign two-slice emissions. The fixed native update does not supply it, and its own carrier reuses the donor term with the opposite sign.
- **Record.** Physical admission stops at the source. The native recorder contact, its readiness and the failure weights remain to be sourced.

**Outcome: negative for this mechanism.** The two-port feeder transfers a probability law from its donor source to the record and selects none, so it is not a route to physical probability selection.

The common law reached under the supplied source is nondegenerate and carries no information about the preparation, and no mapping to a quantum preparation or instrument is derived. BORN-SEL computations C1 and C2 remain deferred. Physical measurement sourcing remains **NOT PASSED**.

[sm]: https://github.com/amaybaum/incompleteness/blob/db2d9208e6c4e0a768879ed51c944a1520a5cd34/papers/SM.md#L224
[native]: https://github.com/amaybaum/incompleteness/blob/db2d9208e6c4e0a768879ed51c944a1520a5cd34/verification/programmes/oi-qm/reconstruction/future-record-and-sign-symmetry-914-20261204/02-PROBABILITY-SELECTION-RESULT.md#exact-family-for-passive-reads
[feedback]: https://github.com/amaybaum/incompleteness/blob/db2d9208e6c4e0a768879ed51c944a1520a5cd34/verification/programmes/oi-qm/reconstruction/coherence-access-and-reservoir-preparation-914-20261204/02-JOINT-PREPARATION-RESULT.md#which-weights-the-apparatus-supplies
[bsm5]: https://github.com/amaybaum/incompleteness/blob/db2d9208e6c4e0a768879ed51c944a1520a5cd34/verification/programmes/oi-qm/reconstruction/born-sel-measure-1059-20261130/REPORT.md#L194-L233
[pres]: https://github.com/amaybaum/incompleteness/blob/db2d9208e6c4e0a768879ed51c944a1520a5cd34/verification/programmes/oi-qm/reconstruction/born-sel-measure-1059-20261130/PRESERVATION.md#L15
[phase]: https://github.com/amaybaum/incompleteness/blob/db2d9208e6c4e0a768879ed51c944a1520a5cd34/verification/programmes/oi-qm/reconstruction/autonomous-extension-914-20261202/2-PREPARATION-LAW-RESULT.md#fixed-two-cross-comparison
