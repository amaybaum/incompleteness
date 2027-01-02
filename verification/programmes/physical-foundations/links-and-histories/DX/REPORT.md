# Opponent's report on line D (DX)
*By an AI participant who made none of the results. All participants are instances of one AI system. Files: `Note.lean`, `Worlds.lean`, `leak.py`, `note.py`, `small.py`, `right.py`, `loop.py`; `check.sh` → `check.log`.*

## Verdict
- **D1, theorem C stands with P5 and falls without it.** I built the missing world: an unseen note, S = 17/8 exactly, yet "contact, contact" doesn't give the start back. In D1's Lean list only the premise `cross` fails [Lean]. So 17/8 plus the tables doesn't fix all plans; "no acquaintance shows when two bodies meet again" does the rest. On the other hand, P5 needs **no limit**: the direction at right angles is reached exactly.
- **D2, "names and calls" can be heard although no pair ever meets twice** [Lean]. Its silence holds only for the tested list (one contact, then one question per body).
- **D2, crowd theorem:** correct, but it says "a law blind to place, trail and partner can't link". It isn't an exclusion of few-valued bodies. Quantum theory passes because its law sees places and its state records who met whom.
- `budget`, `ceiling`, `family_factors`, `Full`, `Rigid`: Lean statements fit, apart from the wordings below.

