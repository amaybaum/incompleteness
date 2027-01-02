# FR: final reader's report on the consolidated assessment

*I took no part in the round. I read the assessment first on its own, then against the reports of A1, A2, B1, B2, C1, C2 and the opponents AX, AY, BX, BY, CX, DX. The Lean audit (LX) arrived as I finished; I agree with its corrections and mark where they meet mine. C1's corrected joint report and the new sentence on the arrow rule (section "Conditional") are taken into account; that sentence is right. My programme `check.py` is exact and small (CPU 0.03 s).*

**In short.** The assessment answers the owner's question honestly in tone, and no main theorem is misreported. But the recommendation overlooks a consequence of the round's own theorem, two headline sentences repeat a claim listed further down as false, and several table cells are wrong or too wide.

## 1. Needed corrections, most serious first

**N1. The recommended question is already half answered, and the distant link can't "stay a separate question".**
Take the premises of the gentle theorem, with only *one quarter turn per body*. Three bodies with X = + are compared gently in ZZ, couples 12 and 23. The single answers then obey XXX = +1 and XYY = YXY = YYX = −1 in every run. Carry the bodies apart. No settled local answers do this: 0 of 64 lists fit, the best reach 2 against 4 [finite, `check.py`]. This is the known three-laboratory argument, and the ledger passes that test. With free turning, a compared pair also gives S = 2√2. So **no law with definite contents and only local influence can meet all premises**, however its kicks are hidden. Ordinary mechanics plus a local way of making yes-or-no answers is such a law. C2 says the same in section 8.6: a better local reading law alone can't do it. The assessment never says it, and section F says the opposite.
- Section F, replace "The distant link itself should stay a separate question, since nothing here reduces it." by:
  > "The distant link isn't a separate question. If bodies answer yes or no, allow quarter turns and have gentle comparisons that fit the single answers for linked bodies too, then three compared bodies, carried apart, give answers that no settled local contents can give [finite, proof]. So a law with definite contents that meets all these rules must also act at a distance."
- Section F, rank 1, replace the question by:
  > "**Ordinary mechanics has cancelling kicks and turning in one plane, for quantities with endlessly many values. When a law turns these into yes-or-no answers, which rule is lost first: gentleness, the turning, or the fit with single answers of linked bodies? And which influence at a distance would restore it?** For purely local laws it's already known that not all can survive."
- "How this changes the picture", replace the last sentence ("Whether the two have one origin is not known.") by:
  > "The two are tied in one direction: with definite contents, all the rules together already need an influence at a distance. Whether one law about order produces both isn't known."
- Question 16, replace the whole answer by:
  > "We have no law, except by a hand-written list, whose bodies answer yes or no, allow a quarter turn, and have comparisons that are gentle in all counts. With definite contents such a law must disturb answers in single runs, hide this and the mark of the preparation from every count, and act at a distance."

**N2. Ordinary mechanics is described as nearer to the goal than it is.** There the *difference* of places fits with the *sum* of momenta. "Same place" and "same momentum" exclude each other. Both agreements fit only for two-valued bodies, where plus and minus are the same (B1, section 3; recomputed for 2, 3, 4, 5 and endlessly many values). Section F, after "comparisons are gentle in every run", add:
> "These comparisons are the difference of the places and the sum of the momenta. 'Same place' and 'same momentum' don't fit together there. That both agreements fit is special to two-valued answers."

In Established 5, replace "Then XX and ZZ fit, and X and Z of one body don't [Lean]." by:
> "For two-valued bodies XX and ZZ then fit, and X and Z of one body don't [Lean]. The half-known start is supplied."

**N3. Two headline sentences repeat what "Falsified" calls false.** "Gentle comparison and free turning are enough by themselves" is listed there as refuted. Yet the short answer and the title of Established 4 say just that. The missing premise is the fit for linked bodies.
- Short answer, second point, replace the first sentence by:
  > "If yes-or-no bodies, linked ones included, can also be *turned freely*, if comparisons have a constant product and fit the single answers for linked bodies too, and if one comparison can always be read *gently*, then exactly the quantum tables of single answers arise, odd sign, ball and ceiling included."
- Title of Established 4:
  > "**Gentle comparisons, free turning and a sum rule that also holds for linked bodies force the quantum tables.**"
- Question 4, replace "gentle reading and one quarter turn force it" by:
  > "gentle reading and one quarter turn force it for like bodies, if the sum rule also holds for linked bodies"
- Map, row "Odd sign", column "Enough":
  > "like bodies, constant products and one quarter turn, and either gentle reading with the sum rule for linked and sorted bodies, or three-body questions with one sign for all preparations"

