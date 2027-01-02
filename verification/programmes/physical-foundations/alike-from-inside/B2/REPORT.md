# The first test, done exactly: what must become of the old contents (B2)

**Answer.**
1. *Likeness doesn't hang on how sharp devices are, but on whether the old contents can be got back.* **Excluded class** [Lean `undo`]: finite worlds with one-to-one contacts, where an answer can be copied without touching anything else, and where the same body and device can meet again. There the even mixtures along 0° and 60° can't look alike to somebody with a memory that never acts back, who holds everything the contact touched and knows how often to repeat it. He reads along 60°, copies the answer, lets the two meet again until all is as before, and reads along 120°. The two answers differ in **at least ½** of the runs for one mixture and in **exactly ¼** for the other, if 60° repeats exactly. No device need be sharp.
2. *There is a small world that passes the first test for the later service of the body* [Lean `wipe_turn`; finite]: six places, one kind of contact, which passes on one answer and **wipes** everything else of the body. Its three even mixtures are different spreads and look alike in every plan, even to devices prepared more sharply than the law allows. But its contact is **a collapse rule written as a contact**: throw the body's state away, hand out a prepared one, turned by the answer. The spread that gives the quantum chances is supplied too, and so are the records. It is consistent, not explanatory.
3. *Sharp devices matter for the chances.* In this world no contact makes a sharp mark or a link between marks. So from an *independent* stock sharp devices can't arise; a linked stock supplies them. Independence is supplied. Fresh devices of the right kind can't be made either: the stock only runs down.
4. *The law doesn't select the quantum numbers.* For yes-or-no mixtures, hiding works just as well with many other tables.

Words: *even mixture along 0°* (even-0): half prepared as yes along 0°, half as no. *Rational version*: 0°, 60°, 120° with changes of answer ¼, ¼, ¾. *Advantage*: the largest difference in chances that one adaptive plan can produce between two starts. *Demon*: knows all contents. Level: E8 (every continuation the law allows) for one body with independent helpers, unless said otherwise; `undo` is E8 plus a supplied outside memory, not E9.

