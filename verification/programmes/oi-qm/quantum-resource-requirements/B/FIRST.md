# Independent first return B | QR-WP2-20261229-01

## Scope and principal results

The question concerns finite operational predictions as resources grow. I use no microscopic law. I treat a calibrated quantum interface as a conditional physical hypothesis. Record keeping alone does not imply it. I separate three claims.

1. At a quantum interface a single scalar per gate, bounded by two families of local survival tests, controls complete adaptive experiments. I obtain an explicit sharp recursion, including the first use where leakage changes the answer. It is sharp over a class allowing one extra output level, separate gate labels and trusted interleavings. For depth m, active input dimension d and Bell infidelity r, the leading unsaturated worst-case scale is \(m\sqrt{dr}\).
2. A second route allows an arbitrary response at a gate. It uses an empirical steering comparison with a heralding cost. A third route uses a finite preparation frame and an empirical mixture comparison. Both separate the work of identifying state descriptions from the work of validating transformations. Neither requires microscopic linearity. Both still need assumptions beyond the success frequencies on isolated gates.
3. Even perfect agreement on all clean single calls, including entangled ones, allows maximal disagreement on a complete protocol. Marginal blankness, recovery, spectator isolation, free sampling of settings, renewal of the device environment and closure under interleaving are separate issues. I give examples and include measurement precision and repetition costs.

The brief supplied no individual definitions of M1 through M5. I do not attach new meanings to those labels. These results concern stability. I make no claim of novelty or derivation of quantum theory.

## 1. Operational target and interfaces

Fix a finite resource specification \(C\). Include depth, accessible systems, references, spatial and time resolution, settings, preparation and readout, permissible laboratory interventions, randomness, abort conventions and allowed feedback. A tester \(T\) is a complete physical protocol in that class. Its settings may depend on its own earlier records. It has a declared finite output alphabet \(Z_T\), which can include the whole transcript, trial labels, loss, aborted runs and a final measurement on retained references. Use the same policy, clocks and initial conditions under the two hypotheses \(P,Q\). Define

\[
 D_C(P,Q)=\sup_{T\in C}\frac12\sum_{z\in Z_T}|P_T(z)-Q_T(z)|
         =\sup_{T\in C,E\subseteq Z_T}|P_T(E)-Q_T(E)|.
\]

This is a pseudometric on implementations, a metric on empirical classes for \(C\), and gives equal-prior optimal single-experiment distinguishing success \((1+D_C)/2\). The last equality uses the positive part of a signed probability difference. No hidden state or dynamics enters. On nested classes it is monotone. A complete bounded experiment can be one trial for this definition even if it internally contains many adaptive uses. Record postselection jointly with success. With a success event of probability at least \(p>0\) in both models, conditional TV is bounded by \(D_C/p\). For example, if the larger success mass is \(a\), the overlap of the normalized success distributions is at least their common submass divided by \(a\). The missing submass is at most TV. A rare branch may have order-one conditional error.

For a finite list this is testable by repeated whole trials. Continuous controls require either a declared discretization or a certified modulus in each model to extend a finite cover to the supremum. Infinite families and unbounded devices are not empirically certified by finitely many trials. For prediction at scale one needs a budget \(D_{C_j}\le\epsilon_j\) and costs for every intended resource class. A limit at fixed depth is insufficient.

**Three interface conventions.** Use the following explicitly when invoked below.

* A calibrated state port represents its retained systems, possibly including a classical history, by a density operator. Classical histories occupy orthogonal blocks with no cross terms. For Hermitian differences write \(e(X,Y)=\sup_{0\le E\le I}|\mathrm{Tr}\,E(X-Y)|\), the larger of the traces of the positive and negative parts. On equally normalized states this is \(T(X,Y)=\|X-Y\|_1/2\). Events after any calibrated quantum continuation are effects. Error statements in e on subnormalized states include their mass differences. Operational tomography, reference holding and consistent assignment of histories here are substantive hypotheses. Finite measurement menus may instead define a weaker seminorm, which cannot automatically be substituted into the quantum proofs.
* A **channel hypothesis** at a gate says that on the declared inputs, including every held reference R, its single response is a fixed completely positive trace-preserving map \(\Lambda\otimes\mathrm{id}_R\). The map may depend on an announced classical command and stage. It does not covertly change with the preparation, future commands, or retained environments. This is an effective interface model. Below I relax both the map and memory hypotheses. Isometric targets include unitary gates, pure preparations with padding, and explicitly retained measurement dilations. An arbitrary mixed instrument requires either its own validated dilation with the same accessible ports and downstream discard or a separate error bound. Data on its coarse outcomes alone do not certify that dilation.
* A **continuation** is specified separately from the operation at the port. Trusted processing may include arbitrary quantum storage, measurements and feedback. If two port states are close and all subsequent operations are common calibrated quantum maps, their complete transcript TV is bounded by T. For arbitrary operational continuations one must include those continuations in the tests defining equivalence, or budget an independent replacement error. Agreement only on a terminal menu is usually insufficient.

A useful precise bookkeeping rule avoids requiring the actual dynamics to contract distances. Construct hybrid protocols with an actual prefix, one questioned transition, and a common ideal suffix. At each prefix compare the distribution of the suffix on the actual outgoing port to the suffix on the model transition applied to the *same incoming port*. If the event discrepancy is bounded by \(b_i\), including residual influence outside the ports, then the complete TV budget is \(\sum_i b_i\). The same argument works for a common fitted channel model as suffix before comparing it to the ideal model. With classical histories the bound can be the actual prefix probability average over the histories at that stage. Replace a suffix only when it is a legitimate intervention or a well-defined model evaluation on assigned states. In particular, the hypotheses must provide a consistent state assignment to every prefix and include inaccessible correlations that can affect that substitution. This rule follows by subtraction of adjacent hybrid probabilities for each fixed event. The substantive work is to bound \(b_i\) from other tests. Sections 2–5 do this in different regimes.

## 2. A sharp finite-depth bound from two bases

