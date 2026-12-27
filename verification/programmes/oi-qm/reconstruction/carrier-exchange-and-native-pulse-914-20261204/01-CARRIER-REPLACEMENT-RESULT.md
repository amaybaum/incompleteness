# A carrier replacement removes the repeated-read difference, and a classical carrier memory predicts the same removal

In the specified centered menu, replacing the outgoing carrier by a fixed state $\sigma$ between the first $X$ read and the terminal read sets the determinant witness, and the flag-summed terminal gap, exactly to zero for every $\sigma$. The replacement-arm records factor through two classical states and, for $\sigma$ in $e^\perp$, the first-read two-state construction reproduces all of them. A classical carrier that keeps a preparation tag reproduces the pass arm exactly and loses the difference under the same replacement. A classical tag held off the carrier keeps the full difference. Replacement therefore separates the carrier route from other routes. It does not separate classical from quantum carrier memory. In the model, the first link the computation cannot supply is the memory bound. On a physical device, the first unsupported link is the replacement itself, because no replacement operation has been qualified on any apparatus. Physical measurement sourcing remains **NOT PASSED**. [Plan](https://github.com/amaybaum/incompleteness/blob/db2d9208e6c4e0a768879ed51c944a1520a5cd34/verification/programmes/oi-qm/reconstruction/carrier-exchange-and-native-pulse-914-20261204/01-CARRIER-REPLACEMENT-PLAN.md#a-matched-physical-intervention) · [Menu, instrument and witness](https://github.com/amaybaum/incompleteness/blob/02aa9b112f0c5c15baea0b3672aaa2da298c4b03/verification/programmes/oi-qm/reconstruction/coherence-access-and-reservoir-preparation-914-20261204/01-COHERENCE-ACCESS-RESULT.md#one-specified-qubit-menu) · [#1216](https://github.com/amaybaum/incompleteness/issues/1216)

## The two arms

Reuse the preparations $r_{X\pm}=\pm(um+vd)$, $r_{Z\pm}=\pm(um-vd)$, the $X$ instrument with plus branch $B$ and its Hadamard-conjugate $Z$ instrument, with $u=1/\sqrt2$, $v=1/2$, $s=0.67245846\ldots$ and

$$
a=\tfrac{(1+s)\cos\alpha}{2}=0.68277831,\quad b=\tfrac{(1+s)\sin\alpha}{2}=0.48279717,\quad \kappa=\tfrac{(1-s)\cos\alpha}{2}=0.13371828 .
$$

The terminal plus effects are $E_{X,Z}=(I+a\sigma_m\pm b\sigma_e)/2$. The pass arm reads $B(\rho_i)$. The replacement arm reads $\mathcal R_\sigma(B(\rho_i))=h_i\sigma$ with $\mathcal R_\sigma(\tau)=\operatorname{tr}(\tau)\sigma$. With $h_i^a=P_a(B\mid i)$ and $q_i^{a,t}=P_a(B,+_t\mid i)$ for terminal setting $t$,

$$
h_{X+}=h_{Z+}=\tfrac{1+au}{2}=\tfrac12+\tfrac{\sqrt3(1+s)}{12},\qquad
q_i^{\mathrm{rep},t}=h_i\,p_t(\sigma),\qquad p_{X,Z}(\sigma)=\operatorname{tr}(E_{X,Z}\sigma)=\tfrac{1+a\sigma_m\pm b\sigma_e}{2}.
$$

The first read is unchanged, so $h_i$ is common to both arms. In the pass arm $q_{X+}^{X}=1/3+s/12+\sqrt3(1+s)(9+s)/144$, $q_{Z+}^X=q_{X+}^Z=q_{X+}^X-(1-s^2)/24$ and $q_{Z+}^Z=q_{X+}^X-(1-s^2)/12$.

| | $h_i$ | pass $q_i^X$ | pass $q_i^Z$ | replacement $q_i^t$ |
|---|---|---|---|---|
| $X+$ | 0.74139858 | 0.58394802 | 0.56112304 | $0.74139858\,p_t(\sigma)$ |
| $Z+$ | 0.74139858 | 0.56112304 | 0.53829805 | $0.74139858\,p_t(\sigma)$ |
| $X-$ | 0.25860142 | 0.14914509 | 0.17197007 | $0.25860142\,p_t(\sigma)$ |
| $Z-$ | 0.25860142 | 0.17197007 | 0.19479506 | $0.25860142\,p_t(\sigma)$ |

The determinant witness and the flag-summed terminal gap are

$$
\begin{aligned}
W^{\mathrm{pass},t}&=q_{X+}^t h_{Z+}-q_{Z+}^t h_{X+}=h_{X+}\tfrac{1-s^2}{24}=0.01692241, & W^{\mathrm{rep},t}&=0,\\
G^{\mathrm{pass},t}&=\textstyle\sum_{\pm}\big(q^{t}_{X+,\pm}-q^{t}_{Z+,\pm}\big)=\tfrac{1-s^2}{12}=0.04564997, & G^{\mathrm{rep},t}&=0,
\end{aligned}
$$

for both $t=X,Z$ and every $\sigma$. The witness's unconditioned components are $h_{X+}=h_{Z+}$ in both arms and $q_{X+}^t-q_{Z+}^t=(1-s^2)/24=0.02282498$ in the pass arm, zero after replacement. In the replacement arm the conditional terminal frequency $q_i^{\mathrm{rep},t}/h_i$ equals the direct response $p_t(\sigma)$ for every preparation and flag.

## What the loss shows

The computation shows that, in this model, the repeated-read difference is carried by the state of the outgoing carrier: once that state is replaced by a preparation-independent one, the terminal read depends on the history only through the first flag's mass. This is the Markov property for one causal break and the two histories $X+,Z+$, in the sense of Pollock et al. It is not their Markov condition, which quantifies over all breaks and histories. The bounded sequence of first read, switch and terminal read is expressed for the two modelled operations only, without device data of the kind White et al. used. The loss shows nothing about whether the carrier's memory is quantum, since the classical carrier model below loses the difference in the same way. A physical null of the same kind would exclude, for these histories, those side routes that bypass the switch. It would leave other histories, other breaks and memory inside the discarded carrier open. [Pollock et al., operational Markov condition](https://arxiv.org/abs/1801.09811) · [Restricted process tensor](https://arxiv.org/abs/2106.11722) · [White et al.](https://doi.org/10.1038/s41467-020-20113-3)

A choice of $\sigma$ with $\sigma_e\neq0$ gives $p_X(\sigma)-p_Z(\sigma)=b\sigma_e$. The four menu preparations span the whole two-state simplex of the first-read construction, on which the $X$ and $Z$ rows agree, so such a $\sigma$ is a direct-read test of an enlarged menu rather than a memory test. For $\sigma$ in $e^\perp$ the entire replacement arm lies inside the two-state description.

## Classical models on the same schedules

**Present-state model.** Encode preparation $i$ by $((1\pm x_i)/2)$ with $x_i=m\cdot r_i$, give either first read plus probabilities $(1\pm a)/2$ on the two states, and encode $\sigma\in e^\perp$ by $((1\pm\sigma_m)/2)$. This reproduces both first-read marginals on all four preparations and every replacement-arm count exactly. On the pass arm it predicts $q_{X+}=q_{Z+}$, which is the content of the witness. Classical agreement after the break is therefore the expected outcome for both a quantum carrier and a classical carrier.

**Persistent tag.** Let a classical carrier carry the preparation label, move to state $(i,\pm)$ at the first read with probability $h_i$ or $1-h_i$, and answer terminal setting $t$ on $(i,\pm)$ with the pass-arm conditional $P(\pm,+_t\mid i)/P(\pm\mid i)$; give $\sigma$ its own state with responses $p_t(\sigma)$. This model reproduces every pass-arm count exactly. With the tag on the carrier, replacement gives $W=0$, the same as the quantum model. With the same tag held by a side channel (controller, clock, store or shared source) that reaches the terminal reader, replacement gives $W=0.01692241$, the full pass value. Both are mathematical representations supplied with the target probabilities. Each becomes a physical alternative only through an implementation, which the paper calculation does not supply and does not exclude.

**Fixed two-state interface.** On the columns $X+,Z+,X-$ the rows mass, first $X+$ and repeated $X+,X+$ give

$$
\det\begin{pmatrix}1&1&1\\ h_{X+}&h_{Z+}&h_{X-}\\ q^X_{X+}&q^X_{Z+}&q^X_{X-}\end{pmatrix}
=-\tfrac{\sqrt3(1-s)(1+s)^2}{144}=-0.01101984
$$

in the pass arm, and zero in the replacement arm, whose third row is $p_X(\sigma)$ times the second. The pass-arm table does not factor through two configurations at the preparation cut. Any table with three columns factors through three classical configurations; the tag model restricted to these columns is such a factorization. Rank three thus excludes two-configuration memory and nothing larger. The qubit model, whose operator span is four-dimensional, predicts rank three on these rows, as does a three-configuration classical memory.

## The bound a quantum-specific reading needs

A rank-three result is a quantum-specific witness only together with a physical bound: the total classical state that can be correlated with the preparation label and can influence the first flag or the terminal outcome has at most two configurations at the cut between preparation and first read. The count includes

- the carrier with every level and mode it has, not only the two addressed levels;
- side channels through the switch, store, shared clock, source or environment;
- the controller and any memory in its policy;
- recorder feedback to the terminal controller carrying anything beyond the retained flag;
- randomness shared between the preparation and reading devices. Conditioning on it gives a family of two-state factorizations, and a mixture of rank-two tables need not have rank two.

A two-level description of the carrier cannot certify this bound. It is fitted to the same records, constrains only the addressed subspace and omits the other entries of the list, and the records it predicts are reproduced by a three-configuration classical memory in an unmodelled level or route. The bound has to come from independent physical characterization: leakage out of the addressed levels, isolation of the controller and recorder from the terminal setting, and independence of the randomization. Vieira, Ku and Budroni treat the classical memory dimension in the same way, as a stated hypothesis of the temporal benchmark rather than a quantity read from the observed correlations; their violations use longer records and a different menu, and the repeated-read witness of the input result is kept for this menu. Their commuting models are represented here by the input result's complete composing menu at $U=0.6885398769\ldots$, in which each branch preserves the plane and its invisible direction and the two-state encoding reproduces every record, so the rank test returns two; it serves as the negative control for the witness. [Vieira, Ku and Budroni](https://arxiv.org/abs/2402.16789) · [Spee, Budroni and Gühne](https://arxiv.org/abs/2004.14854)

A successful replacement null and a rank-three pass arm together leave two possibilities for the carrier route: a nonclassical memory, or a classical memory of at least three configurations inside the discarded carrier. Replacement cannot decide between them, because both are discarded by the switch.

## Calibration tolerances

- **Leakage through the switch.** For $\mathcal R=(1-\epsilon)\mathcal R_\sigma+\epsilon\,\mathrm{id}$ the witness is exactly $\epsilon\,W^{\mathrm{pass}}$. A surviving fraction $f=W^{\mathrm{rep}}/W^{\mathrm{pass}}$ is mimicked by leakage $\epsilon=f$, and equally by a classical side-channel tag; survival alone does not distinguish them.
- **Preparation-dependent delivered state.** If the delivered states for $X+$ and $Z+$ differ in trace distance $D=\tfrac12\|\cdot\|_1$, then, using only $0\le E\le I$, $|W^{\mathrm{rep}}|\le h_{X+}h_{Z+}D$. Mimicking the full pass value needs $D\ge W^{\mathrm{pass}}/h_{X+}^2=0.03078639$.
- **Miscalibrated $\sigma$.** A preparation-independent error in $\sigma$ leaves $W^{\mathrm{rep}}=0$. It appears only in the comparison of $q_i^{\mathrm{rep},t}/h_i$ with independently measured direct responses $p_t(\sigma)$, which therefore tests the preparation-independent part of replacement accuracy and nothing else.
- **Matched disturbance and initial correlations.** The model's pass arm applies no switch action, and the preparation is uncorrelated with any environment. Equal switch disturbance in both arms and the absence of preparation–environment correlation are physical hypotheses this calculation does not test.
- **Rank test.** A uniform absolute error $\eta$ in each $h_i$ and $q_i$ changes the determinant by at most $2\eta\sum|\Delta|+8\eta^2$, summed over the four entry differences. The pass-arm determinant stays nonzero for $\eta<0.0057198$. This is a sufficient worst-case margin for the model's numbers; device intervals, held-out histories and failure-inclusive denominators remain physical requirements.

## Controls

All controls are green.

- **Positive control.** The first-read two-state construction reproduces the first $X$ and $Z$ read marginals on all four preparations exactly, and every replacement-arm count for $\sigma\in e^\perp$.
- **Non-vacuity.** The pass arm gives $q^X_{X+}-q^X_{Z+}=(1-s^2)/24=0.02282498$, the flag-summed gap $0.04564997$ and $W^{\mathrm{pass}}=0.01692241\neq0$, the values of the input result.
- **Identity replacement.** Delivering the actual post-read state $B_\pm(\rho_i)/\operatorname{tr}B_\pm(\rho_i)$ in place of $\sigma$ reproduces every pass-arm count.
- **Discrimination.** The rank determinant is nonzero on the pass arm and exactly zero on the replacement arm.
- **Instrument.** The reconstructed instrument gives $E_X=(I+a\sigma_m+b\sigma_e)/2$, $K_{m\leftarrow d}=K_{e\leftarrow m}=\kappa$, $\operatorname{tr}B(\sigma_d)=0$ and zero $e$ component of $B(I)$.

All values are exact in $s$ and evaluated numerically; `python3 verification/programmes/oi-qm/reconstruction/carrier-exchange-and-native-pulse-914-20261204/check_carrier_replacement.py` (sympy), at `7bef2c79`, prints them, prints the verdict only if every control is green and exits nonzero otherwise. [Script](check_carrier_replacement.py)

## First unsupported link

The links are taken in the plan's order: replacement, isolation, calibration, memory bound. In the model, the replacement is ideal and gives zero witness with terminal responses equal to the direct responses on $\sigma$. Isolation enters through the exact leakage relation $W=\epsilon W^{\mathrm{pass}}$, and calibration of $\sigma$ cannot create a witness. The memory bound is not supplied: a classical carrier with a persistent tag reproduces the pass arm and the replacement arm exactly. **In the model, the first unsupported link is the memory bound.** On any physical apparatus no replacement operation, switch isolation or $\sigma$ calibration has been qualified, so the first unsupported link there is the replacement. The comparison establishes which route a surviving or vanishing difference would implicate and which physical bound would turn a rank-three result into a quantum-specific witness. It supplies no native realization.

**Outcome: partial.** The replacement locates the difference on the carrier route, and a classical carrier memory predicts the same location and the same loss. Beyond a qualified physical replacement operation and a failure-inclusive rank-three violation robust to calibration error, the missing physical condition for a quantum-specific result is a physically justified bound on all classical memory that can span the cut, carrier levels, side channels, controller, recorder feedback and shared randomness together, under which the rank-three record law is excluded. Without that bound the comparison does not distinguish a classical regime from a quantum one. Physical measurement sourcing remains **NOT PASSED**.
