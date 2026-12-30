# What either observation can miss

Two independently obtained controls complement the two common mechanisms. The score is the unconditioned probability of correctly retrieving one uniformly chosen sign of two fair independent signs. A consumer must return a sign on every trial. For each parity take a fair lottery over its two words. The choice of query comes after preparation.

## A. Can a finite source enforce the limit?

If both guesses can be read jointly, their product estimates the parity. The probability both are correct is at least $2p-1$. Under exact parity hiding no estimate of parity beats $1/2$, so $p\le3/4$. Sending just the first bit attains this value. A classical record allowing either decoder to run on a copy falls under this argument. A square allowing only one destructive coordinate read on either of two axes hides parity at the four corners yet retrieves perfectly. The intervention boundary matters.

**A measurable extra restriction.** Eight cyclic source settings $P_k$ and their private lotteries span the available sector. Opposite pairs have common center $C$, and dial shifts preserve mixture equalities. Suppose fair one-step jitter of setting zero can be duplicated by a mixture of zero and its opposite, with unknown bias $\alpha$. These equalities concern the whole future equipment library. With $v_k=P_k-C$ this gives $v_{k+4}=-v_k$ and $(Jv)_k=(v_{k-1}+v_{k+1})/2=\alpha v_k$ at every index. Applying jitter twice yields $J^2v=v/2$, since the two remote terms cancel. Unless all settings coincide, $|\alpha|=1/\sqrt2$. Relabel by $k\mapsto3k$ for the negative sign. Mere spatial reflection does not ensure the jitter equality. A detector could recognize spread as well as direction.

**Quantitative test.** Set $a=1/\sqrt2$. For two decision procedures use the contrast $d_y(k)$, half the difference of their sign expectations on opposite settings, and put $\delta=\max_{y,k}|(Jd_y)_k-a d_y(k)|$. Assuming sector coverage and common center, even with defective jitter,

$$
  p\le q+\delta/2,\qquad q=(1+a)/2 .
$$

Indeed the two parity-pair half-differences belong to the centered convex hull by symmetry. The bias $2p-1$ is bounded by maximizing $[d_0(i)+d_0(l)+d_1(i)-d_1(l)]/4$ at two settings. Equal or opposite settings give at most $1/2$. For separation two the sum and the difference each use the jitter relation about a midpoint, reversing one setting for the difference. This gives $a+\delta$. For adjacent sites use the trivial sum bound 2 and subtract the two neighboring relations, giving $(1+2a)|d(i)-d(i+1)|\le2+4\delta$. The result is at most $a+\delta/(1+\sqrt2)$. Separation three reduces to adjacency by reversing one setting and exchanging sum and difference. Opposite signs of separation give the same bounds. To bound a particular score calibrate its actual pair of decisions. A global upper bound needs the premise for all decisions.

**Sharpness and attack.** For eight directions at $k\pi/4$, read either coordinate $u$ as a sign with mean $u$. Use diagonal directions for the four words. The score is $q$. Add a consuming port with mean $(3u-u^3)/2$. This is smooth, monotone and odd and keeps all old ports. The score rises to $(1+5/(4\sqrt2))/2$ with $\delta=1/(4\sqrt2)$. A clipped response $\max(-1,\min(1,\sqrt2 u))$ retrieves perfectly, still with common opposite center. Interpolating the original and clipped ports attains the bound throughout the useful range. Here untouched tokens can only be rotated by dial steps, reflected, routed or consumed once, with independent auxiliary coins and further processing of the response. No fine label or residual token is given to the reader. Every allowed first read remains odd apart from a bias. The new port breaks the *jitter* equality, even though parity stays hidden.

## B. Can free motion reproduce the transitions without protection?

A marked vane with fixed angular momentum rotates freely at rate $\omega$. Start with independent uniform angle $\lambda$ on the circle and ray coordinate $b$ on $[-1,1]$. Select the front-facing vane when $|b|\le\cos\lambda$, a projected-width filter of success probability $1/\pi$. This assumes a suitable filter without recoil or setting log. It can also describe selection of an ensemble, a weaker physical claim than a source on demand. The selected angular density after phase $t$ is $[\cos(\lambda-t)]_+/2$. The sign of $\cos(\lambda-a)$ is positive with probability $(1+\cos(t-a))/2$ by integrating over the positive semicircle. On the specified rotor, a complementary delay undoes the full shift, with no intermediate read. Without the width condition, uniform selection of the front side instead gives linear loss $t/\pi$ on $[0,\pi]$. Free rotation is compatible with both curves.

A quadrant observation reads both signs $A,B$ for orthogonal axes. Write $\mu_h$ for the equal mixture of shifts $h,h+\pi$. For $0\le h\le\pi/2$ the event $A=B$ has probability at least $(\cos h+\sin h)/2$ on $\mu_h$, by applying $P(A=B)\ge|\mathbb E A+\mathbb E B|/2$ on each component. On $\mu_{-h}$ apply the difference inequality to $A\ne B$. Thus any joint reader with the stated marginals implies

$$
 \operatorname{TV}(\mu_h,\mu_{-h})\ \ge\ \cos h+\sin h-1
$$

on its accessible output. In particular the gap is at least $\sqrt2-1$ at the diagonal. If each marginal positive probability is in error by at most $e$, subtract $4e$.

The vane attains this lower bound even with $\lambda,b$ available. The two mixture densities are $1/8$ on $|b|\le|\cos(\lambda\mp h)|$. At fixed angle the two intervals nest. Comparing squared cosines shows which is larger exactly by quadrant agreement, up to ties. Integrating the densities on the agreeing quadrants gives probabilities $(\cos h+\sin h)/2$ and its complement. Giving the initial angle as well makes the shift exact and the two diagonal mixtures disjoint. Thus a sinusoidal return and its inverse can coexist with leaking the hidden distinction.

The finite source relation, the vane and the carrier of FRONTS have different scopes. Equality of displayed scores or transitions is no evidence that they have equal operational state spaces.
