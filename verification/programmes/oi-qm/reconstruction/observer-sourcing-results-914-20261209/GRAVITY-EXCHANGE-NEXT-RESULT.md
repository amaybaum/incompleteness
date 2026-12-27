# Signed characteristic transport and its ideal record under #873

The proposed occupation count satisfies a pointwise regional continuity law on the 32-site reference ring. Two prescribed donor loads give the same complete ideal contact and target record and different signed flux through the boundary before the left contact. Adding the cut-0 pair at the adjacent site recovers the flux for every reviewed preparation. The first physical stop is common native loading. **Physical measurement sourcing remains NOT PASSED.**

This paper calculation used the owner-approved plan at SHA-256 `846fd96353ffb324472983815ba2bc3487d512ff49c2838a41e36e3b875034c8` within its 60-minute cap. It covers the fixed characteristic count, cut-0 crossing at the specified boundary, adjoining contact edge for balance, and one additional ideal site pair. [Accepted plan](GRAVITY-EXCHANGE-NEXT-PLAN.md) · [Independent plan review](GRAVITY-EXCHANGE-NEXT-PLAN-REVIEW.md)

## Pointwise regional continuity

Write the state of the fixed ring before one update as $(p,c)$. Field arithmetic is in $\mathbb F_3$. The next state satisfies $p'_j=c_j$ and $c'_j=c_{j-1}+c_{j+1}-p_j$. For the plan's two characteristic fields this gives

$$
r'_j=c'_j-p'_{j+1}=c_{j-1}-p_j=r_{j-1},
\qquad
\ell'_j=c'_j-p'_{j-1}=c_{j+1}-p_j=\ell_{j+1}.
$$

Thus the right-moving and left-moving occupations translate by exactly one site in opposite directions under the same update. With $n(a)=1_{a\ne0}$, write $H_V=\sum_{j\in V}(n(r_j)+n(\ell_j))$ and $F_j=n(r_j)-n(\ell_{j+1})$. These quantities are integers. For a proper contiguous interval $V=[a,b]$ in cyclic order,

$$
H'_V-H_V
=n(r_{a-1})-n(r_b)+n(\ell_{b+1})-n(\ell_a)
=F_{a-1}-F_b.
$$

Both streams are permuted on the full ring, so its total count is conserved. All equations hold pointwise, including for intervals crossing the index seam and for any previous slice. The occupations are unchanged by sign reversal of the fields. The initial stock entries propagate in the same streams as the donor entries, with the same translation law. A physical energy scale and a capture mechanism would each require separate evidence.

## Scored boundary and two-edge control

The prepared previous slice is blank. Thus $r_j=\ell_j=c_j$ at cut 0, with $c_{-6}=d_{-6}$, $c_{-5}=k_-$ and $c_{-4}=d_{-4}$. For the singleton contact $V=\{-5\}$ the two oriented fluxes and its count are

$$
F_{-6}=n(d_{-6})-n(k_-),\qquad
F_{-5}=n(k_-)-n(d_{-4}),\qquad
H_V=2n(k_-),\qquad H'_V=n(d_{-6})+n(d_{-4}).
$$

At this update $F_{-6}$ measures net transport to the right across $-6\mid-5$ and $F_{-5}$ measures net transport to the right across $-5\mid-4$. All donors other than the listed load are blank.

| Cut-0 preparation | $F_{-6}$ | $F_{-5}$ | $H_V$ at cut 0 | $H'_V$ at cut 1 |
| --- | ---: | ---: | ---: | ---: |
| Blank donors, $k_-=k_+=0$ | $0$ | $0$ | $0$ | $0$ |
| Blank donors, $k_-=1$, $k_+=0$ | $-1$ | $1$ | $2$ | $0$ |
| Only $d_{-6}=1$, $k_-=1$, $k_+=0$ | $0$ | $1$ | $2$ | $1$ |
| Only $d_{-4}=1$, $k_-=1$, $k_+=0$ | $-1$ | $0$ | $2$ | $1$ |

In the third row the left boundary carries one crossing each way and has net flux zero. In the fourth row the right boundary has that two-way crossing. In both rows the contact loses one occupied characteristic field and the remaining occupation at cut 1 comes from a donor. The two stock occupations that started at the contact move outward in each row. Thus equal continuing occupation at the contact can accompany different signed crossings. The completely blank control has zero crossings as well as zero net flux. The stock-only control already has signed outward transport of occupancy.

## Same ideal record, different flux

