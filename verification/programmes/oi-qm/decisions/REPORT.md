# Decisions cost the limit

Report on the round about decisions and the limit, 29 December 2026. Research draft, no change to manuscripts or premises.

## In brief

**The question:** can one law for all cells give lasting facts and decisions, and still keep the limit on what observers can learn?

**Answer: no, for the class of laws we named beforehand.** If the world consists only of definite digits, and its contacts can be used freely on every cell, then a single contact that makes decisions possible opens every record completely. We had agreed beforehand to stop this line if that was proved.

**This is no verdict on OI.** It says nothing yet about a law that runs by itself, like OI's. There nobody can use contacts at will.

**The most interesting way out was found by two investigators independently.** A digit may decide something only if the law copies it, in the same act, onto a new cell that never comes back. Then decisions and the limit fit together. In a finite world such cells run out.

**A correction to the last round.** Under OI's own lattice law the two digits of a cell belong to two worlds that lie on top of each other and never influence each other. For the simplest starts, last round's limit is therefore trivial: about the second world nobody ever knew anything.

| Question | Answer | How sure |
|---|---|---|
| Can OI's lattice law make lasting facts? | Yes, if one ordinary digit per cell is known at the start, ever further out the longer the facts are to last | proved by the coordinator (Lean, on a line) and by an investigator who didn't know that result |
| Is the limit under that law a real protection? | Not if all knowledge at the start concerns one of the two worlds. Then it is plain ignorance about the other | same |
| Can an observer in the lattice choose later which digit to learn? | No | paper, unchecked; the separation of the worlds is in Lean |
| Do decisions and the limit exclude each other? | Yes, in the class named beforehand, for any number of cells from two on and any prime number of values | proved on paper and followed step by step by a second participant; uses published theorems. For two-valued digits an elementary proof, checked by two others. Two important forms in Lean |
| Does it help if several copies must agree? | No. The attacker prepares the other steering cells himself and lets one hidden digit decide | Lean for two-valued digits, every number of copies and every rule that isn't constant |
| Is there an exception? | Yes: every deciding digit is copied onto a cell that never returns | two proofs on paper, checked by a third participant |
| Why can quantum mechanics have both? | A half-known quantum cell is already completely described; nothing finer exists that a contact could bring out. In the digit world something finer exists | explanation from known results, not a new theorem |

*Words used here.* A **cell** carries two digits. A **record** is a cell nobody knows. A **helper** is a cell of which one digit is known. A **fact** is a digit that can be found in two different cells. **The limit** says: never both digits of a record. A **contact** is a reversible meeting of cells. The **pairing contacts** are those in which every influence comes with a kick back, and which only add multiples of digits. A **decision** is a contact that does more, for example "add this digit only if that one is 1". A **show** makes one digit of a cell a fact; its partner is replaced by an unknown digit.

## 1. Lasting facts under OI's own law

OI's lattice law says: the next value of a site is the sum of its neighbours' values, minus its own value before (times a fixed number, remainder after division by *q*). It has no term for the site's present value. Colour the lattice like a chessboard.

**Result (Lean, for every law of this form, linear or not, on every lattice that can be coloured this way).** The digits fall into two families. One consists of the black sites at even moments and the white sites at odd moments; the other of the rest. **Neither family ever influences the other.** "Value now" and "value before" of the same site belong to different families.

What follows:

- **Lasting facts exist.** If one family is known everywhere except at the record, the record's digit spreads as a wave and can be read off in many cells. On an endless lattice at least six moving cells carry it for ever in three dimensions (paper; two on a line: Lean). On finite lattices the calculation shows it in several cells at nearly all moments, until the whole world returns to its start.
- **They need order that reaches far.** To last for a time *T*, known digits must reach out to about the distance *T*, in two and three dimensions (short argument on paper). On a line two known digits can be enough.
- **For simple starts the limit is trivial.** If nothing is known at the start about the second family outside the records, nothing is ever learned about it. This limit even survives decisions, but only because nobody knows anything about the other family. If both families were known, both digits would become facts.
- **For mixed starts it isn't.** If one region knows digits of the first family and another region digits of the second, facts of both kinds exist side by side. That no record gives away both digits then follows from the pairing, as the last round proved.
- **There is no choice.** Which digit becomes a fact is settled by the start. In quantum physics it is the experimenter who chooses the question.
- **These facts aren't recordings.** They are one unknown number carried by a known wave. Nothing registers it.

