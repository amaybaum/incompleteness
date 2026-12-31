# A turning carrier and a growing absorbing region

Coordinator analysis for #2131. Conditional model and paper proofs. This is a comparison world, with classical kinematics, engineered capture, a random source and provisioned controls. The two outputs to explain are a single retrieval score and a reversible path that mixes two alternatives. No assumption about a Hilbert space of states, a Born probability, a quantum gate set or a list of allowed measurement axes is used. The geometry of **physical space**, the form of interaction and the supply assumptions below do real work.

## 1. Microscopic rules and intervention boundary

On a periodic unit square, load a particle at position $X_0$ sampled uniformly conditional on the **entire tuple** of direction, preparation label and all side information of a reader. All reader resources are also independent of the label and direction. The source can choose a direction or a distribution of directions. There is no other signal from the source. The later query is independent. Without contact,

$$
X(t)=X_0+D_v(t),\qquad D_v(t)=\int_0^t u_v(s)\,ds,\qquad |u_v(s)|\le 1 .
$$

Here $v$ is the initial velocity. The principal example has unit speed and constant turning, $\dot u=\omega J u$, where $J(x,y)=(-y,x)$. A uniform transverse force of this form does no work. The kinematics are familiar from magnetic motion. The capture rules below are **additional**. There is no claim that a charged particle in our world could be screened in this fashion.

* A probe anywhere in the medium initiates a permanent absorbing region that expands locally at unit speed. All reader interactions with this species work by this conversion. No reflection, scattering before contact, steering by the reader, field of the undetected particle, or second read of the particle. At the first encounter the particle is consumed. It leaves the spacetime event and no other direction-dependent trace. This last clause includes waste, recoil and environment available even later. It is a physical loss or screening assumption. Energy and momentum bookkeeping of a closed apparatus has not been derived.
* Grant the reader any arrangement of seeds, all clocks, observation of first contact including the point, all absences, correlated apparatus coins independent of the source, and any downstream processing. Include pre-positioned and adaptive probes and auxiliary construction obeying the same rules. There is a single particle. Reloading the label, accessing the source or intervening on free flight changes the experiment.
* Fix the reader's random tape. Run the script under no hits, with its predetermined responses to absence. The time at which point $x$ becomes active is the infimum $\tau(x)$ of seed times plus periodic distances, clamped to zero for pre-existing activation. Adopt closed activated sets with a well-defined measurable causal script. Up to the first encounter this construction agrees with actual dynamics, even if notification to a central reader takes further time. Anything done in reaction to a hit only processes that event. No seeds gives an empty observation. Otherwise $\tau$ is bounded and 1-Lipschitz. The proof even allows every such graph. Finite seeds suffice for the lower controls.

## 2. Exact capture law, including arrival and nonarrival

Free trajectories at each fixed time are uniform by translation. Once a free path enters the active set it cannot leave, since it can move no faster than that set expands. Thus $T>t$ exactly when $\tau(X(t))>t$ along the counterfactual free path. In particular the entire first-arrival time marginal is independent of $v$. Jointly,

$$
\Pr_v[X(T)\in dx,T\in dt]
=\big[1-\nabla \tau(x)\cdot u_v(\tau(x))\big]\,dx\,\delta_{\tau(x)}(dt). \tag{1}
$$

**Proof.** Integrate a smooth periodic test function $F(X(t),t)$ up to first contact by the fundamental theorem of calculus, then take expectation. The initial term is $\int F(x,0)\,dx$. Survival and uniformity convert the integral of its derivative to

$$
\int dx\int_0^{\tau(x)}
  [\partial_t F(x,s)+u_v(s)\cdot\nabla_x F(x,s)]\,ds .
$$

The time term cancels the initial term and leaves $F(x,\tau(x))$. Integrating the divergence of the periodic vector field $\int_0^{\tau(x)}u_v(s)F(x,s)\,ds$ gives zero. The variable upper limit therefore contributes the negative dot product in (1). Lipschitz functions have almost everywhere derivatives and the periodic integration holds for weak derivatives. Here take continuous velocities. Smooth tests determine the finite measures on the bounded observation region. This proof covers immediate capture, grazing and ridges without assuming a nonsingular inverse map. Positivity follows from the speed bound.

For constant turning $u_v(t)=R_{\omega t}v$ the whole law is affine in $v$, so any input mixture is read solely through its first moment. It stays so after averaging over the reader's coins and every downstream channel. The shape of the field of possible contacts was unrestricted. The *single destructive crossing* and *unknown translation* made the velocity dependence linear. A memory which records just the time loses all directional information. Recording both time and position still obeys (1).

## 3. Sharp score and actual control

