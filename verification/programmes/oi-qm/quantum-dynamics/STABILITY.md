# How much use can a calibration support?

**E · #2088 and #1216 · analytical with a scalar Lean component.** Goal link to #1973 M1–M5. A calibrated probability, an error with every possible reference and a guarantee for a sequence require different tests. The strongest bounds below compare with specified unitaries.

## 1. Which errors compose?

Take total variation (TV) of complete record laws and the supremum over the actual tester class. A bound survives any surrounding procedure that keeps the resulting test in the class. If all hybrid experiments are defined and each single replacement costs at most \(\epsilon_i\) in **those** contexts, the final change is at most \(\min(1,\sum_i\epsilon_i)\) by telescoping. No quantum model is needed. TV on conditional classical outcomes at every common prefix gives the sharper \(1-\prod_i(1-\epsilon_i)\) by coupling until first disagreement. Independent rare flags versus no flags attain it. Unread quantum memory is outside this conditional classical hypothesis. For a selected event with probabilities \(p,q>0\), conditional TV can be as large as unconditional TV divided by \(\max(p,q)\). For \(p\ge q\), the norm on the selected part plus the mass difference is bounded by the full 1-norm. Rare branches need explicit accounting.

In the finite quantum model write \(D=\|\rho-\sigma\|_1/2\) and, for two channels, \(t\) for their largest output \(D\) on any joint input with the identity on a spectator (half diamond norm). Include classical labels as orthogonal blocks for instruments. Purify and use Schmidt decomposition to see that input dimension \(d\) suffices as reference dimension and pure probes attain the maximum. Common CPTP continuations contract \(D\) by pulling back effects. Thus the replacement argument covers arbitrary adaptive control when slots are fresh, or include all relevant memories in the slot bounds. A coherent control over an unknown implementation is a stronger interface, as the phase example in [HISTORIES](HISTORIES.md) shows.

**Exact angle budget.** Use the maximum over the same extended inputs of \(\arccos\|\sqrt{\rho}\sqrt{\sigma}\|_1\) for their two outputs. This angle contracts by dilation and discard and obeys the triangle inequality by taking optimal purifications of the endpoints relative to the same middle purification. Trace distance is at most its sine. Thus for slot budgets \(a_i\), worst final distance is at most \(\sin(\min(\pi/2,\sum a_i))\). With a common qubit available this is sharp. Choose opposing eigenphases \(\pm b_i\), \(0\le b_i\le a_i\), stopping the sum at \(\pi/2\). The least overlap modulus against identity is \(\cos b_i\) by convexity, reached on a balanced superposition. The phases add. Two angles of \(\pi/4\) give distance one, violating the classical product estimate if applied to per-slot quantum distances. The linear coefficient of the trace-distance sum is sharp for small total error.

**Memory trap.** Take a fresh fair sign on the phase \(e^{\pm i\theta Z}\) at each use versus a fair sign held fixed over the run. Single slots, including with references, both dephase with error \(\sin^2\theta\). On a plus input measured in X after \(N\) calls the minus rates are respectively \((1-(\cos 2\theta)^N)/2\) and \(\sin^2(N\theta)\). At \(\theta=\pi/(2N)\) the latter is one despite vanishing single-slot error sum. Two classical boxes can even give identical laws on every proper subset of \(N\) readings, by supplying uniform even versus odd parity strings. Joint temporal information matters.

## 2. Reference costs

For a channel difference \(L\) put \(C=(L\otimes{\rm id})([\Phi])\), using the normalized maximally entangled vector and \([v]=vv^\dagger\). Then
\[
 \|C\|_1/2\le t\le\min(1,d\|C\|_1/2).
\]
Every pure probe can be written as \((I\otimes\sqrt d B)\Phi\) with \(\|B\|_{\rm HS}=1\). Sandwiching proves the upper estimate. Constant replacements attain the lower one. Reporting a one only for a single distinguished basis vector compared to always zero attains the factor \(d\).

Even testing every standalone input can leave a factor \(d\) undetected. Set
\[
 \Phi_\pm(H)=(\mathrm{tr}(H)I_d\otimes I_2\ \pm H^T\otimes Z)/(2d).
\]
The Choi matrices are \((I\pm\mathrm{swap}\otimes Z)/(2d)\) up to factor order and give channels. The maximum distance with a reference of size \(k\) is \(\min(k,d)/d\). For Schmidt coefficients \(s_j\) of a pure probe the partial transpose has eigenvalues \(s_j^2,\pm s_i s_j\) for \(i<j\), hence distance \((\sum s_i)^2/d\). Equal coefficients attain the bound. In general \(t\le(2d-1)t_1\) with \(t_1\) the unassisted distance. Expand a Schmidt projector in matrix units. Each diagonal image costs at most \(t_1\) in half norm, each off-diagonal at most \(2t_1\) by expressing it as half the sum of two differences of superposition projectors with phases 0 and \(\pi/2\) and a unit phase on the second difference. Sum with weights \(s_i s_j\). No exact general ratio is claimed here.

