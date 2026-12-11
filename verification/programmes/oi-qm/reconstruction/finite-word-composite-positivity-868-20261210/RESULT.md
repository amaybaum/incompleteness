# Finite calibrated gate words bound the spectral negativity of the pair table

**Paper result.** Under the frozen bare-axis and complete-attempt calibration contract, the Hermitian trace-one pair table \(W\) in the fixed Pauli dictionary has
\[
\lambda_{\min}(W)\ \geq\ -\epsilon_w-Bd^2,\qquad
\tfrac12\|W-\sigma\|_1\ \leq\ 3(\epsilon_w+Bd^2),\qquad
B=4(1+4\epsilon_a),\quad d=\tau+\tfrac92\rho_N ,
\]
for an explicit positive trace-one \(\sigma\). The words use at most nine forward rotation powers, six CNOTs and six forward target cycles. At the frozen finite parameters, the depth is at most 2,100 primitive gates and the permitted magnitude of a negative eigenvalue is less than \(5/16\). The product-positive swap table \(F/2\) is excluded, with a direct one-CNOT witness. This is a conditional distance certificate in one calibrated representation. **Physical measurement sourcing remains NOT PASSED.** [Frozen plan](https://github.com/amaybaum/incompleteness/blob/e49df2a3002778383f61c1e8318b922d6486ba3b/verification/programmes/oi-qm/reconstruction/finite-word-composite-positivity-868-20261210/PLAN.md#L1-L22) · [Activation and writer](https://github.com/amaybaum/incompleteness/issues/868#issuecomment-7600815789)

The paper pass follows plan SHA-256 **94c94a00362494d133e621f0c514254dbf43396d47831683bcc714a8e0632494**, under the 50-minute cap with zero computational trials. It reuses the pinned block generation and product-effect dictionary. An independent nonauthor result review follows publication of this author checkpoint. [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7600766719) · [Independent plan review](https://github.com/amaybaum/incompleteness/blob/e49df2a3002778383f61c1e8318b922d6486ba3b/verification/programmes/oi-qm/reconstruction/finite-word-composite-positivity-868-20261210/PLAN-REVIEW.md#L16-L18)

## Calibration on the same preparation

Use a single \(W=W^\dagger\) with \(\operatorname{tr}W=1\). Write \(\sigma_0=I\) and let \(\sigma_1,\sigma_2,\sigma_3\) be the Pauli axes. For each of the nine tested choices \(i,j=1,2,3\), require the four signed dictionary entries
\[
q^{ij}_{a,b}=\operatorname{tr}\!\left(W\left(\tfrac{I+a\sigma_i}{2}\otimes\tfrac{I+b\sigma_j}{2}\right)\right),\qquad a,b\in\{-1,1\},
\]
to be at least \(-\epsilon_a\). Their sum is one by the common dictionary normalization. For a tested ideal word \(U\) and final product projector \(P\), let \(p_{U,P}\) be the probability of the declared final joint-success event on **all attempts**. The actual law records unreadiness, accessible control fields, failed gates, missing signs and stops, and uses their original denominator. The word calibration assumes
\[
\big|p_{U,P}-\operatorname{tr}(W U^\dagger P U)\big|\ \leq\ \epsilon_w .
\]
Keep the input law and the dictionary fixed across the two calibrations and all words. The angular menu and final projectors must be certified independently of the sought probabilities. A universal statement needs the calibration on a covering menu. For a fixed \(W\), one calibrated effect covering a least-eigenvalue direction with the claimed error suffices. These are hypotheses on the complete interface. [Pauli dictionary and product pairing](https://github.com/amaybaum/incompleteness/blob/aae89736dcf1513c78d9a571174c867240801580/verification/lean-mathlib/OIBridge/EqvK2Schema.lean#L78-L95) · [Complete joint-record calibration](https://github.com/amaybaum/incompleteness/blob/62a83895420f6d217dcc3695cdb15667c10ffb5c/verification/programmes/oi-qm/reconstruction/observer-sourcing-results-914-20261209/COMPOSITE-JOINT-RECORD-NEXT-RESULT.md#L7)

## The finite word cover

Take a unit vector \(\psi=|0\rangle\otimes v_0+|1\rangle\otimes v_1\). The two component norms are \(\cos\gamma,\sin\gamma\) for some \(\gamma\in[0,\pi/2]\). For a nonzero \(v_i\), choose \(A_i\in SU(2)\) taking \(|0\rangle\) to \(v_i/\|v_i\|\). A unit first column \((a,b)^{\mathsf T}\) extends to \(SU(2)\) by using second column \((-\bar b,\bar a)^{\mathsf T}\). For a zero component take \(A_i=I\). Put \(V=\operatorname{diag}(A_0,A_1)\) and \(\chi_\gamma=\cos\gamma|0\rangle+\sin\gamma|1\rangle\). Then
\[
\psi=V(\chi_\gamma\otimes|0\rangle).
\]
Compile the ideal \(V^\dagger\) as a block, so the executed order uses a forward word \(U\) approximating that inverse block. This requires no inverse power of the fixed-angle gate. [Block decomposition and generation](https://github.com/amaybaum/incompleteness/blob/aae89736dcf1513c78d9a571174c867240801580/verification/lean-mathlib/OIBridge/EqvK2Generation.lean#L413-L436)

Let \(D(z)=\operatorname{diag}(z,\bar z)\) for \(|z|=1\) and \(C\) be the target cyclic lift. The pinned Euler expression uses two diagonal factors and one real rotation. The latter is \(C^\dagger D(c-is)C\) for \(c^2+s^2=1\). A diagonal factor on the target is one target angle up to scalar phase, and \(C^\dagger=-C^2\), so the conjugation by the cyclic lift costs three forward cycles. An idle block \(I\otimes A\) thus costs three angles and three cycles. [Angle and cyclic lifts](https://github.com/amaybaum/incompleteness/blob/aae89736dcf1513c78d9a571174c867240801580/verification/lean-mathlib/OIBridge/EqvK2Generation.lean#L144-L185) · [Real rotation identity](https://github.com/amaybaum/incompleteness/blob/aae89736dcf1513c78d9a571174c867240801580/verification/lean-mathlib/OIBridge/EqvK2Generation.lean#L216-L229) · [Euler and idle word](https://github.com/amaybaum/incompleteness/blob/aae89736dcf1513c78d9a571174c867240801580/verification/lean-mathlib/OIBridge/EqvK2Generation.lean#L323-L356)

Writing \(T=\operatorname{CNOT}=\operatorname{diag}(I,X)\), the controlled diagonal identity is
\[
T(I\otimes D(r))T(I\otimes D(\bar r))=\operatorname{diag}(I,D(\bar r^2)).
\]
The upper block is \(D(r)D(\bar r)=I\). In the lower block, \(XD(r)X=D(\bar r)\). Choosing \(\bar r^2=z\) gives any desired controlled diagonal, with two angles and two CNOTs. Conjugating a controlled diagonal by the idle cyclic lifts supplies the controlled real rotation. Thus a controlled \(SU(2)\) block costs six angles, six CNOTs and three forward cycles. For a general block \(\operatorname{diag}(A,B)=\operatorname{diag}(I,BA^\dagger)(I\otimes A)\), combine the controlled and idle words. Applying this to \(V^\dagger\) gives the claimed nine, six and six counts, including the forward cost of each cyclic inverse. All discarded phases multiply the full two-factor word. [CNOT lift](https://github.com/amaybaum/incompleteness/blob/aae89736dcf1513c78d9a571174c867240801580/verification/lean-mathlib/OIBridge/EqvK2Generation.lean#L187-L207) · [Controlled Euler word](https://github.com/amaybaum/incompleteness/blob/aae89736dcf1513c78d9a571174c867240801580/verification/lean-mathlib/OIBridge/EqvK2Generation.lean#L359-L436)

Replace each target angle \(s\) by one power \(R_\alpha^m\) with \(0\leq m\leq N\) and circular distance at most \(\rho_N\). The spinor lift of the drive is diagonal and has half the Bloch angle, up to phase and the common sign convention for the axis. If the representatives differ by at most \(\rho_N\) after adding \(2\pi k\), the spinor representatives can be rephased by \((-1)^k\). The operator norm of their difference is then at most \(2|\sin((s-m\alpha-2\pi k)/4)|\leq\rho_N/2\). Telescoping the product of unitary factors bounds the operator error by \(9\rho_N/2\), up to one global phase. The grid has a \(\gamma_j\) within \(\tau=\pi/(4J)\) of \(\gamma\). The state-vector error from the control product replacement is at most \(|\gamma-\gamma_j|\), by the chord length formula for the chosen real unit vectors. With \(P\) projecting onto \(\chi_{\gamma_j}\otimes |0\rangle\), the vector \(\phi=U^\dagger(\chi_{\gamma_j}\otimes |0\rangle)\) satisfies, up to phase,
\[
\|\phi-\psi\|_2\leq \tau+9\rho_N/2=d .
\]
The cover uses at most \(9N+12\) primitive steps. This bound uses explicit approximation at finite \(N\), while the earlier exact K2 argument uses density and closure. [Existing forward rotation menu](https://github.com/amaybaum/incompleteness/blob/62a83895420f6d217dcc3695cdb15667c10ffb5c/verification/programmes/oi-qm/reconstruction/k2-finite-gates-868-20261209/RESULT.md#L21-L34)

## From the finite contract to spectral proximity

For each \(i,j\), the contrasts \(\sum_{a,b} a q^{ij}_{a,b}\), \(\sum_{a,b} b q^{ij}_{a,b}\), and \(\sum_{a,b} ab q^{ij}_{a,b}\) give the Pauli coefficients with one local axis or with two. A contrast has two plus and two minus entries. Each of the two sums of same-sign entries is at least \(-2\epsilon_a\). They sum to one, so the absolute contrast is at most \(1+4\epsilon_a\). This covers all fifteen nonunit coefficients. If \(w_{\mu\nu}=\operatorname{tr}(W(\sigma_\mu\otimes\sigma_\nu))\), then \(w_{00}=1\) and trace orthogonality gives
\[
W=\tfrac14\sum_{\mu,\nu=0}^{3} w_{\mu\nu}\sigma_\mu\otimes\sigma_\nu,\qquad
\|W\|_{\mathrm{HS}}^2=\tfrac14\sum_{\mu,\nu=0}^{3}w_{\mu\nu}^2\leq 4(1+4\epsilon_a)^2 .
\]
The spectral diameter is at most \(2\|W\|_{\mathrm{HS}}\leq B\). No infinite product-effect family is needed for this bound.

Take \(\psi\) to be a unit minimum-eigenvalue vector and apply the word cover. The squared mass of \(\phi\) orthogonal to \(\psi\) is \(1-|\langle\psi,\phi\rangle|^2\leq\|\psi-\phi\|_2^2\leq d^2\), using the rephased vector. The component along \(\psi\) has zero cross expectation with its orthogonal complement. Thus
\[
\begin{split}
-\epsilon_w\ &\leq\ \operatorname{tr}(W U^\dagger P U)
=\langle\phi,W\phi\rangle\\
&\leq\lambda_{\min}(W)+
(\lambda_{\max}(W)-\lambda_{\min}(W))(1-|\langle\psi,\phi\rangle|^2)
\leq\lambda_{\min}(W)+Bd^2 .
\end{split}
\]
The first inequality uses \(p_{U,P}\geq0\) on all attempts and the stated comparison. This proves the claimed quadratic angular error bound. The word-comparison error stays additive.

Write \(W=W_+-W_-\) in its spectral decomposition, with positive and negative parts on orthogonal supports. Set \(t=\operatorname{tr}(W_-)\). The trace-one condition gives \(\operatorname{tr}(W_+)=1+t\) and at most three negative eigenvalues. With \(\sigma=W_+/(1+t)\), the positive and negative parts of \(W-\sigma\) have traces \(t\) and \(t\). Hence
\[
\tfrac12\|W-\sigma\|_1=t\leq3(\epsilon_w+Bd^2).
\]
The state \(\sigma\) is a comparison in the same Pauli dictionary. The construction supplies a mathematical state and a distance, with physical availability of that state a separate sourcing question.

## Fixed finite illustration and controls

Let \(\beta=(\sqrt5-1)/2\), \(\alpha=2\pi\beta\). Since \(144^2+144\cdot233-233^2=-1\) and \(\beta^2+\beta-1=0\),
\[
|\beta-144/233|=\frac{1}{233^2(1+\beta+144/233)}<\frac1{233^2}.
\]
The same integer identity implies coprimality. The powers with \(m=0,\ldots,232\) for angle \(2\pi(144/233)\) give the uniform circle grid. Its covering radius is \(\pi/233\), and matched \(m\)-th powers of the actual angle differ by less than \(2\pi/233\). This proves the required \(\rho_{232}\leq3\pi/233\). At \(J=16\),
\[
d\leq\pi(1/64+27/466)<\tfrac14 .
\]
Indeed \(1/64+27/466<3/40\) and \((22/7)(3/40)<1/4\). With \(\epsilon_a=\epsilon_w=1/32\), \(B=9/2\), so that
\[
\epsilon_w+Bd^2<1/32+(9/2)/16=5/16 .
\]
Consequently the finite contract excludes \(\lambda_{\min}(W)=-1/2\). The trace distance bound is less than \(15/16\), with the explicit \(\epsilon_w+Bd^2\) formula giving the tighter value. The depth cap is \(9\cdot232+6+6=2100\).

| Frozen control | Outcome |
| --- | --- |
| Singlet | Its rank-one state is positive and trace one. The bare sign and final word probabilities are nonnegative, with exact calibration in the ideal comparison. The negative spectral mass vanishes. [Preserved singlet control](https://github.com/amaybaum/incompleteness/blob/62a83895420f6d217dcc3695cdb15667c10ffb5c/verification/programmes/oi-qm/bell/finite-bell-calibration-1060-20261209/RESULT.md#L44-L47) |
| Normalized swap \(F/2\) | The swap has trace two and acts as \(+1\) on the symmetric subspace and \(-1\) on the antisymmetric line. Its normalized product expectations are \(\tfrac12|\langle a,b\rangle|^2\geq0\) for unit product factors, so all bare axis lower bounds pass exactly. At \(J=16\), the \(j=8\) negative control grid vector is \(|-\rangle\). CNOT is its own inverse and takes \(|-\rangle\otimes |1\rangle\) to \((|01\rangle-|10\rangle)/\sqrt2\). This one-word tested entry is \(-1/2\), incompatible with any nonnegative \(p_{U,P}\) and \(\epsilon_w<1/2\). |
| Periodic-menu comparison | The earlier quarter-turn result retains its proper invariant quantum subcone, generated by the finite orbit of product states. This checks the distinction between an upper positivity bound and access to all positive pair states. It supplies no lower inclusion for the present finite contract. [Preserved periodic control](https://github.com/amaybaum/incompleteness/blob/62a83895420f6d217dcc3695cdb15667c10ffb5c/verification/programmes/oi-qm/reconstruction/k2-finite-gates-868-20261209/RESULT.md#L49-L61) |

## Disposition

- **Derived within the finite contract.** Bounded forward words and a finite product-test grid suffice for the stated spectral and trace distance estimates when the calibrations hold on the same input table. The finite Bell bound concerns complete behavior across a menu and uses a representation that can change the effects. The present test concerns spectral positivity in a fixed dictionary and makes no inference about Bell behavior under a changed representation. [Finite Bell scope](https://github.com/amaybaum/incompleteness/blob/62a83895420f6d217dcc3695cdb15667c10ffb5c/verification/programmes/oi-qm/bell/finite-bell-calibration-1060-20261209/RESULT.md#L31-L59)
- **Incompatible with the tested class.** A table below the proved minimum-eigenvalue threshold fails the calibrated contract. The swap passes product positivity and fails the allowed one-CNOT word test. This separation applies to calibrated table and gate classes. A dynamical model with other records, effects or preparation laws would need its own matched contract.
- **Requires independent premises.** The usable angle coverage, physical product-effect grid, matched preparation and a whole-word error bound on success events are assumptions of the quantitative comparison. Computing an ideal rotation or compiling an ideal word leaves these as physical obligations.
- **Unresolved.** O-K2 still needs a physically executing gate-and-product-test interface using one prepared input law and charging the whole attempt record, with calibrated errors through the full word. Full quantum state access and a physical composite law remain open. The paper result used zero trials and left the existing source stop in force. No new physical premises are adopted. [Native K2 result and limits](https://github.com/amaybaum/incompleteness/blob/62a83895420f6d217dcc3695cdb15667c10ffb5c/verification/programmes/oi-qm/reconstruction/native-gate-k2-865-20261210/RESULT.md#L12-L32) · [O-K2 source obligation](https://github.com/amaybaum/incompleteness/issues/868)
