# [#914][issue] · Separate binary calibrations already force the quantum reports to be classical in this test

**Goal link (§A.47).** Could isolation protect the preparation equalities of [P–G][pg] while allowing information gains that a Bell-local source cannot provide? Test this before seeking a physical reconstruction of the proposed advantage.

**Answer.** No, for the exact remote preparation and calibration below. Even with just four alternative binary readings, every complete Bob report has the law of a stochastic processing of the reference word. This holds for every Bell-local model and in quantum theory at arbitrary finite dimension. A single no-signalling table evades it even when a full word service is required.

| Maximum of the smaller of the two signed gains | Separate binary choices | Whole word also available |
| --- | --- | --- |
| Bell-local, with arbitrary shared information | $1/3$ | $1/3$ |
| Quantum, with arbitrary finite-dimensional state and local measurements | $1/3$ | $1/3$ |
| No-signalling probability laws | $5/9$ | $5/9$ |

These optima hold with or without the additional cross equality below. The number $5/12$ in P–G lies above the quantum ceiling **for the remote experiment**. Its original single-device lottery remains an ordinary classical strategy in its own setting.

[Authority][authority] · [Freeze][start] · [Plan][plan] · [Independent plan review][review]. Plan SHA-256 b613d64b9588008f62fbca8ecd0d18068223f6092452f2272bfc440d650966f7. Started at 18:45:04 UTC on 13 December 2026. Admission passed at 18:45:23 UTC. One paper comparison. Stop physical attribution at the missing [pair source and controllable operations][source].

## 1. The test and its controls

Prepare one joint system before the independent local choices. Include apparatus and prior records. Alice chooses $t$ modulo four and reports $A$ or $B$ with probabilities $3/5$ and $2/5$ for each $t$. Write $A_t,B_t$ for the corresponding conditional columns at Bob. They are labels assigned at analysis. Neither the choice nor the answer is delivered to Bob.

Let $u=1111$ and $v_j$ have its only zero at offset $j$. In [the archived convention][p], with all indices modulo four,

$$
I_t=\{1-t,2-t\},\qquad J_t=\{-t,3-t\},
$$

$$
H(A_t)=\frac{[u]+\sum_{j\in I_t}[v_j]}{3},\qquad
H(B_t)=\frac{\sum_{j\in J_t}[v_j]}{2}.
$$

Brackets denote point masses. The two supports partition the five words at every $t$. In the primary test Bob can ask any one of four binary questions. Question $j$ must reproduce bit $j$ of $H$ on all eight columns. The control also offers the whole word. The calibrations and Alice's binary output are exact, on every attempt. Any missing mass invalidates that calibration.

