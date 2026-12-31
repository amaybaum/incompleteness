# When identical channels predict opposite ports

**D · #2088, #1995 · analytical models.** Goal link to #1973 M3–M5. Ask which temporal and coherent compositions the instantaneous state and probability laws actually constrain. All examples below can be run in ordinary finite quantum theory, given the operations specified. None is evidence of a violation of that theory.

## 1. One apparatus with a delayed marker

Use paths 0,1 prepared in $|+\rangle$, a marker initially in $|0\rangle$, a phase $Z(a)=\mathrm{diag}(1,e^{ia})$, a controlled rotation $V_\theta=\mathrm{diag}(I,R_\theta)$, $R_\theta=\exp(-i\theta Y)$, and a final X port test $x=\pm1$. Write $U(a,\theta)=(Z(a)\otimes I)V_\theta$, $0\le\theta\le\pi/2,\ c=\cos\theta,\ s=\sin\theta$. Provide a delay line and a path swap for the modes below. The output before the port test is
$(|0\rangle m_0+e^{ia}|1\rangle m_1)/\sqrt2$
with $m_0=|0\rangle,\ m_1=c|0\rangle+s|1\rangle$. For marker effects $Q_r$ summing to identity,

$$
 p(x,r)=\tfrac14\big(\langle m_0|Q_r|m_0\rangle+\langle m_1|Q_r|m_1\rangle+
 2x\,\mathrm{Re}[e^{ia}\langle m_0|Q_r|m_1\rangle]\big).
$$

The local readouts act by identity on the other wire and may occur in either order. Its unconditioned marginal is unchanged, while selection can steer it. Summing gives $p(x)=(1+xc\cos a)/2$. The difference of marker projectors has eigenvalues $\pm s$, so optimal equal-prior guessing bias is $s$. Pure balanced visibility squared plus this bias squared equals one. Restricted readings can do worse.

* Sort the delayed marker in the basis $(m_0+t m_1)/\sqrt{2(1+tc)}$, $t=\pm1$. The weight is $(1+tc)/2$ and $p(x\mid t)=(1+xt\cos a)/2$ for positive weight. At $c=1$ complete the basis arbitrarily. No unconditional earlier count changes.
* Before detection undo the marking on that marker to recover visibility one, provided no independent copy remains. With $n$ forward passages of the same path without detection, the signed cosine coefficient is $\cos(n\theta)$ on reuse versus $c^n$ with fresh markers by taking one overlap or a product. Two full markings give a reversed fringe versus a flat one.
* For fresh paths with detection after each shot, the marker operator is $K_x=(I+x e^{ia}R_\theta)/2$. Its common Y eigenbasis gives the entire reused record law

$$
 p_{\rm keep}(x_1,\ldots,x_n)=\tfrac12\sum_{y=\pm1}\prod_j
 \frac{1+x_j\cos(a_j-y\theta)}2 ,
$$

  where each factor includes its own denominator 2. Fresh markers multiply the one-shot marginals. All the individual path histograms agree at predetermined settings. The two-port covariance on reuse is $s^2\sin a_1\sin a_2$. At $a_1=a_2=\pi/2$ the equal-port probability is $(1+s^2)/2$ versus $1/2$. At full marking the all-equal event for $n$ such shots has probability one versus $2^{1-n}$. These path-only observations have a classical simulation with one retained random sign.

**Sharp two-call comparison with path access only.** The total variation achievable by any adaptive quantum laboratory with references is exactly $s^2/2$. Tracing the unchanged Y index selects the same sign on bra and ket even with interventions on path and private laboratory memory. The kept process uses one sign for both calls, fresh uses two independent signs. Put $\Delta_j$ equal to the difference of the two path conjugations by $Z(a_j\mp\theta)$, with identity on untouched memory. Subtracting the outputs for an intervening channel $\Gamma$, including any retained labels, gives $\Delta_2\Gamma\Delta_1(\rho)/4$. Known phases may be incorporated into laboratory controls. Pure inputs with path-one weight $p$ give overlap modulus $|1-p+p e^{2i\theta}|\ge c$, so $\|\Delta_j(H)\|_1\le2s\|H\|_1$ by spectral decomposition of Hermitian $H$. Contraction and division by two for trace distance give the bound. The equal-port event attains it. This comparison excludes access to the marker even at the end.

