# What the initial material must supply

Extension by the coordinating writer after comparison. Same H,C laboratory as [CONTACTS](CONTACTS.md), now n carriers with q fixed and known. The p string has *arbitrary* probability mass $\mu$ on $\mathbb F_2^n$. Include auxiliary stock and all side information. With a prior public signal the formulas apply to the conditional law and resources per signal. Experiments on hidden-labelled extra matter omitted from this account may invalidate the result.

## 1. Exact best success on a selected record

Name k delivery sites. Evaluate the largest posterior point probability of their complete contents over all fixed circuits and all nonempty exterior records. This also gives the optimum with admissible transcript-controlled choices, since every leaf is scored under its frozen word with the same full-support geometric fibres, using the actual weights on them. Require the branch condition for all physically possible starts. In the formula all strings, including zeros of the weight function, count as points of the ambient binary space.

$$
P_k^{\mathrm{branch}}
=\max_{x,\,\dim U=k,\,\mu(x+U)>0}\frac{\mu(x)}{\mu(x+U)}.
$$

*Upper.* The map from p to exterior q and delivered contents is affine. On the kernel of the exterior map the delivered linear part has rank k by section 3 of CONTACTS, calculated on the **ambient** space. Choose a k-dimensional subspace U of that kernel on which this part is injective. Each exterior fibre partitions into translates of U. In each translate at most one string wins a given full guess. Sum the bound over translates. The argument applies even when physical weights are zero on some strings. Full conditioning is at least as powerful as a coarser event.

*Attainment.* Any invertible binary change L of the p coordinates is made by C gates since elementary row additions and exchanges generate it. The q part changes by inverse transpose and stays known. Choose L sending U to the first k coordinates. Apply H to every other wire and keep those q's. One exterior string selects exactly $x+U$ and has probability $\mu(x+U)$. Within it the target distinguishes all its members. The claim concerns a **guess** and the concentration on some full state. For a prescribed target and a physical release decision, translation to the desired value and a decision device may cost extra. For the original q=0, prediction of p=0 on the selected branch is directly a prescribed zero preparation when the maximizing string is 0. Standard elimination uses at most quadratic many C gates with arbitrary pair access and at most n lane switches. Nearest-neighbour routing on a line gives a cubic upper bound. Retaining independent copies costs another blank per exposed bit. With independent blocks and an actual selector, r attempts at probability s succeed with probability $1-(1-s)^r$. Expected trials to first success are $1/s$ for strictly positive s. This requires a renewable distribution and access to the success signal.

In particular, for $M=\max_x\mu(x)$ and $m=\min_x\mu(x)$,

$$
P_1^{\mathrm{branch}}=\frac M{M+m},\qquad
P_k^{\mathrm{branch}}\le\frac M{M+(2^k-1)m}.
$$

Indeed any two distinct strings form an affine line. Consequently a gap from certainty uniform in all selected outcomes and stock sizes holds **if and only if** the ratios M/m stay bounded. A single missing string suffices for exact conditional exposure. Exact protection at one half demands the uniform distribution on each full p stock given the specified q and prior signals. The contact algebra cannot manufacture this distribution from arbitrary starts. With finite mixtures supported on generated preparations, instead unfold their actual protected history. A conditional law on an already processed subsystem need not have fixed q.

## 2. Three different meanings of an accurate prediction

**One fixed target and one fixed word, any end decision, no abstention.** With TV normalized to half the sum of absolute differences and $\mu_d(x)=\mu(x+d)$,

$$
P_1^{\mathrm{fixed}}
=\tfrac12\left(1+\max_{d\ne0}\mathrm{TV}(\mu,\mu_d)\right).
$$

