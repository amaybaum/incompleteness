# Energy-sensitive capture with one shared excitation

**Conditional paper result.** The fixed exposure counter distinguishes the two splits by contact timing. At each, the first armed threshold contact captures the one supplied token and holds one funded latch through both reads. With fully ready blank counters, the unequal split always selects port 0. With the specified port-1 precharge, the balanced split always selects port 1 and the unequal split becomes a priority tie. The detector gives exclusive persistent writes on the stated ready sector and leaves event probabilities dependent on the supplied preparation. Physical sourcing remains open. [Accepted plan](02-ENERGY-SENSITIVE-CAPTURE.md) · [Independent plan acceptance](PLAN-REVIEWS.md) · [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7355191186)

## Counter, contact order and reversibility

In the two preserved fixture settings the energy controls in units of \(E_{\rm gate}=E_*/8\) are \((4,4)\) and \((6,2)\). The mathematical calibration supplies one increment \(e_i=E_i/E_{\rm gate}\) at the end of each half-tick exposure, measured in units of \(E_{\rm gate}T/2\). The dose threshold is eight counts. The two initial counter stocks are \(x^{\rm in}=(0,0)\) and \((0,4)\). The latter supplies one preceding half-energy exposure at port 1 with capture disabled. That is a stipulated preparation with a separate time, exposure and work cost. Both settings use the same dose unit, threshold, update, clock and stocks within each stock arm. [Calibration and prepared inputs](02-ENERGY-SENSITIVE-CAPTURE.md#fixed-energies-and-calibration)

For the four exposure ticks, \(x_i(k)=x_i^{\rm in}+ke_i\) as ordinary integers, because all counts are at most \(4+4\cdot6=28<32\). The pulse tick is \(k_i=\lceil(8-x_i^{\rm in})/e_i\rceil\). Its offered time on the common detector clock is

\[
\tau_i=t_o+(k_i-1)T+\begin{cases}3T/4 & i=q,\\7T/8 & i=1-q.\end{cases}
\]

The priority phase \(q\) therefore orders two threshold crossings in the same tick. It leaves the order between distinct ticks intact. The exact offered ticks and fully ready winners are as follows.

| Starting counters | Split | \((k_0,k_1)\) | Winner for \(q=0\) | Winner for \(q=1\) |
| --- | --- | --- | --- | --- |
| \((0,0)\) | Balanced | \((2,2)\) | 0 | 1 |
| \((0,0)\) | 3:1 | \((2,4)\) | 0 | 0 |
| \((0,4)\) | Balanced | \((2,1)\) | 1 | 1 |
| \((0,4)\) | 3:1 | \((2,2)\) | 0 | 1 |

On the full binary and modular register state, each addition modulo 32 has inverse subtraction of the retained control \(e_i\). During both contact substeps the counters are held fixed. The crossing predicate uses the stored post-increment value and subtracts \(e_i\) modulo 32 to reconstruct its predecessor. The conserved latch sum and occupation XOR ensure that each enabled reciprocal token and latch gate is an involution. At a read the unchanged latch controls a swap of the two positions in that channel's separately funded read pair. That swap preserves its charge and is also an involution. With the clock step and end-of-slot priority flip retained, inversion recovers the old clock and priority, reverses the scheduled swaps, and subtracts the increment in its scheduled substep. The abstract finite controls therefore define a permutation even on off-preparation states. The no-wrap and fresh-stock inputs specify the sector on which the event claim is made. [Prior reciprocal gate and hold][hold]

## Eligible writes, delayed reads and the full law

For an admitted prepared slot, the source has one token and both detector stores and latch records are empty. Let \(A_i=u_iF_i^{\rm in}\) be the armed flag at the single threshold pulse. The actual new write bit is

\[
c_i=A_i\bigl(1-\mathbf 1\{\tau_{1-i}<\tau_i\}A_{1-i}\bigr).
\]

The first armed contact moves the token into its store and transfers its funding bit into its latch. Any later offered contact on the other edge faces zero occupancy at both endpoints. It has no occupation XOR and does not write, including when it comes in a later tick. If the earlier contact is refused, the token remains available for the later contact. If both are refused it stays in the source, with both latches blank. A refused pulse is logged and gets no retry. The prepared pulses have at most one opportunity per edge. Through both reads the captured token remains sequestered and \(L_i=c_i\). The counters continue their prescribed additions through tick four without reopening the transfer path. A physical return or repeated swap would require its own hold proof.

Let \(d_i^w,d_i^r\) denote the supplied delivery bits at \(t_w=t_o+4T\) and \(t_r=t_w+2T\). At each cut the observed flag is \(c_i\) when the corresponding read is delivered and \(\bot\) when it is unavailable. A valid retained flag checks the same port and attempt identity. This preserves true exclusive writes on the stated sector and separates them from successfully verified two-cut events. A missed initial read or a failed late read leaves its own status even when the latch continues to hold. A slot with no capture and all reads delivered has verified zero at both cuts and both ports. There is no double write on the prepared sector. The upstream admission rule uses incident delivery and the delivered setting before the detector phase, so a failed threshold contact or read does not remove an eligible attempt.

Record the initial preparation and reference, booked and delivered control and timing, counter input and status, threshold pulses, actual contacts and refusals, token and charge transfers, write and late-read statuses and identities. Include counter setup or calibration failures, absent input, wrong identity, loss and leakage in the ledger. The supplied law covers the prepared sector with the declared readiness and delivery flags. Branches such as missing upstream preparation or hardware miscalibration require separate inputs before their rates can be scored. The deterministic counter table gives no failure rates on those branches. [Admission and full record](02-ENERGY-SENSITIVE-CAPTURE.md#preparations-and-complete-record-decision)

For any supplied common law \(\mu\) of the initial priority, ready and delivery fields, and any carried phase-reference fields across booked slots, the entire record law is its pushforward through these schedules. Use \(q_j=q_1\oplus((j-1)\bmod2)\) at slot \(j\), including after failures. A positive-probability prior record conditions \(\mu\) on its actual preimage, with any accessible priority or counter fields retained. The ideal persistent port-\(i\) record in slot \(j\) has mass

\[
\beta_i(j)=\mathbb E_\mu[c_{ij}D_j],\qquad D_j=d_{0j}^wd_{0j}^rd_{1j}^wd_{1j}^r.
\]

The other mass stays in its actual paired flags and statuses. An assigned port-0 event weight \(b\) and port-1 event weight \(1-b\) have distance \(1-\min(\beta_0(j),b)-\min(\beta_1(j),1-b)\) from that slot's actual two-cut projection. This comparison uses all eligible prepared attempts. Further observed fields can distinguish full laws with the same event projection.

## Probability comparison and funded succession

In the fully ready blank-counter arm, the balanced port-0 weight is \(\Pr(q_j=0)\) and the unequal port-0 weight is one. The unequal setting misses its 3:1 target by total variation \(1/4\) in every slot of that arm. With the port-1 precharge, the balanced port-0 weight is zero and the unequal port-0 weight is \(\Pr(q_j=0)\). Here the balanced setting misses by \(1/2\) and any match at 3:1 in a tied slot would require a supplied priority mass \(3/4\). This excludes simultaneous agreement in either stipulated fully ready stock arm. More general supplied readiness laws enter the formula above. For example, writing \(B,U\) for the balanced and unequal setting, their port-0 masses differ by

\[
\beta^{U}_0(j)-\beta^{B}_0(j)=\begin{cases}
\mathbb E_\mu[D_jA_{0j}A_{1j}\mathbf 1\{q_j=1\}] & x^{\rm in}=(0,0),\\
\mathbb E_\mu[D_jA_{0j}A_{1j}\mathbf 1\{q_j=0\}] & x^{\rm in}=(0,4).
\end{cases}
\]

Matching both target marginal projections under such a law would require the appropriate expectation to be \(1/4\), the individual target masses to match and the total paired valid-event mass to be one. The gates do not select those preparation weights. Refusals and timing remain in the complete law even if a projection is matched.

Use \(N\geq2\) separate funded slots. In either tied fully ready case, the two initial priorities give the two alternating histories. The finite run gives empirical port-0 frequency \(\lceil N/2\rceil/N\) for initial phase zero and \(\lfloor N/2\rfloor/N\) for phase one. At a non-tied setting every fully ready slot goes to the same earlier port. The unique invariant marginal of the projected priority flip is uniform, so it gives a fair one-slot marginal in each ready tied case. Conditioning on the first identified winner in a tied case fixes the subsequent record sequence. Accessible contact timing can identify priority earlier. The phase-symmetric mixture therefore supplies fair marginals and an alternating record law. For the explicitly independent balanced control across \(N\) trials, the two alternating histories have total probability \(2^{1-N}\). The uniform alternating mixture differs from that independent law by total variation \(1-2^{1-N}\), on the winner projection alone. An independently repeated 3:1 control would also assign positive probability to successive equal winners, absent in the fully ready tied train. These controls compare successive records under stated joint laws, rather than inferring a repetition law from a one-slot benchmark.

At fixed controls the full finite permutation admits uniform laws on its cycles and arbitrary mixtures of those laws. They need not select a common initial ready condition. For even \(N\), the clock returning to the first slot has flipped priority an even number of times. The orbit through a fresh initial phase-zero state has phase zero whenever it revisits that clock position, even when some stocks have changed. Its invariant orbit law therefore has priority zero conditional on the matching fresh first cut. The corresponding phase-one orbit gives the other conditional law. Reversible microscopic evolution preserves distance between initial ensembles under the full update. Neither recurrence nor the projected flip supplies relaxation to a unique physically selected ready law. The supplied train has only \(N\) fresh slots. Each has two counted counters, one source token, two latch pairs and four read pairs, in addition to clock and control. A wrap revisits advanced counters and used registers. Renewal of ready stock and preservation of earlier records require a sourced new path. [Equilibrium proposal and fixed-interface scope](02-ENERGY-SENSITIVE-CAPTURE.md#evidence-boundary-and-stop)

## Diagnostic and physical limits

At a matched visible cut, a hidden counter preload or priority can change the next admitted write or its time. That is the relevant C1 test when those fields are inaccessible. A disclosed counter or contact order belongs in the visible comparison. The latch and sequestered token supply retention to the specified cuts and the counted registers bound the record capacity there, the C2 and C3 roles. An earlier winner can distinguish later conditional laws in a tied train if the current ready read actually hides the phase and distinguishing record fields. The priority flip is independent of that write, so this C4 test supplies no causal feedback or physical mixing mechanism. The coupled detector is outside Book §3.8's exact decoupled-factor case. Book §18.2's selection and relaxation proposal and GR §3.3's coherent operational requirements remain separate from this conditional record law. [Manuscript diagnostics](02-ENERGY-SENSITIVE-CAPTURE.md#evidence-boundary-and-stop)

**Physical stop.** The upstream native boundary remains production of the matched incident precursor. Even at the supplied equalized cut, the detector-specific gap is a sourced timing and energy transducer whose actual local dose update and threshold drive the reciprocal one-token latch and hold. The held port energies, integer dose calibration, half-scale counter preload, control work, fresh stocks and read delivery are conditional inputs. An actual exposure monitor must justify its coupling, work and any disturbance of the port histories. No physical event, renewal or probability-selection law follows without those links. **Physical measurement sourcing remains NOT PASSED.** The QPHEN, detection correspondence and Born-selection scopes retain their existing gates. [Accepted physical stop](02-ENERGY-SENSITIVE-CAPTURE.md#evidence-boundary-and-stop) · [Prior native stop][native]

[hold]: https://github.com/amaybaum/incompleteness/blob/a2f6e6f417de5d6c0c9f4ef3f21c35bf205b96d7/verification/programmes/oi-qm/reconstruction/access-detection-erasure-914-20261202/2-SHARED-EXCITATION-RESULT.md#L5-L29
[native]: https://github.com/amaybaum/incompleteness/blob/4cfbbd1c44b38b6bb9a499bdb89487793a8f7560/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/1-NATIVE-PREPARATION-RESULT.md#L3-L11
