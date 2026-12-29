# What the hidden part must remember

Report on the round about memory and influence at a distance, 29 December 2026. Research draft, no change to manuscripts or premises. Issue: #2104.

## In brief

**The question:** OI's world is reversible, finite and definite, and its visible part is supposed to show quantum statistics. What must its hidden part remember, and what must travel between distant places, if observers can also make decisions?

**Answer: measured in digits, the price in memory and travel is small against OI's capacity.** One digit per pair is enough for Bell's experiment. The memory needed grows only with the length of the experiment. Whether a law like OI's can do the work, and in what time, is open. So no prediction for large quantum computers follows.

**What is missing is reasons, not capacity.** Nothing in the premises we examined says why the value of Bell's experiment is 2.83 and not 4, or why nobody can read the shared hidden digits. Both are written in by hand.

**One new demand.** Copying a result must change something besides the note, if questions can be undone and nobody can signal. Otherwise an observer could copy an answer, undo the question, and ask the other one as well.

**The main gap.** None of our worlds yet has everything at once: links with 2.83, the limit on observers, and questions that can be undone.

| Question | Answer | How sure |
|---|---|---|
| Can a reversible, finite, definite world with links show the quantum value and no signals? | Yes: 280/99 = 2.82828, with one digit travelling per pair | explicit world, all cases calculated |
| Do signals stay impossible if observers make decisions? | Yes, if the shared hidden digits are fresh and unreadable, and each half is asked once, for good | proved on paper; in Lean for the stronger rule |
| What if observers know them completely? | Then a noise-free signal exists in at least a share (*S* − 2)/2 of the hidden states: 41 % for the quantum value | Lean |
| Do "no signals" give a limit on observers? | Yes: with *S* above 2 and no signals in any plan, nobody can read both answers of one half of a pair | Lean; known in substance |
| How much memory for *K* unpredictable results? | At least *K* hidden digits, for any definite law and fifty-fifty results | Lean |
| Does the memory needed grow exponentially? | No. A list of what was done, plus a little working space, is enough. Only the computing *time* may grow exponentially, and nobody has proved that it must | paper, checked by a second participant |
| Must copying change more than the note? | Yes, if questions can be undone, *S* is above 2 and no plan gives signals | Lean, with "undoing is exact and possible" as a premise |

*Words used here.* A **pair** is two cells that met and then parted. A **setting** is the question an observer freely chooses to ask one half. ***S*** is the value of Bell's experiment: at most 2 without influence at a distance, 2.83 in quantum mechanics, at most 4 without signals. We call a law that reaches 4 the **stronger rule**. A **signal** means: the choice made here changes the chances of what is seen there. A **link** connects two distant cells; it is laid when the pair is prepared. **Supply** means hidden digits that are evenly distributed and known to nobody.

## 1. Influence at a distance

OI's Main paper (section 3.3) admits that a definite, local world with free settings can't reach the quantum value. Its way out is a link laid when a pair is prepared. We took that at its word and built such a world: cells on a ring, reversible steps, finite states.

**What works**

- **The quantum value is reached to within 0.00015.** Without the link the value is 2.
- **One two-valued digit per pair crosses the link**, in one step, at any distance. That is all.
- **No signals**, whichever side measures first, and also if observers let their choices depend on earlier results. The condition is that each half is asked only once (section 3). This is proved on paper; the runs covered fixed settings, and eight plans per side for two pairs.
- **The order of the two measurements can't be seen**, but it does matter in the hidden part. So a world of this kind needs a real "first" that nobody can observe.
- **Pairs that never met** can be joined by a measurement in the middle, as in quantum physics. If their ends are to be measured *later*, the law must join the two links into one. That is an extra permission.

**What is written in by hand**

- **The response rule.** The same world gives 4 if one number in its table is changed. Nothing in it prefers 2.83.
- **The secrecy of the shared digits.** They must be evenly distributed, fresh for every pair, and unreadable.
- **The rule that a half can be asked only once.** Whoever could ask twice would receive signals.

**The hidden part must be able to decide.** With contacts that only add multiples of digits the value stays at 2; this agrees with earlier results in this repository. So the link needs a contact of the deciding kind. By the last round, such a contact in observers' hands destroys the limit. In one of our explicit worlds this happened: a record's digit was used as a setting, and the link opened the record. The cure of the last round helps here too: the setting is copied, in the same act, onto a cell that never returns.

## 2. "No signals" and the limit on observers belong together

**From knowledge to signals (Lean).** In a definite world with value *S*, at least a share (*S* − 2)/2 of the hidden states lets the far side's choice show up directly. Whoever knows such a state receives a digit without error. On paper: what can be received is never more than what sender and receiver *together* know about the shared digits.

