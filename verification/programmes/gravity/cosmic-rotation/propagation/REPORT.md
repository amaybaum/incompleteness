# Can a prepared handed lattice rotate a propagating signal?

## Decision

**Two transverse patterns travel exactly. We found no reliable accumulated polarization rotation.** On the very same eight-value rounded background family that distinguishes local mirror probes, there are placements where two bits travel together in one scalar field. They can be read at increasing distances with the same calibration in the two mirrored backgrounds. A different, finite dipole probe produces delayed mirror-odd responses, but even the sign can depend on decoding. The measured cross term in that test requires nonlinearity.

Goal for #2127 and draft #2128 is to distinguish a local handed response from a prediction of optical transport. The [previous report](../REPORT.md#decision) supplies the background, mirror test and optical caveats. The [follow-up bound](https://github.com/amaybaum/incompleteness/pull/2128#issuecomment-8219585502) concerns fixed one-tick probes and fixed deadlines. The scientific baseline is release 3.2.4, papers/SM.md §4.1 and §4.2, lines 362–368 in particular. No new premise is adopted.

Three parallel investigations examined mode construction, propagation and resolution independently of Claude. The lead combined them, checked transfer in the threshold regime and tested a stream with fixed readout. The constructions are analytical with exact integer examples. The dipole scan is exploratory. Cross-checks within this work are not independent physical replication or Lean certification.

## 1. A traveling pair with independent amplitudes

Use the six-neighbour rounded rule with representatives from 0 to $q-1$, $q=4b$. Set $R(n)=\lfloor(n+1)/3\rfloor$ even for negative integers. Write $B_t=b+s_tF$ for the previous spatial pattern or any translated, cubic-rotated or reflected copy, with $s_t=(1,1,-1,-1)$ repeated in any phase. Its neighbour sum is $6b$. With $u=B+d$ inside the representative interval the exact lifted difference law is

$$
d_{t+1}=R\left(\sum_{\rm nn}d_t\right)-d_{t-1}.
$$

The equality over integers applies for a proposed history staying in range. Outside this region one must update the representatives themselves. The simulation does that.

### Two transverse patterns

Let $S=(0,1,0,-1)$ and $C=(1,0,-1,0)$ repeat every four sites. Define

$$
U(x,y)=S_xC_y,\qquad V(x,y)=C_xS_y .
$$

These are distinguishable with local samples. They have disjoint supports, take values in $\{0,\pm1\}$ and each has zero transverse neighbour sum. A quarter-turn permutes the two with one sign change. Because $R$ is odd, the lifted field $Uu(z,t)+Vv(z,t)$ evolves as two independent copies of the one-dimensional recurrence

$$
u(z,t+1)=R(u(z+1,t)+u(z-1,t))-u(z,t-1).
$$

This exact decomposition uses a pattern across sites. There is one scalar value at a site. The transverse period of four is a physical preparation, repeated on an infinite lattice or a compatible torus. In particular this is not a spatially uniform plane wave with two internal photon states.

### Exact packet and receiver

Take $n=3z-t$ and $u(z,t)=(-1)^tf(n)$. The shortest example used here has $f(0),\ldots,f(6)=(1,0,-2,0,2,0,-1)$ and zero elsewhere. The necessary and sufficient scalar identity is

$$
R(f(n-3)+f(n+3))=-f(n-1)-f(n+1).
$$

After three ticks the packet advances one plane and changes sign. The two components undergo the same sign change. The support is finite along the axis and periodic across it. Timing is known. No repainting or intermediate intervention is used.

More generally set $f(2j)=(-1)^jh_j$, zero on odd arguments. Substitution at $n=2j+1$ gives

$$
|-h_{j-1}+3h_j-3h_{j+1}+h_{j+2}|\le 1 .
$$

For desired integer $m$ with $|m|\ge2$ put $h=\operatorname{sgn}(m)\,1_{[0,|m|-1]}*1_{[0,K-1]}$ with integer convolution and $K>|m|+1$. The third-difference generating polynomial up to a shift and sign is $(1-X)(1-X^{|m|})(1-X^K)$. Its eight powers are distinct, proving the bound. The small case $|m|=2,K=3$ also works by cancellation. For zero input use zero throughout. Two components with common $K$ have a shared plateau for $\max|m_i|-1\le j<K$. Their signed coefficients are read at $(1,0,z)$ and $(0,1,z)$ after subtracting the background and removing $(-1)^{t+j}$ at $3z-t=2j$.

