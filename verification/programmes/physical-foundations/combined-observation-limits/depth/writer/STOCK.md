# When does enlarging the laboratory remove the loss?

Let $G=\inf[(1-A)+(1-B)]$. All calculations below count every trial. The decoder knows which word it ran. Its knowledge of the auxiliary stock is its law and whatever the declared contacts actually reveal. For the formulas with rich controllers, all finite stocks are available and a finite decision table on the committed readings is allowed. The upper bounds on what can be achieved do not require observers to compute optimally.

## One apparatus size, including two full recipients

Fix n auxiliary carriers, with known current zero and arbitrary hidden-string law $\mu$ on the binary cube. Absent strings have weight zero. The source is independent and uniform on four values. Let

$$
D_n=\max_d\operatorname{TV}(\mu,\mu(\cdot+d)),\qquad
P_n=\tfrac12(1-D_n)=\tfrac12\min_d\sum_h\min(\mu(h),\mu(h+d)).
$$

Here $P_n$ denotes the optimum parallel displacement cost, called $P₀$ in [A](../A/DEPTH.md). A reserves H for the mass of the least likely half. These quantities need not coincide.

For a **fixed affine installation** of [the paired law](JOINT.md), $G_n\ge P_n$, for either a common current record or two assigned full recipients. To see this, impose the known current constraints on a hypothetical *full* auxiliary cube, even on inputs the actual preparation never supplies. The proof of one lost coordinate produces one translation preserving the relevant port and flipping its desired bit. That translation includes some auxiliary displacement d, possibly zero. Charge the lesser probability in each unordered pair of trials to the wrong answer. Summing over the four source values, with double counting removed, gives the expression at d. Extending the physical affine transformation to the hypothetical cube is important.

Equality holds with the following hardware. Choose a nonzero minimizing d if $n>0$. Pick an index k on its support. On the auxiliary previous slots replace $h_i$ by $h_i+d_i h_k$ for all $i\ne k$. These are reciprocal copies from i to k, so all auxiliary currents remain zero. Copy X into the kth current with the paired return. The source previous slot is now $Y+h_k$. Exchange slots on the source and all non-k auxiliaries. The kth current displays X. The other currents display the masked bit and the translated coordinates. These are physically disjoint readings. If the second decoder has the source location it still reads only the current. Otherwise move that output to an exterior site by exchange with independent transport material or let its current be copied into a new ready lane. **Count any further material** in a finite budget. The exact n-site comparison uses outputs on the given block after destructive reuse of its source, with the extra slots ignored. A display delivered outside the original block at a specified price is another optimization.

For each translated string the two possible stock origins differ by d. The masked bit changes neither of their relative weights, because Y was independently fair. Pick the more probable origin and report the corresponding Y. This achieves X perfectly and loses $P_n$ on Y. A preliminary exchange on the target reverses the roles. For $n=0$ the formula still gives the uniform lower bound, without a promise of sufficient recording hardware. The physical table for a general stock can be large and nonlinear. This attainment statement is conditional on a usable decoder. Granting a mathematical decoder gives an obstruction even for teams without it.

## Adaptive control can change the answer

Lead A's [stock survey](../../exploration/A/FIRST.md) covers a particular controller with a classical archive. It can retire each measured site, keeping the current and giving up all other active influence from that site. Earlier answers can steer later tests. The writer's fixed-word formula must **not** be used as a lower bound against all these strategies.

For example, index the four hidden bits by the binary expansion of the integer. Use equal weights on $0,1,2,3,8,9,12,14$. Every nonzero displacement makes at least one supported pair overlap and the smallest summed loss for fixed controls is $1/8$. Read the high digit first and retire that carrier. In the lower half, displacement 4 sends the supported set to a disjoint set. In the upper half displacement 3 does the same. Both moves stay in the observed half. The common two-bit test is perfect on every trial. The saved high digit selects a **physical** masked measurement circuit before the late request. A downstream statistician with both tables but without that switch cannot implement this change to the earlier interaction. This attacks a finite fixed-word claim, not the fair-stock proof. No new target preparation is used.

A simple common lower bound for this adaptive class is the mass of the least likely half of the stock strings. Under the uniform comparison law each common-read leaf pairs starts with a flipped target. The probability of both answers being correct is at most half. For simultaneous completion of the two classical decoders, the set of trials with at least one error therefore has at least half the uniform mass. Among all such sets the least actual mass is obtained by taking the least probable half of strings, including all four source choices for each. Include independent coins by conditioning. This argument needs a controller whose comparison behaviour is defined on the **entire** cube and a common classical record. For a product of possibly unequal binary biases, complementing all bits reverses the probability ranking (for positive weights the product of opposite weights is constant, then use continuity). Thus $P_n$ attains this lower bound. The finite example above and the different sparse test in [joint.py](joint.py) show why assumptions on correlations matter.

## One stationary supply, arbitrarily large finite laboratories

Write U for the law of independent fair bits and $\mu_n$ for the prefix laws of one stationary stock. Define

$$
c=\inf_{n,h}2^n\mu_n(h).
$$

