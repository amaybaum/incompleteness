# The critical resolution for reliable scalar evolution

## Result

Write $h$ for both the physical mesh and the time per update and $a$ for the physical field represented by one integer step. Compare with $u_{tt}=\Delta u/3$ on a fixed three-dimensional periodic box, uniformly in time up to fixed $T>0$ in spatial RMS. Smooth compactly supported data on a sufficiently large box are included. Use the rounded law, a constant integer baseline and enough representative range for the lifted evolution. Take $a\to0$.

**The condition $a=o(h^2)$ is necessary and sufficient for convergence for every smooth target and every preparation accurate to one field step on each initial slice.** Here the guarantee covers the whole time interval and is conditional on no modular crossings. The necessity uses an actual in-range trajectory up to the observed discrepancy, with zero initial velocity. A separate example shows that even exact nearest-level preparation can fail at $a=h^2$.

This is a robustness statement. It does not say every specially coded wave fails at lower resolution. Nor does it price the alphabet needed for a particular physical dynamic range. If that range is fixed and fully used, the precision condition requires the number of levels to grow faster than $h^{-2}$. Avoiding crossings is a separate requirement.

## Sufficiency

In physical units write the lifted recurrence as

$$
u_{n+1}=2H u_n-u_{n-1}+r_n,\qquad
H=\tfrac16\sum_{\rm nn}T,\qquad |r_n|\le a/3,
$$

where the sum denotes the six translations. Substitution of the target at the grid points gives a residual $O(h^4)$ by Taylor expansion. In the discrete spatial Fourier transform $H$ has multiplier $\cos\theta$ in $[-1,1]$. The response to a unit impulse $j$ further steps after injection is $\sin((j+1)\theta)/\sin\theta$, of magnitude at most $j+1$ including the limits. Thus two initial errors contribute at most $O((n+1)a)$ in RMS and the forcing at most $O(n(n+1)(a+h^4))$. The error for $n\le T/h$ is

$$
O_T(h^2+a/h^2).
$$

The forcing estimate uses no randomness. An always sufficient range in physical units beyond the target bound is a constant times $h^{-3/2}(h^2+a/h^2)$ by the RMS to maximum inequality on a fixed box. One can first evolve the integer lift and then choose the alphabet by this estimate. At $a=o(h^{7/2})$ a fixed positive physical margin suffices by this conservative test.

## An accelerating eight-site pattern

Use a field depending on one coordinate only. In integer units after subtracting a constant baseline the update reads

$$
b_{n+1}(i)=2b_n(i)-b_{n-1}(i)+
\left\lfloor\frac{b_n(i-1)-2b_n(i)+b_n(i+1)+1}{3}\right\rfloor .
$$

On both starting slices $n=-1,0$ repeat

$$
P=(0,0,1,0,0,1,0,1).
$$

The [eight-site calculation](threshold.py) gives $b_{39}=P+39$ and $b_{40}=P+41$. Adding a spatially constant affine function of tick is an exact symmetry of the lifted recurrence. Uniqueness now gives

$$
b_{n+40}=b_n+41+2n,\qquad
b_n=\frac{n(n+1)}{40}+w_{n\bmod 40}(i),
$$

where $w$ is bounded. The flat zero preparation stays zero. Both starts approximate the same zero data to one step, with identical consecutive slices within each run. At $a=h^2$ the second history tends instead to $t^2/40$, corresponding to a nonzero acceleration $1/20$. Reversing every initial displacement changes the sign. The effect is coherent rounding bias, with neither a modular crossing nor an external drive.

If $a/h^2$ fails to approach zero there is a subsequence with $a\ge c_0 h^2$ for a constant $c_0>0$. Take $n=\lfloor\tau/\sqrt a\rfloor$ with fixed $0<\tau<T\sqrt{c_0}$. Then $nh\le T$ and $a b_n\to\tau^2/40$. A constant margin suffices up to that observation. For a box incompatible with period eight simply use the pattern on a fixed interior region and take $\tau$ small enough that a positive-volume subregion is isolated from the ends by the speed-one cone. On a periodic axis of any length the range outside that cone can also be controlled as below. This proves necessity for a uniform guarantee. For $a/h^2\to\infty$ the test time tends to zero, so no conclusion about a prescribed single late instant follows from that case.

**Range for the truncated pattern.** In one dimension $\cos\theta=(2+\cos k)/3$. Thus $|\sin\theta|\ge C|k|$ on $[-\pi,\pi]$ for some $C>0$. The response kernel after $j$ steps has squared coefficient norm $O(j+1)$ by integrating $\min(j+1,1/(C|k|))^2$. Its support contains at most $2j+1$ sites, hence its absolute coefficient sum is $O(j+1)$ by Cauchy–Schwarz. Periodizing cannot increase the absolute sum. Summing the bounded forcing gives maximum displacement $O(a(n+1)^2)$, including across the ends. This also shows why the slab example below can use a fixed sufficiently large physical margin. If a later full interval needs more range, widening the alphabet cannot undo an earlier discrepancy.

## A failure even with the nearest initial data

In an interior patch let the target be $u(x,t)=x^2/2+t^2/6$, independent of the other coordinates. This is a wave solution locally. Choose smooth compact initial position agreeing there with $x^2/2$ and zero initial velocity. Restrict observations to a smaller patch whose entire lattice cone stays inside. At $x=(i+1/2)h$, $a=h^2$, the exact values in code units at $t=0,-h$ are respectively

$$
i(i+1)/2+1/8,\qquad i(i+1)/2+1/8+1/6 .
$$

Both round uniquely to $i(i+1)/2$. Its spatial second difference is one, which the force rounds down to zero. Thus the interior stays fixed for the duration of the test. At physical time one, in a large enough patch, the absolute error is $1/6+h^2/8$. The additive constant in the physical field can shift the entire example inside a representative interval. A larger alphabet may be used for the exterior. No perturbation of the nearest values is needed.

## Replay

Run `python3 -I -B threshold.py`. The accelerating pattern was found by searching small periodic starts. Only the displayed witness and identities enter the proof. The script checks both time slices of its return, the nearest-level identities and a slab of this pattern on $[-3,3)$ in a periodic interval of length 16. At $h=1/N$, $N=40,80,160,320$, $a=h^2$, $q=16N^2$, it checks the raw range at every step to time one. The difference of the averages on $[-1,1)$ and $[4,6)$ is exactly $1/40+1/(40N)+3/(8N^2)$. The slab provides a test for [electromagnetic readouts](resolution.md). Either handed template from the earlier study can be added with its usual time sign and sufficient extra margin. Its zero neighbour sum and opposite values two ticks apart leave the displacement recurrence unchanged.
