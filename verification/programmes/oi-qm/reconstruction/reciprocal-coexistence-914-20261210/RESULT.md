# Compact record and reciprocal influence on the period-12 four-cycle

The supplied comparison stock captures all three input values in the odd current sum at tick one. The sum persists in the odd previous slots at tick two and enters the later probe through both odd sites. The current-only control's complete ideal transcript is independent of the input. The comparison stock and every normalized positive continuing branch in either arm lie outside #1878's original convex preparation hull. The complete unnormalized branch laws still descend on the declared fixed-stock, fixed-history signed spans. The result concerns supplied stock, the fixed update and ideal reads.

## Execution and evidence

The accountable activation on #914 was at 19:24:51 UTC on 2026-12-10, with a paper cutoff of 20:24:51 UTC and a local exact-check cap of three CPU minutes. The assigned author was `execute_reciprocal_coexistence`. The execution used PR #1889's preregistration `631f8176d13f352c0d5578d57846aa7e45a27182`, with plan SHA-256 `74b174df0f46906bbecc6461a5e8c2368178aa5a64ec0b8c542db71e3de181c7` and independent plan-review SHA-256 `3b367e412a9a70e8cf5eb25ff135aed707bb97735f42031a15888bf1c73afbd2`. The plan and review digests matched the preregistered blobs. [Owner approval](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7597691746) · [Activation](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7597753791) · [PR #1889](https://github.com/amaybaum/incompleteness/pull/1889) · [Frozen plan](https://github.com/amaybaum/incompleteness/blob/631f8176d13f352c0d5578d57846aa7e45a27182/verification/programmes/oi-qm/reconstruction/reciprocal-coexistence-914-20261210/PLAN.md#L5-L19) · [Independent plan verdict](https://github.com/amaybaum/incompleteness/blob/631f8176d13f352c0d5578d57846aa7e45a27182/verification/programmes/oi-qm/reconstruction/reciprocal-coexistence-914-20261210/PLAN-REVIEW.md#L23-L27)

The material support is #1878 at `057c987e0fb96d01a239621e8a9dfe2b84034ad3`, with result blob `8c0183d1aef082e8ab491c9778f655195745b998` and independent review blob `c64beea74c4a447beb6488cb4f2843a2d8b880f2`. Its signed marginal quotient and history-atom result retain their reviewed scope. [Source control](https://github.com/amaybaum/incompleteness/blob/631f8176d13f352c0d5578d57846aa7e45a27182/verification/programmes/oi-qm/reconstruction/reciprocal-coexistence-914-20261210/SOURCE-CONTROL.md#L3-L14) · [Carrier and marginal quotient](https://github.com/amaybaum/incompleteness/blob/057c987e0fb96d01a239621e8a9dfe2b84034ad3/verification/programmes/oi-qm/born/current-only-stabilizer-quotient-1059-20261210/RESULT.md#L9-L29) · [Independent result review](https://github.com/amaybaum/incompleteness/blob/057c987e0fb96d01a239621e8a9dfe2b84034ad3/verification/programmes/oi-qm/born/current-only-stabilizer-quotient-1059-20261210/RESULT-REVIEW.md#L11-L19)

## Stock and complete ideal laws

Use $\Phi(p,c)=(c,Ac-p)$ over $\mathbb F_3$, with $A$ the unweighted cycle adjacency. Write $q=p_0$, $b=p_2$, $a=c_0$ and $d=c_2$ at the start, with $d=0$ throughout the comparison's start laws. Let $P=p_1+p_3$, $D=p_1-p_3$, $S=c_1+c_3$ and $T=c_1-c_3$ at the start. Write $P_t,D_t,S_t,T_t$ for the same four functionals at tick $t$, and $p_i^{(t)},c_i^{(t)}$ for individual slots. Conditional on each $a$, the two free even trits $q,b$ and the two free odd trits in the table are jointly independent and uniform. The three $a$'s have equal scoring weights.

| Stock | Odd constraints | Free odd trits | Correlations in the individual odd slots |
| --- | --- | --- | --- |
| Current-only control | $S=T=0$ | $P,D$ | $p_1,p_3$ are independent uniform. Both currents are constants. |
| Comparison | $P=T=0$ | $S,D$ | $p_3=-p_1$ and $c_3=c_1$ almost surely. The previous pair and current pair are mutually independent. Every individual slot is uniform. |

