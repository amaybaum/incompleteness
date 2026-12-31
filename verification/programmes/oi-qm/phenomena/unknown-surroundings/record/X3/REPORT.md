# X3. Opponent of W3 (active recovery, loss, survival)
Raw rounded rule, no noise. "Wrong" = differs from the stripes. Tags: [Lean], [proof], [finite], [numerical], [reading]; U universal, T typical, C construction, O open.

## 1. Answer
1. **W3's Lean theorems and numbers hold. One paper statement, R9, is false as written** (a lone climbing signal sends nothing down); section 3 repairs it. Three readings must change.
2. **R4 is not about observers.** The same loss theorem holds for an empty cell with signals running past it, without any device [Lean, `Lane.lane_lost`].
3. **R5 is better than reported, but it is a delay line.** One mirror returns one bit after another (bits 1, 6, 11, 16, 21), and all 26 bits are still read. The choice must be made ahead, before the bit arrives there.
4. **R8 does not support a law.** With the endless reader and a tolerant clock, reading goes on in 50 of the 206 cases in which the past returns. In 44 places a single wrong cell writes one past bit for good into the timing of all later readings.
5. The owner's hypothesis survives only as a **selection effect**: among the surroundings in which a device survives, return of the past is rarer.

## 2. Results
| | Statement | Label | Weakest point |
|---|---|---|---|
| X1 | Loss against every later action also holds with no device: empty stripes, endless train, "reader" = one empty cell | C [Lean, core, standard axioms] | exact stripes everywhere above |
| X2 | R5 holds for all 256 words of 8 bits, bits 0 to 3 | C [finite] | one height, 28 |
| X3 | Repeated recall with one mirror: every 5th, 6th or 7th bit, up to five requests, each shown again after 64 ticks, all 26 bits at fixed ticks. All 512 words of 9 bits for bits 1 and 6 | C [finite; 256 random words for the long run] | endless repetition not proved |
| X4 | Endless reader, one wrong cell ahead: at 44 of 648 places all later bits are read, and the constant delay (0, ±2, 4 or 6 ticks) shows one of the last three past bits exactly | C [finite: all 8 pasts, 4 later words of 24 bits; three places with 60 bits, 24 words; a second program] | the place must be known; endless duration is [reading] |
| X5 | Unknown surroundings, density ρ ahead: this timing told about 0.003 bit or less about a past bit | T [numerical] | only the timing was used, not everything a device could use |
| X6 | R9 corrected: wrong cells with clean cells below either all climb at full speed for ever, or something runs down for ever | U [proof; counterexample to R9 finite, `r9.py`] | – |
| X7 | R7 reproduced without side walls; exact law for T = 5 | T [numerical; finite] | passive window, one lone signal |

## 3. Wording of R1, R2, R4
- **`Reach` is causality, no more.** It holds for every local second-order law. The rounded rule enters only through `no_trace` ("this device sends nothing about its used bits downwards"). W3 says this; the summary must say it too.
- **"Nothing brings it back, whatever the observer does" is too short.** Needed are all of these: (i) the action begins after the bit has gone 3 cells beyond the region acted on; (ii) at that time the whole region acted on is the *same* for both pasts, so **no copy was kept**; (iii) equal histories are treated equally; (iv) above, in all columns and to infinite height, stand exact stripes and exactly what the device sent.
- *Fair wording:* "Once the last copy has left at full speed into exactly known, clean surroundings, no later action can catch it." X1 shows that sustained reading plays no part in the loss. R3 adds only that a *working device* may have this property.
- `return_needs_preparation` is the reverse reading of the same speed limit. "Preparation" there means any difference from the clean start. A chance wrong cell counts. It does not say that somebody must prepare something.
- **At any density ρ > 0 assumption (iv) has probability zero.** An approximate form holds for short times only: the information about the bit is at most the chance that its trace returns [proof: giving away the surroundings cannot reduce information]. U5 measured this chance as 1 − exp(−10ρT), so loss is nearly complete only for T well below 1/(10ρ). Later part of it returns. So **permanent complete loss is prepared, not typical**.
- **R9.** Let h(t) be the lowest wrong height at tick t. W3's proof needs h(t) ≤ h(t−1). Then the cell below becomes wrong, h(t+1) = h(t) − 1, and so on for ever. If this never occurs, h rises by at least 1 in every tick. ∎ So the conclusion holds for every device that *stays at its place*, not for every set.

## 4. R5: recovery or delay line?
- The helpers do not depend on the values of the bits. They depend on *which* bit is asked back and on how many signals came before.
- The reader shows bit j at tick 18j+3. The first helper meets it at the mirror at tick 18j+30, 28 cells higher, coming from above. From the contact to that place are 31 cells but only 27 ticks. **Nobody at the contact can ask after reading.** The decision belongs to somebody ahead. In all runs the helpers were in fact placed at the start.
- Counting: at most the bits in flight between reader and mirror are available. It is a delay line of 64 ticks with a switch. "Active" is justified only for a large observer that contains mirror, helpers and the way between. Better: **"switched return prepared ahead"**.
- "If two bits are asked back, later bits lose their tick" holds only if the requests are too close (bits 1 and 2, 3 or 4). From distance 5 on it works. Price per returned bit: two helpers from above, one more occupied place at the contact. The mirror stays. Bringing the same bit back a second time by a second helper pair: none found (70 start times). A second mirror below was not needed for repetition and was not tested. *Supported claim:* returning chosen past bits and reading new bits go on together, for finite runs.

