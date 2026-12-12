# Composite hopping response and spatial normalization

The projected two-insertion response is strictly below the proposed reference weight $w_n(m)$ at every positive regulator mass in both side-four models. At fixed active modes, the massless coefficients of the spatial traceless projection are $-1/42$ for the three-direction stencil and $19/540$ with the temporal direction in the inverse operator. The corresponding one-body weights are $1/3$ and $1/4$. This is an exact paper counterexample to the proposed identification for the declared channel. [Accepted plan and normalization](SM-COMPOSITE-NORMALIZATION-NEXT-PLAN.md#frozen-channel-and-normalization) · [Independent plan review](SM-COMPOSITE-NORMALIZATION-NEXT-PLAN-REVIEW.md)

## Signed Hessian

Work with the plan at SHA-256 `709db9472e4364efb1b1cd3f82535c2a8d2f5a4617839f3bbef351551c6e76c9`. Set $t=m^2>0$, $u_j(q)=\sin^2q_j$, $S=\sum_j u_j$ and $M=t+S$. Let $\langle\cdot\rangle_n$ be the uniform average on $Q_n=\{q:S(q)>0\}$. With identity links, write $K_j=\eta_j\nabla_j$, where $\nabla_j$ is the centered difference with the factor $1/2$ and eigenvalue $i\sin q_j$. The phase $\eta_j$ commutes with $\nabla_j$. For $j<k$, $\nabla_j$ anticommutes with $\eta_k$ and $\nabla_k$ commutes with $\eta_j$, so the two distinct $K_j,K_k$ anticommute. Thus $K_j^\dagger=-K_j$, $K_j^2=\nabla_j^2$, and for $K(\mathbf s)=\sum_{a=1}^3(1+s_a)K_a+\sum_{j>3}K_j$, the eigenvalues of $D(\mathbf s)^\dagger D(\mathbf s)=tI-K(\mathbf s)^2$ are

$$
M_{\mathbf s}(q)=t+\sum_{a=1}^3(1+s_a)^2 u_a(q)+\sum_{j>3}u_j(q),
$$

each counted with six internal components. Site parity pairs the eigenvalues $i\lambda,-i\lambda$ of $K(\mathbf s)$, so $\det D(\mathbf s)>0$ for $m>0$. The normalized log determinant is therefore $\tfrac12\langle\log M_{\mathbf s}\rangle_n$ plus an inactive-mode term independent of the sources. This retains the normalization $1/(6|Q_n|)$ and the fixed hopping coefficient of one. [Staggered square](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/SM.md#L318-L326) · [Reference one-link geometry](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/oi_lattice_code/effective_potential/k6_taste.c#L226-L243)

Taking the prescribed derivatives gives

$$
H_{ab}^{(n)}
=\delta_{ab}\left\langle\frac{u_a}{M}\right\rangle_n
-2\left\langle\frac{u_a u_b}{M^2}\right\rangle_n .
$$

For the side-four modes $u_a\in\{0,1\}$, set $A_n=\langle u_a/M^2\rangle_n$ and $B_n=\langle u_a u_b/M^2\rangle_n$ for distinct spatial axes. Every diagonal entry is $w_n-2A_n$ and every off-diagonal entry is $-2B_n<0$. In the identity and rank-one decomposition, the mixed-axis term contributes through $A_n-B_n$ to the projected coefficient.

$$
H^{(n)}=(w_n-2(A_n-B_n))I_3-2B_n\mathbf1\mathbf1^\top,\qquad
PH^{(n)}P=\bigl[w_n-2(A_n-B_n)\bigr]P .
$$

The difference $A_n-B_n=\langle u_a(1-u_b)/M^2\rangle_n$ is strictly positive. An active subset with $a$ present and $b$ absent contributes a strictly positive term, and all others contribute nonnegative terms.

## Occupancy sums

Each nonempty subset $J\subset\{1,\dots,n\}$ of occupied axes has $2^n$ momenta, since each axis has two momentum values at each occupancy. Thus the average weights the $2^n-1$ nonempty subsets equally. With $x_k=(t+k)^{-1}$, subsets of size $k$ containing $a$ occur $\binom{n-1}{k-1}$ times. Subsets containing $a,b$ occur $\binom{n-2}{k-2}$ times. The finite sums for all entries are

| $n$ | $(2^n-1)w_n$ | $(2^n-1)A_n$ | $(2^n-1)B_n$ |
| --- | --- | --- | --- |
| 3 | $x_1+2x_2+x_3$ | $x_1^2+2x_2^2+x_3^2$ | $x_2^2+x_3^2$ |
| 4 | $x_1+3x_2+3x_3+x_4$ | $x_1^2+3x_2^2+3x_3^2+x_4^2$ | $x_2^2+2x_3^2+x_4^2$ |

When the temporal axis is occupied, the three-direction contribution at spatial occupancy $k$ gains a term with $x_{k+1}$ in the weight and $x_{k+1}^2$ in the Hessian terms. The temporal-only subset also contributes to the active count $15$ and has zero insertion. In particular the projected deficit is $2(x_1^2+x_2^2)/7$ for $n=3$ and $2(x_1^2+2x_2^2+x_3^2)/15$ for $n=4$.

The active denominators stay positive as $m\downarrow0$, so take $x_k\to1/k$ in the finite sums. The one-body comparison satisfies $\sum_{j=1}^n u_j/S=1$ on every active mode and hence $w_n\to1/n$ by axis symmetry at $\mathbf s=0$. The signed limits are

| $n$ | $w_n(0^+)$ | $H_{aa}(0^+)$ | $H_{ab}(0^+)$ for $a\ne b$ | Scalar of $PH^{(n)}P$ | Difference from $w_n(0^+)$ |
| --- | --- | --- | --- | --- | --- |
| 3 | $1/3$ | $-8/63$ | $-13/126$ | $-1/42$ | $-5/14$ |
| 4 | $1/4$ | $-13/360$ | $-77/1080$ | $19/540$ | $-29/135$ |

## Controls and scope

- **Common rescaling.** In the three-direction model, put $s_1=s_2=s_3=s$. Each paired determinant factor depends on $s$ through $t+(1+s)^2S$, as follows from $D=mI+(1+s)K(\mathbf0)$. The second directional derivative of the normalized log determinant is $\langle S/M-2S^2/M^2\rangle_3$ at $s=0$. This equals $\mathbf1^\top H^{(3)}\mathbf1=3(w_3-2A_3-4B_3)$, since the square $S^2$ contains each mixed product twice. At $m\downarrow0$ the directional derivative tends to $-1$, which also gives the eigenvalue $-1/3$ along $\mathbf1$.
- **Spatial permutations and link covariance.** A permutation of the three spatial axes relabels both the occupations and their sources, with the temporal occupation fixed when present. Consequently the Hessian is permutation equivariant and the traceless restriction has the single scalar above. A sitewise unitary gauge transformation $G$ sends each transported hop to $GT_jG^{-1}$, and sends its adjoint and $D(\mathbf s)$ to the corresponding conjugates. On the gauge orbit of the identity links the determinant, sourced derivatives and active-mode count are invariant, so the same normalization applies.
- **Single-quark control.** The known free control has equal corner masses for the eight three-dimensional corners. The cited shift and translation identities explain the corner degeneracy for the symmetric ensemble. The Hessian above measures a response to two link insertions in the determinant. Its nonzero entries concern different axis sources, while the corner control concerns an equality of propagators at different corners. [Exact shift identity and free control](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/oi_lattice_code/fermion/shift_identity_check.py#L1-L32) · [One-body reference and free corner support](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/oi_lattice_code/fermion/n_ratio_pt.py#L125-L174)

The counterexample concerns the equal-weight six-component free determinant on the two prescribed finite tori, with the source and active-mode convention fixed by the plan. The first physical input still required is a measure and observable map from a realized substrate update to this regulated bilinear response. A separate spectral matching would be needed to relate a sourced response to the observer-level flavour normalization. The calculation uses the declared determinant law and geometric source coefficient independently of experimental values. **Physical measurement sourcing remains NOT PASSED.** [Measure reduction and spectral branch](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/SM.md#L326-L363)
