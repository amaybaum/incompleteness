# From a few survival scores to a uniform disturbance bound

**Supplement to [Disturbance](DISTURBANCE.md) · #2092.** Use its notation. Here is a paper proof of the quantitative statement, including why it depends on the conditioning of the probe family. We make no assumption of complete positivity. Each tested ray passes with probability at least $1-\epsilon$, and $\rho\ge\mu I$ is the weighted probe average.

## 1. A constant for any qualifying list

First suppose domain and range have the same dimension. Then $\|\Phi(\rho)-\rho\|_1\le2\sqrt\epsilon$. For a pure target the inequality follows from the two nonzero eigenvalues of a difference of pure states followed by a pure decomposition of the output and concavity of the square root. Average over probes. Each effect expectation consequently changes by at most $\sqrt\epsilon$.

For a tested rank-one P write $E=\Psi(P)$ in blocks split by P. Its first entry a is at least $1-\epsilon$. Its off-diagonal column has norm at most $\sqrt{a-a^2}\le\sqrt\epsilon$ by $E^2\le E$. Thus after removing its positive complementary block B the remainder is within operator norm $2\sqrt\epsilon$ of P. Taking the $\rho$ expectation gives $\mu\|B\|_\infty\le3\sqrt\epsilon$. Use $M_0=2+3/\mu$.

Choose a basis of Hermitian matrices consisting of words made from I and the tested P by Jordan products, with maximum height h. Existence follows from the exact generation proof in the companion note. Each word is an operator contraction. Let $\kappa$ bound the sum of the absolute expansion coefficients of a Hermitian contraction in that basis. For example take $d^{3/2}$ divided by the smallest singular value of its column matrix in trace-orthonormal coordinates.

Suppose all word errors through height j have operator norm at most $M_j\sqrt\epsilon$. Using the positive defect D in the main proof,
$\mu\|D(A)\|_\infty\le \operatorname{Tr}(\rho D(A))\le (1+2M_j)\sqrt\epsilon$
for each such word, since $A^2$ is an effect and the square of a contraction changes by at most twice the change of the contraction. The defect on the product $A\circ B$ relative to $\Psi(A)\circ\Psi(B)$ lies in order between $\pm(D(A)+D(B))/2$ by applying positivity to $D(A\pm B)$. Thus $M_{j+1}=2M_j+(1+2M_j)/\mu$ suffices. No further square roots are required. Expand a general contraction and test the sign of each output difference. Full trace-norm error on any density is bounded by $\kappa M_h\sqrt\epsilon$.

For larger outputs let P project onto H, Q onto its complement. Retract via $R(Y)=PYP+\operatorname{Tr}(QY)\omega$ with a fixed density on H. This cannot lower probe survival. Any output density from the device has leaked mass $\ell\le\epsilon/\mu$ since $\operatorname{Tr}(\rho\Phi^*(Q))\le\epsilon$. The off-diagonal block has trace norm at most $\sqrt{\ell(1-\ell)}$ by factoring through $Y^{1/2}$ and applying Cauchy–Schwarz. Retraction costs at most $2\ell+2\sqrt\ell$. Thus $C=\kappa M_h+4/\sqrt\mu$ suffices.

## 2. Sharp dimension order for the displayed minimum designs

The constant just obtained may grow rapidly. For the specified d-ray designs a dimension-free A suffices in $A\sqrt{d\epsilon}$. Take L the maximum of 1 and the constants for dimensions 2 through 5. Put $H_0=\operatorname{span}(e_1,e_2,e_3)$, $V=H\ominus H_0$ and $J=\{4,\ldots,d\}$, assuming $d>3$. The list restricted to the core and any one or two extra coordinate axes contains the corresponding qualifying design. Thus for $\Delta=\Phi-\mathrm{inclusion}$ each Hermitian matrix on such a subspace has trace-norm error at most $L\sqrt\epsilon$ times its trace norm by spectral decomposition. In particular $\|\Delta(E_{jk})\|_1\le2L\sqrt\epsilon$ for $j,k\in J$, by taking Hermitian parts.

To avoid paying for every pair of axes separately use a random subset identity. For unit vectors x,y in V and z in the output, set

$$
F=\langle y|\Delta(xx^\dagger)|z\rangle
=\sum_{l,j,k\in J}\bar y_l x_j\bar x_k
\langle e_l|\Delta(E_{jk})|z\rangle .
$$

Call terms with $l=j$ or $l=k$ the sum U, those with $j=k\ne l$ the sum B and all others G. Then $|U|\le4L\sqrt{d\epsilon}$ by $\sum|y_j x_j|\le1$ and $\sum|x_j|\le\sqrt d$. Also $|B|\le L\sqrt\epsilon$ by grouping over j and omitting coordinate j of y. For S a fair independent subset of J use subscripts for coordinate restrictions. Its complement is within J. Inclusion probabilities give

