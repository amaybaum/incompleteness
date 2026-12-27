# A joint donor calibration for the two-read probability law

**Result.** Agreement of every proper-subset donor marginal allows a total-variation difference of up to \(27/64\) between the two ideal target record laws. This bound is sharp on the specified binary input space. The fixed full-support controls differ by \(27/128\). The ideal joint observation of the two tick-3 contacts determines the target law under a common donor preparation across matched calibration and target runs. The physical assessment stops at the common loading source across the two arms. **Physical measurement sourcing remains NOT PASSED.** [Accepted plan](BORN-SELECTION-NEXT-PLAN.md) · [Independent plan review](BORN-SELECTION-NEXT-PLAN-REVIEW.md)

The owner authorized the paper-only execution under §A.51 at the accepted plan SHA-256 `89cd1777dbfa11f86c4ccadfc01b62837dee1d210761e09cea88cbf41497858e`. The calculation uses the pinned coefficient-one two-slice wave on the length-32 ring over \(\mathbb F_3\). Fix the archived seed and shell increment at \(b=\delta=0\). The two ideal snapshots at the target holder are \(R(s)=((0,s),(0,s))\), with \(s=\sum_j D_j\bmod 3\) and the sum over the eight declared binary loads. The preserved readback identity gives this map. Its injectivity makes total variation on the ideal record words equal to total variation on \(s\). [Pinned apparatus](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/born/load-contraction-1059-20261208/PLAN.md#L11) · [Preserved recurrence and snapshots](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/born/load-contraction-1059-20261208/RESULT.md#L13)

## The missing marginal information

Write \(\chi(d)=(-1)^{|d|}\), where \(|d|=\sum_j d_j\) as an integer. If two laws \(\mu,\nu\) agree on every proper-subset marginal, their difference \(\Delta(d)\) changes sign on flipping any one coordinate. Indeed, the marginal over the other seven is the sum of the two masses in that coordinate. Consequently \(\Delta(d)=c\chi(d)\), with \(c=\Delta(0)\). Conversely, summing \(c\chi\) over any missing bit gives zero. Each parity class has 128 elements, so \(128|c|=\operatorname{TV}(\mu,\nu)\leq 1\).

Group the binomial counts by the load sum modulo three.

| Residue \(s\) | Possible integer sums | Number of even-parity loads | Number of odd-parity loads | Sum of \(\chi\) |
| --- | --- | ---: | ---: | ---: |
| 0 | 0, 3, 6 | \(1+28=29\) | 56 | \(-27\) |
| 1 | 1, 4, 7 | 70 | \(8+8=16\) | 54 |
| 2 | 2, 5, 8 | \(28+1=29\) | 56 | \(-27\) |

Thus the signed output difference is \(c(-27,54,-27)\), and the ideal two-read distance is \(54|c|\leq 27/64\). Uniform laws on the even and odd parity classes attain the bound. When any coordinate is left unspecified, flipping that coordinate pairs the two parity classes at each fixed value of the other coordinates. The attaining laws therefore have identical proper-subset marginals.

For the fixed controls, the uniform independent reference has masses \(1/256\) on each load and the two correlated laws have masses \((1\pm\chi(d)/2)/256\). Their masses are strictly positive. Each has the same proper-subset marginals as the uniform independent reference. Grouping by residue gives the following ideal laws in order \((0,1,2)\).

| Control | Residue law |
| --- | --- |
| Uniform independent | \((85,86,85)/256\) |
| Plus sign | \((143,226,143)/512\) |
| Minus sign | \((197,118,197)/512\) |

The plus and minus laws have distance \(27/128\). Thus even the full-support comparisons exhibit exact ideal distinctions that every proper-subset marginal misses. The parity-class laws used for sharpness and the fixed full-support controls are supplied mathematical comparisons. The earlier decay estimate used independence, and the earlier shared-load control addressed sufficiency of one-site marginals. [Archived comparison and hypotheses](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/born/load-contraction-1059-20261208/RESULT.md#L31)

## The single-site calibration menu

Through tick 7 the complete ideal holder history at a fixed site \(j\) depends on initial fields in the ball of radius 7 about \(j\). This covers both slots at each observation because the earlier slot has a smaller cone. The diameter of the ball is at most 14 in graph distance. The donors at \(-8,+8\) have distance 16 on this ring. At least one of those donors is absent from the ball for every allowed single-site word.

With the setting and ancillary data fixed, any word under the proper-subset support restriction is a function of the corresponding marginal, so its law agrees between the plus and minus controls. This holds setting by setting for a menu of separate eligible attempts. Accessible readiness, failures and other donor-dependent fields must fit in a common proper subset for the statement about the **complete** word to apply. A same-attempt joint record can have a larger total support. The tick-7 deadline is task-relative. The use of R-SEL remains conditional on the assumptions in D1, including locality for the dependency bound and the stated independence qualification for the initial setting. [R-SEL D1](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/reconstruction/regime-selection-914-20261205/01-R-SEL-RESULT.md#L45)

## One ideal joint calibration

At tick 3 the archived recurrence reads four initial current entries at offsets \(-3,-1,1,3\) from the contact when the previous slice is blank in its cone. Both contact cones lie in the archived blank-previous-slice domain. At \(-5\) those entries are the four negative-index donors, and at \(+5\) they are the four positive-index donors. The two current values are therefore

\[
C_L=D_{-8}+D_{-6}+D_{-4}+D_{-2},\qquad
C_R=D_{2}+D_{4}+D_{6}+D_{8}\quad(\bmod 3).
\]

Applying addition modulo three to the joint law of \((C_L,C_R)\) gives the law of \(S\) and hence the ideal law of \(R(S)\). For each individual contact the comparison laws have the same four-donor marginal. The four independent fair bits in that marginal give the trit law \((5,5,6)/16\) under both comparison laws. The joint contact laws differ since their sums differ. The joint word uses no target snapshot. Calibration and target runs are separate. The conditional inference needs the same donor law at the declared setting, prior record and readiness across those runs. [Pinned finite-cone response](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/born/load-contraction-1059-20261208/RESULT.md#L13)

## Physical scope and stop

The first unsupported link is a single native preparation procedure that supplies a common eight-donor joint law on the calibration and target arms, conditional on the declared setting, prior record and readiness, with the arm choice physically separated from the loader's input state. The preserved ring result supplies the response to arranged loads and a separate single-holder comparison. The pressure-release assessment stops at preload sourcing in its own setup. Neither supplies the needed common loading and choice on this ring. The native inquiry ends at that link. Same-update paired contact readiness, contact compatibility, the calibration clock and joint retention remain open for a physical record. [Archived loading and holder assessment](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/born/load-contraction-1059-20261208/RESULT.md#L7) · [Preload source stop](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/born/physical-law-selection-1059-20261201/RESULT.md#L17)

A full physical record must distinguish a genuine zero from a missed or lost contact and carry load refusals, unreadiness, stops and accessible side records. Those branches have unassigned masses here. The ideal calibration conclusion applies on its declared contact and loading hypotheses. Extension to actual attempts needs the joint record or independently supported error accounting on the full attempt law. The physical process selecting a law across eligible loadings, and the selection of the quadratic exponent, remain open. [Complete-attempt convention](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/born/load-contraction-1059-20261208/RESULT.md#L57)

Evidence is a paper derivation on the one pinned ring and the one calibration geometry within the accepted 90-minute cap. The archived response and controls retain their established evidence levels. No physical premise is adopted.
