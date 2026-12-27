# A delayed spare and a retained first record on one Q-CON ring

**Positive in the accepted reference interface.** On the arranged length-16 ring over $\mathbb F_3$, one common two-slice trajectory supplies the first acquisition, its retention through cut four and the spare's readiness at cut three. At cut four the spare acquires the sum of the two targets. The specified decoder recovers the second target by using the retained first record. The single spare pattern is $w=e^p_6+e^c_5$. This is a paper result under the accepted plan at SHA-256 `5549b8fd041f0a23d866d0823d1ad1c218877e4257a079996e3244f28b083057`. Independent result review is pending. Physical measurement sourcing remains **NOT PASSED**. [Accepted plan](PHYSICAL-MEASUREMENT-NEXT-PLAN.md) · [Independent plan review](PHYSICAL-MEASUREMENT-NEXT-PLAN-REVIEW.md)

## Four updates and the fixed input check

Write $(p,c)=(u_{-1},u_0)$, so $M^t(p,c)=(u_{t-1},u_t)$. For the periodic shift $(Ef)_j=f_{j+1}$, the accepted adjacency map is $A=E+E^{-1}$. Set $Q_{-1}=0$ and $Q_0=I$. The recurrence $Q_t=AQ_{t-1}-Q_{t-2}$ gives $u_t=Q_tc-Q_{t-1}p$ for $0\le t\le4$, with

$$
\begin{aligned}
Q_1&=E^{-1}+E,\\
Q_2&=E^{-2}+I+E^2,\\
Q_3&=E^{-3}+E^{-1}+E+E^3,\\
Q_4&=E^{-4}+E^{-2}+I+E^2+E^4.
\end{aligned}
$$

These follow by multiplying the preceding shift sum by $E^{-1}+E$ and subtracting the sum two steps earlier. The shifts within each row are distinct modulo 16. All values are in $\mathbb F_3$. [Pinned Q-CON recurrence](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/reconstruction/qcon-1794-20261206/RESULT.md#L79-L103)

For the $a$ column, the current field at $R=0$ takes values $0,0,1,0,1$ at cuts zero through four. For the $b$ column the distance from 10 to 0 is six, so its field there is zero through cut four. The $h$ column is the pair $e^p_0+e^c_{15}$. Its current field is a left-moving unit pulse at $15-t$, since the lag term cancels the right-going contribution in each step. It contributes zero at $R$ through cut four. At $S=6$ the $a$ and $b$ currents first contribute at cut four, each with coefficient one. The $h$ pulse stays outside $S$ over these cuts. The fixed-input coefficients at every required cut are therefore

| Required projection | $e^c_2$ | $e^c_{10}$ | $e^p_0+e^c_{15}$ |
| --- | --- | --- | --- |
| $P_R M$ | $(0,0)$ | $(0,0)$ | $(0,0)$ |
| $P_R M^2$ | $(0,1)$ | $(0,0)$ | $(0,0)$ |
| $dP_R M^t$ for $t=2,3,4$ | $1,1,1$ | $0,0,0$ | $0,0,0$ |
| $P_S M^3$ | $(0,0)$ | $(0,0)$ | $(0,0)$ |
| $P_S M^4$ | $(0,1)$ | $(0,1)$ | $(0,0)$ |

Each row agrees with the planned target, so the fixed-input check permits the spare-stock test.

## Stock constraint and witness

Write $w^p_j=x_j$ and $w^c_j=y_j$ at sites 4 through 8, with all other stock entries zero. At site 0 its contribution vanishes through cut three. At cut four its pair is $(0,y_4)$ because $Q_4$ reaches site 4 and $Q_3$ reaches none of this stock. Its contribution at site 6 to the current field at cuts two, three and four, respectively, is $B,C,B$, where

$$
B=y_4+y_6+y_8-x_5-x_7,
\qquad
C=y_5+y_7-x_4-x_6-x_8.
$$

Thus all the planned zero-stock contributions reduce to $Dw=(y_4,B,C)=0$. The initial spare pair is $P_Sw=(x_6,y_6)$. The rank of $D$ is three. In any linear relation among its rows, the coefficients of $x_5$ and $y_5$ isolate $B$ and $C$, after which $y_4$ isolates the remaining row. The same coefficient check after adjoining $x_6,y_6$ leaves those two new rows independent as well, giving rank five. The spare projection can therefore be nonzero on the kernel of $D$.

Take $x_6=y_5=1$ with the other eight stock coefficients zero. This gives $B=C=y_4=0$ and $P_Sw=(1,0)$. The stock's current field is a left-moving unit pulse at $5-t$ under the same recurrence. In the combined arrangement the full current field on the four-tick horizon, including the initial current slot, is

$$
u_t=aQ_t\delta_2+bQ_t\delta_{10}+h\delta_{15-t}+k\delta_{5-t},
\qquad 0\le t\le4,
$$

where $\delta_j$ is the unit field at site $j$ modulo 16 and $u_{-1}=h\delta_0+k\delta_6$. This exhibits the forward fields under one common update on the whole supplied Cartesian support.

## Reference fields and controls

| Scored cut | Site 0 pair | Site 6 pair |
| --- | --- | --- |
| 1 | $(0,0)$ | Outside the scoring interface |
| 2 | $(0,a)$ | Outside the scoring interface |
| 3 | $(a,0)$ | $(0,0)$ |
| 4 | $(0,a)$ | $(0,a+b)$ |

The fixed site 0 decoder $d(r_p,r_c)=r_p+r_c$ yields $a$ on cuts two through four. At cut four the current slot at site 6 minus that same decoded value yields $b$. These statements hold for every $a,b,h,k$ in the supplied support.

1. With $b=k=0$, cut two at site 0 gives the Q4 first acquisition on the announced geometry. The same decoder keeps its value through cut four. [Q4 construction](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/reconstruction/qcon-1794-20261206/RESULT.md#L203-L224)
2. At fixed $a,h,k$, changing $b$ leaves the first record unchanged and changes the spare's current value at cut four by the same amount. At fixed $b,h,k$, changing $a$ changes both the first record and the mixed spare value by the same amount. Their difference still gives $b$.
3. The blank-spare control $w=0$ gives $P_S X=(0,0)$ on the initial support and fails the required nonconstant initial pair. Its later zero readiness and mixed final value follow from the fixed-input check. For the witness, $P_S X=(k,0)$ varies initially, and its cut-three pair is zero for all $k$, including zero. The blank control remains a failed initial-preparation test. Every support point of the witness satisfies all its required rows without conditioning.

The hand calculation covers one ring, the four authorized ticks and the ten-coordinate stock family. The stocks and initial target fields are arranged inputs. The reference interface specifies access to the listed local fields, and the decoders establish distinguishability on that interface. A physical reader that acquires both final pairs, a setting selected after the first acquisition, selection of a preparation law and natural formation of the arrangement remain separate sourcing obligations. [Observer assessment](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7540644546)
