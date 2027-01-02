# D3: a vacuum that forms by itself, with signals, records and gates, in one classical law
Research draft, nothing adopted; one AI investigator, no second reader. Tags [Lean] [proof] [finite] [numerical] [reading] [memory]. U universal, T typical for the named start, C construction, O open. w = share of wrong cells: with chance w a cell, matter included, is replaced by a completely random one.

## 1. Answer
1. **The proposition holds for one explicit law, "M+", on the scales tested** [numerical, C/T]. The law is local, reversible and deterministic, with an exactly conserved positive energy. It is a hand-made rival, not a proposed law of nature.
2. From a disordered but **cold** start, bodies and a cleared vacuum form without any prepared pattern. Free signals then keep step over a mean distance of about 400 to 500 cells (w = 0) or 150 cells (w = 0.15), three worlds each. The box is 24 cells wide, the body about 14.
3. A pulse writes the body, a later pulse reads it, and the next pulse rewrites it: 320 of 320 for w = 0, 0.05, 0.10, 0.15. On bodies that had formed by themselves: 60 of 60.
4. AND and OR of two pulses: 157 of 160. Copying from body to body: 80 of 80.
5. **So a natural vacuum, waves, records, rewriting and gates under errors do not select quantum behaviour.** The law gives no common limiting speed either.
6. The full list of observer capabilities is *not* complete here. Missing: self-supply, bodies that move with inertia, a NOT gate or a clock, signals in all directions.

## 2. The law M+
**Cell.** Vacuum or matter; matter has a spin (up, down); one rest bit; six gas bits; six signal places (none, up, down).
**Energy.** Unequal neighbour pairs (three kinds: vacuum, up, down) + rest bit + gas particles + signals. Every term is ≥ 0.
**One tick.** (1) Head-on gas pairs turn. (2) On alternate sublattices a matter cell with exactly one signal, of the other colour, exchanges its spin with that colour. The gas pays or takes the energy in head-on pairs; an odd unit goes to the rest bit. If it cannot, nothing happens. (3) In matter a signal of the other colour changes direction with a gas particle. (4) Neighbouring cells of different kind change places if the gas can pay. (5) Gas and signals move one cell.

| # | Statement | Kind |
|---|---|---|
| S1 | Every cell step is one-to-one and keeps energy units and momentum | [Lean, finite tables], U; collision and payment tables of the program equal the Lean ones |
| S2 | The whole law is reversible and keeps energy, momentum, matter and colour + spin exactly | [proof: the cells changed together never touch]; [finite: random dirty states run forward and back, bit by bit], U |
| S3 | The heat-bath weight exp(−energy/T) is stationary for every T. The gas density is then 1/(1+e^{1/T}) | [proof], U |
| S4 | Up and down are exactly symmetric. So no written value is favoured | [proof], U |
| S5 | Writing a block needs at least one signal turned per spin: colour + spin is conserved, so the old record leaves in the pulse | [proof], U |

## 3. Is the background natural?
**Formation** [numerical, T]. Each cell is random and independent: 15 % matter, random spins, 10 % random signals per place; 24³ cells, 20,000 ticks. Criteria fixed before: largest body ≥ 60 % of the matter, elsewhere < 5 % matter, |mean spin| ≥ 0.6.

| Start: gas density, w | final T | body | vacuum | spin | all three |
|---|---|---|---|---|---|
| 0.20, 0 | 1.10 | 19/20 | 14/20 (median 1.5 %) | 18/20 | **12/20** |
| 0.20, 0.10 (added later) | 1.32 | 9/10 | 9/10 | 10/10 | **9/10** |
| 0.20, 0.15 | 1.41 | 19/20 | 0/20 (median 6.0 %) | 18/20 | **0/20** |
| 0.25, 0 | 1.32 | 4/4 | 4/4 | 4/4 | 4/4 |
| 0.30, 0 | 1.52 | 0/4 | 0/4 (9 %) | 1/4 | 0/4 |
| 0.35 and 0.40, 0 | 1.8, 2.7 | 0/7 | 0/7 | 0/7 | 0/7: no order |

