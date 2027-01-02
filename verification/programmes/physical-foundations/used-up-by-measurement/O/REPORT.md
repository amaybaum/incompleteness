# Line O. An observer inside the rounded rule: late question, joint record, later act, again and again

World: cubic lattice, two values per cell, next = (⌊(sum of six neighbours + 1)/3⌋ − value one tick ago) mod 2. Background: stripes (⌊t/2⌋+x+y) mod 2. A *wrong cell* differs from the stripes. A *signal* is a wrong cell that runs along a column, one cell per tick. A *lane* is a column that carries signals.
Tags: [Lean], [finite], [numerical], [proof], [reading], [conjecture].

## 1. Answer
**Yes, in a prepared world.** One AND device of #2145 is enough for the observation, for every endless stream of questions and facts [Lean]. A second AND device further along the same lane reads the record and carries out *any* later plan F(question, answer), again in every cycle [finite certificate + short proof; the step from lanes to the raw rule in space is Lean].
What makes reuse work is the code. Every cycle must produce the same number of answers, whatever the data. Then all delays are known in advance.
**The common reason for the earlier failures is proved:** a signal whose presence makes any difference anywhere outside its column can't have run on undisturbed [Lean]. So reading always delays, stops, doubles or echoes the signal. If the number of such disturbances depends on the data, a fixed timetable fails.
By hand: ordered rod, device cells, the code, arrival in step. No cure for a lost signal in the two-device chain. Nothing here is quantum.

## 2. Construction
**Code.** A cycle has four slots. Question c ∈ {0,1}: two signals, in slots 2c and 2c+1 of the question lane (upwards). Fact i ∈ {0,1} with value v: one signal in slot 2i+v of the fact lane (downwards). Both lanes have a signal in exactly one slot: 2c + answer. There the device fires.
**Why one lane then keeps both.** A firing delays everything behind it in the lane by 2 ticks. Answer 1: the device fires at the second question signal, so the pair leaves with its distance unchanged. Answer 0: it fires at the first, so the second leaves 2 ticks late. Place of the pair = question, distance in the pair = answer.
**Second device.** Mirror image of the first, same lane, height H above it, with a *plan lane* of its own coming from above. The plan puts its signal where the pair would be for the wanted (question, answer). Each observation is made twice per cycle; the second half uses the opposite plan. So device 2 also fires exactly once per cycle, and its half tells F(question, answer).

## 3. Results
| # | Statement | Kind | Weakest point |
|---|---|---|---|
| 1 | For all endless c, facts y0, y1, slot distance 2q ≥ 4 ticks, first arrival 2p ≥ 2: the contact cell is wrong exactly once per cycle j, at tick 2(p+(4j+s)q+j)+1 with s = 2c+answer | [Lean] `Observer.selects` | the streams start as prepared lanes |
| 2 | Before cycle j there were exactly j answers, whatever the data | [Lean] `cnt_at` | – |
| 3 | At every height h ≥ 1 above the device, for every cycle: four looks at one lane cell at ticks fixed in advance show c, not c, "c=0 and answer 1", "c=1 and answer 1" | [Lean] `readable` | h is arbitrary, so the record lasts; but it travels. "Look" is the analyst's reading of a raw value; result 6 is the device |
| 4 | Late choice: two question streams that agree before cycle J give the same whole world at all heights ≥ n+2−2(p+4Jq), at tick n | [Lean] `common_past` | the choice comes from below as a signal |
| 5 | The surroundings of the rod (35 columns) may be anything | [Lean] `in_any_world` | endless exact rod |
| 6 | Both devices in one world: lane programme = raw rule at every cell and tick, for all lane contents with the two shield conditions | [Lean] `Two.exact` | shield conditions are checked in the runs, not proved for the code |
| 7 | Answer and later act are right for all 128 single cycles (2 questions × 4 fact pairs × 16 plans) and all 16,384 pairs of cycles | [finite] | H = 60, cycle 240 ticks, slots 12 ticks |
| 8 | The same for all endless sequences, same parameters | [finite] certificate + [proof] 4.1 | not in Lean |
| 9 | Also 64 random runs of 40 cycles; H = 250 (64 runs); raw rule in space: 6 runs, and 3 with random cells outside the rod | [numerical] | samples |
| 10 | Choice made by a hand near the device (two flips, one slot apart, at clock times fixed in advance): 0 errors in all 512 histories of three cycles. Raw rule: 0 of 64, also with random surroundings. Plain code with such a hand: 16 of 64 wrong | [finite] | the hand is not built |
| 11 | No reading without disturbance: section 4.2 | [Lean] `reading_disturbs` | q = 2, stripes; not when four side neighbours of the lane are wrong at once |
| 12 | In an additive law no cell shows the chosen fact; it can agree in at most 6 of 8 cases | [Lean] `not_affine`, `at_most_six` | question and facts loaded by superposition |

