# Analytical erasure result — sharp visibility for a fixed binary marker read

**Conditional paper result.** In the reviewed reciprocal marker fixture, the maximum conditional port-energy visibility is \(2/\pi\) over all fixed binary read kernels with two equal-weight labels. Equality holds exactly when the effective read labels a half-circle of marker phases, apart from sets of measure zero. The reviewed action bins attain the bound, with contrasts \(\mp 2\sin\phi/\pi\). The full earlier record is preserved when all late outcomes and statuses are summed at matched prefixes. [Accepted plan](03-ERASURE-BOUND.md) · [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7354364964)

## Fixed carrier, preparation and read

Keep the earlier both-open two-port fixture, matched incident energy \(E_*>0\), common absolute launch-phase law, and reciprocal contact \(H_{\rm int}=gI_RI_M\) with \(J=E_*/\omega\), \(I_R=J/2\), duration \(T_c=\pi/\omega\), and area \(gT_c=2\pi/J\). Keep the reviewed uniform \(I_M/J\) on \([1,2)\), independent of the delay setting and with the established narrow marker angle for Tagging and uniform marker angle for Sham, each independent of action. The contact preserves both actions, advances the marker angle by \(\pi\) after subtracting free rotation, and adds the signal phase \(\xi=2\pi I_M/J\bmod 2\pi\). Its ideal actuator adds the interaction energy at switch-on and removes the same amount at switch-off. The matched signal trajectories and transient work are part of the comparison. [Reviewed flow and controls](https://github.com/amaybaum/incompleteness/blob/18c478aa83ab0127f7b84ead49ff27ca5599b624/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/2-WHICH-PATH-RESULT.md#L5-L64)

The signed relative phase is \(\phi=\omega\Delta\), corresponding to a right amplitude factor \(e^{-i(\phi+\xi)}\) after correcting the common reference. Thus at the fixed port cut \(t_S\), in units of incident energy,

\[
X_\phi(\xi)=\cos(\phi+\xi),\qquad
u_\phi(\xi)=(U_0,U_1)=\left(\frac{1+X_\phi(\xi)}2,\frac{1-X_\phi(\xi)}2\right).
\]

The throughput is one and the reject energy is zero on every prepared trial. The phase measure is \(d\nu=d\xi/(2\pi)\) at each delay, with samples \(0,\pi/2,\pi\) and the stipulated continuous sweep for visibility. Read the decoupled marker at \(t_M=t_S+T_c\), with the earlier record committed and no late port contact. These are the same cuts and response used in the reviewed erasure paper. [Reviewed preparation, cuts and response](https://github.com/amaybaum/incompleteness/blob/4cfbbd1c44b38b6bb9a499bdb89487793a8f7560/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/4-ERASURE-RESULT.md#L5-L16)

Represent the late binary read by its fixed effective probability \(w(\xi)\) of the plus label, obtained by averaging conditional auxiliary states, marker variables and read randomness at phase \(\xi\). The minus probability is \(1-w(\xi)\). Allow every measurable \(0\le w\le1\) with \(\int w\,d\nu=1/2\). The same effective kernel applies at every \(\phi\), with no input from the earlier port outcome or delay setting. The full prepared cohort carries the two labels. Any extra statuses that refine labels remain in the record under a fixed total assignment. A change in preparation, throughput, effective read or retained cohort changes the stated comparison.

## Harmonic optimization

Let \(Z(w)=2\int e^{i\xi}w(\xi)\,d\nu\). The normalized conditional laws on phase are \(2w\,d\nu\) and \(2(1-w)\,d\nu\). The full uniform first harmonic is zero, giving

\[
C_+(\phi)=\mathbb E[X_\phi\mid +]=\operatorname{Re}\bigl(e^{i\phi}Z(w)\bigr),\qquad
C_-(\phi)=-C_+(\phi).
\]

Here \(C_b\) equals the difference of the branch mean energies divided by their sum because the sum is one. The mean pair is \(((1+C_b)/2,(1-C_b)/2)\) in branch \(b\). The conditional port visibility, defined by the maximum minus the minimum divided by their sum over the sweep, is \(|Z(w)|\) at either port in either branch. The two means occur with weights \(1/2\) and average to \((1/2,1/2)\).

If \(Z(w)=0\), the visibility is zero. Otherwise take \(\alpha=\arg Z(w)\), \(h(\xi)=\cos(\xi-\alpha)\), and \(A_\alpha=\{\xi:h(\xi)>0\}\). This set has \(\nu\)-measure \(1/2\). The projection in direction \(\alpha\) gives \(|Z(w)|=2\int h w\,d\nu\). The deficit of this projected integral compared with the half-circle indicator is

\[
\int h(\mathbf 1_{A_\alpha}-w)\,d\nu
=\int_{A_\alpha}h(1-w)\,d\nu+\int_{A_\alpha^c}(-h)w\,d\nu\ge0.
\]

Since \(\int_{A_\alpha}h\,d\nu=\frac1{2\pi}\int_{-\pi/2}^{\pi/2}\cos x\,dx=1/\pi\), the bound is \(|Z(w)|\le2/\pi\). Equality forces both nonnegative deficit integrals to vanish. The sign of \(h\) is strict away from its two null endpoints, so \(w=\mathbf 1_{A_\alpha}\) almost everywhere. Conversely, for any half-circle of this form, the odd imaginary part integrates to zero in its centered coordinate and \(Z(\mathbf 1_{A_\alpha})=(2/\pi)e^{i\alpha}\). This proves the bound and its equality condition. Exchanging labels shifts the center by \(\pi\). An effective probability of zero or one requires the averaged response probabilities to agree with it almost surely at that phase. Genuine label randomness on a positive-measure set of phases therefore lowers the visibility below the optimum.

The reviewed Low action bin \(I_M/J\in[1,3/2)\) selects \(\xi\in[0,\pi)\). Taking it as plus gives \(\alpha=\pi/2\) and \(Z=2i/\pi\), so \(C_{\rm Low}=-2\sin\phi/\pi\) and \(C_{\rm High}=+2\sin\phi/\pi\), with exact half weights. The Low contrasts at \(0,\pi/2,\pi\) are \(0,-2/\pi,0\), and High gives the opposite. A half-circle centered at zero would instead align the cosine with the original phase axis at the same bounded amplitude. The assigned quantum event comparison uses half weights and conditional port-0 probabilities \((1\pm\cos\phi)/2\), giving unit contrasts of opposite sign at \(\phi=0\). Phase alignment leaves the amplitude gap in the energy comparison. [Fixed-bin and event references](https://github.com/amaybaum/incompleteness/blob/4cfbbd1c44b38b6bb9a499bdb89487793a8f7560/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/4-ERASURE-RESULT.md#L21-L56)

## Complete earlier marginal

For any set \(B\) of earlier port pairs, the plus joint weight is \(\int\mathbf1_B(u_\phi(\xi))w(\xi)\,d\nu\). The minus weight uses \(1-w\). Their sum is the full unconditioned pushforward of \(\nu\) by \(u_\phi\). In particular \(X_\phi\) has the same arcsine density \(1/(\pi\sqrt{1-x^2})\) on \((-1,1)\) for each requested late read, and \(U_1=1-U_0\). Equality of the earlier pair distributions is established across all bins, beyond equality of two mean energies.

For a fixed delay \(\phi\), let \(R_S=H_\phi(\lambda)\) record the complete earlier history and \(\mu_\phi\) be the common matched-prefix law across late requests \(d\). It can include failed launch, eligibility, preparation, actual setting and timing, throughput, rejects, and retained side records. For the complete normalized late response \(K_d(dy\mid\lambda)\) on records \(\mathcal Y\), including every label, status, delivered choice and side field,

\[
\Pr(R_S\in A, Y\in\mathcal Y\mid d,\phi)
=\int \mathbf1_{\{H_\phi(\lambda)\in A\}}\int_{\mathcal Y} K_d(dy\mid\lambda)\,d\mu_\phi(\lambda)
=\Pr_{\mu_\phi}(R_S\in A).
\]

This argument retains unavailable, failed, ambiguous, out-of-range and unread statuses even where their physical rates remain unsourced. The ideal binary optimization uses the stipulated prepared response and gives two exhaustive equal-weight labels. If a distinct status is left unassigned to a label, the full record retains that status and the scored menu has changed. A subset of successful reads weights \(\mu_\phi\) by \(q_d(\lambda)=\Pr(\mathrm{success}\mid\lambda,d)\) and normalizes by \(\int q_d\,d\mu_\phi\) when positive. This can change the earlier record law through phase-correlated delivery. A request correlated with the prefix can also change the law used in the comparison. Neither selection is used in the fixed binary bound. [Earlier marginal and selection boundary](https://github.com/amaybaum/incompleteness/blob/4cfbbd1c44b38b6bb9a499bdb89487793a8f7560/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/4-ERASURE-RESULT.md#L58-L73)

## Controls and scope of an exclusion

| Preserved control | Consequence in the conditional comparison |
| --- | --- |
| Tagging angle and matched Sham angle | Tagging gives one occupied angle bin in the both-open preparation, with zero conditional contrast. That read has unequal weights. Sham's two equal-weight angle bins give \(w=1/2\) at each phase, hence zero first harmonic. Tagging and Sham retain the same action law, right-arm trajectories at fixed input and marker action, and work ledger. Both action reads attain the optimum. |
| Independent Jitter | The independent draw \(I'\) rotates the right signal without changing its action. The actual marker read is independent of the jitter phase, giving zero conditional contrast. The supplied phase and its drive remain in the ledger. |
| Off and full Spring | Off has the coherent controlled fringe with no uniform extra phase. The full Spring leaves \((U_0,U_1)=(1/4,1/4)\) on every both-open trial and transfers the remaining half of the incident energy to the marker. Any late sort retains zero contrast on its occupied branches. |

A changed setting-dependent kernel would replace the single harmonic curve by a different comparison. Even allowing a separate half-weight kernel at each \(\phi\), the projection inequality with \(h(\xi)=\pm\cos(\phi+\xi)\) bounds the absolute conditional contrast at that phase by \(2/\pi\). Reweighting into narrower arcs can approach unit contrast only outside the equal-weight test. An arc of half-width \(\epsilon\) centered on a maximizing phase has weight \(\epsilon/\pi\) and mean contrast \(\sin\epsilon/\epsilon\) at that setting. For any positive-weight branch under the original continuous uniform law, the conditional phase law is absolutely continuous with respect to \(\nu\). Exact unit contrast would require \(\cos(\phi+\xi)=+1\) or \(-1\) almost surely on that branch, and each such phase set has zero \(\nu\)-measure. This rules out exact unit contrast at positive weight even if the balance constraint is relaxed. Within fixed-phase sorting, unit contrast needs a change such as preparation mass on the required phase levels or a different port response. Changing the committed record, the throughput law, or the event definition calls for its own analysis. [Preserved matched disturbance and phase controls](https://github.com/amaybaum/incompleteness/blob/18c478aa83ab0127f7b84ead49ff27ca5599b624/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/2-WHICH-PATH-RESULT.md#L29-L64) · [Spring control](https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/verification/programmes/oi-qm/reconstruction/two-path-interference-914-20261202/3-ERASURE-RESULT.md#L21-L50)

The marker retains the phase in its action and the available label determines how much of that phase influences conditional records. The manuscript baseline distinguishes retention from in-window access in Main §1.3 and treats identification relative to fixed passive records in the finite setting of Proposition 24.5. The exact earlier marginal here follows from the matched-prefix law and normalization of the late read for this coupled marker. The baseline's exact invariance under a decoupled independent extension concerns its fixed visible interface. [Main §1.3](https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/papers/Main.md#L70) · [Passive record fibres](https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/papers/Substratum.md#L348) · [Fixed-interface invariance](https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/book/ch03-structural-realism.md#L218)

**Disposition.** The bound applies to this uniform-phase energy response and the declared balanced fixed-read class. The physical stop remains the matched incident preparation and delivered setting on a pinned native carrier. Independent phase preparation, clock and isolation, physically selectable marker reads and durable port records require sourcing. Persistent detector events and their joint probability law remain unevaluated. Physical measurement sourcing remains **NOT PASSED**. QX-2 retains its QPHEN prerequisites. Spatial-screen work, purification, QX-4a and #1723 retain their existing gates and deferred statuses. [Native gates](https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/verification/programmes/substratum/continuous-substates/observation-context-protocol.md#L30-L105) · [QPHEN #1210](https://github.com/amaybaum/incompleteness/issues/1210)
