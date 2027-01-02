# B. A working instrument can supply another instrument's controls

Two ordinary stations can each answer a question and send their **unasked** bit to a third station. The incoming bits install a four-way program. After the third station loads its fresh pair, no further drive is needed. With the incoming program fixed, a **single blank site** at the old choice tick suffices for a fresh decision. These experiments answer different causal questions.

There is a limit on manufacturing the switch. Reproducing its exact local release by free motion after loading would require an earlier site to know the newly loaded bit. This excludes an entire class of replacements of that contact. The other installations already show why this is too narrow to bound the attainable response tables.

A separate construction uses material left by a turn of an old pulse. This material can wait an arbitrarily long even delay in the open channel. With one more unit it creates two changes on the receiving stripe at exactly the choice tick. These results concern organized supplies. No closed constructor, manufactured fresh decision, detector with memory or sustained receiver repair has been obtained.

## 1. The four program words

Use i,j modulo four, w integral, two initial raw slices of 3. At each site take floor((1 + sum of six current neighbours)/3), subtract the previous digit, add any input for the next tick and reduce modulo eight. A stripe on plane c at w adds h times (-1)^j on (c-j,j,w) for all four j. All additions are after the raw update to the indicated tick. Unspecified additions vanish.

An ordinary station centered at (c,0,W), epoch e, has bit centers A=W-3,W+3. For each actual bit d put +1 stripes on A-1,A+1 at e-4 and amplitude 1-d at A on e-3. At e, asking for the first bit puts +1 at A-1 and -1 at A+1, asking for the second reverses those signs. All are stripes on c. Read the station center at e+4, 4 for zero and 3 for one.

* The receiver at O=(0,0,0) can have any ordinary prefix at spacing 48 ending at -48. Use its usual marker and data at -4 and -3, loads x,y, with **no** last direction command.
* At epoch -46 run ordinary sources at (2,0,-20) with loads i,a asking for i, and (2,0,20) with loads b,j asking for j. Here i,j denote selected bits. At -42 they answer 4-i and 4-j while sending the unasked bits a,b toward the receiver.
* Put +1 at T=(1,3,0) at -8 and -1 at S=(1,2,0) at -7. These are individual sites. An isolated unit changes sign every other tick and is absent on intervening ticks. The units initially occupy alternate times. Supply both once, independently of all loads and questions.

At tick 4 the raw response at O is

    4 - ((x AND NOT a) OR (y AND NOT b)).

| a,b | Receiver loads 00,01,10,11 | Report |
|---|---|---|
| 00 | 4333 | OR |
| 01 | 4433 | x |
| 10 | 4343 | y |
| 11 | 4444 | Constant zero |

Every word is kept. The only distributed direction commands were ordinary source and earlier receiver requests. Their synchronization is supplied. The new program is selected by two **loads** at -49, before the current x,y arrive. Each of T and S needs its own placement. A solitary T in that setting does not trigger S on the next tick.

### Actual arrival

In the #2171 A signed stripe solution, six ticks translate an outgoing packet two steps with no change of profile. After 42 ticks the two leading packets have shifted 14 steps inward from -17,+17. Thus at -5 they have central displacement -2 at -3,+3 multiplied by the transverse sign. At -4 each bit d has outer arm d and inner arm d-2. The selected packets are six places further out on each side.

The cut of [Actuator.lean](Actuator.lean) at -5 is the radius-seven ball about O. Only the two central displacements and S with +1 occur. At -4 use radius eight **before** the marker. It contains the incoming arms and T with +1. Even the nearest arms of the selected packets at absolute axial eight have transverse distance at least two. Distances use shortest transverse paths. The fields old and arrive describe these local values. The marker, load, every step to the response and independence from the exterior are checked in the proof.

The transfer uses separation before contact. Opposite signed stripe contributions cancel at transversal neighbours of either plane, even while old receiver packets pass source waves. In the free phase profile of #2171 the leading argument is 3sw-t+6+2d for direction s. It must lie between zero and six for a nonzero displacement. Through -4 the inward trains therefore have |w| at least two, with disjoint rounding neighbourhoods and distance at least three from S and T counting transverse distance. Earlier receiver packets move outward, with 3|w| at least 48+t-16, already eight or more axial steps away at -8. Thus no other matter affects the stated phases. This reasoning uses the actual ordinary trajectories through an arbitrary ordinary prefix. The same aperture hypothesis suffices for other histories. In Lean i,j run over residues 0 through 3 and k=w+8. The updates only use k-1 where k is positive, so no endpoint calculation uses an axial boundary value. General preceding special uses need not do so.