**From "no signals" to a limit (Lean).** Suppose *S* is above 2 and there are no signals. Then nobody can read both answers of one half of a pair. The two errors add up to at least (*S* − 2)/4, that is 0.21 for the quantum value and 0.5 for the stronger rule. This needs no hidden digits and no lattice, only chances of visible results. The core is known (Fine; [Masanes, Acín and Gisin 2006](https://arxiv.org/abs/quant-ph/0508016)).

**Why this matters for OI.** In our last rounds the limit on observers was mostly an input. Here it *follows* from a measured value and one premise: no plan whatever gives signals. The value can be measured. The premise can only be tested plan by plan, and it is now the thing that needs a reason. The limit covers halves of pairs, not every record.

## 3. Copying must leave a mark

This is the round's most important new result. Take a world in which a copy changes nothing but the note.

1. An observer asks question 1 and copies the answer.
2. They undo the question exactly. Everything except the note is as before, because the copy changed nothing else.
3. They ask question 2.

Now they hold both answers. If *S* is above 2, section 2 shows that this gives signals. So in Lean: **if *S* is above 2, questions can be undone and no plan gives signals, then copying a result must change the world or the result itself**, at least in some states. Which of the two, isn't settled. The theorem assumes that the copy is right, that all chance lies in the start, and that the other side has finished first. The core is related to the known rule ["no information without disturbance"](https://arxiv.org/abs/1907.07043).

**Our own linked world fails here.** Asking, noting and undoing gives a signal in it (strength 0.71, and 1 for the stronger rule). Its protection works only if each half is asked once, for good. *We noticed this only in the cross-check.*

**In small worlds the pairing contact cures this.** With it, every copy kicks back, and the second answer is spoilt, as in quantum mechanics (all cases; for the nine questions of section 4 the quantum rule was written in). For our linked world with 2.83 we have no cure yet.

**The price** is bookkeeping about every record and note that could still be undone. There are two ways of doing it. A finished table grows with the square of their number. A list of all contacts, copies and undoings included, grows only in step with their number, but needs far more computing time. The budget below uses the list.

**When may the hidden part forget a note?** As soon as one copy of it will never return (paper). We know no other general case. In a finite reversible world "never" can hold only approximately or by a ban. This is the third time the same condition appears: after repair (#2108) and decisions (#2112), now for memory.

**For the Main paper:** section 4.1 treats an observer who is observed (Wigner's friend) and says that all of them have definite results. It doesn't say what happens if the result is copied and the measurement is then undone. By the above, the copy must then change something besides the note. A [published theorem](https://arxiv.org/abs/1907.05607) names a further price for definite results: together with free choices, and if quantum statistics hold even for an observer who is undone, they need influence at a distance even at the level of those observers' records. *Nothing was changed.*

## 4. How much memory?

**The smallest case.** Nine questions on two quantum bits can't all have answers fixed beforehand (Peres and Mermin). The literature gives machines with only three or four states. As far as we know (quoted from memory), they leave out two things.

- **Chance.** Those machines don't produce the half-and-half results. With the right chances for all starting states, one machine needs at least 10 states, even if fresh chance is free; 24 are enough (paper, checked by program).
- **Reversibility.** Those machines forget. A reversible world must keep what they forget, and needs blank cells for it.

**Chance is what grows.** Every unpredictable result uses up one unknown digit. For *K* such results the world needs at least *K* hidden digits at the start, for any definite law (Lean). Afterwards each used digit is a copy of an old result. It can serve again only if every trace of that result is gone.

**The Main paper** counts these digits correctly in its construction. But its general lower bound (section 3.4) sees only memory. It gives zero for a series of fair coin tosses, where the supply needed is one digit per toss. One sentence could add that. *Nothing was changed.*

**Large experiments.** Two results, both on paper and checked by another participant:

- **Memory:** the hidden part needs no more than a list of the contacts made so far, working space of about one digit per quantum bit plus one per contact, and the supply. So there can't be a proof that exponentially much memory is needed, as long as computing time isn't limited.
- **Travel:** never more than a description of the questions asked. The [known exponential bound](https://arxiv.org/abs/quant-ph/9901035) uses questions whose description is itself exponentially long.

## 5. Does it fit into OI's budget?

In digits, yes. OI's papers give the hidden part about 10^122^ of them.

| Need | Digits |
|---|---|
| One pair with the quantum value | at least 1.6, averaged over many pairs; our world uses 8.6 |
| One million contacts on 1,000 quantum bits | about 3 · 10^7^ |
| 10^80^ particles producing 10^15^ results per second each, since the beginning | about 10^113^ (unknown digits only) |
| OI's hidden part | about 3 · 10^122^ |

Blank cells aren't counted here. With the contact list, the third row rises to about 10^115^.

OI's own construction in the Main paper stores the full quantum state at every step and would burst the budget at about 200 quantum bits. That is a property of the construction, not a need. The cheaper way takes far more computing steps.

**Computing time is the open point.** All known methods for general tasks need a time that grows exponentially with the number of quantum bits. Most experts believe this can't be avoided. A proof would settle famous open problems of mathematics.

**So we claim no prediction.** What can be said is conditional. *If* some feasible quantum tasks really need 2^*n*^ steps, *if* OI's cells work with bounded speed, and *if* the task is chosen freely and late and runs for about a second, then the world must deviate from quantum mechanics somewhere at roughly 550 to 750 good quantum bits. The deviation needn't be noticeable, because most such results can't be checked. Links between distant cells weaken the condition on speed. OI itself states neither the speed nor quantum statistics for all circuits. Similar arguments by [Davies](https://arxiv.org/abs/quant-ph/0703041) and [Palmer](https://arxiv.org/abs/2510.02877) are known.

## 6. Checks

| Check | Result |
|---|---|
| Lean | three files, no gaps, standard axioms only; run a second time by the coordinator |
| Controls in Lean | each bound is reached; without "no signal" the limit fails; with unnoticed copies the plan gives a signal |
| World with links | all cases of hidden digits, settings and three time orders; every run undone |
| Pairs that never met | all orders of measurement for up to four pairs. This was a list of events, not a world on a lattice |
| Nine questions | none of 4,131 question lists wrong; with one digit for all questions 540 of 729 wrong, as it should be |
| Undoing with record and note | none of 1,944 cases wrong; with unnoticed copies 576 wrong, as it should be |
| Budget | calculated twice, independently, with the same numbers |

**Premises put in by hand:** the links, the response rule with 2.83, the secrecy and freshness of the shared digits, a definite world, free settings, exact undoing, the quantum rule in the test of nine questions, each half asked once for good, and the jump over the link in one step.

## 7. Forecasts and outcome

The coordinator's forecasts were sealed before the first returns.

| Forecast | Outcome |
|---|---|
| Little travels: at most a description of what was done | right, with a correction: digits must travel in both directions if choices alternate |
| Signals are impossible exactly as long as nobody knows the shared digits | right in substance; the knowledge of the *sender* counts too |
| The hidden part must decide and be out of reach | right |
| The cost doesn't select quantum mechanics | right |
| Supply grows with the number of questions, not the complexity | right; the need for blank cells was missing |
| No prediction from memory or travel, only a conditional one from time | right |

**Not foreseen:** that copying must leave a mark, and that the limit follows from "no signals" with a number.

## 8. What went wrong

- **"Observers who decide can't signal"** was stated without the condition "each half is asked once, for good". A second participant found the gap.
- **"What an observer knows limits what they receive"** forgot the sender. If the sender knows the shared digit, the receiver needs to know nothing.
- **"The quantum value only makes opening a record rarer"** holds for one pair. With many fresh pairs the difference between 2.83 and 4 disappears.
- **A number was wrong by a factor of two** (0.10 instead of 0.21), and one bound on travel needed a condition.
- **Nobody rebuilt the published four-state machine.** We quote it from the literature.

## 9. Recommendation

**Accept this round as conditional research.** It is no verdict on OI. No change to the manuscripts now. Two sentences could be added later, after an outside check: the supply of chance in the lower bound (section 3.4), and copying in the passage on observed observers (section 4.1).

**Next round: why no signals, and why 2.83 and not 4?** These are now the two open reasons, and they belong to your priorities 1 and 4.

**First the gap: is there one small world with everything?** It needs links with 2.83, contacts that kick back, a limit on observers, and questions that can be undone, without signals in any plan. Either we find it, or we learn why it can't exist.

**A lead from the literature.** With the stronger rule in its purest form, reversible contacts [can't make a linked pair at all](https://arxiv.org/abs/0910.1840). And if a simple system looks like a ball, reversible contacts that link pairs [exist only in quantum mechanics](https://arxiv.org/abs/1111.4060); [a later result](https://arxiv.org/abs/1804.05736) treats whole circuits. These results need more: a pair is fully described by questions to its halves, and contacts can be done gradually. OI's steps are finite, so neither is given for OI. For values between 2.83 and 4 they say nothing directly.

1. **One world.** Build the smallest one with links, kicks and undoing, or prove that there is none.
2. **Visible reversibility.** Which visible contacts can be undone in OI's own setup, if every question and every copy is itself a contact?
3. **Between 2 and 4.** Which values remain possible if pairs are made, joined and copied by such contacts and no plan gives signals?
4. **No signals.** Can the secrecy of the shared digits follow from contacts that always kick back, instead of being a ban?

Lean checks whatever holds, and every step gets an opponent.

**Cost:** 60 minutes, 900 processor seconds, six participants, its own guiding draft, no manuscript changes.

**Stop rule.** If task 1 proves that no such world exists, the round ends there. If OI's reversibility doesn't reach the visible level, we say which premise would have to be added. If a value above 2.83 survives task 3, we say that these premises don't select quantum mechanics.

**A "no"** would mean: this round stays in the open draft #2115 as it is, and priorities 2 and 3 can go on without it.
