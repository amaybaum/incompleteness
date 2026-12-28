# Which measurements leave the right state?

**A · #2088, #2003, #1994 · paper proofs.** Goal link to #1973 M1–M5. Determine exactly what has to survive a measurement. Work in finite dimensions. Assume an outcome can be kept and a state is available for further tests. A probability on the first test alone says nothing about that state.

## 1. A parity experiment

On two qubits, record agreement by two controlled flips into the **same** blank meter. Read just that meter. Alternatively read each computational bit and report the parity. Write \(P_i\) for even and odd projections. The respective labeled maps are
\[
 B_i(\rho)=P_i\rho P_i,\qquad
 T_i(\rho)=\sum_{x:\ {\rm parity}(x)=i}|x\rangle\langle x|\rho|x\rangle\langle x|.
\]
Both repeat with certainty and have identical probabilities. Even with the label, either single qubit together with a passive reference gives identical statistics. The difference consists only of blocks joining strings differing in both places, which vanish upon either partial trace.

Prepare \(|++\rangle\). Direct parity gives \(\Phi^+\) or \(\Psi^+\) with equal probabilities, separate readings give their dephased mixtures. Read X on both and multiply. Plus has probability 1 versus \(1/2\). This terminal product test commutes with parity. On the common interface the half diamond distance (maximum trace distance allowing an untouched reference) is exactly \(1/2\). The separate channel is the equal mixture of the direct one and the direct one followed by Z on the first wire. For \(n\) fresh uses the common all-direct component has weight \(2^{-n}\), even under adaptive control. Repeating the witness attains the upper bound, so optimal equal-prior success is \(1-2^{-n-1}\).

**Distinction versus certification.** Bell-basis dephasing also passes that one plus test. Now require a CP instrument and, on each computational string, probability one of the correct label **and** return of that string. A dilation then sends each string to itself times a unit marker, with different labels in orthogonal flag spaces. On each pair of same-parity strings write \(c=\langle m_1|m_0\rangle\). The sole freedom within that sector is multiplication of the off-diagonal block by \(c\). On the plus input the conditional minus rate is \(q=(1-\operatorname{Re}c)/2\). Thus **one additional binary frequency**, zero minus rate even unconditionally, suffices after the string tests. Without it, arbitrary sector phases or dephasing remain possible.

The exact sector half diamond distance from direct parity is \(|1-c|/2\le\sqrt q\). An input with a passive reference has off-diagonal block \(D\) of trace norm at most \(\sqrt{p_0p_1}\le1/2\), by purifying the two components and using trace duality. The output difference has just off-diagonal blocks \((1-c)D\) and adjoint. A balanced superposition attains the maximum. A pure phase attains the square-root bound. Full marker trace distance is \(\sqrt{1-|c|^2}\le2\sqrt{q(1-q)}\), bounding all subrecords. The global distance is the maximum of the sector distances. Each conditional rate is at most twice the mean for this input.

A coherent string copy can be uncomputed after saving parity. A remaining coherent bit can also be read in a complementary basis with a conditional phase correction. An escaped orthogonal copy prevents universal recovery from the retained registers. The two logical signs then give identical surviving states but orthogonal direct states. Retaining a genuine classical fine answer changes the observable interface, and cannot restore an already erased phase. With different internal interfaces even a residual blank versus a string bit can be perfectly distinguishable. A classical apparatus can refine or randomize within an agreed sector without changing parity or repeatability. Classical local controls with only separable resources cannot create the conditional entangled state from this product input.

## 2. Exact tests and a sharp two-error bound at a single preparation

For a projective measurement (PVM) listing only nonzero sectors, put \(B_i=P_i\rho P_i\). Let \(\omega_i\) be arbitrary positive outputs with total trace one. No linear operation is assumed. Let \(Y=\sum_i\omega_i\), \(\mathcal P\) denote pinching into the sectors, and define
\[
  D=\tfrac12\sum_i\|\omega_i-B_i\|_1,\quad
  e=\tfrac12\|\mathcal P(Y-\rho)\|_1,\quad
  l=\sum_i\operatorname{tr}[(I-P_i)\omega_i].
\]
Here \(D\) tests the label and state, \(e\) is the largest unconditioned change among **all** effects commuting with the PVM, and \(l\) is the chance of a mismatched reread using the same calibrated effects. Both labels and output states are scored before conditional normalization.

