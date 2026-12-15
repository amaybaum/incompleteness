# What the recipient can distinguish and use

[Result](RESULT.md) · [programs and tests](REGISTER.md) · [atom assignments](atoms.tsv) · [all comparisons](laws.tsv) · [counts](counts.tsv) · [clocks](clocks.tsv)

**Goal link (§A.47).** For [#914][index] and [#1958][guide], does the same local process that receives a distinction preserve it for a later action, and can the complete local law be independent of the distant program? In these histories Bob's own current distribution varies early and his next subtraction uses that record. The assigned law fails the independence test. A reader with a full chronological archive would have further ways to distinguish the programs. No such archive is supplied.

## The two requests can each affect a used local record

Fix y=v=0. The following masses follow directly from the natural runs, including all failed deliveries. They are the same for both layouts. Each comparison averages over the other remote bit. A preimage names that nuisance bit and the source z in **decimal**. A difference in the probability of zero is enough to reject equality of the local current laws.

| Bit in question | Local event at Bob | Preimage under bit 0 | Preimage under bit 1 | Signed gap |
|---|---|---|---|---:|
| x, average over u | current 0 at 9 | either u with z in {0,2} | either u with z=2 | 2/32 |
| u, average over x | current 0 at 11 | x=0 with {0,2,4,8,10,12} or x=1 with {2,4,10,12} | x=0 with {2,4,8,10,12} or x=1 with {2,4,10,12} | 1/32 |

Both events have shared positive mass. Neither permits perfect classification of the bit. For u the entire port prefix at 11 also has overlapping support. The all-zero prefix has preimage (x,z)=(0,0) under u=0 and empty preimage under u=1. A common prefix has preimages x in {0,1}, z in {1,13} on both sides. Even the complete strip including incoming values through 18 has a shared atom for u. In layout 19 the two traces `A19f1000` and `A19f1010` share one. In layout 20 `A2060000` and `A2060010` do. The latter comparison includes a timely u at site 16.

This distinction already reaches a physical operation **inside the specified dynamics**. Each sampled current becomes the port's next lag. The local current computation subtracts it a tick later. The [paired arithmetic](RESULT.md) identifies a changed action on the blank start for both first-request contexts and one second-request context per layout. Missing that change on any individual start remains in the laws. The subtraction uses the quaternary value. No decoding circuit, clock-triggered decision, z label or bit identifying a paired failure is built into the process.

## All programs and histories

Use the [complete-history criterion][balance]. At Alice hold (layout,x,u) fixed and compare every unordered pair of (y,v). At Bob hold (y,v) fixed and compare all pairs of (layout,x,u). This gives 24 within-layout comparisons per wing per layout and 64 further comparisons at Bob across layouts. Varying just a single bit with the other bit averaged fairly gives another 32 comparisons. No conditioning on the hidden source or a delivery is allowed.

An atom includes the fixed local commands and an ordered list of observations. The time is its position in the schedule. **P** keeps both port fields from cut 0 onward. **W** does the same over all cells −2 through 0 at Bob or 16 through 20 at Alice. **Q** adds the ordered left, near, resolved index and returned value for reads completed before the named cut. **R** also counts reads on that cut once they happen. There is no update after 18. These records determine all acquired local repeats, clocks, silences, address comparisons and residuals in the corresponding menu. Counterfactual differences in delivery are analyst information. There is no extra preparer log, helper, success register, selectable recovery or independent resampling step. All local cells continue through the extension. There is no completeness claim for unmodeled access.

Each entry below gives counts in order **equal / unequal with overlap / disjoint**. Overlap of unequal laws gives statistical discrimination. Disjointness permits perfect discrimination of the stated two alternatives with that record available. Counts include all remote program pairs, with each atom weighted by its number of preimages over 16.

| Recipient and layout | Record | At 9 | At 11 | At 13 | At 18 |
|---|---|---|---|---|---|
| Alice, either separately | P, W, Q or R | 24/0/0 | 24/0/0 | 24/0/0 | 8/0/16 |
| Bob, 19 | P or W | 20/4/0 | 7/17/0 | 4/20/0 | 0/6/18 |
| Bob, 19 | Q | 20/4/0 | 7/17/0 | 4/20/0 | 0/5/19 |
| Bob, 19 | R | 12/12/0 | 7/17/0 | 1/23/0 | 0/5/19 |
| Bob, 20 | P or W | 20/4/0 | 7/17/0 | 6/18/0 | 0/8/16 |
| Bob, 20 | Q | 20/4/0 | 7/17/0 | 6/18/0 | 0/7/17 |
| Bob, 20 | R | 12/12/0 | 7/17/0 | 3/21/0 | 0/7/17 |
| Bob, across layouts | P | 56/8/0 | 30/34/0 | 22/42/0 | 8/23/33 |
| Bob, across layouts | W | 56/8/0 | 29/35/0 | 22/42/0 | 8/22/34 |
| Bob, across layouts | Q | 56/8/0 | 29/35/0 | 22/42/0 | 8/20/36 |
| Bob, across layouts | R | 40/24/0 | 29/35/0 | 13/51/0 | 8/20/36 |

The eight equal comparisons across layouts at 18 use the same x and u=0. All programmed fields agree then, with both potential launch sites present. A hardware label visible to Bob by some separate route would require a different test. Holding the layout fixed leaves the observed failures intact.

**Projections.** At Bob in each layout separately, the numbers of unequal laws out of 24 for the first, second and joint commitments are 4,17,17 for the two-slot pairs, 4,13,13 for the currents and 4,7,9 for their parities. Across layouts these counts are 8,34,34 then 8,26,26 then 8,14,18 out of 64. None of these unequal projections has disjoint support. At Alice all such comparisons pass. For example, fix Bob's 00 in layout 19 and compare (x,u)=(0,1) with (1,0). At 11 the zero-current preimages are {2,4,8,10,12} and {2,4,10,12}, respectively. The two parity laws at that tick agree. This is one reason to retain the richer observations.

**Unknown companion bit.** With 32 equally weighted starts per bit value, Bob's P comparison for x fails in one of four local contexts at 9 and in all four at 11. For u it fails in one at 11 and two at 13. Through 13 all those failures have overlap. At 18 P allows perfect x discrimination in three of four contexts in each layout. R allows three in layout 19 and four in layout 20. All four u comparisons are then statistical with overlap for P and R in both layouts. At Alice the y test becomes perfectly discriminating in all contexts only in the late extension, at 16 on R and 17 on P. The v test remains equal through 18. Claims about a complete record are conditional on being able to store and access it.

## Three different timing questions

**1. Reference travel.** From each named input at time s, require minimum ring distance to every contributing location at t to exceed t−s for a strict one-site-per-tick exclusion. Equality allows communication. The [clock ledger](clocks.tsv) checks both directions. For each matched program comparison it retains the earliest opportunity over z, initial commands, altered sender fields, reads and addresses at the strip, plus differing fields at both scheduled delivery cuts. The recipient boundary includes actual interior operands. A prior changed input remains a candidate even if the eventual port receives the intended value. These are conservative screening checks, with some contributions that can be dependencies of earlier ones.

| Vary | Opposite port from cut 0 | From first current at 1 | From scheduled port | P or W including other candidates | Q | R |
|---|---:|---:|---:|---:|---:|---:|
| x | 16 | 17 | 17 | 15 | 14 | 13 |
| u from 19 | 19 | 20 | 19 | 18 | 17 | 16 |
| u from 20 | 20 | 21 | 19 | 19 | 18 | 17 |
| y | 16 | 17 | 17 | 16 | 16 | 15 |
| v | 18 | 19 | 19 | 18 | 18 | 17 |

The table uses the matched single-bit comparisons over both values of the other remote bit. For the delayed u deliveries from 20, actual tick 5 would give 21 from that port alone. The earlier sources still count. The scheduled column is nominal. For x a changed field at site 12 at 3 can reach site 2 at 13 in the reference, so screening of R through 13 cannot be claimed uniformly. For u from 19 the competing input at 15 at 3 can reach Bob's site 0 at 18. The index, value and timing of every candidate read can be reconstructed from the saved states using [the evidence reader](evidence.py).

Within each layout Bob's first unequal R prefixes begin at 8 and the first unequal P prefixes at 9. Every unequal comparison at Bob first differs before the corresponding reference opportunity in the ledger. This statement concerns onset. At 18 later records can fall in ordinary windows. In the reverse direction Alice first sees the changed y input through site 15 at 16 and stores its effect at site 16 at 17. Both are ordinary-time effects. They limit reuse without changing the earlier verdict. The reference cannot convert a later perfect archive distinction into an early physical decoder.

**2. Actual causal reach.** The sites in a single update can take an input at most two steps toward Bob or one toward Alice on the short arc. Copies and lag terms are local. A varied lag must first enter current at 1. The earliest directed port opportunities for x, u from either site, y and v are respectively 9, 11, 17 and 19. For horizons through 18 the full backward footprints of the terminal strips fit within [−20,36] at Bob and [−2,56] at Alice on the lift, also covering the incoming reads through 17. Neither interval contains two copies of the same site. Taking residues handles the crossing of zero. Each changed field passed the directed support check in the natural toggles. The [graph witnesses](paths.tsv) use both slots and each actual index separately. All early effects remain inside this rule's support.

**3. Laboratory separation.** There is no calibrated distance, relative motion, orientation, separation history, signal speed, clock uncertainty or justified map from ring ticks to a laboratory. A physical claim needs both [apparatus exclusions][time] from the earliest varying inputs to the latest usable commitments, plus a specified interaction for a prepared pair. The [screened local bound][main] requires the corresponding local intervention and common response assumptions. The supplied controls permit causal influence and give no Bell score, no statement of curvature and no test of laboratory nonlocality.

## Price of the observation

* The 80 pairs hold 320 bits. The stipulated source occupies four bits. Four stored binary requests use four lag slots with eight bits of capacity. The alternate Alice launch site remains in the hardware, with its unused initial lag fixed. Selecting the location is additional control information if the layout varies. The strips themselves have 20 bits at Alice and 12 at Bob.
* Each updated site reads its own current and lag, the left current and a near current that also resolves the address. A far selection costs one further payload access. The near payload can reuse its selector read. One copy and one new current are written per update. Through 13 this is 65 site updates on Alice's strip and 39 on Bob's. The exact selection sequences price which reads go farther. The successful path from 20 uses ten far contacts after the initial subtraction. The path from 19 through the odd sites uses nine far contacts followed by a near read. Both also require all other ordinary updates.
* The acquired current itself occupies two bits. Its one-tick copy is the next lag. The update at t+1 subtracts that lag to produce the value at t+2. This supplies the local arithmetic use. The dynamics offer no free persistent copy of the original answer beyond it.
* An explicit archive of states through H can store just the first lag and all currents, 2(H+2) bits per site. At 13 that gives 30 bits for P, 150 for Alice's strip and 90 for Bob's. At 18 the corresponding sizes are 40, 200 and 120. With known geometry, a simple archive can add seven bits per site and read tick for left and near currents, a one-bit address choice and the returned current. Thus R at 13 could cost 640 and 384 bits for the two strips and at 18 could cost 830 and 498. These are sufficient data allocations with duplication, before physical writing, retention, comparison, routing, clocks and a controller. A separate schedule label for 0 through 18 needs five bits plus a phase distinction if required. The two local commands require two bits if stored separately. No such extra apparatus is credited.

## What can transfer

**Derived within the finite model.** The changed currents, causal paths, crossed responses, uses and counting laws follow for these fields and clocks. No Lean or Lake task ran. [Earlier arrival][arrive] and [prefix balance][port] are conditional mathematical results. The first cut passes the stated interval check throughout and the second does so with a unit change on 64 toggles from 20 and none from 19. Direct counting avoids assuming shared prefixes for arbitrary enlarged transcripts or later access.

**Additional premises.** The arrangement, common source weights, independent commands, reference speed and proposed record menus are test inputs. The [passive return example][return] raises joint success from 1/2 to 1 with a supplied optical operation. No such routing is supplied here. [Passive schedules][passive] require periodicity and two factorizations. [Changing the instrument][gain] can change attainable coefficients. These results do not license recovery before a fresh choice. [Joint records][phase] and [which address repeated][address] motivate the enlarged menu.

**Unresolved.** A [physical pair preparer and executing interface][source], the law of common starts, independent timed choices and all physically available continuations remain open. Under the [sector objective][goal] the physical justification must be independent of the outcomes, cover observed quantum phenomena and yield quantitative agreement with [performed Bell experiments within uncertainty][restated]. Other regimes remain open. These histories supply no empirical test.

For the Feynman question the alternatives tracked here are actual configurations and read dependencies or explicitly edited states. There is no contribution assigned to each path, no temporal multiplication rule for amplitudes, no relative phase derived from action and no event probability obtained from a sum. Marking, reading or erasing can alter the interaction. Dropping a label supplies no physical eraser. [Classical comb statistics][comb] can leave coherent extensions undetermined. The [phase comparison][phase-law] assumes a linear lift. [Three-arm cancellation][energy] and [two-reference visibility][erase] concern specified energy readouts. [Reusing a detector][events] can change event laws. No interference claim follows.

The [probability question][born] also remains separate. Under power readout, linear amplitudes, phase-free inputs and grid normalization, [the finite-grid result][grid] excludes overlapping columns for even powers at least four on grids of size at least four. Powers one and two allow mixing. [Physical sampling][sample] still needs a source. [Assignment vectors][hist] describe possible answers across settings. Their calibrated five-setting error floors of [2/105][floor] with H and R and [3/640][reduced] with H, OldA and BLink have additional representation and probability hypotheses. [The carrier bound][prod] requires its block and moments. None of these hypotheses follows from transporting a unit current.

**Incompatibility within this test.** Neither specified deployment combines unconditional clean delivery, exclusive mediation and balanced local laws under the supplied weights. That finite exclusion leaves other mechanisms and independent physical premises open. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved.

[index]: https://github.com/amaybaum/incompleteness/issues/914
[guide]: https://github.com/amaybaum/incompleteness/issues/1958
[balance]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/prepared-pair-source.md#L85-L157
[time]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/reconstruction/lead-validation-914/ORIENTATION.md#L19-L59
[main]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/papers/Main.md#L384-L438
[arrive]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/bell/selector-1060/Selector.lean#L106-L115
[port]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/bell/selector-1060/Balance.lean#L156-L177
[return]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/reconstruction/measurement-return-914/RESULT.md#L5-L26
[passive]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/born/born-geom-full-history-lean-1059-20261210/BORNFullHistory.lean#L150-L164
[gain]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/reconstruction/joint-realization-914-20261212/RESULT.md#L7-L32
[phase]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/reconstruction/phase-histories-914/RESULT.md#L7-L11
[address]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/reconstruction/history-consistency-914/RESULT.md#L9-L15
[source]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/pair-operation-source.md#L164-L180
[goal]: https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-6891338304
[restated]: https://github.com/amaybaum/incompleteness/issues/1060#issuecomment-6891369786
[comb]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/lean-mathlib/OIBridge/CoherentExtension.lean#L818-L827
[phase-law]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/reconstruction/phase-complex-amplitudes-914-20261202/RESULT.md#L459-L505
[energy]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/reconstruction/two-path-interference-914-20261202/6-BOUNDARIES-RESULT.md#L3
[erase]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/reconstruction/native-producer-capture-marker-914-20261202/3-ALTERNATIVE-ERASURE-RESULT.md#L3
[events]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/reconstruction/beam-splitter-914/RESULT.md#L9-L13
[born]: https://github.com/amaybaum/incompleteness/issues/1059
[grid]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/papers/Main.md#L230-L236
[sample]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/reconstruction/beam-readiness-914/RESULT.md#L9-L11
[hist]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/reconstruction/history-origin-914/History.lean#L27-L52
[floor]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/reconstruction/history-origin-914/Bound.lean#L176-L190
[reduced]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/reconstruction/history-origin-914/Reduction.lean#L367-L375
[prod]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/reconstruction/history-pairing-914/Benchmark.lean#L136-L159
