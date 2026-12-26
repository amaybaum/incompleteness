# Successor proposal: what does the gravity derivation really need?

26 December 2026. Private. **This is only a proposal; nothing has been carried out.** No premise, manuscript or repository change. Investigation 2b stays closed, and the search for one common principle is suspended. That search isn't a general impossibility theorem.

**Marks:** *text* = read in *Main* or *GR* · *record* = our earlier private work · *idea* = from preparing this plan, untested.

# 1. Summary for your decision

| | **1. Energy-dependent boundary entropy** | **2. Selection through merging** | **3. Light and what can be read** |
|---|---|---|---|
| Share | 55% | 30% | 15% |
| Question | What is the least a bounded local system needs to meet H-count (*GR* §2.3)? | Is there an independent reason for a law to merge states so that a constraint results? | Why should contacts read only curls? |
| Investigators | 2 × 22 min | 1 × 20 min | 1 × 10 min |
| Critic, own attempt first | 16 min | 13 min | 7 min |
| Computing limit | 198 s | 108 s | 54 s |
| First stop | 10 min | 10 min | 5 min |

**Together:** at most **60 minutes, 8 agents including me, 5 at once, 360 s of computing** (180 s of it for Lean). Model cost, from the last round: about US$6–28 expected, US$15–70 at the limit. These figures are uncertain by about a factor of two and leave out my own share.

# 2. Investigation 1: H-count

## What *GR* consumes *(text)*
The hidden sector's entropy must be **boundary count + a constant that doesn't depend on energy**. The energy must be that of the horizon first law. The system must be finite, with conserved energy. From all this *GR* uses only **one number: the slope** of entropy against energy.

Four things will be kept apart throughout:

| | Meaning | Needed by *GR*? |
|---|---|---|
| Total entropy | all microscopic configurations | no |
| **Energy-dependent entropy** | how that number changes with energy | **yes** |
| Distinguishable configurations | what allowed operations can tell apart | not stated; to be examined |
| **Slope at the horizon** | nats gained per unit of energy | **yes, the only number used** |

## Why the first test may decide much *(idea, unreviewed)*
You are right that a huge silent interior could be harmless. The difficulty may lie elsewhere, in the **price of entropy**.
- *GR*'s formulas require a slope that **grows in proportion to the horizon radius**. For our horizon, one Planck unit of energy would have to unlock more than 10⁶¹ nats.
- In a local system with a fixed smallest energy step, one step can be placed in only as many ways as there are places. That suggests a slope growing only like the **logarithm** of the size: a few hundred nats.
- If that holds in general, the silent interior isn't the obstacle. What is missing is a reason why **one more boundary cell costs less and less energy as the horizon grows**.

## Tests, in this order

| | Test | Decides |
|---|---|---|
| **1a** | **Slope.** Prove or refute the logarithmic limit for bounded local laws with a fixed energy step and a fixed region. Include conserved flux, where energy can't be removed at one place alone | whether such systems can meet H-count at all |
| **1b** | **Shape.** *GR* has entropy ∝ energy². Ordinary local systems of fixed size bend the other way. Is a *growing* boundary indispensable? | whether H-count compares states of one system or a family of different horizons |
| **1c** | **Silent interior.** Count flux loops as a function of energy, exactly on small boxes. Then let them interact | whether a volume of hidden states can stay silent **and** physically active |
| **1d** | **Stability** of 1c under changes of coupling, size and preparation. Limit: the change of slope against the slope *GR* needs | whether it is robust or tuned |
| **1e** | **Link to the first law.** Examine only three possible sources of the falling price: clocks running slower near the horizon; a boundary that grows with energy; collective states of very low energy | the **smallest list of added assumptions**, each with an example that fails without it |

**Success:** a bounded local class meets H-count, and the first law isn't put in.
**Useful partial result:** a minimal list of assumptions, each shown to be necessary within the class.
**Negative:** H-count's energy clause is the first law under another name. Then it stands as an independent physical input.

**Stops:**
- *After 10 min:* if 1a is proved, no more examples of that class. All remaining time goes to 1b and 1e, and 1c–1d are cut to one short check.
- *After 20 min:* if all three sources in 1e only restate the first law, stop and report that.

**Reused** *(record)*: loop and matter counts; the ħ relation fixes only the slope; slope and curvature for a mass at fixed Λ.

# 3. Investigation 2: merging

**Agreed limits.** Axiom 2 says that *differentiation* recurs, not that every microscopic state does *(text)*. So non-recurring states count as existing. Uniform counting of survivors isn't assumed.

**Requirements:** one finite alphabet for all sizes, energy that acts in the law, and continuing nontrivial motion.

| | Test | Stop |
|---|---|---|
| **2a** | **Reason.** Only three motives are examined: finite memory must be overwritten; conserved quantities are exchanged locally with surroundings; merging seen by an observer who ignores part of the world. Can one be stated without mentioning the constraint or its violation? | **none after 10 min → close the route** |
| **2b** | **Fixed alphabet.** Do evenly spread violations survive for ever? Seek a proof or the smallest counterexample | if they survive in every law of the class → close |
| **2c** | **Weights.** Merging favours states that many others run into. Compute the resulting weights on each energy shell and compare them with the uniform count that *GR* uses | report agreement, or the condition for it |
| **2d** | **Reversal.** *GR*'s thermal ratios use a one-to-one law. Do they survive merging, at least after settling? | a conflict closes the link to Investigation 1 |

Tests 2c and 2d run even if 2a fails, in short form, because they show whether merging and *GR* are compatible at all.

# 4. Investigation 3: light

**Known limit** *(record)*: in our construction the electric field is itself a change of a curl. So **charge is zero at every place**. Sources can't simply be added.

| | Test | Stop |
|---|---|---|
| **3a** | **Sources.** Can any law that reads only curls contain real charge? If not, what is the smallest change? | **after 5 min:** if not, the present construction describes light without matter, and only 3b remains |
| **3b** | **Reason.** Does a symmetry that OI needs independently force curl-only contacts, or is the symmetry merely the same demand in other words? | if the same demand → report as an input |
| **3c** | **Preservation.** Which ordinary contacts keep the property: collisions, exchange, recording? | one clear counterexample is enough |

# 5. Safeguards

- **No new candidate universes.** Small models serve only as examples or counterexamples for a stated condition.
- **Fixed before the start, by checksum:** definitions, criteria, stops and my own expectations.
- **Agents:** 4 investigators, 1 critic for Investigation 1, 1 critic with Lean for 2 and 3, 1 fresh final reader, me. Checking time can't be used for more search. Lean goes first to 1a and 2b.
- **Same AI family throughout:** no outside confirmation.
- **Codex:** no exchange. The investigators see no trace of that work. I once reviewed one Codex report and can't undo that. The supplementary review stays suspended.
- **Closed data:** copies of permitted masked files only. No literature, no new measurements.
- **Tags** for every conclusion: fundamental requirement, existing posit, model property, other dynamics, added assumption.
- **No automatic continuation.** I return one report and stop.

# 6. Decision

- **A (recommended):** all three, as above.
- **B (minimal):** Investigation 1 alone, with one critic and a final reader: 45 min, 5 agents including me, 200 s of computing. About US$4–16 expected.

I recommend A, because tests 2c and 2d bear directly on the counting that Investigation 1 relies on. If you want the least expenditure, B answers the most important question.
