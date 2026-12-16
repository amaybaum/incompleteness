# When a first write uses a carrier needed later

**Author evidence · 16 December 2026 · Conditional paper result with a Lean counting bound.** [Scope](SCOPE.md) · [Proof and replay](BOUND.md) · [Circuit](CIRCUIT.md) · [Access and controls](CHECKS.md)

**Goal link (§A.47).** For [#914 row 20][issue] and [#1723][use], can the interaction that acquires a record prevent any one recovery from keeping both later measurements available, even when the original holder keeps the answer?

**Yes, in this network.** For a booked binary write with perfect first service, the best common guarantee on the later act is **15/16 on every input**. No encoding or common lottery reaches 99% on every input. Either measurement works exactly with advance notice after the same write. Returning the early carrier soon enough restores exact common service while the holder keeps its record. Opening a third late slot also works with the original slow return.

**Armed vacancy fails.** With the same two appointments, removing just the incident signal causes a false first act at 24 and a false later act at 112 in the live circuit. One valid input already uses an empty early slot. No perfect live first service on this interface can also guarantee silence on that vacancy. The guarantees below concern nominal bookings. [No request and late delivery](CHECKS.md#no-request-delay-and-armed-vacancy) are separate controls.

## How the first departure limits later service

The two-unit source holds three independent bits $x,u_0,u_1$ in one occupied position among eight plus a fixed spare. The receiver must acquire $x$ from one binary departure. On each tape that forces an occupied departure for one of the two labels. Before the return, the remaining unit can encode three messages in two slots. Those messages include silence. At fixed cell values $v_0,v_1$, the four source pairs at that label require four different patterns of action across the two possible later requests. At least one request must fail, even with all timely information pooled. The [general bound](BOUND.md#what-the-task-distinguishes) also allows early words that carry more than the first label.

In the [working circuit](CIRCUIT.md#s-sends-a-message-and-prepares-both-options), four independent fair program bits choose the early polarity $o$, the masks $m_0,m_1$ and a rail $r$. Write $e=x\oplus o$ and $y_j=u_j\oplus m_j$. The later choice $q$ is formed at 72–74 by two isolated controls after the last source departure at 64. One request encounters cell $q$ at 80. Its reply brings the previously unread value $v_q$ to the receiver at 96.

With a spare, both masked bits arrive. Without it, only $y=11$ changes, dropping bit $r$. Thus the single act at 112 differs from $x\oplus u_q\oplus v_q$ precisely on

$$
e=1,\qquad y=11,\qquad q=r .
$$

For each fixed source, cell pair and steering pair this fixes one of the sixteen tapes. Conversely on each tape it identifies one failed source and address combination out of sixteen at fixed cells. This attains the [upper bound](BOUND.md#two-units-and-the-last-useful-departure). The wrong act counts. No failed, unavailable, late or repeated response is discarded. H remains readable at cuts 20–128 and is physically read again at 127 even on the failed row.

## Matched comparisons

All arms reserve the [same equipment](CIRCUIT.md#fixed-equipment). Exact means every nominal start and tape for the service specified. Only one address is requested per run.

| Service | What changes | Finding |
|---|---|---|
| First alone | Park the second appointment and request. Assign no late bins. | Fresh write, first act at 24, retention and reread exact. No late act. |
| Later alone | Disconnect the early contact and use fixed neutral polarity. | The spare stays at S. Exact $u_q\oplus v_q$ for either choice. |
| Advance notice, each address | A local pin at S first acts at 41. Send just the announced masked bit in its own bin. | Exact on the announced address with either early symbol. Physical request and cell times unchanged. The other component defaults to its mask. |
| Live, one common recovery | No advance pin. One return travels from 24 to 65. | Fresh first service exact. Best minimum late accuracy $15/16$. |
| Paid diversion | An earlier copy drives H. The full live transmission drives the dummy. | Same deficit and attainable accuracy. At fixed $x$ the paid input adds no source-pair information. |
| Paid bypass | Keep the paid copy and leave the early departure empty. | Exact. On the formerly occupied branch the spare stays available to fill the second bin. |
| Live, faster return | The same early occupancy reaches S at 40. | Exact with the original encoder. The return replenishes the spare before use. |
| Live, extra route | Enable one additional departure at 64. Route $11$ by its position on that line alone. | Exact with the slow return. A single unit now has four placements including absence. |

On every arm the two candidate units go to the selected pair W and the dummy pair M, one to each. Bypass explicitly changes the early traffic and its return. Paid replacement changes the initial correlation, so it earns no fresh acquisition credit. Diversion keeps the loss despite supplying the bit. The two live remedies preserve both fresh acquisition and continuous holding. Together the controls isolate a cost of timely outward transport in this class. They give no intrinsic price of knowing $x$ or retaining it.

## What the result establishes

* **Acquisition and use.** The [valid swaps](CHECKS.md#valid-changes-suppression-and-bypasses) show that H sets the actuator polarity and that the selected cell and comparison drive the final act. Both $x$ and the selected cell value are acquired in sequence. The missing operand on a bad row is reliable access to $u_q$. A faithful late comparison has already failed there. This gives no general limit on combining two answers once both required answers have been acquired.
* **Histories.** At constant receiver records, one later contact can expose a hidden cell difference. After contact the unused cell still holds its bit but has no remaining route. [Accessible histories](CHECKS.md#which-histories-remain-distinguishable) can also agree when an external correctness score differs.
* **Evidence.** [Transport.lean](Transport.lean) proves the local balance implication and the error count for distinct response patterns. The physical boundary, gates, timings, coupling and controls are analytical. The [replay and scope](BOUND.md#kernel-scope-and-replay) identify what independent review must check. A faulty route or unmatched load would leave its dependent feasibility or attribution claim open under [#914][issue].
* **Assumptions.** The [foundation ledger][main] leaves total state space open. This derivation uses finite cuts and a binary crossing alphabet. It needs no recurrence, inverse or microscopic linearity. Loss can only tighten the stock inequality absent a new channel. The circuit even merges histories. Local stock, finite travel time, reliable clock, prepared inputs, isolation and charged contacts are additional model assumptions. They enable explicit mathematical controls. Their independent physical origin, implementation work, reset and empirical support remain unresolved. The [first source gap][source] requires a common forward preparation and an independently justified map to observer operations. Natural formation is separate.
* **Limit.** Ordinary classical transport produces the restriction. Transfer to rounded Q, a quantum incompatibility, Born weights and Feynman amplitude addition, composition and action phases are all unestablished here. The [OI-superset objective][goal] still requires independent physical grounds, coverage and agreement with performed experiments within uncertainty. The 99% threshold is a design tolerance. Physical measurement sourcing remains **NOT PASSED**. P-C unresolved. F2-B deferred. No premise adoption, scientific acceptance or preservation decision.

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[use]: https://github.com/amaybaum/incompleteness/issues/1723#issuecomment-7688625361
[main]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/papers/Main.md#L740-L750
[source]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/pair-operation-source.md#L164-L178
[goal]: https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-6891338304
