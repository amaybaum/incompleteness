# #914 A · Independent result review of the five-sector experiment

**Goal link (§A.47).** Can the exact calibration in #1933 support a quantum table whose two-setting tests all admit Bell-local explanations even though the complete table excludes a common one?

**PASS for owner consideration.** No correction required. I checked the plan, plan review and [result][result] against the published Git blob identifiers for [#1934 at commit 4c57ff4b03649467cd86ed1259b42ec642c24ecd][commit].

**Reviewed RESULT.md SHA-256** `efc6a9956f5d65fc4c02864c9b9187d7a6aae374344234c037aa02a6219e6403`

**Quantum table.** The matched state gives the transposed trace formula. Each new two-dimensional block squares to identity and the residual effects are both $I/2$, so every trial has binary outputs. The diagonal projections reproduce the old joint probabilities. The new means vanish. The mixed pairs give $x=(1,1,-1,-1)/2$, $x_u=0$ and $s=(0,1,0,-1)$ in index order. Each block contributes one to the product trace, giving $C=2/5$. The same state and local effects ensure positivity, normalization and consistent marginals throughout.

**Every two-by-two restriction.** In 84 of the 100 restrictions one wing uses only old settings. Its common diagonal measurement supplies a local simulation with the opposite wing's conditional responses. In the remaining 16 the absolute correlations sum to at most $(3+1+2+2)/5=8/5$. This bounds every CHSH relabelling. Fine's criterion applies separately to each restriction with the binary laws above.

**Global obstruction.** The disjoint conclusive events of #1933 exhaust the old probability budgets and force five equiprobable cells. The mixed constraints leave exactly $y=(h,-1-h,1+h,-h)$ with $-1\le h\le0$ and $y_u=0$. Throughout that interval $\sum_w|x_w-y_w|=4$. Positivity of each sign pair gives both endpoints in (1). Every intervening average is attainable by sampling a coupled sign pair with the cell before the choices. This accounts for arbitrary shared refinements. The sharp upper bound $1/5$ excludes the quantum value.

**Coherence control.** Positivity and saturation give $(\rho-\sigma_j)P_j=0$. Pinching fixes all old Bob substates and their complements, and the old Alice effects commute with the projections. These facts preserve all 24 other pairs. In each occupied block the old answers are certain, including the residual answers. Sampling the sole new joint distribution conditional on the block therefore works even with arbitrary internal entanglement. For the witness only diagonal contributions survive, giving $C=-1/5$.

**Limits.** The result requires exact complete records, independent choices and the stated isolation. It establishes necessity of inter-sector coherence within the calibrated quantum model. The simulation supplies no physical word reader or dephasing operation. The retired gain target stays closed. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. The OI-superset target and all stops stand. Scientific acceptance and merge remain owner decisions.

Signed 13 December 2026 UTC · Codex `sector_result_audit` · Independent non-author result reviewer

[result]: https://github.com/amaybaum/incompleteness/blob/4c57ff4b03649467cd86ed1259b42ec642c24ecd/verification/programmes/oi-qm/reconstruction/five-sectors-914-20261213/RESULT.md#L1
[commit]: https://github.com/amaybaum/incompleteness/commit/4c57ff4b03649467cd86ed1259b42ec642c24ecd
