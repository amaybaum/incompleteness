# AUDIT-A: does OI supply the premises put in by hand?
Line numbers: ../OI copies. "Follows" = from axioms and named hypotheses as written. calc.py, 6.5 of 110 s; sheet hashed first.
## Result
**No premise follows completely.** Parts of six do (P1, P2, P4, P5, P8, P12). Conflicts, each for the reading named: P1b (sites as cut), P3 and one count for P9 (horizon), P6 and P12 when meant for ever, P13 with a linear rule on a fixed graph. The best places are the invariant measure (P4), the cut (P2) and the symmetric wave rule (P1, pairing only). The heaviest gap is in P1: in OI's site picture, observers of a site see **both** digits of its pair.
| | Verdict | Best supply in OI | Missing sentence |
|---|---|---|---|
| P1a gates keep the pairing | **FOLLOWS** on the linear symmetric branch (A3-A5, E4, nearest neighbours) | second-order rule: cell = (last value, present value). SM 221; GR 292 "a shear layer followed by a swap layer" | none there; for state-dependent graphs: "links are symmetric and come from one function of the state" |
| P1b only one digit of a pair becomes a fact | **CONFLICTS** with sites that observers see and record at successive ticks | none found | "A fact is one digit of a pair; its partner is then changed by a digit nobody can see" |
| P2 window | cut: **FOLLOWS** (Main 298: sectors resolve one another "only across the cut"). Only one place for new facts: **EXTRA** | horizon as cut (GR 40) | "All unread digits are behind one boundary; unread digits inside count as hidden too" |
| P3 stirring between contacts | **FITS** in general, **CONFLICTS** with the slow-bath horizon | fast shift register, allowed by Main 76 | "Each boundary digit is renewed from the deep part before it is touched again" |
| P4 even spread, independent | **FOLLOWS** for the default counting measure (Main 58, 60); known outside **FITS** | invariant measure | "Conditioned on the present outside, the hidden part has the counting measure". At the horizon constraints tie inside and outside (GR 46) |
| P5 nobody sets clock or rule | rule **FOLLOWS** (one fixed bijection, A2); clock **EXTRA** | horizon area as common, growing clock (Substratum 5.4) | "A hidden counter is moved by the law and by nothing visible" |
| P6 no table twice | **FITS** for a finite time; for ever **CONFLICTS** with recurrence (finite S) | one fixed law with a counter in the state | "The counter's period exceeds the time considered" |
| P7 key never changed | **FITS** (Main 421: one-way map (v,h) -> (v+h, h) is allowed); strained at the horizon, whose coupling is two-way (Main 74, GR 46) | "bath imperturbable on laboratory timescales" (Main 78) | "Visible actions never reach the deep part" |
| P8 error-free inner work | exactness **FOLLOWS** (A2: the law makes no errors); that it does *this* calculation: **EXTRA** | A2 | "The hidden law contains this stirring" |
| P9 hidden exceeds all outside | **FITS**; clashes with one of OI's counts (below) | SM 1334: V at most a third of the sites, so hidden is at least twice visible, if every site counts alike | "The deep part holds more digits than everything visible, and drives the boundary" |
| P10 clean stock | **EXTRA** in amount | Main 740: observers only outside equilibrium, given (EM) and fast mixing | "At the start at least F digits are known" |
| P11 noise | **EXTRA** | noise can only be hidden digits crossing the cut | its rate |
| P12 | common tick **FOLLOWS** (one map; SM "update steps are simultaneous"); right start **EXTRA**; endless clean cells and outlet for ever **CONFLICT** with finite S | - | only "for times below the recurrence" |
| P13 copying and decisions | **FITS**; decisions clash with a *linear* rule on a *fixed* graph | Main 560: "policy-controlled step", controlled by the retained record; state-dependent graph (SM 3.1) | "The neighbour graph may depend on facts, and blank cells exist" |