### A separating cut and two physical gates

At -1 the whole radius-five aperture is independent of x,y. At 0 within radius four the receiving stripe agrees with the undirected preparation plus the unit at T. Its four arm stripes have displacement d-1 before the transverse sign. It depends on x,y alone. All other relevant values depend on a,b alone. These are the explicit fields minusOne, zero, data and control. The side material can already depend on earlier commands and interact internally.

[relay.py](relay.py) checks a stronger property in the finite installations. From -8 through 0 the whole receiving stripe agrees with its undirected reference plus the isolated phase of T in every program. All off-stripe digits remain independent of the current load at fixed other stock. The full check crosses eight previous ordinary receiver words, four selected source pairs, four unasked pairs and four loads. All 512 pass the apertures, previous reads, source reads, factorization and responses. The radius claim suffices for the port comparison.

At 0 the sites (1,1,-2) and (1,1,2) give **4+a and 4+b**. Site (1,1,0) gives **1+a+b**. Site (0,2,0) instead gives 5444 in program order, correcting a provisional misreading of the fourth digit. At tick 1, (0,0,-1) and (0,0,1) give 2+x and 2+y except under 11 when both give 3. Thus some receiving digits now depend jointly on program and data. At tick 2, (0,0,-2) and (0,0,2) give

    4 - (x AND NOT a),     4 - (y AND NOT b).

Both inputs can thus be physically enabled or suppressed. Under 00 both reports are present at once. Collecting them is a further measurement.

Force these last two tick-2 digits to 4,4. Under 00 the response remains 4333 even after this replacement. Under 01 and 10 both rows become 4443. Forcing 3,3 instead gives 3333 in all four programs. Other signal paths matter. These two reports cannot be treated as the complete input to the last operation.

## 2. Choosing after loading

**Natural control sites.** At tick 0 replace just the two digits 4+a,4+b by 4+p,4+q. This means raw overwrites or, with known old program, additions p-a,q-b. If a,b agree, the whole response switches to program p,q. If a,b disagree, the old program prevails on every such substitution and every load. The copies can matter decisively without serving as a general replacement for the rest of the apparatus. They are four edges apart. A single origin for both alterations needs lead time.

**A single blank.** Fix the sources at 01. B=(0,1,-1) is raw 3 at tick 0 for every load. Deliver only one setting there.

| Addition at B | Actual digits | Use |
|---|---|---|
| -1 | 4343 | y |
| 0 | 4433 | x |
| +1 | 4443 | AND, or its complement as a parity guess |

Three possible local states are necessary for three deterministic rows at one fixed place and time on the same launch. The greatest change is one. This minimum concerns the final symbol alone, assuming a common fixed hardware state and mandatory raw output code. A unit is the smallest nonzero modular change. Two ticks late the -1 gives 4333 in the tested history.

**Stronger event.** With 00, either single unit change to the program pair gives a coordinate. As a third alternative add +3 to (1,1,0), changing its 1 to 4. This gives 3443, exact disagreement by the event 4. It charges three alternative addresses and more amplitude.

### Why the isolated switch cannot just be supplied earlier

Require the **same** apertures as in the B experiment, radius five at -1 and radius four at 0, with only B changed at 0. Allow any apparatus but require free motion after the load at -3. At fixed earlier stock, y and override, the fresh x load cannot change either site P=(0,0,-1), Q=(3,1,-1) on that same tick. The setting may be arranged independently well in advance.

The raw law runs backward by the same neighbour calculation. Infer what earlier matter would be needed for B's changed digit to have arisen freely. The inferred -2 slice changes at B with the opposite sign, the other required sites staying fixed. At P the nominal neighbour sum on -2 is 18-x and at Q it is 18+x. Both see B. Both -1 digits are 3. For a +1 late symbol the required digit at P on -3 is therefore **3-x**. For -1 the required digit at Q is **3+x**. The radii suffice even for Q at distance three. Each result violates the simultaneous-load condition.

[ActuatorLimit.lean](ActuatorLimit.lean) proves this for arbitrary raw fields satisfying the hypotheses. Even with random earlier matter independent of uniform x given y and the requested nonzero symbol, the chance of matching both apertures exactly is at most 1/2. Each fixed earlier stock can suit at most one x. More generally if the relevant earlier-site laws given the two equally likely x have TV distance d, the chance is at most (1+d)/2 by binary discrimination. Input-correlated prearrangement can defeat the argument.