The common 81-point uniform product reference gives four independent uniform trits $(P,D,S,T)$, since the sum and difference map is invertible. Each odd law is the reference conditioned on its two constraints, uniform on nine points. Its entropy and its relative entropy to the reference both equal two trits, or $2\log 3$ with natural logarithms. In the control both deficit trits are marginal constraints. In the comparison the deficit is entirely dependence, with $\log 3$ of mutual information in each matched pair and zero cross-slice mutual information. The canonical bracket $\omega(f,g)=f_p\cdot g_c-f_c\cdot g_p$ gives $\omega(P,S)=\omega(D,T)=2$ and $\omega(P,T)=\omega(D,S)=0$. Both declared odd sharp spaces are therefore isotropic. At fixed $a$ the full start support adds $c_0=a,c_2=0$, giving an isotropic sharp space of dimension four.

Set $R=2a-P$, $L=q+b$ and $U=S-b$. Direct application of the update, with $d=0$, gives

$$
\begin{aligned}
p^{(1)}&=(a,c_1,0,c_3), &
c^{(1)}&=(S-q,a-p_1,S-b,a-p_3),\\
p^{(2)}&=c^{(1)}, &
c^{(2)}&=(a-P,\ 2S-c_1-q-b,\ R,\ 2S-c_3-q-b).
\end{aligned}
$$

Consequently the newly read fields at the two cuts are

| Cut | Odd slots in $(P_t,D_t,S_t,T_t)$ coordinates | Probe pair $(p_2^{(t)},c_2^{(t)})$ |
| --- | --- | --- |
| Tick one | $(S,T,R,-D)$ | Outside this cut's aperture |
| Tick two | $(R,-D,L,-T)$ | $(U,R)$ |

The table determines the individual previous slots as $(2(P_t+D_t),2(P_t-D_t))$ and the individual current slots as $(2(S_t+T_t),2(S_t-T_t))$, in site order $1,3$. The combined $Y_2$ carries the stock label, the entire tick-one $Y_1$, both new odd pairs, the probe pair and both attempt statuses. Tick one is ready and valid and continues. Tick two is ready and valid with the first history retained, returns the second record and residual law, and ends scoring at the scheduled horizon. Failure, unreadiness, missing or invalid read, history loss, early stop and timing deviations are distinct attempt outcomes of probability zero under each supplied ideal law. A valid field equal to zero has its ordinary probability.

For the control, $S=T=0$ and $(R,D,L,U)$ is uniform on $\mathbb F_3^4$ for every $a$. For the comparison, $T=0$, $R=2a$ and $(S,D,L,U)$ is uniform on $\mathbb F_3^4$ for every $a$. These statements follow by invertible changes of the free variables, using $b=S-U$, $q=L-b$ and $P=2a-R$. They give the complete joint probabilities, including the fields that are redundant in the transcript.

For each fixed input and stock there are nine possible $Y_1$'s of mass $1/9$. Each has nine continuations of conditional mass $1/9$. Each complete $Y_2$ thus has mass $1/81$ on its support and zero otherwise. With all three inputs included, the control has 9 first and 81 complete histories shared by all inputs. The comparison has 27 first and 243 complete histories with disjoint support across inputs. The control gives no information about $a$ even from the complete record. In the comparison, $a=2R$ is decoded at tick one and survives in $P_2=R$. The independent probe trit $b$ is still recoverable at tick two using $S$ from $Y_1$ and $U$ from the probe. In the comparison the probe's previous slot $U$ by itself is uniform even conditional on $b$, because $S$ is uniform.

## Causal paths, reciprocity and readiness

The full probe pair at tick two before imposing $d=0$ is

$$
\big(c_1+c_3-b,\;(a+d-p_1)+(a+d-p_3)-d\big).
$$

The source $a$ reaches the probe current along exactly the two paths $c_0\to c_1^{(1)}\to c_2^{(2)}$ and $c_0\to c_3^{(1)}\to c_2^{(2)}$, each with coefficient $+1$. There is also the target's own $-d$ memory term and the two $+d$ contributions through the odd sites. The complete probe dependencies are $c_1,c_3,b$ in the previous slot and $a,d,p_1,p_3$ in the current slot, with $d=0$ fixed. The odd difference $T_1=-D$ is invisible to the probe current. Opposite changes to the two odd currents preserve their sum and leave the probe pair fixed. Each individual odd current is uniform for fixed $a$ in both arms. In the comparison the sum reveals $a$ jointly through the supplied relation $P=0$. The available probe-current laws are $\mathrm{Unif}(\mathbb F_3)$ for every control input and $\delta_{2a}$ for the comparison.

