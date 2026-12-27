# OBS-ACCESS — Reference recovery under matched reads

**Disposition — the pinned paper comparison gives local loss and recovery and a reference-dependent joint contrast.** The single-port contrast is \(1,0,1\) at ticks \(0,1,4\). The paired and serial read-data laws agree, with total variation \(1\) under the shared reference and \(0\) under the decorrelated reference. The same-time reference control has unit contrast in both contexts. These are results of the declared reversible model with supplied preparations and an ideal read apparatus. Physical measurement sourcing remains **NOT PASSED**. [Pinned Lane 2](https://github.com/amaybaum/incompleteness/blob/f1553900b7276a689c05cd4b343ed201ef9110aa/verification/programmes/oi-qm/reconstruction/hobs-native-access-memory-914-20261202/PLAN.md#L25) · [Owner execution authority](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7335247064)

## Carrier and read apparatus

For each fixed arm \(b\in\{0,1\}\), prepare \((x_0,y_0,z_0)=(b,U,U\oplus E)\), with \(U\) uniform and \(E\) independent of \(U\). The reference law \(q=\Pr(E=1)\) is common to both arms within each context. The only tested contexts are \(q=0\) and \(q=1/2\). Write \(Z=U\oplus E\). Substitution into \(T(x,y,z)=(y,x\oplus z,z)\) gives the pre-update states used by the schedules.

| Tick | \(x_t\) | \(y_t\) | \(z_t\) |
| --- | --- | --- | --- |
| 0 | \(b\) | \(U\) | \(Z\) |
| 1 | \(U\) | \(b\oplus Z\) | \(Z\) |
| 2 | \(b\oplus Z\) | \(E\) | \(Z\) |
| 3 | \(E\) | \(b\) | \(Z\) |
| 4 | \(b\) | \(U\) | \(Z\) |

The carrier inverse is \(T^{-1}(x',y',z')=(y'\oplus z',x',z')\). The complete ideal apparatus keeps a fixed schedule register, advances a supplied clock modulo six and keeps the failure flag fixed. The scheduled contacts XOR their pre-update carrier values into their assigned read slots. Given the next state, decrement the clock, recover the previous carrier with \(T^{-1}\), and XOR the recovered pre-update values into the same slots. This recovers the complete preceding state, including for two contacts in one tick. The contacts leave the carrier update unchanged. The initial complete carrier laws in the two arms have disjoint support, and this reversibility preserves that distinction throughout the comparison.

Every schedule charges all five ticks from preparation at tick zero to the common deadline after tick four, both initially blank binary slots, and exactly two one-bit contacts. The individual schedule writes the same port value to both slots at its specified tick. The paired schedules write both slots at tick one. The serial schedule retains its first copy from tick one while the second is acquired at tick two. The slot budget holds across the whole window, including this retention interval. The model fixes these resource counts. Physical availability, retention stability and energetic cost would need their own account. [Reviewed schedules and read rules](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7335258071)

## Failure-inclusive record laws

For a fixed schedule, the complete ideal record consists of the two copied values in their assigned order, the corresponding read history, the deterministic schedule and elapsed-clock fields, the common ordinary readiness record and the valid completion flag. The earlier recorded value in the serial history remains in the first slot. Given the pair of values and the schedule, the intervening slot states and all other modeled record fields are determined. Failure and partial or unusable records have zero mass in every ideal arm. The following probabilities are for the complete attempts, with the common deterministic fields suppressed. The data law retains both copies, even for an individual-port schedule.

Use pair order \(00,01,10,11\), write \(\delta_{bb}\) for the unit mass at \(bb\), and define
\[
M_b^q(s,t)=
\begin{cases}
(1-q)/2 & s\oplus t=b,\\
q/2 & s\oplus t=b\oplus 1 .
\end{cases}
\]
Indeed \((x_1,y_1)=(U,b\oplus U\oplus E)\). Conditional on \(E=e\), the first coordinate is fair and the parity is \(b\oplus e\). The serial pair equals the paired one on each attempt because \(x_2=y_1\) and the carrier update is independent of the read slots. For the control the pair is \((Z,b\oplus Z)\). Here \(Z\) is fair in both contexts and the parity is \(b\).

| Schedule | Copied pair | Probability law in arm \(b\) | Full-record TV between arms for \(q=0,\ 1/2\) |
| --- | --- | --- | --- |
| Individual, tick 0 | \((b,b)\) | \(\delta_{bb}\) | \(1,\ 1\) |
| Individual, tick 1 | \((U,U)\) | \((1/2,0,0,1/2)\) | \(0,\ 0\) |
| Individual, tick 4 | \((b,b)\) | \(\delta_{bb}\) | \(1,\ 1\) |
| Paired, tick 1 | \((x_1,y_1)\) | \(M_b^q\) | \(1,\ 0\) |
| Serial, ticks 1 and 2 | \((x_1,x_2)\) | \(M_b^q\) | \(1,\ 0\) |
| Same-time reference control | \((z_1,y_1)\) | \(M_b^0\) in both contexts | \(1,\ 1\) |

The record alignment is a fixed arm-independent projection that replaces deterministic schedule annotations by the common deadline and ordered slot convention. It preserves ordinary readiness, failure flags and the copied data, including the retained first read. For the ideal schedules, it discards only schedule-determined information. The paired and serial laws coincide after this alignment. Their raw timing labels differ as specified by the schedules. Any further reachable side record belongs to the complete physical law and its comparison requires a separate factorization check.

For \(M_b^q\), the absolute difference between its two arm probabilities is \(|1-2q|/2\) on each of the four pairs. The half-sum therefore gives full-record \(\mathrm{TV}=|1-2q|\). The parity decoder succeeds with probability \(1-q\) in each ideal paired or serial arm and with probability \(1\) in each reference-control arm. The first-slot individual decoder succeeds with probability \(1,1/2,1\) at ticks \(0,1,4\), respectively. Every score uses the entire intended-attempt law.

## Conditional observable bound and causal interpretation

If a separately qualified implementation gives the complete accessible record through one arm-independent channel \(K\) from the declared copied pair, the two laws for the paired or serial schedule are \(M_0^q K\) and \(M_1^q K\). The channel must cover the failure bins, partial records and all physically accessible side records. On the declared finite record resolution,
\[
\mathrm{TV}(M_0^q K,M_1^q K)
\leq \tfrac12\sum_{s,t}|M_0^q(s,t)-M_1^q(s,t)|
=|1-2q|.
\]
The inequality follows by taking absolute values after summing over the input pair and using that each conditional record law has mass one. With a calibrated decorrelated reference and this factorization, even the failure-inclusive accessible law has zero arm contrast. An excess over the bound would challenge the reference preparation, the record boundary or the common-channel premise. Accessibility of an additional reference or side record is a concrete way the premise could fail.

The individual reads hold the port, resolution and counted resources fixed. The fixed carrier law moves the distinction from \(x_0\) into correlations at tick one, when every individual carrier marginal is fair in both arms, and restores it at \(x_4\). The complete carrier still distinguishes the arms at tick one since \(y_1\oplus z_1=b\). The paired and serial histories use the same reference information by distinct operations. The serial history uses transport of \(y_1\) to \(x_2\) and preservation of the earlier \(x_1\) reading. The two paired histories isolate an operation choice at one time under the same carrier law and counted budget. In the decorrelated context, choosing the contemporaneous \(z_1\) reference in place of \(x_1\) changes contrast from zero to one. Varying the reference law within one declared history instead changes the prepared correlations. All of these effects occur at the fixed readout capacity of two binary slots.

## Physical boundary

The first unqualified condition is a matched physical preparation of the two input arms and ready apparatus within each reference context, including the required common reference law and its independence conditions. The supplied initial registers, clock and schedule establish the bounded mathematical comparison. The physical timing, couplings, calibration, retention resources and complete attempt law remain unqualified at that boundary. This is a classical benchmark for interpreting the loss and recovery of a local signature in comparisons with interference, decoherence and measurement. Quantum specificity requires separate evidence from physically permitted operations. **QX-4a remains blocked**, with the classical memory, replay and reversible-kick controls carried forward. OBS-EMPIRICAL remains closed as INCONCLUSIVE. [Prior accessibility evidence and sourcing limits](https://github.com/amaybaum/incompleteness/blob/27cbad9804bf0a5cbc9c313ceacb14d8fce6ba09/verification/programmes/oi-qm/reconstruction/hobs-accessibility-wave-914-20261201/A-ACCESS.md#L1) · [Bounded paper plan and stop](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7335258071)
