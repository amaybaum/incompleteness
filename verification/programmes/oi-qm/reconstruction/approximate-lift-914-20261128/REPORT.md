# A quantitative obstruction to robust bit recovery for approximate LIFT

For every candidate in the fixed contract, the robust success probability $p(f)$ and the one-tick RMS wave defect $\delta(f)$ satisfy

$$
p(f)\le \min\left\{1,\frac23\left(1+\frac{8\sqrt3}{\pi}\sqrt{\delta(f)}\right)\right\}.
$$

In particular, $p(f)\ge 3/4$ requires $\delta(f)\ge \pi^2/12288$. This positive floor is uniform over the deterministic measurable scalar fields in the plan, including fields that depend on both slices and arbitrarily distant coordinates.

**Goal link (§A.47).** Determine whether the site-wave route to L3 in #914, row 12, can retain the current-site bit at a fixed robustness and accuracy when the one-tick real-wave defect is arbitrarily small. This is an analytic paper proof for independent report review. [Owner authorization][owner] · [Accepted plan][plan] · [Independent plan ACCEPT][plan-review]

## Fixed model and defect

Let $\Lambda=\mathbb Z^3$ and $X=(\mathbb F_2^\Lambda)^2$, with current and previous slices $(u,v)$. The native tuple is $(q,\alpha,d)=(2,1,3)$. A tick is $F(u,v)=(Pu-v,u)$, with

$$
(Pu)_j=\sum_{k=1}^3(u_{j+e_k}+u_{j-e_k})
\quad\text{over }\mathbb F_2.
$$

Under the full product Haar probability $\mu$, all bits on both slices are independent and fair. The shifts $\tau_n$ act on both slices by $(\tau_n u)_j=u_{j+n}$ and commute with $F$. The shifts and $F$ preserve $\mu$, since they are continuous group automorphisms and $F^{-1}(r,s)=(s,Ps-r)$. The target bit is $u_0$, with Walsh character $b=(-1)^{u_0}$. [Preserved exact model][exact-model]

For a real measurable $f$ with $|f|\le1$ $\mu$-almost surely, let $\Phi=(x,y)$ be given by $x_j=f\circ\tau_j$ and $y_j=f\circ F^{-1}\circ\tau_j$. The target real tick is $G(x,y)=(\tfrac13 P_{\mathbb R}x-y,x)$, where $P_{\mathbb R}$ is the same six-neighbour sum over $\mathbb R$. The construction intertwines the spatial shifts. Commutation with the native tick gives $y_j\circ F=x_j$. Write $Uh=h\circ F$ and $T_nh=h\circ\tau_n$, commuting unitaries on complex $L^2(\mu)$. The first component of $\Phi\circ F-G\circ\Phi$ at $j$ is $T_jLf$, where

$$
L=U+U^{-1}-\tfrac13\sum_{k=1}^3(T_{e_k}+T_{-e_k}),
\qquad
\delta(f)=\|Lf\|_{L^2(\mu)}.
$$

The second component is zero. The RMS defect is the same at every site by shift invariance of $\mu$. [Accepted plan][plan] · [Preserved exact operator][exact-operator]

## Spectral weight of the bit

The preserved exact proof shows that the time and space action on each nonzero Walsh label is free. For the label of $b$, this means that $\{U^tT_n b:(t,n)\in\mathbb Z\times\Lambda\}$ is orthonormal. Its closed span is invariant under $U^{\pm1}$ and $T_n$ for all $n$, so the orthogonal projection $Q$ onto the span commutes with $L$. The Fourier identification sends $U^tT_n b$ to $e^{i(t\omega+n\cdot k)}$ on $\mathbb T^4$ with normalized product Lebesgue measure $\nu$. In particular $b$ becomes the constant $1$, and $L$ on this span is multiplication by

$$
m(\omega,k)=2\cos\omega-\tfrac23(\cos k_1+\cos k_2+\cos k_3).
$$

Thus the spectral measure of $b$ for $L$ is the law of $m$ under $\nu$. If $g$ is the Fourier image of $Qf$, then

$$
\|g\|_{L^2(\nu)}\le1,\qquad
\|mg\|_{L^2(\nu)}\le\delta(f),\qquad
c_f:=\mathbb E_\mu[bf]=\int_{\mathbb T^4}g\,d\nu.
$$

The first two inequalities use the unit amplitude bound and $\|Qf\|_2\le\|f\|_2$, $\|QLf\|_2\le\|Lf\|_2$. [Preserved orbit proof and Fourier identification][exact-orbit]

Under $\nu$, the spatial angles $k_j$ are independent and uniform. The cosine of a uniform angle has density $h(s)=1/(\pi\sqrt{1-s^2})$ on $(-1,1)$, and zero outside, by changing variables on its two monotone arcs. The endpoint singularities are integrable to the $3/2$ power since $1-s^2\ge1-|s|$ on $[-1,1]$.

$$
\|h\|_{3/2}^{3/2}
=\frac{1}{\pi^{3/2}}\int_{-1}^{1}(1-s^2)^{-3/4}\,ds
\le \frac{2}{\pi^{3/2}}\int_0^1(1-s)^{-3/4}\,ds
=\frac{8}{\pi^{3/2}}.
$$

