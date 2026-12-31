# Which differences between two exposures can a reader recover?

**Goal link (§A.47).** As an embedded observer changes through its own observations, what necessary restrictions govern which distinctions it can acquire, retain, combine and use together in subsequent physical actions?

[Owner authority](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7711313608) · [Approved scope](PLAN.md) · [Independent plan review](PLAN-REVIEW.md) · [Registration](TESTS.md) · [Prior work](ASSESSMENT.md) · [Proof boundaries](BUILD.md)

## Main finding

In the marked interferometer, a reader counting **how many** new edges occur at each port cannot recover a phase dependence by combining its two readings if the complete count law is flat at each time. The physical restrictions on which second words can follow which first words force this conclusion. A reader that can also test **which contact** wrote twice has access to a different event. In the very same apparatus the probability of a repeat at one of the two B contacts distinguishes three preparations that present the same two-mode density operator.

This conditional result locates the difference in a specific subsequent operation. A reader can retain a physical address and check whether the second address matches it. The reader never needs to know which optical sign the address denotes. Discarding that address at the interface leaves a different set of possible questions. A display of counts alone leaves open whether another part of the apparatus still has access to the contact addresses.

| Branch | What was decided | What remains supplied |
|---|---|---|
| [D3 · Marked counts](D3.md) | One common quantum history model suffices for the flat counts. The contact comparison defeats a common two-mode description of the refined histories. | Optical transfer, isolation, three calibrated gaps, recovery and reader resources |
| [D1 · Changing bias](D1.md) | An earlier load can still matter even when all tested edge histories fit. Matched separate load diagnostics also admit a law that fails the history test. | Joint origin law, mirrored donors, driven contacts and timing |
| [D2 · Timing memory](D2.md) | Even exact local timestamps on all first pulses cannot solve the two-site task when a silent site lacks a readiness distinction. | Clock, status access, pulse delivery and a timely action channel |

These are three variants of one experimental reference. Only the two D3 readers are compared on the same marked histories. The D1 load laws and D2 timing test have their own registered interventions. No inference here requires combining those variants into one preparation.

## D3 · Where cancellation is protected

