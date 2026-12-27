# The lower bound for fixed-holder ring retention

**Result.** For odd prime \(q\), every even ring length \(L=2h\) with \(h\ge 1\) and every nonempty interval \(W=[m,M]\) inside the first feasible run \([h+1,2hq-h-1]\), the medium reading map \(\rho_W\) of RET-RING has rank

$$
d_W=\min\bigl(2h,\ |R(W)|-|R(W)\cap\{T_*-1,T_*\}|\bigr),
\qquad R(W)=[m-1,M],\quad T_*=qh.
$$

The new general lower bound is proved on paper below. With RET-RING and RET-COST's checked cost identities it gives \(c^*(W)=d_W\log q\) for their fixed pair holder, antipodal pair target and common no-slack medium law. The local environment lacked `lean`, `lake` and `elan`, so this uses the accepted paper fallback. The general RR1 statement still awaits a Lean proof. [RET-RING scope](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/RESULT.md#L34) · [Execution authorization](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7514336547)

This result covers the approved plan at SHA-256 `4fdaa8294ae68a0510ba1d4fdb50074be4d71dcda43e812df3e2977f59ff17fc`. The goal is to quantify the minimum relative entropy of the medium needed for zero-error retention under the selected ring update, as part of #1794 and the preparation question in #1147.

## Edge bases on the medium

Set both initial target slots at site \(h\) to zero for the medium reading. Write \(x_0,x_1\) for the initial slots, \(y_t\) for the holder's medium contribution to the current slot at time \(t\), and \(A_i=x_1(i)+x_1(-i)\), \(B_i=x_0(i)+x_0(-i)\) for \(0\le i\le h\). In each slot, the sites \(i,-i\) are taken modulo \(L\). The forms \(A_h,B_h\) are zero. All remaining \(A_i,B_i\) are independent as medium covectors. The reflection orbits are disjoint, and one can give each sum any prescribed value by changing a single representative, using division by \(2\) for the singleton orbit at site \(0\).

Let \(u(t)=\min(t\bmod 2h,\,2h-(t\bmod 2h))\). RET-RING's `edge_identity` states that

$$
D_t:=y_t-y_{t-2}=A_{u(t)}-B_{u(t-1)}\qquad(t\ge 3).
$$