$$
\mathbb E\langle y_{\bar S}|\Delta(x_Sx_S^\dagger)|z\rangle=B/4+G/8,
\qquad F=U-B+8\mathbb E\langle y_{\bar S}|\Delta(x_Sx_S^\dagger)|z\rangle.
$$

For each S, let R be the positive pullback of the projection onto the complementary coordinates in V. The probes $e_1$ and $v_j=(e_1+e_j)/\sqrt2$ for $j\in S$ have R-expectation at most $\epsilon$. From $x_S=\sum_{j\in S}x_j(\sqrt2 v_j-e_1)$ we get $\|R^{1/2}x_S\|\le(1+\sqrt2)\sqrt{d\epsilon}$. This bounds the matrix element in the expectation by positivity and output trace at most one, since the ideal term is zero. Therefore for $D_x=\Delta(xx^\dagger)$,

$$
\|P_V D_x\|_\infty\le b=(5L+8(1+\sqrt2))\sqrt{d\epsilon}.
$$

The complementary diagonal block is positive with trace at most $1-\langle x|\Phi(xx^\dagger)|x\rangle\le b$. Decomposing into the V rows, the remaining V columns and that complementary block gives $\|D_x\|_\infty\le3b$. It is traceless and positive on $x^\perp$, so it has at most one negative eigenvalue and $\|D_x\|_1\le6b$. Finally split any unit input as $a+x$ in core and V. The diagonal costs are bounded by $L\sqrt\epsilon$ and $6b$. Expand the cross term one extra axis at a time. The cost is at most $2L\sqrt\epsilon\|a\|\sum|x_j|\le L\sqrt{d\epsilon}$. This proves the claimed order on pure states and hence mixtures.

For **any** d unit probes in dimension d with invertible column matrix W, choose a sign vector z with $\|(W^\dagger)^{-1}z\|^2\ge\operatorname{Tr}((W^\dagger W)^{-1})\ge d$ by averaging and the trace bound on reciprocal eigenvalues. Normalize that inverse image to w. All squared probe overlaps with w equal some $q\le1/d$. A unitary phase $\alpha$ on w gives maximum loss $4q(1-q)\sin^2(\alpha/2)$ but full trace-norm displacement $2|\sin(\alpha/2)|$ on an equal superposition with an orthogonal direction. Set $|\sin(\alpha/2)|=\min(1,\sqrt{d\epsilon}/2)$. A dependent list already admits maximal error at zero loss by rotating its complement. The dimension order is optimal for d probes. This is a worst-case statement about those resources.

## 3. Imperfect branch calibration

Let m labels be tested by dedicated sector probes with a qualifying list in each nonempty sector, joint label-and-survival loss bounded by $\epsilon_i$ on every probe, and sector frame bounds $\mu_i$. Include failures as branches (extra zero-target labels can be handled by counting them among m). Assume positive branches with total mass preserved. Set $E_i=J_i^*(I)$, $\eta=\max_i\epsilon_i/\mu_i$ over nonempty targets. Then for any isolated input density $\sigma$ the sum of branch trace-norm errors is at most

$$
\min\{2,\ \max_i C_i\sqrt{\epsilon_i}+m\eta+2\sqrt{(m-1)\eta}\}.
$$

Indeed $P_i(I-E_i)P_i\le\eta P_i$ by the frame average. Complete each sector map to a trace-preserving one by returning an arbitrary density on missing probability. Survival can only improve. Apply §1 to those maps, taking constant 2 for a rank-one sector. For a unit input x write $u_i=P_i x,w_i=x-u_i$, $a_i=\langle u_i,E_i u_i\rangle$ and $b_i=\langle w_i,E_i w_i\rangle$. The total completion cost is at most $\eta$ and $\sum a_i\le1$. Also
$\sum b_i\le(m-1)\sum_j\langle u_j,(I-E_j)u_j\rangle\le(m-1)\eta$
by expanding $E_i^{1/2}w_i$ and using Cauchy–Schwarz. Each cross term is bounded in order above and below by plus and minus $sJ_i(u_i u_i^\dagger)+s^{-1}J_i(w_i w_i^\dagger)$ for every positive s, by the two input squares. Testing positive and negative spectral subspaces gives trace norm at most $s a_i+s^{-1}b_i$, hence at most $2\sqrt{a_i b_i}$. Sum and use convexity. These estimates do not bound errors on future uses of an inadequately reset device.
