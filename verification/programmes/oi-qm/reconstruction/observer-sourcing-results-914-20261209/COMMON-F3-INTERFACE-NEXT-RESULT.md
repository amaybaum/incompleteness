# Two stocked donor contacts on the 32-site F3 ring

**Result.** Whole-pair readiness at cut 2 fails on the declared layout. Two independently arranged stocks satisfy the current-slot criterion, acquire both partial donor residues at cut 3 and retain them under the same decoder at cut 4. The original target pairs are exactly preserved at cuts 8 and 10. The first unsupported physical link is native common loading for independently selectable calibration and target attempts. **Physical measurement sourcing remains NOT PASSED.**

This is a paper derivation under the plan authorized by the owner under §A.51 at SHA-256 `01957a8620e0c311a0ac9fcffbee137b9b81f7220d4a22466b84c0d9f652ddc6`. It covers one layout, the six declared cuts and the two prescribed stock supports within the 60-minute cap. Independent result review is pending. [Accepted plan](COMMON-F3-INTERFACE-NEXT-PLAN.md) · [Independent plan review](COMMON-F3-INTERFACE-NEXT-PLAN-REVIEW.md)

## Fixed donor columns and the first readiness verdict

All values are in $\mathbb F_3$. With $(p,c)=(u_{-1},u_0)$ and $E$ the shift $(Ef)_j=f_{j+1}$, the pinned update is $M(p,c)=(c,Ac-p)$ with $A=E+E^{-1}$. The reviewed finite-cone formula and ordered pair convention give

$$
u_t=Q_tc-Q_{t-1}p,\qquad Q_t=\sum_{\ell=0}^t E^{t-2\ell},\qquad Q_{-1}=0,\qquad P_jM^tX=(u_{t-1}(j),u_t(j)).
$$