This obstruction concerns the specified pair of physical apertures. A different apparatus can have the same **output laws** with other material elsewhere. The four unmodified programs already obtain two coordinates and a parity advantage without post-load drives.

## 3. What can be excluded

Use independent fair original receiver labels, toggling both by one independent bit with probability 3/20 before loading x,y. Use independent pairs and common flips across earlier ordinary stations. The physical a,b are then fair and independent of each other and of current labels and loads. Fixed-program experiments instead specify actual incoming bits. Selecting 01 from random source pairs would accept only 1/4 of attempts. The main four-program test requires no selection.

Conditional on actual programs, the two coordinate accuracies are each 17/20. OR guesses parity correctly on three of the four physical loads since the common flip preserves parity. Invert AND in the one-blank test for the same score. Keep every attempt, including the fourth constant program in equal proportion. For local three-way interventions use equal setting weights independently of preparation. All nominal outputs are valid. Count invalid outputs as failures on mandatory tests.

For a common unassisted qubit encoding, each balanced sign component of a binary response is bounded by the length of the corresponding vector coefficient of the four Bloch vectors. Parseval bounds the sum of squares by one. Convex mixtures independent of the label preserve the bound. Ordinary scores 0.85 each leave parity at most (1+sqrt(0.02))/2. Here squared biases sum to 1.23 with OR or inverted AND. Even lowering each score by 1/40 leaves 1.0475. For exact disagreement lowering each by 3/25 leaves 1.0008. Those tolerances in worst per-label, per-setting TV are impossible. The comparison uses one setting per preparation and no extra label channel or shared entanglement.

The causal proviso matters. At the cut the relevant stripe has **the same values** at fixed loads in every program. The other relevant digits have the same values at fixed program for every load. With independent supplies it makes sense to require the stripe encoding to stay fixed under changes of program material, also at fixed independent shared seed. Each program then acts as a different effect on that encoding. The upstream instructions exist before the load. They are preprogrammed independent settings.

Fitting just the joint transcript of such settings and answers is easy. Share a fair program word with the encoder. Given the label, draw the common flip and send the single answer bit for that word. The decoder reports both the word and that bit. This uses program information in the encoding. Marginal independence of program and label alone cannot exclude it. The dimension claim on the preprogrammed run needs the encoding premise. The B intervention holds *all* preparation fixed and permits requiring a fresh local decision independent of the encoder. Delivering such a decision physically is a separate obligation.

**Calibration trap.** Bin by original source labels instead of actual programs. Errors on the two unasked bits are independent 3/20 since they come from different sources. The nominal 00 parity and 01,10 coordinate scores become 1089/1600, 12403/16000, 12403/16000. Squared biases total only 23562459/32000000. This witness fails. Nominal 11 parity success is 809/1600. One may instead specify actual settings or use extra access to the two physical program digits. Logging those digits, keeping them for comparison and containing any disturbance are charged. Answering the requested source bit does not itself reveal the unasked one.

## 4. Continued service and failure

The two suppliers can work again. Give them arbitrary new loads and directions at epoch 2, starting with markers at -2. The receiver answer on tick 4 is unaffected. Both sources give their fresh answers at 6. The check crosses all 1,024 combined launches for previous receiver word 000, selected source bits 00, every program, every load and both new source triples.

There is an unbounded-delay extension. For integer m at least one put the suppliers at axial positions plus and minus

    D = 20 + 48(m-1),    first epoch e = 14 - 3D.

Send the initial unasked bits inward as before. Continue both ordinary services every 48 ticks with arbitrary subsequent triples. Use the same receiver at tick 0. Both sources give **m more ordinary replies after tick 4**, through tick 6+48(m-1). This buys time by increasing distance and preparation lead. It does not clean a source after the disturbance reaches it.

By -4 the leading waves have traveled D-6 steps in 3(D-6) ticks, an even number. They reach the same effective centers -3,+3 in the same phase. Later launches cannot overtake them. The ordinary stage separation applies on each side including direction changes. The next inward leading center is at least sixteen places behind at those slices. Through -8 the approaching trains do not interact. Earlier receiver traffic remains on plane zero.

On the left compare with just its ordinary source and the previous receiver history, omitting the opposite source, receiver apparatus and final preparation. Reflect on the right. At -9 and -8 the corresponding open half-lines agree, with the -8 oscillator confined to w=0. At every later tick t the respective side still agrees at |w| greater than t+8 by one-edge speed. The omitted receiver drives at -7,-4,-3 all have |w| at most t+8. The opposite source drives are across the center. Thus all reads with D greater than t+8 are protected. The last claimed tick has six places to spare. Conversely the latest drives about epoch 2 are outside the receiver cone. Earlier extra packets do not enter its arrival apertures. Deterministic replays at D=68,116 include multiple previous frames and respectively two and three post-terminal services at each supplier.

