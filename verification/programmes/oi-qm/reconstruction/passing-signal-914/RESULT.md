# On rounded Q a signal leaves a mark after both actuators have fired

[Scope](SCOPE.md) · [Admission](ADMISSION.md) · [Controls](CONTROLS.md) · [Exact method](METHOD.md) · [All designs](designs.tsv) · [Prediction](PREDICTION.md) · [Commands and hashes](RUNS.md)

**Goal link (§A.47).** As an embedded observer changes through its own observations, what necessary restrictions govern which distinctions it can acquire, retain, combine and use together in subsequent physical actions? Here the recipient should act once on either sign after local passage and stay silent on vacancy.

**Author finding.** None of the 24 supplied designs meets the contract. Every one starts both actuators on an empty trial. Two designs do show a detector-dependent write, a three-way distinction through cuts 7–9 without a clock label and free return of the holder through that interval. The incoming disturbance has already started both actuators at 5. It also leaves a nonblank lag in the prescribed clearance region. In the first ranked example even the apparently correct new action at 11 has zero input from both designated parents.

The [physical source stop](ADMISSION.md) comes first. The results below concern exact conditional histories on centered rounded Q. They confer no authorization, result acceptance or general limit on observers.

## Why every empty trial fires

The [recorded vacancy histories](base.json) give a direct exclusion independent of any interpretation of the mark. The table covers both patch sizes because empty launches coincide. It covers both signs of d within each relative polarity. T is the first tick at which D and R+u have the same nonzero current in each channel. Each listed act starts from a blank pair.

| Reader shift q | Polarity | T | (T+q) mod 6 | First B starts, both | First A starts, both |
|---|---|---|---|---|---|
| 0 | d = r | 2 | 2 | 6 | 7 |
| 0 | d = −r | 8 | 2 | 12 | 13 |
| 2 | d = r | 6 | 2 | 10 | 11 |
| 2 | d = −r | 0 | 2 | 4 | 5 |
| 4 | d = r | 0 | 4 | 2 | 3 |
| 4 | d = −r | 4 | 2 | 8 | 9 |

Here is the mechanism, read directly from the [local equations](local.json) and the [specified geometry](ADMISSION.md). Before T the isolated D currents are jd, 0, −jd, 0 repeating. The square follows its six-tick orbit. Until the first common drive, the only site shared by D and its square as an exterior face neighbour is C = D+z, between D and R+u. Shared exterior neighbours of the two squares see opposite currents from the two R+v corners. Every other exterior sum has magnitude at most one. Thus the free timetable is valid up to this contact.

Write s for the equal currents at T, with relative ticks counted from T. C at 1 is s. Recall that the drive G takes ±1 to 0 and ±2, ±3 to ±1.

* **Phase 2.** The b diagonal has current s and the a diagonal has lag s. At 1 the two b inputs at each a site round to s and the lag cancels it. At 2 D and the b diagonal each have current −s. The single unit from C at 1 changes no drive there. At 3 C gives G(−2s)−s = −2s and the a diagonal gives −s. B and A+u each see C and one a corner. At 4 both give G(−3s) = −s. At 5 A gives G(−2s) = −s.
* **Phase 4.** The a lag is blank. At 1 both a corners and C carry s. At 2 B and A+u each give G(2s) = s. At 3 A gives G(2s) = s.

In both cases the last A update has blank lag and only B and A+u nonzero among its six parents. R+v supplies zero. The other channel has reversed signs. These are two readings of the registered vacancy equations, with every signed case retained in the data. The clash needs no signal or external command. In particular q = 2 and d = r produces both false actions exactly on the booked tick. A timing filter alone cannot certify the opportunity.

## Which checkpoint fails first

The [decision table](assessment.json) applies the separate prerequisite order. The following earlier requirements also exclude every design.

| Designs | Count | First failure |
|---|---:|---|
| n = 1 | 12 | The free front reaches layer 3 at one site, (1,1,1), missing both H. |
| n = 2 except q = 0, r = −d | 10 | No effective joint update on a changed path to H through 7. |
| n = 2, q = 0, r = −d | 2 | At cut 7 the free B pairs are (−x,0). The A pairs are (0,−x). |

For the ten middle cases both H have current x at 3, just as with both D removed. Neither H has another sign-dependent current through 7. At q = 4 and d = r there is a current at 7, but it is already there on vacancy. At the first arrival the three incident unit inputs have sum 3x. When only the detector unit is added, it changes the sum to 2x or 4x, both giving x. The [complete input comparisons](contacts.json) retain changes from disturbed stock as well. A nonzero mixed update elsewhere does not guarantee joint writing at H.

