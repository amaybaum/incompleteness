# Donor lag required by the one-update loading comparison

**Paper result under #914 and #1059.** A donor lag fixed across loads cannot preserve the six reviewed cuts in the specified single-update loader. The two contacts force two independent lag equations, and the two target cuts force two more. At least four donor-site lag cells must vary with the load at fixed stocks. An arranged launch with exactly four such donor cells realizes all six cuts. The first physical stop is the preparation of that load-dependent launch resource. **Physical measurement sourcing remains NOT PASSED.** [Accepted plan](NATIVE-COMMON-LOADING-NEXT-PLAN.md) · [Independent plan review](NATIVE-COMMON-LOADING-NEXT-PLAN-REVIEW.md)

This paper calculation used the accepted plan at SHA-256 `c5d27c9252ff4b571aea07827b4f3c87d169203aef79ed1dc16fc1a536f17b91`, within its 60-minute cap. The result is pending independent review. The quoted contact and target pairs are the reviewed reference values. [Reference result](COMMON-F3-INTERFACE-NEXT-RESULT.md#witness-and-controls)

## Four equations for the scored records

Use $a=u_{-1}$ and keep the reviewed $c=u_0$ with the eight binary loads and the two installed stock patterns. The launch pair is $(u_{-2},a)$ with $a|_J=0$ and $z=u_{-2}|_J$. The update gives $u_{-2}=Aa-c$ and therefore $(Aa)|_J=d+z$. For each $\sigma\in\{-,+\}$ and $h\in\{1,3,5,7,9\}$ put $x_{\sigma,h}=a_{\sigma h}$, and for $h\in\{2,4,6,8\}$ put $y_{\sigma,h}=d_{\sigma h}+z_{\sigma h}$, with $\sigma h$ denoting the signed site. Simultaneously on both sides,

$$
(y_{\sigma,2},y_{\sigma,4},y_{\sigma,6},y_{\sigma,8})
=(x_{\sigma,1}+x_{\sigma,3},\ x_{\sigma,3}+x_{\sigma,5},\ x_{\sigma,5}+x_{\sigma,7},\ x_{\sigma,7}+x_{\sigma,9}).
$$

By the reviewed finite-cone formula, the change from the reference trajectory is $-Q_{t-1}a$ in $u_t$, with $Q_{-1}=0$. The cut-0 contact previous slots fix $x_{\sigma,5}=0$. Then the four update equations on each side fix all four other ports,

$$
x_{\sigma,1}=y_{\sigma,2}-y_{\sigma,4},\qquad
x_{\sigma,3}=y_{\sigma,4},\qquad
x_{\sigma,7}=y_{\sigma,6},\qquad
x_{\sigma,9}=y_{\sigma,8}-y_{\sigma,6}.
$$

The cut-2 previous slot is preserved by $x_{\sigma,5}=0$. Its current slot and the cut-3 previous slot are preserved because $Q_1a$ at either contact sums two blank donor sites. The cut-3 current slot and cut-4 previous slot each change by $-L_\sigma$, where $L_\sigma=y_{\sigma,4}+y_{\sigma,6}$. The cut-4 current slot is preserved because $Q_3a$ at the contact sums four blank donor sites. Thus $L_-=L_+=0$ gives the full remaining contact constraint. The cut-3 and cut-4 decoder values also shift by $-L_\sigma$ when this constraint fails. [Finite-cone formula and pair convention](COMMON-F3-INTERFACE-NEXT-RESULT.md#fixed-donor-columns-and-the-first-readiness-verdict)

At the target the changes in the previous slots of cuts 8 and 10 are $-Q_6a(0)$ and $-Q_8a(0)$. Each equals $-a_0$ because the remaining contributing sites are blank donors. For the current slots use the two linear forms

$$
T_{\rm in}=\sum_\sigma (y_{\sigma,2}-y_{\sigma,4}),\qquad
T_{\rm out}=\sum_\sigma (y_{\sigma,8}+y_{\sigma,4}).
$$

Here $Q_7a(0)$ sums the ports through distance 7 and equals $T_{\rm in}+L_-+L_+$. The sum $Q_9a(0)$ adds $x_{-,9}+x_{+,9}$ and equals $T_{\rm in}+T_{\rm out}$. Once the contacts pass, the two exact target currents are equivalent to $T_{\rm in}=T_{\rm out}=0$. The other off-port fields reach none of these scored expressions. This leaves the single target previous-slot constraint $a_0=0$ on the off-port field and places no restriction on the other off-port values. In particular, varying them cannot repair a failed lag equation.

## Fixed lag and the sharp site count

Write $H$ for the four rows $(L_-,L_+,T_{\rm in},T_{\rm out})$ on $y$. These rows have rank four. The columns at $-6$, $6$, $-2$ and $-8$ are their respective unit columns. With $x_{\sigma,5}=a_0=0$, the exact lag condition is $Hz=-Hd$. Differences from the blank load to the eight single loads at fixed stocks run through the eight coordinate vectors in $d$, so the images of these differences under $H$ span $\mathbb F_3^4$. Any fixed $z$ fails. If a set of lag sites contains all the changes of $z$ on the binary support, its columns under $H$ must span the four rows. This proves the lower bound of four donor lag cells even for nonlinear preparation of the launch fields. Conversely a spanning set permits solving the lag equations for every load and assigning the corresponding ports by the displayed formulas. These equations specify the required locations through their column span.

For an exact arranged witness keep $z=0$ at the four donor sites outside $\{-8,-6,-2,6\}$ and use

$$
\begin{aligned}
z_{-6}&=-d_{-4}-d_{-6}, & z_6&=-d_4-d_6,\\
z_{-2}&=d_{-4}+d_4-d_2-d_{-2}, & z_{-8}&=-d_{-4}-d_4-d_8-d_{-8}.
\end{aligned}
$$

In this witness let $q_-=d_{-4}$, $q_+=d_4$, $p_+=d_2-d_4$, $t_+=d_8+d_4$, $p_-=-p_+$ and $t_-=-t_+$. The current launch ports at distances $1,3,5,7,9$ on side $\sigma$ are $(p_\sigma,q_\sigma,0,-q_\sigma,t_\sigma)$. Take $a$ zero everywhere else. In the previous launch slice $Aa-c$, the only donor entries are the four displayed lag cells. The even non-donor entries at $\pm10$ are $t_\pm$, and all other even non-donor entries vanish. At odd sites the previous slice is the negative of the two installed current stock patterns weighted by $k_-$ and $k_+$. This enumerates the supplied load dependence throughout both slices and keeps the stocks independently variable. In particular, four counts the donor lag cells and leaves the eight supplied current port entries and two supplied non-donor lag entries explicit. The port identities with $p_-+p_+=t_-+t_+=0$ give $Hy=0$, and the update produces the fixed $c$. Thus all six ordered reference pairs on their declared sites are preserved.

## Fixed-geometry controls

For the fixed-zero lag controls, use $y=d$ in the port formulas with $x_{\sigma,5}=a_0=0$ and all off-port fields zero. This always loads the specified $c$ in the one update. The table lists all failures of the six scoring cuts for these fields. Each listed field changes from 1 to 0 by the row formula. Whenever the blank control is matched with a fixed donor lag, the same load differences force the respective first failed rows upon imposing the earlier scoring constraints. All contrasts hold at fixed stock values.

| Load with fixed-zero lag | First failed field | Other failed fields |
| --- | --- | --- |
| Blank | None | None |
| Only $d_{-6}=1$ | Site $-5$, cut 3 current | Site $-5$, cut 4 previous and site 0, cut 8 current |
| Only $d_6=1$ | Site $5$, cut 3 current | Site $5$, cut 4 previous and site 0, cut 8 current |
| Only $d_{-8}=1$ | Site 0, cut 10 current | None |

The inner loads violate one contact equation each. The outer load passes both contacts and violates the outer target equation. The arranged backward reference $M^{-1}(0,c)=(-c,0)$ also passes every cut for the full support. It preloads $z_i=-d_i$ at all eight donor sites and supplies the negative stock pattern in its previous slice. The blank load agrees with that arranged reference. The four-cell witness keeps the same reference records with a different supplied launch state.

## Physical sourcing decision

The reviewed shared-ring and donor calibration evidence supplies arranged fields. It leaves the first native witness missing. A source for the tested launch must supply donor lag satisfying $Hz=-Hd$ together with the incident fields on every eligible load. The arranged witness specifies one such assignment and its remaining supplies. An earlier native preparation producing them and common loading across physically independent arms remain open. The obstruction addresses fixed lag in this single update with blank current donor sites at launch. Other preparation horizons and geometries remain open. [Reviewed sourcing stop](COMMON-F3-INTERFACE-NEXT-RESULT.md#physical-scope-and-stop) · [Donor evidence](BORN-SELECTION-NEXT-RESULT.md#physical-scope-and-stop)

Independent arm selection and physical joint readout remain untested at this stop. A later sourced comparison needs the same joint eight-donor law conditional on setting, accessible prior record and readiness, with separate matched target attempts. It needs a physically selectable arm and an accessible timing event that gives both retained residues in one calibration attempt, with access preserved under either read. A complete record distinguishes genuine zero from load refusal, unreadiness, missed or lost reads, delivery failures and stops, and includes accessible lag and arm side fields. The masses of these branches are undetermined. Physical selection of the law or Born exponent requires separate evidence. R-SEL remains conditional on D1, including locality, deadlines and setting independence. [Common loading and readout requirements](NATIVE-COMMON-LOADING-NEXT-PLAN.md#physical-matching-arm-choice-and-readout) · [R-SEL D1](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/reconstruction/regime-selection-914-20261205/01-R-SEL-RESULT.md#L45)
