# Can OI's rounded rule carry matter? Assessment of the round of 29 December 2026

Research record for issue #2099. A draft, not for merging. AI investigators and an AI critic; no human specialist has reviewed it. No manuscript, premise or release is changed.

## 1. The answer

**The rounded rule has exact moving bodies, but they don't survive ordinary conditions. Large waves gain nothing from their size.**

1. **Compact bodies can move for ever in empty surroundings.** The smallest known one starts with three non-zero cells. The investigator had predicted none.
2. **They are fragile.** A change of one unit in one nearby cell destroys the best small mover in about one case in three. Most collisions end in a growing hot cloud. In a warm background the three bodies tested are gone within 20 ticks.
3. **Longer waves don't live more of their own periods.** Two separate programs agree. For a wave of fixed shape and direction only larger numbers help, and that is better resolution, not physical scale.
4. **In a warm background no average binding force was found.** One lump shape at two strengths followed the linear rule on average for 30 ticks, and the linear rule holds nothing together. This speaks against bodies held by an average force. It isn't a proof.
5. **Exact conservation with real bonds (question A) is possible for three isolated particles,** but only if some states are forbidden and one heat store serves the whole world. A local version is open.

**Verdict under the frozen rules: retain.** The critic agrees. Section 6 gives the reasons, and says where the rules leave room for another reading. In addition, as my own advice: lower its priority for matter.

## 2. B1: conservation and scale

The rounded rule: new value = (sum of the six neighbours ÷ 3, rounded) − earlier value, modulo q.

Life N = number of wave periods until the wave deviates by one half from the linear one. The time a wave needs to cross one wavelength is the same as its period within 0.7 %, so N is also the life in crossing times.

**Warm background** (random −1, 0, 1 added to both slices), box of one cubic wavelength, amplitude 1:

| Wavelength | 16 | 32 | 64 | 128 | N ∝ wavelength^s, 95 % range for s |
|---|---|---|---|---|---|
| First program, mean N | 35 | 40 | 33 | 25 (6 runs) | −0.06 [−0.34, 0.18] |
| Second program, median N | 33 | 23 | 24 | 21 (4 runs) | −0.26 [−0.53, −0.02] |

- **Reading fixed in advance: no gain,** in both programs. At amplitude 2 the lives alone leave it undecided in both. The sharper measure from the scatter of all long waves (first program, 212 runs) gives s = −0.03 [−0.12, 0.08].
- The four runs of the second program at wavelength 128 weren't checked by reversal, for lack of budget. Without them its s is −0.24 [−0.54, 0.06], the same reading.
- **The critic tried noise strengths 1, 2, 3 and 10 and three directions,** for wavelengths 16 to 64 with the scatter measure, and found the same.
- **Reason (measured and estimated, not proved).** The rounding error is flat noise down to the longest waves, over more than four decades of squared wave number. In three dimensions, averaging over more cells then cancels both the longer period and the weaker restoring force of long waves. The formula N ≈ 25.6 × amplitude² × (volume ÷ wavelength³) fits.
- **Resolution does help:** N grows as the amplitude squared.
- **The method can see a gain:** a control with rounding on the links between cells gave s = 2.2 [1.8, 2.6].

**Cold background.** Waves along an axis die faster the longer they are. **Exception, proved:** waves along a body diagonal are never rounded. Any profile travels unchanged for ever, and any other field evolves as if the wave weren't there, away from the ends of the alphabet. So these waves are perfect, but they can't push or be scattered by anything.

**Heating against macroscopic conservation.** Every warm cell gains 2/27 = 0.074 of energy per tick, at every scale. Still, a wave's amplitude survives inside the much larger heat for the N periods above, with no loss on average. So approximate macroscopic conservation and steady microscopic heating do coexist, for a limited time that doesn't grow with wavelength. The energy in blocks isn't kept, however large the block.

**Finite alphabet.** Heat reaches the ends of the alphabet after about 0.1 q² ticks in large boxes. The wave is lost some time after that. For fixed q, long enough waves always lose (measured for q = 32 to 128, estimated beyond).

**A choice that matters.** If the amplitude grows in proportion to the wavelength (same steepness), N should grow as wavelength squared. One pair of runs shows it: 35 periods at wavelength 16, 125 at 32. The frozen rules count this as resolution, because the alphabet has to grow too. Whoever regards steepness as the physical strength of a wave would read B1 more favourably.

## 3. B2: matter

