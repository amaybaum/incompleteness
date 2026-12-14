# Where the fair independent split fails

**Goal link (§A.47).** Can a reader who commits two paired records use a first answer to select the next operation and still reproduce the prescribed repetition statistics?

**Analytical verdict.** In the isolated class S the [registered comparison](PLAN.md) fails already at the average over the two slots. In the relaxation with joint selection of partners, one finite common assignment reproduces all 25 two-use local totals, all 25 fixed paired count laws, all OldA tests and all ordered means. Once the fixed and OldA tests hold, one BLink product must be at least $5/100$. Its required value is $3/100$. The same obstruction holds with second lookup. It does not single out irreversible consumption as the cause.

Use the [reference table][cal] in **each** guess sector for this test only. The private block guess is fair and independent, fixed with its fallback before choices. The two correct joint masses are each $1/5$, so $G=1/2$. The procedure, program and exogenous settings are independent of the start, with mutually independent full-support fixed choices. A delivered token can depend on the start through the first reply. Keep all starts. Below, probabilities and expectations are within either sector, with single-slot law $q$. The four old Alice settings have positive event B, the four old Bob settings have positive event 0, and the fresh settings have signs $X,Y$. Old indices are modulo four with $J_t=\{-t,3-t\}$.

## The local control and the two-use totals

In S, fix the entire prior state and a common slot index sampled uniformly and independently. Each reply is a function of its own setting and that state and index. This covers both unaltered order and arbitrary local exchanges, including memory of the first slot. The resulting average is Bell local. At the other 24 laws its [accepted ceiling][local] on $\mathbb E[XY]$ is $1/5$, below $2/5$. This argument uses the preassigned slots through commitment. A local model on each separate two-by-two subtable does not give a common model.

The [finite many-box test][many] asks about the joint distribution of the **two local sums** at each fixed pair. Here is one common assignment for the entire menu. All weights below are rational witness weights. They specify no physical source law.

Take two independent labels $z_i$ uniform on $\{0,1,2,3,u\}$, one per address $i=1,2$. Use the following groups and rates.

| Group | Labels | Preliminary Alice fresh positive rate | Bob fresh positive rate |
|---|---|---|---|
| H | 0, 1 | $3/4$ | $1/4$ |
| L | 2, 3 | $1/4$ | $3/4$ |
| Z | $u$ | $1/2$ | $1/2$ |

At address $i$ the old Alice positive test is $z_i\in J_t$ and the old Bob test is $z_i=j$. The residual $u$ passes neither. Let $P,Q$ denote the numbers of fresh positives on Alice and Bob. Given the unordered pair of groups, use the following joint matrices with row $P$ and column $Q$ each in order $0,1,2$.

$$
\begin{aligned}
M_{HH}&=\frac1{16}\begin{pmatrix}1&0&0\\6&0&0\\2&6&1\end{pmatrix},
& M_{HZ}&=\frac1{64}\begin{pmatrix}8&0&0\\15&17&0\\1&15&8\end{pmatrix},\\
M_{HL}&=\frac1{16}\operatorname{diag}(3,10,3),
& M_{ZZ}&=\frac1{16}\begin{pmatrix}1&3&0\\3&2&3\\0&3&1\end{pmatrix},\\
M_{LL}&=M_{HH}^{\mathsf T},
& M_{LZ}&=M_{HZ}^{\mathsf T}.
\end{aligned}
$$

Each row-sum vector is the distribution of the sum of two independent preliminary Alice bits at the indicated rates, and the column sums do the same for Bob. For example HZ gives $(8,32,24)/64$ and $(24,32,8)/64$. Thus at any old pair or mixed pair the local totals have the same law as in two independent draws. For the mixed intersections the one-draw probabilities are Alice's rate at $j$ divided by five and the sum of Bob's rates over $J_t$ divided by five, respectively. Both fresh marginals are fair. For the fresh pair the full check is

$$
\frac{4(M_{HH}+M_{LL}+M_{HZ}+M_{LZ})+8M_{HL}+M_{ZZ}}{25}
=\frac1{400}\begin{pmatrix}49&42&9\\42&116&42\\9&42&49\end{pmatrix}.
$$

This is the convolution of two copies of the binary law with positive-positive and negative-negative probabilities $7/20$ each and opposite probabilities $3/20$ each. The assignment therefore passes the local totals test. Those totals alone lose the distinction between the two possible pairings when $P=Q=1$.