**Transit and clearance.** In the [emitter alone](emission.json) the successive numbers of front currents on layers 0 to 3 are 7,6,3,1 and 19,18,15,10. At n = 2 both H are hit. At 3 there are also ten currents on layer −5 and fifteen lag-only sites on each of layers −4 and 2. The central moving sample still carries x through tick 6, while the moving sample starting at (2,−2,0) loses it at 1. H itself has blank free pairs at 7–9. The positive and negative launches each leave 4,4,2,2,4 occupied pairs in the 22-site clearance region at cuts 7–11. Thus the distance from that region to the free support is zero at all five cuts. At n = 1 the corresponding counts are 2,4,6,10,8. The n = 2 free current at H returns at 13. No finite translation or indefinite separation is inferred.

**Finite edges.** A [body-diagonal plane][plane] gives a multiple of three in the neighbour sum. Without crossings, adding such a contribution shifts the rounded drive by that exact integer quotient. The finite rim need not have that property. In the ranked positive trial the first failures of addition at 3 occur at (3,−1,1) and (3,0,0). Blank, emitter, apparatus and predicted parent sums are 0,1,1,2. The [L4 test](CONTROLS.md) gives E = −3, no net representative crossings and defect +1. Their backward regions meet respectively three and three rim sites and five and four omitted sites on the initial front plane. On negative input the sites are (−1,3,1) and (0,3,0) with signs reversed. This is a local mixed response. It does not identify the cause of the later mark by itself.

## A real mark, too late for a clean test

Select (n,d,q,r) = (2,−1,0,1) by the registered rank. Its other deepest competitor is (2,1,0,−1). In either design let j = dx. For x present the pair at H in channel j is successively (0,−x), (−x,0), (0,x) at 7,8,9. The other H stays blank, as do both on vacancy. Both slots of the six live inward neighbours agree with live vacancy from 7 through 13. Both H have zero rounded drive at 7 and 8. There can be nonzero side inputs. For example on the selected positive run the − channel at 8 sees −1 at (1,2,1) and +1 at B, which cancel. The + channel sees a sum −1, exactly at the edge of the zero-drive bin.

**Joint update.** In the selected positive run the marked H is (0,2,1). At tick 6 its entire input consists of −1 from D at (0,3,1) and −1 from B at (0,2,2), with zero lag. Its next current is −1. The matched no-source substitution for B alone gives 0 at H. The matched no-D substitution for D alone also gives 0. In the negative run the mark is at (2,0,1) with both inputs +1, output +1 and both substitution results zero. The mark itself is an L4 departure with E = 3x, zero crossings and defect −x. The [routes](contacts.json) trace it to the launch and D. For example the positive sign changes successive currents on this actual chain from tick 0 to 7 relative to vacancy.

```text
(-2,0,2) -> (-2,1,2) -> (-2,2,2) -> (-1,2,2)
          -> (0,2,2) -> (1,2,2) -> (0,2,2) -> (0,2,1)
```

The path passes through B, A and back to B. At 5 the +1 at this A and −1 at (−1,2,2) cancel in B's sum. Its lag +1 supplies the ensuing −1. The D input at 6 returns from its +1 at 4 with a subthreshold sum of 1. These equations show why a changed input along a path need not be individually decisive. The two substitutions above establish sensitivity at the write. Without D, both H are blank at the holding cuts.

**Record criterion.** For each fixed design x is available from the target, and all alternatives share the complete initial complement and blank holder. The ordered H pairs distinguish all three alternatives even when pooled across times in these two designs. This meets [M1 at 7, M2 through 9, M3 and NoPrior][record] on the stated triplets. The four n = 1, q = 0 cases also pass the bare clock-free decoding and free return checks, but have a changed inward pair at 7 and fail the free transit requirement. All other primary designs fail clock-free decoding. The [standalone checks](observations.json) grant no clearance by virtue of a decodable mark.

## How the apparently correct action arises

The selected design has both B starting at 4 and both A at 5 on either sign, even with the reader removed. In the positive run the two A face sums at 4 are 4 and 2, both giving +1. Already at 4 the positive D differs from free oscillation. The negative R differs at 5. At 7 an early coincidence cannot be judged by the free reader table. For example at (2,−1,4,−1) and x positive, the + bridge at 7 sees H = 1, an altered R = 0, A = −1 and zero elsewhere, including lag. The drive vanishes. It had already started at 2. At 9 its six currents are (−1,0,0,−1,−1,−2) with zero lag, giving −2. This preparation supplies no isolated late opportunity.

