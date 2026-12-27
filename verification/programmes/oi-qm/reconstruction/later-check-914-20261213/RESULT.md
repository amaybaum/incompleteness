# [#914][issue] · One later check reveals the cost of retaining two informative reports

**Goal link (§A.47).** An observer may obtain information, keep it and interact again. Does acquiring the first information limit another observation of the same system? We test coexistence with a specific set of preparation equalities. We do not require an infallible apparatus.

**Conditional result.** In the [P history model][launch], the largest achievable minimum of the two gains at commitment is $5/12$. An independent coin choosing between two classical readouts suffices. For a check of **any one fixed offset** after commitment, the full record must reveal a preparation difference, or the check or retention must sometimes fail, if the gain exceeds $1/3$. In the [frozen plan][plan] notation,

$$
(g-1/3)_+ \le \frac{5}{12}(D+2E) \le \frac56(D+E).
$$

At $g=5/12$ the necessary condition is $D+2E\ge 1/5$. A perfectly retained faithful check can coexist with the high gain if a formerly equivalent preparation pair becomes distinguishable. The inequality does not force a change of the carrier.

[Owner authorization][approval] · [Signed plan review][review] · [Freeze and start][start] on 13 December 2026 at 17:05:15 UTC. Plan SHA-256 **e739391f32585d6eb02f81373bf68c1189ce60a762dc0a268327f72816ef0561**. Admission passed at 17:05:32 UTC. [#1928][common] controls a full equivalence-preserving coupling. Its supported-row argument suggests testing a single zero of the passive word. It supplies no error estimate for a later check. [P][P] gives the timing and joint leakage controls. [G][G] gives a word channel with both gains positive. The lottery below clears the threshold. The [physical source gap][source] stops physical attribution at launch. The comparison that follows is analytical.

## 1. Histories and what the reader can use

Keep [#1059][archive] key (2,3). All indices on the four-cycle are modulo four. Let $u=1111$ and let $v_k$ be the word whose only zero is at position $k$. A passive bit is one for an empty site. Use $L=x_0(0)$ and the passive word $W$ of the **same launch under free evolution**. The possible histories are

$$
h_\emptyset=(0,u),\qquad f_{k}=(0,v_k),\qquad b_{k}=(1,v_k).
$$

Rule 2 leaves the empty state fixed and translates a singleton one site to the left. Under P’s supplied launch counts the eight input columns have the following uniform supports.

| Input | Histories |
| --- | --- |
| $A_t$ | $h_\emptyset,f_{1-t},f_{2-t}$ |
| $B_t$ | $b_{-t},f_{3-t}$ |

Here $b_k$ comes from a singleton launched at site zero. No reader receives the input column, branch, selector, schedule, elapsed time or any counterfactual as a free label. We allow one response law conditional on $(L,W)$ with common independent stock, including the law of the common state before the check and subsequent responses given the query. This is an upper description for systems whose preparation dependence factors through these histories. The index $W$ identifies the delivered phase for the analyst. An apparatus would have to acquire its inputs. If other preparation-dependent channels drive it, the restriction needs new justification.

Use the same incident history at release $r$ for the request at $r+1$. As in P, the two branches are released at $4+a$ and $4+b$ respectively for each schedule $(a,b)$. Keep the passive service separately, with the prescribed word law $H$ for reads at $r+4$ through $r+7$. In the paired service commit the first sign by $r+8$ and both by $r+9$. Denote the scored pair by $Y=(S_Z,S_X)$. Each sign lies in $\{-1,0,1\}$, with zero for a failed or lost slot. A recorded failure counts. At $r+10$ independently choose omission or one offset $j$. Seek a sample at $r+12+j$ and a return by $r+16$, charging through absolute tick 23. Free periodicity makes $W_j$ the reference. Score before this choice. Preparing different earlier reports depending on the later query would violate the common-prefix condition.

Use $P_{ab}=(3A_a+2B_b)/5$ with identical column laws across uses, including separate preparations, and faithful mixing. At commitment assume the four exact ties of the plan on the pair, namely $P_{tt}$ versus $P_{00}$ for $t=1,2,3$, and $P_{03}$ versus $P_{12}$. Additional visible fields can invalidate a tie. [The Lean archive identities][kernel] give rational reconstruction and marginalization. [P’s paper transfer and independence argument][rank] give the same kernel over the reals and show these four differences span it. That exact result does not transfer an error tolerance. Below we use the actual normalized comparisons directly.

## 2. How much do the two inputs buy?

Write $U,F_k,J_k$ for the conditional laws of $Y$ on $h_\emptyset,f_k,b_k$ respectively. Five times the law on $P_{tt}$ is

$$
U+\sum_{k=0}^3 F_k+(J_{-t}-F_{-t}).
$$

The diagonal ties give $J_k-F_k=\delta$ is independent of $k$. This also suffices for the cross tie since both unnormalized laws then equal $U+F_0+2F_1+F_2+\delta$. Write $\delta=\delta^+-\delta^-$ for disjoint positive and negative parts. Both have mass $\lambda=\|\delta\|_1/2\in[0,1]$. Positivity gives

$$
F_k=\delta^-+R_k,\qquad J_k=\delta^++R_k,
\qquad R_k\ge 0,\quad \sum_y R_k(y)=1-\lambda.
$$

The mass $\lambda$ measures how much the report can change with the launch bit at fixed moving phase. Only the residual $R_k$ varies with $k$.

For [G’s scores][score] alone, weight $(A_0,A_2,B_2,B_0)$ equally in $(z,x)$ order $(++,+-,-+,--)$. This changes no preparation weights in the four tests. Put $g_Z=\mathbb E[zS_Z]$, $g_X=\mathbb E[xS_X]$, $g=\min(g_Z,g_X)$. Each gain is the integral of its score against the half-difference of the report laws conditioned on the corresponding true sign. The class laws are $(U+2\bar F)/3$ and $\bar F+\delta/2$, with bars denoting four-index averages. The two half-differences are therefore, by the support table,

$$
V_Z=U/6+\delta^-/12-\delta^+/4-\bar R/6,\qquad
V_X=5(R_1+R_2-R_0-R_3)/24.
$$

Taking the sum of absolute values gives

$$
|g_Z|\le 1/3+\lambda/6,\qquad |g_X|\le 5(1-\lambda)/6.
$$

**Attainment.** Before reading, select the following first arm with probability $\lambda$ independently of preparation. Allow the same deadline and stock budget in both arms.

* Launch only. Return $(1-2L,0)$. Its gains are $(1/2,0)$ because $L$ vanishes on the A columns and is fair on each B column.
* Passive word only. Use [G’s control][G], returning $(1,0)$ on $u$ and $(-1,\sigma_k)$ on $v_k$, with $\sigma_k=1$ for $k=1,2$ and $-1$ otherwise. Its gains are $(1/3,5/6)$.

Each arm preserves all four ties. So does the lottery even when its independent choice is visible, provided no extra fields split a tie. Both upper bounds are attained together. Their intersection at $\lambda=1/2$ gives the sharp $g=5/12$. If desired, replacing each displayed zero in these rules by a fixed plus sign leaves the gains unchanged because each affected delay contrast vanishes. No success filter is involved. The arm is chosen before the two reports. A common state can keep the selected pair for both deadlines without knowledge of the later query. This uses ideal storage under the conditional model.

Combining the inputs gives no advantage over this random allocation for the two gains. This conclusion concerns scores and does not identify every conditional response kernel with a lottery. The support has no $(1,u)$ partner. The history restriction also excludes [G’s $5/9$ extremum][G] for this service. A physical coin, switch and access to either arm remain assumptions.

## 3. Why one later check suffices

Let $D_j$ be the largest total variation distance between the two complete accessible laws of a tested tie at offset $j$. Let $D$ maximize over all four offsets and omission. Total variation is half the sum of absolute differences. Let $E_j$ be the largest, over the eight columns, probability that the check is absent, late or wrong relative to $W_j$, or the committed record is not retained. Take the union of these events, and set $E=\max_j E_j$. Loss of a recorded failure also counts. The terminal record must permit the same read of the retained pair and check across starts, or register a missing return. No independent flag for an incorrect answer is assumed.

**One diagonal comparison.** Fix any $j$. For $j\ne0$ compare $P_{-j,-j}$ with $P_{00}$. For $j=0$ compare $P_{00}$ with $P_{11}$ in that order. Both are among the prescribed comparisons up to orientation. In each, the first schedule places $b_{j}$ at the word $v_j$, the second $f_{j}$, each with weight $1/5$. This is exactly the word for which the reference bit is zero. The query is independent of the actual committed prefix, so the ideal joint laws of $(Y,W_j)$ differ by

$$
\delta/5\quad\text{on the zero slice},\qquad
-\delta/5\quad\text{on the one slice}.
$$

The second equality uses the exact commitment tie. **Both slices count.** Their combined total variation is $2\lambda/5$. This joint law uses one actual prefix and its own free reference in the analysis. It never joins outcomes from conflicting later choices.

**Real return.** Project the actual terminal transcript to the returned pair and check with a missing symbol where necessary. On each side use the coupling of this projection with $(Y,W_j)$ provided by the same launch and committed pair. The two agree except on an event of probability at most $E_j$ by faithful mixing. On any event the difference of its two probabilities is bounded by that mismatch probability. The two actual projections differ in total variation by at most $D_j$ because projection cannot increase distinguishability. Two coupling bounds and the triangle inequality yield

$$
\frac{2\lambda}{5}\le E_j+D_j+E_j.
$$

Since $(g-1/3)_+\le\lambda/6$, this proves the stated bound **for each offset separately**, with $D_j,E_j$ in place of $D,E$. The constant is independent of transcript size. The analyst chooses the relevant diagonal comparison for the fixed offset. The reader does not need the preparation label or all four samples. Knowing which single check will be offered at design time gives no escape under these same laws. Changing the earlier reports with the chosen continuation would invalidate the comparison.

At $g=5/12$, every such check with $E_j=0$ exposes at least $1/5$ total variation on the indicated pair. If $D_j=0$, at least one column has failure or loss probability at least $1/10$. These are necessary conditions. We do not claim optimal error constants.

**What the cost can mean.** In the mathematical half lottery let a later reader return the actual free bit, retaining the reports and selector. Take no other informative outputs. In the word arm the enlarged record is still processing of $W$. In the launch arm the bit-zero slice can change by moving one launch mark of weight $1/5$ between the two sign values. The bit-one slice changes oppositely. This holds on the cross comparison too, where the marked word moves from $v_1$ to $v_2$. Hence the largest distance including the selector is $(1/2)(2/5)=1/5$, and $E=0$. Omission reveals no split in this example. The extra information can account for the whole cost with free carrier evolution. A stored value could also answer a check correctly after disturbance. Conversely a missed delivery can produce an error even when the carrier is unchanged.

## 4. Can a later device fake the frequencies?

For this specific history class, exact binary frequencies on **each of the eight columns** already force the correct bit almost surely at the chosen offset. This stronger conclusion depends on the support and common response law.

Fix $j$. Average over the entire committed prefix and common stock to give the probability $q(h)$ of a returned zero at each history $h$. Exact binary calibration on all attempts means both bit probabilities match, with no missing mass. Neither A column whose adjacent pair misses $j$ can return zero. By nonnegativity they force $q(h_\emptyset)=0$ and $q(f_{k})=0$ for every $k\ne j$, since those pairs cover the other three indices. Either A column that includes $j$ assigns probability $1/3$ to the bit value zero, forcing $q(f_{j})=1$. In the B columns the matching equations become

$$
q(b_{-t})+\mathbf1_{3-t=j}
=\mathbf1_{-t=j}+\mathbf1_{3-t=j}.
$$

Thus $q(b_{k})=\mathbf1_{k=j}$. Every allowed history returns exactly its own reference bit with probability one. This fixes the answer and leaves its causal path undetermined. With the two committed reports retained it gives $E_j=0$. At $D_j=0$ it follows that $\lambda=0$, so the report law factors through $W$ and $g\le1/3$.

The argument permits different responses to different offsets. It requires the same conditional response at a given history and query across columns. Additional preparation-dependent hidden variables changing that response, calibration only on the six schedule mixtures, and calibration on successful returns alone are outside this inference. Separately verified frequencies in a different model need not establish same-attempt fidelity.

## 5. Physical interpretation and stops

* **Derived under the stated hypotheses.** The gain certificate, the one-check bound and the frequency result are paper mathematics. The exact archive kernel and rank are reused within their hypotheses. The quantitative step is a signed difference on two slices and a coupling on actual attempts. It does not follow from exact rank alone. No new Lean claim. A reusable version would isolate this support condition and error transfer before any later formalization.
* **Incompatible in this class.** Gain above $1/3$, exact commitment ties, complete preservation of the tested equivalences and faithful retained return of even one fixed bit cannot all hold together. [P’s timing control][P] already splits all four comparisons. The raw launch bit with the first passive return splits three. An accessible split retires the affected tie. A higher gain with altered inputs or unfaithful mixing cannot be scored as a violation of this theorem.
* **Additional physical inputs.** Stationarity leaves the empty-state mass free. The counting weight $1/5$, selectable columns, mixer, memory, clock and aligned command paths still require physical sources. In the actual device test which paths, including signals compressed or held by helpers, can reach a consequential action. [K][K] shows that one site can fail while separated sites suffice, that later direct emissions can bypass a terminal reader and that hidden calibration can defeat a pooled decoder. Neither free collection nor exclusion of helpers follows. The same budgets must include switch residues, actual timing, prior records, randomness, repeated reads, feedback and unsuccessful or continuing attempts. A readable clock may already settle a comparison.
* **Unresolved.** Distinguish contact damage from lost access by matched free evolution. Compare omission and an equal-stock sham with live and bypass returns after common capture, holding other donor paths fixed. No such physical comparison follows from the table. [Finite continuation tests][continuation] and [branch descent][branch] apply to qualified common menus and complete branches. They do not source this apparatus. A missing path or deadline failure cannot establish universal inaccessibility.

With its stock, source correlations, switches and memory charged at the same cost, the lottery is an ordinary classical explanation of the two high scores. The separate common-record exclusion concerns preparation noncontextuality with this passive word. [#1842][route] assumes one binary transfer for the scores. Our one-bit check follows commitment. [#1843][diag] needs independently calibrated directions. No quantum boundary, uncertainty law or intrinsic physical incompatibility follows.

The [OI-superset target][target] stands. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Stage 1, Node 3, Q2R and all other stops stand. One conditional comparison only. No new premises, trials, search or formalization.

Signed 13 December 2026 UTC · Coordinating Codex, with separate analytical contributions on history gains and marginal calibration

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[archive]: https://github.com/amaybaum/incompleteness/issues/1059
[approval]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7676510720
[start]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7676517182
[plan]: https://github.com/amaybaum/incompleteness/blob/e94d984dc5976f803cfd417787ebd9ba081e68af/verification/programmes/oi-qm/reconstruction/later-check-914-20261213/PLAN.md#L1-L36
[review]: https://github.com/amaybaum/incompleteness/blob/e94d984dc5976f803cfd417787ebd9ba081e68af/verification/programmes/oi-qm/reconstruction/later-check-914-20261213/PLAN-REVIEW.md#L1-L17
[target]: https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-6891338304
[P]: https://github.com/amaybaum/incompleteness/blob/81c0fe79de1855702b4737a6b39359d663569be3/verification/programmes/oi-qm/reconstruction/launch-bit-914-20261213/RESULT.md#L44-L65
[G]: https://github.com/amaybaum/incompleteness/blob/e395aadd1257eaea03c39872865d08dde0530ca7/verification/programmes/oi-qm/reconstruction/paired-gains-914-20261213/RESULT.md#L33-L82
[K]: https://github.com/amaybaum/incompleteness/blob/c4a9a874357a1916576ebecc7bf71b5d5906777d/verification/programmes/oi-qm/reconstruction/k2-paired-read-914-20261213/RESULT.md#L99-L149
[launch]: https://github.com/amaybaum/incompleteness/blob/81c0fe79de1855702b4737a6b39359d663569be3/verification/programmes/oi-qm/reconstruction/launch-bit-914-20261213/RESULT.md#L9-L42
[score]: https://github.com/amaybaum/incompleteness/blob/e395aadd1257eaea03c39872865d08dde0530ca7/verification/programmes/oi-qm/reconstruction/paired-gains-914-20261213/RESULT.md#L11-L31
[rank]: https://github.com/amaybaum/incompleteness/blob/81c0fe79de1855702b4737a6b39359d663569be3/verification/programmes/oi-qm/reconstruction/launch-bit-914-20261213/RESULT.md#L38-L42
[branch]: https://github.com/amaybaum/incompleteness/blob/dd80d275bf230cf7ce08eb2d94a848b03bff352c/verification/programmes/oi-qm/reconstruction/native-two-use-868-20261208/RESULT.md#L13-L37
[source]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/reconstruction/prep-extension-914-20261208/RESULT.md#L54-L65
[continuation]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/reconstruction/hobs-operational-sufficiency-914-20261202/1-PREDICTIVE.md#L9-L26
[kernel]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/born/born-geom-full-history-lean-1059-20261210/BORNFullHistoryArchive.lean#L99-L121
[common]: https://github.com/amaybaum/incompleteness/blob/77dc47423ba5730c24965377f59cdcc04a9dfcab/verification/programmes/oi-qm/reconstruction/preparation-equivalence-914-20261213/RESULT.md#L20-L53
[route]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/reconstruction/repeatable-control-limits-914-20261208/OI-SCALE-1-INCOMPATIBILITY-RESULT.md#L7-L36
[diag]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/reconstruction/repeatable-control-limits-914-20261208/OI-SCALE-1-COMPATIBILITY-BOUNDARY-RESULT.md#L42-L60
