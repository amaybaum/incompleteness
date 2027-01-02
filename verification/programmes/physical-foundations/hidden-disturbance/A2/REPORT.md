# Why do yes-or-no answers lose rules? (A2)
*After the opponent AX (`AX/REPORT.md`); all ten findings were accepted. The first theorem is AX's. Hypotheses completed after the Lean audit LX (`LX/REPORT.md`, findings 4 to 6).*

**Words.** *Contents*: everything a body carries; any set, finite or endless. *Own contents*: a body's answers depend only on its own contents and fresh chance in the device used on it. *Carried*: fixed before the contact. *Full comparison*: XX, YY, ZZ in one run. *True quarter turn*: X→Y→−X and **Z stays**; *mirrored*: the same with Z→−Z. *Partners*: two bodies whose answers to X, to Y and to Z are each tied with certainty, always equal or always opposite; renaming turns "opposite" into "equal". *Knot*: a set of rules that can't all hold. Tags as in the brief.

## Answer
1. **No single rule is excluded by yes-or-no answers, but every world with own contents loses at least one rule of the list.** I found three knots; there may be more. Showing that each rule survives somewhere doesn't add up to one world with all.
2. **One loss comes from the reduction itself.** A contact that leaves YY alone *for all contents and at every strength from zero up* can't change a yes/no answer. With real-number answers it can. Contacts that work only at counted strengths escape.
3. **The true quarter turn isn't lost: linear mechanics never had it.** Its turn q→p→−q moves the third comparison. **The ban on the odd sign does come with yes/no answers:** the constant must be the sum of two like shares, and −1 has no half. With real numbers every constant can be shared and renamed away.
4. **For tied partners it makes no difference whether answers are carried or made on the spot.** Made answers set single bodies and independent pairs free, not partners.

## 1. First knot: harmless at every strength
**Theorem `gradual`** [Lean, by AX]. A contact changes the contents of two bodies together, by continuous one-to-one maps T(P) with continuous inverse, which also depend continuously on the strength P; T(0) is no change. Each change may depend on both contents, and everything may move. Answers are of any separate kind, and the comparison with the partner's answer fixes one's own. *If* the comparison is left alone for all contents and at every strength from zero to some maximum [Lean `gradual_from_zero`, LX], *then* no carried single answer changes, unless the contents of either body lie exactly on a border between answers. *Reason:* crossing the border, one body's answer would jump for some contents and not for neighbours.
- *Cause:* separate against continuous answers, not two against many. With real numbers small shifts of the two bodies can cancel.
- *Variants without continuity* [Lean, A2]: if each body's kick depends on its own contents only and is harmless for all pairs of contents, twice the kick never changes the single answer (`half_kick`; false without "own contents only" [Lean `own_contents_needed`, LX]). Likewise for made answers with independent chances, if each body has some contents with a certain answer (`half_kick_chance`). For answers added in a group in which n times anything is 0: n equal harmless parts (`part_kick_finite`).
- *Averages:* "a pair with certain YY keeps it" is countable and already means every run.
- *Companion* [Lean `halfway`]: a label whose products depend only on q₁ − q₂ is equal at two contents if one halfway between is allowed.

**It is no knot between cancelling and free turning** [finite, AX]. World: arrows with threshold answers, all turns allowed; reading XX gives *both* bodies a half turn about X, or neither, by one coin. XX, YY, ZZ are kept in every run, Y₁ is reversed in half of them. The contact is written by hand. Likewise, reading q₁ − q₂ with one fixed kick can keep YY and always reverse Y₁.
*Open:* whether every mechanical reading needs a continuous range of harmless strengths.

| Sorting | Keeps | Drops |
|---|---|---|
| *steps* (even/odd label on whole or half-integer q, p) | cancelling in every run, exclusive singles, constant product | free turning |
| *threshold* (sign of a component) | free turning, carried answers, products fit linked bodies | constant product; cancelling for contacts of continuous strength |

On *half-integer* steps no value is its own opposite. Then q→p→−q gives a quarter turn X→Y→−X with XX and YY kick-free, but mirrored [finite]. Reciprocal bits have it too.

## 2. Second knot: carried answers
**Theorem** [Lean `carried_chance`; any probability space]. Two bodies carry answers, linked or not. Both runs start from the same spread, whichever run is chosen. A full comparison has the same constant product straight and after a true quarter turn of body 1, whichever sign it is. Then the chances that what is shown isn't the product of what was carried (wrong, kicked, or the turn failed) add up to **at least 1** over the two runs.
- *Odd sign alone:* two like, independent bodies give at least **½** [Lean `like_half`, proof]. Reached by a world with a mark of the preparation, right averages for all 36 pairs of preparations [finite].
- *Turns without errors*, for a body whose three carried answers have a constant product, reverse an even number of answers [Lean `even_reversals`]: 12 of the 24 turns of a cube, no quarter turn [finite].
- *Any answers that can be added* [Lean `own_opposite`]: constant sum and a true quarter turn make every X answer its own opposite. Real numbers: only 0.

## 3. Third knot: partners
Body 2 is a partner of 1, body 4 of 3. Bodies 1 and 3 are compared, straight or after a true quarter turn of 1. That makes three places: 2, 4, and 1 with 3.

