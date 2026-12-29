# What the literature already has, and what remains ours to show
Read on 29 December 2026, after the plan and before the first reports. The two investigators hadn't seen any of it when they wrote their first reports.

## The closest work: Gonda, Fankhauser, De les Coves
[The View from Within (2608.25800)](https://arxiv.org/abs/2608.25800) and [Epistemic Horizons From Deterministic Laws (2406.17581)](https://arxiv.org/abs/2406.17581). Same kind of world as ours: digit pairs (position, momentum) over the reals or mod a prime, linear pair-keeping interactions, observers as physical systems. An observer has a **manifest variable** (its record) and **ready states** (what is fixed at the start).

| Their result | Ours | Verdict |
|---|---|---|
| Thm 3.1, 3.2: records of position type and half-known or unknown ready states: exactly the compatible ("Poisson") variables can be learnt, so at most half | at most n of 2n digits become facts | **theirs first** for one linear measurement |
| Thm 3.3: fully known ready states: everything can be learnt | known supplies end the limit | **theirs first** |
| Cor. 3.4: if the record is the observer's whole state, no limit for learning about the past | our facts are readings of x only | **an assumption we share**: facts of position type. They name the possibility of copying as a reason for it; our law supplies the copying |
| Thm 3.8: repeatable measurements keep the limit even for complete records | not in our work | theirs only |
| one observer; several observers and choice of measurement are named as open | any number of observers, choices that depend on all facts | pooled position-type records are again one position-type record, so **pooling alone is a short step from theirs**; free copying of facts together with choices goes beyond their linear maps |
| three kinds of ready states | exactly n+L for L known digits | a graded version; expected from theirs, not stated there |
| no repair, damage, lifetime, counters or cost | repair, Theorem 4 (either block identity or ignorance), lifetimes | **not in their papers** |

## Repair in a world with restricted knowledge
[Disilvestro and Markham (1608.09012)](https://arxiv.org/abs/1608.09012), Theorem 7: every stabiliser code gives an error correcting protocol in Spekkens' toy model. So **a code that repairs in such a world isn't new**, and our five cells are the known five-cell code. There an outside agent applies the operations and the limit on knowledge is postulated. In ours repair is done by the law, facts can be copied, and the limit is derived for that same law.

[Hausmann, Nurgalieva, del Rio (2207.07445)](https://arxiv.org/abs/2207.07445): physical agents in the toy theory can't freely prepare states or forget. Relevant to where clean and unknown digits come from.

## Using randomness again
[Boes, Wilming, Gallego, Eisert (1804.03027)](https://arxiv.org/abs/1804.03027): one source of randomness serves any number of systems unchanged; the systems become correlated with one another; if they must stay uncorrelated, the need grows in proportion to their number. Quantum operations; for our classical laws this is a hint for a test, not a result.

## Machines without fresh supplies
- [Aharonov, Ben-Or, Impagliazzo, Nisan (quant-ph/9611028)](https://arxiv.org/abs/quant-ph/9611028): noise on every wire at every step, all inputs at the start: size must grow exponentially with depth. [Taati (2105.00725)](https://arxiv.org/abs/2105.00725): reversible cellular automata with noise forget a finite region of size n in about log n steps.
- [Ben-Or, Gottesman, Hassidim (1301.1995)](https://arxiv.org/abs/1301.1995): time about log n, polynomial or exponential, by type of noise. The exponential case works because the noise itself pushes towards a fixed state other than full disorder, so **the noise serves as the refrigerator**.
- For us: damage at a steady rate everywhere ends a closed world's repair soon. What helps is an environment with order in it, not only with unknown digits.

## Hidden digits that last because observers remember little (added after the first reports)
The memory theorem of this round (one large hidden part, stirred, with a small window; protection for a time exponential in the hidden part) repeats known ideas. These entries come from search results and abstracts, not from a full reading:
- secrecy against observers with bounded storage: [Aumann, Ding, Rabin](https://cris.huji.ac.il/en/publications/everlasting-security-in-the-bounded-storage-model/), [Dziembowski and Maurer](https://www.doi.org/10.1007/S00145-003-0309-Y), after Maurer;
- one random permutation with a visible and a hidden part, safe for about q^(hidden/2) steps: the [sponge construction](https://link.springer.com/content/pdf/10.1007/978-3-540-78967-3_11.pdf);
- learning that needs either much memory or exponential time: [Raz](https://arxiv.org/abs/1602.05161);
- whoever holds the old records reads a strongly mixing system fast: [Hayden and Preskill](https://arxiv.org/abs/0708.4025).

Clean digits per repair is the well-known bookkeeping of entropy (Landauer, Bennett; see also the refrigerator papers above).

## What we may claim
Not new: the half limit, its end by known supplies, codes in such worlds, protection by bounded memory, order as the price of repair. Possibly new, as far as this reading goes, is the combination: one reversible set-up in which a law repairs by itself, keeps the half limit against observers with free copying and free choices, and can use its hidden digits again; and Theorem 4 of #2107. Seven papers were read or searched in full text; this wasn't a full search.

## Added at the end of the round: rules that keep a memory alive

Our transfer (paper proof) says: for noise made of random shifts, a classical cell pair (x, p) under our contacts has the same chances of damage and repair as a cell of a quantum stabiliser memory. This opens the literature on local rules for such memories. We read abstracts, definitions and main theorems. We didn't check the proofs.

| Work | What it gives | What it means here |
|---|---|---|
| Dennis, Kitaev, Landahl, Preskill, [quant-ph/0110143](https://arxiv.org/abs/quant-ph/0110143) | failure falls exponentially with size below a threshold; robust local repair without outside computing in four or more dimensions; one-directional corner rules after Toom named | our four-dimensional corner rule is of this kind; not our invention |
| Breuckmann, Duivenvoorden, Michels, Terhal, [1609.00510](https://arxiv.org/abs/1609.00510) | simulated local rules in two and four dimensions, among them a version of Toom's rule | nearest numbers to ours |
| Kubica, Preskill, [1809.10145](https://arxiv.org/abs/1809.10145) | the Sweep Rule, a general form of Toom's rule for three or more dimensions, with a proved threshold | possible starting point for a proof |
| Balasubramanian, Davydova, Lake, [2412.19803](https://arxiv.org/abs/2412.19803) | local rule in the plane, exponential life under noise in all circuit parts; it isn't the same at every place and time | with the timetable carried by the stream: a uniform law in three dimensions, on conditions |
| Selub, Bhardwaj, Lake, [2609.11457](https://arxiv.org/abs/2609.11457) | rule in the plane, the same at every site and tick, proved threshold for faulty cells and signs, *noiseless* notes growing like poly(log log L) | no timetable, but perfect notes |
| Paletta, [2603.02328](https://arxiv.org/abs/2603.02328) | simple signal rule in the plane, simulated; notes noiseless | no proof; may not carry a claim |
| Dünnweber, Styliaris, Trivedi, [2601.20818](https://arxiv.org/abs/2601.20818) | one fixed rule in the plane, the same everywhere, proved threshold with noise in every operation | not transferable as it stands: higher levels run Toffoli gates on unread pairs, which neither our transfer nor our proof of the limit covers |

**Consequence.** None of the repair rules is ours. Ours are the transfer, the limit for the same law, and the bill of what has to flow in and out.

**A combination its authors name.** Dünnweber et al. write in their outlook that their self-correcting structure layer could "eliminate explicit spatial dependence and global synchronization requirements" in local rules for topological codes, and so allow fully uniform correction of the toric code in two dimensions. As far as we know, nobody has worked this out. In that combination only readable registers decide, which is what our limit needs.
