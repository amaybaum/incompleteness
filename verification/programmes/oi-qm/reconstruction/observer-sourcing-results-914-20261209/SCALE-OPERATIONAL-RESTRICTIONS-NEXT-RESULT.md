# Late donor selection with a retained trit on the shared F₃ ring

Under the supplied preparation law and complete-record capacity criterion, the sharp ideal error is $2/3$ with zero additional retained trits and zero with one. These values hold for each requested bank and for the uniform average of the two requests. Both banks retain their raw contact paths and their contribution to the original target in both regimes. The first unresolved physical link remains native common loading. **Physical measurement sourcing remains NOT PASSED.**

This is a paper derivation under the owner-approved plan at SHA-256 `dc709b6f21b6fa6150a7078ece7e8a1fe80d2467e1f80ef0e76881c9055d2181`. It uses the one frozen layout and two capacities within the 60-minute paper cap. Independent result review is pending. [Accepted plan](SCALE-OPERATIONAL-RESTRICTIONS-NEXT-PLAN.md) · [Independent plan review](SCALE-OPERATIONAL-RESTRICTIONS-NEXT-PLAN-REVIEW.md)

## Fixed layout and law

Use the reviewed 32-site update $M(p,c)=(c,Ac-p)$ on $\mathbb F_3$, with $(Ac)_j=c_{j-1}+c_{j+1}$, the eight binary donor sites at $\pm2,\pm4,\pm6,\pm8$, and $b=\delta=0$. Keep the independent stock coefficients $k_-,k_+$ on $w_-=(0,e_{-5}-e_{-7})$ and $w_+=(0,e_5-e_7)$. Write $X=s_-$, $Y=s_+$ and $S=X+Y$. The supplied law first sets $X,Y$ to independent uniform trits, then draws each bank word uniformly from its specified residue class. The words $0000$, $1000$ and $1100$ show that every residue class is nonempty, so the law gives positive probability to every binary word and to every residue pair. The stocks are independent uniform trits. The calibration classes condition this same law on the required labels, which are available to the scorer. The receiver policy and the geometry, cut times and read opportunities stay fixed. These inputs fix the ideal statistical comparison. [Fixed interface and law](SCALE-OPERATIONAL-RESTRICTIONS-NEXT-PLAN.md#fixed-interface-and-one-resource-change)

Both regimes grant $S$ and differ only in whether an extra retained trit is available. The auxiliary message is frozen from the contact window before the independent request $q\in\{-,+\}$ released after cut 8. The selected residue is due by cut 10, with both original target pairs preserved and the first result still readable. The capacity criterion concerns every donor-dependent route available by that deadline. [Capacity criterion](SCALE-OPERATIONAL-RESTRICTIONS-NEXT-PLAN.md#decision-and-matched-controls)

## Sharp error and exact answerability

Fix $S=s$ and the donor-independent side inputs $u$, including any independent controller tape that is supplied. The pairs $(x,s-x)$ each had probability $1/9$ before conditioning on $S$. Conditional on $S=s$ and $u$, $X$ is therefore uniform on $\mathbb F_3$. Independence of the late request keeps this law at each requested setting. For fixed $s$, the desired answer is $f_{-,s}(x)=x$ or $f_{+,s}(x)=s-x$. Each map is a bijection on the same three possible $x$ values.

Let $B$ be the common pre-choice message with at most $K$ values at fixed $s,u$ through which all further donor dependence reaching the receiver factors. Allow $B$ to depend on the full donor words and on randomized encoding, so $p_b(x)=\Pr(B=b\mid S=s,u,X=x)$ averages over any remaining uncertainty. At fixed $s,u,q,b$, let $D_{q,b}(a)$ be the law of the output. This law includes an invalid or missing output symbol. Adaptation after choice, including data-dependent controls and stopping within the capacity criterion, is included in $D_{q,b}$. The conditional probability of a scored success is at most the probability of a correct output, since a lost first record or an altered target is also a failure. Thus

$$
\begin{aligned}
\Pr(\text{success}\mid S=s,u,q)
&\leq \frac13\sum_b\sum_{x\in\mathbb F_3} p_b(x)D_{q,b}(f_{q,s}(x))\\
&\leq \frac13\sum_b\sum_{x\in\mathbb F_3} D_{q,b}(f_{q,s}(x))\\
&\leq K/3.
\end{aligned}
$$

The second inequality uses $p_b(x)\leq1$. The last uses the bijection and the fact that the decoder's probabilities over valid answers sum to at most one. The bound holds before averaging over $u$ and $S$. It therefore applies to either fixed request and to independent uniform request weighting. Randomized encoding and decoding, later access conditioned on the request and extra failures cannot evade it while the factorization holds. For $K=1$, the three supported pairs at a fixed $s,u$ all have the same available donor information, and exact late answerability is impossible for either request. The error is at least $2/3$ per setting and in the average.

The paper decoders use supplied passive contact delivery, target delivery and independent request release. They leave the first copy of $S$ readable and write the late answer separately at the declared deadline without changing either target field. Both have the same read opportunities at the two contacts at cuts 3 and 4. In these decoders the information available after that window consists of the supplied sum, the specified auxiliary message and the donor-independent side inputs.

| Extra retained trits | Message and decoder | Error for $q=-$ | Error for $q=+$ | Uniform average |
| --- | --- | --- | --- | --- |
| 0, $K=1$ | Use a constant message. After the request, answer from the fixed completion $(0,S)$, giving $0$ on the left and $S$ on the right. | $2/3$ | $2/3$ | $2/3$ |
| 1, $K=3$ | Retain $B=X$ from the left contact at cut 3, or its declared retained copy at cut 4. After the request, answer $B$ on the left and $S-B$ on the right. | $0$ | $0$ | $0$ |

In the first row, either decoder is correct exactly when $X=0$. In the second row, the decoder is correct on the entire frozen support. Right and left residues equal to zero are ordinary successful values in both rows whenever the answer is correct and the record requirements hold. A task that only requests the original sum has the same $(0,S)$ raw target route at cuts 8 and 10 in both regimes. With the supplied target read alone it can answer that task exactly in both. [Reviewed target fields](COMMON-F3-INTERFACE-NEXT-RESULT.md#witness-and-controls)

## Matched field and record controls

At a contact $j\in\{-5,5\}$ the ordered field at cut 0 is $(0,k_j)$ and at cut 2 it is $(r_j,0)$, where $r_j=d_{j-1}+d_{j+1}$. Whole-pair readiness still fails for a single inner donor. The cut-2 current slot is zero in all trials. The reviewed pairs at cuts 3 and 4 are $(0,s_j)$ and $(s_j,0)$, where $s_{-5}=X$ and $s_5=Y$. The same sum-of-slots decoder reads both. Reuse those identities with the stocks held fixed. [Reviewed contact and target controls](COMMON-F3-INTERFACE-NEXT-RESULT.md#witness-and-controls) · [Independent result review of the shared ring](COMMON-F3-INTERFACE-NEXT-RESULT-REVIEW.md)

| Donor contrast at the same stocks | Contact pairs at cut 2 at $-5,5$ | Decoded residues at each of cuts 3 and 4 | Target pair at each of cuts 8 and 10 |
| --- | --- | --- | --- |
| All donors zero | $((0,0),(0,0))$ | $(0,0)$ | $(0,0)$ |
| Only $d_{-6}=1$ | $((1,0),(0,0))$ | $(1,0)$ | $(0,1)$ |
| Only $d_6=1$ | $((0,0),(1,0))$ | $(0,1)$ | $(0,1)$ |

Each contrast changes the corresponding contact trace and the common target. This establishes sensitivity to both banks at the declared cuts in each regime. In the passive paper model, compare sampling and omitting the contact read on the same starting history and stocks. Both use the same $M$ trajectory. The cut-0 stock pairs, both cut-2 pairs, both contact pairs at cuts 3 and 4 and both target pairs at cuts 8 and 10 agree between those comparisons. Omitting sampling leaves those fields in place and removes that access route. The matched retention comparison itself keeps the read opportunities in both regimes. Its access error is distinct from a change to a contact or a target field. A comparison with a stock-matched physical sham would require a sourced implementation. [Near/far causal-access baseline](RELATIONAL-SCALE-NEXT-RESULT.md)

The complete attempted-trial record includes the resource arm and late request, acquisition and retention resources, accessible readiness and release timing, the acquired and retained value at each declared read or its status, delivery status, any accessible side fields and late routes, both target checks, readability of the first target and the late answer or its status. Score a genuine zero separately from unreadiness, load refusal, lost retention, missed or malformed reads, delivery failure, and stop. Score invalid or missing answers, loss of the readable first result and altered target records as failures. The ideal decoder witnesses supply successful delivery and recording. The native failure branches have unassigned probabilities.

Timing, flags, query indices, communication and in situ registers can themselves carry donor information. Any usable late reread or recapture of a contact field outside the factorization requires a revised capacity assessment. The scored record can include external checks that are unavailable to the receiver. Such checks can remove successes. A check accessible in time to help choose the answer belongs in the resource assessment. The proof gives a bound on the policies satisfying the full criterion. The installed stock and raw retention identities leave the physical coverage of that criterion open. [Complete-record criterion](SCALE-OPERATIONAL-RESTRICTIONS-NEXT-PLAN.md#decision-and-matched-controls)

## Classical comparison and physical disposition

The passive classical receiver with both contacts working, the supplied law and the same retained capacities attains both rows of the comparison. It can process freely within the complete-record criterion, with every available communication route counted. The comparison concerns a late choice of residue on a fixed carrier, with the same required sum. The earlier block-average and concentration results concern different observables or preparation comparisons. The calibrated qubit benchmark concerns two Pauli calibration pairs, sequential gain and complete measurement records. Applying it here would require common physical preparations, selectable calibrated effects, an appropriate record comparison and a scoped exclusion of the classical model. The classical model already reproduces these ideal ternary recovery scores. [Block-average comparison](../oi-scale-1-preservation/OI-SCALE-1-RESULT.md) · [Concentration comparison](../oi-scale-1-concentration-preservation/OI-SCALE-1-CONCENTRATION-RESULT.md) · [Calibrated qubit benchmark](../oi-scale-1-incompatibility-preservation/OI-SCALE-1-INCOMPATIBILITY-RESULT.md#independent-qubit-comparison)

**Derived within the comparison.** The two per-setting optima, their corresponding average errors, the ideal exact-answer witness and the unchanged raw target route follow on the declared model. The relational resource is zero or one additional retained trit for one residual ternary degree of freedom at a fixed sum.

**Conditional and scoped incompatibility.** The quantitative error uses the supplied law, granted sum and complete-record criterion. Exact late answerability with zero extra capacity is incompatible with those constraints and the full conditional support. This excludes the tested policy class at that capacity.

**Unresolved physical conditions.** The pinned evidence supplies arranged loads and stocks. The first unsupported link is a native loader supplying the same joint eight-donor law across independently selectable calibration and target attempts. The physical assessment stops there. A physical capacity comparison also needs an executable change of available retention under the same rule, readiness, an accessible clock or relational release, an independent selector and actual accessible delivery of the contact data, target and late answer. The proof uses ring sites, cuts and record capacity. Relativistic covariance, gravitational sourcing and classical emergence remain separate programme questions. No physical premise is adopted. **Physical measurement sourcing remains NOT PASSED.** [Native sourcing stop](COMMON-F3-INTERFACE-NEXT-RESULT.md#physical-scope-and-stop) · [Relational programme](https://github.com/amaybaum/incompleteness/issues/1602) · [Gravitational sourcing](https://github.com/amaybaum/incompleteness/issues/873)