Thus arbitrary rational amplitude ratios can be represented by scaling the integer pair and choosing $b\ge2+\max |m_i|$. The waveform can depend on the requested amplitude. This is a code, not linear superposition of arbitrary waveforms. At a common distance $D$ and delay $3D$, the transfer of the two patterns is exactly $(-1)^D I$ for the entire admissible packet. The relative phase change is zero for every distance, including on mirrored backgrounds.

### Same eight-value medium, same equipment

With $b=2$, choose $B_t=2+s_{t+1} F(x+1,y,z)$ and also test $F(x+1,-y,z)$. Use the **same** positive binary coefficients $a_j,c_j$ and add

$$
d_t=(-1)^t\sum_j(a_j U+c_j V) f(3z-t+16j).
$$

Here $f$ is the seven-entry example. Neighbour stencils in the scalar identity only reach three indices either way. The intervals $[-3,9]$ shifted by 16 are disjoint. It is therefore enough to verify one pulse for each binary pair. At nonzero entries test $n=0,2,4,6$ and $z\bmod4$ on the transverse cell. A 16-tick shift leaves the phases unchanged. These finite checks plus the recurrence prove exact propagation for an arbitrary train in the specified geometry. The initial two slices encode the whole train. No claim of autonomous real-time generation follows.

At $t=3z+16j-2$ compare the current raw value with the value eight ticks earlier at the same site. The earlier measurement has $n=10$, a blank between packets at the same background phase. Multiplication of the difference by $(-1)^{t+1}$ returns $2a_j$ or $2c_j$. The decoder requires two local memories and a clock in an implementation. Here the comparison is external. A 17-symbol sequence visiting all 16 ordered symbol transitions gave **510 correct two-component readings out of 510** across 15 planes ($z=4$ through 18) and both backgrounds. This is an exhaustive transition check on one train, not a sampling error estimate.

## 2. Distance, mirrors and false indications of rotation

### Placement dependence

For each alphabet, use 24 proper cubic orientations, 64 shifts in the period cell and two phases. The other phases follow by translation by $(2,2,2)$, which negates $F$. The 3,072 equally weighted entries need not be distinct. Check the full unwrapped packet with fixed coefficients. Counts describe sufficient placements under the no-wrap test. They do not exclude other encodings or recovery mechanisms.

| Alphabet | U alone | All four binary pairs | All four with identical code also on y mirror | All nine signed pairs |
|---|---:|---:|---:|---:|
| 8 | 1,152 | 256 | 128 | 0 |
| 12 | 1,920 | 1,152 | 384 | 0 |
| 16 | 3,072 | 3,072 | 3,072 | 3,072 |

The direct simulation seeds just the two initial slices with a pure U packet, reducing modulo $q$ even in the failing placements. It measures all 16 sites at the expected peak on planes 3 through 15, through tick 43. On each such plane the exact template counts equal the first numeric column. At plane 15 the signed V projection is nonzero individually in 384, 96 and 0 entries respectively. It cancels in the ensemble. The nominally handed ensemble does not ensure a shared direction of rotation.

**Exact symmetry control.** The proper transverse half-turn $(x,y)\mapsto(2-x,-y)$ leaves U unchanged and negates V. It preserves the background distribution. A pure U launch and an equivariant background-difference readout therefore give zero mean V projection at every plane and time, even with wrapping. This is a property of this particular source, detector and averaging procedure. Individual preparations can give other results.

### A broader conditional obstruction

At fixed axial range and time let the **ensemble-averaged** response to transverse scalar input be linear, translation invariant in the transverse plane and equivariant under its quarter-turns. Assume one scalar input and output per transverse position, the same temporal drive for both channels and matched spatial templates for preparation and detection. Work on a finite transverse torus with the ordinary inner product, or finite-support tests on the plane. Translation invariance gives a convolution kernel. The half-turn forces $K(r)=K(-r)$, so the spatial transfer is symmetric. On an orthonormal template pair transforming as a quarter-turn, the projected two by two matrix is symmetric and commutes with the quarter-turn. Hence the matrix is scalar. Its diagonal entries agree and both off-diagonals vanish. The statement holds at each delay and therefore for the complex frequency response under the same projection. This argument uses no reflection symmetry. The selected modular-linear update gives background-independent additive differences, although an arbitrary nonlinear real decoding of residues need not meet the linear-response hypothesis.

This excludes an averaged rotation within that matched, linear, scalar class even in a handed ensemble. It leaves open a fixed structured medium without continuous lattice-translation averaging, nonlinear response, multiple internal modes, distinct launch and detection maps and an actual vector electromagnetic field. A purely axial scalar plane constant across its transverse plane is itself fixed by the quarter-turn. An equivariant transverse vector readout of that symmetric configuration must vanish.

