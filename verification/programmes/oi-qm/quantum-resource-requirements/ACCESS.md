# Reading the record before the question

The [cut experiment](CUT.md) separates the size of a hypothetical classical record from the possibility of reading it out. It needs two further physical conditions for this inference. The receiver gets just one encoding, with no extra preparation-correlated clue. The same choice is available after the proposed readout, independently of the early apparatus. A distinct experiment using a newly prepared second specimen is outside the comparison.

## 1. A readable record would change the prediction

Use the full menu, $m=d-1$. The sign prior need only have zero expectation for each product on two or four *distinct* indices. Early quantum instrument, arbitrary classical notes t, and a remaining quantum system of dimension at most k per note. No return path from any other quantum memory before the response. A coherent auxiliary system shared with a later experiment counts in k if it can influence that experiment. The choice can trigger arbitrary subsequent operations. Then the signed score satisfies
$$
v\le\min(1,\sqrt{2k/d}).
$$

**Proof.** Refine the notes by individual Kraus components $K:\mathbb C^d\to\mathbb C^k$. Revealing an unused refinement cannot decrease the optimum. Write columns $a_i$ and $\tau=\sum_i\|a_i\|^2$. The average probability of the note is $\tau/d$ by the second moments. Conditional on this note, for each choice and each of its valid unordered edges $e=\{i,j\}$, let $F_e$ be the sum and $G_e$ the difference of the two sign effects. Thus $\|G_e\|\le w_e=\|F_e\|\le1$ in operator norm, and for each s the sum of $w_e$ is at most k by trace. The score contribution from e given t,s is
$$
2\operatorname{Re}\langle a_i,G_e a_j\rangle/\tau .
$$
Indeed the score multiplies the probability by $x_i x_j$. The second and fourth moment conditions leave only the two cross terms after averaging the unnormalized output. Across all choices each edge occurs once. Apply Cauchy to $\sum_e w_e\,2\|a_i\|\|a_j\|/\tau$ using
$$
\sum_e w_e^2\le mk,\qquad
4\sum_{i<j}\|a_i\|^2\|a_j\|^2/\tau^2\le 2(1-1/d).
$$
Divide by m and average notes. The finite statement also covers arbitrary classical labels by integrating finite-dimensional completely positive map densities against the instrument's trace measure, using its positive Choi matrix square root to choose Kraus columns. Null notes do not contribute.

**Consequence.** Compare joint laws including X, s and the complete answer, with common input priors. Failures count. Averaging X out first allows a uniform guess to match the answer law. Suppose a hidden cut supplies score at least $1-2\epsilon$. Suppose an early physical readout and subsequent permitted processing could reproduce the cut strategy's answers within mean TV α. If this particular extended experiment also admits a quantum implementation of the stated timing and memory within TV β, then
$$
\epsilon+\alpha+\beta\ge (1-\sqrt{2k/d})/2 .
$$
This uses a triangle inequality on actual experiments, without continuity estimates that grow with the number of microscopic values. It does not require an experimenter to recover the entire sign table. The challenged capability is a reusable *classical description for one later query*, even though only one answer is scored. Hidden information could be present in a form that cannot be converted into that description. The bound does not demand destruction, nor fix which physical process prevents extraction. Counting k by counting the visible wire while allowing coherent environmental return invalidates the premise.

## 2. An exact classical-output optimum

For k = 1 form all graphs on G with one edge from each matching. The optimum **average** is
$$
\max_G \lambda_{\max}(\operatorname{Adj}(G))/(d-1)
$$
where the maximum ranges over the graphs just specified. For clarity the letter G here labels graphs on the binary group. A classical note can select the best signed edge per query. The Rayleigh quotient at the nonnegative vector $(\|a_i\|)_i$ gives the upper bound. Conversely choose a maximizing unit vector u, nonnegative by replacing coordinates by absolute values. Take rank-one effects from all independent sign changes and all translations of u, with weight $2^{-d}$ per sign mask and translation. Summing sign masks kills off-diagonal entries and summing translations gives identity. For each outcome translate the chosen graph and report the product of the two corresponding mask signs. The bound is attained for every input after sign averaging, with uniform edges at fixed choice. For d = 4 the optimal graph is a triangle, with spectral radius 2. Indeed three edges can also form a tree, whose spectral radius is at most $\sqrt3$ by the bipartite block form and Frobenius norm. Thus the optimal signed average is $2/3$, or $5/6$ success if every run answers.