## 2. Even all uninterrupted intervals can agree

Now grant full fresh path-marker probes, reference systems and joint testing. Keep the same marker in both hypotheses. Group calls into known pairs. In each pair draw a private uniform $r\in\{0,\pi/2,\pi,3\pi/2\}$ independently. Implement phases

$$
 a_1=\phi_1+r,\qquad a_2=\phi_2+r+b,\qquad b\in\{0,\pi\}.
$$

The bit $b$ specifies the device. A diagonal four-state memory driving a phase setting suffices. The random drive has no accessible tap. The marker rotations and programmed phases are arbitrary within this layout.

Each slot offset is uniform and each whole-pair sum $2r+b$ is uniform on $0,\pi$ modulo $2\pi$. All hidden phases commute with the marking gates. Any nonempty uninterrupted interval, including ones crossing pairs, is the programmed joint evolution followed by complete dephasing between path blocks. A touched pair contributes a phase with zero first moment, independently across pairs. This proves equality **of channels**, with reference, for fresh external inputs and no intervening noncommuting controls. It does not assume that every conditional future given earlier laboratory observations is identical.

Insert a swap between two calls of a pair with the same marking angle:

$$
 U(a_2,\theta)(X\otimes I)U(a_1,\theta)
 =e^{ia_1}\big[Z(\phi_2-\phi_1+b)X\otimes R_\theta\big].
$$

Each path rotates the marker once. For equal programmed phases the plus input exits plus with certainty at $b=0$, minus with certainty at $b=\pi$. The product of calibrated dephasing channels gives fair ports. Both predictions of the actual devices are quantum. The failure is the inference of independent composition from interval tomography.

To retain visible one-stage fringes, bypass the entire hidden drive with probability $1-p$ independently per pair, with the same rule for both devices. A single stage has visibility $(1-p)c$ and nonempty erased subensembles have visibility $1-p$. Uninterrupted intervals still agree. Echo minus rates are 0 and $p$. For $N$ complete pairs the optimal total variation is $1-(1-p)^N$, even with feedback. All-bypass is a common component and detecting any minus attains its complement. The claim requires a fixed pair schedule and no intervention on the hidden drive.

## 3. What suffices for temporal composition?

Knowing the effects and even the discarded channel can fail. A fair coin instrument returning $|x\rangle_X$ on reporting $x$ and one returning $|-x\rangle_X$ both have effects $I/2$ and nonselective output $I/2$ independent of the local input. On a joint state the common output is $(I/2)\otimes\mathrm{tr}_{\rm path}(\rho)$, retaining the reference marginal. The next X answer agrees always or never. Full branch tomography distinguishes them. The echo survives even complete isolated channel tomography.

If the state at a cut includes all carriers needed to predict future conditional probabilities, and the same outcome map applies after every permitted past yielding that state, the chain rule gives

$$
 p(x_1,\ldots,x_n)=\mathrm{tr}\,[\mathcal I^{(n)}_{x_n}\cdots
 \mathcal I^{(1)}_{x_1}(\rho)] .
$$

Settings may depend on earlier answers. For one fixed map per action, substitutability must cover **different histories** with the same retained state and future actions, or relevant history must itself be included in the state. Equality only within a fixed recorded history gives a history-indexed rule. A fair bit can leave the visible ket at 0 in both branches while a private bit repeats that earlier result on the next call. No single map on the ket accounts for both conditional answers. With the conditional comparisons in [EXTENSIONS](EXTENSIONS.md) each resulting branch admits a CP explanation. If apparatus memory remains relevant it must be propagated or the state enlarged. A closed state for prediction need not be the smallest visible system. This is an operational premise about cuts, not the imposition of fundamental microscopic reversibility.

**A calibration that does see memory.** In a finite causal quantum process with the same starting memory, independent of the tester, no undeclared side channels and no signal announcing calibration, feed half of a fresh maximally entangled pair to each input slot and store *all* outputs and other halves. This common state determines all adaptive tester probabilities for that process. One proof links each intended live input to the stored reference for that slot by a normalized Bell projection. The identity