### A less symmetric probe at q = 8

Instead of the exact U packet, change the current slice at $(1,0,0)$ and $(-1,0,0)$ by $+A,-A$ modulo eight, $A=1,2,3$. Keep the preceding slice unchanged. Compare the equivalent y launch, separate tips, flat medium and y mirror. The pattern repeats every four transverse sites. The longitudinal light cone is evaluated exactly through tick 32. Use the 3,072 entries above. Let $r$ be the difference between perturbed and baseline representatives. Each site can be read as raw $r$ or a signed residue with the ambiguous half-modulus assigned zero. On each plane use $X=u(+x)-u(-x)$ and $Y=u(+y)-u(-y)$ for the chosen decoder $u$, and $P=\sum u^2$ over all 16 sites. Define the coherent fraction

$$
C_{\rm dip}=\frac{\langle X\rangle^2+\langle Y\rangle^2}{2\langle P\rangle},
$$

zero on blank planes. This measures the fraction of mean squared signal in the two coherent projections. It has no interpretation as a conserved energy.

**Fastest front.** At the first possible tick $t=z>0$, the only perturbed parent is directly behind the detector. There is no transverse mixing. Its raw difference lies in $[-4,7]$, so $R(r)$ lies in $[-1,2]$. On a baseline between 0 and 4 only a negative increment at zero can wrap. The longest chain after such a wrap is $7,2,1,0$. Hence the first possible front is blank from plane four onward. This leaves slower signals possible.

**Delayed outputs.** The following exploratory times maximize signed coherence independently at each distance for $A=2$. They do not track a single phase front. Sums are over the ensemble.

| Plane | Tick | Signed sum X | Signed sum Y | Signed fraction | Raw sum X | Raw sum Y |
|---|---|---:|---:|---:|---:|---:|
| 1 | 1 | 4848 | 0 | 51.416% | 3696 | 0 |
| 2 | 2 | −720 | 0 | 8.371% | −720 | 0 |
| 3 | 3 | −144 | 0 | 2.344% | −144 | 0 |
| 6 | 26 | 744 | −20 | 0.143% | 808 | 12 |
| 7 | 27 | −1032 | 48 | 0.343% | −584 | 0 |
| 10 | 32 | −1640 | −48 | 0.980% | −520 | 32 |

For all scanned planes at least six steps out, through tick 32, maximum signed fractions for the three amplitudes were 2.344%, 0.980% and 1.128% respectively. At plane six, tick 26, amplitude two, the signed Y sum is −52 on 2,640 nonwrapping starts and +32 on 432 wrapping starts. This conditioning also selects backgrounds. It cannot by itself localize an effect to the source.

The mirror flips Y and leaves X unchanged. The quarter-turned source rotates the means accordingly. Flat control and either single tip alone give zero mean Y. A quarter-turn about one isolated tip maps one y detector to the other while preserving the ensemble. Adding separate tip responses would give zero Y. The paired cross term therefore needs nonlinearity somewhere in the chain. Its sensitivity to decoding and launch conditioning, alongside poor coherent overlap, prevents interpreting it here as a measured rotation rate.

### A second propagation geometry

Set $j=x+y+z-t$. Add a single moving plane at $j=0$ with value $h_A(x_i-x_k)$ for distinct coordinate indices $i,k$, where $h_A(d)=\max(0,\min(d,A,6+A-d))$ for $d$ reduced modulo 16, $A=1,2,3$. Its second difference has magnitude at most one, so the three advancing neighbours sum to $3h_A$ plus at most one unit of error. Rounding recovers $h_A$. The retreating triple obeys the same identity. All other sites satisfy the recurrence with zero perturbation force. The strip stays in range on the original $q=8$ background. It moves one diagonal plane per tick at normal speed $1/\sqrt3$.

At $r=(l,l,l)$ on tick $3l$, sum $e\,d(r+3e)$ over the six ordered differences of coordinate unit vectors $e$. Direct substitution gives $2A(e_i-e_k)$, where the subscripts denote the two chosen axes. These directions span the transverse plane and arrive unrotated. The receiver uses six calibrated samples. The 270 comparisons cover five positions, three amplitudes, six directions and three backgrounds. No arbitrary linear superposition is claimed for these strips.

## 3. Resolution, disturbance size and travel time

The exact axial construction has zero rotation at every range for every admissible coefficient pair. Keeping the integer peak fixed and increasing $q$ reduces its fractional size without changing the proof. Increasing peak resolution by widening the waveform while staying within the no-wrap bound also preserves the identity. This is a statement about a prepared code. It does not establish a long-wavelength continuum limit. Its transverse period remains four cells. The unscaled integer dynamics has no arbitrarily small nonzero perturbations.