**Exact.** If \(l=0\), positivity forces \(\omega_i=P_i\omega_iP_i\), hence \(D=e\). When the individual traces are correct, for dimensions \(d_i\), tests together with \(P_i\) spanning the Hermitian block algebra suffice. This is sharp at full rank in the worst case. A missing direction gives an invisible nonzero Hermitian block tuple of separate trace zero. Add a sufficiently small multiple to \(B_i\). Even a measure-and-prepare device can realize those states at that one input. Thus \(\sum_i(d_i^2-1)\) independent scalar contrasts are needed in this design. Rank-one outcomes require none. Without retention, \(\omega_i=\operatorname{tr}(B_i)\mathcal P(\rho)\) passes every unconditioned compatible test. The nonlinear example \(p_i B_i^2/\operatorname{tr}(B_i^2)\) with \(p_i=\operatorname{tr}B_i>0\), zero otherwise, retains every label and agrees on pure inputs while changing some mixed ones.

**Sharp joint bound.** Even if individual outcome rates are wrong, only the total trace must match. Put \(g(r)=(r+\sqrt{4r-3r^2})/2\). Then
\[
 D\ \le\
 \begin{cases}
 e+(1-e)\,g(l/(1-e)),&e+l<1,\\
 1,& e+l\ge1 .
 \end{cases}
\]
This improves simply adding \(e\) to \(g(l)\). It includes coherent leakage and does not presume a common positive part for two noncommuting matrices.

**Proof.** At \(0<r=l/(1-e)<1\), let \(a+bx\) be the tangent to the concave \(g\) at \(r\). Direct differentiation or concavity of the geometric mean gives concavity. The tangent dominates \(g\) on the unit interval. Thus \(a\ge0,\ a+b\ge1,\ a\le1\) (the function is increasing there). Put \(\lambda=1-a\). For a projection \(Q\) and sector \(P\), write \(A=PQP\) and \(F=\min(A,\lambda I)\) by spectral calculus. We claim
\[
 Q-F\le aI+b(I-P).
\]

First \(Q-A\) obeys this inequality. On a unit vector with leakage \(x=\|(I-P)\psi\|^2\) its expectation is bounded by the trace of the positive part of \(\psi\psi^\dagger-P\psi\psi^\dagger P\). Its two-dimensional nonzero block has trace \(x\), determinant \(-x(1-x)\), giving \(g(x)\), including by continuity at the endpoints. For the cap, split the space into reducing blocks for \(P,Q\). Each eigenvector \(v\) of \(A\) in \(P\) with eigenvalue \(t\in(0,1)\) pairs with \((I-P)Qv/\sqrt{t(1-t)}\). These pairs are orthogonal and invariant by \(Q^2=Q\). Extremal eigenvectors and the remaining complement split into common eigenspaces. In each block below the cap use the first inequality. Above it \(F=\lambda P\), so \(Q-F\le I-\lambda P=aP+(I-P)\le aI+b(I-P)\).

Take \(Q_i\) to be the positive spectral projection of \(\omega_i-B_i\) and use the corresponding \(F_i\). Since \(\sum F_i\le\lambda I\) is compatible,
\[
 \sum_i\operatorname{tr} F_i(\omega_i-B_i)\le
 \operatorname{tr}[(\sum_iF_i)(Y-\rho)]\le\lambda e .
\]
Also \(\operatorname{tr} Q_i B_i\ge\operatorname{tr} F_i B_i\). Hence \(D\le\lambda e+a+bl=e+(1-e)g(r)\). The remaining cases follow from exact retention or normalization.

**Attainment for every pair.** For \(e=0\), two equally likely sectors suffice. Let \(B_i\) be half the mixture of \(|i,0\rangle,|i,1\rangle\) with weights \(1-r,r\). Use \(\rho=\sum_i B_i\) and \(\omega_i\) half the projector onto \(\sqrt{1-r}|i,0\rangle+\sqrt r|1-i,1\rangle\). Pinched statistics agree. The extra negative mass on \(|i,1\rangle\) is orthogonal to the two-dimensional calculation, giving \(D=g(r)\). For \(e+l\le1\) use this example with weight \(1-e\) and a disjoint block of weight \(e\) with perfect retention and orthogonal replacement, so \(D=1\) in that block. At \(e=1,l=0\) use only the latter. For \(e+l\ge1\), mix the corners \((e,l)=(0,1),(1,0),(1,1)\) on disjoint blocks with weights \(1-e,1-l,e+l-1\). At the last corner send each of two equally likely inputs to an unused orthogonal ray in the other sector. All corners have \(D=1\). Traces agree throughout. The examples require only calibrated probabilities on the specified input. No uniform-in-input sharpness is asserted. A posterior error may cost a factor \(1/p_i\).

