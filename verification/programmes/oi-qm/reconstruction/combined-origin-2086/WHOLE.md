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
- Amplitudes are not forced. What they distinguish is.

**With errors** the bound survives only for tiny errors. For a fixed error, results from communication theory, cited from memory, give about 2^(n/2) bits.

## Unforeseeable answers need an outside

If R fair answers can't be foreseen jointly from the *start* of everything inside, the outside must supply at least R bits. A finite outside runs dry. This doesn't hold for answers whose records are undone or forgotten.

## A candidate, and where it fails

The whole consists of the amplitudes of all cells and one more number y, spread evenly; the law moves the amplitudes and leaves y alone, so it is one-to-one. Actual values are read off by cutting the interval of y according to the amplitudes. It is close to the models of Bell and Bohm.
- Inside statistics, undoing, gradual contacts and quiet starts are those of quantum theory.
- One property gives both limits on observers: *y is even, given everything held inside*. From it follow "nobody foresees more than the quantum chances" and "no usable signal". Without it, a certain signal is possible.
- **A defect found by the check.** Undoing one record changes the actual value of another, untouched and independent record for half of all y. Nobody inside can notice, but "records stay" fails for the actual values. A repair is only sketched.
- **Put in by hand:** the amplitudes, their law, the rule for the chances (contained in the evenness of y) and what counts as a record. So the candidate shows that the conditions are consistent with a one-to-one whole. It explains nothing.

## Known before

Hardy: infinitely many hidden states for one quantum bit. Montina: exponential growth. Valentini: departure from evenness gives signals. The bound on sign choices is due to Frankl and is used in communication theory by Buhrman, Cleve and Wigderson. All from memory; no novelty is claimed.
