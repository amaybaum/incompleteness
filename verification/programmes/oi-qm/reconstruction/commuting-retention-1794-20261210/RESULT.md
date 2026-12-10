# Commuting preparation constraints for fixed-holder retention

A commuting medium law can retain the entire free target pair exactly on a feasible window $W$ if and only if the alternating Gram matrix of the **medium** reads vanishes. When it vanishes, a uniform law on a medium coset attains the established cost $d_W\log q$. When a pairing is nonzero, every exact-retention law for that window contains the offending sharp covectors, even at a larger preparation cost. In each named ring, the half-turn singleton and its two neighboring singletons admit commuting laws. The four other named windows require a noncommuting sharp space.

This is the paper result for the owner-activated plan in PR #1890, frozen at `fd67710b6bc86439e83cff6dd483f16379e71382` with SHA-256 `be19e74fb6a3c8ea01da4fdc0e71475ea6664f625ffa3e35373fad2b766eb367`. The cap was 55 minutes of paper research, including up to two minutes of exact arithmetic for the named cases. The field values below follow by hand from the half-turn identity. [Activation](https://github.com/amaybaum/incompleteness/issues/1794#issuecomment-7597755779) · [Frozen plan](https://github.com/amaybaum/incompleteness/blob/fd67710b6bc86439e83cff6dd483f16379e71382/verification/programmes/oi-qm/reconstruction/commuting-retention-1794-20261210/PLAN.md#L11-L21) · [Independent plan verdict](https://github.com/amaybaum/incompleteness/blob/fd67710b6bc86439e83cff6dd483f16379e71382/verification/programmes/oi-qm/reconstruction/commuting-retention-1794-20261210/PLAN-REVIEW.md#L17-L21)

## Exact retention and sharp covectors

Use the #1886 ring of $L=2h$ sites over $\mathbb F_q$, with $h\geq1$, $q$ an odd prime, holder at $0$, and target at $h$. The $c=0$ update on the previous and current arrays is $S(u,v)=(v,Nv-u)$, where $(Nv)_j=v_{j-1}+v_{j+1}$ and site indices are modulo $2h$. The medium space $Z=(\mathbb F_q^2)^{(\mathbb Z/(2h))\setminus\{h\}}$ includes the holder's initial slots. The window is nonempty and contained in the first feasible run, $W=[m,M]\subseteq[h+1,2hq-h-1]$. The target takes every pair value independently of the common medium law. At each time in $W$, the target block $A_t$ is bijective and both the holder and target have $q^2$ values. [Update and slot order](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/lean/RetRing.lean#L27-L35) · [Medium and reads](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/lean/RetRing.lean#L1362-L1401) · [Feasibility](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/lean/RetRing.lean#L1652-L1662)

Let $y_t$ be the holder's current-slot functional with both initial target slots set to zero. The two slots at time $t$ restrict to $y_{t-1},y_t$ on $Z$. Thus $\rho_W$ stacks $y_t$ for $t\in R(W)=[m-1,M]$. Put $K_W=\ker\rho_W$ and $U_W=\mathrm{rowspan}(\rho_W)$. For $F=\operatorname{supp}\mu$, define $D(\mu)$ as the covectors constant on $F$, including those sharp by correlations. By RET-COST’s additive no-slack criterion, a common decoder must invert the target bijection on every supported medium at each time. This requires a single medium offset at each time, and these offsets suffice.

$$
\mu\text{ retains the target pair exactly throughout }W
\quad\Longleftrightarrow\quad F\subseteq z+K_W\text{ for some }z\in Z
\quad\Longleftrightarrow\quad U_W\subseteq D(\mu).
$$

