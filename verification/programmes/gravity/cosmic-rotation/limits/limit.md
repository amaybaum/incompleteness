# Two continuum polarizations from one rounded lattice

## Result

A single scalar rounded evolution can approximate **both transverse polarizations of the source-free Maxwell equations at every nonzero continuum wavevector**. A fixed neighbourhood suffices. Each spacetime parity carries one real scalar wave. Two prepared reference levels distinguish them locally. One differential rule maps the recovered waves to electric and magnetic fields. No direction-dependent filter, global parity counter or knowledge of the launch time enters this map.

This is an existence result for an encoding and a readout. It requires ordered preparation, increasing precision and a chosen frame. It neither selects that readout dynamically nor establishes an embedded receiver that applies it. The microscopic field combines the half-sum of two channels with their half-difference multiplied by an alternating spacetime sign. This does not produce a second eigenvector of a single microscopic scalar harmonic.

Set space and time mesh to $h$, speed $c=1/\sqrt{3}$, amplitude quantum $\delta=1/M$, $M$ a positive integer, alphabet size $q=8M$. Use either a fixed periodic cube with even cell count per side or the infinite lattice with smooth compactly supported wave data. For fixed smooth waves on any fixed time interval with the margins below, comparison with sampled continuum solutions gives

| Quantity | Bound in volume-weighted spatial $L^2$, uniform over the interval |
|---|---|
| Each recovered scalar | $O(h^2+\delta/h^2)$ |
| Electric and magnetic fields | $O(h^2+\delta/h^4)$ |
| Residuals in the two first-order evolution equations | $O(h^2+\delta/h^5)$ |
| Both centered divergences | Exactly zero |

These bounds hold for all sufficiently small meshes if $\delta=o(h^{7/2})$, a sufficient condition for the representative and label margins proved below. Thus $\delta=o(h^4)$ suffices for field convergence and $\delta=o(h^5)$ also gives vanishing first-order residuals. These are sufficient rates for this fixed stencil. Necessity is open. They allow worst-case rounding at every step. The statements concern fixed physical time, not arbitrarily long propagation at a fixed alphabet.

## One map for every direction

Let $\phi,\psi$ be smooth real solutions of $u_{tt}=c^2\Delta u$. Choose two orthogonal coordinate axes $e_x,e_y$ and one fixed length $L>0$. Define the two curls

$$
A=\nabla\times(e_x\phi+L e_y\partial_x\phi),\qquad
D=\nabla\times(e_x\psi-L e_y\partial_x\psi).
$$

Here $D$ denotes an auxiliary curl. Form

$$
E=-\partial_t A+c\nabla\times D,\qquad
B=\nabla\times A+c^{-1}\partial_t D .
$$

Both divergences vanish. Since $A,D$ satisfy the wave equation and double curl is minus the Laplacian on divergence-free fields, $\partial_t E=c^2\nabla\times B$ and $\partial_t B=-\nabla\times E$. The derivative in the first pair of formulas removes the usual blind direction of a single fixed axis.

**Two independent polarizations.** On a mode $\exp(i(k\cdot r-\omega t))$ with $k\ne0$ and $\omega=\pm c|k|$, set $a=e_x+iLk_xe_y$. The two columns for $E$, up to nonzero factors, are

$$
k\times a,\qquad k\times(k\times\bar a).
$$

The first has squared Hermitian norm $|k\times e_x|^2+L^2 k_x^2 |k\times e_y|^2$. If its first term vanishes then $k$ is parallel to $e_x$ and its second term is positive. The second column has norm $|k|$ times the first. The columns are Hermitian orthogonal, since the conjugate of the first is the inner cross product in the second. They span the transverse plane, with $B=k\times E/\omega$.

On a fixed periodic cube this covers every smooth free Maxwell solution with zero spatial means, after a common amplitude normalization if needed. Indeed decompose each nonzero spatial mode into its two temporal branches and invert the two columns there. The squared norm above is bounded below by $\min(|k|^2/2,L^2|k|^4/4)$, by splitting at $k_x^2=|k|^2/2$. The inverses therefore preserve rapid Fourier decay. Conjugate modes give real potentials since the differential operators are real. Constant fields require separate treatment. On infinite space compactly supported smooth potential data give localized Maxwell data. No compact-support guarantee for the inverse map is used.

## Microscopic encoding and readout

Start the rounded rule on ticks 0 and 1 with $p=(i_x+i_y+i_z+n)\bmod 2$ at site $i$ and tick $n$. Scale $\phi,\psi$ to stay in $[-1,1]$ throughout the interval including a small time margin. The raw representatives are nearest integers to

