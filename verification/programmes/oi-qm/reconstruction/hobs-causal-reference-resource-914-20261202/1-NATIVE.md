# OBS-NATIVE — Matched site histories in the compact ring

One common background gives acquisition, one-tick hold, all-arm equality of the full two-site pre-use state history and matched local operands for the intended handoff. It works for both assignments of source and mask to sites 3 and 4 and for every \(L\geq 13\). The first unresolved gate for the full protocol is whether a separate pre-use record includes the controller's selected interaction. If that selection is readable, it reveals the active source bit for every common background in the pinned class. The result is a witness for the listed state records and **INCONCLUSIVE** for the full admitted-record and replay gate. [Exact plan](https://github.com/amaybaum/incompleteness/blob/3dd5ebf2a2f23a61a230e410fd737b02b9defd60/verification/programmes/oi-qm/reconstruction/hobs-causal-reference-resource-914-20261202/PLAN.md#L17-L45) · [Owner execution authority](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7336927076)

## Scope and update

The question under #914 serves O-ACC/O-REC and O-INS by testing whether the compact handoff can acquire, hold and use a source bit with complete matched consumer histories and native replay exclusion. The predecessor's supplied background produced a mask mismatch at consumer tick three and at controller tick one in the two-site projection. The current test varies the common background symbolically within the fixed geometry and schedule. [Predecessor's first failed gate](https://github.com/amaybaum/incompleteness/blob/f56f86a5a8aa9fff6371dc497895ab080f4ec488/verification/programmes/oi-qm/reconstruction/hobs-native-access-memory-914-20261202/1-NATIVE.md#L61-L71)

Write \(a_i=u_i(0)\), \(d_i=v_i(0)\), \(U_i=u_i(1)\), \(T_i=u_i(2)\) and \(Z_i=u_i(3)\). Set \(x=a_3\), \(y=a_4\), and \(A=x\lor y=m\lor b\), where \((x,y)\) is either \((m,b)\) or \((b,m)\). All four pairs occur in each assignment. Every other \(a_i,d_i\) is common across the four arms. The same conditional binary \(G_{\mathrm{SM}}\) rule applies throughout. Indices in the consumer's four-tick cone \([-4,8]\) are distinct modulo \(L\). The equations are

\[
\begin{aligned}
U_i &= a_{i-1}\oplus(a_{i+1}\lor a_{i+2})\oplus d_i,\\
T_i &= U_{i-1}\oplus(U_{i+1}\lor U_{i+2})\oplus a_i,\\
Z_i &= T_{i-1}\oplus(T_{i+1}\lor T_{i+2})\oplus U_i,
& v_i(t+1)&=u_i(t).
\end{aligned}
\]

