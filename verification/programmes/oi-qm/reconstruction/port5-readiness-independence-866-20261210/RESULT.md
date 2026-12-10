# Scalar readiness flags on the archived port-5 fixture

**Author result.** On the frozen continuing preparation, selecting one syndrome of a flag with nonzero parities on both the setting word and the packet coordinate leaves exactly one bit of mutual information between them. The command inherits that dependence exactly when the setting parity is the command itself. A pure command flag instead deletes a choice. These conclusions extend to the complete incoming packet under the archived fibre law. Physical measurement sourcing remains **NOT PASSED**.

## Scope and custody

This executes Direction 3 of the frozen [PLAN.md](PLAN.md), SHA-256 `5284f50d6cc883d60e7aace12d28ef6f6d22c4362ed359077d0f2f8187736517`, with the accepted [PLAN-REVIEW.md](PLAN-REVIEW.md), SHA-256 `bf694d5e3addaee985e94aeacaa272953dfa722db699e10fa6dd73d771704059`. The accountable lane is #866, with readiness #1147 and Bell-set #1060 as adjacent sourcing gates. Owner amaybaum wrote `Approved`. The decision was received by 2026-12-10 11:56:08 UTC. Writer activation was recorded at 12:03:01 UTC, after preregistration at commit `1ac65ab1c636154ac4b1d5bc86e6752469d4a3da`. The cap is 45 minutes of paper work and exact finite table checking. [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7585234089) · [Writer scope](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7585289523) · [Activation](https://github.com/amaybaum/incompleteness/issues/866#issuecomment-7585298342) · [Guiding draft #1879](https://github.com/amaybaum/incompleteness/pull/1879)

## Exact continuing law