## The points that decide
**1. P1: half is there, half is contradicted.**
- With u = last and v = present value, OI's rule is (u,v) -> (v, Av - u). It keeps the pairing sum(u v' - v u') exactly if A is symmetric (PROVED, two lines; checked on a ring of 8 and a 3x3x3 torus, q=3,5; CONTROL one-way link: fails). So pairs and gates that keep them come for free in the linear rule.
- OI's own example of a state-dependent graph (SM 3.1, ring) has symmetric links in only 1 of 64 states (ALL CASES, L=6, q=2). So its nonlinear form doesn't keep the pairing in the natural linearised sense.
- **But a visible site shows its value at every tick.** Two successive values are the whole pair. Ring of 12, 2 sites seen: their pairs known from tick 2; **every hidden pair known at tick 12** (CALCULATED exactly; CONTROL link cut: only the 2 seen). 5x5x5 torus, 8 sites seen: 124 of 250 digits, two more sites: 148; the rest is shielded by symmetry in this start and size.
- So in this class (sites as cut, linear, known law, full diary) there is no "one of two" limit. Reading leaves a kick, but its size is the reader's own value, and that is known. KICK needs a reader whose partner digit is unread.
- A linear rule also gives a weak store: Lean's `linear_store_breaks` (earlier round) needs only a few digits of memory. **A store needs the state-dependent graph, not the plain wave.**

**2. P2 is OI's best offer, with a catch.** If "outside" is fully known, every *unpredictable* digit must have crossed the cut in that tick, because the law is a function (PROVED, one line). So "new facts arise only at the cut" follows. But our records and helpers carry unread digits *outside* the store. For OI these belong to the hidden sector. Then the hidden sector has two parts, and the cut runs around every record, not only at the store.

**3. The horizon as store: three problems.**
- *Time.* On times far below tau_B (about 10^17 s) the deep part enters only at order t/tau_B, about 10^-32 for laboratory processes (GR 112-134). Stirring between two laboratory contacts then isn't available. What makes the bath "slow" (C2-slow) is what forbids stirring.
- *Place.* The 10^122 units are boundary units (Main 78), so they are the *window*. The store needs a large part *behind* it. OI leaves the size of that deep part open: "gauge", not observable at leading order (GR 142, Substratum 92). It gives no key of its own.
- *Count.* Main 218 has about 10^183 distinguishable positions inside the horizon. If each were a cell with its own digits, visible would exceed 10^122. With OI's holographic bound on the visible side it needn't. **OI must say which count is "all digits outside".** The last report compared 10^122 with 10^80 baryons only.

**4. P10.** The counting measure over everything (P4) makes a large known stock untypical, so P4 and P10 pull against each other. OI's way out is selection of observers outside equilibrium (Main 740). It is conditional, and gives existence without an amount.

## C1-C4 and a store that gives nothing back
**Compatible, but not in the same part of the hidden sector.**
- C4 wants hidden digits to carry the past into the visible future. A store in the ideal case does the opposite: the next window digit has the same law after every history. Alone it would have C4-gap 0 (with error at most of order eps): **a perfect store by itself fails C4**.
- C4 can live in the record cells: write a fact into a cell, forget it, show it later. Gap 1, while the store still hands out even digits (ALL CASES of a small example). So the hidden sector needs two parts: one that returns (records) and one that doesn't (key).
- **C4 is defined with full histories, not with bounded memory.** A finite store with a known kind of law does give back in this sense. Information that a full history of m readings has about the next digit (average over 10 random tables):

| key | m=2 | 4 | 6 | 8 | 10 | 12 | 18 |
|---|---|---|---|---|---|---|---|
| 6 bits | .04 | .21 | .65 | .87 | .96 | .99 | .99 |
| 10 bits | .00 | .01 | .05 | .22 | .62 | .89 | 1.0 |

  CONTROL fresh digits: 0. So "gives nothing back" is true for observers with less memory than the key, and false for the law as a whole. That fits OI's theorem that finite recurrence forces global memory.
- C1: a one-way store meets it (Main 421). C2-structural: a constant key meets it best of all. C2-slow and stirring pull apart (point 3). C3: met.
- **At the horizon** GR 52 leaves C4 "not presently discharged". If OI wants the horizon to return written records, the horizon can't at the same time be the store that returns nothing, unless it has two parts.

## Which single premise would buy the most?
**"Behind the boundary there is a deep part with more digits than everything outside. It renews each boundary digit between two contacts by the state-dependent law, and nothing visible changes it."**
- It gives P3, P7 and P9, the hidden counter of P5 and P6 if its period is long, and the missing half of P2 for the store. It is allowed by C1 (one-way coupling) but gives up "slow bath" and two-way coupling *for this part*.
- It does **not** give P1b, P10, P11, or proof that such a law is simple. Without P1b there is no limit at all, so **P1b is the premise that is indispensable; the deep part is the one that buys most.**

## Limits
Read: the named sections, not all four papers. Conflicts hold for the readings named (sites as cut, slow bath, unit counts), not for OI as a whole. By hand: cell = (last, present value); linearised test for the state-dependent rule. First output of calc.py counted pairs from before the first look and torus 4x4x4 (too symmetric); both replaced.
