# Review of A2 (critic C2)
Own attempt first: OWN-A2.md, c2a.py, no shared code.

## Verdict
All numbers I recomputed agree within rounding of 39.4. "Undetermined" is right for OI, but **holds narrower**: it hides readings that have a definite answer.

| Reading | Result |
|---|---|
| free counting, equal coefficients, all events above 100 EeV protons | **empty** (ln 2 against 1.5·10⁻⁵, best orientation) |
| same, all iron, only x_B ≤ 2 | **range** ln 2 ≤ σ < 37 |
| recorded dimension-four model, no protection | **empty for every σ considered**; the pair is couplings against speed limits |

The Answer says "with proton primaries the range is empty". The table says up to 4 protons among 46 give no limit. The Answer must say "if all, or many, of them are protons".

## Findings
1. **Holds.** Missing for OI: H-count (GR.md:58) counts states on an energy shell, so σ = ln q also needs that the shell leaves the boundary cells uniform. Also missing: σ ≤ ln q holds for *every* law of one q-state mode (GR.md:98, 156).
2. **Holds.** R ≤ S is an extra assumption; PROOFS says so, the report should.
3. **Mathematics holds, headline wrong.** Correction: *ħ fixes only the slope ds_H/dA = κ_mσ/ε_lat² at the horizon used for calibration; equal ħ on a family of horizons is equivalent to one constant slope there, not to one σ.*
   - One calibration horizon needs nothing about others. Universality is a further demand.
   - σ(A) = σ₀ + C/A is allowed.
   - Patches with κ_m = 1, 3/2 and √3 need *different* σ for one ħ. So the headline contradicts finding 6 and PROOFS P6 (σ(n) ∝ 1/‖n‖₁).
4. **Holds** for modes that are independent *and alike*; the report drops "alike".
5. **Holds narrower.** *The density of free data on the horizon doesn't depend on σ.* "Doesn't make a finer world" is wrong for the dynamics: A2's own table moves the dispersion scale to 0.0029 l_P.
6. **Holds.** It is the known √3 of GR.md:104.
7. **The proved part is a change of units: true, nearly trivial.** Two corrections.
   - It needs masses, momenta and couplings fixed *in lattice units*. At a fixed laboratory energy, interactions leave logarithms of E·ε_lat.
   - The numbers 7.6·10⁻⁴, 7.9·10⁻⁴ and 1.7·10⁻³ are not an instance of it: they hold the *measured* couplings and change the rule. The last one uses Standard Model running to 345 M_Pl, which finding 8 calls unjustified.
   
   What stands: *in this model no σ ≤ 1 makes the difference small.* (α₂ = α₃ happens only at σ ≈ 2.5·10³.)
8. **Holds.** It restates SM §6.3(ii), 1 < T₃/T₂ < 3/2; that should be cited.

**Table.** Conversions correct. One row is mislabelled: "proton limit 10⁻⁶". For a *negative* proton coefficient the recorded limit is 10⁻³; 10⁻⁶ is the proton's positive-sign limit (LIVD/LIMITS.md:46) or the pion's when the two differ (rel/CA2/LV-FINAL.md:10-11). The lattice sign is negative and the caption assumes equal coefficients. So 7.5·10⁻⁶ is unsupported there: drop it, or relabel it "pion and proton unequal".

## What matters most: a missed trade-off
All dimension-six rows assume equal coefficients and no speed difference. That needs a protection. The only one named is H-weight (SM.md:140). A2 says it removes the dimension-four problem "also without σ", but names no cost.

There is one. For the simplest action of that type (free field, equal steps, Σ(1−cos k_i) = cosh E − 1) the coefficient is −(σ/2)(1 + Σn_i⁴) *(derived and computed)*:

| | axis | face diagonal | body diagonal | average |
|---|---|---|---|---|
| recorded rule | σ/3 | σ/12 | 0 | 2σ/15 |
| equal steps | σ | 3σ/4 | 2σ/3 | 4σ/5 |

No free direction is left. From the 244 EeV event alone, with x_B ≤ 2: iron needs σ < 0.8 to 1.2 instead of 37, silicon σ < 0.05 to 0.08 instead of 2.3. With σ ≥ ln 2, silicon turns from "fits" to "clash"; iron keeps only q = 2 or 3.

*Not covered:* other actions with the same symmetry; H-weight does not fix the coefficient. It is an example, not a theorem about H-weight.

## Level of failure
Finding 3 headline, 10⁻⁶ row: wording and calculation. Proton clash: candidate law (equal tree coefficients). Direction dependence: reconstruction argument. Nothing here reaches the framework.
