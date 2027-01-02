# A spatially shrinking receiver and the critical scale

## What changes with the receiver

The [fixed stencil](limit.md) gives an explicit sufficient rate for two Maxwell polarizations. If the receiver may read a growing number of cells within a **shrinking physical neighbourhood**, a sharper guarantee is available. Use the same centered amplitude labels and the same differential map from two potentials. Write $a$ for the physical field step, called $\delta$ in that construction.

On a fixed periodic box with even cell counts, take smooth waves bounded by one with a small extension in time. Assume no modular crossings, enlarging the alphabet around the midpoint if necessary. With $a=o(h^2)$ one can recover the Maxwell fields and make both first-order residuals tend to zero in spatial RMS uniformly on fixed time intervals. The construction is a local continuum readout. Its cell count grows and no physical implementation as a measuring device is presumed.

At a fixed positive ratio $a/h^2$ even this reconstruction can give nonzero magnetic readings from vanishing initial potential data. The proof below uses a slab preparation. It rules out a general convergence guarantee at that ratio. It makes no assertion of optimality for arbitrary encoders or fixed special waves.

## Sufficient precision

Run the two full scalar lifts with one-step accurate initial data and sample them on opposite spacetime parities as in the fixed construction. By the [scalar estimate](threshold.md), at each time the two full fields have RMS error $O(h^2+a/h^2)$. Add the two labels $+2,-2$ in physical units before evolution, taking $2/a$ integral. A different constant offset can be used in each parity. Subtract the common midpoint before interpreting a sample.

Use a continuous piecewise linear function of raw physical displacement $v$ which is zero for $v\le0$, equals $v-2$ on $[1,3]$, joins those values linearly on $[0,1]$, and stays one above three. Use the negative of the same function at $-v$ for the other label. These bounded Lipschitz functions recover the intended sample on exact input and return zero on the opposite label. This avoids assuming perfect pointwise discrimination from an RMS estimate. To each extracted array add its symmetric two-neighbour average along $x$. On the exact tagged samples this fills just the missing sites to $O(h^2)$. The RMS perturbation grows by at most a constant factor.

Extend the recovered arrays as constants on space-time grid boxes, using the most recent time sample. The continuous spatial RMS error, uniformly in time, is now $O(b)$ with $b=h+a/h^2$.

Convolve in space and time with a smooth normalized kernel supported within spatial radius $\rho$ and time delays between zero and $\rho$. Work in nondimensional box and time units. Extend the two-slice evolution backwards for the initial margin, possible by the same rule. A derivative of total order $j$ of the convolution kernel has integral absolute value $O(\rho^{-j})$ by rescaling. The triangle inequality for spatial RMS under translations bounds the corresponding differentiated error by $O(b\rho^{-j})$. Smoothing the target's own derivatives changes them by $O(\rho)$ by smoothness.

The field map uses derivatives through order three and the first-order residuals through order four. Thus choosing, for example, $\rho=b^{1/5}$ makes all the required errors $O(b^{1/5})$ or smaller. The divergence identities hold exactly by commutation. Each output uses only a finite patch at each mesh. Its radius in cells is $O(1+\rho/h)$ including backward reconstruction. The gain and the number of samples may grow.

## A macroscopic magnetic error

Take only the first potential, varying along $y$ instead of $x$. Give it the eight-site preparation of [the drift example](threshold.md#an-accelerating-eight-site-pattern) on $-3\le y<3$, zero outside, on a periodic interval of length 16. Set the other potential to zero. Use $h=1/(40m)$ and $a=\kappa h^2$ for a sufficiently small fixed reciprocal integer $\kappa>0$. The one-dimensional maximum estimate in that example gives displacement at most $C\kappa$ through physical time one including a small backward margin. Thus labels and representatives stay safe. Both initial slices give one-step accurate zero data. Their difference before masking is zero.

At physical time one, in the interior $-1<y<1$, the smoothed first potential converges uniformly to $\kappa/40$. On $4<y<6$ it tends to zero, taking smaller closed subintervals for a positive margin. This follows directly from finite propagation, the explicit drift and the vanishing physical smoothing radius. Here we test any normalized nonnegative mollifier with shrinking support, since the sufficient radius formula above need not shrink at the critical ratio. The local interpolation here is exact on the transverse samples because the underlying waves do not depend on $x$.

For the differential map, $B_x=-\partial_{yy}\phi$ in this geometry. Choose smooth nonnegative test functions $f,g$ of integral one supported strictly inside those two intervals respectively. Let $w$ be a smooth periodic function with $-w''=f-g$, possible by two integrations since the right hand side has zero mean. For the decoded field,

$$
\int B_x(y,1)w(y)\,dy = \int \phi(y,1)(f-g)(y)\,dy \longrightarrow \kappa/40.
$$

Here $\phi$ denotes the recovered smoothed potential. No assumption on the transition layers enters the conclusion. The magnetic field fails even a fixed smooth integral test against the zero solution. At the initial time the weak magnetic reading vanishes in the limit since the initial smoothing window has displacement $O(\kappa(\rho+h)^2)$. This witness is about approximation from small potential data. It does not require strong convergence of every microscopic field derivative at initialization.

## Why a derivative cost appears

For a linear differential map with constant coefficients that sends **every** scalar wave to a source-free Maxwell field in three dimensions, order at most one cannot suffice for a nonzero output. On either frequency branch a first-order electric symbol is a constant plus $M k+v\omega$ up to factors of $i$. Transversality for all $k$ and both signs of $\omega$ forces $v=0$, zero constant and skew $M$. The magnetic symbol likewise reduces to $N k$. Then $\omega N k=k\times M k$ on both branches forces $N k=0$ and $M k=0$ by transversality. The same proof works separately for independent scalar inputs. This lower bound leaves second-order or higher maps, nonlocal operations and restricted input classes open.
