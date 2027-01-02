---
title: "Two theorems, ready for outside review?"
subtitle: "Decision package of the review-preparation round, 30 December 2026. Research draft, no change to manuscripts or premises"
---

## In brief

**Theorem A, the ceiling of 2.83: correct, but not new.** It is Cabello's argument of 2014 in a shorter form. The fresh reviewer showed that our key premise says just what he assumes: one side can learn for two links whether their *x* agree and whether their *p* agree. *Give and take isn't needed for it.* **I recommend not to offer it for review as a result of its own.** It stays in the note as a remark.

**Theorem B, the two contact rules: correct, stronger than before, and now proved in Lean.** It needs only four rows of the contact. Neither a turn that exchanges *x* and *p* nor contacts that can be undone are assumed any more. We found no equivalent in the literature. **It is ready for a specialist, with the reservations below.** The most useful question for a specialist is: "Is this known?"

**Neither theorem follows from OI.** For both the same piece is missing first: a second question that really excludes the first.

| | Theorem A: ceiling | Theorem B: classification |
|-----------|--------------------------|--------------------------------|
| **Correct?** | Yes, under its premises. Lean proves it from the contact on | Yes, under its premises. Completely in Lean, in both directions: exactly these two rules |
| **Original?** | No. Inequality: Uffink. Argument: Cabello. Only small additions are ours | Perhaps. The same two survivors are known under other premises. No equivalent found |
| **Physical weight** | Modest. It says what must be *possible* for the limit to hold, not why nature allows it | Moderate. Once the frame is fixed, the contact has no freedom left but one sign. The frame is most of the work |
| **Meaning for OI** | In OI's additive law the premise holds, but there *S* stays at 2 anyway | OI doesn't supply the frame. Its reference law follows the ordinary rule |
| **Strongest objection** | The premise *is* the known one in other words | The frame already looks like bits and qubits; the theorem classifies one gate inside it |
| **Ready for review?** | **No**, not as a result of its own | **Yes, with reservations** |

*Words used here.* A **cell** can be asked ***x***, ***p*** and the combined question ***y***. **Give and take:** a contact copies *x* from the first cell to the second and *p* from the second to the first. ***S*** is the value of Bell's experiment: at most 2 without influence at a distance, at most 2.83 in quantum mechanics. The **frame** of Theorem B is everything it assumes apart from the contact's four rows: separate questions fix the state, three alike questions per cell, any number of independent cells, and one linear contact for all pairs whatever they are linked with. **Rows** say what a question after the contact means before it.

## 1. What the literature says

We read eight papers in full and eleven in part, and one list of open problems. The list with links is in the note and in the record.

**Theorem A.**