$$
 (\langle\Phi|_{LR}\otimes I_A)(|\psi\rangle_L\otimes|\Phi\rangle_{RA})=|\psi\rangle_A/d
$$

holds also with arbitrary entangled coefficients. Acting only on the outside lab commutes with the unused internal operations. Defer the links, keep the successful branch and multiply probabilities by $\prod d_i^2$. This gives the tester on the stored state including earlier external records. The success rule is independent of the fed states. This is a mathematical tomography argument, not a free postselection resource. If attempting a reconstruction from weaker premises, one needs substitutability of the successful teleportation link in every such history including its timing and garbage, as well as calibrated joint lab operations. Assuming it for all contexts is a strong physical condition.

If each output-reference pair **in that one experiment** has a pure unitary Choi state, positivity forces a product of the pairs. Thus the process acts like those independent gates for every permitted wiring, regardless of hidden memory. [STABILITY](STABILITY.md) gives an error bound that avoids multiplying rare success denominators. Pure outputs in separately initialized one-slot tests do not establish this conclusion.

## 4. Amplitudes and interference

Products of linear maps along a specified sequence now follow by composition. A closed pure circuit with a specified coherent implementation has transition amplitudes. Inserting a resolution of identity between its linear operators multiplies their complex matrix entries along each path and sums over intermediate indices. Unitary channels alone lose relative phases. For example $U$ and $-U$ agree on every isolated input including spectators, but controlling them on a path can exchange two ports. A coherent path control or a common dilation must carry the missing relative phase. A mere change of internal basis leaves the sum invariant by the identity resolution. Summing Kraus alternatives as amplitudes after discarding their distinguishing environment makes a different experiment.

For fixed incident normalization, common initial state, detected effect $F$, and subset implementation $C_S=\sum_{h\in S}C_h$ in a common output space including all records,

$$
 p(S)=\mathrm{tr}(F C_S\rho C_S^\dagger)
 =\left\|\sum_{h\in S}F^{1/2}C_h\rho^{1/2}\right\|_{\rm HS}^2.
$$

A single mask of orthogonal arm projectors between fixed operations suffices. Count absorption as failure. Expansion contains pairs at most. Every third difference vanishes, including with a constant background. Additivity requires all real pair cross terms zero. A readout block diagonal in orthogonal record spaces, including one that ignores the records, guarantees this. For cancellation uniformly under arbitrary relative phase changes the complex cross terms must vanish. At one fixed phase, an erasing effect can give accidental cancellation too. Equal real amplitudes with orthogonal record kets $|0\rangle,|1\rangle$ and projection on $(|0\rangle+i|1\rangle)/\sqrt2$ give a purely imaginary cross term. Erasing or selecting records changes the effect.

* With three paths, prepare and test $u=(1,1,1)/\sqrt3$. One mask gives $|S|^2/9$, third difference zero. Reuse that same mask with a transmitted projection onto $u$ between passes. The intensity becomes $|S|^4/81$, with $p(123)-\sum p(ij)+\sum p(i)-p(\varnothing)=4/9$. The knob now selects ordered pairs in $S\times S$. Changing the normalization by transmitted flux also invalidates the inference.
* Conversely for $0<t\le1/5$, assign empty zero, singles $t$, pairs $4t,4t,0$, triple $5t$. Every entry is an ordinary binary probability realizable separately by diagonal qubit states. The third difference vanishes and every isolated pair obeys the two-vector bounds. No common vectors generate these squared norms. The first two pairs require equality of all three vectors and the last requires opposite signs.

More generally with zero empty value a finite set function comes from squared norms of additive vectors exactly when **all** subset coefficients of order greater than two in its inclusion-exclusion expansion vanish and the real symmetric matrix with diagonal $p(i)$ and off-diagonal $(p(ij)-p(i)-p(j))/2$ is positive semidefinite. Necessity is expansion. Sufficiency follows by Gram factorization and inversion of inclusion-exclusion. This certifies an abstract norm model only. Real vectors suffice, so even this criterion does not select complex scalars or a physical interferometer.
