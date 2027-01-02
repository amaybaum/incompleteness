# The world of ages: nobody can take the note and get the old mark back, because served balls never become fresh again

*By NR, after an idea of BX (`../BX/LOCKS.md`, L5).*

**Answer.** With endless ages likeness is exact for every plan on an unlinked ball, any number of like balls, free looks and a memory outside the world [Lean `alike`]. It needs no names and no keys. But two supplied clauses do all the work: "marks act only between balls of age 0" and "no contact lowers an age". Together they say: what has taken a mark is never read. That is a **familiar kind of clause, an arrow of time, but not yet a reason**. It would be one if an independent law of motion carried the waste away. It isn't the quantum reason: quantum theory lets an uncopied reading be undone, this world never does. So it fails the 17/8 experiment.

**Seen from inside, this is the lossy mark world with the waste kept out of reach.** Forget the marks of all served balls: every act still has a definite result, and every plan gives the same records [Lean `same_act`, `val_same` in `../SX/AgeAll.lean`]. What remains isn't one-to-one [finite]. So "one-to-one" is a statement about the complete law only. No inhabitant can tell it from true loss, and it is no merit of this world: any lossy contact can be completed like this, given endless fresh room.

## The law
**Matter.** One kind of ball: a mark at one of six places, an age (an integer), a pointer. A stock of balls of age exactly 0 is needed; it is a resource that gets used up.
**Contact** (ball i is served by ball j along t). *If both ages are 0*, the marks change places, the one i gets is turned by half if the answer is no, and j's pointer notes the answer. *In any case* the age of j goes up by one.
**Other acts.** Turning a ball; copying a pointer cleanly onto another ball. Marks can't be looked at: a contact shows one answer, no more. Ages and pointers may be looked at freely, and anything seen may decide what comes next, whether the one who decides is made of balls or stands outside.

- *One-to-one and onto on all contents* [Lean `meet_bijective`], but only with ages below 0 included. From ages of 0 or more the law never comes back to all of them: there it is one-to-one and *not* onto.
- So the act that runs a contact backwards exists as a map. *Nobody has it*: that is a clause too.
- *No plan leads back* [Lean `never_back`]: the sum of all ages rises at every contact of two balls.

**Theorem** [Lean `alike` in `../SX/AgeAll.lean`]. Any number of balls, of any ages, marks of any kind with questions along any directions; the other balls in any state, known or equal. Two spreads of one ball's mark with the same chance for each single question give the same chances for every adaptive plan with free looks. *Assumed:* turning a mark turns questions into questions or their opposites; the unknown mark isn't linked with the rest beforehand.
*Reason:* what a reading leaves behind lies in a ball of age 1 or more, and no contact ever reads such a ball.
*Not covered:* contacts steered by another ball's hidden mark (steering by a *served* ball's mark brings the difference ¼ at once [finite, `twice.py`]); stock linked with the unknown mark beforehand; the device that *made* the mixture. Its pointer is linked with the mark, so the first answer is left aside; whoever holds it has sorted the runs.

**First test** [finite]: ¼, ¾, and repetition, with the supplied stock (¼, ½, ¼). The even mixtures are different spreads and alike. Any other stock hides as well, so the law selects no table. Each reading uses up a ball, and nothing renews the stock.

## Which clause it drops

| Theorem | Clause missing here |
|---|---|
| B2 `undo`, A1 `like_devices` | finitely many contents: no repetition returns. Like devices and silent notes *are* there |
| A2 `no_erasure_general`, `keepers` | finitely many independent numbers that can be shown |
| AX `both` | none; the plan it speaks of doesn't exist. Nobody gets both answers unspoilt |
| KR `exchange_of_parts` | finite contents. The contact *is* an exchange of marks, steered by the ages, an ordinary part. In a finite world the pointer could then learn nothing (`note_learns_nothing`). Here "countable afterwards ⇒ countable before" holds and the converse fails: the old mark was askable and no longer is |

## Ages on a dial of M
One-to-one on all contents [finite, M = 2, 3]. But now likeness ends, and it ends simply. Read along 60°, look, let the used device serve on until its age is 0 again, read *the device* along 120°.

