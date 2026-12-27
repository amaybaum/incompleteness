# Approximate LIFT under #914

**Goal link (§A.47).** Determine whether the site-wave route to L3 in #914, row 12, can retain the current-site bit at a fixed robustness and accuracy when the one-tick real-wave defect is arbitrarily small. [Accountable issue][issue] · [L3 audit][l3]

This paper-only unit starts at `feca0cd4368d8845ea9570f77844df19098b81d8` on `research/approximate-lift-914-20261128`. Codex QM is the exclusive author. The coordinating writer publishes the plan commit for independent non-author acceptance. The proof attempt begins after acceptance of that exact commit and the coordinator's execution release. The resulting paper goes to a separate independent non-author review at its own exact commit. [Owner authorization][owner]

## Fixed model and defect

Take the infinite lattice $\Lambda=\mathbb Z^3$, $(q,\alpha,d)=(2,1,3)$, and $X=(\mathbb F_2^\Lambda)^2$ with current and previous slices $(u,v)$. One native tick is $F(u,v)=(Pu-v,u)$, where $(Pu)_j=\sum_{k=1}^3(u_{j+e_k}+u_{j-e_k})$ over $\mathbb F_2$. The law $\mu$ is full product Haar on $X$, with independent fair bits on both slices. The readout is the raw current bit $u_0$. Use the shifts $\tau_n$ on both slices with $(\tau_n u)_j=u_{j+n}$. Both $F$ and $\tau_n$ preserve $\mu$. [Exact plan][exact-plan] · [Native model and Haar][exact-model] · [Preservation record][preservation]

Use the real two-slice wave rule $G(x,y)=(\tfrac13 P_{\mathbb R}x-y,x)$, with $P_{\mathbb R}$ the same six-neighbour sum over $\mathbb R$ and $\beta=1/3$. A candidate is a deterministic measurable $f\colon X\to\mathbb R$ with $|f|\le 1$ $\mu$-almost surely. It may use both slices and arbitrarily distant coordinates. Define $x_j=f\circ\tau_j$ and $y_j=f\circ F^{-1}\circ\tau_j$, which fixes spatial equivariance and the previous-slice update exactly. [SM §4.1][sm] · [Exact wave operator][exact-operator]

With $Uh=h\circ F$ and $T_n h=h\circ\tau_n$, the defect is the root mean square of the current-field one-tick residual at the origin under $\mu$.

$$
L=U+U^{-1}-\tfrac13\sum_{k=1}^3(T_{e_k}+T_{-e_k}),
\qquad \delta(f)=\|Lf\|_{L^2(\mu)}.
$$

## Robust bit recovery

Use one fixed zero-threshold decoder. It returns $0$ on positive scalars and $1$ on negative scalars, with a threshold tie scored as failure. Fix the absolute margin $\rho=1/2$ in the scalar amplitude units above. Count an input as a success only when the decoder returns $u_0$ for every real additive perturbation $a$ of its scalar with $|a|<\rho$. With $b=(-1)^{u_0}$, the resulting success probability over all native inputs is

$$
p(f)=\mu\bigl(\{(u,v)\in X : b(u,v) f(u,v)\ge \rho\}\bigr).
$$

This counts inputs with a correct unperturbed sign and an insufficient margin as failures. The fixed unit amplitude ceiling and the absolute margin apply to every candidate, including members of a sequence. The accuracy target is $p(f)\ge 3/4$, above the fair-bit constant-decoder baseline.

## Paper strategy and checkpoints

Use the preserved free Walsh orbit of $b$ and its wave multiplier on the four-torus. Check the spectral weight of $b$ on small-multiplier sets and whether that gives a quantitative estimate on $\mathbb E_\mu[bf]$ at small $\delta(f)$. Relate that coefficient to robust accuracy using the fixed margin on successes and the amplitude bound on failures. [Exact orbit and Fourier representation][exact-orbit]

| Property | Checkpoint in the paper |
| --- | --- |
| One-tick error for the stated model | Match the scalar residual to the first component of $\Phi\circ F-G\circ\Phi$ for $\Phi=(x,y)$. Check the exact previous-slice update. |
| Spectral estimate for the bit | Track the projection to the bit's orbit and justify a small-multiplier estimate, including the wave-frequency endpoints. |
| Perturbation failures and the scale | Check the open perturbation radius at the margin boundary and the use of both success and failure events in an accuracy estimate. |
| Baselines | Check constants at zero defect and evaluate the score for the raw bit sign using its preserved residual as a control. Check the defect and both the unperturbed and robust scores for small positive rescalings of the bit sign. |

The sources are the linked owner and issue records, the preserved exact plan, proof and custody note, and the SM and L3 passages they cite. The orbit strategy comes from the exact proof. The root mean square defect, unit amplitude ceiling, threshold, half-unit margin and three-quarters accuracy target are mathematical test choices fixed here before the proof attempt. [Exact bit-sign control][exact-control] · [Preservation and evidence status][preservation]

## Acceptance and stop rule

Plan review checks fidelity to the exact model, the amplitude and perturbation conventions, and the decision criterion at small positive defect.

- Accept an obstruction if a paper proof gives an explicit positive lower bound on $\delta(f)$ for every candidate with $p(f)\ge 3/4$. An explicit upper bound on $p(f)$ in terms of $\delta(f)$ that implies such a lower bound also meets this criterion.
- Accept a construction if it gives a sequence in the specified class, verifies $p(f)\ge 3/4$ for each member, and proves that $\delta(f)$ tends to zero.
- Stop after one independently reviewed paper deliverable. If the bounded investigation cannot decide the question or would require a new physical premise, record the precise gap for review and stop.

Any conclusion applies to deterministic scalar lifts with the specified spatial and previous-slice kinematics, the unit amplitude bound, and the fixed zero-threshold decoder and half-unit margin under full product Haar on this infinite binary cubic model. The operational configuration-carrier map is a separate requirement of L3. [L3 audit][l3]

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[owner]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7240989470
[exact-plan]: https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/verification/programmes/oi-qm/reconstruction/lift-914-20261128/PLAN.md#L7-L19
[exact-model]: https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/verification/programmes/oi-qm/reconstruction/lift-914-20261128/REPORT.md#L7-L27
[exact-operator]: https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/verification/programmes/oi-qm/reconstruction/lift-914-20261128/REPORT.md#L31-L39
[exact-orbit]: https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/verification/programmes/oi-qm/reconstruction/lift-914-20261128/REPORT.md#L41-L76
[exact-control]: https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/verification/programmes/oi-qm/reconstruction/lift-914-20261128/REPORT.md#L78-L82
[preservation]: https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/verification/programmes/oi-qm/reconstruction/lift-914-20261128/PRESERVATION.md#L9-L35
[sm]: https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/papers/SM.md#L220-L232
[l3]: https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/verification/audits/foundations/lift-source-audit.md#L293-L324