The last equivalence uses constancy of each row on $F$. In fact $D(\mu)=\operatorname{Ann}(\operatorname{span}(F-F))$, where $\operatorname{Ann}$ is the ordinary linear annihilator. A uniform law on an entire coset $C=z+K_W$ has $F-F=K_W$, so its sharp space is exactly $\operatorname{Ann}(K_W)=U_W$. Independence and the free target also mean that every joint sharp covector on the target and medium has zero target component. [No-slack criterion](https://github.com/amaybaum/incompleteness/blob/245fe5e74f16071fbdf39e13a946e6687bd3232b/verification/programmes/oi-qm/reconstruction/ret-cost-1794-20261207/lean/RetCost.lean#L258-L275) · [Coset characterization and cost](https://github.com/amaybaum/incompleteness/blob/245fe5e74f16071fbdf39e13a946e6687bd3232b/verification/programmes/oi-qm/reconstruction/ret-cost-1794-20261207/lean/RetCost.lean#L319-L365)

In previous/current order use

$$
\omega((\alpha,\beta),(\alpha',\beta'))=\sum_{j\ne h}(\alpha_j\beta'_j-\beta_j\alpha'_j),
\qquad G_W=(\omega(y_r,y_s))_{r,s\in R(W)}.
$$

A particular retaining law is commuting exactly when $\omega$ vanishes on all of its sharp space $D(\mu)$. Necessity of $G_W=0$ follows from $U_W\subseteq D(\mu)$. If $G_W=0$, bilinearity makes $U_W$ isotropic and the full uniform coset provides a commuting law at the unrestricted minimum. Zero rows impose no constraint and contribute zero to the Gram matrix. For any retaining law supported in $C$, the relative entropy against the uniform law on $Z$ is

$$
\operatorname{KL}(\mu\|\mathrm{Unif}(Z))
= d_W\log q + \operatorname{KL}(\mu\|\mathrm{Unif}(C)),
\qquad
d_W=\min\bigl(2h,|R(W)|-|R(W)\cap\{qh-1,qh\}|\bigr).
$$

Here the first term is the logarithm of the index of $K_W$, with rank taken from #1886. Shrinking a support can only add sharp covectors, and any new retaining law still contains $U_W$. Therefore extra relative entropy on the same medium cannot restore a commuting preparation when $G_W\ne0$. A commuting window with positive rank still costs $d_W\log q$ at minimum. [Accepted rank and cost](https://github.com/amaybaum/incompleteness/blob/5060485a758368e45d4747b38d5da3c48b3f29ae/verification/programmes/oi-qm/reconstruction/ret-ring-lower-bound-1794-20261210/RESULT.md#L46-L55) · [Independent result review](https://github.com/amaybaum/incompleteness/blob/5060485a758368e45d4747b38d5da3c48b3f29ae/verification/programmes/oi-qm/reconstruction/ret-ring-lower-bound-1794-20261210/RESULT-REVIEW.md#L8-L14) · [Owner acceptance](https://github.com/amaybaum/incompleteness/issues/1794#issuecomment-7596838915)

## Pairing the medium rows

In the #1886 parity spans, $z_{p,j}$ sums the coordinates at $j,-j$ in the current slot if $j\equiv p\pmod2$ and in the previous slot otherwise, for $0\leq j<h$. Write $y_t=\sum_{j=0}^{h-1}c_{t,j}z_{p,j}$ for $p=t\bmod2$. Within either span each orbit uses only one slot, so every same-parity pairing is zero. Opposite parities can pair only through a shared orbit, where they use complementary slots. The orbit at $0$ counts the holder twice, giving a pairing weight $w_0=4$, and the two distinct sites on any orbit $1\leq j<h$ give $w_j=2$. Thus for even $r$ and odd $s$,

$$
\omega(y_r,y_s)=\sum_{j=0}^{h-1}(-1)^{j+1}w_j c_{r,j}c_{s,j}.
$$

Putting the even rows first gives the Gram blocks $\bigl(\begin{smallmatrix}0&B\\-B^{\mathsf T}&0\end{smallmatrix}\bigr)$, with $B$ given by this weighted sum in $\mathbb F_q$. It is the resulting sum that must vanish, allowing cancellation among shared orbits. The target orbit $h$ is absent. [Accepted parity decomposition](https://github.com/amaybaum/incompleteness/blob/5060485a758368e45d4747b38d5da3c48b3f29ae/verification/programmes/oi-qm/reconstruction/ret-ring-lower-bound-1794-20261210/RESULT.md#L13-L33)

Equivalently, let $f_t=(\alpha_t,\beta_t)$ be the full current-slot read and $\Omega$ the full alternating form. Splitting off the target gives

$$
\omega(y_r,y_s)=\Omega(f_r,f_s)-\bigl(\alpha_r(h)\beta_s(h)-\beta_r(h)\alpha_s(h)\bigr).
$$

The pullback by $S$ sends $(\alpha,\beta)$ to $(-\beta,\alpha+N\beta)$ and preserves $\Omega$ by symmetry of $N$. For $r\leq s$, the first term is therefore $\Omega(f_0,f_{s-r})=-\alpha_{s-r}(0)$. In particular, $f_0=(0,\delta_0)$ and $f_1=(-\delta_0,\delta_{-1}+\delta_1)$, so the full pairing of the previous and current holder rows at time $t$ is $+1$. The subtracted target pairing is the determinant of $A_t$ with both input and output in previous/current order. The medium pairing is $1-\det A_t$.

## The seven windows in each ring

Write $T=qh$. In the named cases $T=6$ for $(h,q)=(2,3)$ and $T=15$ for $(3,5)$. All seven windows below lie inside the respective feasible runs $[3,9]$ and $[4,26]$. At $T$, the full state is the initial state translated by $h$. Write $a_j,b_j$ for the previous and current coordinates in this translated frame, so $a_0,b_0$ are the initial target coordinates. Define $P_d=a_d+a_{-d}$ and $C_d=b_d+b_{-d}$ with indices modulo $2h$. Using the update and its inverse on this half-turn state, then setting $a_0=b_0=0$, gives

$$
\begin{array}{c|rrrrrr}
k & -3 & -2 & -1 & 0 & 1 & 2 \\
\hline
y_{T+k} & P_2-C_1 & P_1 & 0 & 0 & C_1 & C_2-P_1 .
\end{array}
$$

The earlier two full reads are $f_{T-2}=P_1-b_0$ and $f_{T-3}=P_2+a_0-C_1$, obtained from the inverse update as $(Na-b)_0$ and $(N(Na-b)-a)_0$. The two sites $\pm1$ are distinct and disjoint from $\pm2$ in both rings. When $h=2$, $P_2=2a_2$ and $C_2=2b_2$ because $2=-2$ modulo $4$. In particular $\omega(P_1,C_1)=2$. This gives $+2$ for each chronological pair $(T-3,T-2)$, $(T-2,T+1)$, and $(T+1,T+2)$. As a projection check, $f_{T-3},f_{T-2}$ have target covectors $(1,0)$ and $(0,-1)$. Their full pairing is $+1$, their target pairing is $-1$, and the medium pairing $+2$ agrees with the direct calculation. At the half-turn $A_T=I$, in agreement with the two zero medium rows. [Half-turn and zero rows](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/lean/RetRing.lean#L1444-L1464)

The table applies to both rings. Read times and row-pair indices in the middle columns are offsets from $T$. The listed entry is the sole nonzero entry above the diagonal in chronological order, with its negative below. Its value $2$ is nonzero in both fields.

| Window $W$ | $R(W)-T$ | Nonzero $G_{r,s}$ for $r<s$ | $d_W$ | Unrestricted minimum | Commuting law exists |
| --- | --- | --- | ---: | --- | --- |
| $\{T-2\}$ | $[-3,-2]$ | $(-3,-2):2$ | 2 | $2\log q$ | No |
| $\{T-1\}$ | $[-2,-1]$ | None | 1 | $\log q$ | Yes |
| $\{T\}$ | $[-1,0]$ | None | 0 | 0 | Yes |
| $\{T+1\}$ | $[0,1]$ | None | 1 | $\log q$ | Yes |
| $[T-2,T-1]$ | $[-3,-1]$ | $(-3,-2):2$ | 2 | $2\log q$ | No |
| $[T+1,T+2]$ | $[0,2]$ | $(1,2):2$ | 2 | $2\log q$ | No |
| $[T-1,T+1]$ | $[-2,1]$ | $(-2,1):2$ | 2 | $2\log q$ | No |

For each fixed ring, the two singletons at cost $\log q$ both admit commuting laws, and the four windows at cost $2\log q$ all require a noncommuting sharp space. Thus there is no equal-cost contrast in either ring. Across the two fields only zero cost is shared, since positive powers of $3$ and $5$ are distinct. In every row the unrestricted uniform coset is the same-window cost reference. The half-turn and the rank and feasibility values agree with the archived controls for $L=4,q=3$ and $L=6,q=5$. The archived omission control shows the need for the anchor subtraction in the cost. The archived composite example $(L,q,W)=(4,9,[3,5])$ gives $3.5\log 9$ while substituting $q=9$ into the field formula gives $4\log 9$. [Kernel instances and half-turn](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/RESULT.md#L38-L56) · [Archived controls](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/RESULT.md#L77-L92)

## Physical scope

The advisory's weak criterion concerns one pre-existing scalar record with commuting prepared constraints. Its strong criterion additionally requires the scalar to commute with those constraints. The fixed-holder result here concerns constraints forced by decoding both free target slots. The decoded pair is a function of the stipulated holder pair. Physical acquisition of that pair and subsequent use of its record require executable readout and held-record evidence. The corrected Theorem A concerns observed knowledge under its own transported commuting preparation, simultaneous commuting held records, and system orthogonality to the full isolated record-cell phase space, including its conjugates. A sharp medium covector fixes a value on the preparation support. [Advisory §§1–2](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7596688569) · [Corrected Theorem A](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7594181337)

In #1838 the one-binary-transfer model bounds paired gains under a complete-input condition, and a second allocated classical contact permits both sharp retained signs while preserving the later calibrated read. Its change in access budget illustrates why a different holder, added sites or control paths, or refreshed stock require separate resource and domain evidence here. Intrinsic epistemic selection, native preparation sourcing, and executable joint readout remain open. Read as a claim about the OI substratum, the inherited ring model is conditional on posit-ledger items (viii), (x), and (xiii). [#1838 bound](https://github.com/amaybaum/incompleteness/blob/f54d11272394d3227714259e53a5fdcee043ff4e/verification/programmes/oi-qm/reconstruction/repeatable-control-limits-914-20261208/OI-SCALE-1-INCOMPATIBILITY-RESULT.md#L23-L36) · [#1838 retained-read controls](https://github.com/amaybaum/incompleteness/blob/f54d11272394d3227714259e53a5fdcee043ff4e/verification/programmes/oi-qm/reconstruction/repeatable-control-limits-914-20261208/OI-SCALE-1-INCOMPATIBILITY-RESULT.md#L49-L57) · [Inherited conditional scope](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/RESULT.md#L9-L15)

Physical measurement sourcing remains **NOT PASSED**. No new physical premises are adopted. General RET-RING formalization remains deferred.