**N4. Short answer, third point, contradicts the section "How this changes the picture".** It says that no natural mechanism has the gentle comparison and the turning. Linear mechanics has both, in one plane. Replace "None of them has the gentle comparison *and* the turning, and none of them has a distant link beyond ordinary." by:
> "None of them has all of this for yes-or-no answers: gentle comparisons, turning and the odd sign. Ordinary mechanics has the first two in one plane, but for endlessly many values. None has a distant link beyond ordinary."

**N5. Established 6 is too wide.** Replace its first sentence after the title by:
> "For *two-valued* questions with definite contents: if comparisons obey the sum rule with a constant product and the kicks cancel in every single run, then the sign is even for three like bodies and no quarter turn exists [proof; its two halves in Lean]."

"[finite]" covers three values only, so write "For three answers [finite], and for endlessly many as in ordinary mechanics [proof]". Replace "So the trouble starts with *two-valued answers*. In a world … showing it:" by:
> "So this obstruction needs *two-valued answers*. In a world with definite contents and the odd sign, readings must sometimes change answers, or products come out wrong:"

The "two perspectives" row on hidden kicks calls the example "a world". It is a list for six runs and one preparation. Replace that cell by:
> "the least amount, and a list of contents that reaches it unseen in these six runs"

**N6. The column "Mixing waves" joins two different models.** The odd sign, the third question and the ball belong to waves *without* background (B1). One unit of noise, the protection against linear devices and the sorting attack belong to waves *with* background, which have two questions and no sign (B2: "There is no third question, so no sign"). With background, comparisons of the first kind make errors of 9 % to 41 % [sample]. Split the column, or add below the table:
> "'Mixing waves' stands for two models. Without background: three questions, odd sign, ball, and no protection, since a body can be divided or copied. With background: two questions, no sign, and protection against linear devices only, which sorting removes. No single wave model here has the odd sign and the protection."

Cell "What breaks it":
> "without background: dividing or amplifying a body; with background: sorting, as far as the background isn't renewed"

**N7. Further wrong or incomplete cells in table C.**

| Cell | Problem | Replacement |
|---|---|---|
| Reciprocal bits, where the other information goes | It doesn't go into the reader. B1: the body's p is blurred and never lost; the reader's p shows nothing of it | "stays in the body, covered by the reader's unknown momentum" |
| Pilot waves, supplied | hides that the quantum wave law is put in whole | "the quantum wave law on all bodies together; even spread" |
| Pilot waves, records | "permanent [published]": the report has it from memory and with a condition | "displaced lumps; lasting as long as the parts of the wave don't meet again [memory]" |
| Ledger, S | "2" looks ordinary | "2, but it passes the three-laboratory test that ordinary matter fails; 14/5; 14/5" |
| World Z, what breaks it | copies are normal there | "a copy of one hidden bit that leaves the other in place" |

The starting point of the recommendation, linear mechanics and three-valued bodies, has no column, although the owner asked for every significant candidate. Add a column, or this line:
> "*Linear mechanics and three-valued bodies* are like reciprocal bits with a quarter turn: comparisons gentle in every run, single quantities exclusive, S ≤ 2, no odd sign. They break in the same ways as far as tested."

**N8. Map B, cells that are false or lack a condition.**
- "S ≤ 2 … a good copy of one answer exists" gives 2 + 4ε, not 2. Write: "a *perfect* copy of one answer exists and the link is silent (error ε: S ≤ 2 + 4ε)". Likewise "both single answers *exist in every run* and their joint comparison can be read".
- "quantum averages …": add "silent, equal independent pairs, sum rule beside the far answers".
- "Half-step": add "for two-valued questions" to the exclusion by kicks.
- R5: add "and single-cell states are fixed by their averages". For "or comes from free turning" write: "or follows from free turning of half a linked pair, if single answers fix the joint state".
- "worlds T and W" here and under "Falsified" must be **W_t**. World W is a different world of the earlier round, in table C. W_t is never explained. Add to Established 3: "The opponent found a second world, called W_t, with all quantum pairs as sources (…)". The present words "all ordinary quantum pairs" mislead, since "ordinary" means classical everywhere else.

**N9. World T needs its main limit where it is introduced.** CX's largest correction is found only in a table cell. Established 3, add:
> "Its sources are single bodies, equally linked pairs and one kind of triple. One source of unequally linked quantum pairs would already make some chance negative. The proved violation is tiny, about 10⁻⁷."

Question 13 is garbled ("in its two-body sources and its three bodies"). Replace by:
> "No. World T is an explicit counterexample: its pairs are quantum, its triple isn't. W_t is another, with all quantum pairs. For T the ceiling is proved only when one side asks single questions of one body."