Fix an admitted continuing remainder $D=d$, with the original preparation, cuts, passive $L+3$ through $L+5$ interaction and earlier $D$-fixed flags. Make this admission before evaluating either read. Write $R=(R.A,R.B,R.D)$ for the whole raw port-5 triple at $S+4$ and $C=R.A$ for the candidate command under the archived dictionary. The incoming packet is $K_0=K_{L+3}$, and $V=p_5(K_0)$ is its previous $-z$ triple. $V$ is a packet coordinate. Access to its optional physical read is a separate question. The complete prefix $W_\tau$ includes $R$ and the stipulated $V$ read where present. Keep that prefix on each attempt. Conditioning on its entire value would fix $R$ and does not define the 8×8 comparison. [Setting dictionary and cuts](https://github.com/amaybaum/incompleteness/blob/8823545be26b48421c87e7b894be006468b464f4/verification/programmes/substratum/continuous-substates/native-random-setting-test.md#L15-L34) · [Complete prefix](https://github.com/amaybaum/incompleteness/blob/8823545be26b48421c87e7b894be006468b464f4/verification/programmes/substratum/continuous-substates/native-random-setting-test.md#L118-L135) · [Optional read](https://github.com/amaybaum/incompleteness/blob/8823545be26b48421c87e7b894be006468b464f4/verification/programmes/substratum/continuous-substates/native-packet-operand-and-setting.md#L103-L121)

The single joint law puts mass $8^{-42}$ on each original 42-key assignment given $D=d$. Its triangular bijection gives one free setting triple, 13 free incoming triples, and 14 future triples at each of two steps. For an allowed $k$, every $(r,k)$ has $8^{28}$ compatible future label paths. Summing those paths gives

$$
P(R=r,K_0=k\mid d)=8^{-14}\mathbf{1}[\pi(k)=Q(d)].
$$

The 13 free triples are packet labels bijective onto the constrained fibre $\pi(k)=Q(d)$. One of those labels is $V=p_5(k)$, so fixing $V=v$ leaves $8^{12}$ packets. For all eight $r$ and all eight $v$,

$$
P(R=r,V=v\mid d)=8^{-14}8^{12}=\frac1{64}.
$$

The joint product hypothesis is used at the original-key level. Separately known incoming and future marginals would not supply it. [Joint law and label counts](https://github.com/amaybaum/incompleteness/blob/8823545be26b48421c87e7b894be006468b464f4/verification/programmes/substratum/continuous-substates/native-random-setting-test.md#L67-L114) · [Packet fibre counts](https://github.com/amaybaum/incompleteness/blob/8823545be26b48421c87e7b894be006468b464f4/verification/programmes/substratum/continuous-substates/native-packet-operand-and-setting.md#L92-L121)

## Exact classification

Write $f(r,v)=a\cdot r+b\cdot v$ over $\mathbb F_2$, where $a,b\in\mathbb F_2^3$. For each of the 63 nonzero masks $(a,b)$, the nonempty tests use $T=\{0\},\{1\},\{0,1\}$. An affine offset relabels the singleton tests. Set $E=[f\in T]$ and $N_T=\sum_{r,v}\mathbf{1}[f(r,v)\in T]$. The unnormalized entries are $\mathbf{1}[f(r,v)\in T]/64$, $P(E\mid d)=N_T/64$, and the normalized table for positive mass is

$$
J_{RV}(r,v)=\frac{\mathbf{1}[f(r,v)\in T]}{N_T},\qquad
J_{CV}(c,v)=\sum_{r\,:\,r.A=c}J_{RV}(r,v).
$$

A singleton has 32 accepted cells by nonzero linearity. Both values accepted gives 64, the unfiltered comparator. A constant flag either reproduces that comparator or rejects everything. Empty acceptance has zero mass and no conditional table.

Every information value below conditions on $d,E$ and is in bits. The last column counts commands available at each compatible $v$. Write $e_A=(1,0,0)$.

| Flag and acceptance | Tests | Accepted cells / 64 | $I(R;V)$ | $I(C;V)$ | Full settings retained | Commands retained | Commands per compatible $v$ |
|---|---:|---:|---:|---:|---:|---:|---:|
| Both syndromes accepted | 63 | 64 / 64 | 0 | 0 | 8 | 2 | 2 |
| Singleton, $a=e_A,\ b=0$ | 2 | 32 / 64 | 0 | 0 | 4 | 1 | 1 |
| Singleton, $0\ne a\ne e_A,\ b=0$ | 12 | 32 / 64 | 0 | 0 | 4 | 2 | 2 |
| Singleton, $a=0,\ b\ne0$ | 14 | 32 / 64 | 0 | 0 | 8 | 2 | 2 |
| Singleton, $a=e_A,\ b\ne0$ | 14 | 32 / 64 | 1 | 1 | 8 | 2 | 1 |
| Singleton, $0\ne a\ne e_A,\ b\ne0$ | 84 | 32 / 64 | 1 | 0 | 8 | 2 | 2 |

For singleton $T=\{t\}$, a pure setting or pure packet parity restricts one coordinate and leaves the other uniform. This gives product supports $4\times8$ and $8\times4$, respectively. Among the pure setting parities, $a=e_A$ fixes $C=t$. Each other nonzero $a$ has a nonzero component among the two remaining setting fields. Each $C$ then has two accepted extensions.

For mixed masks both marginals stay uniform on eight words, since fixing either word leaves exactly four choices of the other. The joint law is uniform on 32 cells. Thus $I(R;V)=3+3-5=1$. If $a=e_A$, $C=t+b\cdot V$ is a fair bit determined by $V$. Both commands occur in the entire selected sample and each compatible $v$ permits one. If $a\ne e_A$, the nonzero parity on the two remaining setting bits has two solutions for every $(c,v)$. Consequently $J_{CV}(c,v)=2/32=1/16$, so both commands occur for every $v$ and $I(C;V)=0$. The archived $V.A=C$ control has $a=b=e_A$, $t=0$, acceptance $1/2$, and both information values equal to one. [Archived control](https://github.com/amaybaum/incompleteness/blob/8823545be26b48421c87e7b894be006468b464f4/verification/programmes/substratum/continuous-substates/native-random-setting-test.md#L125-L135)

## Affine benchmark and weighted selection

For $Z$ uniform on $z_0+W$ over a finite field of order $q$, a positive-mass syndrome $AZ=a_0$ gives a uniform translate of $K=W\cap\ker A$. Each image of this affine fibre under a linear read has equally sized preimages. The separate entropies of $u=LZ,\lambda=MZ$ are $\operatorname{rank}(L\rvert_K)\log_2 q,\operatorname{rank}(M\rvert_K)\log_2 q$, and their joint entropy is $\operatorname{rank}([L;M]\rvert_K)\log_2 q$. This proves the rank-defect formula for the mutual information. The joint support sits in the product of its projections. Its size equals that product exactly at rank defect zero. Offsets of the reads preserve the argument. For a port-5 singleton the raw joint dimension is five. The projected $(C,V)$ dimension is three when $a=e_A,\ b\ne0$ and four for other mixed masks, in agreement with the counts.

For coarse acceptance or pooled contexts, form the actual selected joint table. A positive-mass normalized table $J(x,v)$ factorizes exactly when every entry equals the product of its marginal entries, or equivalently when it has real rank one. Zero cells on the Cartesian product of marginal supports count in the test. With cell counts $n_{xv}$, marginal counts $n_x,n_v$, and total $N$, the exact test is $Nn_{xv}=n_xn_v$. Selecting both syndromes for a mixed mask shows why pooling is essential. Each conditioned syndrome contributes one bit of $R,V$ information, and their pooled table is uniform with zero information.

## Complete packet and pooling

Retain all 13 free packet labels, the constraint $Q(d)$, and all 42 raw packet bits. Given $d,v$ the archived conditional packet kernel is

$$
\kappa_{d,v}(k)=8^{-12}\mathbf{1}[\pi(k)=Q(d),\,p_5(k)=v].
$$

At fixed $r,v$ acceptance either removes the entire fibre or multiplies its weight by the same factor. The selected lift is

$$
P(R=r,K_0=k\mid d,E)=J_{RV}(r,p_5(k))\,\kappa_{d,p_5(k)}(k).
$$

Summing over $R.B,R.D$ gives the same formula using $C,J_{CV}$. This uses the constrained packet bijection directly. At fixed $d,E$ each setting read, $R$ or $C$, is conditionally independent of $K_0$ given $V$. Since $V$ is also determined by $K_0$, the information about either setting read in $K_0$ equals that in $V$. The same row classification and command supports therefore hold for the lifted tables. [Constrained packet and $V$-fibre kernel](https://github.com/amaybaum/incompleteness/blob/8823545be26b48421c87e7b894be006468b464f4/verification/programmes/substratum/continuous-substates/native-packet-operand-and-setting.md#L79-L127)

Use original stratum masses $w_d$ on any pool of admitted continuing contexts with the same read meanings, with acceptance masses $A_d$. If $\sum_d w_dA_d>0$, the selected weights are $w'_d=w_dA_d/\sum_jw_jA_j$. Mix the joint tables with these weights before testing factorization. For the frozen law and a common flag, $A_d=N_T/64$ and $J_{RV},J_{CV}$ are the same in every admitted stratum. The pooled packet kernel is then $\sum_d w'_d\kappa_{d,v}$. It is still independent of the setting read given $V$, so the conclusions including information equality hold for every such pool, even with unknown $w_d$. If conditioning changes admission, access, read meanings or any of the sourced joint tables, the classification stops at that requirement. Any applicable weighted joint sum must use the resulting sourced strata and acceptance masses. Unknown weights remain symbolic.

## Complete attempt ledger and first physical stop

| Attempt | Retained record and weight |
|---|---|
| **prior terminal** | Keep the original prefix, flags and original mass or its symbolic value. There is no new setting read or offered carrier after the stop. If $R$ was actually recorded before a later terminal event, retain the whole word. |
| **access unavailable** | Keep the continuing prefix and the fields actually present, including any recorded whole $R$. Mark the needed read unavailable. The projected coordinate of a hypothetical packet supplies no missing operational read or probability. |
| **reject** | With the required reads, retain the complete scored prefix and the failed flag, together with the native suffix where present. In the formal continuing table its mass is $w_d(64-N_T)/64$. |
| **accept** | Retain the complete scored prefix, passing flag and native suffix where present. In the formal continuing table its mass is $w_dN_T/64$. Normalize within this positive-mass part only. |

The two formal masses are for the stipulated read law. For a physical run with availability restrictions, keep the actual available submass of each continuing input, split it by the flag, and count the rest of the continuing mass as access unavailable. Keep these joint weights symbolic where unsourced. No weighting follows from the 48 continuing and 16 terminal diagnostic source rows. Both accepted and rejected scored paths keep raw public histories with all setting fields, all offered packet coordinates, and the actual optional read where present. The archive's passive conditional continuation $8^{-28}S(k_0,k_1)S(k_1,k_2)$ remains the same at fixed allowed inputs and prefix because the flag depends only on $R,V$. Integrating over the selected input law can change observed mixtures. The original outgoing environment is the native pushforward of the entire original input. Its possible correlations and any later recorded stops stay in the full ledger. [Earlier histories, future kernel and environment](https://github.com/amaybaum/incompleteness/blob/8823545be26b48421c87e7b894be006468b464f4/verification/programmes/substratum/continuous-substates/native-random-setting-test.md#L95-L150)

The first physical sourcing stop for $V$-dependent flags is native access to the optional whole-$V$ read. The mathematical table uses the projected packet coordinate under the archived preparation. Where that read is supplied, a native pre-choice herald still needs an earlier common timed read with the same past and both choices available. An $R$-dependent selection is made at the modeled use cut. Independent physical preparation, distinct native setting interactions and response-complete Bell preparation have separate evidence requirements. The reported correlations are conditional statistics under the flag and the archived law. [Physical availability and timing](https://github.com/amaybaum/incompleteness/blob/8823545be26b48421c87e7b894be006468b464f4/verification/programmes/substratum/continuous-substates/native-random-setting-test.md#L118-L155) · [Native readiness source gate](https://github.com/amaybaum/incompleteness/blob/8823545be26b48421c87e7b894be006468b464f4/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/probability-source-assessment.md#L321-L349) · [Bell calibration scope](https://github.com/amaybaum/incompleteness/pull/1851)

## Certificate

The exact small check passed for all 189 form-and-acceptance pairs. It counts the 64 raw cells, sums to command cells, tests factorization including zero cells, checks the uniform-support entropies and command supports, and verifies the $V.A=C$ control. It uses the analytic packet lift above without enumerating packets or future paths. Run the following from the repository root with Python 3.10 or later. The expected exit status is zero and the structured result reports 189 tests with the six counts in the table. [Certificate](checks/check-port5-flags.py)

~~~sh
python3 -IB verification/programmes/oi-qm/reconstruction/port5-readiness-independence-866-20261210/checks/check-port5-flags.py
~~~
