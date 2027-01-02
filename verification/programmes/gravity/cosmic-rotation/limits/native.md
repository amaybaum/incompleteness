# The correlation pulse writes a persistent directional record

## Result

A receiver governed by the same rounded rule as the [correlation pulse](../structure/correlation.md) can store both of its signs. The pulse comes from four axial layers of initial data. A single layer of oscillators routes portions of the arriving pulse forward and backward. After passage the difference of two raw receiver layers cycles through

$$
A,\ B,\ -A,\ -B
$$

indefinitely. The starting phase is immaterial. A fixed local calculation on **any two successive late slices** then gives the same two signs at every transverse location. Neither the distance, carrier registration, oscillator phase nor actual carrier sequences need to be supplied to that calculation. This works even for the specified aperiodic carriers.

The routing and record formation occur physically in the lattice. The final calculation interpreting the record is mathematical. There is no demonstration of an observer computing the two direction signs or making a single decision about them. A separate configuration sends back an echo that restores the receiver to its original motion, without an external reset. It illustrates why the persistence claim requires isolation.

## Preparation

Use the rounded six-neighbour update with $R(n)=\lfloor(n+1)/3\rfloor$. Take the [same template $F$ or its mirror](../structure/em.md#exact-diagonal-code-in-the-rounded-rule) on $5+s_t F$ at $q=20$, where $s_t=(1,1,-1,-1)$ repeats. Work with displacements from this background. Its neighbour sum is 30 and its values are between three and seven. All displacements below are at most three in magnitude. Hence the displacement obeys the rounded update over integers. The flat background 3 at $q=8$ also suffices. Let $z$ point from the source to the receiver.

For clarity the carrier construction is given here. Take $\eta=(-1)^y$, $r=x+y$, $l=x-y$ and any two sign sequences $P,Q$ with no three consecutive signs equal in either sequence. Let $u,v$ be the two message signs.

| Site | $A/\eta$ | $B/\eta$ |
|---|---|---|
| $r=2k,\ l=2j$ | $P_k$ | $v Q_j$ |
| $r=2k+1,\ l=2j+1$ | $Q_j$ | $u P_{k+1}$ |

Both sign patterns have zero transverse neighbour sum. Each is a sum of functions of either $r$ or $l$ multiplied by $\eta$, so the four shifts cancel in pairs. Any common transverse translation is allowed. Put $S(z)=-3[z=0]+2[z=2]$. Use the following source contributions on the two initial slices.

$$
d_{-1}=-B S(z),\qquad
d_0=A S(z)+B([z=-1]-[z=3]).
$$

On both slices also add a reference at $D\ge12$ with values $H(t)=\sigma\,R_0(t-h)$, where $R_0=(-1,-1,1,1)$ repeats, $h$ is an arbitrary integer offset, and $\sigma$ is any sign pattern with zero transverse neighbour sum. The device can simply use $\sigma=W_x W_y$ with $W=(1,1,-1,-1)$ repeating. No relative spatial alignment with the source is required. These are prepared states with unlimited transverse extent. All later values follow by the update alone.

## Why a nonlinear collision separates exactly

Consider one axial line and first ignore transverse neighbours. The recursion $d_{t+1}(z)=R(d_t(z-1)+d_t(z+1))-d_{t-1}(z)$ separates into two classes $t+z\bmod 2$. In the even class take a launch at $s=0$ with sign $p=A$. In the odd class take $s=-1$ with sign $p=-B$. A launch is a blank preceding slice followed by $p S$. The term proportional to $B$ at tick zero is precisely the first update of the earlier launch. Restrict each class to its own reference ticks at $D$.

Here is the point that allows this axial argument to work in three dimensions. At each fixed $z,t$ the proposed one-dimensional displacement depends on just **two** signs $p,\sigma$. The dependence $G$ is odd under simultaneous inversion because $R$ is odd and the starting data have this symmetry. Every such function on a pair of signs satisfies

$$
G(p,\sigma)=\tfrac12[G(1,1)+G(1,-1)]p+
\tfrac12[G(1,1)-G(1,-1)]\sigma .
$$

Thus its transverse neighbour sum is zero, even during the nonlinear collision. The axial histories assembled this way solve the full lattice law. This argument would fail for three independent sign patterns, since their product is also odd and need not have zero transverse sum. It also applies when the source or reference is absent, by using just one sign.

## Launch, routing and storage

Let $f=(1,0,-2,0,2,0,-1)$ and $g=(1,0,-2,0,2,0,-2,0,1)$ be zero outside their listed entries starting at zero. The [single-pulse calculation](../structure/phase.md#source-and-switch) gives, for $a=t-s=6,7$, the source displacement in each class

$$
p(-1)^a\{f(3z-a-2)+g(-3z-a+6)\}.
$$

These identities follow by seven updates from the stated seed. Each shape $w$ satisfies $R(w(n-3)+w(n+3))=-w(n-1)-w(n+1)$, verified by substituting over its support extended by three. This proves continuation while separated. The two right-going terms combine into the desired pulse $(-1)^t[A f(n)+B f(n-1)]$ at $n=3z-t-2$. The left-going companions recede.

Write $m=[p=H(D+s)]$ on that line and class. The right pulse passes when $m=1$ and reflects otherwise. At every sufficiently late tick of this class at the receiver, $t=D+s+2j$, the oscillator value $H(t)$ resides at $D-4m$. In particular no observer needs to remove it, supply the next tick or set a sampling phase. Exact collision checks are given below.

Let $X_t(z)$ denote the raw scalar at the transverse position in question. The background agrees at layers four apart. For $t\ge3D+20$ the stored contrast is

$$
C_t=X_t(D-4)-X_t(D)=(2m-1)H(t)=(-1)^j p.
$$

This gives $A,B,-A,-B$ starting at $t-D=0\bmod4$. The sign multiplying the pulse in the earlier launch matters. The physical difference is independent of the arbitrary receiver signs and offset. A shift of the entire launch in time just changes the starting phase. The proof assumes an infinite axis with no disturbances returning. Initial placement of a whole transverse sign pattern and a matched *form* of oscillator remain resources.

## Reading without registration

Set $D_i w=w(\cdot+e_i)-w(\cdot-e_i)$ for $i=x,y$. On the two successive slices form

$$
J=C_t D C_{t-1}-C_{t-1}D C_t=B D A-A D B.
$$

The equality holds for all four phases. Sum $J$ over the site and its four transverse neighbours to get $K$. The signs of $K_x-K_y$ and $K_x+K_y$ are $u,v$. Indeed the coefficients of $J$ along $(1,-1)$ and $(1,1)$ are $u(1-P_kP_{k+1})$ and $v(1-Q_iQ_{i+1})$, with $i=j-1$ on even sites and $i=j$ on odd sites of the preparation table. Each patch sees two consecutive comparisons of each sequence, at least one nonzero. This derives the [correlation readout](../structure/correlation.md#local-readout-and-proof) directly on the stored signal.

A blank source leaves proportional reference patterns at successive times and gives zero in both components. With no reference, the receiver region returns to blank. If both sequences have a long constant run, a patch entirely inside those runs gives zero even for a nonblank signal. Exchanging the temporal order of the two slices reverses both inferred signs. The construction uses the order of the physical state pair, known device layers and a transverse frame. It does not need an external clock to distinguish late phases. It has no autonomous certification of when the capture transient has ended.

## Autonomous echo and reset

An optional second layer at $D+L$ uses $-H(t-L)$ in both initial slices. It introduces no third sign input. The following two spacings give sharply different late behaviours.

| Spacing | Initially reflected part | Initially transmitted part | Late receiver |
|---|---|---|---|
| 16 | Travels back as before | Returns as a delayed reflected pulse | Both oscillator layers restored |
| 17 | Travels back as before | Eventually passes the second layer | First record persists and selected oscillators on the second layer move |

The second layer changes both its distance and its relative phase prescription with $L$. This comparison is a device control. It is not evidence of rotation in transit. In the reset case a signal that would leave a permanent record instead departs along the axis. No claim of erasure of the information from the whole lattice, autonomous reloading of the source or repeated operation follows.

## Finite proof of scattering

In one class put $w=z-D$, $b=t-s-3D$ and multiply the displacement by $p(-1)^D$. The normalized incident pulse is $(-1)^b f(3w-b-2)$, the first reference on its active parity has $k=p H(D+s)$ at $b=0$, and the second reference is the negative of the same sequence delayed by $L$. For the scalar axial replay extend the first reference to both parities by $r=(k,l,-k,-l)$ with $l=\pm1$. The other parity does not interact with the first. For each choice start at $b=-18,-17$ with the separated incident pulse and references, and iterate exactly. At $b=-18$ the nearest incident site is four layers away, at $b=-17$ three or more. The earlier launch has already separated. Through $b=19$ the lowest occupied coordinate in the replay is $-11$ or higher. The missing companion lies at laboratory $z\le-4$ during that interval. With or without the second reference, no companion can interfere thereafter. The reference alone has unit magnitude and remains in place until contact.

The following table lists the checked outgoing form on two consecutive slices. The pulse is $(-1)^b f(n)$ with argument as below. A moved reference is displaced by $-4$ on ticks of its incident parity only, maintaining its original value. The other reference ticks remain in place.

| Condition | $n$ | Moved references |
|---|---|---|
| $k=-1$, all configurations | $-3w-b-10$ | None |
| $k=1$, first detector only | $3w-b-2$ | First |
| $k=1$, $L=16$ | $-3w-b+6L-10$ | None |
| $k=1$, $L=17$ | $3w-b+6L+6$ | Both |

The two final check times are 18 and 19 without a second layer, and $9L+30,9L+31$ otherwise. The 561 axial sites suffice even at speed one. Peak displacement is two in these checks. At the final pairs the moving pulses are separated from all reference sites by more than two and recede. The reflected pulse and the original companion continue left at the same speed, separated by more than two. The displayed free pulse identity and sign reversal of each isolated oscillator every two ticks prove unlimited continuation. In the two-layer cases the extra reference cannot affect the initial record before contact. At normalized tick 19 the leading transmitted pulse is at most nine layers from the first layer.

### Adjustable hold interval

In fact the same two outcomes apply to every even and odd $L\ge16$, respectively. Here is a proof from the single-layer table. In normalized coordinates consider only $k=1$, since the other case never reaches the second layer. Work on the active parity of the pulse. A moved oscillator on this parity still has the same time sequence, and its unmoved opposite parity evolves independently.

1. The transmitted pulse meets the second reference in coordinates $x=w-L$, $a=b-3L$. Multiplying by $(-1)^L$ gives the unit incident form $(-1)^a f(3x-a-2)$ and reference $-r(a)$ there. It reflects, with argument $-3w-b+6L-10$ in the original coordinates.
2. It next meets the first reference now at $w=-4$. Use $x=-w-4$, $a=b-6L-4$. The returning pulse has the unit incident form and the reference is $(-1)^L r(a)$. For even $L$ it passes, moving the active oscillator from $w=-4$ to $w=0$ and restoring the first detector. For odd $L$ it reflects, with new argument $3w-b+6L+6$.
3. In the odd case use $x=w-L$, $a=b-9L-8$ and multiply by $(-1)^L$. The second reference now has normalized sign $+1$ at the local origin. This time the pulse passes and the second reference shifts on the incident parity.

The finite collision interval in each local frame is $[-18,19]$. Successive centers are separated by at least $3L$ ticks. The single-layer check bounds the disturbance within eleven sites of its center throughout this interval. Other active reference sites are at least sixteen layers from that center. Between collisions the pulse travels freely, receding from the previous site and outside the next interaction stencil until the next check begins. These separations justify composing the tables.

For either spacing parity there is a guaranteed **$6L-39$ tick reading window** before the echo reaches the first detector's two measured layers. Take $3D+21\le t\le3D+6L-19$, so both slices of the readout have normalized times between 20 and $6L-18$ in either launch class. The pulse returning from the second reference cannot be at $w=0$ before $b=6L-16$, by its displayed argument. The second collision region itself stays at $w\ge L-11$. This is a sufficient window, not a maximal one. For even spacing both references are back in their prescribed motion by $t=3D+6L+24$. Thus distance to a second prepared device buys arbitrarily long finite storage followed by automatic clearing of the local record. Locally restored motion does not certify that a later launch will avoid the outgoing waves.

## Replay and scope

Run `python3 -I -B native.py` with NumPy. The single-line source and free-shape checks precede the normalized collision table, which checks four sign choices in each geometry. Additional tests apply the raw six-neighbour rounded update modulo 20 from both starting slices on an eight-by-eight transverse torus. The main 256 trials combine four sign pairs, four distances (12 through 15), four reference offsets, both mirror backgrounds and both directions of travel. The carrier translations vary with distance and offset. Another 256 trials cover all 64 translations at fixed range and clock with every input. These batches can overlap. All 131,072 paired site readings across their four late ticks agree, including positions where a single comparison vanishes. The code also checks the actual oscillator locations. Four blank and four absent-reference trials give zero direction. Echo spacings 16 and 17 have four direct raw trials each, including every tick in the respective 57- and 63-tick guaranteed windows. Axial periods are 80 for the initial design and 224 with the extra layer. The unlimited-time claims follow from the separated solutions, not from extrapolating torus runs.

All four directed inputs survive. Opposite vectors still describe the same linear polarization axis if that convention is used. No rotation rate, generic stability against perturbations, free preparation of the detector or intrinsic identification with light is derived.
