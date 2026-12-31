# Replacing a history with a physically specified description

**A · #2092 · #1973 M1–M5.** Test a fixed list F of present readings. A reading is its event probability on a preparation. Keep the physical carriers, controls and clocks in view. Define success by predictions for later tests. Never enlarge F by definition when a test fails. Include every trial, including absence, discard, no click and early termination. The results here do not make mixing, a state space or a specified inventory of controls an OI premise.

## 1. Exact replacement and its quantitative price

Let $P$ denote any nonempty set of preparations, $F:P\to[0,1]^d$ and $g:P\to[0,1]$. Assume the **joint** image $(F,g)(P)$ is convex. This follows if every mixture is physically available and both old and new tests average over the same hidden choice. For $\epsilon\ge0$ let

$$
D_g(\epsilon)=\sup_{\|F(p)-F(q)\|_\infty\le\epsilon}|g(p)-g(q)|.
$$

Then

$$
\boxed{D_g(\epsilon)=
 \min_{b\in\mathbb R^d}\{\operatorname{osc}_P(g-b\cdot F)+\epsilon\|b\|_1\}
 =2\min_{a,b}\{\|g-a-b\cdot F\|_{\infty,P}+\epsilon\|b\|_1/2\}.}
$$

Here oscillation is supremum minus infimum. Thus the exact test is membership in the affine span **on these preparations**. In particular for all distributions on a finite microscopic space and old effects spanning $V$ with 1, the new effect is allowed exactly when $g\in V$. In microscopic notation $g(p)$ is its expectation. Testing all point masses identifies the same coefficients on the microscopic space. At zero tolerance the requested factor of two is exact. The norm is a uniform probability error, with no factor of two in total variation as a supremum of event differences.

### Proof, including missing boundary points

Let $L$ be the span of the F differences. The attainable differences $(u,t)=(F(p)-F(q),g(p)-g(q))$ form a symmetric convex bounded set C. Its projection contains a neighborhood of zero in L, since it contains the signed convex hull of a basis. Let B be the closed ambient sup-norm ball of radius $\epsilon$ and set $H=\overline C+(B\times\{0\})$.

The highest point of H over zero has height $D_g(\epsilon)$. Indeed for positive tolerance, approximate a boundary difference by actual differences, scaling down toward zero by factors approaching one if necessary. At zero tolerance, approximate $(0,t)$ by $(u_j,t_j)\in C$. Mix in a difference with projection $-r u_j/\|u_j\|$ for a fixed small $r>0$ in the projection neighborhood, with weight $\|u_j\|/(r+\|u_j\|)$. This corrects the projection exactly and the correction vanishes. Zero projections need no repair. This step matters for nonclosed preparation families.

On the projection of H the maximal height is finite and concave. Zero is in its relative interior. A supporting affine majorant there exists by finite-dimensional separation of the hypograph in the projection span. Equivalently separate the top point from the relative interior of the hypograph and use the interior projection to exclude a horizontal normal. Extend its slope b to the ambient space. Hence $t-b\cdot u\le D_g(\epsilon)$ on H. Maximizing the left side separates the two support functions, giving the first displayed minimum. Conversely any b bounds every feasible gap by the triangle inequality. Center the remaining interval to obtain the second formula. [Replace.lean](Replace.lean) proves the zero-gap equivalence independently by mixing two pairs and eliminating one coordinate at a time. The norm formula is a paper proof.

**Prediction from noisy coordinates.** Given a reported vector within $\delta$ of the true F, the minimax absolute error for a single predicted probability, over arbitrary numerical predictors, is exactly $D_g(2\delta)/2$. Two compatible preparations have intersecting report boxes. At an intersection the predictor incurs at least half their gap. Conversely use the optimal affine predictor above, clipping to the unit interval. The prediction need not be the output distribution of any physical operation on one specimen. For all record events the supremum over g of $D_g(2\delta)$ gives the largest total variation **diameter** of compatible laws, understood as a supremum. Half this need not be the minimax TV radius for a single predicted law. At a constant report allowing all distributions on three points the diameter is one. The best common prediction is uniform with radius $2/3$, since some point necessarily receives at most $1/3$.

