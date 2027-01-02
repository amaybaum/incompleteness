# CRIT: objections to TEST, BUILD, NOGO and to the tests themselves
WIP / UNVERIFIED. *x* = value now, *p* = value before of one record cell. World A = the family of digits with *x*, world B = the one with *p*. "One-sided" = the known quantities outside have pairing 0 with each other (TEST: half-known). Processor time 21 s of 100. Files: a.py, b.cpp, c.py, g.py, t.py.

## Main results
1. **Additive law, real cubic lattice, every q: one procedure makes *x* a fact and *p* a fact at the same moment, with a one-sided start.** NOGO calls this unresolved. What stays excluded is only the *pair as one fact, readable in the same two regions*.
2. **A tiny ordinary world with two ordinary digits passes the repaired T5 and T6 for all starts.** So passing is not enough: the exclusion must survive more room and more blanks.
3. Under the widest class of starts quantum mechanics keeps T5. The additive and the rounded law on the large lattice lose it. That is the difference that matters.

| # | Objection | Weight | Against | Basis |
|---|---|---|---|---|
| 1 | x and p can both be facts at once, so "T6 holds" is false in the plan's wording ("no fact anywhere") | **decisive** for plan T6 and for T5 read as "x a fact and p a fact"; harmless for the pair version | plan; TEST and BUILD if quoted without their conditions | exact, section 1 |
| 2 | Repaired T5 and T6 are passed by scarcity | **decisive** for T5 as the only test | plan, TEST, BUILD 5 | ALL CASES, section 2 |
| 3 | BUILD 5 (3x1x1, "all starts") is such a scarcity case and breaks TEST's condition that two instruments may be used on separate places | serious | BUILD | section 2 |
| 4 | On the cubic lattice asking for x does not disturb p at all. T2 fails | serious | BUILD, "kick-back of the law" as origin | section 3 |
| 5 | Reciprocity there is one link used by two independent transfers | serious | BUILD 2 | section 3 |
| 6 | "The exclusion is always a ban between worlds that never touch" is false on lattices with an odd side: there x and p influence each other and the pairing proof still holds | serious | NOGO, one-sentence verdict | BUILD's ring of 5; the proof doesn't use colours |
| 7 | "Rounded law: the start doesn't protect" holds for the cell-by-cell class only. If one whole world is unknown, the pair is never a fact | small | wording in BUILD, NOGO | BUILD 3 |
| 8 | "Every size, every q" fails for side length 2, q even: every neighbour counts twice, x enters elsewhere only as 2x. For q = 2 the rule is next = before and nothing leaves the cell. Then x is no question at all | small | TEST 2 and 3, NOGO 2 | one line; side 4 or more is fine |
| 9 | NOGO 1 doesn't need reversibility if the start itself counts as a moment (the record cell has both). It needs it only for "later" moments | small | NOGO | its own erasing law at time 0 |

## 1. x and p both facts (exact)
After 2 steps each neighbour holds "before" = x + outside digits and "now" = -p + outside digits. Number six neighbours 1..6. Weights (now, before):
- X: 1 (0,-1), 2 (0,1), 3 (0,1) | 4 (-1,1), 5 (1,0), 6 (0,0). Regions {1,2,3} and {4,5,6} each give x + k.
- P: 1 (0,0), 2 (1,-1), 4 (0,1) | 3 (1,0), 5 (0,-1), 6 (0,1). Regions {1,2,4} and {3,5,6} each give -p + m.

