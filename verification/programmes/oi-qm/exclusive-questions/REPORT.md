---
title: "Can OI's laws make two questions that exclude each other?"
subtitle: "Report on the round about exclusive questions, 30 December 2026. Research draft, no change to manuscripts or premises"
---

## In brief

**We found no genuine incompatibility in your sense.** We asked for the value of a site now (*x*) and one step before (*p*). On a large lattice, neither of OI's two laws makes these questions exclude each other, as long as instruments may start in any state. Two looks at suitably prepared neighbours reveal both. This is proved in Lean.

**With one added premise, the additive law forbids sharing both answers.** Let the start fix at most one digit of each cell outside the record and leave the other fully open. Then two separate observers can never both have *x* and *p*, though each question alone can be answered and shared. This, too, is proved in Lean. It is weaker than quantum incompatibility: **one large observer can still have both.** In quantum mechanics nobody can.

**The premise isn't explained.** The law keeps it, but can't create it, and one extra known digit can break it. We didn't find it in OI's papers. Their starts with a fixed visible region fix both values there, which violates it.

**Under the rounded law the same premise fails** for two-valued digits: there is an explicit way for two observers to read both.

| Kind of result | Where it was found | How sure |
|----------------------------|--------------------------------------------|----------------------|
| **Genuine incompatibility** (nobody can have both, no added premise) | **nowhere** | see "Impossible" |
| **Conditional exclusion**, for shared answers only | additive law, start fixes at most one digit per cell | Lean |
| **Exclusion by scarcity** | hardly anything is known outside, or the world is tiny; rounded law only in small worlds | paper, complete enumerations |
| **Temporary exclusion** | additive law, for a moment at the edge of a known region | paper, small cases |
| **Reciprocity without exclusion** | additive law: both directions exist over every link, but in separate worlds | Lean |
| **Impossible within a class** | (a) both laws, large lattice, all starts allowed: *x* and *p* of one site; (b) every reversible law of this kind, if a reader may use everything in a region: the present state contains the past | (a) Lean; (b) paper |
| **Unresolved** | rounded law with more than two values under the premise; large records; other pairs of questions; other links that depend on the state | |

*Words used here.* A **cell** is a site with two digits: its value now, *x*, and one step before, *p*. The **record** is the cell in question. A **fact** is an answer that two regions without common cells both give; then others can read it, too. A **start** says what is known about all cells outside the record; instruments are part of it. **Half-known**: the start fixes at most one digit of each cell, the other is completely open. The **additive law**: next value = sum of the six neighbours − value before. The **rounded law**: the same with the sum divided by three and rounded down.

## 1. What counts as exclusion

Not knowing the answer, disturbing it, or being in the wrong place isn't enough. **The decisive test:** each question can be asked, but no allowed procedure makes the *pair* of answers one fact, correct for all states of the record.

**This test is milder than your definition.** It asks whether two separate readers can both have the pair. If a single reader may use everything in a region, both laws fail at once, with any start. Quantum mechanics passes even then. So we report both levels.

One participant tested the definitions on known cases, before the results were compared. Ordinary digits: compatible. Two ordinary digits of which one is hidden from an observer: only limited access. Qubit questions *X* and *Z*: exclusive. Blurred qubit questions: compatible up to exactly the known limit. For this, the plan's wording had to be repaired; the change is published as an amendment with its reason. Without it even quantum mechanics would fail.

**The fresh critic found a second weakness.** Two ordinary digits pass even the repaired test if there is only one blank cell to write on. So exclusion counts as genuine only if it survives **a larger world and more instruments**. We adopted this. It moves two of the builder's findings from "exclusion" to "scarcity".

**Quantum mechanics passes both the milder and the strict test, for all starts.** No premise about starts or about sharing is needed there. That is the difference that matters.

## 2. The additive law

**Everything known around the record.** With suitable known surroundings nothing is hidden: after one step every neighbour contains *x*, after two steps *p* as well. Both can be read, in several places, for every number of values (Lean).