Finite tomography also has a price. Suppose \(X=\sum_j\mathrm{tr}(H_j X)r_j\) for input states \(r_j\), \(Y=\sum_l\mathrm{tr}(M_lY)Q_l\) for output effects \(M_l\), Hermitian duals, and \(|\mathrm{tr}(M_l L(r_j))|\le b_{jl}\). Then \(t\le\frac12\sum_{jl}\|H_j\|_\infty\|Q_l\|_1 b_{jl}\). The reference coefficient of the input expansion has trace norm at most \(\|H_j\|_\infty\) by duality. Apply the output expansion and triangle inequality. If \(m\) probabilities are independently sampled with \(n\) Bernoulli trials each against known targets, add \(\sqrt{\log(2m/\alpha)/(2n)}\) per estimated discrepancy by Hoeffding and a union bound for confidence \(1-\alpha\). No correction for calibration drift is implied.

## 3. A sharp test against an ideal unitary

Take equal input and output dimension \(d\ge2\). Conjugate by the ideal inverse mathematically. Let \(F\) be the probability of passing the maximally entangled projector test against identity. For corrected Kraus operators \(K_i\),
\(F=\sum_i|\mathrm{tr}K_i|^2/d^2\).
This is entanglement fidelity for the maximally mixed input, not the Haar average pure-state fidelity, which is \((dF+1)/(d+1)\).

**Envelope.** With \(\tau=(\sqrt5-1)/2\) the sharp upper pass probability at distance \(t\) is given by
\[
 d\sqrt F\le d-2+h(t),\qquad
 h(t)=
 \begin{cases}
 2\sqrt{1-t^2}&0\le t\le 1/2,\\
 \sqrt{(1+t)/t}&1/2\le t\le\tau,\\
 1+\sqrt{1-t}&\tau\le t\le1 .
 \end{cases}
\]
The pieces join and decrease. Invert a lower bound on \(F\) to upper-bound \(t\), clipping at one. A high average score need not be a uniform guarantee in growing dimension.

**Proof via one contraction.** Unitarily mix the Kraus list to put the whole trace vector into one term \(A\) with \(\mathrm{tr} A=d\sqrt F\). It is a contraction. Take a pure optimal extended probe \(v\), \(w=(A\otimes I)v\). For \(t>0\) the difference of the ideal pure projector and actual output has just one positive eigenvalue \(t\). Dropping the other Kraus terms increases this difference in operator order. Write \(\rho\) for the reduced input, \(\alpha=\mathrm{tr}(\rho A)\), \(\beta=\mathrm{tr}(\rho A^\dagger A)\). The two eigenvalues of \([v]-[w]\), padding by zero if needed, have sum \(1-\beta\) and product \(|\alpha|^2-\beta\le0\). Evaluating the quadratic at \(t\) gives
\[
 |\alpha|^2\le(1-t)(t+\beta).
\]

Preserve \(\alpha\) and increase or preserve \(\beta\) while reducing \(\rho\) to a pure state. On support rank \(r\ge2\) there are \(r^2>3\) real parameters in a Hermitian perturbation, with only three equations for trace and complex \(\alpha\). Choose a nonzero solution with the sign favoring \(\beta\). Move to the first loss of rank, which occurs at finite step since the perturbation is traceless, and repeat. This is a reduction for the **relaxed inequality**. The original maximizing input may require a reference.

Write \(A u=\alpha u+\sqrt z\,v'\) on the resulting pure ket \(u\) with \(v'\perp u\) unit. Put \(a=|\alpha|,\ y=\sqrt{1-z}\). The column and row norms bound \(a\le y\) and \(|\langle v'|A|v'\rangle|\le y\). Complete the basis. Therefore
\[
 d\sqrt F\le d-2+a+y,\qquad
 0\le a\le y\le1,\quad t a^2+(1-t)y^2\le1-t^2 .
\]
For \(t\le1/2\) the weighted sum dominates \((a^2+y^2)/2\). For \(0<t<1\), weighted Cauchy gives \(t(a+y)^2\le1+t\). For \(t\ge\tau\), put \(s=\sqrt{1-t}\le t\). If \(a>s+1-y\) then \(t(a^2-s^2)>(1-t)(1-y^2)\), by expansion using \(ts\ge s^2\) and \(y\le1\), a contradiction. This proves the three pieces, with \(t=0\) immediate. [Envelope.lean](Envelope.lean) checks this scalar stage. An independent trace-norm derivation is retained with the first attempts.