**Finite witness.** Let $r=\dim V$. At a best uniform fit v with nonzero error e, take the vectors of basis values at active microscopic points, multiplied by the signs of $g-v$. Their convex hull contains zero. Otherwise a strict separator improves every active residual at once, and a small step preserves slack on the remaining finite set. Choose at most $r+1$ points by Carathéodory. Since 1 is in V, the positive and negative weights each sum to one half. Double them to obtain disjoint supported preparations with equal readings and gap $2e$. Conversely any such pair proves the matching lower bound. For $F(i)=i/2$ on $i=0,1,2$, the middle point versus equal endpoint mixture gives gap one for the middle indicator, with best fit $1/2$.

### What changes with the preparations?

* Point masses alone need not suffice. On those three points F is injective. No pair witnesses the nonlinear middle indicator. Closing under mixing exposes it. For any allowed family take the annihilator of the span of actual same-F differences. In a finite-dimensional convex family this span equals the intersection of the difference span with the F kernel by perturbing a relative-interior preparation.
* For a finite list of bounded measurable effects, the formula works even on arbitrary hidden spaces, provided mixtures of point masses are available and tests average. For continuous effects on compact Hausdorff spaces with all regular probability measures and an infinite list, the zero-tolerance distance formula uses the uniform closure of V. Hahn–Banach and the Riesz representation theorem give a signed norm-one annihilating measure if distance is positive. Its two parts have mass one half. The converse is integration against a difference of laws.
* On the natural numbers with countably additive laws, all singleton probabilities determine every law. Yet constants plus the span of singletons have uniform closure the convergent sequences, at distance one half from the parity indicator. In general annihilation by differences of the permitted laws can be weaker than uniform approximability. Finite-dimensionality or the dual representation above has content.

## 2. What must survive feedback?

Use a finite classical microscopic space X. A selectable action u reports a discrete label y and evolves by a subprobability kernel, with backward operator $K_{u,y}v(i)=\sum_j P(y,j\mid i,u)v(j)$. Sum of branch masses equals one. The next allowed actions and terminal tests (the listed events, constants or tests already certified in V) are available after every branch, including reuse. All microscopic distributions can be prepared for the equivalence test. A branch may be scored jointly with a terminal reading, retaining its rate. Under these conditions

$$
\boxed{\text{all finite adaptive predictions agree on each F fibre}
\quad\Longleftrightarrow\quad K_{u,y}V\subseteq V\quad\text{for all }u,y.}
$$

For necessity select just y and then each existing event in turn, also the constant. Apply §1 to these joint events and take linear combinations. For sufficiency propagate child effects $v_y$ to $\sum_y K_{u,y} v_y$ and induct. This handles randomized feedback, earlier classical records and unobserved outcomes. With countable discrete observations or regular measurable history spaces, equality of every finite cylinder determines the probability law on the generated sigma field. Almost surely terminating tests, stopping times and measurable decisions on infinite records inherit equality. A new physical boundary event outside that sigma field requires a further test. No division by a zero branch is made.

**A finite failure certificate.** Start with $V_0=V$ and repeatedly adjoin all branch pullbacks of the preceding space. Each $V_k$ is the span of fixed action and label words of length at most k followed by existing effects, including 1. Induct by prepending a single action to each word. Stabilization takes at most $|X|-r$ strict enlargements. Any failure for a given pair has a single word witness by then, even if found using feedback. Randomized controls independent of the hidden state add no new span. This length bound is sharp for $r=2$: on $0,\ldots,n-1$ retain the indicator of 0 and move each state one step toward 0. States $n-2$ and $n-1$ separate first at step $n-2$ for $n\ge3$. This is an existence test. It supplies neither the words as physical controls nor a number of trials for finding them.

**Restrictions.** For convex P use the test on P. To induct, the reachable normalized posteriors must remain in the certified family, or one must certify the appropriate continuation families separately. A single allowed preparation can hide failure everywhere else. A failed branchwise test on physically unreachable branches need not matter. Conditional probabilities without rates miss a state-dependent probability of entering the branch.

