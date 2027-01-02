# One apparatus can scan every setting and still give different laws

Two periodic waveforms arrive from opposite directions. In one run a single cell scans the full relative phase, one setting per frame. A second cell gives exactly the complementary outcome. Turning either input by one step is a translation of its periodic pattern. Even with the same separate amplitude histograms and the same four-angle calibration, two such devices can disagree at intermediate angles.

A separate calibration test selects the squared cosine. Compare a fair choice of equal and opposite offsets with agreement of two independently sampled readings. The test uses no cosine weights. The lattice permits devices that fail it. In a device that passes at six settings, retaining the same microscopic phase reveals information hidden by the calibrated one-read probabilities.

## A physical cyclic operation

Use the rounded rule of the [previous report](../physical/REPORT.md). Choose an even number $N\ge4$ of settings, $R\ge1$ time slots, $H=2R$, $q=NH$ and $m=N/2$. A setting step denotes $\pi/N$ in linear polarization angle. This is a convention for the encoded phase. The construction does not derive a rotation in physical space.

Set $l=x+y+z$ and use a train length $L$ divisible by $q$. For each $i=0,\dots,R-1$ choose a switch $k_i\in\{1,\dots,m\}$ and put $c_i=m-k_i$. The two profiles inside their windows are

$$
G(u)=-u,\qquad F(v)=2v-(v\bmod R)+H c_{v\bmod R}\pmod q.
$$

On the initial two slices at $t=-D,1-D$, $D\ge2$, prepare the following values, with source $s$ and analyzer $b$ in $\mathbb Z/N$,

$$
X_t(l)=[0\le u<L]G(u+Hs)+[0\le v<L]F(v+Rb)\pmod q,
\qquad u=t-l,\quad v=t+l.
$$

Each arm starts on its own side of zero. The windows are independent of the settings. Each step cyclically translates one arm's contents inside that window, with no need to know the other arm. The operations compose and invert on the preparations because $G(u+H)=G(u)-H$ and $F(v+R)=F(v)+H$. After $N$ steps each profile returns. At fixed $N,R$, every analyzer has the same one-arm histogram per $q$ slots. For each residue $i$ modulo $R$, the values $i+Hj$ occur twice each as $j$ runs through the $N$ possible block labels, regardless of $c_i$. This fixes mean, peak and squared norm. It does not fix temporal ordering or spectrum.

**Exact dynamics.** There are three neighbours on each adjacent layer, so the new representative is $X_t(l-1)+X_t(l+1)-X_{t-1}(l)$ modulo $q$. The displayed two-train formula therefore persists, including through overlap and modular crossings. Once prepared, neither arm is edited. In the overlap, one frame of free evolution advances the analyzer by two steps and the source by one. It implements one net analyzer turn. Matched relative phases recur after $N$ frames. The fixed window edges do not undergo this internal phase equivalence. More finite turns require longer trains. Fully periodic overlapping waves can run indefinitely but lose the separated launch.

At $l=0$ and $t=q+jH+r$ with $0\le r<H$, $L=4q$, $0\le j<2N$, the raw value is

$$
X_t(0)=H[(j+b-s+c_{r\bmod R})\bmod N]+R\lfloor r/R\rfloor .
$$

At the same tick $X_t(q/2)=X_t(0)+q/2\pmod q$ since the shift is divisible by $R$ and both trains are still present. Define a click by a raw value below $q/2$. Thus the outputs are complementary point by point. This comparison uses the raw modulo sum and an external threshold. There is no proven physical latch of the threshold bit here. The two traveling profiles themselves continue unchanged.

## What calibration fixes

Let $d=j+b-s\bmod N$. With uniform choice of $r$ in a frame, equivalently its exact time average, the click fractions are

