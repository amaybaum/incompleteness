# What can eight values per cell represent?

On one spacetime parity of the rounded rule, four diagonal families can carry **eight simultaneous smooth transverse profiles**. A calibrated average recovers them with bounded gain. A second, nonlinear decoder can represent **every smooth periodic source-free Maxwell solution with zero spatial mean**, including off-diagonal waves. Both limits work on fixed physical distances and times with shrinking physical readout regions, including convergence of first differences.

There is a decisive control. The second decoder also synthesizes waves at arbitrary speeds. Their phase relations are written across the initial data. The experiment establishes a representation and exposes a risk in using field convergence alone to infer emergent physics. Neither decoder is an autonomous instrument.

## Four carriers on a common sector

Use the [diagonal code and mirror templates](../structure/em.md#exact-diagonal-code-in-the-rounded-rule). On the infinite cubic lattice, at mesh and tick size $h$, the integer representatives evolve by

$$
X_{n+1}=\left(\left\lfloor(\textstyle\sum_{\rm nn}X_n+1)/3\right\rfloor-X_{n-1}\right)\bmod 8.
$$

Let $v_j$ be the rows of $V$ and let $R$ be the residue vector

$$
V=\begin{pmatrix}1&1&1\\1&-1&-1\\-1&1&-1\\-1&-1&1\end{pmatrix},
\qquad R=(2,0,0,0).
$$

With $u_j=v_j\cdot r-n$, allow arbitrary binary streams $b_j(u)$ supported on $u=R_j\bmod 16$. Prepare the two initial slices of

$$
X_n(r)=2+s_n F(r)+\sum_j b_j(u_j),
$$

where $s$ cycles through $(1,1,-1,-1)$ and $F$ is either mirror template. It has magnitude at most two and zero neighbour sum. The sum of the four arguments is $-4n$, incompatible modulo four with the sum of the four active residues. Thus at most three bits coincide, so all values stay in range. Each carrier contributes three copies of each adjacent layer to the neighbour sum. Subtracting the previous slice gives exactly the next one. All changes are on $x+y+z+n$ even. Signals can overlap, but their evolution here is additive. The same proof works with $F=0$.

**Recovering the streams.** Take $G=X_n+X_{n-2}-4$ at each site. The older slice is locally recoverable by reversing one step from the current pair. Then $G=\sum_j Z_j(u_j)$ where $Z_j(u)=b_j(u)+b_j(u+2)$. For carrier $j$ take $w_j=(2v_{jx},-v_{jy},-v_{jz})$. Its dot product with $v_j$ vanishes. The other dot products are $4,-2,-2$ in some order. Among the eight sites $r+d w_j$, $0\le d<8$, each interfering stream has at most two possible hits. A step of four can hit just one of the two residues $R_i,R_i-2$ twice, and a step of minus two can hit each once. At least two sites therefore give the desired term alone. Positivity gives

$$
Z_j(u_j)=\min_d G(r+d w_j),\qquad
b_j(u_j)=\min\{Z_j(u_j),Z_j(u_j-2)\}.
$$

For the second identity, the two outer bits at $u_j\pm2$ cannot both be live. Obtain the second argument by shifting $r$ by $-2v_{jx}e_x$. Reading along $v_{jx}e_x$ recovers consecutive stream positions. No knowledge of the mirror or absolute time enters these minima. With a registered lattice clock and origin, one can instead pick a guaranteed clean $d$ from residues alone, taking $G$ there at active slots and zero elsewhere. This version is affine in the two slices $n,n-2$.

## Bounded-gain averaging in four directions

Use speed $c=1/\sqrt3$ and the field pair $(E,cB)$. For each $j$ choose two fixed orthonormal vectors perpendicular to $v_j$. For each such vector $e$, prescribe an independent smooth bounded profile $f(s)$ in $[-1,1]$, with bounded first two derivatives, at $s=h u_j$. Sum the eight contributions

$$
f(s)\,(e,\widehat v_j\times e).
$$

These obey both divergence constraints and $\partial_t E=c\nabla\times(cB)$, $\partial_t(cB)=-c\nabla\times E$ by differentiation. The basis and magnetic assignment are supplied externally.

Give each polarization alternate available slots, one every 32 positions. For $p=(1+f)/2$ let $S_{\ell+1}-S_\ell$ equal the mean of $p(hu)$ over the 32 consecutive integers beginning at its slot $u_\ell$, with $S_0=0$. Write the bit $\lfloor S_{\ell+1}\rfloor-\lfloor S_\ell\rfloor$ there. The registered readout keeps this polarization's bits only, multiplies by 32 and fills the intervening 31 places with zeros. Call this sequence $a$. On every integer interval the sum of $a-p$ is bounded in magnitude by 96. Complete groups telescope to a discrepancy below 32 and each partial end contributes at most 32.

Convolve $a$ twice with a normalized length-$L$ box, using opposite orientations, and undo the scale of $p$. The triangular kernel has first and second difference norms in $\ell^1$ at most $2/L$ and $4/L^2$. Summation by parts against the bounded cumulative discrepancy gives a uniform value error $O(1/L)$ and first difference error $O(1/(hL^2))$ relative to the same smoothing of $p$. Smoothing a smooth profile and its scaled first difference costs $O(hL+h)$ relative to the desired value and derivative. All four coordinate steps advance or retard $u$ by one. Taking $L=\lceil h^{-2/3}\rceil$ gives uniform convergence of values and first derivatives, hence vanishing Maxwell residuals. Physical radius is $O(h^{1/3})$. The sup gain from the two observed raw slices to each scalar amplitude is bounded by 128, independently of $h$. Registration modulo 32 is essential to this particular decoder. This bound concerns readout errors, leaving stability of the intervening evolution open.

## Going off the diagonals with products

On a unit periodic target domain write a smooth real zero-mean free solution as

$$
(E,cB)=\Re\sum_{k\in\mathbb Z^3\setminus\{0\}} A_k e^{2\pi i(k\cdot x-\omega_k t)},\qquad
\omega_k=c|k|,\quad A_k=(e_k,\widehat k\times e_k),\quad k\cdot e_k=0.
$$

The two temporal branches are covered by independent $k$ and $-k$ amplitudes under the real part. This follows by decomposing each spatial Fourier coefficient into the two frequency solutions of the wave equation and using Faraday's law. Normalize by a fixed overall scale so each complex component has modulus at most one. Use the periodic lift as target. The raw data need not be periodic.

Set $\lambda_{kj}=(\omega_k+k\cdot v_j)/4$. Since $V^T V=4I$ and the rows sum to zero,

$$
\sum_j\lambda_{kj}=\omega_k,\qquad
\sum_j\lambda_{kj}v_j=k,\qquad
e^{2\pi i(k\cdot hr-\omega_k hn)}
=\prod_j e^{2\pi i\lambda_{kj}h u_j}.
$$

Write the six-component complex factor for each mode on each carrier. The first carrier includes $A_k$ and the other three repeat their scalar factor across components. Decode by componentwise products, summing the modes and taking the real part. The decoder needs the slot count and precision convention. It need not know $k$, $\omega_k$, amplitudes, absolute position or time.

Here are details ensuring a finite alphabet and a shrinking decoder. At $h=2^{-m}$ truncate to $0<\|k\|_\infty\le m$, giving $M=O(m^3)$ modes. Fixed finite lists also work. Use $B_*=2m$ bits for each real or imaginary part, rounded to the nearest of $2^{B_*}$ evenly spaced values in $[-1,1]$. At each $u=R_j+16P\ell$ sample all factors for that carrier and store a word of $P=5+24B_*M$ available positions. Begin with 1110, follow each data bit by zero and append a final zero. Each word contains exactly one triple of ones spaced by 16 raw positions. Its location identifies the grid of available slots and the word boundary. Read the two complete words bracketing the event and interpolate the decoded samples linearly. A radius of three word lengths plus the constant separation stencil suffices.

The sample spacing is $H=16Ph=O(hm^4)$. Each factor has second derivative $O(m^2)$, giving interpolation and quantization error $O(H^2m^2+2^{-B_*})$. Products have four bounded factors, so the uniform error relative to the truncated field is $O(M(H^2m^2+2^{-B_*}))=o(h)$. Thus centered differences divided by $h$ also converge to the corresponding derivatives of the truncation, whose higher derivatives are uniformly bounded by rapid Fourier decay. The omitted smooth tail vanishes with its first derivatives. This proves uniform field and first derivative convergence on fixed spacetime windows. The raw radius grows as $O(m^4)$ cells. The recovered sample arithmetic has worst-case gain $O(M)$, and a single framing or high-order bit error can matter macroscopically.

## What these tests exclude

* **No selection by this synthesis.** Replace $\omega_k$ by $2|k|$ in the product identity. It remains exact, even though this phase speed exceeds the lattice's axial causal speed. The Maxwell evolution residual for a nonzero single mode then has nonzero complex amplitude proportional to $2\pi(2-c)|k|$. The raw law transports only the four prepared streams. No finite local change between two distinct stream preparations is possible on the infinite lattice at fixed background. A changed bit is locally recoverable everywhere on its infinite plane from the initial pair. For a bounded observation window only a finite initial region with its causal margin is needed, but that region contains distributed advance information.
* **No off-diagonal limit from adding the streams alone.** For a sum of functions of the four individual arguments, every non-diagonal spatial Fourier mode is excluded in a locally uniform continuum limit. For each $j$ choose an integer vector perpendicular to $v_j$ and nonorthogonal to the proposed wavevector. The product of the four spatial translation differences along these vectors annihilates the sum. Approximate fixed physical lengths by lattice multiples and pass to the limit. Each translation length can be chosen so the proposed Fourier mode has nonzero multiplier, a contradiction. The argument also covers homogeneous linear stencils on raw differences and fixed-period weights by taking multiples of their periods. Products evade this restriction.
* **No bounded number of observations for a continuous range.** A homogeneous decoder of $D$ raw values has at most $8^D$ outputs per resolution. A scalar component spanning an interval of length $A>0$ on a connected window has limiting worst-case error at least $A/(2\,8^D)$ for bounded $D$, by covering the interval and using mesh density. External coordinates or analog memory would change this count.

The earlier [precision threshold](../limits/threshold.md) tests arbitrary accurate initial lifts of the scalar field. These constructions require special preparations, growing numbers of observed cells and a separate physical interpretation. A stronger test would demand localized interventions and an instrument generated by the same rule. No derivation of transversality or gauge freedom follows here.

## Replay and limits of the numerical checks

Run `python3 -I -B finite.py` with NumPy. The exact part evolves both mirror templates on a side-16 torus, all 16 constant slot-occupancy combinations for 16 ticks. It compares every next slice to the formula and checks 8,388,608 extracted bits. The interpolation and averaging checks then operate on separated streams directly. They do not simulate a full three-dimensional grid at the fine resolutions.

The averaging test uses eight periodic cosine profiles at frequencies 1 through 3, with different phases, over the entire unit interval. The output columns are mesh exponent, box length, maximum amplitude error and maximum scaled centered derivative error.

| $m$ | $L$ | Value | Derivative |
|---:|---:|---:|---:|
| 12 | 256 | 0.2516874 | 9.55343 |
| 15 | 1024 | 0.0624999 | 4.16355 |
| 18 | 4096 | 0.01572 | 1.98930 |

The product test uses three simultaneous modes $(1,0,0),(1,2,0),(1,1,1)$ and three fixed spacetime points rounded to the mesh. It checks the largest sampled six-component Euclidean error against the prepared target and the larger of the two sampled Euclidean Maxwell evolution residuals using centered differences.

| Speed | $m$ | Raw word spacing | Field error | Evolution residual |
|---|---:|---:|---:|---:|
| $c$ | 20 | 46160 | 0.0090984 | 0.13795 |
| $c$ | 22 | 50768 | 0.0005746 | 0.08868 |
| $c$ | 24 | 55376 | 0.0000559 | 0.00885 |
| 2 | 24 | 55376 | 0.0002567 | 14.88086 |

The last row measures field error against its own speed-two target, while testing the same Maxwell equations as above. Small representation error coexists with a large physical residual. The limiting claims rely on the estimates, independently of the sampled trends.
