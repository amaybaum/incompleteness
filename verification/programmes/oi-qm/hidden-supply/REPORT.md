# Can protection outlast its hidden supply?

Report on the hidden-supply round, 29 December 2026. WIP / UNVERIFIED research draft, no change to manuscripts or premises. Investigators and critic are AI participants.

## In brief

**Yes, under stated conditions, but the scarce supply isn't hidden information. It's order.**

| Your question | Answer | How sure |
|---|---|---|
| Is hidden information used up by observation? | Yes, in step with it, if observers keep all their notes: N hidden digits last for about N useful readings | proved; core in Lean |
| Can it be used again while it stays out of reach? | **Yes,** if everything outside the store holds much less than the store and the store is well stirred: the limit then lasts for a time exponential in N | proved on paper, checked by two others; the store isn't yet a simple rule |
| Can it be renewed? | Yes, by a stream of digits that are exactly random and unknown to everybody: then the limit holds without end, if every used cell stays closed or out of reach for ever | proved; stream and lock are assumed |
| What does repair itself cost? | Clean digits: at least 3.4 per repair in our five-cell code (we use 4). No hidden digits, unless observers keep all notes. **Hidden digits can never replace clean ones** | Lean |
| Do repairs last? | In a closed world, only in proportion to the clean stock. In a cool stream with unknown digits, life grew with the size of the device: four dimensions of space plus an outlet, sizes 3 to 6, very low noise, a perfect clock. **For three dimensions we have only plans** | first part Lean; second part small simulations, no proof |

**Words used here**

- *Limit:* at most n of the 2n digits of n records can become known.
- *Hidden digit:* nobody knows its value. *Clean digit:* its value is fixed beforehand. *Cool* supply: mostly clean.
- *Store:* a hidden part with N digits; observers can touch only one place of it. *Stirred:* all its digits are mixed between two contacts. *Linear:* mixed only by sums and multiples.
- *q:* how many values a digit has. *Contact:* one allowed meeting of particles. *Token:* a particle that carries a digit out so that it can be read.
- *Outlet:* a way out for used cells, without return.

## 1. What was known before

