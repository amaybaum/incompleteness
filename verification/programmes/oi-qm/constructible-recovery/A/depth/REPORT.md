# A. A receiver that waits for a discarded packet

Depth investigation under #2173 and #1973. [Plan and exposure](PLAN.md). I used B's second stripe, spare packet and dormant oscillator ideas after the independent first seals. I read parts of the C and D accounts on preparation, selection and reused masks. The common prior is the qualified #2171 investigation. No outside search or additional researcher.

**An earlier instrument can time a later interception.** Leave a unit of matter in place from the beginning. Send two signals from earlier ordinary sources. The ordinary reader can operate for an arbitrary specified number of frames before the signals arrive. Its two nominal visits at the six-site port still give the two answers. Then one digit at the origin gives both bits, and the very next free update puts the two bits at separate neighbours. A second design needs less fixing of the incoming data and returns the pair ten ticks earlier.

There are three different reuse results.

* The original receiver path works repeatedly **before** activation. There is no fresh detector addition at the terminal epoch.
* A distant implementation protects continued ordinary service for as many further launches as specified in advance. An array can use several such receivers in one field. Fresh apparatus is charged.
* Activation can ruin that particular receiver. Reapplying its trigger at one period fails. There is a class-wide obstruction to perfect second service with just one changed spatial site in the initial stock and no auxiliary source.

## Launch and reading convention

Use integer w and i,j modulo four. A raw digit at (i,j,w) is updated to

    (floor((1 + sum of six current neighbours)/3)
       - previous digit + prescribed addition) mod 8.

At stripe c an amplitude h at w adds (-1)^j h at (c-j,j,w) for all four j. A station of stripe c at axial origin d and epoch T receives the following additions in coordinates relative to d and T.

| Tick | Stripe additions |
| --- | --- |
| -4 | +1 at -4,-2,2,4 |
| -3 | 1-U at -3 and 1-V at 3 |
| 0 | (+1,-1,+1,-1) respectively on those four arms for U, the negative for V |

There are no other commands on this ordinary station. The main station has c=0,d=0. Its requests occur at spacing 48. Let s=+1 on U and -1 on V. Let a be the asked load, b the unasked one, and write all four-digit tables in **ab order 00,01,10,11**. The location P(w) is (0,0,w), and O=P(0). The ordinary answer is 4-a at O on tick 4. P(6s) gets 4-b at 4 and 4-a at 22. As in the first account, the right-hand port alone does not do this on a V request.

Time 0 means delivery at all the specified request contacts, with the lead-time objection in the qualified prior unchanged. Take the main requests independently fair and the original labels independently uniform in each launch. Flip both components together with probability 3/20 independently across launches. The actual pair U,V is all that enters the main loading commands. One can also run these tests at fixed labels and requests. All four loads, both directions and all listed spare cases are included. No rejections, retry or selection of survivors.

## A scheduled experiment with no detector control at the last request

Fix any N at least one. Start the main sequence at epoch -48N and end at epoch 0. Start two slices at -48N-6 and -48N-5 on 3 except as follows. On the older slice make the indicated oscillator changes. Run two ordinary stations **once at epoch -48N**, both on c=2. One at positive w asks V, sending its two packets left. The negative one asks U, sending them right. There is no other detector drive.

| Arrangement | Older-slice change | Source positions | Leading unasked loads | Trailing asked loads |
| --- | --- | --- | --- | --- |
| One central unit | -1 at (2,0,0) | ±(16N+8) | 0,0 | 0,0 |
| Two side units | +1 at (2,0,±6) | ±(16N+14) | 0,0 | arbitrary and independent of the main data |

### One central unit preserves both visits

The first change outside the auxiliary stripe, relative to uninstrumented service, occurs on tick 16 of the final frame. The main station already gave its ordinary answer. Its own digit and the directed port then give these responses.

| Site and tick | ab table | Interpretation |
| --- | --- | --- |
| O at 4 | 4433 | 4-a |
| P(6s) at 4 | 4343 | 4-b |
| P(6s) at 22 | 4433 | 4-a |
| O at 38 | 1222 | 1 plus OR |
| P(6s) at 38 | 2473 | four distinct digits |
| O at 42 | 4321 | 4-2a-b |
| P(-s) at 43 | 4422 | 4-2a |
| P(s) at 43 | 1212 | 1+b |

The last two updates are distinct, physical uses. Replace **only O at 42** by 3 and recompute one update with all other digits unchanged. The rows become 4423 and 1213. Both neighbours have lost their advertised bit on 11. This is a causal check on the actual response. Other inputs to the neighbours also carry information, so this does not supply a general splitter for arbitrary four-level inputs. No observer need keep two samples for the single joint response at O.