- **[Uffink](https://arxiv.org/abs/quant-ph/0201070)** has the inequality, for quantum states.
- **[Cabello](https://arxiv.org/abs/1406.5656)** has the argument: two independent alike experiments and a joint table for the two agreements. He also uses his exclusivity principle. Inside one joint table that principle holds by itself.
- **[Banik and others](https://arxiv.org/abs/1206.6054)** have, in substance, our bound with one independent note.
- **Ours:** two rows of a contact are enough to get the joint question, also for linked cells; a weaker premise than independence; a version with errors; a bound for two unlike links.

**Theorem B.**

- **[Coecke, Edwards and Spekkens](https://arxiv.org/abs/1003.5005)** come closest. They also find exactly two forms, with the same two examples. But they classify correlations of three parties, not a contact, and from other premises.
- **[De la Torre and others](https://arxiv.org/abs/1110.5482)** derive quantum theory from one *continuous* contact. They say that this doesn't easily extend to contacts in steps.
- **[A list of open problems](https://oqp.iqoqi.oeaw.ac.at/reversible-dynamics-on-composite-systems)** asks which worlds of this kind have reversible contacts at all. As examples in steps it names our two survivors. The problem is wider than our theorem, and we don't solve it.

**Limits of this search.** Less than an hour, AI readers. Several related papers weren't read; the record lists them. That we found nothing doesn't prove that nothing exists.

## 2. What the fresh reviewer found

The reviewer saw only the note. The first review is published unchanged, before any correction. The reviewer couldn't break either theorem, neither at first nor after the revision. The second report found two sentences to repair; both are repaired.

| Objection | Weight | Answer |
|----------------------------------------|------------|--------------------|
| A: the contact premise is equivalent to asking both agreements at once. A device that measures them and then prepares new cells fulfils it without any give and take | **decisive** for A's standing | accepted; title, abstract and theorem rewritten; A downgraded |
| A: "no signal" already follows from another premise; one example was no witness for it | medium | premises rearranged, new example |
| A: independence can be weakened to a common hidden cause | gain | accepted, with proof |
| A: a version with errors is easy | gain | accepted |
| A: a missing clause about the turn in the corollary for unlike links | small | repaired |
| B: two of the six rows are superfluous; each of the other four is needed | gain | accepted; that four are enough is now in Lean |
| B: the abstract hid how much the frame contains | **serious** for the presentation | abstract rewritten |
| B: the exact turn can be weakened | gain | surpassed: no turn is needed at all |
| B: one wrong number in a table | small | corrected |
| B: the proof uses endless sequences and unlimited fresh cells; no version with errors | limit | stated in the note |

**Consequence for the last round.** #2121 says that give and take gives the limit. That stays true, but give and take isn't what does the work. The weaker statement is the right one: *whoever can learn both agreements at once can't see alike links above 2.83.*

\clearpage

## 3. What Lean has checked

| Statement | Status |
|-----------------------------------------------|----------------|
| **B:** four rows, the frame, no negative chance for two questions to two cells: exactly the two rules, for any number of cells | Lean, complete, both directions |
| **B:** a turn, if there is one, has the sign of the rule | Lean |
| **B:** no cell with a definite *y* needed (then *y* has a free scale); no pair has to meet both ways | paper, checked by a second participant |
| **B:** each of the four rows is needed; other laws without "separate questions fix the state" | paper, by examples |
| **B:** in-between cells exclude the ordinary rule | paper (needs a turn and many cells) |
| **A:** from the contact to the joint question, and on to 2.83; the premises can't give less | Lean, complete |
| **A:** no signal in one link is enough for no signal in two | Lean |
| **A:** weaker independence, errors, two unlike links | paper |

The coordinator ran all these files again: no errors, no gaps, only Lean's three standard axioms. **What Lean can't check:** that the premises describe a physical system.

**How the last step came about.** Lean's author found a way through sixteen short sequences that needs neither turn nor limits. The author of the paper proof combined it with an averaging argument and could drop the undoing, too. Lean then confirmed the stronger statement. A third participant went through the paper proof line by line, found no error, and could weaken two more premises: the cell with a definite *y* isn't needed (then only the scale of *y* stays open), and no pair has to meet in both directions. The author of the proof checked both and supplied two missing reasons.

## 4. What is missing for OI

- **For A:** a second question *p* that excludes *x*. In OI's additive law *p* is the value one step before, a second definite digit. The premise of A then holds, and *S* ≤ 2 holds, too, for a simpler reason.
- **For B:** the same, and in addition that separate questions fix the state of several cells, and a third question *y* of the same kind. OI's core proves neither. The turn and the undoing are no longer on this list.
- **The smallest missing piece for both** is therefore that second question. A rule for contacts can't replace it.

## 5. Strongest remaining doubts

1. **B may be known.** The proof takes two pages once the frame is fixed. Someone who works on reconstructions of quantum theory might recognise it.
2. **B's frame is chosen,** not explained.
3. **It is an exact statement.** Nothing is proved for contacts that follow the rows only roughly.
4. **Lean checks the proof, not the wording.** That the premises are stated fairly was judged only by AI participants. They can share blind spots.

## 6. Forecasts and outcome

| Forecast (sealed before the work) | Outcome |
|---|---|
| Core of A known, no direct source for the contact step (7/10) | right, and stronger: the step is a reformulation |
| Paper that contains B (2/10); same survivors under other premises (9/10) | none found; right |
| Fresh reviewer finds a gap in B that needs a real repair (5/10); in A only missing premises (7/10) | B: no gap; A: worse than forecast, the premise itself |
| Lean finishes the missing steps of B (4/10); contact to joint question (8/10) | right in both, and more: the whole of B, in a stronger form |
| A ready as a short remark, B with reservations (6/10) | right |
| Smallest missing premise for OI: a second question that excludes the first (8/10) | our assessment, unchanged |

**What went wrong.** The last round called the ceiling its most useful result and gave the credit to give and take. The equivalence that the fresh reviewer needed minutes to find had escaped all of us. The coordinator's sealed forecasts were published with a checkpoint while the reviewer was still working; the reviewer had no access to them.

## 7. Recommendation

1. **Accept this round as conditional research.** No manuscript changes.
2. **Theorem A:** close this line. Keep it as a remark with full credit.
3. **Theorem B:** the note is ready to be shown to a specialist. Whether, when and to whom stays your separate decision. I would ask only two things: is it known, and is the frame natural?
4. **Next round:** the question you named. *Can OI's own dynamics produce two questions that really exclude each other and still give and take?*

**Proposal for that round.** Three steps; each of them can end it.

- **Fix the test before the search.** An observer inside the world can ask *x* or *p*. Each answer can be repeated. After asking one, *no* observer in that world can predict the other, not only this observer. Then: does a contact of two such cells copy *x* one way and *p* the other, also for linked cells?
- **Start with what we have.** #2111 found observers in OI's lattice law who can't know everything about a cell, given a premise about the start. Do their two questions pass the test? #2112 is a warning: that law splits into two worlds which never influence each other, so the limit may be cheap.
- **Then the nearest extension** that OI's papers already allow. No premise is adopted; each is named with its price.

**Cost:** 60 minutes, 900 processor seconds, six participants, its own guiding draft. **Stop rule:** if in every candidate *x* and *p* can be learned together, or no contact joins the two questions, the round ends with a proof for the class examined.

**My expectation:** in the fixed lattice law probably "no" (7 in 10), and then the exact obstacle is the result.

**A "no"** would mean: this round stays in the open draft #2122 as it is.