**Half-known surroundings.** *x* alone can be a fact, and *p* alone can be a fact. The pair never is, whatever function of two separate regions is read, at any time (Lean, for a prime number of values, closed lattices of any size; paper beyond that). More: if one region gives *x*, everything outside it says nothing at all about *p*.

**The simplest case.** Outside the record all values of *one moment* are known, and nothing of the moment before. From this single start, *p* becomes a fact after two steps and *x* after three. The pair never does, however large the world, and however many instruments are added, if they are fixed at the same moment. So this isn't scarcity. (*p*: proved for every number of values. *x*: exact examples for eight prime numbers of values.)

**How fragile it is.** Let one neighbour of the record be known at both moments, all else as before. Then the pair is one fact after two steps, for every number of values (Lean). A site two steps away, known two moments earlier as well, can also be enough. So the short formula "nobody knows a site at two successive moments" doesn't suffice.

**A limit of this result.** Both can be facts at the same moment in *crossing* regions. A qubit spread over four cells does that, too. But there the union of the regions still doesn't give both answers; here it does. **A large enough observer reads both.** Inside such a world observers can also learn the values of an ordinary site at two successive moments. The premise limits what the start fixes, not what is learned later.

**Can half-knowledge arise by itself?** No, for the world as a whole: the known digits keep their pairing for ever. One cell known in both digits rules it out for good (Lean). Locally, yes: at the edge of a known region every cell is half-known for exactly one step. In the small cases tested *p* then never became a fact. One step earlier both can be read, one after the other.

## 3. The rounded law

With suitably chosen surroundings, three neighbours give *x* exactly, and one step later *p* (Lean, for every number of values from 2 on). With half-known surroundings and two-valued digits, both digits can still be read in two steps on the infinite lattice (Lean). The reason: an unknown digit is rounded away, so it no longer disturbs. For three and more values we have only approximate versions. For 3, 5 and 7 values they beat the limit that holds under the additive law, but on a branching network, not yet on the cubic lattice. The exact question is open.

**One surprise.** In a closed world of three cells the rounded law shows exclusion for *all* starts: 12 of 81 starts give *x*, 12 others give *p*, none gives both, at any time. Three separate programs agree. It is weak: *p* can still be guessed in 8 of 9 cases. For *x* and *p* of one site it is gone in the worlds of four and five cells we could check.

## 4. Two worlds, and what they mean

Both laws leave out a site's own present value. So the digits split into two worlds, like the black and white squares of a chessboard, and neither ever influences the other. (In a closed world with an odd side length they meet after a trip round it.) *x* and *p* of a site lie in different worlds. It follows (Lean; the first two points for both laws, the last for the additive law):

- **Two instruments, one for *x* and one for *p*, can work side by side if the combined start is allowed**, also with chances and with linked records. Exclusion can only come from a ban on fixing certain digits of the two worlds together.
- **Asking *x* never disturbs *p*.** If *p* can't be read, that is due to the start, not to asking *x*.
- **Reciprocity is there, but hollow.** One tick over one link carries *x* one way and *p* the other, exactly, for every state, also for cells already linked with others. Change the law in one of the two worlds in any way: the transfer in the other stays the same.

Conditional exclusion survives such contacts, since it holds at every moment. The answers stay readable if the surroundings are prepared for it; without that we have no proof.

If the two worlds are joined, for example by a term for the site's own value, the two questions do influence each other, and the contact is one interaction in the full sense. The exclusion still comes only from the half-knowledge. The price is one of OI's assumptions, center independence.

## 5. The smallest extension OI already allows

OI's papers allow links that depend on the state, and give an example on a ring: a site skips its right neighbour if that neighbour holds 0. We tested this example and nothing else.

- **Gain:** the two worlds are joined. An act that makes *x* a fact can now change the later answer to *p*. But whoever knows the act can correct for it.
- **Loss:** the protection is gone. With four digits known, no cell known twice, both answers are one common fact after two steps, for every number of values and every ring from six sites on (paper; complete enumeration in small cases; recomputed by the coordinator).
- **Price in OI's assumptions:** linearity, fixed links and mutual influence. Second neighbours never influence each other mutually there.