## 4. Proofs
**4.1 Endless chain.** *Certificate* [finite]: for all 128² pairs (x,y) the complete final state of the run [x,y] is the sum of the final states of [x] and [y], moved rigidly. y is moved by one cycle length (244 ticks). The echoes of x come later by 2 ticks for each signal of y they have met: 4 in the question lane and 4 in the fact lane, always.
*Induction.* (i) Influence travels one cell per tick. (ii) The signals of one cycle and direction form a group. In light-cone coordinates a question group is about 45 wide and a group of echoes about 105, at cycle distance 122. So groups of one direction never touch, and each meeting of two groups happens alone. (iii) By the certificate each group leaves each meeting in its standard form, with a delay that doesn't depend on the observed data. Only the outgoing echo in the plan lane has a plan-dependent delay. It meets nothing but later plan signals, and each of those loses 2 ticks per earlier act, always one act per cycle. (iv) So every cycle meets the devices in the same state as the second cycle of a pair, 244 ticks later each time. ∎
**4.2 Reading disturbs.** Hypotheses: the rule holds everywhere; stripes plus any wrong cells at all, so any number of devices; a signal runs up column (x0,y0) for ever, one cell per tick; the four side neighbours are never all wrong at one height; at tick 0 none of them is wrong one cell ahead. Claim: erasing the signal gives another solution, equal at every other cell and tick.
Idea: to advance, the signal needs all its side neighbours right, one cell ahead and one behind. A neighbour cell that it tips must become wrong at its height, just when that place must be right for the signal to leave. So it tips none. ∎
**4.3 Earlier failures.** Each answer 1 puts one echo into each incoming lane. What comes through these lanes later is 2 ticks late. Partners that come another way are not late. This is what happens to the hand near the device (result 10, plain code). The chain with one act *or none* per cycle would fail in the same way: device 2's echo delays the questions but not the facts [proof]. The equal-delay code cures both.

## 5. Two perspectives
| | Outside analyst | Inhabitant made of the same matter |
|---|---|---|
| Trace | always there; the rule is one-to-one | – |
| Readable record | results 1, 3 [Lean] | device 2 reads the lane at height H [finite + proof] |
| Names question *and* answer | pair's place and distance [Lean] | all 16 plans, also "equal/unequal", physically carried out |
| Used for a later decision | – | act = one firing of device 2. It changes the contact cell and sends an echo up the plan lane |
| Repetition | endless [Lean] for the observation | endless [finite + proof] for the act |
Open step: the plan is a prepared stream. That a device *computes* its next plan or question from its acts is not shown. After the act the pair runs on. An act at the first signal delays the second one once more, so a third reader must know the plan.

## 6. Reliability and supply
* *Essential:* both signals must be at the contact height at the same even tick. A hand one tick or cell off gets no answer, never a wrong one (64 of 64 histories for each of the 10 smaller errors tested off the signal's own path). It then also misses the next cycle, since its clock counted on that answer. An error of a full slot is simply the other question, and it can give wrong answers.
* *Who keeps the time:* after the start the lanes do. Each answer delays both partners alike. This was the only source of synchrony found; the first arrival in step is prepared.
* *Faults, one device, all signals in lanes:* one signal missing or 2 ticks late in cycle 1 costs at most that answer; later cycles were right in all 200 runs of each of 4 kinds, at shifted ticks [numerical].
* *Faults, chain:* one missing question or fact signal in cycle 1 spoils later cycles in about half of 48 runs, partly with false answers [numerical]. The chain doesn't get back into step. This is its main weakness.
* *Used per cycle:* observation 2 question + 2 fact signals, 1 echo out in each lane. Chain: 4 + 4 + 2 to 4 plan signals. Lanes must otherwise be blank. Six prepared cells per device, kept for ever. Rod: 35 columns (chain 55), at least as long as the working time. Nothing piles up at the devices; record and echoes leave along the lanes.

## 7. Abilities to test other worlds with (lines S and Q)
| Ability | Law-independent form | What the law must supply |
|---|---|---|
| Late choice | two continuations of one state outside the cone of the choice; in each the chosen fact is got | signals that run without wear; a contact that acts only when two arrive. Additive laws fail (result 12) |
| Joint record | one carrier; a second device inside carries out any plan F(question, answer) fixed later | a place to read behind the first device |
| Reuse | timetable independent of data, for all streams | equal disturbance per use, or the same delay for both partners |
| Copying | the carrier runs on after reading and can be read again | echo or second carrier; here with known delay |
| Undoing | put back what the reading did | not shown here; one-to-one laws allow it only for an agent that reaches all echoes |
| Adaptive plans | later question depends on earlier answers | not shown here; needs a route from echo to question lane |
Use these against S and Q only as "*if* such a reader exists there" [reading].
Lesson for both lines [reading]: "reading disturbs" can be a theorem in an ordinary deterministic world. It limits no question here, since record and copies survive. So disturbance alone is no quantum sign.

## 8. Expectation and outcome, open points
As expected: one device is enough, and equal delay cures reuse. Not expected: one lane keeps question and answer together, and the disturbance theorem. Delay as a selector (approach c) was not pursued.
Open: result 8 in Lean; a chain that returns into step after a fault; a hand built from matter; adaptive plans; a source of ordered rod. The line can stop here.

Files: `lean/` (Observer, Two, NoTrace, Select are new; the others are unchanged from #2145 and #2147), `build.sh`, `chain.py`, `chain_all.py`, `certificate.py`, `hand.py`, `raw.py`, `raw2.py`, `far.py`, `faults.py`. `check.sh` runs everything (about 2 minutes), output in `check.log`.