**Failure nearby.** At D=20 supply fresh programs on the next inward launches and reinstall the two receiver units 48 ticks after the first. All 64 first-load, first-program and next-program combinations miss radius-seven clearance at 38,39, before reinstalling. With all four new receiver loads, just 9,6,6,5 of 64 trials match their required rows on programs 00,01,10,11 respectively. These are table matches against the actual loads. The 256 attempts use previous receiver word 000 and both source answers zero, varying all other program and receiver loads in the two rounds. No failed trials are filtered.

Instead omit the receiver reinstallation and new launch. Ask both sources again on 00 at epoch 50. At 54 each is correct in only 16 of 64 cases. An initial 00 program with load 01 and next program 00 gives source digits 2,5 instead of 4,4. Arbitrary earlier terminal programs cannot silently be included in the ordinary-prefix result.

## 5. Old material creates two timed changes

After the first seals I used A's turned-packet residue for a different task. This experiment replaces the two suppliers and the pair of units above.

At an even age L at least 90 before the new choice, run an ordinary station at (2,0,-8) on **actual** 01, asking for its first bit. It answers at age 4. At age 15 put signed stripes +2 at w=-1 and -2 at w=1 on plane 2. This turns the leading unasked packet. The apparatus and its products on plane 2 can coexist with any ordinary receiver prefix on plane zero. At receiver tick -5 add -1 at (0,1,0). Use the ordinary marker and load.

Locally the receiving stripe agrees with its undirected reference through -1. At exactly 0 two changes appear by free motion, **+1 at (2,2,0) and +1 at (1,3,0)** for every load. B=(0,1,-1) is still blank. At B choose -1,0,+1. The rows are 4343,4443,4433. The order differs from the earlier 01 installation. The single-site parity advantage survives either allowed phase of the old material.

Remove just the first generated change on the tested age-90 history and the rows become 4343,4343,4333. Remove both and get 2222,3333,3333. Insert only these changes on an otherwise undirected receiver without the earlier equipment and get 4433,3333,3333. The remaining material contributes. Omitting the turn, switching to age 91 or reversing the -5 unit gives 3333 on every choice. Placing that unit four ticks earlier gives 2223,2233,2233. Its nominal resting period cannot be applied while in contact with the old matter. All twelve age-90 cases checked for subsequent clearance fail at 42,43.

### Why this apparatus can wait

Use z=w+3. The turned row occupies a signed stripe around z=0. The script independently reconstructs ages 84 through 91 and A's seam checks. Define E on rows to negate values at |z|<8 and use the original value two steps inward everywhere else. At |z|=7,8 require r(z)=-r(z-2 sign z). E preserves these seam equalities. At seven the outside neighbour becomes the negative of its old value by the seam at eight. At eight the inside neighbour is the needed translation by the seam at seven. Elsewhere both neighbours transform identically. Thus E commutes with the signed two-slice update on such rows, using oddness of floor((1+s)/3) under sign reversal. The checks verify the seam, signed magnitudes at most three, six unwrapped transitions and r(t+6)=E r(t) on the two initial slices. Expanding these transitions block by block preserves the bounds and gives the forward solution on the open channel.

Only two local slices are needed before the terminal intervention. For a tick-4 answer, old -6 and current -5 need radii eight and nine. Every plane-2 stripe site has transverse distance at least two. Thus -4 through 10 in z covers the needed values. In this window the profile is four-periodic from age 84. Sites 4 through 10 are zero on the six initial rows and stay so under E. At -4 through 3 the six-tick shift negates the value, with the first six rows already alternating sign every two ticks. The two printed profiles and their negatives cover every age. Earlier ordinary receiver packets have |w| at least ten at ages 42,43 by direct substitution in the phase formula. This explains why age-90 and 92 apertures suffice for every even delay. Whole-stripe comparisons in the finite cases support a **local** extension under this proof. No infinite waiting on a fixed ring is claimed.

Payment still includes the -5 unit and timed last setting. A fair earlier load provides 01 with probability 1/4. The other three earlier pairs give 3333 on every setting in the tested controls. Preparing original 01 with the common flip gives the desired supply with probability 17/20 and actual 10 otherwise. Reporting the successful branch alone would require a check, criterion and survival charge. Its ideal scores are not unconditional scores of that mixture.

