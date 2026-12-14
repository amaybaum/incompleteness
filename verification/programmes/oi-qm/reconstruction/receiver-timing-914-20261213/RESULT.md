# #914 · The reference can stay separate from the output throughout the Bell test

**Goal link (§A.47).** Must the receiver in [#1935][b] bring the outgoing qubit $O$ and the intact reference $R$ together before it announces success?

**No.** Even the final joint read can be omitted. Measure $O$ locally in the $Y$ basis, send that sign to the station holding $R$, and condition a local filter there on the sign. On success read $R$ alone. Counting every trial gives
$$
S=2+\tfrac18(4\sqrt{2/7}-2)>2 .
$$
The protocol uses the supplied quantum input, interaction and measurements. Only the communication between the receiver stations is classical.

[Frozen plan](PLAN.md) · [Plan review](PLAN-REVIEW.md) · [Owner approval][owner]. Plan SHA-256 7b26310946930d31d2c56554321a4aa5f143ac0370654eb519710e5dc292c2a6. Parallel paper execution began 13 December 2026 at 21:56:43 UTC, with admission at 21:57:44 UTC.

## Setup and admission

Use exactly the intact source of [#1935 §§1–3][b]. Start with $|\Phi^+\rangle$ on the input and $R$. Apply
$$
V=\sum_{i,j=0}^1|ij\rangle_E\otimes\sqrt{p_i p_j}X^i Z^j,\qquad
p_0=(2+\sqrt3)/4,\quad p_1=(2-\sqrt3)/4
$$
to the input alone. Deliver $O$ and $R$ to distinct receiver stations. Until both settings are generated the stations have only local operations and classical communication (LOCC). They use no extra correlated quantum system or quantum link. The only message to the isolated pointer $E$ is a success bit at a fixed time before the choices. On every start take fair independent settings $x,y$ independent of the entire preceding state. On success read $P=I\otimes X$ or $Q=X\otimes Z$ at $E$ for $x=0,1$, respectively. Use the receiver measurement for $y$. On failure use two fixed positive signs. Keep all starts and every transcript. There is no further communication across the Bell split through commitment.

Use the all-start correlation at each setting pair and the CHSH signs $(+,+,+,-)$ in lexicographic order. [Hidden nonlocality][filter] supplies the filtering idea. The [LOCC framework][locc] governs the internal split. Neither comparison alone fixes the pointer, states, timing and records used together here. The earlier labelled-input ceiling allows a quantum output and a classical description of the input. Here the classical sign comes from the **output after the interaction**, and the reference remains quantum.

## Reduction for arbitrary allowed branches

Use $\sigma$ for the receiver state and $\Delta_Z,\Delta_X$ for the two signed differences (positive sign substate minus negative sign substate) before filtering, all in the physical tensor product. Condition on initial shared randomness. For each pre-choice history, keep any local quantum memories as part of that station's output. Take Kraus indices for the local completely positive maps at each step, including any mixed local auxiliary preparation or discarded environment. Compose along each fixed history and choice of indices. Classical messages select the maps but carry no quantum system. Operators on opposite stations commute, giving a rectangular product $K=A\otimes B$ on the two original qubits. Surviving coherent memories belong in its codomain, with no dephasing of those systems. A coarse outcome sums the contributions of its Kraus refinements. No physical access to the extra indices is assumed.

With $w_K=\operatorname{tr}K\sigma K^\dagger>0$, the optimized conditional score of a refined success branch is
$$
C_K=\frac{\|K(\Delta_Z+\Delta_X)K^\dagger\|_1+
               \|K(\Delta_Z-\Delta_X)K^\dagger\|_1}{w_K}.
$$
The receiver may use arbitrary Hermitian contractions on the full output, with spectral signs attaining the two maxima. This works for full rank or rank loss. A zero-weight branch contributes nothing since each subnormalized state for either pointer outcome is positive and bounded by the total branch state. Giving the receiver all the refining indices can only increase its optimum. Hence the all-start score is bounded by $2+\sum_{K\text{ pass}} w_K(C_K-2)$, averaged also over the initial randomness, with empty sum zero. Any violation requires a positive-weight product branch with $C_K>2$.

Conversely any such product can be rescaled to contractions separately and realized as a single success path by taking the two local filters and their square-root complements, then announcing their conjunction. Rescaling preserves $C_K$ and leaves positive weight. Thus existence reduces to one product, without claiming that every channel given as a sum of products is LOCC.

## Converting the moments

Let $\kappa=p_0-p_1=\sqrt3/2$, $\eta=2\sqrt{p_0p_1}=1/2$ and $k=\kappa^2=3/4$. Put $Y=iXZ$ and write $XX=X\otimes X$, etc., in $O,R$ order. In the Bell basis $|ij\rangle_D=(X^iZ^j\otimes I)|\Phi^+\rangle$, $ZZ$ and $XX$ have eigenvalues $(-1)^i$ and $(-1)^j$. The weights $p_i p_j$ therefore give
$$
\sigma=\tfrac14(I+\kappa ZZ)(I+\kappa XX)
=\tfrac14[I+\kappa(ZZ+XX)-kYY].
$$
With $D=\operatorname{diag}(p_0,\sqrt{p_0p_1},\sqrt{p_0p_1},p_1)$ in order $00,01,10,11$, the $DP^{\mathsf T}D$ entries flip $j$ with weight $p_i\sqrt{p_0p_1}$, while $DQ^{\mathsf T}D$ flips $i$ with weight $(-1)^j p_j\sqrt{p_0p_1}$. In this basis $I\otimes Z$ flips $j$ and $Z\otimes I$ does so with sign $(-1)^i$. Similarly $X\otimes I$ flips $i$ and $I\otimes X$ does so with sign $(-1)^j$. Thus
$$
\Delta_T=\tfrac{\eta}4(\kappa T\otimes I+I\otimes T),\qquad T=Z,X.
$$

## Allowed instrument and actual reads

Set $\Pi_\pm=(I\pm Y)/2$. At the first station measure $O$ with the two projectors $\Pi_o$ and send $o$ to the $R$ station. When $o=-$, use the identity on $R$, mark a skip and fail. When $o=+$, the subnormalized total and signed states on $R$ are
$$
\sigma_+=\tfrac14(I-kY),\qquad \Delta_{T,+}=\tfrac{\eta}4 T .
$$
Both follow by contracting the $O$ factor, since the $Y$ eigenstate has zero $X,Z$ means. The $O$ factor is now fixed. On $R$ use
$$
F=\Pi_++\tfrac1{\sqrt7}\Pi_-,\qquad G=\sqrt{6/7}\,\Pi_- .
$$
These satisfy $F^\dagger F+G^\dagger G=I$. Mark $F$ as $r=+$ and $G$ as $r=-$. Only $(+,+)$ passes. Send the agreed flag to $O$ and the pointer on a padded fixed schedule. There are no further cross-wing messages. In particular the pointer receives no $o$ or $r$ beyond the flag.

The ratio $(1-k)/(1+k)=1/7$ equalizes the two eigenweights of $\sigma_+$ under $F$. Since $T$ interchanges the $Y$ eigenspaces, $FTF=T/\sqrt7$. Therefore
$$
F\sigma_+F=I/16,\quad s=1/8,\quad
F\Delta_{T,+}F=T/(8\sqrt7).
$$
After division by $s$, the state on $R$ is $I/2$ with signed matrices $T/\sqrt7$. Use the prescribed $P,Q$ on success and measure $R$ alone with
$$
B_y=\frac{Z+(-1)^y X}{\sqrt2}.
$$
These observables square to the identity. Both success marginals are unbiased. For $T_0=Z,T_1=X$ the sign product mean is $\operatorname{tr}(T_x B_y)/\sqrt7=(-1)^{xy}\sqrt{2/7}$. These measurements attain the branch trace norm expression. There is no need for a joint quantum operation even at the final read.

## Complete law and controls

For $h=(o,r)$, signs $a,b\in\{+1,-1\}$, and settings $x,y\in\{0,1\}$ the unconditional probabilities are
$$
\Pr(h,x,y,a,b)=\tfrac14
\begin{cases}
\tfrac12\,\mathbf 1_{\{a=b=+1\}} & h=(-,\mathrm{skip}),\\
\tfrac38\,\mathbf 1_{\{a=b=+1\}} & h=(+,-),\\
\tfrac18[1+ab(-1)^{xy}\sqrt{2/7}]/4 & h=(+,+).
\end{cases}
$$
All other records are deterministic from the history, local setting and local sign as applicable, with fixed times, no extra randomness and no auxiliary outcome. The flag is $\mathbf 1_{\{h=(+,+)\}}$. Summing over the distant sign removes the term containing both settings for each history. The complete local distributions, including the local message records, are independent of the distant setting. The branch weights sum to one. Hence
$$
S=2(1-1/8)+\tfrac18\,4\sqrt{2/7}
=2+\tfrac18(4\sqrt{2/7}-2)>2
$$
since $2/7>1/4$.

**Derived.** Classical coordination between the two receiver stations suffices for this violation with the supplied quantum paths. The $O$ measurement creates a conditional imbalance along $Y$ on $R$ and leaves both signed matrices in the orthogonal plane. Attenuating the more populated component balances the state and increases the normalized contrasts. A classical preparation label replacing the intact reference is outside this mechanism.

**Controls.** Reuse the [intact unfiltered ceiling][b] $\sqrt2$, early joint filter score $2+4p_1^2(2\sqrt2-2)$ and classical preparation label plus $O$ ceiling 2. A separate Bell-local control includes prior history, local memory, the messages, randomness and flag in the response-complete variable. Independent settings and product responses conditional on that variable imply $S\le2$ by [the kernel scalar bound][lean] and averaging. The displayed score is incompatible with that class. [Balanced histories][mask] alone do not imply this factorization.

**Scope and stop.** A joint operation on $O,R$ is unnecessary for *a violation* in this protocol. This says nothing about its necessity for an optimum or for reproducing the precise joint-filter law. Removing access to such an operation leaves the reference intact. Replacing it with the classical preparation label changes the input resource. [#1934][a] changes a different resource by dephasing between sectors. The [single-system counterexample][hidden] cautions against inferring an available composite operation from local mathematics.

The entangled input, coherent pointer, delivery, local instruments and independent choices are additional benchmark inputs. Their [physical sourcing][source] and quantum selection remain unresolved. No identification of an implementation from its score. The [OI-superset objective][target] stands. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Stop at the witness. No search, optimization, experiment, new Lean claim or new premise.

Coordinating Codex and Codex receiver timing analyst · 13 December 2026 UTC

[owner]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7681147179
[b]: https://github.com/amaybaum/incompleteness/blob/83c13a0ccd9f3090eb49384255f91d6d832c6795/verification/programmes/oi-qm/reconstruction/retained-reference-914-20261213/RESULT.md#L15-L117
[a]: https://github.com/amaybaum/incompleteness/blob/fc0b99d427dcd0945b3b80e00c90a7df2f78b869/verification/programmes/oi-qm/reconstruction/five-sectors-914-20261213/RESULT.md#L9-L85
[filter]: https://doi.org/10.1103/PhysRevLett.74.2619
[locc]: https://arxiv.org/abs/1210.4583
[lean]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/programmes/oi-qm/reconstruction/compose-868-20261206/lean/ClassicalComposition.lean#L285-L301
[mask]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/programmes/oi-qm/bell/postqm-s2-1060-20261207/RESULT.md#L31-L50
[hidden]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/lean-mathlib/OIBridge/HiddenCoherence.lean#L569-L590
[source]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/pair-operation-source.md#L154-L178
[target]: https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-6891338304
