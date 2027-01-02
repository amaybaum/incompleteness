# CRIT, first pass (own code: CRIT/sim.py, more2.py, cmp.py, patch.py, counter.py; 15.7 processor seconds)

## Must change
1. **The recommended next question already has the answer "no" as worded.**
   Quote: "does every reversible local law force a memory to have cells whose damage doesn't leave?" and "If a counterexample turns up, it is the store we were looking for."
   Problem: a tailor-made law does it. Site = 3 bits x + a 2-bit carrier c. Write x one-to-one as (majority v, which bit differs s). Tick: swap s and c, then the carrier moves on one site. Local, reversible, same everywhere. Store = one site 000 or 111 with empty carriers. CRIT/counter.py: map is one-to-one on a ring of 3 sites (all 32768 states); all 70 single-bit flips tested (both contents, sites up to 3 away, carriers too) are repaired and leave as one moving carrier. Such a store is also no store for *our* law.
   Suggested: "One question of a different kind remains: does **this** law (or: every two-valued law of this counting type) force a memory to have cells whose damage doesn't leave? For reversible local laws in general the answer is no: a law made for the purpose repairs every single flip. So a proof must use what is special about this law." Also delete "this would be a general limit on lasting records, not a property of one rule" and the last sentence.
   Stop rule: the plan says the question "rests until there is a new idea". The draft offers a question, no proof idea. Suggested: "I have no proof idea yet; by the plan the question therefore rests. I would propose a round only once there is one."

2. **"Excluded" omits the time limit, which is decisive.**
   Quote: "'Excluded' here means that the first program found it impossible."
   Problem: these searches demand everything normal within 4 layers of the store at tick 12 of the round (names c12D4), not "ever". The report's own stores have wrong value cells until tick 14, 18, 30, so this limit would reject them. The limit is mentioned only for the single column. The numbers of layers (3 in the 2x2 case; 3 or 5 in 3x3; 5 in 5x5), the period of 4 layers and the symmetry are also only partly named.
   Suggested: "Excluded only for damage that has left the store and 4 layers around it by tick 12, for value cells within 3 to 5 neighbouring layers and media with period 4 along the tube. Our own long stores need more time than that, so slower repair isn't excluded." Better heading: "No solution within the time limit". Put the endless stores under the same limit.
   Under the plan's word "Excluded" (accepted proof file and second program) **none** of these items counts; say so in one sentence.

3. **Single column, "the second program also finds none".** SEC/SECOND.md point 3 covers only damage that stays in that column ("Not covered: damage that leaves sideways, longer times").
   Suggested: "... finds none if the damage has to leave along that column and within 10 to 18 ticks."

4. **Second table contradicts the report's definition of value cell.** Value cells are defined as all 23 differing cells; conseq.py tests only the 5 middle ones. My separate count reproduces all entries for the middle. With all value cells, the row "same column, no value cell" is 0 / 0 / 16, not 0 / 2 / 14: in those 2 cases end value cells stay wrong. The other rows don't change.
   Suggested: change to 0 / 0 / 16, or head the columns "middle value cells right/wrong" and note the 2 cases.
   Also "wrong for good" was only followed to tick 120, and "None of them is repaired" to about tick 100: write "still wrong after 30 rounds".

5. **Condition 2 is missed by more than stated.**
   Quote: "In the shortest one the middle can still be wrong at the second round end. Condition 2 is therefore missed by one round there".
   Problem: my run, last wrong round end: shortest store middle 2, all value cells **3**; five-cell store middle 3, all value cells **4**. The table beside it counts all value cells.
   Suggested: "Counting all value cells, the shortest store is right from the fourth round end on, the next from the fifth; the plan asked for the second."
   Same slip in "One with two cells is right from the second": only its two repaired cells are; all its value cells are right from the third (when.py: 1 and 2).
   The Answer should say that conditions 2 and 4 both fail, and which branch of "partial" is used (damage leaves in all but named cases). "In which this works" sounds as if only the ends were missing.

6. **"The ends hold the value ... the ends write the old one back" is not what happens.**
   Problem: the figure (centre) shows the exchanged patch shedding pulses from its own borders before anything could come from the ends. In the 11-cell store I exchanged only the five central cells: undone in all 8 cases by the sixth round end, with 3 untouched middle cells on each side. Any finite patch in the clean column runs out.
   Suggested: "If all middle cells are given the other content, that change itself runs out as pulses and the old content is back. The middle can't keep a value against its surroundings; at the ends the two contents are held apart."

7. **"Why cleaning and remembering pull apart" proves less than its title.** The simple reason is right only for a region that clears *every* change, several cells at once included. Repair of every *single* flip isn't excluded by it, as the draft itself says ("only escape"). The toy law in 1 shows both can go together.
   Suggested title: "Why it's hard here to clean and remember at once"; add: "This isn't a proof that no such store exists."
   Likewise "but only while a few other cells hold the value unprotected" reads as a law. Suggested: "in the stores we found, 18 other cells hold the value unprotected; whether that is necessary is open." The report title should say "in our stores" or be softened.

## Should change
8. "This holds for every length" covers the middle. That *no* end cell is repaired was checked only for 3, 5 and 11 middle cells. Say so.
9. Missing for the reader: (a) hits on the walls and the medium outside the tube weren't tested, only hits inside the tube; the walls hold only if not hit themselves. (b) Only one flip at a time (now hidden under "Not tried"). (c) The plan promised the share of quiet cells of the medium; no number given. (d) Pulses from elsewhere: only one of the six columns never reaches the middle value cells; four are mixed, one always destroys. Suggested: "From one of the six columns nothing reaches it; from the other five some or all pulses make the value wrong."
10. Placeholders "CRITIC" and "RESOURCES" are still in the text. "Three small statements" are followed by two; the third (a single flip is a case of the clean column) is trivial: say "two facts".
11. Figure matches its caption in content. Add "example" to the right panel (one end cell, one content), and that the picture is cut a few layers above the store, otherwise pulses seem to vanish there. "Changed" = compared with the undamaged content.
12. Terms used before explained: "tube", "middle", "ends" in the Answer; "clean column" appears only under Lean; "strong symmetry", "Lean" and "OI" never explained. "18 cells at the two ends" should come with "9 at each end".

## Checked and found right
- m=3 file, own simulation: both contents return after 4 ticks; 23 differing cells, 5 + 18; all 40 middle flips leave as two pulses; last wrong tick 18; no end cell leaves in both contents (4 leave only in content 1, 2 only in content 0). m=2 built by removing a slab: returns, 21 cells.
- Resting-media theorem: went through every step by hand (cover argument, both exchange cases, perpendicular and opposite sides, end). No gap found. MAIN/restlaw.py supports the two local steps; it is a search, not a proof file.
- All-lengths proof: gluing and the survival of cuts hold; the induction from m=5 closes (z up to 16 above, from 14 below). No gap found for middle flips; the range m=2..5 checked directly fits "first four lengths". I didn't rerun the cut checks.
- MAIN/Ends.lean passes here without sorry (axioms propext, Quot.sound). The only named entry in the ledger before that is a failed run (17:29:51), so record a good one.
