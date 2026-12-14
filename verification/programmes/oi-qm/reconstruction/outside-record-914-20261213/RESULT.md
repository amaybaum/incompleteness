# #914 · A uniform limit on an outside reader of the five-setting experiment

**Goal link (§A.47).** Can an outside observer combine all available fragments and identify two conclusive alternatives arbitrarily well while the full [#1934 quantum table][a] survives?

**No within this benchmark.** For every finite-dimensional quantum realization with the stipulated timing, the external guess score satisfies
$$
1-G\ \ge\ \frac5{16}\big(\sqrt{11/10}-1\big)^2>0 .
$$
This is a sufficient error floor, about $0.0744\%$ of the scored events. Its sharpness is open. The statement ranges over realizations of the exact table, including mixed sources, arbitrary sector dimensions and entanglement within sectors.

[Frozen Revision 1](PLAN.md) · [Independent plan review](PLAN-REVIEW.md) · [Owner approval][owner]. Plan SHA-256 bd8da7d94e03dc8da538ef2b03f90c816413486332f7edac430a4ef5d4915a97. Parallel paper execution began 13 December 2026 at 21:56:43 UTC, with admission at 21:57:44 UTC.

## Score and admission

Keep all 25 binary laws in [#1934 §3][a]. The old settings $t,j$ are indexed modulo four. Write $J_t=\{-t,3-t\}$. Alice's event $B$ has probability $2/5$, Bob's zero has probability $1/5$ and their joint probability is $\mathbf1_{j\in J_t}/5$. On the new settings use sign observables $X,Y$. Both means vanish and the new correlation is $C=2/5$. The mixed laws fix
$$
x_j=5\mathbb E[X\mathbf1_{\{0\}}\mid *,j]=d_j,\qquad
s_t=5\mathbb E[\mathbf1_{\{B\}}Y\mid t,*]=-\sum_{j\in J_t}d_j,\quad
d=(1,1,-1,-1)/2 .
$$
Here $*$ denotes the new setting of the indicated wing.

Let a separate reader make any fixed joint binary measurement on the entire outside system $E$ and privately commit $g\in\{3,1\}$ before the independent full-support choices. The choices are independent of the entire prior state. No feedback or communication through commitment, no initial word measurement and no uncounted public output. Include auxiliaries, timing and records within the respective systems. Assign any inconclusive guess a fixed binary answer. Keep all trials, averaging over guesses for every wing law. Compare the private record only after commitment.

Score the two alternatives $J_3=\{0,1\}$ and $J_1=\{2,3\}$ on separate settings by
$$
G=\tfrac12\sum_{t\in\{3,1\}}\frac{\Pr(g=t,\ A_{\rm out}=B\mid t)}{2/5}.
$$
The denominator is fixed by the observed table. No inference about simultaneous answers is needed. The residual sector is unscored but remains in the experiment.

[Full-statistics guessing][guess] motivates decomposing the state by the outside answer. [Two-setting monogamy][mono] does not give this event score across five settings, and [two-path duality][dual] has no supplied path visibility here. Every two-by-two restriction of this table admits a local model. A fair independent guess supplies a baseline. The complete dephasing control in #1934 leaves open the weaker task of marking only two groups.

**Counterexample attempt.** Give the reader a flag for each group, and within a flag allow coherence between the intended group and an arbitrary part of the residual sector. A perfectly correct flag cannot have weight on the opposite group. This leaves precisely the freedom treated by the two-sector inequality below, including unrestricted degeneracy. Its new-pair correlation would be at most $7/20$ against the required $2/5$. The estimate for erroneous guesses makes this exclusion uniform.

## Events and occupied space

Write $M_{a|t},N_{b|j}$ for local effects on each setting, allowing the new choice too. For any binary read $(H_g)$ on the complete exterior, write $\Omega_g$ for the positive substate on the two wings defined by
$$
\operatorname{tr}(N\Omega_g)=\operatorname{tr}((N\otimes H_g)\Omega_{ABE}).
$$
Then $\sum_g\Omega_g=\Omega$ is the calibrated state. Joint probabilities are $\operatorname{tr}((M_{a|t}\otimes N_{b|j})\Omega_g)$. They are nonnegative and normalized on summing over all outputs, including $g$. Summing over $b$ gives $\operatorname{tr}((M_{a|t}\otimes I)\Omega_g)$ independently of $j$. The corresponding other sum is independent of $t$. Independence and the absence of feedback keep the same substates and wing effects across choices.

By [#1933 §2][cs] applied to $\Omega$, let $P_w,Q_w$ be Alice's and Bob's occupied word projections. In that proof the Bob state $\tau_w$ obtained by testing $P_w$ has support $Q_w$ and mass $1/5$. Thus $\operatorname{tr}((P_w\otimes Q_{w'})\Omega)=\mathbf1_{w=w'}/5$. Positivity gives support in $\bigoplus_w P_w\otimes Q_w$ (writing projections for their ranges). This carries over to each $0\le\Omega_g\le\Omega$. Restrict the wings to occupied spaces throughout. The old $B$ effects there are the sums of the appropriate $P_w$, and Bob's old zero effects are $Q_{v_j}$. No calibration or equal mass is imposed on a guess branch.

For $h=3,1$ use $P^{h}=\sum_{j\in J_h}P_{v_j}$ and similarly $Q^{h}$. Set $T_h=P^h\otimes Q^h$, $T_u=P_u\otimes Q_u$, and $\eta_3=1,\eta_1=-1$. Write $\bar g$ for the opposite guess. The masses under $\Omega$ of $T_3,T_1,T_u$ are $2/5,2/5,1/5$. When acting on a vector in the matched support, $P^h\otimes I$ and $I\otimes Q^h$ act as $T_h$. Thus
$$
G=\tfrac54\sum_g\operatorname{tr}(T_g\Omega_g),\qquad
\delta=\sum_g\operatorname{tr}(T_{\bar g}\Omega_g)=\tfrac45(1-G).
$$
For the new sign contractions $X,Y$ let $D=X\otimes I-I\otimes Y$ and $W=X\otimes Y$. By #1934 §§2–3, using the remote old projections on both sides of the trace for each local observable,
$$
\operatorname{tr}(D T_h\Omega T_h)
=\tfrac15\left(\sum_{j\in J_h} x_j-s_h\right)
=\tfrac25\eta_h.
$$
Indeed the first term tests Bob's old zero effects summed over $J_h$ and the second tests Alice's old $B$ effect at $h$. This uses no individual allocation of the $y_j$. In particular the signed sum is $4/5$ and the required $\operatorname{tr}(W\Omega)=2/5$.

## Inequality retaining the residual sector

Suppose the two wings each split as a designated space and a residual space. Write $T$ for the projection onto the tensor product of the designated spaces. On its direct sum with the tensor product of the residual spaces, arbitrary Hermitian contractions $X,Y$ satisfy the quadratic form inequality
$$
X\otimes Y+\tfrac98 T(X\otimes I-I\otimes Y)T\ \le\ \tfrac54 I. \tag{1}
$$
It suffices to prove this for Hermitian reflections. On a duplicated local space use
$$
\widehat X=
\begin{pmatrix} X&\sqrt{I-X^2}\\ \sqrt{I-X^2}&-X\end{pmatrix},
$$
and likewise for $Y$. Each squares to the identity by functional calculus. Duplicate both local subspaces, keeping each copy in its original category. Embedding in the first copy preserves matched support and all three expectation terms of (1) by compression on each wing.

For reflections write the blocks in designated, residual order as
$$
X=\begin{pmatrix} A&C\\ C^*&D_0\end{pmatrix},\qquad
Y=\begin{pmatrix} B&E\\ E^*&F\end{pmatrix}.
$$
Set $L=\tfrac54 I-A\otimes B$, $M=\tfrac54 I-D_0\otimes F$, $K=C\otimes E$. Both $L,M$ are at least $I/4$. The difference of the right and left sides of (1), compressed to the two matched spaces, is
$$
\begin{pmatrix}
L-\tfrac98(A\otimes I-I\otimes B)&-K\\
-K^*&M
\end{pmatrix}.
$$
Squaring the reflections gives $AC=-CD_0$, $BE=-EF$, $CC^*=I-A^2$ and $EE^*=I-B^2$. Hence $LK=KM$ and
$$
KM^{-1}K^*=L^{-1}[(I-A^2)\otimes(I-B^2)].
$$
Take the Schur complement of $M$ and diagonalize $A,B$ locally. For their eigenvalues $x,y\in[-1,1]$, put $d=x-y$. Multiplication by $5/4-xy>0$ reduces the claim to
$$
\begin{aligned}
H&=(5/4-xy)^2-(1-x^2)(1-y^2)-\tfrac98 d(5/4-xy)\\
&=\tfrac9{16}+d^2-\tfrac{45}{32}d+(\tfrac98d-\tfrac12)xy\ \ge 0 .
\end{aligned}
$$
For $d<0$ exchanging $x,y$ only decreases $H$, so treat $0\le d\le2$. If $d\ge4/9$, use $xy\ge-d^2/4$ from $(x+y)^2\ge0$ to obtain $H\ge9(d-1)^2(2-d)/32$. If $0\le d\le4/9$, use $xy\le1-d$ from $(1-x)(1+y)\ge0$ to obtain $H\ge(2-d)(1+4d)/32$. This proves (1) for any internal dimensions, including entanglement in any block.

## Uniform error

In branch $g$ put $S_g=T_g+T_u$, $\Gamma_g=S_g\Omega_g S_g$. This is an algebraic compression only. It keeps the entire residual block and its cross terms with the designated group. Compress the local observables to $P^g+P_u$ and $Q^g+Q_u$ and multiply both by $\eta_g$. Their product in (1) has unchanged expectation on $\Gamma_g$. Their difference acquires precisely the sign $\eta_g$. The total retained weight is $1-\delta$. Since $\|D\|\le2$ the signed sum on the two correct blocks is at least $4/5-2\delta$. Indeed the omitted group terms have total weight $\delta$ and absolute contribution at most $2\delta$. Thus (1) gives
$$
\sum_g\operatorname{tr}(W\Gamma_g)
\le\tfrac54(1-\delta)-\tfrac98(4/5-2\delta)=\tfrac7{20}+\delta.
$$
On the support of $\Omega_g$, $S_g+T_{\bar g}$ acts as identity. The missing diagonal terms cost at most $\delta$ since $\|W\|\le1$. Each off-diagonal trace is bounded in modulus by $\sqrt{\operatorname{tr}(S_g\Omega_g)\operatorname{tr}(T_{\bar g}\Omega_g)}$, by Hilbert–Schmidt Cauchy–Schwarz applied to $S_g\sqrt{\Omega_g}$ and $T_{\bar g}\sqrt{\Omega_g}$ with $W$ a contraction. Cauchy–Schwarz over $g$ bounds both cross terms together by $2\sqrt{\delta(1-\delta)}$. Using $C=2/5$ and $2/5-7/20=1/20$ gives
$$
\tfrac1{20}\le2\delta+2\sqrt{\delta(1-\delta)}\le2\delta+2\sqrt\delta,\qquad
G\le 1-\tfrac5{16}(\sqrt{11/10}-1)^2<1 .
$$
No sharpness claim is needed.

## Controls

An independent fair bit appended to #1934 §3 gives joint laws equal to half each original wing law for either guess, hence $G=1/2$. In the dephased example retain a copy of the word and guess the corresponding group with any fixed assignment on $u$. This gives $G=1$ with $C=-1/5$. The sharp local coupling of #1934 §3 with the same recorded word gives $G=1$ with $C=1/5$. In each control sample the uniform word and use the normalized conditional wing laws of the cited construction, attaching the deterministic guess. Only the new–new setting law changes, with unchanged sign means. Neither control obeys all 25 required laws. The branch estimate includes every joint read of the outside fragments.

## Physical scope and stopping point

**Derived and incompatible within scope.** A perfect or arbitrarily reliable outside record of this distinction is incompatible with the specified quantum table. There is no inference of inaccessibility for different preparations, imperfect calibration, a reader that learns the settings or later outcomes, or a model outside this quantum comparison. The reader here can pool even separated fragments. The [kernel decoder criterion][read] addresses exact classical records. The [diagonal-input result][comb] does not fix a quantum extension from those records. The new bound is a paper result.

**Additional inputs and unresolved physics.** Independent choices, isolation and the calibrated source and instruments are supplied. The [rounded-Q example][native] retains copies away from a silent output. [Distributed access][k] can defeat a single-site restriction. Neither identifies the oscillator sign with a group here or supplies [the physical pair and operation map][source]. The events have no assigned particle paths. [Sham loss][tag] and [sorting by a later marker][erase] differ from this pre-choice test. No erasing operation, occurrence of collapse, scale of classical emergence or physical mechanism selecting quantum statistics follows.

Stop at the uniform gap. No search for an optimum or new formalization. The [OI-superset objective][target] stands. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. All stops remain in force.

Coordinating Codex and Codex outside record analyst · 13 December 2026 UTC

[owner]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7681147179
[a]: https://github.com/amaybaum/incompleteness/blob/fc0b99d427dcd0945b3b80e00c90a7df2f78b869/verification/programmes/oi-qm/reconstruction/five-sectors-914-20261213/RESULT.md#L9-L85
[cs]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/programmes/oi-qm/reconstruction/causal-separation-914-20261213/RESULT.md#L46-L109
[guess]: https://arxiv.org/abs/1309.3894
[mono]: https://arxiv.org/abs/quant-ph/0611001
[dual]: https://doi.org/10.1103/PhysRevLett.77.2154
[read]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/lean/MeasRec.lean#L21-L54
[comb]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/lean-mathlib/OIBridge/CoherentExtension.lean#L817-L827
[native]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/programmes/oi-qm/reconstruction/native-recorder-914-20261213/RESULT.md#L131-L155
[k]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/programmes/oi-qm/reconstruction/k2-paired-read-914-20261213/RESULT.md#L99-L149
[source]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/pair-operation-source.md#L154-L178
[tag]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/2-WHICH-PATH-RESULT.md#L42-L54
[erase]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/4-ERASURE-RESULT.md#L47-L65
[target]: https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-6891338304
