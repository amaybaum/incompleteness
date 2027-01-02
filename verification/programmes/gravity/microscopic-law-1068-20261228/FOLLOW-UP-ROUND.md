# Can another microscopic law carry OI's waves? Result of the follow-up round

**Status.** Report to the owner, as delivered on 28 December 2026. Research record, not an established claim (§A.46). The owner then approved both steps of section 8. This folder is the first. The second, the compatibility check, isn't part of this record.

## 1. The answer

**There are laws close to OI's form with good waves, but OI's principles don't lead to them.** By the test we agreed on, approach 3 ends *as a derivation from OI*. What remains is a *candidate* that would need new assumptions.

| Question | Answer |
|------------------------------|-------------------------------------------------------------------|
| **1.** Does any OI principle demand waves that hardly fade? | **No.** OI's own basic rule satisfies the structural principles and has no waves with one speed in all directions when every state counts equally. Three places in the papers do assume loss-free waves for the observer, but they don't say which microscopic law produces them |
| **2.** Can waves last longer than sound when every state counts equally? | **Undecided.** We found no such law and no proof against it. The critic sees no real hope |
| **3.** Do waves last longer in a calm world with little energy? | **Yes, the colder, the longer** (theory, and simulations up to wavelength 64). But for very long waves, theory still expects sound: the range grows only with the square of the wavelength. The calm must be there from the start, and no OI principle fixes how calm |

## 2. The best find: the angle law

Each cell holds an angle. At every tick the old angle is reflected about the common direction of the neighbours:

$$x_{\text{next}} = 2\,\arg\Big(\sum_{\text{neighbours}} e^{ix}\Big) - x_{\text{before}} .$$

Where the neighbours cancel exactly, the cell keeps its old angle. Otherwise this is OI's second-order form, with the linear sum replaced. For small differences it becomes OI's wave rule. The angles are continuous, so OI's finite capacity is missing at this stage.

| Property | Result | Status |
|----------------------------|-----------------------------------------------------|---------------------|
| One-to-one | Yes | **Lean** |
| Energy | Exact and never negative. OI's basic rule keeps its energy only up to multiples of $q$. For the rounded rule we proved earlier that no exact local energy exists ($q\ge5$) | **Lean** |
| Momentum | Exact. So there is no friction that would stop long waves | **Lean** for the momentum, simulated for the waves |
| Calm states | They stay stable on average, at every temperature | **Lean** |
| Speed | Equal in three directions within 0.5 % | Simulated in three dimensions. The figure comes from one program, a second supports the result |
| Fading | The colder, the weaker | Simulated, two programs |
| Prediction of the fading | A formula without free parameters fits within 6 % at the lowest temperature, for one wavelength | Simulated, second program only |

**This isn't our invention.** Reflecting spins without changing their energy is a known simulation method. What we add is its use as a microscopic law, with exact momentum and long-lived waves. A quick literature search found no such study, but that proves little.

## 3. Why this isn't yet an answer for OI

1. **The calm start is an extra assumption.** Maximum disorder doesn't supply it, and an observer's local records can't imply it. *My assessment:* this is the mildest problem. OI's main paper already treats initial states as a separate input, and all of physics needs a special beginning.
2. **The range isn't shown.** Light-like range needs a regime that no simulation has reached. The estimate goes 22 to 23 powers of ten beyond the measured fading. And the waves remain sound in a medium: the remaining heat singles out a state of rest.
3. **A cell must hold very much.** I consider this the hardest problem.

| Route | Binary digits needed (extrapolated) |
|----------------------------------------------------------|---------------------------|
| Best law of the last round | about 135 per number, 540 to 820 per cell |
| Angle law, simply rounded | about 210 per angle, 420 per cell. Proved: the state stays calm. Not proved: the waves survive |
| Angle law, finite, with one hidden register | about 210 per angle, plus some 200 in the register |
| Finite law with two registers, but without interaction (section 4) | about 550 to 870 per cell |

*For comparison:* suppose every internal state counts towards OI's area entropy. That is our assumption, not OI's. Then a Planck-size cell may hold only about 2 binary digits. With OI's usual assumption on entropy, a cell about 2.5 Planck lengths wide may hold about 13. **This is a strong tension with those assumptions, but not a contradiction with the area law itself.**

**Further weaknesses**

- **Too hot.** At the warmest temperature that would allow the range, the heat would exceed the observed energy density of space by roughly 117 powers of ten, if cells have Planck length. The real state would have to be far colder. By my estimate that needs even more digits.
- **Two worlds.** As on a chequerboard, the law splits space and time into two parts that never influence each other. OI's basic rule shares this.

## 4. Finite versions

