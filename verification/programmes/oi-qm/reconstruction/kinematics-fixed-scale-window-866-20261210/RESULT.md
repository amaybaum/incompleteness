# One fixed detector pair across a Gaussian scale window

The exact verdict is **EXCLUDED**. For F1 with one fixed finite-grid first read and one fixed measurable second read, an exact nonconstant first harmonic cannot persist across a set of positive Gaussian scales with an accumulation point in $(0,\infty)$.

The approximation verdict is **ATTAINED WITH BOUND**. On $I=[s_0,2s_0]$, for every $\varepsilon>0$ there is one finite grid and one deterministic pair on that grid with complete-record total variation strictly below $\varepsilon$ for every scale and phase. The reference amplitude is $1/(4\pi)$ for every tolerance. The construction gives absolute grid spacing, extent and radial cutoff.

The frozen plan is SHA-256 `dfec9534387bda8bb9a4620b651bb34c16eb81cd6a1fe1a81d4d0610f78bb670`, with its independent plan review preserved at preregistration `9c97ade7721a12cc635f5bf711eeb71226ccc92c`. Owner `amaybaum` replied **“Approved”**, received by 10:09:33 UTC on 2026-12-10, and reaffirmed **“Approved, proceed as suggested”**, received by 10:10:52 UTC. Paper work started after the accountable activation and frozen commit were recorded and stayed within the 75-minute cap. The derivation and controls below are paper evidence. [Owner adoption](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7582561821) · [Writer activation](https://github.com/amaybaum/incompleteness/issues/866#issuecomment-7582630623) · [Preregistration](https://github.com/amaybaum/incompleteness/commit/9c97ade7721a12cc635f5bf711eeb71226ccc92c)

## Fixed fixture and records

Fix $\theta\in(0,\pi)$ with $\theta/\pi$ irrational and $s_0>0$ before choosing any detector. In F1 the update is $(u,v)\mapsto(v,2v\cos\theta-u)$. Write $x=v$ and $y=(v\cos\theta-u)/\sin\theta$. The update in $(x,y)$ is the rotation $R_{-\theta}$, where $R_\phi$ denotes counterclockwise rotation. H-G gives a centered Gaussian $\mu_s$ with covariance $sI$ in these adapted coordinates. A Class B grid is set in $(u,v)$ by the lines $u=j\ell$ and $v=j\ell$ with integer $|j|\le M$, including the outer cells. Choose one absolute $\ell>0$ and one finite $M$. The two records at angle $\phi=n\theta$ are $1_A(z)$ and $1_B(R_{-\phi}z)$, where $z=(x,y)$. This makes their 11 probability $\mu_s(A\cap R_\phi B)$. [F1 and Class B](https://github.com/amaybaum/incompleteness/blob/4abc5664d86378f42f97b5ab6413b16eba22c709/verification/programmes/oi-qm/reconstruction/phase-fringe-866-20261210/PLAN.md#L27-L61)

Use $t=r^2/2$ and angle $\alpha$. The measure is $p_s(t)\,dt\,d\alpha/(2\pi)$, with $p_s(t)=s^{-1}e^{-t/s}$. Write $a_t(\alpha)$ and $b_t(\alpha)$ for the angular indicators of the two reads at $r=\sqrt{2t}$. Measurable reads can use Borel representatives up to planar null sets, which are null under every $\mu_s$ and every rotation. The angular correlation and 11 probability are

$$
H_t(\phi)=\frac{1}{2\pi}\int_0^{2\pi}a_t(\alpha)b_t(\alpha-\phi)\,d\alpha,
\qquad
F_s(\phi)=\int_0^\infty p_s(t) H_t(\phi)\,dt.
$$

The finite-grid first read gives continuous $H_t$ at positive radius by the finite-arc representation below. Dominated convergence then gives continuous $F_s$. Thus equality at the dense tick phases extends to the circle. The remaining record entries follow from the 11 probability and the two marginals.

## Exact common-pair exclusion

### A scale accumulation point determines the higher slice modes

Use Fourier coefficients with factor $e^{-ik\alpha}$ and circle normalization $1/(2\pi)$. Integrating the expression for $H_t$ in both angles gives $\widehat H_t(k)=c_k(t)$, where $c_k(t)=\widehat a_t(k)\overline{\widehat b_t(k)}$. The integrands are bounded, so Fubini gives

$$
\widehat F_s(k)=\frac1s\int_0^\infty e^{-t/s}c_k(t)\,dt.
$$

Fix any $|k|\ge2$. Suppose $\widehat F_s(k)=0$ on a set of positive scales with an accumulation point in $(0,\infty)$. The Laplace transform $L_k(z)=\int_0^\infty e^{-zt}c_k(t)\,dt$ is holomorphic on $\operatorname{Re}z>0$. Boundedness of $c_k$ supplies a locally uniform exponential majorant for the integral and its derivatives. The zeros at the reciprocal scales therefore give $L_k=0$ by the identity theorem. For completeness, $L_k(n+1)=0$ for all integers $n\ge0$, and changing variables $u=e^{-t}$ gives $\int_0^1 u^n c_k(-\log u)\,du=0$. Polynomial approximation of continuous functions gives zero integral against every continuous test function. Approximating interval indicators by bounded continuous functions then gives zero integral on every interval, so $c_k(-\log u)=0$ a.e. Thus $c_k(t)=0$ a.e. The change of variables preserves null sets locally in the open domains. This adds the accumulation-point step to the predecessor's scale reduction. [Scale reduction](https://github.com/amaybaum/incompleteness/blob/5449314623d93eb667fda7b4f70685d2151f9315/verification/programmes/oi-qm/reconstruction/phase-fringe-866-20261210/RESULT.md#L395-L429)

Taking the complement of the union of the countably many exceptional null sets gives one full-measure set of $t$ on which every coefficient with $|k|\ge2$ vanishes. All the slices below are taken on that set when applying this conclusion.

### One finite-arc side suffices

At a positive radius, the finitely many grid lines, transformed to $(x,y)$, meet the circle at finitely many points. The first read is consequently a finite union of arcs up to these null boundaries. A full or empty first slice gives constant $H_t$. Otherwise represent its arcs by finitely many lifted intervals $[l_j,u_j]$, $1\le j\le m_t$, and extend $b_t$ periodically. Then

$$
H_t(\phi)=\frac1{2\pi}\sum_{j=1}^{m_t}\int_{l_j-\phi}^{u_j-\phi} b_t(\beta)\,d\beta.
$$

The primitive of the bounded measurable $b_t$ is Lipschitz and has derivative $b_t$ a.e. Translating the derivative's exceptional null set by each of the finitely many endpoints gives

$$
H_t'(\phi)=\frac1{2\pi}\sum_{j=1}^{m_t}\bigl[b_t(l_j-\phi)-b_t(u_j-\phi)\bigr]
\quad\text{for a.e. }\phi.
$$

In particular, this derivative belongs to the finite set $\{-m_t,\ldots,m_t\}/(2\pi)$ a.e. At a radius where all higher coefficients vanish, Fourier uniqueness and continuity identify $H_t$ everywhere with a trigonometric polynomial of degree at most one. Its continuous derivative takes values in that same finite set everywhere, since it does so a.e. Its image is connected and therefore a singleton. Periodicity forces the constant derivative to be zero. This proves $c_1(t)=0$ on the common full-measure set, including the constant slices. Equivalently, a nonzero first coefficient of $F_s$ would require a nonzero $c_1$ on a positive-measure set, which the slice argument excludes. The proof uses the derivative of the primitive and covers any fixed measurable second slice.

It follows that $F_s$ is constant in phase for every positive scale whenever its higher modes vanish on the specified accumulating set of scales. The conclusion holds for every finite grid fixed at the stated $\theta$, even when the putative exact law is allowed a different mean, amplitude and phase offset at each scale. The accumulation point may be anywhere in $(0,\infty)$.

## Uniform approximation of the full table

### Radial construction with one deterministic read

Take $A=\{v>0\}$, the right half-plane in adapted coordinates, with its null boundary assigned by the grid convention. Fix $T>0$, an integer $N\ge1$, and $\delta=T/N$. Let $R=\sqrt{2T}$ and use the profile

$$
w(\alpha)=\frac12+\frac14\cos\alpha.
$$

The bounded read $B_*$ selects, at angle $\alpha$, the subinterval $[j\delta,j\delta+\delta w(\alpha))$ in each bin $[j\delta,(j+1)\delta)$ for $0\le j<N$. Include the origin and take no selected points at $t\ge T$. It is a deterministic set fixed before the scale and phase inputs. Define its angle-dependent radial mass and discrepancy by

$$
q_s(\alpha)=\int_0^\infty p_s(t)1_{B_*}(t,\alpha)\,dt,
\qquad g_s(\alpha)=q_s(\alpha)-w(\alpha).
$$

On each bin the unweighted integral of $1_{B_*}-w$ is zero. Subtract $p_s(j\delta)$ from the radial density in that bin. Because $p_s$ is decreasing, the absolute bin error is at most $\delta[p_s(j\delta)-p_s((j+1)\delta)]$. Summing telescopes. The tail error is bounded by $(3/4)e^{-T/s}$ since $1_{B_*}=0$ there and $w\le3/4$. Uniformly in angle and $s\in I$ this gives

$$
\lvert g_s(\alpha)\rvert\le \frac{\delta}{s_0}+\frac34 e^{-T/(2s_0)}.
$$

### Complete record and its marginals

In the comparison table, insert the fractional angular profile $w(\alpha-\phi)$ in place of the radial mass $q_s(\alpha-\phi)$ when computing the second-bit probabilities. Its full angular mean is $1/2$ and the first bit also has mean $1/2$. Its 11 entry is

$$
\frac1{2\pi}\int_{-\pi/2}^{\pi/2}\left(\frac12+\frac14\cos(\alpha-\phi)\right)d\alpha
=\frac14+\frac1{4\pi}\cos\phi.
$$

Thus the comparison is precisely the frozen table, with $1/4+b\cos\phi$ on 11 and 00 and $1/4-b\cos\phi$ on 10 and 01, $b=1/(4\pi)$. The smallest possible entry is $(\pi-1)/(4\pi)>0$, and the entries sum to one. This fractional profile is used only to compare laws.

Let $d_1$ and $d_0$ be the normalized angular integrals of $g_s(\alpha-\phi)$ over the half-circle for the first-bit value 1 and its complement, respectively. In entry order $(11,10,01,00)$ the differences of the deterministic $A,B_*$ table from the comparison are $(d_1,-d_1,d_0,-d_0)$. This accounts for the possible second-marginal error $d_1+d_0$ and preserves the first marginal. The total variation is $|d_1|+|d_0|\le\delta/s_0+(3/4)e^{-T/(2s_0)}$.

### Rounding to one finite Class B grid

The boundary of $B_*$ is contained in $m=2N-1$ closed curves: the $N-1$ inner bin circles of radii $\sqrt{2j\delta}$ for $1\le j<N$, and the $N$ radial graphs $R_j(\alpha)=\sqrt{2\delta(j+w(\alpha))}$ for $0\le j<N$. Including the origin leaves it interior. Each circle has length at most $2\pi R$. Each graph has $R_j\le R$, $R_j\ge\sqrt{\delta/2}$, and $|R_j'|=\delta |w'|/R_j\le\sqrt{2\delta}/4$. A total length bound is

$$
L=2\pi\left[(2N-1)R+N\sqrt{2\delta}/4\right].
$$

Choose $\ell>0$ and $M$ with $M\ell>R+\ell$. The coordinates $u=\cos\theta\,x-\sin\theta\,y$ and $v=x$ have absolute values at most $r$, so $B_*$ lies in the bounded grid portion. Define $B$ as the union of the bounded grid cells whose centers lie in $B_*$. The map from $(u,v)$ to $(x,y)$ has operator norm at most its Frobenius norm $\sqrt{2}/\sin\theta$. Hence every bounded cell has adapted diameter at most $d=2\ell/\sin\theta$. A point where $(1_B,1_{B_*})$ disagree belongs to the $d$-neighborhood of the boundary, by the segment to the center of its cell. Outer cells contribute no disagreements, and cell boundaries have zero Gaussian measure.

For each of the $m$ curves, divide its arc length into pieces of length at most $d$. Each piece lies in a disk of radius $d$ about its initial point, so its $d$-neighborhood lies in a disk of radius $2d$. A curve of length $L_i$ uses at most $L_i/d+1$ disks. The total area of the boundary neighborhood is thus at most $4\pi(Ld+m d^2)$. Since the Gaussian density in the adapted plane is at most $(2\pi s_0)^{-1}$ on $I$,

$$
\mu_s(B\mathbin{\triangle}B_*)\le\frac{2}{s_0}(Ld+m d^2).
$$

For each $s$ and $\phi$, couple the two complete records by using the same input $z$. The first bit agrees, and disagreement of the second bits has probability $\mu_s(B\mathbin{\triangle}B_*)$ by rotation invariance. The total variation of the rounded and unrounded four-entry tables is bounded by that probability. This step bounds the entire law, including any changed second marginal, before inspecting any fringe statistic. In particular, the two errors combine as

$$
\sup_{s\in I,\,\phi\in\mathbb R/2\pi\mathbb Z}d_{\rm TV}(P_{A,B;s,\phi},Q_\phi)
\le \frac{\delta}{s_0}+\frac34 e^{-T/(2s_0)}+\frac{2}{s_0}(Ld+m d^2).
$$

An explicit sufficient selection for $\varepsilon>0$ is

$$
\begin{aligned}
\eta&=\min\{1,\varepsilon\},& T&=2s_0\log(4/\eta),& N&=\left\lceil 4T/(s_0\eta)\right\rceil,\\
d&=\min\left\{\frac{s_0\eta}{16L},\sqrt{\frac{s_0\eta}{16m}}\right\},&
\ell&=\tfrac12 d\sin\theta,& M&=2+\left\lceil R/\ell\right\rceil.
\end{aligned}
$$

Here $\delta=T/N$, and $L,m,R$ are determined by $T,N$ before choosing $d$. The right side of the error bound is at most $\eta/4+3\eta/16+\eta/4=11\eta/16<\varepsilon$. The cutoff, grid, and pair depend only on the fixed $s_0,\theta$ and the specified tolerance. Both records are kept on every attempt. The comparison admits one deterministic rounded pair for each tolerance at a fixed nonzero reference amplitude.

## Controls and scope

- **Half-circles and constant slices.** For two identical half-circle slices, the overlap is $(\pi-|\phi|)/(2\pi)$ for $-\pi\le\phi\le\pi$, extended periodically. Its derivative is $-1/(2\pi)$ on $(0,\pi)$ and $+1/(2\pi)$ on $(-\pi,0)$, in agreement with the endpoint formula. Reversing the rotation convention gives the same even overlap and exchanges the oriented derivative branches via the chain rule. Full or empty slices yield constant overlap. [Half-plane control](https://github.com/amaybaum/incompleteness/blob/5449314623d93eb667fda7b4f70685d2151f9315/verification/programmes/oi-qm/reconstruction/phase-fringe-866-20261210/RESULT.md#L347-L365)
- **K-CARDIOID at one scale.** At one chosen $s=\sigma$, take $A=\{x>0\}$ and a radial cutoff for the second read satisfying $1-e^{-R_\sigma(\alpha)^2/(2\sigma)}=c(1+\cos\alpha)/2$, with $0<c<1$. The 11 entry at $\sigma$ is $c/4+[c/(2\pi)]\cos\phi$. This supplies a nonconstant exact positive control at an individual scale with a finite-grid first side and measurable second side. Its single-scale conclusion lies outside the accumulation hypothesis. [K-CARDIOID](https://github.com/amaybaum/incompleteness/blob/5449314623d93eb667fda7b4f70685d2151f9315/verification/programmes/oi-qm/reconstruction/phase-fringe-866-20261210/RESULT.md#L378-L387)
- **Complete records and fixed choices.** The four target entries have both marginals $1/2$. The signed differences and rounding coupling above include the actual marginals. The first half-plane, bin choices, angular profile and rounded second set are fixed across all scales and phases. The physical-cell thresholds use one absolute $\ell$ even though $\ell/\sqrt{s}$ varies. No retuning, randomized read, or selection of successful attempts is part of this construction.

The new exact claim concerns one finite-grid side and a positive-scale accumulation set. The approximation claim is on the fixed compact interval and the stated complete target table. Single-scale B3 and unrestricted Class C common-pair exactness remain open here, as do other fixtures and unbounded-scale uniformity. H-G, LIN, LIFT and S-L7 retain their conditional scope. The mathematical read model stipulates both records, and native access, timing and readiness remain unsourced. Physical measurement sourcing remains **NOT PASSED**. [Predecessor verdicts](https://github.com/amaybaum/incompleteness/blob/5449314623d93eb667fda7b4f70685d2151f9315/verification/programmes/oi-qm/reconstruction/phase-fringe-866-20261210/RESULT.md#L430-L434)

## Evidence dependencies for preservation

- F1, H-G and the fixed Class B grid definition are supporting evidence from the frozen #1866 predecessor at `4abc5664d86378f42f97b5ab6413b16eba22c709`. Its law-robustness reduction supplies the existing polar setup. The argument here adds holomorphic continuation from the stated set and the one-finite-arc-side obstruction. [Fixture and class](https://github.com/amaybaum/incompleteness/blob/4abc5664d86378f42f97b5ab6413b16eba22c709/verification/programmes/oi-qm/reconstruction/phase-fringe-866-20261210/PLAN.md#L27-L61) · [Polar reduction](https://github.com/amaybaum/incompleteness/blob/5449314623d93eb667fda7b4f70685d2151f9315/verification/programmes/oi-qm/reconstruction/phase-fringe-866-20261210/RESULT.md#L406-L429)
- The half-circle and K-CARDIOID comparisons use the predecessor controls carried by its reviewed descendant `5449314623d93eb667fda7b4f70685d2151f9315`. That descendant retains the reduction and limits the ancillary Fourier remark to the supported parity statement. The exact exclusion here uses the endpoint formula. [Half-circle control](https://github.com/amaybaum/incompleteness/blob/5449314623d93eb667fda7b4f70685d2151f9315/verification/programmes/oi-qm/reconstruction/phase-fringe-866-20261210/RESULT.md#L347-L365) · [Cardioid control](https://github.com/amaybaum/incompleteness/blob/5449314623d93eb667fda7b4f70685d2151f9315/verification/programmes/oi-qm/reconstruction/phase-fringe-866-20261210/RESULT.md#L378-L387)
- These #1866 references are material support off main at activation. Its supporting records, independent reviews and the cited original evidence must be reachable from main by any dependent landing under §A.42 item 8. The owner and activation comments provide provenance. [Predecessor PR](https://github.com/amaybaum/incompleteness/pull/1866) · [Preservation procedure](https://github.com/amaybaum/incompleteness/blob/7a1f1d6592fc07658d600b69962b8b75ce027a8c/AGENTS.md#L1070-L1140)
