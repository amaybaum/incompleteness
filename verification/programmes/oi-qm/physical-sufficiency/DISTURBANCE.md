# What does a repeatable answer preserve?

**C · #2092 · #1973.** The prior conditional reconstruction of states and local probabilities (#2084) does not give an apparatus or a reset. The reference comparison is the earlier [#2089 draft](https://github.com/amaybaum/incompleteness/pull/2089) at `5f4f2856f33b39883ebae7c83616a6425119ca92`, especially UPDATE and its qualifications. All proofs here are finite dimensional. The **new test considered here** allows positive linear branches before assuming any quantum action on a reference. Bounds use full trace norm, twice trace distance for states.

## 1. Which hypotheses enter before measurement?

A branch reports y with probability p and leaves state s for the specified future menu. Record its unnormalized state $ps$ (zero at zero probability). Demand equality for substitutions in every tested joint probability, including the branch rate. Allow independent physical mixing and forgetting, with future probes separating the unnormalized states. Then conditioning on the forgotten coin makes this branch affine on normalized preparations. Scaling into the cone and taking differences yields a positive linear map on its span. Equal differences give equal sums after moving negative terms across, which proves well-definition. All labels together preserve mass if every launch is counted. This uses a state sufficient for that branch, a fixed ready context and substitution. Equal instantaneous probabilities alone do not give it.

In a complex quantum state cone this gives positive maps $J_i$ on Hermitian matrices, with the usual complex-linear extension. A joint device respecting local action on all slices of a pure entangled input of Schmidt rank **equal to the input dimension** gives a positive filtered Choi matrix per outcome. Inverting the filter on its support gives a positive Choi matrix, hence Kraus operators by diagonalization and reshaping. This sufficient extension test is already mathematically as strong as complete positivity for a fixed linear map. Its operational availability, validity of tensor composition and the slice identities need separate justification. **Review clarification to 734634879.** Full rank on the smaller side alone would not do. On a qutrit $J(X)=(2\operatorname{Tr}(X)I_3-X)/5$ is positive trace preserving. A rank-two maximally entangled input gives joint output $(I_3\otimes I_2-P_{\Omega_2})/5\ge0$, while a rank-three one gives expectation $-1/15$ on its own projector. A local transpose passes all isolated positivity tests and fails on a maximally entangled pair. Product references do not exclude it.

For an exactly calibrated sharp test with orthogonal projectors $P_i$ summing to I, $J_i^*(I)=P_i$. Every output effect E satisfies $0\le J_i^*(E)\le P_i$. Thus this pullback vanishes off the indicated sector and effects span. It follows that

$$
J_i(X)=\Phi_i(P_iXP_i),
$$

with $\Phi_i$ positive and trace preserving on that sector, possibly into a larger space. Repeating the label with certainty restricts the image to its certainty space. It does not fix the channel within it. Lüders means each $\Phi_i$ is identity with the natural inclusion.

## 2. The smallest probe lists under positivity

Let $H\subseteq K$ be complex, $d=\dim H\ge2$, and $\Phi:\mathrm{Herm}(H)\to\mathrm{Herm}(K)$ positive and trace preserving. A unit vector v passes if the binary test of $P_v=vv^\dagger$ on $\Phi(P_v)$ succeeds with certainty. This is equivalent to exact survival, by trace and positivity.

**Characterization.** A finite list of passing rays forces identity on H, embedded in K, exactly when

1. the vectors span H,
2. their nonzero-overlap graph is connected,
3. no orthonormal coordinates and individual rephasings make all vectors real.

The third condition can be tested by finding a cycle with a nonreal product of successive overlaps. Indeed, choose phases to make each spanning-tree edge positive. Each remaining edge closes a cycle. If all products are real, the Gram matrix is real and Gram–Schmidt gives the required coordinates.

A missing subspace allows a different phase on that subspace. Disconnected components allow different phases on orthogonal spans. An empty list allows every unitary. A real list allows transpose in a realifying basis. All are repeatable countermodels inside a sharp label. Under complete positivity only the first two conditions are necessary. A dilation fixing the pure states sends each $v$ to $v\otimes e_v$. Isometry makes all $e_v$ agree along nonzero overlaps. Spanning finishes that case.

### Proof without a dilation

Take a positive weighted average $\rho$ of the tested projectors, with weights summing to one. By spanning $\rho\ge\mu I_H$ for some $\mu>0$. As $\Phi(\rho)=\rho$, order bounds force all output supports into H. On H the adjoint $\Psi$ is positive unital with invariant faithful expectation $\operatorname{Tr}(\rho\,\cdot)$. For each tested P the effect $\Psi(P)$ has expectation one on P and therefore dominates P. The difference has zero faithful expectation, so P is fixed also by $\Psi$.

For Hermitian $A=\sum_j a_j F_j$ the square defect is positive,

