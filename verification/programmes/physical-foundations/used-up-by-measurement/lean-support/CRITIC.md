# Critic of the combined assessment

*By the Lean checker (LC), an AI participant who wrote no line and no part of the assessment. Read: the assessment as of 11:13, all current reports, the owner's texts. "Old" quotes the assessment exactly.*

**Verdict.** The separate results are mostly reported correctly. Four statements are wrong (2, 3, 4, 7). The recommended investigation, as worded, can be met at once by a trivial ordinary law (1). The two-perspective marking that the text promises isn't there (5). "S and Q found the same need" joins two different needs (6).

## A. Serious

**1. Section 9: the success test is met by a trivial law.** Carriers that always answer +1, or two-bit carriers whose sums are copied to two notes, have joint questions that fit the single ones, spoil nothing, and have equal independent pairs and silence. S = 2 [Lean, `audit/Pairs.lean`, `ordinary_meets_all`, with OX's own premises]. The ladder's last row and law T say the same. So harmless joint questions are easy. Hard is having them *together with* single questions that exclude each other and S > 2. The rounded rule can't show that alone either: there S ≤ 2 (Support A), so its contacts can test the fit, never the strength.
- *Old:* "*Question.* Is there a contact rule, chosen for its own reasons, in which two carriers can be compared without showing or spoiling more than the comparison, and in which the two comparisons fit together?" *New:* "*Question.* Ordinary carriers with definite contents allow harmless comparisons, but only with S ≤ 2. Is there a contact rule, chosen for its own reasons, in which the comparisons fit together **although asking one single question overwrites the other**, and which stays silent with a supplied link of S > 2?"
- *Old:* "*It succeeds* if joint questions with the right statistics follow from a rule that doesn't name them, or if their absence is proved for a natural class." *New:* "*It succeeds* if such a rule is found that names neither the joint questions nor the circle of directions, **and has S > 2 with silence**, or if this is excluded for a natural class. An ordinary law with S ≤ 2 doesn't count. The far link stays supplied."
- *Order.* Do step 3 (three joint questions, ball of states, which of R1–R6 it replaces) **first**. It is bounded mathematics, can be done in Lean, and decides whether the search for a mechanism is worth it. If the ball needs more premises than stated, the promised return falls away.

With these changes I agree that it is the best next step.

**2. Section 5.1, "necessary condition": as worded it excludes quantum theory.** There the joint question comes first, touches no distant partner, and S = 2√2. The missing premise is that in each run both answers of each far partner are fixed by its contents and local draws.
- *Old:* "Suppose the joint question comes first, leaves the distant partners alone, and an act on one distant partner doesn't reach the other. Then S ≤ 2. So joint questions with S > 2 must settle the two distant partners together, or a later distant act must reach across." *New:* "**In a law with hidden contents**, where each far answer is fixed by that partner's contents, its own question and local chance: suppose two equal, independent pairs, free settings, and a joint question that comes first, whose answers stay and fit the single ones, and that leaves the distant partners alone. If no act on one distant partner reaches the other or the near record, S ≤ 2. So in such laws joint questions with S > 2 must act on the distant partners so that their answers depend on each other, or a later distant act must reach across. Quantum theory isn't bound by this: it has no such fixed answers."
- Section 9, step 2, *old:* "Joint questions must settle the distant partners together, or a distant act must reach across." *New:* the same with "In a hidden-content law," in front.

**3. Section 5.1, literature.** (a) *The quadratic form is known.* (c₁₁ + c₁₂)² + (c₂₁ − c₂₂)² ≤ 4 is Uffink's inequality (2002). It was also derived from the principle of information causality (Pawłowski and others 2009; Allcock and others 2009) [memory; to be looked up]. (b) *The source of 2020 says the opposite of ours on one point, and the assessment is silent about it.* Selby and others suppose that local answers fix the joint state, and give an example meant to show that S = 4 is possible without this (section 7.4). Our theorem doesn't need it. [One sentence held back; see `review/OX/copies/REPORT.md`.]
- *Old:* "They find 2√2 by computer and leave the general statement as a conjecture." *New:* "They find 2√2 by computer, supposing that local answers fix the joint state, and leave the general statement as a conjecture. They also give an example meant to show that this supposition is needed. Our theorem doesn't use it. The two don't agree, and this is unresolved; it should be checked with the authors before anything is claimed."
- *Old:* "We found no source with our short exact proof from two copies and silence, or with its quadratic form." *New:* "The quadratic form itself is known (Uffink 2002; derived from information causality in 2009) [memory]. Related limits from joint measurements were found for box worlds by Skrzypczyk, Brunner and Popescu (2009) [memory]. We found no source with our derivation from two equal pairs and silence, but haven't compared it with these."
- *Old:* "**Is this new?** Probably only in form." *New:* "**Is this new?** At most the derivation."

**4. Section 5.1: "without equal pairs S = 3" is wrong.** Beside two carriers that answer like independent coins, a pair can have S = 4 with every other premise met [Lean, `audit/Pairs.lean`, `four_beside_coins`]. OX proved only that *both* pairs can have 3.
- *Old:* "without independence or without equal pairs S = 3." *New:* "without independence S = 3 for equal pairs; without equal pairs one of them can have S = 4, or both can have 3."

**5. The promised marking is missing, and so are two things the owner asked for.** The text says "Every result is marked **outside** …, **inside** … or as a **connection**". No result is. *Either delete the sentence or add this table* (owner's second text, sections 3 and 5):

| Result | Outside | Inside | Connection | Supplied | Scope |
|---|---|---|---|---|---|
| #2152 with any link | S ≤ 2 + 2\|p₀ − p₁\| [Lean] | one comparison of two halves, made with listed contacts, is a message if S > 2 | proved for independent equal pairs, fixed comparison words | fresh blanks, pairs, agreed setting | dependent pairs: mean S ≤ 2 + 2/√n |
| World Z | both would-be answers exist until the contact; one is then destroyed | S = 4, records, no message | proved for all finite plans [Lean and proof] | contact, unknown bit, link and its unreadable state, free settings, hidden order | fails with one more contact that spares the other bit; carriers handed over not covered |
| 2√2 | none needed | all premises and the conclusion are about readable answers | not needed; that the joint questions exist is open | joint questions, equal pairs | soft under small errors |
| No shuffling, bridge | finite hidden contents can't all come back by asking | nothing directly; capacity and fit are testable, loss isn't | proved implication; no candidate shown to meet it for its own reasons | question pattern, hidden-state description | endless contents and blank supply escape |
| Observer, rounded rule | record names question and answer [Lean] | a second device acts on both | 16,384 pairs [finite]; endless [finite and proof] | rod, code, timetable, streams or hands | chain doesn't recover from a missing signal |

*The owner's outcome table (section 9 of the instruction) isn't answered.* Add to 5.3: "**Outcome classes.** #2152 with a link: nonclassical behaviour without stable protection. Z: both properties, supplied independently (S's own finding: protection and records have one source, the link another), so conditional coexistence, outside the quantum range. Parted ledger: quantum-compatible behaviour, silent under all listed plans, from one rule; but the rule is known quantum bookkeeping, so a candidate quantum sector by construction, not explanatory progress. Rounded rule: ordinary records without nonclassical behaviour. No candidate reaches 'derived from a common physical mechanism'."

**6. "S and Q found the same need" and "the bridge theorem joins them".** They are different needs.
- *Q and the bridge:* the two single answers **can't exist side by side** and be given back by asking. *World Z:* they **do** exist side by side, with S = 4; loss only keeps them from being **read**.
- The bridge needs joint questions. Z has none, so the bridge doesn't apply to line S's surviving worlds. S's own need is proved only for counted families; for all finite contents it is a conjecture. #2150's silent one-to-one laws with endless contents need no loss.
- The bridge was written after the exchange, and isn't a premise-free sum of both lines: Q's theorem has no far place, S's families no joint questions.
- It uses the constants of the two lines XX and ZZ, which is part of what capacity gives. And its "fit" is stronger than in the 2√2 theorem: exact in every run, with repeatable and exchangeable questions.

*Changes.* Section 1.4, *old:* "**The same joint questions force loss.** If in addition S > 2, asking can't just shuffle finitely many hidden contents." *New:* "**Joint questions that fit in every single run force loss in hidden-content laws.** If in addition S > 2, and each half answers from its own pair, asking can't just shuffle finitely many hidden contents."
Section 6, *old:* "Lines S and Q, working separately, found the same need: asking must overwrite hidden facts or carry them away. The bridge theorem joins them, and neither the sign nor the capacity is needed for it." *New:* "Protection and the quantum limit pull apart. What keeps S = 4 silent in Z, one bit per contact, forbids the very joint questions that bring S down to 2√2. Loss appears in both lines, but for different reasons: in Z to keep an existing answer unread, in Q because the two answers can't be kept together. The bridge theorem covers the second case, and only with joint questions." (That measurement uses something up was the starting idea of the round, so it isn't the unexpected part.)
Section 7.10, *old:* "Loss or export at asking is needed for the nonclassical correlations, for the sign with capacity, and for protection." *New:* "No common mechanism was found. With finite contents, loss or export is needed for the sign with capacity [Lean], for S > 2 with silent joint questions [Lean], and for protection in every family counted [finite]; the reasons differ. In Z the link and the protection are separate clauses."

**7. Section 2: outside and inside are mixed up**, just where the owner asked for the distinction. B can't read p₀ − p₁. On one half it is hidden.
- *Old:* "In general S ≤ 2 + 2(p₀ − p₁), where p₀ − p₁ is the part of A's setting that B can read." *New:* "Outside view: S ≤ 2 + 2|p₀ − p₁|, where pₓ is the chance that the half's two would-be answers agree when A uses setting x. No contact shows pₓ on one half. Inside view: comparing two halves shows the change squared; the two changes of B's mean add up to at least (S − 2)²."
- *Old:* "*Conditions:* both would-be answers exist beforehand," *New:* "*Conditions:* the pairs are independent and equally prepared, both would-be answers exist beforehand,". In 1.2 add "if such pairs can be made independently".
- *Old:* "So B sees, two runs in two at S = 4, whether A used the agreed setting." *New:* "At S = 4 one comparison tells B with certainty which setting A used on the second pair."

**8. The sign: line Q's own test for a disguised sign catches the ledger.** The owner asked about implicit supply.
- Section 3, *old:* "Odd, half-step and quantum sign are one fact. It was neither put in by name nor explained." *New:* "Odd, half-step and quantum sign are one fact. It isn't named in the rule, but by line Q's own test it is there in disguise: the quarter turn for unlike letters carries it."
- Section 7.6, *old:* "No. It is one free choice, and equal to having a half-step." *New:* "No. In the ledger it is supplied implicitly, as the quarter turn. That is the same fact as having a half-step."

**9. Support A leaves out the main condition.** *Old:* "S ≤ 2 for every starting law, correlated ones included, if the settings are independent of everything else that reaches the devices and every run counts [Lean]. Each condition is needed: without it there is an example with S = 4 [Lean]." *New:* "S ≤ 2 for every starting law, correlated ones included, if **neither answer can be reached in time from the other side's setting**, the settings are independent of everything else that can matter, and every run counts [Lean]. Each of the three is needed: two examples with S = 4 in the rule itself, and one table for discarded runs [Lean]."

## B. Too strong or incomplete

**10. "One ladder."** The rows are right, but two readings are open. The last step isn't about loss. OX's `existing` gives 2 from "both near answers exist in one run, and their product sends no message", without returning states. So a reading that is as good and simpler is: *which answers exist together? Singles only: 4. The comparisons as well: 2√2. All of them, with the product readable: 2.* Also the third row's fit is stronger than the second's (6). Add below the table: "The last row can also be read as: both single answers exist in each run and their comparison is readable. Returning states are one way to get this. The last row supposes fit in every run, the middle one only fitting averages."

**11. "Picks the quantum limit."** One number isn't the quantum set; the owner asks not to infer that. 1.3, *old:* "Silence together with joint questions does." *New:* "Silence together with joint questions gives its number for this test, 2√2. That isn't yet the quantum set of correlations." Section 6, *old:* "bring every link down to the quantum limit. Neither quantum theory, nor a sign, nor hidden answers are assumed." *New:* "bring every such link down to S ≤ 2√2. No state space, sign or hidden answer is assumed, but the pattern 'comparisons fit, singles exclude' is, and it is a piece of quantum structure."
In the same item, *old:* "A deterministic law with … exists (the parted ledger)." *New:* "An explicit rule with … exists (the parted ledger); it is #2150's answer room without walls, that is, known quantum bookkeeping with one memory shared at any distance."

**12. "No record of it exists anywhere"** (table, Z). Once A's setting and answer arrive, B can work out the lost answer: the half held (r, r + x). Line S uses exactly this. *New:* "destroyed on the spot; later A's setting and answer together still allow it to be worked out".

**13. Line S, families.** *Old:* "So in a one-to-one law with finite contents the ban moves to the place where the waste goes. This is shown for the families counted" *New:* "In every counted family of one-to-one laws with finite contents, results independent of the link and all matter in reach, no silent law with S > 2 and copying survives" (the last count with fair halves). Add: "#2150 has silent one-to-one laws with endless contents." And *old:* "What is proved for all: instruments of known content exclude S = 4" → "Proved for all finite one-to-one laws with a copying contact, if instruments of every known content are at hand: S = 4 is excluded".

**14. One-bit condition.** *Old:* "or both move on together to one other carrier. Any set of such contacts is silent, for every finite plan, with any reuse [Lean]." *New:* "for each fixed content of the partner, or both go on together to one carrier (it may be the same one). Then all results depend on at most one bit of any half [Lean]; with Z's link and its unknown bit this gives silence [proof]." Also say in the first paragraph how the link acts: "if the bit that survives A's first contact is the original p, the far half's p turns over at once". Without that, S = 4 can't be understood.

**15. Section 3.** "It must arrive blank" → "It must arrive in a restricted state, for example blank" (finitely many cell contents). "only shuffles" → "only shuffles, at each push".

**16. Section 4.** *Old:* "One device answers a late question again and again, and its record shows which question and what answer, for endless streams [Lean]." *New:* "One device answers question after question, and its record shows which question and what answer, for endless streams that stand in the start [Lean]. A question put in late by a hand: all 512 histories of three cycles [finite]." Limits, add: "The record travels; none at rest is shown. The chain of two devices doesn't recover from one missing signal." "clean surroundings" → "clean rod" (outside it anything may happen [Lean]). "Laws that only add can't do it" → "… if the inputs are added in".

**17. Table 5.2, cells**
| Cell | Old | New |
|---|---|---|
| question and answer kept, ledger | yes | kept: yes [finite]; first answers choose later questions [sample]; a plan on both not shown |
| stronger than ordinary, ledger | S = 2 | S ≤ 2 |
| silent, Z | yes | yes; carriers handed over not covered |
| fails as quantum theory demands | label | "two-use and three-certain tests". Z: fails both (wins 4 of 4; allows 1, 1, 1, ½). Ledger: 75 % instead of 79 %; passes the other. Rounded rule: not tested |
| loses or exports, rounded rule | not needed | no loss: the rule is one-to-one |

**Table 5.3, cells.** *Capacity, Z:* "contradicted for linked pairs" has no source in any report, and `box_world` shows that capacity 4 and S = 4 go together → "not examined". *Last row:* "records / records" isn't on the scale → "not reached; records are ordinary in both [reading]". *Records, Z:* → "supplied; only ordinary records". *Add:* "No cell reads 'explained'."

**18. Section 7.9, the reason is wrong.** A confirmed consequence can support a claim. Here nothing was confirmed: loss was written in or deduced, and it fits S = 4 and even 41,256 open laws just as well. *Old:* "Loss at asking is a *consequence* of nonclassical behaviour, so it can't be counted as support for it." *New:* "Loss at asking was either written in or deduced from nonclassical behaviour within stated classes. No independent reason for it was found, and it doesn't single out quantum theory. So it supports none of them."

**19. Section 7.11, "earliest".** Before joint questions comes the far link. In every candidate it is supplied, with an immediate effect and a hidden order, and the rounded rule excludes it. *New:* "First, the far link itself: no law here gives a reason for it, and by Bell a classical law must contain a far influence, or settings tied to the start. Given a link, the next is that no law explains why joint questions fit although single ones exclude each other. The unreadable ledger or link state comes third." Section 1, last paragraph, *old:* "It did find where the missing step is: **why can joint questions be asked without spoiling anything?**" *New:* "It did sharpen one missing step: **why do joint questions fit together when the single ones exclude each other?**" (A joint question does spoil: the ledger overwrites.)

**20. Sections 7.1, 7.4, 7.8.** 7.1, *old:* "not from a list of forbidden uses. The contact rule itself is supplied." *New:* "not from a mark 'used'. But the contact rule is supplied, a contact that spares the other bit would end it, and the link's state must stay unreadable. So part of the old ban has moved into the list of contacts." (Asked in S4.) 7.4, add "Not stable under one added contact that spares the other bit (Z) or reads the letters (ledger)." 7.8, add "independence of pairs, the far influence and its hidden order, and in line O rod, code and timetable".

**21. Missing from the record.** The exact commits (section 12 of the instruction). The withheld predictions of Q3: all eight held, weak evidence. The controls 1, 1, 1, ½, the interference toy and Hindlycke–Larsson (the last from memory only). Of the owner's seven kinds of loss, *dispersion over several carriers* and *loss only until a deadline* weren't examined as such; SX notes that waste need only stay away until ordinary news arrives. `cpu-summary.txt` wasn't in the folder when I read.

## C. Found right
The numbers 1,225, 65,536, 262,144, 1,327,104, 5,160,960, 23,224,320, 16,384, 60 against 4, 75 % against 79 %. The derivation of 2√2 and the error bound. The ledger's silence with its limits. Law M. Support B. Section 8 on corrections: I spot-checked those of SX, QX, OX and LC in the line reports, and stage 3 is now corrected too.

**Weakest point of this criticism.** The references in 3 that aren't cited in the assessment are from memory.

## Recheck

*Read: the assessment as of 11:20:55 (25,293 bytes), against the 21 points above and the line reports. Nothing was computed again. FINALREADER is a placeholder and was skipped.*

**Answer.** Each of the 21 points is entered in substance, apart from details of points 1, 9 and 16 (R4, R6, R10). The box-world papers of 2009 (point 3a) aren't named; that can wait, since they are from memory. Point 3b in neutral words is acceptable: the conflict with the 2020 paper is named and put before any claim. One new sentence contradicts line S (R1). Two summaries leave out conditions that the theorem needs (R2, R3). The rest is small. The four commits named in section 8 exist in the repository.

### Should be changed

**R1. New error, 5.3, outcome class of Z.** Line S says the opposite: copying and overwriting are *two clauses of one contact*; without the second, copying and S = 4 remain and the message comes back.
- *Old:* "records and protection come from one clause, the link from another."
- *New:* "one contact does both copying and protecting, by two separate clauses; the link is supplied besides."

**R2. Independence and silence are missing where the main result is summarised.** Without independence equal pairs reach S = 3, and without silence 4 (section 5.1 says so itself).
- Section 6, *old:* "If equal pairs can be made twice, joint questions fit the single ones and no message arrives, then S ≤ 2√2." *New:* "If the same pair can be made twice, independently, if both joint questions can be asked in one run and fit the single ones, and if no message arrives, then S ≤ 2√2 [Lean]."
- Section 7.5, *old:* "With equal pairs and joint questions that fit the single ones, the number 2√2 follows." *New:* "With silence, equal independent pairs and joint questions that fit the single ones, the number 2√2 follows as the upper limit."
- Table 5.4, row "limit 2√2", *old:* "joint questions, equal pairs" *New:* "joint questions, equal independent pairs" (my own table had this gap).

**R3. Loss or export is proved only for a fit in every single run.** The 2√2 theorem needs just fitting averages, so the two must not be run together.
- Section 7.10, *old:* "for S > 2 with silent joint questions [Lean]" *New:* "for S > 2 with silent joint questions that fit in every single run [Lean]"
- Section 9, step 2, *old:* "asking must overwrite or export, and in a law with hidden contents" *New:* "if the comparisons fit in every single run and the hidden contents are finite, asking must overwrite or export; and in a law with hidden contents"

**R4. Section 9, step 2: the limit of the rounded rule is still missing.** By Support A its contacts can't give S > 2 between places that no influence connects in time. *Add after* "including those the rounded rule really has.": "The rounded rule can test only whether comparisons fit, not the strength S > 2: by Support A the link would have to be added to it."

### Small

**R5.** Table 5.2, row "half-step and sign", rounded rule. *Old:* "no" *New:* "not examined". I found no source for "no" in line O or its opponent's report.

**R6.** Section 4, Support A. *Old:* "Each condition is needed: without it there is an example with S = 4." *New:* "Each condition is needed: for the first two there is an example with S = 4 in the rule itself, for the third a table of discarded runs."

**R7.** Section 7.11. *Old:* "By Bell's theorem a law with definite contents needs a far influence" *New:* "By Bell's theorem a law with definite contents that exceeds ordinary correlations needs a far influence"

**R8.** Table 5.4, row "#2152 with any link". *Old:* "n dependent pairs: S ≤ 2 + 2/√n on average" *New:* "n dependent pairs, if silent: S ≤ 2 + 2/√n on average"

**R9.** Section 2, one-to-one laws. *Old:* "23,224,320 that copy onto blanks only [finite]" *New:* "23,224,320 that need to copy onto blanks only, with fair halves [finite]"

**R10.** Section 4, limits: "the rod" is never explained. *Old:* "The rod, the code and the timetable are supplied." *New:* "The rod (the exactly ordered, endless strip in which the signals run), the code and the timetable are supplied."

**R11.** Section 9, step 1: "much more than joint questions" can't be decided afterwards. *Old:* "If the ball needs much more than joint questions, the promised return falls away and the search stops here." *New:* "The 2018 paper also supposes that local answers fix the joint state. If the ball needs this or another assumption of equal weight, the promised return is smaller, and the owner decides whether step 2 is still worth it. If it needs the shape of the state space itself, the search stops here."

**R12.** Section 8 names `cpu-summary.txt`. It isn't in the working folder; make sure it is in the published one.

### Judgement
With R1 to R4 entered I have no serious objection left. The recommendation is sound: the trivial law no longer passes, and the mathematics comes first.
