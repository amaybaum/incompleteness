# Lane B — Conditional readiness and return under the native binary update

**Goal link (§A.47).** Under #914, test one specified reversible OI update for a finite receiver-ready window, one reuse with a retained record, and subsequent recovery of a displaced bit. The paper result establishes all three for the supplied directed profiles and the stated ideal read interface. Physical sourcing remains **NOT PASSED**. [Owner scope](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7345415754) · [Exact accepted plan](https://github.com/amaybaum/incompleteness/blob/43ebde2f8a14b05ba69e072e5ab926eae4e2cae4/verification/programmes/oi-qm/reconstruction/reversible-readiness-914-20261202/B-NATIVE-PREPARATION.md#L1)

## One common reversible transport

Use the \(L_2\) update on \(\mathbb Z_{24}\times\mathbb Z_4\times\mathbb Z_4\). Write the state at tick \(t\) in previous/current order \((u_{t-1},u_t)\). The six-neighbor XOR followed by XOR with the previous value gives \(u_{t+1}\). Recovering \(u_{t-1}(x)\) by XOR of \(u_{t+1}(x)\) with the same six current neighbors inverts the update on the full two-slice state. On transversely uniform slices the four transverse contributions cancel in pairs. The next slice stays uniform transversely and obeys the longitudinal recurrence

\[
u_{t+1}(j)=u_t(j-1)\oplus u_t(j+1)\oplus u_{t-1}(j).
\]