*Proof.* In each half the X-weights add up to (0,1), so p drops out and x stays with weight 1; the P-weights add up to (1,0). Two X-sums have pairing 0, being on separate cells; so do the two P-sums. Every X-half meets every P-half with pairing -1, which is the pairing of x with -p. As the law keeps the pairing, the four outside parts k1, k2, m1, m2 have pairing 0 with each other. So "these four known, the rest uniform" is an allowed one-sided start. ∎ All numbers are integers, so it holds for every q. The outside parts were computed on the infinite cubic lattice, q = 2 to 13; for q = 3 a shorter version uses four neighbours, and one wrong weight destroys it.
**What it means.** No contradiction with the theorems: each X-region cuts each P-region, so no two separate regions give the *pair*. A quantum four-cell code does the same (TEST's R2), so this doesn't separate the additive law from quantum mechanics. **Unresolved:** the same in BUILD's narrower class, one combination known per single cell.

## 2. Passing by scarcity
*Toy.* Two ordinary digits x, p; a selector s; one blank b. Reversible law: b becomes b + x if s = 0, b + p if s = 1. All 15 possible sets of outside starts: x a fact in 2, p in 2, the pair in 0. After x is a fact, no fact tells anything on p. x and p are ordinary digits. With a second blank the pair is a fact.
*On the lattice (additive).* Allow only **one known digit** outside. x is a fact for every q: after one step cell n holds x as "before", a neighbour's "now" differs from it by one digit k. p is a fact for every odd q: after 2 steps half the sum of two neighbours' "now" is -p + k, and a combination of the other cells within distance 2 is -p + 2k (checked exactly). The pair needs two digits (NOGO 3). So T5 holds for odd q, but equally for the now-values of two far-apart cells, which don't exclude each other in any sense. For q = 2 one digit never makes p a fact this way within 2 steps.
*BUILD 5.* Recomputed independently: 81 starts, x in 12, p in 12, both in 0; correct. But 3x1x1 with q = 2 has 12 joint starts, 4x1x1 with q = 2 and 3 has 36 and at least 508, 5x1x1 with q = 2 has 148. For 3x1x1 with q = 4, 5, 6 most runs were cut: unresolved. This supports "lack of room" and doesn't prove it.
**Extra condition needed.** T5 counts only if it persists when the world is enlarged and any number of independent instruments of the allowed kinds may be added.

## 3. Disturbance and reciprocity on the cubic lattice
The law is a pair of separate laws, one for A, one for B. Compare two starts with the same B-part, one asking for x, one not: every later distribution of B is the same. p was unreadable already because B was unknown. The contact can't be switched off either; only starts can be chosen. In the quantum case the same instrument start leaves p alone without contact and blurs it with contact.
The tick over one link does carry X one way and P the other (checked by hand). But each transfer would run unchanged if the other world didn't exist. "One and the same interaction" is true of the link and false of any influence between the two questions. With an odd side both influence each other after going round; there reciprocity and conditional exclusion do meet.
The pairing does real work in one place: starts that know A-digits in some cells and B-digits in others. The additive law protects there, the rounded law doesn't.

## 4. Impossibility side, re-derived
- Pairing proof (TEST, NOGO, BUILD): correct. Needed: disjoint regions, the same two for x and p, one moment, sure answers, k independent of the record. BUILD's stronger form (region A gives x, so a separate region B tells nothing on p) is correct for every q; TEST's restriction to prime q for its T6 is therefore unnecessary.
- NOGO 1 is correct but says only: the present state of a reversible classical world contains its past. It isn't empty, since quantum mechanics passes this same test. Repair R1 (facts only) *weakens* the demand and lets ordinary worlds pass; the result "impossible in the class of any region" must stay visible beside "conditional for facts".
- Rounded joint act (BUILD, q = 2): recomputed with every unknown digit carried as a set of values. e1 and 2e1 give x, r and -e1 give p, exactly. Additive control: only x. Correct.

## 5. Quantum mechanics by the same rules
Instruments as parts of the world with definite known starts: the pair X, Z is never one fact, for any start and any size (no copying). Uniform starts give no facts there either. So no class has to be chosen. In the additive world a one-sided start is the exact counterpart of a definite quantum start; what is missing is a reason why nobody can know more.

## 6. Classes of starts nobody looked at
- **A single time slice.** All values now known, all values before unknown (or the reverse). It is one-sided and more natural than a colour-by-colour choice. But it fails as soon as somebody fixes the same site at two successive moments, and in the papers a visible site shows both values (Main 288-292). Whether it makes x or p a fact: unresolved.
- **Limited number of known digits**, suggested by finite observers. It gives T5 by scarcity only (section 2).

## What survives
Additive law: conditional exclusion of the *pair as one fact*, for every one-sided start, any size and time; premise put in by hand. Not: "after x nothing tells about p". Rounded law, cell-by-cell class, q = 2: no exclusion. Reciprocity: real as a link, not as mutual influence, on the cubic lattice. No exclusion was shown that is free of a chosen class and persists with more room. Large records under the rounded law with all starts: unresolved.
