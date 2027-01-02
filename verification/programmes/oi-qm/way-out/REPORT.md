# Clean memory in, used cells out

*Report on the way-out round, 29 December 2026. Research draft, no change to manuscripts or premises.*

## In brief

**Your question:** can the environment keep supplying clean memory while preventing observers from accumulating enough information to defeat the limit?

**Answer: a finite world can be built on paper in which protection lasts exponentially long, but repair can't last for ever.** The construction puts in a hidden store, a clock and a rule by hand. So far OI doesn't supply them. The decisive quantity is a single budget. What observers can't predict must be larger than everything they can store. Clean digits are the one resource that is really used up.

| Question | Answer | How sure |
|---|---|---|
| Can used cells leave reach for good? | Not in a finite world. There the way out lasts at most a time proportional to the world's volume. In an endless world only if nothing stands ahead of them | proved on paper by two investigators, independently |
| Can a mark replace the way out? | No. Every reversible rule with finitely many states per place can open a marked cell again | proved; all 39,764 marking rules on up to four states checked |
| Can a finite world do without a way out? | Yes, if new facts arise only at the store's window. Used digits then go back into the store, and nothing is left to catch | Lean for the limit; small tests |
| How much more must be hidden than observers can store? | **About as much, plus small terms. Enough, and also necessary.** The earlier factor 3 was a weakness of the proof | "enough" proved in Lean; "necessary" on paper, checked by the critic, its counting step in Lean |
| Can the store hold against observers who store *more* than is hidden? | Only with a stream of fresh digits nobody can predict. In a deterministic world that stream is itself a hidden store, about as large as observers' memory | quoted theorem plus attacks |
| A simple store? | A short explicit rule with a proof exists, but it needs about 30 times more hidden digits in our example, a perfect clock and error-free inner work. A natural local one wasn't found | proved in Lean; earlier paper proof checked by the adversary |
| A local law in three dimensions? | A conditional argument up to a large but finite size. Gaps remain for unlimited size | on paper; the critic's objections were answered, the answer wasn't checked again; the published proofs are quoted, not checked |
| Lean | Good stirring exists, and a ratio of about 1 is enough. Example: 1,029 bits outside the key, a key of 1,119 bits, a million steps, and a chance of at most 1/2 + 1/128 of learning both digits of a record. An explicit store without tables is proved too. That ratio 1 is also necessary is proved on paper; Lean has its counting step | standard axioms, re-run by the coordinator |

*Words used here.* A **record** is a pair of digits. A **fact** is a digit that anybody can copy. **The limit** says: of the two digits of a record, at most one can become a fact. A **contact** is a meeting of two cells that changes both. A **helper** is a cell sent to a record to read or repair it. A **store** is a hidden part that observers can touch only at one place, its **window**. A **key** is the part of the store that nothing ever changes. **Stirring** is the change of the store between two contacts. **Clean** digits have values fixed beforehand. A **plan** is everything observers do, including notes, copies and erasing. **Ratio** means hidden digits divided by all digits observers can hold.

## 1. Can used cells leave for good?

Two investigators worked on this without seeing each other's work: one built laws, the other attacked them. They came to the same answer.

- **A cell that flies away at the greatest speed can't be caught from behind** (proved). It can be caught by anything already ahead of it: a mirror, an outpost, a slow messenger sent earlier, or a stream of incoming cells that crosses its path.
- **What keeps it away is a premise about the outside**, not about the law. Nothing may stand ahead of it, and observers must never get ahead.
- **A mark can't replace motion** (proved). In a reversible rule with finitely many states per place, every rule that marks a cell as used also contains a contact that unmarks it. A small counter only suffices while a cell crosses the observers' region.
- **In a finite world everything returns** (proved). The way out lasts at most about (digits outside) ÷ (unknown digits sent out per step), in proportion to the world's volume, whatever the law. In a ring of 100 places the waste was back after 96 steps.
- **Observers who spread in an endless world** can hold more and more: two mirrors keep cells going round. The guaranteed time then grows only in proportion to the hidden digits, no longer exponentially. In a finite world this is no extra danger if everything outside the store is counted from the start (section 3).

*By the stop rule of the plan, the search for a permanent way out ends here.* In OI's finite world it is impossible. In an endless world it is a premise of its own.

## 2. Waste that comes back but is worthless

The coordinator proposed another route: let waste return, but make it worthless first. There are two ways to do it, and they are worth very different amounts.

