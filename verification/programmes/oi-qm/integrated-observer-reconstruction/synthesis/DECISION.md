# A station can clear while the history survives

**Decision for #2170 · INTEGRATED-WP2-20270101-01 v1 · #1973 M1–M5.** Keep the rounded law as a test of physical construction. **Reject the identification of this prepared two-bit station with a complete unassisted qubit** when the enlarged controls below are available. Do not infer a rejection of the law as a whole. The round supplies no principle selecting quantum physics and no reason to change a premise.

[Independent criticism and corrections](../review/RESPONSE.md) · [Proof coverage](../verification/SCOPE.md) · [Reproduction](../REPRODUCE.md) · [Assumptions and dependencies](MAP.md)

## What changed?

Imagine a reader that accepts two bits, waits to hear which one you want, then delivers the answer at the same place each time. We found a way to run such a reader on one part of the rounded lattice, as many times as you wish if you supply the incoming material and pulses. Its local starting area clears because the answers **move away**. Even the answer you never asked for travels on. A late snapshot of the field contains the complete sequence of bit pairs, if you can gather the relevant sites.

The distinction matters. In a noisy version of this experiment, each requested answer is right 85% of the time. A single quantum bit can explain those two tests under the specified flip distribution. Change the sign of one supplied pulse. The same site at the same deadline now reveals whether the two loaded bits differ. That third test already defeats the proposed quantum bit. With a modest increase in allowed drive size, one reading identifies both loaded bits. Getting the apparatus to clear **after** an enlarged test is a separate problem.

The result points in two directions. A stable observer can exploit the transfer of information out of its working volume. The very same transfer can expose a record that defeats an apparent limitation. A physical explanation of the limitation has to say what happens on the route out and on every physically constructible route back.

### One experiment with several access assumptions

Use the control specification in [A](../A/depth/REPORT.md) with the ordinary 48-tick schedule. U,V are the two physical bits loaded after any masking. Each column below is a different last choice on the same preparations. No postselection.

| Loaded pair | Ask U | Ask V | One changed sign, old 3/4 code | One other sign, three levels | Three stronger contacts |
|---|---:|---:|---:|---:|---:|
| 00 | 4 | 4 | 3 | 5 | 6 |
| 01 | 4 | 3 | 4 | 4 | 5 |
| 10 | 3 | 4 | 3 | 4 | 4 |
| 11 | 3 | 3 | 3 | 3 | 3 |

The third command reverses only the j=0 contact on the +2 stripe. It is the terminal two-level test of [BRIDGE](../common/BRIDGE.md) on a quiet installation. The fourth changes just the j=1 contact on the +2 stripe relative to Ask U. The last sets j=0,1,−1 there to +2 instead of +1,−1,−1. It requires independently addressable sites and more amplitude. Ordinary and enlarged contacts keep the data loads and time of reading fixed. [Last.lean](../common/Last.lean) links A's prefix clearance to C's raw controllers. Junction.After.before_load covers the undriven pre-marker slices at −5 and −4 about the next epoch, with radius eight. after_any_history and last_gap cover the ordinary reads and C's terminal laws and four-level obstruction on those actual slices at transverse period four. No subsequent reset is used.

**Limits of the clock and choice.** Time zero means simultaneous delivery at every specified site. It is not when a localized choice first comes into existence. Two affected sites at (0,0,−4) and (−2,2,4) are twelve steps apart on this cylinder. In the free nearest-neighbour law a single origin for both commands would require at least six ticks of lead time, before loading at −3. The apparatus has supplied synchronization. In the train, the unsteered pulses have intrinsic timing marks, but unrestricted queue consumption can couple the parity sectors. See [opposition A](../review/A/REVIEW.md) for a one-site disturbance that breaks this supplied controller and for the extra phase reference needed by one fix. This proof does not identify the original contact set of an autonomous world.

### How close is the apparent qubit?

Flip both entries together with probability 3/20 independently of a uniformly selected label pair. Compare per-label total variation, the largest difference in probabilities of an event. Approximate the full specified menu jointly by one qubit with optional label-independent shared classical randomness. There is no label-bearing side channel or shared entanglement.

| What can be observed on one preparation | Least worst-case error | Why |
|---|---:|---|
| Either ordinary answer | 0 | The two coordinate biases 0.7,0.7 fit inside a unit disk |
| Choose the three-level reading or any one of 16 binary tests. One setting per launch. | 7/30 | Three distinguishable events require total success 2.7 on three labels, but the trace budget is two. A randomized one-bit strategy attains the error for this menu. |
| The pair together, by the final column or a collected joint archive | 7/20 | Four correct masses of 0.85 have sum 3.4. Sending parity and guessing the common flip uniformly attains the lower bound. |
| All n pairs together, one qubit per pair | TV of Bin(n,3/20) from Bin(n,1/2) | A collective encoding is allowed. For n=10 the minimum error is about 0.778155 and for 100 it exceeds 0.9999198. |