## Completing the same starts to paired records

Given the labels and totals, sample preliminary Alice bits $R_i$ and Bob bits $S_i$ independently between wings conditional on those data. On each wing use the product of its two Bernoulli weights restricted to the prescribed sum and divided by the corresponding row or column sum. These denominators are positive. The preliminary bits on either wing separately are therefore independent at their stated rates given the labels alone.

Prepare a permutation $s$ of the two indices. Outside $P=Q=1$ take identity. In that middle case choose, with independent probability $49/58$, the unique permutation aligning equal bits in $(R_i,S_{s(i)})$. Otherwise choose the one aligning opposite bits. The common start includes all these choices. Load the **actual** fresh positive bits at address $i$ as $R_{s^{-1}(i)}$ for Alice and $S_i$ for Bob. Leave all old tests at their original addresses. The supplied partner rule from Alice to Bob is

$$
\pi_\lambda(\ast,j)=s^{-1}\quad(j\text{ old}),\qquad
\pi_\lambda(x,y)=\mathrm{id}\quad\text{otherwise}.
$$

The preparation is finished before any requests. Thereafter each carrier uses only its own prepared state and actual setting. A port has no read of an initial label, the private guess, the program or a table of alternative outputs. The joint selector uses the preloaded permutation and the two actual settings before recording. There is no relabelling after contact.

* Old pairs use independent labels. At $(t,\ast)$ the pairs use old tests and $S_i$. At $(\ast,j)$ they use $R_i$ and the Bob test on the same original label, in permuted order. These give the full independent two-draw **counts** in every old and mixed context.
* At $(\ast,\ast)$ the two totals determine all four paired counts except in the middle case. There the mass of one $++$ and one $--$ is $(116/400)(49/58)=98/400$. The remaining $18/400$ gives one of each opposite cell. These are exactly twice the respective products of the one-draw probabilities.
* The entire construction is invariant under simultaneous exchange of the two indices. The matching choice is equivariant, since exchanging both indices conjugates the chosen permutation. Thus the ordered fixed pairs are exchangeable. Their counts give each double cell mass $q_e^2$ and each unordered pair of distinct cells mass $2q_e q_d$. Each ordering gets half the latter. **Slot 1 and slot 2 each have law $q$**, and their joint binary pair law in a fixed context is $q\otimes q$. This conclusion uses the witness symmetry.

OldA and BLink use identity at every applicable pair, including the inverse in Bob's order. All their constants pass the count tests. Pairs outside those menus are tested as fixed requests only. In the orders the first contact commits address 1 and the second uses address 2. The second lookup control gives the same addresses here, with zero repeats or omissions. For any actual selected leaf, $D_e=C_e$ on this witness because the addressed responses in that leaf are the same as in its fixed context. Each ordered slot separately has the required joint leaf masses, including zeros. OldA has independent labels across contacts even with outcome-controlled requests. Hence all its second moments and the cross-context products for every opposite Alice answer and both Bob answers hold. BLink passes every mean. Opposite answers on different BLink requests need a further test.

## One OldA and one BLink switch rule out the full comparison

The following proof applies to **any** proposed common starts at this split. It does not require exchangeability. In a fixed context let $M,N$ count local events, $K$ their intersection, and $I_M=\mathbf1_{M=2}$. The fixed count moments give

$$
K(M-1)=N I_M,\qquad
\mathbb E[N I_M]=2q_K q_M,\qquad
\mathbb E[MN]=2q_K+2q_M q_N.
$$

The first identity checks $M=0,1,2$ directly. The other two follow by summing the cell moments and subtracting $\mathbb E K$ where appropriate. This uses a single fixed context each time. Common local counts across contexts follow from using each addressed response once at fixed requests.

**OldA.** Let $U$ count Alice positives at 3, and $V,W$ Bob positives at settings 0 and 1. Ask Alice 0 first, requesting Bob 0 after B and Bob 1 after its complement. Write $d,e$ for the counts of those two paths with positive Bob replies. Single use gives $d\le V$ and $e\le W$ because the addressed replies selected at a given setting are a subset of its two responses. By $0\in J_0$ and $1\notin J_0$ both measured means are $2/5$, exactly the respective means of $V,W$. The nonnegative deficits vanish on every positive-weight start. Thus the switched product test gives $\mathbb E[VW]=\mathbb E[de]=2/25$. For the second lookup removal, each path instead agrees with its corresponding fixed cell by the index lookup itself, including if a partner is reused across settings. The same two caps and conclusion follow.

