# Physical limits of operational information

**Goal link (§A.47).** For OI–QM reconstruction under #914, determine whether native causal reach and independently screened joint preparations justify a bound on the information carried across one observer boundary. [Accountable Issue](https://github.com/amaybaum/incompleteness/issues/914)

The specified ring support has four microscopic states with one common current receiver value. The two alternative ideal read schedules assign four distinct response signatures. Matching the individual marginals of the reference and the previous-slice bit leaves the tick-three record contrast sensitive to their joint law. Physical measurement sourcing remains **NOT PASSED**. [Exact plan](https://github.com/amaybaum/incompleteness/blob/4575169c4cec99fcf44be70fe7b9ce4c99c879f3/verification/programmes/oi-qm/reconstruction/hobs-operational-sufficiency-914-20261202/PLAN.md#L82-L100) · [Execution authority](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7338865093)

## Two read ages on the declared ring support

Take site indices modulo 13 and use the binary second-order update

\[
u_i(t+1)=u_{i-1}(t)\oplus\bigl(u_{i+1}(t)\lor u_{i+2}(t)\bigr)\oplus v_i(t),
\qquad v_i(t+1)=u_i(t).
\]

At tick two fix \(v_1(2)=1\), set \(u_1(2)=r\) and \(v_0(2)=p\), and set every remaining field to zero. In particular \(u_0(2)=0\) throughout the support. Write \(B=(r,p)\). The two schedules each request one one-bit contact at site 0, at tick \(j=3\) or at tick \(j=4\), on separate attempts. Both use the common deadline after tick four. The ideal read returns \(u_0(j)\) and leaves the plant update as declared. [Binary rule and field-specific cone](https://github.com/amaybaum/incompleteness/blob/81c97febd6cff6045f4ac946123821da3b5008bf/verification/programmes/oi-qm/reconstruction/hobs-causal-reference-resource-914-20261202/3-RESOURCE.md#L11-L26)

The update for the first contact uses \(u_{-1}(2),u_1(2),u_2(2),v_0(2)\). The neighbor guard reads \(r\), with the other right operand fixed at zero, so \(u_0(3)=0\oplus(r\lor 0)\oplus p=r\oplus p\).

For the second schedule, pull the one-step read set of \(u_0(4)\) back through the four relevant tick-three fields. Each row gives the possible operands before using the fixed support. The site offsets \(-2,\ldots,4\) are distinct modulo 13.

| Tick-three field | Tick-two operands | Value on the support |
| --- | --- | --- |
| \(u_{-1}(3)\) | \(u_{-2}(2),u_0(2),u_1(2),v_{-1}(2)\) | \(0\oplus(0\lor r)\oplus0=r\) |
| \(u_1(3)\) | \(u_0(2),u_2(2),u_3(2),v_1(2)\) | \(0\oplus(0\lor0)\oplus1=1\) |
| \(u_2(3)\) | \(u_1(2),u_3(2),u_4(2),v_2(2)\) | \(r\oplus(0\lor0)\oplus0=r\) |
| \(v_0(3)\) | \(u_0(2)\) | \(0\) |

The fixed value \(u_1(3)=1\) makes the final right term one, independent of \(u_2(3)\). Hence \(u_0(4)=r\oplus(1\lor r)\oplus0=1\oplus r\). The term \(v_0(2)=p\) reaches tick three, while the previous-slice operand for the late read is the fixed \(v_0(3)=0\). Both scheduled responses factor through \(B\) on the declared support.

## Joint preparations and response classes

In the fresh context \(r,p,b\) are independent fair bits. In the retained context \(r,b\) are independent fair bits and \(p=r\oplus b\). Thus \(r\) and \(p\) are individually fair in every arm of either context. Within each fresh arm all four values of \(B\) have mass \(1/4\). The retained arm \(b=0\) assigns mass \(1/2\) to each of \((0,0),(1,1)\). The retained arm \(b=1\) assigns mass \(1/2\) to each of \((0,1),(1,0)\). Averaging over the fair \(b\) gives the same uniform joint law of \(B\) in both contexts. The contrast test compares the laws conditional on \(b\). [Earlier fresh and retained comparison](https://github.com/amaybaum/incompleteness/blob/81c97febd6cff6045f4ac946123821da3b5008bf/verification/programmes/oi-qm/reconstruction/hobs-causal-reference-resource-914-20261202/2-ACCESS.md#L46-L73)

| Cut value \((r,p)\) | Answer if tick three is requested | Answer if tick four is requested |
| --- | --- | --- |
| \((0,0)\) | 0 | 1 |
| \((0,1)\) | 1 | 1 |
| \((1,0)\) | 1 | 0 |
| \((1,1)\) | 0 | 0 |

These are four distinct pairs of answers to alternative schedules. The pairs are two tests of point preparations, each using its own attempt. For example, the tick-four answer specifies \(r\), and given \(r\) the tick-three answer specifies \(p\). The visible receiver state at the cut takes one value. The specified full microscopic support, counting ring fields, has four values, since the remaining fields are fixed. Each value has a native predecessor by the inverse of the update, which first recovers \(u_i(t)=v_i(t+1)\) and then recovers \(v_i(t)\) from \(u_i(t+1)\) and the recovered \(u\) slice. The mathematical predecessor establishes reachability under the unrestricted ring map. Physical reachability from the common ready preparation is a separate evidence obligation. [Earlier inverse and preparation qualification](https://github.com/amaybaum/incompleteness/blob/81c97febd6cff6045f4ac946123821da3b5008bf/verification/programmes/oi-qm/reconstruction/hobs-causal-reference-resource-914-20261202/3-RESOURCE.md#L20-L26)

With the ideal contact, each pair determines the two schedule-specific record laws for its point preparation. Thus this menu yields exactly four pointwise response classes across the support, and either fixed schedule has two possible bit values. In the fresh case \(r\oplus p\) is fair in both arms. In the retained case it is \(b\), giving disjoint arm records at tick three. The tick-four bit is fair in both arms of both contexts. Total variation between the two arms is therefore \(0\) at both read ages in the fresh context, and \(1\) at tick three and \(0\) at tick four in the retained context.

## Complete records and the first physical stop

In the ideal model each intended attempt has the declared schedule, fixed readiness and deadline, and a valid recorded bit from its one selected contact. Partial and failed outcome bins have zero mass. For each \(j\), the complete specified model record given \(B=\beta\) is the same deterministic record in every occupied arm and context, with bit \(u_0(j)=f_j(\beta)\) from the trace. In particular, the fresh arm and the retained arm occupying the same \(\beta\) give identical conditional records for that schedule. This verifies the common boundary law within the ideal comparison and accounts for every intended attempt.

Physical qualification stops first at independently establishing that the matched preparations are reachable with a common ready state, that either schedule can be selected as declared, and that the native contact supplies its specified bit within the budget and with its disturbance accounted for. Conditional screening of the complete accessible record would then require a common law at fixed \(B\) and schedule, including the joint effects of clocks, earlier exports, retained copies, returning reference and control feeds, side records, and ready, partial and failed outcomes. A dependence outside \(B\) that changes this law defeats the proposed boundary. Matching separate feed marginals leaves the conditional joint law open. [Observer and coupled preparation](https://github.com/amaybaum/incompleteness/blob/d353d5e25b9051a453104a38de7927a50ed0d779/papers/Main.md#L40-L54) · [Causal cone and screening](https://github.com/amaybaum/incompleteness/blob/d353d5e25b9051a453104a38de7927a50ed0d779/papers/Main.md#L366-L383)

Finite visible resolution and the native read sets constrain the display and the plant dependencies. A physical four-class count would require qualification of the reachable support, conditional record law and separating contacts. The four-class count here concerns two alternative schedules on four specified point preparations, with one bit per attempt. A bound on the late-selector task or general physical memory capacity would require its own complete record boundary and separately justified screening. The comparison is classical. H-OBS remains a research question. Physical measurement sourcing remains **NOT PASSED**. OBS-EMPIRICAL is closed as **INCONCLUSIVE**, and QX-4a remains blocked. [Scope of the earlier ceiling](https://github.com/amaybaum/incompleteness/blob/81c97febd6cff6045f4ac946123821da3b5008bf/verification/programmes/oi-qm/reconstruction/hobs-causal-reference-resource-914-20261202/3-RESOURCE.md#L28-L41)