## 1. The exclusion and its price
**`undo`** [Lean]. Hypotheses: finitely many complete contents of body and devices; each contact is one-to-one, always the same, and can be repeated with the same body and device; copying a pointer changes only the memory, so *no* content of body, device or surroundings moves in any run (clean counts aren't enough); the memory lies outside the finite world; everything the contact touched is kept together, and the contact is made exactly (order − 1) more times; ordinary chances of *single* readings (0→60: ¼, 0→120: ¾, 60→120: ¼); **the answer along 60° repeats exactly (60→60: change 0)**. Any spread of device contents is allowed, also linked with the body. Not assumed: an inverse contact (repetition supplies it), sharp devices, or a quantum prediction for the unusual plan.
*Reason:* after undoing, one and the same contents have given the answer to 60° and give the one to 120°. So ¾ ≤ ¼ + P(60≠120).
*What repetition carries:* "exactly ¼" rests on it, "at least ½" doesn't. If repetition fails in a share ε of the runs, read "¼ up to ε" [proof]; the two mixtures then still differ by at least ¼ − ε.

**`price`** [Lean], for *any* law, also lossy or with chance. Take any act that leaves a kept answer for 60° with the ordinary chances. If the 0° mixture afterwards shows the same ¼ as the 60° mixture, the contents of the body *or of the later device* have changed in at least **¼** of the runs.

*Who escapes the exclusion, and what each must then explain:*

| Escape | Example | Must explain |
|---|---|---|
| copying kicks what is copied | reciprocal matter; quantum body with pilot wave | why no memory copies cleanly |
| the law destroys | lossy mark world | why |
| used device out of reach | one-to-one mark world with waste thrown away | why nobody intercepts it |
| chance in the law | kicks by the law | nothing further; the chance is supplied |
| endlessly many contents | contact that mixes and never comes back | why there is no reversing act [proof only] |

*For 0°, 45°, 90°:* at least √2/4 = 0.354 against (2−√2)/4 = 0.146, if the middle direction repeats exactly [Lean `undo_45`, real weights]; price 0.207 [Lean `price`].

*Known before* [memory]: 0°, 60°, 120° with ¼, ¼, ¾ is the test of Leggett and Garg at its quantum maximum. Reading, noting and reversing is the step of Deutsch and of the Wigner's-friend arguments; quantum theory escapes because a copied answer spoils the return. New, as far as I know: that the plan separates two even mixtures that should look alike, and the numbers ½ and ¼.

**`stock`** [Lean]. K contents can't give more than K different records. So a law without chance and K contents, *memory included* (equally likely in the Lean version), can't give more than log K / log(4/3) kept answers that alternate between 0° and 60° with quantum chances. By entropy each such answer uses up 0.81 bits of ignorance (0.60 bits for 0°/45°) [proof]. So repetition does reveal more: each kept answer narrows down the contents. Unlimited service needs fresh matter, chance in the law, endless contents, or forgotten records.

## 2. The mark worlds
**Constitution.** All matter is balls with one mark at one of six places (0°, 60°, …, 300°). Body and device are both balls. *Contact along t:* the answer is yes if the body's mark lies on the side facing t. Then the body takes over the device's mark, turned by half a turn if the answer was no. A device for t is a ball prepared as yes along t, or turned there.
- *One-to-one version:* the device takes the body's old mark. *Lossy version:* the old mark is wiped and the device is left visibly blank.
- Preparing a device is a reading like any other. So devices are made by acts of the same world.
- **Records are supplied from outside the matter, and the observer isn't built from balls. So the common-material requirement isn't met here.** If another ball reads the used device (one-to-one version), the answer is right, but the device's mark moves in 11/16 of the runs [finite; body even-0, all along 60°]. So the clean copy of `undo` isn't an act of this matter. *A world whose notes are balls of the same matter, and which passes, is in `NR/REPORT.md` (the world of locks; its locks are supplied).*

**Forced, not chosen.** If answers are only read off, one-body chances need at least six lists of answers, and the choice is unique [finite; for 45° numerical]. These are the six places. The spread after "yes" must be (¼, ½, ¼), and the new place can't depend on the old one given the answer [Lean `forced`; for 45° numerical]. With the least number of lists, whatever the old mark knew beyond the answer *has to leave the body*, and the only question is whether somebody can get at it. With all eight lists this isn't so: the spread after an answer has a free number, which may depend on the old list. After the same answer two such spreads can differ by ½ and give the same chances [finite]. The body then keeps a memory that no reading shows.

**The seven results** [finite]

| | One-to-one | Lossy |
|---|---|---|
| 1 before (fair) | ⅙ at each place | same |
| 2 after yes | ¼, ½, ¼ about the direction | same |
| 3 after an unused answer | ¼ at two opposite places, ⅛ elsewhere; different for each direction | same |
| 4 device and records afterwards (fair start, yes) | old mark, known to lie on one side; the answer is in a supplied record | blank; the answer is in a supplied record |
| 5 later answers of the body, fresh devices thrown away after use | quantum chances, answers repeat | same |
| 6 everything that remains, unused reading against none | demon 21/32; inside at least ½ | 1: the blank device shows that a reading took place |
| 7 can matter of the same kind tell even-0 from even-60 (with supplied records)? | **yes**: ¼ in two readings, by reading the used device. That is also the demon's value | **no**: 0 for every plan |

An unused reading along 60° of *the body alone* (start even-0): demon ¼ in both versions; inside ¼ (one-to-one) and 0 (lossy).

**Four kinds of even mixtures.** *Same spread:* reciprocal matter, which has only 0° and 90°. *Different but alike:* lossy marks; finite pilot wave. *Told apart by a better device:* arrow in the body with a digit in the device. *Origin betrayed by records:* in every world, for whoever keeps the record of the preparation.

**Why likeness holds in the lossy version** [Lean `wipe_turn`]. If everything after a reading depends on the body's old contents only through the one answer, two spreads with the same single chances are alike in every plan, also if the body is first turned or used as a device itself. That is nearly the definition of such a contact: the weight lies in the premise. This holds for *each single state of the rest*: sharp devices, helpers, deciding as one goes, timing. Checked separately: with a ball whose mark is exactly known, the advantage is still 0 [finite]. One assumption: the body isn't linked beforehand with the rest.

**Are sharp devices impossible for a reason?** *The rule* (lossy version): a contact only turns or wipes spreads, and independent marks stay independent [proof]. So from an independent stock of class spreads no ball ever becomes sharper than a class. *Counted* [finite]: four balls prepared yes along 0° give 305 states of knowledge (at most three readings are possible), a fair body with three prepared balls 277, four fair balls 15; no place is ever known better than ½. *But independence belongs to the start, not to the law.* Four balls with the *same* unknown mark give 1,105 states, and reading three of them gives the exact place of the fourth. In the one-to-one version the reason fails: three readings that follow the old mark through the used devices give its exact place.
A sharply marked ball, if supplied, doesn't break likeness but breaks the *chances*: it makes bodies that answer yes for sure along 0° and along 60°. A quantum body can't (the two chances add up to at most 1.87).

## 3. Fates of an unused answer

| Fate | What follows |
|---|---|
| ignored in the analysis | nothing physical; one of the other rows applies |
| still in the device, no copy | one-to-one and finite: meeting again undoes it, and then not even the fact of a reading leaves a trace |
| copied, old contents recoverable | likeness breaks (`undo`) |
| gone into the surroundings | one-to-one marks: whoever catches the waste gains ¼ |
| lost to this observer | body's service passes; two cooperating observers break it |
| lost to every admissible observer | the same counts as destroyed; here I have no reason for it in a one-to-one mark world |
| destroyed by the law | lossy marks: body's service passes at E8; the blank device shows *that* something was read, not what else the mark knew |

## 4. Making, keeping and renewing (B7)
- *Made inside?* No. A reading moves a mark and never makes one; each reading uses one up [proof]. N balls serve at most N − 1 readings.
- *From ordinary chance?* Two fair kicks of 30° give exactly (¼, ½, ¼). But if the kicks come from ordinary coins, whoever reads the coins knows the mark in every run [finite]. In general, if the spread can be made by a plan with readable records, its parts can be prepared one by one, so sharper devices exist [proof]. *So the needed ignorance must come from something no record can sort.* Here it is supplied stock.
- *Kept?* The dynamics only carries the stock along. It doesn't restore it. A stock leaning by 0.01 shows as 0.24 instead of ¼, and the lean stays.
- *Which table?* With a stock (q, 1−2q, q) the three even mixtures are alike for every q. Only if the mixture of thirds (yes along 0°, 120°, 240°) is also to look fair must q be ¼ [finite]. That is the arrow rule as a demand on mixtures. I have no physical reason for it.
- *All angles* [proof; model of Kochen and Specker 1967, memory]: marks on a whole ball, with the new mark made by a beam that hits evenly across the ball's disc, give all quantum chances of one body, and bodies can be turned freely. The even beam is supplied.

## 5. Other worlds and controls

| World | First test | Broken by |
|---|---|---|
| arrow in the body, digit in the device | alike with fresh even digits | a known digit (advantage ½); the same device used twice (¼) |
| law with its own chance | passes for every plan, no stock needed | nothing; table and chance supplied |
| ordinary bits, clean reading | can't have the chances: at most ½ instead of ¾ | – |
| reciprocal matter, 0° and 90° | passes trivially, one spread | no third direction |
| **finite pilot wave** (body, one device, one memory): 648 waves × 16 places = 10,368 contents, all contacts one-to-one | passes: 432 situations, all fixed sequences of contacts of any length, no difference in the pointers present at the end (level E5) [finite]; deciding as one goes follows, because the mixtures have equal density matrices [proof] | knowing the place: for some places even-0 gives "no" along 0° with chance ½, even-60 with chance 0 |

In the finite pilot wave, read–undo without a copy restores everything in every run. With a copy it never does for even-0: the copy changes the wave. (For even-60 only the written memory differs, in half of the runs.) This is how it escapes the exclusion. So "finite, one-to-one, without chance, passes" is possible. The wave law is quantum theory and is supplied.

*Dropping one assumption of `undo`* (after BX): one-to-one → lossy marks pass; silent copy → the finite pilot wave passes; same pair meets again → one-to-one marks with the waste gone pass. Independent devices, sharp devices and an inverse contact aren't used.

## 6. Outside and inside, origins

| | `undo` | Lossy marks |
|---|---|---|
| true outside | both answers belong to one untouched contents | three different spreads; the old mark is destroyed |
| established inside | at least ½ against ¼ (60° repeating exactly), by somebody with an outside memory that never acts back | quantum chances; nothing else about the spread |
| the step | triangle argument, repetition [Lean] | `wipe_turn`, closure [Lean, finite] |
| supplied | the silent outside memory; everything touched is kept and meets again the right number of times | the contact; (¼, ½, ¼); an independent stock; the records |
| better equipment | not needed | likeness survives any device; the chances don't survive a sharp mark |

*Three origins* (lossy marks, "two excluding answers never known together"): in the law: **supported**, by wiping. Hidden from inhabitants: **excluded** for the old mark, which no longer exists; **supported** for the new one, whose place exists unseen. Made by the contact: **supported** for the new place, excluded for the answer, which is read off.
*Kind of likeness:* consequence of the available acts, which here follow from a law that says so directly; its chances depend on preparation. No redundancy: the mark really moves.

**Second test:** not passed. Each ball has its own contents, so S ≤ 2 and the rules for linked bodies fail (known theorem, last round). The mark worlds are one-body worlds.

## 7. Carried over, open
- *To 0°, 45°, 90°:* `undo`, `price` and `wipe_turn` in Lean with real weights; the closure directly. `forced` and "six lists" numerically. The counting bound needs its own numbers.
- A finite one-to-one world that passes, isn't a pilot wave, gives each carrier contents of its own and makes its notes from the same matter: the world of locks in `NR/REPORT.md`. Its locks are supplied. It fails as soon as uncopied readings must count as in quantum theory.
- *Open:* a *natural* law of this kind.
- *Open:* a physical reason for wiping, or for waste that nobody can catch. This is the same gap as last round's "lost copy". It now has a number: at least ¼ of the runs.

## 8. What an opponent should attack first
1. "Copying touches nothing else": does any *ordinary record* give this, or only records that look clean in counts? The pilot wave shows the difference.
2. Can the same contact really be repeated until it returns? With surroundings included this takes absurdly long: a practical, not an exact, way out.
3. The lossy contact is a collapse rule with a mark as its store of chance. The quantum part sits in (¼, ½, ¼), and no explanation of it is given. There is no partial reading under this law.
4. Bodies linked beforehand with helpers aren't covered by `wipe_turn`.
5. Six lists are minimal only for answers that are read off.

*Reproduce:* `check.sh`, log `check.log` (`worlds.py`, `worlds2.py`, `starts.py`, `pilot.py`, `pilotall.py`, `carry.py`, `First.lean`).

*Opponent:* BX (`BX/REPORT.md`, points M1 to M6 and S1 to S5). Corrected on its findings: who can carry out `undo`, where the records are, the role of an independent stock, the collapse rule named as such, forced forgetting limited to six lists, real weights and wider forms of `price` and `wipe_turn` in Lean (BX's proofs), the level of the pilot-wave count, and known precursors. Lean audit: LX (`LX/REPORT.md`, M3), the premise of exact repetition.
