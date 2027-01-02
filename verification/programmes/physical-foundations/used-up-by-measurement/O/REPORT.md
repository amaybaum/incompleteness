# Line O. An observer inside the rounded rule: late question, joint record, later act, again and again

World: cubic lattice, two values per cell, next = (⌊(sum of six neighbours + 1)/3⌋ − value one tick ago) mod 2. Background: stripes (⌊t/2⌋+x+y) mod 2. A *wrong cell* differs from the stripes. A *signal* is a wrong cell that runs along a column, one cell per tick. A *lane* is a column that carries signals. A *hand* is an outside intervention: it flips a cell at a clock time fixed in advance.
Tags: [Lean], [finite], [numerical], [proof], [reading].

## 1. Answer
**Yes, in a prepared world.** One AND device of #2145 is enough for the observation, for every endless stream of questions and facts [Lean]. A second AND device further along the same lane reads the record and carries out *any* plan F(question, answer), in every cycle [finite certificate + short proof; the step from lanes to the raw rule in space is Lean]. There are two versions:
* **Without hands.** One free trajectory. Questions, facts and plans come as streams in lanes. But then all "choices" already stand in the start state, further away.
* **With two hands.** One hand puts in the question late, 10 cells below device 1. Another puts in the plan later, 50 cells above device 2. Right in all 16,384 pairs of cycles [finite]. But the hands are not made of matter, so this is no free trajectory.

**What is chosen.** The question selects between two carriers by time of arrival. The two questions don't exclude each other. If all four slots are asked, the same device gives both facts in every cycle (512 of 512 histories) [finite].
**What limits reuse.** Take one signal alone in its column. If its presence ever makes a difference outside the column, the column can't show just this signal running on for ever [Lean]. The signal itself may run on: in the AND device it does, and an echo goes back along its lane. These echoes delay what comes later; this explains the earlier failures [proof, 4.3].
Supplied by hand in both versions: ordered rod, device cells, the code, the whole timetable of the streams or hands. Nothing here is quantum.

