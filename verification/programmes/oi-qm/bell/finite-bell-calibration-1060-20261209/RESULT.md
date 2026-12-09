# Finite calibration bounds the distance of complete Bell laws to quantum behavior

Under the accepted shared bilinear table and finite calibration hypotheses, there is one finite-dimensional quantum behavior \(Q\) for the entire declared two-wing menu such that every complete law satisfies
\[
d_{\mathrm{TV}}(P_{xy},Q_{xy})\leq 1-r_A r_B.
\]
The radii are the coverage of the signed convex hulls of the **actual** binary-effect contrasts. The bound includes the marginals and all retained failure and stop labels. The calibration extension, shared-weight argument, and theorem conditional on the published bipartite representation result are kernel-checked. [Accepted plan](PLAN.md) · [Independent plan review](PLAN-REVIEW.md)

## From finite calibration to the maximal COMP-1 body

Write the actual signed tests as \(e_v(z)=(1+v\cdot z)/2\) in the Bloch chart. For each wing the signed contrast hull contains the ball of radius \(r_i\), and the common table \(B\) is nonnegative on every cross-wing pair of the calibrated effects. Extend this positivity to pairs of convex combinations by bilinearity.

For any local effect \(e\), its center value \(c=e(0)\) is nonnegative and its linear coefficient has norm at most \(c\). For \(c>0\), write \(e(z)=c(1+v\cdot z)\) with \(v\) in the unit ball. The zero-center case is the zero effect. Under the shrink \(D_i e=r_i e+(1-r_i)e(0)I\), the contrast becomes \(r_i v\), in the calibrated hull. Thus \(D_i e\) is a nonnegative multiple of a convex combination of calibrated tests. The resulting pairing
\[
B'(e,f)=B(D_A e,D_B f)
\]
is positive on every pair of local effects and has \(B'(I,I)=1\). Lean checks the hull extension and that this is a normalized point of the actual COMP-1 maximal body. [Lean source](FiniteBellCalibration.lean)

The checked Pauli trace identity realizes \(B'\) as the product pairing of one Hermitian trace-one matrix \(W'\). A local affine effect \(e(z)=c+w\cdot z\) corresponds to \(cI+w\cdot\sigma\). Its eigenvalues \(c\pm\|w\|\) identify the affine effects on the ball with the operator interval \([0,I]\). Each nonzero positive operator is a positive multiple of an operator in this interval, so positivity of the product effects makes \(W'\) positive on all positive product operators. The complete unit sums give POVMs. The bipartite representation theorem of Barnum, Beigi, Boixo, Elliott and Wehner supplies one quantum state and local POVMs for these probabilities, simultaneously for the entire finite menu. This gives \(Q_{xy}\) from \(B'\). The theorem may change the measurement representation, and enters Lean as the explicit hypothesis `BarnumRepresentation`. The cited theorem includes the singular-marginal case. [Published representation theorem](https://arxiv.org/pdf/0910.3952#page=3)

## Uniform bound and controls

Let \(P_x^A,P_y^B\) be the original marginals and \(U_x^A,U_y^B\) the lists of center values of the local effects. They are normalized because each complete local list sums to the unit. Expanding the two shrinks gives
\[
\begin{split}
Q_{xy}={}&r_A r_B P_{xy}
 + r_A(1-r_B)P_x^A\otimes U_y^B\\
 &+(1-r_A)r_B U_x^A\otimes P_y^B
 +(1-r_A)(1-r_B)U_x^A\otimes U_y^B .
\end{split}
\]
All of the other summands are nonnegative, with total remaining weight \(1-r_A r_B\). Lean checks the pointwise dominance and both unit sums, which yield the stated TV bound without a separate comparator or normalization for any settings. At \(r_A=r_B=0.95\) the bound is \(9.75\%\).

For a classical product preparation the shrink simply moves each local ball state toward its centre, so the contracted law remains product. For the preserved quantum singlet the shrunk effects themselves form POVMs, so the state can be held fixed in the comparison. These are analytic positive controls. [COMP-1 controls](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/reconstruction/compose-868-20261206/RESULT.md#L159)

For centered binary contrasts Lean checks that each correlator scales by \(r_A r_B\). The quantum Tsirelson bound on the comparison therefore gives \(r_A r_B |S(P)|\leq2\sqrt2\). In particular a PR law is excluded within this calibration contract when \(r_A r_B>1/\sqrt2\). The archived heralded PR case illustrates what remains possible with observational no-signalling alone in its specified native model and conditioning. Its physical qualifications still apply. [Archived PR control](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/bell/postqm-s2-1060-20261207/RESULT.md#L31) · [Tsirelson benchmark](https://doi.org/10.1007/BF00417500)

## Evidence and physical scope

| Item | Value |
| --- | --- |
| Accepted plan SHA-256 | `2a96b5bd27aaf5d56a0118447351306c50113186b7bd5b1332d5d920dd32a110` |
| Lean source SHA-256 | `fd771b0edf011ea9b0e8c5cb9d36a623497ca3cbd868027549a28568af4598a7` |
| Successful check output SHA-256 | `323c1d6d7b386e792cf4963a97a25e6d7a5cb3e2d06d67d10097c0474ddaeff2` |
| Lean and Mathlib | Lean `v4.33.0` at `d8b18978322de05a8f3dba51ef03cf5461676c17`, Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d` |

The standalone command `lake env lean -DwarningAsError=true <path>/FiniteBellCalibration.lean` exited zero with the built `OIBridge.CompositeInterface` and `OIBridge.EqvK2Block` imports. The axiom report lists `propext`, `Classical.choice` and `Quot.sound`. All five local checks together used 50.090 CPU seconds. [Exact check output](LEAN-CHECK.txt) · [Pinned setup](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/reconstruction/comp1-lean-bridge-868-20261209/BUILD.md#L1)

At finite coverage the conclusion is a distance certificate. Exact quantum membership of the original laws and a physically sourced interface remain separate questions. The common preparation law, actual contrast calibration and complete native records still require physical sourcing. **Physical measurement sourcing remains NOT PASSED.**
