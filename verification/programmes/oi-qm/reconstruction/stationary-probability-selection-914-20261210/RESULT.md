# Stationary stocks with the same calibrations and different ready predictions

On the ternary four-cycle, one-tick stationarity and one-site spatial shift invariance leave distinct readiness-conditioned predictions at the same complete early and late-only calibrations. For every positive entropy-deficit budget, two invariant stocks of full support attain equal actual deficit within the budget and give different whole joint records. Within #1892's restricted family of stocks uniform on the \((Y,Z)\) fibres, the one-site shift alone forces the counting law. The contrast identifies a degree of freedom in the wider calibrated class. Physical measurement sourcing remains **NOT PASSED**.

## Execution record

The owner approved plan SHA-256 **f5b318ef7eeb7680becfbb0dbba7d15a1793c8019360b85bbab580267e3d2e59**, frozen on #1896 at **9ee587b0ce7777b16896ec8c50cf6ee83639bcac**. Activation assigned the scientific writer at 21:20:42 UTC on 2026-12-10, with a 45-minute paper cap and cutoff at 22:05:42 UTC. The proof uses hand algebra and the pinned sources. Enumeration, computational trials and Lean execution each total zero. This author result awaits one independent nonauthor review. [Owner authorization](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7600766719) · [Activation](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7600813737) · [Frozen plan](https://github.com/amaybaum/incompleteness/blob/9ee587b0ce7777b16896ec8c50cf6ee83639bcac/verification/programmes/oi-qm/reconstruction/stationary-probability-selection-914-20261210/PLAN.md#L1) · [Independent plan review](https://github.com/amaybaum/incompleteness/blob/9ee587b0ce7777b16896ec8c50cf6ee83639bcac/verification/programmes/oi-qm/reconstruction/stationary-probability-selection-914-20261210/PLAN-REVIEW.md#L1) · [Pinned supports](https://github.com/amaybaum/incompleteness/blob/9ee587b0ce7777b16896ec8c50cf6ee83639bcac/verification/programmes/oi-qm/reconstruction/stationary-probability-selection-914-20261210/SOURCE-CONTROL.md#L1)

## Fixed carrier and calibration