## 3. A residual-memory construction within a constant factor

Write the group as $H\times Q$, $|H|=k$ a power of two, $q=|Q|=d/k$. Choose B of size b as the union of complementary coordinate subspaces splitting the binary dimension of Q as evenly as possible. This is a difference basis, including for q = 1. Keep H. On Q use bras
$$
\langle v_{rz}|=(qb)^{-1/2}\sum_{a\in B}(-1)^{a\cdot z}\langle a+r|,\qquad r,z\in Q .
$$
Orthogonality and the b occurrences of each point give completeness. For $s=(h,u)$ select $a,a+u$ in B. If $h\ne0$, measure the H matching h, orient the output uniformly at random as $\ell,\ell+h$, lift to $(\ell,a+r),(\ell+h,a+u+r)$ and multiply the sign by $(-1)^{u\cdot z}$. If $h=0$ measure the H basis and use this last sign alone. Under the stated prior the signed scores are $1/b$ and $2/b$ respectively. In the first case only one term per oriented pair survives the sign average in the two distinct rows. In the second case both orders survive in the same row. For $h=0$ the selected u is nonzero.

For arbitrary fixed input, randomly rephase by independent signs and undo them on the output pair. Four-wise moments suffice. A random translation with relabelling makes the edge uniform. With these extra early coins the corresponding complete-output distance for each choice is half the signed deficit. A Fourier sign on Q alone does not give a fixed-table guarantee. The failed check at $d=4,k=2$ on the all-plus table gives score 1 instead of the claimed pointwise $1/2$ before the additional twirl. The corrected [control](access.py) averages the actual sign tables. The construction pays for classical tags and physical preparation of the instrument. Since $b\le2^{\lfloor\log_2(q)/2\rfloor}+2^{\lceil\log_2(q)/2\rceil}-1$, the order $\sqrt{k/d}$ cannot be improved in general. No optimal constant is asserted for intermediate k.

## 4. What the comparison assumes

The upper bound uses a one-copy quantum baseline, the Born rule and physical quantum instruments on it. It tests the consequences of reproducing those operations. It does not deduce them. The memory lower bound in CUT assumes a positive classical response through a predictive cut. Its proof does not require a physical way to read the cut. The joint statement requires an additional extraction assumption, and only then constrains that extraction. Unlimited classical storage cannot by itself supply a compatible early readout. A machine with a quantum side channel, a fresh copy, foreknowledge of s, or no ability to make the early readout can evade this conclusion without changing a single late measurement prediction.

## 5. Near-perfect scores and a small choice menu

For k close to d, Cauchy on individual edges loses too much. Instead let the independent query have distribution $\pi$ on **at least two** nonzero shifts. Let U be their binary span, $h=|U|$, and define
$$
\gamma=\min\left\{1-\max_s\pi_s,\quad
\min_{\chi\ne1}\Pr_\pi[\chi(s)=-1]\right\}
$$
over the nontrivial binary characters of U. Both terms are positive. With $v_+=\max(v,0)$,
$$
v_+^2\le 1-\gamma\,(1-k/h).
$$
In particular exactness requires $k\ge h$. For a full uniform menu and $d\ge4$, $\gamma=d/(2(d-1))$. For just the n coordinate directions with $n\ge2$, uniform choice gives $\gamma=1/n$. In that case the final measurement is simply a choice of which single qubit to read in the X basis while reading the others in the Z basis. Only n choices force dimension d at perfect score. For one shift early measurement in that basis works with $k=1$.

**Proof.** At a positive refined note let $E=K^*K/\tau$ have trace one, $R=\sqrt E$. By polar decomposition pull the late effects back to a sub-POVM $F_l$ on the input space. Each valid label l specifies a pair and sign. Its signed swap operator $\pm(|i\rangle\langle j|+|j\rangle\langle i|)$ is bounded above by the corresponding matching basis projector $P_l$. By the same sign average as in §1, conditional score at s is at most
$$
\sum_l\operatorname{tr}(R F_l R P_l)
\le\left(\sum_l\operatorname{tr}[(\sqrt R F_l\sqrt R)^2]\right)^{1/2}
\left(\sum_l\operatorname{tr}[(\sqrt R P_l\sqrt R)^2]\right)^{1/2}.
$$
This is the quadratic comparison behind the pretty good measurement bound. The first squared factor is at most one since the positive matrices sum to at most R, cross traces are nonnegative and $\operatorname{tr} R^2=1$. The second squared factor is the sum of the squared diagonal entries of R in the matching basis.

