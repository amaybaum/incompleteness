# Exact joint preparation and instrument error threshold under #1216

For four qubit preparations labelled by the \(X\) and \(Z\) eigenstates, binary \(X/Z\) reads and the active Hadamard, the least instrument tolerance at preparation tolerance \(r_P\geq0\) is
\[
 r_{I,*}(r_P)=\sqrt{\max\{0,\tfrac12-4r_P^2\}} .
\]
Equality is attained for the complete admitted adaptive record laws through three operations at zero record tolerance. The preparation metric is trace distance and the instrument metric is the unhalved diamond norm of the outcome-flagged channel including its output. The two-state diagonal comparison uses a single encoding of the four preparations. As in the accepted Q1-C definition, the diagonal family for a sequence can be specified without requiring it to be the composite of individual step families. [Accepted joint plan](https://github.com/amaybaum/incompleteness/blob/7dd3f957fc63e3a3251ffaecc41753ba4aadafed/verification/programmes/oi-qm/reconstruction/portfolio-followups-914-20261203/02-JOINT-ERROR-FRONTIER-PLAN.md#L1) · [Definition of the comparison and composition control](https://github.com/amaybaum/incompleteness/blob/b4ed34e6ed7a2098400737740bd10f1893580fb7/verification/programmes/oi-qm/approximation/finite-precision-equivalence-914-20261202/RESULT.md#L218)

## Necessity from the two first reads

Put \(\alpha=2r_P\) and \(\beta=r_I\). Let \(N\) have columns \(x,z\), the orthonormal nominal Bloch axes. For each \(n=x,z\), the actual Bloch vectors \(b_{n,+},b_{n,-}\) satisfy \(\lVert b_{n,s}-s n\rVert\leq\alpha\). Define \(B\) to have columns \(u_n=(b_{n,+}-b_{n,-})/2\). Thus \(\lVert u_n-n\rVert\leq\alpha\), even for independently translated preparations. Let \(A\) have columns \(a_n\) from the actual plus effects \(E_{n,+}=(c_nI+a_n\cdot\sigma)/2\). Keeping only the binary flags and choosing a product input eigenstate of \(E_{n,+}-P_{n,+}\) gives
\[
 \beta\ \geq\ 2\lVert E_{n,+}-P_{n,+}\rVert_\infty
       =|c_n-1|+\lVert a_n-n\rVert .
\]
Here \(P_{n,s}=(I+s n\cdot\sigma)/2\). This allows arbitrary biased effects, perturbed output states and all three Bloch components. The single-read protocols also leave the actual Hadamard unrestricted within its calibration budget.

The two first-read plus probabilities must be affine functions of the same scalar classical preparation coordinate. The differences of those probability pairs for the \(+x,-x\) and \(+z,-z\) preparations therefore span at most one line. They are precisely the columns of \(A^\mathsf{T}B\). Choose a real unit \(w=(w_x,w_z)\) in its kernel. The vector \(v=Nw\) is unit, while \(e=Bw\) satisfies
\[
 \lVert v-e\rVert\leq (|w_x|+|w_z|)\alpha\leq\sqrt 2\,\alpha .
\]
If \(e=0\), this already yields \(2\alpha^2\geq1\). Otherwise \(d=e/\lVert e\rVert\) is orthogonal to both \(a_x,a_z\). Consequently \(|x\cdot d|,|z\cdot d|\leq\beta\) and \(|v\cdot d|^2\leq(x\cdot d)^2+(z\cdot d)^2\leq2\beta^2\). The distance of \(v\) from the line through \(e\) satisfies \(1-|v\cdot d|^2\leq\lVert v-e\rVert^2\leq2\alpha^2\). Combining the inequalities yields \(\alpha^2+\beta^2\geq1/2\). This bound applies to every feasible menu, without a symmetry restriction. It implies the earlier necessary control \(r_P+r_I\geq 1/4\), since \(4(r_P+r_I)^2\geq4r_P^2+r_I^2\geq1/2\).

## A common calibrated menu attaining the boundary

Use the orthonormal directions \(m=(x+z)/\sqrt2\), \(\ell=(x-z)/\sqrt2\), and \(y\) normal to the \(xz\) plane. For \(0\leq\theta\leq\pi/2\), set \(d=\cos\theta\,\ell+\sin\theta\,y\). Let \(b_n\) be the orthogonal projection of \(n\) onto \(\operatorname{span}(m,d)\) and let \(a_n=n-(n\cdot d)d\). Use actual preparation \(s b_n\) for label \(n,s\). For read \(n\) and flag \(t=\pm1\), use
\[
 E_{n,t}=(I+t\,a_n\cdot\sigma)/2,\qquad
 J_{n,t}(\rho)=\operatorname{tr}(E_{n,t}\rho)P_{n,t}.
\]
Orthogonal projection leaves both Bloch lengths at most one. These are valid states, the two effects sum to \(I\), and the measure-and-prepare branches are completely positive and sum to a trace-preserving channel. Use the exact same active Hadamard in every context. The distance of either preparation from its nominal state is \(\sin\theta/(2\sqrt2)\).

The instrument-axis calculation applies separately to each setting with its present effects. In detail, let \(D=E_{n,+}-P_{n,+}\). For any qubit–ancilla input operator \(T\), the difference from the flagged nominal Lüders channel has two orthogonal flag blocks \(P_{n,+}\otimes C\) and \(-P_{n,-}\otimes C\), where \(C=\operatorname{tr}_S[(D\otimes I)T]\). Trace-norm duality gives \(\lVert C\rVert_1\leq\lVert D\rVert_\infty\lVert T\rVert_1\), by testing \(C\) against a contraction on the ancilla. The two blocks have total norm \(2\lVert C\rVert_1\). An extremal eigenstate of \(D\) attains the bound, so the unhalved diamond distance is \(2\lVert D\rVert_\infty=\lVert a_n-n\rVert=\cos\theta/\sqrt2\). The actual Hadamard has zero error. [Reviewed flagged-norm argument](https://github.com/amaybaum/incompleteness/blob/b4ed34e6ed7a2098400737740bd10f1893580fb7/verification/programmes/oi-qm/approximation/finite-precision-equivalence-914-20261202/04-INSTRUMENT-AXIS-RESULT.md#L1)

## Complete adaptive records

The physical qubit Hadamard is a half-turn around \(m\). It interchanges \(b_x,b_z\), preserving the preparation sign and the projected preparation plane. Since \(a_j\perp d\),
\[
 a_j\cdot b_n=(j\cdot m)(n\cdot m)=1/2\qquad(j,n=x,z).
\]
After any admitted Hadamards preceding the first read, its plus probability is therefore \(1/2+s/4\) for either preparation with sign \(s\). Following a recorded read \(j,t\), the output state is exactly \(P_{j,t}\), determined by the setting and flag alone. For each fixed protocol and observed prefix, the next control is the same for the two preparations with a given sign. Conditioning on the first read and iterating gives identical complete quantum record laws for those two labels. The argument includes stopping before or after a read, omitted reads, active transformations, and adaptive choices. Any admitted independent randomization of the controls can be conditioned upon and then averaged.

For every admitted protocol \(\pi\), call these two normalized record laws \(L_\pi^+\) and \(L_\pi^-\). Use the same two diagonal endpoint preparations, \(q=1\) for both positive labels and \(q=0\) for both negative labels. For each complete record \(h\), use the positive diagonal branch that maps diagonal entries \((p_+,p_-)\) to \((L_\pi^+(h)p_+,L_\pi^-(h)p_-)\). Such branches extend to diagonal measure-and-prepare maps. Their sum preserves trace on diagonal inputs. They give the quantum record laws exactly, including their prefix marginals and all stopping outcomes. This explicitly uses the Q1-C comparison's freedom to assign a family to a whole protocol. Requiring all such families to compose from a pair of fixed read instruments and a fixed Hadamard on the diagonal carrier defines a stricter question.

Varying \(\theta\) gives the whole boundary \((2r_P,r_I)=(\sin\theta/\sqrt2,\cos\theta/\sqrt2)\). Every larger pair of nonnegative budgets admits an already constructed member. The construction recovers the two independently established axes \(r_I=1/\sqrt2\) at exact preparation and \(r_P=\sqrt2/4\) at exact instruments.

## Scientific scope

This is an exact paper result about quantum representability in a specified calibration envelope. Below the boundary even the two first reads exclude every two-state diagonal comparison in the class. On and above it the envelope contains at least one consistently calibrated quantum menu with matching full records. A physical device would still need its own calibration and record laws. The result leaves positive record tolerance, a composing-class interior frontier, physical preparation and quantum probability selection open. Physical measurement sourcing remains **NOT PASSED**.

[Execution decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7390266353)
