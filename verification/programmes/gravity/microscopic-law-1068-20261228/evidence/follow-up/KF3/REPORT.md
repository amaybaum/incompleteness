# Report KF3 on F3 (details: PROOFS.md)
**F3's main result stands: the angle law carries waves in a calm state. Its range is theory, not measurement. Its theorem on finite values becomes stronger; its "no finite version with exact energy" is overtaken.**

## Verdicts
1. **Law, E, P exact, one-to-one, measure: CORRECT.** Exact rational test, also with zero field. Among 468 local sums (d = 2, one sublattice) only E and P are kept (linear control: 12). *Missing from F3's report (it is in the proofs):* on even boxes the law is **two worlds that never touch**, each with its own E and P.
2. **Waves without friction, one speed: CORRECT (simulated).** Own code, tiny or no seeds:

| T | loss per tick, wavelength 16 | F3 | loss/T² | speed shift |
|---|---|---|---|---|
| 1 | 4.4(8)e-4 | 4.6e-4 | 4.4e-4 | −0.6 % |
| 0.5 | 9.2(7)e-5 | 9.8e-5 | 3.7e-4 | −0.09 % |
| 0.25 | 2.0(1)e-5 | 2.7e-5 | 3.2e-4 | −0.02 % |
| 0.125 | 4.7(1)e-6 | – | 3.0e-4 | −0.003 % |

 Box 64 agrees at T = 0.5. Three directions agree within 10 %. Control (5 % skipped): 0.054, as predicted.
3. **Parameter-free loss formula: CORRECT, better than F3 says.** 2.83e-4 T² against 3.0e-4 T² measured at T = 0.125. The gap came from seeds and a T⁴ term.
4. **Exponents: CORRECT AFTER A CHANGE.** They vary: 1.7 to 1.8 between wavelengths 8 and 16, 2.8 from 16 to 32 (T = 0.5).
5. **Range, T = 5e-13 to 2e-6: NOT DECIDED.** The target wave is slower than the relaxation of the thermal waves. No simulation reached that regime (off by a factor of 57 at least). ν = cT⁴ there is well motivated theory (the T² term dies out for long waves). With c between 5e-5 and 4e-3, T is **about 7e-7 to 2e-6**. F3's 5e-13 contradicts its own formula. Distance from data: 5 to 6 powers of ten in T, 15 in wavelength, 22 to 23 in ν.
6. **Speed depends on energy density**, by −0.004 T² (long waves); the term linear in T cancels by symmetry. At T = 1e-6 that is 4e-15: harmless.
7. **Theorem 3 (smallest disturbance never moves): CORRECT and too modest.** *Proved:* it holds for **every** deterministic, shift- and axis-symmetric law of limited reach with exact pair energy (zero only for equal values), however many cells move at once, for any finite set of values, integer vectors and Gaussian or Eisenstein integers included. Exact E and exact P together are impossible there. **So F3's second-round question is answered: no**, without registers.
8. **Rounded law, 210 to 221 digits: CORRECT** for staying calm. Survival of waves is not proved.
9. **"No finite version with exact energy that carries waves": OVERTAKEN.** One hidden register per cell takes up the rounding error of the energy; if it can't, the cell stays. *Proved:* finite, one-to-one, reach one, energy a whole number, never negative, exact for ever. *Simulated:* waves run. Price: P leaks at about 8/(q√T) per tick (1.6e-2, 2.2e-3, 2.5e-4 for q = 2¹⁰, 2¹³, 2¹⁶), so the range again needs about 211 digits per angle *(heuristic)*, plus some 200 in the register.
10. **OI doesn't supply the calm state: CORRECT.** Proposition 5 holds; posit (iv) gives no energy density. The law keeps the second-order form and the shift symmetry. It drops linearity (A5), which OI itself calls a conditional assumption, and with real angles finite capacity.

## What T means
T is the energy per cell. In Planck units per cell, T = 1e-6 would exceed the observed energy density of space by some 117 powers of ten *(heuristic)*. The heat defines a state of rest.

## Known?
From memory, to be checked: the step is over-relaxation for the XY model (Creutz; Brown and Woch, 1987), the register Creutz' demon (1983).

## Criteria
1 missed (T, calm start, digits). 2 met (simulated). 3 missed: strength not fixed, regime untested. 4 met, now also with finite values. 5 missed. 6 untested. 7 waves scatter. 8 partly. 9 partly. 10 met.

## Second round?
Not worth its cost. Only a principle fixing T would help; I see none.