Since $J_3=\{0,1\}$ the fixed moments give $\mathbb E U^2=28/25$, $\mathbb E V^2=\mathbb E W^2=12/25$, $\mathbb E[UV]=\mathbb E[UW]=14/25$. Hence

$$
\mathbb E[(U-V-W)^2]=(28+12+12-28-28+4)/25=0.
$$

This proves $U=V+W$ on the common support. No prior identification of joint cells across procedures entered this argument.

**BLink.** Ask Bob fresh first, taking Alice 3 on $Y+$ and Alice fresh on $Y-$. Write $a,b$ for the respective path counts with positive Alice replies. If $U=P=2$ and $Q=1$, both available Alice addresses are positive at **each** request and Bob supplies both signs. The actual contacts force $a=b=1$ even if a second lookup reuses an address. In every case

$$
U I_P\ \le\ U I_Q+(2-Q)I_P+ab.
$$

Indeed $Q=0,2$ follow from $U\le2$ and nonnegativity. At $Q=1$ the only case needing $ab$ is the forced one. Applying the fixed identities gives

$$
\begin{aligned}
\mathbb E[U I_P]&=\mathbb E[(V+W)I_P]=2(3/20+3/20)(1/2)=30/100,\\
\mathbb E[U I_Q]&=2(1/10)(1/2)=10/100,\\
\mathbb E[(2-Q)I_P]&=2(3/20)(1/2)=15/100.
\end{aligned}
$$

So $\mathbb E[ab]\ge5/100$. The required switched product is $2(1/10)(3/20)=3/100$. This is an incompatibility in the actual ordered counts, independent of whether an arbitrary BLink path transfers to a fixed cell. The same forced case holds for the corresponding two **fixed** counts on these starts. Their product also misses the target. The conclusion needs the stated OldA inputs and fixed moments. It makes no separate claim about BLink alone.

**Formal interface.** In [Benchmark.lean](Benchmark.lean), `Pairing.Benchmark.from_contacts` starts with the responses at both addresses for Alice $0,3,\ast$ and Bob $0,1,\ast$, together with the six pairing bits for $(0,1),(0,0),(\ast,\ast),(3,\ast),(\ast,0),(\ast,1)$. Project each finite start to these marks while keeping its sector weight. The four fixed joint counts `I,J,K,L` use the intersections for $(P,V),(P,W),(Q,U),(P,2-Q)$, respectively. Reversing the order for $K$ preserves counts since the inverse permutation pairs the same addresses. The theorem derives the carrier inequalities from the [two contact rules](Pairing.lean) for either value of the reuse flag and bounds the product from the listed raw moments. Its combined certificate bounds $V+W-U$ by its square when positive and $VW$ by $de+2(V-d)+2(W-e)$. The conversion of the probability tests into those raw moment equations, the mapping of settings to marks and the witness construction are analytical.

## Checking all BLink products on the witness

For the program taking old $t$ on plus and fresh on minus, let $c_t$ be the expected product for both Alice answers positive. This is also the product expectation of the two corresponding fixed counts on the same start. Only $Q=1$ contributes. The plus address must carry a label in $J_t$ and the minus address must have positive $X$. Given $P=2,1,0$ that latter test succeeds with probability $1,9/58,0$, respectively, conditional on the labels and Bob bits. Using the matrices above gives

$$
\begin{aligned}
400c_3&=24+15/4+(17/4+8)\,9/58,\\
400c_1&=(3\cdot17/4+72)\,9/58,\\
c_0&=c_2=(c_3+c_1)/2.
\end{aligned}
$$

Here the plus address belongs to H in HZ with probability $1/4$ and in HL with probability $1/10$ given $Q=1$. It belongs to L in LZ with probability $3/4$. Within each group old labels are uniform. Already HH alone contributes $24/400$ to $c_3$.

