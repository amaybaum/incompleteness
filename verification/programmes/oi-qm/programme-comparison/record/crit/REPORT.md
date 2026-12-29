# Critic K2 (informed): rule T, claims 1-3
143.6 of 250 s. Own programs in this folder; I read own/device.py, obst.cpp, len.cpp only after my own results. My fast slice rule was compared with the literal cube rule on 400 random fillings: 0 differences, nothing leaves the 4x4 slices.
**Result: the numbers of claims 1-3 are right. Three wordings are too strong, and one weakness is missing from the text: without any fault the device passes nothing.**

## Worst first
1. **No flip at all: the device is dead** (all cases, starts 1 and 2). The healthy, untouched device ends with BOTH arms blank next to the centre; the output is silent for all four pairs of bits, and nothing sent from outside can ever enter again (a blank slice stays blank here). "At most one flipped site" is therefore wrong; it needs "exactly one". The flip isn't endured, it is the switch that opens the other arm.
   There is a simple reason why it can't work: with common drives the device is mirror-symmetric, and the output cube is its own mirror image. So without a fault, bits (0,1) and (1,0) must give the same output: it can't follow one side.
   Count over the 33 first ticks (none, 16 left, 16 right): works in 24, silent for ever in 9.
2. **One more flip in use kills it in 25 of 64 cases, for good** (table below).
3. **The "damaged side" has a perfect source.** The flip is one wrong site in the pattern at tick 0; afterwards that outer slice is overwritten 'as if nothing had happened'. What is shown: after one wrong start pattern, that side is shut out for ever. Not shown: a source that goes on failing DURING the nine start ticks. One wrong site in one start drive: on the healthy side it ruins all 12 flips in 58 of 144 cases (start 2: 51); on the damaged side it costs some of the 12 in 3 of 144 (start 2: 2).
4. **Two faults:** one flip on each side: 256 of 256 silent. Two flips on one side: 50 of 120 work, 70 silent.

## Claim 1 (distance limit): right, with a stricter wording
All states, exact. I split the graph of all states into its cyclic parts and asked whether a part can show both outputs at the same tick. Longer rows only need the parts found for the shorter row.
| slices k | output s0/s1: states that can steer for ever | output s1/s2 |
|---|---|---|
| 2 | 2154 (25 parts) | - |
| 3 | 174 (5 parts) | 8824 (155 parts) |
| 4 | **0** | 1466 (46 parts) |
| 5 | 0 | 1176 (4 parts) |
| 6 | 0 | **0** |
- **Too strong if read as "the source has no influence beyond this distance".** For k=4 and 5 (output s0/s1) and for s1/s2 at k=4 and 5 there are firing cyclic states where the source can wait as long as it likes and then change the output ONCE. Example k=4: slices 0365 0536 CA53 6CA0, period 3. For k>=6 I did not finish this question. Say "steer again and again".
- It holds only from special states, only for a 4x4 cross-section, and depends on the output cube: for the 8 other cubes the first limit is the same (k=3 yes, 4 no), but the second is one shorter (k=4 yes, **5 no**). Wider slices: not tested.
- The device sits exactly at the limit: its dead arm is the blank plane, then M, M', D' (k=3), then the source.

## Claim 2 (device): right for 12 + 12 flips
- Starts 1 and 2, both sides, 12 listed positions, all message sequences for ever (closed set of states): the healthy side's bit is the output in every cycle, one single state of the four inner slices at each cycle start (left damage, start 1: 0000 0365 0536 CA53). The 4 other positions on each side: silent for ever.
- It is even stronger than claimed: the inner slice of the damaged arm is blank, so that side may send ANYTHING, not only the two words.
- In starts 3-16 of steer.txt the listed flips do not all work on both sides in my check (start 3: site 3 works left, not right). Don't cite those.
**Hidden cheats?** No knowledge of the fault, no rewriting of the four inner slices, no timing that depends on data: drives, word length and reading tick are the same in all cases. To be said openly: 32 outer sites are set from outside at every tick; the inner start pattern and the 9 common drives were found by search for exactly this; an outside clock is needed; the receiver can't tell "bit 0" from "device dead" (both silent), nor which side it hears.

## Claim 3 (obstruction): right, but not "at every tick"
- 115,055 states counting the start itself (yours 115,054), silent -> firing: 0; firing -> silent: 551,270 transitions. This holds when tick 0 carries the check slices with at most one flip on one side, and everything is free FROM TICK 1.
- **If tick 0 is free too, it is false.** Outer slices (7753, 278C), (FE9F, D6FA), (210F, FFFF) give the centre 1, 1, 0, 1 (replayed with the literal rule). So write "after the check slices, with any setting from tick 1 on".

## One more flip at the start of a cycle (64 sites x 4 bit pairs, all later messages)
| | next output right | back in the usual state after that cycle | cut for ever |
|---|---|---|---|
| start 1, left / right damage | 39 / 39 | 39 / 39 | 25 / 25 |
| start 2, left / right damage | 39 / 39 | 39 / 39 | 25 / 25 |
- The same 39 in both columns; no case in between. Of the 25, 21 (start 2: 17) are silent at once; 4 (8) give one wrong answer, the opposite bit, and are then silent.
- By slice (start 1, left damage; harmful of 16): dead arm 0, M 6, M' 12, D' 7. Start 2: 0, 6, 12, 7.
- "For ever" is meant strictly: I tried EVERY drive of the healthy side (all reachable states, at most 124,274): none of the 25 ever comes back to the usual state. For the other flips a drive back exists.
- At the later ticks of the cycle a flip in the inner slices spoils the current answer in 17, 5, 0, 0 of 64 cases (ticks 1-4), but it leaves the usual state in 25-35 cases (start 2: 22-32). A wrong site in the healthy source at tick 0 of a cycle: 8 of 16 wrong.
- So this is no lasting protection: about 4 in 10 single flips at the start of a cycle destroy the channel.

## Why exactly four positions fail
The flip acts only once, through which cubes between C and D fire at tick 0. Untouched (start 1) these are the four corner cubes and the centre. The 16 flips give only 8 patterns, in pairs. An empty site adds an edge cube (8 positions, all work). An occupied site switches off one corner cube: sites 3,6 and 9,12 the two corners on one diagonal (work), sites 0,5 and 10,15 the two on the other (fail).
The untouched device dies because both arms die together. The other arm is saved only if the news reaches the centre by tick 2: in all 12 good cases the cubes between M and M' then fire differently from the untouched run (111 instead of 000), in the 4 bad cases only at tick 3, and the other arm dies as in the untouched run.
The bad diagonal is the one on which the middle slice M (8661) has its occupied corners; in start 2 (M = 1668) M lies on the other diagonal, and the bad sites are 3, 6, 9, 12. This is an explanation of these two starts by following them (all 16 flips), not a proof that no start can serve all 16.

## Suggested sentence
"After exactly one wrong site in one side's start pattern (24 of 32 positions), that side is shut out and the other side steers the output for ever by a fixed code; without a fault, or in the other 8 cases, the output stays silent, and 25 of 64 further single flips at the start of a cycle silence it for good."