$$
4M+M\begin{cases}
2+\phi(hi,hn),&p=0,\\
-2+\psi(hi,hn),&p=1.
\end{cases}
$$

At every update the six neighbours and the previous value at the center have the parity of the output. Thus the two evolutions do not interact, even before taking a limit. Equivalently run two full integer waves by the rounded rule without modular reduction and sample each on its own parity. A constant integer offset $b$ contributes $2b$ to the rounded neighbour force and survives subtracting the previous $b$. The offsets above are exact. The bounds below ensure that reducing the actual update modulo $8M$ never changes a value. The preparation extends throughout space, even when the variation is spatially compact.

**Local labels.** Subtract $4M$, divide by $M$, read the sign, then remove the signed offset of magnitude two. Positive labels identify the first wave and negative labels the second. Recover each missing value by the average of the two neighbours along $x$ on that slice. Then apply the formulas for $A,D,E,B$ using centered first differences of step $h$ in every coordinate, including time. A time difference can use two stored neighbouring ticks, or the next and previous values computed locally from the two current raw slices. All spatial and temporal stencil sizes in cell units are fixed. The labels require a calibrated origin in the alphabet. They remove a global clock requirement by placing a large reference in the state.

This is a centered **continuum approximation**. Its first-order equations differ at finite mesh from the particular forward and backward staggered Maxwell stencil of the [exact finite-level test](../structure/em.md). The approximation has no conflict with that test. Both the quantization and the field equations change with resolution. The chosen axes and length enter in converting two independent waves to a vector field. A different decoder can discard one wave or produce longitudinal outputs. There is no physical derivation of gauge redundancy, charged matter or a preferred conversion here.

## Error proof

For each complete lifted wave use the norm $\|v\|_h^2=h^3\sum_i|v_i|^2$. For compact data the support up to fixed time remains in a box of bounded physical volume by finite propagation. Compare first to the **unrounded** linear mesh wave initialized with exact samples on the two starting slices. In Fourier variables its recurrence is $u_{n+1}=2a u_n-u_{n-1}$ with $a=(\cos\xi_x+\cos\xi_y+\cos\xi_z)/3=\cos\theta$. The response $G_j$ at lag $j\ge0$ after an additive impulse is

$$
G_j=\frac{\sin((j+1)\theta)}{\sin\theta},\qquad |G_j|\le j+1,
$$

including both endpoints by continuity. The same response and its one-step shift propagate the two initial errors. Parseval therefore gives an $O(h^{-2})$ bound for accumulated forcing of unit norm at each step through fixed time. Initial errors have amplification at most $O(h^{-1})$.

**Mesh error.** Substituting the smooth wave in the linear recurrence leaves residual $O(h^4)$ by Taylor expansion and $u_{tt}=\Delta u/3$. The same estimate holds after a fixed number of spatial differences divided by the corresponding powers of $h$, by smoothness. Thus the linear mesh error and those spatial differences are $O(h^2)$. Its centered first time derivative is also $O(h^2)$, since $(G_{j+1}-G_{j-1})/(2h)=\cos((j+1)\theta)/h$ with $G_{-1}=0$, and the newest impulse has coefficient $1/(2h)$. For the second time difference use the recurrence divided by $h^2$. The spatial Laplacian of the error and the scaled residual are both $O(h^2)$. Two composed centered first time differences average that second difference at three consecutive times with weights $(1,2,1)/4$. These estimates cover all derivatives required below. One can evolve backwards at the initial boundary since the same recurrence holds in reverse.

**Rounding.** The initial physical errors are $O(\delta)$ and the force error is at most $\delta/3$ at every site per step, hence $O(\delta)$ in the stated norm. The response bound gives a potential error $O(\delta/h^2)$ from rounding alone. The pointwise total error is at most $h^{-3/2}$ times the norm bound, hence $O(h^{1/2}+\delta/h^{7/2})=o(1)$ under the stated margin condition. This proves the safety of both labels and representatives on the lifted solutions, before applying any modular operation.

For a centered spatial derivative $D_i^0$, $|\sin\xi_i|\le\sqrt3\sin\theta$ since the mean of the squared cosines is at least the square of their mean. Thus $D_i^0 G_j$ has norm at most $\sqrt3/h$, independently of lag. Summing gives $O(\delta/h^2)$ for the first spatial derivative of the rounding error. Every extra centered difference costs at most $1/h$ in the worst case, also for a time difference by taking the supremum over adjacent times. Each field term has at least one spatial derivative and at most three total derivatives. Each evolution residual has at most four. This gives the displayed rounding bounds.

