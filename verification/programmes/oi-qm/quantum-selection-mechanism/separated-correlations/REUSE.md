# What must a reusable apparatus renew?

## The experiment

Flip Bob's sign once so the single-partner target has $E=(1,3/4,3/4,3/8)$ in order 00,01,10,11 with fair marginals. The whole table is $P(a,b|x,y)=(1+ab E_{xy})/4$ on signs. A win means $ab=(-1)^{xy}$. For four loss probabilities $\ell_{xy}$ set

$$q=1-\sum\ell_{xy}=S/2-1=4W-3,$$

where $S=E_{00}+E_{01}+E_{10}-E_{11}$ and $W$ is the uniform-input win probability. Here $S=17/8$, $W=49/64$ and $q=1/16$. We allow arbitrary remote microscopic dependence, variable storage and time-dependent responses.

Repeat the apparatus on a stream of pairs. Keep all runs. On a reference use both wings choose zero. On a test use independently choose either setting at each wing. At each date require the four tables after an earlier **input** prefix of reference uses, averaging over all earlier **outputs**. Test the same prefix ensemble, without future choices changing it. No independence of outcomes, successful reset to a specific microstate or quantum conditional state after each reading is required.

Use operational no-signalling on each wing's entire retained transcript. The joint law of local past and local output for the local choice cannot depend on the current remote choice. Retention of old readings is part of the experiment. A promise only about each new reading in isolation is weaker.

## 1. Common records force new uncertainty

On the all-reference path the strings agree with probability one since $E_{00}=1$. Call the earlier string $H$. One can include any additional identical pre-choice record available at both stations whose law is unchanged by the settings. Because either wing can identify $H$, transcript no-signalling implies no-signalling on each positive-weight branch $H=h$. This argument would fail for a private joint label inferred only by bringing both pasts together.

For one branch walk from $A_0$ through $B_0,A_1,-B_1$ to $-A_0$. Along an edge the change in positive probability is at most the probability of a mismatch. The edges may have different joint laws. Matching one-wing marginals suffice at the joins. Thus

$$|2P(A_0=+|h)-1|\le\sum_{xy}\ell_{xy|h},\qquad 2p_h\ge q_h,$$

where $p_h$ is the smaller conditional probability of the two signs. Average over h using the common prefix law. **The best forecast from the shared history errs at least 1/32 of the time on average.** Negative branch excesses do not cause a problem.

For $m$ reference uses let $R^m$ be the common sign string. Binary entropy in bits satisfies $h_2(p)\ge 2p$ on $[0,1/2]$ by the chord bound. The Shannon chain rule gives

$$H(R^m)\ \ge\ \sum_{t=1}^m q_t=m/16.$$

A deterministic source for that fixed input sequence must supply at least this much entropy in the total response data, possibly outside the apparatus. In particular K possible complete seeds require $\log_2 K\ge m/16$. The proof applies conditionally on an initial common side record as above, averaging over its values. It gives neither local energy nor a guaranteed entropy supply on every realization. For instance choose one mode forever, PR with probability 1/16 and otherwise a deterministic local strategy with a random fixed overall sign as below, in the indicated proportions. This allows one very probable long transcript.

**Finite errors.** If each cell is within TV distance $\epsilon$ of target then $q_t\ge1/16-4\epsilon$. When earlier strings can differ, take the optimal predictor from Alice's string and apply the same function on Bob's. Multiply each wing's current signs by its local prediction. The new marginal laws still satisfy no-signalling. The four edge losses increase by at most $4d_t$ in sum, where $d_t$ bounds the probability the predictors differ under the common prior. Applying the walk gives $2p_t\ge q_t-4d_t$ for the unconditional prediction error. One can take $d_t$ at most the probability the earlier strings differ, bounded by $(t-1)\epsilon$ for these cells. This finite-window guarantee degrades. Section 3 gives a different test without any common-copy requirement.