For the ranked design the following are the **actual matching-channel equations**. Order is +X,−X,+Y,−Y,+Z,−Z. The two stored signs are shown separately. They also agree under axis exchange and negation.

| x | Output | Input tick | Six currents | Lag | Next current |
|---|---|---:|---|---:|---:|
| +1 | B+ | 9 | (0,0,0,−1,1,0) | 0 | 0 |
| +1 | A+ | 10 | (0,0,−1,0,0,−1) | 0 | −1 |
| −1 | B− | 9 | (0,1,0,0,−1,0) | 0 | 0 |
| −1 | A− | 10 | (1,0,0,0,0,1) | 0 | 1 |

The A starts at 11 have B = R+v = 0. In the positive run (2,2,2) and (2,1,1) provide both nonzero inputs. In the negative run they are (2,2,2) and (1,2,1). Both terms are needed to cross the rounding threshold in each equation. This does not establish how an intervention at H would affect either term. The opposite actuator still has a nonblank lag at 10 and does not start anew at 11. In either present case the complete list of starts is both channels at 5, then the matching channel at 11. On absence it is both at 13. Counting only the start at 11 would give a misleading success.

At cut 9 the ordered A pairs alone already separate the triplet. The later [access test][access] at B, A and their union gives later decoding and screening, but fails earlier ignorance. The disabled-reader comparison first differs in B at 6 for each sign. Its H label is lost, and the four early starts over the two signs remain. The wider comparison has 44 differing (x, site) combinations at 9 across the triplet. None of the 60 [phase and polarity comparisons](phases.json) matches the full H,B,A histories. No isolated recovery is established. No design qualifies for the sham, erasures, transfer or sign substitution. [No edit histories](edits.json) were run. Causal redirection by changing the mark remains untested.

**Other copies.** At 9 off H, 33 sites each distinguish all three alternatives by their pair. Separate sets of 19, 19 and four sites single out positive, negative and vacancy respectively. Two different singleton partitions suffice jointly. Within four steps of either A the counts in that same order are 15, 18, 18 and four. These are mathematical comparisons on the triplet. For the positive act at 11 the exact current ancestors at 9 include five sites distinguishing all three alternatives and 3,3,1 singling out each alternative. Nine currents in that slice differ from vacancy. The [ancestry tables](ancestors.json) retain each earlier layer, with [continuous differences](observations.json) distinguished from geometric reach. The examiner of a full pair could always invert the history. No mechanism for collecting arbitrary copies or resetting the apparatus is supplied.

## Reserved checks

The [prediction](PREDICTION.md) was recorded before either release change or the relay. [Challenge results](challenge.json) include all starts and [local inputs](challenge-local.json) through 13.

**Rear load removed.** Both H are reached at 3 and the free field fails clearance, as predicted. The H pairs still identify x without a time label, with renewed drive. For present x, H in the opposite channel carries −x at both 7 and 9 where free return would reverse it. The matching H changes from 0 at 7 to −3x at 9. The predicted actuator histories were wrong after 5. At ticks 5,7,9,11,13 the matching actuator currents are (x,0,−2x,−x,x), the other currents (x,−x,0,−2x,0). Both start at 5. There is a second start on the matching channel at 9 and on the other at 11. The smooth tail extrapolation fails.

**Delayed release.** The first H arrival shifts to 4. Both H are blank at cuts 7–9, yet the free B current at 7 is −x. Every predicted actuator slot agrees. For x present each A has currents x, −x, x at 6,8,12 respectively and j at 13, all others zero. Starts occur at 6 and 12. Every face edge changes coordinate sum and time by one in parity, every lag edge changes time by two. Thus moving the loads alone to lag splits the incident currents from the receiver into independent parities of coordinate sum plus tick. The reversed lag releases the original front at 1. The resulting two slots at 13 can contain both the delayed current from 12 and the apparatus current at 13. Superposing the two sectors here does not imply general additivity. Both alternative vacancies reproduce the unmodified empty trial, as predicted.

