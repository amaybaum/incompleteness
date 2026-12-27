# OBS-NATIVE — Acquisition and hold pass, pre-use history matching fails

The pinned ring acquires and holds \(m\lor b\). At the consumer, the complete site-zero pre-use history is \(((0,0),(0,0),(1,0),(m,1))\). The ordinary records fail to match across all four preparations at tick three. The controller at site one also distinguishes the mask at tick one whenever the admitted read includes that site. This is a mask-dependent mismatch in the planned comparison. The transmission, use and final contrast criteria remain unevaluated at the ordered stop. Physical measurement sourcing remains **NOT PASSED**. [Pinned Lane 1 plan](https://github.com/amaybaum/incompleteness/blob/f1553900b7276a689c05cd4b343ed201ef9110aa/verification/programmes/oi-qm/reconstruction/hobs-native-access-memory-914-20261202/PLAN.md#L13-L23) · [Owner execution authority](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7335247064)

## Pinned rule and complete preparations

Write \(u_i(t)\) for the current field and \(v_i(t)\) for the previous field at site \(i\). In the binary \(G_{\mathrm{SM}}\) ring of length 16, the whole-ring update is
\[
 u_i(t+1)=u_{i-1}(t)\oplus\bigl(u_{i+1}(t)\lor u_{i+2}(t)\bigr)\oplus v_i(t),
 \qquad v_i(t+1)=u_i(t).
\]
SM §3.1 selects \(i+1\) if its current field is one and \(i+2\) otherwise. For a binary field the selected value is the OR of those two fields. Addition and subtraction modulo two give XOR. This is the existing state-dependent example on the conditional E-SDC branch outside the affine A5 case. The same update acts on every site in every arm. The one-step read offsets are contained in \([-1,2]\). The site-zero four-tick cone lies in \([-4,8]\), with distinct representatives modulo 16. The local dependence uses the finite read sets of the stated map. [SM §3.1](https://github.com/amaybaum/incompleteness/blob/c60fa0020978cd50e1eb453775728ac3df60f769/papers/SM.md#L102-L112) · [Binary form and its standing](https://github.com/amaybaum/incompleteness/blob/c60fa0020978cd50e1eb453775728ac3df60f769/verification/programmes/oi-qm/reconstruction/native-apparatus-source-20261113/ASSESSMENT.md#L20-L40) · [Main §3.3](https://github.com/amaybaum/incompleteness/blob/2e463c434cabd5eff5a01ceb9587f44c85f4d98c/papers/Main.md#L366-L374)

Use source site 4, receiver site 2 and consumer site 0. The preparations set \(u_4(0)=b\), \(u_3(0)=m\), and \(u_5(0)=v_1(0)=v_4(0)=v_6(0)=1\), with every other field initially zero. The fixed guard bits, mask and input choices are supplied initial values. In particular the consumer starts at \((u_0,v_0)=(0,0)\). The source alternatives are \(b=0,1\) at each \(m\). Both mask conditions use the same rule and tick indices. [Exact preparation](https://github.com/amaybaum/incompleteness/blob/f1553900b7276a689c05cd4b343ed201ef9110aa/verification/programmes/oi-qm/reconstruction/hobs-native-access-memory-914-20261202/PLAN.md#L17)

## Hand trace in decision order

For the first update at the receiver,
\[
 u_2(1)=0\oplus(m\lor b)\oplus0=m\lor b,\qquad
 v_2(2)=u_2(1).
\]
With \(m=0\), both fields carry \(b\). With \(m=1\), both are one for either source arm. The mask is the other OR input at acquisition, and the held field is the previous-slice coordinate produced by the next ring update. This meets the acquisition and retention criterion in all four arms. On the active arms the source-dependent held value follows from the native dynamics starting from the supplied preparation.

For the rest of the evaluated gate let \(A=m\lor b\) and \(\bar m=1\oplus m\). In arm order \((b,m)=(0,0),(1,0),(0,1),(1,1)\), the vectors for \(0,1,b,m,\bar m,A\) are \(0000,1111,0101,0011,1100,0111\), respectively. The following table gives the operands and result needed by the acquisition and pre-use history checks. The operand columns use the tick just before the stated output tick. Previous fields follow directly from \(v_i(t+1)=u_i(t)\).

| Output tick | Site \(i\) | \(u_{i-1}\) | \(u_{i+1}\) | \(u_{i+2}\) | \(v_i\) | New \(u_i\) |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | \(-2\) | \(0\) | \(0\) | \(0\) | \(0\) | \(0\) |
| 1 | \(-1\) | \(0\) | \(0\) | \(0\) | \(0\) | \(0\) |
| 1 | \(0\) | \(0\) | \(0\) | \(0\) | \(0\) | \(0\) |
| 1 | \(1\) | \(0\) | \(0\) | \(m\) | \(1\) | \(\bar m\) |
| 1 | \(2\) | \(0\) | \(m\) | \(b\) | \(0\) | \(A\) |
| 1 | \(3\) | \(0\) | \(b\) | \(1\) | \(0\) | \(1\) |
| 1 | \(4\) | \(m\) | \(1\) | \(0\) | \(1\) | \(m\) |
| 1 | \(5\) | \(b\) | \(0\) | \(0\) | \(0\) | \(b\) |
| 2 | \(-1\) | \(0\) | \(0\) | \(\bar m\) | \(0\) | \(\bar m\) |
| 2 | \(0\) | \(0\) | \(\bar m\) | \(A\) | \(0\) | \(1\) |
| 2 | \(1\) | \(0\) | \(A\) | \(1\) | \(0\) | \(1\) |
| 2 | \(2\) | \(\bar m\) | \(1\) | \(m\) | \(0\) | \(m\) |
| 2 | \(3\) | \(A\) | \(m\) | \(b\) | \(m\) | \(m\) |
| 3 | \(0\) | \(\bar m\) | \(1\) | \(m\) | \(0\) | \(m\) |
| 3 | \(1\) | \(1\) | \(m\) | \(m\) | \(\bar m\) | \(0\) |

At consumer tick two, \(\bar m\lor A=1\) in every arm, so the right-channel value gives the same consumer output. At tick three the right-channel value is again one. The leaf that changes the output is the left operand \(u_{-1}(2)=\bar m\), inherited through site one's tick-one controller value. Thus
\[
 u_0(3)=u_{-1}(2)\oplus \bigl(u_1(2)\lor u_2(2)\bigr)\oplus v_0(2)
 =\bar m\oplus1=m,\qquad v_0(3)=u_0(2)=1.
\]
For site one, \(u_1(3)=1\oplus m\oplus\bar m=0\) and \(v_1(3)=1\).

The complete pre-use histories below order the pair at each site as \((u_i,v_i)\) and list ticks zero, one, two and three. A two-site history uses both columns jointly at each tick.

| \(b\) | \(m\) | \(u_2(1)\) | \(v_2(2)\) | Site-zero consumer history | Site-one controller history |
| --- | --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | \(((0,0),(0,0),(1,0),(0,1))\) | \(((0,1),(1,0),(1,1),(0,1))\) |
| 1 | 0 | 1 | 1 | \(((0,0),(0,0),(1,0),(0,1))\) | \(((0,1),(1,0),(1,1),(0,1))\) |
| 0 | 1 | 1 | 1 | \(((0,0),(0,0),(1,0),(1,1))\) | \(((0,1),(0,0),(1,0),(0,1))\) |
| 1 | 1 | 1 | 1 | \(((0,0),(0,0),(1,0),(1,1))\) | \(((0,1),(0,0),(1,0),(0,1))\) |

## First failed gate

The required all-arm match fails within the consumer alone. Site zero carries \(m\) at tick three through the native path \(u_1(1)\to u_{-1}(2)\to u_0(3)\). This precedes the planned consumer use at tick four. The earlier two-site projection includes site one alongside site zero. Admitting that projection already distinguishes the control at tick one through \(u_1(1)=\bar m\), which is also carried into \(v_1(2)\). Within the actual update to \(u_0(2)\), the right neighbor is site one for \(m=0\) and site two for \(m=1\). Each selected value is one. Any separate record of the selected route requires a qualified read or interaction of its own. [Earlier two-site projection and physical access boundary](https://github.com/amaybaum/incompleteness/blob/c60fa0020978cd50e1eb453775728ac3df60f769/verification/programmes/oi-qm/reconstruction/native-apparatus-source-20261113/ASSESSMENT.md#L20-L40)

At each fixed \(m\), the two \(b\) arms have identical listed pre-use histories at both sites. The observed mismatch is the preparation mask. A source copy exists elsewhere in the trace, for example \(u_5(1)=b\). Its existence is a microscopic fact. Any separate availability of that field to a consumer read needs an admitted interaction. The listed consumer and controller histories give no earlier \(b\)-copy witness within those histories. Their mask dependence suffices to stop the planned replay-exclusion comparison at the matching criterion. A negative result for this pinned comparison leaves other preparations and architectures open.

The exact derivation stops at pre-use matching. The planned matched non-held operands at transmission, the output \(u_2(3)\) of that transmission, the use at \(u_0(4)\) and its final contrast remain unevaluated. Values already established for the pre-use comparison, such as \(u_1(2)=1\) and \(u_1(3)=0\), carry only their stated history role in this report. The planned causal attribution therefore remains unqualified. [Ordered gates and stop](https://github.com/amaybaum/incompleteness/blob/f1553900b7276a689c05cd4b343ed201ef9110aa/verification/programmes/oi-qm/reconstruction/hobs-native-access-memory-914-20261202/PLAN.md#L19-L23)

## Physical admission

The first physical source obligation is the matched joint production of the ready apparatus state, the two available source alternatives, and the two mask choices. The four tuples specify what a producer would have to prepare. Tick indices specify the model evolution. Coordinate values and the table of histories specify an analyst's record. A physical account requires sourced timing, executing read and outcome recording, failure accounting, and renewal before the corresponding claims can be qualified. Main's observation definition distinguishes the observer cut from the full carrier, so the presence of a bit somewhere in the ring alone supplies no read at the consumer. [Main observer definition](https://github.com/amaybaum/incompleteness/blob/2e463c434cabd5eff5a01ceb9587f44c85f4d98c/papers/Main.md#L40-L48) · [Physical source boundary](https://github.com/amaybaum/incompleteness/blob/c60fa0020978cd50e1eb453775728ac3df60f769/verification/programmes/oi-qm/reconstruction/native-apparatus-source-20261113/ASSESSMENT.md#L63-L84)

H-OBS remains a research question. Physical measurement sourcing is **NOT PASSED**, and QX-4a remains blocked. The classical-memory, replay and reversible-kick controls carry from the approved scope. [Approved plan and guardrails](https://github.com/amaybaum/incompleteness/pull/1718)
