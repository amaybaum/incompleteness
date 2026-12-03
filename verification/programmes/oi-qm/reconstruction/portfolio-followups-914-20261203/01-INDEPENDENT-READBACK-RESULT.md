# Does the tick-29 destination read independently retrieve the held bit?

The register receives the source bit and holds it through tick 27 in the inactive-pad controls. The two matched histories required to isolate its contribution to the tick-29 read cannot exist on this interface. One native update fixes the held bit as the parity of three coordinates that the accepted plan requires to match. [Accepted plan](https://github.com/amaybaum/incompleteness/blob/7dd3f957fc63e3a3251ffaecc41753ba4aadafed/verification/programmes/oi-qm/reconstruction/portfolio-followups-914-20261203/01-INDEPENDENT-READBACK-PLAN.md#L3) · [Earlier write, retention and readback evidence](https://github.com/amaybaum/incompleteness/blob/57dbb7447dc7f5a6cf1ebe49c5bc1cb27802a73c/verification/programmes/oi-qm/reconstruction/portfolio-plan-review-914-20261203/01-READBACK-RESULT.md#L21)

## Incompatible matching conditions

Write the two slices as \(S_t(j)=(u_t(j),v_t(j))\), with plane labels modulo 24 and uniform transverse profiles. The rule is
\[
u_{t+1}(j)=u_t(j-1)\oplus u_t(j+1)\oplus v_t(j),\qquad v_{t+1}(j)=u_t(j).
\]
Let \(m=v_{27}(2)=u_{26}(2)\) denote the held register coordinate. Applying the first equation at the destination and substituting the lag identities gives
\[
u_{27}(3)=u_{26}(2)\oplus u_{26}(4)\oplus v_{26}(3)
         =m\oplus v_{27}(4)\oplus u_{25}(3).
\]
The designated arms must agree on \(u_{25}(3)\), part of the earlier destination record, and on both \(u_{27}(3)\) and \(v_{27}(4)\), two individually matched nuisance inputs. Consequently they agree on \(m\). This contradicts the required opposite values, for every admitted pad profile. This is an inconsistent subsystem of the single linear feasibility test. It also exhibits which physical signals obstruct isolation.

## Four complete conditional transcripts

Let \(b\) be the incident bit and \(a\) the independently chosen pad setting. Write \(p_j,q_j\) for the single proposed active profile on the two initial slices, supported on planes \(-3,-2,-1,4,5,6,7\). The four arms use the same rule and profile, starting at \(u_0=b\delta_0+ap,\ v_0=aq\). All additions in the transcript are modulo two. For the two inactive arms set \(a=0\). For the crossed source-zero and source-one active arms set \(a=1\), \(b=0,1\), respectively.

For the plane shift \(T\), let \(K_k=\sum_{r=0}^k T^{k-2r}\) and \(K_{-1}=0\). Iterating the update gives \(u_k=K_k u_0+K_{k-1}v_0\). Opposite copies of shifts cancel on the 24-cycle: \(K_{23}=0,\ K_{22}=K_{24}=I\). Thus both slices return exactly at tick 24. The next five local updates yield the transcript below. To display each physical coordinate for a general profile put
\[
\begin{aligned}
P&=p_4,&D&=p_5+q_4,&L&=p_4+p_6+q_5,\\
E&=p_{-1}+p_5+p_7+q_4+q_6,&G&=p_{-2}+p_4+q_{-1},&
J&=q_7,\quad H=G+L+P,\quad F=H+J .
\end{aligned}
\]

| Quantity in each arm \((b,a)\) | Values in time or contact order |
| --- | --- |
| Returning \(u_{24}(0)\), presented \(u_{25}(1)\) | \(b,b\) |
| Ready \(S_{25}(2)\), write \(u_{26}(2)\), hold \(v_{27}(2)\) | \((0,0),m,m\), with \(m=b+aP\) |
| Nuisance inputs \(u_{27}(1),u_{27}(3),u_{27}(5),v_{27}(4)\) | \(b+aG,\ b+aL,\ a(L+J),\ aL\) |
| Destination current \(u_t(3)\), ticks 24–29 | \(0,\ aP,\ aD,\ b+aL,\ aE,\ b+aF\) |
| Raw final parents \(u_{28}(2),u_{28}(4),v_{28}(3)\) | \(b+aH,\ b+a(L+J),\ b+aL\) |
| Final destination read \(u_{29}(3)\) | \(b+aF\) |

At tick 24 the destination state is \((0,0)\). Each later full destination state pairs the tabulated current with the previous current. The donor states \(S_t(2)\) at ticks 26–29 are
\[
(m,0),\quad(a(p_{-1}+D),m),\quad(b+aH,a(p_{-1}+D)),\quad
(a(E+p_{-3}+q_{-2}),b+aH).
\]
The inactive source-zero arm is blank throughout. For inactive source one, the nuisance tuple is \((1,1,0,0)\), the destination currents at ticks 25–29 are \((0,0,1,0,1)\), and all three raw final parents equal one. Thus a correct final destination value coexists with earlier alternative routes. In the active arms the write is wrong precisely for \(aP=1\), the lag retains whatever was written, and the final read is wrong precisely for \(aF=1\). The pad can itself write a one with \(b=0\). In every arm the parity \(u_{27}(3)\oplus v_{27}(4)=b\) exposes a compulsory alternative-route difference across the designated pair. The ledger of internal coordinates is a mathematical trace. An observer who wished to measure those two coordinates separately would need a physical contact.

## Preparation and operational scope

The fixture uses \(24\times4\times4=384\) sites and two binary coordinates per site. The proposed pad covers 112 sites with 14 transverse-uniform profile entries on the two slices. Implementing it would require both separated pad contacts, their common selector and its distribution, in addition to the source setting and clock. The cited fixture provides the propagation rule and recorded two-arm sensitivity control. It supplies no upstream operation that generates that coordinated pad. Even granting every profile at the initial cut, the matching conditions above fail. No independently prepared matched trial or native refusal rate can be assigned. The table keeps all four conditional arms, wrong writes and final reads included, without a distribution over them.

The scope of the obstruction is this pad, fixed register and destination, specified alternative contacts and tick-29 deadline. An independent read from a held record in another admitted arrangement remains open. This result concerns basic observer realizability. Physical measurement sourcing remains **NOT PASSED**.

[Execution decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7390266353)