Use [the installed analyzer](https://github.com/amaybaum/incompleteness/blob/8fa85b117e43c9ccac5552c86a032a8c718eca97/verification/programmes/oi-qm/reconstruction/beam-splitter-914/MODEL.md#L63), fixed wiring within an attempt, both assignments and the two waits. B contains two physical writers and B′ one. Write $(n,b)$ for the number of new B edges and the B′ bit. For the second packet, the possible clean words obey the following restrictions even before the single-time tests. Entries list upper bounds on support.

| First word | Possible second words |
|---|---|
| $(1,0)$ | $(1,0), (2,0), (1,1), (2,1)$ |
| $(0,1)$ | $(0,1), (1,1)$ |

Only $(1,1)$ can belong to either row. For every other column its marginal fixes its unique entry. Subtract those entries from the two first-word totals to fix the two remaining entries. Thus flat complete marginals force a flat joint law. Vacancy has its own blank second word. This inference needs no assumption that swapping detector labels alone erases phase. It would fail as an argument if more than one ambiguous column became possible.

[The detailed argument](D3.md) connects this support to actual thresholds, checks the possible extra edges and gives a nonempty regime. In the regime passing the tests, compare two questions for a second packet at either delay. Each rate below is per original clean opportunity. Include cases where B′ also writes.

| Fair input pair | Some B contact responds in each slot | The same B contact responds in both slots |
|---|---:|---:|
| 0° and 180° | 1/2 | 1/4 |
| 90° and 270° | 1/2 | 1/2 |
| 60° and 240° | 1/2 | 3/8 |

The last pair uses the unchanged rule on the protected continuation. These values exclude repeats at B′ from the definition of the event. Compare the [unmarked result](https://github.com/amaybaum/incompleteness/blob/8fa85b117e43c9ccac5552c86a032a8c718eca97/verification/programmes/oi-qm/reconstruction/phase-histories-914/RESULT.md#L1) only after matching the event being counted. The same numerical contrast occurs at a different physical resolution.

**Quantum assessment.** For the stipulated common input and evolution, a positive history effect $H$ has probability $\operatorname{tr}(H)/2+\operatorname{Re}(e^{i\phi}H_{01})$ in the path basis. Constancy at the two opposing real and imaginary phase pairs fixes both observed quadratures of that interference term to zero. Scalar effects $pI$ for the flat records exhibit one normalized positive family, with common first sums for all later choices. Other untested operator components need not be determined. This is a representation of counts. The finer event above would have to average to $\operatorname{tr}(H)/2$ in **every** opposite pair. Its three different averages forbid any such effect even with internal memory. A supplied extra phase-bearing input, or failure of isolation, changes the hypothesis.

There are two distinct mechanisms behind these statements. A restriction on reachable count pairs fixes the classical joint distribution once both marginal distributions are given. An equal-density input to a quantum instrument constrains every event it can actually report. The conflict at fine resolution occurs in an ordinary stateful threshold model. It supplies no evidence of a new quantum interference law or of a failure of quantum mechanics in general.

## D1 · Physical dependence can survive compatible records

Use one retained within-half offset, the local inner donor sum $R$ and the outer sum $T$, with addition modulo three. The conversion and mirrored loads are supplied. The first readiness half is set by whether $R$ vanishes. The later half is set by whether $R+T$ vanishes. At fixed $T=0$ and the same fine offset, change $R$ from 0 to 1 under a bright port 0 exposure. The first edge stays at port 0. The later packet response moves from port 0 to port 1. Both alternatives have positive weight in each example. Thus a successful history fit need not certify removal of the earlier influence.

The [matched populations](D1.md) agree even on the separate later sum distribution. Each produces a fair second singleton under either packet delay. They differ in how the two contacts in time are related.

| Fair input pair | Population A, port 0 twice | Population B, port 0 twice |
|---|---:|---:|
| 0° and 180° | 1/4 | 1/4 |
| 90° and 270° | 1/4 | 5/16 |
| 60° and 240° | 1/4 | 9/32 |

Population A satisfies the full bright-fixed child rows at this resolution. Population B violates them despite its separate passes. The two laws demonstrate that the specified separate diagnostics leave the joint distribution undetermined. A user with access to a distinguishing joint loading or transition log already has an extra observation. The archived wave provides the contact values. Coupling them to the bias during stable and physically isolated windows, avoiding unintended writes during changes and selecting either preparation law remain separate obligations.

## D2 · A missing first pulse is itself an observation

Keep the unmarked apparatus returning to its old gap. With the rapid-loss margin, a second balanced packet writes locally exactly for the initially balanced-ready gaps. Consider a reader with the same status on silent starts.

| Local first dose | No local pulse | No local pulse and a later local write | Chance of a later write given no local pulse |
|---|---:|---:|---:|
| 0 | 1 | 1/2 | 1/2 |
| 1/2 | 1/2 | 0 | 0 |

The middle two columns use original attempts. The last column tests the required conditional predictor. A shared predictor cannot assign two probabilities to the identical silent prefix under one future packet program. Even retaining the finest possible timestamps on actual pulses leaves this conflict. Consequently no choice of retained pulse-time classes solves the full task with this interface. The obstruction occurs at each site in the respective phase starts.

[The exact silent-cell criterion](D2.md) identifies the missing information. For a pre-existing status that is stable across these silent interventions, each readable silent class must separate the two readiness halves up to null mass. This condition also suffices **for prediction in that cell**. It grants neither an available readiness sensor nor a timely action at the site. Prediction on firing prefixes has a separate timing and resolution test. Giving access to another site's time, direct readiness or a later reply changes the question. A physical prediction must be made before the next pulse can inform it.

There is also a cost to solving just the firing-site problem. Under a common successful predictor, every firing prefix seen at balance must predict a packet response with certainty. At full local dose the no-response mass of 1/2 must therefore occupy other firing prefixes. Those prefixes alone distinguish the first bright–dark mixture from the balanced mixture by at least 1/4 of the original opportunities. A richer first record could make the predictive task easier while ending the apparent equivalence at time one.

## Scope, controls and interpretation

* **One origin per opportunity.** In each variant let $w_c$ be the original mass of the clean class for the program, and keep the weights $w_j$ of all other disjoint cases. For a recorded event $E$ the total is $w_c p_c(E)+\sum_j w_j p_j(E)$. Track missing records, loss, silence, multiple edges, spontaneous, premature and late events, qualification errors, unready sites and repeated marks. Leave unmeasured components undetermined. A clean contrast need not persist in an uncontrolled mixture. No all-attempt rate is inferred from successful detections alone.
* **What the apparatus would need to do.** A powered recorder must preserve earlier words, deliver pulses before their deadlines and implement a comparison that changes when its relevant input is removed. A bit known only to the analyst earns no service claim. The matched classical alternatives use the same memory, energy, controls and deadlines. The quantum comparison permits internal memory with a common independent initial apparatus. It does not assume independent outcomes across time or reduce a general quantum instrument to exclusive classical routing. [Diagonal routing](https://github.com/amaybaum/incompleteness/blob/8fa85b117e43c9ccac5552c86a032a8c718eca97/verification/programmes/oi-qm/reconstruction/beam-readiness-914/L6.md#L57) requires its own occupation and service hypotheses.
* **What the history language contributes.** For fixed starts and controls each model uses an ordinary probability law on complete classical histories. A count may identify histories that the address comparison separates. Forgetting a label, physically erasing a correlation, and preventing a usable future interaction are distinct operations. The [literature assessment](ASSESSMENT.md) explains why this is insufficient for the action phase in a sum over paths, decoherence for a general history family, Sorkin's quantum measure, or an Everettian interpretation. The contrast between readers is testable in a specified model. No inference about the number of actual worlds follows.
* **What is still missing.** The supplied optical and preparation laws, relation between lattice time and physical contacts, measured timing and actual accessible recorder channels are unresolved. These tests neither derive microscopic capture nor select Born probabilities. There is no general no-go result for observers, instruments or OI, and no proposal to adopt a new physical premise.

The [Lean evidence](BUILD.md) covers the named inequalities, counts and prediction conditions. The apparatus identifications, statistical applications and operator comparisons are analytical. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. OI-superset and all unrelated stops remain in force. Claude remains suspended.