### Experiments of increasing reach

The implications run from stronger experiments to weaker ones when the menus are nested. Different apparatus definitions give different inclusions.

| Comparison | What blocks an inference in the other direction |
|---|---|
| Present readings to local actions | Keep x in a two-bit system. A swap of x and hidden h followed by reading x exposes h. If arbitrary local actions really include all permutations and there is a nontrivial binary event, they can already separate all finite distributions by spanning the singleton differences. |
| Local actions to independently initialized devices | Local operations may leave h untouched. A fresh blank, a new controlled copy from h and a meter expose it. A passive independent blank with no new coupling adds nothing. |
| Fresh to correlated devices | A fair visible bit and a fair external bit can agree or disagree surely with identical separate marginals. One comparison reveals the difference. For a readable classical reference z require equality of all subnormalized F slices, including mass. This is sufficient under branch closure controlled by z and necessary if those tests can be selected. |
| Single uses to long protocols | For $F=(0,1/2,1)$ on three hidden points a nondemolition reply has the same mean on the middle point and the fair endpoint mixture. Two independent conditional replies disagree with probabilities one half and zero. A finite depth limit fails on the countdown example. |
| Fixed words to feedback | For the **same** available kernels, all words with their full label laws suffice by the cylinder argument. Agreement of unconditioned maps does not suffice. An instrument can write a random bit and report it or its opposite. Both ignoring the answer give the same channel and the same separate answer law. |
| Reusable local tools to manufacture | Unselected probes can all be useless while testing the probes against one another permits selection. See the finite material comparison in the observer study. |
| Renewed tools to all feasible futures | An upstream detector, a returning signal or previously shared reset material can change the kernel. A separation proof must cover their actual causal paths. An observer cut that excludes a path by naming it external does not do this. |

For a fixed ready memory law, run the word test on the joint physical system, then average its accessible effects over the ready memory and test membership on the input. This is necessary and sufficient. Demanding equivalence on every possible joint starting state is stronger. Fresh conditional independence from the input and all returning records at each use, given the available past, justifies averaging afresh. Equality of the ready marginal alone does not.

## 3. Repeated inspection selects a classical special case

Suppose all microscopic distributions on a finite X are available and every listed binary test can be run twice, in any pair, on the same underlying point. For sequences assume arbitrary reuse of the same diagonal kernels. After every reachable history, given the same unchanged point x and current choice i, the yes probability is still $f_i(x)$. For the first three items alone the pair assumption of conditional independence suffices. The following are equivalent.

1. All such pairs preserve equality of F.
2. V is closed under pointwise products.
3. V consists of **all** functions constant on the blocks of the partition by identical microscopic F vectors.
4. All finite adaptive sequences of these probes preserve equality, including arbitrary randomized functions of their transcripts.

Indeed the two-yes event tests $f_i f_j$. Apply §1, use products with 1 and expand bilinearly. For any block, form a product over the other blocks. For each other block choose a retained coordinate taking different values there, shift and scale it to be one on the chosen block and zero on that other block. Their product is the block indicator. This proves 2 implies 3. Every transcript event has a probability constant on each block, proving 3 implies 4. Pairs are included in 4. The same reasoning for arbitrary X with finitely many tests gives a finite partition since indicators on any finite subset of distinct vectors would otherwise demand unbounded dimension.

**Correction after review of e3c86b4.** Pairwise independence alone does not imply item 4. For $f=(1/2,1/2,1)$ respond at points 0 and 1 in triples $A,B,A\oplus B\oplus x$ with new fair independent A and B in each triple. At point 2 always respond one. All distinct fixed positions are pairwise conditionally independent. F determines all their pair laws. Parity of the first triple separates points 0 and 1 perfectly. Hidden apparatus memory violates the reusable-kernel premise. Also the ball statement below needs at least two dimensions. Both earlier shorthand statements are withdrawn without these qualifications.

