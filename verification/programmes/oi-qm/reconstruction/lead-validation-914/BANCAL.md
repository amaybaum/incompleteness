# 3 continued · When does the finite-speed signalling result apply?

**Goal link (§A.47).** Under H-Bell, could a proposed hidden channel leave ordinary observers unable to signal using their recorded data? A two-wing marginal check cannot decide this question for a four-party composition.

**Source.** J.-D. Bancal, S. Pironio, A. Acín, Y.-C. Liang, V. Scarani and N. Gisin, [*Quantum non-locality based on finite-speed causal influences leads to superluminal signalling*][doi], *Nature Physics* **8**, 867–870 (2012). Figure, appendix and equation locators below use [arXiv:1110.3795v2][paper].

**Decision.** In the paper's class the two required quantum marginals, transferred into the order with $B\sim C$, force signalling that is usable in the stated geometry. For both OI branches the physical transfer stops already at the speed and frame identification. Neither an OI signalling result nor an escape is established.

## Hypotheses on the two branches

Use $x,y,z,w$ for binary settings, $a,b,c,d$ for binary outcomes at $A,B,C,D$, and $c_0$ for ordinary light speed. The order $A<D$ means D is later within A's future $v$-cone. In $R=A<D<(B\sim C)$ the last two events are outside each other's $v$-cones. Assess each row independently.

| Required step | [Reference cubic update][ref] | [Proposed prepared branch][prep] | First inference lost without it |
|---|---|---|---|
| Figs. 1–2, pp. 2–3. Preferred frame or foliation and calibrated $c_0<v<\infty$ for every relevant hidden influence | **Matched** tick order and one-hop bound. **Missing** physical time, distance, preferred-frame map and $c_0$. | **Missing** calibration and uniform physical bound. [Bounded current degree][addresses] allows shortcuts. | No physical $v$-separation criterion. |
| Fig. 3, Apps. C–D. One preparation of four binary instruments, free settings and independent late delays enabling $R$, $A<D<B<C$ and $A<D<C<B$ | **Missing.** The [B1 control][b1] supplies two wings. It cannot represent this four-party schedule. | **Missing.** No [sourced pair operation][source] here supplies the joint preparation, launch and commitment regions or timing choices. | No common experiment with all three orders. |
| App. C, (6)–(8). Complete past screening $BC$ given $AD$ | **Matched conditionally** by [local response reduction][local] if every B–C path is excluded and the conditional past law is independent of their settings. **Missing** for an actual four-party ensemble. | **Missing** support of graph, controls and responses on all starts and the required law. | Conditional locality cannot be inferred. |
| App. D, (9)–(10). Invariance under remote delay and correct connected-order marginals | **Missing** both quantum marginals and the delay operations. A local cone would protect a triple from a genuinely excluded delay. | **Missing** both marginals and exclusion of timing information through the preparer or graph. | No transfer of the score to $R$. |
| Lemma 1, App. B, (3)–(4). Four no-signalling equalities, conditional locality and comparison to 7 | **Missing** four-party law and score. [B1][b1] measures different marginals. | **Missing** four-party law and score. Operational no-signalling in [H-Bell][prep] is an obligation. | No contradiction for this candidate. The abstract bound remains conditional. |
| Fig. 3, App. E. Observable dependence and ordinary collection before the sender's light front | **Missing** dependent triple and calibrated paths to a receiver. | **Missing** dependent triple, accessible records and usable collection window. | No operational communication claim. |

In Euclidean lattice units the reference envelope has outer speed one even though its directional reach varies. If $c_0=1/\sqrt3$ in these units, one could bound hidden speeds by $v=1$ for that update. This would not guarantee that all connections within the spherical bound work. For actual instruments include earliest controller launches, measurement durations, storage, and every later contributor. In a discrete clock model check that $R$ is attainable at the claimed speed. A finite timing menu without sufficiently close choices need not allow it. Exact simultaneity of extended measurements alone need not exclude a path either.

## What transfers in the paper

**Screening.** Let $\lambda$ denote the initial common data. Let $\mu$ include enough subsequent common past to screen B and C, including relevant signals from A and D. In OI that requirement includes controller, memory and address state. The paper's causal and freedom assumptions give

