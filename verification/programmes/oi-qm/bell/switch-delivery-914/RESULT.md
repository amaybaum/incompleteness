# A second command can reach the switch and still go around it

**Yes, in layout 19.** The second command reached Alice's switch on time and produced the requested change at Bob. Holding the switch at its original value on the changed cut left Bob's response intact. A separate route through site 15 carried the change. The switch alone also sufficed on the crossed cuts. In layout 20 the same observed response required the switch on those cuts. **Neither layout demonstrated an effect of the isolated index change.** Both leaked information to Bob under the supplied law.

[Scope](SCOPE.md) · [admission](ADMISSION.md) · [registered tests](REGISTER.md) · [controls](CONTROLS.md) · [access, timing and interpretation](ACCESS.md) · [replay and evidence guide](REPLAY.md) · [computed decisions](decisions.json)

**Goal link (§A.47).** For [#914][index] and [#1958][guide], decide whether a later physical action can use an earlier distinction while a second command both arrives and works through its designated input. The changed assumption since the [previous selector comparison][old] is that the intended current must actually rise at the deadline. That stronger observation still cannot certify mediation. For [#868][pair] and [#1060][bell] require a trace of the participating reads, a check of residual alternatives at each use and a test of accessible history laws. F1 remains first priority.

**Status.** Exact finite author computation under [item 4][auth]. The result concerns the registered starts and diagnostic edits only. Independent replay and scientific review are required for acceptance. No claim of physical preparation or empirical agreement.

## The decisive comparison

Use the same [reversible rule][sm] at every site. A site selects the next current to its right if nonzero and otherwise reads two sites to its right. Add the left current, subtract the old lag and reduce modulo four. The current at the site becomes its next lag. The two programs at each wing are already present in the initial state. No command is chosen after a read.

Of 128 matched second Alice toggles per layout, **one in each** gave a unit current rise with unchanged lag at both site 16 at tick 3 and site 0 at tick 11. In each the source was blank and x=y=v=0. Bob's earlier pairs were identical across u. The first command had to be tested by its own toggle on that same background.

| Matched quantity | u=0, both layouts | u=1 from site 19 | u=1 from site 20 |
|---|---:|---:|---:|
| Site 16 pair at 3 | (0,0) | (0,1) | (0,1) |
| Site 15 pair at 3 | (0,0) | (0,1) | (0,0) |
| Index and value used at site 14 at 3 | 16, 0 | 15, 1 | 16, 1 |
| Index and value used at site 0 at 10 | 2, 0 | 1, 1 | 2, 1 |
| Bob's pair at 11 | (0,0) | (0,1) | (0,1) |
| Bob's current at 13 | 0 | 2 | 2 |

The measurements are rows `190000` and `200000` of [the crossed cuts](cubes.tsv), [the read ledger](contacts.tsv) and the corresponding [natural histories](traces-A.tsv).

**Route from 19.** The lag 3 yields current 1 at 19 on cut 1. Site 17 reads it two sites away and becomes 1 at 2. Site 16 uses this near value at 2 while site 15 uses the same value from two sites away. Both become 1 at 3. The changed run has the following actual sequence of currents, starting at tick 1 and advancing one tick per arrow.

```text
19 → 17 → 15 → 13 → 11 → 9 → 7 → 5 → 3 → 1 → 0
```

Every move down by two uses a zero near field, a selected 1 and zero left and lag inputs. At tick 10 Bob reads the near 1 at site 1. Without u he reads the far 0 at site 2. This route never visits 16. Site 14 also reads 15 on the changed run. The subsequent even sites on the proposed 16-to-0 chain take their near inputs, so joining this site-14 read to a string of far reads would mix histories. The [separate path witnesses](paths.tsv) show both individual graphs even with every visit to site 16 forbidden.

**Route from 20.** Now the current moves through 20,18,16,14,12,10,8,6,4,2,0 on ticks 1 to 11. At every link both runs read far, with identical zero near fields, identical left and lag inputs and the unit contrast in the payload. Removing current 16 at 3 disconnects this launch from Bob's commitment in each actual graph. These cuts meet the [arrival hypotheses][arrive]. The route from 19 differs already at site 15 inside the required agreement interval.

### Which input sufficed?

At cut 3 write S for current 16, N for current 15 and R for the remaining 158 fields. The digits below choose the old (0) or changed (1) block in that order. F is Bob's pair at 11. Its current equals the lag actually subtracted at 12. The final columns give the current this produces at 13.

| SNR | F from 19 | F from 20 | Action from 19 | Action from 20 |
|---|---|---|---:|---:|
| 000 | (0,0) | (0,0) | 0 | 0 |
| 001 | (0,0) | (0,0) | 2 | 2 |
| 010 | (0,1) | (0,0) | 2 | 0 |
| 011 | (0,1) | (0,0) | 2 | 2 |
| 100 | (0,1) | (0,1) | 2 | 2 |
| 101 | (0,1) | (0,1) | 2 | 2 |
| 110 | (0,1) | (0,1) | 2 | 2 |
| 111 | (0,1) | (0,1) | 2 | 2 |

* **19 gives redundant sufficiency.** Restoring S (011) leaves the response in place. Either N alone (010) or S alone (100) reproduces it. R alone (001) cannot. The traced route through 15 supports the competing explanation. This differs from the earlier witness where the switch never changed.
* **20 gives an exclusive switch contrast at 11 within the test.** The cuts agree on N. F changes with S alone, the delivery is clean, the chain passes and neither graph has an avoiding path. Restoring S removes the effect in the sole eligible case. This decides the negative on imitation for that layout and menu.
* **An index change has a separate burden.** In layout 19 the two possible payloads at site 14 are equal within each natural endpoint, both 0 or both 1. Swapping only that read's index changes neither operand nor answer. In layout 20 the address swap is a sham. Across all 256 matched contexts the index at 14 changes in 64, all in layout 19. None of the 512 individual overrides changes the commitment, copied lag or action. The controls show the same procedure detects an index effect with unequal payloads. There is no demonstrated index-only bypass. In layout 19 the other 64 contexts change the payload at a fixed near address but never give a changed commitment.
* **Exclusivity expires at the later action.** Even in layout 20, R alone suffices for the observed current 2 at 13. On cut 001 Bob's lag, left input and selected value at 12 are 0,1,1. On 111 they are 1,1,2. Both give 2. The unused residuals at tick 3 can reach later inputs. This comparison moves R jointly. It establishes sufficiency on the edited cuts only. No physical controller is supplied that can transplant fields or sever a path.

For all 254 ineligible contexts F is constant throughout each cube. No case remains unresolved for the primary question. At tick 13 the action varies across the cube in seven contexts from 19 (three N, two S and N, two S, N and R) and four from 20 (two S, two S and R). [Matched layouts](matched.tsv) preserve all 128 natural u=1 commitments at 11, although 64 switch values at 3, 64 index sequences along the proposed eight reads and five actions at 13 differ. The u=0 histories match in full. A commitment alone misses both the route and the sensitivity of reuse.

## Delivery census and the first use

Each row covers 128 single-bit comparisons at fixed other commands and source. A hit means current +1 and unchanged lag. Clean delivery also excludes other changes in [0,16] through the deadline, allowing the assigned initial lag for x,y. The last three columns count matched comparisons, individual repeat hits and repeat hits strictly after the corresponding commitment.

| Layout | Bit | Timely | Clean | First hit late | Multiple hits | Repeat hits | After commitment |
|---|---|---:|---:|---:|---:|---:|---:|
| 19 | x | 128 | 128 | 0 | 128 | 180 | 52 |
| 19 | y | 128 | 128 | 0 | 128 | 259 | 83 |
| 19 | u | 128 | 0 | 0 | 92 | 124 | 60 |
| 19 | v | 128 | 128 | 0 | 109 | 179 | 43 |
| 20 | x | 128 | 128 | 0 | 108 | 152 | 88 |
| 20 | y | 128 | 128 | 0 | 128 | 264 | 88 |
| 20 | u | 64 | 64 | 64 | 64 | 72 | 56 |
| 20 | v | 128 | 128 | 0 | 105 | 173 | 37 |

No early hit, missing hit by 18, wrong nonzero increment or lag disturbance at the deadline occurred. The [toggle ledger](toggles.tsv) retains all lag and current differences. The [hit ledger](hits.tsv) gives each repeat's two operand rows. For instance on blank, with the other commands zero, x repeats at 3 through changes of 1 each in left, returned and subtracted inputs. In layout 20 with u=1 it repeats at 12 through a changed left input alone. Echoes count regardless of their effect on a later read.

**Why the first command changes the second route.** The local operands give a short check on the census. At tick 1 the two commanded currents on Alice's side are x at 16 and u at its launch cell. The other listed inputs below are too far from Bob or the centre to depend on them by tick 3. At tick 2, sites 14 and 15 both carry x, site 16 is zero, and site 18 carries u. Write h for the current at 17 then. It is x+u in layout 19 and x in layout 20. At tick 3 the left input x and lag x at 16 cancel. At 15 the near zero directs the read to 17. Thus the measured inputs are

| Layout | S at 3 | N at 3 | Reason for the index verdict at 14 |
|---|---|---|---|
| 19 | x+u | 2x+u | At x=0 both payloads equal u. At x=1 the near field stays nonzero. |
| 20 | u if x=0, otherwise 1 | 2x | The near field is unchanged under u. |

In particular, when h=x+u vanishes in layout 19, u also vanishes and the far read returns zero. This checks why an address can change in 64 comparisons without an effect under an isolated index substitution.

With x=1 the first signal writes 1 at site 17 at tick 2 in layout 20. This near input diverts site 16 from the changed far value at 18. Its current at 3 stays 1. All 64 such comparisons first hit at 5. A launch from 19 instead changes current 17 at 2 from 1 to 2. It reaches site 16 on time, but changes 15 as well. That extra change occurs on all 128 toggles from 19. The local first actuations test subtraction at the port itself. Only u,v test delivery from outside.

By cut 3 both second controllers have already affected their local histories in the timely cases. The delayed u cases differ locally at their launch and reach the port at 5. At 9 the local pair still differs on 128 u and 124 v toggles per layout. Neither second command changes the opposite port or strip state through 9. These are interleaved commands, with no reset, late independent choice or adaptive act.

**Use of the first record.** In each layout x gives two forward unit responses at 9, both on blank with y=v=0, one per u. Both satisfy the full transmission test. At y=v=0 on blank the x contrast at 9 was (0,1). The following rows show operand differences at Bob, with subtractions and outputs modulo four. The final column gives the two output values if each endpoint uses just the other's lag in that update.

| Toggled input | Fixed input | Read tick | Left | Selected | Lag | Actual outputs | With exchanged lag |
|---|---|---:|---:|---:|---:|---|---|
| x | u=0 | 10 | 1 | 2 | 1 | 0,2 | 3,3 |
| x | u=1 | 10 | 1 | 1 | 1 | 1,2 | 0,3 |
| u | x=0 | 12 | 1 | 2 | 1 | 0,2 | 3,3 |

Each changed record is acquired, faithfully copied and consequential. None of these changed lags cancels to zero net contrast. The first record influences the update committing the second answer. At 11, x=1 gives current 2 for either u, so this output does not recover both bits. Across all starts there are ten changed outputs at 11 under x per layout, including eight with unchanged acquired current. Under u at 13 there are seven from 19 and four from 20. Only one per layout has changed acquired current. Neither reverse toggle yields a changed acquired remote current at its commitment.

Both first actuations and v delivery pass their own toggle checks at both u endpoints in all 128 contexts per layout. Requiring both forward responses and first consequential use together leaves only the eligible blank context in each layout, two endpoint programs each. Requiring both actual far chains leaves just layout 20 there. The second record also has consequential use in these two contexts. This is arithmetic use of a copied distinction with other incoming signals present.

## What did the centre supply?

[Source-matched comparisons](source.tsv) retain the same x,y,u,v when replacing z by blank. In each layout the two endpoint address sequences along the candidate chain change for 120 of the 128 x comparisons and 98 of the 128 u comparisons relative to blank. No nonblank z opens a new unit response. The 15 replacements of blank in each active command context remove it, 30 losses for x and 15 for u per layout. With z=8, x=y=v=0 and layout 20, the u contrast reaches site 10 at 6 as 2 versus 3. On that cut site 8 selects the unchanged near value 2 at site 9. The next current at 8 is 0 in both runs. This is a blocked path. It does not realize a controlled disconnection with the other fields matched.

The active contrasts already occur on the empty background. The result therefore supplies no evidence for a persistent coupling created by the centre. The [history test](ACCESS.md) also rejects operational balance for the stated law and menus. Even the isolated contrast at 11 cannot qualify this comparison as a sourced pair experiment.

[index]: https://github.com/amaybaum/incompleteness/issues/914
[guide]: https://github.com/amaybaum/incompleteness/issues/1958
[old]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/bell/selector-1060/RESULT.md#L5-L45
[pair]: https://github.com/amaybaum/incompleteness/issues/868
[bell]: https://github.com/amaybaum/incompleteness/issues/1060
[auth]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7732059987
[sm]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/papers/SM.md#L104-L112
[arrive]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/bell/selector-1060/Selector.lean#L106-L115