The last row assumes independent masks across frames and a collected archive. Bounds are on output laws over identically prepared trials. A deterministic observer need not be in a position to read its entire field. Matching the three-level menu does not mean one joint recovered pair exists at that error. In the 72-tick train the origin at 4, 8, 22 and 40 gives both answers and the question. In the 48-tick station the entire ordinary origin trace depends only on the selected answers, as proved in opposition A's supplementary Audit.origin. With ordinary first requests, a second site six places to the right at ticks 4 and 22 gives both answers. This is a spatial change of access. A trit and an ordinary first-bit read made together also give the pair, a stronger condition than the 7/30 menu. Control costs and renewal must be checked for each menu.

### What does usable observation cost?

[B](../B/depth/REPORT.md) establishes the closed-stock inequality and an open-system accounting identity. In the closed case each new pair is fair and independent. The request is fair and late. Both answers must be available as functions of the same pre-request state and the appropriate request. Acquisition at fixed data and retention at fixed request must preserve the corresponding old information. No reread during delivery. Count the whole finite stock, including cooperating equipment, unused blanks and returning waste.

Write D for log₂(stock capacity in states) minus its initial Shannon entropy. For either above-chance success p let g(p)=1−h₂(p), with g=0 through chance. Then

    2n g(mean success) ≤ Σ [g(Aᵢ)+g(Bᵢ)] ≤ D.

At 85% the right side must be at least 0.780319 bits per pair. This is sharp for abstract independent prepared masks. The same two ordinary scores can require **1.390160** bits per pair for common flips when the joint errors are calibrated. Both bits can be read perfectly relative to their actual loaded values. The costs about noisy labels apply to the entire system from original input through loader. A charge against the station starting only after loading answers a different question.

There is a second, precise link. For a complete archive of independent common flips of rate p, the least closed preparation deficit for an abstract reversible recorder and the infimum asymptotic log₂ message dimension per pair for simulation to vanishing error are both **2−h₂(p)**. The second comparison permits shared independent randomness, costly local processing and no extra label channel. The [rate proof](../common/RATE.md) includes a strong converse and an explicit labelled simulator. For exact simulation of the full archive with 15% independent common flips, [the combined reviewer](../review/S/REVIEW.md) also supplies a paper construction at dimension ⌈(17/5)ⁿ⌉, subject to the [separate assessment](../review/RESPONSE.md). Exact and vanishing-error rates differ. The native detector and clock costs can be larger. This coincidence has a classical explanation.

### Can records explain interference and the classical limit?

[D](../D/first/FIRST.md) tests single-photon interferometry with a partial path tag. Local blanking can export path information. Undoing only the local tag then differs from reversing all surviving tags. Sorting an existing record by a later measurement can recover opposite conditional fringes without changing the earlier distribution. An explicit classical alternative fits the limited single-use tests. A fringe plot alone cannot identify the composition law. In the [corrected register convention](../review/RESPONSE.md), after exchanging states the original physical spare S holds the path tag. Sorting on S can recover opposite fringes. Sorting on the reset M leaves the unsorted law.