**N10. Established 8 claims more than was shown.** The coexistence was shown in a hand-written ledger, a simulation by our own rule 4. Replace title and first sentences by:
> "**Copies decide whether a fact is ordinary.** If the link is silent, one good copy of the answer to a question is enough: every Bell test that uses this question has S ≤ 2 + 4ε, where ε is the error of the copy [Lean; the bound is known]. If separate contacts can be exchanged without a trace in the chances, nobody who misses one sure copy can tell that the fact isn't simply settled [Lean]. That both kinds of matter live under one law is shown only in the ledger, which we wrote by hand [finite]. It has S = 2 and goes beyond ordinary matter only in the three-laboratory test."

Question 8 needs the same last sentence.

**N11. Question 7 carries the wrong evidence mark and lacks a condition.** Lean has the algebra only. Replace its first sentence by:
> "Against reference bodies, copies and helpers with linear contacts, yes, if every look at a record renews or uses up the record's own momentum [Lean for one step of the algebra; finite for two and three bodies; proof for plans]."

**N12. Literature: the nearest relatives are missing.** C2 writes that Selby and others "must be cited first for the programme", and calls Höhn the nearest reconstruction. Neither is named. "Possibly original … 3 against 5" has no search behind it; C1 itself names relatives. Add to "Known before":
> "The guiding idea itself: relations that fit together although single questions don't are used in reconstructions by Höhn 2017 and Höhn and Wever 2017; Selby and others 2023 start from a joint reading of parities. The sign: Spekkens 2007 (even against odd); Dakić and Brukner 2011 and Höhn 2017 (three bodies exclude even, under their axioms). Unread marks and even spread: Valentini 2002."

Move "the limit '3 against 5'" to "Extension or variant", with "(related to Dakić and Brukner, and Höhn; not searched separately)".

**N13. Statements about the process that aren't true yet.**
- "An auditor … compared each statement": LX has delivered, and it found mismatches. All of LX's point 9 must be entered, and its points 2, 4 and 7. Then add after that sentence: "He found no false theorem. Some sentences claimed more than Lean contains, and they have been corrected. 'Gentle comparisons and free turning force quantum tables' is a theorem on paper; Lean has only the inequality with the 3."
- Lean row `pair_signs`, from LX: "One quarter turn, one sign per three-body line, and agreement in X being transitive ⇒ the product of the three pair signs is −1." The same condition belongs in the map, row "Odd sign".
- Established 1, end, from LX and AY: "If all strings of X and Z with an even number of Z, on any number of equal independent pairs, can be read in one silent run and fit beside the far answers, the averages are inner products of unit vectors [Lean], hence quantum [published]."
- "Every main claim was attacked": the joint conclusions weren't. Write "Every main *theorem* was attacked by someone who hadn't made it; the joint conclusions were read critically by one reader."
- `conditional_contact_breaks` is in B1/Small, not B1/Joint.
- `@@CPU@@` must be filled in.
- The owner asked for reproducible experiments. Add to D: "Each folder has a `check.sh` or `check.py` that reproduces its numbers, and a log."

**N14. Question 18 must give an answer in its place.** Replace "See F." by the (corrected) rank 1 question in one sentence.

**N15. The link's silence, in "How this changes the picture" (LX found the same).** "must matter in single runs and not in the counts [Lean]": only the first half is proved, and only for S > 2. Replace by:
> "With S > 2 and definite contents the order of two distant readings must matter in single runs [Lean]; in all our silent worlds it doesn't show in the counts."

## 2. Joint conclusions: do they follow?
- *"Why can one relation be read without disturbing the others, in a world whose bodies can be turned?"* is a fair sharpening. "Together with two-valued answers they carry the quantum rules" needs the sum rule for linked bodies as well.
- *Question 15* ("no common principle, a short set of rules") follows. Add the consequence of N1. It is the one real link between near comparisons and distant agreement in this round.
- *Recommendation.* I agree with the topic and not with the separation from the link. The literal question for local laws would end where Bell's theorem ends. **I'd recommend:** take two or three natural conversions into yes or no and test each on *linked* bodies, with the three-body count first. Record which rule fails, then ask what the near contact would have to do to the far body. A1's `swap` theorem is the ready tool, since it says what a near comparison must pass on between far partners. Stop if each conversion loses the same rule.
- *Rank 3* is called "a finite mathematical search". No report shows that it's finite. Write "fair: a precise question, no finite method known to us".