The apparatus is sensitive to its material. With earlier word 000 (U=V=0, request U), omitting the stationary unit or reversing its sign gives just 2/8 exact joint hits. Changing the auxiliary spare pair to 01,10 or 11 also gives only 2/8 for each case. One cannot silently substitute arbitrary old records for the prepared two zeros on each source.

### Two side units tolerate both spare loads

The two-unit design first changes material outside the auxiliary stripe on tick 10. It keeps the O and P(6s) readings at tick 4. Its later digit at P(6s) need not be the ordinary one. Instead **O at 32 is 1234**, precisely 1+2a+b. At 33 the two neighbours (1,0,0) and (-1,0,0) both give

    2, 3, 3, 5+p

where p is the source spare on the side s. Thus both sites distinguish 00 and 11 from the mixed pair, and 00 from 11, without knowing either spare. Replacing only O at 32 by 3 gives 3,3+r,3,5, where r is the opposite spare. In particular the event of a 2, testing both loads zero, disappears. This control uses a computation with the other local inputs fixed. It makes no claim that an inhabitant can perform the replacement. The actual conjunction test uses only the original undriven law after the ordinary request.

All sixteen additional six-frame scripts (N=5, both designs) preserve their earlier replies and terminal records. Longer and multi-station replay vectors may tie spare values to the test index. These are individual checks. The statistical comparison uses independent material and the all-spare result.

Every one of 256 combinations of one previous word, terminal word and both spares passes. With previous 000 and both spares zero, removing both units, dropping both sources, reversing the units, or delivering both sources two ticks late preserves 8/8 ordinary responses but gives 2/8 joint hits in each case. Keeping only the positive source gives 5/8. Changing both leading zeros to ones gives 0/8. Removing the single marker contact (0,0,-4) at -4 gives 1/8 even though this control still has 8/8 ordinary responses.

### Why any number of earlier ordinary uses is admissible

For ordinary signed material on stripe 0 or 2, the two transverse contributions to any site adjacent to that stripe cancel in deviations from 3. The two stripes do not touch. A lone unit on stripe 2 therefore oscillates undisturbed by signed stripe 0 traffic. It changes sign every two ticks with intervening blanks. In the common off-stripe neighbourhood the unit changes the input sum by at most one, below the threshold. The two side units have disjoint neighbourhoods. Their period divides 48. These are material timing references with specified phase.

For the positive auxiliary source, let C be 8 or 14 and d the bit of one of its packets. Write c=C-3 for the leading packet and C+3 for the trailing one. The qualified travelling profile, translated over N epochs, gives signed amplitude

    (-1)^(t+1+d) f(3(c-w)-t+1+2d),
    f(0),f(2),f(4),f(6) = 1,-2,2,-1, zero elsewhere.

Reflect w for the other source. The 16N displacement cancels the 48N time, including its sign. Before tick -5 about the final request, the leading packets remain more than two layers from their intended units and from the opposite source packets. At the first launch even the nearest auxiliary marker is beyond this gap. Thus these sources, the oscillators and the complete earlier signed traffic give the actual -6,-5 slices. For instance the two-unit case has on each directed half-axis a leading -2 at distance 12 on -6, then -1,+1 at 11,13 on -5. A zero spare has these same entries shifted out by six. A one spare has -1,+1 at 18,20, then +2 at 19. The central-unit version shifts the leading and zero spare entries inward by six. These statements concern signs on the even-j copy.

Let H be the isolated solution from those slices including the oscillators, auxiliary waves and terminal main launch, omitting previous main packets. Through the last table, off stripe 2, all deviations obey 3|w|-t ≤ 25. Direct maxima are 19 and 16 respectively for the two-unit and central designs. The outer auxiliary field itself need not obey this bound. Earlier main packets have 3|w|-t ≥ 32 from the ordinary support band. At a stripe-0 update with current physical tick t, if 3|w| ≥ t+29 then all relevant H entries are blank, including its two axial neighbours, four transverse neighbours on stripes 1 and 3, older and new digit. There is no local drive there. Otherwise the earlier packet terms at those same inputs and output are zero in deviations. Off stripe 0 an earlier packet can contribute only by transverse cancellation. This proves addition of all the earlier deviations by induction. No extrapolation from a small periodic axial ring or erasure of old data is involved.

## Use distant copies and continue operating

