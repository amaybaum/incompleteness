# A transverse vector carried in correlations

A pulse on the rounded lattice carries a direction that is identical across the entire transverse plane after local decoding. No transverse coordinate, global tick, clock phase or registration of the carrier is needed. The microscopic carrier can be aperiodic. **The recovered vector has zero transverse wavevector. The microscopic scalar signal does not.** The [phase experiment](phase.md) implements a different comparison inside the dynamics. Here we supply a mathematical readout.

## A pulse with a moving reference

Use $q=16$ and $x_t=4+s_tF+d_t$ with the [template or its mirror](em.md#exact-diagonal-code-in-the-rounded-rule), $s_t=(1,1,-1,-1)$ repeating. Put $n=3z-t$, $r=x+y$, $l=x-y$, $\eta=(-1)^y$. Choose doubly infinite sign sequences $P,Q$ with no three equal consecutive entries. Arbitrary concatenations of opposite pairs suffice. Choose message signs $u,v$ independently. Define two plane functions by

| Site | $A/\eta$ | $B/\eta$ |
|---|---|---|
| $r=2k,\ l=2j$ | $P_k$ | $v Q_j$ |
| $r=2k+1,\ l=2j+1$ | $Q_j$ | $u P_{k+1}$ |

Both have zero transverse neighbour sum. For a function of $r$ times $\eta$, the two $x$ shifts cancel the two $y$ shifts. The same holds for a function of $l$ times $\eta$, including a function set to zero on one parity. Let $f(0),\ldots,f(6)=(1,0,-2,0,2,0,-1)$, zero elsewhere, and take

$$
d_t=(-1)^t\{A f(n)+B f(n-1)\}.
$$

Every site on a given plane at a given tick has the same displacement magnitude. The range is safe even at the worst template value. By substitution $f(n-3)+f(n+3)+3f(n-1)+3f(n+1)$ has magnitude at most one and vanishes for even $n$. The two terms have residuals on opposite parities and satisfy the [rounded criterion](intrinsic.md#a-signed-simultaneous-code) together. The template has neighbour sum zero and $s_{t+1}=-s_{t-1}$. After three ticks the displacement advances one layer and changes sign.

Choose $P,Q$ with no nonzero period or antiperiod. A nonzero parity-preserving translation fixing $A$ would give such a shift in at least one sequence. Squaring any parity-changing translation gives a nonzero parity-preserving one. Thus even transverse periodicity is optional. The preparation still extends across the plane.

## Local readout and proof

Define $c_t=x_t+x_{t-2}-8$. The background drops out. Both earlier slices needed for $c_t,c_{t-1}$ are local functions of the present pair by running the rounded update backwards twice modulo 16. Write $D_i h=h(\cdot+e_i)-h(\cdot-e_i)$ for $i=x,y$ and put

$$
J=c_t D c_{t-1}-c_{t-1}D c_t.
$$

Sum $J$ over the site and its four transverse nearest neighbours to obtain $K$. Output the signs of $K_x-K_y$ and $K_x+K_y$, with zero for a zero argument. These are diagonal components after sign normalization. The rule commutes with transverse translations and transforms as a vector under quarter-turns and reflections in the square. This concerns transforming the signal too. A separate control mirrors just the medium.

Put $g(n)=f(n)+f(n+2)$, whose samples at $-2,0,2,4,6$ are $1,-1,0,1,-1$, zero elsewhere. Substitution gives $J=(B D A-A D B)$ times $g(n)^2$ for even $n$ and $-g(n-1)g(n+1)$ for odd $n$. This factor is one at $n=-2,-1,0,4,5,6$ and zero otherwise. Write $p_k=1-P_k P_{k+1}$ and $q_j=1-Q_jQ_{j+1}$. The coefficients along $(1,-1)$ and $(1,1)$ of $B D A-A D B$ are

| Site | First coefficient | Second coefficient |
|---|---:|---:|
| Even | $u p_k$ | $v q_{j-1}$ |
| Odd | $u p_k$ | $v q_j$ |

On an even site $B D A$ compares $Q_j$ with $Q_{j-1}$ and $-A D B$ compares $P_k$ with $P_{k+1}$. On an odd site the roles exchange. Each unsigned factor is zero or two. In each patch the indices for each sequence include two consecutive comparisons. At least one is nonzero. At every active location the result is exactly $(u,v)$, otherwise $(0,0)$. The Cartesian vector $((u+v)/2,(v-u)/2)$ takes four directions in the transverse plane. Identifying opposite vectors leaves two axes.

**What is internal here?** For independent, sign-symmetric carrier laws, any one transverse slice at fixed $z,t$ has the same distribution for all four messages. Only $A$ or $B$ occurs, and either sign flip in $B$ can be absorbed in the law of its sequence. The relative data across slices survive. This argument does not cover a whole three-dimensional time slice. Zero transverse neighbour sum confines the microscopic Fourier content on a torus to $\cos k_x+\cos k_y=0$, away from the axis. The nonlinear product converts these correlations into a uniform vector. One cannot infer two microscopic eigenvectors at the same wavevector. Both message signs remain fixed for arbitrary distance.

## Replay

Run `python3 -I -B correlation.py` with NumPy. The test propagates raw representatives from two slices on a $24\times24\times32$ torus, repeating pulses every 16 units of $n$ with the same signs. Their update and readout windows do not interfere. All four sign pairs and both mirrors are tested for 96 ticks. It checks 5,308,416 active site readings and 8,847,360 blanks. The selected linear update on those rounded input pairs disagrees with the next raw slice at 10,616,832 site updates. These are deterministic equalities. The proof above covers the nonperiodic case.