## 2. Construction
**Code.** A cycle has four slots. Question c ∈ {0,1}: two signals, in slots 2c and 2c+1 of the question lane (upwards). Fact i ∈ {0,1} with value v: one signal in slot 2i+v of the fact lane (downwards). Both lanes have a signal in exactly one slot: 2c + answer. There the device fires. So every cycle has one answer signal, whatever the data.
**Why one lane then keeps both.** A firing delays everything behind it in the lane by 2 ticks. Answer 1: the device fires at the second question signal, and the pair leaves with its distance unchanged. Answer 0: it fires at the first, and the second leaves 2 ticks late. Place of the pair = question, distance in the pair = answer. The place needs a timetable.
**Second device.** Mirror image of the first, same lane, height H above it, with a *plan lane* of its own from above. The plan puts its signal where the pair would be for the wanted (question, answer). Question and facts are each supplied twice per cycle; the second half uses the opposite plan. So device 2 also fires exactly once per cycle, and a "no" of the plan is carried out on the second copy.
**What the code is for.** If both partners come in lanes, one device works for all data, even if the number of answers varies (`and_all_words`, #2147). The code gives a timetable fixed in advance, for a hand, a later reader or a second device. An equal number of answers per cycle is enough for that. That it is necessary isn't shown.

## 3. Results
| # | Statement | Kind | Weakest point |
|---|---|---|---|
| 1 | For all endless c, facts y0, y1, slot distance 2q ≥ 4 ticks, first arrival 2p ≥ 2: the contact cell is wrong exactly once per cycle j, at tick 2(p+(4j+s)q+j)+1 with s = 2c+answer | [Lean] `Observer.selects` | streams start as prepared lanes |
| 2 | Before cycle j there were exactly j answers, whatever the data | [Lean] `cnt_at` | – |
| 3 | At every height h ≥ 1 above the device, for every cycle: four looks at one lane cell at ticks fixed in advance show c, not c, "c=0 and answer 1", "c=1 and answer 1" | [Lean] `readable` | the record travels; "look" is the analyst's reading of a raw value |
| 4 | Two question streams that agree before cycle J give the same whole world at all heights ≥ n+2−2(p+4Jq), at tick n (one device) | [Lean] `common_past` | the question comes from below as a signal |
| 5 | The surroundings of the rod (35 columns) may be anything | [Lean] `in_any_world` | endless exact rod |
| 6 | Both devices in one world: lane programme = raw rule at every cell and tick, for all lane contents with two shield conditions | [Lean] `Two.exact` | shield conditions are checked in the runs, not proved for the code |
| 7 | No hands: answer and act are right for all 128 single cycles (2 questions × 4 fact pairs × 16 plans) and all 16,384 pairs of cycles | [finite] | H = 60, slots 12 ticks |
| 8 | The same for all endless sequences, same parameters | [finite] certificate + [proof] 4.1 | not in Lean |
| 9 | Also 64 random runs of 40 cycles; H = 250 (64 runs); raw rule in space: 6 runs, and 3 with random cells outside the rod | [numerical] | samples |
| 10 | One device, question by hand, three cycles: 10 cells below, selection and record are right in all 512 histories. 5 cells below, selection is still right in all 512, but the lane doesn't record the answer in 448: the second signal is put in after the echo has passed, so it isn't delayed | [finite] | the distance of the hand matters |
| 11 | **Both hands** (question 10 below device 1, plan 50 above device 2): 0 bad in all 16,384 pairs. Random surroundings, raw rule: 0 bad in 512 pairs (opponent's run), 0 in 4 (own). Plan hand 10 or 20 cells above: 16 of 128 cycles go wrong, since device 2's first echo then misses the plan | [finite]; surroundings [numerical] | hands not built |
| 12 | Disturbance by reading: section 4.2 | [Lean] `reading_disturbs` | one signal alone in its column |
| 13 | In an additive law no cell shows the chosen fact; it can agree in at most 6 of 8 cases | [Lean] `not_affine`, `at_most_six` | inputs loaded by superposition |

Result 11 is due to the independent opponent of this line, who found and ran it with a program of the raw rule. Repeated here with the lane programme.

## 4. Proofs
**4.1 Endless chain.** *Certificate* [finite]: for all 128² pairs (x,y) the complete final state of the run [x,y] is the sum of the final states of [x] and [y], moved rigidly. y is moved by one cycle length (244 ticks). The echoes of x come later by 2 ticks for each signal of y they have met: 4 in the question lane and 4 in the fact lane, always.
*Induction.* (i) Influence travels one cell per tick. (ii) The signals of one cycle and direction form a group. In light-cone coordinates a question group is at most 45 wide and a group of echoes at most 105 (counted by hand from the code), at cycle distance 122. So groups of one direction never touch, and each meeting of two groups happens alone. (iii) By the certificate each group leaves each meeting in its standard form, with a delay that doesn't depend on the observed data. Only the outgoing echo in the plan lane has a plan-dependent delay. It meets nothing but later plan signals, and each of those loses 2 ticks per earlier act, always one act per cycle. (iv) So every cycle meets the devices in the same state as the second cycle of a pair, 244 ticks later each time. ∎
**4.2 Reading disturbs.** Hypotheses: the rule holds everywhere; stripes plus any wrong cells at all, so any number of devices; column (x0,y0) holds one signal, which runs up for ever, one cell per tick, and never any other wrong cell; its four side neighbours are never all wrong at one height; at tick 0 none of them is wrong one cell ahead. Claim: erasing the signal gives another solution, equal at every other cell and tick.
Idea: to advance, the signal needs all its side neighbours right, one cell ahead and one behind. A neighbour cell that it tips must become wrong at its height, just when that place must be right for the signal to leave. So it tips none. ∎ The theorem is about running signals on stripes. As it stands it doesn't apply to a lane with several signals, nor to resting cells.
**4.3 Earlier failures.** Each answer 1 puts one echo into each incoming lane. What comes through these lanes later is 2 ticks late. Partners that come another way are not late. So a hand with its own clock fails in the plain code (one question signal, a fact signal only for value 1): 16 of 64 two-cycle histories wrong [finite]. A chain with one act *or none* per cycle would fail in the same way: device 2's echo delays the questions but not the facts [proof].

## 5. Two perspectives
| | Outside analyst | Inhabitant made of the same matter |
|---|---|---|
| Trace | always there; the rule is one-to-one | – |
| Readable record | results 1, 3 [Lean] | device 2 reads the lane at height H [finite + proof] |
| Names question *and* answer | place and distance of the pair, with the timetable [Lean] | all 16 plans physically carried out, also "equal/unequal" |
| Used for a later decision | – | act = one firing of device 2. It lasts one tick at the contact cell; an echo up the plan lane remains |
| Repetition | endless [Lean] for the observation | endless [finite + proof] for the act |
Not shown: a record at rest; a reader without a supplied timetable; a device that computes its next question or plan from its acts.
After the act the pair runs on. An act at the first signal delays the second once more, so one half alone can be ambiguous. Both halves together still tell the answer without the plan: the smaller distance is 12 ticks for answer 1 and 14 for answer 0 (all 128 cycles) [finite].

## 6. Reliability and supply
* *Essential:* both signals must be at the contact height at the same even tick. A question hand one tick or cell off gets no answer, never a wrong one (all 64 histories for each of 10 errors smaller than a slot). It then also misses the next cycle, since its clock counted on that answer. An error of a full slot is the other question, and can give wrong answers.
* *Who keeps the time:* with one device the lanes do, after the start: each answer delays both partners alike. In the chain they don't. The three streams are supplied at different spacings, 238 ticks for questions, 240 for facts, 242 for plans. So all delays are made up in advance and every cycle lasts 244. With equal spacings no answer came after the first cycle (0 of 256 random histories) [numerical].
* *Faults, one device, all in lanes:* one signal missing or 2 ticks late costs at most that answer; later cycles were right in all 200 runs of each of 4 kinds, at shifted ticks [numerical].
* *Faults, chain:* one missing question or fact signal spoils later cycles in about half of 48 runs, partly with false answers [numerical]. The chain doesn't get back into step. This is its main weakness.
* *Used per cycle:* observation 2 question + 2 fact signals, 1 echo out in each lane. Chain: 4 + 4 + 2 to 4 plan signals. Lanes otherwise blank. Six prepared cells per device, kept for ever. Rod: 35 columns (chain 55), at least as long as the working time. Nothing piles up at the devices.

## 7. Abilities to test other worlds with (lines S and Q)
| Ability | Law-independent form | What the law must supply |
|---|---|---|
| Late choice | two continuations of one state outside the cone of the choice; in each the chosen fact is got | signals without wear; a contact that acts only when two arrive. Additive laws fail (result 13) |
| Joint record | one carrier; a second device inside carries out any plan F(question, answer) given later | a place to read behind the first device |
| Reuse | timetable independent of data, for all streams | same disturbance per use, or the same delay for both partners |
| Copying | the carrier runs on after reading and can be read again | echo or second carrier, with known delay |
| Undoing | put back what the reading did | not shown here; the agent must reach all echoes |
| Adaptive plans | later question depends on earlier answers | not shown here; needs a route from echo to question lane |
Use these against S and Q only as "*if* such a reader exists there". The late choice here is between two carriers, so it is no example of incompatible questions [reading].
Lesson [reading]: "reading disturbs" can be a theorem in an ordinary deterministic world. It limits no question here, since record and copies survive. So disturbance alone is no quantum sign.

## 8. Expectation and outcome, open points
As expected: one device is enough, and the equal-delay code allows clocks fixed in advance. Not expected: one lane keeps question and answer together, and the disturbance theorem.
Open: result 8 and its shield conditions in Lean; a hand or plan source made of matter; adaptive plans; return into step after a fault; the disturbance theorem for several signals. The line can stop here.

Files: `lean/` (Observer, Two, NoTrace, Select are new; the others are unchanged from #2145 and #2147), programs beside it. `check.sh` runs everything (about 2 minutes), output in `check.log`.