- **A hard limit for laws without extra registers.** With finitely many values and an exact energy of this kind, a single smallest disturbance in an otherwise uniform world never leaves its place. This holds in two or more dimensions *(Lean for cell-by-cell laws; paper for laws that move many cells at once, if they have limited reach and treat all places and axes alike)*. It doesn't forbid larger waves in a warmer state.
- **Registers help.** Small hidden stores in each cell can take up the rounding errors. Then the energy is a whole number, never negative and exact for ever *(paper)*. An investigator proved this for my proposal, and a critic found a similar rule independently.
- **Exact momentum as well is impossible** with finite registers and cell-by-cell updating *(paper)*. Violations can be made very rare, but so far only with a great many digits or without interaction.
- **Finite angle law with one register.** Its energy is exact, and waves run in the simulation. But momentum leaks a little at each tick. To make the leak small enough, about as many digits are needed as with simple rounding.
- **Finite law with two registers.** Here momentum is almost exact, and waves fade very weakly in the simulations of two separate programs. But it works only with a simpler, square energy. The critic showed what that means: apart from rounding, this is a *linear* law, in which waves pass through each other unchanged. So it isn't the angle law, and different things in it can't affect each other. It is also built by hand.
- **What is missing:** a finite law with exact energy, almost exact momentum *and* interaction. We found none that needs fewer digits than simple rounding, and no proof that it is impossible.

## 5. What we learned on questions 1 and 2

- **More values alone don't help.** This concerns laws that first mix the values inside a cell, keeping their sum and momenta, and then move them. If evenly spaced values all count equally, the mixing can never perfectly reverse a certain imbalance inside the cell, however many values there are *(paper)*. That this makes waves fade like ordinary sound is only an estimate.
- **A strict test for waves that beat sound.** If every state counts equally, the average flow of such a law may contain only one kind of quadratic term, $c^2e^2-|p|^2$ *(paper; the checked version covers waves clearly better than sound and one density per cell)*. This has the form of the invariant quantity in special relativity. It is an observation, not evidence for OI. Laws in which plus and minus play equal roles pass the test automatically, so it can't settle the question.

## 6. What went wrong

- **Leads of mine that failed:** a formula for the longest possible range, and my rule with two registers, which still had friction. The investigator found a better rule, but only for a law without interaction.
- **A claimed symmetry** of the angle law fails where the neighbours cancel exactly. The machine check found this. The conservation laws aren't affected.
- **Statements that were too broad** and were corrected by critics: that only hidden labels can weaken the fading, that no finite version with exact energy carries waves, a temperature estimate that contradicted its own formula, and the digit count of the finite law with two registers.
- **Several numerical predictions** missed their stated limits. The working files list them.
- **One small calculation** of 0.2 seconds ran outside the time meter by mistake. It is included below.
- **The first draft of this report** overstated the conflict with OI's area entropy and didn't say that the waves remain sound. A separate fact check found this.

## 7. Criteria

| | Angle law in a calm state |
|--------------------------------|----------------------------------------------------------------|
| **1** No answer put in by hand | **Failed:** the temperature and the calm start are inputs |
| **2** One speed in all directions | Met (simulated) |
| **3** Waves last long enough | **Failed as agreed:** the strength of the fading isn't fixed by principles. Range only extrapolated |
| **4** Usable energy | **Met** for continuous angles (Lean) |
| **5** Forms by itself | **Failed:** exact energy also means that a hot world stays hot |
| 6 Real observer | Not tested |
| 7 Interaction | Waves scatter off each other. Different kinds of matter not tested |
| 8 Robust | Partly: survives some heat, but not a loss of exact momentum |
| 9 Close to OI | Form yes, linearity no, finite capacity only with the problems in sections 3 and 4 |
| 10 Checkable | Good |

## 8. Recommendation

**Stop the search for further laws.** Better versions of the laws we know change only the number of digits, and no OI principle selects them. Other laws aren't excluded, but we have no concrete candidate that would justify more searching.

**The overall result of both rounds** would then be: *we found no way to derive light-like waves from OI's present principles. The most direct route we know needs at least three additions: a non-linear rule, a calm start, and far more capacity per cell than OI's usual entropy assumption allows, if every internal state counts. No finite version with interaction and moderate capacity is known to us. Even then the waves are sound with an extrapolated range.* Whether OI should take any of this on is your decision. I don't recommend adopting anything now.

I suggest two next steps:

1. **Secure the record.** Put the results, proofs, Lean files and failures of both rounds on the existing draft pull request #2095. Until now they exist only in this temporary environment and in the files I send you. The pull request stays a draft. The manuscripts stay unchanged.
2. **A small compatibility check, mostly on paper.** Suppose the angle law replaced the basic rule. Which of OI's results would survive, and which would fail? Would it help with two open steps named in the papers: the missing real energy (SM, section 4.2) and the missing local source for gravity (GR, section 6.2)? This would show whether the candidate is worth any further effort. **Cost:** at most 100 processor seconds and three participants at once.

## 9. Costs and limits

- **Used:** 318 of 400 processor seconds, about 32 minutes, 10 AI participants including the fact checker, at most 4 at once including me.
- Predictions were fixed with a checksum before the decisive calculations.
- "Lean" means checked by machine. "Paper" means a written proof that a second AI reader checked. For laws that move many cells at once, that reader was me. No human expert has checked any of this.
- Nothing was published. No manuscript, premise or GitHub entry was changed. Codex's work was not consulted.
