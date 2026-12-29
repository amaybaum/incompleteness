# Report A: what OI would lose
Proofs: `PROOFS.md`. 13.9 of 25 s used. No critic yet.

## Answer
**Main and the horizon part of GR hardly notice the change. SM's chain survives only for small waves in a calm state, and only after adding a component. It selects none of SM's structure.** Most results that need linearity mod q fail in three dimensions.

## The central question: many components (V1)
**A good law exists.** Each cell holds a unit vector. The old one is reflected about the direction of the neighbours' sum, transported along fixed links. *Proved:* one-to-one, energy exact and never negative, one exact charge for every symmetry the links keep, exact local gauge covariance.

**Limits, proved:**
- **Matrices fail.** For U(N), N ≥ 2, no cell-by-cell rule keeps the energy and both sets of charges. SU(2) works.
- **Links must stay fixed in time.** SM 6.1 wants them to depend on matter.
- **The order costs a component.** Small waves obey exactly SM 4.4's equation, including the factor 1/d, but only across the ordered direction. Six complex components leave five and one neutral real wave.
- **No (3,2,1).** The calm state gives block sizes (5,1). Keeping cube symmetry forces the order into the A₁ direction, the hypercharge block.
- **Repair:** seven components, one for the order. Then U(6) and SM's group theory return, with all their open hypotheses. It works for any representation, so it explains nothing.

**Doubling and Dirac.** Scalar waves have no doublers. With hand-chosen staggered links, small waves obey exactly the staggered Dirac equation, with its usual doubling. But they are bosons and travel at 1/3 instead of 1/√3 cells per tick: two light speeds.

## Verdicts
| Result | Property used | Verdict |
|---|---|---|
| Main 2.1, 3.4: stochasticity, characterization | none of the rule | SURVIVES (V1–V3) |
| Main 2.3: P-indivisibility | finite, one-to-one | SURVIVES V2, V3; V1 NOT DECIDED |
| Main 3.3: cone, Bell limit | reach one | SURVIVES |
| SM 2: alphabet, minimal object | finite set | V2, V3 SURVIVE; V1 FAILS |
| SM 2.7, Substratum 4: rescaling | linearity | FAILS except ±1 and shifts |
| SM 3.1: background independence | gauge covariance | CHANGED FORM: V1, fixed lengths; V2 only finite groups |
| SM 3.1: area bound (Einstein step WAS OPEN) | Markov property | SURVIVES; now holds in Gibbs states (V1, V3) |
| SM 3.2: d = 3 | outside facts | SURVIVES (conditional) |
| SM 4.1 lemma: form of the rule; Substratum 3, stage 2(b) | linearity (A5) | FAILS: angle law is a second solution without A5 |
| SM 4.1 Theorem 1: waves | normalised linear rule | CHANGED FORM: small waves, calm state |
| SM 4.1.2: no return, preparation | mod-q arithmetic | "No return" FAILS (simulated); preparation NOT DECIDED |
| SM 4.1.3: readiness budget | one-to-one, finite | SURVIVES V2, V3 |
| SM 4.2 Theorem 2; quadratic invariants | operator identity; linearity | SURVIVES; FAILS |
| SM 4.3 | no self-term | SURVIVES; Dirac link WAS OPEN |
| SM 4.4 Theorem 4, Prop. 4b | linear matrices, independent components | CHANGED FORM: mass ratios; needs seven components |
| SM 4.4 Theorem 5; 4.5–4.6 | group theory, H-link, H-cust | Mathematics SURVIVES; physical reading WAS OPEN |
| SM 4.7–4.8 | staggered labels | Mathematics SURVIVES; spin, chirality WERE OPEN |
| SM 4.9–4.10 | anomalies, dimensions | SURVIVES |
| SM 5, Theorems 17–19 | reversal | SURVIVES (19: V1 by measure); strong CP WAS OPEN |
| SM 6 | six components, fermion determinant | WAS ALREADY OPEN |
| SM Appendix A | linear ring | SURVIVES V2, odd q (same rule); no counterpart for d ≥ 2 |
| GR 2–5 | supplied horizon, finite count | SURVIVES V2, V3; V1 has no finite count |

## What OI would gain
- The factor 1/d follows; SM 4.1 only assumes it.
- **Memory appears natively.** From a uniform start, a cell reading both its values provably has none under the linear rule. Under the angle law it has some (V1, simulated: 20 standard errors in d = 2, 10 in d = 3, control zero). This isn't GR's cosmological C4.
- A real energy shell, which SM 4.2 and 6.5 lack (V1, V3).

## Strongest objection
**Two different states are needed.** Main's canonical measure counts all states equally; good waves need a calm Gibbs state, whose hidden part isn't independent. OI's own rule shares this gap, but the angle law doesn't close it. Moreover, everything on many components is V1, which violates OI's finite alphabet. From three real components on, no grid can be refined with exact reflections *(proved)*.

## Not settled
- Lifetime of the Dirac waves: damping fell from 0.0060 to 0.0016 per tick from box 8 to 32. I had wrongly predicted no change.
- A finite many-component law; links that move with exact energy.
- P-indivisibility for V1.
- Whether SM's trace-out leads to the small-wave equation.
