---
title: "Can a law repair what it protects?"
subtitle: "Repairing a protected record under a limit on extraction"
date: "29 December 2026"
---

A research draft, not for merging. Written by AI participants: a coordinator, builder, opponent, Lean prover, critic and reader. No human specialist has reviewed it.

*Lean*: checked by a proof program. *All cases*: every case of a stated finite range was computed. *Sampled*: random cases were computed. *Paper*: written proof by AI authors, read by the critic unless stated.

# 1. The answer in brief

**Yes, but at a price.** A hand-written law can repair damage at an unknown place, answer a late question exactly, and still keep anyone from reading more than half of the protected digits. We found two such laws.

1. **The price is an either-or.** If repair works through visible facts, a law of the kind studied needs one of two things to protect its records. Either the law remembers which cells belong together, or the supplies carry digits that nobody knows (*paper*). Without both, the repair itself shows the content.
2. **One of the laws runs by itself.** Places and speeds alone decide who meets whom. Any single damage to the hidden digits of a cell is repaired, unless a question follows within about 32 steps (*all cases* for one period; two further programs).
3. **For the first time in this programme, one law shows all five wanted properties together, each within limits:** reusable communication, repair of single damages, memory that lasts as long as the supplies, an observer cleared after each record, and a limit on early extraction. One observer asked 20 records in a row, and each answer chose the next question. All 30,780 answers were right (*sampled*; the critic confirmed rows of four).
4. **This isn't an explanation of nature.** Rules, starting places and supplies are arranged by hand. Damages must be rare: single, and at least 50 steps apart. Frequent faults aren't handled.
5. **Only the limit doesn't depend on the timetable.** It still has conditions of its own: digits that nobody knows, counters that never start again, and no second copy of a record.

# 2. The question