## 5. R7: numbers
| ρ = 0.1, one column | known | unknown (low .. high) | W3 |
|---|---|---|---|
| T = 5, exact, all 2^18 patterns | 0.35653 | 0.07942 | – (my sampler 0.3565, 0.0795) |
| T = 8 | 0.8575 | 0.3794–0.3798 | 0.8588, 0.379 |
| T = 12 | 0.9440 | 0.454 | 0.945, 0.453 |
| T = 20 | 0.9762 | 0.472–0.478 | 0.979, 0.474–0.475 |
| T = 24 | 0.9806 | 0.469–0.486 | 0.983, 0.474–0.482 |
| T = 8, 3×3 columns | 0.9239 | 0.473–0.511 | 0.925, 0.489–0.511 |

- W3's tube of 5×5 columns has walls. Their effect is real but small (0.001 to 0.003). *The bounds are valid on average*, not for each run. The plug-in value is too high on average, because the information is convex in the two laws; the fresh-sample score is too low on average. Some rows of `unk.log` have low above high, by sampling error.
- **"Limit near one half" is not supported as a general statement.** For one column at ρ = 0.1 the values flatten near 0.47 to 0.48 up to T = 24. At ρ = 0.5 and T = 12 it is 0.157. Three columns by three give more at the same time. At ρ = 0.03 the values still rise. True without doubt: the information never falls with T or with the window [proof], so it does not tend to zero.
- **It depends on the bit being alone.** With other unknown signals 4 ticks apart in the lane, T = 12: 0.37 (earlier or later bits) instead of 0.454. T = 16, three earlier bits: 0.38 instead of 0.468. An earlier bit 12 ticks away costs nothing.
- **Three notions.** *Returning disturbance:* a comparison of two worlds; no observer sees it. *Statistical information:* what an ideal reader of an empty window learns, if density, place and start time are known. *Decoded by a device:* shown so far only with known surroundings (R5, X4), and by one fixed cell with 0.67 right. No device stood in the window of R7.

## 6. R8: survival against recovery
My box has 5 or more free columns on each side, 24 later bits. W3's box had a wall two cells from the device; the numbers barely change (444 / 0 / 160 / 44).
| Wrong cells ahead | sets | reader of R3: past returns, of these reading goes on, strict / tolerant | endless reader: the same |
|---|---|---|---|
| 1, all places | 648 | 160: 0 / 0 | 206: 0 / **50** |
| 2 | 2,500 | 1,147: 0 / 0 | 1,324: 0 / **264** |
| 3 | 2,500 | 1,526: 0 / 1 | 1,653: 0 / **267** |
| 5 | 2,500 | 2,031: 0 / 0 | 2,066: 0 / **221** |

"Tolerant" = all 24 later bits right at one constant delay. By chance this happens in fewer than one of 100,000 sets.
- So for the endless reader the exclusion **is made by the definition of misreading**. For the reader of R3 it is not: that device is fragile. Arrivals *without* past content spoil it in about 60 % of cases, those with past content practically always. Every return seen touched its own columns.

**Random density, endless reader** (heights 3 to 40, 1,000 sets, 8 pasts, 20 later bits) [numerical, T]:
| ρ | reads on for all pasts | of these, timing depends on the past | bits in the timing, surroundings known | unknown, per bit |
|---|---|---|---|---|
| 0.0003 | 0.90 | 0.03 | 0.025 | about 0.002 |
| 0.001 | 0.69 | 0.08 | 0.06 | about 0.003 |
| 0.003 | 0.33 | 0.21 | 0.07 | about 0.002 |

Chance level about 0.0005. More disorder ahead brings more of the past back and kills more devices.

## 7. The strongest link, and what must not be said
**Supported.** (U) Return is at most what the tolerated arrivals can carry (W4, B1): a device that tolerates one arrival pattern only learns nothing from it. This is counting. (T, two devices) Given survival, return of the past is rarer: 32 % of all places, 10 % of those with survival, for the endless reader; 25 % and 0 % for that of R3. (O) Any bound that covers all devices. X4 and R5 exclude a law "survival forbids recovery".
**Dangerous overclaims.** 1. "The observer loses its past for good because it goes on observing" (X1: no device needed). 2. "Whatever it does" without "after the last copy has gone, into clean surroundings". 3. "Active recovery" without "prepared ahead". 4. "Half a bit returns in unknown surroundings", as a law or as something a device obtains. 5. "Recovery and survival exclude each other" (X4). 6. "Unknown surroundings give loss": they give partial return.

## 8. Controls, resources
- Clean ahead: delay 0 for all pasts. Requests too close: ticks are lost. X4 and X3 were repeated in `check.py` with a plain program on bytes, independent of `raw.cpp`. No side wall was reached near the device. Computing: about 10 minutes, one process at a time. No physical device that decodes in unknown surroundings was sought beyond the timing.
- *Next step:* X4 for endless words in Lean; a bound for the information that any surviving device can extract at density ρ.

Files: lean/Lane.lean (Reach.lean, Turn.lean unchanged from W3), lean.sh, lean.log; check.py, check.log; raw.cpp, eng.py; r5.py, r5b.py, r5c.py; surv.py, surv.log; phase.py, persist.py, hidden.py with logs; info.cpp, exact5.py, info.log; r9.py; turn.json (from W3).