Let \(V:\mathbb C^d\to\mathbb C^b\) be an isometry, \(b\ge d\ge2\). Use the normalized entangled vector \(\Phi=d^{-1/2}\sum_j|j,j\rangle\), the target vector \(u=(V\otimes I)\Phi\), and a normalized output \(\Omega\) of the device on this input. Define \(r=1-\langle u|\Omega|u\rangle\). For two mutually unbiased orthonormal bases \(Z,X\) (the coordinate and Fourier bases suffice) set
\[
 \Pi_B=\sum_{j}|Vb_j,\bar b_j\rangle\langle Vb_j,\bar b_j|,
 \quad q_B=1-\mathrm{Tr}(\Pi_B\Omega),\quad
 L=1-\mathrm{Tr}[(VV^\dagger\otimes I)\Omega].
\]
Complex conjugation uses the coordinates defining \(\Phi\). The tests of \(q_B\) and L can be performed by local readouts of the two halves. In the channel model \(q_B\) is exactly the average probability of failing a projection onto \(Vb_j\) after a uniform input \(b_j\). Similarly L is the mean probability of leaving the image of V. This follows by taking the matrix element on \(\bar b_j\) in the entangled input. Without the channel hypothesis, use joint readouts of the actual Bell output or separately verify that steering identification.

Each cross overlap of vectors defining the two projectors is \(1/d\), so \(\Pi_X\Pi_Z=\Pi_Z\Pi_X=|u\rangle\langle u|\). Their union subspace lies in \(VV^\dagger\otimes I\). Consequently
\[
 \max(q_X,q_Z)\le r \le q_X+q_Z-L.                 \tag{1}
\]
Count leakage only once. Thus one may estimate the right side as the sum of a failure on Z and a failure *inside* the image on X. Neither full process tomography nor successful postselection is needed.

### The recursion

At round i use one upper bound \(r_{ih}\) per possible classical command/history h, in the channel hypothesis, obtained by (1) or direct Bell testing. Define
\[
 s_i=\max_h d_{ih}(1-\sqrt{1-r_{ih}}),\quad
 c_i=1-\tfrac12 s_i,\quad \theta_i=\arccos c_i .
\]
Clip an estimated infidelity to \([0,1]\). If any \(s_i\ge1\) the upper bound on distance is one, so use \(0\le s_i\le1\) in the formulas. For each such s write \(c=1-s/2\), \(\theta=\arccos c\), \(z=\sin\theta\). On \([0,1]\) put
\[
 g_s(x)=\max\left\{0,\quad
 \begin{cases}
  c x-z\sqrt{1-x^2},&x\le c,\\
  2c x-1,&x\ge c .
 \end{cases}\right\}.                            \tag{2}
\]
The two values agree at the join. Start \(x_0=1\) for common preparations, or a lower bound on their root fidelity. Iterate \(x_i=g_{s_i}(x_{i-1})\). Then
\[
                    D_C\le \sqrt{1-x_m^2}.       \tag{3}
\]
The class may use arbitrary entangled inputs, arbitrary common quantum interleavings, retained histories, variable gates chosen by classical feedback, early termination padded by identities, and a final joint readout. Coherent control of a choice of gates is a *single different gate* requiring its own calibration. One cannot deduce its relative phase from isolated channel tests.

For fixed s and \(x_0=1\), (3) becomes
\[
 D_C\le\sin\!\left(\min\!\left\{\tfrac\pi2,\
       \arccos(1-s)+(m-1)\arccos(1-s/2)\right\}\right).
                                                        \tag{4}
\]
Indeed the first step has angle \(\arccos(1-s)\ge\theta\), and subsequent angles add \(\theta\) until clipping. With \(dr\ll1\), the first angle is approximately \(\sqrt{dr}\) and each further angle approximately \(\sqrt{dr/2}\). These approximations describe small angles. Equation (4) controls all depths. A simpler sufficient condition for error \(\epsilon\) is \(r\le\epsilon^2/(d m^2)\). The first-step distance squared \(2s-s^2\le dr=2s-s^2/d\), and the ordinary sum of the resulting one-step distance bounds suffices.

### Proof of (2)–(3)

Use root fidelity \(f(\rho,\sigma)=\|\sqrt\rho\sqrt\sigma\|_1\). For clarity, purifying each state by vectorizing its square root and varying an isometry on the purifying system gives maximum absolute overlap f by singular-value duality. Every purification has this form up to an isometry by Schmidt decomposition. A common channel can be applied by a common isometry in a larger space followed by discard, so f cannot decrease. Trace distance is at most \(\sqrt{1-f^2}\) by tracing down maximizing purifications and diagonalizing the difference of two pure states. Direct sums with classical masses \(p_h,q_h\) have f equal to \(\sum_h\sqrt{p_hq_h} f_h\), by blockwise square roots. These arguments also justify the pure-state and contraction facts used below.

Fix a command. Write \(K_j\) for Kraus operators, \(W=\sum_j K_j\otimes|j\rangle\) for the isometric extension. The normalized Choi overlap satisfies
\[
         1-r=d^{-2}\sum_j|\mathrm{Tr}(V^\dagger K_j)|^2.
\]
Choose a unit environment vector \(\xi\) aligned with this trace vector, so the contraction \(A=(V^\dagger\otimes\langle\xi|)W\) obeys \(\mathrm{Re\,Tr} A\ge d-s\). The target purification uses \(V\otimes|\xi\rangle\). For purifications v,w of the incoming states with real overlap \(x=f\), include all references and purifiers in R. The new root fidelity is at least the real part of
\(\langle v|(A\otimes I_R)|w\rangle=\mathrm{Tr}(A M)\),
where \(M=\mathrm{Tr}_R|w\rangle\langle v|\). We have \(\mathrm{Tr}M=x\) and \(\|M\|_1\le1\) by duality with contractions.

**Rank reduction.** For fixed real x the complex matrices \(M\) with trace x and trace norm at most one are convex combinations of rank-one norm-one matrices of trace x. For an interior norm point, move along a nonzero traceless line in both directions to reach two norm-boundary points. This needs \(d\ge2\). At a boundary point write a thin singular value decomposition \(U D B^\dagger\) of rank \(k\ge2\). There is a nonzero Hermitian H on that support with \(\mathrm{Tr} H=0\) and \(\mathrm{Tr}(U H B^\dagger)=0\), at most three real constraints on \(k^2\) real variables. H has both signs. Move in each direction from D until \(D+tH\) is singular positive semidefinite. Both endpoints have trace norm one, the same specified trace x and lower rank. Iteration proves the assertion. This step prevents an extra factor for arbitrarily large references.

