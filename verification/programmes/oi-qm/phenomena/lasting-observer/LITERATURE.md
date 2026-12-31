# Literature assessment: noise limit, entropy, reliable computation, information

Search on 31 December 2026. Read in full text: Taati 2021, Pastawski and others 2009. Read in the decisive parts: Aharonov and others 1996, Marcovici and Taati 2026, Boykin and Roychowdhury 2005, Touchette and Lloyd 1999, Cafaro and van Loock 2013. All others only as abstract or search summary, marked with *. A search of this size does not prove that something is new.

## 1. The noise limit is an established result

| Work | What it shows | Relation to our Lean theorem (#2145) |
|---|---|---|
| Aharonov, Ben-Or, Impagliazzo, Nisan, "Limitations of noisy reversible computation", 1996, arXiv quant-ph/9611028 | Lemma 1: if every wire is flipped with probability p, information shrinks per step by the factor (1−2p)². After about log n steps nothing useful is left | Same idea and the **same factor**. Our error probability d is a flip with probability d/2, so (1−2p)² = (1−d)² |
| Pastawski, Kay, Schuch, Cirac, 2009, arXiv 0904.4861 | A memory of N parts under steady noise and any reversible law without fresh parts lives at most of order log N. The bound is reached by a construction without spatial locality | Same limit for quantum systems, in continuous time |
| Taati, "Reversible cellular automata in presence of noise rapidly forget everything", 2021, arXiv 2105.00725 | Every surjective cellular automaton with noise on all cells forgets a region of diameter n in about log n ticks | Same limit for cellular automata. Noise everywhere, one fixed rule |
| Marcovici, Taati, 2026, arXiv 2605.16904 | The same for all random cellular automata with positive rates that keep a product state | Wider class |

**Consequence.** The noise theorem of #2145 must not be presented as new. Its own share is small: a formal proof, explicit constants, a finite observer with prescribed surroundings, and laws that change with time.

## 2. Export of entropy is established in principle

- Aharonov and others conclude that reliable reversible computation needs fresh blank parts all the time, not only at the start.
- Boykin and Roychowdhury, 2005, arXiv cs/0504010: "if a reversible computer has errors, there must be a supply of fresh zero bits in order to remove entropy from the computer". They give upper and lower bounds of entropy per gate for their own circuits, not for every possible one.
- Bennett 1982 *, Cafaro and van Loock 2013: each round of error correction moves the entropy of the error record to the surroundings. This is an average balance.
- Touchette and Lloyd 1999, arXiv chao-dyn/9905039: a controller lowers the entropy of a system beyond blind control by at most the information it has gathered about it.
- Bennett and Grinstein 1985 *: lasting order in noisy local systems needs irreversibility. Toom's voting rule and the machines of Gács compute reliably with noisy cells, and both are irreversible.

**Consequence.** Proposition B1 (export of entropy) is known in substance. What can be added is an exact statement for a single observer with arbitrary surroundings.

## 3. Export of information about what is kept: established theory points against it

In quantum error correction, protected information can be restored exactly when the surroundings have learnt nothing about it *(information–disturbance relation, Knill and Laflamme, Bény and Oreshkov)*. The error record can therefore be independent of the retained message. In the classical case leakage is not forbidden, but it is not forced either.

**Consequence.** Proposition B2 in its strong form (the exported information must reveal the retained data) should be expected to be false. The record of the errors themselves is a different matter.

## 4. Permanent loss

- Still, Sivak, Bell, Crooks 2012 *: memory about the past that does not help to predict costs dissipation.
- Breuer 1995 *, Wolpert 2008 *: an observer inside a system cannot tell apart all states of that system. These are statements about one moment, without errors or time.
- Two recent texts derive forced forgetting from full memories (a Barcelona thesis and a 2026 preprint) *. The thesis was not accessible. The preprint postulates its principle.

No theorem was found that derives permanent inaccessibility from sustained operation under errors.

## 5. Surface instead of volume: possibly the original part

- Pastawski and others write that entropy can only be removed through the surface while it arises in the volume. They call the argument "not fully rigorous" and leave it open.
- Taati, Proposition 7: with noise on **all** cells, the order left in a region is at most a constant times its surface. This is a step in the proof of complete forgetting. There the surroundings are noisy too, so in the end nothing remains.

- Levin (arXiv cs/0602033 *) names the need to dispose of heat as a reason why three-dimensional machines of noisy cells are not practical.
- Two further searches for a capacity limit by surface found bounds on the number of parts (Shayeghi and others, arXiv 2202.00119 *) and on the capacity of noisy memories (Kuznetsov 1973 *), but none by surface.

**Our statement** (`Area.lean`): only the observer suffers errors, and its law is reversible for given values of its neighbours. The surroundings may be free of errors, react, store everything and share correlations with the observer from the start. Even then the knowledge held inside is bounded by the surface divided by the error rate, at all later times. The technique is close to Taati's. We found neither this version nor its reading as a capacity limit for observers. Before any claim of priority a specialist should check it.

## 6. Open question to which this round contributes

Taati asks: "Can we quantify the degree of irreversibility needed to perform reliable computation at a given noise level?" The surface law and the bounds on necessary export are partial answers of this kind.