Take two equiprobable independent signs $s,t$. A fair fresh query asks for one. A failure receives a declared binary guess. A binary read, coded as ±1, has expectation $b_i+a_i\cdot v$. Boundedness on the circle gives $|b_i|+|a_i|\le1$. The biases average out. Even before requiring hidden parity the success probability satisfies

$$
p\le \tfrac12+\tfrac18 (|a_1+a_2|+|a_1-a_2|)
\le q:=\tfrac12+\tfrac{\sqrt2}{4}.
$$

Indeed, the gain is $\sum_{s,t}(s a_1+t a_2)\cdot \bar v_{st}/16$, and the last step uses the parallelogram identity and Cauchy–Schwarz. Equality needs two unit orthogonal reads and matched diagonal velocities. The code $v_{st}=(s,t)/\sqrt2$ makes each parity mixture have mean zero. Thus (1) hides the parity **exactly** even when the optimal read is only approached. The sharp value is a supremum. The finite arrays below need not attain it. This benchmark by itself does not certify a qubit.

**Reachable reads.** At common time $L$ initiate parallel lines spaced $1/M$ along the horizontal coordinate. Write $s'$ for signed horizontal offset from the nearest line, $h=1/(2M)$. Then $\tau=L+|s'|$. Report minus the sign of $s'$ at contact. This is a spatially labeled binary trace. Equation (1), integrating the two sides, gives contrast

$$
 \frac1h\int_0^h e_1\cdot u_v(L+r)\,dr
 =\operatorname{sinc}(\omega h/2)\ e_1\cdot R_{\omega(L+h/2)} v ,
\qquad \operatorname{sinc}(z)=\sin(z)/z .
$$

Wait as many full periods as needed for query distribution and synchronization. The center phase sets either read. In the zero-turn control use horizontal and vertical arrays. More generally a grating with integer normal $k\ne0$ uses distance $\operatorname{dist}(Mk\cdot x,\mathbb Z)/(M|k|)$. The gradient away from ridges is ±$k/|k|$ and the fractional part is uniform in area. Rational slopes are dense. For continuous velocity this gives every oriented component at every accessible time **in closure**. Finite point nets on these closed lines converge to the line distances uniformly. Away from ridges and lines, the minimizing displacement tends to the unique normal displacement, so the gradients also converge almost everywhere. Bounded convergence applies to (1).

**Finite stations.** Replace each vertical line with $N$ equally spaced seeds, aligned at the same row offsets on every line to form a rectangular grid. In the area integral the absolute offsets $s',y$ (now nonnegative) are independent uniform variables on $[0,h]$ and $[0,1/(2N)]$. Set $r=\sqrt{s'^2+y^2}$. Tangential terms cancel by reflection. The mean contrast is the area average of $(s'/r)e_1\cdot u_v(L+r)$. Relative to a read at center phase, the loss in the parallel coefficient is bounded by

$$
\ell=\frac{M}{2N}+\frac{\omega^2}{2}\left(\frac1{4M}+\frac1{2N}\right)^2 .
$$

Integrating $1-s'/r$ over $s'$ gives an average at most $y/h$. Also $|r-h/2|\le h/2+1/(2N)$ and $1-\cos z\le z^2/2$. For the diagonal code the transverse error cancels on averaging the other sign, so $p\ge 1/2+(1-\ell)\sqrt2/4$. This uses $MN$ synchronized activations and resolution of the contact side. Coarse location uncertainty $a$ in the normal coordinate can be dealt with by counting events within $a$ of a sign boundary, of probability at most $\min(1,8Ma)$ by (1). Clocks, seeds, capture reporting and fresh medium are provisioned. Dense arrays, perfect clocks and costless renewal have not been derived from observer formation.

**Coherent intermediate control in the two-alternative test.** Free waiting itself is the operation. The fixed-axis read on a matched initial direction has limiting contrast $\cos(\omega t)$ after delay $t$, with the opposite contrast on the opposite direction. Positive waits realize every angle for nonzero $\omega$ and the rest of a period implements the inverse. A full period restores position too. Half a period exchanges the alternatives. Two quarter-period waits exchange them with certainty in the ideal read limit, whereas two successive independent fair endpoint choices would retain zero contrast. Composing two delays with opposite phases restores the initial contrast. No reading takes place between them. With per-wait phase errors bounded by $a$, after $j$ waits the ideal binary probability error is at most $\min(1,ja/2)$ by the Lipschitz bound on cosine. These are planar controls on this one carrier. This experiment cannot rule out a controller keeping correlated random choices. It supplies neither interference on arbitrary subsystems nor a reusable quantum recorder.