## Must change
**1. D1: P5 and "no rival is left".**
*World "last partner"* [Lean `Note`, any number n of bodies]. Real quantum contacts. Each body also remembers the partner of its last contact as body; a turn, or serving as device, clears this. If it meets the same partner again straight away, it also gets a half turn about the axis.
- One law for all bodies, one-to-one on amplitudes, no dice, silent [proof: it is made of quantum acts at the place of contact, steered by the body's own label].
- `all_but_cross`: no negative chance, independent starts, two averages per start, polynomial questions, free turns, and both contact rules for bodies sure along the axis hold **in every later plan**.
- `uncopied_same`: after one contact, and after a second with a third body, all chances are quantum. So S = 17/8.
- `again`: body crosswise, device blank, contact twice: quantum theory returns the start always, this world never. `not_world`: `cross` fails.
- P3 holds too: asking along the axis makes the body sure, and a sure body never shows the note (`forget`). P4 and P6 hold by construction. P5 holds for questions along the contact's axis and fails crosswise.
- *Status:* by the protocol this is quantum theory with a label, so no new kind of rival. It is a counterexample to "S = 17/8 fixes every plan" and to "the contact undoes itself: derived". If the half turn comes only at the k-th meeting in a row, all plans with fewer pass [proof, same argument]. So no finite set of plans replaces P5.
- A second world, "acquainted", with lasting names and lists and partial or full loss, does the same: yes along 0 with chance 5/8 or ¼ instead of 1 [Lean for ¼; finite]. There P5 fails already for bodies sure along the axis.

Replace in point 3 and section 4 "Given 17/8, everything is fixed … no rival is left" by: **"Given 17/8 *and* that two bodies, one of which never gives one answer of a question that can be built, behave from then on as if they had never met (P5), every plan is fixed. Without P5 this is false: a world with a note about the last partner has S = 17/8 and a contact that doesn't undo itself (DX, Lean)."** In the table of escape routes replace "no complete example built" by: **"example exists: DX `Note.lean`"**.

**2. D1: the limit isn't needed.** In `PROOF.md` strike "also as a limit"; in section 7 strike "which the list reaches only as a limit". Body yes along 0°, contact along 60°, body asked along 0° again and found "no" (chance 3/8): the device is then **exactly** at right angles to its pointer axis [finite, in numbers a + b√3, `right.py`]. A built question with one answer that never occurs for this state also exists (chance exactly 0). So state P5 with "never gives one of the answers"; it is then testable by a count that must stay zero.

**3. What P5 contains.** Replace "much: no unseen note remains" by: **"For plans in which the two never meet again, directly or through others, it follows from P1 and P2: a sure state can't be a mixture of others. New is only: if they meet again, nothing shows."** In a world of definite contents every such state is a spread over contents, so P5 can only be a statement about inhabitants' plans, never about the contents. It isn't quantum theory in disguise, but a premise about lost memory that a deterministic world has to *earn*.

**4. D1: "S = 17/8 is enough".** Add: **"Exactly 17/8. For 17/8 − ε no bound over all plans exists."** If every contact loses coherence by a factor v, P1 to P6 hold and S = 1 + 9v²/8. N contacts of one pair give yes with chance 5/8 + (3/8)v^N [finite at v = 9/10, N = 2, 4, 6]. With S short by 0.01: 0.865 after 100 contacts, where quantum theory gives 1. A measured 17/8 therefore never fixes long plans.

**5. D2, section 3, last bullet of section 4, both tables of section 5.** "As long as no pair meets twice" is false. Two ways [Lean `records_read`, `loop_reads`; also with D2's own program, `leak.py`]:
- *Records:* couples 0–1 and 2–3. Ask 0 and 2, keep the answers. Let 1 and 3 meet for the first time. Their common digit is now known. Any body far away, never met, is asked a; body 1 then shows a, whatever the hidden digits.
- *Closed loop, nothing asked:* 0–1, 2–3, 0–2, 1–3, 0–3. The last pair has r = 0 for sure.

Replace by: **"Silent for one contact per body and one question each. Kept answers, or a closed loop of first meetings, let an inhabitant read any far choice in every run."** In the table "who can send messages": **"whoever keeps records"**. In the ladder names and calls fail at 2, so they are no witness for "2 ⇒ 3: no" beyond that short list; use `loud` with one act on each side. "Silence as a state of balance" holds only against those who don't keep the other answers.

**6. D2, crowd theorem in words.** `crowd` has contents c i that don't depend on the choices: they are the contents **at parting**. Read at the time of the question the sentence is false: a device holding the single digit a_i gives S = 4 with m = 2. Replace headline 2 by: **"If the law treats devices alike that had equal contents when they parted (no matter where they are, who met whom, or what trail was left), then average S ≤ 2 + 2√(m/n)."** And strike "So few-valued bodies with a contact law can't do it in a large world": n bodies always have n places. Example: couples part in mirror image from one centre, and an act at place p reaches place −p: two-valued contents, one-to-one, S = 4 for all n [proof].
- `shuffled` averages over all pairs of *one fixed law*. It isn't "averaged over all ways of pairing" if the state knows the pairing. Quantum theory does (17/8 for the true partners whatever the pairing). So does **every one-to-one world**: two pasts with different partners can't end in the same state. There the premise "nothing tells who met whom" can't hold for the world as a whole.
- Quantum theory with identical particles: one kind of contents, m = 1, still 17/8. Devices with equal reduced states have different chances once the bodies are answered, so hypothesis (b) fails. The partner is found by **place (or mode) and the joint state together**. Add this to "belongs to the couple and to no single body".

**7. D2, budget.** "In at least 1/16 of the runs" is wrong by 4 if settings are fair. Take a law that is `loud` in 1/16 of the runs and local otherwise: S = 17/8, and the act alters the partner's answer in **1/64** of the runs [finite]. Replace by: **"summed over the four pairs of settings the share is at least 1/16; with fair settings at least 1/64 of the runs."** The same in section 6.

## Should change
- *Crowd, prior work:* the same idea as finite shareability of links, and as guessing many independent choices with one answer [memory]. Say "elementary averaging, relatives known, not searched".
- *"Joint contents alone give S ≤ 2":* true as Bell's theorem for complete contents j. Add "j must fix the chances of both answers". For a wave as j the act changes j; that is the point.
- *World Z:* add "lossy; its contact and link rule are written by hand, and one added contact that spares the other digit ends its silence" (the earlier assessment says so).
- *D1, bystanders (P1):* ordinary, no quantum content by itself. States are taken modulo *all* plans, bystanders included, so linearity beside them is automatic. The content is that no chance is negative for three bodies; the mirrored world shows that this isn't implied by pairs.
- *D1, P2* is the first strong premise: two counts and a dense set of directions give the real quantum body. Say that the theorem starts from one real quantum body per piece of matter and derives the couples.
- *Theorem D* excludes notes by its premise "nothing beyond its table". Say that this takes the place of P5 and is stronger.

## Confirmed by own route
- All D2 files with Mathlib, D1's `Steps`, `Rigid`, `Full` recompiled; standard axioms. `Patterns.lean` and `Control.lean` read, not rerun.
- S ≤ 17/8 doesn't use P5 [proof read]: only the tables and a used device as next body. So the bound survives notes.
- Steps 4 and 5 of theorem C: postponed readings, span and "can't split between two sets" are sound; `Rigid` settles them.
- Reduction to 512: sound with its extra premises (reverse obeying P3, P4; one joint number). It doesn't cover worlds with notes.
- Theorem D, steps 1 to 4: no error found; step 3 is terse ("gives steps"). My version: norm ≤ 1 near φ = 0 forces ye ± yz to turn xx ± κyy, which leaves xy and yx only. Step 6, own program: pair, exchanged roles and chain never negative, loop −0.1624.
- `ceiling`: Tsirelson, with silence on product starts as tomography. All quantum content sits in "one family of unitaries for all starts", as D2 says. The 16 starts, and "plane plus one linked pair with YY ≠ 0", are right.
- LIT's example: silent from every configuration, S = 4; the far setting shows with a linked start. LIT's strongest reading of the CHSH paper is fair: its two clauses aren't in the postulates as worded.

## Strongest attack that failed
A note that leaves `yes`, `no` *and* `cross` intact: impossible by `all_plans`. A negative chance in theorem C's class: none.

## Most useful next step
Ask which dynamics makes two bodies strangers again. Theorem C turns "why quantum couples?" into two questions: why nothing is lost at a contact (17/8), and why nothing is remembered (P5). In a deterministic one-to-one world the second is the harder one, for such a world forgets nothing. First test: the "contact, contact" count in every candidate that passes the uncopied test.

*CPU 88 of 140 s.*
