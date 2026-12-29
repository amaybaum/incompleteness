# Final reading of DECISION-PACKAGE.md and the 3.2.4 release notes

Paths are relative to the record folder. "Old" is the exact sentence, "New" the exact replacement. I read the Lean statements and compiled nothing.

**Verdict.** The core holds: the Lean theorem, the turn-back law, the supply theorem and the drop next to a wave. The recommendation is supported. Items 1 to 6 must be changed before the owner decides, because they are false or repeat a wording that a critic had already refuted. Items 7 to 18 are missing conditions or missing critics' points. The rest is wording.

## A. False, or against a critic's correction

**1. Confirmation of the drop law (section 1, table).** The random order was run for the drop only, and for 8,000 ticks, not 20,000 (`criticism/K1/REPORT4.md` 5; sound in 6 has no random-order run).
- Old: "**yes:** sound at wavelengths 64 and 256, and the drop survives 20,000 ticks. A critic confirmed both with a separate program, also with a random order of steps"
- New: "**yes:** sound at wavelengths 64 and 256, and the drop survives 20,000 ticks. An AI critic confirmed both with a separate program. With a random order of steps the critic checked only the drop, for 8,000 ticks"

**2. Loss of supply (section 4).** This is the wording K1 marked as too wide (`criticism/K1/REPORT3.md` 4). The theorem covers exactly invariant, linear, half-known starts for prime q. The first sentence is also false: records don't need half-known cells; fully known blank cells work too. Half-known cells give the quantum-like limit on sharing. "New" claims novelty.
- Old: "**Supply (new, for prime q).** Records need cells that are "half known". A start that looks the same everywhere loses this supply from every fixed box."
- New: "**Supply (added in this round, for prime q).** Each cell holds two numbers, the previous and the present one. It is "half known" if exactly one of them, or one combination, is known. The quantum-like limit on what two readers can share follows if the supply is half known; the rule passes this limit on and doesn't explain it. A half-known start given by linear relations and exactly the same at every place loses its known quantities from every fixed box (paper). Starts that are alike only on average are not covered."

**3. Same subject, limits left out** (`criticism/K1/REPORT3.md` 10, 11, 13).
- Old: "The period is put in by hand, and the kept quantity is a link between cells, not a ready recorder cell."
- New: "The period is put in by hand. The kept quantity is a link between cells, not a ready recorder cell, and by itself it records nothing. One unknown cell nearby disturbs it about half of the time."

**4. "Bound" (sections 1 and 4).** K1 REPORT4 2: the swap-law patterns are "unbound"; one extra carrier destroys nearly every one. K2 REPORT4 5 says the same of the turn-back body, and K2 REPORT2 6 of the "divide or hold" carrier. Only section 8 admits it, and for one law.
- Old: "small bound groups that move at speed momentum/energy, for example 1/2 and 1/3"
- New: "small groups that repeat their pattern while they move at speed momentum/energy, for example 1/2 and 1/3. Nothing binds them: one extra particle destroys nearly every one"
- Old (section 4, column title): "Slow bound body". New: "Slowly moving compact body"
- Old (section 4, swap law): "yes, two dimensions". New: "repeating pattern, not bound, two dimensions"
- Old (section 8): "The turn-back body isn't held by energy." New: "The moving bodies of the turn-back law, "divide or hold" and the swap law aren't held together by energy."

**5. Turn-back law after a hit (section 4).** True in two dimensions only. In three dimensions the body survives 24 of 144 such contacts (`depth/moving-object/REPORT.md`, "Contacts, d=3").
- Old: "a single standing unit: yes; in a warm medium: gone within two ticks"
- New: "by a single standing unit: always in two dimensions, in 24 of 144 cases in three; in a warm medium: gone within two ticks"

**6. "Divide or hold" after a hit (section 4).** What survives is a *standing* cell or pair, hit by one kind of moving body. The moving body itself was not shown to survive. A second kind changes the target for good in 18 of 135 cases (I1 REPORT; K2 REPORT2 2).
- Old: "yes, one carrier at a time"
- New: "standing cells and pairs: yes, if hit by one kind of moving body, one at a time, in empty space"

**7. "No change of law removes it" (section 4, chain).** False for irreversible laws: a merging law records without order at the start (`first-returns/I5/REPORT.md`, table row "Reversibility"). The gravity report limits it to reversible laws.
- Old: "derived; no change of law removes it"
- New: "derived for reversible laws; no reversible law removes it"

