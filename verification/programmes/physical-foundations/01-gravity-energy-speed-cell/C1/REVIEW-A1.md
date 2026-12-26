# C1 on A1
Own work: OWN-A1.md, a1.py, a1b.py (own program of law 1; proofs opened afterwards).

## What matters most
1. **The mathematics holds, but the answer hides its strongest limit.** With bounded registers, e ≥ 0 and no background, the *whole plane* can hold only about 27·K_max energy under law 1, whatever the region *(own bound, a1b.py; it also follows from the report's own P7)*. In space the bound is E ≤ 180·K·R. So positive mean density is excluded for large regions. "Finitely many states per cell" needs an alphabet that grows with all the matter in the world. The line "dense for ever: open" is wrong as worded.
2. **The class can be entered locally.** Under law 1 a violation of the relation is itself a wave, R(t+1) = S_xR(t) − R(t−1), and leaves a finite region. My run: a start outside the class gave 72 wrong readings, none after tick 18. So "a reversible law can't bring other states into this class" holds for a closed finite system only.
3. **Law 1 isn't evidence for two speeds.** A moves only along x, B only along y. Measuring y in units of two cells makes both speeds 1. The evidence is the 34-channel example.

## Findings
| Finding | Verdict | Correction |
|---|---|---|
| F1 Total energy, bounded flux | **holds** | Add: "Without a subtracted background a region holds at most K times its surface links, so uniform positive density is excluded at large size." |
| F2 Law 1: energy and centre at one tick | **holds**: own derivation and program, 864 readings, 0 wrong; finitely many contacts proved by a second route | "One finite alphabet serves only worlds with a bounded total energy, at most about 27·K_max in the plane." |
| F2 "two speeds" | **unsupported** as a statement on cones | "The two speeds lie along different axes and become equal by a change of units." |
| F3 General construction | **holds** (front step and decomposition checked by reading; example not rerun) | "Registers here only record; matter doesn't react to them." |
| F3 Permanently dense gas "open" | **wrong as worded** | "Excluded for positive mean density with true bounded registers; open with a subtracted background or reading modulo M." |
| F4 Movement needs a pattern; F5 free starts | **hold** | – |
| F6 Never entered | **holds** for finitely many states in all | "In open space a finite violation can radiate away, and a region then reads exactly; from generic free starts new violations keep arriving." |
| F7 Fluctuations, R < 4050 K²/σ² | **holds** *(180KR on record, constant not rederived)* | Add the stronger case without background: "mean density ε allows only R² ≤ about 22·K/ε in space." |
| Table, (a) to (d) | **hold** | (a), (d): with the density limit |
| Table, (e) "only if put into the start" | **holds narrower** | "For the whole closed system; not for a region in open space." |
| Equal speeds not forced | **holds** through the 34-channel example (rank not rerun) | Quote that one in the answer |

## Owner's requirement
The five levels are apart, and failure for free cells isn't counted against constrained states. Point 2 matters here: a constraint can arise *in a region* by radiation. That is weaker than a premise on every start. It isn't shown for generic starts.

## OI
"Not among OI's printed posits" and "in conflict with the uniform law on all states" are right. "Energy" is a conserved count. No link to gravity is shown; the report says so.

## Level of failure
- *Excluded:* reading from free starts; bounded linear registers with positive mean density in large regions.
- *Class:* linear relations with true bounded whole-number registers. Not nonlinear readings, not modular ones, not the framework.

**Suggested first sentence:** "Yes, for a bounded total amount of matter and a constrained class of starts; a world of positive density needs a background term or registers without a fixed bound."

**Limits.** Same AI family; CPU 2.6 s.
