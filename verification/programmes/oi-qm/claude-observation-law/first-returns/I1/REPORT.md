# REPORT I1: what holds an object together while it moves, trades energy and survives impact?
No proposed solution was seen before. No other folder was read. Proofs and all numbers: `PROOFS.md`.

## Answer
1. **The released rule cannot do it.** For every q and every d>=2 no finite object stays compact, on any background. Objects pass through each other. (paper, T1)
2. **A small change does it in two dimensions (law W).** Use the normalised wave rule only where its value is a whole number. Otherwise the cell keeps its earlier value:
   x' = S/d - before if d divides S, else x' = before. This keeps the wave rule's energy E = 1/2 * sum(differences^2) exactly, in whole numbers.
   W contains a compact carrier that moves for ever, collides, gives up its energy and gets it back, and targets that are restored.
3. **It costs the waves.** W no longer carries smooth waves. A smooth pulse stays where it is. So W is not yet the one law asked for.
4. **In three dimensions I found no W carrier.** Open. A particle law (K) works in any dimension, but its objects break after a few impacts.
5. Binding needs a non-linear local rule. It does not need a conserved energy (K has none), a clock, walls or a non-uniform vacuum. An energy in whole units gives the only
   size-independent guarantees: E<2d cannot split, and matter cannot thin out.
6. Nothing recovers for free. In a reversible law an arriving thing is never absorbed for ever. The debris carries away what the object forgets.

## Mechanisms compared
| Mechanism / law | Result | Status | Extras charged |
|---|---|---|---|
| (0) superposition: released rule, d>=2, any q | no compact object, no interaction; d=1 packets move without interacting | paper | none |
| real normalised wave rule, d>=2 | every finite disturbance leaves every cell | paper | real numbers |
| (1) dead band, one neighbour never enough | bound for ever in its box; immobile; vacuum passes no signal | paper | threshold |
| (1') rounded rule, d=3, vacuum in mid alphabet | lone +-1 cells stand; 159 of 160 compact seeds heat up and grow at about 0.4-0.5 cells per step | calc | vacuum value c |
| (2) energy in whole units: W, d=2 | 5 glider kinds; collision, storage, recovery; exact E | Lean (carrier), calc (collisions), paper (E) | "hold" case; exact vacuum; finite alphabet (q=5 enough for the basic collision) |
| W, d=3 cubic; diamond lattice | nothing travels in the seeds searched | calc, open | (diamond: other geometry) |
| (3) pair force with inertia: K | pairs bound for ever if isolated, at any speed; 63-83 % survive an impact | paper + calc | m velocity bits per cell, force range R, sum over 2R cells |
| (3') K with force to nearest cells only | larger chains still fly apart when warm | calc | as K |
| (4) conserved number + bonds + quanta | considered, not built | open | - |

## Strongest construction (law W, d=2, vacuum 0, one background)
- **Carrier:** a 2 followed by two 1s. 3 to 4 cells, E=8. It moves one diagonal cell every 4 ticks, for ever (Lean).
- **Collision and recovery:** a standing cell +1 (E=2) and a standing pair +1,+1 (E=3) were hit in every possible way by one carrier. 224 and 256 contact cases.
  Always one carrier leaves and the target returns to its own cycle. Some targets move by 2 cells. Some carriers turn by 90 degrees. By induction this holds for any number of impacts
  that come one after the other. This is exhaustive exact calculation, not sampling.
- **Energy exchange:** larger targets swallowed the carrier in 26 aimed cases (E rises by 8). All 26 gave a carrier back after at most 2376 ticks. 18 targets were restored.
- **True binding or not?** The pair is bound by energy: E=3, two pieces need 4. The carrier is not: E=8 would pay for four single cells. It holds by its exact dynamics. A changed cell destroys
  it in 56 % of cases. It is neither a stationary pattern nor carried by walls, and it is more than free translation: it scatters.
- **Formation:** from disorder (density 0.2) a carrier was seen in 5 of 12 fields. In contacts of two carriers, 16 of 176 left a standing object plus one carrier.
  Two free bodies never bind (T2). In K three incoming bodies give a pair in 8.4 % of the counted states.
- **Record:** the sign of a carrier is kept in the phase of the standing cell, without energy difference, exactly and for ever. A later carrier leaves in a different phase or place for all three aims tried.
  Controls (no target; no first carrier): no dependence.

## Lifetime and size
- Isolated: exact, unlimited. Under repeated single impacts with waiting: single and pair unlimited; 2x2 blocks 29 %, 3x3 73 %, 4x4 51 % restored per altering contact. **Bigger is not safer.**
- In K the pair lasts about 3 to 6 impacts at any range R. Warm clusters of 5 or more fly apart in a few ticks.
- No law here has a lifetime that grows with resources. I have no theorem against it.

## Strongest obstruction
For laws x' = g(neighbours) - before in d>=2: either one excited neighbour never suffices, and objects are frozen in their box and deaf; or it always suffices, and every
object spreads for ever. With two values per cell there is no third case. So a mobile bound object needs a response that depends on amplitude, or a rule outside this form (paper, T1).
Second: T2 forbids permanent capture and sets the bill: log2(N/m) bits of debris for N possible impacts and m allowed end states.

## Strongest counterexample to my own answer
- One carrier of the next kind (E=11) hits the standing cell: in 18 of 135 contacts the cell becomes a different object (E=5) for good. In 26 the two merge (still merged at 600 ticks).
- Two overlapping carriers: only 437 of 819 cases end with two carriers and the restored cell.
- One wrong cell next to the standing cell or pair: 0 of 400 return to their own kind.
- The smooth pulse: radius 11 instead of 67 after 100 ticks.
So "survives impact" holds for one kind of projectile, one at a time, in a clean vacuum.

## What I predicted wrongly
Small rounded seeds would freeze (they heat up). W would have no movers (it has five kinds). K breaks most in slow impacts (no). Record in K above 0.3 bit (0.105). Diamond lattice even odds (none found).
Bigger K range would help slightly (no trend). Single cell after a second glider kind and restoration rates: partly right. Floor rule follows the wave at A=5000 above 0.9 (0.47 at t=100).

## Every additional assumption
W: replaces the released rule, not derived from it. Vacuum exactly constant. Empty, cold surroundings and time between impacts. Prepared targets and aim.
Statistics use uniform offsets, phases and signs that I chose. In 8c/12a debris is removed when far away. Two parity classes of space-time do not interact, all tests use one.
K: velocity register, force range, no exact energy. Finite searches cover only the stated seeds and times.

## Next test most likely to change the answer
Find a law that keeps E exact AND passes smooth waves: for example W with the remainder of S/d stored in a second field instead of "hold". Test the same pulse (sheet 14) and the same
collision table (T5). Then search it in d=3 near amplitude 3, the least amplitude that can move there (T3 iv). If no such law keeps both, that trade-off is the real result.