$$
D(A)=\Psi(A^2)-\Psi(A)^2
=\sum_j (a_j I-\Psi(A))\Psi(F_j)(a_j I-\Psi(A)).
$$

If A is fixed, faithfulness makes this defect zero. Polarization closes the fixed space under $A\circ B=(AB+BA)/2$. Projection compression $QAQ=2Q\circ(Q\circ A)-Q\circ A$ and mixed corners between orthogonal projections follow by subtraction.

Start with one tested ray as the first basis vector. Suppose all real symmetric matrices are generated on a partial span M. A ray with nonzero parts in M and its complement exists by connectedness and spanning. Compression gives the new orthogonal direction's projector. Choose its phase to make one nonzero mixed entry with an old basis vector real. The mixed corner gives a link $X_{jk}=E_{jk}+E_{kj}$, with $E_{jk}$ the matrix units. Twice its product $\circ$ with an adjacent old link yields a new link between the other two indices. Induct to get the real symmetric matrices on H.

If a tested projector has a nonreal entry, subtract the real part in that corner to get $Y_{jk}=i(E_{kj}-E_{jk})$. Twice the product with an adjacent real link propagates this to all imaginary links. The fixed observables span, proving the claim. Otherwise every projector is real in these coordinates, which gives precisely the excluded case.

**Residual freedom for a real connected spanning list.** In realifying coordinates apply the same construction over the reals. Whenever A is fixed, positivity of $D(A+tB)$ for both signs of t forces its linear term to vanish. Thus $\Psi(A\circ B)=A\circ\Psi(B)$. With A a diagonal unit this confines each $\Psi(Y_{jk})$ to its own mixed corner. With $A=X_{jk}$ it removes the real part. Products along links equate the remaining scalars, so every imaginary direction is scaled by one number s. Order contraction gives $|s|\le1$. On either side of duality the **entire family** is $(1+s)\,\mathrm{id}/2+(1-s)\,\mathrm{transpose}/2$. A reference test capable of rejecting every negative Choi direction would remove this remaining freedom, as would a single additional nonreal ray.

### Counts, calibration and a one-coordinate distinction

Two rays can always be made real. The minimum is three rays at d=2 and d rays at $d\ge3$. Normalize the displayed vectors.

* At d=2 use $e_1,e_1+e_2,e_1+i e_2$.
* For larger d take $e_1,e_1+e_2,e_1+i e_2+e_3$, then $e_1+e_j$ for j from 4 through d.

The cyclic products in the first triples are $(1+i)/4$ and $(1+i)/6$ with inner product conjugate-linear in its first argument. If a prescribed orthonormal basis must be included, the minimum is $d+2$. One extra ray is real after rephasing that basis. The sum of all basis vectors and $e_1+i e_2$ suffice. A rank-one sector needs one test if escape is possible and none if its one-dimensional support is already guaranteed.

For **dedicated** sector probes one can even dispense with prior label calibration. Assume positive branches with trace-preserving sum. Test the joint event of correct label and survival on each ray, including every rank-one sector. Exact success forces the effect for that label to fix the tested ray and all others to annihilate it. Sector spanning gives calibration on the full space. The earlier proof then gives Lüders. When calibration is already known, just the **maximum** sector list size in distinct arbitrary system-only pure inputs suffices with selective readout. Prepare a coherent sum of the corresponding rays with fixed nonzero sector weights, repeating rays as needed. Each label compresses to one ray. No smaller count suffices for these pure-input checks even with output tomography, since each input contributes at most one ray per sector. Rare labels can require many launches. These minima are specific to the stated experiment.

## 3. Stability and conditioning

For each fixed qualifying list, let every self-test fail with probability at most $\epsilon$. Then, uniformly over isolated input densities,

$$
\|\Phi(\sigma)-\sigma\|_1\le \min(2,C\sqrt\epsilon)
$$

with finite computable list-dependent C independent of output dimension. For the displayed d-ray designs the optimal order for $d\ge3$ is $\min(2,\sqrt{d\epsilon})$ up to constant factors. The argument is given in [Probe stability](PROBES.md). It is a paper result. No uniform modulus over **all** nominally qualifying lists exists. Replace the imaginary coefficient by $e^{i\theta}$ with $\theta$ small and nonzero. Transpose passes nearly perfectly but still moves another state to an orthogonal state.

For an alternative with a trusted reference, suppose a normalized completely positive instrument really acts on one half of the maximally entangled state of dimension D. In a sector-adapted basis, on label i test the normalized projection $\Omega_i=\sum_{a\in i}|aa\rangle/\sqrt{r_i}$ of that state, $r_i$ the sector rank. Let e be total failure including every unexpected label. Then the flagged output on **any** state with untouched ancilla is within full trace norm $\min(2,2\sqrt{2De})$ of Lüders. No prior exact calibration is needed.