**Stronger calibration.** If every common-record branch satisfies $q_h\le b$ for some $0<b\le1$, then $h_2(p_h)\ge h_2(b/2)q_h/b$ by monotonicity and concavity for positive $q_h$, and by positivity otherwise. A branchwise quantum CHSH cap would give $b=\sqrt2-1$, hence at least 0.11104 bits per reference use. This is conditional on the cap.

**Other menus.** For any chain of separately available experiments with consistent marginals from a signed reading back to its negative, replace $\sum\ell$ by the sum of path mismatch probabilities. If this sum is at most $L_t$, conditional bias averaged over the common record is at most $L_t$. This also bounds TV distance of the m-use reference string from independent fair signs by $\sum_t L_t/2$, replacing one conditional law at a time. Where the reference test can stay fixed on the path, a cost tending to zero with increased controls forces an exactly uniform string for every fixed horizon **only if** the enlarged tests address the same reference law and shared histories for this inference to apply. A new machine for each size need only obey its own finite bound.

## 2. Sharpness at the restricted level and a failure of composition

A deterministic local strategy $D_j$ wins on three pairs and loses only on pair $j$. In order $(A_0,A_1,B_0,B_1)$ take $(+,+,+,-)$ for 01, $(+,-,+,+)$ for 10 and $(+,+,+,+)$ for 11. Allow a common random sign multiplying all entries. A PR use takes a fresh fair sign $r$, outputs $r$ and $r(-1)^{xy}$, and so requires remote dependence in a deterministic implementation. It is a control with a restricted readout. Access to the hidden sign on Bob's side would defeat concealment.

Use 16 repeating slots, two each of $D_{01},D_{10}$, eleven of $D_{11}$ and one PR. Choose an independent uniform phase and a single fair overall sign at installation. Conditional on the schedule, every local transcript is independent of remote interventions, including under adaptive local wirings with independent resources. Each PR sign is fresh. The average law at every date after any fixed earlier input schedule gives exactly the target, down to each joint cell. The full hidden source for $m$ dates requires at most $5+\lceil m/16\rceil$ bits. This proves sharp asymptotic order **and coefficient** for the stated single-date tests. Reusing a PR sign at two known slots instead would let Bob use $y=1$ twice and multiply his readings to recover the change in Alice's input.

A more stringent control caps the CHSH score on *every* currently identifiable branch. Take 32 repeating slots with four each of $D_{01},D_{10}$, nineteen of $D_{11}$, and five of

$$C=(3/5)D_{11}+(2/5)\,\mathrm{PR}.$$

Use independent internal draws for the active slots C. The phase and overall sign may be common records, with no access to the internal draw. Average over uniform phase and sign. All four full target cells still hold. Even knowing the clock, sign and past, every current box satisfies all CHSH orientations with magnitude at most 2.8. Deterministic local preprocessing and postprocessing either relabel the two settings and signs or make one party's two tests jointly available, in which case the bound is 2. With a fixed input at the reference, each active slot has output entropy $h_2(1/5)$ conditional on the sign and schedule and others have none. The record entropy rate equals $(5/32)h_2(1/5)$, matching the branch bound at $b=2/5$.

Now set the same fresh pair of inputs on two active slots and locally multiply their signs. Both slots can be identified in advance within one period and all blocks count. The four correlations are $(1,1,1,1/25)$ since C has correlations $(1,1,1,1/5)$ and the hidden draws are independent. Hence

$$S_{\rm product}=74/25=2.96>2\sqrt2.$$

The effect is an instance of nonlocality distillation. It uses the available schedule. The underlying branch was only required to obey a scalar ceiling and is already outside quantum theory. In quantum mechanics three unit correlations on those edges force the fourth to be one by equality of the corresponding unit output vectors on a purification. This challenges certification by scalar tests. It does not distill quantum states beyond the quantum bound or simulate the full contact.