Thus it suffices to lower-bound \(\mathrm{Re\,Tr}(AM)\) for \(M=|w_0\rangle\langle v_0|\) with unit vectors of overlap x. For \(t\ge x\), put \(y=\sqrt{1-x^2}\). In coordinates \(v_0=(1,0)\), \(w_0=(x,y)\) on their two-dimensional span (pad if necessary), the two singular values of \(tI-M\) on that plane have squared sum of values
\[
 (\sigma_1+\sigma_2)^2=(t-x)^2+y^2+t^2+2t(t-x)
                         =(2t-x)^2+y^2.
\]
All other singular values equal t. Duality now gives
\[
 \mathrm{Re\,Tr}(A M)
 \ge t(d-s)-\|tI-M\|_1
 = 2ct-\sqrt{(2t-x)^2+y^2}.                       \tag{5}
\]
For \(x\ge c\) use \(t=x\). For \(x<c\) and \(z>0\) take \(2t-x=cy/z\ge x\). This gives \(cx-zy\). At \(s=0\), use the limit \(t\to\infty\) or the fact that a contraction with real trace d equals I. Fidelity is nonnegative. This proves the one-step bound for any reference.

Before truncation, the first branch has second derivative \(z/(1-x^2)^{3/2}\) on the open interval and meets the straight branch with derivative \(2c\) when \(s>0\). The clipped function is convex, nondecreasing and zero at zero. For classical branches apply it to each \(f_h\), weighting by \(\sqrt{p_hq_h}\) and adding the unused weight at zero since the sum of weights is at most one. Jensen's inequality gives (2) at the overall incoming fidelity. One common s is valid because the trace lower bound in (5) holds branch by branch. Common interleavings cannot reduce fidelity. Induction and the final trace bound prove (3).

### Attainment and scope of sharpness

At an incoming pure pair \(v=(1,0)\), \(w=(x,y)\), keep V the standard inclusion. Specify a real contraction A on this plane, identity elsewhere. Its deficiency \(I-A^\dagger A\) has rank at most one in the constructions below. Append one row with that Gram matrix to obtain an isometry W into dimension \(d+1\). Then \(V^\dagger W=A\), and \(r=1-(\mathrm{Tr} A/d)^2\).

* For \(x\le c\), use a rotation by \(\theta\). Its action increases the angle between the two hypotheses by \(\theta\).
* For \(x\ge c\), write \(\alpha=\arccos x\), take \(a=2c/x-1\in[0,1]\) and use \(A=R_\alpha\,\mathrm{diag}(a,1)\), where \(R_\alpha\) is a rotation. Its trace on the plane is \(x(1+a)=2c\). The resulting overlap is \(a x^2-y^2=2cx-1\).

If the prescribed formula is negative, reduce s continuously until the overlap is zero. This respects an upper budget. Once orthogonal, the outputs can be kept orthogonal. Between uses a common trusted operation can map the span of the two known possible pure vectors to the next coordinate plane preserving both vectors' Gram matrix, and discard unused dimensions. It does not need to know which hypothesis holds. Final pure-state discrimination attains (3). Thus (2) is sharp for the scalar Bell budgets, with possibly distinct errors at different rounds. It is not a claim about the repeated use of a specified immutable imperfect gate or about a budget constrained to equal output and input dimension.

For (4), a tilt of the first column into a spare level with cosine \(1-s\) suffices on the first call. Later rotations are unitarily diagonalizable into opposite phases \(e^{\pm i\theta}\) on two columns. Choose interleavings in the corresponding coordinates. For the tilt, \(q_Z=L\), \(q_X=r\). For the phases, \(q_Z=L=0\), \(q_X=r\). Thus (1) itself can be exact through the homogeneous construction, including a smaller final rotation. In the square unitary class, repeating just the opposite phases on an equal superposition gives distance \(|\sin(m\theta)|\) with \(r=1-[1-2(1-\cos\theta)/d]^2\). This already forces the depth and dimension dependence in the small-error regime. For a unitary relative gate with \(s\le1\), rotate the overall phase to make its trace real positive. If two eigenphases have separation \(\Delta\in[0,\pi]\), their cosines sum to at most \(2\cos(\Delta/2)\) and at least \(2-s\). Each phase lies in the closed right half-plane since the total cosine deficit is at most one. Hence all phases lie in an arc of width at most \(2\theta\). The relative expectation on any purification is a convex combination in this arc and has modulus at least c. By the triangle inequality for angles between unit rays (decompose perpendicular to the middle ray), root fidelity angle increases by at most \(\theta\). This last bound extends to mixed inputs by purifying, and to classical branches by convexity of the clipped first branch \(cx-z\sqrt{1-x^2}\) on the whole interval. For square unitaries the optimal bound becomes \(\sin(\min\{\pi/2,\sum_i\theta_i\})\).

## 3. A steering route without a channel assumption on the response

Here the disputed response may be nonlinear or depend on preparation details. Keep the calibrated state ports for the named experiments. Compare a reachable incoming state \(\rho_{AR}\) and an actual outgoing state \(\sigma_{BR}\), including any private retained reference. Use a fresh Bell run giving a fixed normalized state \(\Omega_{BJ}\), with J the retained d-dimensional partner. In this section a fresh run can also mean a matched contextual run at the same history, provided its calibration budget is justified. No balance assumption on \(\Omega_J\) is initially needed.

### Tests and costs

There is a completely positive filter \(F:J\to R\) with success mass \(p=1/k\), where \(k=d\|\rho_A\|_\infty\in[1,d]\), such that
\[
           (\mathrm{id}\otimes F)(|\Phi\rangle\langle\Phi|)=p\rho .
\]
Indeed purify \(\rho\) by \(|v\rangle=\sum_i |i\rangle|v_i\rangle_{RE}\), and take \(K:J\to RE\) given by \(K|i\rangle=\sqrt d\,|v_i\rangle\). Then \(K^\dagger K=d\rho_A^T\), and \(F(Y)=\mathrm{Tr}_E(K Y K^\dagger)/k\) is trace nonincreasing. This gives a physical success branch of a reference-side instrument with an explicit extension cost. The filter and state assignment themselves require calibration. E can have dimension at most \(d\dim R\) by diagonalizing \(\rho\). No unobservable microscopic purification is presumed.

The two distinct comparisons are as follows.

* Prepare by the successful filter before the disputed gate and denote its conditional output by \(\sigma_{\rm pre}\). Budget \(T(\sigma,\sigma_{\rm pre})\le\eta\). This is a preparation equivalence and renewal test, with all records retained as relevant. It may include separate errors for replacing a used apparatus by a fresh one and for realizing the same state by a different route. If no such replacement is warranted, the premise fails.
* Compare that branch to applying the filter after the disputed gate on the Bell run. Budget
\[
 e(p\sigma_{\rm pre},(\mathrm{id}\otimes F)\Omega)\le\tau .
\]
This is empirical commutation of two interventions on the joint success event. It tests more than the absence of faster-than-light signals in individual marginals. If the measured success mass in the first run differs from p, add its absolute discrepancy to \(\tau\). Errors in reference operations also belong in this budget.