The terminal designs spoil service at the original site. With earlier 000 and independent replacements on the two following main launches, neither design clears both slices on |w| ≤ 7 at 42,43 on any of the 64 trials. For the next ordinary reply the central design gets 8/64, the two-unit design with zero spares 16/64. In the latter case only 2/64 have the old joint code again at the corresponding later time. A second installation cannot be assumed to find a blank.

Moving collection away from the origin changes this result. For any **finite** set of ages k ≥ 1 at a chosen main epoch T, set R=16k for each age. The target of that slot is the real main launch at T-48k. Start from the first epoch's two slices as before. For each slot install the two +1 units at (2,0,±(R+6)). At T, on the auxiliary stripe only, run one inward pair of ordinary sources at ±(R+14) per slot. Fix their unasked bits to zero, allow arbitrary spares. This is an additional synchronized source schedule. The units have been present through all the earlier uses.

| Site | Tick relative to T | Occupied table | Opposite side |
| --- | ---: | --- | --- |
| (1,3,s(R+5)) | 21 | 2710 | 3333 |
| (1,3,s(R+4)) | 22 | 4532 | 3333 |
| (0,3,s(R+5)) | 22 | 4422 | not needed |

Here s,a,b belong to the target, not the newest request. At 21 there is exactly one nonblank member of each fixed pair. It identifies direction and both loads. The next two physical updates convert the symbol. In the local control replacing that input by 3 the second and third table become 4433 and 4233. Thus the device actually uses a mixed response at a remote location. The second row alone would confuse one outcome with blank if the side were unknown.

**Whole-array check.** At ticks -1,0 relative to T, every age in a given direction is the translate by 16k of a standard ordinary pair in that direction, or blank. The qualified packet identity above gives this even for the newly directed age-zero launch at those two ticks. Each matching local auxiliary source has the same initial launch shape reflected inward. The nearest marker to a unit is four layers away. Adjacent sources are sixteen apart. Before release the dormant units and the signed fields are compatible. Thus these two slices are sums in deviations of local pieces. The simulation of a local piece uses ordinary preparation to create its two packet slices. No duplicate drive is made on the old data in the real field.

In outward coordinates a piece has five payloads (absent or one of four) and three auxiliary states (absent or a firing with either spare). All 15 profiles stay between axial offsets -4 and 18 from -1 through 22. All 225 ordered neighbouring pairs pass a stronger test. At every tick on this interval no individual digit has two deviations and at each new tick 1 through 22 a direct six-neighbour step on the combined preceding slices agrees exactly with the combined outputs. This includes shared neighbourhoods where separate rounding could fail. Three pieces cannot enter one update because the extreme centres would be at least 32 apart. The two half-axes meet the ordinary age-zero group at the origin. On its outgoing side this is the ordinary piece without an auxiliary source. On the other side it extends at most four layers toward the opposite bank, whose nearest piece starts at distance at least twelve. This proves the finite bank output by induction for all choices and histories. The two-slot raw test also passes all 64 pairs of targets. Advancing the source launches six ticks and moving them two layers outward keeps their nominal free arrival phase but makes the outer slot miss in all 64 of that test. Another unit lies in the path.

**Deliver the timing from the start.** For just one pair of remote receivers, an earlier source firing at T-48L at ±(R+14+16L) works for any L ≥ 1 up to the available history. It can be at the first main epoch. Only these units are present, with none farther along the arrival path. The same translation argument gives the auxiliary slices at T-1,T. The direct calculation compares all 15 local templates with a one-period earlier launch through 22. In the full example with R=64, the sources and target were launched together four periods earlier. The remote outputs and all six ordinary stages including the next one passed for every target word. This is delivery and use of an old pair while the main station continues.

**Buy a specified continuation.** If every selected k ≥ 3J+1, then through T+48J+4 the central region |w| ≤ 7 agrees with ordinary service from T onward. On slices T-1,T the extra material is at distance at least 16k+6. Even at unit speed it stays clear over the stated interval. Earlier ordinary measurements are unaffected. The claim is for a finite J with the corresponding distance. There is no protection against all future returns.