## 6. Charges, adverse evidence and replay

Each ordinary source or prefix use consumes a marker on 16 sites, up to eight data contacts and 16 synchronized signed direction contacts. The two T,S placements are a single fixed two-site prescription and have no independent setting bits. The two unasked random bits carry two program bits under independent uniform loading. They already belong to the source stocks. They cannot be counted again as fresh late randomness. The receiver marker and data and the known previous input or recorded heralds in fixed programs remain charged. A uniform three-way late choice has entropy log2(3). No generation law for the setting or exact 3/20 probability is inferred.

The turned-packet design uses eight further amplitude-two contacts for the turn. Its remnant, empty channel and moving debris remain part of the stock. The supply of two completely fixed initial slices of a width-four ring of length N would cost 96N bits of deficit relative to independent uniform digits. This is a sufficient prescription size. It gives neither a minimum nor a natural prior. Waiting and continued service use increasing time and space in the open results.

Removing either unit in the two-source apparatus gives 3333 under every program. Omitting only one source can mimic its zero bit, so a single successful row does not verify a claimed arrival. Among 384 single unit perturbations of either sign on the even sector in the output cone at -2,-1,0, respectively 144,175,175,141 change at least one entry in program order. Respectively 17,17,17,8 yield a row with at least one invalid digit. These are deterministic challenges. The fault population is unspecified. Removing just one receiver marker gives 3333,3333,3343,4443.

In exploration, terminal agreement alone gave misleading candidates. Some earlier arrivals changed the physical load sites at -3. In an initial scan, directly prescribing both starting pulse slices ignored the possibility of already overlapping matter. Some provisional two-unit solutions failed when started from actual source drives. The final tests launch every source from quiet stock. A direct eight-step kernel expansion was interrupted for cost. The checked replacement certifies four intermediate fields cell by cell before the last four steps. Proof development also required closing free payload variables, unfolding the two-step definition before its component and reducing local arithmetic before inversion.

**Exposure.** I initially used only the material declared in B's first account. After all four first seals I consulted A,C,D reports, A's intercept script, my own work and baseline proof materials. The waiting construction depends on A's turned-pulse result. [PLAN.md](PLAN.md) preceded depth tests. No outside service, unsealed parallel work or further researcher was used.

### Replay and scope

Run `python3 -IB relay.py` and compare stdout with [RESULTS.txt](RESULTS.txt). Standard library, assertions enabled. The full recurrence packs axial cells in 16-bit lanes on a ring of 256 except for the stated extensions. A separate fault calculation packs variants within a backward cone. Shift and multiply for division by three are checked on every possible biased sum. The script compares 12,288 direct scalar updates. No endpoint used here can receive a periodic copy by its deadline. In short controls the maximum horizon from first possible contact is under 110, the named stations and drives lie within 24 of O, and their next copies are at least 208 steps away. The scaled runs enlarge the ring. No boundary absorber is used.

For Lean 4.33.0 use an empty output directory and Std only.

```sh
mkdir -p build
export LEAN_PATH=build
for unit in Actuator ActuatorLocal ActuatorGates ActuatorLimit
do
  lean -j1 -o "build/$unit.olean" "$unit.lean" || exit 1
done
lean -j1 ActuatorAxioms.lean > build/audit.txt
cmp AXIOMS.txt build/audit.txt
```

| Files and principal statements in namespace Actuator | Inputs and conclusions |
|---|---|
| Actuator.lean, certifies, through_zero, chosen, command_sum | The two raw apertures, marker and load, separated release fields, four responses and program trit |
| ActuatorLocal.lean, symbols, two_sites, one_site, strong_site | Same cut and specified interventions, including the mixed-program counterexample |
| ActuatorGates.lean, gated | The first receiving mixes and both physical gated digits at tick 2 |
| ActuatorLimit.lean, recover, reverse_cut, needed, obstruction | Raw inversion and contradiction at fixed earlier stock for either nonzero exact-aperture override |

[ActuatorAxioms.lean](ActuatorAxioms.lean) audits every named theorem. [AXIOMS.txt](AXIOMS.txt) reports only propext, Quot.sound or no axioms. The proofs use kernel reduction, with no native decision oracle. The emitters' motion to the aperture, prefix separation, the turned-pulse extension, population claims, TV comparisons and measurement assumptions remain analytical or computational as stated.

The next physical test should permit a different actuator with the same reporting task but collateral signals elsewhere, so it can evade the reverse-cut obstruction. To test actual renewal, demand the following two apertures and further service by every cooperating station without uncounted replacement after the decision.
