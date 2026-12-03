# Exact instrument-error threshold for the fixed two-state comparison

For the four exact \(X\)- and \(Z\)-eigenstate preparations and the experiment family \(W_1\), the smallest consistent instrument error admitting exact two-state diagonal record laws is
\[
 r_{I,*}=1/\sqrt{2}\qquad (r_P=0,\ \varepsilon=0).
\]
Here \(r_I\) is the **unhalved diamond norm** of the outcome-flagged instrument, including the output state. This resolves the instrument axis of Q1-C. The calculation concerns classicalization of the assigned quantum target in the fixed dimension \(d=2\). The native realization, the joint preparation/instrument error frontier, and nonzero record tolerance have separate requirements. Physical measurement sourcing remains NOT PASSED. [Accepted plan, Q1-C](https://github.com/amaybaum/incompleteness/blob/f6ffd117a385818427485d72ba74c5ac2eef906d/verification/programmes/oi-qm/approximation/finite-precision-equivalence-914-20261202/PLAN.md#L220) · [Reviewed instrument-axis bracket, section 3.1(d)](./RESULT.md) · [Repair, D2](./03-REPAIR-RESULT.md) · [Scope and authorization](https://github.com/amaybaum/incompleteness/issues/1216#issuecomment-7385600693)

## Lower bound from the four preparations

Reuse section 3.1(d)'s single-read obstruction. In a two-state comparison each preparation \(i\) is represented by a scalar \(q_i\). Its probabilities for the two first reads form a point on one affine line as \(q_i\) varies. Write either binary quantum plus effect as \(E'_{n,+}=(c_n I+a'_n\cdot\sigma)/2\), for nominal axis \(n=x,z\). Take differences of the probability pairs for the preparations \(+x,-x\) and for \(+z,-z\). Their two difference vectors must be collinear, so the two rows \(a'_{x,xz},a'_{z,xz}\), projected onto the \(xz\) plane, also span at most one line through the origin. A zero row is allowed.

For a line making angle \(\theta\) with \(x\), the distances of \(x,z\) from it are \(|\sin\theta|,|\cos\theta|\). At least one distance is at least \(1/\sqrt2\). Discarding the quantum output and keeping the flags gives a diamond distance from the ideal read of at least \(2\|E'_{n,+}-P_{n,+}\|_\infty\), where \(P_{n,\pm}=(I\pm n\cdot\sigma)/2\). A product input eigenstate of the effect difference attains this flag-only distance. The bound is at least \(|a'_{n,xz}-n|\), since the bias and the unused Bloch component cannot reduce it. Both settings must fit the same radius. The full experiment family contains these first reads.

## A calibrated instrument attaining the bound

Set \(m=(x+z)/\sqrt2\), \(a=(x+z)/2=m/\sqrt2\), and \(E_\pm=(I\pm a\cdot\sigma)/2\). For each nominal read \(n=x,z\), use the fixed instrument
\[
 J_{n,\pm}(\rho)=\operatorname{tr}(E_\pm\rho)\,P_{n,\pm}.
\]
The effects are positive and sum to the identity. Each branch measures an effect and prepares a fixed state, so it is completely positive, and the sum preserves trace. The corresponding ideal Lüders branch is \(L_{n,\pm}(\rho)=\operatorname{tr}(P_{n,\pm}\rho)P_{n,\pm}\). The output following a given flag is the same in both instruments. This uses the accepted envelope's freedom to vary the measurement effects independently of those output states. Requiring the perturbed instrument itself to be a sharp rotated Lüders read would define a narrower envelope. Use the exact active Hadamard \(H\) throughout.

Write \(D=E_+-P_{n,+}=(a-n)\cdot\sigma/2\). For any input operator \(T\) on the qubit and an ancilla, the output difference has two orthogonal flag blocks \(P_{n,+}\otimes B\) and \(-P_{n,-}\otimes B\), with \(B=\operatorname{tr}_S[(D\otimes I)T]\). By trace-norm duality, \(\|B\|_1\leq\|D\|_\infty\|T\|_1\): a test contraction \(K\) on the ancilla pairs with \(B\) via \(D\otimes K\) on the input. The output trace norm is \(2\|B\|_1\). An extremal eigenstate of \(D\) with a trivial ancilla attains the upper bound. Consequently
\[
 \|J_n-L_n\|_\diamond=2\|D\|_\infty=|a-n|=1/\sqrt2
 \qquad(n=x,z).
\]
The Hadamard has zero calibration error. These same three instruments are used across all preparation labels, histories and protocol lengths.

## One diagonal model for the complete records

Represent a qubit state with Bloch vector \(b\) by the classical probability \(q=(1+m\cdot b)/2\) of the first of two states. Conjugation by \(H\) exchanges \(x\) and \(z\) and preserves \(m\), so the classical Hadamard operation is the identity on \(q\). The plus probability for either read is
\[
 p_+(q)=\tfrac12\bigl(1+(2q-1)/\sqrt2\bigr), \qquad p_-(q)=1-p_+(q).
\]
On outcome \(s\in\{+1,-1\}\) the next scalar is \(q_s=(1+s/\sqrt2)/2\), since \(m\cdot n=1/\sqrt2\) for either axis. This is one valid two-state stochastic instrument. On each pure classical state \(q=0,1\), produce the outcome with probability \(p_s(q)\), then place the output in the fixed classical distribution with first-state probability \(q_s\). Affinity supplies its action on every input mixture.

Starting from any of the four preparations, the two descriptions give the same next-outcome distribution and the same encoded state after each possible outcome. Induction on the histories gives equality of the full record laws, including adaptive settings, stopping, an omitted middle read and intervening active Hadamards in \(W_1\). Thus the single-read lower bound is attained even with the sequential requirements and one calibration. This construction supplies no physical error scale and no observer operation outside the existing native interface. Whether \(T_R\) obeys its proposed composition rule (c) and whether a single physical interface meets both directions of operational equivalence remain open. The argument uses exact algebra and no numerical optimization.