A record is a pair of hidden digits, x and p, with three values each. The law lets you read one of them, and reading takes the other out of play for good. If n such records are prepared, observers can turn at most n of the 2n digits into facts. An earlier law did this (law C in #2105), with a counter that keeps used parts silent.

But law C can't repair. If something shifts a record by an unknown amount, it's lost. A known trick from quantum error correction spreads one pair over five cells. Four combined digits then tell which cell was damaged and how, but nothing about the pair. Can a law read these four digits without opening a way around the limit?

| Word | Meaning |
|----------------|--------------------------------------------------------------------------|
| **Fact** | a visible digit; it can be copied and can decide what happens next |
| **Cell, block** | a cell has hidden digits x and p, and one visible digit for answers; five cells form a block, which holds one record |
| **Probe** | a particle that visits the cells and collects a combined digit |
| **Token** | a particle that turns a probe's digit into a fact and carries its partner digit away; it acts only while its counter stands at zero |
| **Carrier** | a particle that takes the facts to the damaged cell and repairs it |
| **One-to-one** | every state has exactly one past and one future; nothing is erased |

# 3. Why it can't be free

**The repair is a spy** (*paper; all cases for the five-cell code*). Suppose observers know the content of one block completely. They take out one of its cells and put in a foreign protected cell. For the law, this looks like damage. The repair announces the place and the amount. From the amount and the old content, the observers work out both digits of the foreign cell. The limit allows only one.

Every case for the five-cell code was computed: 32,805 with three values, 1,280 with two. The content was found each time. Lean confirms only the last step, assuming that the facts name the difference.

**The either-or** (*paper*). A law that repairs through facts and keeps the limit needs at least one of these:

| Way out | Meaning | Cost |
|--------------------|----------------------------------|----------------------------------|
| **Block identity** | known cells can't be put into three of the five places one after another | it's written into the law |
| **Ignorance** | within any three repairs the block changes by at least one digit that observers don't know | a supply of unknown digits, from the start |

If observers know L digits' worth about these supplies, they can read up to n + L digits instead of n. This bound is reached (*paper*).

**What if the repair works without showing anything?** With known supplies and without block identity this fails too, for every prime number of values (*paper; the critic's part for five and more values wasn't checked by a second person*). The proof assumes that a single cell can be asked in every direction, such as x, p, x + p.

# 4. The two laws

| | Fixed block | Unknown supply |
|----------------------|------------------------------|------------------------------|
| Idea | five cells hooked for ever; a rider collects a sum and shows it only after all five | probes and tokens, as in the list above |
| What must be unknown | the hidden digits of the block | the same, and also every token digit and every probe's partner digit |
| Used per repair, one reading | 4 riders with known digits | 4 tokens with unknown digits, 4 clean fact digits |
| Limit | *paper*; complete search in small cases | *Lean* for the contacts; *paper* for the moving law |
| Weak point | no rider may be under way at the start; one wrong counter opens the record | one known token digit gives one digit too many, the second half of a record, and nobody notices |
| Also defeated by | a second, equal preparation of the same record | the same |

A stricter version of the first law needs no ignorance beyond the protected digits themselves. But it simply treats five cells as one unread thing.

**In Lean, for the second law** (no gaps, standard axioms):

- **Limit:** whatever plan observers follow, after any history a guess of all n records is right in at most a fraction 1/q^n^ of the starts that fit. Here q is the number of values.
- **Repair:** after any number of repairs, with one arbitrary damage before each, the late answer is exactly the digit asked for. This holds for all contents and all token digits.

Both are proved for the same list of contacts, but **they aren't joined in one theorem yet**. Still by hand: that a clean block of five is an allowed start for the limit theorem, and that the moving law only makes such contacts. A draft of the first link exists; it isn't accepted by Lean. Damage *during* a repair isn't covered by Lean, only by the tests below.

# 5. The law that runs by itself

The second law was written as one step on a plane lattice: seven kinds of contact, then everybody moves. It's one-to-one (*paper*); in 120 random runs, going back restored the start exactly.

A block stands still. Streams of probes, tokens and carriers pass by. Every reading is done twice, and the law acts only if both agree. So each repair cycle of 32 steps uses 8 tokens with unknown digits and one carrier with 8 clean fact digits.

| Test | Result |
|------------------------------------------------------|------------------------------|
| All 729 contents, all 40 damages, all 32 steps of a period: 933,120 runs | **0 wrong** |
| Second program, written from the text only: 192,000 runs | **0 wrong** |
| Two damages 50 to 62 steps apart, all pairs and phases (third program) | **0 wrong** |
| The same, 49 steps apart | 29 of 51,200 wrong |
| Many damages, 40 steps apart; 20 steps apart | 58 of 216; 33 of 54 wrong |
| Supply of tokens stops | the repair fails, the limit holds |
| Used tokens come back, unlimited counter | the repair fails, the limit holds |
| Used tokens come back, counter starts again | **the limit fails**, and the repair doesn't show it |

The last line matters most: **a finite world can keep repairing while its protection is already gone.**

**Weak places** (critic, *sampled*):

- Damage from about 32 steps before a question until the last cell is read isn't repaired.
- The visible digit of a cell isn't protected. If it's changed before the question, the answer is wrong.
- A probe whose partner digit is damaged inside the block is fatal in 16 of 768 cases.
- One spent question token whose counter is set back opens the whole record.

# 6. One observer, twenty blocks

The same law, with one more rule and one more kind of particle, lets an observer ask one block after another. The particle is a messenger that takes the old facts away.

| Property | Shown | Bought or missing |
|----------------------|--------------------------------|----------------------------------|
| Reusable communication | the same observer reads 20 blocks, clean each time | a prepared line; one clean messenger and five unknown digits per question |
| Repair of faults | any single damage to hidden digits, in time before a question | the weak places above; frequent faults |
| Durable memory | exact for 45 repairs, 2,869 steps | only as long as the supply lasts |
| Observer cleared again | its old facts are carried off after every block | **not by itself:** clean parts are laid out at the start |
| Limit on extraction | for every arrangement (*paper*) | unknown supplies; counters that never start again |

In a further version the observer's fact exists in three copies. It survives one changed copy at every second block, but not at every block (*sampled, builder only*).

**The critic's fairest sentence, shortened:** compatible in one law, yes. Arising from a general start, or renewing without stored supplies, not shown.

# 7. What this means for OI

- **In laws of this kind, finite memory and everlasting protection don't go together.** In a finite one-to-one world, spent digits come back. Only a store or a counter without limit avoids this.
- **Ignorance is a resource.** A one-to-one law can't create it; it has to be there from the start. OI has a place for it, because its hidden part is unknown to observers. Whether the hidden part can supply it in the right form and for long enough is open.
- **Block identity is the alternative.** It would mean that a bound body counts as one unread thing for the law.
- Nothing here changes an assumption of OI or a sentence of the manuscripts. All these laws are local and stay within Bell's limit. No quantum law was used or derived.

# 8. What the criticism changed

| First said | Now |
|------------------------------------------|------------------------------------------------------|
| Fixed block: everything except the cells may be arranged by observers | also no rider under way at the start |
| "Any number of cycles" | if damage falls between cycles. With a single reading, damage during a cycle ruined the record in 46 of 480 cases (fixed block) and 274 of 1,040 (unknown supply). Reading twice cures this for single, well separated damages |
| "A damage may come at any step" | not from about 32 steps before a question on |
| No known cell can *ever* enter a block | not into three of the five places one after another |
| Hidden repair excluded for two and three values | for every prime number of values |
| The coordinator's sealed note | its no-go and its law were right in outline; that token digits must be unknown was missing |

The critic adds: repair isn't needed to *survive* one damage. A block of seven cells survives it without any repair, if the correction is made at the late question (*all 14,336 cases*). Repair buys *endurance*.

# 9. Proposed next step: where the supplies could come from

The strongest open point is the same for all laws found so far: **they live on order and ignorance laid out at the start.**

**Question.** Can a finite hidden part, in a closed one-to-one world, hand out digits that observers can't predict, although they aren't new, and take back spent ones? And can the limit then last far longer than the hidden part is large?

- **Known so far:** a counter with k two-valued digits keeps *spent* digits silent for 2^k^ meetings (#2105). Whether *unknown* digits can be handed out for as long isn't known. Observers can also use up ignorance on purpose, by reading supplies.
- **Smallest case:** the second law joined to a finite hidden store that mixes returned tokens. Compute exactly how many repairs pass before observers can get digit n + 1.
- **Stopping rule:** if the time grows only in step with the size of the store, for every mixing rule tried *and* by proof, then a hidden part is only a stock. Stop and report this.
- **Smallest result that would change the direction:** a proof of that kind. Then block identity, meaning bound matter, would be the next candidate.
- **First ten minutes:** finish the join of the two Lean theorems.
- **Cost:** 60 minutes, at most 900 processor seconds, 6 participants, as in this round. *Forecast:* longer than in step with the size, 5 in 10. A rule that isn't written by hand, below 1 in 10.

# 10. Dissent and open points

- The critic: the first law says little more than "the forbidden is forbidden". The second says more, but is the known way of reading checks with a helper, copied into arithmetic. The most informative result is the either-or.
- How blocks come to be prepared isn't shown.
- Whether matter could play the part of the counter is open.

**Resources.** 30 of 60 minutes, 891 of 900 processor seconds, 6 participants. Budget was moved between participants within the total. The coordinator finished Lean's repair proof.
