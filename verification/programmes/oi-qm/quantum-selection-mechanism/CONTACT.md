# What one conserved contact would force

Principal conditional selection result of investigation C. This is the coordinating writer's formulation for review. The physical assumptions are statements about accessible carriers, calibration and their interactions. No state-space metric, complex number, quantum effect set, reversible gate, microscopic linearity or dimension three is postulated. **Completeness and composition assumptions enter before any geometry is derived.** They are large parts of the unresolved physical problem.

## Hypotheses

1. **Signals.** On one type of carrier, assume a finite-dimensional operational state space with **affine coordinates** given by independent event frequencies or their affine combinations. These suffice for the probabilities of *all* subsequent procedures. All finite private lotteries on single and joint preparations average the coordinates and every unnormalized branch probability. Probabilities conditioned on a successful outcome need not be affine. This identifies states operationally. That identification by itself does not prove any particular microscopic summary sufficient. Use the closed convex hull $K$ in the affine span, of dimension $d$, with a reproducible interior neutral setting at 0. Coordinates are bounded. There is one perfectly discriminable pair and its binary test, available on demand for exact pulses. Single-port effects with the unit span the affine dual, since otherwise an invisible direction through the interior would contradict separation. A finite spanning choice also bounds the joint coordinates via product probabilities.
2. **Independent ports.** Independent preparations and tests combine with product frequencies. Ordinary marginalization and no signalling to an untouched remote port hold. On every finite register, statistics of product tests determine the probabilities for all later procedures (local tomography). Thus two ports have coordinates $(1,a,b,T)$ with $T=ab^\top$ for independent inputs, and analogous tensors suffice on larger registers. Products span because the local affine hull is full. Including normalization, the mixture condition makes procedures linear on these coordinates. Assume independent circuits act by the product rule on independently prepared inputs, including when their outputs are later tested together. This extends a local operation by the identity on idle ports, by product spanning. Equality of idle marginals alone would not warrant this extension. Reachable states need only be dense in the closures used for bounds.
3. **Contact.** Two identical ports admit a repeatable stationary contact with duration $t\ge0$, identity at zero, semigroup composition without reset and finite right derivative at zero for the complete deterministic two-port transformation. Any residual memory accessible at a later contact must be included. The contact commutes with exchange and preserves the **sum of the entire marginal signal vectors**. For independent inputs let $J(a,b)$ be the initial current into the first. Require $J(a,0)=0$ for every $a$ and some nonzero current. For **one** probe $a_0$ the span of $J(a_0,b)$ as the partner varies has dimension $d-1$. No metric is involved in the rank test. If $d=3$ is independently known, the rank test is redundant as shown below.
4. **Supply and access.** Allow arbitrarily large finite supplies of fresh independent partners, contacts of selectable duration including arbitrarily short ones, switching, stable idle memory, routing, discarding and classical randomization. Pair contact and separate-port tests extend consistently to every finite register. Exact finite pulses use exact timing and isolated switches. For the general retrieval bound, the whole handoff, including jointly informative side records such as a mask and a masked transmission, is described by such finite registers and finite readable classical flags. Reading the flag and performing conditional tests must be possible, so parity equality includes equality of subnormalized blocks. A measurement may be arbitrarily complicated but its decisions must be well-defined effects on that state. There is no later word-dependent server. The query is fresh, and all trials count.

These are joint hypotheses. In particular conserving one charge or observing one skew current is far weaker than item 3.

## 1. Why the signal space becomes a ball

Separate affinity, conservation and exchange give $J(a,b)=-J(b,a)$. Neutral balance removes the single-input terms, leaving an alternating bilinear current $C(a,b)=C_b a$. In finite dimension the contact is $e^{tG}$ by differentiating the semigroup equation. Coupling for $h$ to fresh $b$ and discarding it acts locally as $a\mapsto a+h C_b a+O(h^2)$, uniformly on the compact body. Repeat $n$ times for $h=t/n$ to get $e^{tC_b}$ in closure, also in the presence of idle spectators by item 2. A small negative multiple of $b$ is available in the closed body by interiority. It supplies the inverse in closure by rescaling time. For a limiting partner approximate each fixed finite protocol first. This step uses growing supplies and control precision.

