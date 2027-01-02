# AUDIT-B (OPP N10): where the hand-made premises contradict OI
Line numbers: files in ../OI. Read in parts, not whole; "not found" isn't "not there". Counts only for the store laws of N8/N9 and the OI passages quoted.
## Verdicts first
**No contradiction with OI's two axioms was found.** Three real ones with other parts, two with defaults that OI allows one to change:
| | Clash | With what in OI | Weakest repair |
|---|---|---|---|
| 1 | long protection against **the linear wave law**: 2,000 hidden digits fall after 18 readings to one digit of memory | **structural assumption A5** (Substratum 100; Main 708, item vii) | state-dependent coupling, which OI has already (SM 102-110) |
| 2 | P3 (stirred between two contacts) against **a frozen hidden sector that gives back what was written into the same cells** | **the horizon as realization** (GR 48, 766; Main 80), not C2 in general | fast hidden dynamics (allowed, Main 76), or every cell used once |
| 3 | the same digits protected AND serving as **memory of the past that small observers can see** (C4) | **condition C4** as OI uses it (Main 80) | two hidden parts: one returns, one protects |
| 4 | endless clean cells and outlet (P12) against **the uniform measure** | **default measure** (Main 1.2, Lemma 3) | a structured start (allowed there), or a finite stock in the visible part |
| 5 | "no table twice", for ever (P6), against **a finite world with one map** | **posit A1** (Substratum 92; Main 123, 700) | claim it for a stated time only |