| M | largest difference |
|---|---|
| 2, 3 (all adaptive plans, 3 balls with known marks) | 0 up to M contacts, **¼ at M + 1** [finite] |
| 4, 16, 64, 256 (this plan) | ¼ at M + 1 contacts; the same plan with one contact less: 0 [finite] |

- *How hard?* Not hard, only long. The plan is sure, needs one helper, and the age can be read off. No skill and no luck are needed.
- *No cleverer dial* [proof]. A one-to-one contact on finitely many contents brings fresh pairs back after, on average, at most (all contents)/(fresh contents) meetings. So protection for T meetings needs at least T contents for each fresh one. That is cheap for the law: 100 two-valued parts can last 10³⁰ meetings. It is never exact.
- *Endless but bounded isn't enough.* A phase, or any motion that keeps a finite volume, comes back near its start almost surely (Poincaré; the mean time is Kac's) [memory]. Exact protection needs *unbounded room*.

## Does an ordinary thing do this?
Read the age as a **place**: a belt moves each device one step on at every meeting, and only what lies at the gate can touch. Then no history is read. Things act where they are, and waste is somewhere else. A wave that runs away on an endless line, or radiation into empty space, are of this kind. A used match only looks like it: its contents are scattered, not gone.
*The weak point is the same in all of them: why can't somebody push it back?* One act that runs a contact backwards brings the difference ¼ at once [finite]. Mechanics allows such acts: mirrors, echoes, catching up with the waste. To forbid them is to forbid lowering the age. An inhabitant can be unable to overtake waste that leaves at the highest speed, and this would be a real reason. But it needs a law of motion, empty room, and no mirrors. I haven't built that.

## Further tests
- **One body, one device.** Body yes along 0°; contact along 60° with the same device; then asked along 0°. Chance of yes [finite; quantum values by rule]:

| | contact once | twice, nothing copied | twice, pointer copied between |
|---|---|---|---|
| quantum theory | 5/8 | **1** | 5/8 |
| ages | 5/8 | **5/8** | 5/8 |
| locks | 5/8 | 1 | 5/8 |

This tells ages from quantum theory without a second body. It doesn't tell locks from quantum theory; 17/8 does.
- **17/8:** ½, ½, ¼, ¼, together **1** [finite]. A used device does nothing to a second body.
- **Three bodies:** not passed. Each ball has its own contents, so S ≤ 2 and the rules for linked bodies fail (last round's theorem).

## Strict judgement

| | Locks | Ages |
|---|---|---|
| supplied | names, keys, "otherwise nothing happens" | "no contact lowers an age"; marks act only if both ages are 0 (the same kind of clause as "otherwise nothing happens"); marks can't be looked at; nobody has the backward act; endless ages; a stock of age 0 |
| shared by both | stock (¼, ½, ¼), one-body contact | the same |
| memory outside, free looks | break it | harmless |
| what it says | no later trace of this contact exists: the conclusion, written as a law | used matter is never read again: nearly the conclusion too, but it names no particular contact |

Of the two it is the more natural answer to "why can't one have both the note and the old mark". It explains *likeness* by leaving. It explains neither the chances, nor incompatibility without leaving, nor anything quantum. In quantum theory the order is reversed: return is allowed and a *note* spoils it. Here notes are free and return is forbidden. This world forbids every undoing in order to forbid undoing with the note kept; quantum theory forbids only the second. So a reversible law alone decides nothing: what counts is which reversals an inhabitant has.

*Attack first:* (1) the act that runs a contact backwards; (2) whether ages read as places stay one-to-one once motion has a law of its own; (3) bodies linked beforehand.

*Three origins:* in the law **supported**; hidden from inhabitants **supported** (the old mark exists for ever, but only for the complete law); made by the contact **excluded** for the restriction. *Kind of likeness:* consequence of the available acts. *Reproduce:* `check.sh` (`age.py`, `Age.lean`), `twice.py` (output `twice.log`), `../SX/AgeAll.lean`, `../SX/reverse.py`.

*Corrected after the criticism of SX (`../SX/AGE.md`) and the Lean audit of LX (`../LX/REPORT.md`, S4).*
