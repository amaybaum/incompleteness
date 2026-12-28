# What must a whole contain, if its inside observers see quantum bits?

First answers, on paper, checked line by line by a second author (small programs by both). By result 1 the short list of conditions leaves n quantum bits, so quantum theory can serve as the target here; the bounds don't follow from the conditions by a separate road.

Here *the whole* is anything on which later answers may depend: cells, records, surroundings, coins. Later questions are chosen independently of it.

## It must remember exponentially much

**Statement.** If every test is exact and every test is possible after every preparation, then for a group of n cells the later answers must depend on at least about **0.19·2ⁿ bits** about how the group was prepared. This holds for any whole, finite or continuous, and without assuming that separately prepared cells are independent. Only n bits can ever be read out.

*Reason.* Take the equal-weight states whose 2ⁿ signs are chosen freely. If two of them differ in exactly half of the signs, one later test separates them with certainty. So no single hidden state may serve both. A counting argument then limits how many sign choices one hidden state can serve.

| Cells | 3 | 4 | 5 | 6 | 10 |
|---|---|---|---|---|---|
| Bits needed, at least | 3 | 4.8 | 8.2 | 14.7 | 198 |

**Consequences**
- No fixed number of bits per cell is enough. Cells with two bits each fail at six cells at the latest, whatever their law. This excludes the lattice of bit cells as a *complete* account, independently of Bell's argument.
- What has to be kept is a memory of the past: up to logarithms, the content grows with the number of contacts that prepared the group. A one-to-one whole always keeps its past; here the answers must depend on it.
- Amplitudes aren't forced by this argument. What they distinguish is.

**With errors** the bound survives only for tiny errors. For a fixed error, results from communication theory, cited from memory, give about 2^(n/2) bits.

## Unforeseeable answers need an outside

If R fair answers can't be foreseen jointly from the *start* of everything inside, the outside must supply at least R bits. A finite outside runs dry. This doesn't hold for answers whose records are undone or forgotten.

## A whole that works, with the amplitudes put in

(paper, 2; exact and independent small programs by both.) There is a one-to-one law on three things: the amplitudes of all cells, the actual values of the records that exist now, and one number w between 0 and 1.

- **Making a record** folds w into two parts: if w lies below the quantum chance of "yes" (given all present records), the value is "yes", and w is stretched to fill the interval again; likewise for "no".
- **Undoing a record** does the reverse, in the opposite order.
- **Every other record stays as it is.**

| Property | Holds? |
|---|---|
| The law is one-to-one | yes, on states whose record values have positive chance |
| Kept records never change | yes; 250 random sequences on four cells, 716 undoings, no change |
| Records present at one time have the quantum chances, whatever was undone before | yes |
| Undoing, gradual contacts and quiet starts, as seen inside | yes |
| Nobody inside foresees more than the quantum chance | yes, from one conserved property: w is even, given everything held inside |
| No usable signal | yes, from the same property and the quantum chances put in |
| Undoing leaves no trace in the whole | **no**: w remembers. That is the price demanded in `FACTS.md` |

So facts, undoing and the statistics of the main theorem are consistent in a one-to-one whole. **It explains nothing about them.** Put in by hand: the amplitudes and their law, the chances, the evenness of w, one order of events, and what counts as a record.

**What counts as a record?** One rule needs no choice by hand: *an uncertain value held by at least three cells*. Three holders fix the question; two don't. But the rule is an idealisation. It needs perfect agreement; in a gradual contact the fact would exist at one instant only, and almost no state has one. A single recorder isn't enough for it.

An earlier version left the number untouched and read all values off the amplitudes. There, undoing one record flipped another, untouched one for half of all numbers.

## Can the hidden state be quiet?

(paper, 2.) Condition 1 can be read as a statement about the whole: *a complete state leaves nothing to find out: whatever else the whole keeps about such a group, nothing else carries a trace of it that could ever show.* Up to what can ever show, this is the same as "a fully known group has no memory". So it is another wording, not a reason.

- It also gives: nobody foresees an answer better than the visible state allows.
- It doesn't give "a cell is never half known", nor "no usable signal", nor the quantum chances. It is one half of what is called quantum equilibrium in the theory of Bohm.
- It can't hold for *all* states of a cell, half-known ones included: with three questions at 60° steps this contradicts the chances, if answers depend only on the cell. The whole must remember how a half-known cell was mixed.
- **A one-to-one law can keep this quiet but not create it.** What is missing, measured in bits, stays the same as long as no record is read into the visible state. An outside of L even bits, independent of the inside, can remove at most L. So quiet is there from the start, comes from outside, or hidden knowledge has become open knowledge.

## Must the whole contain the amplitudes?

(paper, 2; the theorem is known: Pusey, Barrett and Rudolph 2012, from memory.) **Yes, if separately prepared cells have independent hidden states.** Then the hidden state of a cell fixes its complete visible state, and the same holds for groups. Other variables may be used, but they tell the amplitudes apart, up to the common phase (shown for any countable list of states). With a test error ε, two states at an angle α may share hidden states with a weight of at most (4ε)^(1/2k), where 2k is the number of cells tested together: 2 for 90°, 6 for 60°, 182 for 10°.

So *a whole without amplitudes must give up that independence.* With exact tests, a common past isn't enough by itself. The ways out are stronger: choices tied to the past, an influence of a distant choice on a hidden state, a joint hidden part that depends on both preparations, or answers that depend on something outside the cells, such as the preparer's notebook. The core idea of OI excludes none of them. The framework's full list assumes such independence only for the settings of a Bell test (Main §4.5, item xiv); it doesn't assume that separately prepared cells are independent. Condition 1, as observers see it, doesn't give independence.

## Known before

Hardy: infinitely many hidden states for one quantum bit. Montina: exponential growth. Valentini: departure from evenness gives signals. The bound on sign choices is due to Frankl and is used in communication theory by Buhrman, Cleve and Wigderson. Actual values with jumps: Bell. Threefold agreement: Elby and Bub. A hidden state can't be the same for equal mixtures: Spekkens. All from memory; no novelty is claimed.