The shifts in each relevant sum are distinct modulo 32. The initial donor field is $\sum_{i\in J}d_i e_i$ in the current slice, with $J=\{-8,-6,-4,-2,2,4,6,8\}$ and $b=\delta=0$. At either contact $j\in\{-5,5\}$ let $r_j=d_{j-1}+d_{j+1}$ and $s(j)=d_{j-3}+d_{j-1}+d_{j+1}+d_{j+3}$. Thus $s(-5)=s_-$, $s(5)=s_+$ and $s=s_-+s_+$. The donor contributions to the cut-2 pair are $(r_j,0)$ because $Q_1$ reads the two nearest even sites and $Q_2$ reads odd sites at that contact. [Delayed-spare recurrence](PHYSICAL-MEASUREMENT-NEXT-RESULT.md#four-updates-and-the-fixed-input-check) · [Pinned donor geometry](BORN-SELECTION-NEXT-RESULT.md#one-ideal-joint-calibration)

The first incompatible fixed row is the previous slot of $P_{-5}M^2$ for the donor column $d_{-6}$. With just this donor loaded and $k_-=k_+=0$, the pair is $(1,0)$ and the inherited criterion requires $(0,0)$. The full Cartesian support contains that input for every possible choice of the two stock patterns. This ends the whole-pair comparison for the declared layout.

## Stock constraints for the current-slot criterion

For the stock at contact $j$, write $x_{j,h}$ and $y_{j,h}$ for its previous and current coefficients at $j+h$ for $h\in\{-2,0,2\}$. Set

$$
L_j=x_{j,-2}+x_{j,0}+x_{j,2},\qquad C_j=y_{j,-2}+y_{j,0}+y_{j,2}.
$$

Each stock site is at circular distance at least eight from the opposite contact. That stock contributes zero to the opposite contact through cut 4. At its own contact, the stock lies on even offsets, so $Q_2$ and $Q_4$ each sum all three coefficients of the current slice, and $Q_2$ sums the previous slice for the lag term in $u_3$. The odd-offset sums vanish on that stock. The table gives the contributions before weighting the stock by $k_j$, where $k_j$ is $k_-$ or $k_+$ as appropriate.

| Cut at contact $j$ | Donors | Stock at $j$ | Stock at the other contact |
| --- | --- | --- | --- |
| 0 | $(0,0)$ | $(x_{j,0},y_{j,0})$ | $(0,0)$ |
| 2 | $(r_j,0)$ | $(-x_{j,0},C_j)$ | $(0,0)$ |
| 3 | $(0,s(j))$ | $(C_j,-L_j)$ | $(0,0)$ |
| 4 | $(s(j),0)$ | $(-L_j,C_j)$ | $(0,0)$ |

At site 0 both target pairs have donor contribution $(0,s)$. At cuts 8 and 10 the current field sees every donor once. The earlier field in each pair sees only odd sites and has zero donor contribution. All six possible stock sites are odd and within distance seven of site 0. In both target pairs the previous slot therefore receives $C_j$ from stock $j$, and the current slot receives its lag contribution $-L_j$. The complete target pair at each cut is

$$
(0,s)+k_-(C_{-5},-L_{-5})+k_+(C_5,-L_5).
$$

The zero current at cut 2 requires $C_j=0$, and exact acquisition at cut 3 requires $L_j=0$. Their necessity follows by varying each stock separately over the Cartesian support. These two equations per stock also suffice for cut 4 and both target pairs. The rows $C_j,L_j$ have rank two. The projection $y_{j,0}$ raises this to three. In any linear relation between these three rows, the coefficients at $x_{j,-2}$ and $y_{j,-2}$ first force the multipliers of $L_j$ and $C_j$ to vanish. The two stocks have disjoint coordinates, so the combined ranks are four before the two central current projections are adjoined and six after they are adjoined. Each required initial current value can therefore vary on the stock kernel independently.

## Witness and controls

Take the two stock patterns

$$
w_-=(0,e_{-5}-e_{-7}),\qquad w_+=(0,e_5-e_7).
$$

Each stock has $L_j=C_j=0$, $x_{j,0}=0$ and $y_{j,0}=1$. These are supplied patterns with two current entries per stock, in addition to the eight supplied donor loads. The full prepared support is $d\in\{0,1\}^8$ and $k_-,k_+\in\mathbb F_3$, with either initial contact current independently nonblank for a nonzero value of its stock. The same patterns are installed in both labelled arms. No distribution over these coordinates is specified.

| Cut | Site $-5$ | Site $5$ | Site 0 target |
| --- | --- | --- | --- |
| 0 | $(0,k_-)$ | $(0,k_+)$ | Outside the scoring interface |
| 2 | $(r_{-5},0)$ | $(r_5,0)$ | Outside the scoring interface |
| 3 | $(0,s_-)$ | $(0,s_+)$ | Outside the scoring interface |
| 4 | $(s_-,0)$ | $(s_+,0)$ | Outside the scoring interface |
| 8 | Outside the scoring interface | Outside the scoring interface | $(0,s)$ |
| 10 | Outside the scoring interface | Outside the scoring interface | $(0,s)$ |

The previous slot at each contact at cut 2 is part of this trajectory and enters the next native update. In $(Au_2)_j$, the two inner donors each contribute twice and the two outer donors each contribute once. The stock contributes zero to those even neighboring sites at cut 2. Thus $(Au_2)_j=s(j)+r_j$ and subtracting $u_1(j)=r_j$ gives the required $u_3(j)=s(j)$. The fixed decoder $D(p,c)=p+c$ gives $s(j)$ at both cuts 3 and 4. The two contact pairs give the two residues jointly as raw fields on the same trajectory, and their sum determines both original target snapshots.

| Control | Contact pairs at cut 2, ordered by site $-5,5$ | Decoded residues at both cuts 3 and 4 | Both target pairs |
| --- | --- | --- | --- |
| Original unstocked trajectories, $k_-=k_+=0$ | $((r_{-5},0),(r_5,0))$ | $(s_-,s_+)$ | $(0,s)$ |
| Blank donor loads, for all $k_-,k_+$ | $((0,0),(0,0))$ | $(0,0)$ | $(0,0)$ |
| Only $d_{-6}=1$, for all $k_-,k_+$ | $((1,0),(0,0))$ | $(1,0)$ | $(0,1)$ |
| Only $d_6=1$, for all $k_-,k_+$ | $((0,0),(1,0))$ | $(0,1)$ | $(0,1)$ |

With both stock patterns set to zero, both initial contact currents are constantly zero. This control fails the initial nonblank capacity requirement at both sites and satisfies the other identities as in the original unstocked trajectories. For the witness, the blank-donor control shows that either stock can start nonblank with zero acquired residue and zero target signal. The single-donor controls show the full pairs with nonblank previous slots at cut 2 as well as the side-specific signals thereafter. The stated witness identities are pointwise on the full support, including zero loads, zero stock values and zero residues.

## Physical scope and stop

The first source check requires one native loader to supply the same joint law of all eight donors across physically independent calibration and target choices, conditional on the declared setting, prior record and readiness. The pinned evidence supplies arranged donor loads and arranged holder stock. It supplies no loader meeting that check and does not establish executable arm selection. The calculation reaches the first physical stop there. Coexistence of the ideal contact fields and target snapshots holds on one carrier under one update. Operational readiness, timing and an actual joint physical reader for both retained residues remain open. The calibration and target comparisons refer to separate matched attempts. [Pinned donor assessment](BORN-SELECTION-NEXT-RESULT.md#physical-scope-and-stop) · [Integrated observer criterion](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7463632907)

A complete physical record must carry load refusals, unreadiness, missed or lost reads, delivery failures, stops and accessible side fields. It must distinguish genuine zero residues from each failure branch. Those branches have unassigned masses here. Conditional calibration can identify an operative law from matched complete records when its hypotheses hold. Physical selection of that law and its Born interpretation require separate evidence. R-SEL remains conditional on D1, including its locality and setting-independence qualifications. [Complete-attempt convention](BORN-SELECTION-NEXT-RESULT.md#physical-scope-and-stop) · [R-SEL D1](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/reconstruction/regime-selection-914-20261205/01-R-SEL-RESULT.md#L45)

Measurement incompatibility on this interface would require physically selectable interventions and complete calibrated records, with matched classical controls for disturbance and allowed communication over the physically available measurement menu. The present paper calculation uses the fixed arranged support and the existing update law. [Successor safeguards](EDITORIAL-AND-SOURCING-HANDOFF.md#convergence-objective-for-successors)