**Way 1: a mask.** Before a used helper leaves, it passes the store once more and takes up a further hidden sum of store digits. Each returning helper is then one sample of a known hard problem instead of a key to the record. This is proved if nobody touches the helper before it is masked, and if the public coefficients are fresh and can't be read beforehand. It was simulated with 12 hidden bits. The critic showed the limit of this idea: returned helpers that stay within reach can be read again and count as memory. **In a finite world the mask buys more uses, but only a limited number.** It doesn't replace the way out.

**Way 2: every reading goes through the store.** Here a helper is read only at the store's window. Its hidden digit then changes places with the window digit, and the next stirring step mixes it in. No used cell is left that anybody could catch. The helper comes back ready for use, with a fresh hidden digit. The clean place where the result is written is used up.

- **Checked:** no fault in all 256 starting states of a small example. In 3,000 random hostile plans both digits came out 0 times when the window behaved ideally. They came out 2,768 times when cells could also be read against something outside the store, and 2,530 times without stirring.
- **So the price is one more premise:** new facts arise only at the store's window. If a cell can be read anywhere else, the used cell remains in reach and the limit fails.

This is the best finite-world construction we have **for the limit**. It needs no way out, no empty outside and no confined observers, because everything outside the store already counts as observers' memory. It doesn't protect records from damage, and repair ends with the clean stock (section 8).

## 3. The budget: how much must be hidden?

**Result.** Hidden digits must exceed what observers can hold by only a small extra amount, which grows with the logarithm of the time (Theorem D). It covers every plan that touches the store only at its window, once per step, with stirring in between. Erasing, notes, plans that change with what is seen, and cooperation are all included. The proof shows that suitable tables exist, one for each step, all different. For cooperating observers the proof counts the **sum** of their memories.

| Bits outside the store | Hidden bits needed for 10<sup>3</sup> steps | 10<sup>6</sup> steps | 10<sup>9</sup> steps |
|---|---|---|---|
| 20 | 69 | 98 | 128 |
| 40 | 90 | 119 | 149 |
| 80 | 131 | 160 | 190 |

*Two-valued digits, error at most 1 %. Each factor of 1,000 in time costs about 30 bits.*

- **Lean** proves the theorem in full with slightly worse constants. Its example: 1,029 bits outside, a key of 1,119 bits, a million steps, and a chance of at most 1/2 + 1/128 of naming both digits of a record.
- **What changed since the last round.** The factor 3 came from the proof. A sharper estimate gives 2. Keeping a key that nothing changes gives 1.
- **The border is sharp.** Take a closed store whose law is known, and observers who hold about *N* + 7 digits, control the window alone, feed it known digits and can compute without limit. They open a chosen record almost surely after a time of order *N*. The reason: they note which starting states are still possible and forecast the window. Each wrong forecast at least halves the possibilities, so a store of *N* bits allows at most *N* wrong forecasts, ever (this counting step is proved in Lean). So no closed store with a known law can do better than ratio 1.
- **Distance between observers isn't a protection one can count on.** Travel time makes contacts rarer, but it doesn't weaken observers whose diaries are full. Whether it gives a small extra protection is open.

