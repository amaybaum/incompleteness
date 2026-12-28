# Report D11: can the law be repaired?

Start 16:20 UTC. Processor time 111 s of 120 s. Six sealed sheets. Proofs: `PROOFS.md`. Unreviewed. Test worlds, not proposals for OI.

## Answer
**Yes, all four points can be met, but only by a different kind of law.** A gas of whole-number energy packets has exact energy, one isotropic wave speed, two kinds that exchange energy, and no partition. Its long waves are **sound in a hot background**, and they fade like k².
**Repairing the wave rule itself with whole numbers is impossible** as long as the rule stays linear.

## 1. Impossibility theorem
*Proved on paper; for the whole class.* Take any linear rule with whole-number coefficients, finitely many whole numbers per cell, finite reach, the same in every cell, and no growing waves. Then along direction n each long wave has a speed n·u, with u from a **finite** list. So in two or more dimensions no wave speed is isotropic.

*Reason:* the sum of all wave phases has whole-number coefficients and stays bounded. So it never has more than a fixed number of terms. This excludes reflections on other lattices, body-centred steps and axes in turn. Isotropy needs either unlimited precision or nonlinear averaging over noise.

## 2. Residues: the clean answer
| Way of keeping them | Energy | Price |
|---|---|---|
| store everything exactly | exact, additive, finite range, ≥ 0 | memory grows by at least log₂3 = 1.58 bits per cell and tick |
| any finite number of whole numbers per cell, linear rule | – | no isotropic waves (theorem 1) |
| finite alphabet, 3 divides nothing | only a number mod q, no "below" | smooth waves no longer follow the average |
| carry the residue to the next tick | **not kept** | see below |

**Carried residue:** x′ = ⌊(S+r)/3⌋ − y, r′ = the new residue. One-to-one and local; one extra number 0, 1 or 2.
- Total heating doubles: 0.148 per cell and tick *(predicted 0.148; without carry 0.074)*.
- Long waves (wavelength 24 to 48) are heated about 60 times less.
- A much better *wave* rule, a worse *energy* rule. Whether it keeps some other energy isn't settled.

## 3. A law with everything asked for
**Law 3.** Each cell of the cubic net holds 18 yes/no numbers:
- kind A: 6 movers along the axes, energy 1;
- kind B: 12 movers along face diagonals, energy 2.

Each tick, a fixed permutation acts in every cell. It keeps the cell's energy and momentum, for example A(+x) + A(+y) ↔ B(+x+y). Then everything moves one step.
- Finite alphabet, one-to-one, the same in all cells and ticks. The net, the tick and the gas's state of rest remain as preferred structure.
- Energy is additive, on-site, never negative and exact. Momentum too.
- Kinds convert: from an unequal start, A's share of energy fell from 0.71 to 0.37 in 5 ticks.
- Independent noise is exactly stationary.

*Known in kind:* lattice gases. No literature search.

**Why one speed?** *One-tick statement proved; long times assume that all else is forgotten.* A wave needs a kept scalar and a kept vector. If energy is the **only** kept scalar, there is exactly one wave speed, isotropic by cube symmetry, for any number of kinds. **So sharing one energy gives one speed.** Its value follows from averages, here c = 0.7559 cells per tick. It depends on how full the gas is.

**Simulation of law 3** *(all sealed limits passed)*

| Direction, wavelength | Speed / predicted | Periods until 1/e |
|---|---|---|
| axis, 256 | 1.008, 1.008 | 24, 22 |
| axis, 128 | 1.010, 1.011 | 14, 14 |
| axis, 64 | 1.009, 1.008, 1.003 | 6 to 7 |
| axis, 32 | 1.009, 1.014, 1.009 | 3 to 4 |
| face diagonal, 45 | 1.003 | 5 |
| body diagonal, 37 | 1.005 | 4 |

- Fading is about 0.18 k² per tick; exponents 1.93, 1.97, 2.01. So the number of periods grows like λ.
- *Control without collisions (law 1's movers):* 0.18 along an axis against 0.71 along a face diagonal, with a poor fit.

## 4. Failed attempts
- **Law 1** (axis movers and rest particles) missed the 2% speed limit. *Cause, found afterwards:* the parity of the number of rest particles is frozen in every cell. With it the prediction moves from 0.5345 to 0.5454; measured 0.5451 to 0.5458 along body diagonals. **A hidden kept quantity changes the wave speed.**
- **Law 2** (rest energy 2) agreed along diagonals, but axis waves were 1.4% too fast even at wavelength 256. *Supposed cause:* axis movers keep the momentum of every single line.
- Three runs hit their time limit; repeated in C. The first control for carried residues was flawed by symmetry; repeated with rough starts.

## 5. The price
1. **No waves in empty space.** They are disturbances of a filled background, which marks a state of rest.
2. **They fade.** One-tick loss of order k² can't be avoided for such gases in at least one direction *(proved)*. That it adds up is measured.
3. **They can't be light.** With cells of a Planck length, a wave travels about 0.1 λ² cells before fading. That is roughly 200,000 light years for visible light, and under a tenth of the distance to the Sun for 1 MeV gamma rays. Both reach us from farther away. *(Extrapolated.)*
4. Only pressure waves travel.
5. Their speed isn't a limit: single movers are faster.

## 6. The source question
**Gained:** an exact, additive, non-negative, local energy with a local flow, and exact momentum, in one one-to-one finite law.

**Still missing from direction 4's list:** a generator of the motion; states without place and tick labels; distances as variables; second differences of them in the energy. Nothing makes energy a *source*.

**For OI:** the selected rule isn't repaired.

## Strongest objections
- The gas changes the subject: its waves are collective.
- "One speed" is the speed of sound of a mixture. Weakly coupled kinds may show two speeds for a long time.
- The long-box speeds are all about 1% high, unexplained. Wave height may contribute.
- Inputs: F9 (one-to-one, finite); energies by hand. F1–F8 unused.

## Recommended question
**Is there an exact-energy, finite, local law in d = 3 whose long waves fade more slowly than k²?**
*Shown hopeless by:* a proof that isotropic waves in such a law always leave a stress that fluctuates independently from tick to tick.
