# The same detector threshold can pass each time separately and fail on the two records together

**Goal link (§A.47).** For [#914](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7710101513) with [#1723](https://github.com/amaybaum/incompleteness/issues/1723#issuecomment-7688625361), as an embedded observer changes through its own observations, what necessary restrictions govern which distinctions it can acquire, retain, combine and use together in subsequent physical actions?

[Approved plan](PLAN.md) · [Prior work](ASSESSMENT.md) · [Plan review](PLAN-REVIEW.md) · [Registered tests](TESTS.md) · [Local law fixed before evaluating later records](LAW.md) · [Lean](C.lean) · [Build and evidence](BUILD.md)

**Conditional counterexample.** Use the same pair of detectors twice. A detector that fired quenches and recovers its original threshold in time for either later exposure. A silent detector can lose all its excess drive. Neither receives a new threshold. The second balanced packet then tests the very same readiness that helped select the first response.

At the resolution of the two new edge words, the complete first-only and second-only laws each admit positive normalized quantum effects for every specified phase, wait and continuation. The **probability of writing twice at port 0** in the fair opposite-phase mixtures is $1/4$, $1/2$ and $3/8$. A single quantum device receiving only the prescribed two input modes would have to give the same probability in all three mixtures. Even perfect simulation of each separate record leaves this discrepancy.

A stateful classical model produces the distinction through persistence of detector parameters. It puts a limit on this reconstruction and input description. It supplies no evidence against quantum mechanics in general. No native preparation, event probability law or physical origin of quantum interference has been obtained.

## 1. What has to be represented?

Write $10$ for a new persistent edge at port 0 alone, $01$ for port 1 alone. Keep $00$ and $11$. Let $F$ be the first word and $S$ the next new word. The second-only question concerns the new events, with **all** earlier outcomes summed over. A cumulative counter or a reader that can also inspect $F$ may already expose a history. Such a readout must be tested as a refinement.

**Quantum input supplied for the comparison.** Use the two path basis and $|\psi_\phi\rangle=(|0\rangle+e^{i\phi}|1\rangle)/\sqrt 2$. Let $P_0$ project on the difference mode and $P_1$ on the sum mode. Then $q=(1-\cos\phi)/2$ is the expectation of $P_0$. Each equally weighted opposite pair gives $I/2$. This is a statement about separate preparations. It does not add the amplitudes of members of a mixture.

The incoming path state is the only phase-dependent input to a fixed response. All initial ancillas are common and independent. Memory, conditional evolution and stochastic responses *after* this cut are allowed. Assignment of the later program $z$ (short or long wait, packet or vacancy) is independent of the prior state and concealed through first settlement. With these premises a quantum realization gives positive effects $H^z_{fs}$ with

$$
p(f,s\mid\phi,z)=\langle\psi_\phi|H^z_{fs}|\psi_\phi\rangle,\qquad
\sum_s H^z_{fs}=A_f,\qquad \sum_f A_f=I .
$$

The same rule applies to refined records and their sums. In particular the average of *each* event in every opposite pair must be half its effect's trace. A hidden memory formed inside the device cannot remove this constraint.

**Stronger exact test at the clean edge resolution.** The first responses at $0,\pi$ are deterministic and opposite on two orthogonal states. Positivity of an effect and its complement makes the corresponding zero and one expectations eigenvalues on those states. Thus $A_{10}=P_0$, $A_{01}=P_1$ and the others vanish. Each positive child is bounded by its rank-one parent. Its support lies in the parent's line. Consequently, writing $i=0,1$ for the two first singletons, the complete clean tables have a common effect representation **if and only if**

$$
p(10,s\mid\phi,z)=q\,k^z_{0s},\qquad
p(01,s\mid\phi,z)=(1-q)\,k^z_{1s}
$$

for normalized nonnegative rows $k^z_i$ independent of phase. Sufficiency follows by taking the indicated multiples of $P_i$. The two bright settings fix the rows even when another phase has a zero-probability parent. No division by an empty row is needed. At this level there is no need to prescribe the post-measurement state or impose a fixed update on all input states. Effect feasibility alone does not source a physical instrument. Refinements of a first record must also keep their own earlier sums independent of future commands.

The [previous timed tap][tap] assumed an extra flag and specified all-input maps. The [older recovery tests][recovery] used balanced starts and the [two-wait analysis][order] constrained their subsequent cells. The issue here is whether the existing phase-dependent physical response and recovery already enforce these rows once both separate tables pass.

## 2. One physical rule and its disarmed control

Use [the existing interferometer][optics] with total effective drive $2L$ scaled to one. The first local doses are $q,1-q$. The second packet gives $1/2,1/2$, the vacancy zero. These doses include the supplied square-law transduction. They are distinct from a claim about how much energy a microscopic capture would consume.

Keep one pre-choice law over both positive gaps $g_i$, clocks, histories and local resources. On the finite menu an armed site writes at $g_i\le x_i$, including equality. The **supplied** isolated-site calibration gives $\Pr(g_i\le x)=x$ at tested doses and the opposed first responses give one edge per clean opportunity. In particular $g_i\le1$ almost surely. The same starts under a fresh balanced input yield a unique balanced-ready site $B$ with $g_B\le1/2$. Each site has probability $1/2$ of being $B$. This is a description of the existing stock, with no extra selector or measurement of $B$.

For existence take the [finite interior stock][stock] with the fresh dose cuts and their reflections, including the quarter cuts. Put one representative $u$ strictly inside each interval, of mass equal to the interval length in the scaled units, and use $(g_0,g_1)=(u,1-u)$. Earlier finer calibration cuts may stay. This verifies existence without assuming a continuous law. The argument below uses only the tested agreements where indicated.

**Disarmed control first.** Suppose writers cannot respond again by either deadline. On clean singletons the only nonblank second word is a switch to the previously silent site. If the second-only comparison passes, its effect for a new port 0 edge has zero expectation at the bright port 0 start. Hence it must be a multiple of $P_1$. Similarly the new port 1 effect is a multiple of $P_0$. Each switch has only one possible first parent. Subtraction fixes the blank within that parent ([disarmed_row](C.lean)). These rows obey the stronger test above for each program. This implication needs no specific silent-site leakage constant. It is confined to these edge words and the clean first and holdoff assumptions.

**Restore the previous bias.** Keep the clocks, stock, gain, threshold comparison and silent-site transfer unchanged. Now use [autonomous recovery][return] with completion before the short exposure. This is the ready-at-both endpoint of the admitted writer order. The earlier illustrative recovery *between* the waits is not a measured bound. A fired site discharges excess, quenches, holds off through the first pulse, and returns under local power to its own old gap. The mark survives separately. There is no commanded inter-slot reset or new draw. A site that stayed quiet keeps fraction $r$ of its actual first drive with $0\le r_l\le r_s\le1$ on the same history. For a packet, the local second response is exactly

$$
(x\ge g\ \land\ g\le1/2)
\quad\text{or}\quad
(x<g\ \land\ g\le1/2+r x).
$$

A vacancy cannot create an edge under quiet recovery. These rules use only local past drive and physical state. No remote phase, other detector report, wait label before settlement or preassigned routing address enters the detector.

## 3. Why the separate tests pass and the history fails

**A whole class of residuals.** The second packet always fires site $B$. The only possible extra edge comes from a previously silent site with $g>1/2$ and $g\le 1/2+r x$ ([excess](C.lean)). At the bright settings the other port was dark and the writer has recovered, so the new response is exactly $B$. A second double has zero probability at both bright settings. Any positive effect for a second double must therefore vanish identically. Hence within this recovered class, a necessary condition even for the second-only comparison is zero mass of extra crossings at every tested setting. It is also sufficient at edge resolution. It makes $S$ exactly the balanced-ready singleton for every packet. Testing equality of opposite-pair double averages alone already forces the same absence of extra crossings by nonnegativity.

The [chosen physical law](LAW.md) meets this condition. For the finite stock let $\Delta$ be the smallest positive $g_i-1/2$ on either side. With $0\le r_l\le r_s<\Delta$ a silent site above the cut cannot cross, since $x\le1$ ([same_bit](C.lean)). This is a nonempty regime including positive retention. A sufficiently short local decay time compared with the minimum available wait suffices, subject to the timing and gain controls below. The margin is sufficient only. It is determined by the prepared gap support, without any fit to later records.

For **both waits** the complete separate laws, in order $00,10,01,11$, are

| Question | Masses per original clean opportunity | Effects in the same order |
|---|---|---|
| First, every continuation | $(0,q,1-q,0)$ | $(0,P_0,P_1,0)$ |
| Second, balanced packet | $(0,1/2,1/2,0)$ | $(0,I/2,I/2,0)$ |
| Second, vacancy | $(1,0,0,0)$ | $(I,0,0,0)$ |

Thus both pass across all individual phases. Equal pooled averages alone would have been a weaker test.

**The overlap.** Two writes at port 0 require $g_0\le q$ on the first packet and $g_0\le1/2$ on the next. The two events are nested. Their overlap has probability $\min(q,1/2)$ by fresh calibration at the smaller cut ([repeat_mass](C.lean)). This calculation of **two port 0 bits**, each present even if another site also writes, needs no silent-site law. With the separate passes above these become the exact joint singleton cell.

In fact a conflict needs even less. Suppose a positive mass $b$ is ready at balance. Require only that the dark first port cannot write, that balanced first writers there can repeat on each balanced phase, and that a repeat after a full first dose requires balanced readiness. The bright and dark pair then has average repeat mass at that port at most $b/2$. The balanced pair has average at least $b$. The strict gap follows without the other port or a specified value of $b$ ([pair_conflict](C.lean)). This weaker argument alone does not certify either marginal pass.

**Complete tables.** For the second packet the surviving rows and columns are $10,01$, in that order. All other cells vanish. At either wait the full nonzero block is

$$
T(q)=
\begin{pmatrix}
\min(q,1/2)&(q-1/2)_+\\
(1/2-q)_+&\min(1-q,1/2)
\end{pmatrix}.
$$

Here $a_+=\max(a,0)$. The other cells follow from the first overlap and the two marginals. For a second vacancy, only $(10,00)$ and $(01,00)$ can occur, with masses $q,1-q$. No second success is required to enter either table.

| Phase | $q$ | $10,10$ | $10,01$ | $01,10$ | $01,01$ | Repeat either side |
|---:|---:|---:|---:|---:|---:|---:|
| 0° | 0 | 0 | 0 | 1/2 | 1/2 | 1/2 |
| 180° | 1 | 1/2 | 1/2 | 0 | 0 | 1/2 |
| 90° | 1/2 | 1/2 | 0 | 0 | 1/2 | 1 |
| 270° | 1/2 | 1/2 | 0 | 0 | 1/2 | 1 |
| 60° (held out) | 1/4 | 1/4 | 0 | 1/4 | 1/2 | 3/4 |
| 240° (held out) | 3/4 | 1/2 | 1/4 | 0 | 1/4 | 3/4 |

The first two pairs suffice to reject the joint representation. The last two rows apply the same rule without changing a parameter. Their **first** doses and fresh probabilities were supplied. Only their later and joint responses were held out. For the three mixtures in the table, the total probability of repeating the same side is respectively **1/2, 1, 3/4**. Every separate-time mixture gives the same fair singleton law for the packet comparison.

The physical reason is selection by the first event. At balance, learning which site wrote identifies the site ready at the balanced cut. At a bright setting the first writer is fixed whatever the underlying readiness. These condition different subsets of one preparation. The later local comparison with the old gap exposes the difference. Neither a hidden list of future commands nor an extra path measurement is needed.

## 4. Removal tests and matched comparisons

* **Keep writers disarmed on the same stock.** Under the stated small residuals every repeat becomes silence and every switch survives. Thus both balanced phases now give a second blank with certainty, while the bright pair gives blank mass $1/2$. The separate second test already fails. Section 2 explains what would be forced for any disarmed law that did pass.
* **Remove retained excess.** Draining a silent site with a matched sham, preserving gap, bias, timing and power, leaves this recovered witness intact. The operative memory is the reused readiness. If excess does create a new crossing in the fully recovered class, it creates a double and fails the marginal gate. No assumption about unmeasured silent charge is needed for the one-port overlap once the writer law holds.
* **Replace the entire readiness draw independently.** Keep earlier marks and external programs. Supply a new independent detector pair from the same law with no old excess. Then the packet block has rows $(q/2,q/2)$ and $((1-q)/2,(1-q)/2)$. Effects $P_i/2$ for either second singleton given first $i$ work, with $P_i$ for the vacancy blank. This control needs independent preparation, power, time, disposal and isolation from the old state. A reset that merely restores the old gaps is the witness itself.
* **Match classical resources.** The construction is already a stateful classical comparison. Use exactly the same preparation, phase controls, paths, power, disturbances, clocks and service. An [address comparison][address] may instead supply an exclusive first address with probabilities $q,1-q$ and an independent fair second address for a packet. Retain the same gaps and recovered bias. A full local dose always writes and the unaddressed site stays quiet. This gives the independent block above without replacing detectors. Here routing and its probabilities are supplied. A diagonal quantum reduction requires disjoint bins, the appropriate independent input, controlled losses, no coherent return and response diagonal in the relevant received occupations. General source memory, coherent feedback and routes with unresolved loss cannot be assigned those address weights by fiat.
* **Drop phase independence or expose the key.** A reader given the phase or a correlated source record can sort histories before the second comparison. The incident operator on the enlarged input need no longer be the common $I/2$ tensored with a fixed apparatus state. A diagonal register of the actual preparation label would permit separately programmed tables. This costs a channel or correlated state. Even independence of the second pulse and equality of the reduced two-mode matrices cannot compensate for an accessible phase-correlated environment.

## 5. What could be read and used?

**Time and service.** Use one fixed pulse envelope per slot up to the local scale, positive gaps, matched terminations and the same gain including self-load. Carry actual arrival and crossing times, all loading after threshold, quench, losses, stored bias, discarded excess, clock and switching costs. No remote influence or return may reach either detector during either susceptible interval. Use the [two preassigned waits][wait] $0<s<l$ from a common settled cut, with the same relative deadline. The earliest possible short arrival must follow the latest complete restoration of any writer, including comparator delay, quench and settling uncertainty. A writer cannot respond twice to one packet. Require the bound on silent retention through both waits and the whole effective second collection, with no gain change, release pulse or intervening crossing. Recompute or keep unresolved any row violating these conditions.

Under [the service control][service], a live lead carries one standardized pulse per committed edge to a qualified powered receiver, with both slots resolvable, no queue loss and capacity for two increments. Preserve the earlier mark. The increment tables then equal the edge tables. For a physical use at one site, take the existing action of advancing its counter from one to two. On an initially clear counter with a first port 0 mark this happens exactly on the port 0 repeat event. At either wait, replacing the second packet by vacancy prevents this second advance while keeping the first. This is one local record and one physical consequence. It does not require bringing the two detectors' logs together. No claim of a further powered action or of actual microscopic capture follows. An unpowered, late, busy or lossy counter needs its own records of pending, rejected, lost or merged pulses.

**Resolution matters.** The separate-time pass concerns the full two-port **new-edge words** and any faithful slot-only service just specified. It assumes that within each recorded slot the only readable fields for a single-time comparison are that word and common or phase-independent refinements conditional on it. For example, both edges can be assigned to their correct nonoverlapping clock bins if the whole allowed spread, with jitter, is inside those bins. Actual threshold times, residual voltages and the effort needed to recharge can still differ on the underlying histories. If such information is recorded or can be used, keep its values. Test their effects as well. A timing refinement of the first port 0 event whose conditional law depends on phase already fails the rank-one test at time one. A second observation that includes the old count may itself distinguish the ensembles. Do not describe either as a discrepancy invisible to that richer marginal. No resolution or absence of extra records is established experimentally. A finer positive joint model would still have to reproduce its coarse joint table by summation.

**All attempts.** Every ordered pair of words is included before qualification. Supply a clean class of original mass $\rho$ common to all choices only when justified. The ideal example has $\rho=1$. In an imperfect comparison each clean cell contributes $\rho$ times its listed mass. Append actual other histories, with total mass $1-\rho$, at their known resolution on the original denominator. Include absence of an offer after booking, source loss or multiple delivery, recovery failure, background, late and duplicate pulses, stops, silence, missing fields and incomplete service. A missing record is distinct from a recorded zero. Preserve any known prefixes and constrain unknown continuations by their remaining common mass. If the clean mass depends on the phase or program, its selection itself needs modeling. No conditioning on successful detections or inferred reset. A discrepancy of the clean conditional table need not survive unrestricted mixing.

## 6. Dependencies and stopping point

| Dependency | Status and challenge |
|---|---|
| Independent phase preparation at a common two-mode input | First missing physical step. Establish matched source and auxiliary states, no distinguishable reference or side channel and no phase-dependent timing, later programming or second input. A leaked phase or a third input mode changes the representation under test. |
| Transfer, equal mixing and gap stock | Supplied benchmark and provisional transduction, first calibration and opposed readiness. Check them on independently matched starts. A different law at each setting is disallowed. The overlap proof needs only the two cuts at one site. |
| Recovery, retention and timing | Conditional local mechanism. Verify the old threshold after a real write, the response of silent sites, both wait margins, clock costs and isolation. Test holdoff, discharge and independent replacement separately. The [earlier evidence][ledger] provides no joint calibration for this case. |
| Persistent edges, usable increments, other records | Distinct evidentiary levels. Follow real pulses, timing marks and returns. Preserve earlier writes. Measure rejected and unresolved opportunities before any empirical inference. |
| Mathematical result | [C.lean](C.lean) checks the excess condition, sufficient gap margin, nested repeat mass, weaker one-port conflict and disarmed blank subtraction. The operator argument, full apparatus interpretation, two-port tables and controls are analytical. No measurement data were generated. |

An observer retaining just the current word can see equal mixture laws. A retained first mark usable in a later increment separates those histories. The relevant common cause in this witness is a restored physical threshold. The phase enters through the incident field. The classical probability of a union in one experiment stays additive. Quantum amplitudes, the optical transformation, the input state and the quantum probability rule enter only as supplied comparisons or transduction assumptions. No action phase, path measure, Born probabilities, universal accessibility restriction or physical necessity of this detector law follows from OI.

Stop at this conditional counterexample and its controls. The [literature boundary](ASSESSMENT.md) and OI-superset objective stand. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Claude remains suspended. No new premise, integration or further execution is implied.

[tap]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/autonomous-extension-914-20261202/4-OPERATIONAL-CLOSURE-RESULT.md#L25
[recovery]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/beam-readiness-914/MODEL.md#L7
[order]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/beam-readiness-914/L3.md#L13
[optics]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/beam-splitter-914/MODEL.md#L7
[stock]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/beam-splitter-914/MODEL.md#L44
[return]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/beam-readiness-914/MODEL.md#L58
[address]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/beam-readiness-914/L6.md#L57
[wait]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/beam-readiness-914/TESTS.md#L5
[service]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/beam-readiness-914/L5.md#L7
[ledger]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/beam-readiness-914/LEDGER.md#L5
