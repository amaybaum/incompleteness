# #1059 — Bounded contraction of the ideal two-read law, with the loading source open

**Verdict.** Eight independently loaded biased trits contract the ideal two-read law toward a common reference while the setting still changes the difference between the reads. For the fixed length-32 ring this gives a finite total-variation bound. Two explicit allowed loadings have distinct exact laws. The physical assessment stops at the joint loading source. The checked evidence gives no preparation or independent calibration of the eight-load family under this update. Physical measurement sourcing remains **NOT PASSED**. [Accepted plan](https://github.com/amaybaum/incompleteness/issues/1059#issuecomment-7517006552) · [Execution approval](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7518815465)

**Goal link (§A.47).** Test whether one native apparatus can suppress differences between two input preparation laws at a fixed setting while preserving a setting-sensitive law of its two scheduled attempts.

## First physical gate

The selected ring rule and its walk-count theorem specify the response to a supplied two-slice state. The landed one-ring construction gives a prepared holder and two separated writes at its own loading and read times. It gives no eight-site donor preparation or calibration for the present ring. The adopted measurement criterion allows arranged initial resources and asks whether preparation, interaction and recording execute under the same update. Here the first unsupported step is instantiating the joint law of the eight $D_j$ at the declared preparation cut. That step requires support on $\{0,1\}$, an occupancy envelope, and independence conditional on the seed and setting, or an independently established weaker bound on the joint nonconstant modes. Spatially disjoint input regions do not settle correlations inherited from preparation. [Ring response theorem](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/lean/RetRing.lean#L1746) · [Landed ring reuse result](https://github.com/amaybaum/incompleteness/blob/eea54753cd02da463b69a78965bfefadc9203c7d/verification/programmes/oi-qm/reconstruction/observer-foundations-1794-20261206/lean/ObsFoundRecord.lean#L3300) · [Measurement criterion](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7463632907)

The earlier two-port calculation supplies a record response and a Fourier argument. Its equal output law uses a supplied uniform independent donor pair, and its reuse retains the old signal. The finite counting measure of Main Lemma 3 has a stated selection principle and supplies no preparation of this local bath. The pressure-release, atom loading and calibrated-dot records remain at their own scope. No eligible physical loading pair was established here. The independently calibrated increment, trigger, local record availability and failure laws therefore remain unassessed as physical links. The following comparison uses the exact ideal input classes in the plan. [Earlier two-port result](https://github.com/amaybaum/incompleteness/blob/b22b486871fd19d2015c1bf059810f08b00d5673/verification/programmes/oi-qm/reconstruction/carrier-exchange-and-native-pulse-914-20261204/02-NATIVE-PULSE-SELECTION-RESULT.md#L1) · [Counting measure](https://github.com/amaybaum/incompleteness/blob/7a64b3ecb909078043d4f619d02801892373ed35/papers/Main.md#L56) · [Pressure-release source stop](https://github.com/amaybaum/incompleteness/blob/7a64b3ecb909078043d4f619d02801892373ed35/verification/programmes/oi-qm/born/physical-law-selection-1059-20261201/RESULT.md#L16)

## Ideal recurrence and retention

All arithmetic uses $\mathbb F_3$ and sites modulo 32. Write $a(j)=u_0(j)$. With the previous slice blank in the backward cone, the update $u_{t+1}(j)=u_t(j-1)+u_t(j+1)-u_{t-1}(j)$ gives
$$
u_t(j)=\sum_{k=0}^t a(j-t+2k)
$$
on the cone through the prescribed read. At ticks 0 and 1 the formula is the initial slice and the neighbour sum. The two shifted sums at tick $t$ count the interior terms for tick $t+1$ twice and its two endpoints once. Subtracting the tick-$t-1$ sum removes precisely one copy of each interior term. The integer labels in $[-10,10]$ remain distinct modulo 32, so no input is aliased in the window.

All loaded current sites are even, so the odd ticks read zero at site 0. Its tick-8 sum is $S=b+\sum_{j\in\{\pm2,\pm4,\pm6,\pm8\}}D_j$. At tick 10 the new shell has the zero at $-10$ and the controlled contribution $\delta$ at $+10$. The full holder shows

| Tick | Previous slot | Current slot | Readback of first acquired value |
| --- | --- | --- | --- |
| 8 | 0 | $S$ | Current slot |
| 9 | $S$ | 0 | Previous slot |
| 10 | 0 | $S+\delta$ | Current slot minus the calibrated $\delta$ |

The first full snapshot $(0,S)$ is identifiable from the holder at each of these ticks within a fixed setting. At $\delta=0$ the last read directly restores the same current value after the intervening slot retention. At $\delta=1$ the stated readback requires physical access to the calibrated increment and its decoder. This is a property of the ideal instantaneous holders and their fixed equations. An embedded trigger or read interaction that contributes data in the backward cone would require the resource and response checks in the plan. The earlier two-read counterexample had an actual loss of identifiability in its declared mathematical interface and remains scoped to that preparation. [Earlier retention result](https://github.com/amaybaum/incompleteness/pull/1824#issuecomment-7514497202)

## A finite rate and the two controls

In this section $D_j$ are independent Bernoulli trits conditional on the fixed setting and seed, with $p_j=\Pr(D_j=1)\in[\eta,1-\eta]$ and $0<\eta\le1/2$. These are hypotheses on the input law. Let $\omega=e^{2\pi i/3}$ and $\widehat P(k)=\mathbb E[\omega^{kS}]$. For $k=1,2$,
$$
\widehat P(k)=\omega^{kb}\prod_j (1-p_j+p_j\omega^k),
\qquad
|1-p+p\omega^k|^2=1-3p(1-p).
$$
Each modulus is at most $\rho_\eta=\sqrt{1-3\eta(1-\eta)}$. Orthogonality of the three characters gives $\sum_s|P(s)-1/3|^2=\tfrac13\sum_{k=1}^2|\widehat P(k)|^2$. Cauchy–Schwarz then gives
$$
\operatorname{TV}(P,U_3)
\le \tfrac12\sqrt{\sum_{k=1}^2|\widehat P(k)|^2}
\le B_\eta:=\rho_\eta^8/\sqrt2 .
$$
The embedding $s\mapsto((0,s),(0,s+\delta))$ is injective and preserves total variation. Thus this is an estimate on the complete **ideal** snapshot pair, including its two true zero entries and the exact constraint between reads. The distance between any two admitted ideal loadings at fixed $\delta$ is at most $2B_\eta$. The reference laws for $\delta=0$ and $\delta=1$ are on disjoint graphs after reading the difference, including when the setting tag is removed. Uniformity is invariant under translation, and the decay of nonconstant modes additionally uses the stipulated independent loads in this finite window.

For exact comparison the trit law is determined by the one complex coefficient $\widehat P(1)$ and its conjugate. Each factor has modulus at least $1/2$, so eight such loads never yield exact uniformity. Equality between two loadings requires equality of their products with their seed phases. In particular, identical $p_j$ at both seeds cannot give equality. For a concrete pair **with different biases**, take all $p_j=1/3$ at $b=0$ and all $p_j=2/3$ at $b=1$. Both meet the same envelope with $\eta=1/3$. This gives $\widehat P(1)=\omega^2/81$ at $b=0$ because $(2+\omega)/3=e^{i\pi/6}/\sqrt3$. At $b=1$ the trit law is its reflection, since replacing all loads by their complements sends $1+\sum_j(1-D_j)$ to $-\sum_jD_j$ in $\mathbb F_3$. Inversion and the two controls give the following exact law of $S$, in order $(0,1,2)$, at either setting.

| Input comparison | $b=0$ | $b=1$ | Total variation between ideal words |
| --- | --- | --- | --- |
| Independent with the stated different biases | $(80,80,83)/243$ | $(80,83,80)/243$ | $1/81$ |
| Eight loads disabled | $(1,0,0)$ | $(0,1,0)$ | $1$ |
| One shared $D$ copied to all eight positions with the same marginal biases | $(2/3,0,1/3)$ | $(2/3,1/3,0)$ | $1/3$ |

The disabled comparison holds the seed sites, shell and read schedule fixed, so the seed difference is visible without the loads. In the dependence control $\sum_jD_j=8D=2D$ in $\mathbb F_3$. Its distance from uniform is $1/3$ in both arms, larger than the independent bound $1/(81\sqrt2)$ at the same envelope. The marginal occupancy bounds alone therefore cannot justify the rate. These reference biases are examples within the mathematical hypothesis. No target output statistics set or calibrate the physical inputs.

## Complete attempts and evidence level

The ideal pair calculation covers the whole ideal input law. The physical word would also include both scheduled attempts, their exposed slots, true zero versus no record, readiness and trigger indicators, load/refusal, missed or lost records, and any readable logs or visible stop. A physically justified common channel $G_\delta$ from ideal pairs to that word, allowing correlated failures, would give
$$
\operatorname{TV}(G_\delta P_{b,\delta},G_\delta U_\delta)\le B_\eta ,
$$
where $U_\delta$ is the uniform graph law. This follows by the triangle inequality on the channel columns and their unit sums. If a coupling on the same complete word alphabet instead bounded actual-vs-reference disagreement by $f_{b,\delta}$, its total-variation contribution would be at most $f_{b,\delta}$, to be added to the corresponding ideal bound. The reference must also specify any accessible logs. Common channel and mismatch guarantees remain unsourced for this ring. Conditioning on successes or dropping a source log would change the record law under test. A genuine setting distinction after recording would have to remain visible beyond the setting tag.

The recurrence, mode estimate and exact controls are paper results, with the inherited ring response and prior finite-law arguments used at their stated levels. The example probabilities also check by the eight-term binomial law reduced modulo three. Lean was unavailable locally and the authorized paper fallback sufficed for this conditional calculation. The material preparation hypothesis is unresolved. Finite approximate agreement of the ideal records and survival of the shell increment are derived conditional implications. Exact common-law selection for the whole admitted mathematical envelope fails. This leaves physical Born-law selection and the quantum-specific state-to-record relation open.