**Corrections found in checking.** No stirring table may be used twice: a repeated table was broken with a handful of digits. The clock must be out of observers' reach. For several records at once, Lean's statement speaks about naming all of them; for each single record the same tables give a chance of at most 1/*q* + error, where *q* is the number of values of a digit (checked on paper).

## 4. Observers who store more than is hidden

A quoted theorem of Raz (2016) at first seemed to allow far more: *N* hidden bits against observers with up to about *N*²/25 bits, if every contact uses fresh public digits nobody could predict.

**Our own adversary and critic showed that this moves the problem instead of solving it.** The fresh digits must come from somewhere. In a deterministic finite world they come from a second hidden store. An observer who can remember about as many digits as *that* store holds can predict the rest and then needs only one running digit. **So the total hidden amount must again be about as large as observers' memory.** Only an endless supply of unpredictable digits would give more, and that would be a further premise.

## 5. A simple store?

**Simple in its rule: yes. Simple and local in its physics: not yet.**

The adversary pointed to a classical construction by Nisan (1992). The coordinator turned it into a store and wrote out the proof; the adversary checked it line by line and found it right. **Lean then proved the full statement** by a shorter route with better constants, joined with the contact law, and the coordinator re-ran the proof.

- **The rule:** the key consists of one hidden number and a short list of hidden multipliers and shifts. At each step the window takes up the next digit of a sequence computed from them. The key never changes. There is no giant random table.
- **The guarantee** covers every plan of observers with a fixed amount of memory, even if they know the whole rule.
- **Tested** on all 1,048,576 keys of a tiny case: 12 random plans for each size, with up to eight states, gain at most .007. With the multipliers known, all later digits can be foretold (control).

| | Random tables (section 3) | Explicit store |
|---|---|---|
| Hidden bits for 40 outside, 10<sup>6</sup> steps | 119 | about 3,540 (constants by hand from the Lean theorem) |
| Longest life | exponential in the hidden digits | for a fixed observer memory longer than any power of the hidden digits, but not exponential. It ends at once when the clock has run through |
| Ratio needed | about 1 | about 4 × log<sub>2</sub>(number of steps), so it grows with the time wanted |
| Rule | exists, but needs a table far too big to write down | a few multiplications and a clock |

**What it still needs:** a clock that never errs and that nobody can turn back (stepping back once gives away a digit with certainty); a key without faults; error-free calculation inside the store, about 1,700 elementary steps per tick in the example. So it isn't yet a natural local law.

**Why we can't expect a proof of the best case.** A proof that a simple, explicit store works at ratio near 1 for exponential time would also settle a well-known open question of computer science (whether random choices ever save memory). The adversary traced this link; its literature part is from memory. It means that such a proof is out of reach today. It doesn't mean that such stores don't exist.

## 6. Three dimensions

The last round needed a timetable delivered with every incoming cell. **That isn't needed any more.** Each place can keep its own coordinates and clock as facts, compare them with two neighbours and take the majority. Every decision then rests on facts, so the limit isn't touched.

| Version | What stands | What is missing |
|---|---|---|
| **A.** Each place stores its full coordinates | A complete conditional argument. One law, the same everywhere, keeps two protected pairs up to a size of about exp(constant/fault rate) | The largest premise concerns the published threshold proof: it must hold for each fixed set of faults, not only on average. The parts we read suggest it. Also unchecked: the transfer to our order of contacts and the look-up time inside a step |
| **B.** Cells of constant size, unlimited size of the memory | An outline | Three named gaps. The largest: higher levels must tell all places below which step is due, and nobody has written that channel |

- **Faults may strike in all stored facts**, including each place's clock reading, coordinates and instructions, but not the common tick itself. The limit holds at any fault rate and against full diaries, as long as no fault brings a used cell back and no decision rests on an unread digit. (This law has no store. The stores of sections 3 and 5 do need a perfect clock.)
- **The published theorem can't simply be quoted.** Wrong instructions come in clusters and break its assumption (proved). A new lemma shows that clusters do no harm if large ones cost enough faults. The critic checked its main estimate and found one wrong reason, which was repaired. Nobody has yet checked the new wording.
- **Simulation** of a simpler stand-in, not of the full code: at fault rate .01 the larger size loses 3.1 in 100,000 per period, the smaller 33 in 100,000 (the first figure rests on a single loss). At .03 they are about equal, at .06 the larger is worse.
- **Cost:** at least about 74 clean digits per place and step for 81 × 81 places. Many of them could perhaps be cleaned again; that is a guess.
- **Still put in by hand:** a common tick, a correct start, an endless supply of clean cells, and used cells that never come back. **By section 1 the last two can't be met for ever in a finite world.**

## 7. The receiver of #2098

Points 1 and 5 were tied together by the stop rule, so no joint construction was built. On paper the receiver can serve as a wire that delivers cells to the window. It doesn't supply hidden or clean digits and doesn't extend the lifetime. This wasn't tested.

## 8. The two budgets together

- **Protection** lasts for a time exponential in (hidden digits − digits outside), for the store of section 3. For the explicit store it is shorter.
- **Repair** needs clean digits, and the store never produces any (proved for the ideal store; it hands out unknown digits, never known ones). With a stock of *F* clean digits and *h* digits of noise per step, repair ends after at most *F/h* steps.
- The stock lies outside the store and counts there. So at most about half of a finite world can be clean stock, and **repair lasts at most for a time proportional to the size of the world, while protection can last exponentially long.**
- **The limit is not the same as an intact record.** The limit says nobody learns too much. It doesn't stop a hostile observer from spoiling a record or wasting clean digits. That needs separate access rules.

## 9. What this means for OI

**The answer to your priority question has two halves.** Protection: yes, there are finite model worlds that keep observers from learning enough, for exponentially long, without any outlet. (This is a proof of existence. The stirring rule counts as part of the law, not as content of the world.) Supply: no. Such a world can't deliver clean memory for ever. It can only use up a stock that was there at the start.

OI's papers already use a hidden part large enough to hold the past (condition C3) and, at the horizon, far larger than everything visible. The present budget asks for something similar but stronger, and the difference matters:

- C3 asks for **room**. The budget also asks that observers **can't predict** what is in it.
- It asks that they reach it only at a window, that its rule never repeats a table, and that new facts arise only there.
- Repair asks for a **large stock of order at the start**. That is a premise about the beginning of the world, similar to the low entropy assumed in cosmology. OI doesn't supply it.

**In size alone there would be ample room.** The Main paper estimates about 10<sup>122</sup> hidden units at the horizon against about 10<sup>80</sup> baryons. If observers held 10<sup>80</sup> bits, even the wasteful explicit store of section 5 would need fewer than 10<sup>84</sup> hidden bits for as many steps as the universe is old in Planck times. This compares sizes only, and observers' memory could be larger than one bit per baryon. It doesn't show that the horizon has a window, an unread key or a safe clock.

None of this derives quantum mechanics, and nothing here changes a premise or a manuscript.

**Put in by hand, in full:** the contact law; the window as the only place where facts arise; one contact per step, with stirring in between; a store that starts evenly distributed and independent of the rest; a clock and a rule for the tables out of reach, counted as law and not as content of the world; no table used twice; a key that nothing changes, not even a fault; error-free calculation inside the store; an outside in a known state apart from the records and the helpers' hidden digits; the clean stock; the kind of noise. *For section 6 also:* a common tick, a correct start, endless clean cells and an outlet.

## 10. Forecasts and failures

| Forecast sealed at the start | Chance given | Outcome |
|---|---|---|
| Way out exists for confined observers | 8 in 10 | right, under premises about the outside |
| No way out against observers who spread | 9 in 10 | right |
| Simple store with fresh digits survives criticism | 6 in 10 | **wrong as a solution**: it needs a second store of about observers' size |
| The needed ratio lies between 1/3 and 1 without a stream | none given | settled at 1, the upper end |
| Conditional theorem in three dimensions | 5 in 10 | half: complete argument only up to a finite size |

**What failed or was corrected:** the first test program of the fresh-digit store gave a wrong control value (0.616 instead of 1), which was a counting error and was fixed. The statement that a mask replaces the way out was withdrawn after criticism. My first argument that ratio 1 is necessary contained a wrong attack; the critic replaced it. Three smaller forecasts by investigators also failed: a first motion test, the exact share of opened records under the mask (off by a factor of 2), and the loss rates of a control without correction.

**Used:** about 25 of 60 minutes and 344 of 900 processor seconds, six participants: a coordinator, two builders, an adversary, a critic and a Lean investigator. All investigators are AI. No human specialist has checked this.

## 11. Recommendation

**Accept this round as conditional research, and turn from building to origin.** The memory budget for the limit is now known, with a sharp border. Still not built: a simple local store, and one law that joins store, repair and three dimensions. The next question should be whether OI supplies any of the premises in section 9.

| Next round | Content |
|---|---|
| Task 1, first | Go through the list in section 9 against OI's own conditions and its horizon picture. For each item: follows from OI, compatible, in conflict, or an extra premise. In particular: can the hidden part be reached only at a window, and can observers predict its rule? |
| Task 2 | Where does the contact law come from? Find all reversible contact laws on small cells that allow reliable, repeatable reading and keep a limit. Is the pairing of digits forced, or one choice among many? |
| Task 3 | Explicit store with a faulty clock and a faulty key, joined with repair in one statement with one lifetime |
| Task 4 | Lean: the attack at ratio 1 in full, so that both sides of the border are proved |
| Limits | 60 minutes, 900 processor seconds, six participants, own guiding draft, no manuscript change |
| Chances (my estimate) | task 1: 9 in 10 for a clear table, 3 in 10 that the window follows from OI; task 2: 5 in 10 for a complete list on small cells, 3 in 10 that pairing is forced; task 3: 4 in 10 |
| Stop | If task 1 finds an item that contradicts OI, the round stops there and reports it as the main result |

**If the answer is no,** that is, if neither the window nor the contact law follows from OI, then this line shows only that such a world is *possible*. The items would have to become open premises, or the line should end.

**Later, with your separate approval:** outside experts for the threshold theorem used in section 6 and for any claim of novelty. No manuscript should change yet.
