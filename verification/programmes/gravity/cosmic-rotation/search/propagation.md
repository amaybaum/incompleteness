# Compact pulses and a finite-time Maxwell readout

**Decision.** A compact launch can give exact staggered Maxwell fields through any chosen finite time. The price of the exact scalar construction grows exponentially with the number of updates. An approximate continuum construction for smooth sources needs only polynomial precision, even with a one-level error at every cell on every tick. Both use a prescribed, oriented readout. Fixed precision, intrinsic electromagnetic coupling and physical gauge redundancy remain open.

## Breadth checks

Use the rounded rule on displacements about a constant halfway up the alphabet. The next displacement is $R(S)-X_{n-1}$ reduced into the signed interval, where $S$ sums the six current neighbours and $R(S)=\lfloor(S+1)/3\rfloor$.

1. **E1, direction.** Launch $X_0=0$, $X_1=\operatorname{round}(M h g)$ for $h=1/N$, $g(x)=(1-4|x|^2)_+^6$ on physical positions and $q=8M$. At $N=12$, $M=4$ loses the entire launch. At $M=144$ the radius-one shell is silent at tick 24. At $M=20736$ the shell ranges from 164 to 192 levels. The parity channels have the same intended velocity.
2. **E2, robustness.** For the last preparation an extra $+1$ one site from the center on the first positive tick changes 743 cells at tick 24. A $-1$ changes 1,268. The finite control uses a side-48 torus. Its reach is shorter than that needed to bring any periodic copy of the source to the sampled shell. The counts refer to the entire torus.
3. **E3, transverse equations.** Let $\lambda=2\sum_i(1-\cos k_i)$ for lattice wavevector $k$. The unrounded scalar dispersion gives $3\sin^2\omega=\lambda(1-\lambda/12)$. Subtracting $\sum_i \sin^2 k_i$ gives $\sum_i(\cos k_i-\overline{\cos k})^2$ where the bar averages over axes. Thus matching centered space and time Maxwell differences at a scalar frequency requires equal cosines. Only $4N-6$ of the $N^3$ modes on an even side-$N$ cube pass, counting both repeated-root cases. Forward and backward differences instead give the correct factor $\lambda$ everywhere. This motivated the exact map below.

## 1. How much precision buys exact propagation?

Use a nonwrapping lift and require the actual scalar to obey $3(X_{n+1}+X_{n-1})=S_n$ through updates $n=1,\ldots,T$. On the infinite lattice with zero displacement at tick zero and **finitely supported integer** tick-one data this is possible **if and only if every tick-one value is divisible by $3^T$**, given enough representative range.

Sufficiency follows by losing at most one factor of three per update. Conversely $S_n$ vanishes modulo three for each of the specified updates. A nonzero finite pattern modulo three always has nonzero neighbour sum somewhere. One step beyond an extreme face, the sum sees just one nonzero entry. Thus $X_1,\ldots,X_T$ are individually divisible by three. Divide these slices and the zero slice by three and repeat with one fewer update. This proves necessity. It concerns exact scalar propagation, leaving other encodings and approximate laws open.

For example set $X_1=3^T f$ for any compact integer pattern. A finite alphabet suffices. The operator taking a tick-one pattern to tick $n$ has Fourier multiplier $\sin(n\theta)/\sin\theta$ with $\cos\theta=\sum_i\cos k_i/3$. Its magnitude is at most $n$, including endpoint limits. Hence $(T+1)\|X_1\|_2$ bounds every displacement through tick $T+1$. Place the constant baseline and the alphabet boundary beyond the required magnitude on either side, allowing the additional margins below.

### 2. Two protections against errors

**Sparse errors.** Add one factor of three to the initial scale, so every ideal displacement remains a multiple of three. On each starting slice allow arbitrary errors of size at most one on a set for which every site has at most one neighbour in that set. The two sets may differ. With a one-level margin, the error follows $e_{n+1}=-e_{n-1}$ pointwise. Indeed each ideal sum is divisible by three and its change is at most one. The rounding therefore absorbs it and the condition persists. Nearest-multiple-of-three decoding recovers every ideal sample.