At \(i\), the rule selects \(i+1\) when its current bit is one and \(i+2\) otherwise. Its selected bit is the Boolean OR in these equations. A record of the selected index would be a different observable from the selected value. The calculation is conditional on the existing E-SDC model branch. [SM §3.1](https://github.com/amaybaum/incompleteness/blob/c60fa0020978cd50e1eb453775728ac3df60f769/papers/SM.md#L102-L112) · [Binary form and two-site projection](https://github.com/amaybaum/incompleteness/blob/c60fa0020978cd50e1eb453775728ac3df60f769/verification/programmes/oi-qm/reconstruction/native-apparatus-source-20261113/ASSESSMENT.md#L20-L40)

## Symbolic solution of the local constraints

For any common background let \(C=a_1\oplus d_2\). The acquisition and hold are \(U_2=v_2(2)=C\oplus A\), giving a source contrast at \(m=0\) and a common value at \(m=1\).

In the consumer's tick-two equation, \(U_{-1}\) and \(a_0\) are common, so matching \(T_0\) requires \(U_1\lor U_2\) to be common. At \(x=0\), \(U_1\) is independent of \(y\) and \(U_2\) takes both values as \(y\) varies. This forces \(U_1=1\) at \(x=0\) and \(U_1\lor U_2=1\) in all arms. In the same way, matching the transmission operand \(T_1\) requires \(U_2\lor U_3\) to be common. At \(y=0\), \(U_3\) is independent of \(x\) and \(U_2\) takes both values as \(x\) varies. This forces \(U_3=1\) at \(y=0\) and \(U_2\lor U_3=1\) in all arms.

Choose the constant branch \(U_1=U_3=1\), realized with \(a_2=a_5=1\), \(d_1=a_0\) and \(d_3=1\). The tick-two receiver bit is then \(T_2=1\oplus 1\oplus a_2=1\). The exposure constraint reduces to \(Z_1=T_0\), so \(T_0=0\) suffices. Since \(U_1\lor U_2=1\), this takes \(U_{-1}=1\oplus a_0\).

To match the individual operands \(T_3,T_4\), choose \(U_4=x\), \(U_5=1\oplus y\), and \(U_6=0\). They give

\[
\begin{aligned}
T_3&=C\oplus (x\lor y)\oplus\bigl(x\lor(1\oplus y)\bigr)\oplus x=C\oplus 1,\\
T_4&=1\oplus(1\oplus y)\oplus y=0 .
\end{aligned}
\]

For \(x=0\) the two OR terms in \(T_3\) are complementary. For \(x=1\) they are both one and the last \(x\) supplies the one. Set \(a_0=a_1=d_2=0\), so \(C=0\) and the equation for \(T_0=0\) requires \(U_{-1}=1\). With \(a_{-1}=0\) and \(d_0=1\), \(U_0=0\) and \(T_1=1\). The complete background in each arm has the following common ones.

\[
 a_2=a_5=1,\qquad d_{-1}=d_0=d_3=d_4=d_5=d_6=1 .
\]

The only other possibly nonzero fields are \(a_3=x\) and \(a_4=y\). The background assignments and all remaining zeros are the same for each arm. In particular \(d_{-1}=1\) supplies \(U_{-1}=1\), \(d_4=1\) cancels the contribution of \(a_5=1\) in \(U_4\), and \(d_5=d_6=1\) supply \(U_5=1\oplus y\) and \(U_6=0\).

## Complete listed pre-use histories

The hand substitutions below use only the fields needed in the pinned constraints. Previous fields at each tick copy the preceding current fields.

| Site \(i\) | \(U_i\) | \(T_i\) | \(Z_i\) used in the pre-use check |
| --- | --- | --- | --- |
| \(-3\) | 0 | | |
| \(-2\) | 0 | 1 | |
| \(-1\) | 1 | 1 | |
| \(0\) | 0 | 0 | 0 |
| \(1\) | 1 | 1 | 0 |
| \(2\) | \(A\) | 1 | |
| \(3\) | 1 | 1 | |
| \(4\) | \(x\) | 0 | |
| \(5\) | \(1\oplus y\) | | |
| \(6\) | 0 | | |

For the left side of the pre-use check, \(T_{-2}=0\oplus(1\lor 0)\oplus 0=1\) and \(T_{-1}=0\oplus(0\lor 1)\oplus 0=1\). The consumer update gives \(Z_0=T_{-1}\oplus(T_1\lor T_2)\oplus U_0=1\oplus 1\oplus 0=0\). At the controller, \(Z_1=0\oplus(1\lor 1)\oplus 1=0\).

| Site | \((u_i,v_i)\) at tick zero | Tick one | Tick two | Tick three |
| --- | --- | --- | --- | --- |
| Consumer \(0\) | \((0,1)\) | \((0,0)\) | \((0,0)\) | \((0,0)\) |
| Controller \(1\) | \((0,0)\) | \((1,0)\) | \((1,1)\) | \((0,1)\) |

Each row holds in all four arms for both placements. Each listed bit and the joint history agree, so every function of the complete listed history agrees as well. The consumer's selected right neighbor over the three pre-use updates is site 2, then site 1, then site 1, in every arm. Its matched left operands and local previous fields also follow from the table and initial background.

## First unresolved gate

The controller's tick-one to tick-two update selects site 2 when \(U_2=1\) and site 3 when \(U_2=0\). In this background it always receives value one, since \(U_3=1\). The other two pre-use updates of the controller select site 2 in every arm, using \(a_2=T_2=1\). The middle choice follows \(A\), even though the two-site state history is fixed. The exterior also carries differing coordinates \(U_2=A\), \(U_4=x\), and \(U_5=1\oplus y\), transferred into \(v_2(2),v_4(2),v_5(2)\) by the hold rule. The equations for \(T_3\) and \(T_4\) above track how those exterior differences cancel in the transmission operands. A separate read could distinguish the arms without leaving a difference in those operands. [Predecessor's analogous selection distinction](https://github.com/amaybaum/incompleteness/blob/f56f86a5a8aa9fff6371dc497895ab080f4ec488/verification/programmes/oi-qm/reconstruction/hobs-native-access-memory-914-20261202/1-NATIVE.md#L61-L67)

For any common background in this geometry, the indicator of selecting site 2 in the controller's tick-one to tick-two update is \(U_2=C\oplus A\). Within the active \(m=0\) arms it is \(C\oplus b\), so an earlier record of the selection distinguishes the source alternatives. Its admission would defeat all-arm matching and replay exclusion for every allowed background, in either placement. This implication uses a separately reachable record of the selected index. The fixed update gives no qualified operation that reads or logs that index as a separate pre-use record. Whether such a record or another reachable exterior record belongs to the complete physical history is the first unresolved qualification. [Access and executing records](https://github.com/amaybaum/incompleteness/blob/c60fa0020978cd50e1eb453775728ac3df60f769/verification/programmes/oi-qm/reconstruction/native-apparatus-source-20261113/ASSESSMENT.md#L63-L84)

## Conditional feasibility of the remaining local equations

The same symbolic solution gives the local operands for transmission and use. The non-held transmission operands are \(T_1=1\), \(T_3=1\) and \(T_4=0\) in every arm. The resulting transmission value is

\[
u_2(3)=1\oplus(1\lor 0)\oplus v_2(2)=A .
\]

At the proposed use, the left operand is \(Z_{-1}=T_{-2}\oplus(T_0\lor T_1)\oplus U_{-1}=1\oplus 1\oplus 1=1\), the previous operand is \(v_0(3)=T_0=0\), and the common selector \(Z_1=0\) exposes \(Z_2=A\). It follows that

\[
u_0(4)=1\oplus(0\lor A)\oplus 0=1\oplus A .
\]

The local outcome contrasts the two \(b\) values at \(m=0\) and is zero in both arms at \(m=1\). Its source-dependent update operand follows the held value \(v_2(2)\) through \(u_2(3)\). The other use operands and the upstream transmission operands are fixed across the comparison. These equations establish compatibility of the necessary local constraints. Full replay exclusion and downstream operational attribution stop at the unresolved pre-use side-record boundary.

## Physical status

The witness depends on the supplied common ready fields, placements and time indices. The first physical sourcing obligation remains matched production of that ready state with both source alternatives and both mask choices. Physical timing, native read and outcome recording, reachable side records, failures and renewal remain open. The present result is within the pinned compact binary ring and observation schedule. H-OBS remains a research question. Physical measurement sourcing is **NOT PASSED**, OBS-EMPIRICAL is closed as **INCONCLUSIVE**, and QX-4a remains blocked. The classical-memory, replay and reversible-kick controls still apply. [Physical admission](https://github.com/amaybaum/incompleteness/blob/c60fa0020978cd50e1eb453775728ac3df60f769/verification/programmes/oi-qm/reconstruction/native-apparatus-source-20261113/ASSESSMENT.md#L63-L84)