$$
P_R(abcd\mid xyzw)=
\sum_{\lambda,\mu} q(\lambda)P(ad\mid xw,\lambda)
q(\mu\mid axdw,\lambda)P(b\mid y,\mu)P(c\mid z,\mu).
$$

For each positive $a,x,d,w$ event divide by $P(ad\mid xw)$. The resulting $BC$ law is a mixture of the two local responses with weights

$$
\widetilde q(\mu\mid axdw)=
\frac{\sum_\lambda q(\lambda)P(ad\mid xw,\lambda)q(\mu\mid axdw,\lambda)}
{\sum_\lambda q(\lambda)P(ad\mid xw,\lambda)} .
$$

These weights can depend on A and D but are independent of $y,z$. No conditioning on a null event is needed. Marginal no-signalling alone would not supply this factorization.

**Delay control.** Delaying C to after B changes the final factor to $P(c\mid z,by,\mu)$ in App. D. Summing over $c$ gives one in either expression. Thus $ABD$ is unchanged. Delaying B instead leaves $ACD$ unchanged by the same sum over $b$. Here the delay decision is independent of the past data, made after the screening region and outside the past $v$-cones of the unchanged triple. A readable advance flag for C's delay would break this test. B could simply report the flag, changing $ABD$ without a signal from the eventual C event. Likewise for the other delay. App. E discusses the extra assumption needed to exclude prior timing knowledge in simplified tests.

Require the model to reproduce the specified quantum $ABD$ in $A<D<B<C$ and $ACD$ in $A<D<C<B$. Then **both** hold in $R$. The [OI-superset obligation][goal] does not stipulate those predictions for every hypothetical order. App. E, note 7, distinguishes the connected orders used to infer a violation from the weaker time order $t_A,t_D<t_B,t_C$. The latter suffices with the other screening hypotheses when a violation is established directly.

**All four marginal tests.** For each fixed triple of settings compare its full joint law across the omitted binary setting.

| Triple | Omitted setting | Consequence in $R$ under the paper's hypotheses |
|---|---|---|
| $ABD$ | $z$ | Independent by the sum over $c$ and free late choice at C. |
| $ACD$ | $y$ | Independent by the sum over $b$ and free late choice at B. |
| $ABC$ | $w$ | Required independent for no-signalling. Dependence would allow D to send. |
| $BCD$ | $x$ | Required independent for no-signalling. Dependence would allow A to send. |

The last two equalities cannot both hold in the transferred example below. The argument does not select one sender. Without those records in an OI realization all four tests on that realization remain open.

## Checking the strict inequality

Write $S$ for App. B (4), distinct from CHSH. With outcomes coded by $(-1)^a$ and its analogues, let $U=B_0+B_1$, $V=B_0-B_1$. Sums abbreviate separately measured correlators. The expression only needs $ABD$ and $ACD$ and their submarginals.

$$
\begin{aligned}
S=\big\langle{}&-U-C_0-3D_0+VD_1-C_0D_0-2C_1D_1\\
&+A_0(-3+C_0+D_0+UD_0+VD_1+C_0D_0-2C_1D_1)\\
&+A_1(-U+2C_0-UD_0+2C_0D_0)\big\rangle .
\end{aligned}
$$

Lemma 1 gives $S\le7$ from conditional locality plus all four equalities. In App. B (5), $I$ is a sum of twelve nonnegative joint probabilities and the $AD$ event weight times a conditional Clauser–Horne slack. The latter is nonnegative by the local decomposition, with zero contribution at zero weight. Using the four equalities yields $S=7-8I$. This probabilistic implication can be used without a space-time model if its premises are directly established.

**Paper check of the cited quantum example, App. B p. 8.** Put $r=\sqrt2$, $g=(\sqrt5-1)/4$, $s=\sqrt{10+2\sqrt5}/4$. In the $BCD$ order $000,011,101,110$, the two-component real amplitudes at A are the following columns divided by 60, with every other column zero.

$$
\begin{pmatrix}
17&20&-15r&6\\
15&-30&-20&30
\end{pmatrix}.
$$

