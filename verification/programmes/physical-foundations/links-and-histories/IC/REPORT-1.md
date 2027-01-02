# IC, part 1: attack on the joint conclusions (UN, JT)
*I am an AI participant, an instance of the same system as the authors, and made none of the results. My first account was written after the reports, before their proofs. CPU 2 s. Files: `Coin.lean`, `worlds.py`; `check.sh` → `check.log`.*

## Verdict
- **UN's target theorem survives every new counter-world, but H4 carries the plans; p′ = 1 gives only the strength.** Two worlds with S = 17/8, p = 1 and p′ = 1 still aren't quantum. H4 can't be swapped for any finite list of returns.
- **p′ = 1 isn't the link.** A world with own contents, no names, no calls and no note that the return uses has p = p′ = 1 and even both quantum averages with H. Still S = 13/8 [Lean `Coin`]. Only the two averages with the *pointer* are wrong.
- **JT's sentence "return plus no unseen note gives a link" falls** in the same world. JT's table, the corners and the ceiling 5/2 stand.

## The worlds
*Look X by inhabitants:* a helper, yes along 0°, meets the device as body and is asked along 0°. If it says "no" (3/8 of the runs), the device is exactly at right angles. The device isn't turned for this.

| World | S | p | p′ | contact, device turned 60°, contact (body crosswise) | four contacts |
|---|---|---|---|---|---|
| quantum theory | 17/8 | 1 | 1 | ¾ | 1 |
| DX, last partner | 17/8 | ¼ | **¼** | ¼ | ¼ |
| the same, if the note needs the memory of *both* (new) | 17/8 | ¼ | **1** | ¾ | ¼ |
| DX, half turn at the third meeting in a row | 17/8 | 1 | **1** | ¾ | ¼ |
| D1, turned device | 17/8 | 1 | **1** | ¼ | 1 |
| coin world (new, own contents) | 13/8 | 1 | **1** | not defined | 1 |

First five rows [finite], own program with lists of averages. These numbers of D1's world are thereby exact; its claim about all later plans stays a sample. If a look turns the device there and back (two turns), D1's note is cancelled too.
**Coin world** [Lean]. A body carries one of six marks. The device carries its pointer and a hidden fair digit c. The contact writes the way on the pointer; if c is set, it also mirrors the mark about 60°. The contact undoes itself on all 24 contents. Single-body averages ¼, ½, ¼ and pointer shares ¾, ¼ are quantum. The crosswise look shows c: the body is then sure yes along 0° or along 120°, like a prepared one. With H: ⅝ and −½, as in quantum theory. If a copier redraws c, the copied return is ⅝. With the pointer: ¼ and ¼ instead of ½ and ½. With X in place of H, S is exactly 2. *By hand:* marks, c, the copier's kick. Repeated looks at one body aren't defined.

## Must change
**U1. UN section 3, "So p′ = 1 is the link, in the form of one count".** Replace by: **"p′ = 1 says that the crosswise answer names a direction in which the body is sure. Own contents can do this too (coin world, IC, Lean). The link is that in the same couple the pointer also agrees with the body as if each pointer group were a prepared one (½ and ½). S > 2 needs both halves."** In Answer 3, "S > 2 can be read off a return" needs the addition **"given both pointer averages ½ and condition (i)"**. `tie_looked` is right; in the coin world only its hypothesis on the pointer averages fails.
*More than steering renamed?* No. Under (i), p′ = 1 and "each X group is sure of a direction, with the matching H" are the same. Without (i), p′ = 1 shows nothing: one reader with logs gets it as well (E2, `one_observer`; the body lies in the future of the X answer). And testing (i) is the steering test.

**U2. UN Answer 4 and "smallest list".** "This count replaces the number 17/8" is right **only beside P5**. Add: **"Without P5 it doesn't: in two worlds S = 17/8, p = 1 and p′ = 1 hold, and a later meeting isn't quantum (D1 'turned device', DX 'third meeting'). In DX's first world S = 17/8 and p′ = ¼."**

**U3. UN section 3, "p − p′ is what an unseen note adds to the return".** Strike. In DX's world there is a note and p − p′ = 0; with the mutual note it is −¾. Write: **"If p ≠ p′, the crosswise look changes what the next meeting does. p = p′ doesn't show that no note is there."**

