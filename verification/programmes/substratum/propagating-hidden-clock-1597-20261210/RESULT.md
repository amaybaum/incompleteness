# Reciprocal propagating hidden fields admit a leading clock cancellation

**Accountable Issue #1597. Leading cancellation attained in the fixed two-field comparator.** On the conditional observer-level branch associated with SM Theorem 4, with P1 and P2 open, use the linear real two-slice lift, the inherited symmetric-sector hypotheses PB, and H-PK′, H-SIG, H-TURN and H-READ. A fixed real reciprocal stencil with one propagating hidden field satisfies the real-frequency band, root gaps, visible residue and positive-curvature conditions on $11/12\leq\mu\leq1$, with a massive clock for $\mu<1$. As $\mu$ approaches $1$ from below, $g_2(\mu)/(1-\mu)$ tends to zero. The first nonzero term of this witness's $(v/c)^2$ coefficient is $121(1-\mu)^2/180$. Physical measurement sourcing remains **NOT PASSED**. [Symmetric-sector conditions](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L370-L392) · [Inherited one-block normalization](https://github.com/amaybaum/incompleteness/blob/d2545f7e72c80ae25e51af21a53797532d9d2e5d/verification/programmes/substratum/native-clock-memory-1597-20261210/RESULT.md#L61-L80)

Owner `amaybaum` replied “Approved” in the coordinating session on 2026-12-10, received by 11:56:08 UTC. Item B authorized the exact 60-minute paper plan at SHA-256 `db279420a58f8d867b581e774ed6adfe9ade48ebefad5fc4a7c5f32df33fdbde`, with empirical viability of the relativistic reconstruction and detectability of the underlying update frame as the supporting-tier reason. The plan and its independent review at SHA-256 `28105b0ee87ff710a0b5caeeeec142b8888c2a8eefc4259befa2c21a5974fbf4` were preregistered at `50ddd3f896c80f00c7edf71d99fd300ca041882a`. The evidence here is exact paper algebra. [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7585234089) · [Writer activation](https://github.com/amaybaum/incompleteness/issues/1597#issuecomment-7585300038) · [Frozen plan and review](https://github.com/amaybaum/incompleteness/commit/50ddd3f896c80f00c7edf71d99fd300ca041882a) · [Guiding draft](https://github.com/amaybaum/incompleteness/pull/1880)

## Fixed branch and observable

Use lattice units and one component fibre. Let $e$ be the visible unit coordinate, $P=ee^T$, and

$$
  f(\mathbf k)=\tfrac13\sum_{j=1}^3\cos k_j
     =1-\tfrac16|\mathbf k|^2+O(|\mathbf k|^4),\qquad
  A_\mu(f)=A_0+f A_1+(\mu-1)fP.
$$

The real symmetric matrices $A_0,A_1$ stay fixed. Their entries give onsite and reciprocal nearest-neighbour couplings. Identical component copies give the same fibre in the symmetric sector, with the inherited measure and observer hypotheses. Substituting a harmonic mode into $u_{t+1}=2A_\mu(f)u_t-u_{t-1}$ identifies the eigenvalue $x=\cos\omega$. For each $\mu$, the whole band lies in $[-1,1]$ if both endpoint matrices lie between $-I$ and $I$ in the Loewner order, because $A_\mu(f)$ is their convex combination. These are real-frequency tests. At $x=\pm1$ the recurrence has a double time root and may have a secular solution. [Source of the stencil and reduced response](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L218-L252) · [Endpoint qualification](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L350-L366)

Fix the admitted left interval before the massless-limit comparison. Along it the selected rest root is simple, with positive visible residue and positive gaps from the other rest roots and the hidden rest spectrum. Write $\delta=1-\mu$, $B=A_0+A_1$, and $x_\delta$ for the branch of $B-\delta P$ that starts at the simple $x_0=1$. Write $\Pi_\delta=v_\delta v_\delta^T$ for its orthogonal projector, with $v_\delta$ a continuously oriented unit vector. Put

$$
  \sigma_\delta=\operatorname{tr}\!\bigl(\Pi_\delta(A_1-\delta P)\bigr),\qquad s=\sigma_0.
$$

Differentiating the simple eigenvalue with respect to $f$ at $f=1$ gives $\sigma_\delta$. At each fixed massive $\delta>0$, the positive clock-curvature condition is $\sigma_\delta>0$. The branch then has

$$
  \cos\omega(\mathbf k)=x_\delta-\tfrac16\sigma_\delta|\mathbf k|^2+O_\delta(|\mathbf k|^4),\qquad
  m'=\arccos x_\delta,\qquad H=\frac{\sigma_\delta}{3\sin m'}.