**Smaller extremizers.** An independent solution needs only two sectors of rank three for the whole square. With orthonormal triples \(a_i,b_i,c_i\), write \([v]=vv^\dagger\) and \(\bar i=1-i\). Take \(\rho=\sum_i B_i\). For \(e+l\le1\) put \(u=1-e-l\) and use
\[
 2B_i=u[a_i]+(e+l)[b_i],\qquad
 2\omega_i=[\sqrt u\,a_i+\sqrt l\,b_{\bar i}]+e[c_i].
\]
The pinched discrepancy in sector \(i\) is \(e([c_i]-[b_i])/2\). The positive trace in \(2(\omega_i-B_i)\) is \(e+(l+\sqrt{l^2+4ul})/2\). For \(e+l\ge1\) use
\[
 2B_i=[b_i],\qquad
 2\omega_i=(1-l)[c_i]+(1-e)[b_{\bar i}]+(e+l-1)[c_{\bar i}].
\]
Now the same pinched error occurs with branchwise orthogonal supports. In both cases the first probabilities are exact. These are attainable at that input by measure and reprepare, even under CP.

## 3. Deciding a rule on all inputs

Assume positive linear branch maps \(T_i\) on the full cone, summing to a trace-preserving map, with \(T_i^*(I)=P_i\). For every effect \(0\le T_i^*(E)\le P_i\), so \(T_i(X)=T_i(P_iXP_i)\). Hence only one trace-preserving map per sector remains. Retention in a sector can be tested with one faithful input there by domination of all sector states. Or preserve unconditioned probabilities of all \(P_i\) as identities on spanning inputs, then evaluate on certain-label states. **Preserving every compatible effect as a nonselective identity already forces Lüders**, with no independent repeatability axiom in this model. Only the sector map contributes on its sector, where every effect is compatible.

### Which smaller menu suffices?

With retention established, require each listed compatible effect to have the same unconditioned probability before and after, for all inputs. Restrict the effects to each sector separately and include identity.

* For positive maps this determines Lüders exactly when they generate all Hermitians under real linear combinations and the Jordan product \(A\circ B=(AB+BA)/2\).
* For CP maps the necessary and sufficient condition is scalar common commutant, equivalently generation of the full complex matrix star algebra.

Here is a proof that does not assume a faithful stationary state. In either sufficient case the generators act irreducibly. The dual sector map \(\Phi\) is unital positive. Its powers are bounded by order on Hermitians. Cesàro averaging yields the positive unital fixed-point projection \(E\) (in finite dimension, powers bounded excludes nontrivial Jordan blocks at the unit circle). Let \(\sigma=E^*(I/d)\) with support \(S\). By order domination every \(E^*(\rho)\) is supported on \(S\), hence \(E(C)=E(SCS)\). For fixed Hermitian \(A\),
\[
 E((SAS)^2)\ge E(SAS)^2=A^2 .
\]
The square inequality for any unital positive map on a Hermitian argument follows by dilating the images of its spectral projections with the isometry formed from their positive square roots. Take the \(\sigma\) expectation using \(E^*\sigma=\sigma\). This gives \(\operatorname{tr}\sigma A(I-S)A\le0\), so \(S\) reduces all generators. Thus \(S=I\).

Now \(\Phi(A^2)-A^2\ge0\) has zero faithful expectation and vanishes. Polarization gives closure under Jordan products. For CP write \(\Phi(C)=V^\dagger(C\otimes I)V\) with \(V\) isometric. The square defect is the Gram matrix of \((A\otimes I)V-VA\), hence intertwining gives closure under all products of fixed generators. Finite-dimensional double commutant gives the stated sufficiency. Conversely for CP dephase between the ranges of a nontrivial commuting projection and its complement. For positivity project orthogonally in the trace pairing onto the generated real Jordan space. Its complex linear extension is unital, trace preserving and positive. A negative spectral projection of the projected output would lie in the space by polynomial calculus and have negative pairing with a positive input. A proper space therefore gives a counterexample.

For CP in dimension \(d>1\), two binary effects suffice, one simple-spectrum diagonal and one projector onto a vector nonzero in all coordinates. One fails by dephasing. For mere positivity in dimension two any two are real in some basis and transposition survives, while three independent Pauli tests suffice. In dimension at least three, take the same diagonal and a second effect with all off-diagonals nonzero and a nonreal product around the first triangle (shift and scale to an effect). Recover all diagonal units by polynomials. Double Jordan products with distinct diagonal units isolate each Hermitian edge. Products of adjacent edges give the product of their entries on the third edge up to a real factor. The nonreal cycle supplies the second quadrature on one edge. Paths through it supply both on all others. This counts binary test settings under **spanning input** coverage.

### A minimal family of same-ray CP checks

