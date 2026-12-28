# Report F4: finite angle law with exact energy
60.2 of 65 s used. Proofs, tables, errors: `PROOFS.md` (no critic yet).

## Answer
**A qualified yes, but not with the coordinator's rule, and not derived from OI.** His rule keeps energy exactly but has friction. My "counting rule" removes nearly all of it; in simulations its waves last long and have one speed. Temperature, square energy and register sizes are inputs. The required lifetime is extrapolated over 22 powers of ten.

## The claims in TASK.md
1. One-to-one, local, finite: *proved.*
2. Total energy exact, never negative: *proved.* It bounds the wave energy.
3. Momentum exact except at rejections: *proved.* But 2 % of cells reject per tick, falling only like 1/q *(heuristic)*. This gives friction; curing it needs about 190 digits per angle.
   - **Rejections can't be avoided entirely** *(proved, d ≥ 2)*: no finite register, updated cell by cell, keeps energy and momentum exactly in all states.
4. No slow heating: *proved*; the calm state is stationary.
5. Registers lower the speed equally in all directions, as predicted (*simulated*). The loss depends on how states are paired.
6. Absolute cold: with empty registers the smallest disturbance still never leaves its cell *(proved)*. Only warm registers free it.

## The counting rule
For fixed neighbours, list all states of a cell with the same energy and momentum. Map them by rank onto the allowed later states.
- *Proved:* one-to-one, energy exact, and no such rule violates momentum less often.
- *Proved for a square energy, per list:* violations fall like a power of the register width, as high a power as wanted. The average over the calm state is *heuristic*.

*Simulated*, d = 2, loss of amplitude per tick:

| | rejections | wavelength 32 / 16 / 8 |
|---|---|---|
| plain rounding | – | energy doubles in 2000 ticks |
| coordinator's | 2e-2 | 3e-3 / 6e-3 / – |
| without momentum register | 6e-3 | 5e-3 / 8e-3 / – |
| counting, same order | none seen | 8e-4 / 8e-4 / – (friction) |
| **counting, reversed order** | none seen | 3e-7 / 9e-7 / 7.5e-6 |

- Counting rows: T = 250 grid units. The loss falls roughly like 1/T (60 to 250).
- Boxes 64 and 128 agree; in d = 3 (one box, 24) so do the axes. Running backwards returns every number.
- Local exponent 3.0 to 3.5 at short waves, 0 to 2 (poorly measured) at long ones. I assume 2.

## Digits for ν = 1e-27 *(extrapolated)*
- **Angle: 46 to 64** instead of 210.
- **Whole cell: 600 to 850**, mostly a hidden label. Two plainly rounded angles: 420 (proved), about 240 (heuristic). The gas: 135 per number.

## Verdict
| | |
|---|---|
| Finite, one-to-one, local, exact energy ≥ 0, stationary calm state | proved |
| Long-lived waves, one speed | simulated, up to 3000 ticks |
| Lifetime of 1e59 ticks | heuristic |
| Exact momentum as well | impossible (proved) |

**Criteria:** 1 missed; 2 met (simulated); 3 extrapolated, strength not fixed by principles; 4 met; 5 missed; 6, 8 untested; 7 missed (these waves ignore each other); 9 weak; 10 good.

## Best attempt against my conclusion
Perhaps the loss is k⁴, reaching the range with few digits. The data also show a floor, so I don't claim it.

## Failed predictions
Same-order pairing (friction, not sound); reversed order (meant to be a failing control); the coordinator's rejections (don't fall with T at fixed register width); plain rounding (heated 200 times too fast, ties rounded up; repaired); exponent at short waves (expected 2 to 3).

## Strongest objection
The rule is purpose-built: rank lists, reversed order, a label of hundreds of digits. The next value equals "neighbours minus previous" only up to a few grid steps. No OI principle selects this. Waves near the corner of the wave-number range, twins of the long ones in the basic rule, are strongly damped. The small loss is unexplained.