**Attainment.** Use one active plane, extending the first operator by identity and any others by zero.

1. On the first interval a real plane rotation by \(\arcsin t\) has trace \(2\sqrt{1-t^2}\) there and moves a basis projector by distance \(t\).
2. In the middle put \(c=\sqrt{t+t^2},\ s=\sqrt{1-c^2},\ v=c|0\rangle+s|1\rangle,\ z=-s|0\rangle+c|1\rangle,\ b=(1-t)/t\). Use
\[
 K_0=|1\rangle\langle z|+b|0\rangle\langle v|,\qquad
 K_1=\sqrt{1-b^2}|z\rangle\langle v|.
\]
   Their effects sum to identity. Their plane traces are \(c(1+b),0\). On input \(|0\rangle\) the \(v\) test changes from \(c^2\) to \((bc^2-s^2)^2=t^2\), a gap \(t\).
3. Finally damp \(|1\rangle\) into \(|0\rangle\) with probability \(t\) using \(\mathrm{diag}(1,\sqrt{1-t})\) and \(\sqrt t|0\rangle\langle1|\). The input \(|1\rangle\) witnesses distance \(t\).

Every example thus has distance at least \(t\) and the stated pass probability. Strict decrease forces equality. A rotation or ordinary amplitude damping alone misses the middle. The claim is about the envelope, with no classification of all optimizers.

## 4. One test of an entire process, with arbitrary private memory

**Model.** A causal quantum process has \(n\) fixed slots, each with input and output dimension \(d_i\). The same initial private memory and the same interaction laws apply in calibration and use. Tester and process start independently. The tester may store quantum references, adapt and rewire coherently. Every influence crosses the named wires. Count unconditional final records, including failures. Absorb each known ideal unitary into an output correction. Absorb trivial dimension-one slots into neighboring memory evolution. Put \(L=\sum_i d_i\). The empty case has zero error.

In one common experiment supply independently prepared normalized maximally entangled pairs, one half to each slot, keeping all outputs and reference halves. Project each such pair onto its ideal pure state. Write \(p_i\) for the probability the first \(i\) pass, \(p_0=1,\ F=p_n\), and \(\delta_i\) for the individual failure probabilities in that experiment. No conditional discarding or resetting. Let \(D_*\) be the largest final trace distance over arbitrary adaptive testers versus the independent ideal gates.

**Polynomial bound and sharp leading term.** With \(\epsilon=1-F\),
\[
 D_*\le\sum_i\sqrt{d_i(p_{i-1}-p_i)}
 \le\sqrt{L\epsilon}\le\sqrt{L\sum_i\delta_i}.
\]
For \(F>0\) a stronger small-error estimate is
\[
 D_*\le\sqrt{L(-\log F)/2}+\tfrac32 L(-\log F).
\]
Thus \(D_*\le\sqrt{L\epsilon/2}+O(L\epsilon)\) for \(L\epsilon\to0\), with optimal leading constant. Bound all distances also by one. These are sufficient bounds, without a claim of exact finite-error optimization across multiple slots. In particular \(F=1\) forces equality in **every** adaptive experiment in this model.

### Prefix comparison

Purify the lab, the initial memory \(m_0\) and every evolution by retaining all local environments. A slot is an isometry \(V_i:A_i M_{i-1}\to A_i M_i\). Including a record in the tester and controlling on it covers adaptive measurements. Define
\[
 m_i=\frac1{d_i}\sum_j(\langle j|\otimes I)V_i(|j\rangle\otimes m_{i-1}).
\]
Contracting with the Bell tests gives \(\|m_i\|^2=p_i\). On an arbitrary lab input the operator from the ideal comparison at the previous cut has residual
\[
 R_i=V_i(\,\cdot\,\otimes m_{i-1})-(\,\cdot\,\otimes m_i),\qquad
 \|R_i\|_{\rm HS}^2=d_i(p_{i-1}-p_i).
\]
This is an orthogonal projection in Hilbert–Schmidt inner product, or follows by expansion. Operator norm with a reference is bounded by the same Hilbert–Schmidt norm of \(R_i\) on the wire. Compare actual joint pure vector \(\psi_i\) with ideal lab vector \(\phi_i\otimes m_i\). Isometries transport previous error without growth and the new term is bounded by \(\|R_i\|_{\rm HS}\). Hence the norm difference is bounded by the displayed sum. Project off the ideal lab ray. Its failure probability is bounded by that sum squared, proving the first inequality by purification. Cauchy–Schwarz and the union bound finish the proof. This works even when some \(p_i=0\).

