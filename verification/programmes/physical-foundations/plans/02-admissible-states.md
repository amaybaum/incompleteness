# Replacement plan for phase 2
## 1. Origin of the admissible states · 2. One bounded law for matter and light

26 December 2026. Private. **This is a plan. Nothing in it has been carried out.** The original phase 2 is suspended. No premise is adopted, changed or withdrawn. I wrote this alone, without agents, computing or literature. Nobody has reviewed it.

**Marks:** *text* = I read it in the papers · *record* = result of our earlier private work · *idea* = untested, to be examined.

---

# 1. Summary for your decision

| | **Investigation 1: admissible states** | **Investigation 2a: law on paper** | **Investigation 2b: law in the computer** |
|---|---|---|---|
| Question | Does one principle explain several restrictions, without special starts? | Is there one candidate in which equal speeds are protected and not set by hand? | Does that candidate behave as predicted? |
| Time limit | 90 min | 45 min, alongside 1 | 90 min |
| Agents, me included | 7 | 2 more | 5 |
| Agent time without me: expected / limit | 45 / 123 min | 20 / 40 min | 50 / 120 min |
| Computing limit | 400 s, of which Lean 200 s | 200 s, of which Lean 100 s | 2,400 s, of which Lean 200 s |
| Model cost: expected / at the limit | US$7–27 / 20–74 | US$3–12 / 6–24 | US$8–30 / 19–72 |
| Approval | **requested now** | **requested now** | **not requested**; only after your decision on 2a |

**Together, 1 and 2a:** 90 minutes, 9 agents, at most five at once, 600 s of computing. I expect 40 to 60 minutes. The cost figures scale phase 1. They are uncertain by about a factor of two and leave out my own share.

**Order:** 1 has priority. 2a runs alongside it, because it needs nothing from 1. 2b waits, because 1 decides which starting states 2b may use.

---

# 2. Investigation 1: physical origin of the admissible states

## 2.1 What the papers already say *(text)*

You are right that *Main* §1.2 separates the three questions. For each possible origin this has a consequence:

| Possible origin | What OI's present text gives | Obstacle to be examined |
|---|---|---|
| **A. The forbidden states don't exist** | §1.2 sets no limit on the state space | Posit (viii) makes the space a *product*: every combination of cell contents exists. A restricted space is in general not a product. So A may need a changed posit, or other basic variables |
| **B. A local law keeps the constraint** | Nothing directly. The printed local symmetry (A6) restricts no rule in its formalised form | "Kept" isn't yet "explained": see 2.2 |
| **C. Preparation and access** | §1.2 allows structured preparations with their own hidden statistics | It allows them. It doesn't say why ordinary processes produce them |
| **D. Typicality, maximum entropy** | Posit (iv): the most random law compatible with the records | It weighs possibilities; it doesn't forbid any. As you say, the set of possibilities must come first |
| **E. Special cosmological start** | Posit (xiv) restricts the start, but only for the choice of measurement settings | Always possible, explains least. Counts as the fallback |

## 2.2 The decisive question: what happens to the states outside?

Every law has sets of states that it never leaves. **That a restriction is preserved therefore explains nothing by itself.** For each proposed restriction the investigation must say what becomes of a state that violates it:

1. **It doesn't exist** (origin A).
2. **The law drives it in.** Impossible for a one-to-one law on a closed finite world *(record, Lean)*. But reversibility isn't a premise of OI. A law that merges states could do it. Then it must merge only differences that no record holds.
3. **It leaves the region** as a wave *(record: one example)*.
4. **It stays, but shows itself as something ordinary.** Electric charge is the model: a violation of the field constraint stays in its place for ever and acts like a fixed background charge. **No special start is needed: every start belongs to some background.**
5. **It exists, survives and would be noticed.** Then only a special start is left (origin E).

Cases 2 and 4 are the precise form of your more powerful alternative.

## 2.3 The four restrictions, kept apart

