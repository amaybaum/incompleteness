# A family of native phase comparisons

## Result

The rounded law can turn the interference of two counterpropagating, equal-frequency trains into large local detector changes. For every integer $N\ge4$ at equal flight distances, it resolves the $N$ equally spaced relative phases exactly. For **any** real relative phase at these distances the same construction gives circular error at most $\pi/N$. The detector does not need the common carrier phase. Two ticks of physical responses are enough.

At fixed flight distances the phase varies inside identical rectangular windows of identical amplitude. It is a carrier phase, with no change to either arrival time. The observations are made after an actual nonlinear interaction. The array, ramp, sampling window and external interpretation are supplied. This measures a scalar signal against a reference travelling the other way. It is not a measurement of the two polarizations of one photon. No single finite detector here has infinite resolution.

## Signals and hardware

Use the six-neighbour rounded law with representatives zero through $q-1$. Set

$$
s=\sigma(x+y+z),\quad \sigma=\pm1,\quad k=\pi/(4N),\quad
A=4N^2,\quad m=4A,\quad T\ge10N,\quad q=12m(T+3).
$$

All times and layer distances are integral. Let $D_+,D_-$ lie between $T-N$ and $T+N$. Write $u=s-t+D_+$, $v=-s-t+D_-$. Write $[\cdot]$ for nearest-integer rounding with ties to even, so $[-a]=-[a]$. Put

$$
d_t(s)= {\bf1}_{|u|\le6N}[A\cos(ku+\alpha)]
       -{\bf1}_{|v|\le6N}[A\cos(kv+\alpha+\theta)] .
$$

A fixed sign reversal on the reference defines the zero of the comparison. The inputs have disjoint initial supports, since their centers near $-D_+$ and $D_-$ are far enough apart on both initial slices. The trains are finite along $s$, infinite in the transverse plane. They overlap across the array at ticks $T,T+1$. Changing $\theta$ alone keeps the windows fixed.