**Repeat with fresh local devices.** For m collections at epochs T_j=48j, j=0 through m-1, take k_j=H+8(m-1-j), H ≥ 3J+3. Install only those pairs of units once before the earliest target and launch each auxiliary pair one period before its collection at ±(16k_j+30). Provide ordinary main requests from the earliest target through the last collection and J later frames. This collects targets nine frames apart, in order. All the main responses survive and the collection interval is 48. To see why, write R_j=16k_j. Compare to the history with all dormant units and no sources, which has the usual main reads. Extra source events for j start at T_j-52 at radii between R_j+26 and R_j+34. They cannot reach another unit by their own output time, 74 ticks later, since neighbouring base radii differ by 128. At a later read l steps away, even the earlier event's nearest possible distance to its readout is at least 128l+21, greater than 48l+74. The next source cannot spoil the previous read either. Its available lead is at most 26 ticks and the nearest gap exceeds 90. Thus each read has the same local evolution as with its own pair alone. For the central region through the last deadline the available elapsed time from event j is 48(m-1-j)+48J+56, less than R_j+26-7. These cone comparisons need no assumption that damage keeps travelling only at packet speed.

Eight two-collection scripts with H=1 and J=0 pass as well, a finite example below that conservative bound. In contrast, keep one pair at R=32 and send two successive ordinary auxiliary firings toward it. On 64 ordered target pairs the two complete local effects pass 64 times then zero times. This scores the full expected outputs and local counterfactual check together. The repeated construction uses the same main station but consumes fresh side apparatus. A continuously restored fixed receiver remains missing.

## How little passive matter could suffice?

A different test removes all auxiliary instruments. Allow arbitrary changes of **both initial digits at one fixed spatial site**, the same for every request and load. Keep every ordinary contact and the original background elsewhere. Require 4-a at 4 and a single joint digit at O at some time 0 through 43. Even separate times and decoders for the two requests are allowed, fixed independently of the loads. Also demand correct ordinary answers at 52 for every second launch. **No such site works.**

The parity of i+j+w+t is invariant under the dependency arrows. Odd observations at O carry no data. Only one initial digit at the site enters the even sector. If it is unchanged the ordinary trace depends only on a. Otherwise allow each of seven nonzero residues.

For a site w ≥ 17 choose request V. In blank material an isolated change cannot reach below w-ceil((t+6)/2). At each even number of updates from -6 use that support bound. One step later the newly reached layer has at most one arbitrary neighbour per site, hence displacement at most one. At the next step this alone rounds to zero one layer farther. The two initial slices permit the induction. In the ordinary left-moving experiment the upper axial bound from -4 through -1 is four, then floor((12-t)/3) by the packet formula. Through 42 the two bounds differ by at least three layers even at w=17, checked at each tick. No rounding neighbourhood combines the two. An older term cannot meet the other component's current neighbours either, since the edge changes by at most one layer per step. The origin therefore cannot acquire the unasked bit. Reflect for w ≤ -17.

For the remaining 33 layers there are 3,696 active modifications. Exchange i,j, negate both, or reflect w with the corresponding label and question exchange. These operations preserve the contact pattern, sign on the stripe, rule, origin and success condition. The weighted census uses all orbits. Only **17** modifications pass even the first two requirements, three with unit magnitude and 14 with magnitude three. A +1 at (1,3,0) or (3,1,0) on -6 gives joint times 20,32,38. A -1 at (2,2,0) on -6 gives 14,32,34,36,40,42. The larger surviving cases are the symmetry orbits of +3 at (0,1,1) and -3 at (0,2,0), (1,1,0), (1,3,0), again on -6. For the representatives, first word 001 and second word 000 require next digit 4. The two positive unit placements give 5 and the negative one gives 2. The +3 gives 7 and all three -3 cases give 3. Reflect the words as well as the site for the negative-w partners. See the exact ticks in [RESULTS.txt](RESULTS.txt), which lists locations in time,w,i,j order.

An initial test mistakenly advanced the older slice through the newer one instead of specifying both. This is harmless for an isolated unit but larger displacements can already affect neighbours. Correcting the initialization added the fourteen magnitude-three first successes. All seventeen still fail the next ordinary requirement. This exclusion concerns passive initial stock at one site. Additional contacts, more sites, time aggregation, an adaptive sampling clock or different outputs lie outside it.

## Physical and statistical costs

Both waiting designs spend two auxiliary launches at a specified time and place. Each launch has 16 marker contacts, up to eight data additions and 16 choice contacts with known phase and sign. The central design fixes four source bits. The two-unit design fixes two. Relative to independent fair source loads this selects fractions 1/16 and 1/4. No source content has to depend on a main label, mask or request. The oscillators are one or two prescribed deviations amid an organized two-slice preparation. For an array multiply by the number of selected slots. The activation horizon and station positions are built into that preparation. The auxiliary pulse manufacture uses ordinary drives. Neither the original synchronized drivers, the waiting stock nor a person able to gather the results was manufactured from unselected stock.