**Fixed coincidence relay.** Keep the two 16-bit slots per site, supports, inputs, residual field, feedback and deadlines. Charge four fixed drive changes, one at each B and A, each with two selected face inputs and sign comparison on every tick, including unsuccessful opportunities. On either sign the first change from Q occurs at B at 4. The three incident x inputs gave x in Q. R was zero, so the relay gives zero. This happens also on the stored Q emitter-only input, blocking transfer of that free-clearance reference to the relay. No extra relay emitter run is counted or assumed.

Both actuators are silent for all nine relay histories. With D and squares, the first B start for a sign is on its own channel at 12. Without D it is on the other channel at 6. Without squares it is again on its own channel at 12. For vacancy B stays blank in all three cases. In the intact positive case the bridge current at 12 is +1 but R+v then supplies zero, giving no act. The intact relay and its reader-disabled comparison agree at H,B,A through 9 but disagree in 42 off-square (x, site) combinations in the wider comparison. Neither holds a distinction throughout 7–9. The relay avoids the false acts but misses both signs. Q itself is classical deterministic dynamics. The comparison cannot establish a quantum advantage or exclude other wiring.

## Price and scope

The selected present launches pay for two 19-site patches, two detector sites and four occupied reader slots on two prepared squares. All other slots must be blank, including 16 initially blank pairs in the 22-site zone. Position, relative phase, polarity and one common release are supplied. The preparation history before the two supplied slots is unknown. The schedule pays three ticks to reach H, four more for the proposed write, two for holding, two for the booked action and two for monitoring. No native cost of preparing the stock or recognizing the booking has been supplied.

| Present launch unless marked empty | Occupied slots at 0 | Distinct sites visited | Occupied slots / sites at 13 | Sum / maximum absolute value at 13 |
|---|---:|---:|---:|---:|
| Q, selected | 44 | 223 | 94 / 94 | 102 / 2 |
| Q, empty | 6 | 28 | 22 / 22 | 22 / 1 |
| Q, D absent | 42 | 207 | 85 / 85 | 93 / 2 |
| Q, squares absent | 40 | 201 | 82 / 82 | 86 / 2 |
| Q, emitter alone | 38 | 194 | 102 / 102 | 110 / 2 |
| Q, rear absent | 25 | 375 | 214 / 214 | 222 / 2 |
| Q, delayed release | 44 | 188 | 82 / 74 | 90 / 2 |
| Relay, selected | 44 | 239 | 129 / 129 | 138 / 2 |
| Relay, empty | 6 | 22 | 16 / 16 | 16 / 1 |
| Relay, D absent | 42 | 214 | 108 / 108 | 119 / 2 |
| Relay, squares absent | 40 | 223 | 119 / 119 | 127 / 2 |

For the selected positive run 129 previously visited sites are blank at 13. On the last step 71 lag positions and 94 current positions changed. The complete ledgers keep all debris, including unused outputs. No physical removal, export, recovery, repeat cycle or reset is implemented. Counts and magnitudes have no established conversion to energy.

**Derived under the stipulated Q and starts.** The local responses, false starts, conditional retention and delayed parity prediction follow from the integer update. The stronger post-passage action contract is incompatible with all 24 registered designs. This leaves other starts and mechanisms open. No revision of the OI foundations follows.

**Supplied premises and unresolved physics.** Opposed displacements motivate a finite release without a signed offset. A period-four detector and a period-six square offer a local contact mechanism. Their coexistence also causes the empty-trial failure. Independent access to this stock, phase, whereabouts of earlier copies, loading law, selection weights and physical opportunity remain unresolved. A native preparation explanation must account for the same recipient on empty trials. A label at 9 or one correct start at 11 cannot stand in for that history. The result supplies no empirical agreement, path-amplitude law, Born selection, Bell or quantum incompatibility result, particle identity or gravity claim. Retain the OI-superset objective including quantitative checks against performed experiments with uncertainties. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Existing unrelated stops remain in force.

[plane]: https://github.com/amaybaum/incompleteness/blob/a568a11c6baf2297adc56b6e7ff1ed2aaedbee44/verification/programmes/gravity/drafts/g3-w1-20261120/RESULT.md#L69-L84
[record]: https://github.com/amaybaum/incompleteness/blob/a568a11c6baf2297adc56b6e7ff1ed2aaedbee44/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/lean/MeasRec.lean#L21-L49
[access]: https://github.com/amaybaum/incompleteness/blob/a568a11c6baf2297adc56b6e7ff1ed2aaedbee44/verification/programmes/oi-qm/reconstruction/meas-move-914-20261207/lean/MeasMove.lean#L42-L56