Use the [mirror study's template](../structure/em.md#exact-diagonal-code-in-the-rounded-rule) $F$ or its $y$ mirror. It has magnitude at most two, zero six-neighbour sum and vanishes where all coordinates are even. Define $C=(1,0,-1,0)$ repeated and $W=C_x C_y C_z$. The six-neighbour sum of $W$ vanishes too. Let $H=q/4-1$. Put

$$
B_t=3q/4+(t-T)m,\qquad
L_t=(H,H-m,-H,-H+m)_{(t-T)\bmod4}.
$$

The proposed integer history before detector response is

$$
Y_t=B_t+L_tW+(1,1,-1,-1)_{t\bmod4} F+d_t(s).
$$

Seed only $Y_{-1},Y_0$. No gate is turned on externally. The linearly rising baseline and period-four pattern are themselves part of the evolving field. In the unbounded integer equation this history is exact. Each diagonal profile has three neighbours on each adjoining layer. The neighbour sum is therefore divisible by three, the two oscillations negate themselves every two ticks, and the ramp has zero second difference.

Until tick $T-1$ inclusive no value crosses a representative boundary. At the upper end the margin on the ramp plus pattern is at least $m$ before adding the bounded signals and template. At the lower end $B_{-1}-H=q/2+1-(T+1)m$. At $T$ the only possible crossings occur where $W=+1$. These are all-even sites with $x+y+z=0\bmod4$. There $Y_T=q-1+d_T$. At those sites a wrap occurs exactly at positive displacement.

## How a joint phase becomes a physical response

Index the array by $-N\le i<N$. At each center $(0,0,4\sigma i)$ take its output cell one step further along the signed $z$ axis. All centers have $W=+1$. At ticks $T+1,T+2$ the outputs of the actual modular rule are

$$
X_{t+1}(\text{output }i)
=Y_{t+1}(\text{output }i)-\frac q3\,{\bf1}_{d_t(4i)>0},
\qquad t=T,T+1 .
$$

To check the first update, only one of the six neighbours of this output can have wrapped. The other all-even neighbour has $W=-1$, and the four remaining neighbours have two odd coordinates. Thus one crossed boundary reduces the next force by exactly $q/3$. At $T+1$ the centers still compute $Y_{T+1}$ modulo $q$, since none of their neighbours wrapped at $T$. Again $B_{T+1}+L_{T+1}=q-1$. The output's other five neighbours have no $W=+1$ neighbour and stay in range. The output itself was in range at $T$. These facts give the second update as well. At both ticks the unmodified output lies within $2A+2$ of $B_{t+1}$. Since $2m+2A+2<q/12$, the actual output is below $q/2$ exactly when the displayed indicator is one. No subtraction of a simulated background is needed.

The response is a macroscopic change of one third of the alphabet. The physical operation is local. For example, two identical incident samples under the chosen subtraction cancel and give no trigger even when the positive train alone would trigger. The sign comparison has already taken place in the update. The threshold interpretation and combining the cells into an angle are calculations by the experimenter. The proof controls this two-tick observation only. Later interactions may disturb the record.

## Uniform error proof

The effective phase and nuisance factor are

$$
\vartheta=\theta+k(D_--D_+),\qquad
b_t=\sin\big(\alpha+\theta/2+k((D_++D_-)/2-t)\big).
$$

At $s=4i$ the unrounded difference is

$$
2A b_t\sin(\vartheta/2-\pi i/N).
$$

Its rounding error is at most one. Rounding is monotone, so any nonzero observed difference has the true sign. For $-N\le i<0$, the station $i+N$ has exactly the opposite difference, because both cosines change sign while both windows remain open. Subtract the two binary responses to obtain the sign at $i$, with zero if both are silent. This uses only the two raw output slices and the station labels.

At least one of the two ticks has $|b_t|\ge\sin(k/2)$ since the sine arguments differ by $k$. On that tick, every index whose angular distance from $\vartheta$ is at least $\pi/N$ has nonzero difference, since

$$
2A\sin(k/2)\sin(\pi/(2N))\ge2.
$$

This bound uses $\sin x\ge2x/\pi$ on $[0,\pi/2]$. There is at most one silent pair on the better tick. On the calibrated $N$-point grid, exactly the matched pair stays silent at both ticks. Thus an exact phase produces a physical location distinguished from every other location, independent of common phase.

For arbitrary angles reconstruct by the following rule. Number the $N$ pairs cyclically modulo $N$. A nonzero sign list is continued across one period by reversing its sign.

1. If either tick has no zero, its one sign change brackets the root. Use the midpoint of that grid interval.
2. Otherwise one tick has exactly one zero. If the other has several, use the single zero. If both have the same single zero, use it. In either case the better tick puts the root within half a grid step.
3. If the single zeros differ, they are adjacent and the root lies between them. Use that interval's midpoint. Indeed at either tick the known signs on the two sides of a single zero must bracket the root, since monotonicity forbids sign errors. The two open intervals of radius one grid step must intersect. Their intersection is the shared interval between the two candidate indices.

This proves error at most $\pi/N$ without being told which tick has greater contrast. With a known common amplitude changed anywhere in $[3N^2,5N^2]$ the proof still works without changing the detector. The lower contrast bound is then at least $3/2$. Matching the amplitudes to each other matters. With an absent reference the array can report a spurious phase.

## Flight distance, delay and precision

At equal distances $\vartheta=\theta$ for both propagation directions and both template hands. No distance-dependent rotation is generated. A differential shift of eight layers produces an apparent $2\pi/N$ change. At one frequency the in-window responses cannot separate differential delay from phase when common phase is unknown. A change in delay simply redefines the two initial carrier phases inside the overlapping windows.

A conditional control uses two runs of the **same hardware** with even $N\ge8$ and frequencies $k,2k$. Hold the windows, both flight distances, amplitude, ramp, alphabet, observation times and detector geometry fixed. For $2k$ use the central subset $-N/2\le i<N/2$ and apply the same sign rule with $N/2$ in place of $N$. The stations still lie inside the overlapping windows. Their separation for a sign reversal is now $N/2$ indices. The original amplitude is more than sufficient for the new contrast bound. If the sought offset $\theta$ and the delay in ticks are the same at both frequencies, then

$$
2\widehat\vartheta(k)-\widehat\vartheta(2k)
$$

cancels the delay modulo $2\pi$ and has circular error at most $4\pi/N$. A frequency-dependent phase or different delay falls outside this cancellation. The control cannot distinguish a common frequency-independent endpoint phase from a physical rotation.

The price of precision for $T=10N$ is a prepared alphabet of order $N^3$, amplitude of order $N^2$, $2N$ observed sites over two ticks, and a period of $8N$ ticks. For example $N=8$, $T=80$ uses $q=1{,}019{,}904$ and 16 observation sites. The choice of $T$ is part of the preparation. Increasing the intended flight time at fixed $N$ increases the alphabet needed by this ramp. At fixed physical period, one can scale tick duration and layer spacing as $1/N$. In units of signal amplitude the growing ramp still costs order $N$. Exactly resolving a continuum from one finite-alphabet record of fixed size is impossible by counting. The family provides uniform approximation as resources grow.

## Replay

Run `python3 -I -B angle.py` with NumPy. A half-tick of phase is $k/2=\pi/(8N)$. Cosine tables are rounded once, with a check for proximity to rounding ties. Subsequent updates and comparisons use integers. The detector test enumerates both common and relative phases at half-tick increments for $N=4,8,16$, respectively 4,096, 16,384 and 65,536 pairs. The largest errors are seven half-ticks in each case, below the bound of eight. The coarse grid subtests have zero error. There are cases where the entire first tick is silent.

The six-neighbour replay stores $x,y\bmod4$ and $s$ on a ring of length $2T+20N$. This is an exact transverse quotient. All coordinate steps change $s$ as well. At $N=8$, 256 cases include both hands, both directions, three equal ranges, an eight-layer differential delay and off-grid inputs. Removing the gate suppresses every tested trigger. Removing just the reference at zero input phase produces a false reading of $9\pi/8$. In 144 additional paired runs with the same delay from minus four through four ticks at the two frequencies, the largest combined error is 24 low-frequency half-ticks, below the bound of 32. These finite controls test the construction. These counts refer to the specified fixtures. The continuous-angle guarantee follows from the proof.