Reuse the same marker for **two successive signals**. Keep one earlier sign r. Make separate late choices for the second signal and the marker. Give the four contexts equal weight. The specified quantum benchmark has mean win rate 79% and CHSH value 2.32. With fixed r, common independent background and separated local responses, every deterministic model of that form has mean at most 75%, regardless of memory. Four percent worst-setting TV is necessary and attainable on the four raw sign laws. It rises to eight percent if the pair distributions must already be exact. [D's scripts](../D/depth/REPORT.md) fit all 32 target probabilities by using a second intact old sign on certain settings. That changes the identity of the reported earlier record. It cannot explain the experiment that fixes that identity. In the rounded example, specify both the site and the deadline. The archive at w=16 is protected at ticks 52 and 53. At tick 100 the very same site can depend on the later phase setting. The 75% here has a different proof from the old binary selector limit.

**Same device, different ensembles.** With uniform input labels and independent error masks the stored bits are unbiased. For the serial benchmark the probability of a negative sign on each ordinary local command is 0.18. One can use the same hardware for these separate tests. They cannot be pooled as one calibration sample.

Can a launch secretly correlated with the remote choice hide the discrepancy? Allow that correlation in a prepared two-station model. Fix the earlier record r and require the same **joint law** of (r,U,V,W) across all three local commands for each remote setting. U,V are the potential local replies and W is the transformed remote reply, b at Z and −rb at X. The flag must measure disagreement of those same replies. The ordinary fit error ε in worst-context TV and the change δ of the fourth-column digit-4 frequency across remote settings must obey

    4ε + δ ≥ 0.16.

With δ an allowed maximum the bound is sharp down to zero error. With δ the actual measured change one must also impose 2ε ≥ δ−0.36. Exact fitting requires a change of 16 to 36 percentage points, for instance 20% to 36%. This measurement tests a potential dependence on the setting, not necessarily the ability to send a message. An unchanged local distribution alone is inadequate. Prepare a fair r and independent local signs each positive with probability 41/50. Choose the remote sign conditionally on r and the requested answer to fit each ordinary target. This changes the joint law with the local command, fits all four tables and keeps the flag unchanged. No late communication is required. [Combined opposition](../review/S/REVIEW.md) even holds the two individual station laws fixed and varies only their correlation. Reassignment of old records or arrival of a distant instruction also invalidates the inference. See [PRICE](../common/PRICE.md) for the six-context test, its calibration needs and the much weaker assumption on the joint flips than complete microscopic predictability.

## Ten answers for the owner

1. **Can the world sustain its instruments?** Repeated local service is established for externally driven rounded launches and prepared streams. A's Lean proofs cover every finite length in one sector. They do not build or regenerate the supply, detector, gate array or observer. The original #2167 interface changed.
2. **Can observers improve indefinitely?** Unknown. New reading locations, times and terminal controls strictly improve these tests. A single improvement can spoil the next use. A renewable sequence of constructors was not obtained.
3. **What survives every improvement?** B's resource bound covers equipment of any size satisfying its hypotheses. A strict asymptotic limit requires a uniform per-use budget. D's local-response obstruction also survives arbitrary equipment satisfying its causal and setting hypotheses. A label ceiling survives if all reachable resources obey the same launch distinguishability ceiling. No universal residual gap follows from embedding here.
4. **Does formation impose statistics?** In the closed model, selecting a fraction s of initially uniform stocks can supply at most log₂(1/s) bits of deficit if the fresh data and requests stay jointly uniform and independent of the selected stock after conditioning. No law selecting that population was derived. Conditioning on survival or subsequent data can change the premise.
5. **One classical and quantum world?** Classical records and limited quantum-looking tables coexist conditionally in a single prepared rounded field. The enlarged menu excludes the proposed single-qubit encoding. Natural coexistence with the full qubit remains open.
6. **What selects quantum physics?** No such principle emerged. Classical, quantum and stronger comparison models remain distinguishable only with extra tests or justified restrictions. A restriction imposed to save a representation would be circular.
7. **One explanation of measurement and classical emergence?** Redistribution of records is a common mechanism. The quantitative interference and tag suppression calculation still imports coherent dynamics and the measurement rule. Many independent inaccessible tags can suppress all accessible interference in that comparison. Size by itself cannot.
8. **Which reconstruction premises gained physical justification?** Specific examples of transport, simultaneous records, timing marks, local clearance, comparison and physically specified output effects. No complete state-selection, instrument or coherent-composition premise was derived for all devices.
9. **Largest missing implication?** From independently supplied microscopic material to an experimentally rich and exhaustively bounded class of constructible devices with a stable joint state, including every reference and returned record. See the [map](MAP.md). The same state must then support both the representation and control proofs.
10. **Most decisive test?** In the candidate model, vary just one polarity after real prior use and test the event of digit 4 against both ordinary calibrations. Then try to build the polarity control and reader in the free law. For a laboratory comparison, the two-signal delayed marker test with an independently fixed record is better grounded than assuming a new optical analogue of that lattice pulse. Under D's stated conditional 76% ceiling, at least 6,346 wins in 8,192 all-attempt blocks reject at one-sided size below 0.001. No data were taken. Attribution requires audits of choices, timing, survival and identity of the earlier record.

## Recommendation in order

1. **Derive one controller and attack it.** Use the stream's actual timing marks. Demand an actuator made of the same material that switches a single contact, records the output and retains what is needed for its next use. Try the more capable detector against that very controller. Compare a positive construction with a class-wide invariant or preparation charge. This has the highest information value because the menu changes the answer.
2. **Audit the launch distribution and exported records.** Compare independent and reused masks at fixed per-frame accuracy. Test conditional stock and environmental return after actual formation. This decides whether a rate bound has predictive content.
3. **Close the physical measurement interface.** Seek a rich sector stable to all demonstrated probes. Require demonstrable state preparation, operations and extension safety on the same physical carrier. Only then use the downstream reconstruction theorems. The serial test is a targeted challenge, with a named failure mode for each interpretation.

This is a research assessment for owner review. No successor, premise adoption, empirical result or release is implied.
