# OBS-NATIVE — Four-tick acquisition, hold and use

The fixed update acquires and holds the externally prepared bit and gives the held field coefficient one in the scheduled consumer update. The replay exclusion fails. The consumer already has a copy at tick two, and its subsequent update uses that copy among the terms that cancel outside the held route. These results certify a conditional native transfer and a held-field contribution. The stronger replay-free interface remains unqualified. Physical measurement sourcing is **NOT PASSED**. [Pinned Lane B](https://github.com/amaybaum/incompleteness/blob/159b6fa71ec0316b3c452591584d36e39968239a/verification/programmes/oi-qm/reconstruction/hobs-accessibility-wave-914-20261201/PLAN.md#L29-L39) · [Execution decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7326208663)

## Fixed update and matched preparations

Write \(u_x(t)\) and \(v_x(t)\) for the two fields at site \(x\) after \(t\) updates. Main §3.2 gives \(u'_x=\sum_{z\sim x}u_z+v_x\) and \(v'_x=u_x\) over \(\mathbb F_2\). With the declared one-dimensional neighbors, the update is
\[
u_x(t+1)=u_{x-1}(t)+u_{x+1}(t)+v_x(t),\qquad
v_x(t+1)=u_x(t).
\]
All sums below are in \(\mathbb F_2\). The source is site \(0\), the receiver is site \(1\), and the consumer is site \(2\). Compare \(b=0\) and \(b=1\) at \(u_0(0)\) with the same zero preparation for all other initial fields in the relevant finite cones. The site labels and tick deadlines are identical in the two arms. In particular both fields of the receiver and consumer are blank at tick zero. The rightmost possible initial dependence for the latest consumer value is \(2+4=6\). The source exterior therefore needs no whole-lattice preparation for the stated comparison. [Published update](https://github.com/amaybaum/incompleteness/blob/2e463c434cabd5eff5a01ceb9587f44c85f4d98c/papers/Main.md#L296-L306) · [Causal-cone basis](https://github.com/amaybaum/incompleteness/blob/2e463c434cabd5eff5a01ceb9587f44c85f4d98c/papers/Main.md#L366-L374)

## Hand trace and route accounting

Let \(T\) act on site-indexed fields by \((Tu)_x=u_{x-1}+u_{x+1}\), and let \(I\) be the identity. For the component contributed by the initial source bit, the \(u\) field is obtained by applying \(I,T,T^2+I,T^3,T^4+T^2+I\) at ticks zero through four to the pulse at site zero. These follow by substituting \(v(t)=u(t-1)\) into the next \(u\) update, using \(v(0)=0\) for that component and cancelling pairs over \(\mathbb F_2\). The sites where the coefficient of \(b\) equals one are as follows. The table describes the source contribution. At the named read and route coordinates, the stipulated cone blanks make it the actual value.

| Tick | \(u\) sites carrying \(b\) | \(v\) sites carrying \(b\) |
| --- | --- | --- |
| 0 | \(0\) | none |
| 1 | \(-1,1\) | \(0\) |
| 2 | \(-2,0,2\) | \(-1,1\) |
| 3 | \(-3,-1,1,3\) | \(-2,0,2\) |
| 4 | \(-4,-2,0,2,4\) | \(-3,-1,1,3\) |

The scheduled acquisition and hold are \(u_1(1)=b\) and \(v_1(2)=u_1(1)=b\). The consumer already has \(u_2(2)=b\) from the pulse at \(u_1(1)\), while the current receiver field is \(u_1(2)=0\). The final update has the exact expression
\[
\begin{aligned}
u_2(4)
 &= u_1(3)+u_3(3)+v_2(3)\\
 &= \bigl(u_0(2)+u_2(2)+v_1(2)\bigr)
  + \bigl(u_2(2)+u_4(2)+v_3(2)\bigr)+u_2(2)\\
 &= v_1(2)+u_0(2)+u_2(2)+u_4(2)+v_3(2).
\end{aligned}
\]
The held leg goes through \(u_1(3)\). The reentry leg \(u_0(2)\) receives \(u_{-1}(1)\), \(u_1(1)\) and \(v_0(1)\), three copies with sum \(b\), and reaches the target through \(u_1(3)\). The early consumer leg \(u_2(2)\) reaches the target three ways, through \(u_1(3)\), \(u_3(3)\) and the direct local carry \(v_2(3)=u_2(2)\). The three copies reduce to one \(b\). The two remaining terms \(u_4(2)\) and \(v_3(2)\) are zero on the fixed preparation. This accounts for all terms in the two-step expression. The non-held contributions sum to \(b+b=0\) on these inputs, leaving the scheduled output \(u_2(4)=b\).

This identifies genuine dependence on \(v_1(2)\) in the native update expression. The cancellation depends on the matched input support. A replay-only explanation of the net output would omit the cancellation. The earlier consumer value still participates in the update, and the two prepared arms make \(v_1(2)\), \(u_0(2)\) and \(u_2(2)\) covary. Those arms supply no independent variation of the held field with the competing copies fixed. The coefficient and the net contribution on this support therefore establish a narrower result than counterfactually isolated attribution under an available operation.

## Controls, first unmet condition and sourcing

For the whole-source negative control, set \(u_0(0)=0\) and put the alternative bit in \(u_7(0)\). The update, receiver, consumer, cone blanks and deadlines are the same. Site seven is outside the relevant cones, so \(u_1(1)=v_1(2)=u_2(4)=0\) in both control arms. This passes the reach control and disables all routes from the original source. Independent variation of the held field remains outside this control.

The first unmet model qualification is replay exclusion. The initial receiver and consumer are blank and the addresses and timing carry no alternative label. The earlier consumer copy \(u_2(2)=b\) is created during the native evolution and fed back through \(v_2(3)\). Its availability to the later model update defeats the absence-of-copy condition even though the net non-held contribution cancels. The bounded paper test stops with this exact four-tick record.

The readiness blank and choice of \(b\) are externally specified. A native physical producer for the common ready state and two available inputs is the first missing physical obligation. The ticks specify model timing, and \(u_2(4)\) is the predeclared candidate output label. Physical clocking and an independent executing read and recording process with declared resolution remain unsourced. The two deterministic coordinate values provide no admitted physical attempt law. An unavailable or ambiguous read belongs in the failure bin under the plan, with no success rate inferred from the coordinate trace. Repeated operation would additionally require a sourced return to readiness that accounts for prior records and residual resources. The paper result leaves that separate requirement open and retains the classical-memory, replay and reversible-kick controls and QX-4a block. [Earlier access controls](https://github.com/amaybaum/incompleteness/blob/2e463c434cabd5eff5a01ceb9587f44c85f4d98c/verification/programmes/oi-qm/reconstruction/o-acc-native-record-20261117/O-ACC.md#L330-L349) · [Native source boundary](https://github.com/amaybaum/incompleteness/blob/2e463c434cabd5eff5a01ceb9587f44c85f4d98c/verification/programmes/oi-qm/reconstruction/native-apparatus-source-20261113/ASSESSMENT.md#L65-L82)