**Theorem** [Lean `partners_chance`; any probability space]. *Assume:* (a) **no influence in any direction between the three places:** what 2 would answer, what 4 would answer and what the contact on 1 and 3 shows don't depend on questions or acts chosen at the other places; questions and turn are chosen freely; every run counts; (b) full comparisons of 1 and 3 have the same constant product, straight and turned, whichever it is. *Then* the chances that a comparison disagrees with the partners' answers add up to **at least 1** over six tests. An average failure below 1/6 therefore excludes (a), if (b) holds.
- *Direction matters:* if only influence *from* 1 and 3 is forbidden, worlds exist that pass all six [finite, AX].
- *Not assumed:* carried answers of 1 and 3, faithful reading, cancelling kicks, gentleness, independent devices.
- *What makes all six tests certain:* tied partners; turning half of a pair; the sum rule beside both partners' answers; and a comparison having the same average inside a full comparison as alone. The last is a form of gentleness.
- *Sign without a turn:* like independent pairs, renamed alike, fail the three straight tests with total at least ½ if the sign is odd [Lean `odd_partners`, proof]. So the rules above, without the turn, force the even sign under own contents.
- *Inside:* all six tests are countable. Quantum theory passes them [finite] and violates only (a).
- *Known:* two lines of the Peres–Mermin square with far partners (Cabello 2001); "carried or made is the same for tied pairs" is the first step of Bell's argument [memory]. No novelty claimed. What is added is the use: repeatable comparisons themselves make the partners.

**No premise is superfluous**

| Dropped | World with the others | Evidence |
|---|---|---|
| true quarter turn | reciprocal bits | finite |
| constant product | eight corners; arrows with threshold | finite; proof |
| partners | arrows, answers made by the device: odd, free turning, sum rule at all contents; then \|⟨XX⟩\|+\|⟨YY⟩\|+\|⟨ZZ⟩\| ≤ 1, partners need 3 | finite, proof |
| sum rule beside partners | marked bodies | finite |
| own contents | quantum theory | finite |

## 4. Structure, suspects, kinds
Not a list. Free turning, sign and true quarter turn fall separately; but under own contents odd sign, true quarter turn, repeatable full comparison and extended sum rule are **one** obstruction seen from four sides.
- *Two-valuedness:* matters for the sign, and in knot 1 as one case of separate answers. *Way of sorting:* chooses what is dropped. *Faithful reading, settled answers, cancelling kicks, independent devices:* not the root. *Change confined to the touched bodies:* the root.
- *Made by the contact:* odd sign, free turning, ball and sum rule become free together on independent bodies, by a local law (arrows). Partners with the extended sum rule don't.
- *Five kinds of A4:* kinds 1 to 4 meet knots 2 and 3 if answers are carried; kind 5 (made) meets knot 3.
- *Control:* single-body models pass. Spinning contents v with density max(n·v, 0)/π and answer sign(v·a) average to n·a [proof; Kochen–Specker, memory].

| Origin | In the law | Hidden | Made by the contact |
|---|---|---|---|
| even sign, steps | supported: Y is defined as the product | inapplicable | excluded |
| odd sign, arrows | excluded: no value before | inapplicable | supported; its table is written in |
| odd sign, marked bodies | excluded: half the inputs are opposite | only for the tested preparations | supported; its rule is written in |

None is proposed as an explanation. Knots 1 and 2 speak of the complete description, knot 3 of counts. Nothing shows that an inhabitant can build these contacts.

## 5. Joint question: one statement in three ways?
**One core, three different bridges.** The three results share their arithmetic. Their physical premises are independent, so none replaces the others.

**Smallest common statement** [Lean `common`, `Joint.lean`; any probability space]. *Take* a family of runs, each with a required product, such that every list of settled answers breaks at least one of them. *Assume only* that all runs start from the same spread of cases. *Give* each single case any list you like. *Then* the chances that a run departs from its list or shows a wrong product add up, over the runs, to at least 1. **In plain words: if all products come out right, some answers depend on the run in which they are read.** That the family has this property is in Lean for the partners (8 runs) and for XXX, XYY, YXY, YYX; for the nine comparisons it is C2's `no_list`.

| Result | List given to a case | What would forbid a departure | So, if products are right |
|---|---|---|---|
| partners (A2) | what each place would show | no influence between places | influence crosses between places |
| `reach` (B2) | answers drawn from the chances at the start, one digit per question | chances of unasked bodies stay as they are; fresh devices | bodies not asked change |
| emptied contents (C2) | settled answers of contents that can follow every reading | a read answer comes again after all fitting readings | such contents don't exist |

*B2 as a case* [proof]: let the chance digit belong to the question instead of the device. Each run keeps its law, and a departure needs a change first. This also covers endless contents.
*Independent:*
- Change without influence on untouched bodies: B2's local world for the six comparison runs [finite, B2].
- Influence without emptying: C2's one arrow is one-to-one and passes the four tests; there a read answer doesn't always come again [Lean, C2].
- For readings one after another with fresh devices, "influence" is B2's change sorted by place [proof]. So B2 says *that* something changes, A2 *across which border*, C2 what it costs *if answers also stay repeatable*.

**For the search:** some influence must pass between the three places, in whichever direction, or a named rule goes. Repeatability then also needs readings that empty contents. Whether one law does both is open.

## What an opponent should attack first
1. `gradual` and mechanics: is there a natural reading with counted strengths?
2. B2 as a case of the common core: the step with the digits is on paper.
3. Is the common statement too weak to be useful, being a count of failures and no more?
4. Gentleness only on average, for pairs without certain YY, isn't bounded here. Novelty of `half_kick` and `gradual` wasn't searched.

*Reproduce:* `check.sh` (`models.py`, `Knots.lean`, `Joint.lean`, `Measure.lean`), `check.log`. `gradual` and the worlds marked AX: `AX/check.sh`. Probes `gradual_from_zero` and `own_contents_needed`: folder `LX`.
