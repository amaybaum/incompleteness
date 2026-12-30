# What can a local change send?

The [eight-value product decoder](../interaction/finite.md) can display arbitrary wave speeds by advance preparation. Here all the data outside a source region are identical between experiments.

* In an eight-level medium resting uniformly at 3 or 4, the sharp axial front speed is **one layer every two ticks**. A spherical signal at $1/\sqrt3$ is impossible in this medium.
* With increasing precision, two edits on successive starting ticks at **the same lattice site** give two independent retarded wave responses. Fixed smooth receivers see a spherical shell moving at $1/\sqrt3$. A chosen differential map gives Maxwell fields. The limit uses singular initial data and growing readout gain.

Use the rounded six-neighbour rule on representatives $0,\ldots,q-1$ with force $R(S)=\lfloor(S+1)/3\rfloor$. Subtract the previous center from this force and reduce modulo $q$.

## Sharp axial front bound

Let the reference state on both slices be a constant $b$, with $1\le b\le q-2$ and $\max(b,q-1-b)\le4$. In particular $q=8$ permits 3 or 4. Allow arbitrary changes on both initial slices in $z\le0$. Call the first tick with any changed site in layer $z=j>0$ its arrival time $T_j$. Layers that never change need no bound.

At $T_j$ the layer and all higher layers were blank on the preceding tick. This follows from nearest-neighbour propagation, since first arrival in any higher layer requires earlier passage through $j$. Each new site can have only one altered neighbour, of displacement $d$ between $-4$ and 4. Since $R(6b+d)=2b+R(d)$, the fresh displacement is at most one in magnitude. There is no wrap at this step. It cannot excite the next layer on the next tick because $R(-1)=R(0)=R(1)=0$. Thus $T_1\ge2$ and $T_{j+1}\ge T_j+2$ counting the initial pair as 0 and 1. Wraps and nonlinear interactions behind the front are unrestricted.

The same argument in each direction bounds the support by the initial coordinate box expanded by $\lfloor t/2\rfloor$ layers on each face. A local receiver of physical reach $\rho$ gets no changed input at axial distance $r$ from a point launch when $r>t_{\rm physical}/2+\rho$. Even at $t_{\rm physical}=\sqrt3 r$ this holds for $\rho<(1-\sqrt3/2)r$. The impulse receiver below would give a nonzero result there. Fixed-size sources and receivers can also be separated far enough for the gap to dominate their size. A prepared medium can violate the flat-background hypothesis.

The speed is attained at $q=8,b=3$ by $X_t=3+f(t-2z)$ where $f=(1,2,2,1)$ starts at zero and vanishes elsewhere. Substitution gives

$$
R(f(a-2)+4f(a)+f(a+2))=f(a-1)+f(a+1).
$$

Checking $-2\le a\le5$ suffices. Truncating the two initial slices to transverse radius at least the desired tick count preserves on-axis observations by locality. This gives sharpness for wide finite sources over any prescribed duration. Indefinite speed $1/2$ from a fixed compact source remains open.

## Two local impulses

Take mesh and tick $h=1/N$, integer $M$ with $Mh^4\to\infty$ and $q=16M$. Use a flat reference $8M$. At the origin only, add $-M$ on tick 0 to enable the second pulse and $M$ on tick 1 to enable the first. Either edit can independently be absent or reversed. The parity $i_x+i_y+i_z+n\bmod2$ separates the first pulse (odd) and second (even). Keep the displacement on the desired parity, putting zero on the other. Registration of position and tick is external.

Let $U_0=0$, $U_1=M\mathbf1_{i=0}$ denote the first displacement. It evolves by the rounded force without a baseline until any wrap. Each slice is zero on its unused parity. The second pulse is $U_{n-1}$ since $U_{-1}=-U_1$. The two coexist exactly because every input to an update shares the parity of its output. The rounded lift is odd, so sign reversal is exact. A blank remains blank.

The scalar distribution at age $n$ pairs with a compactly supported smooth weight $g$ as

$$
\langle u_h(n),g\rangle=\frac hM\sum_i U_n(i)g(hi).
$$

This is the volume sum for displacement divided by $Mh^2$. The initial velocity has unit point mass. The potential's peak physical scale grows as $h^{-2}$. Neither bounded energy nor bounded readout gain is assumed. At positive time $t=nh$ the limit is

$$
\langle u(t),g\rangle=\frac{t}{4\pi}\int_{S^2}g(ct\omega)\,d\omega,\qquad c=1/\sqrt3 .
$$

Integrating over the polar cosine gives Fourier transform $\sin(c|k|t)/(c|k|)$, verifying the wave equation with zero initial displacement and point initial velocity. Extend by zero before emission for the retarded response. The second pulse has the same response one tick later.

### Error and range

