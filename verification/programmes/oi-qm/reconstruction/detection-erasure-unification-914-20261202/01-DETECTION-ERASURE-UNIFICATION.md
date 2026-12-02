# Detection–erasure unification — a committed detector record through a late marker read

**Goal link (§A.47).** Item served: the detection–erasure unification planning scope under #914. The work would decide whether, in one declared paper model, a single shared clock and preparation can carry a committed exclusive detector record unchanged through a late marker read chosen after the first detector read. It would also decide which of five record laws then agree with the assigned quantum reference, with every attempt counted. It decides nothing about physical sourcing. Native readiness (#1147) and physical probability selection (#1059) keep their higher priority. This plan opens under the owner's approval of this planning scope, and execution needs a separate owner approval (§A.47 item 2). [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7356622175)

All line references are to `main` at `0907679d79ab0dea95e8c17fb87e4632b206ce94`. This is one bounded analytic paper calculation. It adds no gate and no tooling.

## 1. Question

In the reviewed two-port fixture, combine the two-reference marker preparation of the alternative-erasure result with the shared-token, funded-latch capture detector of the energy-sensitive capture result on one clock. Use the balanced and unequal settings and two booked attempts. Does the committed port record survive the tick-5 marker operation at every intermediate step? Which of the five assessed record laws agree with the assigned quantum reference?

## 2. Reused inputs and hypotheses checked

Each result is reused only on the scope its own proof reaches. At execution each listed hypothesis is checked for the combined construction before the result is applied. A hypothesis that fails is reported, and the result is not used.