To see this stack each branch's Kraus matrices into $V_i:H\to H\otimes E$ and form the isometry $V=\sum_i |ii\rangle\otimes V_i$, discarding E and one copy of the label after use. Put $h_i=(D r_i)^{-1/2}\sum_{a\in i}(\langle a|\otimes I)V_i|a\rangle$. Joint pass rates are $q_i=\|h_i\|^2\le r_i/D$ by contraction. Choose unit vectors $z_i$ parallel to $h_i$ when nonzero. The ideal dilation $W=\sum_i |ii\rangle\otimes(P_i\otimes |z_i\rangle)$ obeys $\operatorname{Re}\operatorname{Tr}(W^\dagger V)/D=\sum_i\sqrt{r_i q_i/D}\ge1-e$. Hence $\|V-W\|^2\le\|V-W\|_{\rm F}^2\le 2De$. Comparing pure outputs costs at most twice the vector distance. Tensoring an identity, mixing and discarding give the stated bound. A phase flip on one basis vector for one sector of dimension D passes with probability $(1-2/D)^2$ yet can move a superposition to an orthogonal one. Conditioning matters even for this global test.

## 4. Mechanisms that defeat selection

**Parity.** Start two qubits in $|+\rangle|+\rangle$. A direct coherent parity pointer and a repeatable fine computational reading followed by parity agree on label probabilities for every state and repeat answers perfectly. Following either label with the single binary test $X\otimes X=+1$ gives probability 1 versus $1/2$. The gap equals the trace distance within each sector. The coherent device preserves a superposition, the refined one leaves a mixture. Each can employ reversible recording before a record escapes. Keeping the microscopic fine record or discarding it gives the same reduced dephasing. Universal coherent recovery of the unknown input and all its superpositions would require withdrawing the informative record. Preparing a separately known test state again is a weaker operation. Resetting the visible pointer can leave one further copy untouched.

**No extra information need leak.** Within either sector a known phase flip following a direct parity reading can make even the positive X product negative, with no finer record anywhere. This preserves sector distinctions up to an invertible rotation. It is calibrated, completely positive, repeatable, consistent under composition and reusable with fresh or restored auxiliary bits. More strictly, an irreversible reset of each sector to one fixed vector is also idempotent and repeatable. A measure of minimal disturbance on the wrong set of tests (for instance labels alone) cannot choose the update. Preserving every compatible effect on every preparation does choose it. Within one sector all effects are compatible and determine the unchanged state. The much smaller self-tests above suffice.

**One bit across uses.** On a label qubit and data qubit let a private fair bit b control a data $Z^b$ after reading the label. Compare redrawing b to reusing it. Every single-use instrument including testing with an independent entangled reference is the same. So are the starting and ending bit marginals. Two uses on positive X data give positive X probability $1/2$ versus 1. The intermediate mixed state can be distinguished from a fresh copy by a continuation with access to the same private bit. A restored marginal does not restore substitution.

**Refinements conflict.** If a sharp effect alone determined the update and forgetting records summed branches, two different repeatable rank-one refinements of a degenerate effect would have to give identical dephasings. The bases $u,v$ and $(u\pm v)/\sqrt2$ give a pure and a mixed state on input u. Thus those two requirements conflict with free access to both refinements and separating future tests. In a classical simplex one can copy the hidden label and leave every distribution unchanged. A nonlinear preparation mechanism could instead keep each pure state while resetting every nonpure state in the sector. It is repeatable, can pass even every ray probe, and fails the forgotten-coin linearity test. For a model with sharp rates apply that rule to each normalized conditional block.

## 5. Why renewal alone does not force a quiet measurement

On a normalized state space with a positive linear instrument summing to identity, extremality forces each branch to act on an extreme state x as multiplication by its outcome probability $p(x)$. On a finite spanning set of extreme states, the coefficients of any minimal linear dependence are unique up to scale. Apply a branch to this dependence. Its probabilities must be constant across every such circuit and hence across connected components generated by circuits. Conversely any such component weights summing to one per component give a positive nondisturbing instrument on their **generated cone**. Every dependence is a sum of circuit dependences by eliminating one supported coefficient at a time, so the maps are well-defined on the span. Positivity on a larger cone needs its own check.

On the Euclidean ball of dimension at least two with normalized states $(1,x)$, all pure antipodes average to the center. In one branch, its vector part at the center is parallel to every unit vector, hence zero. Antipodal probabilities agree and their average is the center probability, so every probability is constant. On an interval, copying the endpoint is possible. This is the dimensional qualification in the [reuse study](SUFFICIENCY.md#3-repeated-inspection-selects-a-classical-special-case). Requiring no disturbance on every input can forbid information altogether. The physical question is precisely **which** states are protected, by what mechanism, and in which ready contexts.