The allowed density reaches $1/6$. Choose $x+3y+5z\bmod12$ equal to 0 or 1. The neighbours visit all six residues of the opposite parity, including exactly one selected residue. Counting six neighbours per selected site gives the matching upper bound for this packing condition on a torus, or asymptotically in large boxes. Two neighbours of one center with like errors can generate a new error. No unrestricted one-sixth tolerance is claimed.

**Dense errors.** Even arbitrary integer errors of magnitude at most one on both starting slices and at every subsequent update admit exact decoding at a higher cost. Put $L=T+1$ and

$$
K=(2L+1)^2(2L+L^2).
$$

Multiply $3^T f$ by the additional spacing $2K+1$ and reserve more than $K+1$ levels beyond the ideal range. The error of the unrestricted lift solves the linear recurrence with additive forcing of magnitude at most $4/3$ from rounding and external errors. For one target keep just input and forcing sites inside a box of side $2L+1$ enclosing its backward cone. Each time slice has Euclidean norm at most $(2L+1)^{3/2}$ times the pointwise bound. Using the multiplier bound above, both initial slices cost at most $2L$ and the forcing at most $4L(L-1)/6$ in these units. This is below $K$ after restoring the volume factor. Consequently wrapping never intervenes and nearest-spacing recovery is exact. Noise here means a bounded additive perturbation, not arbitrary symbol replacement.

## 3. A staggered field map with no blind direction

Let $D_i^+=(T_i-I)/h$, $D_i^-=(I-T_i^{-1})/h$, with spatial shifts $T_i$. Write $C^\pm=D^\pm\times$, $\Delta=D^-\cdot D^+$ and use analogous temporal differences $\partial^\pm$. The wave operator is $P=3\partial^-\partial^+-\Delta$. All ticks here use mesh $h$ in time and space.

For a constant baseline subtract it first and apply any specified nearest-spacing recovery. The two parity masks select $x+y+z+n$ even or odd in integer indices. Each masked scalar separately obeys the exact scalar recurrence whenever the full lift does. Each input to an update belongs to the output parity. Call the two masked signals $U,V$ after any common constant normalization and the optional spatial smoothing below. At a fixed physical length $\ell>0$ define column operators

$$
a=(1,2,3+\ell D_1^-)^t,\quad a^*=(1,2,3-\ell D_1^+)^t,
\quad A=C^-aU,\quad D=C^+a^* V.
$$

Here the star conjugates the Fourier symbol componentwise. Set

$$
E=-\partial^+ A+C^-D,\qquad B=C^+ A+3\partial^- D .
$$

Both Gauss constraints $D^-\cdot E=D^+\cdot B=0$ hold identically. Commuting differences and using $C^-C^+ A=-\Delta A$ and $C^+C^-D=-\Delta D$ gives the exact discrepancies

$$
3\partial^-E-C^- B=-C^-a P U,\qquad
\partial^+ B+C^+ E=C^+a^* P V .
$$