For a formal post-capture control, set just the sum received by the tick-two probe to zero. In port coordinates subtract $R/2$ from each incoming odd-current value in the site-two equation, so the incoming difference is preserved. This holds the completed $Y_1$, target pair at the capture cut and target memory term fixed. The formal output is $(U,0)$. Its total variation distance from the live probe law is one for comparison inputs $a=1,2$ and zero for $a=0$. For the current-only control the distance is $2/3$ for every $a$, reflecting removal of a random report. Changing the reported transcript alone leaves the material equations unchanged, and cutting just one edge leaves a second live path from the donor. The two-edge intervention is an algebraic change to a receiving term outside the scored reciprocal update. Its realization as a selectable bypass under that update remains unsourced.

The reciprocal effect is explicit in the same update. At the first cut the even currents $c_0^{(1)}=S-q$ and $c_2^{(1)}=S-b$ are outside the odd read. Each feeds both odd currents at the next step. Changing $b$ by $\epsilon$ at fixed other start fields changes $p_2^{(2)}$ and both $c_i^{(2)}$ for $i=1,3$ by $-\epsilon$, and leaves $P_2$ and the probe current fixed. The shift in $S_2$ is $-2\epsilon$. This is the odd conjugate direction to the retained $P_2$, since $\omega(P_2,S_2)=2$. The site-zero pair, outside the declared physical holder and probe fields at tick two, is $(S-q,R-a)$. It has its own reciprocal contact with the odd sites. The ideal transcript permits subsequent inference of $q,b$ and samples the disturbed odd currents, which supplies no physical access to these conjugates.

The coordinate read itself is passive in the model. The dynamics move the readiness constraints. In the control, the old odd stock predicate holds at tick one only when $R=D=0$, and at tick two only when $L=0$. In the comparison it holds at tick one only when $S=D=0$, and at tick two only when $a=0$. If the probe's current must also be blank, the joint stock-and-blank probabilities at tick one are $1/27$ in both arms for every $a$. At tick two they are $1/9$ for every control input and $1[a=0]$ in the comparison. These algebraic predicates are separate from the stipulated ideal read statuses. For $a=0$ the unfiltered comparison law even returns to its start law at tick two, by the invertible change $(q,b,S)\mapsto(S-q,S-b,q+b)$ and $D\mapsto-D$. Given $Y_1$, both odd previous slots are fixed and the new odd current pair depends on the even fields. This window supplies no independent renewal across the retained histories. Period-12 return restores the same input and resources.

## Microscopic signature and unnormalized descent

For any signed microscopic law $\nu$, use #1878's original marginal signature $H_{\tau,u}(\nu)=\nu\{r_\tau=u\}$ with $r_\tau(p,c)=c_0(\Phi^\tau(p,c))$ and twelve time blocks. The even coordinates and the odd current sum obey the closed recurrence $x_0^{(t+1)}=S_t-x_0^{(t-1)}$, $x_2^{(t+1)}=S_t-x_2^{(t-1)}$, $S_{t+1}=2(x_0^{(t)}+x_2^{(t)})-S_{t-1}$, where $x_i^{(t)}=c_i^{(t)}$. It yields the following rows in start coordinates for general $d$.

| $\tau$ | $r_\tau$ | $\tau+6$ | $r_{\tau+6}$ |
| --- | --- | --- | --- |
| 0 | $a$ | 6 | $d$ |
| 1 | $S-q$ | 7 | $S-b$ |
| 2 | $a+2d-P$ | 8 | $2a+d-P$ |
| 3 | $2q+b-S$ | 9 | $q+2b-S$ |
| 4 | $P-d$ | 10 | $P-a$ |
| 5 | $b$ | 11 | $q$ |

At tick six both even slices have exchanged their sites, by the table and the symmetry of the even recurrence. The two odd sums at that cut are $S_6=S$, $P_6=S_5=P$. The odd current difference obeys $T_{t+1}=-T_{t-1}$, so $T_6=-T$ and $D_6=T_5=-D$. Thus $\Phi^6$ is the half-turn on both slices and $\Phi^{12}=I$. The half-turn and the row $r_4=P-d$ show that neither power six nor power four is the identity, establishing order twelve.

In the original prepared family the entire current slice is fixed and the previous slice is free. Only time blocks $0,6$ are deterministic in each untransported generator. Every other block is uniform. Transport rotates the blocks, so each original generator is deterministic in just one pair of blocks six apart. For any distinct blocks $i,j$ with $j-i\not\equiv6\pmod{12}$, and every $u,v$, the convex hull satisfies