Bob can **instead** choose a fixed policy with a complete finite record $Y$. Let $R$ be its eight conditional laws. To score, use [G's rule][g] with $(A_0,A_2,B_2,B_0)$ equally weighted in sign order $(++,+-,-+,--)$ for $(z,x)$. Report $S_Z,S_X\in\{-1,0,1\}$ including zero for lost or failed slots. Write $g_Z=\mathbb E[zS_Z]$, $g_X=\mathbb E[xS_X]$ and $g=\min(g_Z,g_X)$. The scoring weights are fixed after conditioning with the known positive denominators. No trial is discarded.

No signalling on [complete local histories][balance] makes $(3R(A_t)+2R(B_t))/5$ independent of $t$ for each Bob policy. This gives three diagonal equalities. The fourth comparison

$$
3R(A_0)+2R(B_3)=3R(A_1)+2R(B_2)
$$

mixes outcomes from different settings. We test it separately. For $H$ both sides are $[u]+[v_0]+2[v_1]+[v_2]$.

**Reuse and admission.** [The Lean archive][lean] recovers rational laws and their kernel. Reconstructing a law grants no simultaneous sample. [#1928][common] needs a coupling preserving the ties. [P–G][pg] uses a common launch history and a later check. Here the settings are alternatives. Perfect prediction of Alice for every whole-word outcome is a useful control, but an individual bit has only one conclusive outcome. The [steering comparison][steer] needs an independent uncertainty input. The [rank-one exclusion][rank] requires a ray representation with a dynamics lift. None of these premises is used to infer the new implication. Feasibility is checked below on one source.

## 2. The conclusive events

For every $j$ the probability of returning zero is $1/5$. In each setting $t$ the joint probability of Alice reporting $B$ and Bob returning zero at $j$ is

$$
\Pr(B,0\mid t,j)=\tfrac15\,\mathbf1_{j\in J_t}.
$$

Consequently the zero outcome fixes the answer for any chosen Alice setting. The four resulting lists of answers differ pairwise. This is a statement about conditional probabilities for the different settings. We use no joint assignment to alternative measurements.

### Bell-local models

Let $\mu$ be the common law of shared state $\lambda$ independent of both settings. At fixed $\lambda$ use product responses. Write $a_t(\lambda)$ for Alice's probability of $B$ and $q_j(\lambda)$ for Bob's probability of returning zero at setting $j$. On $D_j=\{q_j>0\}$, $a_t=\mathbf1_{j\in J_t}$ almost surely, since the integral of the nonnegative product of $q_j$ with the wrong-response probability is zero. The $D_j$ are disjoint up to null sets. Each has mass at least $1/5$.

For every $t$ the two sets with $j\in J_t$ already account for at least $2/5$, the entire probability of $B$. Thus each $D_j$ has mass exactly $1/5$, and on the remaining set $D_u$ of mass $1/5$ Alice always reports $A$. For any Bob kernel average it over each set, labelling $D_j$ by $v_j$. This defines a stochastic channel $K$ with

$$
R=KH.
$$

The result allows stochastic devices, memory, local disturbance and hidden preparation context. No equality of conditional hidden laws was imposed.

### Quantum models

Let $\Omega$ be a finite-dimensional bipartite density operator, $\rho$ its Alice marginal and $F_t$ Alice's effect for $B$. At Bob let $E_j$ be the zero effect of binary setting $j$. All are general effects between zero and identity. For each Bob effect $E$ define the positive subnormalized Alice state $\sigma(E)$ by

$$
\operatorname{tr}(M\sigma(E))=\operatorname{tr}((M\otimes E)\Omega).
$$

Then $0\le\sigma(E)\le\rho$ and $\sigma(I)=\rho$. We use the standard support fact that positive matrices $D,T$ with $\operatorname{tr}(DT)=0$ have $D$ zero on the support of $T$, since $\|D^{1/2}T^{1/2}\|_{\rm HS}^2=0$.

**Orthogonality.** Set $\sigma_j=\sigma(E_j)$ and let $P_j$ project onto its support. Each $\sigma_j$ has trace $1/5$. Apply the support fact to the wrong-answer effect $F_t$ or $I-F_t$ to get

$$
F_t P_j=\mathbf1_{j\in J_t}P_j.
$$

Each pair of patterns differs for some $t$, so the corresponding supports are orthogonal eigenspaces or subspaces thereof. Set $P_u=I-\sum_j P_j$. This step uses neither a joint Bob measurement nor commutation of Alice's effects.

**Saturation.** Write $p_j=\operatorname{tr}(\rho P_j)$. Each $p_j\ge1/5$ because $\rho\ge\sigma_j$ separately. The four subspaces reduce each self-adjoint $F_t$, giving
$$
F_t=\sum_{j\in J_t}P_j+P_uF_tP_u,\qquad
\tfrac25=\operatorname{tr}(\rho F_t)\ge\sum_{j\in J_t}p_j\ge\tfrac25.
$$

Every $j$ occurs, so $p_j=1/5$ for all four and $\operatorname{tr}(\rho P_u)=1/5$. The positive remainder $P_uF_tP_u$ has zero expectation in $\rho$ and therefore in every $0\le T\le\rho$. We never summed the four alternative conditional states on the assumption that their sum was bounded by $\rho$.

**Every Bob record.** A fixed local policy, including adaptive steps and local collaborators, gives one positive operator valued measurement $(M_y)_y$ on Bob's complete input. Within the isolated quantum benchmark this follows by composing the actual local instruments along each branch and pulling the identity back to the input. Retain the failure branches so $\sum_y M_y=I$. Put $T_y=\sigma(M_y)$. For $w=u,v_0,\ldots,v_3$ use $P_{v_j}=P_j$ and set
$$
K(y\mid w)=5\operatorname{tr}(P_w T_y).
$$
These numbers are nonnegative and sum to one over $y$ for each $w$, since $\sum_y T_y=\rho$. The joint probability of $B,y$ at $t$ is $\sum_{j\in J_t}K(y\mid v_j)/5$ by saturation. The complementary terms give $A,y$. Dividing by the two Alice probabilities gives $R=KH$ for every policy. The same five word labels work for all these kernels.

**What can be combined.** Here one can also justify a joint measurement for the calibrated bits on the occupied support in the unrestricted quantum benchmark. For each $w$ define the subnormalized Bob state $\tau_w$ by testing $P_w$ on Alice in the trace formula with the roles reversed. Each has trace $1/5$ and they sum to Bob's marginal. This is a mathematical decomposition. It requires no extra Alice setting in the experiment. Then
$$
\operatorname{tr}(E_j\tau_w)=\operatorname{tr}(P_w\sigma_j)
=\tfrac15\,\mathbf1_{w=v_j}.
$$
Thus $E_j$ acts as identity on the support of $\tau_{v_j}$ and zero on the other four supports. The supports are pairwise orthogonal. Their projections give the word measurement on Bob's occupied space, extendible by assigning its orthogonal complement to $u$. Projecting its outcome to each bit gives the original binary effects on that space. Alice's conditional states at Bob lie there because their weighted sum is his marginal.

This gives neither equality of instruments after the read nor compatibility of the actual $Y$ measurement with that projective measurement. The simulation $KH$ concerns the specified conditional laws. The proof does not exclude entanglement in untested degrees of freedom, or give an embedded observer the means to implement a projection.

## 3. Sharpness and the scope of the ties

The whole-word version implies the binary tests by projection. Conversely every stochastic $K$ is feasible in both versions. Share one uniformly random word from the five. Alice reports $B$ precisely for $v_j$ with $j\in J_t$. Bob reads the requested bit, returns the whole word when offered, or samples $K$ from the word. A quantum realization uses a uniform mixture of five matched orthogonal label pairs, with diagonal local effects for the same rules. Both local marginals are independent of the remote choice. For the declared service alphabets one may keep all other outputs constant. If Bob also sees the whole label, it too is processing of the word.

Thus the possible Bob report laws are **exactly** the stochastic processings of $H$ in both models. This concerns Alice's specified binning and Bob's complete finite report. A refinement into new Alice outcomes would be a different comparison. Both the diagonal and cross equalities follow on every such Bob record by linearity. Neither equality was required on a hypothetical joint record. Stable column laws and faithful mixing are needed to interpret the four comparisons as preservation of all [mixture equivalences][p].

Reuse [G’s word certificate][g]. If $q$ is uniform over the four $v_j$, the class laws for scoring are $([u]+2q)/3$ and $q$. Their total variation is $1/3$, bounding $g_Z$ after any processing because the first score is bounded by one. Return $(1,0)$ on $u$, and $(-1,s_j)$ on $v_j$, with $s_j=1$ for $j=1,2$ and $-1$ otherwise. The gains are $(1/3,5/6)$, proving the sharp smaller gain $1/3$. The zero is included in the score. This supplies the positive control on the same source.

## 4. A no-signalling advantage excluded by the quantum benchmark

Use [G’s attaining law][g] as a different setting from every calibrated read. Write $e_{i,k}$ for a point mass on score pair $(i,k)$, $C_i=(e_{i,+}+e_{i,-})/2$ and
$$
D(r)=\tfrac{1+r}{2}e_{-,+}+\tfrac{1-r}{2}e_{-,-},\qquad (m_0,m_1,m_2,m_3)=(1,0,-1,0).
$$
Take
$$
R(A_t)=\tfrac59 C_+ +\tfrac49 D(m_t),\qquad
R(B_t)=\tfrac13 C_- +\tfrac23 D(-m_t).
$$

For Bob setting $b$ let $L_b$ be this law, the relevant bit projection of $H$, or $H$ when offered. Set the joint table to
$$
p(a,y\mid t,b)=p_a L_b(a_t)(y),\qquad p_A=3/5,\quad p_B=2/5.
$$
This formula specifies probabilities. It sends no label to Bob. All columns are normalized convex combinations, giving Alice marginal $p_a$ for every $b$. Bob gets a uniform word or its corresponding binary marginal, or $C_+/3+2C_-/3$ since $D(r)+D(-r)=2C_-$. These are independent of $t$. Take no other informative outputs, with fixed local timing and no failures. The resulting finite histories are no-signalling in both directions.

In $3R(A_i)+2R(B_j)$ the only variable term depends on $m_i-m_j$. The cross equality holds because $m_0-m_3=m_1-m_2$. As a control, change only the report columns at $t=1$ to those at $t=0$. This preserves the diagonal averages, calibration and scores but makes the two cross differences $1$ and $2$. The no-signalling condition alone leaves that fourth tie unprotected.

For the original table the mean first scores by class are $1/9,-1$. On the scored columns the conditional second means are $4x/9$ on A and $2x/3$ on B. Both gains are $5/9$. This violates the certificate for every Bell-local and quantum model above. Directly, a channel would require
$$
K[u]=3R(A_0)-2R(B_2)=(5C_+-2C_-)/3,
$$
which has negative entries. For the upper bound [G’s weighted-tie proof][g] uses only $3R(A_0)+2R(B_0)=3R(A_2)+2R(B_2)$, already required by no signalling. Hence $5g_Z+4g_X\le5$, giving the matching ceiling. This is a calibrated separation, not an inequality for arbitrary Bell data.

A controller given the remote setting and outcome could sample the stipulated conditional table. Making the setting readable at Bob immediately breaks isolation and complete-history balance. Even a concealed transfer with balanced outputs invalidates the screened local explanation. The no-signalling table specifies alternative returns. It supplies no reusable device, later simultaneous check or native carrier.

## 5. Physical interpretation and stop

* **Derived within the comparison.** The resource that forces processing is the pattern of conclusive outcomes together with the exact probability mass they exhaust. The distribution under a bare no-signalling condition need not have that structure. The separate reads and the whole-word control give the same answer here. This is exact paper mathematics. We reused Lean results for the archive under their stated hypotheses. No new kernel verification was performed.
* **Incompatible within scope.** With this common source, independent choices and exact passive calibration, a balanced gain above $1/3$ cannot be a quantum prediction. This applies even before requiring any subsequent check of the same launch. The [earlier lottery][pg] can use preparation information that a separated Bob cannot be given for free. Its preparation split, if it distinguishes remote settings in Bob's accessible history, would itself defeat the required balance. A split of the cross tie alone would have a different meaning.
* **Additional conditions.** In a deterministic model trace every local read, memory, clock, switch, validity or failure record, feedback path, compression and helper action back through the full interval. If no remote control input can influence any of them in either direction, the complete local histories are functions of the local policy and the shared uncontrolled initial state. With a setting-independent law for that state this gives a product of point responses at fixed state. Include shared randomness in that state. The controller settings themselves may vary. Independence of the source from the choices is separate from absence of propagation. [The radius-two example][cone] justifies screening only while the actual dependency cones, including wraparound, miss the remote interventions. Equal marginal laws alone do not prove that fact.
* **Unresolved.** [K][k] shows why an individual site need not see what several sites record. Track what can be combined in time to affect a common local action. Neither free pooling nor a ban on assistance is warranted. Include the state left by each earlier use, all [continuing branches][branch] and any direct paths bypassing the nominal reader. Do not reset a source at a shared prefix. A path crossing the cut ends the isolation argument. The native pair, calibrated operations, source weights, selection, and physical limits on joint access remain unsourced. No claim extends from exact zeros to imperfect detectors.

**Broader implications.** Hidden information, local contact and operational restrictions can coexist. The classical source already attains the quantum optimum. For Bob's conditional tables there is a common record respecting preparation equivalences. This supplies no physical joint reader for arbitrary instruments. Conditional sorting of data by distant outcomes neither certifies entanglement nor demonstrates an uncertainty law. Even in quantum theory this test gives no steering advantage in the scored observations.

For [interference][fringes] and [erasure][erase], unchanged earlier statistics are only one requirement. An independently controlled late read, an exclusive event law, absence of premature reference leakage and a [matched sham][sham] still matter. The present comparison has no interference phase or detector event mechanism. It does not select Born weights. Reject this proposed above-threshold behaviour as a reconstruction target under this calibration. Retain the [OI-superset objective][target]. No conclusion that every OI model must be quantum follows.

**Disposition.** Stop on the structural answer. The candidate for later Lean reuse is the support argument in §2, where orthogonal conclusive sectors exhaust a family of marginal budgets and constrain every other record. Its possible general use merits reassessment only if needed beyond this case. No priority claim over the literature, additional formalization, numerical study or follow-on investigation. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Stage 1, Node 3, Q2R and all other stops stand.

Signed 13 December 2026 UTC · Coordinating Codex, with parallel analytical contributions on the Bell-local and no-signalling controls

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[authority]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7678087169
[start]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7678095892
[plan]: https://github.com/amaybaum/incompleteness/blob/6b99793884764e1d3d2668145d1b5b85f66b97f1/verification/programmes/oi-qm/reconstruction/causal-separation-914-20261213/PLAN.md#L1
[review]: https://github.com/amaybaum/incompleteness/blob/6b99793884764e1d3d2668145d1b5b85f66b97f1/verification/programmes/oi-qm/reconstruction/causal-separation-914-20261213/PLAN-REVIEW.md#L1
[target]: https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-6891338304
[fringes]: https://github.com/amaybaum/incompleteness/blob/fbbad0259726c714e7b8c0a57d795e1efcbd7237/verification/programmes/oi-qm/reconstruction/two-path-interference-914-20261202/SYNTHESIS.md#L9-L20
[erase]: https://github.com/amaybaum/incompleteness/blob/fbbad0259726c714e7b8c0a57d795e1efcbd7237/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/02-MATCHED-SETTING-AMENDMENT.md#L49-L61
[sham]: https://github.com/amaybaum/incompleteness/blob/fbbad0259726c714e7b8c0a57d795e1efcbd7237/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/2-WHICH-PATH-RESULT.md#L42-L62
[pg]: https://github.com/amaybaum/incompleteness/blob/a19a2f2e4771194624ff2b8fb5888051a63d4763/verification/programmes/oi-qm/reconstruction/later-check-914-20261213/RESULT.md#L64-L124
[balance]: https://github.com/amaybaum/incompleteness/blob/fbbad0259726c714e7b8c0a57d795e1efcbd7237/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/prepared-pair-source.md#L85-L131
[cone]: https://github.com/amaybaum/incompleteness/blob/fbbad0259726c714e7b8c0a57d795e1efcbd7237/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/composition-source-map.md#L97-L122
[source]: https://github.com/amaybaum/incompleteness/blob/fbbad0259726c714e7b8c0a57d795e1efcbd7237/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/pair-operation-source.md#L164-L176
[p]: https://github.com/amaybaum/incompleteness/blob/fbbad0259726c714e7b8c0a57d795e1efcbd7237/verification/programmes/oi-qm/reconstruction/launch-bit-914-20261213/RESULT.md#L9-L42
[g]: https://github.com/amaybaum/incompleteness/blob/fbbad0259726c714e7b8c0a57d795e1efcbd7237/verification/programmes/oi-qm/reconstruction/paired-gains-914-20261213/RESULT.md#L11-L70
[common]: https://github.com/amaybaum/incompleteness/blob/fbbad0259726c714e7b8c0a57d795e1efcbd7237/verification/programmes/oi-qm/reconstruction/preparation-equivalence-914-20261213/RESULT.md#L20-L68
[k]: https://github.com/amaybaum/incompleteness/blob/fbbad0259726c714e7b8c0a57d795e1efcbd7237/verification/programmes/oi-qm/reconstruction/k2-paired-read-914-20261213/RESULT.md#L99-L149
[lean]: https://github.com/amaybaum/incompleteness/blob/fbbad0259726c714e7b8c0a57d795e1efcbd7237/verification/programmes/oi-qm/born/born-geom-full-history-lean-1059-20261210/BORNFullHistoryArchive.lean#L99-L122
[rank]: https://github.com/amaybaum/incompleteness/blob/fbbad0259726c714e7b8c0a57d795e1efcbd7237/verification/programmes/oi-qm/born/born-restrict-1059-20261210/RESULT.md#L1-L22
[branch]: https://github.com/amaybaum/incompleteness/blob/fbbad0259726c714e7b8c0a57d795e1efcbd7237/verification/programmes/oi-qm/reconstruction/native-two-use-868-20261208/RESULT.md#L12-L37
[steer]: https://github.com/amaybaum/incompleteness/blob/fbbad0259726c714e7b8c0a57d795e1efcbd7237/verification/programmes/oi-qm/bell/bell-phys-1060-20261130/CK3.md#L172-L178