Let $q_j=d_{j-1}+d_{j+1}$ and $s(j)=d_{j-3}+d_{j-1}+d_{j+1}+d_{j+3}$ for contact $j$. In this paragraph donor sums and ordered fields use $\mathbb F_3$. The reviewed contact pairs at cuts 0, 2, 3 and 4 are $(0,k_j)$, $(q_j,0)$, $(0,s(j))$ and $(s(j),0)$. The targets at cuts 8 and 10 are $(0,s(-5)+s(5))$. The contact $-5$ sees the same $q_{-5}=s(-5)=1$ in the two single-load rows and contact $5$ has $q_5=s(5)=0$. Their complete declared record is therefore the same. [Reviewed record formula](COMMON-F3-INTERFACE-NEXT-RESULT.md#witness-and-controls)

| Scored cut | Pair at $-5$ | Pair at $5$ | Target pair at site 0 |
| --- | --- | --- | --- |
| 0 | $(0,1)$ | $(0,0)$ | Outside the menu |
| 2 | $(1,0)$ | $(0,0)$ | Outside the menu |
| 3 | $(0,1)$ | $(0,0)$ | Outside the menu |
| 4 | $(1,0)$ | $(0,0)$ | Outside the menu |
| 8 | Outside the menu | Outside the menu | $(0,1)$ |
| 10 | Outside the menu | Outside the menu | $(0,1)$ |

The two values $F_{-6}=0,-1$ on that common record rule out every fixed exact decoder of the declared menu on the reviewed support. The reflected donor control places the sole load at $6$ with the same stock weights. Then $q_{-5}=s(-5)=0$ and $q_5=s(5)=1$. The donor parts of the contact records move to the right contact, the cut-0 stock pairs remain fixed, and each target stays $(0,1)$. Thus the collision is specific to distinctions within the declared menu. It leaves the possibility of other physically accessible fields open.

## One additional ideal record

Use the new pair $(p_{-6},c_{-6})$ at cut 0 and the existing pair $(p_{-5},c_{-5})$ at that same cut. The fixed flux expression is

$$
F_{-6}=n(c_{-6}-p_{-5})-n(c_{-5}-p_{-6}).
$$

On the exact prepared support $p_{-5}=p_{-6}=0$, the decoder therefore needs only the nonblank indicators of the two current fields. It gives $d_{-6}-1_{k_-\ne0}$ as an integer for each binary donor vector and each of the two independent stock weights. This includes blank and nonblank stocks of either sign and uses the arranged blank lag. The expression with both lag values identifies which additional inputs a read would require if the blank lag were unavailable as a physical preparation guarantee.

Initial stock occupancy enters the decoder through $c_{-5}$. At fixed donor loads the later declared contact and target pairs are independent of the weights for these stock patterns. In particular, the retained residue at cuts 3 and 4 cannot replace the initial stock indicator. The added site pair is an ideal record in the calculation. A physical read would need matched attempts whose necessary adjacent values are acquired at a usable relative event and kept in a retained record. [Stock and later records](COMMON-F3-INTERFACE-NEXT-RESULT.md#stock-constraints-for-the-current-slot-criterion)

## Physical stop and gravity scope

The first missing witness is a native common loader that produces the reviewed donor and stocked preparation on independently selectable calibration and target attempts, with the required lag and readiness and a common preparation law at fixed setting and prior record. The available source assessment supplies arranged incident fields and variable donor lag for a related loading comparison. It leaves their native preparation and common loading open. At that stop, readable relative timing and a native retained adjacent record also remain open. A physical record must distinguish a genuine blank field or net-zero flux from load refusal, unreadiness, missed or lost reads, delivery failure and stops, and retain physically accessible side fields. No branch masses are supplied by the pointwise calculation. [Shared-ring physical stop](COMMON-F3-INTERFACE-NEXT-RESULT.md#physical-scope-and-stop) · [Native loading assessment](NATIVE-COMMON-LOADING-NEXT-RESULT.md#physical-sourcing-decision)

The transport law and record collision apply to a one-dimensional finite reference count. A physical energy interpretation requires the G3-A observer, correspondence and selection conditions E-a to E-e, E-g and SEL, including evidence linking this count to native energy and its transport. The higher-dimensional C-LIN statements, the comparative Q2R work, and the frozen C-EMG screen delimit different comparisons. A representational choice of zero leaves the compared trajectories fixed. Physical preparation and boundary work require their own records. G3-B remains open and G3-C remains gated. [G3-A criteria](https://github.com/amaybaum/incompleteness/blob/3ddf8acfc4445b03d0a6d671b3d6c7d9809abba8/verification/programmes/gravity/g3-abc-873-20261205/CRITERIA-REV1.md#1-revised-criterion-set-rev1) · [C-LIN scope](https://github.com/amaybaum/incompleteness/blob/3ddf8acfc4445b03d0a6d671b3d6c7d9809abba8/verification/programmes/gravity/g3-abc-873-20261205/A2v-A3-RESULT.md#L56) · [Q2R](https://github.com/amaybaum/incompleteness/pull/1783#issuecomment-7445531300) · [C-EMG](https://github.com/amaybaum/incompleteness/pull/1783#issuecomment-7443673626) · [Offset comparison](https://github.com/amaybaum/incompleteness/pull/1788#issuecomment-7447334721)