Put $r_t=q(B,Y+\mid t,\ast)$, which in old index order is $(2,3,2,1)/10$. In the reverse program taking old on minus the corresponding entry is $2/5-r_t-c_{t+2}$ by simultaneously interchanging H and L via $z\mapsto z+2$ on old labels and reversing both fresh signs. This preserves the preparation and the matching rule. For the two programs the old-positive row totals are $r_t$ and $2/5-r_t$, and the fresh-positive column totals are $3/20$ and $7/20$. These totals follow from the fixed counts on $Q=1$. Each table sums to $1/2$. Subtract the indicated positive-positive entry from each margin to obtain both mixed entries, then take the remainder for both negatives. The independent product targets instead put twice the product of the two margins in the positive-positive entry. In the first orientation $c_t$ differs from $2r_t(3/20)$ for each $t$. By the sign exchange the reverse also differs, and fixed margins propagate the discrepancy to every cell. This checks both guesses and all opposite-sign BLink comparisons at the feasible earlier layers.

## Delivery, records and attribution

Use [F3's clock and services][clock] twice with separate contact latches, measured from the same preassigned block schedule. In the orders, per contact take the first response, read its latch and one selector entry, transmit the token, gate the actual request, commit the reply and address, then close the late window. Finish the first commitment before the next token. Keep the unconsumed-address flags. In fixed runs take both actual requests at their scheduled slots with no selector transmission. Keep both returns private until both contacts close. Charge all state preparation and storage, the joint selector and setting inputs in the relaxation, every clock, write, copy, delivery, status, reply, flag and log. Reserve the same loads, space, helpers and deadlines for matched controls, including dummy capacity, and charge a second lookup separately where enabled.

For each contact the same recipient can stop, read its retained first answer or test a prescription against the stored actual setting, with two paid service slots after the block and a log extending through each action. Include the separate equal-cost postcommit address read on the audit copies when enabled. No service rewrites a prior record. At matched actual prefixes on the same start this witness has the same addresses, answers, consumption and service responses in the ordered and corresponding constant controls, provided the earlier requests and available services match. A different earlier request, program trace, schedule, helper or address can distinguish records. No constant matches a block of two distinct requests.

On sham delivery use the original token. On timely independent substitution use the replacement. On a block or delay use setting 2 at the gate, record absence and retain any late arrival separately. Test the prescription against the actual setting even when fallback happens to agree. Reject stale, duplicate, invalid or late replies as timely evidence. For example at the first OldA contact above the mass of B with a Bob positive is $1/5$ on time and zero at fallback. At the first BLink contact above the mass of $Y+$ with B is $1/10$ on time and $1/5$ at fallback. A timely substitution of 2 repeats the actual-setting effects with a different delivery status from absence. Use the same rule at contact two without changing consumption history. Preserve powered closes, exhaustion, misses, failures and outgoing state on all attempts, with the registered binary fallbacks. The ideal witness has no faults. Any positive ideal failure mass defeats the match.

In fixed runs Alice's local addresses and replies are independent of Bob's choice at fixed start and own request. Bob's **binary** sequence law is independent of Alice's setting. His address sequence can change for an old request when Alice changes to fresh. For example in ZZ with $P=Q=1$, equal preliminary bit sequences and the opposite matching choice, $s$ swaps the addresses. All these conditions have positive probability. The first address read can therefore distinguish Alice's choice in distribution. Even before a read the joint selector needs both settings and its helper log can expose them. Keep such logs, clocks, failures, copies and later returns in the audit. The private later comparison explicitly uses the other wing's returned data. These services supply no causal isolation. The scored public fields remain only the original binary outputs.

**Negative control and scope.** The [E2 perfect split][e2] is a different extension. [F3][f3] already excludes the required representation **within Bob's order alone** in its guess-3 sector. A common representation of the fixed paths and the switched paths with the required zero for $Y+$ taking 3 and $Y-$ taking fresh would give a squared length of $-5$ in count units. No new fit is needed. The fair-split contradiction rules out the tested comparison at that split only. Removing the switched second moments leaves a witness even with all fixed moments. Removing access to paired records leaves the local totals test and loses the relevant coincidence data. Neither supplies an isolated implementation, a new source law, a transfer to fresh settings per contact or a native physical mechanism.

[cal]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/history-origin-914/PLAN.md#L1
[local]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/history-boundaries-914/E3.md#L1
[many]: https://arxiv.org/abs/1708.03067
[clock]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/history-origin-914/F3.md#L1
[e2]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/history-boundaries-914/E2.md#L1
[f3]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/history-origin-914/F3.md#L1