## 3. Optional
1. Explain in "Words": *quarter turn* (X becomes Y, Y becomes −X), *like bodies*, *opposite*, *helper body*, *linked*, *half-step*. Exchanging X and Z isn't yet a quarter turn in this sense.
2. First bullet: the ball isn't a "number". Write "two limits", and add "for equal independent copies, with the sum rule and silence".
3. Established 1: 8 + 4/g needs far questions drawn at random pair by pair and comparisons that match joint averages. "All *fitting* strings" means strings of X and Z with an even number of Z. In quantum theory this exists only at right angles, and the conclusion is known.
4. Established 2: add "Whether the comparison can be made is a separate fact."
5. Established 7: the partner must be able to prepare in all three ways.
6. "A with C": "Strings on three bodies would end world T" holds for the *quantum* reading of these strings; the bare premise doesn't say so (AY).
7. "B with C": "gentle, and therefore even" holds for two-valued bodies.
8. "Falsified": "Any two pairs of states with four distinguishable results lead to the ball" is unreadable. Write "A pair with at most four distinguishable preparations forces the ball".
9. Question 1: add "equal independent pairs". Question 5: add "quantum tables away from right angles fail the joint premise".
10. Question 12: say that the S = 4 world is written by hand.
11. "Resources": "No quantum premise is used where the text says so" is unclear. Write "Where a result uses quantum theory, the text says so."
12. Add `circle` (C1/Ball) and `no_order_bound` (B2/Link) to the Lean table. Both are used in the text.
13. Language: good, and nothing sounds like promotion. "Make", "bracket", "capacity" and "sharp state" need a word each. Table C is hard to read at seven columns.

## 4. Coverage
A to F are present. All eighteen questions have an answer, except 18 (only a reference) and 13 (garbled). The answer at the top is the answer to the owner's question: the idea gives two limits, not quantum theory and not yet an explanation.

## 5. Verdict
Fit to be handed over after N1 to N15. The mathematics is reported fairly, opponents' corrections are mostly honoured, and limits are stated openly. N1 matters most, because the owner will decide on section F. As it stands, they would approve a question whose literal form is already answered "no" for local laws, and they would be told that the link is separate when the round's own theorem ties it in. None of the corrections needs new computing. They need editing only. LX's point 9 belongs in the same pass.

*Reproduce:* `check.py`, log `check.log`. Exact: the count 5 against 3, the four three-body averages, the 64 local lists, and which comparisons fit for 2, 3, 4, 5 and endlessly many values.

---
# Recheck

*Read again from top to bottom after the edits. N1 to N15 are all entered. N10 lacks one sentence, see 5. Two of the points below correct wording I supplied myself (1 and 4).*

**Needed**
1. **Conditions of the distant-action claim** (short answer, third point; section F; question 16). My wording left out the usual ones: question 11 itself lists other ways out. Short answer and section F, replace "must also act at a distance" by:
   > "must also act at a distance, if questions are chosen freely, each has one result and every run counts"

   Question 16, last words: "and act at a distance, or pay one of the other prices in question 11."
2. **"Sum rule" is defined only for separately prepared bodies, but now carries the claims about linked ones.** Add to its definition:
   > "For *linked* bodies, or beside answers elsewhere, it means: the comparison has the same average as the product of the two single answers."
3. **Established 4, the three-body paragraph.** "for the matching results" is unclear, and nobody has checked my finding. Replace by: "in every run in which both comparisons say 'agree'". Add at the end: "The application was made by the final reader and not rebuilt by a second participant."
4. **Line on linear mechanics below table C.** "They break in the same ways as far as tested" isn't covered: the breaks were counted for reciprocal bits. Replace by:
   > "Whether they break in the same ways wasn't tested separately."
5. **Question 8.** Add after "written by hand":
   > "It has S = 2 and goes beyond ordinary matter only in the three-laboratory test."
6. **Lean table, `pair_signs`:** the sentence can't be parsed. Replace by:
   > "One quarter turn, one sign per three-body line, and agreement in X that carries over (if 1 agrees with 2 and with 3, then 2 agrees with 3) ⇒ the product of the three pair signs is −1"
7. **Section F, rank 2,** now reads as a separate question, against the text below it. Replace by:
   > "What remains of the link beyond rank 1: where the reach of a supplied link could come from"

**Optional**
- Question 15: add "With definite contents the whole set also needs influence at a distance."
- Section D: "Each folder has a `check.sh`" isn't true of C1/joint (it has `gentle.py`, `Gentle.lean` and a log) or of my folder (`check.py` and a log). Write "Each folder has the programs that reproduce its numbers, and a log."
- Quarter turn, in "Words": add "Z stays as it is".

**Nothing else.** I found no other new contradiction and no other wrong cell. Section A, the eighteen questions and section F now say the same thing. With points 1 to 7 entered the document can be handed over.