Write \(r=1-\langle u|\Omega|u\rangle\) as before and \(S=(V\otimes I)\rho(V^\dagger\otimes I)\). Then
\[
                 T(\sigma,S)\le \eta+k\tau+\sqrt{k r}.          \tag{6}
\]
The \(k\tau\) term converts the discrepancy on the joint success event to a conditional one. For a pure unentangled input \(p=1/d\). A discrepancy confined to changing the output arbitrarily on that success branch can use joint error \(1/d\) and give conditional distance one. For the maximally entangled local marginal \(k=1\). The tilt example in section 2 approaches equality in the last term as \(r\to0\) at fixed d on the exceptional input.

### Proof including a possible unbalanced marginal

Define \(Q=I_B\otimes K\), \(|w\rangle=Q|u\rangle\), \(X'=Q\Omega Q^\dagger\), \(X=\mathrm{Tr}_E X'\), \(t=\mathrm{Tr}X\). The vector w is a unit purification of S. By the two comparisons, \(e(\sigma,X)\le\eta+k\tau\). The leakage
\[
 \ell=\mathrm{Tr}[(I-|w\rangle\langle w|)X']\le k r
\]
because \((I-|w\rangle\langle w|)Q\) kills u and has squared norm at most k. If \(t>0\), \(T(X/t,S)\le\sqrt{\ell/t}\) by tracing out E and the pure-state fidelity bound.

For \(t\le1\) optimize the signed difference \(\sigma-S\) over effects. In that orientation \(X-S\le X-tS\), giving an additional term at most \(\sqrt{t\ell}\), zero if \(t=0\). For \(t\ge1\) instead optimize \(S-\sigma\), using \(S-X\le S-X/t\) to pay at most \(\sqrt{\ell/t}\). Normalization of \(\sigma,S\) allows either orientation. This proves (6) without separately charging for marginal imbalance or normalizing a rare actual output by an unknown probability.

An alternative requires fewer effects but gives a square-root penalty on the commutator. Suppose retaining the purifying E through the gate and then discarding it reproduces the actual port up to \(\eta\), including the preparation substitution. Compare only the single joint event “filter succeeds and the output on BRE rejects w”. Its post-filter probability is at most \(p\ell\le r\). If the pre-filter event differs by at most \(\tau\), its conditional rejection probability is at most \(k(r+\tau)\). Therefore the outgoing trace distance is at most \(\eta+\sqrt{k(r+\tau)}\). This concerns one statistic per specified filter, with a possibly costly joint projector. It does not infer equivalence under discarding a purifier from tests on visible marginals.

### Extracting a fitted channel when useful

If \(\Omega_J=I/d\), the map
\[
 \Gamma(Y)=d\,\mathrm{Tr}_J[(I_B\otimes Y^T)\Omega]
\]
is a channel. To see this, write \(\Omega=\sum_j|a_j\rangle\langle a_j|\) and reshape \(a_j=(K_j\otimes I)\Phi\). The formula becomes \(\Gamma(Y)=\sum_j K_j Y K_j^\dagger\) with \(\sum K_j^\dagger K_j=d\Omega_J^T=I\). Direct expansion gives \(X=(\Gamma\otimes\mathrm{id}_R)\rho\). Thus the two comparisons show an error of at most \(\eta+k\tau\) relative to this fixed, fitted channel. Use section 1 to replace actual gates with these fitted channels on reachable inputs, then apply (2) to the calibrated channels. The resulting bound is (3) plus the sum of the comparison costs, clipped at one. No linear extension of the actual response is taken for granted.

For approximate balance write \(\Delta=\|d\Omega_J^T-I\|_\infty<1\). In the same reshaping put \(W=\sum_j K_j\otimes|j\rangle\). The isometry \(\widetilde W=W(W^\dagger W)^{-1/2}\) differs from W in operator norm by at most
\(\kappa=\Delta/(1+\sqrt{1-\Delta})\), using its singular values. For any input with reference, the corresponding possibly unnormalized output X and the normalized fitted output differ in e by at most \((1+\sqrt{1+\Delta})\kappa\). Purify the input, subtract the two rank-one operators before discard and bound the expectation difference of any effect by the sum of vector lengths times their difference norm. For the Bell input the length of the component orthogonal to u on the visible systems increases by at most \(\kappa\), so the fitted channel has \(\tilde r\le\min\{1,(\sqrt r+\kappa)^2\}\). Use this updated r and add the per-step fitting cost just proved. Balance needs its own precision budget. For example, applying the unnormalized comparison to all pure local inputs bounds \(\Delta\le d\sup\tau\) by comparing the total success masses. In a finite experiment a net or tomography is needed for that spectral assertion.

These comparisons constrain how a device interacts with a distant, retained system. They are neither inferred from (1) nor automatically a small experimental menu. They separate a test of context and isolation, independent of the target transformation, from the inexpensive calibration of the target itself. The next route replaces the filter family by finite local probes plus a different empirical closure condition.

## 4. Finite probes and mixture consistency

Fix an input port A of dimension d and an arbitrary reference R. Let \(\mathcal P\) be the \(d+4\binom d2\) pure projectors onto the coordinate basis and \((|i\rangle+\zeta |j\rangle)/\sqrt2\) for \(i<j\), \(\zeta\in\{1,-1,i,-i\}\). Every joint state has an exact signed decomposition
\[
 \rho_{AR}=\sum_a u_a P_a\otimes\sigma_a,\qquad
 \sum_a u_a=1,\quad W_*=\sum_a |u_a|\le 2d-1 ,             \tag{7}
\]
with real coefficients, \(P_a\in\mathcal P\), and reference states \(\sigma_a\). There is no dependence on \(\dim R\) in this norm price if arbitrary local reference states are available.

To prove (7), take blocks \(M_{ij}\) on R and \(p_i=\mathrm{Tr}M_{ii}\). A purification shows \(\|M_{ij}\|_1\le\sqrt{p_i p_j}\) by partial trace of a rank-one cross term and contraction duality. The diagonal blocks have total weight one. Write \(M_{ij}=H+iJ\) for its Hermitian real and imaginary parts. The pair of off-diagonal blocks is
\[
 (|i\rangle\langle j|+|j\rangle\langle i|)\otimes H
 -(-i|i\rangle\langle j|+i|j\rangle\langle i|)\otimes J .
\]
Each first factor is a difference of two listed projectors. Decompose H,J into their positive and negative parts and normalize each nonzero part. The pair costs at most \(4\sqrt{p_i p_j}\). Summing gives \(1+2[(\sum_i\sqrt{p_i})^2-1]\le2d-1\). At a maximally entangled state, every product state's overlap with that projector is at most \(1/d\), so the positive mass must be at least d, forcing \(W_*\ge2d-1\). This constant for signed product reconstruction is exact. If a finite reference menu is needed at dimension D, applying the same construction on R with a trivial spectator gives the valid bound \((2d-1)(2D-1)\) and two finite menus.

Now fix any actual reachable preparation of \(\rho\), and a linear quantum prediction G for the output, including the reference. No linearity of the actual responses is required. Let \(\sigma\) denote the actual output and \(Y_a\) those from specified product probes. Assume \(T(Y_a,G(P_a\otimes\sigma_a))\le\delta_a\). For a pure isometric target and pure product probes a projection test with rejection at most \(b_a\) suffices with \(\delta_a=\sqrt{b_a}\). If only the active system is tested, one additionally needs a spectator and independent product preparation bound
\(T(Y_a,Y^A_a\otimes\sigma_a)\le\zeta_a\).
Then \(\delta_a\le\sqrt{b_a}+\zeta_a\) with \(b_a\) the active rejection. For mixed probes use an explicit mixture or tomography.

Set \(t=(1+W_*)/2\). Compare the following two normalized randomized preparations followed by the actual gate, suppressing the private mixture label.

* On the first side use the reachable preparation with weight \(1/t\), and the negative-coefficient probes with weights \(|u_a|/t\).
* On the second side use the positive-coefficient probes with weights \(u_a/t\).

Their ideal input states agree exactly. Budget \(\mu\) for empirical indistinguishability of their outputs. This is a separate equivalence condition. Randomized execution must actually give the indicated mixtures of the individual responses. It suffices to add to \(\mu\) the two deviations from those mixtures if imperfect. For instance a label leak or a different correlated reset makes these deviations relevant. Multiplying the comparison by t yields
\[
 T(\sigma,G(\rho))\le t\mu+\sum_a |u_a|\delta_a
                  \le d\mu+(2d-1)\sup_a\delta_a.               \tag{8}
\]
For the two-finite-menu variant use its larger \(W_*\) in the first expression. The only signed subtraction in this argument takes place in the analysis. The laboratory mixtures are positive.

Equation (8) can be applied at every reachable cut, including to a distribution of earlier classical outcomes block by block. A finite list of tested equivalences establishes a finite domain. Extending it to all reachable preparations needs a uniform equivalence postulate, an explicit finite list of reachable cases, or additional continuity and net guarantees. In particular (8) does not allow an untested arbitrary state-dependent response to be extrapolated from a finite list.

An obstruction to reference-free testing even for exact affine channels is
\[
        \Lambda_\pm(Y)=(\mathrm{Tr}(Y)I\pm Y^T)/(d\pm1).
\]
The normalized Choi operators are \((I\pm\mathrm{Swap})/[d(d\pm1)]\), positive with balanced marginals, supported on orthogonal subspaces. Entangled discrimination is perfect. For a pure unassisted input the trace distance is \(2/(d+1)\) by diagonalization along its conjugate, and mixtures cannot improve it. This exhibits the order-d price for general channel comparisons using only unassisted error. It does not show that this price is sharp for an isometric target and survival tests, where section 2 gives a stronger result.

## 5. Blank records, recovery and memory

### A joint blank bound

Let B be a record with specified pure blank \(|0\rangle\) and let H include all other systems that can later matter. On a joint quantum state \(\omega_{BH}\), suppose the blank check rejects with probability \(u=1-\langle0|\omega_B|0\rangle\). Then
\[
 T(\omega_{BH},|0\rangle\langle0|\otimes\omega_H)
             \le B(u):=\tfrac12(u+\sqrt{4u-3u^2}).             \tag{9}
\]
Purify the remainder as needed. The pure vector is \(\sqrt{1-u}|0,a\rangle+\sqrt u\,|b\rangle\), where b has record support orthogonal to the blank. Subtract the proposed product. After cancellation, one term is a two-dimensional matrix with diagonal \(0,u\) and off-diagonal \(\sqrt{u(1-u)}\). Its trace norm is \(\sqrt{4u-3u^2}\). The other term is minus u times a normalized product with blank B. Its trace norm is u. Apply the triangle inequality and discard the purifying systems. Endpoint cases follow directly. Equality holds for \(\sqrt{1-u}|00\rangle+\sqrt u\,|11\rangle\) since the negative product remainder then lies in an orthogonal subspace. The marginal T error in this example is only u. A marginal error of order u can thus give a joint error of order \(\sqrt u\). For an already classical record the two blocks do not interfere, and the same product replacement costs exactly u by summing the two block norms.

A reset check on a pure blank can therefore control joint correlations of the *checked* register. It need not control an unchecked device reservoir. With a mixed target even exact return of the marginal fails to certify independence. Two uniform bits that are equal and two uniform bits that are opposite have identical one-bit marginals and joint TV one. With a d-valued record, copying a uniform reference has distance \(1-1/d\) from the product despite perfect marginal agreement.

### What recoverability says about a surviving record

First, an operational data-processing observation uses no quantum structure. Suppose two perfectly distinguishable input preparations are recovered to within \(\gamma\) each, using only a reset port whose two outputs are each within b of the same blank. If the output distance controls all continuations including this recovery and the final distinguishing test, then \(1-2\gamma\le2b\). For a reversible implementation with an additional retained H and quantum blank failures at most u, (9) instead implies
\[
 T(\omega_H^{(0)},\omega_H^{(1)})\ge 1-2\gamma-2 B(u).
\]
Here \(B(u)\) is nondecreasing on \([0,1]\). Thus in the latter case a nearly perfect reversible reset can merely have transferred information into H. A swap with a fresh register is the exact example. Nothing here imposes reversibility on the world.

There is also a sharp restriction in the opposite direction. Suppose the joint output of an encoding and a calibrated recovery, including a surviving record E, is described by a channel. E is isolated from the recovery. The target of the recovered channel is the identity on dimension d. Let r be its Bell infidelity and \(s=d(1-\sqrt{1-r})\le1\). For any two orthogonal input pure states with residual record states \(\zeta_0,\zeta_1\),
\[
 T(\zeta_0,\zeta_1)\le
       \sin\!\left(\min\{\pi/2,\,2\arccos(1-s/2)\}\right).      \tag{10}
\]
One can also use just the two-dimensional subspace Bell test with its own d set to two and its own r. Isolation is essential. A record used and uncomputed by the recovery is not a surviving record.

For a proof take an isometric dilation of the complete recovered operation, including E among its environment systems. Extend the orthogonal pair to a basis. Write \(a_i=(\langle i|\otimes I)W|i\rangle\) for the correctly recovered environment amplitude. Each norm is at most one. The Bell condition says \(\|\sum_i a_i\|=d-s\). Hence \(\|a_0+a_1\|\ge 2-s\), giving
\[
       \mathrm{Re}\langle a_0|a_1\rangle\ge1-2s+s^2/2 .
\]
The full environment state on input i contains \(|a_i\rangle\langle a_i|\) as a positive summand after tracing the recovered output. Purify the two remainders on distinct orthogonal flag spaces while using a common flag for these two summands. Their root fidelity is at least \(|\langle a_0|a_1\rangle|\). Tracing down to E cannot lower it. The positive part of the real lower bound and the fidelity-to-distance inequality give (10).

For equality up to clipping, let the isometry send \(|j\rangle\) to \(|j\rangle|e_j\rangle\) with \(e_0=c e+z f,\ e_1=c e-z f\), and all other \(e_j=e\), for orthonormal e,f and \(c=1-s/2,\ z=\sqrt{1-c^2}\). Use identity recovery. The root Bell overlap is \(1-s/d\). The residual pair distance is \(2cz\). Once \(c\le1/\sqrt2\) for the allowed budget, use \(c=1/\sqrt2\) for perfect record distinguishability. For d equal to two the small-error bound is \(2\sqrt{r(1-r)}\). Exact recovery of only the two classical basis values permits perfectly copied records. Superposition tests do real work.

A stronger type of reset statement concerns the entire complement of a recovered gate. With the aligned environment vector of section 2, for every input including references,
\[
 \mathrm{Re}\langle \psi|(A\otimes I)|\psi\rangle\ge 1-s
\]
since \(I-\mathrm{Re}\,A\) is positive with trace at most s. Thus the dilated recovered output is within \(\sqrt{2s-s^2}\) of the ideal output tensor a fixed environment vector for every pure input, and likewise for mixtures. Its complement is correspondingly close to independent of retained references. This comparison concerns the dilation with the specified fresh environment. It does not show that the environment is physically restored to its initial state or safe on the next call.

### When renewal licenses using clean calibrations

Consider a quantum implementation with accessible input and spectator AR, and an internally reused E. Suppose all other influences are screened off and the next transition is a common channel of these systems. Its clean calibration uses a fixed \(\beta_E\). At every actual prefix let
\[
       T(\omega_{ARE},\omega_{AR}\otimes\beta_E)\le\nu_i .
\]
Then the outgoing assigned state is within \(\nu_i\) of the clean channel on that incoming state, by data processing. If \(\beta_E\) is pure and the full E is checked, one may take \(\nu_i=B(u_i)\) by (9). This is a sufficient mechanism for the substitution in section 1. It yields (3) plus \(\sum_i\nu_i\), with any preparation, readout and other substitution errors added separately. Hidden E may be inaccessible to direct tests. An alternative is to compare the same prefix and port to a physically fresh device under a stated menu of future distinguishing operations. Validity extends only to the tested or independently controlled menu. In particular, repeatedly observing a blank pointer is not evidence that the full E meets the premise.

For arbitrary stochastic responses a different sufficient premise is actual regeneration with conditional probability at least \(1-b_i\) at each stage, independent of the intended clean response conditional on prior success. More precisely require a joint realization with the clean protocol in which, while still coupled, mismatch at i has conditional probability at most \(b_i\) and until the first mismatch the transcripts agree. The resulting discrepancy is at most \(1-\prod_i(1-b_i)\). A device independently emitting an irreversible error flag with probability \(b_i\) per stage saturates this against a never-flagging target. This is a classical coupling condition. Coherent errors generally do not admit it with the per-call Bell failure as \(b_i\), as the rotations show.

## 6. Specific failures of extrapolation

1. **Depth and memory.** A hidden counter can implement the target exactly on the first n uses after each genuine initialization, then invert a reported bit at use \(n+1\). Take the target to return a definite zero each time. The discrepancy is one on the longer protocol, although every earlier gated process, including every reference extension of it, is exact. A visible record can be freshly blank each time and called a reset without affecting that counter. Every fixed finite verification horizon admits this example. A memory can also emit uniformly random strings of given even parity versus given odd parity by choosing the first \(n-1\) bits fairly and the last accordingly. Every proper marginal agrees, whereas the complete transcripts have disjoint support.
2. **Adaptation.** A device first emits a uniform word w of length n on d letters. It later receives a challenge word b and returns a zero in the target. The alternative returns one exactly if \(b=w\). For any fixed challenge, including a randomized one independent of w, the complete distance is \(d^{-n}\). Feedback \(b=w\) gives distance one. Random testing with no feedback may entirely miss the reachable bad branch. For purely classical finite trees, dispatching all contingent choices from a preselected *policy* is fine, provided the policy space includes such strategies.
3. **Freedom of choices.** If an independent seed is required to choose a setting X and the relevant latent state is H, a classical sufficient budget is \(\mathrm{TV}(P_{XH},P_X P_H)\le a\) before the intervention. Any common continuation changes by at most a on average, and the conditional price at a setting x can be as high as order \(a/P_X(x)\) because the joint distance is the weighted mean of conditional distances. Take \(H=X\) a rare indicator of probability p. The joint distance is \(2p(1-p)\) while the rare conditional distance is \(1-p\). For feedback, fresh seeds need independence conditional on the available history. The chosen action itself can be highly correlated with that history. This premise excludes knowledge of future private tests and permits ordinary receipt of current commands. Independence from *unseen* variables is a design assumption unless an operational replacement test supplies a bound.
4. **Context leakage.** Even independently chosen basis probes can be spoiled if their basis flag reaches the gate. Dephase in the announced basis and all local survival checks pass. Acting in just one such basis on a coherent superposition can change its statistics by \(1-1/d\) in trace distance. Concealing a calibration flag and verifying preparation equivalence are different from testing control randomness. A controlled choice between I and \(-I\) gives a further warning. The individual channels coincide, but a coherent relative sign flips an interference result with certainty.
5. **Closure.** An output bit can have an ignored extra tag. Two preparations have identical statistics for all current bit readouts. Appending a permitted tag-to-bit transfer distinguishes them perfectly. In a general operational model, equivalence under a menu need not be preserved by adding an instrument, reference or future action. Even on a named continuous state space an arbitrary nonlinear response can agree at a finite set of preparations, mixtures and histories and switch to an orthogonal output at an untested point. Include that preparation as an explicit contextual label if necessary. This defeats an unrestricted finite-to-continuum inference. Exact mixture identities on a spanning frame plus the comparison for each new preparation, or certified regularity, change the premise.
6. **Empirical versus microscopic reversibility.** A process may store or lose an inaccessible preparation label while implementing the required operational channel perfectly. Conversely a perfectly invertible global permutation can leak the entire input to a reused hidden reservoir by swapping. Witnessing a reversed classical path, a blank output or a conserved gross variable says little about coherent recovery or independence of the next call.

## 7. Precision, experiment counts and resource accounting

For a finite menu of M complete testers with at most K outcomes, take N independent whole trials per tester and compare the empirical histograms to fixed predictions. For each event, the bounded Bernoulli mean deviates by more than h with probability at most \(2e^{-2Nh^2}\) (Hoeffding). Union over all subsets gives simultaneous TV error at most h at confidence \(1-\alpha\) if
\[
               N\ge [K\log2+\log(2M/\alpha)]/(2h^2).
\]
For two estimated models add their radii and allocate failure probability across them. A deterministic target discrepancy upper bound is the maximum measured TV plus that radius. A control net with guaranteed input-to-output moduli in both models adds the two covering errors. This method can be exponentially expensive in depth because K counts complete transcripts and M counts policies. It is a baseline for the meaning of testable.

In (1) choose uniformly between checking a Z failure and checking a nonleakage X failure. One Bernoulli trial has mean \(p_*=(q_Z+q_X-L)/2\). On zero failures in N independent trials a one-sided upper confidence bound is \(p_*\le1-\alpha^{1/N}\). Indeed a parameter above it passes all trials with probability below \(\alpha\). This bound describes the all-pass decision, with no confidence claim of zero error. Allocate \(\alpha\) across gate labels and contexts. To ensure the simple sufficient \(r\le\epsilon^2/(dm^2)\) it suffices on this outcome to take \(N\ge(2dm^2/\epsilon^2)\log(1/\alpha)\) per tested context. A calibrated systematic probability error b in that Bernoulli mean adds \(2b\) to the inferred infidelity bound. If failures occur use a one-sided binomial interval or an additive bounded-mean interval. Repeat-until-pass invalidates a fixed-N claim. The direct Bell test has no factor two.

This dependence has an obstruction for the stated binary calibration. For \(0<\epsilon<1/4\), choose the square opposite phases with \(\theta=\arcsin(2\epsilon)/m\). Their depth-m distance is \(2\epsilon\) and their single Bell failure is \(r=1-[1-2(1-\cos\theta)/d]^2\) of order \(\epsilon^2/(dm^2)\). The all-pass output is shared with the perfect calibration with probability \((1-r)^N\), or \((1-r/2)^N\) for the randomized checks. Any test accepting the flawless all-pass record with certainty requires \(N\ge\log(1/\alpha)/[-\log(1-r)]\) to reject this alternative with probability \(1-\alpha\) using direct Bell bits. This order lower bound concerns only the specified independent binary experiments. Coherent multi-use interrogation or auxiliary phase information is a different resource.

For e on a quantum port of dimension n, one explicit finite conversion uses the projectors in section 4 as effects. If every absolute probability discrepancy is at most h, each diagonal difference is at most h, and the real and imaginary parts of each off-diagonal entry have magnitude at most h by taking half differences of paired outcomes. Thus \(e\le\|X-Y\|_1\le\sqrt n\,\|X-Y\|_2\le n\sqrt{2n-1}\,h\), where the middle norm on the right is Hilbert–Schmidt. For equally normalized states halve this last bound. This loose conversion gives a concrete price for checking the steering and mixture comparisons with a finite effect menu. For joint success events sample the joint indicator, and retain the success denominator budget from (6). If effects are themselves uncalibrated, include an independent error budget or treat them as the operational menu and abandon any unsupported trace-norm conclusion.

All frequency statements above assume reproducible preparation of trials, including between entire test blocks. Memory inside a trial is explicitly allowed by the target metric. Memory between trials is a separate issue. If at trial j every conditional outcome law given the entire past is within \(b_j\) in TV of the intended fixed law, a sequential maximal coupling makes the joint sample law differ from the independent one by at most \(1-\prod_j(1-b_j)\). Confidence failure probabilities may increase by that much. If only a bounded martingale estimate of the average conditional mean is justified, an independent prediction for a next uncontrolled run does not follow. A device can simply switch behavior after the scheduled audits. A scaling claim must account for the physical cost of preparing references, shielding the seeds, checking renewal and implementing testers as well as counts of elementary gates.

## 8. Direct operational route using short diagnostic continuations

This route avoids even a density operator assignment on the actual side. It trades that assumption for repeatable diagnostics at reachable prefixes. Earlier sections yield cheaper tests under stronger structure.

At cut i and a complete actual classical prefix h, use \(q_i(h)\), a real column of conditional expectations of specified diagnostic continuations with scores in \([-1,1]\). Include the always-one score first. The diagnostics may be destructive. They need only work on separately repeated prefixes. Include all laboratory systems that can remain available. Require nonanticipation, so choosing a diagnostic instead of continuing does not change the past outcome law or the assigned diagnostic expectations for the same prefix. If preplanned policies affect earlier statistics, include their labels in h and verify the necessary substitutions. Fresh independent delayed routing is one operational design.

Only the prediction is represented by real linear transfers. Its initial coordinate vector is v. Command a at h with public outcome o acts on unnormalized vectors by a known matrix \(M_{h,a,o}\). The first resulting coordinate represents outcome mass. Include final readout commands in the tree. A permitted continuation and event at a cut have a linear prediction \(c^T v_{\rm cut}\), where c is obtained backwards by summing \(M_{h,a,o}^T c_o\) over children, starting with either zero or the first coordinate vector at leaves. Let \(K_i\) bound \(\|c\|_1\) for all allowed residual trees and events at cut i, computed from the model. A quantum example below bounds it independently of the number of branches.

Let p be the actual conditional law. For each allowed command estimate
\[
 b_{i,h,a}=\sum_o
  \|p(o\mid h,a)\,q_{i+1}(h,a,o)-M_{h,a,o}q_i(h)\|_\infty .
\]
The first term inside is a joint expectation of the indicator of o times the next diagnostic score. It is zero at an impossible branch and involves no division by the probability of o. For a fixed policy, the complete TV is bounded by
\[
 K_0\|q_0-v\|_\infty+
            \sum_{i=0}^{m-1} K_{i+1}\,
                    \mathbb E_{\rm actual} b_{i,h,a}.             \tag{11}
\]
Use a supremum or uniform per-stage budgets to cover a class. At each leaf the event prediction on the actual q is exact since its first coordinate equals one. At a parent, subtract its backward prediction on q from the actual event probability. The difference is the actual probability-weighted sum of child differences plus the sum of the child functionals applied to the displayed vector residuals. Bound each such product by the two dual norms. Induct backwards and add the initial mismatch. Classical policy randomization can be included in the history with its known routing law.

This method checks closure of measured features under each next action. It tests joint outcome and diagnostic scores. The number of prefixes can still be exponential. A finite collection of local calibrations replaces that cost only with an extra uniformity hypothesis. With an exploratory policy, averages under other policies require support and a likelihood-ratio bound on visitation. For common conditional response laws the ratio at a path is the product of the action-probability ratios, since response probabilities cancel. The word challenge in section 6 illustrates the worst case. If each q coordinate and each joint child score has error u, the error in the residual norm for outcome o is at most \((1+\|M_{h,a,o}\|_{\infty\to\infty})u\) by the matrix row-sum bound.

**Concrete conditioning price.** For a quantum predictive model on n retained qubits of dimension \(d=2^n\), take all \(d^2\) tensor Pauli expectations, identity first. One diagnostic measures each such observable. Unknown actual features need not form a positive state. In the model a subnormalized state Y has coordinates \(\mathrm{Tr}(P Y)\) and expansion \(Y=\sum_P P\,\mathrm{Tr}(P Y)/d\) by Pauli orthogonality. Instrument transfers have entries \(\mathrm{Tr}[P'\mathcal M_o(P)]/d\). Each adaptive event is represented by an effect \(0\le E\le I\) on all retained systems, hence \(c_P=\mathrm{Tr}(EP)/d\). With \(t=\mathrm{Tr}E/d\), \(\sum_P c_P^2=\mathrm{Tr}(E^2)/d\le t\). Consequently
\[
 \|c\|_1\le t+\sqrt{(d^2-1)t(1-t)}\le(1+d)/2 .
\]
The last inequality follows from Cauchy–Schwarz on the unit pair \(2t-1,\,2\sqrt{t(1-t)}\). Thus (11) has an explicit dimension price even though it imposes no quantum state hypothesis on actual prefixes. Retained references count in this d.

The order d is needed for these individual coordinate tolerances. Let \(U=(I+iX+iY+iZ)/2\), a unitary by Pauli anticommutation, and \(H=\mathrm{Re}(U^{\otimes n})-I/d\) with operator real part \((A+A^\dagger)/2\). Each nonidentity even-weight Pauli string has coefficient \(\pm1/d\), all others vanish. Hence \(\mathrm{Tr}H=0\), \(\|H\|_\infty\le1+1/d\), and
\[
 \mathrm{Tr}(H^2)/d=\big[(4^n+(-2)^n)/2-1\big]/d^2\ge3/8
 \qquad(n\ge2).
\]
The count follows by summing the even terms of \((1+3)^n\). The valid states \(I/d\) and \((I+\lambda H)/d\) for \(0<\lambda\le1/2\) differ on each Pauli expectation by at most \(\lambda/d\), yet a final effect distinguishes them at distance
\[
 \frac{\lambda}{2d}\|H\|_1
 \ \ge\ \frac{\lambda\,\mathrm{Tr}(H^2)}{2d\,\|H\|_\infty}
 \ \ge\ 3\lambda/20 .
\]
All subsequent model gates may be exact. This is a conditioning obstruction for this diagnostic menu. Different menus including the optimal effect need not have this price.

## 9. Verification limits and follow-up

**Exposure.** I have used the fixed B brief, my own prior mathematical knowledge, my own derivations, and local exact arithmetic in this directory. I received timing and sealing instructions only from the coordinator. I have not checked external literature, source material, original repository text or other investigators' work. All general proofs above are arguments on paper. The numerical controls check selected identities and examples.

**Precedents recalled for later verification.** Relevant families include operational equivalence and convex state-space reconstruction, quantum combs and strategy discrimination (Chiribella, D’Ariano and Perinotti, Gutoski and Watrous), Choi–Jamiołkowski representation, Stinespring dilation, Uhlmann fidelity and Fuchs–van de Graaf inequalities, Hofmann two-classical-fidelity gate tests, average versus worst-case gate-error bounds, relative fidelity in adaptive channel discrimination, unitary discrimination by phase arcs, information disturbance and continuity of Stinespring dilations (Kretschmann, Schlingemann and Werner), Werner–Holevo channels, robustness of entanglement for product decompositions, gentle measurement, trace-distance composability, predictive state representations and observable operator models. I have not checked priority, the coverage of particular theorems, or bibliographic details. The contraction bound and extremal examples especially merit direct comparison before attributing anything.

**Finite controls.** The predictions and two subsequent pre-test additions are preserved in PREDICT.md. The first script checks 2,006 rational angle pairs for the two-dimensional step witnesses, the dual equality including the limiting case convention, 893 clipping cases, the four-step radical example, and exact local test scores in three dimensions. It also checks special-case product weights, the symmetric and antisymmetric channel example and a marginal counterexample. The second checks blank-record discriminants, residual record overlaps, adaptive words and parity marginals. The third checks the Pauli coefficients for up to four qubits by integral Gaussian pairs. Read the saved outputs alongside the scripts. The scripts do not establish the induction for arbitrary feedback, properties of arbitrary high-dimensional matrices, physical accessibility, independence, or identification of operational states. No code controls were performed for general steering or the general mixture comparison. Those are analytic arguments.

**Confidence and next question.** I have high confidence in the conditional inequalities, the basic failure examples and the checked algebra. The exact recursion is the most consequential claim to subject to independent proof audit, especially the rank reduction, the classical history join and accessibility of the extra output. Its sharpness is for the specified budgets and resources. I have no evidence from this exercise that the required reset, access, intervention and independence hypotheses hold in any particular physical system. My first follow-up would ask which finite operational tests can bound the prefix dependence of diagnostic features in (11) with subexponential verification cost under a declared finite memory or mixing hypothesis. Without a structural restriction, the delayed switch and adaptive challenge block a general positive conclusion.