$$
H_{i,u}+H_{j,v}\ \le\ 1+\tfrac13=\tfrac43.
$$

Each generator has at most one of these bins in its deterministic blocks. Thus the bound holds on every convex mixture. For a law reached after $t$ ticks, a start-time row $r_i$ is evaluated in block $i-t$ modulo 12. This phase adjustment gives the tests below.

| Law (normalized, positive) | Convex test at the indicated cut |
| --- | --- |
| Unfiltered control at $t=0,1,2$ | Each fixed-input law is an original generator. Every mixture over $a$ is in the hull. |
| Unfiltered comparison at $t=0,1,2$ | Start rows $r_4=P-d=0$ and $r_6=d=0$ give left side 2. The same witness applies to every mixture over $a$. |
| Any positive first-history branch of either stock at cut 1, and its transport to cut 2 before the second read | The fixed history has report $R$. Start rows $r_6=0$ and $r_8=R$ give left side 2. Their events hold across every surviving $a$, so the certificate covers all positive normalized mixtures in that history. |
| Any positive complete-history branch of either stock at cut 2 | The same two events persist upon further restriction. Their bin masses are one throughout the branch, including mixtures of all surviving inputs. |

For a fixed $a$, the first comparison branch has the same signature as the unfiltered comparison law at the same cut. Fixing $S,D$ leaves $q,b$ uniform and the same six deterministic even time rows. This illustrates the scope of a signature result. The unfiltered comparison laws are uniform on affine Lagrangian supports and satisfy the commuting-preparation test for a larger stabilizer model. The actual first comparison branch law has additional noncommuting sharp rows. The terminal branches fix $b$ as well as $d=0$ even for control mixtures, and the signature has deterministic values for the conjugate pair $r_5=p_2,r_6=c_2$ in start coordinates. Any law with that terminal signature has this sharp canonical pair. Physical stabilizer-instrument hypotheses are a separate test.

The old linear marginal image is the entire 25-dimensional equal-total space. Indeed, varying $a$ at fixed other current coordinates gives two independent zero-total directions in block 0, and their transports give 24 across the twelve blocks. A normalized generator supplies the remaining dimension. Every branch signature, of any mass, has equal block totals. Thus its membership in the linear image is compatible with the convex exclusions. #1878's G1 was proved for conditioning on its own microscopic history atoms. [Original linear image and G1](https://github.com/amaybaum/incompleteness/blob/057c987e0fb96d01a239621e8a9dfe2b84034ad3/verification/programmes/oi-qm/born/current-only-stabilizer-quotient-1059-20261210/RESULT.md#L11-L21)

For branch descent, fix the stock label. From the start domain the first branch map $K_y$ pushes forward by $\Phi$ and restricts to the complete first record $y$. The second branch map $K_{z\mid y}$ pushes forward the actual continuing substate and restricts to the new tick-two fields $z$ with $y$ retained. Read statuses are part of these restrictions. For a first record $y$ consistent with $a$, let $x_{\sigma,a,y}(q,b)$ be the start point with odd slots given by $S,T,D$ from $y$ and $P=2a-R$, and even slots $(q,b,a,0)$ in previous-then-current order. The outgoing law of $y$ is $81^{-1}\sum_{q,b}\delta_{\Phi x_{\sigma,a,y}(q,b)}$. A consistent $z$ picks out its single summand $81^{-1}\delta_{\Phi^2 x_{\sigma,a,y}(L-S+U,S-U)}$ at the next cut.

Each stage is linear on its specified signed domain. At tick $t$ the signature block at $(-t\bmod12)$ is the start $c_0=a$ marginal. For any fixed history, let $\nu_a$ be its actual unnormalized outgoing law from input $a$ and $m_a$ its mass. The aligned block of $H(\sum_a w_a\nu_a)$ is $(w_0m_0,w_1m_1,w_2m_2)$. A positive-mass generator has $m_a=1$ before a read, $1/9$ after the first record or $1/81$ after the complete record. Dividing the aligned signature entry by $m_a$ recovers each surviving coefficient, and zero-mass generators contribute the zero law. This proves injectivity on the unfiltered spans, every first-history continuing span at cut 1 or transported to cut 2, and every complete-history outgoing span. The continuing spans have dimension three for the control and one for the comparison. For every actual branch map $K$, $\ker(H|_V)\subseteq\ker(HK|_V)$ on the specified input domain $V$.