The resulting linear automorphisms have compact group closure since $K$ contains and is contained in balls of finite positive radii. Use the inverse of the positive area or volume moment $\int_K xx^\top dx$ for an invariant metric, since automorphisms have absolute determinant one. In orthonormal coordinates every $C_b$ is skew. Thus $F_{ijk}=\langle e_i,C(e_j,e_k)\rangle$ is totally alternating. This requires $d\ge3$.

At $a_0$ the rank assumption gives the whole tangent space to its sphere. Compose the corresponding one-parameter flows with independent small parameters. Their derivative spans the tangent space, giving an open patch of the orbit. The compact group orbit is open by translation and closed by compactness. Hence it covers the connected sphere. By linearity the action is transitive on each sphere, so $K$ is a ball. Scale its radius to one. Also $d-1$ is even by skew rank. A nonzero alternating three-form in dimension three already gives rank two at any nonzero probe. The one calibrated test is affine and takes values 0 and 1 on the ball. Consequently it distinguishes antipodes and all tests $(1+u\cdot a)/2$ for unit $u$ are available in closure.

## 2. Why joint probabilities force three dimensions

Extend the contraction to $C(T)_i=\sum_{jk}F_{ijk}T_{jk}$. Its adjoint for the ordinary tensor inner product is $C^*v=C_v$ as a matrix. By spanning,

$$
 \dot a=C(T),\qquad\dot b=-C(T),\qquad
 \dot T=H+L(a)+M(b)+D(T).
$$

Start with a product of unit vectors. The first-port outcome opposite $a$ has probability and first derivative zero, by skewness. Each joint suboutcome with any second test has nonnegative right derivative and they sum to zero, so every derivative vanishes. Interchange the ports too. This gives $\dot T^\top a=-C(a,b)$ and $\dot T b=C(a,b)$. Substituting the four independent signs of $a,b$ isolates the separate sign parities. The constant matrix must kill every unit vector. The two linear terms act as $L(a)b=C(a,b)$ and $M(b)^\top a=-C(a,b)$, hence $H=0$, $L(a)=-C_a$, $M(b)=C_b$. The residual satisfies

$$
 D(ab^\top)^\top a=D(ab^\top)b=0 .
$$

By homogeneity and polarization $D_{ij,kl}$ is antisymmetric in $i,k$ and separately in $j,l$. It is therefore self-adjoint under exchange of the index pairs, with zero trace.

The entire generator has zero trace. Its exponential preserves volume on the normalized affine span. The compact convex joint body has interior by product spanning. Its image under the forward map is contained in it and has equal volume, hence equals it. **Reversibility follows at this stage**, although physical implementation of the inverse still needs examination.

Use the covariance of uniform volume on the joint body. It is positive definite and invariant under the contact and the independent rotations generated in §1. The local representation is irreducible by transitivity, has no invariant vector and has scalar commutant. Indeed the symmetric part of a commuting operator has invariant eigenspaces, and the skew part has invariant nonzero kernel in odd dimension. The covariance has zero cross blocks between $a,b,T$ (average over a port appearing only on one side), and tensor block $\gamma I$ by applying this scalar commutant to each factor separately. Differentiating invariance of that block gives $0=\gamma(D+D^\top)$. Hence $D=0$.

Set $R=CC^*$. For the outcome opposite $a$ and the second test along any unit $u$, differentiate $4p=1-a\cdot a(t)+u\cdot b(t)-a^\top T(t)u$ twice at the product. Now $\dot T=C^*(b-a)$, so $\ddot T=-2C^*C(T)$. Thus

$$
 4p''(0)=\alpha+u\cdot\beta,\qquad
 \alpha=a^\top R(a-b),\qquad
 \beta=R(a-b)-2C_a^2 b.