You were right to ask for the comparison. [Gonda, Fankhauser and De les Coves](https://arxiv.org/abs/2608.25800) proved the half limit first, in the same kind of world, and they also showed that it falls when observers start with full knowledge of their tools. Codes that repair in such worlds [are known too](https://arxiv.org/abs/1608.09012). Protection by observers' small memory is [a principle of cryptography](https://www.doi.org/10.1007/S00145-003-0309-Y).

They treat neither repair nor lifetimes. What may be new is the combination: one reversible law that repairs by itself, keeps the limit against observers who copy freely and choose freely, and uses its hidden digits again. We read or searched the main papers. This wasn't a complete search.

## 2. How long the limit lasts

| Observers | Lifetime of the limit | Basis |
|---|---|---|
| only repair and ask | without end, even with one hidden digit. The *repairs* go on only while clean digits arrive | proved on paper, no wrong answer in the tests |
| keep all notes, any store | linear in N, counted in useful readings (readings with only slight doubt can go on longer) | proved; core in Lean |
| small memory, *linear* store | linear: at most N+2 contacts open a helper's second digit | Lean |
| small memory, well-stirred non-linear store | exponential: about q<sup>(N−3R)/3</sup> steps, R = all digits outside the store | proved on paper |
| the same, with endless clean digits to flush the store | still exponential: about q<sup>(N−3R)/5</sup> | proved on paper by the critic, checked by the coordinator |
| can repeat a contact that comes round again (a counter with T values) | after 3T uses of one token both digits are facts | Lean |

*Both exponential rows hold only for the contacts of our law, and for a store stirred by a different suitable random map at every step. If observers can touch the store twice without stirring, the limit falls at once.*

- **Example:** with 40 binary digits outside, 198 hidden digits protect for a million steps with an error of at most 1%. Every 10 more digits make it ten times longer.
- **Counters without limit aren't needed.** Stirring replaces them for observers with small memory. For observers with full notes only fresh digits help.
- **Working together:** many observers count as one with the sum of their memories. Outputs that are unpredictable one by one become dependent after N+1 at the latest. That helps only those who can store about as much as the hidden part.
- **Which stores work?** Not every non-linear rule. Of three simple local ones, one broke within a few steps and one in linear time. A third wasn't broken quickly, but at the small sizes tested simply waiting breaks it, because it returns to its start early. That its life grows exponentially is a guess.
- **Cost against observers who keep all notes:** at least 3.4 hidden digits per repair, so at most about N/3.4 repairs are safe. Against small observers, and in honest use, none is used up.
- **Only the limit lasts that long, not the repair.** In a closed world the clean digits run out first.

## 3. The environment as a supply

A stream cell carries two digits. **Its unknown digit gives protection, its clean digit gives repair.** The two roles are separate:

- The clean digit needn't be perfect. The stream may be partly spoilt. With no order at all, nothing can be repaired (proved).
- The unknown digit must be *exactly* random. With a small, fixed bias, observers finally get everything (proved and seen). A stirred store can make up for a biased stream, for exponential time.
- Order and an outlet for waste are needed without end. The law doesn't create them.

**A small device.** Five cells repair themselves with one stream cell at a time. Our first version failed: 24 of 1,248 possible single faults destroyed the record. A better order of contacts and a larger look-up table made all of these single faults harmless. Two close together can still destroy the record. The record then lives for about 0.0011/e² ticks (e = damage rate per part and tick), against 1/e for an unprotected cell: 110,000 against 10,000 ticks at e = 0.0001. Above a rate of about 0.001 it doesn't help. A second participant rebuilt the device from the description and found the same. Its look-up table, its clock and the lock on used cells are assumed to be perfect.

## 4. Does life grow with the size of the device?

**Yes, for the small sizes we could simulate.** We tested a local rule that is the same everywhere, on a lattice of four dimensions: wherever a repair pattern shows a corner, the cell in that corner is shifted. It needs no memory, computer or look-up table, but a common clock that never fails and 24 fresh stream cells per site and sweep (one pass over all directions). For digits with two values, counting one of the two kinds of error; with both, life is at worst about half:

| Size L | 3 | 4 | 5 | 6 |
|---|---|---|---|---|
| life in sweeps, moderate noise with spreading errors | 421 | 1,589 | 6,115 | 23,579 |
| critic's harder test, 0.005% per contact time | 1,274 | 12,009 | 170,667 | – |
| control: critic's test at 0.01% | 56 | 52 | 42 | – |

In the first row each cell is hit once per sweep; the critic's rows have noise at every contact time. The last figures rest on few losses (38 at size 6, 15 in the critic's test at size 5). Below a threshold each step in size multiplied the life. In the critic's test the threshold is about 0.007%, or 1 in 14,000. Above it, size doesn't help. That growth goes on beyond these sizes isn't proved. The rule is known from [quantum memories](https://arxiv.org/abs/quant-ph/0110143). Our part is the transfer: for errors that are random shifts, damage and repair have exactly the same chances in our classical law (proved on paper), and there the same law keeps the half limit.

**The catch is space.** Supplies must reach every site inside and leave again, so the rule needs four dimensions *and* one more for the outlet.

**Can three dimensions do it?** The memory would lie in a plane, and the stream would flow through it along the third dimension. Two ways are open on paper. Both rest on published theorems about quantum memories, whose proofs we didn't check, and on our transfer:

1. **A timetable in the supply.** With [this rule](https://arxiv.org/abs/2412.19803) every stream cell would also carry an instruction. The law is then the same everywhere, but the pattern must be prepared exactly, for the whole lifetime. No natural environment of independent cells delivers that, and the published proof only bites at enormous sizes (about 10<sup>16</sup>).
2. **Error-free notes.** With [this newer rule](https://arxiv.org/abs/2609.11457) no timetable is needed, but each site needs a small notepad that never fails and grows slowly with the size. That leaves out faults in the observer's own notes, which belong to your question. A perfect common clock is needed too.

A [third construction](https://arxiv.org/abs/2601.20818) proves a rule that is the same everywhere and tolerates errors in all its parts. It can't be taken over directly: its higher levels use a three-cell operation on hidden digits. Our proof of the limit doesn't cover that operation, and it may open the limit. **But its authors suggest a combination themselves:** use only their error-tolerant layer of clock and notes, and let it steer the simple plane rule of point 1. In that combination readable facts take all decisions, so our limit should still apply. Nobody has worked it out. It would remove the timetable, the perfect notes and the perfect clock at once. *This is the open question that matters most now.*

## 5. The reusable receiver of #2098

We checked the study at commit `29bd5fb6` with a program written from the text alone, then ran its own programs. **Everything we checked agrees:** both output tables, the packets, the one-site version, all 289 startup errors, the conflicts. The largest search we only repeated with its own programs in this round.

- **It passes bits on but doesn't store them.** After a 0, a single tick without a new message ruins it.
- **The reset comes from outside:** the source overwrites 128 to 160 sites per message. The rule itself also forgets.
- **Damage:** one flipped site in the ready state heals in 44 of 96 places; the other 52 lead to wrong answers for some later messages.
- **Side by side with our law:** the receiver is easy to clear *because* its law forgets. Our limit holds *because* its law never forgets. Joined together they need the stream: what the receiver forgets must leave as waste.

## 6. Checked by Lean

No gaps, only the three usual axioms. New in this round:

- **the missing connection:** one law, one start, exact repair for any number of cycles (at most one damage before each cycle, none during it, fresh tokens every time), and at the same time the limit against every plan;
- N hidden digits give at most N evenly uncertain answers, if all answers are kept;
- in any linear store one of the first N+1 digits can be predicted; one contact later the helper's second digit is open;
- repairs in a closed world run out, whatever hidden store takes part;
- a contact that comes round again reads without a trace;
- the frame of the exponential theorem. *Its core, that good stirring exists, is still only on paper.*

## 7. What is put in by hand

- **The supply:** order, exactly random unknown digits and a place for waste. The law makes none of them.
- **Used cells must stay closed** or out of reach for ever. If this closing can fail, the limit wears out with time.
- **The clock.** One missed beat of a common clock can hit the whole device at once.
- **The stirred store** is a huge table of random maps with a clock. A simple local store that does the same isn't proven.
- **The start:** a prepared device. Asking questions of a device under steady noise wasn't tested.
- **The kinds of contact.** An observer who could simply copy a hidden digit would break the limit at once. That facts are readings of one kind of digit is an assumption, the same as in the work of Gonda and others.
- All proofs on paper come from AI participants of this round. No outside expert has seen them.

## 8. What this means for OI

- **Your distinction holds.** "Unknown" and "out of reach" are different things. Total uncertainty can't grow in a closed reversible world, yet observers with small memory can stay locked out for a very long time, while the hidden digits are used again and again.
- **The observer's size matters.** The decisive number is what observers can store against what is hidden. OI starts from observers who are part of the world and smaller than it, so this fits, but it isn't yet derived from OI.
- **Sustained observation needs a flow of order.** At a finite cost per unit of time repair can last long, but not for ever in a device of fixed size. The least cost can be stated. Where the order comes from, for example a cool early world, is a new open premise.
- **Not shown:** an independent observer that lives without end by itself in our three dimensions, from OI's premises.

## 9. What failed

- our first stream device: single faults destroyed it;
- two of three simple stores, broken within a few steps or in linear time;
- the opponent's first reading that protection is always linear: true only for linear stores and for observers with full notes;
- the coordinator's first wording that observers may do "anything reversible": only the contacts of our law are covered.

**Forecasts.** The coordinator's sealed note expected linear life against full notes, unlimited honest use and replaceable counters. All three came true. It missed the long life against observers with small memory.

## 10. Recommendation

**Accept this round as conditional research, and turn from hidden information to order.** One question first, because it decides the rest:

**Can one local law in three dimensions repair a record and keep the limit, when all its parts suffer faults, including clock and notes?**

| Next round | Content |
|---|---|
| Task 1, first and alone if necessary | join the error-tolerant clock and notes with the plane rule; write out every step from our contact faults to theirs; small simulation of the parts |
| Task 2 | an outlet: can used cells leave reach for good by ordinary motion, so that no perfect lock is needed? |
| Task 3 | a simple local stirred store, or a proof that none exists |
| Task 4 | Lean: the existence of good stirring, the core of the exponential theorem |
| Limits | 60 minutes, 900 processor seconds, six participants, own guiding draft, no manuscript change. This round used less than half of its processor time |
| Chances (my estimate) | task 1: 5 in 10 for a complete conditional argument, 1 in 10 for a proof without gaps; task 2: 4 in 10; task 3: 3 in 10; task 4: 6 in 10 |
| Stop task 1 | if some decision must rest on a hidden digit, or if faults in the notes can reach the hidden digits without bound |

**If the answer is no,** a prepared timetable or a flawless clock would have to become a premise. I'd then advise against building OI on this route and keep only the theorems about limit and cost.

**Later, with your separate approval:** an outside expert for the comparison with Gonda and others and for the transfer, before any claim of novelty. Bound matter stays a separate direction, as you asked. No manuscript should change yet.