Their squared norms sum to $514+1300+850+936=3600$ before division. With Pauli matrices $X,Z$, the paper's axes give $A_0=gX-sZ$, $A_1=sX+gZ$, $U=rZ_B$, $V=rX_B$, $C_0=Z_C$, $D_0=-Z_D$, $C_1=-X_C$ and $D_1=-X_D$. On these columns $Z_B Z_C Z_D=1$. The three diagonal coefficients of $1,A_0,A_1$ on $BCD$ reduce respectively to

$$
(1-r)Z_B-Z_C+3Z_D,\qquad
-3-Z_B+(1-r)Z_C-Z_D,\qquad
(2+r)(Z_C-Z_B).
$$

The remaining term is $-(1+A_0)(rX_B X_D+2X_C X_D)$. The first flip exchanges columns 1 and 3, 2 and 4. The second exchanges 1 and 2, 3 and 4. Taking the inner products gives

| Contribution to $3600S$ | Constant | Coefficient of $g$ | Coefficient of $s$ |
|---|---|---|---|
| Diagonal in $BCD$ | $-1200-28r$ | $2320-250r$ | $2000+6278r$ |
| Flips | $3860+2520r$ | $2220+1640r$ | $4540+2280r$ |

Thus

$$
3600 S=2660+2492r+(4540+1390r)g+(6540+8558r)s .
$$

Using $r>7/5$, $g>3/10$ and $s>19/20$ gives $3600 S>25600>25200$. This verifies the strict gap behind the reported $S\simeq7.2$. It is an evaluation of the cited example. An OI conflict would need the corresponding transfer or a separately justified lower bound above 7 on its own marginals, including any errors.

## From the conflict to communication

With conditional locality in $R$, the strict gap contradicts the four equalities together. The two protected triples leave dependence of $ABC$ on $w$ or of $BCD$ on $x$, possibly both. Figure 3 supplies ordinary collection points for **either** case.

Use distance $AD=1$ and dimensionless time $c_0t$. Write $\xi=v/c_0>1$, $p=(1+1/\xi)/4$, $q=1/(1+\xi)$ and $m=p-q=(\xi-1)^2/[4\xi(1+\xi)]>0$. The figure's positions in order $A,B,C,D$ are $0,p+q,3p-q,1$. The times are $0,2q,2q,1/\xi$. D lies on A's $v$ boundary. D can reach even B since $\xi(2q-1/\xi)-(1-p-q)=m$. B and C are simultaneous with separation $2m>0$. Delaying either one by more than $2m/\xi$ in these units puts it inside the other's future $v$-cone.

* To read $BCD$ at D, light-speed records from B and C arrive by $2q+1-(p+q)=1-m$. Light from A arrives at 1.
* To read $ABC$ at A, light-speed records arrive by $2q+3p-q=1+1/\xi-m$. Light from D arrives at $1+1/\xi$.

The receiver must have usable settings and results, with ordinary transport, processing and uncertainties leaving a strict margin. A controllable choice changing a triple's probability gives a statistical communication channel. No hidden-state read is needed. For bounded timestamp errors $\delta$ on each event, certifying $t_A<t_B$ requires $\hat t_A+\delta<\hat t_B-\delta$ from those bounds alone. With $\delta>0$ the plus sign on the right in App. E's p. 10 illustration would allow even equal readings. This qualification leaves the ideal point argument intact.

No OI geometry, physical signal speed, preferred laboratory alignment or measured distribution with these properties has been established here. App. E's further tests for unknown frames require their own timing and transformation assumptions. A fit to two-party statistics, superluminal microscopic reach or the present absence of a four-party construction answers none of these tests.

[doi]: https://doi.org/10.1038/nphys2460
[paper]: https://arxiv.org/pdf/1110.3795v2
[ref]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/papers/Main.md#L432-L438
[prep]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/papers/Substratum.md#L131-L133
[addresses]: LOCALITY.md
[b1]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/bell/postqm-s2-1060-20261207/RESULT.md#L16-L54
[source]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/prepared-pair-source.md#L71-L83
[local]: ORIENTATION.md
[goal]: https://github.com/amaybaum/incompleteness/issues/1060#issuecomment-6891369786