**Uniform finite-time estimate.** For general integer perturbations first solve the unconstrained lifted recurrence. Let $A$ be the six-neighbour mean. Then

$$
d_{t+1}=2A d_t-d_{t-1}+e_t,\qquad |e_t|\le 1/3 .
$$

With $U_n$ the Chebyshev polynomials of the second kind and $U_{-1}=0$,

$$
d_t=U_{t-1}(A)d_1-U_{t-2}(A)d_0+\sum_{j=1}^{t-1} U_{t-1-j}(A)e_j .
$$

The lattice Fourier symbol is $a(k)=(\cos k_1+\cos k_2+\cos k_3)/3$. The squared norm of the convolution kernel of $U_n(A)$ is at most the normalized integral of $1/(1-a^2)$ over the three-dimensional frequency torus, by the sine formula for $U_n$. This integral is finite because the isolated extrema are quadratic and the singularity is locally of order $|k-k_*|^{-2}$ in three dimensions. The kernel is supported in a cube of side $2n+1$. Cauchy–Schwarz gives an absolute-sum bound proportional to $(2n+1)^{3/2}$. Periodizing cannot increase that bound.

For initial supremum at most $M$ on both slices this proves a volume-independent $O(Mt^{3/2}+t^{5/2})$ bound. On a fixed torus of $N$ sites, the spectral bound $|U_n|\le n+1$ gives the explicit alternative

$$
\|d_t\|_\infty\le\sqrt N\left((2t-1)M+t(t-1)/6\right),\qquad t\ge1.
$$

While the bounds through the deadline stay below or at $b-2$ the two handed backgrounds give identical incremental evolution. At fixed $M$, $t=o(b^{2/5})$ suffices uniformly in volume as $b$ grows. On a fixed torus $t=o(\sqrt b)$ suffices. Larger alphabets here mean larger margins in representative space. Changing the medium by moving the baseline toward an edge can invalidate that comparison.

**Long-time counterexample.** Choose a perturbation periodic along one axis with period five, constant on the other two. Start with $(0,-1,-1,-1,-1)$ and $(0,-1,0,0,-1)$. The lifted update uses $R(d_{i-1}+4d_i+d_{i+1})-d_{{\rm prev},i}$. Direct iteration gives $d_{11}=d_0+13$ and $d_{12}=d_1+14$ componentwise. Adding an integer affine function of time constant in space preserves this recurrence. Uniqueness gives $d_{t+11}=d_t+13+t$, so $d_t=t^2/22+O(t)$. Unit initial changes can reach a representative boundary on the scale $\sqrt b$ even on a fixed compatible torus. This refutes universal stability of the lift. Crossing that boundary does not establish any rotation.

## Reproduction and limits

Run **python3 -I -B replay.py** in this directory with Python 3.10 or later, NumPy and g++ with C++17 support. The program compiles the dipole simulation in a temporary directory, checks the individual controls, prints structured results and compares with **expected.json**. No network or sky data are used.

- **axial.py** checks the convolution identity for peaks 2 through 100, ten two-component and mirrored cases on a 4 by 4 by 32 torus for 110 updates and the accelerating orbit. The small waveform is tested separately within the ten cases.
- **stream.py** compares paired time samples on a 4 by 4 by 128 ring for the fixed binary code and its mirrored medium. **diagonal.py** uses exact shrinking backward cones.
- **transport.py** records the four placement counts in table order. Each snapshot records plane, exact templates, signed and raw U sums, count of nonzero signed V, sum of squared signed V projections and total squared signed signal. U and V sums include the known packet sign. A length of 96 avoids longitudinal image contact for this 43-tick test.
- **wave.cpp** and **dipole.py** check the full scan and symmetry controls. The dipole tuples contain sample count, sums of X and Y, sum of squared dipole lengths, total squared signal and nonblank count. Best rows list plane, tick, signed tuple and raw tuple. Maxima give fraction, tick and plane for each decoder, and groups split the highlighted signed sample by initial wrapping.

The useful next distinction is between a transverse texture and two internal modes of a single long-wavelength field. A stronger test would give two independent internal states at the same wavevector, establish a physical source and phase reference, and vary path length with fixed endpoints in one prepared medium. Compare phase changes under mirror reversal and an actual exchange of source and receiver. A successful decoder on imposed scalar patterns by itself does not establish an electromagnetic interaction, cosmic rotation, or a relation to dark energy.