$$

Since $p(0)=p'(0)=0$, positivity gives $\alpha\ge|\beta|$. Nonnegative $\alpha$ for every unit $b$ implies $a^\top Ra\ge|Ra|$, so every unit $a$ is an eigenvector, and $R=\lambda I$ with $\lambda>0$. If $b\perp a$, the component of $\beta$ along $a$ already equals $\alpha=\lambda$. Its transverse part must vanish. Therefore $C_a^2 b=-\lambda b/2$ on $a^\perp$. Since $C_a a=0$,

$$
 \lambda=\|C^*a\|^2=\operatorname{tr}(C_a^\top C_a)=(d-1)\lambda/2,\qquad d=3.
$$

A skew product on seven coordinates can have full transverse rank. It cannot pass this second-order joint positivity test. This is a statement about contact and joint probabilities under these premises, with no general exclusion of seven-dimensional signal spaces.

## 3. What acts on extended systems

Introduce Pauli coordinates **now** as a basis for real signal tensors. Choose orientation and rate $\kappa>0$ so that $C(a,b)=-\kappa a\times b$. A single slot corresponds to $(I+a\cdot\sigma)/2$ and a joint state to the Hermitian expansion in Pauli products with the measured moment coefficients divided by $2^n$. Positivity on registers remains to be established.

The swap $S=(I\otimes I+\sum_i\sigma_i\otimes\sigma_i)/2$ obeys $S^2=I$. Using $\sigma_j\sigma_k=\delta_{jk}I+i\sum_l\varepsilon_{jkl}\sigma_l$, the commutator $-i\kappa[S,\rho]$ on products gives marginal derivatives $C(a,b),-C(a,b)$ and tensor derivative $C^*(b-a)$. Products span, so the contact is conjugation by

$$
 U_\theta=\cos\theta\,I-i\sin\theta\,S,\qquad \theta=\kappa t.
$$

A positive duration for angle $-\theta\bmod\pi$ realizes its inverse on states. Conversely ordinary matrix states with this contact supply a consistent example of the hypotheses. This mathematical existence check does not demonstrate autonomous manufacture.

In closure the local skew generators give all single-site conjugations. The two-site interaction, ignoring a scalar, is proportional to $XX+YY+ZZ$. Conjugating by a local half turn about $X$ and adding isolates $XX$. Arbitrary two-site letters follow by local conjugation. Sums and Lie brackets are implemented in closure by product and small group-commutator limits. Commuting a Pauli string with a pair sharing just one site with a different nonidentity letter generates the string extended by one site up to a nonzero scalar and a changed letter at the overlap. Induction gives every traceless skew-Hermitian direction and hence all unitary conjugations in closure.

A sharp product outcome is a rank-one projector. Its orbit tests all rank-one projectors, forcing positivity of every represented joint state. The orbit of a calibrated pure product and convex mixing conversely generate all density matrices in closure. Every further binary decision is affine on the whole body, hence an effect $0\le E\le I$ by testing on pure states. This is an upper restriction on all allowed readers. The construction reaches conjugations in closure. It gives no fixed apparatus-size guarantee for arbitrary operations or proof that every instrument is supplied exactly.

## 4. One contact does both jobs

Encode two independent fair bits. A later independent fair query requests one. Write $q=(1+1/\sqrt2)/2$. Hand over the full state including any accessible ancillary record. Parity hiding makes the even pair $\tau\pm A$ and the odd pair $\tau\pm B$ with common center, by product tomography. Invert on the support of $\tau$. Positivity implies $A=\sqrt{\tau}D\sqrt{\tau}$ with $-I\le D\le I$, and likewise for $B$. For binary decision observables $M,N$ with spectrum in $[-1,1]$, the success probability is

$$
 p=\tfrac12+\tfrac18\operatorname{tr}[A(M+N)+B(M-N)].
$$