The supplied profile \(a\) has entries \(h,b_1,b_2\) at \(0,-5,-10\), respectively, and zero elsewhere. Both values of each bit are eligible. The initial slices are \(u_{-1}(j)=a_{j+1}\) and \(u_0(j)=a_j\). If \(u_t(j)=a_{j-t}\) and \(u_{t-1}(j)=a_{j-t+1}\), the second neighbor term cancels the previous-slice term, leaving \(a_{j-t-1}\) at tick \(t+1\). Thus the same autonomous map transports all profiles, without selecting a map based on \(h\). Transverse uniformity, directional pairing and the two preloaded probes are preparation conditions. [Main §3.2](https://github.com/amaybaum/incompleteness/blob/2626fc622aac7079ec09d0aa121968767dc81bb6/papers/Main.md#L296-L306) · [Rule classification](https://github.com/amaybaum/incompleteness/blob/2626fc622aac7079ec09d0aa121968767dc81bb6/verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md#L103-L133)

The table gives the two planes carrying each profile entry, in previous/current order with positions taken modulo 24. The old bit is the current receiver value at tick zero. By tick 2 it occupies two planes outside the receiver. The full field retains every profile bit on each slice, for example \(h=u_t(t,0,0)\). The inverse recovers the entire supplied profile and its pairing.

| Tick | Old bit \(h\) | First probe \(b_1\) | Second probe \(b_2\) |
| --- | --- | --- | --- |
| 0 | \((-1,0)\) | \((-6,-5)\) | \((-11,-10)\) |
| 2 | \((1,2)\) | \((-4,-3)\) | \((-9,-8)\) |
| 7 | \((6,7)\) | \((1,2)\) | \((-4,-3)\) |

## Complete records in the finite ready window

At the origin the projected pair is

\[
\bigl(u_{t-1}(0),u_t(0)\bigr)=(a_{1-t},a_{-t}).
\]

For ticks 2 through 11 neither address is 0 modulo 24. At fixed probe bits both receiver slices therefore agree across the two \(h\) arms on every tick of the window. The pair at ticks 2 and 7 is \((0,0)\). The current read at tick 5 gives \(b_1\), and at tick 10 it gives \(b_2\). A scheduled current read at either tick distinguishes the two values of its probe under the same receiver interface.

The common ideal menu allows either or both slices in a single request per tick, with ten read slots and adaptive idling or stopping. The mathematical comparison supplies a matched clock, record stock, nondisturbing projections and matched accessible preparation and side records. For a deterministic policy, equal prefixes at fixed probes give the same next action. If it reads, the receiver projection agrees on the selected fields. An idle or stop produces the same corresponding record. Appending time, request, flags and status to each matched prefix preserves equality by induction. A randomized policy has the same transcript law by using the same policy randomness across the matched arms. The ideal read supplies zero failures for admitted requests. A physical comparison would need to qualify the attempt law including unavailable preparations, read failures and any accessible side fields. An accessible retained copy of the tick-zero receiver value would already distinguish the arms and defeat the matched-history premise. [Accepted record menu](https://github.com/amaybaum/incompleteness/blob/43ebde2f8a14b05ba69e072e5ab926eae4e2cae4/verification/programmes/oi-qm/reconstruction/reversible-readiness-914-20261202/B-NATIVE-PREPARATION.md#L13-L19)

For the specified reuse, retain the tick-5 record of \(b_1\). The receiver pair at tick 7 is ready for the tick-10 read. Each occupied first-record prefix matches across the \(h\) arms at fixed probes, so the same argument gives equality of the remaining continuation laws. At this cut the first probe is also still in the surrounding field. The two scheduled inputs are both preloaded. Further use would need a supply for subsequent inputs and an account of clearing or extending the recorder.

At each ready cut, fixing the probes and the matched accessible prefix leaves two distinct full states, with one common receiver pair and two distinct surrounding configurations. The fixture realizes the required packing of those two \(h\) alternatives into the ready class under one map. This counts retained configurations across the complete boundary. Readable distinctions under the admitted menu are fewer. [Lane A boundary and capacity criterion](https://github.com/amaybaum/incompleteness/blob/43ebde2f8a14b05ba69e072e5ab926eae4e2cae4/verification/programmes/oi-qm/reconstruction/reversible-readiness-914-20261202/A-READINESS-THEOREM.md#L5-L19)

## Phase and deadline controls

For the first control, set the old bit's previous-slice entry at \(j=-1\) to zero in both arms while retaining the current \(h\) at \(j=0\). The transverse two-arm difference \(\delta_t\) has \(\delta_{-1}=0\) and a single longitudinal nonzero entry at \(j=0\) in \(\delta_0\). At tick 1 its only nonzero entries are at \(j=\pm1\). The tick-2 current receiver difference is \(1\oplus1\oplus1=1\). The tick-2 current read therefore separates the arms when this pairing condition is removed.

For the second control, restore the directed pairing and admit a current read at tick 24 at the same origin. Then \(u_{24}(0)=a_{-24}=h\). A policy can wait and make that one read within the read-slot budget of the extended menu. The finite-window equivalence depends on both the paired preparation and the read deadline. [Earlier return and contact scope](https://github.com/amaybaum/incompleteness/blob/acddcf6f990cc3e0e0b2bbe78c1a18d007412bd1/verification/programmes/oi-qm/reconstruction/hobs-readiness-self-reference-914-20261202/4-RETURN-SOURCE.md#L13-L25)

The first open physical prerequisite is a common preparation process for the transversely uniform paired slices and probe alternatives. Thomsen et al. supply independently observed launch and return timing in optical pump–probe reflectivity from a film. Their optical apparatus leaves the binary phase preparation, matched response interface and its physical clock, records and readout to separate qualification. The paper result supplies no physical renewal process. Conditional refresh and purification retain their admission requirements. [Thomsen et al., Fig. 4, p. 4133](https://harvest.aps.org/v2/journals/articles/10.1103/PhysRevB.34.4129/fulltext#page=5) · [Prior conditional refresh and purification scope](https://github.com/amaybaum/incompleteness/blob/5beb9ac22c2abf08d2e72263f138cb9941163eed/verification/programmes/oi-qm/reconstruction/hobs-operational-purification-914-20261202/SYNTHESIS.md#L13-L29)
