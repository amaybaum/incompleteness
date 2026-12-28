# Final reading

**Verdict.** I found no error in the proof steps I redid, and the account is open about its limits. Before release, the opening must say how strong the assumptions are, step 9 needs one missing sentence, and some statements that disagree must be corrected.

## Must change
|File and sentence|Problem|Replacement|
|---|---|---|
|ACCOUNT, summary: "states that no single-cell reading ever tells apart count as the same"|Omits the first rule; sounds harmless; no warning.|"… Suppose everything done to a group is made of such contacts, changes of single cells and fresh cells, and states never told apart in this way are the same. These assumptions are strong; several have no known physical reason. Being an observer inside the world doesn't explain them."|
|ACCOUNT, title: "Why …"|Promises an explanation that section 9 denies.|"When single-cell readings are enough"|
|README, title: "Two facts, two rules, n quantum bits"|Hides the other assumptions.|Add: "Also assumed: exact questions, unlinked sharp cells, perfect undoable records."|
|ACCOUNT, step 9: "Three suitable pairs of half turns"|No fixed three pairs work for every state.|"Choose the axes of both cells so that the 3×3 table is diagonal. Use the pairs (x,y), (y,z), (z,x)."|
|ACCOUNT, section 9: "some premise about hidden numbers is needed"|Suggests that the two rules are needed. RIVALS knows no such world.|"The known worlds with hidden numbers also break 'unlinked' or undoing. We don't know whether the rules can be dropped."|
|NEXT: "six assumptions without a physical reason"|Includes "every sharp question can be recorded", elsewhere an idealisation.|"five", without that row|
|NEXT: "undoing is the assumption that no reading … gives"|"Alike in every company" has no reason either.|"Undoing is one of several such assumptions; most steps use it."|
|LEAN: "Main theorems (CellsTwo)"|The first three are in CellsMain; the file list is incomplete.|Correct both.|
|LEAN: "All definitions"|Contact, exact and unlinked are defined in earlier files.|"All new definitions"|
|LITERATURE, end: "a strong assumption about records"|Omits the rules and "unlinked".|"strong assumptions about records, links and hidden differences"|

## Should change
|File and sentence|Problem|Replacement|
|---|---|---|
|ACCOUNT, step 3: "combine five contacts"|Can't be rebuilt.|"Reverse cell 2, contact 2–3, reverse cell 2, undo contact 2–3, reverse cell 3. B keeps b and b′."|
|ACCOUNT, step 7: "would have m − 2"|Reason missing.|"V₀ reverses everything except its one blank axis. Two such reversals with perpendicular axes keep m − 2 directions."|
|ACCOUNT, step 11: "handedness … cell by cell"|What about three cells?|"Contacts of cell 1 with each other cell are enough, so each can be fitted to cell 1."|
|ACCOUNT, step 5: "The two results add up"|Hard to follow.|"The average of the two results has cell 1 in a or a′. There the helper always returns."|
|ACCOUNT, steps 3–5: "word", "at right angles"|Unexplained; the cell isn't yet known to be round.|"sequence of contacts"; "directions n with e_a(n) = 0"|
|ACCOUNT, section 5: "at most 1"|Uses the round shape of a quantum bit.|Add: "This limit must be measured on single cells too, or a Bell test used."|
|ACCOUNT, section 8|"After a result the rest is in a possible state" has no label.|Add it.|
|ACCOUNT, section 6: "Lean"|Explained only in section 11.|Explain at first use.|
|"boundary state" in ACCOUNT, "fully known" elsewhere|Two definitions of "sharp".|Use one.|
|RIVALS, ROBUSTNESS, CORRECTIONS|Letters for worlds, numbered principles, round numbers, unexplained symbols.|Use the names in ACCOUNT.|
|NEXT, test 2|Leaking quantum bits can't be undone, yet have the right states.|Ask first: "Is something weaker than undoing enough?"|

## Redone by hand
- **Steps 3 and 4:** follow, with the five contacts above; also when B is 1 only after an odd number of repetitions.
- **Steps 6 and 7:** follow; step 7 needs the added reason.
- **Step 8:** follows. The deviation |cos θ|/2 is at least 1/4. The bound for shorter states is right.
- **Step 9:** follows once the axes are chosen. A short program confirmed the choice of pairs. Both formulas are right.
- **Steps 10, 11:** follow in outline.
- **Small errors:** 6δ(4ε) + 3ε′ + κ and 1/144 are right.

The texts agree with the definitions I could see. The basic ones, from earlier files, weren't available.

**Recommendation.** Well founded, since most steps use undoing. But nobody has shown that the theorem needs it; NEXT should say so. The novelty wording is cautious enough.