For each \(0\le i<h\), the residues \(t=i+1\) and \(t=2h-i\) give the two forms \(A_{i+1}-B_i\) and \(A_i-B_{i+1}\). The residues in these two lists exhaust a period, with \(2h\) read as residue zero. Folding preserves parity. For \(p\in\{0,1\}\) let \(V_i^p=A_i\) if \(i\equiv p\pmod 2\), and \(V_i^p=B_i\) otherwise. The differences of parity \(p\) use precisely the edges of the path \(V_0^p,\ldots,V_h^p\), once per period, each with one of the two signs. The last vertex is zero. The \(h\) edge forms are a basis on the \(h\) free vertex forms. Indeed, telescoping from the zero endpoint expresses every vertex as a signed sum of these edges, so the \(h\) edges span the \(h\)-dimensional space. The other parity uses the other slot in each reflection orbit, giving complementary spaces. This indexing covers \(h=1\), when each path consists of one edge. [Checked edge identity](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/lean/RetRing.lean#L1900)

## The base readings and the interval ranks

Use the whole possible read-time interval \(I=[h,2hq-h-1]\). RET-RING's half-turn gives \(y_{T_*-1}=y_{T_*}=0\) on the medium. For one parity take its zero time \(\tau\in\{T_*-1,T_*\}\), and put \(Y_j=y_{\tau+2j}\) for all integers \(j\) whose time lies in \(I\). These indices form an interval containing zero. Put \(u_0=(q-1)/2\). At \(\tau=T_*\) their range is \([-u_0h,u_0h-1]\). At \(\tau=T_*-1\) it is \([-u_0h+1,u_0h]\). For two successive indices in either interval the later read is at least \(h+2\ge3\), so the checked edge identity applies. [Checked half-turn and zero rows](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/lean/RetRing.lean#L1444)

Order the parity's signed edge basis \(E_1,\ldots,E_h\) by \(D_{\tau+2},\ldots,D_{\tau+2h}\) using the periodic edge formula. In \(Y_j-Y_{j-1}\) the basis index is \(j\bmod h\), with residue zero represented by \(h\). With Euclidean division \(j=ah+b\), \(0\le b<h\), this gives

$$
Y_j=a\sum_{i=1}^h E_i+\sum_{i=1}^b E_i.
$$

The expression equals zero for \(j=0\). When \(b>0\) its increment is \(E_b\). At \(b=0\) its increment is \(E_h\) from \(j-1=(a-1)h+(h-1)\). Thus it gives the unique sequence with the anchor and the same successive differences, in both time directions. Its two coordinate coefficients are \(a\) and \(a+1\). The index range above gives \(-u_0\le a\le u_0\), so among those integers and their successors reduction modulo the odd prime \(q\) can give zero only when the coefficient is literally zero.

The chosen reads of this parity in \(R(W)\) are a consecutive index block \([j_0,j_0+n-1]\). They span the same space as their first read \(Y_{j_0}\) and the \(n-1\) differences. If \(n\ge h+1\), the differences already contain every basis direction. If \(1\le n\le h\), the differences have \(n-1\) distinct basis indices, the cyclic segment immediately after the residue of \(j_0\). Write \(j_0=ah+b\) as above. In the short block the contribution of the base read is as follows.

- If \(a\notin\{-1,0\}\), both coefficients are nonzero. The base has a nonzero coefficient outside the chosen \(n-1\) indices and adds one rank. The block omits index zero.
- If \(a=0\) and \(b=0\), the base vanishes at index zero. If \(a=0\) and \(b>0\), its coefficient on \(E_b\) is one, and the differences' segment after \(b\) has length less than \(h\) and omits \(b\). The base adds one rank and the block omits index zero.
- If \(a=-1\), the base has support precisely \(b+1,\ldots,h\). The differences cover this tail exactly when \(n-1\ge h-b=-j_0\), the condition for the block to reach index zero. In that case the base adds no rank. Otherwise an unselected coefficient in the tail adds one rank.

Consequently the parity rank is \(\min(h,n-e)\), with \(e=1\) if its block contains the zero time \(\tau\) and \(e=0\) otherwise. This formula also holds for the long blocks above. The two parity spaces are complementary. After removing the specified time or times from the consecutive interval \(R(W)\), the retained parity counts differ by at most one. With both removed, one is removed from each parity. With exactly one removed, it is an endpoint because the two times are adjacent. In an odd-length interval the endpoints have the larger parity count, and in an even-length interval the counts were equal. Therefore for the two retained counts \(n'_0,n'_1\),

$$
\min(h,n'_0)+\min(h,n'_1)=\min(2h,n'_0+n'_1)=d_W.
$$

The rank argument includes both run boundaries, singletons, the two zero reads, and saturation at \(2h\). It uses division by \(2\) only to give values to the reflection-orbit coordinates. Primes dividing \(L\) are included.

## Cost and verification level

The update is linear over \(\mathbb F_q\), so the row-rank equality gives \(|\operatorname{im}\rho_W|=q^{d_W}\). In the first feasible run every target block is injective by `run_feasible`. RET-COST gives \(\alpha_W=|K_W|\), with \(K_W\) the common medium kernel. RET-RING identifies that kernel with \(\ker\rho_W\) via `KW_eq_rhoR`. Thus the optimal relative entropy \(\log(|Z|/\alpha_W)\) for the medium space \(Z\) equals \(\log|\operatorname{im}\rho_W|=d_W\log q\). This matches the checked upper bound `ring_cost_le`. [Checked cost reduction and upper bound](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/lean/RetRing.lean#L1627) · [RET-COST cost characterization](https://github.com/amaybaum/incompleteness/issues/1794#issuecomment-7474031596)

At \(W=\{T_*\}\), both rows vanish and the result recovers `control_K_HT`. The formula agrees with the four archived kernel parameter pairs \((L,q)\in\{4,6\}\times\{3,5\}\). At the singleton half-turn, omitting the two zero rows would instead predict \(\min(2h,2)=2\), so the excluded terms affect the bound. The preserved composite control at \((L,q,W)=(4,9,[3,5])\) gives \(3.5\log 9\) against the prime-form expression \(4\log 9\). The base-step inference from a nonzero coefficient to an independent additional row here uses the field property. The archived composite feasibility gap and the composite cost counterexample retain their original scopes. The controls are reused from the prior record. [Archival controls and kernel instances](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/RESULT.md#L73)

The new evidence is the paper proof of the rank and cost equalities within the approved first-run scope. It does not change the historical RET-RING verdict or extend to composite alphabets, moving holders, other updates or joint instrument readiness. Eventual preservation uses the exact RET-RING checkpoint `aed7d403de84bb57cf535a896921d65a93acdb3c` and its RET-COST support `245fe5e74f16071fbdf39e13a946e6687bd3232b`. General kernel verification is the remaining proof-engineering obligation. [Material dependency record](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/RESULT.md#L178)