**Parity interpolation.** Let $P$ be the mask of one spacetime parity and $C_x$ the average of the opposite spatial neighbours along $x$. The recovered wave for that parity is $P u+(1-P)C_x u$ in terms of its own full lift. Every centered first difference, spatial or temporal, swaps $P$ with $1-P$ as it passes through the mask. It commutes with $C_x$. Hence a whole string of such differences acts on the underlying wave before masking and averaging, with a possible final parity exchange. No difference of a bare discontinuous mask occurs. The extra average costs $O(h^2)$ on each smooth target derivative. This gives the same estimates for the locally recovered fields. The centered divergences vanish algebraically by commutation, also for nonsmooth input. The derivative factors grow as the mesh shrinks. This is not a uniform bound on the gain of a physical instrument.

## A frame remains necessary for this code

The external axes do substantive work. Suppose both input waves depend only on $z$ and time. The raw checkerboard with its two labels remains invariant under the quarter-turn $(x,y)\mapsto(-y,x)$ about a lattice line. In fact a quarter-turn about **each** line parallel to $z$ through a lattice site preserves the parity and these input waves. The same symmetry persists under the update. A vector detector equivariant under such rotations and translations, with no further reference, must therefore have zero transverse output at every site. This holds even for nonlinear detectors. The fixed axes in the differential rule break that premise. The calibration could instead be supplied by additional oriented matter, whose dynamical construction is open. The representation spans continuum polarizations without establishing that the physical system chooses or measures them.

## Finite packet controls

Run `python3 -I -B limit.py` with NumPy. Use a unit periodic cube, $N=24,48,72$ per side, $h=1/N$, $M=N^6$, $L=1/(6\pi)$, and physical time $T=1/4$ at speed $c$. A ray at this speed would travel $1/(4\sqrt3)$ in that time. No speed or phase is fitted. Each test starts with the same physical packet at all resolutions. For carrier index $m$ use

$$
\phi+i\psi=\sum_{j\in\{-2,-1,0,1,2\}^3}
 w_j \exp\big(2\pi i[(m+j)\cdot r-c|m+j|t]\big),
\quad w_j=16^{-3}\prod_{a=1}^3\binom{4}{2+j_a} ,
$$

where the product of the three binomial coefficients is divided by $16^3$ once. The envelope at time zero is $\prod_a\cos^4(\pi r_a)$, localized on the torus, without compact support. A zero-frequency term where present contributes no field. Each row tests one packet with correlated quadratures. The mode proof establishes the general two-amplitude claim.

The six-component target $F=(E,cB)$ is evaluated by spectral differentiation of the continuum sum. Report the relative error $\|F_h-F\|_h/\|F\|_h$ and the residual $T\|\partial_t^0 F_h-(c\,\mathrm{curl}^0(cB_h),-c\,\mathrm{curl}^0 E_h)\|_h/\|F\|_h$ at $T$. Superscript zero denotes centered differences. The final column exchanges the two labels after subtracting the offsets. The JSON lists the three metrics in that order for each successive resolution.

| Carrier $m$ | Field error, 24 | 48 | 72 | Residual, 72 | Exchanged field error, 72 |
|---|---:|---:|---:|---:|---:|
| $(3,0,0)$ | 0.5376 | 0.1788 | 0.0841 | 0.0451 | 1.3636 |
| $(2,2,0)$ | 0.3184 | 0.0941 | 0.0432 | 0.0165 | 1.3864 |
| $(2,2,2)$ | 0.3054 | 0.0891 | 0.0408 | 0.0107 | 1.3884 |
| $(2,2,1)$ | 0.3092 | 0.0909 | 0.0417 | 0.0138 | 1.3877 |

All twelve evolutions through the observation stencil stayed inside the representative range and preserved the labels. The scaled centered divergences were below $10^{-10}$. In an additional control, evolving the same starting data before quantization under the real unrounded mesh recurrence with the same field map changed the fields by less than $10^{-4}$ in the same relative norm. Mesh dispersion and the finite-difference readout together dominate these errors at the tested precision. The axial case also has a different spectral alignment with the chosen frame. The carriers do not all have the same magnitude. The table tests convergence. It does not isolate intrinsic anisotropy.

The update itself uses integer arithmetic. Initialization, comparison and differentiation use floating point, with metrics rounded to four decimal places. The largest alphabet in this control is $8\cdot72^6$, about $1.11\times10^{12}$ levels. This is a substantial precision assumption. Neither the numerical experiment nor the theorem extrapolates fixed-alphabet behaviour.