The mass of $HK_y\mu$ gives the first branch probability, and the mass of $HK_{z\mid y}K_y\mu$ gives the joint probability of the complete path. Inconsistent records and the unsupported attempt statuses contribute the zero map. The label and history fix the domain of each map. The aligned block is available in the mathematical signature because of period 12. This proof establishes factorization on those domains only, with outgoing signatures in the equal-total space. [Unnormalized branch criterion and composition](https://github.com/amaybaum/incompleteness/blob/dd80d275bf230cf7ce08eb2d94a848b03bff352c/verification/programmes/oi-qm/reconstruction/native-two-use-868-20261208/RESULT.md#L13-L24)

## Sharp spaces and simultaneous records

Pullback by $\Phi$ sends a covector $(f_p,f_c)$ to $(-f_c,f_p+Af_c)$. In the bracket the two new terms involving $A$ cancel by symmetry, so $\Phi$ is symplectic. The unfiltered fixed-$a$ sharp spaces below are the transports of the two start spaces. The table lists generators, with slot superscripts understood to match the cut. For all three inputs pooled, the common sharp space is obtained by dropping the transported constraint $c_0=a$ from the start presentation.

| Cut | Control generators | Comparison generators |
| --- | --- | --- |
| Start | $c_0,c_2,S,T$ | $c_0,c_2,P,T$ |
| Tick one | $p_0,p_2,P_1,D_1$ | $p_0,p_2,2(p_0+p_2)-S_1,D_1$ |
| Tick two | $P_2-c_0,P_2-c_2,2(p_0+p_2)-S_2,T_2$ | $P_2-c_0,P_2-c_2,c_0+c_2,T_2$ |

For example, at cut two $c_0^{(0)}=P_2-c_0^{(2)}$, $c_2^{(0)}=P_2-c_2^{(2)}$, $S=2(p_0^{(2)}+p_2^{(2)})-S_2$, $P=c_0^{(2)}+c_2^{(2)}$ and $T=-T_2$. These formulas and the first-step update give the table. Every listed space is commuting, as required by H1 and H2 of corrected Theorem A for the unfiltered laws.

The full odd cell space is symplectically orthogonal to the full even system space at either cut, including both conjugates at all sites. The material scalar candidate is $M_1=\langle S_1\rangle$ and then $M_2=\langle P_2\rangle$, with the same coordinate value across both cuts. The odd current pair at cut 1 and its retained odd previous pair at cut 2 also each span a commuting space. If either commuting menu is taken as simultaneously held, the fixed-input even-system restriction of $N_t+M_t$ is $\langle p_0,p_2\rangle$ at cut 1 and $\langle c_0,c_2\rangle$ at cut 2, in both arms. For the pooled control the corresponding restrictions are $\langle p_2\rangle$ and $\langle c_2\rangle$. The pooled comparison gives the same two-dimensional restrictions as its fixed-input laws. The comparison report commutes with its common preparation constraints. The control report $2a-P$ has a nonzero bracket with the initially sharp $S$, consistent with its recording a random stock combination.

The declared full odd aperture at tick one spans all four odd slot covectors, which have bracket rank four. The full new aperture at tick two includes the probe's two covectors and has bracket rank six. H3 fails for these complete coordinate menus. At tick one the control's constant odd previous slots could be filled in from the supplied preparation while scoring just a commuting current read. The comparison has both $P_1=S$ and $S_1=R$ varying across the pooled law, with nonzero mutual bracket. At tick two, treating the probe itself as part of the record cells would also violate H4 for a system that includes the probe. For an odd-only holder, the first odd current values are directly in its second previous slots. Retrodicting both first odd previous slots uses $p_i^{(1)}=p_0^{(2)}+p_2^{(2)}-c_i^{(2)}$ for $i=1,3$. Adding the retrodictions to the six new read covectors adds $p_0^{(2)}$ from the system, giving a formal span of dimension seven and bracket rank six. In the comparison, changing the start variables $(S,b,q)$ by $(\epsilon,\epsilon,-\epsilon)$ preserves every new odd and probe slot at tick two and changes the first odd previous sum. Thus even the complete new aperture cannot realize the whole comparison history as a function of those cells.

For each fixed $a$, conditioning on $Y_1$ fixes all four odd coordinates and both even previous coordinates at tick one. The sharp space then has dimension six and bracket rank four, preserved under the next transport. Conditioning on $Y_2$ fixes all eight coordinates, giving bracket rank eight. For the equally weighted control mixture, $a$ remains free after either read. Its corresponding dimension and rank are $(5,4)$ after the first read and $(7,6)$ after the second. The pooled comparison branches already identify $a$. The sharp probe pair after the ideal second cut follows from conditioning on a full field menu outside H3. Theorem A's system restriction uses the hypothetical simultaneously held commuting menu above. [Corrected Theorem A and its physical-record hypotheses](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7594181337) · [Commuting retention comparison](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7596688569)

## Complete-input and scale checks

With the stock fixed, the ideal transcript is a deterministic function of $R$ and the side variables $(S,D,q,b)$. The side variables are independent of the scored input $a$ and the report ranges over three values in either arm. If $b$ were also a scored preparation variable, the side input through $S-b$ and the record of $S$ would reveal a second preparation-dependent value. The fixed-clock and valid-read statuses here add no preparation-dependent receiver input. The #1838 one-binary-transfer bound requires a common two-bit calibration, exact two-value support on the union of the pertinent causal paths, side state independent of the entire scored pair and a common complete-record kernel. Those binary hypotheses have no witness in this comparison. The robust form also needs a total variation comparison of the full receiver inputs under a common downstream policy and scoring kernel. A probe marginal covers only part of that comparison. [Complete receiver-input conditions and bound](https://github.com/amaybaum/incompleteness/blob/f54d11272394d3227714259e53a5fdcee043ff4e/verification/programmes/oi-qm/reconstruction/repeatable-control-limits-914-20261208/OI-SCALE-1-INCOMPATIBILITY-RESULT.md#L23-L47)

Let $X_i=c_i^{(1)}$ for $i=1,3$, also the two retained raw previous fields at tick two. Their same-cut indicator covariance in the control is zero conditional on $a$. For the comparison, conditional on $a$, the exact covariance is

$$
\operatorname{Cov}\big(\mathbf1[X_1=u],\mathbf1[X_3=v]\mid a\big)
=\tfrac13\mathbf1[u+v=2a]-\tfrac19.
$$

Averaging over the three equally weighted inputs makes the comparison raw pair jointly uniform. The new odd current slots at tick two are identical and uniform under either stock, including on every first-history substate before the second restriction. Their covariance for indicators of the same value is $2/9$. A family of larger blocks would need control of the normalized signed covariance sum under the actual calibration and ready laws to show concentration. An $O(N^{-1})$ variance bound would give the $O(N^{-1/2})$ standard-deviation rate. [Exact covariance criterion](https://github.com/amaybaum/incompleteness/blob/f54d11272394d3227714259e53a5fdcee043ff4e/verification/programmes/oi-qm/reconstruction/repeatable-control-limits-914-20261208/OI-SCALE-1-CONCENTRATION-RESULT.md#L5-L18)

## Exact checks and physical disposition

`python3 -I checks/coexistence.py` checks the period and all twelve site-zero rows on all 6,561 microscopic points, verifies the 54 distinct signatures from the 972 original preparations and transports, and checks the convex certificates, affine traces, branch masses and sharp ranks on the frozen domains. Across the six input-stock laws it checks 54 positive first-history incidences and 486 positive complete-history incidences, using 486 initial points counted with their preparation label. It uses integer arithmetic modulo three and rational histogram entries. The two author runs used 0.35 CPU seconds combined by shell timing. The final standard output has SHA-256 `d10e57c783eff09f5f58c6b2d3bb8592c75100c7fa51c60133201856dda40e3f`. [Exact check](checks/coexistence.py)

The first physical gaps are native stock preparation and selection, including the comparison's correlated stock, simultaneous accessible retained reading and a selectable, stock-matched post-capture route. Reuse requires independent readiness for the next input. Applying these results to the binary BORN-GEOM archive key $(2,3)$ also requires the documented carrier and preparation bridge and a physical trace of the selectable interaction. The stock accounting and formal intervention use only the supplied law and stated paper controls. Physical measurement sourcing remains **NOT PASSED**. [Archived key](https://github.com/amaybaum/incompleteness/blob/66c9feb46493aabea27e6ee4cd30a9384965cee7/verification/programmes/oi-qm/born/born-restrict-1059-20261210/RESULT.md#L122-L128) · [Same-carrier source stop](https://github.com/amaybaum/incompleteness/blob/759a615f3f6ec481f8568865b8a8f7fbbb9f497b/verification/programmes/oi-qm/reconstruction/prep-extension-914-20261208/RESULT.md#L54-L65)
