# Is the contact rule forced?

WIP / UNVERIFIED. Report on the contact-rule round, 30 December 2026. Research draft, no change to manuscripts or premises.

## In brief

**The question:** the limit 2.83 followed last time from the quantum rule for simple contacts, which we had assumed. Do simpler premises force this rule?

**Answer: no, not in general.** If separate questions don't fix the state of several cells, other laws survive all our conditions. We have explicit ones. So the contact rule stays a premise of its own.

**With three simpler premises the choice becomes very small.** If separate questions do fix the state, if contacts *give and take*, and if cells are alike, exactly **two** laws are left: ordinary digits and the quantum rule. This holds for every linear contact, continuous ones included. It needs turns that exchange *x* and *p* exactly. If there are also *in-between cells* in any number, only the quantum rule is left. OI doesn't supply all of this.

**And the limit needs less than the rule.** Give and take (also for cells that are already linked), two alike and independent links, and no signals already give *S* ≤ 2.83. The quantum rule isn't used, nor is any rule about signs. This is the most useful result of the round.

| Question | Answer | How sure |
|---|---|---|
| Is the contact rule forced without "separate questions fix the state"? | No. An ordinary world with three free digits per cell passes everything | proof; two participants |
| And with it, without extra conditions? | No. Infinitely many contacts, among them a continuous quantum family | proof |
| With it, give and take, and three alike cells? | Exactly two: ordinary and quantum | proof on paper, checked line by line by a second participant and the coordinator; its two last steps in Lean; three programs agree for question-to-question contacts |
| Does give and take explain the limit? | Yes, for alike independent links without signals. It doesn't explain why *S* exceeds 2 | Lean, from the table of joint answers on; checked by hand by three participants besides its author |
| Does OI supply give and take? | Its additive reference law does, exactly. But there the second question is an ordinary digit, so *S* stays at 2 | proof on paper; reading of the papers |

*Words used here.* A **cell** can be asked ***x***, ***p*** and the combined question ***y***. A **copy** is a reversible contact of two cells: *x*₁ stays, *x*₂ becomes *x*₁ + *x*₂. **Give and take** means: asked in *p*, the same contact is a copy the other way round. *p*₂ stays, *p*₁ becomes *p*₁ + *p*₂. A **turn** exchanges *x* and *p*. A **link** is a dependence between two distant cells. ***S*** is the value of Bell's experiment: at most 2 without influence at a distance, at most 2.83 in quantum mechanics, at most 4 at all. An **in-between cell** has *x* and *p* both more often "yes" than "no", with average above 1/2, while *y* is even. (Averages count yes as +1 and no as −1.)

## 1. What we fixed before the start

- **The class:** contacts are reversible and act linearly on the state of the cells. No chance is ever negative, for any number of cells and acts. Only the effect of a copy on *x* is prescribed. Continuous families are allowed.
- **Two regimes:** with and without the premise that separate questions fix the state of several cells.
- **Two extra conditions,** and no third one: give and take, and in-between cells in any number of copies.

## 2. Without "separate questions fix the state": not forced

| Law | Give and take | In-between cells | Best *S* |
|---|---|---|---|
| Three free digits per cell | yes | yes | 2 |
| Quantum *x* and *p*, plus a *y* digit of its own | yes | yes | 2.83 |
| Quantum mechanics with real numbers | yes | yes | 2.83 |
| "Diary law": every link has *S* = 4 | no | yes | 4 |

- **"State" here means the full state,** not only the table of separate questions. If contacts may depend only on the answers of joint questions really asked, the diary law drops out.
- **The first law settles the question** in this regime: it is ordinary, reversible and consistent for any number of cells, and it passes both conditions.
- **We found no single property that removes all competitors,** except one that merely restates the quantum rule.

## 3. With it: two laws

**Contacts that take each question to a question** (up to yes and no). The lists are complete. Those with give and take were made independently by two participants, and the coordinator's own program gives the same two survivors. Those without it come from one participant.

| | Two cells | Three alike cells |
|---|---|---|
| No extra condition | 1,076 contacts, 308 of them neither ordinary nor quantum | 768: 736 ordinary, 32 quantum |
| With give and take | contact both ways: 8, all ordinary or quantum up to names | **2: ordinary and quantum** |

- **Not counted:** ordinary contacts that turn a question into a mixture of questions. With them there are 331,776 ordinary contacts for two cells.
- **The third kind dies with the third cell.** Two cells alone can't tell the laws apart completely.
- **The reversal isn't free any more.** The turn keeps *y* in the ordinary law and reverses it in the quantum law. No mixture survives.

**All linear contacts, continuous ones included.** The same two laws remain. A second participant and the coordinator checked the proof line by line. Ideas 1 and 2 are on paper, ideas 3 and 4 are in Lean:

1. **Nothing can be forgotten.** If a contact could wash out the *y* of a cell, doing so on both sides would contradict give and take.
2. **So flips are contacts.** A partner whose *p* is known acts on a cell as "exchange yes and no of *x* or *p*", and *y* always changes with it.
3. **Each of the sixteen products of questions** changes sign under these flips in its own pattern. A contact respects the patterns, so it can't mix two products. It takes each question to one question.
4. **Only signs are left:** 32 candidates. Eight short experiments with three alike cells rule out 30 of them. (That a contact leaves a third cell alone is used by hand here.)

- **The checker found it can be proved with less:** the contact needn't be assumed reversible, and what the turn does to *y* follows. Nobody has checked this shorter list of premises yet.
- **Several alike cells are really needed.** Two cells alone leave eight laws. For two unlike cells there is even a law with halves in its table.
- **What stays open:** turns that exchange *x* and *p* only roughly, and whether contacts must be usable in both directions.

**In-between cells** then remove the ordinary law, if any number of copies may occur (from last round's result). But this condition says almost openly "not ordinary": 1/2 is exactly what ordinary digits can supply. It replaces the choice, it doesn't explain it.

## 4. Give and take gives the limit

**The argument.** One side holds an end of each of two links. After a copy it asks *x*₂ and *p*₁, on separate cells. By give and take the answers tell whether the two *x* agree and whether the two *p* agree. The other side multiplies its two answers. If its choice can't be seen, two alike links must satisfy *S* ≤ 2.83. The whole proof takes a few lines.

- **Not needed:** the question *y*, a rule about signs, "separate questions fix the state", the quantum rule.
- **Two unlike links:** *S* × *S*′ ≤ 8, if that side may also turn a cell (opponent's proof). At most one of many independent links can lie above 2.83.
- **One independent note** whose *x* and *p* both have strength *r*: *S* ≤ 2/*r*. With unequal strengths *r* and *q*: *S* ≤ 4/(*r* + *q*).
- **Needed, and easily overlooked:** the contact must follow its rule for linked cells, too. That is a premise of its own about composition. And the links must be independent: if a common chance decides which of two links is strong, both can have *S* = 3.
- **Old and new:** the core is [known](https://arxiv.org/abs/1406.5656) and was proved in Lean in #2118. There we had to assume that both agreement questions can be asked together. Give and take now supplies this.

**It is a ceiling.** It explains neither why values above 2 occur nor that 2.83 is reached. It also moves the question: why do contacts give and take?

## 5. What this means for OI

| Premise | In OI | Can an observer do or check it? |
|-------------|------------------------------|----------------------|
| Give and take | Holds exactly in the additive reference law, because its links are alike in both directions. Doesn't follow from reversibility. OI's core allows one-way influence (Main 421) | yes: copy, then ask *p* of the original |
| Second question *p* | In the reference law it is the value one step before: a second definite digit. Then the law is the ordinary one and *S* ≤ 2 | OI doesn't say how to ask a *p* that excludes *x* |
| Separate questions fix the state | Not proved in OI's core (Main 212, 630). Built into the complex form of the extended version | only for questions one knows of: a hidden *y* could go unnoticed |
| Alike, independent links | Same law everywhere; alike and independent starts aren't stated | yes, by repetition; independence only as a good approximation |
| No signals, links above 2 | Demanded by H-Bell, OI's hypothesis of strong links without signals | yes, Bell experiments |
| In-between cells | Allowed as statistics, not supplied | yes, by counting |
| No negative chance | Follows, for whatever is really asked together | not a question of experiment |

The last column says what could be tested. It isn't a derivation.

- **What OI would gain** from "contacts give and take" as a premise for observers: its own ceiling of 2.83 at the level of chances, without complex numbers. It could be tested: copy, then ask *p* of the original.
- **What speaks against it:** OI's constructions with clean ledgers (records that change nothing else) would no longer describe physical contacts, and switched links would need a reaction, too.
- **The open point is *p*.** OI needs a second question that really excludes the first. A law for such a question isn't enough.

## 6. Where quantum structure enters

We asked the opponent to look for circularity. The result:

- **"Separate questions fix the state"** carries most. It ties *y* to *x* and *p*. Without it the contact rule isn't forced.
- **Three equally sharp questions** are put in. With only *x* and *p*, no question-to-question contact with give and take passes under that premise.
- **Give and take** isn't quantum by itself; ordinary digits have it. But it is half of the quantum rule.
- **Alike cells, usable in both directions,** remove laws in which *y* carries the opposite name in one cell.
- **Exact turns** and cells with a definite *y* are put in as well. (The checker has a proof without definite *y*, not yet checked by others.)
- **In-between cells** are "not ordinary" in other words.
- **Linear contacts** mean that cells with the same table behave alike from then on. OI's hidden part speaks against taking this for granted.

## 7. Literature

- [de la Torre and others](https://arxiv.org/abs/1110.5482) force quantum mechanics from separate questions, ball-shaped cells and one *continuous* contact. They say that their proof doesn't easily extend to contacts in steps. Our theorem covers one such case, with give and take as an extra premise.
- [Coecke, Edwards and Spekkens](https://arxiv.org/abs/1003.5005) compare simple quantum mechanics with an ordinary toy theory. They find that only two four-element groups are possible, one for each. Our two laws look like the same pair; we have read only part of their paper and haven't compared the premises in detail.
- [Krumm and Müller](https://arxiv.org/abs/1804.05736) reach a related result for cells shaped like balls, also with continuous contacts.
- [Pfister and Wehner](https://arxiv.org/abs/1210.0194) show that worlds with finitely many sharp states are ordinary, if learning nothing means disturbing nothing. We know it only from its abstract.
- We found no source for the step from give and take to 2.83, nor for the classification with contacts in steps. Our search was short.

## 8. Strongest objections

1. **The heaviest premise has no physical reason yet:** why should separate questions fix the state?
2. **Give and take isn't derived.** One-way contacts are reversible as well.
3. **The choice between the two laws is made, not explained.**
4. **Everything concerns two-valued cells and simple contacts.**
5. **The proofs are new and were checked only by AI participants** and in part by Lean.

## 9. Evidence

| Result | Lean | Program | Checked by |
|------------------------|--------------|--------------|--------------|
| Give and take, two alike links, no signals: *S* ≤ 2.83 | yes | – | three others, line by line |
| Two unlike links: *S* × *S*′ ≤ 8, asking jointly on one side | the main inequality | – | nobody yet |
| One independent note: *S* ≤ 2/*r* | yes | – | opponent |
| Dependent links can both have 3 | – | tables; proof as a mixture | nobody yet |
| Two laws for question-to-question contacts, three alike cells | the final signs | complete lists by two; coordinator's own | independent agreement |
| The same for all linear contacts | ideas 3 and 4 of section 3, and that ordinary digits meet the premises; ideas 1 and 2 not | – | second participant, coordinator |
| Law with three free digits | – | all cases | found by two |
| Quantum *x*, *p* with a free *y* | – | exact | opponent |
| Diary law | – | 42 acts as a sample; proof on paper | opponent, in part |
| In-between cells exclude ordinary digits | in effect last round | last round | opponent |
| Give and take in OI's additive law | – | 512 link tables | – |

## 10. Forecasts and outcome

The coordinator's forecasts were sealed before the first returns.

| Forecast | Outcome |
|---|---|
| Without extra conditions the rule isn't forced | right |
| Give and take leaves ordinary, quantum and mirrored versions for two cells | right for contacts in both directions; otherwise 16 stranger sign rules and a law with halves exist |
| The mirrored versions (*y* called by its opposite in one cell) fail with three alike cells | right |
| In-between cells remove the ordinary law | right |
| Without "separate questions fix the state" many laws survive | right |
| OI: this premise isn't stated, give and take is nearest | right; give and take holds exactly in the reference law |
| The proof needs no continuity | right |
| Clean copies are excluded only together with something else | right |

**Not forecast:** give and take gives the limit 2.83 for alike, independent links, without the quantum rule.

**What went wrong:** last round's sentence that separate questions "already forbid clean copies" is false for ordinary digits; two participants found this. The opponent's search for continuous contacts failed its own control, so it counts for nothing; the later proof closed the question. LAW's first theorem needed an extra symmetry, which turned out to be superfluous. A program of the coordinator was cut off and gave only a partial list.

## 11. Recommendation

**Accept this round as conditional research.** No manuscript changes now.

**The stop rule.** Other laws survive if separate questions don't fix the state. So we end the series that tries to force the contact rule by conditions on contacts. In general the rule stays a premise of its own. If separate questions fix the state, it can be exchanged for simpler premises: give and take, alike cells, exact turns, in-between cells. What stays open is precisely this: why separate questions should fix the state, why contacts give and take, and what the second question is in OI.

**Next: make the results fit for outside review.** Two statements deserve it: "give and take limits alike links to 2.83", and "two laws, ordinary or quantum".

1. **First the literature:** a thorough search for both statements, with the closest papers read in full. The core of the 2.83 result is known; there only the step from give and take is a candidate for something new. The classification is the stronger candidate.
2. **One self-contained note** of about ten pages: definitions, both theorems with complete proofs, the counterexamples, what is assumed. No verdict on OI, no change to its manuscripts.
3. **Lean:** the missing steps of the classification: "nothing can be forgotten" and "flips are contacts".
4. **A fresh opponent** tries to break both theorems from the note alone. This is again an AI participant and doesn't replace a human reviewer.

**Cost:** 60 minutes, 900 processor seconds, six participants, its own guiding draft. No contact with anyone outside; whether and where to send the note stays your decision.

**Stop rule.** If the fresh opponent finds a gap that can't be closed in the round, the note names it and isn't offered for review. If the literature already has a theorem, the note says so and shrinks.

**Not included, a separate decision for later:** is there a second question in OI's own law that really excludes the first and still gives and takes?

**A "no"** would mean: this round stays in the open draft #2121 as it is.