**8. Rounded rule "wasn't searched" (section 8).** There was a small search: 159 of 160 small starts heated up and spread, one stayed compact (I1 REPORT and PROOFS). This bears on the recommendation, which keeps the rule as the rival.
- Old: "The rounded rule wasn't searched for bodies."
- New: "The rounded rule was searched for bodies only briefly: in three dimensions 159 of 160 small starts heated up and spread, one stayed compact, none was seen to travel."

**9. Smallest next step for gravity (section 7).** The swap law already has exact momentum and slow bodies by the package's own table.
- Old: "Gravity: one law with exact momentum and slow bodies."
- New: "Gravity: one law with exact energy and momentum and a slow body that lasts in a warm medium."

## B. Conditions missing from the main theorem

**10. Section 1, theorem.** The two exact hypotheses that K2 asked to print (REPORT4 4 and 7) are absent: empty surroundings, and "momentum" in one special sense (energy moving forward minus energy moving backward; resting numbers carry none). Without them "exact energy and momentum forbid slow bodies" is the overclaim K2 named. Lean proves the statement for one axis at a time. "No slow body exists" also contradicts the next sentence, which allows standing bodies.
- Old: "Then no slow body exists. A body of bounded size either stays inside its first bounds or moves at full speed. The same holds if every cell keeps energy and momentum exactly."
- New: "Then, in empty surroundings, no slowly moving body exists. Along each axis, a body of bounded size either never passes its first bounds or ends up moving at full speed. The same holds if every cell exactly keeps an energy that is positive for everything present, and a momentum defined as the energy moving forward minus the energy moving backward. Numbers at rest carry no momentum here. With another kind of momentum the theorem doesn't apply."

**11. Section 1, heading.** Lean proves one half only, as the package says further down.
- Old: "**Strongest theorem: a trade-off, proved in Lean.**"
- New: "**Strongest theorem: exact conservation in every cell forbids slow bodies (Lean).**"

**12. Chain row on momentum (section 4).** The Lean theorem excludes one class; it doesn't derive these two exits as the only ones. K2 names two more.
- Old: "Slow body with exact momentum → forces beyond one cell, or rest parts that carry momentum" / "derived for a class (Lean); examples exist (swap law)"
- New: "Slow body with exact momentum → at least one assumption of the theorem must go. Ways out: forces beyond one cell, rest parts that carry momentum, interaction energy, surroundings that aren't empty" / "exclusion proved for the class (Lean); example for the first way out: swap law"

**13. "Divide or hold" is never defined**, though the theorem's sharpness rests on it, and it reads its neighbours. Insert after the sentence that ends "turns back.":
- New: "*"Divide or hold":* each cell adds the values of its 2d neighbours. If d divides the sum, the new value is that sum divided by d, minus the cell's earlier value; otherwise the cell takes its earlier value again. Written in the differences between neighbouring cells at successive ticks, it is a law of the kind in the theorem. It keeps current and energy but not mass."
- Old: "**Two laws show how sharp it is.** Both are reversible and have exact energy."
- New: "**Two laws show how sharp it is: each gives up one quantity and has a slow body.** The node rule gives up none. All three are reversible and have exact energy."

## C. Important points of the critics that are missing

**14. What "sound" means (section 1).** K1 REPORT4 6 calls this an "overclaim by silence".
- Old: "The sound is the same with and without the drop: they share only heat."
- New: "The sound is the same with and without the drop: they share only heat. "Sound" here is a wave in the signed sum of the numbers, whose average is zero. It is not a wave of matter or energy density."

**15. Close known relative of the next test (section 1).** K1 REPORT4 11 names exactly reversible whole-number molecular dynamics, with moving drops in vapour and exact momentum, and only the energy approximate. The owner should know this before paying for a round that asks for all three to be exact.
- Old: "The drop law is related to known models (from memory, not looked up)."
- New: "The drop law is related to known models (from memory, not looked up). As a critic recalls, a known reversible method for simulating molecules on whole numbers already has moving drops with exact momentum; it keeps energy only approximately. So the open point is all three at once: exact reversal, energy and momentum. The next round should begin with a look at that literature."

**16. The strongest objection (section 2).** The gravity connector states it against itself; the package doesn't. All obstructions concern *exact* microscopic conservation and *exact* compact patterns. Nature needs neither, and OI places matter at the observer's level. Add below the table:
- New: "**Best objection.** The obstructions here concern exact conservation and exact compact patterns in the microscopic law. Nature only needs conservation far better than we can measure, and OI describes matter at the level of an observer. So the rounded rule, or matter in the averages of the released rule, could still be enough. My answer: nobody has shown moving matter there, and the rounded rule heats at a fixed rate. This is why both stay on the list."