Under the stated reuse condition this predicts classical mixture geometry on the quotient, even though almost indistinguishable microscopic blocks can require many probes to identify. In this case adding active controls requires equality, within each block, of transition probabilities to each next block **and label**. This is the labeled version of strong lumpability. Within-block symmetries of the complete apparatus and supply that preserve the controls and outputs enforce it when they act transitively. A symmetry of the specimen alone need not survive an added reference. A conserved distinction can be read without changing it. Conservation alone gives no protection.

Restricted preparations change this inference. For example, an observed state space may be the disk inscribed in a triangle of hidden distributions. Perfect nondisturbing reads of a single hidden classical coordinate may then have probabilities affine on the disk, while conditioning moves outside the disk. The preceding simplex conclusion uses availability of all microscopic preparations. Conversely, with a Euclidean ball of dimension at least two as the base of the state cone and positive affine outcome maps summing to the identity, no nonconstant outcome can be learned without disturbing some input. See the update study. Both claims expose physical assumptions about sampling.

## 4. Imperfect closure under further operations

For clarity use all distributions on finite X and center every event to $u=2g-1$. Its exact gap is $\operatorname{dist}_\infty(u,V)$. Set $C=V\cap[-1,1]^X$. Let $\alpha$ be the supremum distance **to V** of $\sum_y K_{a,y}v_y$ over available actions and arbitrary $v_y\in C$. Define $\beta$ analogously for distance **to C**. Then $\alpha\le\beta\le\min(1,2\alpha)$ by scaling a best fit of norm at most $1+\alpha$ back into C or using zero. Both vanish exactly at closure, by using one nonzero child.

At depth t with terminals in C, every transcript event has gap at most

$$
\min\{1,\ t\beta,\ (1+\alpha)^t-1\}.
$$

Each sum of branch pullbacks contracts the maximum child uniform error because the total conditional mass is one. Replacing all children by fits in C and then replacing the backup costs at most the previous error plus $\beta$. Unconstrained fits of error b have norm at most $1+b$. Rescale before using $\alpha$, giving next error at most $b+(1+b)\alpha$. Start both recurrences at zero. Since an event can select any set of complete leaves, the same bounds hold for total variation, including stopping before t. With a uniformly vanishing tail of longer protocols, truncate and add at most the sum of the two tail probabilities. Conditional errors can be large on rare selected branches.

Small errors on a badly scaled basis alone are unsafe. With readable bit x and hidden bit h, check only the basis $1,\epsilon x$, then copy h to x and test x. The first residual on the basis is only $\epsilon/2$, but the resulting distinction is perfect. This uses a physical test of x. If only the scaled Bernoulli effect is available, the one-use gap is $\epsilon$. Splitting a revealing outcome into many equally likely sublabels similarly defeats a per-label bound. Even the controlled gap can accumulate. A hidden fixed bit is disclosed with independent probability p each trial, blank otherwise. With constants retained, one-use gap p becomes $1-(1-p)^t$. If a setting-independent reset deletes the bit and produces independent new material after one trial, the gap stays p. Renewing the apparatus and renewing access to a quantity are different physical operations.

## 5. From prediction to simulation

A one-bit physical output cannot implement every affine prediction on a restricted interval. Take a source giving independent replies with probability $p\in[0,1/2]$ and request output probability $1/2-p$. Equality of F=p is perfectly preserved, the update on this interval even being an isometry. A single-use binary device has response $a(1-p)+bp$ with $a,b\in[0,1]$. The endpoint errors are $|a-1/2|$ and $(a+b)/2$, giving minimum $1/6$ at $(1/3,0)$. Additional trials lead to distinct resource laws in [Simulation](SIMULATION.md).

For a general affine fit $a+b\cdot F$ to a binary probability, spending n independent fresh trials on each of d tests and clipping the fit on the empirical vector gives uniform error at most the residual plus $\|b\|_2/(2\sqrt n)$. This follows by independence, the Bernoulli variance bound and contraction by clipping. Equality on F forces error at least $D_g(0)/2$ for any such simulation, even adaptive, since its complete transcript law is identical for equal F. Convergence of scalar simulation is conditional on fresh access, classical randomization and control of the required output. The existence of a coefficient vector supplies none of them.