**The old survivor is a standing pattern.** It was start no. 4 of the smallest strength. No cell ever feels a force; each only flips its sign every two ticks. Nothing holds it together. About one such start in 40 is expected by chance.

**Exact movers.** The smallest, checked in three separate programs:

> First slice: −1 at (0,0,0) and +1 at (0,0,2). Second slice: −2 at (0,0,1). After 10 ticks the same pattern has moved two cells along the axis.

- Another mover, with −1 on (1,0,0), (0,1,0), (0,0,1) and then −2 on (0,0,0), moves one cell along every axis in 5 ticks. Its speed is 0.60 of the speed of sound.
- They need no wrap-around. The five smallest ones checked work for every tested q from 5 upwards if the background value is at least 2 and at most q−3. Movers with larger values need more room.
- They arise by themselves from small starts, and some come out of small starts that turn hot. In 100 dense hot starts the critic saw none.
- A wider search (about 240,000 starts and 80,000 pairs, partly estimated) found **23 distinct single movers**. Twenty-two advance 0.2 cells per tick along each axis they use. One is faster: 0.25 per axis along a body diagonal, or 0.75 of the speed of sound. New ones were still turning up at the end, so the list isn't complete.

**Bodies at rest with real binding** are easy to find. The simplest has period 6. The strength of any compact pattern of a given width is limited, because the force of rounding is limited (short proof; the numbers were computed in floating point and not rechecked).

**Robustness.** Required for level M2: 90 % of slightly disturbed starts.

| Body | Unharmed after 60 ticks |
|---|---|
| Diagonal mover | 65 % |
| Three-cell mover | 12 % |
| The two movers with period 5 along an axis | 14 to 16 % |
| Fastest mover | 60 % |
| All 23 movers | 6 to 65 % |

The score doesn't clearly rise or fall with size, up to about 40 cells. The number of deadly changes grows with size, but so does the tested surrounding. Only one phase of each mover was tested, so differences of 10 points mean little.

**Collisions.** Survival was defined before the runs: three sound-crossing times later, at least half of the energy is still in a compact body and, if it was moving, it keeps at least half of its speed.

- **Number and variety:** 300 shots for each of 14 pairs, random in direction, sign, timing and offset. Between 64 and 250 per pair were real hits.
- **Best case,** diagonal mover against its own kind: 76 % after three crossing times, but only 40 % after ten. The critic's own shots gave 67 % and 28 %. The first number mostly means that the hot cloud hasn't caught up yet.
- **Clean collisions are rare.** For the diagonal mover, 2 to 6 % of the hits, depending on the target, leave no hot cloud. The mover is then thrown straight back or turned, and stays intact. The three-cell mover shifts a flipping cell by four cells in 0.7 % of the hits and goes on unharmed. The target usually takes no recoil. No resting body was seen set in motion.

**At the ends of the alphabet** nothing compact was found. This was searched but not rechecked.

**Heat and binding.** A lump in a warm background was compared with the linear rule. The table gives the squared deviation of the average motion from the linear result, relative to the lump itself:

| Lump strength | Warm, average over many starts | The same lump, cold |
|---|---|---|
| 30 | 0.0006 ± 0.0008 | 1.97 |
| 3 | −0.012 ± 0.013 | 8.1 |

- **What it shows:** in the cold the rounding acts strongly on the lump; in the warm it averages out. For one step this is exact if all three remainders of the neighbour sum mod 3 are equally likely. For later steps it is a measurement.
- **What it doesn't show:** a body that survives only in some runs, or wanders, would disappear in the average. I tested one lump width, one noise strength and 30 ticks. The test was designed after the first B1 and B2 results. Its first version failed a control and was discarded.

**Level reached**

| Surroundings | Level |
|---|---|
| Empty, middle of the alphabet | M1, plus exact but fragile movers; M2 not reached |
| Warm | none of the three tested bodies survives |
| Ends of the alphabet | nothing found |

## 4. A: three bound particles

The setting is a flat square lattice, not the three-dimensional rounded rule.

- **As stated, no such step exists** (proved for two particles, counted for three). The trouble is too little heat: a state that has just formed a bond, but holds less heat than the bond released, can't be run backwards.
- **With two restrictions it exists,** for kinetic energy 1 and bond energy 2. The step is an explicit table. It makes and breaks bonds, and keeps energy with binding and momentum exactly, for three particles alone in an empty plane. The critic tested 427,704 states with separate code: no failure.
- **The price.** Of the states with energy at most zero, where bound bodies live, only one third remain. The restrictions also break the symmetry of the lattice.
- **Not local.** One heat number belongs to the whole world. With fixed neighbours, no such step exists in general unless the total momentum is zero.