Thus the protected construction yields both first-order [staggered equations](../structure/em.md#target-and-assumptions) at every interior step with available slices. Reading incurs one tick of latency. Adding $-D^+\phi$ to $E$ allows $A\mapsto A+D^+\chi$, $\phi\mapsto\phi-\partial^+\chi$ with unchanged fields. This is a freedom of auxiliary potentials only.

**Rank test.** Write $d^\pm$ for the difference symbols. The electric columns up to nonzero factors at a simple scalar frequency are $d^-\times a$ and $d^-\times(d^+\times\bar a)$. They are Hermitian orthogonal because $d^+=-\bar d^-$. If the first vanished we would need $d_2^-=2d_1^-$. The two numbers $h d_i^-$ lie on the circle $|1-z|=1$, where $z$ and $2z$ can both lie only for $z=0$. Hence both vanish and then so must $d_3^-$. The second column cannot vanish either because $d^-\cdot d^+$ is strictly negative at nonzero wavevector and the inner cross product is nonzero and perpendicular to $d^-$. In the continuum the imaginary part of the third frame entry prevents parallelism for $k_1\ne0$ and the first entry does so for $k_1=0$.

Each sector can vary its amplitude at one such frequency independently of the other sector by preparing the corresponding masked wave. Masking pairs it with a frequency shifted by $\pi$ on all three spatial axes and in time. **Arbitrary amplitudes at all frequencies simultaneously do not follow.** The zero-displacement compact launch additionally ties its two time branches. This rank test describes the assigned readout. A longitudinal readout of the same data is still possible.

## 4. Smooth sources without exponential precision

Take any two fixed smooth compact velocity profiles $g_0,g_1$ on the infinite lattice in physical coordinates. Use zero displacement and select $\operatorname{round}(M h g_j)$ at tick one according to parity $j$. Set $M=N^7$, $h=1/N$. Normalize by $M$ and after masking apply the fixed local filter

$$
H=2\left((6I+\textstyle\sum_{\rm nn} T)/12\right)^3
$$

where the sum is over all six unit shifts. On any fixed physical time interval the resulting fields converge in local volume-weighted $\ell^2$ to the above differential map with ordinary derivatives applied to the two continuum waves of speed $1/\sqrt3$. The errors in the two first-order equations also vanish, even allowing one-level perturbations everywhere as above. The fixed orientation changes amplitudes by direction. Isotropy here concerns the limiting scalar propagation.

**Proof.** First use two full unrounded waves initialized at $0,hg_j$. They converge with their required derivatives by the [smooth-wave estimate](../limits/limit.md#error-proof). Explicitly the second-slice discrepancy $O(h^3)$ and per-step residual $O(h^4)$ give $O(h^2)$ error by the multiplier bound, also after any fixed number of spatial differences on smooth data. A forward or backward time derivative costs at most $1/h$, sufficient for the fields. For a mask applied to its corresponding wave, the constant half of the mask followed by $H$ gives the identity up to $O(h^2)$ on smooth samples. The alternating half moves the spectrum by $\pi$ in every coordinate. Commuting that sign through $H/2$ replaces the filter by $(-h^2\Delta/12)^3$. Thus the unwanted term costs $O(h^6)$ before and at most $O(h^3)$ after the field stencil. The filtered masked unrounded waves still solve the exact discrete equations.

On any fixed region enlarge the input box by the propagation time and stencil reach. In the volume norm, initial quantization and every forcing cost $O(1/M)$ there. The same multiplier bound gives $O(1/(Mh^2))$ potential error, hence $O(1/(Mh^5))$ field error and $O(1/(Mh^6))$ first-order residual. Multiplying by $h^{-3/2}$ converts the potential estimate to a vanishing pointwise error uniformly on any translated unit box. The smooth unrounded reference is uniformly bounded by the same conversion on its $O(h^2)$ error and boundedness of the continuum solution. Thus a sufficiently large constant times $M$ levels avoids wrap. These are sufficient rates. The filter, parity registration, unbounded precision and calibrated differential gain remain external resources.

### Numerical checks

Run [propagation.py](propagation.py) with Python and NumPy. For the radial control, at time two and radius one the continuum scalar is $(1-4(2c-1)^2)^7/(112c)$ by spherical averaging, with $c=1/\sqrt3$. The table uses the raw normalized scalar before the vector map. The second direction is $(1,2,2)/3$.

| $N$ | Axis | Oblique |
|---:|---:|---:|
| 12 | 0.009293 | 0.007920 |
| 24 | 0.008033 | 0.007697 |
| 36 | 0.007814 | 0.007668 |
| Limit | 0.007646 | 0.007646 |

The compact polynomial bump is $C^5$ and serves as a scalar control. A reflected octant agrees with full periodic evolution at $N=12$. The Fourier replay checks the dispersion counts and both columns on sides 8, 12, 16, 20. An integer side-24 run at unit mesh and length, $q=200000000$, $T=8$, checks all 13,824 cells with 2,304 errors per starting slice. It verifies exact recovery over ten slices, both divergences, auxiliary gauge changes and seven consecutive first-order steps. The code omits a common filter normalization for integer arithmetic. A separate dense test adds errors everywhere every tick, with extra spacing 71,479 and peak actual error 14. General bounds use the proofs above.