The same nonzero kernel vector d pairs the strings on *all* exterior fibres of the word. The two have different target values. Credit at most the larger weight in each pair. Sum the pairwise maxima. Exposing all coordinates transverse to d as in section 1 gives exactly the pairs. The judge can choose the larger weight in each one. A possibly large lookup table is part of this final score. For selected targets from a common disjoint exterior and for choices using new data on released candidates see [C](../C/DEPTH.md). Protected choices of later operations can exceed this fixed-word optimum. C gives exact examples and a recursion for the stronger controller. An arbitrary schedule with uncharged information is outside both.

**One fixed word, k fixed targets, actual affine predictions.** If the complete guess must be an affine bit string on the retained record, the optimum for the average success is

$$
P_k^{\mathrm{aff}}=\max_{\dim L=n-k,\,x}\mu(x+L).
$$

The error string is affine and has rank at least k since its linear part on the exterior kernel does. Its zero set is empty or lies in an affine flat of codimension k. Conversely choose an invertible change whose first k p coordinates fix just these k equations. Their desired values and the new known q values can be held on supplied visible registers. This also shows the optimum for prescribed all-zero output with initial q=0 can depend on whether one can translate the winning flat. The result as stated is for scoring. For k=1 this is the probability of the more likely value of the most biased nonconstant parity. In particular, for independent bits with $\Pr(p_i=0)=u>1/2$ it is u since the bias of a parity on j bits is $(2u-1)^j$. No nonlinear table of answers is needed for the optimum in this category.

**Selected outcomes and full end decisions can do much better.** For those independent biased bits, take q=0 and apply each C from i to 1 for i greater than 1. Then apply H at every such i. The exterior shows $p_i+p_1$ while the first carrier stays $(0,p_1)$. All zeros occur with probability $u^n+(1-u)^n$ and give posterior $u^n/(u^n+(1-u)^n)$ on zero. It tends to one for every fixed bias, and remains below one for each finite stock when $u<1$. Even on all runs an unrestricted decoder can choose the lighter of the two complementary strings by Hamming weight. Hoeffding gives error at most $\exp(-2n(u-1/2)^2)$. An internal affine register cannot compute this majority on unrestricted inputs. Conditioning, raw control, implementation of a decision function and scoring are separate questions.

## 3. Stationary laws and changes of scale

Suppose the available stocks are successive prefixes of a stationary binary process with fixed known q. An equipment-uniform gap for the branch experiment forces this process to be the fair product law. Indeed a common bound R on M/m implies each length-n probability is at most $R2^{-n}$. Choose any block of length j and count its frequency at N disjoint successive positions spaced j apart. Under fair product the mean is $2^{-j}$ and the mean squared deviation is at most $1/(4N)$. Under the other law the same squared deviation has expectation at most $R/(4N)$. Stationarity makes the expected frequency equal to the probability of that block. Its distance from $2^{-j}$ is at most $\sqrt{R/(4N)}$ for every N. Hence all finite blocks have the fair product probabilities. No ergodicity was assumed.

This stringent statement concerns even rare records. For all-run discrimination the shift formula gives $\max_d\mathrm{TV}(\mu,\mu_d)\ge\mathrm{TV}(\mu,\text{uniform})$ by averaging shifts. If a block frequency converges in probability to a different constant than under fair product, these laws separate and the unrestricted fixed-word success tends to one. In contrast let a fraction $\alpha\in(0,1)$ of the law be fair product, and the rest a single infinite zero string. This is stationary. For every n a nonzero shift has TV $1-\alpha$, so the average optimum remains $1-\alpha/2$ while the branch optimum tends to one. For a nonstationary process a single biased first bit with all others independently fair can keep M/m bounded at every size. No unique natural ensemble follows without the operational and statistical premises.

## 4. Evidence

Access.lean proves a weight inequality for arbitrary natural weights between lo and hi, so $(\mathrm{hi}+\mathrm{lo})$ times successful mass is at most hi times accepted mass. It uses pairing, including abstention, on a uniform underlying direction law. The ratio optima, stationary implication and physical synthesis above are analytical. C independently tested, generalized and delimited the fixed-word conclusion. See forecast.md and priors.py. All conditional calculations count failed runs. No inference of silence is made.
