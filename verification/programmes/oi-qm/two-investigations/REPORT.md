---
title: "Two investigations of exclusive readings, compared"
subtitle: "Report on the comparison of #2123 and #2117, 30 December 2026. Research draft, no change to manuscripts or premises"
---

## In brief

**The two investigations don't contradict each other, and neither found genuine incompatibility.**

**1. It matters whether reading is part of the world.** An outside reader who may note everything gets both answers, under both laws. Now let the reader, its notes and its decoder be cells under the additive law. Then, under strong assumptions, **no two separate notes can hold one answer each** at the same moment (Lean).

**2. This is still not incompatibility in your sense.** One reader can have both answers: a small group of sites can show both, in different digits. In quantum mechanics no reader can.

**3. The assumptions are strong.** (a) The start of the whole world, observers included, fixes only quantities that don't interfere, and **everything else is completely random**. (b) The questioned site is fresh, not linked with anything before. (c) An answer counts only as a note at a place of its own. If the outside digits are almost known instead (99 percent certain), two separate sites have both answers to a large extent. The law keeps (a), but can't create it. (a) is close to a known principle, Spekkens' [classical complementarity](https://arxiv.org/abs/1409.5041).

**4. Under the rounded law even this fails** for two-valued digits: two separate readers inside the world can both have *x* and *p* of a site (Lean).

**5. Under the two laws, the two directions of a contact don't depend on each other.** In #2123 they run in separate sectors. In #2117 they run in one sector, but at two places four sites apart.

**6. One concrete difference to quantum mechanics is a known sign.** If every site has definite values and answers a combined question by the same rule, contacts follow the ordinary rule of #2122, not the quantum one. Hiding values doesn't change this.

| Notion | #2117 (rounded device, mainly) | #2123 (value now and before) | Together |
|-------------------------|---------------------------|---------------------------|------------------------------|
| **Genuine incompatibility** | not shown | not shown with free starts | **no.** At most: no two separate notes, under (a), (b), (c); one reader can have both |
| **No two copies of both answers** | not examined; fails for its pair, even with the premise | additive law with the premise, at one moment | follows from the stronger result above; lost if notes are kept outside the law |
| **Limits of one observer** | ports and deadline only; waiting or two extra bits lift them | none for an outside reader | an inside observer can hold both in one group of sites, but not in two separate notes |
| **Restricted starts** | named as open; a known partner defeats exclusion | assumption (a), put in by hand | the known partner of #2117 fits inside the premise, because its two bits don't interfere |
| **Temporary, scarcity** | one tick, with a chosen boundary | edge of a known region; tiny worlds | different mechanisms |
| **Disturbance, repeatability** | choice of a switch, no further claim | asking *x* never changes *p* | no kick-back in either, under the two laws |

*Words used here.* ***x*** and ***p***: the values of one site now and one step before. **Additive law**: next value = sum of the six neighbours − value before. **Rounded law**: next value = $\lfloor(\mathrm{sum}+1)/3\rfloor$ − value before; that is the third of the sum rounded to the nearest whole number. **Interfere**: two quantities interfere if their pairing isn't zero, as for *x* and *p* of one site; two present values never do. **Sector**: the digits split into two families that never influence each other. **Inside reader**: sensor, notes and decoder are cells under the same law. **Separate notes**: groups of sites with no site in common; a site includes its value now and before.

## 1. Reproduction

We rebuilt the rounded device of #2117, round 8, with a program of our own, from its text.

- **Contact:** right for all 64 starts. **Known partner:** gives both input bits at tick 3, for all inputs.
- **Longer histories:** the table of distinct histories at ticks 3, 5 and 7 agrees in all 12 entries. **Two extra detector bits:** 16 of 16 inputs distinguished at tick 3.
- Its own program reproduces its stored result exactly.
- **One sector:** all inputs, contact cells, detector cells, switches and ports lie in the same sector. Random filling of the other sector changes no reading.
- **Two separate transfers:** *X* is passed on near first coordinate −2, *P* near +2. With only one half of the contact cells, that half still works and the other doesn't. #2117 doesn't mention this. "One contact" is true of the device, not of an influence between the two directions.