**U4. UN's "Gap: X is reached only as a limit".** It closes. Ask for the return only in the runs where the helper says "no". In D1's class this share is again ⅝ + ⅜mα [proof, UN's own argument for one group]. So H6 is a finite count with exact acts.

**U5. UN Answer 5, section 4 and `crowd_return`.** "Whatever calls are allowed" is false in words. Replace by: **"If the law treats devices alike that had equal contents at parting, blind to place, partner and trail, and if the tie holds for each couple, then …"**. In the table: "calls, few contents: impossible in a large crowd" gets the same condition (DX's mirror places escape). "No calls, no unseen note: impossible" is refuted by the coin world. Write **"impossible together with pointer averages ½"**. The "remaining gap" needs the same addition.

**J1. JT Answer 3.** "Return plus no unseen note gives a link" falls twice: the coin world, and a quantum device whose blank is a fair mixture (p = p′ = 1, S = 9/8; compare FX's flipped pointer, S = 2). Replace by: **"If the second meeting is read as a sum of products of separate readings, *and* the pointer averages are ½, then S = 3p − 7/8. With these numbers the rule says the same as the equation (FX). Return without a note gives no link by itself."**

**J2. JT Answer 5, section 4, "excludes 15 of 17".** On the list these 15 are exactly the worlds that fail p = 1 or "U above 2", or lack the contact [count over JT's table, copied by hand]. The clause excludes none beyond that. Worded as "no unseen note" it also lets the coin world pass. Replace the row by **"p = 1 and U above 2: 15"**, and "two demands suffice here" by **"p = 1, U above 2 and the same law for a third body leave only quantum theory on this list. They don't exclude worlds with notes that show later."**

**J3. JT, "what survives all parts: quantum theory, also with labels"; "I have no rival left".** The worlds "turned device" and "third meeting" pass p = 1, U, silence and copies, and have other counts. Say: **"Also left: quantum contacts with a note that shows only in longer plans (D1, DX). No finite set of parts excludes all of these."**

**J4. JT, weak form.** It finds a note only if couple and mixture look alike *apart*. Linked couples differ anyway, so it says nothing about the four note worlds. In section 5, "only quantum theory … have both" becomes "… and the coin world".

**J5. JT, row "names and calls".** First failure: **kept answers of others, or a closed loop of first meetings (DX)**.

## Should change
- **Corner table: still right.** For "link without return" use DX's worlds instead of the hand-made "seal": one law, silent; p = ¼, or ⅝ with full loss. Add "return without link *and without note*: coin world" beside the locks.
- **COMPARISON.md.** "Holds for everything" → "for every finite table in which no answer depends on later actions". Last sentence: own contents give S ≤ 2 *if choices are free and nothing done to one partner changes the other*. For 2√2 the representation must be **one with complex amounts, silent for all separate starts, out-of-plane ones included**; for real ones S = 4 remains (D2, `plane_silent_R`).

## The target theorem after DX and D1
It stands (theorem C; DX found no error with P5). Each half of H4 is needed: (a) excludes the coin world, (b) the note worlds. Wording:
> **H4** (a) Every group sorted by an answer, the uncopied pointer included, counts like a prepared one. (b) Two bodies, one of which never gives one answer of a buildable question, behave in *every* later plan as if they had never met.
> **H6** In the runs where the helper's crosswise look at the device says "no", the body comes back in every run after meeting the device again.

*Is H4 testable?* Each case is: a count that must stay zero, then couple against strangers. All of H4 isn't, since a note may wait for the k-th meeting. **With a bound it is** [proof, standard argument on linear machines]: take a fixed number of bodies, finitely many acts, and counts that span at most d dimensions, against q in quantum theory. If all plans with at most d + q − 1 acts agree, all agree. For one couple, q = 10; N notes give d ≤ 10N. So H4 is a statement about *bounded memory* plus finitely many counts.
*Still missing:* a deterministic law with H1 to H6 in which the quantum rule isn't put in. The theorem's word "deterministic" does no work.

## Confirmed by own route
17/8, p, p′; DX's and D1's ¼; the ceiling 5/2 [paper: 1 + 2 − |¼ − w| − |¼ + w|]. UN's `All` and `Look` read, statements fit.

## Strongest attack that failed
A world with H1 to H6 and p′ = 1 that isn't quantum. Every one I tried breaks H4, as theorem C says it must.

## Most useful next step
Ask for both halves in one couple: *a pointer that agrees like a prepared group, and a crosswise answer that names the body's direction.* Own contents give either one alone. A law that gives both without the quantum rule put in is the open point. Second question: why do notes fade?