This is the largest weight of a fair independent component in the measure. Consistency gives nonnegative residual prefix probabilities. The fair law alone gives loss at least $1/2$, so the mixture gives at least $c/2$ even in A's adaptive model. This argument needs no recognition of the component. For the converse, fix a block of length k having stock probability at most $(c+\epsilon)u$ where $u=2^{-k}$. Let E be the event that it appears in at least a fraction $(1-\delta)u$ of m disjoint consecutive blocks. Stationarity and Markov's inequality give $\mu(E)\le(c+\epsilon)/(1-\delta)$. Under U those blocks are independent, so $U(E^c)\le(1-u)/(m\delta^2u)$. Average the full overlap sum in $2P_{mk}$ over uniformly random displacements. On E bound the minimum by the undisplaced weight and on its complement by the displaced weight. The latter averages to the uniform weight. Hence

$$
2P_{mk}\le \frac{c+\epsilon}{1-\delta}+\frac{1-u}{m\delta^2u}.
$$

Take m arbitrarily large first, then let the errors decrease. Thus **$G=c/2$** in the rich fixed-word and retirement models, despite their finite difference. The same bound applies in the disjoint-register fixed model when the stipulated decoder and physical register controls are available. This is a statement about arbitrarily large finite tables and supplies. It need not give efficient manufacture. Stationarity, a whole stock available as specified and an independent source are substantive. A missing prefix alone does not suffice without stationarity. See A's three-bit nonstationary example.

Changing a requirement from accuracy on every accepted branch to the unconditional mean matters. If the supply is a mixture of fair independent bits and one repeated bit, knowing a rare branch can make guesses excellent. Nevertheless any nonzero fair component protects a positive mean price. This paper conclusion concerns old bits. It does not relax the preparation or conditional-delivery tests in #2152.

## A different path for exactly the same random material

Lead C's [contact](../../exploration/C/FIRST.md) reads one of the old coordinates U and masks the other V by a first disturbance $R_t$. Subsequent disturbances can reach the team but the original return path does not. At a horizon n the best first time has loss
$$
\min_{1\le t<n}\sum_z\min\{P(R_t=0,R_{t+1:n-1}=z),P(R_t=1,R_{t+1:n-1}=z)\}.
$$
The full-team upper grant $(U,V+R_t,R_{t+1:n-1})$ proves the bound. Alternating the two reads recovers the indicated future disturbances as differences of readings two ticks apart, with a known correction for the flip. The last disturbance cannot yet affect a reply. The private track, absence of a bypass and the ability to implement a finite predictor matter. For stationary material let $e(\mu)$ be the limiting Bayes error of guessing a bit from its future. It is the infimum over all finite future windows by approximation of events in the binary product sigma field by cylinders. This model has $G=e(\mu)$.

### Combined result · Exact comparison of the two loss laws

With all those **different operational hypotheses** and the **same stationary input law**, put $g=c/2$ and $k=e(\mu)$. Then

$$
0\le g\le k<1/2\quad\text{or}\quad(g,k)=(1/2,1/2).
$$

Every such pair occurs. The fair component costs $c/2$ in both. If k is one half, no finite future word can bias the preceding fair digit, so the chain rule and stationarity give the fair product law. Conversely take a mixture with weight $2g$ of U and residual weight $1-2g$ of independent bits with probability $p=(k-g)/(1-2g)$ of a one. For $g<1/2$ this gives $0\le p<1/2$. The residual all-ones probabilities show the fair weight is exactly $2g$. Predicting the more common digit without looking at history attains k. Within each component no future can reduce the loss. This constructs the whole region including its attainable boundaries, without identifying the mechanisms as interchangeable.

A sharper identity writes $\mu=cU+(1-c)\nu$ for $c<1$. The stationary residual is singular to U. To see this directly, use the block test above on the residual with its fair weight zero. Choose a sequence of events with summable $\nu(E_j)$ and $U(E_j^c)$. Only U gives probability one to eventual membership. Applied to the **future** this identifies the component almost surely, since the two future laws have the same stationary marginals as the original sequences. Consequently
$$
e(\mu)=c/2+(1-c)e(\nu).
$$
Finite prediction errors converge to that of the infinite future. This identity is a limit, not a claim that a finite observer can certify the component.

### A fair-marginal experiment

Generate the same stationary symmetric Markov stock in each installation. Its first bit is fair, and the independent successive changes have probability $p\le1/2$. In C, a single next kick already yields the optimal loss p by predicting equality. This requires three contact opportunities. Through n+1 successive alternating contacts the team learns the kicks at opportunities 2 through n, while the last kick has not affected a reply. No longer future helps. In A, an invertible change of auxiliary basis gives the initial fair bit and the independent change indicators. Complement the change indicators. The optimal loss for n auxiliary sites is exactly

$$
P(K>(n-1)/2)+\tfrac12 P(K=(n-1)/2),\quad K\sim{\rm Binomial}(n-1,p).
$$

This follows from the product argument in the new basis, since the probability order is by the change count. For tied strings the most probable origin rule can break ties deterministically. Even adaptive retirement cannot improve it. As size grows the loss tends to zero for every fixed $p<1/2$. This is an operational distinction between access to collective relations and access to a causal tail. It is not a consequence of the marginal fairness or of the entropy rate alone. Charging n stock cells and charging n contact ticks are different cost measures. There is no model-independent conversion between them.