By Hilbert–Schmidt Cauchy–Schwarz $|\operatorname{tr}(AH)|\le\sqrt{\operatorname{tr}(\tau D^2)\operatorname{tr}(\tau H^2)}\le\sqrt{\operatorname{tr}(\tau H^2)}$. The two roots sum to at most $2\sqrt2$ since $(M+N)^2+(M-N)^2\le4I$. This proves the sharp bound $q$ on all covered finite registers, including finite classical direct sums. More independent equipment does not help as long as its ultimate decision is still an effect on the handed-over state. Additional word-dependent resources must be counted and retested.

**Exact finite attainment.** Independently initialize two slots using the calibrated pair, labeled 0 and 1. Start with $|10\rangle$. The contact takes it to $\cos\theta\,|10\rangle-i\sin\theta\,|01\rangle$. For words 00, 01, 10, 11 use angles $(1,7,3,5)\pi/8$ in that order. Pad with isolation to a common delivery time and deliver both slots, with no accessible switch, timing, setup or discarded-controller trace carrying extra word information. Each parity pair is orthogonal in the same plane and averages to half its projector. To retrieve the first bit read the first slot. For the second pulse by $3\pi/4$ before reading. An excitation means answer zero. The two contrasts are $\cos 2\theta$ and $\sin 2\theta$, giving all eight successes $q$ without postselection. The maximum contact and padding time is $13\pi/(8\kappa)$ excluding transport, query and readout. Total angle error $e$ changes a given probability by at most $|e|$. Hiding itself requires a separate error analysis. Exact attainment uses a two-slot encoding. A single bare carrier needs additional directional supply for exact attainment.

**Intermediate exchange.** A $\pi/4$ pulse splits equally. Another $\pi/4$ exchanges with certainty, whereas $3\pi/4$ returns with certainty. A private coin toss between the two localized alternatives leaves both continuations equiprobable. These controls use the identical contact and detector as the bit score.

**Independent prediction.** Initial currents measured in arbitrary coordinates on a spanning family specify the matrices $C_a$. Compute $Q(a,b)=-\operatorname{tr}(C_a C_b)/2$. This basis-independent form must be positive definite and equal to $\kappa^2 a\cdot b$ in unit-ball coordinates. Test transfer starting from **opposite** inputs $(a_+,-a_+)$. The measured $Q(a_+,a_+)$ must equal half the initial second derivative of transfer probability and fixes the entire predicted curve $\sin^2(\sqrt{Q(a_+,a_+)}\,t)$. The repeated argument in the quadratic form calibrates the rate. Identical inputs would show no transfer fringe. The prediction is independent of fitting a fringe. Empirical checks can falsify these conditions. No finite list certifies completeness of the physical port description.

## 5. What could evade it?

* Replace ideal exchange by the same contact plus Poisson swaps at rate $r>0$. Exchange symmetry and conserved marginal sums survive. The contrast becomes $e^{-2rt}\cos(2\kappa t)$, and the longitudinal current $r(b-a)$ violates neutrality and modifies the rank. The information optimum on matrix states with the requisite preparations remains unchanged. Entropy-producing contacts are a real alternative.
* Allow a classical flag selecting either this active carrier or a square with two independently bounded coordinates and consuming affine reads. Use joint quantum states on active slots times independent square states elsewhere, their convex hull and direct sums over flags. Product tests span. Contact acts only on active pairs. The full marginal signal including sector weights is conserved, a centered interior mixture is neutral and the original current survives. But the state dimension is six and current rank at most two. Four square corners hide parity and yield perfect retrieval. The original contact supplies no upper bound on this extra sector. Conversely three-level complex matrix systems with partial swap have extra commuting directions and fail the rank condition while supporting both benchmarks inside a two-level subspace. Rank is sufficient in the package, not individually necessary for those two benchmarks.
* An extra preparation record, hidden collective coordinate, or memory carried across contacts can defeat the transfer from the empirically characterized port law to all experiments. Conservation has to include the actual signals used in that transfer. OI alone supplies no such completeness argument here.