Work on fixed physical time intervals. Use the [linear response estimate](../limits/limit.md#error-proof) with $G_j=\sin((j+1)\theta)/\sin\theta$, $\cos\theta=(\cos k_x+\cos k_y+\cos k_z)/3$. Its operator norm is at most $j+1$ in volume-weighted spatial $\ell^2$. The rounding force in $U/M$ is bounded by $1/(3M)$ on a box of bounded physical volume by locality. Summation gives $O(1/(Mh^2))$ error in that norm. In maximum norm this costs at most $O(1/(Mh^{7/2}))=o(1)$.

Each coefficient of the normalized unrounded single-site response is bounded by the normalized Fourier integral of $1/|\sin\theta|$. This is at most $27/8$, since

$$
\sin^2\theta\ge\tfrac13\sum_i\sin^2 k_i\ge\left(\prod_i|\sin k_i|\right)^{2/3}
$$

and the mean of $|\sin k_i|^{-1/3}$ is at most $3/2$ by the chord bound on $[0,\pi/2]$. Both channels occupy disjoint events, so the integer lift stays inside the available representatives about $8M$ for fine enough meshes.

The rounding contribution to the pairing is $O(1/(Mh^4))$ by Cauchy–Schwarz. The same order holds for one centered time derivative because $(G_{j+1}-G_{j-1})/(2h)$ has operator norm at most $1/h$ including the endpoint with $G_{-1}=0$. The newest term costs $1/(2h)$.

By self-adjointness the unrounded pairing equals the response at the origin to smooth mesh data $0,hg$. The continuum wave with velocity $g$ has second slice $hg+O(h^3)$ and recurrence residual $O(h^4)$. These orders hold after up to two scaled forward spatial differences for $g$ of class $C^7$. The response bounds give $O(h^2)$ errors for the smooth wave and its centered time derivative, including these spatial differences. The same pointwise order follows by Fourier inversion and Cauchy–Schwarz with weight $1+|k|^2$ on the physical frequency cube. Forward difference symbols have magnitude at least $2|k_i|/\pi$ there and $(1+|k|^2)^{-2}$ is integrable in three dimensions. Thus total tested error at matching age is $O(h^2+1/(Mh^4))$. No convergence of unsmoothed point values follows.

## Fixed electromagnetic receiver

Use the [two-curl map](../limits/limit.md#one-map-for-every-direction) with its extra length term set to zero. This choice is blind for plane waves parallel to $e=e_x$. For the impulses $\phi,\psi$, set

$$
A=\nabla\times(e\phi),\quad D=\nabla\times(e\psi),\qquad
E=-\partial_t A+c\nabla\times D,\quad cB=c\nabla\times A+\partial_t D .
$$

Both divergences vanish. The free Maxwell equations follow for positive propagation ages from the wave equations and double curl identity. The frame and vector interpretation are imposed externally.

At center $x$ use the same radial weight $W(x-y)=(1-|x-y|^2/R^2)_+^{10}$. Take analytic spatial derivatives on this weight and one centered time difference on the data, available with one tick latency. Weights through order two are $C^7$. For $r=|x|>R$ integrating the spherical mean using squared distance $r^2+c^2t^2-2rct\cos\vartheta$ gives

$$
F(r,t)=\frac{R^2}{44cr}\left(1-\frac{(r-ct)^2}{R^2}\right)_+^{11}.
$$

The detector is silent in the limit before and after this shell. Its electric responses at equal propagation age are

$$
E_1=-\nabla F_t\times e,\qquad E_2=c(\nabla\nabla F-I\Delta F)e .
$$

The corresponding $cB$ responses are $E_2,-E_1$. At $ct=r$, $F_{rt}=1/(2r)$, so the first response is nonzero away from the $x$ axis. The second lies in the span of $e,x$ with coefficient $-c(F_{rr}+F_r/r)$ on $e$. This is nonzero because $F_{rr}+F_r/r=(R^2/(44c))(1/r^3-22/(R^2r))$. Thus the two electric responses are independent off axis. They include near-field components.

## Replay

Run [causal.py](causal.py) with Python 3 and NumPy. The script checks the axial inequality and traveling profile. On an $8\times8\times72$ torus it checks every tick through 55 for both flat eight-level backgrounds using a single edit, a slab and a mixed two-slice plane. The largest reaches are respectively 10, 26 and 16 layers on each background.

For the impulse tests use $M=N^5$, $R=0.45$, radii 0.6 and 1, and directions parallel to $(0,0,1),(0,3,4),(1,1,1)$. Near-shell samples use the nearest tick to $r/c$ and compare to the exact prediction at that tick. Off-shell samples use the nearest ticks to $(r\pm0.5)/c$. Columns use equal propagation ages, hence adjacent laboratory ticks. Relative errors are Frobenius errors of the electric response pair, equivalent to those of the full electric and scaled magnetic matrix.

| $N$ | Worst near-shell relative error | Smallest electric singular value | Largest off-shell absolute electric norm |
|---:|---:|---:|---:|
| 16 | 0.309040 | 0.335410 | 0.053539 |
| 24 | 0.085414 | 0.431107 | 0.009046 |
| 32 | 0.085853 | 0.413297 | 0.000967 |
| 40 | 0.043822 | 0.413276 | 0.000536 |

At $N=40$ the alphabet has 1,638,400,000 levels. Fine tests evolve one reflection-symmetric octant in integers and monitor range. A raw modulo update at $N=8$ checks 966,680 site values against the reduction for five settings including blank. Detector arithmetic uses floating point. These tests leave open general fixed-alphabet emergence on prepared backgrounds, physical realization of the field map and interactions of the two sectors.
