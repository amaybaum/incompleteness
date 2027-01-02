# READING2 (R, second reading of TEXT2.md). Worst first
**1. Section 5, "because pairs never touch each other there"** contradicts "they may still push each other" a page earlier.
- Old: "because pairs never touch each other there" New: "because unread pairs never act on each other through their digits there"
**2. Title of 2.4 contradicts its own text:** the pairing rule does forbid gentle reading.
- Old: "## 2.4 Why no rule about contacts can forbid gentle reading" New: "## 2.4 What a rule must give up to forbid gentle reading"
**3. Section 12, row on the pairing rule,** contradicts 2.4 ("does forbid it when it is applied to every cell").
- Old: "| The missing gentle contact follows from the pairing rule | Withdrawn; it was left out by hand |"
- New: "| The missing gentle contact always follows from the pairing rule | Only if the rule holds for every cell, as in law B. Where facts copy freely, it was left out by hand |"
- Last row, old: "a rule can do so if it also forbids free copying" New: "a rule can do so if it also forbids making facts, copying them freely, or undoing contacts"
**4. Forecast line overstates.** The sealed guess (SEAL/PLAN.md, line 448) reads "with half-known supplies"; the text drops that. Law C doesn't use half-known supplies; law B does, but one fully known particle weakens it.
- Old: "a renewing, deciding recorder that withstands every attack, 1 in 2 (*reached with hand-written rules, law C*)"
- New: "a renewing, deciding recorder with half-known supplies that withstands every attack tried, 1 in 2 (*reached only in part*: law B needs every particle to be half unknown; law C withstands the attacks, but by a counter, not by half-known supplies)"
**5. Law C in Lean: "exact to the step" is proved for a different clock.** LEAN/REPORT.md: only "up to time T from the start", "not T steps after the split". The table's "2^k steps after the reading" rests on the paper proof and the critic's search. That springs and speeds fit was compared by hand.
- Old: "The limit is proved in Lean, exact to the step; a critic searched"
- New: "The limit is proved in Lean, for a finite counter up to 2^k^ steps from the start, and one step later it can fail. Counting from the reading is proved on paper; a critic searched"
**6. Multiplication result in Lean lacks two conditions** (Fermat.lean, `gentle_copy`): blank working cells, and contacts with their matching reactions.
- Old: "if the contacts can multiply two facts as numbers, observers can read a digit so that the reactions on it cancel exactly."
- New: "if the contacts can multiply two facts as numbers, with the reactions the pairing rule demands, and some working cells are known to be zero, observers can read a digit so that the reactions on it cancel exactly."
**7. My own earlier wording on law B was too strong** (sum at most the full content: with 60 % in one group, 40 % may be held elsewhere).
- Old: "In B one group of observers may hold more than half, but then nobody else can hold a copy."
- New: "In B one group of observers may hold more than half, but then all others together can hold only the remainder."
**8. Section 8, the demand on OI leaves out law C's way** (nothing need leave or react; the reverse contact is missing). Section 10 does list it.
- Old: "something must leave or react that observers can't fetch back or cancel in the time they have.*"
- New: "something must stop observers from undoing it in the time they have: a part that has left, a reaction nobody knows, or a reverse contact that doesn't exist.*"
**9. Definition of "fact" makes condition (c) of the no-go sound automatic,** and law B's facts do react when copied.
- Old: "*Fact*: a digit that can be copied without disturbing it." New: "*Fact*: a digit that keeps its value when it is copied. The copying may still cause a reaction elsewhere."
**10. 2.4, "third of the six" is wrong for "time is too short" in D.**
- Old: "B, C and D are ways in which the third of the six ways out in 2.2 comes about." New: "B, C and D are ways in which the third of the six ways out in 2.2 comes about; too little time, in D, is the second."
**11. Small.** Section 12: "without the wind" is undefined; new: "with tokens that don't move away". Section 6, renewal: add "and limited storage", as in 2.6. Section 11: "33 further faults ... all were repaired": add "and more in a second reading". "(Resource use: to be filled in at the freeze.)" is still a placeholder.

Checked and right: Lean count (16 files, 16 checksums, all match); "So is the limit in law C below, but not its matter part"; "for every prime number of values"; Bell section; sections 1, 3, 4, 7, 9 have no further fault.