The gap found in the literature was a *local* model, so it stays open. The count shows where the difficulty sits.

## 5. How the three results fit together

- **Cold:** the force exists, but the empty state isn't stable. A single cell changed by one unit stays harmless. Of small lumps with values ±1, 26 % set off spreading heat with 3 cells, 75 % with 5, and 96 % with 8. A broken body is probably such a lump.
- **Warm:** the state keeps its character while it heats, but no average binding force was found.
- **Compatible conditions, as you required, were not found.** Robust matter exists nowhere in the tested range. The fragile movers exist only in cold surroundings. There, waves along an axis live long only if they are strong and short, and the perfect diagonal waves don't act on matter.
- **Likely reason (interpretation):** the rule has no exactly conserved local energy (SM section 4.2, *Theorem (no local energy with real values)*, for q ≥ 5). If there were one that is zero only in the empty state and positive everywhere else, a small disturbance couldn't heat the empty state without end. Question A asks for such an energy in a different, particle-like model.

## 6. Decision under the frozen rules

| Verdict | Met? |
|---|---|
| **Promote** | No. There is no gain with scale, and level M3 isn't reached |
| **Deprioritize** | Not in our reading; by the letter it can be argued (see below) |
| **Retain** | Yes, as the remaining case |

**Where another reading is possible.**

- By the letter, B1's half of *deprioritize* is met: no gain in both programs, cold and warm. The choice therefore hangs on how B2 is graded.
- The level scale has no place for an exact mover that is fragile. If "M2 not reached" counts as M1, the verdict is *deprioritize*.
- The critic and I read it as *retain*: M1 means "doesn't move", and these bodies move; and the searches were not complete.
- A point about scope, not about the rules: B1's cold result holds only for waves along an axis.

**What I would not do:** start another large round on matter in this rule. The heat test in section 3 is an argument against large bound bodies in a warm state like the one tested, and small bodies break too easily in the cold.

## 7. Unresolved objections

1. **The searches are bounded.** Bodies of more than about 40 cells, or with periods over 60 ticks, could be tougher. The first search missed movers that the critic found within seconds, so no list here is complete.
2. **A disturbance of one unit is large for a body of strength 2.** Tough bodies would have to be larger, but the force limit works against strong ones.
3. **The heat test is narrow,** see the limits in section 3. The critic read it but didn't recompute it.
4. **At amplitude 2 and above** the direct wave lives are undecided. The verdict rests on amplitude 1 and on the scatter measure.
5. **Steepness or amplitude:** see the choice at the end of section 2.
6. **Not rechecked by the critic:** the wider search (23 movers and their scores), the shares of lumps that ignite, the solver's "none exists" answers, the ends of the alphabet, the strength limit, the finite-alphabet and packet runs.
7. **One critic, no fresh final reader,** as agreed. The critic also checked this text (27 findings, in `criticism/FINAL.md`). One was not adopted: it had looked for the SM theorem in an outdated copy of the paper.

## 8. Recommended next decision

**Keep the rounded rule as "retained", with lower priority for matter, and take up the local version of question A next.** The question: can each cell or particle own its heat, so that a reversible step with exact energy, binding included, and exact momentum exists for three particles? If the count says no, that is a clear obstruction for the tested class. If it says yes, the same count for four and more linked particles comes next. Only then can a body be pushed.

- **Why:** both the literature and this round point to the same missing piece. An exact local energy would keep the empty state stable, and for that the heat store must be local.
- **Size:** counting only. A took 8 minutes and 8 processor seconds for its version. I'd plan 30 minutes, 300 processor seconds and three participants.
- **Limit:** such a law would be built by hand. It would be a test object, not OI's law.

## 9. Resources

| | Used | Limit |
|---|---|---|
| Processor seconds | 942 | 1,200 |
| Minutes | about 37 until the push | 90 |
| Participants | 6: four investigators, one critic, one coordinator | 6 |
| Automatic check starts | 1, started by the push of this record | 1 |

- A few text scripts of one investigator (under a second) ran outside the meter.
- The first returns were frozen before the critic or I compared them. B2's wider search came afterwards and is kept apart in `B2/follow/`.
- Nothing from Codex or from your separate investigation was read.