**17. Scope of the recommendation on linearity (section 2)** (K2 REPORT3 11: supported for exact microscopic patterns, not for observer-level matter).
- Old: "Forces, stored records that act later, and binding all need a nonlinear law."
- New: "Forces, stored records that act later, and binding all need a nonlinear law if they are to exist as exact patterns of the microscopic law. Matter that exists only in an observer's description isn't covered."
- Old: "No rule within one cell had long waves and a slow body together." New: "No tested rule within one cell had long waves and a slow body in the same warm state."

**18. Extra assumptions (section 2).** "2d whole numbers" is wrong for the swap law (four yes/no places per cell) and for "divide or hold" (two whole numbers). The unwanted conserved sums, which K2 asked to be charged here (REPORT 8), are missing.
- Old: "2d whole numbers per cell without an upper limit and a rule that depends on divisibility."
- New: "For the node rule and the turn-back law, 2d whole numbers per cell without an upper limit; for "divide or hold", two; and in each a rule that depends on divisibility. The node rule also keeps a very large number of unwanted sums, one for each lattice line and each diagonal plane, and splits into two halves that never meet, so diagonal waves never fade. The swap law has four yes/no places per cell and a rule for which groups swap."

**19. Recorder (section 3, question 2).** The sentence joins two results. 351 starts passed a test with 20 signals in blank surroundings; "without limit" is proved for a clean body and evenly spaced signals from one side. With 0.3 % of the sites filled, long service failed in 94 % of prepared cases. A single receding carrier without a body does the same (K1 REPORT2 4, 6, 8; I2 REPORT).
- Old: "A one-dimensional law forms a small body that stores and hands back one bit without limit, in 351 of 4096 small starts. It moves the value and makes no copy."
- New: "A one-dimensional law, picked by a search, forms a small body that stores and hands back one bit. In blank surroundings 351 of 4096 small starts formed one that passed a test with 20 signals. A clean body does this without limit if the signals come from one side, evenly and far apart. A little disorder ends it. It moves the value and makes no copy, and one signal flying away can do the same without any body."

**20. Quantum bit (section 4).** K1 REPORT3 16: the test used rejects every bounded device, a real quantum bit included.
- Old: "No candidate gives a quantum bit. The missing step: a yes/no system with three balanced questions, whose answers an apparatus made by the law can write elsewhere and undo."
- New: "No candidate has been shown to give a quantum bit. No device of bounded size could do so exactly, not even a real one; whether a candidate comes close is open. The missing step: a yes/no system with three questions such that a sure answer to one leaves the other two at even chances, and an apparatus made by the law that can write the answers elsewhere and undo this."

**21. Question 1 (section 3).** The class is wider in the package than in the proof.
- Old: "paper, for laws that treat all directions alike"
- New: "paper, in two or more dimensions, for laws of the form "new value = a function of the neighbours minus the earlier value" that treat all directions alike"

**22. Never computed (section 4).**
- Old: "None has an observer, a geometry that reacts, or an entropy that follows area."
- New: "None has been shown to have an observer, a geometry that reacts, or an entropy that follows area. The entropy was not computed for any of them."

## D. Records and wording

**23. Placeholders (section 8).** `out/DECISION-PACKAGE.md` still reads "Research record RPR, ... head HEADR", and the record's copy reads "RPR". The two copies differ here. Put in the pull request number and "head: see that pull request", and make both files identical.

**24. Proof table (section 8).** The Lean files behind three "Lean" entries of the package are missing. Add the rows:
- "Slow body of "divide or hold", two dimensions | `first-returns/I1/Glider.lean` | no, compiled in this round"
- "Recorder, one pass | `first-returns/I2/Swap354.lean` | no, compiled in this round"
- "Core step on the recoverable past | `first-returns/I4/Commute.lean` | no, compiled in this round"
- Old: "Paper only: the supply loss for every translation-invariant start, the wave theorem, binding conditions, the swap law."
- New: "Paper only: the supply loss for half-known linear starts that are the same everywhere, the wave theorem, binding conditions, the swap law, reversibility and exact sums of the drop law, reversibility and total energy of "divide or hold"."

**25. Section 5, proof gap.** This reads as if a released paper had been wrong. The gap was in the draft (`criticism/C1/REPORT.md` 1, 2).
- Old: "The printed proof of the first manuscript theorem had a gap, and one sentence about finite lattices was false. Both are repaired."
- New: "In the first draft for #2102 the written proof of the independence theorem had a gap, and one sentence about finite lattices was false. Both were repaired before the present head. No released text was affected."

