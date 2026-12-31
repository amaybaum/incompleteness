# An extension suggested by the independent review

**Status.** This is a paper argument by the reviewer of MD-WP2-20261228-01, checkpoint `769920888c994351f2f313a5f65aca259714c88a`. It was developed after reading the packet. It is outside that checkpoint and has no Lean certificate. The hypotheses are exactly the homogeneous graph nearest-neighbor, lag and two-axis permutation hypotheses of COSTS §1, with a nontrivial finite alphabet, on the infinite cubic lattice. Write μ for the uniform independent pair-slice law, T for forward evolution, and τ for translation.

## 1. Two successive supports in a character expansion

Identify the q letters with the cyclic group of order q for the sole purpose of choosing an orthonormal basis. A product character of a finite patch is a product of one-letter characters, one at each occupied current or lag variable. Its label there is nonzero modulo q. The rule itself may be nonlinear.

Pull a nonconstant product character back along T. Each occupied current variable contributes a factor $\chi_a(F(p,\ldots))$, where F is the local rule and $a\ne0$. In its finite Fourier expansion every nonzero coefficient uses a nonzero input label on the lag p and on every permutive neighbor. In fact averaging over any one of those arguments gives zero with all other arguments fixed. The old lag variables contribute characters directly on the new current variables.

Choose any term with nonzero coefficient from each local expansion, multiply, and combine labels at each input variable modulo q. Iterate on any such branch. No lower bound on its coefficient is needed. Cancellation between different branches can only remove final characters.

Let $A_{-1},A_0$ be the initial lag and current supports. Write $A_k$ for the current support after k pullbacks. The lag support at step k is exactly $A_{k-1}$, since each occupied current site has its own mandatory lag argument and no other factor uses that lag. If $A_k$ is empty, $A_{k+1}=A_{k-1}$. Consecutive sets are never both empty.

Choose a spatial covector n with $\|n\|_\infty=1$ and a unique maximizing signed unit step e, on a permutive axis. Write $h_k=\max_{x\in A_k} n\cdot x$, taking the empty maximum as $-\infty$. Then

$$
h_k+1>h_{k-1}\quad\Longrightarrow\quad h_{k+1}=h_k+1 .
$$

Indeed, each maximizer x in $A_k$ contributes a mandatory nonzero label at $x+e$. A different site in the current support could only reach that location by having strictly larger height. The old lag cannot reach it under the strict inequality. No new current input has larger height. The strict inequality persists at the next step. Each such x therefore has a compulsory successor at $x+j e$ after j more steps, in every continuation.

If the original support is inside the graph ball $B_S(0)$, then $h_{-1}\le S$. Failure of the strict inequality at every index from 0 through k would give $h_k\le S-1-k$. Consequently $h_k>S-1-k$ suffices for all the compulsory successors just proved.

## 2. Sharp cutoff for moving balls

Put $K=S+1$. If $A_S$ is empty, $A_K$ is nonempty by the lag property. Otherwise choose the sign of n for which $h_S\ge0$. The strict growth condition then makes $A_K$ nonempty as well.

Place the later block at the origin and the earlier block at z. Choose n supported on the two permutive axes, with a unique maximizing signed step and $|n\cdot z|<1$. Start perpendicular to the projected displacement and perturb slightly if there is a tie, then normalize. If the projection vanishes use either axis. On each branch choose the sign of n for which $h_K\ge0$. Thus $h_t\ge t-K$ for $t\ge K$.

For $t\ge R+S+2$, this gives $h_t\ge R+1$. Every site in the earlier ball $B_R(z)$ has height at most $R+|n\cdot z|<R+1$. Every branch therefore averages to zero conditional on that earlier block under μ. Finite Fourier expansion of arbitrary functions of the later block proves independence at all displacements. At the same center and $t=R+S+1$, both blocks recover the current letter at time R by finite propagation and inverse propagation. Its uniform marginal is nonconstant. This proves sharpness in the radius formulation.

