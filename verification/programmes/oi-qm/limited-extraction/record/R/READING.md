# READING (R, final reader). Worst first
Read TEXT.md alone first, then compared with the records. "Rec" = the record says otherwise or adds a condition. No program from ../run.sh; one line of arithmetic confirmed 1.047e-13.
## A. Must be repaired before the report goes out
**1. Section 7: the listed Bell assumptions don't give S <= 2.** (Rec: S2/SEALED.md B3 adds "and given x they are independent"; the text dropped it.) As listed, quantum theory itself meets (1)-(5): take the quantum state as hidden state. The chances are fixed, nothing depends on the far setting, and S = 2.83.
- Old: "(3) One side's result doesn't depend on the other side's setting."
- New: "(3) Once the hidden state is given, one side's result depends neither on the other side's setting nor on the other side's result."
- Table row (3) and section 1 item 6 then need: "for laws in which the hidden state fixes the results". Without that, giving up the second half of (3) is a further possibility.

**2. Section 1 never says that the limit was written in by hand in all three laws.** Section 5's table says "A, B and C: yes, by hand"; section 6 says "not shown at all". An owner who reads only page 1 is misled by "Yes, it can."
- Old: "**Yes, it can.** We have explicit examples, and the class of laws behind the main one is checked in Lean."
- New: "**Yes, it can, but in every example we wrote the decisive rule in by hand.** The examples show that the wishes are compatible. They don't show why nature should have such a rule. The first example, one row of records, is checked in Lean. Of the laws A, B and C below, none is checked in Lean as a whole."

**3. "No contact rule can explain it by itself" is contradicted by laws B and C.** With an endless counter, law C limits by its contact rule alone, whoever prepares what. (Rec: K3/THIRD P1 rejects this very wording: with the pairing rule everywhere, the ban does come from which contacts exist, plus one condition on the start.)
- Old: "**But the limit is never free of charge, and no contact rule can explain it by itself.**"
- New: "**But the limit always has a price: something must be out of reach, react in an unknown way, be impossible to undo, or take too long to undo.**"

**4. Section 6, second row marked "general", is false for law C with an endless counter.** There digits become facts, facts copy freely, nothing need leave, and still nothing is read gently. The missing condition is the way back. (Rec: K3/THIRD condition C; K1/RC "the missing inverse does" it.)
- Old: "If digits can become facts, facts can be copied without an unknown reaction, and nothing touched has left, everything can be read gently"
- New: "If digits can become facts, facts can be copied without an unknown reaction, everything touched is still there, and the contact can be undone in the time available, everything can be read gently"

**5. Same gap in section 1 item 3 and section 2.4.** Escape C in 2.4 (no undoing contact) is missing in both sentences.
- Old: "The limit must come from (a) something touched being out of reach, or the undoing taking too long, or from (c) copying that causes a reaction observers can't know."
- New: "If digits do become facts, the limit must come from (a) something touched being out of reach, the undoing taking too long or not existing at all, or from (c) copying that causes a reaction observers can't know."
- Old: "A principle can forbid gentle reading only if it also forbids making or freely copying facts."
- New: "A principle can forbid gentle reading only if it also forbids making facts, copying them freely, or undoing contacts."

