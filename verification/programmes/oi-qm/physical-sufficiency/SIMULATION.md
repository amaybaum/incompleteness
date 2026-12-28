# An exact prediction can be impossible to implement

**A + D · #2092 · goal link to #1973 M1 and M5.** Suppose the physical state description is the probability p of a yes reply from an unknown preparation, $0\le p\le1/2$. A proposed operation supplies a bit of law $g(p)=1/2-p$. It preserves every equivalence on this descriptor. A builder gets only independent replies at p, private randomness independent of p, classical computation and a stopping decision. The builder does not get p itself, other side information or a primitive source of the desired bit. Measure cost by number of source requests. Count all launches.

For a device with yes probability h write $e=\sup_p|h(p)-g(p)|$. The infimal errors in the two resource models satisfy

| Resource | Lower bound | Constructive upper bound |
|---|---|---|
| Hard deadline of n replies, $n\ge1$ | $1/(20\sqrt n)$ | $1/(4\sqrt n)$ |
| Uniform expected replies at most B, $B\ge1$ | $1/(80B)$ | $1/(4\lfloor2B\rfloor)$ |

These are order-sharp bounds. The constants in this table are not claimed optimal. **No almost surely finite procedure is exact**, regardless of its mean. At $p=1/2$ every finite string has positive probability. A zero yes probability therefore rules out any yes decision at every finite stopping time under every p, including with a continuous independent random tape. Take the countable union. At zero the target should be one half. This is the interior-zero obstruction from the Bernoulli factory problem.

## Fixed deadline

Use the empirical frequency $\hat p$ and report yes with probability $(1/2-\hat p)_+$. Its upward bias is $\mathbb E(\hat p-1/2)_+\le \mathbb E|\hat p-p|/2\le1/(4\sqrt n)$, by centering and the variance of a sample mean.

For the converse pad every stopped procedure to n draws. Conditional on a full input string it has some probability in $[0,1]$ of yes. Put $a=1/(4\sqrt n)$ and $p_1=1/2-a$. Squaring the likelihood ratio of $p_1$ to the fair law gives $(1+4a^2)^n$ times the likelihood ratio of $p_2=1/2-2a/(1+4a^2)$ to that law. Apply Cauchy–Schwarz with weights equal to the fair string probabilities times the (nonnegative) conditional yes probabilities:

$$
h(p_1)^2\le(1+4a^2)^n h(1/2)h(p_2).
$$

If $e\le a/5$, division by $a^2$ gives $16/25\le e^{1/4}\,11/25$, impossible. The exponential denotes the natural exponential here. This lower bound applies to arbitrary adaptive rules. Signed estimator coefficients unconstrained by probability would evade it.

## Mean deadline

Flip a private fair coin. On one side return no immediately. On the other use a walk starting at zero. A source no is an up step of probability $u=1-p$, a yes is a down step of probability p. Stop on an initial down step or the first subsequent return to zero, returning no. Return yes on hitting positive integer L. Thus the first up step may itself succeed. The finite absorbing interval gives finite mean even at zero drift, since a block of L up steps suffices.

Conditional on trying the walk, let $s_L$ denote the success probability, $r=p/u$ and $\mu=u-p$. Solving the nearest-neighbor harmonic recurrence with boundary values 0 and 1 gives

$$
s_L=\frac{u}{\sum_{j=0}^{L-1}r^j},\qquad
0\le s_L-\mu=\frac{u r^L}{\sum_{j=0}^{L-1}r^j}\le \frac{p}{L}.
$$

The geometric solution extends continuously to $r=1$. The last inequality uses $Lr^{L-1}\le\sum r^j$, with $r=0$ direct. Hence the thinned yes probability has excess at most $1/(4L)$. For positive drift the expected final displacement is $L s_L-p$ and equals $\mu$ times the mean stopping time by summing expected increments on the event the next step is requested. It is at most $L\mu$ by the same bound. At zero drift the conditional mean including the first step is $1+(L-1)/2$, using the recurrence with solution $i(L-i)$ from interior position i. Thus the device uses at most $L/2$ requests on average. Take $L=\lfloor2B\rfloor$. Long unlucky walks have no fixed cap when $L>2$. This is an autonomous stochastic stopping rule given the stated controls.

Conversely compare the fair source with $p_1=1/2-a$ for $a=1/(16B)$. Relative entropy of the stopped tape in this order is at most

$$
B[-\tfrac12\log(1-4a^2)]\le 3Ba^2.
$$

Indeed the log likelihood is a sum of bounded per-request increments. The event of taking the next sample is determined before it arrives. The mean is finite and independent coins contribute zero. Data processing to the decision bit and the inequality $D(P\|Q)\ge\sum(\sqrt P-\sqrt Q)^2$ bound this below by $(\sqrt{h(p_1)}-\sqrt{h(1/2)})^2$. The inequality follows from $-\log x\ge 1-x$ at square-root likelihood ratios. If $e\le a/5$ the latter square is at least $a/5>3Ba^2$, a contradiction. Only the fair-source mean was needed for this lower bound.

## Physical interpretation

The builder can be arbitrarily well renewed. Even supplying unlimited independent specimens leaves an exact finite-stopping obstruction. A calculator told p could give the exact numerical prediction. An accepted coin with the desired response would trivialize the construction. Neither is a resource in this test. Predictive sufficiency, physical substitutability and cost of certification are separate questions.

The walk and likelihood arguments are analytic. [Exact finite controls](access_check.py) check the formulas and resource conventions. No optimal constants or microscopic realization of the source are asserted.