So reciprocity inside one sector exists. The reason #2123 gave for "hollow" doesn't apply to it. That the two directions depend on each other isn't shown there, either.

## 2. The inequality α² + β² ≤ 1 + δ

Two labels are attached to a preparation. **α** and **β** say how well the two readings agree with them. **δ** says how well anybody can tell whether the labels are equal.

**It is correct** (derived twice by us, main steps in Lean). It needs: fair, independent labels; two independent preparations with readable labels; a contact whose two output readings can be taken together; and a δ that covers *every* procedure of the observers, partner and later records included.

**It isn't about restricted sharing.** An outside reader has δ = 1, and then it says nothing.

**It is close to known work.** The simple form, α + β ≤ 1 with hidden parity, is the known limit of 3/4 for [parity-oblivious multiplexing](https://arxiv.org/abs/0805.1463). A qubit reaches about 0.85, that is α + β = 1.41, when the two questions are asked in separate experiments. The square comes from using a second copy, the same idea as in theorem A of #2122. We found no source for the exact form with contact, but didn't search systematically.

## 3. Does the premise of #2123 limit δ or known partners?

**Not in general.** Two counterexamples:

- The full device of #2117 needs only one known digit per cell. Its known partner is allowed, and an outside reader gets both answers. For its pair, two separate readers can have both as well.
- A start may fix *x* + *p* to the sum of the labels. Then whoever holds the questioned site can read the parity.

**For *x* and *p* of one site there is a link** (Lean). Let the label for *x* and the label for *p* stand in two separate notes inside the world. Then each start gives a score for one of the two questions only, and **α + β ≤ 1 for every mixture**. No assumption about parity is needed. This excludes one kind of known partner: *x* and *p* on record in two separate notes.

**It doesn't close the gap of #2117.** If both labels stand in *one* other site, one in each of its two values, then α = β = 1 (Lean), although (a) holds.

**What the link shows.** The test of #2117 can prove incompatibility, but can't rule it out. And a high score alone isn't quantum: with labels in one distant site and separate experiments, the scores are 1 + 1 while no copyable answer shows the parity. That is more than a qubit reaches.

## 4. The strongest joint result

**Two notes** (Lean; additive law, prime number of values, closed lattices; on paper also for the infinite one). Assume (a) and (b), and take any moment. If one group of sites gives *x*, however it is decoded, then every separate group is completely independent of *p*. This holds for unsharp readings, too: any trace of *x* in one note, however faint, rules out any trace of *p* in the other. So the scores of two separate notes add up to at most 1, for every mixture of such starts, at every moment (Lean; for the explicit law with two-valued digits). One qubit process with two separate notes reaches 1.41, an outside reader 2.

**Shared knowledge is one combination** (Lean). If two separate groups both give the same function of *x* and *p*, however complicated, then it depends on a single combination *a·x* + *b·p*.

**Mathematical reconstruction and physical reading.** One group of sites can hold both answers, often in different digits. A mathematician who sees all its digits can work out any function of them. Inside the world this has no separate effect: once a group determines the pair, nothing outside it depends on the questioned site any more. The answers can be moved, but not passed on to two places.

**How much of this is definition?** Part of it. *x* and *p* lie in different sectors, so the digits that show them are always different digits. They count as "not separate" only because a note is taken to own both values of a site. The reason for this choice is copying: an answer that can't be copied to a place of its own is no public record. The demand isn't empty; the bit pair of #2117 fulfils it. But it is a demand.

**Does it survive cleverer observers?**

| Change | Still true? | Condition |
|---------------------------------|--------------------|-----------------------------------------|
| several cooperating observers | yes | each note is a group of cells; the union may contain the pair |
| kept histories | yes | the history is written in cells; notes outside the law destroy the result |
| more apparatus | yes | it obeys (a) as well |
| outside digits almost known, in both values | **no** | certain to 99 percent: two separate sites score 0.89 + 0.78 = 1.67. In this device the sum passes 1 from about 96 percent. A slight bias breaks only the exact form |
| displaced information | yes | holds for any group anywhere |
| several sites questioned in turn | yes | each is fresh |
| site linked with the observer before | **no** | counterexample; entangled pairs behave the same way in quantum mechanics |
| number of values not prime | partly | complete answers to both: excluded (paper); with 6 values, one note can give *p* modulo 2 and another *x* modulo 3 |
| rounded law | **no** | two separate groups both have the pair, two-valued digits |

**Choosing the question.** Under the additive law no digit can *steer* the question later on (paper). A choice laid down at the start, in the instrument together with a setting digit, is possible. So settings inside the world aren't excluded.

**What the result says as a whole.** The exclusion is kept by the additive law, not made by it. It needs (a), (b) and (c), and it stops at classical values.

## 5. One known sign

#2122 proved: under its assumptions only two contact rules exist, the ordinary and the quantum one. We compared both with a world of definite digits. A cell can be asked *x*, *p*, or the combined question *y*, which here reads the sum of the two digits.

For *x*, *p* and *y* of each single cell, both worlds agree. They differ in one place: *y* of both cells after the contact, multiplied, equals *p* of the first times *x* of the second before it, **with a plus sign for definite digits and a minus sign for qubits**.

For definite digits the plus sign is simple arithmetic: (*x* + *p* + *v*) + (*u* + *x* + *v*) = *p* + *u*, for two-valued digits. Hiding values from readers doesn't change it.

**This isn't new, and it has limits.** The sign is known from Mermin and Peres, and from comparing Spekkens' toy model with qubits (quoted from memory). It is forced only if every site answers *y* by the same rule, or if three sites can meet in pairs. If black sites read *x* + *p* and white sites *x* + *p* + 1, every contact between neighbours has the minus sign, with definite values. Such a world still stays at Bell's 2. With three values there is no such sign at all. So the sign marks one difference; it isn't the whole of quantum mechanics.

## 6. Corrections to #2123

Its files stay unchanged. These corrections are recorded here.

1. **Rounding.** The report says the sum is divided by three and rounded down. Right is $\lfloor(\mathrm{sum}+1)/3\rfloor$. We searched all texts, programs and Lean files: only this sentence is wrong, no result is affected.
2. **"Two separate observers can never both have the pair", "at any time".** Too wide. It holds at each single moment, for notes that are cells of the world. Two observers with separate sites who write down what they see *outside the law* both have the pair after two steps (own program, every number of values tested).
3. **"One large observer can still have both."** True for an outside reader. For inside observers there is more to say: two separate notes can't hold one answer each. Lean had already proved this; the report didn't say it.
4. **The tiny world.** In the closed world of three cells each site counts four times as its own neighbour. It isn't a small piece of the lattice. This makes the example even less telling.
5. **Known principle.** The report should have named Spekkens' principle. Its premise, one known digit per cell, is a special case that also ensures (b).
6. **Hidden assumption.** "Leave the other fully open" means completely random. Any bias breaks the exact statement; near-certainty about both digits breaks the limit of 1, too.

A note on scope: "Exclusion can only come from a ban on fixing certain digits of the two worlds together" holds for *x* and *p* of one site, not in general.

**Points about #2117**, for its owner: the two transfers are independent; its bit pair can be shared by two readers, even with the premise; its history decoder keeps notes outside the device, which it says itself.

## 7. What is established, and how

| Statement | Basis |
|-----------------------------------------------------|--------------------------------|
| If one group gives *x*, no separate group knows anything of *p*; additive law, (a), (b) | Lean |
| Unsharp version: scores of two notes add up to at most 1 | Lean |
| Labels in separate notes: α + β ≤ 1; the premise doesn't hide parity | Lean |
| Shared knowledge about a site is one combination | Lean |
| Simple and squared inequality of #2117, with exact assumptions | Lean, without its error terms |
| Rounded device: contact, known partner, two extra bits | Lean, and two programs |
| Rounded device: histories, one sector, two separate transfers | programs; the last also on paper |
| Notes outside the law destroy the exclusion | Lean, and own program |
| Rounded law: (a) doesn't protect *x* and *p* of one site | Lean (#2123), two-valued digits |
| A small group of sites shows both answers; almost known digits break the limit of 1 | exact calculation, two participants |
| No digit steers the question later; table in section 4 where not in Lean | paper |
| The sign for definite digits and for qubits, with its limits | direct calculation, two participants; known |
| Quantum values 1.41 and 0.85 | known results, quoted |

The coordinator ran the new Lean files again: no errors, no gaps, only Lean's three standard axioms.

**Still open.** The rounded law with more than two values, or with groups of neighbouring sites as the thing asked about. Other laws whose links depend on the state. Whether slightly weaker forms of (a) leave a slightly weaker exclusion.

**Order of work.** The comparer wrote and sealed a first assessment before seeing the coordinator's ideas or your recommendations. Both had the main link independently, the comparer for two readers, the coordinator for labels. The comparer then corrected four of the coordinator's statements. **The fresh critic raised five decisive objections to the first version of this report.** All five are accepted: the hidden randomness assumption, two sentences that overstated the link, the word "incompatible", a wrong sentence on free choice, and the first proposal for the next round, whose question turned out to be answered already. The critic then read the corrected version and found two new errors of the coordinator: "1 percent bias" for what was 99 percent certainty, and a claim that the sign is always forced. Both are corrected, and the next proposal was changed again; the critic hasn't read this last version. The coordinator checked the main counterexamples with separate programs.

**Forecasts, sealed before the calculations:** of nine, seven were right. That a known partner is what the premise forbids was right only for *x* and *p* of one site. That physical reading removes the difference to quantum mechanics needed the extra assumption (c). The mixing of two scores was the coordinator's error.

## 8. What this means for your question

You asked whether the difference between information that exists and information an inside observer can extract forces quantum-like limits.

**For the laws examined: no.**

- **The difference is real.** It turns "both answers are there" into "they can't stand in two separate places at one moment".
- **It needs an added assumption about the start**, a strong and fragile one, which the additive law can't create. Under the rounded law not even that helps, for two-valued digits.
- **It leads to a known kind of theory:** classical, local, with limited knowledge. Such theories copy much of quantum behaviour, but not Bell's values above 2.

So it helps to *understand* exclusion. For these laws it gives no *derivation* of quantum mechanics.

## 9. Recommendation

1. **Accept the comparison as conditional research.** Keep both original drafts and this one open and unmerged.
2. **Close the search for incompatibility through contacts and reader limits** under these two laws, for *x* and *p* of one site.
3. **Next investigation, ranked:**

| Rank | Question | Why | Limits |
|------|------------------------------------------|--------------------------------|----------------|
| 1 | **Does OI's own way around Bell's limit make two questions exclude each other for every reader inside, without signals?** | The main paper (section 3.3) lets one side depend on the distant setting, through links that depend on the state. Both investigations examined laws without such links. | 45 min, 400 s, 4 participants |
| 2 | Is there a reason within OI for assumption (a), for example in how observers and their surroundings begin? | Without it nothing here follows from OI. This is a question about premises. | 45 min, 300 s, 4 participants |
| 3 | What is the best score of two separate notes when outside digits are partly known? | It shows whether (a) could ever hold in practice. | 30 min, 200 s, 3 participants |

**Plan for rank 1.** First check whether #2112 and #2115 already answer it. Then fix the test: name the cells that no reader may contain, and why; every other group of cells counts as a reader, with its notes and decoder. Then search the smallest worlds with state-dependent links for a pair of questions that no reader can answer together, although each alone is answerable and repeatable. Test signalling in the same worlds.

**Stopping rule.** Stop with one explicit world that passes, stating what had to be assumed; or with a proof that none exists in a named class of laws; or at the limit, with no conclusion beyond the worlds examined. If only cells declared unreadable by hand produce the exclusion, that counts as an added assumption, not as success.