**6. "No collision rule makes waste unreadable" contradicts law C.** Its waste with an endless counter is never readable again. (Rec: O1/BOTH-YES: this theorem needs finitely many token states. S1/REPAIR: "tell apart" isn't full reading, and every meeting must be possible to arrange.)
- Old: "**No collision rule makes waste unreadable.** If matter loses the difference between two records without trace, then some arrangement of matter can still tell the two departing tokens apart."
- New: "**Waste with finitely many states never becomes quite mute.** If matter loses the difference between two records without trace, some arrangement of matter can still tell the two departing tokens apart, provided every meeting can be arranged. Whether everything can be read back is open. An endless counter (law C) escapes this."

**7. "The lesson" turns a theorem about one class into a law of nature.** Section 6 itself calls it "a class". (Rec: S2/BOTH-NO section 4 and S2/REPAIR list open cases: poorer contact lists, too little supply, other cells.)
- Old: "In a finite, reversible world a limit on knowledge can't be absolute *and* let what it protects decide things."
- New: "In the finite, reversible classes we could treat, a limit on knowledge can't last for ever *and* let what it protects decide things, if everything touched stays usable, supplies suffice and contacts can be repeated without end."

**8. "This is how ordinary irreversibility works" has no support in the text or the records, and it carries recommendation 1.** Law C is slow to undo because a counter must run round, not because traces spread. If the reverse contacts are available, undoing *n* contacts takes about *n* contacts, not exponentially many (section 2.4, own argument).
- Old: "This is how ordinary irreversibility works, and it points to where a natural reason should be sought."
- New: "Ordinary irreversibility may work in a similar way, but we haven't shown that. It is where I'd look for a natural reason."
- Add to priority 1, "Why": "This may fail: if every contact can be reversed at will, undoing takes no longer than doing. So the first step is to say what stops observers from reversing the contacts."

**9. Section 1 on law C hides its second pillar and its narrow question.** (Rec: K1/RC findings 1 and 3: "the counter carries only half of the protection".)
- Old: "A waste particle counts its meetings and acts only at the first."
- New: "A waste particle counts its meetings and acts only at the first, and unread pairs may never act on each other through their digits. Both rules are written in by hand. The later question can only be 'first digit or second?'"

**10. "Only as chains" is contradicted by section 4.2 (snake sheets) and by section 12, which lists "Only chains are possible" as corrected.**
- Old (section 1): "**Matter with inertia, held together by energy, exists as an exact rule** for bodies of any size, but only as chains."
- New: "... for chains of any length. Thicker 'snake sheets' move exactly too, but we have no rule for making or breaking them."
- Table 4.1, old: "Bodies thicker than a chain; bodies forming by themselves | no | no". New: "Bodies thicker than a chain, with bonds that can break; bodies forming by themselves | not found | not found"

**11. Placeholder left in.** Old: "- **Limits.** (to be filled in at the end)". Fill it. Suggested: "Computing time and room were limited. No outside specialist has read a proof. Some proofs cite classification theorems that we didn't check. Several numbers from the literature are from memory."

**12. "Sixteen files compile" isn't borne out when I looked (13:48 UTC).** LEAN/ holds 15 .lean files; FILES.sha lists 14; REPORT.md says "All 14 files compile"; Counter.lean was still in progress. Recount at the freeze. If Counter.lean is finished, say in section 5 that the information part of law C is in Lean, and its matter part isn't.
## B. Too strong or misleading
**13. Section 5, "Why law C needs a counter": not shown.** Law A has no counter; the theorem covers one class; other escapes are open. Also "fits exactly".
- Old: "**Why law C needs a counter.** We also tried the opposite: to prove that both strengths are impossible. The result fits exactly."
- New: "**Why something like a counter was needed.** We also tried the opposite: to prove that both strengths are impossible. For one class of laws we succeeded, and law C lies outside it."

**14. The impossibility theorem lacks a condition for bits (q = 2).** (Rec: K3/NO point 1: "the shear offered too"; one kind of cell.) Add after the list of provisos: "and, for two-valued digits, that one further simple contact is available when a decision involves more than two cells".

**15. "Complete ban on contact between unsplit pairs" isn't what the law says.** (Rec: O1/BOTH-YES: "Full with full: push".)
- Old: "the counter, and a complete ban on contact between unsplit pairs"
- New: "the counter, and a rule that unsplit pairs never act through their digits (they may still push each other)"

**16. Table of laws, law C, "Observers who prepare in advance: don't win" holds only with an endless counter or before the deadline.** New: "don't win; with a finite counter of *k* bits, not earlier than 2^k^ steps after the split. From then on one observer travelling with the waste is enough."

**17. Table 2.6, last row, against law A.** Preparing and coordinating does help there.
- Old: "Don't help in the central examples: the proofs pool everything all observers ever held."
- New: "Working together doesn't help in the central example or in laws B and C (within their conditions). In law A it does: one helper placed ahead of the waste is enough. Trying again and again helps wherever each try has a small chance and costs nothing."

**18. Section 2.3: how far the main example reaches.** The answer "yes" rests on observers confined to one row; that belongs beside the claim. (Rec: K2/LEAN2 point 2: exact answers and the bound for late questions are proved for different kinds of start; the controls were proved for one field of two digits.)
- Old: "*Two controls, same law, same start.* With a gentle contact added, or with a token that doesn't move away, the whole record is given away."
- New: "*Two controls, same start, checked for one field of two digits.* If the contact is made gentle, or the token doesn't move away, the whole record is given away."
- Add: "Exact answers need a start in which the records haven't been asked before. The limit holds from every start. Observers who could leave their row and catch the token aren't covered."

**19. Section 3: "from the contact rule itself" drops the condition on the start.** (Rec: LEAN Chain fixes which halves are known; its control with a known supply half breaks the limit.)
- Old: "This is proved in Lean from the contact rule itself, including observers who cooperate and waste that returns."
- New: "This is proved in Lean from the contact rule and the unknown halves at the start. It includes observers who cooperate and waste that returns. One supply cell known in full already weakens it."

**20. Law B: "three fully known particles are enough to break it" sounds as if one or two were harmless.** (Rec: K2/LAST: one known particle gives 3 instead of 2.) New: "one fully known particle already weakens the limit; three are enough to remove it".

**21. Laws A/C limit "facts", law B limits "held in two places". Section 1 calls all of it "the limit".** Add to section 5: "The limits differ. In B one group of observers may hold more than half, but then nobody else can hold a copy. In A and C the limit is on what becomes a visible fact. An observer in law C can even hold both halves, but no contact shows him the second."

**22. "From matter alone: no."** Section 6 says "only the rule we studied". New: "**From matter alone: not with the rule we studied.**"

**23. Section 1 item 2 and "any law".** Section 2.2 adds an assumption that section 1 omits. Old: "This holds without assuming energy, a lattice, linear rules or reversibility." Add: "It does assume that observers know the law and can compute their best guess."

**24. S = 2.42 appears without source or meaning.** (Rec: S2/SEALED-REPAIR: "from memory, not checked by me".) Add under the table: "2.83 is the most quantum theory allows. 2.42 is a value I remember for a test that counts all pairs; I haven't checked it. The correlation is measured as the largest shift in the chance of any set of hidden states."

**25. Section 8, demand on OI, forgets "takes too long" and states a "must" that holds only if OI wants the limit.**
- Old: "*whenever a copyable fact is made, something must leave or react that observers can neither fetch back nor cancel.*"
- New: "*if OI is to limit early reading, then whenever a copyable fact is made, something must leave or react that observers can't fetch back or cancel in the time they have.*" Change the boxed question in section 1 likewise ("always" there is a guess about nature: write "if it does").

**26. Section 2.6, renewal, is wider than section 6.** Old: "in any one-to-one law". New: "in any one-to-one law with finitely many states per cell and limited storage". Disposal row: "Digits lost for good" -> "Digits of many records that are lost for good *together*" (Rec: LEAN Losses: one outside digit can hide many records one by one).

**27. Section 11: "Three critics attacked every main result"** reads as three critics on each. New: "Every main result was attacked by at least one of three critics." The two newest (law C, the impossibility) had one critic each.
## C. Unclear or never explained
**28. Words used without explanation:** fact, contact, clean, digit, carrier, token, supply cell, run, pair, pairing rule, known reference body, blind world, wind (section 12), *q*, CHSH. Add a box after "How to read the labels": "*Contact*: one allowed meeting of two or more cells. *Fact*: a digit that can be copied without disturbing it. *Clean cell*: a cell whose content is known. *Pair*: a cell with two digits of which reading one disturbs the other. *Carrier*: the particle that brings a new record. *Token* or *waste*: what flies away after reading. *Pairing rule*: whoever changes one digit of a partner has the other digit of his own pair changed in return."

**29. Section 3's two laws are never linked to A, B, C.** Add: "Law B in section 5 grew out of the first law, law A out of the second."

**30. "If facts can be multiplied" will be read as "copied many times", and "don't help" doesn't say whom.** New: "if the contacts can multiply two facts as numbers, observers can ... cancel exactly. Many copies, majority votes and small traces don't save the limit."

**31. "The complete list of escapes"** in 2.4: add "from this argument only; that no other route to gentle reading exists has to be proved for each law" (Rec: K3/THIRD). Also say how six ways (2.2) and four escapes (2.4) relate: "Escapes B, C and D are ways in which the third of the six comes about."
**32. "Every push" in table 4.1:** two bodies lying together, or a loose particle resting on the body, make it deaf. New cell: "yes, for one body lying alone, if the particle lands on it".
**33. Section 9 doesn't say what "the simple test" is or why 0.85.** Add one sentence. "As you noted, genuine delayed choice stays valuable" is followed by an experiment with the choice made *before*; say "so that experiment doesn't replace it".
## Five comparisons with the records
| statement | verdict |
|---|---|
| Bell assumptions (7) against S2/SEALED, SEALED-REPAIR | **says more than the record**: half of (3) lost (1); 2.42 unmarked (24). Amounts 41/21 %, 0.10/0.05, 3/2-S/4 agree |
| No-go (1, 2.4, 6) against K3/THIRD, LEAN NoGentleBan | the box in 2.4 agrees; the summaries **say more** (3, 4, 5) |
| Law C (1, 5) against O1/BOTH-YES, K1/RC | quote exact, deadline right; section 1 leaves out the second pillar (9), "ban on contact" wrong (15) |
| Impossibility (5) against S2/BOTH-NO, K3/NO | nearly right; q=2 condition missing (14); lesson and heading **say more** (7, 13) |
| Waste never unreadable (2.5) against S1/REPAIR, O1/BOTH-YES | **says more**: finite states and arrangeable meetings missing (6) |
## Does it answer the owner?
- *One law for observation and limit:* yes as compatibility, no as explanation. Page 1 must say both (2). *Joint realisation:* A, B, C without Bell; said clearly.
- *Bill:* memory, disposal, renewal answered; "correlations" has no label and no law named. *Several and coordinated observers:* one row that is wrong for law A (17). *Impossible or not built:* good table, one false row (4).
- *Bell:* right in outcome, wrong in its list of assumptions (1).