For endpoints of radius at most R and elapsed time D from the older initial slice, prescribing two complete slices through radius R+D+1 suffices. At period four that is 96 times the number of prescribed axial layers in bits of deficit relative to uniform independent digits, before drive and choice supplies. This is an upper prescription, without a universe prior. Growing delay or continued service is paid for in length, time, synchronization and occupied outgoing matter. In a bank, opposite sides at radius R+5 cannot inform one common point before at least R+5 more ticks from those events. The bank has spatially distributed physical uses. It does not deliver a global answer by that same time.

Given q, either joint digit at O yields the actual pair exactly on this ensemble. Relative to each original label the decoded law places 17/20 on that pair and 3/20 on its complement. Parity is exact. In the unassisted comparison without shared entanglement or another label carrier, even allowing label-independent shared randomness, the trace bound gives at most two total correct masses over the four labels for one qubit at fixed q. Here they sum to 3.4. Worst per-label total variation must be at least 7/20 if the joint digit is accessible. One can average over independent q after restoring the original order. The stronger claim that inhabitants can resolve, record and act arbitrarily on any level of the field does not follow. Real responses of other sites, including the demonstrated conversions, delimit what has been built.

## Verification and scope

[Receive.lean](Receive.lean) uses the kernel and Std. `Receive.Packed.tick_lanes` proves the 16-bit packing arithmetic including no carry, borrow, rotation masks and rounded division. `scalar_step` identifies the literal six neighbours. `Receive.Native.physical` proves the two-unit trajectory obeys the raw open-axis law by a checked blank boundary. `combine` permits any residual satisfying `Outgoing`, namely its own undriven equation, stripe-0 support, transverse cancellation and the stated far band. `use_after` proves the ordinary and leading tick-four responses, the return at 32 and the (1,0,0) consequence at 33 for either orientation and arbitrary spares. The initial -6,-5 slices and residual conditions are explicit premises. Their production by the earlier sources and #2171 is the argument above. The independent central-unit [ReceiveSplit.lean](ReceiveSplit.lean) proves the packed local update and both visits, joint, split, quiet edge checks and replacement table. Its open-axis and earlier-packet transfer use the same support reasoning on paper. Neither proof checks the entire distributed construction.

I revisited the two first-account arguments most sensitive to later matter. The earlier echo experiment, using extra unit additions at 9, passes all 525 adjacent-profile comparisons through 30 including the empty slot. For the earlier turn, send +2 on the 7s stripe and -2 on 9s at 15. This is a terminal experiment with no further markers. Use the directed coordinate z=sw-5. [ReturnWake.lean](ReturnWake.lean) proves preservation of the two seam identities on each side and of amplitude bounds under the six-tick expansion. From the initial signed-row conditions it proves expansion at every subsequent time, central sign reversal every six ticks and the travelling samples indefinitely. [recovery.py](recovery.py) rechecks the initial rows 84 through 91 from the raw launch, including the unwrapped recurrences. These give a stationary parity on odd ticks and both bits in the two samples z=-13-2m at ticks 84+6m and 86+6m. Neither the period nor the expansion is claimed after a later launch, reflection at a finite boundary or unaccounted return.

The Python checks use a separate packing by axial row, raw scalar cross-checks and blank outer planes. The finite script and the analytical transfer arguments have different scope. In development, shifts of the extra sources that preserved nominal travel phase failed when another unit lay on the way. I retained this negative control. The first Lean drafts needed explicit bit-width and index conversions, cancellation at the off-stripe sites and the integer negation lemma. No missing proofs or native decision procedure are used. [Axiom queries](ReceiveAudit.lean) and [results](AXIOMS.txt) show only subsets of propext, Classical.choice and Quot.sound for the listed statements.

With Lean 4.33.0, Python 3 and assertions enabled, run from this directory in a copy with a writable build folder.

```sh
set -e
mkdir -p build
export LEAN_PATH=build
lean -j1 -o build/Receive.olean Receive.lean
lean -j1 -o build/ReceiveSplit.olean ReceiveSplit.lean
lean -j1 -o build/ReturnWake.olean ReturnWake.lean
lean -j1 ReceiveAudit.lean > build/axioms.log
cmp AXIOMS.txt build/axioms.log
python3 -IB recovery.py > build/results.log
cmp RESULTS.txt build/results.log
```

The open engineering question is now specific. Find a path from the actual split at 43 to fresh storage and replacement control without importing the loads again, and test the next ordinary response at 52. A new synchronized source or expendable side station must remain in that account.