One may dispense with separate calibration and retention. In each sector prepare a spanning set of rays with connected graph of nonzero overlaps. Require probability one of the joint event of correct label and return of that ray. A dilation maps each ket to itself times a unit vector carrying the proper label. Preserved nonzero overlaps force equality of those environment vectors along each edge. By linearity the marker depends only on the sector. Reading the label gives exactly the Lüders branches on all inputs, including passive extensions. Use \(e_1\) and the normalized \(e_1+e_j\) for \(2\le j\le d\), one ket for dimension one. A disconnected family admits dephasing across components. A missing span in a degenerate sector admits an unseen phase (if there are no probes there, any internal unitary). These are minimality statements within this check design. Testing only 0 on a qubit misses a device that always reports 0 and prepares 0, even though its reported label repeats perfectly. Without calibration, retention of the reported label alone does not repair the omitted check. With known calibration and retention, one-dimensional sectors need no further probes.

### Two bases with noise

For calibrated CP branches on each input sector of dimension \(d\), let \(e_Z,e_X\) be the mean failure rates in a basis and a mutually unbiased basis, including leakage. Let \(s=\min(1,e_Z+e_X)\). Then the reference-assisted trace distance from the ideal labeled operation is at most the maximum of \(\min(1,\sqrt{ds})\) over sectors. Use this for imperfect strings, where the one-frequency test alone is inconclusive.

Indeed let \(J\) include the ideal output sector and let \(C\) be the normalized Choi output for this input sector and copy. Each success probability is the expectation of the projection onto the span of \(Ju_j\otimes\bar u_j\). The two sets have all mutual overlaps \(1/d\). The two projections thus multiply in either order to the ideal maximally entangled projector, giving entanglement failure \(\delta\le s\) by the two-projection inequality. For a dilation \(V\) take \(a=d^{-1}\sum_j(\langle Jj|\otimes I)V|j\rangle\). Then \(\|a\|^2=1-\delta,\ \|V-J\otimes a\|_{\rm HS}^2=d\delta\). On any pure extended input, leakage from its ideal output ray is at most this squared norm. Trace distance is at most the square root of that leakage by purification. Convexity and the input block filter prove the bound. For \(d\ge2\) a phase \(\theta\) on a single Z ray gives \(e_Z=0,\ e_X=4(d-1)\sin^2(\theta/2)/d^2\) while a two-ray superposition suffers distance \(|\sin(\theta/2)|\). Both dependencies matter.

With **uncertain calibration**, include label errors in failures. Use the same calculation on each input sector for the full instrument with output label, copying the label into an orthogonal environment register in its dilation. The \(a_i\) then lie in mutually orthogonal flag spaces. Normalize each, choosing an arbitrary unit vector there for a zero vector, to make an ideal Lüders dilation. Summing squared deviations over the sector bases bounds the half diamond distance by
\[
 \min\{1,\sqrt{\textstyle\sum_i2d_i(1-\sqrt{1-s_i})}\}.
\]
This compares the two isometries before discarding, including coherent cross-sector inputs. These conservative estimates assume fixed maps and the stated test access. The reference is mathematical and need not be present in the calibration experiment.

## 4. Independent reduction used for Lean

Here is a second proof of §2's sharp estimate. Let \(Q_i\) project onto the positive part of \(\omega_i-B_i\). Diagonalize \(Q_iP_iQ_i\) **on the range of \(Q_i\)**. Each resulting unit eigenvector has form \(xu+yv\), \(x,y\ge0,\ x^2+y^2=1\), with unit components inside and outside \(P_i\) when present. Within each label the inside components form an orthonormal set, as do the outside components. Indeed the two projected inner products between distinct vectors are zero by diagonalization and subtraction.

Set \(a=\langle u|\omega_i|u\rangle,\ c=\langle v|\omega_i|v\rangle,\ d=(a-\langle u|B_i|u\rangle)_+,\ r=\operatorname{Re}\langle u|\omega_i|v\rangle\), taking missing terms to be zero. The contribution \(z\) to \(D\) obeys \(z\le dx^2+cy^2+2rxy\) with \(r^2\le ac\). Thus \(\sum z=D,\ \sum a\le1-l,\ \sum c\le l,\ \sum d\le e\). For the last inequality, the projection onto all the inside vectors with \(d>0\) is compatible. Its unconditioned excess includes every such \(d\) plus nonnegative contributions from other labels.

[Disturbance.lean](Disturbance.lean) starts at these scalar data. For \(w=\sqrt{c^2+4(a-d)c}\), the Rayleigh bound gives \(2z\le2d+c+w\). With \(u_0=1-e-l\ge0\), \(H=\sqrt{l^2+4u_0l}\), one has \(2Hw\le l(c+4(a-d))+(l+4u_0)c\) by the arithmetic-geometric mean inequality. Consequently
\[
 4Hz\le (4H-4l)d+4la+(2H+2l+4u_0)c .
\]
All coefficients on the right are nonnegative. Sum, insert budgets, and cancel the positive factor when \(H>0\) to get \(2D\le2e+l+H\). At zero leakage each \(z\le d\). The spectral reduction, the normalized bound \(D\le1\) on the other triangle and the attaining matrices are paper steps.