$$

Thus $H$ is the coefficient in $\omega=m'+H|\mathbf k|^2/2+O_\delta(|\mathbf k|^4)$. At $\mu=1$ the same matrices and branch give $\omega^2=(s/3)|\mathbf k|^2+O(|\mathbf k|^4)$, so the positive signal speed has $c^2=s/3$. [Predecessor curvature convention](https://github.com/amaybaum/incompleteness/blob/d2545f7e72c80ae25e51af21a53797532d9d2e5d/verification/programmes/substratum/native-clock-memory-1597-20261210/RESULT.md#L38-L40)

Under H-PK′ the rate $R=\omega-\mathbf k\cdot\mathbf v$, with $\mathbf v=\nabla\omega$, obeys $R=m'-|\mathbf v|^2/(2H)+O_\delta(|\mathbf v|^4)$. The inherited two-way O3 reading has log ratio $g(v_B)-g(v_A)$, with $g(v)=2\log(R(v)/R(0))-\log(1-v^2/c^2)$ on the collinear comparison. Under H-SIG, H-TURN and H-READ it is the ratio of recorded transfer factors. The velocity parametrizes this comparison. The coefficient of $(v/c)^2$ at fixed $\mu$ is therefore

$$
 g_2(\mu)=1-\frac{c^2}{m'H}=1-\frac{s L(x_\delta)}{\sigma_\delta},\qquad
 L(x)=\frac{\sqrt{1-x^2}}{\arccos x},\quad L(1)=1 .
$$

This defines the coefficient before making any expansion in $\delta$. [Native transfer ratio and O3 expansion](https://github.com/amaybaum/incompleteness/blob/23aed33f939c8dcd0f2a37b692fb9604e8a344db/verification/programmes/substratum/native-clock-equivalence-1597-20261210/RESULT.md#L44-L55)

## Exact leading-cancellation criterion

Let $v=v_0$ and $p=v^TPv>0$. Define $G$ to vanish on $v$ and to be $(I-B)^{-1}$ on $v^\perp$. The positive rest gap makes $G$ well-defined. Differentiating the simple rest eigenpair in $\delta$, and using $v^Tv'_0=0$, gives

$$
  x'_0=-p,\qquad (B-I)v'_0=(P-pI)v,\qquad v'_0=-GPv .
$$

With $\beta=\langle A_1v,GPv\rangle$, the first variations are

$$
  x_\delta=1-p\delta+O(\delta^2),\qquad
  \sigma_\delta=s-(p+2\beta)\delta+O(\delta^2).
$$

The sine and cosine series give $L(x)=1-(1-x)/3+O((1-x)^2)$. Substitution into the fixed-mass coefficient yields

$$
  g_2(1-\delta)=\left(\frac p3-\frac{p+2\beta}{s}\right)\delta+O(\delta^2).
$$

Consequently the necessary and sufficient equality for the requested leading cancellation on an admitted branch is

$$
 \boxed{\ p+2\langle A_1v,GPv\rangle=sp/3\ }.
$$

It expresses the change in spatial curvature due to direct visible variation and to rotation of the selected eigenspace. The latter term can contribute with either sign in the equality test. In particular, when $A_1v=sv$, that term vanishes by $Gv=0$. Then $s\leq1$ follows by subtracting the two endpoint matrices at calibration, each bounded between $-I$ and $I$, and the coefficient $p(1/3-1/s)$ is strictly negative for $p,s>0$. With only the visible field the scalar $A_1$ automatically satisfies this condition, so one hidden field is minimal in the fixed stencil class.

## Two-field witness and direct coefficient check

In the visible/hidden coordinate basis take

$$
 A_0=\begin{pmatrix}2/3&1/4\\1/4&-1/6\end{pmatrix},\qquad
 A_1=\begin{pmatrix}-1/6&1/4\\1/4&2/3\end{pmatrix},\qquad
 P=\begin{pmatrix}1&0\\0&0\end{pmatrix},\qquad 0\le\delta\le1/12.
$$

The hidden nearest-neighbour coefficient $2/3$ and the reciprocal spatial mixing coefficient $1/4$ are both nonzero. At $f=-1$ the matrix is $\operatorname{diag}(5/6+\delta,-5/6)$, with both eigenvalues in $(-1,1)$ throughout the interval. At $f=1$ it is

$$
 B-\delta P=\begin{pmatrix}1/2-\delta&1/2\\1/2&1/2\end{pmatrix},\qquad
 D=\sqrt{1+\delta^2},\qquad x_\pm=\tfrac12(1-\delta\pm D).
$$

Since $1\leq D\leq1+\delta$, with the upper inequality strict at $\delta>0$, the selected $x_+=x_\delta$ satisfies $23/24\le x_+\le1$ and $x_+<1$ in the massive domain. The lower root satisfies $-\delta\le x_-\le0$. Convexity gives a real-frequency band everywhere, strictly inside the endpoints $x=\pm1$ at every $f$ for $\delta>0$. At calibration the double time root $z=1$ occurs on the selected branch at $f=1$. For $\delta=0, f<1$ a positive weight of the strict $f=-1$ endpoint makes the band strict. The signal uses the small nonzero wave-vector limit at that calibrated edge.

The full rest gap is $D\ge1$. The hidden rest block is $1/2$, so $x_+-1/2\ge11/24$. The selected rest projector is

$$
  \Pi_\delta=\frac12\begin{pmatrix}1-\delta/D&1/D\\1/D&1+\delta/D\end{pmatrix}.
$$

Its visible weight $(1-\delta/D)/2\ge11/24$ stays positive. The fibre is simple across the band. The off-diagonal entry is $(1+f)/4>0$ for $f>-1$, and the diagonal entries differ at $f=-1$. Taking the trace against $A_1-\delta P$ yields the exact curvature

$$
  \sigma_\delta=\frac14-\frac\delta2+
       \frac{1/4+(5/12)\delta+\delta^2/2}{D} .
$$

It is at least $5/24$ on the interval, with $s=1/2$ and $c^2=1/6$. At calibration $v=(1,1)^T/\sqrt2$ and $G$ is the projection onto $(1,-1)^T/\sqrt2$, since the other rest eigenvalue is zero. This gives $p=1/2$ and $\beta=-5/24$. Accordingly $p+2\beta=1/12=sp/3$.

For the direct check and its first residual, independently expand the explicit rest root and curvature.

$$
  x_\delta=1-\frac\delta2+\frac{\delta^2}{4}+O(\delta^4),\qquad
  \sigma_\delta=\frac12-\frac\delta{12}+\frac38\delta^2+O(\delta^3).
$$

Writing $u=1-x$, the cosine expansion yields $m'^2=2u+u^2/3+O(u^3)$. Hence $L(1-u)=1-u/3-u^2/45+O(u^3)$ from the sine series. For the witness this gives

$$
  sL(x_\delta)=\frac12-\frac\delta{12}+\frac7{180}\delta^2+O(\delta^3),\qquad
  g_2(1-\delta)=\frac{\sigma_\delta-sL(x_\delta)}{\sigma_\delta}
      =\frac{121}{180}\delta^2+O(\delta^3).
$$

Both the exact leading null and the positive near-massless residual refer to the coefficient of $(v/c)^2$. Higher powers of $v/c$ and joint limits in $(v,\delta)$ are outside this comparison. The chosen fixed entries supply an existence witness. Physical selection of those entries remains open.

## Controls and source scope

- **Free block.** Decouple the hidden coordinates and use the free visible symbol $\mu f$. Then $x_\delta=\mu$, $\sigma_\delta=\mu$, and $s=1$. This recovers $c^2/(m'H)=\tan(m')/m'$ and $g_2=-(2/3)\delta+O(\delta^2)$. It also follows from the criterion with $p=s=1$ and $\beta=0$. [Free O3 control](https://github.com/amaybaum/incompleteness/blob/23aed33f939c8dcd0f2a37b692fb9604e8a344db/verification/programmes/substratum/native-clock-equivalence-1597-20261210/RESULT.md#L15-L23)
- **Common stencil.** If the whole block is $f K_\mu$, the selected eigenvalue is $f x_\delta$, with $x_0=1$. Thus $\sigma_\delta=x_\delta$, $s=1$ and the ratio is again $\tan(m')/m'$. The same spatial coefficient multiplies the clock and the signal curvatures and cancels from the ratio. With positive visible residue the leading coefficient is $-2p/3$. [Existing kernel control](https://github.com/amaybaum/incompleteness/blob/23aed33f939c8dcd0f2a37b692fb9604e8a344db/verification/programmes/substratum/native-clock-equivalence-1597-20261210/RESULT.md#L15-L23)
- **Flat-pole comparisons.** Reuse #1874's strictly negative fixed-admissible-parameter slopes for S and T in their local dispersion scope. Their hidden block has constant $f$-diagonal $h$. The witness tests nonzero hidden propagation under explicit endpoint band checks. The two earlier slope verdicts retain their original domains. [Earlier local-domain and sign results](https://github.com/amaybaum/incompleteness/blob/d2545f7e72c80ae25e51af21a53797532d9d2e5d/verification/programmes/substratum/native-clock-memory-1597-20261210/RESULT.md#L38-L80)

The strictly interior massive band and simple visible branch of the witness support the fixed-mass phase calculation. H-PK′ still supplies the carrier-phase clock interpretation, with the packet-width and spreading controls applied at fixed admitted mass. H-SIG requires pulses narrow in momentum and broad in space so speed and transverse corrections from the lattice symbol are below the measured order. H-TURN and H-READ supply the prepared legs, emission, counting and access to transfer records. Uniform control of these resources as $\mu\uparrow1$, the origin of the lift and its tuned entries, and physical clock and signal sourcing remain open. P1 and P2 remain open. [Packet error and leg conditions](https://github.com/amaybaum/incompleteness/blob/23aed33f939c8dcd0f2a37b692fb9604e8a344db/verification/programmes/substratum/native-clock-equivalence-1597-20261210/RESULT.md#L35-L83) · [Scope of the observer-level lift](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L226-L240)

The material off-main support is #1870 at `23aed33f939c8dcd0f2a37b692fb9604e8a344db` for the native read, normalization and controls, and #1874 at `d2545f7e72c80ae25e51af21a53797532d9d2e5d` for the conditional lift, flat-pole comparisons and prior review. Carry both through preservation before any dependent landing. Physical measurement sourcing remains **NOT PASSED**. [#1870 pinned result](https://github.com/amaybaum/incompleteness/blob/23aed33f939c8dcd0f2a37b692fb9604e8a344db/verification/programmes/substratum/native-clock-equivalence-1597-20261210/RESULT.md#L13-L29) · [#1874 pinned result](https://github.com/amaybaum/incompleteness/blob/d2545f7e72c80ae25e51af21a53797532d9d2e5d/verification/programmes/substratum/native-clock-memory-1597-20261210/RESULT.md#L1-L16)