Write r for the ordinary diagonal and $T_s$ for translation. The last sum is
$$
\|(r+T_s r)/2\|_2^2+2\sum_{\{i,j\}\text{ in }s}(\operatorname{Re}R_{ij})^2 .
$$
On each coset of U the first term averaged over s weights a character component by $\Pr[\chi(s)=1]$. The off-diagonal term averaged over s is at most $\max_s\pi_s$ times the squared off-diagonal norm, since the matchings are disjoint. For Π averaging r on each coset, the total average is at most $1-\gamma(1-\|\Pi r\|_2^2)$. Apply Cauchy to the square root in the average over s and notes, and use
$$
\|\Pi r\|_2^2=\sum_C (\sum_{i\in C}r_i)^2/h\le(\operatorname{tr}R)^2/h\le k/h .
$$
This proves the dimension bound. For uniform full menu, first project onto a uniformly translated subset of k coordinates (effects scaled by $1/k$). Answer perfectly on complete surviving pairs and with random sign on crossing pairs. Use a uniformly random k-subset instrument (each subset projector divided by the number of subsets containing one given point) in place of the translate instrument to equalize all choices. The average score is $(k-1)/(d-1)$ since the partner of a random retained coordinate survives with this probability. The order of the near-perfect deficit is consequently sharp. For a subgroup, keeping the coset label classically and the h amplitudes coherently suffices for exactness. A uniform mask over n−1 kept qubits, replacing the last with a classical Z measurement, gives score $1-1/n$ on uniform coordinate queries with $k=d/2$. Thus the menu dependence matters.

**Readable information without a memory cap.** For full span, write $\bar p(t)=\tau/d$. Even if the receiver keeps all quantum systems, the early classical outcome obeys
$$
E_X\operatorname{TV}(p(t|X),\bar p)\le
\min\{1,\sqrt{(1-v_+^2)/\gamma}\}.
$$
Indeed the preceding argument bounds $E_{\bar p}[1-(\operatorname{tr}\sqrt E)^2/d]$ by $(1-v_+^2)/\gamma$. Since the mean prepared density is $I/d$, absolute values inside the averaged trace bound the left side by $E_{\bar p}\|E-I/d\|_1/2$. Apply Cauchy to the products of the differences and sums of square roots of eigenvalues and $1/d$, then Jensen. Coarsening the refined outcomes only decreases TV. In particular perfect performance makes the early note independent of this preparation. This is a joint-average criterion and permits small-probability disclosures. It does not by itself give a dimension-independent Shannon leakage bound. Nothing in this argument equips the user with access to the Kraus refinement.

**Information in a single early record.** The fourth moments improve this last conclusion. Let $I_{\rm note}$ denote the mutual information of X and the note in nats. Then
$$
I_{\rm note}\le\ln\left(1+\min\{2(1-1/d),\,4(1-v_+^2)/\gamma\}\right)
$$
for full span. The first term in the minimum holds even without a late test. At t the likelihood ratio to the input prior is $x^*E x$. Its variance under the prior is $4\sum_{i<j}(\operatorname{Re}E_{ij})^2$ by fourth moments. This is at most $2\|E-I/d\|_2^2=2(\operatorname{tr}E^2-1/d)$ with the Hilbert–Schmidt norm. For a traceless Hermitian matrix the squared Hilbert–Schmidt norm is at most twice the squared half trace norm, by separating positive and negative eigenvalues. Thus the variance is at most $4[1-(\operatorname{tr}\sqrt E)^2/d]$ as well. Averaging gives the joint chi-squared divergence from the product of marginals. Jensen's inequality for the log of the likelihood ratio under the joint law proves the stated result. A conversion by division by $\ln 2$ gives bits. Other ensembles with the same mean but different fourth moments can carry much more readable information.

For a uniform full table with a genuine classical predictive record T, and an early classical note Y from a quantum-compatible experiment on that same input ensemble, $I(X;T|Y)\ge I(X;T)-I(X;Y)$ for any joint coupling having the stated marginals. Subtract the note ceiling here from the one-way bound in CUT. This is a quantified gap under the cut and one-copy premises. It measures information missing from that record. It makes no assertion of universal secrecy against learning the input elsewhere or receiving another preparation.
