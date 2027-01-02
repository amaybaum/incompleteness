# D1: which joint tables of a body and its device are left?

**Words.** *Body in the plane*: everything one body shows is fixed by two averages. *Cross count* x: the average at right angles to the asked axis. *Joint number*: a count of a couple that no table of separate answers shows. *Link factor* m, *kick factor* k: how much of the body's cross count goes over into the couple at a contact, and how strongly a device turned crosswise acts back on the body. *Real quantum theory*: quantum theory with real numbers only. Other words as in the protocol.

## Answer
1. **Tables alone are impossible in the plane.** If one contact can be run back, n cross counts per body and J joint numbers obey **2n ≤ n² + J** [Lean `room`]. So either a couple has something beyond its table, or a body has at least three independent counts. Real quantum theory (n = 1, J = 1: the count YY) and ordinary quantum theory (n = 2, J = 0) reach the bound. Our list of acts stays in the plane, so a joint number is needed.
2. **S ≤ 17/8 follows, without quantum rules, for bodies in the plane:** S = 1 + (9/8)·m·k with |m|, |k| ≤ 1 [proof; Lean `growth`, `uncopied`]. Reason: pass a state from body to device to body; a factor above 1 would grow until a chance becomes negative.
3. **Given exactly 17/8 *and* P5, every plan is fixed.** P5: two bodies, one of which never gives one answer of a question that can be built, behave from then on as if they had never met. Then, for bodies in the plane, every plan of the list with any number of bodies has the chances of real quantum theory (theorem C) [Lean `Bridge.bridge`, one theorem from counts to all plans; what stays on paper: section 6]. The number of joint counts isn't limited beforehand. **Without P5 this is false:** a world whose bodies remember their last partner has S = 17/8, and its contact doesn't undo itself [Lean, `../DX/Note.lean`]. So "the contact undoes itself" follows only with P5. And 17/8 − ε gives no bound over all plans: small losses add up with the number of contacts [DX].
4. **Not given 17/8, but a reverse and only one joint number:** the contact comes in whole steps. Of 512 sign patterns 504 have a negative chance already in "contact, turn, contact"; the 8 left are contacts of real quantum theory, with S = 17/8, 1 or −1/8 [Lean `only_quantum`; the reduction to 512: proof, Lean `whole_steps`]. If also a surely-yes body leaves the device alone and two contacts are nothing, 17/8 is **derived** [finite].
5. **Three counts, nothing beyond the table (this takes the place of P5 and is stronger), a contact that runs back:** 17/8 in one plane fixes the contact: the phase f, which otherwise gives S = 1 + (9/8)cos²f, must vanish. Two worlds remain, the quantum one and one in which each device is mirrored. **For two bodies they can't be told apart; a closed loop of three excludes the mirrored one** (chance −0.162) [theorem D: proof; signs numerical]. So here the third body does decide.
6. **Still open:** three counts *with* joint numbers beyond the table, and four or more counts. I found no rival there and no exclusion.

This isn't an origin of quantum theory. The premises are strong (section 2), and what they yield is known mathematics in a new order. Close published work: joint numbers in real quantum theory (Hardy and Wootters 2012), three dimensions from one interaction (Masanes and others 2014; Krumm and Müller 2019, for continuous contacts) [memory]. Possibly new: a finite list with one contact in whole steps, the uncopied value as the only *number* needed beside P5, and the bound in point 2. Not searched.

## 1. The class and the two problems
A *table* is a list of averages, one question per body. Acts are linear on preparations. Demands:

| | Premise, in words | Quantum content hidden in it? |
|---|---|---|
| P1 | mixtures mix, independent starts multiply, no negative chance, acts beside bystanders unchanged | none by itself; ordinary |
| P2 | two counts fix a body; three turns of 60° reverse it; start and question may be exchanged | **much**, the first strong premise: with the directions the list makes, this already is the real quantum body. The theorem starts from one such body per piece of matter and derives the couples |
| P3 | the contact keeps the body's answer along the axis and multiplies the pointer by it; asking before or after makes no difference | ordinary bookkeeping |
| P4 | contact with a device set to yes or no, then a look at it, is a reading, and all readings are made so | wipes the cross count: a kick |
| P5 | found = prepared; and a body that never gives one of the answers of a question that can be built is, for all later plans, as if it had never met the others | for plans in which the two never meet again, directly or through others, it follows from P1 and P2 (a sure state can't be a mixture of others). New is only: **if they meet again, nothing shows.** It is about inhabitants' plans, not about contents; testable by a count that must stay zero; a deterministic world has to *earn* it |
| P6 | one law, both roles, used devices count, fresh bodies exist | ordinary |

*Problem (i), numbers given.* The only number needed is S = 17/8, exactly. The numbers ¼, ¼, ¾ already follow from P2 [proof].
*Problem (ii), deriving them.* First test: from P2. Uncopied test: at most 17/8 in the whole class; exactly 17/8 from point 4. Without the reverse every value from −1/8 to 17/8 may occur (dephased quantum theory fills the range 1 to 17/8 [known]; lossy marks give 1). So **S > 2 is carried by one demand: the contact loses nothing, though a body has only two counts.**

## 2. The five steps
1. **Tables.** One body: the states yes along 0°, 60°, … and, by contacts with turned devices, a dense set of directions, all with linear chances (1 + cos)/2 [proof; numerical: 5,597 states]. Couple: the nine letters and YY, in all plans.
2. **Acts that keep them.** Of the 512 patterns only the eight quantum contacts; a turn must leave the joint number alone, and exchanging the bodies too [Lean]. With P5 and S = 17/8 the contact is its own reverse.
3. **Composition.** Any number of bodies: with P5 nothing new to choose (theorem C). See section 4.
4. **Dynamics behind them.** None found. The premise to explain is now sharp: *a contact that loses nothing between bodies that show two counts only.* Own contents can't do it (S ≤ 2, last round). The theorem doesn't say what carries the joint number. Second question, as hard: what makes two bodies strangers again (P5)? A one-to-one deterministic world forgets nothing.
5. **Devices inside.** Body, device, copies and helpers are one kind of matter, and every question of the proof is built from the list. Supplied from outside: who meets whom, when to turn, the blank starts, the last look.

## 3. Escape routes
| Route | Result |
|---|---|
| contacts only in whole steps | no escape in the plane: one contact and the 60° turn make a dense set of weak readings, and the exclusion needs no intermediate strength |
| chances not linear | at 60° steps excluded by the two counts (P2). Other directions made from the list are linear. A profile with harmonic 3, for instance the angle law, needs a third count: open class, and it fails the first test |
| joint properties beyond tables | necessary in the plane; exactly YY shows. With P5 anything else is a label that no plan sees; without P5 such a label can show when the two meet again |
| a couple whose joint number turns with the body | hexagon plans alone confine its coherence after a single 60° turn to at least 0.996 of the quantum value [numerical, if the turned number shows only in the same letter]; exactly 1 by theorem C (with P5) |
| a phase in the contact (three counts) | 17/8 allows only 0° and 180° (theorem D) |
| mirrored partner (the joint number named the other way) | for one couple it is only a name. If one law serves all couples it must be used for all. Mixed names fail at a closed loop, next section |
| contact that leaves an unseen note | excluded only by P5; **example exists: DX `Note.lean`** |
| "17/8, and contact–contact returns every start" in place of P5 | **doesn't replace it.** In the world "turned device" each body notes for each partner that they have met and whether that partner was turned since; only then the next contact adds a half turn. S = 17/8; contact–contact returns every fresh start, whatever follows; both rules for bodies sure along the axis hold. Still, contact, device turned by 60°, contact gives chance ¼ instead of ¾ [sample of 4,000 plans, `undo.py`; reason: the notes return to zero, and a sure body never shows them]. DX's half turn at the k-th meeting also defeats the pair |

## 4. Third body
Theorem C (with P5) covers unlinked and linked references, overlapping and repeated contacts, sorted runs, decisions by answers, kept records and built questions. *Switching* (one body decides whether two others meet) isn't on the list; decisions by a recorded answer are.
*The sign.* Use the contact on couples 1–2, 2–3 and 1–3. Let only couple 1–3 carry the mirrored joint number. Tested alone it is perfect (lowest chance 0). After 1–2, 2–3, 1–3 with turns between, a chance of **−0.162** appears [numerical, hexagon directions]. So it isn't the sign of one couple but the product round the loop that is fixed; this is the discrete form of last round's sign result. The same number appears if *every* contact mirrors its device: one law for all pairs, each pair perfect, also with exchanged roles and in the chain 1–2, 2–3, and the loop fails [numerical, `loop.py`]. Reason: partners would have to differ in handedness, and three bodies can't all differ pairwise.
*Smallest experiment inside the class:* one body, one device, two contacts with one turn between them, two questions. Each of the 504 wrong patterns then errs by at least 0.32 in some chance. Against a wrong loop: three bodies, three contacts.

**What is left, by kind**
| Kind | Members |
|---|---|
| quantum theory in other words | the two contacts with S = 17/8 (differ by a half turn about the axis), all joint numbers named with either sign |
| parts of it | the six other contacts (S = 1, −1/8): also quantum, with a further half turn decided by the body; real quantum theory as a whole is a part of the ordinary one. The list can't tell the two apart |
| quantum theory with labels | joint numbers beyond YY: never seen, with P5. Without P5: the worlds "last partner" (DX) and "turned device", whose labels show when two bodies meet again |
| genuine rivals with S = 17/8 and P5 | **none**; without P5 quantum theory with notes remains |
| rival for two bodies, dead at three | three counts, every device mirrored |
| genuine rivals outside | open for three counts with joint numbers, and for four or more counts. World W_t doesn't belong here: it has all quantum couples as *sources*, but not this contact as an act |

*Assumptions that exclude the others:* P2 (a third count), P5 (unseen notes), the value 17/8 (weaker links: ordinary and lossy worlds), P6 (mirrored couples, a loop with mixed names), P1 (negative chances).

**Common representation?** (supplement) For all survivors under P5 there is **one** representation for all settings and plans: each body a real plane, turns acting on one factor only, the contact a fixed real gate [theorem C, Lean `model_contact`, `model_chance` for two bodies]. With one mirrored couple in a loop each couple alone has such a representation, the three together have none. So the separating demand is: *the couple meets again, or a loop closes.* Separate tables for each setting always have a separate representation and show nothing. This is level III of the supplement, not IV.

## 5. The items asked for every candidate (real quantum tables as survivor)
- *Outside:* contents aren't determined; an analyst may add labels freely. *Inside:* all chances of the list; 17/8; with P5 also that the contact undoes itself. *Connection:* proved from P1–P6 and the exact value.
- *Three origins* of "never more than two counts": in the law: unresolved; hidden: unresolved; made by the contact: supported for the cross count, which each reading wipes (P4).
- *Impossible:* keeping a copy and the cross count; a link factor above 1. *Possible all the same:* the contact undone, the full kick by a used device. The second half is what makes S > 2.
- *Bell:* factorization fails; independence of settings, one answer per run and all runs counted are kept; whether outcome or setting dependence carries it, tables don't say; shared contents alone are excluded; nothing is needed after separation in the tables.
- *Silence:* holds for every plan of the list, references, memory, used devices and rejoined bodies included, as a consequence of theorem C (with P5). For a further act nothing is claimed.

## 6. Lean
| Theorem | Says | Level |
|---|---|---|
| `room`, `no_table_world`, `real1_twice` | 2n ≤ n² + J; none for n = 1, J = 0; a map with n = J = 1 that is its own reverse | 1; 2 in part (that the map reads as required isn't a Lean statement) |
| `growth`, `whole_steps`, `full_part`, `uncopied` | bounds and steps; `uncopied` is arithmetic only, S itself stands in `Full.value` and `Full.bound` | 1 |
| `only_quantum`, `quantum_passes` | a listed pattern (of 512) that no plan with two contacts excludes is one of eight listed ones; these pass the 63 plans tried. That the eight are quantum contacts and pass *all* plans isn't in Lean | 1 |
| `Full.full`, `Full.bound` | no negative chance in the table after one contact ⇒ S ≤ 17/8; with 17/8 the table of the contact is the quantum one (full link and kick, same sign) | 1 |
| `Full.sure`, `Full.met` | crosswise sure starts stay products; the quantum contact meets the premise | 2 |
| `Rigid.all_plans` | **any number of bodies, every plan of contacts and turns:** each chance is the square of the real quantum amplitude, if `World` holds | 1 |
| `Bridge.bridge` | **ordinary rules + P5 + 17/8 counted ⇒ every plan is real quantum theory** (up to mirrored names), any number of bodies | 1 |
| `Bridge.met` | real quantum theory meets all these premises together (P5 is a theorem there) | 2 |
| `Bridge.note_all_but_P5` (in `BridgeNote.lean`) | DX's world keeps every rule and 17/8, and fails P5 | 2 |
| `Loop.mirrored_loop` | mirrored device, contacts 1–2, 2–3, 1–3 without a turn: chance exactly −3√3/32; quantum 0 | the plan itself |
| `Rigid.real_quantum`, `Rigid.only_one` | quantum theory with real numbers meets the premises; it is the only theory that does | 2 |
| `model_contact`, `model_chance` | real amplitudes give this contact on the letters | 2 |

Premises of `all_plans`, all about chances: none is negative; a start enters through two averages; independent starts without acts give products of (1+cos)/2; the final questions enter as polynomials in their directions; a turn of a fresh body is another fresh body; the contact does nothing if the body is surely yes, turns the device over if it is surely no, and if both are sure crosswise reverses the body when the device says no. *Nothing is said about the one remaining case, body crosswise and device along the axis; the theorem derives it.* **No amplitude for linked bodies is assumed; the one-body rule (1+cos)/2 is a premise (`none`).** No finite total contents, no reverse. The premises on the contact speak of the *first* contact of fresh, unlinked bodies, before any later plan: "in every later plan" is where P5 sits (`cross`; DX's world breaks just this one). Readings and decisions aren't objects in Lean; there are contacts, turns and final questions only.

*Note by the coordinator after the audit (LX, part 3):* "ordinary rules" below includes the whole one-body rule (1 + cos)/2 and what the contact does along its axis; the theorem derives composition. The premise `wipe` isn't needed (`wipe_free`, `bridge0` in LX).

**The bridge.** `Bridge.bridge` joins `Full.full` and `Rigid.all_plans`. Its premises are counts only. *Rules:* those of `World` without the three on the contact; questions after one contact enter through averages; non-participants are independent; one law for all pairs; the body asked along the axis before or after is the same; a sure body stays and passes its answer to the device's pointer; a reading leaves no trace of the body's cross count; a question made with a fresh second body works on a used device as on a fresh one. *17/8:* counted in one test with three bodies. *P5:* if after one contact all final questions count as for fresh, separate bodies, the couple counts like these in every later plan, bystanders included. Conclusion: every chance is the square of the real amplitude, or this with all bodies named mirrored. `yes`, `no` and `cross` are now derived. P5 isn't `cross` in other words, since it names no start and no outcome; but it keeps the strong part, "in every later plan". All rules are asked for all directions of fresh starts and questions.

**On paper only:** (1) that the list reaches all directions; (2) readings as contacts with fresh bodies asked at the end; (3) from the premises of point 4 to the 512 patterns, except `whole_steps`; (4) theorem D, except the negative chance in the loop. Standard axioms only, no gaps. Linearity is that of mixtures.

LF's theorem `quantum` (gentle comparisons, three counts) wasn't needed: its route filters a given table, mine follows the plan contact by contact. The two agree where they overlap.

## 7. What an opponent should attack first
1. P5 itself: which dynamics makes two bodies strangers again? The direction at right angles is reached exactly: body yes along 0°, contact along 60°, body found "no" along 0° (chance 3/8) [DX].
2. The postponed readings (theorem C, step 4), and the premise that the contact acts alike beside linked bystanders.
3. Whether P2 already is quantum theory. A classical world shows two counts only after much lumping; why should it lump so?
4. "Asking before or after makes no difference" (P3) for linked devices.
5. Three counts with a joint number beyond the table: find a contact with S = 17/8 that isn't quantum, or exclude it. This is the real open door. And steps 1 to 4 of theorem D.
6. The published papers named above are from memory.

*Reproduce:* `check.sh`, log `check.log`.

## Changes after criticism
*Opponent DX, Lean audit LX (both AI participants).*
- Withdrawn: "given 17/8 everything is fixed", "no rival is left" and "the contact undoes itself: derived" without P5. Counter-world by DX.
- P5 restated without a limit, and with what it contains beyond P1 and P2. "No complete example" corrected.
- Added: exactly 17/8 is needed. P2 named as the first strong premise.
- Theorem D excludes notes by "nothing beyond the table". This takes the place of P5 and is stronger.
- Lean: `all_plans` is level 1 (with `only_one` 2), not 3 or 4; the one-body rule is a premise; `only_quantum` worded as what it proves.
- New, after the criticism and not yet attacked: "contact–contact returns every start" doesn't replace P5. Open: whether it does if it is asked at *every* place of every plan, for noted and linked bodies too.
- Last addition, not yet attacked: `Bridge.lean`, `BridgeNote.lean`, `Loop.lean`. The shape of the table and P5's step into later plans are no longer on paper.
