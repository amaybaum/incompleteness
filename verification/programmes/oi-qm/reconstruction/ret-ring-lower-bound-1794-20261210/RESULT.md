# Exact fixed-holder retention cost on the first feasible ring run

The RR1 lower bound holds on the full scope of the frozen plan. For every odd prime $q$, every ring length $L=2h$ with $h\geq1$ and every nonempty window $W=[m,M]\subseteq[h+1,2hq-h-1]$, the rank of $\rho_W$ is

$$
d_W=\min(2h,\lvert R(W)\rvert-e_W),\qquad
R(W)=[m-1,M],\qquad
e_W=\lvert R(W)\cap\{qh-1,qh\}\rvert.
$$

Thus $\lvert\operatorname{im}\rho_W\rvert=q^{d_W}$ and the minimum preparation cost is exactly $c^*(W)=d_W\log q$. This is a paper proof of the new lower bound, using the archived kernel theorems for the update identities and cost reduction. [Frozen plan](PLAN.md) · [Source control](SOURCE-CONTROL.md) · [Runner preflight](RUNNER-PREFLIGHT.md)

## 1. Separate the two parities

Use the declared update $x'=(x_1,(s+s^{-1})x_1-x_0)$ and put both target slots at the antipode $h$ equal to zero to compute the medium rows. The medium includes both slots at every other site, including the holder. Write $y_t$ for the linear functional giving the holder's current slot at time $t$. These are the rows of $\rho_W$ for $t\in R(W)$. The archived half-turn identity gives $y_{qh-1}=y_{qh}=0$ on the medium. Both anchor times lie in $I=[h,2hq-h-1]$, which contains all $R(W)$ in scope. [Rows and half-turn](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/lean/RetRing.lean#L1396-L1401) · [Zero rows](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/lean/RetRing.lean#L1446-L1464)

Let $f(t)=\min(r,2h-r)$ for the residue $r=t\bmod 2h$ in $[0,2h-1]$. This folds sites by reflection into $[0,h]$ and preserves parity. For $p\in\{0,1\}$ and $0\leq j\leq h$, define a linear form $z_{p,j}$ on the medium by summing the two sites $j,-j$ in the current slot when $j\equiv p\bmod 2$ and in the previous slot otherwise. Thus $z_{p,h}=0$, and $z_{p,0}$ is twice the corresponding holder coordinate. Away from $0,h$, each form uses its own reflection orbit in one slot. Because $2$ is invertible, the $h$ forms $z_{p,0},\ldots,z_{p,h-1}$ are independent. The two parities use disjoint slots on every orbit, so their two spans have direct sum.

For $t\equiv p\bmod2$ and $t\geq3$, the existing two-step edge identity gives

$$
y_t-y_{t-2}=z_{p,f(t)}-z_{p,f(t-1)}.
$$

The unsigned path edge with endpoints $j-1,j$ occurs exactly at the two residues $t=j$ and $t=2h+1-j$ modulo $2h$ for $j=1,\ldots,h$. These residues have opposite parity. Consequently each parity steps through every edge once in a cycle of $h$ differences, followed by the same signed differences in the same order. These signed differences are an independent basis in the parity span. Indeed, the unsigned differences $z_{p,j}-z_{p,j-1}$ recover $z_{p,j-1}$ by summing differences from that vertex to the grounded endpoint $h$ and negating. This argument includes $h=1$ and accounts for repeated edges across cycles. [Inherited edge identity](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/lean/RetRing.lean#L1900-L1906)

## 2. Check the base row and the exact rank in each parity

Let $u_p$ be the one time of parity $p$ in $\{qh-1,qh\}$. Write $r_k=y_{u_p+2k}$ on the parity of $I$. The signed edge basis in cyclic order is $E_1,\ldots,E_h$, indexed so that $r_k-r_{k-1}=E_k$ and extended periodically by $E_{k+h}=E_k$. Every two-step transition within $I$ has later time at least $h+2\geq3$, so this uses the archived identity throughout. Anchoring at $r_0=0$ gives

$$
r_k=\sum_{j=1}^{k}E_j\quad(k>0),\qquad
r_k=-\sum_{j=k+1}^{0}E_j\quad(k<0).
$$

For every time in $I$, its distance from either anchor is at most $(q-1)h$. In the corresponding parity, $|k|\leq(q-1)h/2$. Thus each nonzero integer multiplicity in these sums is at most $(q-1)/2$ in absolute value and stays nonzero in $\mathbb F_q$. This bound also holds when $q$ divides $L$.

Take the $n$ consecutive parity readings $r_k,\ldots,r_{k+n-1}$ in $R(W)$ and put $\epsilon=1$ if they include $r_0$, otherwise $\epsilon=0$. A first row plus successive differences spans exactly the same space as these readings. If $n\geq h+1$, the $n-1$ differences contain a whole signed edge cycle and the rank is $h$. If $1\leq n\leq h$, the $n-1$ differences $E_{k+1},\ldots,E_{k+n-1}$ are distinct basis elements. The following three cases determine the contribution of the base row.

- If $k\leq0\leq k+n-1$, the anchor $r_0=0$ occurs. The base row is the negative of the sum of the selected differences through that anchor, so the rank is $n-1$.
- If $k>0$, $E_k=E_{k+h}$ is outside the selected differences and occurs in the positive sum for $r_k$. Its coefficient is nonzero in $\mathbb F_q$, so the base row adds one dimension.
- If $k+n-1<0$, $E_{k+n}$ is outside the selected differences and occurs in the negative sum for $r_k$, because $k<k+n\leq0$. Its coefficient is nonzero, so again the base row adds one dimension.

Therefore the rank in a parity is exactly $\min(h,n-\epsilon)$. An empty parity contributes zero. The coefficient witnesses handle both endpoint base readings, including the cases where the available interval starts or ends at the half-turn.

## 3. Combine the parities and use the cost theorem

Write $n_p$ for the number of rows and $\epsilon_p$ for the presence of the corresponding anchor in parity $p$. The retained counts $n_0-\epsilon_0$ and $n_1-\epsilon_1$ differ by at most one. With no anchors removed this is the parity count of an interval. Removing both anchors subtracts one from each count. If just one of the two adjacent anchors is present, it is an endpoint of $R(W)$, so its deletion leaves an interval. For two nonnegative integers that differ by at most one, the sum of their caps at $h$ equals their sum capped at $2h$. The two parity row spaces are in direct sum by the first step. Their total rank is therefore

$$
\sum_{p=0}^1\min(h,n_p-\epsilon_p)
=\min(2h,\lvert R(W)\rvert-e_W)=d_W.
$$

The row rank equals the dimension of the image of $\rho_W$ over $\mathbb F_q$, giving image size $q^{d_W}$. The inherited `run_feasible`, `KW_eq_rhoR` and `cost_eq_log_index` give $c^*(W)=\log\lvert\operatorname{im}\rho_W\rvert$. The cost identity uses RET-COST's formula for the largest admissible medium support. This proves the planned lower bound and saturates the existing `ring_cost_le` upper bound. [Feasibility and upper bound](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/lean/RetRing.lean#L1652-L1673) · [Inherited cost identity](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/lean/RetRing.lean#L455-L474) · [RET-COST support formula](https://github.com/amaybaum/incompleteness/blob/245fe5e74f16071fbdf39e13a946e6687bd3232b/verification/programmes/oi-qm/reconstruction/ret-cost-1794-20261207/lean/RetCost.lean#L357-L368)

## Controls and scope

At the singleton half-turn window both rows are zero. For any singleton window the rank is the number of its two read times outside the anchor pair, since the two times have different parities. The same proof handles the rank cap, small rings and endpoints. Reuse the archived four kernel instances, the half-turn control, the omission control and the composite-ring negative control. The composite comparison is outside this field proof. Its matched case $(L,q,W)=(4,9,[3,5])$ has cost $3.5\log 9$, below the field formula $4\log 9$. No new enumeration or kernel reproduction was used. [Archived controls](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/RESULT.md#L73-L86)

The result concerns the entropy cost of a common prepared medium law supporting exact decoding at every declared time by a fixed two-slot holder. The update, holder, target and feasible window remain those of the plan. The theorem gives no native mechanism for producing the required medium law, protecting a readable record under added contacts or driving later operations. Physical measurement sourcing remains **NOT PASSED**. No new physical premises are adopted.
