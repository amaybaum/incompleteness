# [#914](https://github.com/amaybaum/incompleteness/issues/914) · Independent non-author review of causal separation

**Goal link (§A.47).** Can a separated reader exceed the common word bound while preserving the exact binary calibrations?

**PASS for the conditional paper result in #1933.** No amendment required. The plan, plan review and result match the Git blobs recorded for author commit `19428e5daf052dac0c667f363e582111bbeeda30`.

| Reviewed file | SHA-256 |
| --- | --- |
| PLAN.md | `b613d64b9588008f62fbca8ecd0d18068223f6092452f2272bfc440d650966f7` |
| RESULT.md | `5c0f06d0ca8d27e7fa26d6f566a3b1b0e3783958da7f8f2b0c336a256c92669b` |

**Support.** I checked all eight columns. At each Alice setting every bit has marginal probability $1/5$ of zero. In offset order the zeros predict Alice's answers across settings as BAAB, AABB, ABBA and BBAA. With arbitrary setting-independent shared state and stochastic product responses, a positive chance of zero forces the corresponding predictions almost surely. The four disjoint sets each need mass at least $1/5$. At every setting two sets exhaust the $2/5$ probability of B. Averaging any Bob response on the resulting five equal parts proves $R=KH$.

**Quantum check.** For any finite-dimensional mixed state and local POVMs, zero wrong-answer traces force orthogonal Alice supports by the distinct predictions. Each conditional operator separately lies below $\rho$. Self-adjointness removes off-diagonal blocks of each $F_t$ between these supports and their complement. Saturation fixes all five weights and leaves a positive remainder with zero expectation against every $0\le T_y\le\rho$. Thus $5\operatorname{tr}(P_wT_y)$ is nonnegative and sums to one over the complete finite report, including adaptive branches and failures. This gives one channel per policy for Alice's specified binning. No joint read was assumed. The identity $\operatorname{tr}(E_j\tau_w)=\operatorname{tr}(P_w\sigma_j)$ forces each bit to be deterministic on each of the five Bob states. Their orthogonal supports span his occupied space. This proves bit compatibility there only, without identifying instruments or granting simultaneous access to the scored measurement.

**Sharp bounds.** The uniform shared word and its diagonal quantum realization implement every channel in both menus. G's class distance is $1/3$ and the word rule scores $(1/3,5/6)$ counting the lost slot. I checked the normalized no-signalling table with either menu. Alice retains her probabilities and Bob gets the uniform word, its requested bit or $C_+/3+2C_-/3$, independently of $t$. Both gains are $5/9$, saturating G's diagonal bound $5g_Z+4g_X\le5$. The required image of $u$ has negative entries. Both cross differences in $m$ equal one. Copying the setting-zero report to setting one changes the second difference to two while preserving no signalling. Neither optimum needs the cross tie.

**Limits.** P–G's $5/12$ lottery uses different access to launch information. Balanced histories alone cannot certify causal isolation. Clocks, earlier uses, helper paths and communication to a common action require separate checks. Stable columns and faithful mixing remain necessary for the full equivalence interpretation. The proof requires exact calibration. The native pair and a reusable device remain unsourced. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. All stops stand.

Signed 13 December 2026 UTC · Codex independent non-author result reviewer