A finite refinement uses the same norm comparison. If its right side is \(A\) and \(F>0\), the real overlap with the normalized ideal vector is at least \((1+F-A^2)/(2\sqrt F)\). Thus
\(D_*^2\le1-[1+F-A^2]_+^2/(4F)\).

### Why the small-error constant improves

Normalize \(\mu_i=m_i/\sqrt{p_i}\) and put \(f_i=\sqrt{p_i/p_{i-1}},\ \eta_i=d_i(1-f_i),\ r_i=\sqrt{2\eta_i},\ A=\sum r_i\). Let \(K_i\) be the block of \(V_i\) from \(\mu_{i-1}\) to \(\mu_i\). It is a contraction with real trace \(d_i f_i\). The difference from the step carrying the ideal input to itself times \(\mu_i\), on incoming memory \(\mu_{i-1}\), has squared Hilbert–Schmidt norm \(2\eta_i\). The block from the orthogonal incoming memory into \(\mu_i\) has norm at most \(r_i\). Its product with its adjoint is bounded by \(I-K_i K_i^\dagger\), whose trace is at most \(2\eta_i\) by expanding \(\|I-K_i\|_{\rm HS}^2\).

For such a contraction the part of \((K_i\otimes I)v\) perpendicular to any unit input \(v\) has norm at most \(\sqrt{\eta_i}\). For a wire ket, write that norm as \(b\) and use the row and column argument of §3. It gives \(d_i-\eta_i\le d_i-2+2\sqrt{1-b^2}\). Hence \(b^2\le\eta_i\). With a reference use the same rank reduction holding the complex expectation fixed and increasing the squared output norm. This can only increase the perpendicular component.

Project the actual state onto private direction \(\mu_i\), giving lab amplitude \(a_i\), missing weight \(t_i=1-\|a_i\|^2\) and perpendicular size \(y_i=\|(I-[\phi_i])a_i\|\). Normalized prefix comparison gives \(\sqrt{t_i}\le\sum_{j\le i}r_j\). Apply the last contraction estimate to the normalized incoming amplitude when nonzero. Its parallel part is a scalar times that amplitude with modulus at most one. The new perpendicular part costs at most \(\sqrt{\eta_i}\) and return from orthogonal memory costs at most \(r_i\sqrt{t_{i-1}}\). Lab isometries preserve the comparison. Consequently
\[
 y_i\le y_{i-1}+\sqrt{\eta_i}+r_i\sqrt{t_{i-1}},\qquad
 y_n\le A/\sqrt2 + A^2/2,\quad t_n\le A^2,\quad
 A^2\le L\sum_i 2(1-f_i)\le L(-\log F).
\]
The final lab state is \([a_n]\) plus a positive matrix of trace \(t_n\). Subtracting just \([a_n]\) from the ideal projector bounds the positive trace above by \((t_n+\sqrt{t_n^2+4y_n^2})/2\le t_n+y_n\). This proves the improvement.

**Sharpness.** Independent unitary errors with phases \(\pm\lambda d_i\) on two basis states and zero elsewhere allow a coherent tester to propagate the same balanced superposition, changing encodings if necessary. It achieves \(|\sin(\lambda L)|\). At fixed dimensions
\[
 F=\prod_i[1-2(1-\cos(\lambda d_i))/d_i]^2,\qquad
 1-F=2\lambda^2 L+O(\lambda^4).
\]
The same expansion holds for \(\sum\delta_i\). The limiting squared ratio is \(1/2\) in both bounds. Replacing the full bound by \(\sqrt{L\epsilon/2}\) at every error is unjustified, already for complete qubit damping (\(F=1/4,\ D_*=1\)).

**What this costs.** With \(m\) independent repetitions of the entire calibration and no failures, a one-sided \(1-\alpha\) lower confidence bound is \(F\ge\alpha^{1/m}\). Achieving \(D_*\le\gamma\) by the first estimate suffices if \(\alpha^{1/m}\ge1-\gamma^2/L\). Thus the all-pass protocol needs order \(L\log(1/\alpha)/\gamma^2\) repetitions at small error, and \(n\) calls per repetition. This presupposes stable restarts **between** repetitions, trusted links and accurate verification. A private counter that acts perfectly only on first use fools independent reset calibrations. A flag distinguishing test from actual use defeats even the common experiment. Pure unitary targets matter. Mixed one-slot marginals allow the opposite echoes of [HISTORIES](HISTORIES.md).
