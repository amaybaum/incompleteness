# #2044 • Inherited lower bound and dependence on fresh copies

Excerpt from the previously completed review, TECHNICAL.md §2.6, preserved for comparison. In this passage s = (0,1,−1)/√2, and Vs is the trit table of the projector onto s. The earlier Lean check of Edge.support_unique belongs to the 141-item inventory. This module was not needed in the new build. The new upper bound is in trits/CONTROLS.md. The last paragraph here gives the counterexample when the product assumption is removed.

---

**No finite universal cut-off, written proof.** For each fixed $N\ge1$ let $e=(0,1,1)/\sqrt2$, take
$$
 \rho_0=|0\rangle\langle0|/3+2|s\rangle\langle s|/3,\quad
 \rho_\delta=\rho_0+\delta(|s\rangle\langle s|-|e\rangle\langle e|),\quad
 \delta=(2N9^N)^{-1}.
$$
The eigenvalue along $e$ is $-\delta$. The table has first row $(-1/9-2\delta/3,\ 2/9+\delta/3,\ 2/9+\delta/3)$ and the other entries $1/9$. It is outside both sets.

For $n\le N$, each maximal test is a stabiliser vector $\psi$ in the matrix description. Its computational support is an affine subspace with constant nonzero modulus at least $3^{-n/2}$. To see this, project its $n$-dimensional stabiliser space to the subgroup of translations of rank $k$. The $n-k$ independent diagonal constraints confine support to a coset of dimension $k$. The translations preserve moduli, so the full coset is occupied uniformly. Choose a supported word $v$ with the most zero positions. No other word $w$ has zeros at all those positions. Otherwise its zeros coincide and $-v-w$ in the same affine subspace gains a zero at any differing position. **Lean** `Edge.support_unique` checks this uniqueness argument.

Use a product word in the mixture $\rho_0^{\otimes n}$ with $|0\rangle$ at these zeros and $s$ on the other $d$ positions. Only $v$ contributes to the amplitude. The squared overlap is at least $3^{-n}2^{-d}$, and the mixture coefficient is $3^{-n}2^d$. The test has chance at least $9^{-n}$. Both matrix norms are at most one, so the telescoping tensor difference has operator norm at most $n\delta\le9^{-n}/2$. All records remain strictly positive. This singleton survives even the full tests up to the prescribed bound. A finite failure witness still exists for every fixed offending table by section 2.3. The two quantifiers differ.

**Correlation.** Use one hidden fair coin across the whole preparation to choose either $\delta_{(1,0)}^{\otimes n}$ or $V_s^{\otimes n}$ for all $n$. This compatible family of joint tables passes all the tests by linearity. Its one-cell marginal has a negative entry and peak $7/12$, impossible for a quantum state. Independent fresh coins for separate copies would restore the product constraint. This signed-table counterexample carries no assumption of physical availability.