| | Apparent restriction | Known already *(record)* | First test |
|---|---|---|---|
| **Energy** | total or centre readable at the surface | possible with a kept constraint. But *any* locally conserved quantity can be given such a constraint, so it explains little | does an interaction **force** the constraint? |
| **Entropy** | entropy of the hidden region follows its area, and few states per cell if σ is to be small | *GR* §3.1 defines σ per boundary mode; its microscopic basis and value are open | **count** the states allowed by the energy constraint: do they grow with area or with volume? |
| **Light** | two transverse waves; calm surroundings | a local symmetry of the joint law gives the field constraint. In a class of laws without matter it also gives two waves. Calm is a separate demand | is "calm" kept by any law, or is it only low excitation? |
| **Limits on knowledge** | of two partner quantities only one can be known | holds for half-known starts. A joint local symmetry alone does **not** give it | does any *kept* constraint limit what an embedded device can learn? |

**My expectation, written down in advance:** the four aren't one restriction. Energy and light could share an origin, namely a local symmetry of the joint law. Calm and the limits on knowledge probably have another. I expect that you are right about maximum entropy.

## 2.4 Method

**Broad look (first 7 of each investigator's 25 minutes).** Four restrictions times five origins gives twenty boxes. Each gets one of: *follows from OI · needs a named addition · has a counterexample · open*, with its cheapest test.

**In depth (the other 18 minutes, one branch per investigator):**
- **Forced constraints.** Candidate principle: *what acts on matter is acted on by matter, with a local symmetry of both together.* Does it force the energy constraint, the light constraint, or both? What if energy itself is the source?
- **States outside.** The five cases of 2.2 as theorems or explicit small laws, including laws that merge states.
- **Statistics, preparation, access.** An exact statement of what maximum entropy can and can't do. Can devices that obey the same law prepare the restricted states in ordinary processes?

**Counterexamples first.** For each pair of restrictions we look for a law that has one but not the other, in both directions. One example each separates the pair for good.

**Why ordinary interactions preserve it.** A restriction counts only if it survives *every* local interaction of a stated, natural class. Survival in one hand-made law doesn't count.

**Lean (200 s), in this order:** (1) a one-to-one law can't enter a kept class, and a merging law can; (2) maximum entropy gives every permitted state a positive chance; (3) the state count, if it is settled on paper; (4) the strongest separation example.

## 2.5 Results and stopping

| Result | Criterion |
|---|---|
| **Strong** | one principle, stated without naming any of the four phenomena, forces at least two restrictions in a stated class; it fails when any of its conditions is dropped; no special start |
| **Partial** | one restriction is forced, or two are connected under one named extra assumption |
| **Informative negative** | separating examples show which restrictions are independent |
| **Not a success** | the principle already contains the wanted restriction; or it works only in one hand-made law |

**Stop or turn**
- After 30 minutes without a principle that could reach two restrictions: all remaining time goes to separating examples.
- If the state count grows with volume: that link between energy and entropy is closed for the class. No repair.
- If a result needs a changed posit: name it and stop. No adoption.
- At the time or computing limit: report what is open.

**A negative result is limited to its class.** Failing to find a principle doesn't show that none exists.

---

# 3. Investigation 2: one bounded law for matter and light

## 3.1 What is known *(record)*

- None of the seven rules examined meets all requirements.
- The law with links and charged matter (R3) has small waves and local symmetry. Weak starts stayed bounded for 5,000 steps, strong ones grew without limit. Its equal speeds are **set by hand**.
- A law of links alone with one short extra direction (R4) gives light and one kind of matter equal speeds at first order. That matter isn't the charged matter we need.
- "Bounded" is two demands. Values that stay finite are easy: use quantities on a circle. **That waves survive in the motion is the hard part.**

## 3.2 What could protect the speed? Three mechanisms

| Mechanism | Kind of equality | First objection |
|---|---|---|
| **Matter and light are parts of one field**, exchanged by a symmetry | protected at every coupling while the symmetry is exact *(idea; at first order: record)* | such matter carries only charges of the light family. Ordinary charged matter needs a **larger** field that contains both *(idea)* |
| **The same, with the symmetry broken only at low energy** | the difference should shrink with (mass × cell size)² *(idea)* | such matter isn't an electron: no half-integer spin. Is the breaking itself natural? |
| **Time treated like space** | protected for all couplings *(record, leading order)* | conflicts with OI's printed wave rule. Equality is put in as a symmetry |
| *Comparison:* coupling and grid values tuned | set by hand | explains nothing; serves as the control case |

The second row is the most interesting new point. A symmetry that is broken only far below the grid scale could leave differences that are small *for a reason*. This is untested.

## 3.3 Investigation 2a: on paper

**One law card.** At most three candidates enter, one leaves. It must name:

1. all variables, their range, and one local step of the law;
2. the **matter** wave and the **light** wave: mode, mass, number of polarisations;
3. the interaction, acting **both ways**, with an adjustable strength;
4. how both speeds are measured **independently**: arrival of pulses at distant detectors, not parameters read from the law;
5. the protecting mechanism, stated **without** using equal speeds.

**Test 1: change of coupling.** Is the equality still exact, or does it shift at first order? A symmetry isn't enough as a name: it must be a symmetry of the *joint* law and of the state considered.

**Test 2: cosmic rays.** Two numbers are kept apart. The *difference* between matter and light at high energy is protected if the symmetry is exact. The *common* slowing isn't. For protons that common part already causes the recorded conflict. The result is given for each σ, without choosing σ. Only recorded limits are used.

**Imposed or derived?** Every equality gets one label: *set by a number* · *put in as a symmetry* · *follows from conditions that don't mention speed*. Only the third counts as derived.

**Lean (100 s):** the exchange symmetry maps the matter equation to the light equation for every coupling. A version with broken symmetry must fail.

| Result of 2a | Criterion |
|---|---|
| **Go** | one law passes points 1–5 and test 1; the effect of test 2 is stated as a range of σ |
| **Whole class falls** | proof that charged matter can't be protected by an exchange symmetry under stated conditions |
| **Stop** | every candidate needs tuned speeds; or matter and light no longer act on each other |

**No fourth candidate** and no rescue by extra parameters.

## 3.4 Investigation 2b: in the computer *(separate approval)*

Three coupling strengths, two grid sizes, two start strengths. Measured: arrival times of both waves, lifetime, growth, and the correction at short wavelengths.
- **Controls:** without coupling, both known speeds must come out. In the tuned law, a change of coupling **must** produce a difference; otherwise the measurement is too coarse and the run is void.
- **Success:** no difference within the stated error, while the control shows one; waves live much longer than one crossing of the grid.
- **Failure:** growth at every start strength; or a difference that depends on the coupling.
- **Limit of meaning:** bounded runs are no proof of a bound for ever.

I ask for 2b only with a fixed law, fixed settings and a calculated running time in hand.

---

# 4. Agents, checks and protection

| Role | 1 | 2a |
|---|---|---|
| Investigators | 3 × 25 min | 1 × 25 min |
| Independent critic, makes an own attempt first | 1 × 20 min | 1 × 15 min |
| Lean | 1 × 20 min | done by the critic |
| Fresh final reader, for the joint report | 1 × 8 min | shared |
| Me: own replay of every load-bearing result, synthesis | shared | shared |

- **Protected:** time for critics and Lean can't be used for further search. Of the 600 s of computing, 300 s are for Lean, 150 s for small programs and controls, 150 s stay in reserve.
- **All agents are from one AI family.** There is no outside confirmation.
- **Fixed before the start:** expectations, criteria and stopping rules, by checksum.
- **Retired assumptions stay retired.** Finite total state space, reversibility and linearity may be properties of a single model and are named there. Every result says whether it needs them.
- **Closed data:** masked papers only, no search of whole folders. **New after phase 1:** agents receive copies of only the permitted files, and the first line of each brief gives the rule. That prevents a repeat of the incident.
- No GitHub, no manuscripts, no literature, no new data, no external messages.

---

# 5. Independence from Codex

1. **I am not fully blind.** At your request I reviewed a report by Codex earlier today. I can't undo that.
2. The investigators and critics don't get that report, my review of it, or any mention of it.
3. For the limits on knowledge I use only our own earlier results. I check each source for traces of earlier exchanges before it goes into a brief.
4. **The supplementary review of Codex's evidence** that you approved before would show me unpublished work. It conflicts with your new instruction. **I treat it as paused.** If the files arrive, I won't open them.

---

# 6. What happens afterwards

One report on 1 and 2a together. Then you decide on 2b. No automatic follow-up.

| Result | My likely advice |
|---|---|
| 1 strong or partial, 2a "go" | 2b with the starting states that 1 justifies |
| 1 negative, 2a "go" | 2b, with the start named as an extra assumption |
| 1 strong or partial, 2a "stop" | deepen 1; no computing |
| both negative | pause; write down what OI would need as an additional principle |