## 1. OI's lattice law as a store (oi.py)
Law: x_i(t+1) = sum of neighbours - x_i(t-1) mod q (SM, lemma in 4.1; coefficient 1). Torus L^d, one digit per site, N = 2 L^d hidden digits, uniform start. The observer reads ONE site each tick and knows the law.
**Attack (PROVED, linear):** some reading is a fixed combination of the earlier ones. Observers keep one running digit and a clock. T = readings before the next digit is certain:
| | d=1, q=2 | d=1, q=3 | d=2, q=3 | d=3, q=2 | d=3, q=3 | d=3, q=5 | d=3, q=7 |
|---|---|---|---|---|---|---|---|
| L | 15 | 16 | 12 | 9 | 10 | 8 | 8 |
| N | 30 | 32 | 288 | 1,458 | 2,000 | 1,024 | 1,024 |
| **T** | 16 | 18 | 18 | 16 | 18 | 42 | 14 |
- 27 lattices in all: exact for all starts (linear algebra); 1,000 random starts each: always right. With KICK's exchange at the site: the same T in the 21 cases small enough to run.
- **The cube's symmetry makes it worse:** one site sees only the symmetric part of the store. On a ring T is about N/2; in three dimensions at most 42 here. T depends on the arithmetic of L and q; growth at large L not studied.
- **Even simpler: wait.** Every digit is back after one period (qL on a ring, SM Theorem A.1; 6 to 1,560 ticks in the table's lattices). One held digit, no calculation.
- CONTROL: same coefficients on fresh digits: chance (1/q).
- A clock or a known timetable doesn't save a linear law (N9: same attack).
**So with A5 and known couplings P3, P6 and P9 are worthless.** OI needs A5 only for the uniqueness of its reconstruction (Substratum 104), and gives it a condition ("excluded precisely to the extent amplitude-scale gauge is assumed", line 100).
**The repair lies inside OI.** SM 102: the graph should depend on the state. Its worked example (line 110) for q=2 is x_(i-1) + (x_(i+1) OR x_(i+2)): the same type as CA2, the one simple store I couldn't break quickly in N8. Exact over all starts (sw.py):
| N | best parity of up to 14 earlier outputs: OI example / random map | first tick at which waiting gives advantage 1/4: OI example / random map |
|---|---|---|
| 8 | .28 / .17 | 6 / 53 |
| 10 | .17 / .10 | 30 / 240 |
| 12 | .09 / .06 | 624 / none up to 3000 |
| 14 | .04 / .03 | 1980 / none up to 3000 |
| 16 | .02 / .02 | none up to 1500 / none |
- Not broken quickly, somewhat weaker than a random map; long life is a GUESS from five sizes, one random map each. The linear law in the same test: parity 1.000, waiting 4 to 14 ticks.
- **Only for small q.** The switch fires at a zero, so rarely for large q, and the linear attack comes back: right in .93, .86, .74 of the starts for q=101, L=4, 8, 16 (chance .01). OI hopes nothing depends on q (SM 2.7, a hypothesis). **Protection does depend on q in this example.**
- Price: the example isn't linear, looks different to left and right, and doesn't keep the pairing of P1 (PROVED: site i+2 acts on i, but not back). The linear law does keep it (present and past value of a site form a pair).

## 2. Frozen horizon against stirring
- GR 48: tau_S/tau_B about 10^-32. GR 766: the deep sector "is frozen". P3 wants full stirring between two contacts. A local law also needs at least (size)/c for that (N9): for a horizon about 10^17 s per contact.
- Main 80: in the cosmological realization "the interaction reads the same boundary degrees it writes". **That is the N8 attack "touch twice without stirring":** a record's partner digit goes in and comes out again; then both digits are facts.
- Real for this realization only. GR 52 says this return isn't demonstrated yet. Main 76 allows fast hidden dynamics with persistence.
- *Way out by size alone:* 10^122 boundary cells (Main 78), each used once, need no stirring. 10^80 particles with 10^15 contacts per second would use them up in about 10^27 s (my arithmetic, invented rate). It needs a rule that never returns to a used cell, so not Main 80's mechanism.

## 3. Memory of the past against protection
**Statement (PROVED, short).** Suppose two histories, each with chance at least p0, lead to next-digit laws that differ by d (total variation). Then an observer with a three-state memory (first history / second / neither) and a clock sees a difference from fresh digits of at least p0*d/2. So protection better than p0*d/2 excludes such a gap in these digits.
- Not a clash with C4's wording: a fixed key revealed by the history counts (Main 80, "pre-sampled hidden variable"), and after N+1 digits the outputs must depend on each other. Only observers with a full diary see it. To small observers the store looks like OI's own fair coin, which has zero return (Main 80, "Separation").
- So a protected store can't also be the source of the memory effects that OI takes as observed.

## 4. Uniform measure against order
**PROVED:** visible part V with entropy S at the start, hidden part uniform and independent. One-to-one steps give S(V later) >= S(V start) for ever. **A uniform hidden sector can never take up disorder on balance.** So no endless repair and no cooling; the clean stock is what the visible part had.
- Lemma 3 selects the uniform measure but its remark allows structured starts as "realization datum". P10 is fine if the clean cells belong to the observers' records. P12 needs the exception.
- It rubs against the hope to replace a special start by theorem (Main 4.6, conditional there): endless repair needs a special start.
- **The other half fits perfectly:** P4 and "p exactly uniform and unknown" are just what the uniform measure gives.
- At the horizon, constraints tie inside and outside together (GR 46, 590). P4's independence then holds only for the digits left free.

## 5. Only apparent, or open
- **Unreachable store (P2) against the same law everywhere:** apparent. "The partition V imposes observer access without changing the local update" (Substratum 48). The boundary is part of the definition of an observer (Lemma 2). But it is then a definition, not a mechanism.
- **Key never changed (P7):** clashes with the wave law: neighbours act on each other both ways and on every tick, so the window changes the cells beside it (PROVED for that law). Not with C1, which may be one-way (Main 74). Repair: a pair contact that reads P and kicks only its partner X.
- **Error-free inside, noise outside (P7, P8, P11) under one law everywhere (A4, Substratum 98):** real if noise belongs to the law; apparent if it is hidden influence that differs from place to place. Nothing in P1-P13 says which.
- **Clock (P5):** apparent. One map is enough if the clock is part of the state. A clock read by all cells breaks bounded coupling (A3); one clock per cell needs a start in step, which the uniform measure makes very unlikely.
- **P9 (more hidden than outside):** no clash; C3 and the 10^122 against 10^80 of Main 78 go the same way.
- **P13 (choices):** the plan must not depend on the key. That is OI's measurement independence (Main 82), and its physical ground is open there too (Main 708, item v).
- **Bell:** H-Bell wants extra long links set by the preparation (Substratum 48). Whether these open a second window is unclear.

## 6. Limits
One digit per site; no link variables: hidden couplings (A6) would make the outputs products of hidden digits, not tested. d=1 only for the state-dependent example. Plans are mine, not optimal. Sheet hashed first: A1 right in kind, my size guess was too rough; A2 to A5 held. 4.4 of 130 s.
