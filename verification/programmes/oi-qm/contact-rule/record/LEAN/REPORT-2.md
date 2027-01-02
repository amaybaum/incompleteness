# LEAN, N16, cards 2 and 3: the classification for all linear contacts, and give and take limits links
LEAN = checked by the proof checker, no gaps, only the usual axioms. ALL CASES = complete run of my program. The proofs in 1 follow LAW's second report; they are not an independent find, except where marked *new*.

## 1. Every linear contact takes each question to one question (`Classify.lean`, LEAN)
**Setting.** Two cells, separate questions fix the state. An act is any real 16 x 16 matrix (questions after the act written by questions before it). Nothing says that a question goes to a question.
**Premises** (one structure, `Premises`):
1. *Acts* can be done one after the other and undone.
2. *No negative chance* for any word of acts, at the 36 starts with one definite question per cell. The constant stays.
3. *Copy and Z1*: x1 and p2 stay, x2 <-> x1x2, p1 <-> p1p2.
4. *Flips are acts:* exchanging yes and no of x is an act and reverses y, too; the same for p; on both cells.
5. *y isn't erased:* beside a definite p2 the copy leaves y1 fully definite; beside a definite x1 it leaves y2 so.

**Result** (`classify`). The contact takes every question to plus or minus **one** question: x2-x1x2, p1-p1p2, y1-y1p2, y2-x1y2, p1x2-y1y2, y1x2-p1y2 change places; x1, p2, x1p2 stay, x1p2 with plus. **Only four signs are free** (y1, y2, p1x2, y1x2), so 16 laws for each kind of turn. The pattern is common to ordinary digits and quantum.
**On the way.**
- `entries`: all entries are at most 1 in size. This follows from the chances.
- `only_pi`: *new, simpler than on paper:* no conserved scalar product has to be found. Acts that can be undone, entries of at most 1 and the flips are enough.
- `step1`: the three conditions of LAW's first step contradict each other.

**Not in Lean:** premises 4 and 5. LAW derives them on paper (steps 2 to 4) from alike cells that can stand on either side of a contact and from fresh partners. The link between that argument and step 1 is on paper, too. So "every linear contact, from L, Z1 and alike cells" is LEAN only from premises 4 and 5 on.
**Are the premises empty?** Not shown in Lean. By known facts ordinary digits and the quantum rule meet them.

## 2. Three alike cells leave two laws (ALL CASES)
All 16 sign choices times 2 kinds of turn = 32 candidates; the contact acts between any two of three cells, in both directions.
- **30 fail:** each gives a negative chance after three acts. Eight tests are enough for all of them. Not in Lean.
- **2 are left:** all plus with a turn that leaves y (ordinary), and minus at p1x2 <-> y1y2 only, with a turn that reverses y (quantum).
- These two never fail for three cells: the tables that can be reached are finitely many (135 and 1,080) and all are fine (ALL CASES, program). For more cells: known reasons (definite digits; Pauli rule), not checked here.
- *By hand:* the step from the matrices of section 1 to the sign table on three cells, that is, that a contact treats a third cell as a bystander.

## 3. Give and take limits links (`Mutual.lean`, LEAN)
A copies between her halves of two links and then reads the parity a of both x and the parity b of both p. Give and take makes this possible **on two separate cells**, so a, b and B's product have one joint table. No sign rule, no y, no "separate questions fix the state".
- *Two alike independent links* (`two_links`, `tsirelson`): (e_xs + e_xt)² + (e_ps - e_pt)² <= 4, hence **S <= 2√2**. Used: B asks (s,s), (t,t) and (s,t); each time the chances of (a, b) are the same (no signal).
- *Unlike links* (`two_unlike`): the same with products; for B's four pairs of questions.
- *One link and an independent note* (`link_note_r`): if x and p of the note both have average r > 0, then **S <= 2/r**. So r > 1/2 excludes S = 4.
- **Controls.** A link with S = 4 has no such tables (`four_fails`). Without the joint table separate tables for a and for b exist with S = 4 (`without_joint`). 2√2 is reached: tables exist for averages ±0.707 (`reached`).
- *By hand:* that after the copy the averages are products of the links' averages (Lean has the product rule for independent pairs, `independent`); that the contact acts on halves of links as on free cells.
- *Weight:* give and take itself says that both parities can be read together. That is typical for quantum mechanics; ordinary digits have it, too.

## 4. Two cells without the flips as premise (first card)
The search over all question-to-question maps isn't in Lean; the file didn't get through the checker in time and I give it up. It stays ALL CASES. Section 1 covers these maps, too, but under premises 4 and 5.

## What is put in
L (only sections 1, 2); give and take; which questions go together; definite x, p and y cells as starts; alike cells for section 2; independence and no signals for section 3. Put in for the turn: exactly x <-> p, y to ± y. Not used: Z2, continuity, finiteness.

**Expectations** (SHEET-2.md, hashed): all came out; words of three acts are enough.