**26. Section 5, "Exposure".** Unreadable for the owner.
- Old: "**Exposure:** the time bound R + S + 2 was named in the grant. Its proof here counts as verification, not discovery."
- New: "**Known beforehand:** the task text (#1973) already named the time bound of the independence theorem, R + S + 2 for two cubes of half-widths R and S. Its proof here counts as verification, not discovery."
(I could not see the grant; take the number from `OPEN-ITEMS.csv`, row #2099.)

**27. Section 8, "77 million starts".** Never introduced, and no longer needed, since the theorem closes that question (K2 REPORT4 11).
- Old: "the quantum table for conditions other than exact questions, and the count of 77 million starts."
- New: "the quantum table for conditions other than exact questions, and a search of 77 million starts of the node rule for moving bodies, which the theorem in section 1 now makes unnecessary."

**28. Title.** It can be read as a claim to have the law. The record's README has the same title.
- Old: "# One microscopic law for lasting objects, waves and observers: decision package"
- New: "# Is there one microscopic law for lasting objects, waves and observers? Decision package"

**29. Opening (section 1).** Too strong next to "is only seen in these examples, not proved".
- Old: "The round found out why simple laws fail." New: "The round proved one reason why simple laws fail."

**30. Node rule waves (sections 1 and 4).** Fading depends on direction, and in thin gas there is no sound (K2 REPORT 7, REPORT3 9).
- Old: "travel at the same speed in all directions (calculated)"
- New: "in a warm medium, travel at the same speed in all directions, but fade along the axes and not along the diagonals (calculated)"

**31. Drop law, "mass" (section 1).** The reader takes it for the drop's matter; it is the gas's sum.
- Old: "energy including bonds, mass, and the current of the gas"
- New: "energy including bonds, the amount of matter, and the gas's own mass and current"

**32. Section 4, caption and small cells.** Add below "One law per row": "All entries are for two or more dimensions. "Exact energy" means a sum of local terms with ordinary real values."
- "Divide or hold", waves. Old: "no, it diffuses". New: "no, smooth waves diffuse; only diagonal fronts travel"
- Swap law, waves. Old: "yes". New: "yes, once the gas is dense enough; the bodies then die within a few ticks"

**33. Section 7.** The protected items appear in the CSV with number *and* title, marked "not opened".
- Old: "Protected items are listed by number only and were not opened."
- New: "Protected items are listed by number and title only and were not opened."

**34. Section 5, completeness.** Add at the end: "This is a selection. All findings are in `criticism/`; where a first return says something else, the critic's wording applies."

## E. Release notes

The theorem table, scope, 141/24/11/27/71/8 and the "more precise" section agree with SM, Substratum, the ledger and critic C1. None of the new laws is described. Two changes:

**35.** The study of other laws is not "behind" the change, and mentioning it so ties the release to it.
- Old: "The change was merged with #2102. The research behind it, on gravity and on other microscopic laws, is in the open drafts #2095 and in the record of issue #2099. They are not part of this release, and no claim in the papers rests on them."
- New: "The change was merged with #2102. Related research on gravity is in the open draft #2095. A separate study of other microscopic laws, none of them adopted, belongs to issue #2099. Neither is part of this release, and no claim in the papers rests on them."
The first sentence is true only after the merge.

**36.** Small precision. Old: "For cubes, this time bound can't be improved". New: "For two cubes with the same centre, this time bound can't be improved".

## F. The questions of the task

- **Lean.** `TurnBack.lean`, `NoSlowBody.lean` and `Supply.lean` say what the package says, apart from item 10. Mass conservation of the turn-back law is in Lean for one cell only; the package doesn't claim more. `Glider.lean` returns the pattern with opposite sign after four ticks, which doesn't affect "slow body".
- **Critics respected?** Mostly. Not in items 1, 2, 4 and 6.
- **Recommendation.** Supported. Best objection: item 16. Next: item 15. The next test is well chosen.
- **Observer, quantum theory, gravity, novelty.** No claim of an observer, or of a derivation of quantum theory or gravity. "New" in item 2 is the only claim of novelty; the title (item 28) can mislead.

## G. Not checked

Processor totals, "34 of 543" runs, 12 participants, "all automatic checks passed at `d38d5680`" and head of #2095: nothing in the folders I was given shows them. The notes of 3.2.2 and 3.2.3 were not available. Digests: all five lists match `RETURNS.txt`, and every file matches its list. Open items: 265 rows (189 issues, 76 pull requests, of which 74 drafts).