| ID | Reused result | Source | Hypotheses checked in the combined construction | Use |
| --- | --- | --- | --- | --- |
| R1 | Counter, first-crossing contact order and tie priority | [CAP L7–L22](../native-producer-capture-marker-914-20261202/2-ENERGY-SENSITIVE-CAPTURE-RESULT.md#L7-L22), [plan L13–L23](../native-producer-capture-marker-914-20261202/02-ENERGY-SENSITIVE-CAPTURE.md#L13-L23) | Integer increments \(e_i=8U_i\) for every port-energy pair the marker references produce at both settings. No wrap modulo 32 for both stock arms. At most one threshold opportunity per edge. | Contact times \(\tau_i\) and the winner as functions of the energy pair, stock and \(q\) |
| R2 | Reversibility of the counter and gate schedule | [CAP L24](../native-producer-capture-marker-914-20261202/2-ENERGY-SENSITIVE-CAPTURE-RESULT.md#L24), [SHX L9](../access-detection-erasure-914-20261202/2-SHARED-EXCITATION-RESULT.md#L9) | The added marker, selector, choice and reader registers and their controls keep the full finite update a permutation. Inversion uses only retained controls. | Full-state bookkeeping |
| R3 | Exclusive write and two-cut hold | [CAP L28–L36](../native-producer-capture-marker-914-20261202/2-ENERGY-SENSITIVE-CAPTURE-RESULT.md#L28-L36), [SHX L11–L17](../access-detection-erasure-914-20261202/2-SHARED-EXCITATION-RESULT.md#L11-L17) | Fresh empty stores and one source token per attempt. No reciprocal transfer edge reopens between the write and \(t_r\) once the marker contacts are added (the caveat at SHX L17). | Write bits \(c_i\), latch \(L_i=c_i\), observed flags \(W_i,R_i\) with \(\bot\) |
| R4 | Pushforward record law, persistent mass \(\beta_i(j)\) and its distance to an assigned weight | [CAP L40–L46](../native-producer-capture-marker-914-20261202/2-ENERGY-SENSITIVE-CAPTURE-RESULT.md#L40-L46) | The supplied law \(\mu\) covers every field the schedule reads. All eligible attempts are in the denominator. | Q2, Q4, Q5 projections |
| R5 | Priority flip, alternating histories and the invariant phase law | [CAP L61–L63](../native-producer-capture-marker-914-20261202/2-ENERGY-SENSITIVE-CAPTURE-RESULT.md#L61-L63), [SHX L42–L46](../access-detection-erasure-914-20261202/2-SHARED-EXCITATION-RESULT.md#L42-L46) | \(q_2=1-q_1\) unchanged by the marker operation. Fresh resources in attempt 2. | Q5 and the reference preparation \(\mu_0\) |
| R6 | Two-reference marker: phase increments, port-energy pairs, joint law and conditional contrast \(C_m\) | [ERA L7–L29](../native-producer-capture-marker-914-20261202/3-ALTERNATIVE-ERASURE-RESULT.md#L7-L29) | Port response \(U_0-U_1=\cos(\phi+\xi)\), \(U_0+U_1=1\), unchanged by the detector. Marker action conserved and the marker isolated from the end of its window through the tick-5 read, so that moving the read from \(t_M=t_S+\pi/\omega\) to tick 5 leaves its kernel unchanged. | Energy pair per reference, which feeds R1 |
| R7 | Purity and exhaustiveness conditions for opposite unit contrasts and half weights | [ERA L42–L44](../native-producer-capture-marker-914-20261202/3-ALTERNATIVE-ERASURE-RESULT.md#L42-L44) | Fixed bins \(a,b\), outside-range and failure statuses as in [ERA L11](../native-producer-capture-marker-914-20261202/3-ALTERNATIVE-ERASURE-RESULT.md#L11) and [L40](../native-producer-capture-marker-914-20261202/3-ALTERNATIVE-ERASURE-RESULT.md#L40) | Q3 |
| R8 | Invariance of the complete earlier marginal under a normalized late kernel at matched prefixes; effects of selecting on delivery or on a prefix-correlated request | [ERA L56–L64](../native-producer-capture-marker-914-20261202/3-ALTERNATIVE-ERASURE-RESULT.md#L56-L64), [NPE L53–L63](../native-preparation-quantum-behaviour-914-20261202/4-ERASURE-RESULT.md#L53-L63) | The earlier record is fixed by the history up to the cut. The late kernel sums to one over all statuses. The prefix law is common across routes, or the route is drawn by a stated policy from the prefix. | Q4 |
| R9 | Assigned balanced quantum event comparator | [NPE L51](../native-preparation-quantum-behaviour-914-20261202/4-ERASURE-RESULT.md#L51) | None (benchmark definition) | Benchmark B below |
| R10 | Fixture carrier, contact edges and timing | [FIX L7–L14](../two-path-interference-914-20261202/SHARED-FIXTURE.md#L7-L14) | Port cut \(t_S\) of the erasure result equals the equalized cut \(t_o\) of the capture result, both being the decoupled output cut of step 4 | One clock |
| R11 | Card-table write and readback: two swaps return the visible card with certainty while the middle street holds it in the burn card | [Book ch01 L265–L283](../../../../../book/ch01-observation.md#L265-L283) | Motivation only; no theorem is taken from it | Template for countercontrol CC1 |

Not reassessed: Main §1.3's C1–C4 diagnostics ([Main L70–L80](../../../../../papers/Main.md#L70-L80)). The capture result's diagnostic paragraph ([CAP L67](../native-producer-capture-marker-914-20261202/2-ENERGY-SENSITIVE-CAPTURE-RESULT.md#L67)) keeps its scope. Main's record-preservation sentence ([Main L36](../../../../../papers/Main.md#L36)) concerns distinct successors of the total dynamics. The invariant of §5 below is a separate, stronger condition on a declared register set within the model.

**Benchmark B.** At each setting \(\phi\), complementary marker branches of weight \(1/2\) each, conditional port-0 probabilities \((1\pm\cos\phi)/2\), unconditional port marginal \((1/2,1/2)\), exclusive persistent events, and the two booked attempts independent and identically distributed (R9). B is the comparison target, not a prediction of the model.

## 3. Construction

**Fixture and settings.** The fixture is R10 with both apertures open and the two-reference action contact of R6 in the marker window, before recombination. The settings are \(\phi\in\{\pi/2,\pi/3\}\) on the original phase axis: balanced and unequal. The incident energy is \(E_*=8E_{\rm gate}\). The marker references are \(I_a=J\) and \(I_b=3J/2\), with \(\xi_a=0\), \(\xi_b=\pi\). The selector weight \(p\) is kept symbolic on \([0,1]\) and is not selected. The marker angle law is Tagging's ([ERA L11](../native-producer-capture-marker-914-20261202/3-ALTERNATIVE-ERASURE-RESULT.md#L11)). It enters no route in the menu below.

**Detector.** R1–R3 at each port, with counters \(x_i\in\mathbb Z/32\mathbb Z\), increments \(e_i=8U_i\) set by the energy pair the reference produces, threshold 8, and offsets \(3T_c/4\) and \(7T_c/8\) ordered by \(q\). There is one source token, funded latches \((F_i,L_i)\), and separately funded observation pairs at each read. Both stock arms of the capture result are carried: \(x^{\rm in}=(0,0)\) and \((0,4)\).

**One clock.** The tick is \(T_c=\pi/(2\omega)\), and tick \(k\) is \([t_o+(k-1)T_c,\,t_o+kT_c]\). The fixture steps 1–4, including the marker window of length \(\pi/\omega=2T_c\), precede \(t_o\).

| Interval | Operation | Registers acted on |
| --- | --- | --- |
| before \(t_o\) | Selector sets reference \(s\in\{a,b\}\); launch, split, marker window, recombination | Selector, \(M\), \(S,L,R\), drive ledger |
| ticks 1–4 | Exposure increments and first-crossing contacts; capture by the first armed contact | Counters, source, stores, latches, pulse logs |
| end of tick 4 (\(t_w\)) | First detector read: commit port, attempt identity and validity status | Read pair \(w\), identity and status fields |
| start of tick 5 | Choice \(d\in\{\text{read},\text{withhold}\}\), written after the \(t_w\) read | Choice register, policy seed |
| tick 5 | Marker action read into bins \(a\), \(b\), outside-range, or a failure status; or unread | \(M\), its calibrated reference, reader output and its funding |
| end of tick 6 (\(t_r\)) | Readback of the same latch with its identity | Read pair \(r\), identity check |
| slot boundary | Priority flip \(q\mapsto1-q\) | \(q\) |

**Two booked attempts.** Each attempt has its own incident preparation, selector draw, marker, counters, token, latches, read pairs, reader and choice. The supplied joint law \(\mu\) covers \(q_1\), both selector draws, readiness \(u_i\), funding, delivery bits \(d^w_i,d^r_i\), marker-read delivery and the policy seed, across both attempts. It may correlate these fields. It is fixed before \(t_o\) of attempt 1 and is common to both settings and both stock arms.

**Reference preparation \(\mu_0\)**, fixed here before execution: \(q_1\) uniform, the unique invariant law of the projected flip (R5). Full readiness, funding and delivery. Selector draws independent of everything else and of each other, with weight \(p\). A policy seed independent of everything else.

**Choice policies.** (i) Fixed: \(d=\text{read}\) or \(d=\text{withhold}\) in both attempts. (ii) Record-dependent: \(d\) a stated function of the accessible \(t_w\) record and the seed.

**Complete record per attempt.** Preparation and selector records; eligibility; delivered settings and timing; counter inputs and final values; threshold pulses, contact times \(\tau_i\), refusals; token and charge transfers; \(W_i\), \(R_i\) with identities and \(\bot\); choice and seed; marker status; work ledger. Three access levels are declared for the audit in §4: (α) detector flags and identities only; (β) α plus contact times and counters; (γ) β plus preparation and selector records.

## 4. Assessed quantities

Each is reported separately, per setting, per stock arm and per choice policy.

- **Q1 Exclusive persistent events.** On the admitted sector and for each route and marker status: at most one port with \((W_i,R_i)=(1,1)\) and matching identity, no double write, and \(R_i=W_i\) whenever both reads are delivered. A failure is reported with a witness state.
- **Q2 Conditional detector-event probabilities.** \(\Pr(\text{persistent event at port }i\mid m,\ d=\text{read})\) for each marker status \(m\), as a function of \(p\) and \(\mu\), with the full mass on statuses and \(\bot\) retained. Compared with B's conditionals.
- **Q3 Marker branch weights.** Whole-attempt weights of \(a\), \(b\), outside-range and each failure status on the read route, and the unread weight on the withhold route, compared with B's half weights through R7. Also tested: whether these weights depend on any detector field.
- **Q4 Complete earlier unconditional marginal.** The law of the complete \(t_w\) record, summed over every late status, compared across fixed routes and across the two policy classes (R8). Separately compared with B's unconditional marginal \((1/2,1/2)\). The route-conditional earlier law under a record-dependent policy is reported as a selection effect, distinct from the policy-summed marginal.
- **Q5 Full successive record law.** The joint law over both attempts of (complete \(t_w\) record, \(d\), \(m\), \(t_r\) record), including failures. Reported: its total-variation distance to B's product law; whether attempt 2's conditional law given attempt 1's complete record differs from its marginal; and the temporal frequency over the two attempts beside the one-attempt marginal.

**Ledger and marker-information audit.** Count every booked attempt, every failure status and every unused resource. Score on all eligible attempts. Report post-selection on delivered reads only as a labelled conditional, with the excluded mass stated. For each access level α, β, γ, report the conditional law of the selector draw \(s\) given the \(t_w\) record under \(\mu_0\) and under general \(\mu\). Classify the tick-5 read at each setting as the only access to \(s\), as partly redundant with earlier fields, or as fully redundant, where \(s\) is a function of the earlier record. Flags, contact timing, counter values and preparation records are all included.

## 5. Record-preservation invariant

Let \(Z\) be the committed record registers of an attempt at \(t_w\): source and store occupations, \((F_i,L_i)\) for both ports, the \(t_w\) read-pair positions, port and attempt identity, validity status and contact-time log. Decompose the operation from \(t_w\) to \(t_r\) into the finest scheduled steps of the model: each gate application, clock step and scheduled contact, and for the oscillator contact every time in its interval.

- **(P) Update invariance.** For every admitted state at \(t_w\) and every intermediate step, the projection onto \(Z\) equals its value at \(t_w\). For the continuous contact, the generator at every time in tick 5 contains no term acting on \(Z\).
- **(I) Contact isolation.** Every contact engaged between \(t_w\) and \(t_r\), other than the scheduled \(t_r\) read, has support disjoint from \(Z\) and from every register coupled to \(Z\) in that interval. The \(t_r\) read acts on \(Z\) only as the latch-controlled swap of R3, which leaves \(Z\) unchanged.
- **(E) Endpoint readback.** The \(t_r\) readback equals the \(t_w\) record with the same identity.

Given K1's absence of other detector contacts in the interval, (I) implies (P), and (P) implies (E). The criterion for record preservation is (P). A temporary rewrite followed by restoration, the two-swap pattern of R11 applied to \(L_i\) and a hidden register, satisfies (E) and violates (P) at the intermediate step. An endpoint comparison therefore cannot detect it, and the stepwise check can. (I) is reported separately: a reader that copies \(L_i\) into its own register and later uncopies it satisfies (P), violates (I), and makes the marker kernel depend on the detector record. R8's earlier-marginal invariance concerns the law fixed at the earlier cut and holds without (P). Q4 and (P) are therefore assessed independently.

## 6. Decision rule

Verdict text is generated from the computed quantities and printed only when every control in §7 holds.

- **Q1, (P), (I), (E):** *holds* on the admitted sector, or *fails* with a witness state.
- **Q2–Q5**, each in one of four tiers:
  - *reference match:* exact agreement with B under \(\mu_0\) at both settings simultaneously, for the stated values of \(p\). Agreement that requires \(p=1/2\) is recorded as a selector input.
  - *supplied-law match:* exact agreement attainable only by choosing weights in \(\mu\) beyond \(\mu_0\). The required weights are reported, and the match is classified as a supplied input.
  - *mismatch:* no \(\mu\) common to both settings gives exact agreement. The minimal total-variation distance over such \(\mu\) is reported.
  - *undetermined:* the quantity depends on a field the construction leaves unspecified. That field is named.
- **Exactness.** All values are exact: \(\cos(\pi/3)=1/2\), \(\cos(\pi/2)=0\), integer counters and finite enumeration. Floating-point output is not accepted as an exact zero, an equality or a distance.

## 7. Controls and countercontrols

Each can fail. A failed or vacuous control voids every verdict that depends on it.

| ID | Construction | Required behaviour | How it can fail |
| --- | --- | --- | --- |
| C1 | \(p=1\) (reference \(a\) only), reader withheld | Reproduces the capture table and \(\beta\) at both settings and stocks ([CAP L17–L22](../native-producer-capture-marker-914-20261202/2-ENERGY-SENSITIVE-CAPTURE-RESULT.md#L17-L22)), and the \(N=2\) alternating-history distance ([CAP L61](../native-producer-capture-marker-914-20261202/2-ENERGY-SENSITIVE-CAPTURE-RESULT.md#L61)) | The merged clock or added contacts change the detector schedule |
| C2 | Detector fields summed out | Marker weights and conditional energy contrasts on the action and withhold routes reproduce [ERA L31–L38](../native-producer-capture-marker-914-20261202/3-ALTERNATIVE-ERASURE-RESULT.md#L31-L38) | Moving the read to tick 5, or the detector, alters the marker state or kernel |
| C3 | Declared isolated reader | (P), (I), (E) evaluated on it | Any of the three fails |
| CC1 | Reader variant: swap \(L_i\) with an ancilla at one tick-5 step, swap back at a later one | (E) holds and (P) is reported violated at the intermediate step | The stepwise check passes it, which makes the check vacuous |
| CC2 | Reader variant: copy \(L_i\) into the reader register, later uncopy | (P) holds, (I) is reported violated, and the marker kernel's dependence on \(L_i\) is reported | (I) passes it, or the dependence goes unreported |
| CC3 | Reader variant: flip \(L_i\) without restoring it | (E) and the identity-matched readback report invalid at \(t_r\) | The readback scores it as preserved |
| CC4 | Preparation variant: selector trace in an accessible preparation record | The audit reports \(s\) determined by the \(t_w\) record at access level γ | The audit misses it |
| CC5 | Policy: \(d=\text{read}\) exactly when \(W_0=1\) | Route-conditional earlier law shows the selection imposed by construction. The policy-summed earlier marginal equals the fixed-route marginal | Either relation is violated (a bookkeeping error) |
| CC6 | Full finite update with all added registers | Exhaustive check that it is a permutation and that each attempt's total mass is one | Non-injective step, or lost or double-counted mass |

## 8. Invariant → checkpoint table (§A.41)

| Invariant asserted | Checkpoint |
| --- | --- |
| \(t_S=t_o\); marker window before \(t_o\); no detector contact in tick 5; choice written after the \(t_w\) read and before the reader contact | K1: schedule check against R10 and R1, recorded in the result |
| Integer increments and no wrap for every energy pair and stock | K2: enumeration of \(x^{\rm in}+ke_i\) for \(k\le4\) |
| Marker isolated from its window through tick 5; no transfer edge reopens before \(t_r\) | K3: contact graph per interval |
| (P), (I), (E) | K4: stepwise evaluation on the admitted sector, with C3, CC1–CC3 |
| Reversibility with the added registers; exact arithmetic | K5: CC6 |
| All attempts and statuses counted; post-selection only as a labelled conditional | K6: mass accounting per attempt and per status |
| Detector and marker sub-results unchanged by the combination | K7: C1 and C2 |
| Marker-information audit covers flags, timing, counters and preparation records | K8: audit at α, β, γ, with CC4 |
| Record-dependent choice treated as selection | K9: CC5 |
| \(\mu_0\), settings, stocks, bins and benchmark fixed before execution | K0: this plan's accepted hash in PLAN-REVIEWS.md |

## 9. Outcome classes

These are stated before execution. The headline is generated from the per-quantity verdicts, and several classes may apply at once, per setting.

- **Unified, scoped positive.** (P) holds and the controls pass. The tick-5 read is the only access to \(s\) at access level α. Q1 holds. Q3 and Q4 reach a reference match, with \(p=1/2\) as a selector input. Q2 and Q5 reach a reference match.
- **Records preserved, law not matched (scoped negative).** (P) and Q1 hold, and at least one of Q2–Q5 is a mismatch or only a supplied-law match.
- **Endpoint-only preservation (negative).** (E) holds and (P) fails for the declared reader.
- **Record not preserved (negative).** (E) fails.
- **Not a late access.** At a setting where the audit finds \(s\) fully or partly determined by the \(t_w\) record, conditioning on the tick-5 read is reported as conditioning on information already recorded, at the access level where it appears.
- **INCONCLUSIVE.** A hypothesis of §2 fails for the combined construction, for example \(t_S\ne t_o\), a wrap, or a reopened edge. Or a quantity is undetermined. The first unresolved input is named and no verdict is printed for the quantities that depend on it.
- **VOID.** Any control in §7 fails or is vacuous.

## 10. Out of scope and source obligations

Out of scope: any design search over the selector weight, the bins, the counter calibration or the clock. The angle request and the Sham preparation. The precharge arm as a fitted input; it is carried only as the capture result's stipulated preparation. Main §1.3 diagnostics. Physical claims of any kind.

Source obligations: physical production and timing of the matched incident preparation and delivered setting on a pinned native inlet. The energy-to-capture coupling: a physical transducer from port energy to counter increment with its threshold contact, coupled to the token and funded latch. The probability law: the selector law \(p\), the readiness, delivery and priority laws, and any selection or relaxation to them. Also the two-reference marker preparation, its isolated late reader, renewal of stock and durable records. Physical measurement sourcing remains **NOT PASSED**. QPHEN (#1210), H-Bell's O-K2 (#1060, #914) and QX-6 (#1210) keep their gates, and so do the existing deferred statuses. [Capture stop](../native-producer-capture-marker-914-20261202/2-ENERGY-SENSITIVE-CAPTURE-RESULT.md#L69) · [Erasure stop](../native-producer-capture-marker-914-20261202/3-ALTERNATIVE-ERASURE-RESULT.md#L74)

## 11. Review and execution

One independent non-author reviewer reviews this exact file and records the verdict and SHA-256 in [PLAN-REVIEWS.md](PLAN-REVIEWS.md). Execution starts only on a separate owner approval after acceptance. The deliverable is one analytic result note, `1-DETECTION-ERASURE-UNIFICATION-RESULT.md`, with the per-quantity verdict table and K0–K9, followed by an independent result review. A finite enumeration used for K2, K5 or CC6 is stated with its command and expected output if a claim rests on it (§A.42 item 1).