$$
p_d=\frac{\#\{i:k_i>d\}}R\quad (0\le d\le m),\qquad p_{d+m}=1-p_d.
$$

Every individual slot clicks at 0, is silent at $m$, and switches once on the first half-turn. Thus the [equality-only alternative](../physical/table.md#three-complete-runs) fails the complementary calibration. Requiring reciprocity $p_{-d}=p_d$ amounts to reflection symmetry of the switch histogram about $(m+1)/2$. With four settings this fixes the entire projection table. On finer grids **every** monotone reciprocal complementary table with endpoints 1 and 0 and entries in multiples of $1/R$ is possible. Use $R(p_{d-1}-p_d)$ switches at $d$. Arbitrary such real tables are approached by rounding the first quadrant to nearest multiples, reflecting and using even $R$ for any midpoint.

At $N=8$ two analyzers give the following probabilities. They have the same geometry, alphabet, source, timing, one-arm histograms, exact return and pointwise complementarity.

| Switches | 0° | 22.5° | 45° | 67.5° | 90° |
|---|---:|---:|---:|---:|---:|
| 1,1,2,2,3,3,4,4 | 1 | 6/8 | 1/2 | 2/8 | 0 |
| 1,2,2,2,3,3,3,4 | 1 | 7/8 | 1/2 | 1/8 | 0 |

Consequently phase translations, repeated cycling and the four-angle test alone cannot select the law. The probabilities are fractions of slots. Uniform sampling and independent resampling have different operational meanings.

## A test with no trigonometric weights

Consider two calibration procedures on a fixed device.

* Start at relative step $j$. Translate the analyzer by $+h$ or $-h$ with equal probabilities and record a click.
* Take separate readings at $j$ and $h$ on **independent** uniform slots. Record whether the two bits agree.

Both rates can be measured by exhaustive balanced trials, with all ordered slot pairs in the second procedure. The comparison of frequencies is external. Requiring equality is an additional physical assumption. Put $C_j=2p_j-1$. The absolute difference in probabilities is

$$
e_{jh}=\tfrac12\left|\frac{C_{j+h}+C_{j-h}}2-C_jC_h\right|.
$$

Already requiring zero defect for every $j$ at $h=1$ gives $C_{j+1}=2C_1 C_j-C_{j-1}$. Since $C_0=1$, induction gives $C_j=\cos(j\omega)$ for $\omega=\arccos C_1$. Periodicity makes $\omega=2\pi k/N$ for $0\le k\le N/2$. Complementarity forces odd $k$. For $k>1$ there is an earlier climb before or at the half-turn. Indeed at the nearest integer to $N/(2k)$ the cosine is negative or zero, and at the nearest integer to $N/k$ it is positive or zero. When $k=N/2$ the sequence alternates directly. Monotonicity thus forces $k=1$, giving $p_j=\cos^2(\pi j/N)$, which passes for all offsets.

**Stability.** Let $N$ be divisible by eight and $e=\max_{jh}e_{jh}<1/4$. Write $w_j=\cos(2\pi j/N)$ and $A$ for the average of $C_jw_j$ over all $j$. Reciprocity and complementarity give $C_{N/4}=0$. Testing $j=h=N/8$ yields $C_{N/8}^2\ge1/2-2e$. On at least half the grid, within $N/8$ steps of 0 or $N/2$, monotonicity gives $C_jw_j\ge\sqrt{1-4e}/2$. Elsewhere the product is nonnegative. Hence $A\ge\sqrt{1-4e}/4$. Multiply the signed defect inside the absolute value by $w_h$ and average over $h$. The cosine sum identity gives $A(w_j-C_j)$. Since the mean absolute cosine is at most $1/\sqrt2$,

$$
\max_j |p_j-\cos^2(\pi j/N)|\le \frac{2\sqrt2\, e}{\sqrt{1-4e}} .
$$

This bound needs all offsets. With $R$ equiprobable slots the defect at $j=h=N/8$ is at least $1/(4R^2)$ because $RC_j$ is an integer and $2(RC_j)^2=R^2$ is impossible. The two eight-setting examples have maximum defects $1/8$ and $1/32$ respectively.

## Two reads on one run

At $N=6$, $R=4$ take switches $(1,2,2,3)$. The six fractions $(4,3,1,0,1,3)/4$ give the exact projection law at the sampled angles. Compare two source ensembles, each prepared independently of the starting slot. A uses 0 or 2 fairly. B uses 1 with probability $3/4$, otherwise 4. The single-click probabilities are equal between the ensembles at **every** setting by substitution.

Set $b=0$. Keep the same slot at frames 0 and 2, sixteen ticks apart. For each source separately each reading still has the calibrated marginal. A and B both give $5/8$ on either reading. Enumerating the slots gives

| Source mixture | 00 | 01 | 10 | 11 | Disagreement |
|---|---:|---:|---:|---:|---:|
| A | 0 | 3/8 | 3/8 | 2/8 | 3/4 |
| B | 1/8 | 2/8 | 2/8 | 3/8 | 1/2 |

The total variation distance is $1/4$. Guessing A on disagreement and B on agreement succeeds with probability $5/8$ under equal priors. The difference is sharp given the individual marginals. Either A source has one certain hit and one hit with probability $1/4$. Each B source has equal marginals $3/4$ or $1/4$, so disagreement is at most $1/2$.

**Raw access is stronger.** One unthresholded sample at frame 0 already distinguishes the mixtures with total variation $1/4$. The six block probabilities for A and B in units of $1/16$ are $(4,4,2,0,2,4)$ and $(6,3,1,2,1,3)$. Each block splits evenly between two residues. In fact the second raw sample at the reused slot is the first plus $2H$ modulo $q$. If the first tick is known only to be somewhere in frame 0, three consecutive raw values uniquely identify all 48 combinations of source and starting offset, by finite enumeration. Thus the full three-tick histories have distance one. No in-lattice decoder is assumed. Any claim of physical indistinguishability needs to specify why such observations are unavailable.

## Replay

Run `python3 -I -B choice.py` with NumPy. The [integer replay](choice.py) checks 73,472 raw samples at two sites across all source and analyzer pairs and two complete scans for the four displayed switch lists. The finite axial period leaves blank margins around both trains and all sampled backward cones avoid its seam. A separate full six-neighbour check on a periodic side-32 cube with overlapping waves checks 524,288 values for the four-setting case. All probability, defect and two-read checks use integers.

These are periodic phase translations implemented by a scalar lattice. They concern calibrated classical waveforms. No geometric rotation of a material analyzer, autonomous source of independent slots, or intrinsic optical polarization has been derived.