The density of $\cos k_1+\cos k_2+\cos k_3$ is $h*h*h$. Young's convolution inequality gives $\|h*h\|_3\le\|h\|_{3/2}^2$. Hölder's inequality bounds $\|h*h*h\|_\infty$ by $\|h*h\|_3\|h\|_{3/2}\le (4/\pi)^3$. Multiplication of the sum by $2/3$ therefore gives a density bounded by

$$
M=\tfrac32(4/\pi)^3=\frac{96}{\pi^3}.
$$

At any fixed $\omega$, $m(\omega,k)$ is a translation and reflection of that spatial variable. Its density in $k$ has the same bound even at $\omega=0,\pi$, where the time cosine has zero derivative. Averaging over $\omega$ gives a density of $m$ bounded by $M$ on the real line. In particular the spectral weight of $b$ on $|m|\le r$ is at most $\min\{1,2Mr\}$ for every $r\ge0$.

For $\lambda>0$, weighted Cauchy–Schwarz and the density bound give

$$
\begin{aligned}
|c_f|^2
&\le
\left(\int_{\mathbb T^4}(\lambda^2+m^2)|g|^2\,d\nu\right)
\left(\int_{\mathbb T^4}\frac{d\nu}{\lambda^2+m^2}\right)\\
&\le
\bigl(\lambda^2+\delta(f)^2\bigr)M
\int_{\mathbb R}\frac{ds}{\lambda^2+s^2}
=\bigl(\lambda^2+\delta(f)^2\bigr)\frac{\pi M}{\lambda}.
\end{aligned}
$$

Use $\lambda=\delta(f)$ for positive defect and let $\lambda\downarrow0$ when $\delta(f)=0$. Both cases yield $|c_f|\le (8\sqrt3/\pi)\sqrt{\delta(f)}$.

## Robust decoding and the defect floor

The decoder outputs $0$ for a positive scalar and $1$ for a negative scalar. A zero scalar counts as failure. A robust success requires the correct bit for every additive perturbation $a$ with $|a|<1/2$. If $bf\ge1/2$, then $b(f+a)\ge1/2-|a|>0$ for every permitted perturbation, so equality at the margin counts as success. If $bf\le0$, the unperturbed input fails. If $0<bf<1/2$, the perturbation $a=-f$ reaches the failing tie within the allowed radius. Hence $p(f)=\mu\{bf\ge1/2\}$. [Accepted robustness criterion][plan]

The contribution to $\mathbb E_\mu[bf]$ on successes is at least $p(f)/2$, and the contribution on failures is at least $-(1-p(f))$, by $|f|\le1$. Therefore

$$
c_f\ge \tfrac32p(f)-1.
$$

Combining this inequality with the spectral estimate gives the stated upper bound. At $p(f)\ge3/4$, $c_f\ge1/8$, and

$$
\delta(f)\ge \left(\frac{\pi}{64\sqrt3}\right)^2=\frac{\pi^2}{12288}.
$$

## Controls and scope

- For a constant $f=c$ with $|c|\le1$, $Lc=0$ since $2-6/3=0$. Its robust success probability is $1/2$ for $|c|\ge1/2$ and zero otherwise. This also gives the exact zero-defect optimum, since the preserved exact proof makes every zero-defect $f$ constant almost surely. [Exact kernel and constants][exact-kernel]
- For $f=b$, the robust success probability is $1$. The two time shifts and six spatial shifts of $b$ in $Lb$ are orthonormal by orbit freeness, so $\delta(b)^2=2+6/9=8/3$, the preserved bit-sign control. [Exact bit-sign control][exact-kernel]
- For $f=\varepsilon b$ with $0<\varepsilon<1/2$, the unperturbed decoder always returns the bit, and $\delta(f)=\varepsilon\sqrt{8/3}$ tends to zero with $\varepsilon$. The robust score is zero, since every input can be perturbed to the threshold. At $\varepsilon=1/2$, the open-radius criterion gives score $1$. This checks the amplitude and perturbation conventions against small rescalings.

The estimate gives a limiting upper bound of $2/3$ for sequences with defect tending to zero. The conclusion is confined to the infinite binary cubic model under full product Haar, the exact spatial and previous-slice kinematics, and the deterministic unit-bounded scalar with the fixed zero-threshold decoder and half-unit margin. The operational configuration-carrier map and its admissibility are separate requirements of L3. [Preserved proof status][preservation] · [L3 audit][l3]

[owner]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7240989470
[plan]: https://github.com/amaybaum/incompleteness/blob/989d0158d311a16b3a59b13b53d1edda95b95368/verification/programmes/oi-qm/reconstruction/approximate-lift-914-20261128/PLAN.md#L1-L51
[plan-review]: https://github.com/amaybaum/incompleteness/pull/1636#issuecomment-7241081688
[exact-model]: https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/verification/programmes/oi-qm/reconstruction/lift-914-20261128/REPORT.md#L7-L27
[exact-operator]: https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/verification/programmes/oi-qm/reconstruction/lift-914-20261128/REPORT.md#L31-L39
[exact-orbit]: https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/verification/programmes/oi-qm/reconstruction/lift-914-20261128/REPORT.md#L41-L76
[exact-kernel]: https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/verification/programmes/oi-qm/reconstruction/lift-914-20261128/REPORT.md#L68-L82
[preservation]: https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/verification/programmes/oi-qm/reconstruction/lift-914-20261128/PRESERVATION.md#L9-L35
[l3]: https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/verification/audits/foundations/lift-source-audit.md#L293-L324