- Failures at w = 0: mostly two bodies not yet merged. At w = 0.15 my limit of 5 % is missed because the warm vacuum holds about 6 % vapour; body and spin do form.
- These runs draw the colour of signals again at the box face, as if the box lay in a larger random world. In a sealed box (5 runs) body and vacuum form 5/5, but the body has one half up and one half down: the conserved colour forces it.
- Order ends near T = 1.8. This fits the known transition of the three-state Potts energy (1.82, memory).

**Attractor or typical?** Not an attractor: the law is one-to-one and keeps a measure, so nothing can attract [proof, known]. It is typical *at its energy*: the released binding energy becomes heat, and the hot gas has far more states than matter lost in order. Test, three worlds: 8,000 ticks run back exactly return to the disorder. With **one** wrong gas bit the backward run stays ordered (largest body 70 to 93 % of the matter, against 0.7 %) [numerical].
**What must be given:** low energy per cell, that is cold gas. Among all states the share of such starts falls exponentially with the volume [proof, counting]. This is a low-entropy past. It replaces a prepared pattern; it does not make preparation free.

| Kind of background | Example | Forms unprepared? | Carries messages? | Renewable? |
|---|---|---|---|---|
| empty | zeros, rounded rule, no errors | no | nothing leaves its box [Lean, #2142] | – |
| sparse dirt on zeros | rounded rule, W8 | needs only few wrong cells, not a pattern | one front per place, far beyond its seed | **no**: calm order is spent; ends by self-ignition |
| prepared pattern | stripes, rounded rule | none found | free bits along columns | only with exact supply; melts after about 1/w |
| self-formed order, bare | T = {3} | yes (P2B 7 of 9; here partial order in 4 of 4) | **no**: energy stays put | order yes |
| self-formed order with free carriers | M+ | yes, if cold | yes | yes, at each use tested |

**T = {3} alone has no messenger that I found** [numerical]. In the ordered phase (10 % wrong) an energy wave of 12 to 48 cells keeps 99.4 % of its size and does not run or spread in 120 ticks. The gas is essential, not decoration.
**Rounded rule** [numerical]. From random blocks of side 4 no order is left (largest periodic share 0.000, 4 of 4; T = {3}: 0.09 to 0.52). From 2 % dirt it melts, 4 of 4. At 0.5 % zeros stay calm in 32³. None of its backgrounds that carries repeated news is known to form unprepared.
**What a renewable carrier needs** [reading]. (a) The calm state must be the typical state at its energy, so that leftover disorder is taken up as heat. (b) The message must ride on something conserved that leaves the place. (c) There must be room for the disorder. The dirt front of W8 lacks (a): it turns calm into the typical state, and reversibility offers no way back.

## 4. The device
Body side 12, gas 0.27; write 400 ticks, rest 1,000, read with 20 ticks and one fixed threshold; surroundings unbounded and random at the same w [numerical, C].

| w | written | held 1,000 | read | AND/OR | copy |
|---|---|---|---|---|---|
| 0 | 80/80 | 80/80 | 80/80 | 40/40 | 20/20 (w = 0.01) |
| 0.05 | 80/80 | 80/80 | 80/80 | 40/40 | 20/20 |
| 0.10 | 80/80 | 80/80 | 80/80 | 38/40 | 20/20 |
| 0.15 | 80/80 | 80/80 | 80/80 | 39/40 | 20/20 |

(20 worlds × 4 rewritings; gates 8 cases × 5; copies 4 cases × 5.)
- **Reading:** a body passes its own colour (about 100 %) and turns the other aside (35 to 60 % arrive). **Gate:** reset the body, send two pulses from two sides. Two equal colours write; two different ones leave the reset value.
- **Copy:** a pulse of *random* colours is filtered by body A and writes A's value on B. A is unchanged. **Controls** (w = 0.10): no pulse, 0 of 80 changed; pulse of random colours at full strength, 0 of 80 changed; energy between cells switched off, 0 of 80 still there 60 ticks after the pulse.
- **Sealed deterministic world** (1,100 × 24 × 24): pulses laid out 5 to 525 cells away. Written fully in 4 of 4 changes at w = 0.10 and 0.15; all conserved numbers exact; one world run back to its start exactly. At w = 0 the two changes were incomplete when the run stopped (+0.49, −0.16). At w ≥ 0.10 the late reading pulse was scattered on its way of 520 cells and could not read.

**Life against size** [numerical]. Sides 6, 8, 12 at w = 0.05 to 0.15: no loss in 36 runs of 20,000 ticks; side 12, w = 0.15: none in 2 runs of 100,000. Side 4: 2 of 12 lost their value or left their place. P2B's T = {3} block of side 24 lasted 900 ticks. Reason: a T = {3} block shrinks by its curved wall (about R²). A body in vacuum has no such wall; a reversal must push one through it, at a cost of about R². So exp(c·R²) is expected [reading, not proved]. Near the transition, matter at rest: 1,470 ticks per reversal at side 4, none in 400,000 at sides 6 to 10. One series scattered strongly between seeds (3,300 to 67,000 at side 6), so I fit no exponent.
**Sound** [numerical]: 0.98 to 1.02 of 1/√3 in three directions, waves of 37 to 64 cells, w up to 0.15. It lives only 1.0 to 3.9 periods at w = 0.10 to 0.15.
**Budget.** 57,600 signals for 1,728 spins, 33 per spin; the minimum is 1. Of the signals leaving in the beam, 3 % have turned (w = 0). Writing gives no net heat: up and down have equal energy, and the gas warms equally with and without a change. The price is colour order. In a finite world it runs out.

## 5. Assumptions
| Assumption | Status |
|---|---|
| Local, reversible, deterministic | conditional property of this model |
| Positive conserved energy, three equal kinds | extra; it makes order typical |
| Gas as heat store with momentum | motivated (sound, outlet); extra |
| Spin exchanges with a conserved colour | extra; this is what allows writing |
| Matter is conserved and hops; step pattern with period 6 ticks and 4 cells | extra; the pattern is artificial |
| Cold start; colours balanced outside | initial condition, needed here |
| Quantum in disguise | none: all variables have joint values, every mark can be copied |

## 6. Strongest objections
- **Balanced surroundings are essential.** A down record holds with 55 % up signals outside. With 60 % it is lost within 8,000 ticks (3 of 3).
- The law was designed for this list and has 15 variables per cell. "Simple" is debatable. It shows possibility, not typicality among laws.
- Pulses come from outside and are ordered: preparation at every use. Signals run only along six axes, at speed 1; sound at 0.58. Bodies only wander. Nothing resembles relativity.
- Formation was tested only in 24³, up to 20,000 ticks. Larger worlds have many bodies that merge slowly.
- One step was changed after exploration (the first form leaked 75 to 85 %). Exploration is not counted.

## 7. What it changes for the central question
- P2B's missing item (writing) is not an obstacle of principle. Holding and writing do not exclude each other: random signals do not write, ordered ones do.
- Among the three laws compared, the one that passes has **an energy that makes calm typical and free conserved carriers**. No such energy is known for the rounded rule; T = {3} lacks the carriers. Whether both are necessary in general is O.
- A vacuum need not be uniform or prepared; it can be the cold phase of a law. This emergence is neutral about quantum theory and gives two unequal speeds.

| | rounded rule | T = {3} | M+ |
|---|---|---|---|
| exact positive energy; order forms unprepared | none known; none found | yes; yes | yes; yes, if cold |
| free signals in it | only in stripes | none found | yes, axes only |
| sound | large q, heats | none | yes |
| write, hold, read, rewrite, errors everywhere | exact device only | holds about R² ticks | yes, to w = 0.15 |
| gates, copy | yes, exact device | O | AND, OR, copy |
| moving bodies, self-supply, quantum statistics | no, partly, no | no | no |

## 8. Recommendation
**Consolidate and stop** this line: the stopping rule has fired. Use M+ as the standard classical rival: a proposed selection principle from viability should be tested against it. If one thing is continued: a body that makes its own ordered pulse from a cold and a hot side (self-supply). Needs a second reader: S2, S3 and the trial rules.
Literature: reversible Potts dynamics with a gas as heat bath; erasure paid with a conserved quantity other than energy.
Files: `PLAN.md` (rules and their changes, in order), `law.cpp`, `world.py`, `dev.py`, `trials.py`, `selfmade.py`, `formrun.py`, `hold.py`, `life.py`, `life2.py`, `prop.py`, `sound.py`, `closed.py`, `back.py`, `q2r.py` with logs; `Cell.lean`, `lean.log`; `check.py`, `check.log`. About 40 minutes of computing.
