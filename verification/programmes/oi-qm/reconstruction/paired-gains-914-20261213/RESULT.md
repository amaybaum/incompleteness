# [#914](https://github.com/amaybaum/incompleteness/issues/914) · A common record lowers the sharp paired gain from 5/9 to 1/3

**Goal link (§A.47).** For the OI-superset target, test how accurately an embedded observer could report a preparation class and a delay contrast together if both reports had to share a common record with a passive observation.

**Paper result at #1059 key (2,3).** Preserving every passive preparation equivalence allows both gains to reach $5/9$ in one record. Requiring an equivalence-preserving coupling to the full passive word limits the smaller gain to $1/3$. Both bounds are sharp for finite probability tables. The gap distinguishes two explanations of the data. Physical access to either service remains open.

## Admission and scope

[Common start][start] on 13 December 2026 at 15:03:26 UTC. **G admitted at 15:03:44 UTC** under the [reviewed][review] [plan][plan] with SHA-256 `84bf52c4e0fc63706fc3ac345f4b1e78092a6ec80bb97a4b6c7b61988136d91f`. The [#1928 separator][sep] recovers class alone. The [#1842 route][route] and [#1843 directional test][diag] impose additional conditions. These results leave the paired optimum at this key open.

Keep the [original counts and common start phase][input] of $H=(A_0,\ldots,A_3,B_0,\ldots,B_3)$. Write $u$ for the point mass at 1111 and $v_j$ for the point mass with its sole zero at position $j$. Indices start at zero and wrap modulo four. Then

$$
A_t=(u+v_{1-t}+v_{2-t})/3,\qquad B_t=(v_{-t}+v_{3-t})/2.
$$

For mass and four bit marginals $M$, the [rational identities behind archive_kernel_eq][lean] give $M=DH$ and $H=LM$. These finite matrix identities carry to the reals, so $\ker M=\ker H$. The [rank four][rank] also carries by minors. The three differences from $t=0$ in $3A_t-2B_{t+2}=u$, together with $B_0+B_2=B_1+B_3$, span this kernel. They are independent by the three distinct $A_t$ coefficients and the remaining pure $B$ relation. In particular $3A_0+2B_0=3A_2+2B_2$.

For scoring only, use $(A_0,A_2,B_2,B_0)$ uniformly in sign order $(++,+-,-+,--)$ for $(z,x)$. The sign $z$ distinguishes the two classes and $x$ compares aligned opposite delays within each class. Each calibration is the conditional mixture given one sign. This supplies no label to the source or reader and requires no equality of responses across classes at fixed $x$.

* **Independent contrasts.** For the word, the half-differences of the conditional laws for $z$ and $x$ have entries $1/6$ and zero at 1111. The latter contrast has entry $-5/24$ at the word of $v_0$. Independence carries to the signature by mutual recovery.
* **Controls.** First-bit projection processes the word and preserves every tie. The first-column indicator fails, giving $1/2$ versus zero on the equal mixtures from $A_0+A_2=A_1+A_3$. A single word rule scores $(+,0)$ at 1111 and $(-,\sigma_j)$ on $v_j$, where $\sigma_j=+$ for $j=1,2$ and $-$ for $j=0,3$. Both gains are positive, as evaluated below.

## One complete paired law

Let $R$ have nonnegative normalized columns on any finite set of complete outcomes. Use one policy with scores $s_Z,s_X$ for the retained first sign and valid later sign, scoring each failed or lost slot zero. Set $g_Z=\mathbb E[z s_Z]$, $g_X=\mathbb E[x s_X]$ in this paired arm.

1. **Equivalence** requires $\ker M\subseteq\ker R$ on every outcome. This tests all real mixtures because the mass row lets us normalize the positive and negative parts of any nonzero kernel vector to two tied mixtures. [Linear factorization][factor] for maps over a field gives a factor on the attained range. Positivity on arbitrary word inputs is a separate condition.
2. **Common record** requires a coupling with marginals $H,R$ preserving those same equivalences. For this archive and finite outputs, [#1928][common] proves this is equivalent to $R=KH$ with one column-stochastic $K$.

Pushing a complete law to its score pair preserves both gains and kernel inclusion. It also composes with $K$ in the common case. Conversely an admissible score table itself serves as a complete abstract record, with fixed ancillary fields and zero denoting a missing sign. This establishes equality of the abstract optima under that reduction. A physical record with further accessible fields must still pass the tests before reduction.

## What the weighted tie forces

Denote the four scored output laws by $a_+,a_-,b_+,b_-$ in the stated order. Put $a=(a_++a_-)/2$, $b=(b_++b_-)/2$ and $d=(b_+-b_-)/2$. The weighted tie gives

$$
a_\pm=a\pm 2d/3,\qquad b_\pm=b\pm d.
$$

The common arithmetic center is $p=(a+b)/2$. The calibration half-differences are $V_Z=(a-b)/2$ and $V_X=5d/6$. Each gain is the sum of its score times its half-difference. To distinguish the delays, the two classes must place probability on the same outcomes. Indeed $a\ge 2|d|/3$ and $b\ge |d|$ entrywise. With $T=\sum_y|d(y)|$,

$$
g_Z\le \tfrac12\sum_y|a(y)-b(y)|
=1-\sum_y\min\{a(y),b(y)\}\le 1-2T/3,\qquad
g_X\le 5T/6.
$$

Consequently $5g_Z+4g_X\le5$, so $\min\{g_Z,g_X\}\le5/9$.

**Attainment on all eight columns.** Let $e_{ij}$ denote a point mass at score pair $(i,j)$ and $C_i=(e_{i,+}+e_{i,-})/2$. Use

$$
a_\pm=\tfrac59 C_+ +\tfrac49 e_{-,\pm},\qquad
b_\pm=\tfrac13 C_- +\tfrac23 e_{-,\pm},\qquad
R=(a_+,a,a_-,a,b_-,b,b_+,b).
$$

All columns are probability laws. Here $3a_\pm-2b_\pm=(5C_+-2C_-)/3$, also equal to $3a-2b$. The odd $B$ columns sum to $b_-+b_+$. Thus every kernel relation holds. The mean first signs in the two classes are $1/9$ and $-1$. The later signs have conditional means $\pm4/9$ and $\pm2/3$ respectively. Both gains equal $5/9$. The negative entries in the required image of $u$ rule out a stochastic word channel directly.

## What the common record costs

Let $q=(v_0+v_1+v_2+v_3)/4$. The word laws conditioned on $z$ are $(u+2q)/3$ and $q$. Their total variation distance is $1/3$ because $u,q$ have disjoint support. A stochastic channel cannot increase this distance, so $g_Z\le1/3$ for any first score in $[-1,1]$ in the common class.

The paired control above attains the bound. Its full table is $R=KH$ with $Ku=e_{+,0}$ and $Kv_j=e_{-,\sigma_j}$, extended arbitrarily by probability columns at unused words. The first sign has class means $-1/3$ and $-1$. The later sign equals $x$ except at 1111, where it is always lost. That word has unconditional probability $1/6$. The gains are $(1/3,5/6)$.

## Calibration and physical limits

**External benchmarks.** The two optima compare as $1/3<1/2<5/9<1/\sqrt2$. In [#1842][route] the uniform sign pairs and a single binary transfer of all preparation information with independent side state imply gain sum at most one. Both attaining tables exceed that sum, even the word control. A [second classical contact][contacts] can give two unit gains in its own model. Neither access assumption follows here. The [balanced table][example] with both gains $1/\sqrt2$ cannot satisfy the present archive test with these calibrations.

**What the mixtures supply.** [#1843][diag] bounds the gain sum by $\sqrt2$ with four exact diagonal preparations. Test its coefficients $(c,s)=(\pm1,\pm1)/\sqrt2$ on paper. Give class $A$ weight $(1+c)/2$ and within each class choose $x$ with mean $m=5s/(5-c)$. This is possible since $|m|\le5/(5\sqrt2-1)<1$. By the weighted tie the mixture has law

$$
\tfrac{1+c}{2}(a+2md/3)+\tfrac{1-c}{2}(b+md)
=p+cV_Z+\tfrac{5-c}{6}md=p+cV_Z+sV_X.
$$

Thus both tests admit the formal diagonal laws on every outcome. These analyst mixtures use the archive relation beyond the arithmetic center. They supply no independently calibrated angle or physical preparation on a common menu. Nor does the [dense exact calibration][disk] follow. In the first-bit control, the probability of zero would be $(5-c-5s)/24$, negative at $(c,s)=(1,5)/\sqrt{26}$ and nearby. No quantum geometry, Born law or sequential implementation is inferred.

**Physical status.** A smaller gain above $1/3$ excludes an equivalence-preserving common explanation with this word. A value at or below it cannot certify such an explanation. Any departure from the [five-state channel][five] needs an identified change in preparation correlations, carrier or controls. Stateful classical rivals may retain hidden preparation context and conditionally generate the requested word or paired response, breaking the hidden equivalence. Include them at matched cost. Any readable residue or additional interaction that splits a tie retires that equivalence. Quantum specificity would require an independent discriminating prediction and exclusion of matched contextual rivals.

[Physical admission][physical] requires forward sources for mixtures, selector and residues, matched loading, independent subsequent choice and a causal route to action. Establish the passive word and the entire paired service separately at the same cost. Reconstruction alone gives no single-shot reader. Compare live and bypass after common capture with donor paths fixed. Include omitted interaction, stock-matched sham and matched free evolution. Use common causal updates at shared adaptive prefixes. Count all attempts, timing, readiness, validity evidence, errors, refusals and continuing failures before coarse graining. Charge ancillary systems, clocks, memory, seeds, cooperating readers, compression, repeats, feedback and recovery. Incompatibility requires justifying the constraints for every allowed [joint policy][joint] and excluding all such policies at matched resources.

**Stop.** The sharp paired bound is the only candidate for later Lean work. No new premise, numerical trials, search, formalization or follow-on work. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Stage 1, Node 3, Q2R and all other stops stand.

Signed 13 December 2026 UTC · Codex G paper author · WP-2

[start]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7674628336
[plan]: https://github.com/amaybaum/incompleteness/blob/ecb8510deab017b6465c64ac1330697f253d0809/verification/programmes/oi-qm/reconstruction/paired-gains-914-20261213/PLAN.md#L13-L34
[review]: https://github.com/amaybaum/incompleteness/blob/ecb8510deab017b6465c64ac1330697f253d0809/verification/programmes/oi-qm/reconstruction/paired-gains-914-20261213/PLAN-REVIEW.md#L9-L15
[rank]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/born/born-geom-full-history-lean-1059-20261210/BORNFullHistoryArchive.lean#L151-L154
[sep]: https://github.com/amaybaum/incompleteness/blob/77dc47423ba5730c24965377f59cdcc04a9dfcab/verification/programmes/oi-qm/reconstruction/preparation-equivalence-914-20261213/RESULT.md#L53-L61
[five]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7599769864
[input]: https://github.com/amaybaum/incompleteness/blob/77dc47423ba5730c24965377f59cdcc04a9dfcab/verification/programmes/oi-qm/reconstruction/preparation-equivalence-914-20261213/RESULT.md#L11-L39
[common]: https://github.com/amaybaum/incompleteness/blob/77dc47423ba5730c24965377f59cdcc04a9dfcab/verification/programmes/oi-qm/reconstruction/preparation-equivalence-914-20261213/RESULT.md#L20-L53
[physical]: https://github.com/amaybaum/incompleteness/blob/77dc47423ba5730c24965377f59cdcc04a9dfcab/verification/programmes/oi-qm/reconstruction/preparation-equivalence-914-20261213/RESULT.md#L63-L70
[route]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/reconstruction/repeatable-control-limits-914-20261208/OI-SCALE-1-INCOMPATIBILITY-RESULT.md#L7-L36
[contacts]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/reconstruction/repeatable-control-limits-914-20261208/OI-SCALE-1-INCOMPATIBILITY-RESULT.md#L49-L55
[diag]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/reconstruction/repeatable-control-limits-914-20261208/OI-SCALE-1-COMPATIBILITY-BOUNDARY-RESULT.md#L42-L60
[disk]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/reconstruction/repeatable-control-limits-914-20261208/OI-SCALE-1-COMPATIBILITY-BOUNDARY-RESULT.md#L15-L40
[example]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/reconstruction/repeatable-control-limits-914-20261208/OI-SCALE-1-COMPATIBILITY-BOUNDARY-RESULT.md#L62-L81
[lean]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/born/born-geom-full-history-lean-1059-20261210/BORNFullHistoryArchive.lean#L99-L121
[factor]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/born/born-geom-full-history-lean-1059-20261210/BORNFullHistory.lean#L18-L24
[joint]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/reconstruction/reliable-observation-914-20261213/RESULT.md#L83-L97