In COSTS §1 one can consequently take $m=2R+1$ for the nonlinear class too. The sine construction still attains the drift bound by pairwise independence and two-sided finite propagation. The same change applies to the wave estimate and construction in §3. This proof supplies no arbitrary-displacement criterion in terms of just one coordinate width. The packet's linear determinant proof gives that separate result.

## 3. Summable site oscillations for the nonlinear class

Let g and $\Delta_g$ satisfy COSTS §2, including $\sum_i\delta_i<\infty$ and conservation of the increment on all finite changes. No stronger radius expansion is used below.

Fix a nonconstant finite product character χ and an occupied site b. Obtain Y by resampling the pair at b in $X\sim\mu$. As in the packet,

$$
C(\chi)=\sum_z\mathbb E[g(\tau_z X)\overline{\chi(X)}]
=\mathbb E[\Delta_g(X,Y)\overline{\chi(X)}]
=\sum_z\mathbb E[g(\tau_z X)\overline{(\chi\circ T^{-t})(X)}] .
$$

The first series converges absolutely by $\delta_{b-z}$. For the last equality evolve both inputs t steps. The evolved differences are bounded by the summable oscillations over a finite dependency ball for each fixed t. Each evolved Y term pairs to zero because the original X pair at b has been removed. Change variables by the μ-preserving bijection on the remaining expectation.

The inverse rule, after swapping slices, is also permutive in the lag and in each of the same neighbors. Solving for the old lag is bijective in the new output. Given that output and the old lag, the equation solves uniquely for either permutive neighbor with the other arguments fixed. Thus §1 applies to the inverse dynamics. Enclose the original character in a ball of radius S by translation. Expand $\chi\circ T^{-K}$ into its finitely many nonzero product characters $\sum_v c_v\chi_v$ at the fixed step $K=S+1$.

For each v choose signs independently on two distinct good coordinate axes so the current maxima for v in the chosen directions $e'_1,e'_2$ are both nonnegative. There are corresponding maximizing sites $x_1,x_2$. Every surviving v has a branch to it, so the strict growth argument of §1 applies in both directions. For $t\ge K$ all terms in the expansion of $\chi_v\circ T^{-(t-K)}$ use **both** sites

$$
i_t=x_1+(t-K)e'_1,\qquad j_t=x_2+(t-K)e'_2 .
$$

They are independent of the choice of continuation. The distance between these sites tends to infinity. The evolved character has modulus one and averages to zero over either site's pair with the rest fixed. Subtracting a resampled g at either site gives the bound

$$
\left|\mathbb E[g(\tau_z X)\overline{(\chi_v\circ T^{-(t-K)})(X)}]\right|
\le\min(\delta_{i_t-z},\delta_{j_t-z}).
$$

Its sum over z tends to zero. For any fixed ball the two translated copies are eventually disjoint, so the sum is at most twice the oscillation tail outside the ball. The coefficients $c_v$ and their finite count are independent of t, hence $C(\chi)=0$. This use of fixed K avoids any need to bound the number of later Fourier branches.

For a fixed site b the mean of the single-site increment given X is a continuous function, by uniform domination. Its Fourier coefficients on characters using b are the just-vanishing values $C(\chi)$, and those omitting b vanish by averaging. Finite characters are complete by cylinder approximation. Full support gives zero everywhere. At fixed exterior, an increment between values at b is the difference of their increments averaged against a common replacement. Every such difference is zero. Telescoping proves $\Delta_g=0$ on all finite alterations.

## Limits of the extension

The proof requires the graph nearest-neighbor stencil for the unique exposed step, and both signed directions of each of two distinct axes for the sign choices. The Fourier factors use every permutive argument only for a nonzero output label. The empty-current case is handled through the lag. The result concerns the uniform reference, or conservation identities holding on the full phase space. It grants no implementability of the mathematical observations, no conclusion on a restricted invariant sector, and no perpetual independence on finite tori.