**So each candidate has only half of what is needed.** The additive law keeps the pairing, but separates the worlds. The example joins the worlds, but loses the pairing. An own-value term has both, but costs center independence and still needs the premise about starts. Whether a state-dependent rule can join the worlds *and* keep the pairing is open. With influences between nearest neighbours only it can't (#2111, Lean).

## 6. What is checked, and by whom

| Statement | Status |
|-----------------------------------------------------|------------------------|
| The two worlds are independent; questions in different worlds can be asked together if the combined start is allowed; both laws | Lean |
| Suitable known surroundings reveal both digits; both laws | Lean |
| Half-known surroundings, additive law: never one common fact; nothing about *p* outside a region that gives *x* | Lean, prime number of values |
| Both as facts in crossing regions | Lean on 4×4×4 for three values; infinite lattice on paper |
| Half-knowledge is kept, never created, additive law | Lean |
| One neighbour known at both moments breaks the exclusion, additive law | Lean |
| From one start both questions can be asked, never the pair | *p* and "never": proved; *x*: exact examples |
| Every law of the form "function of the present − value before": two looks give both digits, if the surroundings are known and tell the values apart | Lean |
| Half-known surroundings don't protect under the rounded law, two-valued digits | Lean |
| One link carries *x* one way and *p* the other; each transfer is independent of the other; additive law | Lean |
| Scarcity, room, edge of a known region, OI's example with state-dependent links | paper and enumeration |

The coordinator ran the Lean files again: no errors, no gaps, only Lean's three standard axioms. The three-cell world, the rounded example and the ring with state-dependent links were also recomputed with separate programs.

**What went wrong.** The decisive test had to be repaired twice, because the coordinator's wording was too loose. The first draft of this report said "observers never know both"; the critic showed that this is false, and 13 statements were corrected. Two participants called "after *x*, no fact says anything about *p*" proved under conditions that are easy to overlook; the critic and Lean showed the limits.

**Forecasts, sealed before the work.** Genuine exclusion from the laws alone: 1 in 10, not found. Conditional exclusion: 9 in 10, found, but only for shared answers. That the premise ties together two worlds that never meet: right. Not foreseen: exclusion in the tiny world, crossing facts, half-knowledge at the edge of a known region.

**The main ideas aren't all new.** That observers inside such a linear world can learn only quantities that don't disturb each other is known (Fankhauser, Gonda and De les Coves, [arXiv 2406.17581](https://arxiv.org/abs/2406.17581)). No new literature search was made in this round.

## 7. What this means for OI

- **Better contacts won't close the gap.** Reciprocal contacts were already there. #2122 named the second question as the smallest gap. The additive law has one for shared answers, *if* starts are limited.
- **A limit on starts isn't enough either.** Quantum mechanics also limits a single reader who holds everything. In a world whose cells all have definite values, that needs a second premise: what a reader can do with the cells it holds.
- **The premise alone wouldn't give quantum mechanics.** Under these laws every digit has a value all the time, and influences are local. Bell's value then stays at 2 (#2118). So conditional exclusion is a step towards uncertainty, not towards 2.83.
- **This is no verdict on OI.** It concerns two lattice laws, one kind of question for the main proofs, and the starts named here.

## 8. Recommendation

1. **Accept this round as conditional research**, draft kept open and unmerged. No manuscript changes.
2. **Close the search for *x* and *p* of one site under the two fixed laws.** Without a premise about starts there is no exclusion. Larger records and other pairs stay open.
3. **Next: compare the two independent investigations.** Both have now worked on the same question separately. A comparison is most useful at this point, and it needs your release of the other material.

**Proposal for that comparison.** First, this round's results are fixed at the published commit. Then one participant from outside this round states where the two agree, where they contradict each other, and which premises each needs. Every contradiction is settled by calculation or left open. **Cost:** 45 minutes, 400 processor seconds, four participants, its own guiding draft. No manuscript changes.

**If you prefer to wait with the comparison:** the best scientific question left here is what a reader inside the world can do with the cells it holds. If reading is itself a contact under the same law, a single large observer may be limited, too. That would test whether the gap to quantum mechanics is real or only an effect of letting readers see everything.
