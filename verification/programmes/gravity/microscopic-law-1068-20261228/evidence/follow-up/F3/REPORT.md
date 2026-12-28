# Report F3: a calm world instead of an even one
115.5 of 120 s used. Proofs, tables, errors: `PROOFS.md` (no critic yet).

## Answer
**Yes for the waves, no for OI.** In a calm state the coordinator's law carries waves with one speed in all directions, without friction, and fading less the colder the state. But the temperature T is put in by hand, OI's maximal-entropy posit doesn't supply the calm state, and I found no finite version with exact energy that carries waves.

## The law
Each angle is reflected about the direction of its neighbours' sum. *Proved on paper:*
- One-to-one, reach one, equal axes. E = sum[1 − cos(difference)] ≥ 0 is exact.
- New: **P = sum of sin(difference) is exact too.** This is the missing momentum: adding a + bt to a solution gives a solution. So the feared friction doesn't occur.
- Calm (Gibbs) states of every T are preserved.

## Loss (rate = νk²/2)
*Simulated,* d = 3, boxes 32 and 64 (T ≤ 0.5: 32 only), axis:

| T | ν at wavelength 16 | local exponents |
|---|---|---|
| 1.5 | 0.020 | 2.7 to 2.9 |
| 1.0 | 0.006 | 2.3 to 2.5 |
| 0.5 | 0.0013 | 1.9 to 2.3 |
| 0.25 | 0.0004 | – |

- **Control** (5 % of cells don't reflect; E exact, P not): loss 0.05 at wavelengths 16 and 32, as predicted. At 64 the wave no longer oscillates.
- Speed in three directions within 0.5 %; loss similar.
- ν falls roughly like T² at low T. A formula without free parameters gives 60 to 76 % of the measured loss.
- *Heuristic:* for k → 0 at fixed T the exponent is 2. It is still sound, with a state of rest.
- *Heuristic, far extrapolated:* ν = 1e-27 needs T between 5e-13 (pessimistic) and 2e-6.

## Finite values
- *Proved,* d ≥ 2: for every second-order law with finitely many values, updating each cell by itself, with exact positive pair energy, **the smallest disturbance stays in its cell for ever**. *Not excluded:* laws moving several cells at once, or with extra registers.
- *Failed:* a table with exact energy loses 30 to 80 % of its momentum per tick.
- *Proved:* simple rounding stays one-to-one, and √(energy per cell) grows by at most π√d/q per tick (q values). 210 to 221 binary digits per angle keep a calm start calm long enough. *Heuristic:* 110 to 120 may suffice; the gas needed 135.

## Does OI license a calm state?
- Main 4.5 (iv): "the maximal-entropy invariant measure compatible with the observer's records". The same section says this supplies "by itself no such state".
- *Proved:* in the even count, a record of b digits makes at most about b/10 cells calm at T = 2e-6. Local records can't imply a calm universe.
- Imposing the energy density itself is an extra constraint; every value is equally allowed.

## Criteria
| | |
|---|---|
| 1 no answer by hand | **missed**: T, calm start, digits |
| 2 one speed | met (simulated) |
| 3 range | plausible by extrapolation; **strength not fixed by principles: missed** |
| 4 usable energy | **met** on real angles; provably long-lived when rounded |
| 5 forms by itself | **missed**: conserved energy means calm must be there before |
| 6, 7 | untested |
| 8 robust | partly: survives heat; breaking P gives friction |
| 9 close to OI | form yes; finite capacity only approximately |
| 10 checkable | good |

## Best attempt against my conclusion
Only T = 0 is a special value. But it is the opposite of maximal entropy, so it would be a new premise.

## Failed predictions
- Exponent at T = 0.5: predicted 2.3 to 4.5.
- Table version: predicted loss ~ q^(−2/3); found no fall.
- Seeded waves do raise the loss.
- Formula: off by 32 to 60 %, not 30 %.

## Strongest objection
The bath consists of the same waves as the signal. In Planck-like units even T = 1e-13 would be blindingly hot *(heuristic)*, and it defines a state of rest.

## Second round?
Only for one question: is there a *finite* law with exact E and P, moving several cells at once? It wouldn't cure criteria 1 and 5. **As a derivation from OI this path ends here.**