The two families can be joined. With a term for the site's own value, facts at two fixed places lasted at most three steps in our examples. On rings of odd length they lasted at most about once round. Moving carriers can last longer.

**What this means for the last round (#2111).** Its theorem stays correct: a linear world that keeps the pairing limits its own observers. But on OI's lattice a record's two digits never influence each other. So looking at one doesn't disturb the other, for observers whose starting knowledge lies in one family, and nobody chooses the question. The hopeful reading "OI's law contains a limit" must be toned down accordingly.

**For the papers.** The SM paper already uses the chessboard structure of the lattice. We found no passage saying that the two space-time families never interact. That should be examined before the chessboard is used for anything that needs contact between them. *Nothing was changed.*

## 2. A contact that only facts can steer

The idea was: a decision takes place only if several copies of a digit agree. A hidden digit has no copies, so it couldn't steer.

**Used honestly, this works.** If all steering digits are facts, decisions are correct, the limit holds, and the steering cells can be used again and again (proved on paper).

**It doesn't stop an attacker.** The law can't tell a true copy from a cell the attacker has prepared. He sets all steering cells but one to suitable known values and lets one hidden digit steer. For two-valued digits this is proved in Lean **for every steering rule that isn't constant and every number of copies**: agreement, majority, passwords. The number of decision contacts doesn't grow with the number of copies; only the number of prepared cells does, by one per copy. For other primes there is a proof on paper, checked by a second participant.

A majority rule protects as long as more than half of the steering places are out of the attacker's reach and hold the same fact. That is a premise about place, not about the law.

## 3. Decisions and the limit exclude each other

**The class, named before the work began.** Finitely many cells, at least two; each a pair of digits with a prime number of values. The state of the world is the list of these digits and nothing else. All contacts are reversible, can be used freely on all cells, and may be chosen after seeing facts. Among them are the pairing contacts and all local changes that let observers ask either question of a cell.

**Theorem (paper).** If one available contact isn't of the "add multiples of digits" kind, then every even rearrangement of all states can be reached. Among them is copying without a kick, and with it both digits of every record are read with certainty.

- The general proof uses three published theorems: Burnside (from memory), [Guralnick 1983](https://arxiv.org/html/2402.18413v2) (rests on the classification of finite simple groups) and [Ljunggren 1943](https://arxiv.org/pdf/1312.4037). We compared the last two with later papers that restate them.
- **For two-valued digits there is an elementary proof**, and it says more: a *single* use of such a contact opens a record with a chance of at least 1 in 2^*n*+1^ for *n* cells. Two participants checked it line by line. Its finite core for two cells is in Lean.
- An elementary proof also covers all contacts that leave every first digit alone and only shift the second ones, for every prime.
- **Lean proves two important forms:** the simplest three-cell decision, for every prime number of values, and the steered contact of section 2. The control is in the same file: without the extra contact no plan opens the record, even one that reacts to facts.

**What carries the theorem.** Three demands: free use on every cell, both questions, and contacts between cells. If any one is dropped, there are laws with decisions and a limit. Examples in the same order: contacts available only in a fixed form; a digit nobody can ever ask for; cells that never meet. The last two are empty tricks.

**What the theorem doesn't say.** It says nothing about how many steps the attack needs for odd primes in general. It says nothing about a fixed law that simply runs by itself, such as OI's lattice law, because nobody there can apply contacts at will. And it says nothing about quantum mechanics.

## 4. The exception: a digit decides only by giving something away for good

The builder and the adversary, working separately, found the same mechanism. It isn't quite new: the investigation in #2105 already had a law with decisions and a limit in which unknown digits leave for good.

**Result (paper, both proofs checked by a third participant).** Let the law copy every steering digit, in the same act, onto a new cell that never comes back, and let nobody be able to use the contact without this copy. Then the limit holds and decisions are possible.

- For the limit the new cells needn't be clean. A completely unknown cell will do, as long as nobody prepared it. Then nothing readable is left behind; the deciding digit has only lost its partner for good.
- *Every* steering digit must be covered. With one of two covered, records could be opened.
- If the cells come back, the limit falls. In a test of one attack with circles of up to three cells the record opened exactly when the cells had come round.
- If each copy can be caught with a certain chance, independently of the others, the protection has a finite lifetime. It grows exponentially with the number of copies per digit.

**In plain words: whatever decides something must give up its other half for good.** That is close to what physicists know as decoherence, and we claim no novelty for the idea.

**The price for OI.** Two premises are put in by hand: the cells never return, and nobody can use the contact without them. Neither is part of OI. In a finite reversible world everything returns eventually, and the number of protected decisions is limited by the supply of unused cells. There is also a tension: OI needs hidden cells that bring the past back, and these must never come back. So they would have to be different cells.

## 5. Why quantum mechanics can have both

The parallel is close. Quantum computers also have a small family of contacts that keeps the pairing, and one contact more gives practically everything. Yet the limit survives there. Why?

| | World of definite digits | Quantum mechanics |
|---|---|---|
| A cell of which one question is answered | is a mixture; behind it there are finer states | is already completely described |
| Two different complete states | are always perfectly different | can be partly alike |
| What every contact keeps | only that different stays different | how alike any two states are |
| Copying an unknown state | nothing forbids it | forbidden, since it would change how alike states are |

**So quantum mechanics can afford decisions, because there is nothing finer that a contact or a show could bring out.** In the digit world the finer states exist, and one more contact lets observers reach them.

**Can a world with definite digits imitate this?** The known example, Bohm's theory, drops two demands of our class. Only places are definite, and the answer to the other question isn't there beforehand. The state also contains a guiding wave that acts at a distance, and the limit needs a special balance at the start. OI's papers go a similar way in their own terms: they prove that finite quantum statistics can be written as a deterministic world with a hidden part, and for Bell experiments they accept hidden influence at a distance. **The cost of this route is open.** The Main paper (section 3.3) gives a least cost only for a route it doesn't take, and names open conditions for its own. We found no figure for how much the hidden part must remember or how much must travel.

**What is known about the cost.** For the smallest puzzle of this kind, nine questions on two quantum bits, [three hidden states are enough, and fewer aren't](https://arxiv.org/abs/1611.07515), as long as only questions that go together are asked in a row; for all orders of questions [more are needed](https://arxiv.org/abs/1007.3650). For *n* quantum bits and pairing contacts only, the memory must grow [roughly like *n*²](https://arxiv.org/abs/1802.07744). For all quantum contacts every method we know needs exponentially much memory *or* time. Nobody has proved that this must be so.

**A possible test, not yet usable.** If OI's hidden part has only finitely many cells and steps, large quantum computers should at some point disagree with quantum mechanics. Such arguments exist: Davies 2007, and [Palmer 2025](https://arxiv.org/abs/2510.02877), who expects a limit at 500 to 1,000 quantum bits. A rough estimate of ours lands in the same range. But it depends on several unproved assumptions, and Bell experiments come first: they force OI to give up something, and its papers choose influence at a distance. That changes the budget. **We therefore claim no prediction.**

## 6. Checks

The main results were checked by someone who hadn't produced them. **Unchecked are details of section 1:** three dimensions, finite lattices, joined families, and "no later choice". The coordinator ran all Lean files once more: no gaps, standard axioms only.

| Checked | By | Outcome |
|---|---|---|
| Two worlds | builder, Lean participant | holds; the coordinator's reading was too strong and is corrected here |
| Exclusion, general proof | adversary | every step holds |
| Exclusion, two-valued digits | adversary and Lean participant | holds; five easy steps had been left unsaid |
| Attack on agreeing copies | critic | holds; the count of cells was wrong for odd primes |
| Exception of section 4 | critic | both proofs hold; one claim about chances was wrong (section 8) |
| Quantum comparison | adversary | four corrections, included here |

Only in Lean are the statements certified by a program. Everything marked "paper" was read by participants of this round, not by an outside specialist.

## 7. Forecasts and outcome

The coordinator's forecasts were sealed before the first returns.

| Forecast | Outcome |
|---|---|
| Lasting facts: yes, for a trivial reason (two worlds) | right; found independently by the investigator |
| Exclusion in the class, for all sizes and primes (8 in 10) | right |
| Agreeing copies can be faked by whoever controls all copies, at a cost that grows with their number (7 in 10) | right about faking; the attacker needs only one hidden digit, and the number of contacts doesn't grow |
| Quantum mechanics has both because of what survives all contacts | half right: rearrangements of digits keep a likeness too, that of states of knowledge. The better explanation is in section 5 |

**Not foreseen:** the exception of section 4, found twice, and the elementary proof for two-valued digits.

## 8. What went wrong

- **The coordinator's headline of the last round was too hopeful.** That its own lattice falls into two worlds should have been noticed then.
- **The coordinator's quantum note** contained one wrong statement (exponential *memory* is needed) and drew a test from it too early.
- **The builder** claimed that catching the copies was a chance per record. In fact the attacker can practise on helpers until it works; one success then opens every record.
- **The critic's** headline "every contact that breaks the pairing ends the limit" was wrong: one that reverses it everywhere at once does no harm. The exclusion theorem isn't affected.
- The builder's first attack missed about half of the steering rules; it was repaired before the return.
- One lattice program ran into its time limit and one test was void. Both were redone, the first with smaller sizes.
- **The final reader** found eight sentences of the draft wrong or too strong. All are corrected here.

## 9. Recommendation

**Close this line.** Worlds that consist only of definite digits, with a prime number of values and contacts free to use, can't have deciding observers and a limit. That is now clear enough to stop building them.

**What we learned about OI.** The most promising place for the missing ingredient is the *hidden part*. It would have a definite job: to respond in step with every contact so that visible digits behave as quantum mechanics says. OI's papers show that this is possible in principle for finite statistics. They don't say what it costs.

**Proposed next round: what must OI's hidden part remember, and what must travel, to give quantum statistics together with decisions?**

1. **Distance first.** Two distant records, Bell's experiment. State exactly which influence OI must allow, how much must travel, and whether signalling stays impossible once observers inside the world can make decisions. The starting point is the route the Main paper itself proposes (section 3.3): links between distant places that are laid when the pair is prepared.
2. **Smallest memory.** Build the known example of nine questions as a *reversible* world with a hidden part, as OI requires. The known results of three or four states don't demand reversibility. What does it add, and where does the memory for repeated questions come from? In Lean if possible.
3. **Growth.** How does the memory grow with the number of records, without and with decision contacts? Keep apart what is proved in the literature and what is only believed.
4. **Budget.** Compare 1 to 3 with the capacity that OI's papers give the hidden part. Only then ask whether a prediction for large quantum computers follows.

**Cost:** at most 60 minutes, 900 processor seconds, six participants, in its own guiding draft, without manuscript changes. This round used about 16 minutes and 155 processor seconds.

**Stop rule.** If the answers need an influence or a memory that contradicts a stated premise of OI, the round stops and reports that. If the memory needed isn't known to grow beyond OI's budget, no prediction is claimed.

**What a "no" would mean:** OI could write down quantum statistics, but its own hidden part couldn't produce them at larger size. That would name the exact point where OI must be changed or can be tested.

This joins priorities 1, 4 and 5 of the overall status. The exception of section 4 remains as a reserve, in case the hidden part turns out to work that way.