**When this becomes a retrieval experiment.** Let two fair independent target signs be $u,v$, set $(-1)^x=uv$, and send $c=uA$, where A is Alice's sign, here the product. Bob uses $cB$ at query y. The score is $1/2+S/8$, here 0.87. At fixed parity, $u$ is a fresh fair mask independent of the entire box process. Thus c is independent of Bob's pre-message resources given parity. Parity remains hidden if the entire Bob resource has equal laws for the two x choices, and the classical handoff supplies no other record. This needs the ability to delay Bob's choice, carry that resource through message arrival, and exclude later x-dependent leaks for **all** permitted tests. A spacelike no-signalling check at one deadline alone does not grant such a handoff. With this supply on each branch, a parity-hidden retrieval ceiling W bounds $q_h$ by $4W-3$. The converse needs remote preparation.

## 3. A budget without a perfect common record

Let $X,Y$ now denote whole input tapes, $A,B$ the corresponding local sign strings, and $U$ all the remaining randomness that suffices for both strings given the tapes. Use discrete Shannon entropies in bits. For date t define $G_t$ to contain both past output strings and all inputs except the t-th pair. Let $\delta_t$ be TV distance of the actual joint law of $(G_t,X_t,Y_t)$ from its $G_t$ marginal times a fresh uniform pair. This deliberately strong choice test has zero defect for independent fresh tapes and causal responses with independent initialization. It is distinct from independence of a microscopic response variable. It can miss a correlation with that variable. Conversely a causally valid adaptive input design can have nonzero defect.

For actual win rates $W_t$, the following holds regardless of memory, remote influences or previous output discrepancies:

$$
H(U|X,Y)+\frac{I(A;Y|X)+I(B;X|Y)}2+\sum_t\delta_t
\ \ge\ \sum_t(W_t-3/4).
$$

Predict each local output from its own past and **its entire local input tape**, by a most likely value. For each group $G_t$, these predictions are two local functions of the current settings. Their success averages at most 3/4 against an independent uniform pair. Changing to the actual joint law costs at most $\delta_t$. Actual wins can improve only when one or both forecasts fail. Sum the resulting inequalities. The two sums of Bayes errors are at most $H(A|X)/2$ and $H(B|Y)/2$ by the entropy chord and the chain rule. Expand each entropy by conditioning also on the other tape and bound each remaining conditional entropy by $H(U|X,Y)$. This proves the claim. The same forecast proof applies to binary-output games with payoff in [0,1] by replacing 3/4 with their independent-input local value.

In the independent uniform intervention experiment, full transcript no-signalling makes both information terms vanish. Separately require that the joint past does not anticipate the current or future fresh choices, with independent initialization, so that every choice defect also vanishes. Equivalently for this step, impose zero defect directly. At target success the bound is then $m/64$ bits, or $m(1/64-\epsilon)$ for per-cell TV error at most $\epsilon$. It is weaker than the synchronized bound but has no growing copy-error penalty. This requires fresh choices at **each** date, a different experiment from testing after reference prefixes. No optimality claim for this general coefficient. For endogenous choices, interpreting the two information terms as physical communication would require additional causal conditions.

**Review control on temporal order.** With independent tapes of length two take independent fair Alice signs. Set Bob's signs by the winning products and independent conditional loss flips. Start from target losses (0,1/8,1/8,11/16). On the first date for input 01 only, use loss probability 1/4 when the second Alice input is zero and 0 otherwise. Every single-date table still matches and both separate transcripts are uniform even at fixed tapes. Yet the earlier pair of outputs carries evidence about a future choice. Its second-date defect is (1/4)(1/8)=1/32. This violates causal timing and explains why a check on separate transcripts cannot remove that premise.

## Evidence boundary

History.lean checks the signed path, the four-cell reduction and the weighted Bayes error bound on arbitrary finite lists with rational masses, conditional on the indicated marginal joins. Forecast.lean checks the finite prediction and TV counting inequality on arbitrary grouped rational plays. Neither module proves the entropy step, the link to a microscopic response law, nor the experimental assumptions. stream.py checks the finite strategies, entire joint tables, branch ceilings, parity calculation for the stated two output commands and sign reuse. These comparisons assume capacities and mechanisms, never an OI selection principle.