Use the objective phase space \(X=\mathbb F_3^4\times\mathbb F_3^4\) and the reversible rule \(\Phi(p,c)=(c,Ac-p)\) with \(A\) the unweighted four-cycle adjacency. Define the one-site shift by \((Sp)_j=p_{j+1}\), \((Sc)_j=c_{j+1}\), with indices modulo four. The two maps commute because \(A\) is circulant. The pinned period of \(\Phi\) is twelve, and \(S^4=I\). A law satisfying \(\Phi_\#\mu=\mu=S_\#\mu\) assigns constant point mass within each joint group orbit. Work at the common preparation cut with all such laws satisfying the calibrations and \(D(\mu\Vert U)\le d\), where \(U\) is the counting law on \(X\) and entropy units are bits. Counting gives each orbit total weight proportional to its size. Joint invariance allows other weights. [Four-cycle period and carrier](https://github.com/amaybaum/incompleteness/blob/057c987e0fb96d01a239621e8a9dfe2b84034ad3/verification/programmes/oi-qm/born/current-only-stabilizer-quotient-1059-20261210/RESULT.md#L9-L16) · [Meaning of invariant weights](https://github.com/amaybaum/incompleteness/blob/231504802851284be9eb7fc29611f24bf3414f99/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/probability-source-assessment.md#L111-L141)

Reuse the #1892 read maps \(C=c_0(0)\), \(Y=c_0(1)=c_1+c_3-p_0\), \(Z=c_2(2)=2c_0+c_2-p_1-p_3\) and \(R=\{Y=0\}\). The early standalone schedule records \(C,Y,1_R\) and stops at tick one. The late-only standalone schedule records \(C,Z\) and stops at tick two, with unrequested tick-one readiness and no readiness proxy. On the joint schedule the early value and its flag persist and the tick-two diagnostic is retained on both readiness branches. A selected stock supplies the same initial law for all schedules, with the request schedule chosen independently of the phase point. All schedules record their labels, fixed times and valid completions. Refusals, invalid or missing reads, lost records, and premature stops have their declared zero mass in the ideal model. Unreadiness is a continuing recorded status in the joint schedule, and a zero trit can be valid data. Each of the standalone calibrated pair laws is uniform on nine pairs. Hence \(P(C=a,R)=1/9\) and \(P(R\mid C=a)=1/3\). [Reviewed record scope](https://github.com/amaybaum/incompleteness/blob/8f5a003e634f1fd6723d31e2ecf864ff24e99554/verification/programmes/oi-qm/reconstruction/observer-relative-prediction-914-20261210/RESULT-REVIEW.md#L5) · [Exact read formats and schedule](https://github.com/amaybaum/incompleteness/blob/8b0c7cb5de3618373aa7682d7b174fdb949a3726/verification/programmes/oi-qm/reconstruction/observer-relative-prediction-914-20261210/RESULT.md#L9-L33)

## Restricted lift and calibration controls

In the #1892 lift the density with respect to \(U\) is \(f(Y,Z)=9\pi(Y,Z)\). One-site invariance forces \(f(Y(x),Z(x))=f(Y(Sx),Z(Sx))\) at every \(x\in X\). At any fixed \(c\), prescribe \(Y=y,\ Z=z,\ Y\circ S=y',\ Z\circ S=z'\) arbitrarily. The shift convention gives \(Y\circ S=c_2+c_0-p_1\) and \(Z\circ S=2c_1+c_3-p_2-p_0\). The four prescriptions are attained by solving in order

\[
p_0=c_1+c_3-y,\qquad p_1=c_2+c_0-y',\qquad
p_3=2c_0+c_2-p_1-z,\qquad p_2=2c_1+c_3-p_0-z'.
\]

Every pair \((y,z)\) is thus linked to every \((y',z')\) by a shift of some phase point. This is a condition on the lifted density, even when some table entries vanish. It forces \(f\) to be constant, and normalization makes it one. Counting is therefore the unique shift-invariant stock within this lift. [Original fibre-uniform stock family](https://github.com/amaybaum/incompleteness/blob/8b0c7cb5de3618373aa7682d7b174fdb949a3726/verification/programmes/oi-qm/reconstruction/observer-relative-prediction-914-20261210/RESULT.md#L9-L23)

Under \(U\), the triple \((C,Y,Z)\) is uniform on 27 triples. At fixed \(C=a,Y=y,Z=z\) the remaining current coordinates and \(p_2,p_3\) are free and determine \(p_0,p_1\) through the read equations. This gives the same \(3^5\) preimages for every triple and both calibration laws uniform. The counting reference is invariant under both permutations.

The old parity-sector advisory supplies a different invariant control. In the first sector stock the odd previous slots and even current slots are zero, making \(C=Z=0\) and \(Y\) uniform. In the exchanged sector stock the even previous slots and odd current slots are zero. It has \(Y=0\) with \(C,Z\) independently uniform, since \(c_0\) is free and \(c_2\) is a free pivot in \(Z\) at fixed \(c_0\). Each generator exchanges the two sector stocks, so their equal mixture is invariant. In the ideal complete records its pair masses are

\[
P(C=a,Y=y)=\tfrac16\,1_{\{a=0\}}+\tfrac16\,1_{\{y=0\}},\qquad
P(C=a,Z=z)=\tfrac12\,1_{\{a=z=0\}}+\tfrac1{18}.
\]

It misses early atoms with both values nonzero and has late mass \(5/9\) at \((0,0)\). It fails both specified calibrations. Its early ready rate is \(2/3\). This control distinguishes joint invariance from readiness and calibration agreement. [Parity-sector control](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7598064866)

## An invariant two-weight family

Let \(W\) be the subspace of spatially constant slices, written \(p_i=u,c_i=v\). On \(W\) the update is the bijection \((u,v)\mapsto(v,2v-u)\), and the shift fixes every point. Consequently \(W\) and \(\bar W=X\setminus W\) are invariant sets for both generators. The uniform laws \(U_W,U_{\bar W}\) are invariant. By dimension \(U(W)=\alpha=3^{-6}\).

On \(W\), the reads reduce to \(C=v,\ Y=2v-u,\ Z=u\) in \(\mathbb F_3\). The early map \((u,v)\mapsto(v,2v-u)\) and the late map \((u,v)\mapsto(v,u)\) are bijections on two trits. Thus \(U_W\) passes both entire calibrations. As \(U=\alpha U_W+(1-\alpha)U_{\bar W}\), linearity of the record pushforward gives the same complete standalone calibration laws under \(U_{\bar W}\). The joint law \(J_W(a,y,z)\) assigns \(1/9\) to every triple with \(a+y+z=0\) and zero elsewhere, because \((a,y)\) determines the phase point on \(W\). The joint law \(J_U\) assigns \(1/27\) to each triple. The complete target law on the complement is \((J_U-\alpha J_W)/(1-\alpha)\) with the same ideal metadata.

For \(0<\theta<1\) take \(\mu_\theta=\theta U_W+(1-\theta)U_{\bar W}\). It has full support, both invariances, and both matched standalone calibrations. The phase density relative to \(U\) is \(\theta/\alpha\) on \(W\) and \((1-\theta)/(1-\alpha)\) on \(\bar W\). Its exact entropy deficit is

\[
k(\theta)=D(\mu_\theta\Vert U)
=\theta\log_2\frac{\theta}{\alpha}
 +(1-\theta)\log_2\frac{1-\theta}{1-\alpha}.
\]

The continuous endpoint values are \(k(0)=-\log_2(1-\alpha)>0\) and \(k(1)=-\log_2\alpha>0\). At \(\theta=\alpha\) it is zero. On the open interval its derivative is \(\log_2[\theta(1-\alpha)/(\alpha(1-\theta))]\). It is negative below \(\alpha\) and positive above. For any \(d>0\), choose the common actual deficit

\[
e=\tfrac12\min\{d,k(0),k(1)\}>0 .
\]

The strictly monotone inverse branches determine exact interior weights \(\theta_-<\alpha<\theta_+\) with \(k(\theta_-)=k(\theta_+)=e\le d\). This specifies two admissible input laws of equal actual deficit and positive mass at every phase point. The subspace and its complement supply witnesses within the full invariant class.

## Joint records and ready prediction

Put \(\lambda(\theta)=(\theta-\alpha)/(1-\alpha)\). Substitution of the complement law gives every target atom, including the start value, as

\[
J_\theta(a,y,z)=\frac{1-\lambda(\theta)}{27}
 +\frac{\lambda(\theta)}9\,1_{\{z=-a-y\}} .
\]

The displayed expression follows from a positive mixture of \(U_W\) and \(U_{\bar W}\), so it is a probability law also when \(\lambda(\theta)<0\). Each atom sits in the record with \(1_R=1_{\{y=0\}}\), the stipulated valid and fixed-time fields, and scheduled continuation and termination. All other attempted records have their specified zero masses. Thus, at fixed \(C=a\), the ready and unready sublaws are

\[
\begin{aligned}
P_\theta(R,Z=z\mid C=a)
 &=\frac{1-\lambda(\theta)}9+\frac{\lambda(\theta)}3\,1_{\{z=-a\}},\\
P_\theta(Y=y,Z=z\mid C=a)
 &=\frac{1-\lambda(\theta)}9+\frac{\lambda(\theta)}3\,1_{\{z=-a-y\}}
 \quad (y=1,2),\\
P_\theta(R^c,Z=z\mid C=a)
 &=\frac{2(1-\lambda(\theta))}9+\frac{\lambda(\theta)}3\,1_{\{z\ne -a\}}.
\end{aligned}
\]

The separate \(y=1,2\) lines retain the full unready record. The combined unready summary follows by addition and has mass \(2/3\). The ready mass stays \(1/3\) at each \(a\); dividing its sublaw by \(1/3\) yields

\[
P_\theta(Z=z\mid C=a,R)
=\frac{1-\lambda(\theta)}3+\lambda(\theta)\,1_{\{z=-a\}} .
\]

Set \(\Delta=\lambda(\theta_+)-\lambda(\theta_-)=(\theta_+-\theta_-)/(1-\alpha)>0\). The requested atom \(P(Z=0\mid C=0,R)\) differs by \(2\Delta/3\). At every \(C=a\) the conditional ready laws differ by total variation \(2\Delta/3\), since their difference is \(\Delta(\delta_{-a}-u_3)\), where \(u_3\) is uniform on the three trits. The complete target laws have total variation \(2\Delta/3\) as well. At each fixed start and early value the conditional difference is \(\Delta(\delta_{-a-y}-u_3)\), and each \((C,Y)\) prefix carries the same mass \(1/9\) on both stocks. In the half-\(L^1\) accounting the ready row contributes \(2\Delta/9\), and each continuing unready row contributes \(2\Delta/9\). Both late-only calibration laws still give each \((C,Z)\) pair mass \(1/9\), because summing over \(y\) visits each prescribed \(z=-a-y\) exactly once. The separation uses the complete joint schedule and persists at arbitrarily small positive budget. [Frozen target and acceptance criterion](https://github.com/amaybaum/incompleteness/blob/9ee587b0ce7777b16896ec8c50cf6ee83639bcac/verification/programmes/oi-qm/reconstruction/stationary-probability-selection-914-20261210/PLAN.md#L17-L32)

## Conclusions and sourcing

- **Derived.** The two generator symmetries and both complete standalone calibrations admit distinct joint predictions at equal actual entropy deficit for every \(d>0\). Counting is the sole zero-deficit stock. Within the fibre-uniform lift, spatial shift invariance alone forces counting at every budget. This narrows that family and leaves the wider invariant class with the separation just proved.
- **Requires an additional premise.** Physically selecting a unique set of orbit weights, or a universal choice of the counting prediction, requires a further constraint on available preparations. Maximizing entropy in the present class would pick counting by the existing finite-state result. Giving that maximization the status of a physical preparation rule requires an independent source. The stationary object here is the common-cut ensemble. Frequencies along an actual orbit and selection on a readiness herald need their own justification. [Existing distinction between invariance and preparation](https://github.com/amaybaum/incompleteness/blob/231504802851284be9eb7fc29611f24bf3414f99/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/probability-source-assessment.md#L111-L141)
- **Unresolved.** The sharp envelope over the whole calibrated invariant class and native realization of the two matching preparations remain open. Physical interpretation stops at selectable common-cut stock production, matched clock and preparation labels, a readable and persistent readiness record, qualified disturbance through the fixed schedules, and accounting for actual failures and continuing side records. A new readable stock label or readiness proxy would change which full records have to agree. [Physical and record prerequisites](https://github.com/amaybaum/incompleteness/blob/fe0d1b93f8db7645a5ec7b6df3e908cd1630b49e/verification/programmes/oi-qm/reconstruction/hobs-operational-sufficiency-914-20261202/1-PREDICTIVE.md#L7-L38) · [Accountable sourcing gate](https://github.com/amaybaum/incompleteness/issues/914)
- **Incompatible with the tested class.** Any nonuniform #1892 lifted stock conflicts with one-site shift invariance. The advisory sector mixture conflicts with both full calibration laws. At positive budget the assertion of a universal ready prediction from the two generator symmetries and those calibration laws conflicts with the two admitted full-support witnesses. The existing passive-history result concerns equality of the complete word laws on its own archive. Here the matched laws are the two standalone calibrations and the complete joint laws differ. [Passive-history scope](https://github.com/amaybaum/incompleteness/blob/76d8f3285324fb269eeb80ead0d48533ba8ccdd2/verification/programmes/oi-qm/born/born-geom-full-history-lean-1059-20261210/RESULT.md#L5-L19)

Physical measurement sourcing remains **NOT PASSED**. The comparison adds no physical premise.
